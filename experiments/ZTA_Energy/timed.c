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
 for(u32 i=0;i<4096;i++)tt[i]=(i<<20)|((i<512 && i!=262)?0x1c0e:0xc02);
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
typedef struct {int size,c,n,k,stride,pad,w,b,m,e,z;} layer;
static const layer layers[]={
#include "layers.h"
};
static int16_t weights[300000] __attribute__((aligned(64)));
static int16_t patch[32*1152] __attribute__((aligned(64)));
static byte buf[2][32768] __attribute__((aligned(64)));
static void pack(void){
 int at=0;
 for(int l=0;l<7;l++){
 const layer *r=layers+l; int len=r->c*r->k*r->k;
 for(int j=0;j<r->n;j+=8)
 for(int i=0;i<((len+3)&~3);i++)
 for(int z=0;z<8;z++)
 weights[at++]=(j+z<r->n&&i<len)?MODEL[r->w+(j+z)*len+i]-128:0;
 }}
static void conv(const layer *r,const byte *src,byte *dst,const int16_t *w){
 int s=r->size,d=s/r->stride,n=r->n,k=r->k,c=r->c;
 int len=(k*k*c+3)&~3;
 for(int base=0;base<d*d;base+=32){
 int rows=(d*d==1)?4:32;
 for(int p=base;p<base+rows;p+=4){
 for(int t=0;t<4;t++){
 int16_t *a=patch+(p-base+t)*len;
 int y=(p+t)/d*r->stride-r->pad,x=(p+t)%d*r->stride-r->pad;
 for(int v=0;v<k;v++)for(int h=0;h<k;h++){
 if((unsigned)(y+v)<s&&(unsigned)(x+h)<s){
 const byte *q=src+((y+v)*s+x+h)*c;
 if(c==3){a[0]=q[0];a[1]=q[1];a[2]=q[2];}
 else for(int i=0;i<c;i+=8)vst1q_s16(a+i,vreinterpretq_s16_u16(vmovl_u8(vld1_u8(q+i))));
 }else for(int i=0;i<c;i++)a[i]=0;
 a+=c;
 }
 if(c==3)*a=0;
 }
 }
 for(int j=0;j<n;j+=8){
 for(int p=base;p<base+rows;p+=4){
 const int16_t *q0=patch+(p-base)*len;
 int32x4_t acc[8];
 for(int i=0;i<8;i++)acc[i]=vdupq_n_s32(0);
 const int16_t *wp=w+j*len;
 for(int i=0;i<len;i+=4){
 int16x4_t a=vld1_s16(q0+0*len+i),b=vld1_s16(q0+1*len+i),g=vld1_s16(q0+2*len+i),h=vld1_s16(q0+3*len+i);
 #define STEP(L) {int16x8_t w8=vld1q_s16(wp);wp+=8;\
 acc[0]=vmlal_lane_s16(acc[0],vget_low_s16(w8),a,L);acc[1]=vmlal_lane_s16(acc[1],vget_high_s16(w8),a,L);\
 acc[2]=vmlal_lane_s16(acc[2],vget_low_s16(w8),b,L);acc[3]=vmlal_lane_s16(acc[3],vget_high_s16(w8),b,L);\
 acc[4]=vmlal_lane_s16(acc[4],vget_low_s16(w8),g,L);acc[5]=vmlal_lane_s16(acc[5],vget_high_s16(w8),g,L);\
 acc[6]=vmlal_lane_s16(acc[6],vget_low_s16(w8),h,L);acc[7]=vmlal_lane_s16(acc[7],vget_high_s16(w8),h,L);}
 STEP(0) STEP(1) STEP(2) STEP(3)
 }
 int32_t sums[32];
 for(int i=0;i<8;i++)vst1q_s32(sums+i*4,acc[i]);
 for(int t=0;t<4&&p+t<d*d;t++)for(int z=0;z<8&&z+j<n;z++){
 int sum=sums[t*8+z]+((const int*)(MODEL+r->b))[j+z];
 int hi=(int)(((int64_t)sum*r->m)>>32);
 int val=((hi+(1<<(r->e-2)))>>(r->e-1))+r->z;
 dst[(p+t)*n+j+z]=val<0?0:val>255?255:val;
 }
 }
 }
}
}
void benchmark(void){
 u32 count=OUT[5];OUT[0]=0x434e4e00;
 u32 start=ticks();pack();OUT[12]=ticks()-start;
 for(u32 t=0;t<count;t++){
 u32 pre=ticks(); const byte *im=PIX+3072*t;
 for(int i=0;i<1024;i++)for(int c=0;c<3;c++)buf[0][3*i+c]=im[1024*c+i];
 OUT[32768+9*t]=ticks()-pre; int at=0;
 for(int l=0;l<7;l++){
 OUT[2]=l;
 const layer *r=layers+l;
 byte *a=buf[l&1];
 if(l==6){u32 pool=ticks();for(int j=0;j<128;j++){
 int v=32;for(int i=0;i<64;i++)v+=a[i*128+j];a[j]=v>>6;
 }
 OUT[32768+9*t+7]=ticks()-pool;} u32 before=ticks();
 conv(r,a,buf[1-(l&1)],weights+at);
 OUT[32768+9*t+l+1+(l==6)]=ticks()-before;
 at+=((r->n+7)&~7)*((r->c*r->k*r->k+3)&~3);
 }
 for(int j=0;j<10;j++)RES[t*10+j]=buf[1][j];
 OUT[3]=t+1;
 }
 __asm__ volatile("dsb sy":::"memory");OUT[0]=0xc10dcafe;
 u32 h=2166136261u;
 for(u32 i=0;i<count*3072;i++)h=(h^PIX[i])*16777619u;
 OUT[6]=h;h=2166136261u;
 for(u32 i=0;i<count*10;i++)h=(h^RES[i])*16777619u;
 OUT[7]=h;OUT[8]=1;for(;;){}
}

