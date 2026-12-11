/*
 * Force-included into QuickJS-NG on Linux (build_codemode.sh) so a build host
 * with a newer glibc than the supported base image still yields a runner that
 * starts there. glibc 2.44 gave sinh and cosh new default symbol versions;
 * binding to the baseline versions, which every glibc keeps, holds the runner
 * under CC_NATIVES_GLIBC_MAX (scripts/lib/natives.sh). cc_codemode_verify
 * names the next symbol to add when a later glibc moves another one.
 *
 * No libc header is included and __GLIBC__ is not tested: this file comes
 * before the sources define _GNU_SOURCE, and the build adds it only for
 * *-linux-gnu targets.
 */
#if defined(__linux__)
#if defined(__x86_64__)
#define CC_GLIBC_BASELINE "GLIBC_2.2.5"
#elif defined(__aarch64__)
#define CC_GLIBC_BASELINE "GLIBC_2.17"
#endif
#ifdef CC_GLIBC_BASELINE
__asm__(".symver sinh,sinh@" CC_GLIBC_BASELINE);
__asm__(".symver cosh,cosh@" CC_GLIBC_BASELINE);
#endif
#endif
