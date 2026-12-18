#include "../../../../SW/base/ztalib.h"
#include "tile.p.img"
>DECLARE_MODULE;
static void tile_run(unsigned a,unsigned w,unsigned o,int count,unsigned params,int shift,int channels,unsigned src,int s,int c,int d,int stride,int y){
 >EXE_LOCKSTEP(tile::start,NUM_PCORE);
 int x0=stride==1?-1:0;
 int xx=x0,yy=y, u=0, rows=64/d;
 for(int t=0;t<count;t++){
 >DTYPE(INT8)PCORE(NUM_PCORE)[*].tile::w[:][:] <= DTYPE(INT8)MEM(w,256)[:];
 if(src){
 >DTYPE(UINT8)PCORE(NUM_PCORE)[:].THREAD[:].tile::x[:] <= PAD(0) DTYPE(UINT8)MEM(src,s,s,c)[yy:stride:yy+(rows-1)*stride][xx:stride:xx+(d-1)*stride][u:u+31];
 u+=32;if(u==c){u=0;xx++;if(xx==x0+3){xx=x0;yy++;}}
 }else{
 >DTYPE(UINT8)PCORE(NUM_PCORE)[:].THREAD[:].tile::x[:] <= DTYPE(UINT8)MEM(a,2048)[:];
 }
 >EXE_LOCKSTEP(tile::mac,NUM_PCORE);
 a+=2048;w+=256;
 }
 >DTYPE(INT16)PCORE(NUM_PCORE)[*].tile::w[0:5][:] <= DTYPE(INT16)MEM(params,48)[:];
 >EXE_LOCKSTEP(tile::finish,NUM_PCORE);
 >EXE_LOCKSTEP(tile::adjust,NUM_PCORE);
 >EXE_LOCKSTEP(tile::low,NUM_PCORE);
 >EXE_LOCKSTEP(tile::scale,NUM_PCORE);
 if(shift==4){
 >EXE_LOCKSTEP(tile::out4,NUM_PCORE);
 }
 if(shift==5){
 >EXE_LOCKSTEP(tile::out5,NUM_PCORE);
 }
 if(shift==6){
 >EXE_LOCKSTEP(tile::out6,NUM_PCORE);
 }
 if(shift==7){
 >EXE_LOCKSTEP(tile::out7,NUM_PCORE);
 }
 >EXE_LOCKSTEP(tile::clamp,NUM_PCORE);
 >EXE_LOCKSTEP(tile::upper,NUM_PCORE);
 >DTYPE(UINT8)MEM(o,64,channels)[:][0:7] <= DTYPE(UINT8)PCORE(NUM_PCORE)[:].THREAD[:].tile::lo[:];
 >BARRIER;
}
