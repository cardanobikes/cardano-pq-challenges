/* SHAKE serial-path profile on the r1 tree (benchmark only). */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <x86intrin.h>
unsigned long long PT[8], PN[8];
#define slh_h slh_h_real
#define slh_tl slh_tl_real
#include "slhdsa/params.h"
#include "slhdsa/shake.h"
#undef slh_h
#undef slh_tl
static void slh_h(const struct slh_hash *h, uint8_t out[SLH_N], const struct slh_adrs *a, const uint8_t m[2 * SLH_N])
{ unsigned long long t = __rdtsc(); slh_h_real(h, out, a, m); PT[0] += __rdtsc() - t; PN[0]++; }
static void slh_tl(const struct slh_hash *h, uint8_t out[SLH_N], const struct slh_adrs *a, const uint8_t *m, size_t len)
{ unsigned long long t = __rdtsc(); slh_tl_real(h, out, a, m, len); PT[1] += __rdtsc() - t; PN[1]++; }
#define slh_fh4 slh_fh4_cnt
#include "x86_64/verify.c"
#undef slh_fh4
SLH_SYSV void slh_fh4(uint64_t st[100], const uint64_t rc[96], const uint64_t masks[16]);
SLH_SYSV void slh_fh4_cnt(uint64_t st[100], const uint64_t rc[96], const uint64_t masks[16])
{ PN[2]++; slh_fh4(st, rc, masks); }
int main(int argc, char **argv)
{
  static uint8_t b[1 << 22]; FILE *f = fopen(argv[1], "rb"); size_t n = fread(b, 1, sizeof b, f) / 7920, i; (void)argc;
  uint64_t A[25] = {1};
  if (n > 64) n = 64;
  for (int r = 0; r < 5; r++) {
    memset(PT, 0, sizeof PT); memset(PN, 0, sizeof PN);
    unsigned long long t = __rdtsc();
    for (i = 0; i < n; i++) { const uint8_t *p = b + 7920 * i; slhdsa_shake_128s_verify_x86_64(p, p + 7888, p + 32); }
    t = __rdtsc() - t;
    unsigned long long t0 = __rdtsc(); for (int k = 0; k < 20000; k++) slh_keccak_fast(A); unsigned long long t1 = __rdtsc();
    for (int k = 0; k < 20000; k++) slh_keccak_row0(A); unsigned long long t2 = __rdtsc();
    static uint64_t st[100] __attribute__((aligned(32))); unsigned long long t3 = __rdtsc();
    for (int k = 0; k < 20000; k++) slh_fh4(st, slh_iota, slh_masks); unsigned long long t4 = __rdtsc();
    double K = (t4 - t3) / 20000.0, rest = (double)t - PT[0] - PT[1] - PN[2] * K;
    printf("fh4 calls %.1f/verify, bare %.0f each = %.1f%%; outside fh4 and serial: %.1f%%\n", (double)PN[2] / n, K, 100.0 * PN[2] * K / t, 100.0 * rest / t);
    printf("verify %.0f | H %.1f calls %.0f each (%.1f%%) | T_l %.1f calls %.0f each (%.1f%%) | perm %.0f row0 %.0f\n",
           (double)t / n, (double)PN[0] / n, (double)PT[0] / PN[0], 100.0 * PT[0] / t, (double)PN[1] / n, (double)PT[1] / PN[1], 100.0 * PT[1] / t,
           (t1 - t0) / 20000.0, (t2 - t1) / 20000.0);
  }
  return (int)(A[0] & 1);
}
