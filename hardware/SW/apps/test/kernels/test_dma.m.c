//----------------------------------------------------------------------------
// Copyright [2014] [Ztachip Technologies Inc]
//
// Author: Vuong Nguyen
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except INBUF compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to INBUF writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
//------------------------------------------------------------------------------

#include <stdbool.h>
#include <stdlib.h>
#include <stdio.h>
#include <assert.h>
#include "../../../../SW/base/ztalib.h"
#include "../../../../SW/src/soc.h"
#include "test_dma.p.img"

// Every kernel module must be declared with line below
static volatile uint32_t *_M1=(uint32_t *)0x80001000;
static volatile uint32_t *_M2=(uint32_t *)0x80003400;


int8_t INBUF[2*1024+256];

int8_t OUTBUF[2*1024+256];

static int SEED=0;

// ---------------
// Suite of tests to test various memory transfer scenario in different vector
// width
//-----------------

typedef struct {
   uint32_t in_p;
   uint32_t out_p;
   int len;
} REQUEST;

//------------------------------
// Test DDR<->PCORE transfers of INT8 data in vector mode
//------------------------------

#if 1
static void dma_1_1(void *_p,int pid) {
   REQUEST *req=(REQUEST *)_p;
   uint32_t from,to;
   int sz;
   int i;

   if(pid==0) {
      from=0;
      to=req->len/2-1;
   } else {
      from=req->len/2;
      to=req->len-1;
   }
   sz = NUM_PCORE*NUM_THREAD_PER_CORE*VECTOR_WIDTH;

   for(i=from;i <= to;i += sz) {
{{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(15),t1=t12;_M1[(13)]=(4096)*t01;_M1[(14)]=(t0);_M1[(15)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(23)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(5)]=(((((8)-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=7;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(0+(0));_M1[(26)]=((t0+1)*(t1+1)*(((1*((((8)-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1032223|(INT8<<5))|((0)<<8);}{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->in_p)>>(((INT8)&1)));;_M1[(19)]=(1036317|(INT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,0,((NUM_PCORE)-1),0,0,0,(15),0);

      ztaTaskYield();

{{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->out_p)>>(((INT8)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|(INT8<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(15),t1=t12;_M1[(13)]=(4096)*t01;_M1[(14)]=(t0);_M1[(15)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(23)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(5)]=(((((8)-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=7;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(8+(0));_M1[(19)]=(1032221|(INT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
   }
;ZTAM_GREG(0,5,0)=(0+(15<<3));
} 

//------------------------------
// Test DDR<->PCORE transfers of INT8 data in scalar mode
//------------------------------

static void dma_1_2(void *_p,int pid) {
   REQUEST *req=(REQUEST *)_p;
   uint32_t from,to;
   int sz;
   int i;

   if(pid==0) {
      from=0;
      to=req->len/2-1;
   } else {
      from=req->len/2;
      to=req->len-1;
   }
   sz = NUM_PCORE*NUM_THREAD_PER_CORE*VECTOR_WIDTH;

   for(i=from;i <= to;i += sz) {


{{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(1),t1=t12,t20=(0),t21=(1),t22=(7),t2=t22;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(13)]=(256*8)*t11;_M1[(14)]=(t1);_M1[(15)]=((256*8)-t10)*(256*8)-1;_M1[(23)]=t10*(256*8);_M1[(8)]=(256)*t21;_M1[(5)]=(t2);_M1[(12)]=((256)-t20)*(256)-1;_M1[(25)]=t20*(256);_M1[(7)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(6)]=(1)*(1);_M1[(11)]=7;_M1[(22)]=0;_M1[(4)]=t20*(256)+t10*(256*8)+t00*(4096)+(0+(0));_M1[(26)]=((t0+1)*(t1+1)*(t2+1)*(((1*(((VECTOR_WIDTH-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1032223|(INT8<<5))|((0)<<8);}{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->in_p)>>(((INT8)&1)));;_M1[(19)]=(1036317|(INT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,0,((NUM_PCORE)-1),0,0,0,(15),0);

      ztaTaskYield();



{{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->out_p)>>(((INT8)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|(INT8<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(1),t1=t12,t20=(0),t21=(1),t22=(7),t2=t22;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(13)]=(256*8)*t11;_M1[(14)]=(t1);_M1[(15)]=((256*8)-t10)*(256*8)-1;_M1[(23)]=t10*(256*8);_M1[(8)]=(256)*t21;_M1[(5)]=(t2);_M1[(12)]=((256)-t20)*(256)-1;_M1[(25)]=t20*(256);_M1[(7)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(6)]=(1)*(1);_M1[(11)]=7;_M1[(22)]=0;_M1[(4)]=t20*(256)+t10*(256*8)+t00*(4096)+(8+(0));_M1[(19)]=(1032221|(INT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
   }
;ZTAM_GREG(0,5,0)=(0+(15<<3));
}

//------------------------------
// Test DDR<->PCORE transfers of INT8 data in scatter mode
//------------------------------

static void dma_1_3(void *_p,int pid) {
   REQUEST *req=(REQUEST *)_p;
   uint32_t from,to;
   int sz;
   int i;

   if(pid==0) {
      from=0;
      to=req->len/2-1;
   } else {
      from=req->len/2;
      to=req->len-1;
   }
   sz = NUM_PCORE*NUM_THREAD_PER_CORE*VECTOR_WIDTH;

   for(i=from;i <= to;i += sz) {


{{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(1),t1=t12,t20=(0),t21=(1),t22=(7),t2=t22;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(13)]=(256*8)*t11;_M1[(14)]=(t1);_M1[(15)]=((256*8)-t10)*(256*8)-1;_M1[(23)]=t10*(256*8);_M1[(8)]=(256)*t21;_M1[(5)]=(t2);_M1[(12)]=((256)-t20)*(256)-1;_M1[(25)]=t20*(256);_M1[(7)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(6)]=(1)*(1);_M1[(11)]=7;_M1[(22)]=0;_M1[(4)]=t20*(256)+t10*(256*8)+t00*(4096)+(0+(0));_M1[(26)]=((t0+1)*(t1+1)*(t2+1)*(((1*(((VECTOR_WIDTH-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1033247|(INT8<<5))|((0)<<8);}{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->in_p)>>(((INT8)&1)));;_M1[(19)]=(1036317|(INT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,0,((NUM_PCORE)-1),0,0,0,(15),0);

      ztaTaskYield();



{{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->out_p)>>(((INT8)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|(INT8<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(1),t1=t12,t20=(0),t21=(1),t22=(7),t2=t22;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(13)]=(256*8)*t11;_M1[(14)]=(t1);_M1[(15)]=((256*8)-t10)*(256*8)-1;_M1[(23)]=t10*(256*8);_M1[(8)]=(256)*t21;_M1[(5)]=(t2);_M1[(12)]=((256)-t20)*(256)-1;_M1[(25)]=t20*(256);_M1[(7)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(6)]=(1)*(1);_M1[(11)]=7;_M1[(22)]=0;_M1[(4)]=t20*(256)+t10*(256*8)+t00*(4096)+(8+(0));_M1[(19)]=(1033245|(INT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
   }
;ZTAM_GREG(0,5,0)=(0+(15<<3));
}

static int16_t spuEval(int16_t _in,void *pparm,uint32_t parm,uint32_t parm2) {
    return _in+2;
}

void test_dma_1(int testcase,int OFFSET) {
   REQUEST req; 
   int i;
   int8_t *inbuf;
   int8_t *outbuf;
   int sz;
   static ZTA_SHARED_MEM stream=0;

   if(stream==0)
      stream=ztaBuildSpuBundle(1,spuEval,0,0,0);   

   ztaInitPcore(zta_pcore_img);
   ztaInitStream(stream);

   sz=1024;

   inbuf = &INBUF[OFFSET];
   outbuf = &OUTBUF[OFFSET];

   req.in_p=(uint32_t)inbuf;
   req.out_p=(uint32_t)outbuf;
   req.len = sz;
   
   for(i=0;i < req.len;i++)
      inbuf[i]=(int8_t)(i&0x3F)+SEED;

   FLUSH_DATA_CACHE();
   if(testcase==1)
      ztaDualHartExecute(dma_1_1,&req);
   else if(testcase==2)
      ztaDualHartExecute(dma_1_2,&req);
   else if(testcase==3)
      ztaDualHartExecute(dma_1_3,&req);
   else
   {
      assert(0);
   }

   ztaJobDone(ztaGetNextJobId(0));
   while(!ztaIsJobQueueDone(0));

   FLUSH_DATA_CACHE();
   for(i=0;i < req.len;i++) {
      if(outbuf[i] != ((i&0x3F)+1+SEED)) {
         for(;;) {
            APB[0]=0xffffffff;
         }
      }
   }
   SEED = (SEED+1)%4;
}
#endif

//------------------------------
// Test DDR<->PCORE transfers of UINT8 data in vector mode
//------------------------------

#if 1
static void dma_2_1(void *_p,int pid) {
   REQUEST *req=(REQUEST *)_p;
   uint32_t from,to;
   int sz;
   int i;

   if(pid==0) {
      from=0;
      to=req->len/2-1;
   } else {
      from=req->len/2;
      to=req->len-1;
   }
   sz = NUM_PCORE*NUM_THREAD_PER_CORE*VECTOR_WIDTH;

   for(i=from;i <= to;i += sz) {
{{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(15),t1=t12;_M1[(13)]=(4096)*t01;_M1[(14)]=(t0);_M1[(15)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(23)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(5)]=(((((8)-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=7;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(0+(0));_M1[(26)]=((t0+1)*(t1+1)*(((1*((((8)-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1032223|(UINT8<<5))|((0)<<8);}{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->in_p)>>(((UINT8)&1)));;_M1[(19)]=(1036317|(UINT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,4,((NUM_PCORE)-1),0,0,0,(15),0);

      ztaTaskYield();

{{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->out_p)>>(((UINT8)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|(UINT8<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(15),t1=t12;_M1[(13)]=(4096)*t01;_M1[(14)]=(t0);_M1[(15)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(23)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(5)]=(((((8)-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=7;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(8+(0));_M1[(19)]=(1032221|(UINT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
   }
}

static void dma_2_2(void *_p,int pid) {
   REQUEST *req=(REQUEST *)_p;
   uint32_t from,to;
   int sz;
   int i;

   if(pid==0) {
      from=0;
      to=req->len/2-1;
   } else {
      from=req->len/2;
      to=req->len-1;
   }
   sz = NUM_PCORE*NUM_THREAD_PER_CORE*VECTOR_WIDTH;

   for(i=from;i <= to;i += sz) {


{{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(NUM_THREAD_PER_CORE-1),t1=t12;_M1[(8)]=(4096)*t01;_M1[(5)]=(t0);_M1[(12)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(25)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(14)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(13)]=(1)*(1);_M1[(15)]=7;_M1[(23)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(0+(0));_M1[(26)]=((t0+1)*(t1+1)*(((1*(((VECTOR_WIDTH-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1032223|(UINT8<<5))|((0)<<8);}{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->in_p)>>(((UINT8)&1)));;_M1[(19)]=(1036317|(UINT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,4,((NUM_PCORE)-1),0,0,0,(15),0);

      ztaTaskYield();



{{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->out_p)>>(((UINT8)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|(UINT8<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(NUM_THREAD_PER_CORE-1),t1=t12;_M1[(8)]=(4096)*t01;_M1[(5)]=(t0);_M1[(12)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(25)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(14)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(13)]=(1)*(1);_M1[(15)]=7;_M1[(23)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(8+(0));_M1[(19)]=(1032221|(UINT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
   }
;ZTAM_GREG(0,5,0)=(0+(15<<3));
}

//------------------------------
// Test DDR<->PCORE transfers of UINT8 data in scatter mode
//------------------------------

static void dma_2_3(void *_p,int pid) {
   REQUEST *req=(REQUEST *)_p;
   uint32_t from,to;
   int sz;
   int i;

   if(pid==0) {
      from=0;
      to=req->len/2-1;
   } else {
      from=req->len/2;
      to=req->len-1;
   }
   sz = NUM_PCORE*NUM_THREAD_PER_CORE*VECTOR_WIDTH;

   for(i=from;i <= to;i += sz) {


{{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(1),t1=t12,t20=(0),t21=(1),t22=(7),t2=t22;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(13)]=(256*8)*t11;_M1[(14)]=(t1);_M1[(15)]=((256*8)-t10)*(256*8)-1;_M1[(23)]=t10*(256*8);_M1[(8)]=(256)*t21;_M1[(5)]=(t2);_M1[(12)]=((256)-t20)*(256)-1;_M1[(25)]=t20*(256);_M1[(7)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(6)]=(1)*(1);_M1[(11)]=7;_M1[(22)]=0;_M1[(4)]=t20*(256)+t10*(256*8)+t00*(4096)+(0+(0));_M1[(26)]=((t0+1)*(t1+1)*(t2+1)*(((1*(((VECTOR_WIDTH-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1033247|(UINT8<<5))|((0)<<8);}{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->in_p)>>(((UINT8)&1)));;_M1[(19)]=(1036317|(UINT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,0,((NUM_PCORE)-1),0,0,0,(15),0);

      ztaTaskYield();



{{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->out_p)>>(((UINT8)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|(UINT8<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(1),t1=t12,t20=(0),t21=(1),t22=(7),t2=t22;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(13)]=(256*8)*t11;_M1[(14)]=(t1);_M1[(15)]=((256*8)-t10)*(256*8)-1;_M1[(23)]=t10*(256*8);_M1[(8)]=(256)*t21;_M1[(5)]=(t2);_M1[(12)]=((256)-t20)*(256)-1;_M1[(25)]=t20*(256);_M1[(7)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(6)]=(1)*(1);_M1[(11)]=7;_M1[(22)]=0;_M1[(4)]=t20*(256)+t10*(256*8)+t00*(4096)+(8+(0));_M1[(19)]=(1033245|(UINT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
   }
;ZTAM_GREG(0,5,0)=(0+(15<<3));
}

void test_dma_2(int testcase,int OFFSET) {
   REQUEST req; 
   int i;
   int8_t *inbuf;
   int8_t *outbuf;
   int sz;

   ztaInitPcore(zta_pcore_img);

   sz=1024;

   inbuf = &INBUF[OFFSET];
   outbuf = &OUTBUF[OFFSET];

   req.in_p=(uint32_t)inbuf;
   req.out_p=(uint32_t)outbuf;
   req.len = sz;
   
   for(i=0;i < req.len;i++)
      inbuf[i]=(int8_t)(i&0x3F)+SEED;

   FLUSH_DATA_CACHE();

   if(testcase==1)
      ztaDualHartExecute(dma_2_1,&req);
   else if(testcase==2)
      ztaDualHartExecute(dma_2_2,&req);
   else if(testcase==3)
      ztaDualHartExecute(dma_2_3,&req);
   else
   {
      assert(0);
   }

   ztaJobDone(ztaGetNextJobId(0));
   while(!ztaIsJobQueueDone(0));

   FLUSH_DATA_CACHE();
   for(i=0;i < req.len;i++) {
      if(outbuf[i] != ((i&0x3F)+1+SEED)) {
         for(;;) {
            APB[0]=0xffffffff;
         }
      }
   }
   SEED = (SEED+1)%4;
}
#endif

//------------------------------
// Test DDR<->PCORE transfers of UINT8 data in vector mode
//------------------------------

#if 1
static void dma_3_1(void *_p,int pid) {
   REQUEST *req=(REQUEST *)_p;
   uint32_t from,to;
   int sz;
   int i;

   if(pid==0) {
      from=0;
      to=req->len/2-1;
   } else {
      from=req->len/2;
      to=req->len-1;
   }
   sz = NUM_PCORE*NUM_THREAD_PER_CORE*VECTOR_WIDTH;

   for(i=from;i <= to;i += sz) {
{{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(15),t1=t12;_M1[(13)]=(4096)*t01;_M1[(14)]=(t0);_M1[(15)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(23)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(5)]=(((((8)-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=7;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(0+(0));_M1[(26)]=((t0+1)*(t1+1)*(((1*((((8)-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1032223|(INT16<<5))|((0)<<8);}{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->in_p)>>(((INT16)&1)));;_M1[(19)]=(1036317|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,8,((NUM_PCORE)-1),0,0,0,(15),0);

      ztaTaskYield();

{{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->out_p)>>(((INT16)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|(INT16<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(15),t1=t12;_M1[(13)]=(4096)*t01;_M1[(14)]=(t0);_M1[(15)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(23)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(5)]=(((((8)-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=7;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(8+(0));_M1[(19)]=(1032221|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
   }
}

static void dma_3_2(void *_p,int pid) {
   REQUEST *req=(REQUEST *)_p;
   uint32_t from,to;
   int sz;
   int i;

   if(pid==0) {
      from=0;
      to=req->len/2-1;
   } else {
      from=req->len/2;
      to=req->len-1;
   }
   sz = NUM_PCORE*NUM_THREAD_PER_CORE*VECTOR_WIDTH;

   for(i=from;i <= to;i += sz) {


{{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(NUM_THREAD_PER_CORE-1),t1=t12;_M1[(8)]=(4096)*t01;_M1[(5)]=(t0);_M1[(12)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(25)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(14)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(13)]=(1)*(1);_M1[(15)]=7;_M1[(23)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(0+(0));_M1[(26)]=((t0+1)*(t1+1)*(((1*(((VECTOR_WIDTH-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1032223|(INT16<<5))|((0)<<8);}{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->in_p)>>(((INT16)&1)));;_M1[(19)]=(1036317|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,4,((NUM_PCORE)-1),0,0,0,(15),0);

      ztaTaskYield();



{{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->out_p)>>(((INT16)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|(INT16<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(NUM_THREAD_PER_CORE-1),t1=t12;_M1[(8)]=(4096)*t01;_M1[(5)]=(t0);_M1[(12)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(25)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(14)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(13)]=(1)*(1);_M1[(15)]=7;_M1[(23)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(8+(0));_M1[(19)]=(1032221|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
   }
;ZTAM_GREG(0,5,0)=(0+(15<<3));
}

//------------------------------
// Test DDR<->PCORE transfers of UINT8 data in scatter mode
//------------------------------

static void dma_3_3(void *_p,int pid) {
   REQUEST *req=(REQUEST *)_p;
   uint32_t from,to;
   int sz;
   int i;

   if(pid==0) {
      from=0;
      to=req->len/2-1;
   } else {
      from=req->len/2;
      to=req->len-1;
   }
   sz = NUM_PCORE*NUM_THREAD_PER_CORE*VECTOR_WIDTH;

   for(i=from;i <= to;i += sz) {


{{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(3),t1=t12,t20=(0),t21=(1),t22=(3),t2=t22;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(13)]=(256*4)*t11;_M1[(14)]=(t1);_M1[(15)]=((256*4)-t10)*(256*4)-1;_M1[(23)]=t10*(256*4);_M1[(8)]=(256)*t21;_M1[(5)]=(t2);_M1[(12)]=((256)-t20)*(256)-1;_M1[(25)]=t20*(256);_M1[(7)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(6)]=(1)*(1);_M1[(11)]=7;_M1[(22)]=0;_M1[(4)]=t20*(256)+t10*(256*4)+t00*(4096)+(0+(0));_M1[(26)]=((t0+1)*(t1+1)*(t2+1)*(((1*(((VECTOR_WIDTH-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=(1033247|(INT16<<5))|((0)<<8);}{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->in_p)>>(((INT16)&1)));;_M1[(19)]=(1036317|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

;ZTAM_GREG(0,5,0)=DP_EXE_CMD(1,0,((NUM_PCORE)-1),0,0,0,(15),0);

      ztaTaskYield();



{{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->out_p)>>(((INT16)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|(INT16<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(3),t1=t12,t20=(0),t21=(1),t22=(3),t2=t22;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(13)]=(256*4)*t11;_M1[(14)]=(t1);_M1[(15)]=((256*4)-t10)*(256*4)-1;_M1[(23)]=t10*(256*4);_M1[(8)]=(256)*t21;_M1[(5)]=(t2);_M1[(12)]=((256)-t20)*(256)-1;_M1[(25)]=t20*(256);_M1[(7)]=((((VECTOR_WIDTH-1)-(0)+(1))/(1))-1);_M1[(6)]=(1)*(1);_M1[(11)]=7;_M1[(22)]=0;_M1[(4)]=t20*(256)+t10*(256*4)+t00*(4096)+(8+(0));_M1[(19)]=(1033245|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
   }
;ZTAM_GREG(0,5,0)=(0+(15<<3));
}

void test_dma_3(int testcase,int OFFSET) {
   REQUEST req; 
   int i;
   int16_t *inbuf;
   int16_t *outbuf;
   int sz;

   ztaInitPcore(zta_pcore_img);

   sz=1024;

   inbuf = (int16_t *)&INBUF[OFFSET];
   outbuf = (int16_t *)&OUTBUF[OFFSET];

   req.in_p=(uint32_t)inbuf;
   req.out_p=(uint32_t)outbuf;
   req.len = sz;
   
   for(i=0;i < req.len;i++)
      inbuf[i]=(int16_t)i+SEED;

   FLUSH_DATA_CACHE();

   if(testcase==1)
      ztaDualHartExecute(dma_3_1,&req);
   else if(testcase==2)
      ztaDualHartExecute(dma_3_2,&req);
   else if(testcase==3)
      ztaDualHartExecute(dma_3_3,&req);
   else
   {
      assert(0);
   }

   ztaJobDone(ztaGetNextJobId(0));
   while(!ztaIsJobQueueDone(0));

   FLUSH_DATA_CACHE();
   for(i=0;i < req.len;i++) {
      if(outbuf[i] != (i+1+SEED)) {
         for(;;) {
            APB[0]=0xffffffff;
         }
      }
   }
   SEED = (SEED+1)%4;
}
#endif
//------------------------------
// Test SCRATCH <->DDR transfers of INT8 data in vector mode
//------------------------------

#if 1
static void test_dma_4_1(int sz,int OFFSET) {
   REQUEST req; 
   int i;
   int8_t *inbuf;
   int8_t *outbuf;

   ztaInitPcore(zta_pcore_img);
   
   inbuf = &INBUF[OFFSET];
   outbuf = &OUTBUF[OFFSET];

   for(i=0;i < sz;i++)
      inbuf[i]=(int16_t)(i&0x3f)+SEED;

   FLUSH_DATA_CACHE();

{{int t00=(0),t01=(1),t02=(sz-1),t0=t02;_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((32768)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((0)>>(((INT8)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1034271|(INT8<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(sz-1),t0=t02;_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((67108864)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+(((uint32_t)inbuf)>>(((INT8)&1)));;_M1[(19)]=(1036317|(INT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

;ZTAM_GREG(0,5,0)=(0+(15<<3));

{{int t00=(0),t01=(1),t02=(sz-1),t0=t02;_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((67108864)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+(((uint32_t)outbuf)>>(((INT8)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|(INT8<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(sz-1),t0=t02;_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((32768)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((0)>>(((INT8)&1)));;_M1[(19)]=(1034269|(INT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

   ztaJobDone(ztaGetNextJobId(0));
   while(!ztaIsJobQueueDone(0));

   FLUSH_DATA_CACHE();
   for(i=0;i < sz;i++) {
      if(outbuf[i] != ((i&0x3f)+SEED)) {
         for(;;) {
            printf("FAIL sz=%d in=%d out=%d \r\n",sz,(int)inbuf,(int)outbuf);
            APB[0]=0xffffffff;
         }
      }
   }
   SEED = (SEED+1)%4;
} 

//------------------------------
// Test SCRATCH <->DDR transfers of INT16 data in vector mode
//------------------------------

static void test_dma_4_2(int sz,int OFFSET) {
   REQUEST req; 
   int i;
   int16_t *inbuf;
   int16_t *outbuf;

   ztaInitPcore(zta_pcore_img);


   inbuf = (int16_t *)&INBUF[OFFSET];
   outbuf = (int16_t *)&OUTBUF[OFFSET];

   for(i=0;i < sz;i++)
      inbuf[i]=(int16_t)i+SEED;

   FLUSH_DATA_CACHE();

{{int t00=(0),t01=(1),t02=(sz-1),t0=t02;_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((32768)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((0)>>(((INT16)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1034271|(INT16<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(sz-1),t0=t02;_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((67108864)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+(((uint32_t)inbuf)>>(((INT16)&1)));;_M1[(19)]=(1036317|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

;ZTAM_GREG(0,5,0)=(0+(15<<3));

{{int t00=(0),t01=(1),t02=(sz-1),t0=t02;_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((67108864)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+(((uint32_t)outbuf)>>(((INT16)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|(INT16<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(sz-1),t0=t02;_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((32768)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((0)>>(((INT16)&1)));;_M1[(19)]=(1034269|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

   ztaJobDone(ztaGetNextJobId(0));
   while(!ztaIsJobQueueDone(0));

   FLUSH_DATA_CACHE();
   for(i=0;i < sz;i++) {
      if(outbuf[i] != (i+SEED)) {
         for(;;) {
            APB[0]=0xffffffff;
         }
      }
   }
   SEED = (SEED+1)%4;
} 


//------------------------------
// Test SCRATCH <->DDR transfers of INT8 data in scalar mode
//------------------------------

static void test_dma_4_3(int sz,int OFFSET) {
   REQUEST req; 
   int i;
   int8_t *inbuf;
   int8_t *outbuf;

   ztaInitPcore(zta_pcore_img);
   
   inbuf = &INBUF[OFFSET];
   outbuf = &OUTBUF[OFFSET];

   for(i=0;i < sz;i++)
      inbuf[i]=(int16_t)(i&0x3f)+SEED;

   FLUSH_DATA_CACHE();

{{int t00=(0),t01=(1),t02=(sz-1),t0=t02;_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((32768)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((0)>>(((INT8)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1034271|(INT8<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(sz-1),t0=t02,t10=(0),t11=(1),t12=(0),t1=t12;_M1[(16)]=(1*(1))*t01;_M1[(17)]=(t0);_M1[(18)]=((sz)-t00)*(1*(1))-1;_M1[(24)]=t00*(1*(1));_M1[(8)]=((1)*t11);_M1[(5)]=(t1);_M1[(12)]=((1)-1-t10);_M1[(25)]=t10*(1);int tbar=t00*(1*(1))+t10*(1)+0;_M1[(4)]=tbar+(((uint32_t)inbuf)>>(((INT8)&1)));;_M1[(19)]=(1036317|(INT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

;ZTAM_GREG(0,5,0)=(0+(15<<3));

{{int t00=(0),t01=(1),t02=(sz-1),t0=t02,t10=(0),t11=(1),t12=(0),t1=t12;_M1[(16)]=(1*(1))*t01;_M1[(17)]=(t0);_M1[(18)]=((sz)-t00)*(1*(1))-1;_M1[(24)]=t00*(1*(1));_M1[(8)]=((1)*t11);_M1[(5)]=(t1);_M1[(12)]=((1)-1-t10);_M1[(25)]=t10*(1);int tbar=t00*(1*(1))+t10*(1)+0;_M1[(4)]=tbar+(((uint32_t)outbuf)>>(((INT8)&1)));;_M1[(26)]=((t0+1)*(t1+1)*((0)+1));_M1[(19)]=(1036319|(INT8<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(sz-1),t0=t02;_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((32768)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((0)>>(((INT8)&1)));;_M1[(19)]=(1034269|(INT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

   ztaJobDone(ztaGetNextJobId(0));
   while(!ztaIsJobQueueDone(0));

   FLUSH_DATA_CACHE();
   for(i=0;i < sz;i++) {
      if(outbuf[i] != ((i&0x3f)+SEED)) {
         for(;;) {
            APB[0]=0xffffffff;
         }
      }
   }
   SEED = (SEED+1)%4;
} 

//------------------------------
// Test SCRATCH <->DDR transfers of INT16 data in scalar mode
//------------------------------

static void test_dma_4_4(int sz,int OFFSET) {
   REQUEST req; 
   int i;
   int16_t *inbuf;
   int16_t *outbuf;

   ztaInitPcore(zta_pcore_img);


   inbuf = (int16_t *)&INBUF[OFFSET];
   outbuf = (int16_t *)&OUTBUF[OFFSET];

   for(i=0;i < sz;i++)
      inbuf[i]=(int16_t)i+SEED;

   FLUSH_DATA_CACHE();

{{int t00=(0),t01=(1),t02=(sz-1),t0=t02;_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((32768)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((0)>>(((INT16)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1034271|(INT16<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(sz-1),t0=t02,t10=(0),t11=(1),t12=(0),t1=t12;_M1[(16)]=(1*(1))*t01;_M1[(17)]=(t0);_M1[(18)]=((sz)-t00)*(1*(1))-1;_M1[(24)]=t00*(1*(1));_M1[(8)]=((1)*t11);_M1[(5)]=(t1);_M1[(12)]=((1)-1-t10);_M1[(25)]=t10*(1);int tbar=t00*(1*(1))+t10*(1)+0;_M1[(4)]=tbar+(((uint32_t)inbuf)>>(((INT16)&1)));;_M1[(19)]=(1036317|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

;ZTAM_GREG(0,5,0)=(0+(15<<3));

{{int t00=(0),t01=(1),t02=(sz-1),t0=t02,t10=(0),t11=(1),t12=(0),t1=t12;_M1[(16)]=(1*(1))*t01;_M1[(17)]=(t0);_M1[(18)]=((sz)-t00)*(1*(1))-1;_M1[(24)]=t00*(1*(1));_M1[(8)]=((1)*t11);_M1[(5)]=(t1);_M1[(12)]=((1)-1-t10);_M1[(25)]=t10*(1);int tbar=t00*(1*(1))+t10*(1)+0;_M1[(4)]=tbar+(((uint32_t)outbuf)>>(((INT16)&1)));;_M1[(26)]=((t0+1)*(t1+1)*((0)+1));_M1[(19)]=(1036319|(INT16<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(sz-1),t0=t02;_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((32768)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((0)>>(((INT16)&1)));;_M1[(19)]=(1034269|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}

   ztaJobDone(ztaGetNextJobId(0));
   while(!ztaIsJobQueueDone(0));

   FLUSH_DATA_CACHE();
   for(i=0;i < sz;i++) {
      if(outbuf[i] != (i+SEED)) {
         for(;;) {
            APB[0]=0xffffffff;
         }
      }
   }
   SEED = (SEED+1)%4;
} 
#endif 

// -----------------
// This test covers most memory transfer scenarios between PCORE,SCRACH and DDR
//-------------------

void test_dma()
{
   static int count=0;
   static int sz=8;
   static int OFFSET1=0;
   static int OFFSET2=0;

   for(int i=0;i < 1000;i++) {
#if 1
   // Test memory transfer between PCORE and DDR

   test_dma_1(1,OFFSET1); // DDR<->PCORE/UINT8/VECTOR with UINT8 data format
   test_dma_1(2,OFFSET1); // DDR<->PCORE/UINT8/SCALAR
   test_dma_1(3,OFFSET1); // DDR<->PCORE/UINT8/SCATTER
#endif
#if 1
   // Test memory transfer between PCORE and DDR with INT8 data format

   test_dma_2(1,OFFSET1); // DDR<->PCORE/INT8/VECTOR
   test_dma_2(2,OFFSET1); // DDR<->PCORE/INT8/SCALAR
   test_dma_2(3,OFFSET1); // DDR<->PCORE/INT8/SCATTER
#endif
#if 1
   // Test memory transfer between PCORE and DDR with INT16 data format

   test_dma_3(1,OFFSET2); // DDR<->PCORE/INT16/VECTOR
   test_dma_3(2,OFFSET2); // DDR<->PCORE/INT16/SCALAR 
   test_dma_3(3,OFFSET2); // DDR<->PCORE/INT16/SCALAR
#endif
#if 1
   // Test memory transfer between DDR and SCRATCH

   test_dma_4_1(sz,OFFSET1); // DDR<->SCRATCH/INT8/VECTOR
   test_dma_4_2(sz,OFFSET2); // DDR<->SCRATCH/INT16/VECTOR
   test_dma_4_3(sz,OFFSET1); // DDR<->SCRATCH/INT8/SCALAR
   test_dma_4_4(sz,OFFSET2); // DDR<->SCRATCH/INT16/SCALAR 
#endif
   // Try different DMA transfer size 
   sz++;
   if(sz > 1024)
      sz=8;

   // Try different memory address alignment for INT16 transfer
   OFFSET2 += 2;
   if(OFFSET2 >= 64)
      OFFSET2 = 0;

   // Try different memory address alignment for INT8 transfer
   OFFSET1 += 1;
   if(OFFSET1 >= 64)
      OFFSET1 = 0;

   APB[0]=++count;
   }
}


