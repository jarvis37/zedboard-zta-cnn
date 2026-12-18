import sys,subprocess,time
from pathlib import Path as P
import numpy as np
mode=sys.argv[1]
if mode not in ('1','2','4','4opt','4pool'):raise ValueError('choose 1, 2, 4 4opt or 4pool')
cores=int(mode[0])
B=16*cores
n=int(sys.argv[2])
if not 1<=n<=10000:raise ValueError('bad n')
tag=mode+'_'+str(n)
kernel=P('SW/apps/test/kernels/tile.m.c')
s=kernel.read_text().replace('NUM_PCORE',str(cores)).replace('2048',str(32*B)).replace('64',str(B)).replace('int stride,int y','int stride,int y,int off').replace('x0=stride==1?-1:0','x0=off+(stride==1?-1:0)')
kernel.with_name('scale.m.c').write_text(s)
c=P('firmware/validate.c').read_text().replace('tile.m.c','scale.m.c').replace('p+=64',f'p+={B}').replace('i<64;i++){\n const u32',f'i<{B};i++){{\n const u32').replace('A+u*64',f'A+u*{B}').replace('src,s,c,d,r->stride,p/d*r->stride-r->pad','src,s,c,d>'+str(B)+'?'+str(B)+':d,r->stride,p/d*r->stride-r->pad,p%d*r->stride')
if 'opt' in mode:
 c=c.replace('for(int j=0;j<128;j++){\n int v=32;\n for(int i=0;i<64;i++)v+=a[128*i+j];\n a[j]=v>>6;', '''for(int j=0;j<128;j+=4){
 u32 lo=0x200020,hi=lo;
 for(int i=0;i<64;i++){
 u32 x=*(u32*)(a+128*i+j);
 lo+=x&0xff00ff;hi+=(x>>8)&0xff00ff;
 }
 *(u32*)(a+j)=((lo>>6)&0xff00ff)|(((hi>>6)&0xff00ff)<<8);''')
 c=c[:c.index(' for(int y=0;y<32;y++)for(int x=0;x<32;x++){')]+''' for(int y=0;y<32;y++)for(int x=0;x<32;x+=4){
 const u32 *rgb=(const u32*)(pixels+y*32+x);
 u32 r=rgb[0],g=rgb[256],blue=rgb[512];
 u32 *pad=(u32*)0xc0000+(y+1)*34+x+1;
 #pragma GCC unroll 4
 for(int z=0;z<4;z++){
 pad[z]=(r&255)|((g&255)<<8)|((blue&255)<<16);
 r>>=8;g>>=8;blue>>=8;
 }
 }
'''+c[c.index(' for(int l=0;l<7;l++){\n OUT[1]'):]
if mode=='4pool':
 c=c[:c.index('for(int j=0;j<128;j++){')]+'''for(int j=0;j<128;j+=16){
 u32 lo[4]={0x200020,0x200020,0x200020,0x200020};
 u32 hi[4]={0x200020,0x200020,0x200020,0x200020};
 #pragma GCC unroll 1
 for(int i=0;i<64;i++){
 #pragma GCC unroll 4
 for(int k=0;k<4;k++){
 u32 x=*(u32*)(a+128*i+j+k*4);
 lo[k]+=x&0xff00ff;hi[k]+=(x>>8)&0xff00ff;
 }
 }
 for(int k=0;k<4;k++)*(u32*)(a+j+k*4)=((lo[k]>>6)&0xff00ff)|(((hi[k]>>6)&0xff00ff)<<8);
 }
 '''+c[c.index('if(l==6)mark[24]'):]
 c=c.replace(' __asm__ volatile(".word 0x500f"', ' if(l>=5)__asm__ volatile(".word 0x500f"')
P('firmware/scale.c').write_text(c)
P('firmware/scale.ps1').write_text(P('firmware/validate.ps1').read_text().replace('validate.','scale.'))
subprocess.run(['powershell','-ExecutionPolicy','Bypass','-File','scale.ps1'],cwd='firmware',check=True,stdout=subprocess.DEVNULL)
P(tag+'.bin').write_bytes(P('firmware/scale.bin').read_bytes())
P('subset.bin').write_bytes(P('pixels.bin').read_bytes()[:3072*n])
t=P('quiet.tcl').read_text().replace('set n 10000','set n '+str(n)).replace('pixels.bin','subset.bin').replace('quiet_scores',tag+'_scores').replace('quiet_ticks',tag+'_ticks').replace('firmware/validate','firmware/scale').replace('305000',str(int(1000+n*145/cores))).replace('305 s','for completion')
P('scale.tcl').write_text(t)
import hashlib
for f,expected in [('zed_zta.bit','c2155fcdc21c0c0d74d681d5cf566c19fafc30f9d4696e2cb12b136383ebaf53'),('model.bin','e140980e6a5cb9653f99065fc69c0c2c83f052ab21fc836618c1c4a3ad539cce')]:
 if hashlib.sha256(P(f).read_bytes()).hexdigest()!=expected:raise ValueError('Unexpected '+f)
with open(tag+'.log','w') as f:subprocess.run([r'S:\Xilinx\2025.2\Vitis\bin\xsdb.bat','scale.tcl'],stdout=f,stderr=-2,check=True,timeout=120+n*.23)
a=np.fromfile(tag+'_scores.bin','u1')
ref=np.fromfile('reference.bin','u1')[:n*10]
ticks=np.fromfile(tag+'_ticks.bin','<u4').reshape(n,10)
ms=np.diff(ticks,axis=1)/666666.667
print(tag,'errors',np.sum(a!=ref),'ms',ms.sum(1).mean(),ms.mean(0),flush=True)
assert np.array_equal(a,ref)
