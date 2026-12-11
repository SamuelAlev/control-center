//! Restricts what the cdylib exports to this crate's own `cc_*` C ABI.
//!
//! Without this, every symbol from the statically linked sherpa-onnx AND ONNX
//! Runtime (`OrtGetApiBase`, `SherpaOnnx*`, plus a large amount of C++ internal
//! machinery) would be exported from the dylib. That matters for two reasons:
//!
//! 1. **Interposition.** On Linux the dynamic loader resolves symbols globally
//!    and first-loaded-wins. Any other library in the process that carries its
//!    own ONNX Runtime would otherwise bind to ours (or we to it); two ONNX
//!    Runtimes exporting the same symbols is exactly the class of bug the single
//!    statically linked runtime exists to prevent.
//! 2. **Honest surface.** The dylib's exported set becomes precisely the
//!    contract in `cc_inference.h`, so `nm` in build_inference.sh can assert it.
//!
//! Only Mach-O needs an explicit flag. Elsewhere a Rust cdylib already exports
//! only `#[no_mangle]` symbols, never its static dependencies': rustc passes
//! its own version script on ELF, and Windows exports nothing by default.

use std::env;

fn main() {
    println!("cargo:rerun-if-changed=build.rs");
    println!("cargo:rerun-if-changed=cc_inference.h");

    let target_os = env::var("CARGO_CFG_TARGET_OS").unwrap_or_default();
    match target_os.as_str() {
        "macos" | "ios" => {
            // Mach-O symbols carry a leading underscore.
            println!("cargo:rustc-link-arg=-Wl,-exported_symbol,_cc_*");
        }
        // Linux/Android need nothing either: rustc already links a cdylib with
        // its own anonymous version script (`{ global: <#[no_mangle] symbols>;
        // local: *; }`), which hides the static archives' symbols. Adding a
        // second anonymous script is an error on GNU ld >= 2.46 ("anonymous
        // version tag cannot be combined with other version tags").
        // build_inference.sh asserts the resulting surface with `nm`.
        _ => {}
    }
}
