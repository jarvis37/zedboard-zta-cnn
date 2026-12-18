# 1 "apps/nn/kernels/objdet.p"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "apps/nn/kernels/objdet.p"
# 19 "apps/nn/kernels/objdet.p"
# 1 "apps/nn/kernels/../../../base/zta.h" 1
# 26 "apps/nn/kernels/../../../base/zta.h"
# 1 "apps/nn/kernels/../../../base/config.h" 1
# 27 "apps/nn/kernels/../../../base/zta.h" 2
# 20 "apps/nn/kernels/objdet.p" 2
# 1 "apps/nn/kernels/objdet.h" 1
# 36 "apps/nn/kernels/objdet.h"
extern void kernel_objdet_exe(
    unsigned int _req_id,
    unsigned int _score,
    unsigned int _score_result,
    unsigned int _class_result,
    int _numBoxes,
    int _numClasses
);
# 21 "apps/nn/kernels/objdet.p" 2

vint16 objdet::score[8];

vint16 objdet::result[2];

int16 objdet::curr_class;

_kernel_ void objdet::init() {
   curr_class=0;
   result[0]=0;
   result[1]=0;
}

_kernel_ void objdet::find_max() {
   int i;






#pragma unroll
   for(i=0;i < 8;i++) {
      _VMASK = LT(result[0],score[i]);
      result[0]=score[i];
      result[1]=curr_class;
      _VMASK=-1;
      curr_class=curr_class+1;
   }
}
