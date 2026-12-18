// Bare-metal RV32IM. Addresses are local offsets in the reserved DDR window.
typedef unsigned int u32;
typedef unsigned char u8;
#define OUT ((volatile u32*)0x20000)
#define DATA ((volatile const u8*)0x100000)
#define SCR ((volatile u32*)0x40000)
#include "manifest.h"
static inline void barrier(void){__asm__ volatile("fence rw,rw":::"memory");}
__attribute__((naked,section(".entry"))) void _start(void){
 __asm__ volatile("lui sp,0x30\n j test");
}
void test(void){
 OUT[0]=0x52563332; barrier();
 u32 errors=0;
 for(u32 i=0;i<1024;i++) SCR[i]=0xdeb00000u ^ (i*0x10203u);
 barrier();
 for(u32 i=0;i<1024;i++) if(SCR[i]!=(0xdeb00000u ^ (i*0x10203u)))errors++;
 OUT[1]=errors; OUT[2]=0x44445231;
 u32 offset=0;
 for(u32 j=0;j<FILES;j++){
  u32 h=2166136261u;
  for(u32 i=0;i<lengths[j];i++)h=(h^DATA[offset+i])*16777619u;
  OUT[4+j]=h;
  if(h!=hashes[j])errors++;
  offset+=lengths[j];
 }
 OUT[3]=errors;barrier();OUT[0]=errors?0xbad00bad:0x600dcafe;barrier();
 for(;;)__asm__ volatile("nop");
}
