# 1 "apps/test/kernels/test_dma.p"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "apps/test/kernels/test_dma.p"
# 19 "apps/test/kernels/test_dma.p"
# 1 "apps/test/kernels/../../../base/zta.h" 1
# 26 "apps/test/kernels/../../../base/zta.h"
# 1 "apps/test/kernels/../../../base/config.h" 1
# 27 "apps/test/kernels/../../../base/zta.h" 2
# 20 "apps/test/kernels/test_dma.p" 2

vint16 test_dma_1::x;
vint16 test_dma_1::y;

_kernel_ void test_dma_1::exe()
{
   _VMASK=-1;
   y = x+1;
}

vint16 test_dma_2::x;
vint16 test_dma_2::y;

_kernel_ void test_dma_2::exe()
{
   _VMASK=-1;
   y = x+1;
}

vint16 test_dma_3::x;
vint16 test_dma_3::y;

_kernel_ void test_dma_3::exe()
{
   _VMASK=-1;
   y = x+1;
}
