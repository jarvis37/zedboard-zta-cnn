#include "../SW/base/ztalib.h"
#include "../SW/apps/test/kernels/test_dma.p.img"
#include "vector.inc"
#define OUT ((volatile uint32_t*)0x20000)
#define SRC ((volatile uint8_t*)0x50000)
#define DST ((volatile uint8_t*)0x60000)
#define FENCE() __asm__ volatile("fence rw,rw":::"memory")
__attribute__((naked,section(".entry"))) void _start(void){
 __asm__ volatile("lui sp,0x30\n j test");
}
void test(void){
 OUT[0]=0x444d4101;
 REQUEST req={0x50000,0x60000,1024};
 for(unsigned i=0;i<1024;i++){SRC[i]=i&63;DST[i]=0;}
 FENCE();
 OUT[0]=0x444d4102;
 ztaJobDone(7);
 for(unsigned i=0;i<100000;i++)if(ZTAM_GREG(0,REG_DP_READ_INDICATION_AVAIL,0)){
 OUT[4]=ZTAM_GREG(0,REG_DP_READ_INDICATION,0);
 OUT[5]=ZTAM_GREG(0,REG_DP_READ_INDICATION_PARM,0);
 OUT[6]=ZTAM_GREG(0,REG_DP_READ_SYNC,0);break;}
 volatile uint16_t *img=(volatile uint16_t *)0x70006;
 for(unsigned i=0;i<51;i++)img[i]=zta_pcore_img[i];
 FENCE();
 ztaInitPcore((uint16_t*)0x70006);
 ztaJobDone(8);
 for(unsigned i=0;i<100000;i++)if(ZTAM_GREG(0,REG_DP_READ_INDICATION_AVAIL,0)){
 OUT[7]=ZTAM_GREG(0,REG_DP_READ_INDICATION,0);
 OUT[8]=ZTAM_GREG(0,REG_DP_READ_INDICATION_PARM,0);
 OUT[9]=ZTAM_GREG(0,REG_DP_READ_SYNC,0);break;}
 OUT[0]=0x444d4103;
 dma_1_1(&req,0);
 OUT[0]=0x444d4104;
 ztaJobDone(1);
 OUT[0]=0x444d4105;
 for(unsigned n=0;n<1000000;n++){
   if(ZTAM_GREG(0,REG_DP_READ_INDICATION_AVAIL,0)){
     (void)ZTAM_GREG(0,REG_DP_READ_INDICATION,0);
     OUT[1]=ZTAM_GREG(0,REG_DP_READ_INDICATION_PARM,0);
     (void)ZTAM_GREG(0,REG_DP_READ_SYNC,0);
     OUT[0]=0x444d4106; break;
   }
 }
 FENCE();
 __asm__ volatile(".word 0x500f":::"memory");
 unsigned bad=0;
 for(unsigned i=0;i<512;i++) if(DST[i]!=(i&63)+1)bad++;
 OUT[2]=bad;
 if(OUT[0]==0x444d4106 && OUT[1]==1 && bad==0)OUT[0]=0xd00dcafe;
 FENCE();
 for(;;)__asm__ volatile("nop");
}
