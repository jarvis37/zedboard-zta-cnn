# 1 "apps/test/kernels/first.p"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "apps/test/kernels/first.p"
# 1 "apps/test/kernels/../../../base/zta.h" 1
# 26 "apps/test/kernels/../../../base/zta.h"
# 1 "apps/test/kernels/../../../base/config.h" 1
# 27 "apps/test/kernels/../../../base/zta.h" 2
# 2 "apps/test/kernels/first.p" 2
_share vint16 first::w[27];
int16 first::x[27];
vint16 first::lo;
vint16 first::hi;
vint32 first::_A;
_kernel_ void first::exe(){
 int i;
 _VMASK=-1;
 _A=0;
#pragma unroll
 for(i=0;i<27;i++){
  _A += x[i]*w[i];
 }
 lo=_A >> 0;
 hi=_A >> 12;
}
