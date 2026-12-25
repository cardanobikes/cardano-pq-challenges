# xN SHA-NI kernels: skip=1 starts after rounds 0..3 (per-layer state), interleaved by lane.
def kern(N,skip,name):
    o=[]
    P=o.append
    args=", ".join(f"const uint8_t *b{l}" for l in range(N))+", "+", ".join(f"uint8_t *o{l}" for l in range(N))
    P(f"static __attribute__((noinline)) void {name}(const struct slh_mid *mid, const struct slh_mid *start, {args})\n{{")
    P("  const __m128i bs_ = SLH_BSWAP; __m128i w;")
    for l in range(N):
        P(f"  __m128i m{l}0, m{l}1, m{l}2, m{l}3, a{l}, c{l};")
    P("  _mm256_zeroupper();")
    for l in range(N):
        for j in range(4): P(f"  m{l}{j} = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)(b{l} + {16*j})), bs_);")
        P(f"  a{l} = start->abef; c{l} = start->cdgh;")
    for i in range(1 if skip else 0,16):
        for l in range(N):
            m=[f"m{l}{(i+k)&3}" for k in range(4)]
            if i>=4:
                P(f"  {m[0]} = pqv_sha256msg2(_mm_add_epi32(pqv_sha256msg1({m[0]}, {m[1]}), _mm_alignr_epi8({m[3]}, {m[2]}, 4)), {m[3]});")
            P(f"  w = _mm_add_epi32({m[0]}, SLH_KW({i})); c{l} = pqv_sha256rnds2(c{l}, a{l}, w); a{l} = pqv_sha256rnds2(a{l}, c{l}, _mm_shuffle_epi32(w, 0x0e));")
    for l in range(N):
        P(f"  slh_store16(o{l}, _mm_add_epi32(a{l}, mid->abef), _mm_add_epi32(c{l}, mid->cdgh));")
    P("}")
    return "\n".join(o)
print("\n".join(kern(n,1,f"k{n}") for n in range(1,9)))
