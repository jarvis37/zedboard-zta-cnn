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
static void conv(const layer *l,const byte *src,byte *dst){
 int s=l->size,c=l->c,k=l->k;
 for(int y=0;y<s;y+=l->stride)
 for(int x=0;x<s;x+=l->stride){
 const byte *w=DATA+l->w;
 for(int j=0;j<l->n;j++){
 int sum=((const int*)(DATA+l->b))[j];
 for(int r=0;r<k;r++){
 int row=y+r-l->pad;
 if((unsigned)row>=s){w+=k*c;continue;}
 for(int h=0;h<k;h++){
 int col=x+h-l->pad;
 if((unsigned)col>=s){w+=c;continue;}
 const byte *a=src+(row*s+col)*c;
 for(int i=0;i<c;i++)sum+=a[i]*((int)*w++-128);
 }}
 int hi;
 __asm__("mulh %0,%1,%2":"=r"(hi):"r"(sum),"r"(l->m));
 int val=((hi+(1<<(l->e-2)))>>(l->e-1))+l->z;
 *dst++=val<0?0:val>255?255:val;
 }}}
#include "../SW/apps/test/kernels/first.m.c"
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
static void first_layer(const byte *src,byte *dst){
 volatile short *a=(short*)0x80000,*w=(short*)0x82000,*o=(short*)0x84000;
 for(int p=0;p<1024;p+=64){
 short *partial=(short*)0x86000;
 for(int part=0;part<2;part++){
 for(int i=0;i<64;i++)for(int k=0;k<27;k++){
 int y=(p+i)/32+k/9-1,x=(p+i)%32+k/3%3-1;
 a[27*i+k]=(unsigned)x<32 && (unsigned)y<32?((src[(y*32+x)*3+k%3]>>(4*part))&15):0;
 }
 for(int j=0;j<32;j+=8){
 for(int k=0;k<27;k++)for(int h=0;h<8;h++)w[8*k+h]=DATA[576+(j+h)*27+k]-128;
 __asm__ volatile("fence rw,rw":::"memory");
 first_run(0x80000,0x82000,0x84000);
 syncjob();
 __asm__ volatile(".word 0x500f":::"memory");
 for(int i=0;i<512;i++){
 int idx=j*64+i;
 if(!part){partial[idx]=o[i];continue;}
 int sum=partial[idx]+16*(int)o[i];
 int ch=j+i%8;
 sum+=((const int*)(DATA+1452))[ch];
 int hi;
 __asm__("mulh %0,%1,%2":"=r"(hi):"r"(sum),"r"(1085817362));
 int v=(hi+32)>>6;
 dst[(p+i/8)*32+ch]=v<0?0:v>255?255:v;
 }
 }
 }
}
}
void test(void){
 ztaInitPcore(zta_pcore_img);
 syncjob();
 unsigned bad=0;
 OUT[0]=0x434e4e00;
 for(int t=0;t<10;t++){
 byte *a=(byte*)0x40000,*b=(byte*)0x50000;
 const byte *bmp=DATA+297552+3126*t+54;
 for(int y=0;y<32;y++)for(int x=0;x<32;x++)for(int j=0;j<3;j++)
 a[(32*y+x)*3+j]=bmp[((31-y)*32+x)*3+2-j];
 for(int l=0;l<7;l++){
 OUT[1]=t; OUT[2]=l;
 if(l==6)for(int j=0;j<128;j++){
 int v=32;
 for(int i=0;i<64;i++)v+=a[128*i+j];
 a[j]=v>>6;
 }
 if(l==0)first_layer(a,b);else conv(&layers[l],a,b);byte *tmp=a;a=b;b=tmp;
 }
 for(int j=0;j<10;j++){
 OUT[4+t*10+j]=a[j];
 if(a[j]!=DATA[328812+t*10+j])bad++;
 }
 OUT[3]=bad;
 }
 OUT[0]=bad?0xbad00bad:0xc10dcafe;
 for(;;)__asm__ volatile("nop");
}
