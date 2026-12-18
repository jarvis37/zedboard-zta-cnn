typedef unsigned char byte;
typedef unsigned int u32;
#define OUT ((volatile u32*)0x20000)
#define DATA ((const byte*)0x100000)
typedef struct {int size,c,n,k,stride,pad,w,b,m,e,z;} layer;
static const layer layers[]={
#include "layers.h"
};
__attribute__((naked,section(".entry"))) void _start(void){
 __asm__ volatile("lui sp,0x30\n j test");
}
#include "../SW/apps/test/kernels/tile.m.c"
static void syncjob(void){
 ztaJobDone(1);
 for(unsigned i=0;i<500000;i++)if(ZTAM_GREG(0,REG_DP_READ_INDICATION_AVAIL,0)){
 (void)ZTAM_GREG(0,REG_DP_READ_INDICATION,0);
 unsigned v=ZTAM_GREG(0,REG_DP_READ_INDICATION_PARM,0);
 (void)ZTAM_GREG(0,REG_DP_READ_SYNC,0);
 if(v==1)return;
 }
 OUT[0]=0xdead0001;for(;;){}
}

#include "checks.h"
#define W ((byte*)0x200000)
#define A ((byte*)0x400000+p*pitch)
#define O ((volatile short*)0xA0000)
#define PARAM ((short*)0xB0000)
static void pack(void){
 for(int l=0;l<7;l++){
 const layer *r=layers+l;
 for(int ch=0;ch<r->n;ch++){
 int bias=((const int*)(DATA+r->b))[ch];
 short *a=PARAM+l*1024+(ch/8)*48+ch%8;
 a[0]=bias>>11;a[8]=bias&2047;
 a[16]=r->m&2047;a[24]=(r->m>>11)&2047;a[32]=r->m>>22;
 a[40]=(1<<(r->e-3))+(r->z<<(r->e-2));
 }
 int len=r->k*r->k*r->c, pitch=(len+31)&~31;
 if(l>0&&l<6){
 for(int j=0;j<r->n;j+=8){
 const byte *w=DATA+r->w+j*len;
 u32 *t=(u32*)(W+l*0x40000+j*pitch);
 for(int i=0;i<len;i++){
 for(int h=0;h<8;h+=4){
 const byte *b=w+i+h*len;
 *t++=(b[0]|((u32)b[len]<<8)|((u32)b[2*len]<<16)|((u32)b[3*len]<<24))^0x80808080u;
 }}}
 continue;
 }
 for(int j=0;j<r->n;j+=8)
 for(int i=0;i<pitch;i++)
 for(int z=0;z<8;z++)
 W[l*0x40000+j*pitch+8*i+z]=(i<len&&j+z<r->n)?DATA[r->w+(j+z)*len+(l?i:(i<24?i+i/8:8+9*(i-24)))]-128:0;
 }}
static void run(int l,const byte *src,byte *dst){
 const layer *r=layers+l;
 int s=r->size,c=r->c,k=r->k,n=r->n,d=s/r->stride;
 int pitch=(k*k*c+31)&~31;
 for(int p=0;p<d*d;p+=64){
 if(l==0){
 for(int i=0;i<64;i++){
 const u32 *r=(const u32*)0xc0000+((p+i)>>5)*34+((p+i)&31);
 u32 *a=(u32*)(A+i*32);
 u32 tail=0;
 #pragma GCC unroll 3
 for(int dy=0;dy<3;dy++){
 u32 x=r[0],y=r[1],z=r[2];
 a[2*dy]=x|(y<<24);
 a[2*dy+1]=(y>>8)|(z<<16);
 tail|=(z>>16)<<(dy*8);
 r+=34;
 }
 a[6]=tail;a[7]=0;
 }
 }else if(l==6){
 for(int u=0;u<c;u+=32)for(int z=0;z<8;z++)
 ((u32*)(A+u*64))[z]=((const u32*)(src+u))[z];
 }
 __asm__ volatile("fence rw,rw":::"memory");
 for(int j=0;j<n;j+=8){
 tile_run((unsigned)A,(unsigned)(W+l*0x40000+j*pitch),(l==6?(unsigned)O:(unsigned)(dst+p*n))+j,pitch/32,(unsigned)(PARAM+l*1024+j*6),r->e-2,l==6?16:n,(l==0||l==6)?0:(unsigned)src,s,c,d,r->stride,p/d*r->stride-r->pad);
 }
 }
 syncjob();
 __asm__ volatile(".word 0x500f":::"memory");
 if(l==6){
 for(int i=0;i<10;i++)dst[i]=((byte*)O)[i];
 }
}
void test(void){
 for(int i=0;i<34*34;i++)((u32*)0xc0000)[i]=0;
 pack();ztaInitPcore(zta_pcore_img);
 syncjob();
 unsigned count=OUT[5];
 if(count==0||count>10000){OUT[0]=0xbad00002;for(;;){}}
 volatile byte *res=(volatile byte*)0x600000;
 OUT[0]=0x434e4e00;
 volatile u32 *mark=(volatile u32*)0x6f0000;for(unsigned t=0;t<count;t++){ mark[16]=10*t+1;
 byte *a=(byte*)0x40000,*b=(byte*)0x50000;
 const byte *pixels=(const byte*)0x1000000+3072*t;
 for(int y=0;y<32;y++)for(int x=0;x<32;x++){
 int k=y*32+x;
 ((u32*)0xc0000)[(y+1)*34+x+1]=pixels[k]|(pixels[k+1024]<<8)|(pixels[k+2048]<<16);
 }
 for(int l=0;l<7;l++){
 OUT[1]=t; OUT[2]=l;
 mark[17+l]=10*t+2+l; if(l==6)for(int j=0;j<128;j++){
 int v=32;
 for(int i=0;i<64;i++)v+=a[128*i+j];
 a[j]=v>>6;
 }
 if(l==6)mark[24]=10*t+9;run(l,a,b);
#ifdef VERIFY
 unsigned hash=2166136261u;int dim=layers[l].size/layers[l].stride;
 for(int i=0;i<dim*dim*layers[l].n;i++)hash=(hash^b[i])*16777619u;
 OUT[110+l*10+t]=hash;
 if(hash!=checks[l*10+t]){OUT[3]=hash;OUT[4]=checks[l*10+t];OUT[0]=0xbad00001;for(;;){}}
#endif
 byte *tmp=a;a=b;b=tmp;
 }
 mark[25]=10*t+10;for(int j=0;j<10;j++)res[10*t+j]=a[j];
 OUT[3]=t+1;
 }
 __asm__ volatile("fence rw,rw":::"memory");
 OUT[0]=0xc10dcafe;
 unsigned hash=2166136261u;
 for(unsigned i=0;i<count*3072;i++)hash=(hash^((const byte*)0x1000000)[i])*16777619u;
 OUT[6]=hash;
 hash=2166136261u;
 for(unsigned i=0;i<count*10;i++)hash=(hash^res[i])*16777619u;
 OUT[7]=hash;OUT[8]=1;
 for(;;)__asm__ volatile("nop");
}

