# 1 "apps/nn/kernels/fcn.p"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "apps/nn/kernels/fcn.p"
# 19 "apps/nn/kernels/fcn.p"
# 1 "apps/nn/kernels/../../../base/zta.h" 1
# 26 "apps/nn/kernels/../../../base/zta.h"
# 1 "apps/nn/kernels/../../../base/config.h" 1
# 27 "apps/nn/kernels/../../../base/zta.h" 2
# 20 "apps/nn/kernels/fcn.p" 2
# 1 "apps/nn/kernels/fcn.h" 1
# 25 "apps/nn/kernels/fcn.h"
extern void kernel_innerProduct_exe(
   unsigned int _req_id,
   unsigned int _coef,
   unsigned int _biasHi,
   unsigned int _biasLo,
   unsigned int _bot,
   unsigned int _top,
   int _topcnt,
   int _botcnt,
   int _coeftopcnt,
   int _coefbotcnt,
   unsigned int _stream,
   int _top_scale,
   int _num_pcore,
   int _num_thread
);

extern void kernel_concatenate_exe(
   unsigned int _req_id,
   int _cnt,
   unsigned int *_src,
   int *_copySize,
   unsigned int *_spu,
   unsigned int *_dest
);

extern void kernel_logistic_exe(
   unsigned int _req_id,
   int _copySize,
   unsigned int _src,
   unsigned int _dest,
   unsigned int _spu
);

extern void kernel_Pooling_exe(
   unsigned int _req_id,
   unsigned int _bot,
   unsigned int _top,
   int _ksz,
   int _stride,
   int _topcnt,
   int _topdim,
   int _botcnt,
   int _botdim,
   unsigned int _stream,
   int _output_shift
);
# 21 "apps/nn/kernels/fcn.p" 2



_share int16 inner_product::bot[8];
vint16 inner_product::coef[8];
vint16 inner_product::top;
int inner_product::out_scale;
vint32 inner_product::_A;
vint16 inner_product::biasHi;
vint16 inner_product::biasLo;

_kernel_ void inner_product::init(int _out_scale) {
   out_scale=_out_scale;
}

_kernel_ void inner_product::start() {
   _A = biasHi;
   _A = (_A << (16 -2));
   _A += biasLo;
}

_kernel_ void inner_product::exe() {
   int i;
#pragma unroll
   for(i=0;i < 8;i++) {
      _A += bot[i]*coef[i];
   }
}



_kernel_ void inner_product::activate_none() {
   top = _A >> out_scale;
}



vint16 max_pool::bot[8];
vint32 max_pool::_A;
int max_pool::out_scale;
vint16 max_pool::top;

_kernel_ void max_pool::init(int _out_scale) {
   out_scale=_out_scale;
   _A=0;
}





_kernel_ void max_pool::exe() {
   vint16 *p;
   int i;
   p=bot;
#pragma unroll
   for(i=0;i < 8;i++) {
      _A += p[0];
      p++;
   }
}

_kernel_ void max_pool::finish() {
   top = _A >> out_scale;
   _A = 0;
}



_share int16 concatenate::buf[1600];




_kernel_ void concatenate::dummy(int16 _dummy) {
   buf[0]=_dummy;
}
