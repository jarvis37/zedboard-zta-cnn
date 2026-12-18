#include "../../../base/zta.h"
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
