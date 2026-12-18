//----------------------------------------------------------------------------
// Copyright [2014] [Ztachip Technologies Inc]
//
// Author: Vuong Nguyen
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except IN compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to IN writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
//------------------------------------------------------------------------------

#include <stdbool.h>
#include "../../../base/util.h"
#include "../../../base/ztalib.h"
#include "fcn.h"
#include "fcn.p.img"

// Every kernel module must be declared with line below
static volatile uint32_t *_M1=(uint32_t *)0x80001000;
static volatile uint32_t *_M2=(uint32_t *)0x80003400;


extern void mycallback(int parm2);

typedef struct {
   uint32_t coef;
   uint32_t biasHi;
   uint32_t biasLo;   
   uint32_t bot;
   uint32_t top;
   int topcnt;
   int topdim;
   int botcnt;
   int botdim;
   int coeftopcnt;
   int coefbotcnt;
   int dx;
   int top_scale;
   int stream;
   int num_thread;
   int num_pcore;
} RequestFcn;

// Do fully connected layer...

static void innerProduct(void *_p,int pid) {
   RequestFcn *req=(RequestFcn *)_p;
   int index;
   int i,j;
   int npcore,nthread;
   int coeftopcnt;
   int dx2;
   int index2;
   int topfmt=UINT8;
   int botfmt=UINT8;
   int biasfmt=INT16;
   int weightfmt=UINT8;
   
   nthread=req->num_thread;
   coeftopcnt=req->coeftopcnt*IP_CHUNK_SIZE;
   dx2=req->dx*IP_CHUNK_SIZE;

{{int t00=(0),t01=(1),t02=(0),t0=t02,t10=(0),t11=(1),t12=(nthread-1),t1=t12;_M1[(13)]=(4096)*t01;_M1[(14)]=(t0);_M1[(15)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(23)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(5)]=0;_M1[(8)]=1;_M1[(12)]=0;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(88);_M1[(26)]=((t0+1)*(t1+1)*((0)+1));_M1[(19)]=((31|(INT16<<5))|((((0)&((1<<(MCAST_WIDTH-1))-1))+(1<<(MCAST_WIDTH-1)))<<14))|((0)<<8);}{;_M1[(28)]=(req->top_scale);_M1[(19)]=(1034269|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,0,((NUM_PCORE)-1),0,0,0,((nthread)-1),0);
   ztaTaskYield();
   for(i=(pid==0)?0:req->dx;i < req->topcnt;i += 2*req->dx) {
      index2=i*IP_CHUNK_SIZE;
      npcore=req->num_pcore;

{{int t00=(0),t01=(1),t02=((npcore)-1),t0=t02,t10=(0),t11=(1),t12=(nthread-1),t1=t12;_M1[(13)]=(4096)*t01;_M1[(14)]=(t0);_M1[(15)]=((npcore)-t00)*(4096)-1;_M1[(23)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(5)]=(((((8)-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=7;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(72+(0));_M1[(26)]=((t0+1)*(t1+1)*(((1*((((8)-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1032223|((biasfmt)<<5))|((0)<<8);}{int t00=(i),t01=(1),t02=(i+req->dx-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((req->topcnt)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->biasHi)>>((((biasfmt))&1)));;_M1[(19)]=(1036317|((biasfmt)<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
{{int t00=(0),t01=(1),t02=((npcore)-1),t0=t02,t10=(0),t11=(1),t12=(nthread-1),t1=t12;_M1[(13)]=(4096)*t01;_M1[(14)]=(t0);_M1[(15)]=((npcore)-t00)*(4096)-1;_M1[(23)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(5)]=(((((8)-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=7;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(80+(0));_M1[(26)]=((t0+1)*(t1+1)*(((1*((((8)-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1032223|((biasfmt)<<5))|((0)<<8);}{int t00=(i),t01=(1),t02=(i+req->dx-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((req->topcnt)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->biasLo)>>((((biasfmt))&1)));;_M1[(19)]=(1036317|((biasfmt)<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,4,((npcore)-1),0,0,0,((nthread)-1),0);
      ztaTaskYield();
   
      // Do innerproduct. This is a memory bound operation
         
      for(j=0,index=0;j < req->botcnt;j+=IP_CHUNK_SIZE,index++) {

{{int t00=(0),t01=(1),t02=(req->num_pcore-1),t0=t02,t10=(0),t11=(1),t12=(nthread-1),t1=t12;_M1[(6)]=(4096)*t01;_M1[(7)]=(t0);_M1[(11)]=((4)-t00)*(4096)-1;_M1[(22)]=t00*(4096);_M1[(13)]=(256)*t11;_M1[(14)]=(t1);_M1[(15)]=((256)-t10)*(256)-1;_M1[(23)]=t10*(256);_M1[(17)]=((((IP_CHUNK_SIZE-1)-(0)+(1))/(1))-1);_M1[(16)]=(8)*(1);_M1[(18)]=63;_M1[(24)]=0;_M1[(5)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=63;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(0+(0)*(8)+(0));_M1[(26)]=((t0+1)*(t1+1)*(((1*(((IP_CHUNK_SIZE-1)-(0)+(1))/(1))*(((VECTOR_WIDTH-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1032223|((weightfmt)<<5))|((0)<<8);}{int t00=(index),t01=(1),t02=(index),t0=(t02-t00),t10=(index2),t11=(1),t12=(index2+dx2-1),t1=(t12-t10);_M1[(16)]=(1*(coeftopcnt))*t01;_M1[(17)]=(t0);_M1[(18)]=((req->coefbotcnt)-t00)*(1*(coeftopcnt))-1;_M1[(24)]=t00*(1*(coeftopcnt));_M1[(8)]=((1)*t11);_M1[(5)]=(t1);_M1[(12)]=((coeftopcnt)-1-t10);_M1[(25)]=t10*(1);int tbar=t00*(1*(coeftopcnt))+t10*(1)+0;_M1[(4)]=tbar+((req->coef)>>((((weightfmt))&1)));;_M1[(19)]=(1036317|((weightfmt)<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((2)>=0)?1:0,(2)&(3),(0));}
{{int t00=(0),t01=(1),t02=(0),t0=t02;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((npcore)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(5)]=(((((8)-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=7;_M1[(25)]=0;_M1[(4)]=t00*(4096)+(8+(0))+(1<<(11+REGISTER_DEPTH));_M1[(26)]=((t0+1)*(((1*((((8)-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=((31|((botfmt)<<5))|((((0)&((1<<(MCAST_WIDTH-1))-1))+(1<<(MCAST_WIDTH-1)))<<14))|((0)<<8);}{int t00=(j),t01=(1),t02=(j+IP_CHUNK_SIZE-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((req->botcnt)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->bot)>>((((botfmt))&1)));;_M1[(19)]=(1036317|((botfmt)<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((1)>=0)?1:0,(1)&(3),(0));}
;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,18,((npcore)-1),0,0,0,((nthread)-1),0);
         if((j+IP_CHUNK_SIZE) >= req->botcnt) {
;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,34,((npcore)-1),0,0,0,((nthread)-1),0);
{{int t00=(i),t01=(1),t02=(i+req->dx-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((req->topcnt)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->top)>>((((topfmt))&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|((topfmt)<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=((req->num_pcore)-1),t0=t02,t10=(0),t11=(1),t12=(nthread-1),t1=t12;_M1[(13)]=(4096)*t01;_M1[(14)]=(t0);_M1[(15)]=((req->num_pcore)-t00)*(4096)-1;_M1[(23)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(5)]=(((((8)-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=7;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(64+(0));_M1[(19)]=(1032221|((topfmt)<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((0)>=0)?1:0,(0)&(3),(0));}
         }
         ztaTaskYield();
      }
   }
}

typedef struct {
   int topcnt;
   int topdim;
   int botcnt;
   int botdim;
   int ksz;
   int stride;
   uint32_t top;
   uint32_t bot;
   int output_shift;
   uint32_t stream;
} RequestPool;

// Do pooling layer

static void pooling(void *_p,int pid) {
   RequestPool *req=(RequestPool *)_p;
   int i,j;
   int from,to;
   int np; 
   int fmt=UINT8;
   int botsz;
   int cnt,step,nt;

   np=NUM_PCORE;
   cnt=req->topcnt;
   botsz=req->botdim*req->botdim;
   step=NUM_THREAD_PER_CORE*VECTOR_WIDTH*np;
   
   if(pid==0) {
      from=0;
      to=cnt/2;
   } else {
      from=cnt/2;
      to=cnt;
   }
{{int t00=(0),t01=(1),t02=(0),t0=t02,t10=(0),t11=(1),t12=(15),t1=t12;_M1[(13)]=(4096)*t01;_M1[(14)]=(t0);_M1[(15)]=((np)-t00)*(4096)-1;_M1[(23)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(5)]=0;_M1[(8)]=1;_M1[(12)]=0;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(72);_M1[(26)]=((t0+1)*(t1+1)*((0)+1));_M1[(19)]=((31|(INT16<<5))|((((0)&((1<<(MCAST_WIDTH-1))-1))+(1<<(MCAST_WIDTH-1)))<<14))|((0)<<8);}{;_M1[(28)]=(req->output_shift);_M1[(19)]=(1034269|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,40,((np)-1),0,0,0,(15),0);
   ztaTaskYield();
 
   for(i=from;i < to;i+=step) {
      nt=NUM_THREAD_PER_CORE;

      for(j=0;j < botsz;j += POOL_BOT_SIZE) {

{{int t00=(0),t01=(1),t02=((np-1)),t0=t02,t10=(0),t11=(1),t12=((nt-1)),t1=t12,t20=(0),t21=(1),t22=((VECTOR_WIDTH-1)),t2=t22,t30=(0),t31=(1),t32=(((8)-1)),t3=t32;_M1[(6)]=(1*((nt-1)+1)*((VECTOR_WIDTH-1)+1)*(((8)-1)+1))*t01;_M1[(7)]=(t0);_M1[(11)]=(((np-1)+1)-t00)*(1*((nt-1)+1)*((VECTOR_WIDTH-1)+1)*(((8)-1)+1))-1;_M1[(22)]=t00*(1*((nt-1)+1)*((VECTOR_WIDTH-1)+1)*(((8)-1)+1));_M1[(13)]=(1*((VECTOR_WIDTH-1)+1)*(((8)-1)+1))*t11;_M1[(14)]=(t1);_M1[(15)]=(((nt-1)+1)-t10)*(1*((VECTOR_WIDTH-1)+1)*(((8)-1)+1))-1;_M1[(23)]=t10*(1*((VECTOR_WIDTH-1)+1)*(((8)-1)+1));_M1[(16)]=(1*(((8)-1)+1))*t21;_M1[(17)]=(t2);_M1[(18)]=(((VECTOR_WIDTH-1)+1)-t20)*(1*(((8)-1)+1))-1;_M1[(24)]=t20*(1*(((8)-1)+1));_M1[(8)]=((1)*t31);_M1[(5)]=(t3);_M1[(12)]=((((8)-1)+1)-1-t30);_M1[(25)]=t30*(1);int tbar=t00*(1*((nt-1)+1)*((VECTOR_WIDTH-1)+1)*(((8)-1)+1))+t10*(1*((VECTOR_WIDTH-1)+1)*(((8)-1)+1))+t20*(1*(((8)-1)+1))+t30*(1)+0;_M1[(4)]=tbar+(((0))>>((((fmt))&1)));;_M1[(26)]=((t0+1)*(t1+1)*(t2+1)*(t3+1)*((0)+1));_M1[(19)]=(1034271|((fmt)<<5))|((0)<<8);}{int t00=(i),t01=(1),t02=(i+VECTOR_WIDTH*np*nt-1),t0=(t02-t00),t10=(j),t11=(1),t12=(j+POOL_BOT_SIZE-1),t1=(t12-t10);_M1[(16)]=(1*(botsz))*t01;_M1[(17)]=(t0);_M1[(18)]=((cnt)-t00)*(1*(botsz))-1;_M1[(24)]=t00*(1*(botsz));_M1[(8)]=((1)*t11);_M1[(5)]=(t1);_M1[(12)]=((botsz)-1-t10);_M1[(25)]=t10*(1);int tbar=t00*(1*(botsz))+t10*(1)+0;_M1[(4)]=tbar+((req->bot)>>((((fmt))&1)));;_M1[(19)]=(1036317|((fmt)<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),((DP_CONDITION_SRAM_FLUSH)|0));}{{int t00=(0),t01=(1),t02=(np-1),t0=t02,t10=(0),t11=(1),t12=(nt-1),t1=t12;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((np)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(6)]=(256)*t11;_M1[(7)]=(t1);_M1[(11)]=((256)-t10)*(256)-1;_M1[(22)]=t10*(256);_M1[(5)]=(((((8)-1)-(0)+(1))/(1))-1);_M1[(8)]=(8)*(1);_M1[(12)]=63;_M1[(25)]=0;_M1[(14)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(13)]=(1)*(1);_M1[(15)]=63;_M1[(23)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(0+(0)*(8)+(0));_M1[(26)]=((t0+1)*(t1+1)*(((1*((((8)-1)-(0)+(1))/(1))*(((VECTOR_WIDTH-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1033247|((fmt)<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=((np-1)),t0=t02,t10=(0),t11=(1),t12=((nt-1)),t1=t12,t20=(0),t21=(1),t22=((VECTOR_WIDTH-1)),t2=t22,t30=(0),t31=(1),t32=(((8)-1)),t3=t32;_M1[(16)]=(1*((nt-1)+1)*((VECTOR_WIDTH-1)+1)*(((8)-1)+1))*t01;_M1[(17)]=(t0);_M1[(18)]=(((np-1)+1)-t00)*(1*((nt-1)+1)*((VECTOR_WIDTH-1)+1)*(((8)-1)+1))-1;_M1[(24)]=t00*(1*((nt-1)+1)*((VECTOR_WIDTH-1)+1)*(((8)-1)+1));_M1[(6)]=(1*((VECTOR_WIDTH-1)+1)*(((8)-1)+1))*t11;_M1[(7)]=(t1);_M1[(11)]=(((nt-1)+1)-t10)*(1*((VECTOR_WIDTH-1)+1)*(((8)-1)+1))-1;_M1[(22)]=t10*(1*((VECTOR_WIDTH-1)+1)*(((8)-1)+1));_M1[(13)]=(1*(((8)-1)+1))*t21;_M1[(14)]=(t2);_M1[(15)]=(((VECTOR_WIDTH-1)+1)-t20)*(1*(((8)-1)+1))-1;_M1[(23)]=t20*(1*(((8)-1)+1));_M1[(8)]=((1)*t31);_M1[(5)]=(t3);_M1[(12)]=((((8)-1)+1)-1-t30);_M1[(25)]=t30*(1);int tbar=t00*(1*((nt-1)+1)*((VECTOR_WIDTH-1)+1)*(((8)-1)+1))+t10*(1*((VECTOR_WIDTH-1)+1)*(((8)-1)+1))+t20*(1*(((8)-1)+1))+t30*(1)+0;_M1[(4)]=tbar+(((0))>>((((fmt))&1)));;_M1[(19)]=(1034269|((fmt)<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(DP_CONDITION_SRAM_FLUSH));}
;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,44,((np)-1),0,0,0,(15),0);
         ztaTaskYield();       
      }
;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,62,((np)-1),0,0,0,(15),0);
      ztaTaskYield();
      
      // Output results...
        
{{int t00=(i),t01=(1),t02=(i+VECTOR_WIDTH*np*nt-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((cnt)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->top)>>((((fmt))&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|((fmt)<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(np-1),t0=t02,t10=(0),t11=(1),t12=(nt-1),t1=t12;_M1[(13)]=(4096)*t01;_M1[(14)]=(t0);_M1[(15)]=((np)-t00)*(4096)-1;_M1[(23)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(5)]=(((((8)-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=7;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(64+(0));_M1[(19)]=(1032221|((fmt)<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((0)>=0)?1:0,(0)&(3),(0));}
   }
}

// Do concantenation layer...
// Pretty straightforward, concatenate tensor data together

void kernel_concatenate_exe(
   unsigned int _req_id,
   int _cnt,
   unsigned int *_src,
   int *_copySize,
   unsigned int *_spu,
   unsigned int *_dest
) 
{
   int i,cnt,idx;
   uint32_t spu,src,dest;
   int copySize;
   int len,remain;
   int fmt=UINT8;

   ztaInitPcore(zta_pcore_img);

   cnt=_cnt;
   for(i=0;i < cnt;i++) {
      src=_src[i];
      copySize=_copySize[i];
      spu=_spu[i];
      dest=_dest[i];
      if(spu) {
         // Load stream processor code
         ztaInitStream(spu);
      }
      remain=copySize;
      idx=0;
      while(remain > 0) {
         len=remain;
         len=ROUND(len,VECTOR_WIDTH);
         if(len > CONCATENATE_BUFSZ)
            len=CONCATENATE_BUFSZ;
{{int t00=(0),t01=(1),t02=(0),t0=t02;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(5)]=((((len-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=1599;_M1[(25)]=0;_M1[(4)]=t00*(4096)+(8+(0))+(1<<(11+REGISTER_DEPTH));_M1[(26)]=((t0+1)*(((1*(((len-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1032223|((fmt)<<5))|((0)<<8);}{int t00=(idx),t01=(1),t02=(idx+len-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((67108864)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((src)>>((((fmt))&1)));;_M1[(19)]=(1036317|((fmt)<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
;ZTAM_GREG(0,5,0)=(0+(15<<3));
         if(spu) {
{{int t00=(idx),t01=(1),t02=(idx+len-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((copySize)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((dest)>>((((fmt))&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|((fmt)<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(0),t0=t02;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(5)]=((((len-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=1599;_M1[(25)]=0;_M1[(4)]=t00*(4096)+(8+(0))+(1<<(11+REGISTER_DEPTH));_M1[(19)]=(1032221|((fmt)<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((0)>=0)?1:0,(0)&(3),(0));}
         } else {
{{int t00=(idx),t01=(1),t02=(idx+len-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((copySize)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((dest)>>((((fmt))&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|((fmt)<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(0),t0=t02;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(5)]=((((len-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=1599;_M1[(25)]=0;_M1[(4)]=t00*(4096)+(8+(0))+(1<<(11+REGISTER_DEPTH));_M1[(19)]=(1032221|((fmt)<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
         }
;ZTAM_GREG(0,5,0)=(0+(15<<3));
         idx += len;
         remain -= len;
      }
   }
   ztaJobDone(_req_id);
}

// Do logistic layer

void kernel_logistic_exe(
   unsigned int _req_id,
   int _copySize,
   unsigned int _src,
   unsigned int _dest,
   unsigned int _spu
) {
   int i,cnt,idx;
   uint32_t src,dest;
   int copySize;
   int len,remain;
   int fmt=UINT8;

   ztaInitPcore(zta_pcore_img);
   ztaInitStream(_spu);
   
   copySize=_copySize;
   src=_src;
   dest=_dest;

   remain=copySize;
   idx=0;
   while(remain > 0) {
      len=remain;
      len=ROUND(len,VECTOR_WIDTH);
      if(len > CONCATENATE_BUFSZ)
         len=CONCATENATE_BUFSZ;
{{int t00=(0),t01=(1),t02=(0),t0=t02;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(5)]=((((len-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=1599;_M1[(25)]=0;_M1[(4)]=t00*(4096)+(8+(0))+(1<<(11+REGISTER_DEPTH));_M1[(26)]=((t0+1)*(((1*(((len-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1032223|((fmt)<<5))|((0)<<8);}{int t00=(idx),t01=(1),t02=(idx+len-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((67108864)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((src)>>((((fmt))&1)));;_M1[(19)]=(1036317|((fmt)<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((1)>=0)?1:0,(1)&(3),(0));}
;ZTAM_GREG(0,5,0)=(0+(15<<3));
{{int t00=(idx),t01=(1),t02=(idx+len-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((copySize)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((dest)>>((((fmt))&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|((fmt)<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(0),t0=t02;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(5)]=((((len-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=1599;_M1[(25)]=0;_M1[(4)]=t00*(4096)+(8+(0))+(1<<(11+REGISTER_DEPTH));_M1[(19)]=(1032221|((fmt)<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((0)>=0)?1:0,(0)&(3),(0));}
;ZTAM_GREG(0,5,0)=(0+(15<<3));
      idx += len;
      remain -= len;
   }
   ztaJobDone(_req_id);
}

// Process fully-connected layer request from host

void kernel_innerProduct_exe(
   unsigned int _req_id,
   unsigned int _coef,
   unsigned int _biasHi,
   unsigned int _biasLo,
   unsigned int _bot,
   unsigned int _top,
   int _topcnt,
   int _botcnt,
   int _coeftopcnt,
   int _coefbotcnt,
   unsigned int _stream,
   int _top_scale,
   int _num_pcore,
   int _num_thread
)
{
   RequestFcn req;

   ztaInitPcore(zta_pcore_img);
   ztaInitStream(_stream);

   req.coef=_coef;
   req.biasHi=_biasHi;
   req.biasLo=_biasLo;
   req.bot=_bot;
   req.top=_top;
   req.topcnt=_topcnt;
   req.botcnt=_botcnt;
   req.coeftopcnt=_coeftopcnt;
   req.coefbotcnt=_coefbotcnt;
   req.stream=_stream;
   req.top_scale=_top_scale;
   req.num_pcore=_num_pcore;
   req.num_thread=_num_thread;
   req.dx=req.num_pcore*req.num_thread*VECTOR_WIDTH;

   ztaDualHartExecute(innerProduct,&req);

   ztaJobDone(_req_id);
}

// Process pooling layer request from host

void kernel_Pooling_exe(
   unsigned int _req_id,
   unsigned int _bot,
   unsigned int _top,
   int _ksz,
   int _stride,
   int _topcnt,
   int _topdim,
   int _botcnt,
   int _botdim,
   unsigned int _stream,
   int _output_shift
)
{
   RequestPool req;

   ztaInitPcore(zta_pcore_img);
   ztaInitStream(_stream);

   req.bot=_bot;
   req.top=_top;
   req.ksz=_ksz;
   req.stride=_stride;
   req.topcnt=_topcnt;
   req.topdim=_topdim;
   req.botcnt=_botcnt;
   req.botdim=_botdim;
   req.stream=_stream;
   req.output_shift=_output_shift;

   ztaDualHartExecute(pooling,&req);

   ztaJobDone(_req_id);
}

