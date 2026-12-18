#include "../../../../SW/base/ztalib.h"
#include "first.p.img"
>DECLARE_MODULE;
static void first_run(unsigned a,unsigned w,unsigned o){
 >DTYPE(INT16)PCORE(NUM_PCORE)[*].first::w[:][:] <= DTYPE(INT16)MEM(w,216)[:];
 >DTYPE(INT16)PCORE(NUM_PCORE)[:].THREAD[:].first::x[:] <= DTYPE(INT16)MEM(a,1728)[:];
 >EXE_LOCKSTEP(first::exe,NUM_PCORE);
 >DTYPE(INT16)MEM(o,512)[:] <= DTYPE(INT16)PCORE(NUM_PCORE)[:].THREAD[:].first::lo[:];
 >DTYPE(INT16)MEM(o+1024,512)[:] <= DTYPE(INT16)PCORE(NUM_PCORE)[:].THREAD[:].first::hi[:];
 >BARRIER;
}
