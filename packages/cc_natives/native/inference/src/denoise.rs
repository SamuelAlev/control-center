//! Streaming speech enhancement over the sherpa-onnx C API.
//!
//! Takes a microphone stream with music, a television or room noise under the
//! voice and returns the voice with the rest turned down, so the recognizer
//! and the speech gate hear mostly speech. Backs `sherpa_speech_denoiser.dart`.
//!
//! The engine works in fixed hops and holds back what does not fill one, so a
//! call can return fewer samples than it was given (or more, once a held-back
//! tail completes). Cleaned samples the caller's buffer has no room for stay
//! queued in the handle and come out first on the next call: nothing is ever
//! dropped for want of space.

use std::collections::VecDeque;
use std::ffi::{c_char, CString};
use std::panic::{catch_unwind, AssertUnwindSafe};
use std::ptr;

use sherpa_onnx_sys::speech_denoiser as sys;

use crate::{clear_last_error, required_str, sample_count, set_last_error};

/// `kind` value for a GTCRN model (`gtcrn_simple.onnx`).
const KIND_GTCRN: i32 = 0;

/// `kind` value for a DPDFNet model (`dpdfnet*.onnx`).
const KIND_DPDFNET: i32 = 1;

/// DPDFNet's own default: no cap on how far the noise is turned down.
const DPDFNET_ATTENUATION_LIMIT_DB: f32 = 100.0;

/// A live streaming denoiser.
pub struct CcDenoiser {
    denoiser: *const sys::OnlineSpeechDenoiser,
    /// Cleaned samples not yet handed to the caller.
    pending: VecDeque<f32>,
}

// Created and driven from one Dart isolate's thread; the Box only has to move
// between calls on that thread.
unsafe impl Send for CcDenoiser {}

impl Drop for CcDenoiser {
    fn drop(&mut self) {
        unsafe { sys::SherpaOnnxDestroyOnlineSpeechDenoiser(self.denoiser) };
    }
}

impl CcDenoiser {
    /// Queues the samples of one engine result and frees it. A result at
    /// another rate than the input's is an error: callers rely on getting
    /// back the clock they put in.
    unsafe fn take(
        &mut self,
        audio: *const sys::DenoisedAudio,
        sample_rate: i32,
    ) -> Result<(), String> {
        if audio.is_null() {
            return Ok(());
        }
        let result = (|| {
            let n = (*audio).n;
            if n <= 0 || (*audio).samples.is_null() {
                return Ok(());
            }
            if (*audio).sample_rate != sample_rate {
                return Err(format!(
                    "the denoiser answered at {} Hz to {} Hz input",
                    (*audio).sample_rate,
                    sample_rate
                ));
            }
            let samples = std::slice::from_raw_parts((*audio).samples, n as usize);
            self.pending.extend(samples.iter().copied());
            Ok(())
        })();
        sys::SherpaOnnxDestroyDenoisedAudio(audio);
        result
    }

    /// Moves up to `capacity` queued samples into `out`.
    unsafe fn drain(&mut self, out: *mut f32, capacity: usize) -> isize {
        let n = self.pending.len().min(capacity);
        for i in 0..n {
            // `n` is bounded by the queue's length, so the pop cannot fail.
            *out.add(i) = self.pending.pop_front().unwrap_or(0.0);
        }
        n as isize
    }
}

/// Creates a streaming denoiser from the model at `model_utf8`. `kind` is `0`
/// for a GTCRN model and `1` for a DPDFNet model. `num_threads` <= 0 means
/// one. NULL on failure.
///
/// # Safety
/// `model_utf8` must be a valid NUL-terminated UTF-8 string.
#[no_mangle]
pub unsafe extern "C" fn cc_denoise_create(
    model_utf8: *const c_char,
    kind: i32,
    num_threads: i32,
) -> *mut CcDenoiser {
    clear_last_error();
    catch_unwind(AssertUnwindSafe(|| {
        let model = match required_str(model_utf8, "model") {
            Ok(m) => m,
            Err(e) => {
                set_last_error(e);
                return ptr::null_mut();
            }
        };
        if kind != KIND_GTCRN && kind != KIND_DPDFNET {
            set_last_error(format!("unknown denoiser kind {kind}"));
            return ptr::null_mut();
        }
        let Ok(model_c) = CString::new(model) else {
            set_last_error("model path contains a NUL byte".into());
            return ptr::null_mut();
        };
        let empty = CString::new("").unwrap();
        let cpu = CString::new("cpu").unwrap();

        // Zeroed then fully populated: every `char*` sherpa reads must point at
        // a real string (it wraps them in std::string), including the model
        // families this handle does not use.
        let mut config: sys::OnlineSpeechDenoiserConfig = std::mem::zeroed();
        config.model.gtcrn.model = if kind == KIND_GTCRN {
            model_c.as_ptr()
        } else {
            empty.as_ptr()
        };
        config.model.dpdfnet.model = if kind == KIND_DPDFNET {
            model_c.as_ptr()
        } else {
            empty.as_ptr()
        };
        config.model.dpdfnet.attenuation_limit_db = DPDFNET_ATTENUATION_LIMIT_DB;
        config.model.voxlock.enroll_model = empty.as_ptr();
        config.model.voxlock.chunk_model = empty.as_ptr();
        config.model.voxlock.voice_sample = empty.as_ptr();
        config.model.num_threads = num_threads.max(1);
        config.model.debug = 0;
        config.model.provider = cpu.as_ptr();

        let denoiser = sys::SherpaOnnxCreateOnlineSpeechDenoiser(&config);
        if denoiser.is_null() {
            set_last_error("sherpa-onnx could not create the speech denoiser".into());
            return ptr::null_mut();
        }
        Box::into_raw(Box::new(CcDenoiser {
            denoiser,
            pending: VecDeque::new(),
        }))
    }))
    .unwrap_or_else(|_| {
        set_last_error("cc_denoise_create panicked".into());
        ptr::null_mut()
    })
}

/// The sample rate the model works at; 0 for a NULL handle.
///
/// # Safety
/// `handle` must be live or NULL.
#[no_mangle]
pub unsafe extern "C" fn cc_denoise_sample_rate(handle: *const CcDenoiser) -> i32 {
    if handle.is_null() {
        return 0;
    }
    catch_unwind(AssertUnwindSafe(|| {
        sys::SherpaOnnxOnlineSpeechDenoiserGetSampleRate((*handle).denoiser)
    }))
    .unwrap_or(0)
}

/// Feeds `n` float samples in `[-1, 1]` at `sample_rate` and writes up to
/// `out_capacity` cleaned samples into `out`. Returns how many were written,
/// or -1 on failure. `n` may be 0 to collect samples an earlier call had no
/// room for.
///
/// # Safety
/// `samples` must hold at least `n` floats (it may be NULL when `n` is 0);
/// `out` must be writable for `out_capacity` floats; `handle` must be live.
#[no_mangle]
pub unsafe extern "C" fn cc_denoise_run(
    handle: *mut CcDenoiser,
    samples: *const f32,
    n: isize,
    sample_rate: i32,
    out: *mut f32,
    out_capacity: isize,
) -> isize {
    clear_last_error();
    if handle.is_null() || out.is_null() || out_capacity < 0 || n < 0 {
        set_last_error("cc_denoise_run: invalid argument".into());
        return -1;
    }
    if n > 0 && samples.is_null() {
        set_last_error("cc_denoise_run: samples is null".into());
        return -1;
    }
    catch_unwind(AssertUnwindSafe(|| {
        let this = &mut *handle;
        if n > 0 {
            let count = match sample_count(n, "cc_denoise_run") {
                Ok(count) => count,
                Err(e) => {
                    set_last_error(e);
                    return -1;
                }
            };
            let audio = sys::SherpaOnnxOnlineSpeechDenoiserRun(
                this.denoiser,
                samples,
                count,
                sample_rate,
            );
            if let Err(e) = this.take(audio, sample_rate) {
                set_last_error(e);
                return -1;
            }
        }
        this.drain(out, out_capacity as usize)
    }))
    .unwrap_or_else(|_| {
        set_last_error("cc_denoise_run panicked".into());
        -1
    })
}

/// Ends the stream: pushes the engine's held-back tail through, resets it for
/// a new stream and writes up to `out_capacity` cleaned samples into `out`.
/// Returns how many were written, or -1 on failure. Call [`cc_denoise_run`]
/// with `n` = 0 for whatever did not fit.
///
/// # Safety
/// `out` must be writable for `out_capacity` floats; `handle` must be live.
#[no_mangle]
pub unsafe extern "C" fn cc_denoise_flush(
    handle: *mut CcDenoiser,
    sample_rate: i32,
    out: *mut f32,
    out_capacity: isize,
) -> isize {
    clear_last_error();
    if handle.is_null() || out.is_null() || out_capacity < 0 {
        set_last_error("cc_denoise_flush: invalid argument".into());
        return -1;
    }
    catch_unwind(AssertUnwindSafe(|| {
        let this = &mut *handle;
        let audio = sys::SherpaOnnxOnlineSpeechDenoiserFlush(this.denoiser);
        let taken = this.take(audio, sample_rate);
        sys::SherpaOnnxOnlineSpeechDenoiserReset(this.denoiser);
        if let Err(e) = taken {
            set_last_error(e);
            return -1;
        }
        this.drain(out, out_capacity as usize)
    }))
    .unwrap_or_else(|_| {
        set_last_error("cc_denoise_flush panicked".into());
        -1
    })
}

/// Frees the denoiser. NULL-safe.
///
/// # Safety
/// `handle` must come from `cc_denoise_create` and not be used afterwards.
#[no_mangle]
pub unsafe extern "C" fn cc_denoise_destroy(handle: *mut CcDenoiser) {
    if handle.is_null() {
        return;
    }
    let _ = catch_unwind(AssertUnwindSafe(|| drop(Box::from_raw(handle))));
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn creating_from_a_missing_model_fails_cleanly() {
        let path = CString::new("/nonexistent/denoiser.onnx").unwrap();
        for kind in [KIND_GTCRN, KIND_DPDFNET] {
            let handle = unsafe { cc_denoise_create(path.as_ptr(), kind, 1) };
            assert!(handle.is_null());
            assert!(!crate::cc_inference_last_error().is_null());
        }
    }

    #[test]
    fn creating_from_a_null_model_fails_cleanly() {
        let handle = unsafe { cc_denoise_create(ptr::null(), KIND_GTCRN, 1) };
        assert!(handle.is_null());
    }

    #[test]
    fn an_unknown_kind_is_refused() {
        let path = CString::new("/nonexistent/denoiser.onnx").unwrap();
        let handle = unsafe { cc_denoise_create(path.as_ptr(), 7, 1) };
        assert!(handle.is_null());
        assert!(!crate::cc_inference_last_error().is_null());
    }

    /// A null handle must fail, never dereference.
    #[test]
    fn null_handle_operations_are_safe() {
        let mut out = [0f32; 4];
        unsafe {
            assert_eq!(cc_denoise_sample_rate(ptr::null()), 0);
            assert_eq!(
                cc_denoise_run(ptr::null_mut(), ptr::null(), 0, 16000, out.as_mut_ptr(), 4),
                -1
            );
            assert_eq!(
                cc_denoise_flush(ptr::null_mut(), 16000, out.as_mut_ptr(), 4),
                -1
            );
            cc_denoise_destroy(ptr::null_mut());
        }
    }
}
