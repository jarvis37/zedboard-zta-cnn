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

      /* single synchronous transfer */

{{int t00=(i),t01=(1),t02=(i+sz-1),t0=(t02-t00);_M1[(8)]=((1)*t01);_M1[(5)]=(t0);_M1[(12)]=(((pid==0)?(req->len/2):req->len)-1-t00);_M1[(25)]=t00*(1);int tbar=t00*(1)+0;_M1[(4)]=tbar+((req->out_p)>>(((INT8)&1)));;_M1[(26)]=((t0+1)*((0)+1));_M1[(19)]=(1036319|(INT8<<5))|((0)<<8);}{int t00=(0),t01=(1),t02=(NUM_PCORE-1),t0=t02,t10=(0),t11=(1),t12=(15),t1=t12;_M1[(13)]=(4096)*t01;_M1[(14)]=(t0);_M1[(15)]=((NUM_PCORE)-t00)*(4096)-1;_M1[(23)]=t00*(4096);_M1[(16)]=(256)*t11;_M1[(17)]=(t1);_M1[(18)]=((256)-t10)*(256)-1;_M1[(24)]=t10*(256);_M1[(5)]=(((((8)-1)-(0)+(1))/(1))-1);_M1[(8)]=(1)*(1);_M1[(12)]=7;_M1[(25)]=0;_M1[(4)]=t10*(256)+t00*(4096)+(8+(0));_M1[(19)]=(1032221|(INT8<<5))|((0)<<8);};ZTAM_GREG(0,5,0)=DP_TRANSFER_CMD(1,0,0,0,0,0,0,0,((-1)>=0)?1:0,(-1)&(3),(0));}
   }
;ZTAM_GREG(0,5,0)=(0+(15<<3));
} 

//------------------------------

#endif
