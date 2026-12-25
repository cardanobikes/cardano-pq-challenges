/* Per-runner timing of the chain kernels and the engine (benchmark only). */
#include <stdio.h>
#include <x86intrin.h>
#define slh_wots_ends4 slh_wots_ends4_real
#include "src/x86_64/verify.c"
#undef slh_wots_ends4
int main(int argc, char **argv)
{
  static uint8_t b[1 << 22]; FILE *f = fopen(argv[1], "rb"); size_t n = fread(b, 1, sizeof b, f) / 7920, i; (void)argc;
  if (n > 256) n = 256;
  struct slh_mid mid; uint32_t st[8] = {1,2,3,4,5,6,7,8}; slh_mid_load(&mid, st);
  uint8_t B[4][64] __attribute__((aligned(64))); uint32_t W[4][16] __attribute__((aligned(64))); uint8_t o[4][16];
  memset(B, 1, sizeof B); memset(W, 1, sizeof W);
  for (int r = 0; r < 3; r++) {
    unsigned long long it = 100000, k, t0, t1, t2, t3, tv;
    t0 = __rdtsc();
    for (k = 0; k < it; k++) slh_x4(&mid, B[0], B[1], B[2], B[3], B[0] + 22, B[1] + 22, B[2] + 22, B[3] + 22);
    t1 = __rdtsc();
    for (k = 0; k < it; k++) slh_x4w(&mid, W[0], W[1], W[2], W[3], o[0], o[1], o[2], o[3]);
    t2 = __rdtsc();
    for (k = 0; k < it; k++) slh_x4(&mid, B[0], B[1], B[2], B[3], o[0], o[1], o[2], o[3]);
    t3 = __rdtsc();
    ptw = pit = 0;
    for (i = 0; i < n; i++) { const uint8_t *p = b + 7920 * i; slhdsa_sha2_128s_verify_x86_64(p, p + 7888, p + 32); }
    tv = __rdtsc() - t3;
    printf("kern x4-chain-bytes %.0f x4w-chain %.0f x4-indep %.0f TSC/iter; engine %.0f TSC/iter (%.0f iters, wots %.0f%%); verify %.0f TSC\n",
           (double)(t1 - t0) / it, (double)(t2 - t1) / it, (double)(t3 - t2) / it, (double)ptw / pit, (double)pit / n, 100.0 * ptw / tv, (double)tv / n);
  }
  return 0;
}
