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

#include "../../../base/zta.h"
#include "../../../base/ztalib.h"

// Every kernel module must be declared with line below
static volatile uint32_t *_M1=(uint32_t *)0x80001000;
static volatile uint32_t *_M2=(uint32_t *)0x80003400;


static uint16_t *last_image __attribute__((section(".tcm_data")))=0;

// Load code/memory to pcore

void ztaInitPcore(uint16_t *_image) {
   uint16_t *c_p,*pcore_p;
   int c_len,pcoreLen;
   
   if(last_image==_image)
      return;
   last_image=_image;
   
   pcore_p = _image;
   pcoreLen= pcore_p[0];
   pcore_p++;
   
   c_p = pcore_p+pcoreLen/sizeof(uint16_t);
   c_len = c_p[0];
   c_p++;
   
   c_len=c_len>>1;
   pcoreLen=pcoreLen>>2;
  
   ZTAM_GREG(0,REG_DP_VM_TOGGLE,0)=0;
   ;ZTAM_GREG(0,5,0)=(0+(11<<3));
   c_len=((c_len+3)>>2)<<2; // Must be in multiple of 4xINT16 words

   // Set pcore process1's constant memory space
   // Set pcore process1's constant memory space

   // Tranfer must be done in 64bit transaction

   if(c_len > 0) {
{{int t00=(0),t01=(1),t02=(0),t0=t02;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((4)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(5)]=((((c_len-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=4095;_M1[(25)]=0;_M1[(4)]=t00*(4096)+(0+(0))+(1<<(11+REGISTER_DEPTH));_M1[(26)]=((t0+1)*(((1*(((c_len-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=((31|(INT16<<5))|((((0)&((1<<(MCAST_WIDTH-1))-1))+(1<<(MCAST_WIDTH-1)))<<14))|((0)<<8);}{int t00=(0),t01=(1),t02=(c_len/4-1),t0=t02,t10=(0),t11=(1),t12=(((4)-1)),t1=t12;_M1[(16)]=(1*(4))*t01;_M1[(17)]=(t0);_M1[(18)]=((c_len/4)-t00)*(1*(4))-1;_M1[(24)]=t00*(1*(4));_M1[(8)]=((1)*t11);_M1[(5)]=(t1);_M1[(12)]=((4)-1-t10);_M1[(25)]=t10*(1);int tbar=t00*(1*(4))+t10*(1)+0;_M1[(4)]=tbar+(((uint32_t)c_p)>>(((INT16)&1)));;_M1[(19)]=(1036317|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
   }
   ZTAM_GREG(0,REG_DP_VM_TOGGLE,0)=0;

   // Set pcore process0's constant memory space.
   // Tranfer must be done in 64bit transaction

   if(c_len > 0) {
{{int t00=(0),t01=(1),t02=(0),t0=t02;_M1[(16)]=(4096)*t01;_M1[(17)]=(t0);_M1[(18)]=((4)-t00)*(4096)-1;_M1[(24)]=t00*(4096);_M1[(5)]=((((c_len-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=4095;_M1[(25)]=0;_M1[(4)]=t00*(4096)+(0+(0))+(1<<(11+REGISTER_DEPTH));_M1[(26)]=((t0+1)*(((1*(((c_len-1)-(0)+(1))/(1)))-1)+1));_M1[(19)]=((31|(INT16<<5))|((((0)&((1<<(MCAST_WIDTH-1))-1))+(1<<(MCAST_WIDTH-1)))<<14))|((0)<<8);}{int t00=(0),t01=(1),t02=(c_len/4-1),t0=t02,t10=(0),t11=(1),t12=(((4)-1)),t1=t12;_M1[(16)]=(1*(4))*t01;_M1[(17)]=(t0);_M1[(18)]=((c_len/4)-t00)*(1*(4))-1;_M1[(24)]=t00*(1*(4));_M1[(8)]=((1)*t11);_M1[(5)]=(t1);_M1[(12)]=((4)-1-t10);_M1[(25)]=t10*(1);int tbar=t00*(1*(4))+t10*(1)+0;_M1[(4)]=tbar+(((uint32_t)c_p)>>(((INT16)&1)));;_M1[(19)]=(1036317|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
   }

   // Set pcore code space
   // Tranfer must be done in 64bit transaction
   
{{;_M1[(8)]=1;_M1[(5)]=3;_M1[(12)]=3;_M1[(25)]=0;_M1[(16)]=4;_M1[(17)]=(((pcoreLen>>1))-1);_M1[(18)]=(((pcoreLen>>1))-1);_M1[(24)]=0;_M1[(4)]=(3<<(11+REGISTER_DEPTH));_M1[(26)]=(4*((pcoreLen>>1)));_M1[(19)]=(1032223|(INT16<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=((((pcoreLen>>1))-1)),t0=t02,t10=(0),t11=(1),t12=(((4)-1)),t1=t12;_M1[(16)]=(1*(4))*t01;_M1[(17)]=(t0);_M1[(18)]=(((pcoreLen>>1))-t00)*(1*(4))-1;_M1[(24)]=t00*(1*(4));_M1[(8)]=((1)*t11);_M1[(5)]=(t1);_M1[(12)]=((4)-1-t10);_M1[(25)]=t10*(1);int tbar=t00*(1*(4))+t10*(1)+0;_M1[(4)]=tbar+(((uint32_t)pcore_p)>>(((INT16)&1)));;_M1[(19)]=(1036317|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
;ZTAM_GREG(0,5,0)=(0+(15<<3));
}

// Download code to stream processor
// Code for stream processor is a table lookup to map between input and output

void ztaInitStream(uint32_t _spu) {
   int spuCnt;
   if(_spu ) {
      spuCnt=*((uint16_t *)_spu);
      _spu += sizeof(uint16_t);
{{;_M1[(8)]=1;_M1[(5)]=1;_M1[(12)]=1;_M1[(25)]=0;_M1[(16)]=2;_M1[(17)]=511;_M1[(18)]=511;_M1[(24)]=0;_M1[(4)]=(2<<(11+REGISTER_DEPTH));_M1[(26)]=1024;_M1[(19)]=(1032223|(INT16<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(((spuCnt*SPU_LOOKUP_SIZE)-1)),t0=t02;_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=((spuCnt*SPU_LOOKUP_SIZE)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((_spu)>>(((INT16)&1)));;_M1[(19)]=(1036317|(INT16<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
;ZTAM_GREG(0,5,0)=(0+(15<<3));
   }
}

// A job is finished

void ztaJobDone(unsigned int job_id) {
ZTAM_GREG(0,23,0)=((uint32_t)((0)));ZTAM_GREG(0,24,0)=(int)(job_id);;ZTAM_GREG(0,5,0)=(6+(15<<3));
}
