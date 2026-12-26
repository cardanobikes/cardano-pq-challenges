import sys,re
d=sys.argv[1]; p=d+'/src/x86_64/batch4.h'; s=open(p).read()
s=s.replace('#include <immintrin.h>','#include <immintrin.h>\n#include <x86intrin.h>\nstatic unsigned long long P_[8],NC[4];\n#define TK(k) {unsigned long long n_=__rdtsc();P_[k]+=n_-t_;t_=n_;}',1)
a=s.index('static void slh_xmss_root('); b=s.index('{\n',a)+2
s=s[:b]+'  unsigned long long t_=__rdtsc();\n'+s[b:]
i=s.index('  while (block < 5)\n',a); s=s[:i]+'  TK(0)\n'+s[i:]
i=s.index('  /* The authentication path, a node as two words',a); s=s[:i]+'  TK(1)\n'+s[i:]
i=s.index('  slh_store64(node, v0);',a); s=s[:i]+'  TK(2)\n'+s[i:]
w=s.index('  while (block < 5)\n',a); e=s.index('  TK(1)\n',w); body=s[w:e]
body=re.sub(r'(?<!\w)slh_fh4s\(',r'NC[0]++; slh_fh4s(',body); body=re.sub(r'(?<!\w)slh_fh4\(',r'NC[1]++; slh_fh4(',body)
body=re.sub(r'(?<!\w)slh_f1w\(',r'NC[2]++; slh_f1w(',body); body=re.sub(r'(?<!\w)slh_f1\(',r'NC[3]++; slh_f1(',body)
s=s[:w]+body+s[e:]
open(p,'w').write(s)
