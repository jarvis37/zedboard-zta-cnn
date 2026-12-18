#include <arm_neon.h>
#include <stdint.h>
typedef uint32_t u32;
typedef uint8_t byte;
#define OUT ((volatile u32*)0x10600000)
#define MODEL ((const byte*)0x10100000)
#define PIX ((const byte*)0x11000000)
#define RES ((volatile byte*)0x10601000)
#define REG(x) (*(volatile u32*)(x))
void setup(void){
 volatile u32 *tt=(volatile u32*)0x03000000;
 for(u32 i=0;i<4096;i++)tt[i]=(i<<20)|((i<256)?0x1c0e:0xc02);
 __asm__ volatile("dsb sy; mcr p15,0,%0,c2,c0,2; mcr p15,0,%1,c2,c0,0; mcr p15,0,%2,c3,c0,0; isb"::"r"(0),"r"(0x3000000),"r"(1):"memory");
 if(!(REG(0xf8f02100)&1)){
  REG(0xf8f0277c)=255;
  while(REG(0xf8f0277c)&255){}
  REG(0xf8f02730)=0;
  REG(0xf8f02100)=1;
 }
 u32 v;
 __asm__ volatile("dsb sy; mrc p15,0,%0,c1,c0,0":"=r"(v));
 v|=0x1805;
 __asm__ volatile("mcr p15,0,%0,c1,c0,0; isb"::"r"(v):"memory");
 OUT[10]=v;OUT[11]=REG(0xf8f02100);
}
static inline u32 ticks(void){u32 t;__asm__ volatile("isb; mrc p15,0,%0,c9,c13,0":"=r"(t)::"memory");return t;}
void benchmark(void){
 volatile u32 *mark=(volatile u32*)0x106f0000;
 u32 n=mark[1];
 mark[2]=0xabc123;
 for(u32 i=0;i<n*10;i++){
  u32 v;
  do{
   for(volatile int delay=0;delay<15;delay++)__asm__ volatile("nop");
   v=mark[16+i%10];
  }while(v<i+1);
  OUT[32768+i]=ticks();
  if(v!=i+1){mark[3]=i+1;break;}
 }
 mark[4]=1;
 for(;;){}
}

