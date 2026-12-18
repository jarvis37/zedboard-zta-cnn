# 1 "apps/test/kernels/tile.p"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "apps/test/kernels/tile.p"
# 1 "apps/test/kernels/../../../base/zta.h" 1
# 26 "apps/test/kernels/../../../base/zta.h"
# 1 "apps/test/kernels/../../../base/config.h" 1
# 27 "apps/test/kernels/../../../base/zta.h" 2
# 2 "apps/test/kernels/tile.p" 2
_share vint16 tile::w[32];
int16 tile::x[32];
vint16 tile::lo;
vint16 tile::hi;
vint32 tile::_A[2];
_kernel_ void tile::start(){_VMASK=-1; _A[0]=0; _A[1]=0;}
_kernel_ void tile::mac(){
 int i;
 _VMASK=-1;
#pragma unroll
 for(i=0;i<32;i++){
  _A[0] += x[i]*w[i];

 }
}
vint16 tile::carry;
_kernel_ void tile::finish(){
 _VMASK=-1;
 _A[0]+=w[0]*2048;
 _A[0]+=w[1];
 _A[1]=_A[0] >> 0;
 hi=_A[0] >> 11;
}
_kernel_ void tile::adjust(){_VMASK=-1; _A[1] -= hi*2048;}
_kernel_ void tile::low(){ _VMASK=-1;
 lo=_A[1] >> 0;
}
_kernel_ void tile::scale(){
 _VMASK=-1;
 _A[0]=lo*w[2];
 carry=_A[0]>>11;
 _A[0]=lo*w[3];
 _A[0]+=hi*w[2];
 _A[0]+=carry;
 carry=_A[0]>>11;
 _A[0]=lo*w[4];
 _A[0]+=hi*w[3];
 _A[0]+=carry;
 carry=_A[0]>>11;
 _A[0]=hi*w[4];
 _A[0]+=carry;
 _A[0]+=w[5];
}
_kernel_ void tile::out4(){_VMASK=-1; lo=_A[0]>>4;}
_kernel_ void tile::out5(){_VMASK=-1; lo=_A[0]>>5;}
_kernel_ void tile::out6(){_VMASK=-1; lo=_A[0]>>6;}
_kernel_ void tile::out7(){_VMASK=-1; lo=_A[0]>>7;}
_kernel_ void tile::clamp(){
 _VMASK=-1;
 _VMASK=LT(lo,0);
 lo=0;
 _VMASK=-1;
}
_kernel_ void tile::upper(){
 _VMASK=-1;
 _VMASK=GT(lo,255);
 lo=255;
 _VMASK=-1;
}
