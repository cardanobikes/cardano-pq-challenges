# instrument the SHA2 tree: TSC per phase (or SHA counts with -DCOUNT)
import sys,re
d=sys.argv[1]; p=d+'/src/x86_64/verify.c'; s=open(p).read()
s=s.replace('#include "pqverify.h"\n','#include "pqverify.h"\n#include <x86intrin.h>\nunsigned long long PH[12];\n#define TK(k) {unsigned long long n_=__rdtsc();PH[k]+=n_-t_;t_=n_;}\n',1)
def wrap(call,k):
    global s
    assert s.count(call)==1,call
    s=s.replace(call,'{unsigned long long t_=__rdtsc();'+call.strip()+' TK(%d)}'%k)
wrap('  slh_h_msg(digest, sig, pk, msg);',0)
wrap('  slh_fors_roots(&mid, roots + 22, sig + SLH_SIG_FORS, index, &a);',1)
wrap('  slh_tk_blocks(&mid, node, &a, roots, 22 + SLH_K * SLH_N, &layer[0], sig + SLH_SIG_HT);',2)
wrap('    slh_auth_path(y, node, s + SLH_LEN * SLH_N, leaf, next, s + SLH_XMSS_BYTES);',3)
wrap('      slh_layer_begin(next, &mid, &a, up);',4)
# inside wots_pk
i=s.index('static void slh_wots_pk('); j=s.index('{\n',i)+2
s=s[:j]+'  unsigned long long t_=__rdtsc();\n'+s[j:]
for a,k in [('  if (n >= 5)\n  {\n    slh_w5c(mid, run);',5),('  for (w = m; w; w--)\n',6),('  slh_tl_run(&tl, 10 - blocks);\n',7)]:
    assert s.count(a)==1,a; s=s.replace(a,'  TK(%d)\n'%k+a)
a='  slh_store16(node, tl.abef, tl.cdgh);\n}\n'; assert s.count(a)==1
s=s.replace(a,'  TK(10)\n'+a)
# shift labels: TK(5) before w5c = setup(digits..), TK(6) after w5c = w5c, TK(7) after tails = tails, TK(10) = tl_run
open(p,'w').write(s)
