# 1 "apps/nn/kernels/conv.p"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "apps/nn/kernels/conv.p"
# 19 "apps/nn/kernels/conv.p"
# 1 "apps/nn/kernels/../../../base/zta.h" 1
# 26 "apps/nn/kernels/../../../base/zta.h"
# 1 "apps/nn/kernels/../../../base/config.h" 1
# 27 "apps/nn/kernels/../../../base/zta.h" 2
# 20 "apps/nn/kernels/conv.p" 2
# 1 "apps/nn/kernels/conv.h" 1
# 25 "apps/nn/kernels/conv.h"
extern void kernel_convolution_depthwise_exe(
   unsigned int _req_id,
   unsigned int _coef,
   unsigned int _biasHi,
   unsigned int _biasLo,
   unsigned int _bot,
   unsigned int _top,
   unsigned int _top_interleave,
   int _ksz,
   int _topcnt,
   int _topdim,
   int _botcnt,
   int _botdim,
   int _input_offset,
   int _activation_scale,
   unsigned int _stream,
   int _group,
   int _stride,
   int _pad,
   int _conv_dx,
   int _dycnt,
   int _groupsz,
   int _in_interleave,
   int _out_interleave
);

extern void kernel_convolution_exe(
   unsigned int _req_id,
   unsigned int _coef,
   unsigned int _biasHi,
   unsigned int _biasLo,
   unsigned int _bot,
   unsigned int _top,
   unsigned int _top_interleave,
   int _ksz,
   int _topcnt,
   int _topdim,
   int _botcnt,
   int _botdim,
   int _input_offset,
   int _activation_scale,
   unsigned int _stream,
   int _group,
   int _stride,
   int _pad,
   int _conv_dx,
   int _dycnt,
   int _groupsz,
   int _in_interleave,
   int _out_interleave
);

extern void kernel_add_exe(
   unsigned int _req_id,
   int _size,
   unsigned int _input_0,
   unsigned int _input_1,
   unsigned int _output,
   unsigned int _stream
);
# 21 "apps/nn/kernels/conv.p" 2



_share vint16 convolution::coef[49];
_share int16 convolution::bot[960];
_share vint16 convolution::biasHi;
_share vint16 convolution::biasLo;
vint16 convolution::top[2];
int16 *convolution::p;
int convolution::out_scale;
int16 convolution::in_scale;
vint32 convolution::_A[2];
int convolution::dx;

_kernel_ void convolution::start(_global int count) {
   int i;
   for(i=0;i < count;i++) {
      _A[i] = biasHi;
      _A[i] = (_A[i] << (16 -2));
      _A[i] += biasLo;
   }
}

_kernel_ void convolution::init(int stride,int conv_dx_log,int mypid,int _out_scale,int16 _in_scale,int _dx) {
    int i;
    i=mypid*_dx;
    i=i*stride+tid*stride;
    p=&bot[i];
    out_scale=_out_scale;
    in_scale=_in_scale;
    dx=_dx;
}

_kernel_ void convolution::exe3x3(_global int k,_global int offset) {
   int i,j;
   int16 *p2;

#pragma unroll
   for(j=0;j < 3;j++) {
      _A[k] += p[offset+j]*coef[j];
   }
   p2 = p+dx;
#pragma unroll
   for(i=1;i < 2;i++) {
#pragma unroll
      for(j=0;j < 3;j++) {
         _A[k] += p2[offset+j]*coef[i*3+j];
      }
      p2 += dx;
   }
#pragma unroll
   for(j=0;j < 3;j++) {
      _A[k] += p2[offset+j]*coef[2*3+j];
   }
}

_kernel_ void convolution::activate(_global int idx) {
   top[idx] = _A[idx] >> out_scale;
}



_share vint16 convolution_depthwise::coef[9];
_share vint16 convolution_depthwise::bot[160];
_share vint16 convolution_depthwise::biasHi;
_share vint16 convolution_depthwise::biasLo;
vint16 convolution_depthwise::top[3];
vint16 *convolution_depthwise::p;
int convolution_depthwise::out_scale;
int16 convolution_depthwise::in_scale;
vint32 convolution_depthwise::_A[3];
int convolution_depthwise::dx;

_kernel_ void convolution_depthwise::init(int stride,int mypid,int _out_scale,int16 _in_scale,int _dx) {
   int i;
   i=mypid*_dx;
   i=i*stride+tid*stride;
   p=&bot[i];
   out_scale=_out_scale;
   in_scale=_in_scale;
   dx=_dx;
}

_kernel_ void convolution_depthwise::init2(int stride,int mypid,int _out_scale,int16 _in_scale,int _dx) {
   int i,j;
   i=(tid>>3);
   j=(tid&7);
   i=j*stride+i*_dx*stride+mypid*_dx*2*stride;
   p=&bot[i];
   out_scale=_out_scale;
   in_scale=_in_scale;
   dx=_dx;
}

_kernel_ void convolution_depthwise::exe3x3(_global int k,_global int offset) {
   int i,j;
   vint16 *p2;

   _A[k] = biasHi;
   _A[k] = (_A[k] << (16 -2));
   _A[k] += biasLo;
#pragma unroll
   for(j=0;j < 3;j++) {
      _A[k] += p[offset+j]*coef[j];
   }
   p2 = p+dx;
#pragma unroll
   for(i=1;i < 2;i++) {
#pragma unroll
      for(j=0;j < 3;j++) {
         _A[k] += p2[offset+j]*coef[i*3+j];
      }
      p2 += dx;
   }
#pragma unroll
   for(j=0;j < 3;j++) {
      _A[k] += p2[offset+j]*coef[2*3+j];
   }
   top[k] = _A[k] >> out_scale;
}





_share vint16 convolution1x1::coef[4];
_share int16 convolution1x1::bot[840];
_share vint16 convolution1x1::biasHi;
_share vint16 convolution1x1::biasLo;
_share vint16 convolution1x1::top[8*16];
int16 *convolution1x1::p;
vint16 *convolution1x1::p2;
int convolution1x1::out_scale;
vint32 convolution1x1::_A[8];
int convolution1x1::dysz;

_kernel_ void convolution1x1::start(_global int count) {
   int i;
   for(i=0;i < count;i++) {
      _A[i] = biasHi;
      _A[i] = (_A[i] << (16 -2));
      _A[i] += biasLo;
   }
}

_kernel_ void convolution1x1::init(int mypid,int _out_scale,int _dysz,int _conv_dx) {
   int i;
   i=mypid*_conv_dx+tid;
   p=&bot[i];
   out_scale=_out_scale;
   dysz=_dysz;
   i=tid;
   p2=&top[i];
}



_kernel_ void convolution1x1::exe8(_global int idx,_global int idx2) {
   int jj;
   _A[0] += p[idx]*coef[idx2];
   jj = dysz+idx;
   _A[1] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[2] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[3] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[4] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[5] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[6] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[7] += p[jj]*coef[idx2];
}



_kernel_ void convolution1x1::exe7(_global int idx,_global int idx2) {
   int jj;
   _A[0] += p[idx]*coef[idx2];
   jj = dysz+idx;
   _A[1] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[2] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[3] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[4] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[5] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[6] += p[jj]*coef[idx2];
}



_kernel_ void convolution1x1::exe6(_global int idx,_global int idx2) {
   int jj;
   _A[0] += p[idx]*coef[idx2];
   jj = dysz+idx;
   _A[1] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[2] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[3] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[4] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[5] += p[jj]*coef[idx2];
}



_kernel_ void convolution1x1::exe5(_global int idx,_global int idx2) {
   int jj;
   _A[0] += p[idx]*coef[idx2];
   jj = dysz+idx;
   _A[1] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[2] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[3] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[4] += p[jj]*coef[idx2];
}



_kernel_ void convolution1x1::exe4(_global int idx,_global int idx2) {
   int jj;
   _A[0] += p[idx]*coef[idx2];
   jj = dysz+idx;
   _A[1] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[2] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[3] += p[jj]*coef[idx2];
}



_kernel_ void convolution1x1::exe3(_global int idx,_global int idx2) {
   int jj;
   _A[0] += p[idx]*coef[idx2];
   jj = dysz+idx;
   _A[1] += p[jj]*coef[idx2];
   jj = jj+dysz;
   _A[2] += p[jj]*coef[idx2];
}



_kernel_ void convolution1x1::exe2(_global int idx,_global int idx2) {
   int jj;
   _A[0] += p[idx]*coef[idx2];
   jj = dysz+idx;
   _A[1] += p[jj]*coef[idx2];
}



_kernel_ void convolution1x1::exe(_global int idx,_global int idx2) {
   _A[0] += p[idx]*coef[idx2];
}

_kernel_ void convolution1x1::activate(_global int idx,_global int idx2) {
   p2[idx2] = _A[idx] >> out_scale;
}



_kernel_ void add::exe(vint16 x1,vint16 x2,vint16 y) {
   y=x1+x2;
}
