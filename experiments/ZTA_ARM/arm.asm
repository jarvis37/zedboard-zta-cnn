
arm.elf:     file format elf32-littlearm


Disassembly of section .text:

02000028 <_start>:
 2000028:	f10c00c0 	cpsid	if
 200002c:	e59fd084 	ldr	sp, [pc, #132]	; 20000b8 <_start+0x90>
 2000030:	e3a00000 	mov	r0, #0
 2000034:	ee070f15 	mcr	15, 0, r0, cr7, cr5, {0}
 2000038:	ee070fd5 	mcr	15, 0, r0, cr7, cr5, {6}
 200003c:	ee080f17 	mcr	15, 0, r0, cr8, cr7, {0}
 2000040:	ee400f10 	mcr	15, 2, r0, cr0, cr0, {0}
 2000044:	f57ff06f 	isb	sy
 2000048:	ee300f10 	mrc	15, 1, r0, cr0, cr0, {0}
 200004c:	e7e911d0 	ubfx	r1, r0, #3, #10
 2000050:	e7ee26d0 	ubfx	r2, r0, #13, #15
 2000054:	e16f3f11 	clz	r3, r1
 2000058:	e1a04001 	mov	r4, r1
 200005c:	e1a05002 	mov	r5, r2
 2000060:	e1a06314 	lsl	r6, r4, r3
 2000064:	e1866285 	orr	r6, r6, r5, lsl #5
 2000068:	ee076f56 	mcr	15, 0, r6, cr7, cr6, {2}
 200006c:	e2555001 	subs	r5, r5, #1
 2000070:	5afffffa 	bpl	2000060 <_start+0x38>
 2000074:	e2544001 	subs	r4, r4, #1
 2000078:	5afffff7 	bpl	200005c <_start+0x34>
 200007c:	f57ff04f 	dsb	sy
 2000080:	ee110f50 	mrc	15, 0, r0, cr1, cr0, {2}
 2000084:	e380060f 	orr	r0, r0, #15728640	; 0xf00000
 2000088:	ee010f50 	mcr	15, 0, r0, cr1, cr0, {2}
 200008c:	f57ff06f 	isb	sy
 2000090:	e3a00101 	mov	r0, #1073741824	; 0x40000000
 2000094:	eee80a10 	vmsr	fpexc, r0
 2000098:	eb000007 	bl	20000bc <setup>
 200009c:	e3a00007 	mov	r0, #7
 20000a0:	ee090f1c 	mcr	15, 0, r0, cr9, cr12, {0}
 20000a4:	e3a00102 	mov	r0, #-2147483648	; 0x80000000
 20000a8:	ee090f3c 	mcr	15, 0, r0, cr9, cr12, {1}
 20000ac:	f57ff06f 	isb	sy
 20000b0:	eb00003a 	bl	20001a0 <benchmark>
 20000b4:	eafffffe 	b	20000b4 <_start+0x8c>
 20000b8:	03fff000 	.word	0x03fff000

020000bc <setup>:
 20000bc:	e92d4070 	push	{r4, r5, r6, lr}
 20000c0:	e3a00403 	mov	r0, #50331648	; 0x3000000
 20000c4:	e3a03000 	mov	r3, #0
 20000c8:	e30061ff 	movw	r6, #511	; 0x1ff
 20000cc:	e3005106 	movw	r5, #262	; 0x106
 20000d0:	e3014c0e 	movw	r4, #7182	; 0x1c0e
 20000d4:	e300ec02 	movw	lr, #3074	; 0xc02
 20000d8:	e1530006 	cmp	r3, r6
 20000dc:	e1a02a03 	lsl	r2, r3, #20
 20000e0:	83a01000 	movhi	r1, #0
 20000e4:	93a01001 	movls	r1, #1
 20000e8:	e1530005 	cmp	r3, r5
 20000ec:	03a01000 	moveq	r1, #0
 20000f0:	e182c00e 	orr	ip, r2, lr
 20000f4:	e3510000 	cmp	r1, #0
 20000f8:	e2833001 	add	r3, r3, #1
 20000fc:	e1822004 	orr	r2, r2, r4
 2000100:	1a000024 	bne	2000198 <setup+0xdc>
 2000104:	e3530a01 	cmp	r3, #4096	; 0x1000
 2000108:	e480c004 	str	ip, [r0], #4
 200010c:	1afffff1 	bne	20000d8 <setup+0x1c>
 2000110:	e3a03403 	mov	r3, #50331648	; 0x3000000
 2000114:	e3a02001 	mov	r2, #1
 2000118:	f57ff04f 	dsb	sy
 200011c:	ee021f50 	mcr	15, 0, r1, cr2, cr0, {2}
 2000120:	ee023f10 	mcr	15, 0, r3, cr2, cr0, {0}
 2000124:	ee032f10 	mcr	15, 0, r2, cr3, cr0, {0}
 2000128:	f57ff06f 	isb	sy
 200012c:	e3a02a02 	mov	r2, #8192	; 0x2000
 2000130:	e34f28f0 	movt	r2, #63728	; 0xf8f0
 2000134:	e5923100 	ldr	r3, [r2, #256]	; 0x100
 2000138:	e3130001 	tst	r3, #1
 200013c:	1a000007 	bne	2000160 <setup+0xa4>
 2000140:	e3a030ff 	mov	r3, #255	; 0xff
 2000144:	e582377c 	str	r3, [r2, #1916]	; 0x77c
 2000148:	e592377c 	ldr	r3, [r2, #1916]	; 0x77c
 200014c:	e21330ff 	ands	r3, r3, #255	; 0xff
 2000150:	1afffffc 	bne	2000148 <setup+0x8c>
 2000154:	e3a01001 	mov	r1, #1
 2000158:	e5823730 	str	r3, [r2, #1840]	; 0x730
 200015c:	e5821100 	str	r1, [r2, #256]	; 0x100
 2000160:	f57ff04f 	dsb	sy
 2000164:	ee113f10 	mrc	15, 0, r3, cr1, cr0, {0}
 2000168:	e3833b06 	orr	r3, r3, #6144	; 0x1800
 200016c:	e3833005 	orr	r3, r3, #5
 2000170:	ee013f10 	mcr	15, 0, r3, cr1, cr0, {0}
 2000174:	f57ff06f 	isb	sy
 2000178:	e3a02000 	mov	r2, #0
 200017c:	e3a01a02 	mov	r1, #8192	; 0x2000
 2000180:	e3412060 	movt	r2, #4192	; 0x1060
 2000184:	e34f18f0 	movt	r1, #63728	; 0xf8f0
 2000188:	e5823028 	str	r3, [r2, #40]	; 0x28
 200018c:	e5913100 	ldr	r3, [r1, #256]	; 0x100
 2000190:	e582302c 	str	r3, [r2, #44]	; 0x2c
 2000194:	e8bd8070 	pop	{r4, r5, r6, pc}
 2000198:	e4802004 	str	r2, [r0], #4
 200019c:	eaffffcd 	b	20000d8 <setup+0x1c>

020001a0 <benchmark>:
 20001a0:	e3a03000 	mov	r3, #0
 20001a4:	e3a02c4e 	mov	r2, #19968	; 0x4e00
 20001a8:	e3413060 	movt	r3, #4192	; 0x1060
 20001ac:	e344234e 	movt	r2, #17230	; 0x434e
 20001b0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
 20001b4:	ed2d8b04 	vpush	{d8-d9}
 20001b8:	e24ddf75 	sub	sp, sp, #468	; 0x1d4
 20001bc:	e5937014 	ldr	r7, [r3, #20]
 20001c0:	e5832000 	str	r2, [r3]
 20001c4:	f57ff06f 	isb	sy
 20001c8:	ee193f1d 	mrc	15, 0, r3, cr9, cr13, {0}
 20001cc:	e3a0a000 	mov	sl, #0
 20001d0:	e59f2a1c 	ldr	r2, [pc, #2588]	; 2000bf4 <benchmark+0xa54>
 20001d4:	e3046000 	movw	r6, #16384	; 0x4000
 20001d8:	e1a0900a 	mov	r9, sl
 20001dc:	e1a0b00a 	mov	fp, sl
 20001e0:	e3406202 	movt	r6, #514	; 0x202
 20001e4:	e58d201c 	str	r2, [sp, #28]
 20001e8:	e58d610c 	str	r6, [sp, #268]	; 0x10c
 20001ec:	e58d7054 	str	r7, [sp, #84]	; 0x54
 20001f0:	e59d001c 	ldr	r0, [sp, #28]
 20001f4:	e5101024 	ldr	r1, [r0, #-36]	; 0xffffffdc
 20001f8:	e510202c 	ldr	r2, [r0, #-44]	; 0xffffffd4
 20001fc:	e510a028 	ldr	sl, [r0, #-40]	; 0xffffffd8
 2000200:	f5d0f000 	pld	[r0]
 2000204:	f5d0f004 	pld	[r0, #4]
 2000208:	e0020192 	mul	r2, r2, r1
 200020c:	e35a0000 	cmp	sl, #0
 2000210:	e0080291 	mul	r8, r1, r2
 2000214:	da00011a 	ble	2000684 <benchmark+0x4e4>
 2000218:	e24a1001 	sub	r1, sl, #1
 200021c:	e2882003 	add	r2, r8, #3
 2000220:	e3c11007 	bic	r1, r1, #7
 2000224:	e088c088 	add	ip, r8, r8, lsl #1
 2000228:	e3c20003 	bic	r0, r2, #3
 200022c:	e1a02108 	lsl	r2, r8, #2
 2000230:	e281100e 	add	r1, r1, #14
 2000234:	e58dc02c 	str	ip, [sp, #44]	; 0x2c
 2000238:	e58d1048 	str	r1, [sp, #72]	; 0x48
 200023c:	e2401001 	sub	r1, r0, #1
 2000240:	e1a01181 	lsl	r1, r1, #3
 2000244:	e1580000 	cmp	r8, r0
 2000248:	e58d2010 	str	r2, [sp, #16]
 200024c:	e3a07006 	mov	r7, #6
 2000250:	e58d1024 	str	r1, [sp, #36]	; 0x24
 2000254:	e1a01188 	lsl	r1, r8, #3
 2000258:	e58dc014 	str	ip, [sp, #20]
 200025c:	e1a05003 	mov	r5, r3
 2000260:	e58d1044 	str	r1, [sp, #68]	; 0x44
 2000264:	e1a0108c 	lsl	r1, ip, #1
 2000268:	e3a0c005 	mov	ip, #5
 200026c:	e58d0018 	str	r0, [sp, #24]
 2000270:	e58d100c 	str	r1, [sp, #12]
 2000274:	e0821008 	add	r1, r2, r8
 2000278:	e3a02004 	mov	r2, #4
 200027c:	e58d1008 	str	r1, [sp, #8]
 2000280:	e58d2004 	str	r2, [sp, #4]
 2000284:	b1a02008 	movlt	r2, r8
 2000288:	a1a02000 	movge	r2, r0
 200028c:	e58d2030 	str	r2, [sp, #48]	; 0x30
 2000290:	e59d3018 	ldr	r3, [sp, #24]
 2000294:	e3530000 	cmp	r3, #0
 2000298:	da0000e3 	ble	200062c <benchmark+0x48c>
 200029c:	e2473004 	sub	r3, r7, #4
 20002a0:	e59d1010 	ldr	r1, [sp, #16]
 20002a4:	e59d2014 	ldr	r2, [sp, #20]
 20002a8:	e15a0003 	cmp	sl, r3
 20002ac:	e59d302c 	ldr	r3, [sp, #44]	; 0x2c
 20002b0:	e0422003 	sub	r2, r2, r3
 20002b4:	e0413003 	sub	r3, r1, r3
 20002b8:	e59d100c 	ldr	r1, [sp, #12]
 20002bc:	e0881001 	add	r1, r8, r1
 20002c0:	e58d1020 	str	r1, [sp, #32]
 20002c4:	e59d101c 	ldr	r1, [sp, #28]
 20002c8:	e5110018 	ldr	r0, [r1, #-24]	; 0xffffffe8
 20002cc:	e0802002 	add	r2, r0, r2
 20002d0:	ca000519 	bgt	200173c <benchmark+0x159c>
 20002d4:	e0803003 	add	r3, r0, r3
 20002d8:	e58d2038 	str	r2, [sp, #56]	; 0x38
 20002dc:	e58d3034 	str	r3, [sp, #52]	; 0x34
 20002e0:	e28b2010 	add	r2, fp, #16
 20002e4:	e2473005 	sub	r3, r7, #5
 20002e8:	e0862082 	add	r2, r6, r2, lsl #1
 20002ec:	e58d303c 	str	r3, [sp, #60]	; 0x3c
 20002f0:	e2473003 	sub	r3, r7, #3
 20002f4:	e58d3028 	str	r3, [sp, #40]	; 0x28
 20002f8:	e28b1006 	add	r1, fp, #6
 20002fc:	e3a03000 	mov	r3, #0
 2000300:	e287e001 	add	lr, r7, #1
 2000304:	e58de040 	str	lr, [sp, #64]	; 0x40
 2000308:	e58db04c 	str	fp, [sp, #76]	; 0x4c
 200030c:	e59de03c 	ldr	lr, [sp, #60]	; 0x3c
 2000310:	e2414002 	sub	r4, r1, #2
 2000314:	f5d2f000 	pld	[r2]
 2000318:	e15a000e 	cmp	sl, lr
 200031c:	e59de038 	ldr	lr, [sp, #56]	; 0x38
 2000320:	e083e00e 	add	lr, r3, lr
 2000324:	e28ee201 	add	lr, lr, #268435456	; 0x10000000
 2000328:	e28ee601 	add	lr, lr, #1048576	; 0x100000
 200032c:	e5dee000 	ldrb	lr, [lr]
 2000330:	e24ee080 	sub	lr, lr, #128	; 0x80
 2000334:	e142e2b0 	strh	lr, [r2, #-32]	; 0xffffffe0
 2000338:	d3a0e000 	movle	lr, #0
 200033c:	da000006 	ble	200035c <benchmark+0x1bc>
 2000340:	e59de034 	ldr	lr, [sp, #52]	; 0x34
 2000344:	e083e00e 	add	lr, r3, lr
 2000348:	e28ee201 	add	lr, lr, #268435456	; 0x10000000
 200034c:	e28ee601 	add	lr, lr, #1048576	; 0x100000
 2000350:	e5dee000 	ldrb	lr, [lr]
 2000354:	e24ee080 	sub	lr, lr, #128	; 0x80
 2000358:	e6bfe07e 	sxth	lr, lr
 200035c:	e142e1be 	strh	lr, [r2, #-30]	; 0xffffffe2
 2000360:	e59de028 	ldr	lr, [sp, #40]	; 0x28
 2000364:	f5d2f002 	pld	[r2, #2]
 2000368:	e14291bc 	strh	r9, [r2, #-28]	; 0xffffffe4
 200036c:	e15a000e 	cmp	sl, lr
 2000370:	da0004de 	ble	20016f0 <benchmark+0x1550>
 2000374:	e1580003 	cmp	r8, r3
 2000378:	e59de004 	ldr	lr, [sp, #4]
 200037c:	da0005d9 	ble	2001ae8 <benchmark+0x1948>
 2000380:	e59db014 	ldr	fp, [sp, #20]
 2000384:	e15a000e 	cmp	sl, lr
 2000388:	e083e000 	add	lr, r3, r0
 200038c:	e08eb00b 	add	fp, lr, fp
 2000390:	e28bb201 	add	fp, fp, #268435456	; 0x10000000
 2000394:	e28bb601 	add	fp, fp, #1048576	; 0x100000
 2000398:	e5dbb000 	ldrb	fp, [fp]
 200039c:	e24bb080 	sub	fp, fp, #128	; 0x80
 20003a0:	e142b1ba 	strh	fp, [r2, #-26]	; 0xffffffe6
 20003a4:	da0005c6 	ble	2001ac4 <benchmark+0x1924>
 20003a8:	e59d4010 	ldr	r4, [sp, #16]
 20003ac:	e15a000c 	cmp	sl, ip
 20003b0:	e08e4004 	add	r4, lr, r4
 20003b4:	e2844201 	add	r4, r4, #268435456	; 0x10000000
 20003b8:	e2844601 	add	r4, r4, #1048576	; 0x100000
 20003bc:	e5d44000 	ldrb	r4, [r4]
 20003c0:	e2444080 	sub	r4, r4, #128	; 0x80
 20003c4:	e14241b8 	strh	r4, [r2, #-24]	; 0xffffffe8
 20003c8:	e2414001 	sub	r4, r1, #1
 20003cc:	da0005b2 	ble	2001a9c <benchmark+0x18fc>
 20003d0:	e59db008 	ldr	fp, [sp, #8]
 20003d4:	e1a04084 	lsl	r4, r4, #1
 20003d8:	e15a0007 	cmp	sl, r7
 20003dc:	e08eb00b 	add	fp, lr, fp
 20003e0:	e28bb201 	add	fp, fp, #268435456	; 0x10000000
 20003e4:	e28bb601 	add	fp, fp, #1048576	; 0x100000
 20003e8:	e5dbb000 	ldrb	fp, [fp]
 20003ec:	e24bb080 	sub	fp, fp, #128	; 0x80
 20003f0:	e186b0b4 	strh	fp, [r6, r4]
 20003f4:	da0004bb 	ble	20016e8 <benchmark+0x1548>
 20003f8:	e59d400c 	ldr	r4, [sp, #12]
 20003fc:	e08ee004 	add	lr, lr, r4
 2000400:	e28ee201 	add	lr, lr, #268435456	; 0x10000000
 2000404:	e28ee601 	add	lr, lr, #1048576	; 0x100000
 2000408:	e5dee000 	ldrb	lr, [lr]
 200040c:	e24ee080 	sub	lr, lr, #128	; 0x80
 2000410:	e6bfe07e 	sxth	lr, lr
 2000414:	e1a04081 	lsl	r4, r1, #1
 2000418:	e186e0b4 	strh	lr, [r6, r4]
 200041c:	e2814001 	add	r4, r1, #1
 2000420:	e59de040 	ldr	lr, [sp, #64]	; 0x40
 2000424:	e15a000e 	cmp	sl, lr
 2000428:	c1580003 	cmpgt	r8, r3
 200042c:	c3a0e001 	movgt	lr, #1
 2000430:	d3a0e000 	movle	lr, #0
 2000434:	da000007 	ble	2000458 <benchmark+0x2b8>
 2000438:	e59de020 	ldr	lr, [sp, #32]
 200043c:	e083e00e 	add	lr, r3, lr
 2000440:	e08ee000 	add	lr, lr, r0
 2000444:	e28ee201 	add	lr, lr, #268435456	; 0x10000000
 2000448:	e28ee601 	add	lr, lr, #1048576	; 0x100000
 200044c:	e5dee000 	ldrb	lr, [lr]
 2000450:	e24ee080 	sub	lr, lr, #128	; 0x80
 2000454:	e6bfe07e 	sxth	lr, lr
 2000458:	e1a04084 	lsl	r4, r4, #1
 200045c:	e2833001 	add	r3, r3, #1
 2000460:	e2822010 	add	r2, r2, #16
 2000464:	e186e0b4 	strh	lr, [r6, r4]
 2000468:	e59de030 	ldr	lr, [sp, #48]	; 0x30
 200046c:	e153000e 	cmp	r3, lr
 2000470:	e281e008 	add	lr, r1, #8
 2000474:	ba00019e 	blt	2000af4 <benchmark+0x954>
 2000478:	e59d2018 	ldr	r2, [sp, #24]
 200047c:	e59db04c 	ldr	fp, [sp, #76]	; 0x4c
 2000480:	e1520003 	cmp	r2, r3
 2000484:	da000065 	ble	2000620 <benchmark+0x480>
 2000488:	e2812002 	add	r2, r1, #2
 200048c:	e2871001 	add	r1, r7, #1
 2000490:	e0862082 	add	r2, r6, r2, lsl #1
 2000494:	e58d1034 	str	r1, [sp, #52]	; 0x34
 2000498:	e58db038 	str	fp, [sp, #56]	; 0x38
 200049c:	ea000040 	b	20005a4 <benchmark+0x404>
 20004a0:	e1580003 	cmp	r8, r3
 20004a4:	e59d1004 	ldr	r1, [sp, #4]
 20004a8:	da000193 	ble	2000afc <benchmark+0x95c>
 20004ac:	e59db014 	ldr	fp, [sp, #20]
 20004b0:	e15a0001 	cmp	sl, r1
 20004b4:	e0831000 	add	r1, r3, r0
 20004b8:	e081b00b 	add	fp, r1, fp
 20004bc:	e28bb201 	add	fp, fp, #268435456	; 0x10000000
 20004c0:	e28bb601 	add	fp, fp, #1048576	; 0x100000
 20004c4:	e5dbb000 	ldrb	fp, [fp]
 20004c8:	e24bb080 	sub	fp, fp, #128	; 0x80
 20004cc:	e1c2b0b6 	strh	fp, [r2, #6]
 20004d0:	da0001a5 	ble	2000b6c <benchmark+0x9cc>
 20004d4:	e59d4010 	ldr	r4, [sp, #16]
 20004d8:	e15a000c 	cmp	sl, ip
 20004dc:	e0814004 	add	r4, r1, r4
 20004e0:	e2844201 	add	r4, r4, #268435456	; 0x10000000
 20004e4:	e2844601 	add	r4, r4, #1048576	; 0x100000
 20004e8:	e5d44000 	ldrb	r4, [r4]
 20004ec:	e2444080 	sub	r4, r4, #128	; 0x80
 20004f0:	e1c240b8 	strh	r4, [r2, #8]
 20004f4:	e24e4001 	sub	r4, lr, #1
 20004f8:	da00018f 	ble	2000b3c <benchmark+0x99c>
 20004fc:	e59db008 	ldr	fp, [sp, #8]
 2000500:	e1a04084 	lsl	r4, r4, #1
 2000504:	e15a0007 	cmp	sl, r7
 2000508:	e081b00b 	add	fp, r1, fp
 200050c:	e28bb201 	add	fp, fp, #268435456	; 0x10000000
 2000510:	e28bb601 	add	fp, fp, #1048576	; 0x100000
 2000514:	e5dbb000 	ldrb	fp, [fp]
 2000518:	e24bb080 	sub	fp, fp, #128	; 0x80
 200051c:	e186b0b4 	strh	fp, [r6, r4]
 2000520:	da00003b 	ble	2000614 <benchmark+0x474>
 2000524:	e59d400c 	ldr	r4, [sp, #12]
 2000528:	e0811004 	add	r1, r1, r4
 200052c:	e2811201 	add	r1, r1, #268435456	; 0x10000000
 2000530:	e2811601 	add	r1, r1, #1048576	; 0x100000
 2000534:	e5d11000 	ldrb	r1, [r1]
 2000538:	e2411080 	sub	r1, r1, #128	; 0x80
 200053c:	e6bf1071 	sxth	r1, r1
 2000540:	e1a0408e 	lsl	r4, lr, #1
 2000544:	e18610b4 	strh	r1, [r6, r4]
 2000548:	e28e4001 	add	r4, lr, #1
 200054c:	e59d1034 	ldr	r1, [sp, #52]	; 0x34
 2000550:	e15a0001 	cmp	sl, r1
 2000554:	c1580003 	cmpgt	r8, r3
 2000558:	c3a01001 	movgt	r1, #1
 200055c:	d3a01000 	movle	r1, #0
 2000560:	da000007 	ble	2000584 <benchmark+0x3e4>
 2000564:	e59d1020 	ldr	r1, [sp, #32]
 2000568:	e0831001 	add	r1, r3, r1
 200056c:	e0811000 	add	r1, r1, r0
 2000570:	e2811201 	add	r1, r1, #268435456	; 0x10000000
 2000574:	e2811601 	add	r1, r1, #1048576	; 0x100000
 2000578:	e5d11000 	ldrb	r1, [r1]
 200057c:	e2411080 	sub	r1, r1, #128	; 0x80
 2000580:	e6bf1071 	sxth	r1, r1
 2000584:	e1a04084 	lsl	r4, r4, #1
 2000588:	e2833001 	add	r3, r3, #1
 200058c:	e2822010 	add	r2, r2, #16
 2000590:	e18610b4 	strh	r1, [r6, r4]
 2000594:	e28ee008 	add	lr, lr, #8
 2000598:	e59d1018 	ldr	r1, [sp, #24]
 200059c:	e1510003 	cmp	r1, r3
 20005a0:	da00001d 	ble	200061c <benchmark+0x47c>
 20005a4:	e59d1028 	ldr	r1, [sp, #40]	; 0x28
 20005a8:	e24e4002 	sub	r4, lr, #2
 20005ac:	f5d2f020 	pld	[r2, #32]
 20005b0:	e15a0001 	cmp	sl, r1
 20005b4:	e1a01002 	mov	r1, r2
 20005b8:	e4819024 	str	r9, [r1], #36	; 0x24
 20005bc:	f5d1f000 	pld	[r1]
 20005c0:	e1c290b4 	strh	r9, [r2, #4]
 20005c4:	caffffb5 	bgt	20004a0 <benchmark+0x300>
 20005c8:	e59d1004 	ldr	r1, [sp, #4]
 20005cc:	e1c290b6 	strh	r9, [r2, #6]
 20005d0:	e15a0001 	cmp	sl, r1
 20005d4:	da000164 	ble	2000b6c <benchmark+0x9cc>
 20005d8:	e1580003 	cmp	r8, r3
 20005dc:	c0831000 	addgt	r1, r3, r0
 20005e0:	caffffbb 	bgt	20004d4 <benchmark+0x334>
 20005e4:	e1a04084 	lsl	r4, r4, #1
 20005e8:	e15a000c 	cmp	sl, ip
 20005ec:	e18690b4 	strh	r9, [r6, r4]
 20005f0:	da000150 	ble	2000b38 <benchmark+0x998>
 20005f4:	e15a0007 	cmp	sl, r7
 20005f8:	e1c290ba 	strh	r9, [r2, #10]
 20005fc:	da000004 	ble	2000614 <benchmark+0x474>
 2000600:	e1a0108e 	lsl	r1, lr, #1
 2000604:	e28e4001 	add	r4, lr, #1
 2000608:	e18690b1 	strh	r9, [r6, r1]
 200060c:	e3a01000 	mov	r1, #0
 2000610:	eaffffdb 	b	2000584 <benchmark+0x3e4>
 2000614:	e3a01000 	mov	r1, #0
 2000618:	eaffffc8 	b	2000540 <benchmark+0x3a0>
 200061c:	e59db038 	ldr	fp, [sp, #56]	; 0x38
 2000620:	e59d3024 	ldr	r3, [sp, #36]	; 0x24
 2000624:	e28bb008 	add	fp, fp, #8
 2000628:	e08bb003 	add	fp, fp, r3
 200062c:	e59d3044 	ldr	r3, [sp, #68]	; 0x44
 2000630:	e2877008 	add	r7, r7, #8
 2000634:	e59d2008 	ldr	r2, [sp, #8]
 2000638:	e28cc008 	add	ip, ip, #8
 200063c:	e0822003 	add	r2, r2, r3
 2000640:	e58d2008 	str	r2, [sp, #8]
 2000644:	e59d2048 	ldr	r2, [sp, #72]	; 0x48
 2000648:	e1570002 	cmp	r7, r2
 200064c:	e59d200c 	ldr	r2, [sp, #12]
 2000650:	e0822003 	add	r2, r2, r3
 2000654:	e58d200c 	str	r2, [sp, #12]
 2000658:	e59d2010 	ldr	r2, [sp, #16]
 200065c:	e0822003 	add	r2, r2, r3
 2000660:	e58d2010 	str	r2, [sp, #16]
 2000664:	e59d2004 	ldr	r2, [sp, #4]
 2000668:	e2822008 	add	r2, r2, #8
 200066c:	e58d2004 	str	r2, [sp, #4]
 2000670:	e59d2014 	ldr	r2, [sp, #20]
 2000674:	e0823003 	add	r3, r2, r3
 2000678:	e58d3014 	str	r3, [sp, #20]
 200067c:	1affff03 	bne	2000290 <benchmark+0xf0>
 2000680:	e1a03005 	mov	r3, r5
 2000684:	e59d201c 	ldr	r2, [sp, #28]
 2000688:	e59f1568 	ldr	r1, [pc, #1384]	; 2000bf8 <benchmark+0xa58>
 200068c:	e282202c 	add	r2, r2, #44	; 0x2c
 2000690:	e1520001 	cmp	r2, r1
 2000694:	e58d201c 	str	r2, [sp, #28]
 2000698:	1afffed4 	bne	20001f0 <benchmark+0x50>
 200069c:	e59d7054 	ldr	r7, [sp, #84]	; 0x54
 20006a0:	f57ff06f 	isb	sy
 20006a4:	ee192f1d 	mrc	15, 0, r2, cr9, cr13, {0}
 20006a8:	e3a01000 	mov	r1, #0
 20006ac:	e0423003 	sub	r3, r2, r3
 20006b0:	e1570001 	cmp	r7, r1
 20006b4:	e3411060 	movt	r1, #4192	; 0x1060
 20006b8:	e5813030 	str	r3, [r1, #48]	; 0x30
 20006bc:	0a00054c 	beq	2001bf4 <benchmark+0x1a54>
 20006c0:	e3a05b01 	mov	r5, #1024	; 0x400
 20006c4:	e3a06000 	mov	r6, #0
 20006c8:	e301400a 	movw	r4, #4106	; 0x100a
 20006cc:	e3a08000 	mov	r8, #0
 20006d0:	e3023000 	movw	r3, #8192	; 0x2000
 20006d4:	e3415100 	movt	r5, #4352	; 0x1100
 20006d8:	e3416062 	movt	r6, #4194	; 0x1062
 20006dc:	e3414060 	movt	r4, #4192	; 0x1060
 20006e0:	e1a0b008 	mov	fp, r8
 20006e4:	e3403200 	movt	r3, #512	; 0x200
 20006e8:	e58d30cc 	str	r3, [sp, #204]	; 0xcc
 20006ec:	e59d10cc 	ldr	r1, [sp, #204]	; 0xcc
 20006f0:	e2853b02 	add	r3, r5, #2048	; 0x800
 20006f4:	e59f0508 	ldr	r0, [pc, #1288]	; 2000c04 <benchmark+0xa64>
 20006f8:	e2452b01 	sub	r2, r5, #1024	; 0x400
 20006fc:	e1520000 	cmp	r2, r0
 2000700:	31510003 	cmpcc	r1, r3
 2000704:	e3023000 	movw	r3, #8192	; 0x2000
 2000708:	e3403200 	movt	r3, #512	; 0x200
 200070c:	e1a02005 	mov	r2, r5
 2000710:	3a0003e8 	bcc	20016b8 <benchmark+0x1518>
 2000714:	e2421b01 	sub	r1, r2, #1024	; 0x400
 2000718:	e59f04e4 	ldr	r0, [pc, #1252]	; 2000c04 <benchmark+0xa64>
 200071c:	f4622aef 	vld1.64	{d18-d19}, [r2 :128]
 2000720:	f4610aef 	vld1.64	{d16-d17}, [r1 :128]
 2000724:	e2821b01 	add	r1, r2, #1024	; 0x400
 2000728:	e2822010 	add	r2, r2, #16
 200072c:	f4614aef 	vld1.64	{d20-d21}, [r1 :128]
 2000730:	e1a01003 	mov	r1, r3
 2000734:	e2833030 	add	r3, r3, #48	; 0x30
 2000738:	e1530000 	cmp	r3, r0
 200073c:	f441051d 	vst3.8	{d16,d18,d20}, [r1 :64]!
 2000740:	f441151f 	vst3.8	{d17,d19,d21}, [r1 :64]
 2000744:	1afffff2 	bne	2000714 <benchmark+0x574>
 2000748:	e59f34ac 	ldr	r3, [pc, #1196]	; 2000bfc <benchmark+0xa5c>
 200074c:	e3a02000 	mov	r2, #0
 2000750:	e58d60e4 	str	r6, [sp, #228]	; 0xe4
 2000754:	e1a09005 	mov	r9, r5
 2000758:	e58d8120 	str	r8, [sp, #288]	; 0x120
 200075c:	e1a08006 	mov	r8, r6
 2000760:	e58d30b4 	str	r3, [sp, #180]	; 0xb4
 2000764:	e1a06007 	mov	r6, r7
 2000768:	e1a03002 	mov	r3, r2
 200076c:	e1a07004 	mov	r7, r4
 2000770:	e3413060 	movt	r3, #4192	; 0x1060
 2000774:	e58d20b8 	str	r2, [sp, #184]	; 0xb8
 2000778:	e58d3104 	str	r3, [sp, #260]	; 0x104
 200077c:	e58d20d0 	str	r2, [sp, #208]	; 0xd0
 2000780:	e59d30d0 	ldr	r3, [sp, #208]	; 0xd0
 2000784:	e59d2104 	ldr	r2, [sp, #260]	; 0x104
 2000788:	e3530006 	cmp	r3, #6
 200078c:	e5823008 	str	r3, [r2, #8]
 2000790:	e2033001 	and	r3, r3, #1
 2000794:	e59d20cc 	ldr	r2, [sp, #204]	; 0xcc
 2000798:	03a0c000 	moveq	ip, #0
 200079c:	e0822783 	add	r2, r2, r3, lsl #15
 20007a0:	01a00002 	moveq	r0, r2
 20007a4:	e58d20ac 	str	r2, [sp, #172]	; 0xac
 20007a8:	0a0000fd 	beq	2000ba4 <benchmark+0xa04>
 20007ac:	f57ff06f 	isb	sy
 20007b0:	ee192f1d 	mrc	15, 0, r2, cr9, cr13, {0}
 20007b4:	e58d2108 	str	r2, [sp, #264]	; 0x108
 20007b8:	e2233001 	eor	r3, r3, #1
 20007bc:	e59d20cc 	ldr	r2, [sp, #204]	; 0xcc
 20007c0:	e59d40b4 	ldr	r4, [sp, #180]	; 0xb4
 20007c4:	e082a783 	add	sl, r2, r3, lsl #15
 20007c8:	e514302c 	ldr	r3, [r4, #-44]	; 0xffffffd4
 20007cc:	e514101c 	ldr	r1, [r4, #-28]	; 0xffffffe4
 20007d0:	f5d4f000 	pld	[r4]
 20007d4:	e1a00003 	mov	r0, r3
 20007d8:	e58d30d8 	str	r3, [sp, #216]	; 0xd8
 20007dc:	e58d10c4 	str	r1, [sp, #196]	; 0xc4
 20007e0:	fa00050c 	blx	2001c18 <__divsi3>
 20007e4:	e5142020 	ldr	r2, [r4, #-32]	; 0xffffffe0
 20007e8:	e1a01004 	mov	r1, r4
 20007ec:	e514e028 	ldr	lr, [r4, #-40]	; 0xffffffd8
 20007f0:	e1a0c000 	mov	ip, r0
 20007f4:	f5d4f00c 	pld	[r4, #12]
 20007f8:	e0040090 	mul	r4, r0, r0
 20007fc:	e5115024 	ldr	r5, [r1, #-36]	; 0xffffffdc
 2000800:	e0030292 	mul	r3, r2, r2
 2000804:	e58de0e8 	str	lr, [sp, #232]	; 0xe8
 2000808:	e3540000 	cmp	r4, #0
 200080c:	e58d4030 	str	r4, [sp, #48]	; 0x30
 2000810:	e003039e 	mul	r3, lr, r3
 2000814:	e2833003 	add	r3, r3, #3
 2000818:	e3c34003 	bic	r4, r3, #3
 200081c:	e58d4084 	str	r4, [sp, #132]	; 0x84
 2000820:	0a0002f1 	beq	20013ec <benchmark+0x124c>
 2000824:	e0030e92 	mul	r3, r2, lr
 2000828:	e58d50dc 	str	r5, [sp, #220]	; 0xdc
 200082c:	e5111018 	ldr	r1, [r1, #-24]	; 0xffffffe8
 2000830:	e58da124 	str	sl, [sp, #292]	; 0x124
 2000834:	e58d612c 	str	r6, [sp, #300]	; 0x12c
 2000838:	e0030392 	mul	r3, r2, r3
 200083c:	e58d10c8 	str	r1, [sp, #200]	; 0xc8
 2000840:	e3a01000 	mov	r1, #0
 2000844:	e58d20d4 	str	r2, [sp, #212]	; 0xd4
 2000848:	e58d10b0 	str	r1, [sp, #176]	; 0xb0
 200084c:	e59d10b8 	ldr	r1, [sp, #184]	; 0xb8
 2000850:	e1a00083 	lsl	r0, r3, #1
 2000854:	e1a031ae 	lsr	r3, lr, #3
 2000858:	e58d011c 	str	r0, [sp, #284]	; 0x11c
 200085c:	e1a0008e 	lsl	r0, lr, #1
 2000860:	e58d00e0 	str	r0, [sp, #224]	; 0xe0
 2000864:	e1a00203 	lsl	r0, r3, #4
 2000868:	e1a03285 	lsl	r3, r5, #5
 200086c:	e58d0004 	str	r0, [sp, #4]
 2000870:	e1a00085 	lsl	r0, r5, #1
 2000874:	e58d00c0 	str	r0, [sp, #192]	; 0xc0
 2000878:	e2630000 	rsb	r0, r3, #0
 200087c:	e1a03104 	lsl	r3, r4, #2
 2000880:	e2435008 	sub	r5, r3, #8
 2000884:	e59d30d8 	ldr	r3, [sp, #216]	; 0xd8
 2000888:	e58d5090 	str	r5, [sp, #144]	; 0x90
 200088c:	e24e5001 	sub	r5, lr, #1
 2000890:	e58d50bc 	str	r5, [sp, #188]	; 0xbc
 2000894:	e0030e93 	mul	r3, r3, lr
 2000898:	e58d301c 	str	r3, [sp, #28]
 200089c:	e59d30e0 	ldr	r3, [sp, #224]	; 0xe0
 20008a0:	e0030392 	mul	r3, r2, r3
 20008a4:	e58d3028 	str	r3, [sp, #40]	; 0x28
 20008a8:	e3c53007 	bic	r3, r5, #7
 20008ac:	e2833008 	add	r3, r3, #8
 20008b0:	e58d3010 	str	r3, [sp, #16]
 20008b4:	e1a03084 	lsl	r3, r4, #1
 20008b8:	e58d3064 	str	r3, [sp, #100]	; 0x64
 20008bc:	e1a03184 	lsl	r3, r4, #3
 20008c0:	e58d3088 	str	r3, [sp, #136]	; 0x88
 20008c4:	e1a03204 	lsl	r3, r4, #4
 20008c8:	e1a04104 	lsl	r4, r4, #2
 20008cc:	e58d30f0 	str	r3, [sp, #240]	; 0xf0
 20008d0:	e59d310c 	ldr	r3, [sp, #268]	; 0x10c
 20008d4:	e0835081 	add	r5, r3, r1, lsl #1
 20008d8:	e59d30dc 	ldr	r3, [sp, #220]	; 0xdc
 20008dc:	e3a01000 	mov	r1, #0
 20008e0:	e58d108c 	str	r1, [sp, #140]	; 0x8c
 20008e4:	e58d5128 	str	r5, [sp, #296]	; 0x128
 20008e8:	e1a03103 	lsl	r3, r3, #2
 20008ec:	e58d30f8 	str	r3, [sp, #248]	; 0xf8
 20008f0:	e59d3030 	ldr	r3, [sp, #48]	; 0x30
 20008f4:	e2433001 	sub	r3, r3, #1
 20008f8:	e16f3f13 	clz	r3, r3
 20008fc:	e1a032a3 	lsr	r3, r3, #5
 2000900:	e58d30ec 	str	r3, [sp, #236]	; 0xec
 2000904:	e3ce3007 	bic	r3, lr, #7
 2000908:	e59de0c0 	ldr	lr, [sp, #192]	; 0xc0
 200090c:	e58d30f4 	str	r3, [sp, #244]	; 0xf4
 2000910:	e04a300e 	sub	r3, sl, lr
 2000914:	e58d3100 	str	r3, [sp, #256]	; 0x100
 2000918:	e58d0130 	str	r0, [sp, #304]	; 0x130
 200091c:	e58d913c 	str	r9, [sp, #316]	; 0x13c
 2000920:	e1a0900e 	mov	r9, lr
 2000924:	e58d7134 	str	r7, [sp, #308]	; 0x134
 2000928:	e58d8138 	str	r8, [sp, #312]	; 0x138
 200092c:	e59d30ec 	ldr	r3, [sp, #236]	; 0xec
 2000930:	e3021000 	movw	r1, #8192	; 0x2000
 2000934:	e59d008c 	ldr	r0, [sp, #140]	; 0x8c
 2000938:	e3401201 	movt	r1, #513	; 0x201
 200093c:	e58d4038 	str	r4, [sp, #56]	; 0x38
 2000940:	e1a06001 	mov	r6, r1
 2000944:	e59d80d8 	ldr	r8, [sp, #216]	; 0xd8
 2000948:	e3530000 	cmp	r3, #0
 200094c:	e59d70e0 	ldr	r7, [sp, #224]	; 0xe0
 2000950:	13a02004 	movne	r2, #4
 2000954:	e59d50f4 	ldr	r5, [sp, #244]	; 0xf4
 2000958:	03a02020 	moveq	r2, #32
 200095c:	e59d40e8 	ldr	r4, [sp, #232]	; 0xe8
 2000960:	e0823000 	add	r3, r2, r0
 2000964:	e58d30a8 	str	r3, [sp, #168]	; 0xa8
 2000968:	e58d103c 	str	r1, [sp, #60]	; 0x3c
 200096c:	e58d9040 	str	r9, [sp, #64]	; 0x40
 2000970:	f2808050 	vmov.i32	q4, #0	; 0x00000000
 2000974:	e1a09000 	mov	r9, r0
 2000978:	e1a02006 	mov	r2, r6
 200097c:	e2803004 	add	r3, r0, #4
 2000980:	e58d3024 	str	r3, [sp, #36]	; 0x24
 2000984:	e58dc020 	str	ip, [sp, #32]
 2000988:	e58d6044 	str	r6, [sp, #68]	; 0x44
 200098c:	e59d1020 	ldr	r1, [sp, #32]
 2000990:	e1a00009 	mov	r0, r9
 2000994:	e1a0a002 	mov	sl, r2
 2000998:	e58d2008 	str	r2, [sp, #8]
 200099c:	fa000542 	blx	2001eac <__aeabi_idivmod>
 20009a0:	e59d30c4 	ldr	r3, [sp, #196]	; 0xc4
 20009a4:	e1a0200a 	mov	r2, sl
 20009a8:	e59dc0d4 	ldr	ip, [sp, #212]	; 0xd4
 20009ac:	e0000093 	mul	r0, r3, r0
 20009b0:	e35c0000 	cmp	ip, #0
 20009b4:	e0010193 	mul	r1, r3, r1
 20009b8:	e59d30c8 	ldr	r3, [sp, #200]	; 0xc8
 20009bc:	e040e003 	sub	lr, r0, r3
 20009c0:	e0413003 	sub	r3, r1, r3
 20009c4:	da00009d 	ble	2000c40 <benchmark+0xaa0>
 20009c8:	e020389e 	mla	r0, lr, r8, r3
 20009cc:	e59d10ac 	ldr	r1, [sp, #172]	; 0xac
 20009d0:	e58d902c 	str	r9, [sp, #44]	; 0x2c
 20009d4:	e59d90bc 	ldr	r9, [sp, #188]	; 0xbc
 20009d8:	e08c6003 	add	r6, ip, r3
 20009dc:	e58d3014 	str	r3, [sp, #20]
 20009e0:	e1a0300a 	mov	r3, sl
 20009e4:	e0201094 	mla	r0, r4, r0, r1
 20009e8:	e58d2034 	str	r2, [sp, #52]	; 0x34
 20009ec:	e08c100e 	add	r1, ip, lr
 20009f0:	e58d1018 	str	r1, [sp, #24]
 20009f4:	e1a0a000 	mov	sl, r0
 20009f8:	e59d1014 	ldr	r1, [sp, #20]
 20009fc:	e1a0c00a 	mov	ip, sl
 2000a00:	e1a02003 	mov	r2, r3
 2000a04:	e58d3008 	str	r3, [sp, #8]
 2000a08:	e58da00c 	str	sl, [sp, #12]
 2000a0c:	ea00000e 	b	2000a4c <benchmark+0x8ac>
 2000a10:	e1580001 	cmp	r8, r1
 2000a14:	9a00000e 	bls	2000a54 <benchmark+0x8b4>
 2000a18:	e3540003 	cmp	r4, #3
 2000a1c:	1a000068 	bne	2000bc4 <benchmark+0xa24>
 2000a20:	e5dc3000 	ldrb	r3, [ip]
 2000a24:	e1c230b0 	strh	r3, [r2]
 2000a28:	e5dc3001 	ldrb	r3, [ip, #1]
 2000a2c:	e1c230b2 	strh	r3, [r2, #2]
 2000a30:	e5dc3002 	ldrb	r3, [ip, #2]
 2000a34:	e1c230b4 	strh	r3, [r2, #4]
 2000a38:	e2811001 	add	r1, r1, #1
 2000a3c:	e0822007 	add	r2, r2, r7
 2000a40:	e1510006 	cmp	r1, r6
 2000a44:	e08cc004 	add	ip, ip, r4
 2000a48:	0a00006e 	beq	2000c08 <benchmark+0xa68>
 2000a4c:	e158000e 	cmp	r8, lr
 2000a50:	8affffee 	bhi	2000a10 <benchmark+0x870>
 2000a54:	e3540000 	cmp	r4, #0
 2000a58:	dafffff6 	ble	2000a38 <benchmark+0x898>
 2000a5c:	e3590006 	cmp	r9, #6
 2000a60:	9a0002ca 	bls	2001590 <benchmark+0x13f0>
 2000a64:	e59d0004 	ldr	r0, [sp, #4]
 2000a68:	e1a03002 	mov	r3, r2
 2000a6c:	e0800002 	add	r0, r0, r2
 2000a70:	f4038a4d 	vst1.16	{d8-d9}, [r3]!
 2000a74:	e1530000 	cmp	r3, r0
 2000a78:	1afffffc 	bne	2000a70 <benchmark+0x8d0>
 2000a7c:	e1540005 	cmp	r4, r5
 2000a80:	0affffec 	beq	2000a38 <benchmark+0x898>
 2000a84:	e1a00005 	mov	r0, r5
 2000a88:	e2803001 	add	r3, r0, #1
 2000a8c:	e1540003 	cmp	r4, r3
 2000a90:	e1a03080 	lsl	r3, r0, #1
 2000a94:	e182b0b3 	strh	fp, [r2, r3]
 2000a98:	daffffe6 	ble	2000a38 <benchmark+0x898>
 2000a9c:	e280a002 	add	sl, r0, #2
 2000aa0:	e0823003 	add	r3, r2, r3
 2000aa4:	e154000a 	cmp	r4, sl
 2000aa8:	e1c3b0b2 	strh	fp, [r3, #2]
 2000aac:	daffffe1 	ble	2000a38 <benchmark+0x898>
 2000ab0:	e280a003 	add	sl, r0, #3
 2000ab4:	e1c3b0b4 	strh	fp, [r3, #4]
 2000ab8:	e154000a 	cmp	r4, sl
 2000abc:	daffffdd 	ble	2000a38 <benchmark+0x898>
 2000ac0:	e280a004 	add	sl, r0, #4
 2000ac4:	e1c3b0b6 	strh	fp, [r3, #6]
 2000ac8:	e154000a 	cmp	r4, sl
 2000acc:	daffffd9 	ble	2000a38 <benchmark+0x898>
 2000ad0:	e280a005 	add	sl, r0, #5
 2000ad4:	e1c3b0b8 	strh	fp, [r3, #8]
 2000ad8:	e154000a 	cmp	r4, sl
 2000adc:	daffffd5 	ble	2000a38 <benchmark+0x898>
 2000ae0:	e2800006 	add	r0, r0, #6
 2000ae4:	e1c3b0ba 	strh	fp, [r3, #10]
 2000ae8:	e1540000 	cmp	r4, r0
 2000aec:	c1c3b0bc 	strhgt	fp, [r3, #12]
 2000af0:	eaffffd0 	b	2000a38 <benchmark+0x898>
 2000af4:	e1a0100e 	mov	r1, lr
 2000af8:	eafffe03 	b	200030c <benchmark+0x16c>
 2000afc:	e15a0001 	cmp	sl, r1
 2000b00:	e1c290b6 	strh	r9, [r2, #6]
 2000b04:	cafffeb6 	bgt	20005e4 <benchmark+0x444>
 2000b08:	e1a04084 	lsl	r4, r4, #1
 2000b0c:	e15a000c 	cmp	sl, ip
 2000b10:	e18690b4 	strh	r9, [r6, r4]
 2000b14:	da000007 	ble	2000b38 <benchmark+0x998>
 2000b18:	e15a0007 	cmp	sl, r7
 2000b1c:	e1c290ba 	strh	r9, [r2, #10]
 2000b20:	cafffeb6 	bgt	2000600 <benchmark+0x460>
 2000b24:	e3a01000 	mov	r1, #0
 2000b28:	e28e4001 	add	r4, lr, #1
 2000b2c:	e1c210bc 	strh	r1, [r2, #12]
 2000b30:	e3a01000 	mov	r1, #0
 2000b34:	eafffe92 	b	2000584 <benchmark+0x3e4>
 2000b38:	e24e4001 	sub	r4, lr, #1
 2000b3c:	e1a04084 	lsl	r4, r4, #1
 2000b40:	e15a0007 	cmp	sl, r7
 2000b44:	e18690b4 	strh	r9, [r6, r4]
 2000b48:	dafffeb1 	ble	2000614 <benchmark+0x474>
 2000b4c:	e1580003 	cmp	r8, r3
 2000b50:	c0831000 	addgt	r1, r3, r0
 2000b54:	cafffe72 	bgt	2000524 <benchmark+0x384>
 2000b58:	e1a0108e 	lsl	r1, lr, #1
 2000b5c:	e28e4001 	add	r4, lr, #1
 2000b60:	e18690b1 	strh	r9, [r6, r1]
 2000b64:	e3a01000 	mov	r1, #0
 2000b68:	eafffe85 	b	2000584 <benchmark+0x3e4>
 2000b6c:	e1a04084 	lsl	r4, r4, #1
 2000b70:	e15a000c 	cmp	sl, ip
 2000b74:	e18690b4 	strh	r9, [r6, r4]
 2000b78:	e24e4001 	sub	r4, lr, #1
 2000b7c:	daffffee 	ble	2000b3c <benchmark+0x99c>
 2000b80:	e1580003 	cmp	r8, r3
 2000b84:	c0831000 	addgt	r1, r3, r0
 2000b88:	cafffe5b 	bgt	20004fc <benchmark+0x35c>
 2000b8c:	eaffffe1 	b	2000b18 <benchmark+0x978>
 2000b90:	e28cc001 	add	ip, ip, #1
 2000b94:	e1a01341 	asr	r1, r1, #6
 2000b98:	e35c0080 	cmp	ip, #128	; 0x80
 2000b9c:	e4c01001 	strb	r1, [r0], #1
 2000ba0:	0affff01 	beq	20007ac <benchmark+0x60c>
 2000ba4:	e3a02000 	mov	r2, #0
 2000ba8:	e3a01020 	mov	r1, #32
 2000bac:	e7d0e382 	ldrb	lr, [r0, r2, lsl #7]
 2000bb0:	e2822001 	add	r2, r2, #1
 2000bb4:	e3520040 	cmp	r2, #64	; 0x40
 2000bb8:	e081100e 	add	r1, r1, lr
 2000bbc:	1afffffa 	bne	2000bac <benchmark+0xa0c>
 2000bc0:	eafffff2 	b	2000b90 <benchmark+0x9f0>
 2000bc4:	e3540000 	cmp	r4, #0
 2000bc8:	daffff9a 	ble	2000a38 <benchmark+0x898>
 2000bcc:	e59d3010 	ldr	r3, [sp, #16]
 2000bd0:	e1a00002 	mov	r0, r2
 2000bd4:	e083a00c 	add	sl, r3, ip
 2000bd8:	e1a0300c 	mov	r3, ip
 2000bdc:	f463070d 	vld1.8	{d16}, [r3]!
 2000be0:	f3c80a30 	vmovl.u8	q8, d16
 2000be4:	e153000a 	cmp	r3, sl
 2000be8:	f4400a4d 	vst1.16	{d16-d17}, [r0]!
 2000bec:	1afffffa 	bne	2000bdc <benchmark+0xa3c>
 2000bf0:	eaffff90 	b	2000a38 <benchmark+0x898>
 2000bf4:	02001efc 	.word	0x02001efc
 2000bf8:	02002030 	.word	0x02002030
 2000bfc:	02001ef8 	.word	0x02001ef8
 2000c00:	0200a000 	.word	0x0200a000
 2000c04:	02002c00 	.word	0x02002c00
 2000c08:	e59d2028 	ldr	r2, [sp, #40]	; 0x28
 2000c0c:	e28ee001 	add	lr, lr, #1
 2000c10:	e59d3008 	ldr	r3, [sp, #8]
 2000c14:	e59da00c 	ldr	sl, [sp, #12]
 2000c18:	e0833002 	add	r3, r3, r2
 2000c1c:	e59d2018 	ldr	r2, [sp, #24]
 2000c20:	e15e0002 	cmp	lr, r2
 2000c24:	e59d201c 	ldr	r2, [sp, #28]
 2000c28:	e08aa002 	add	sl, sl, r2
 2000c2c:	1affff71 	bne	20009f8 <benchmark+0x858>
 2000c30:	e59d2034 	ldr	r2, [sp, #52]	; 0x34
 2000c34:	e59d311c 	ldr	r3, [sp, #284]	; 0x11c
 2000c38:	e59d902c 	ldr	r9, [sp, #44]	; 0x2c
 2000c3c:	e083a002 	add	sl, r3, r2
 2000c40:	e59d3064 	ldr	r3, [sp, #100]	; 0x64
 2000c44:	e3540003 	cmp	r4, #3
 2000c48:	e2899001 	add	r9, r9, #1
 2000c4c:	01cab0b0 	strheq	fp, [sl]
 2000c50:	e0822003 	add	r2, r2, r3
 2000c54:	e59d3024 	ldr	r3, [sp, #36]	; 0x24
 2000c58:	e1590003 	cmp	r9, r3
 2000c5c:	1affff4a 	bne	200098c <benchmark+0x7ec>
 2000c60:	e59d30a8 	ldr	r3, [sp, #168]	; 0xa8
 2000c64:	e1a00009 	mov	r0, r9
 2000c68:	e59d6044 	ldr	r6, [sp, #68]	; 0x44
 2000c6c:	e59dc020 	ldr	ip, [sp, #32]
 2000c70:	e1530009 	cmp	r3, r9
 2000c74:	e59d3088 	ldr	r3, [sp, #136]	; 0x88
 2000c78:	e0866003 	add	r6, r6, r3
 2000c7c:	caffff3b 	bgt	2000970 <benchmark+0x7d0>
 2000c80:	e59d60dc 	ldr	r6, [sp, #220]	; 0xdc
 2000c84:	e59d4038 	ldr	r4, [sp, #56]	; 0x38
 2000c88:	e59d103c 	ldr	r1, [sp, #60]	; 0x3c
 2000c8c:	e3560000 	cmp	r6, #0
 2000c90:	e59d9040 	ldr	r9, [sp, #64]	; 0x40
 2000c94:	da0001c6 	ble	20013b4 <benchmark+0x1214>
 2000c98:	e59d50c0 	ldr	r5, [sp, #192]	; 0xc0
 2000c9c:	e2462001 	sub	r2, r6, #1
 2000ca0:	e3c22007 	bic	r2, r2, #7
 2000ca4:	e59d30a8 	ldr	r3, [sp, #168]	; 0xa8
 2000ca8:	e282200a 	add	r2, r2, #10
 2000cac:	e59d0030 	ldr	r0, [sp, #48]	; 0x30
 2000cb0:	e58d20fc 	str	r2, [sp, #252]	; 0xfc
 2000cb4:	e0492005 	sub	r2, r9, r5
 2000cb8:	e082e006 	add	lr, r2, r6
 2000cbc:	e59d2100 	ldr	r2, [sp, #256]	; 0x100
 2000cc0:	e1530000 	cmp	r3, r0
 2000cc4:	e58de148 	str	lr, [sp, #328]	; 0x148
 2000cc8:	a1a03000 	movge	r3, r0
 2000ccc:	e58dc140 	str	ip, [sp, #320]	; 0x140
 2000cd0:	e0892002 	add	r2, r9, r2
 2000cd4:	e58d30a4 	str	r3, [sp, #164]	; 0xa4
 2000cd8:	e2422002 	sub	r2, r2, #2
 2000cdc:	e08e3005 	add	r3, lr, r5
 2000ce0:	e58d2114 	str	r2, [sp, #276]	; 0x114
 2000ce4:	e1a0e001 	mov	lr, r1
 2000ce8:	e59d2124 	ldr	r2, [sp, #292]	; 0x124
 2000cec:	e58d3118 	str	r3, [sp, #280]	; 0x118
 2000cf0:	e58d9144 	str	r9, [sp, #324]	; 0x144
 2000cf4:	e2422002 	sub	r2, r2, #2
 2000cf8:	e0822009 	add	r2, r2, r9
 2000cfc:	e58d2110 	str	r2, [sp, #272]	; 0x110
 2000d00:	e59d2128 	ldr	r2, [sp, #296]	; 0x128
 2000d04:	e58d2080 	str	r2, [sp, #128]	; 0x80
 2000d08:	e3a02002 	mov	r2, #2
 2000d0c:	e58d202c 	str	r2, [sp, #44]	; 0x2c
 2000d10:	e3a02000 	mov	r2, #0
 2000d14:	e58d2068 	str	r2, [sp, #104]	; 0x68
 2000d18:	e59d308c 	ldr	r3, [sp, #140]	; 0x8c
 2000d1c:	e59d2030 	ldr	r2, [sp, #48]	; 0x30
 2000d20:	e1530002 	cmp	r3, r2
 2000d24:	e59d2068 	ldr	r2, [sp, #104]	; 0x68
 2000d28:	e59d302c 	ldr	r3, [sp, #44]	; 0x2c
 2000d2c:	a59dc08c 	ldrge	ip, [sp, #140]	; 0x8c
 2000d30:	e2821004 	add	r1, r2, #4
 2000d34:	e58d1098 	str	r1, [sp, #152]	; 0x98
 2000d38:	e282100c 	add	r1, r2, #12
 2000d3c:	e58d109c 	str	r1, [sp, #156]	; 0x9c
 2000d40:	e2821010 	add	r1, r2, #16
 2000d44:	e58d1038 	str	r1, [sp, #56]	; 0x38
 2000d48:	e2821014 	add	r1, r2, #20
 2000d4c:	e58d103c 	str	r1, [sp, #60]	; 0x3c
 2000d50:	e2821018 	add	r1, r2, #24
 2000d54:	e282201c 	add	r2, r2, #28
 2000d58:	e1a03103 	lsl	r3, r3, #2
 2000d5c:	e58d1040 	str	r1, [sp, #64]	; 0x40
 2000d60:	e58d2044 	str	r2, [sp, #68]	; 0x44
 2000d64:	aa000125 	bge	2001200 <benchmark+0x1060>
 2000d68:	e59d10b4 	ldr	r1, [sp, #180]	; 0xb4
 2000d6c:	e1a09006 	mov	r9, r6
 2000d70:	e59dc08c 	ldr	ip, [sp, #140]	; 0x8c
 2000d74:	e1a0600e 	mov	r6, lr
 2000d78:	e59d00f8 	ldr	r0, [sp, #248]	; 0xf8
 2000d7c:	e5118010 	ldr	r8, [r1, #-16]
 2000d80:	e5112008 	ldr	r2, [r1, #-8]
 2000d84:	e511a004 	ldr	sl, [r1, #-4]
 2000d88:	e0833008 	add	r3, r3, r8
 2000d8c:	e511500c 	ldr	r5, [r1, #-12]
 2000d90:	e2833201 	add	r3, r3, #268435456	; 0x10000000
 2000d94:	e58d2034 	str	r2, [sp, #52]	; 0x34
 2000d98:	e2833601 	add	r3, r3, #1048576	; 0x100000
 2000d9c:	e58de14c 	str	lr, [sp, #332]	; 0x14c
 2000da0:	e58d304c 	str	r3, [sp, #76]	; 0x4c
 2000da4:	e2423002 	sub	r3, r2, #2
 2000da8:	e3a02001 	mov	r2, #1
 2000dac:	e1a0e00c 	mov	lr, ip
 2000db0:	e1a07312 	lsl	r7, r2, r3
 2000db4:	e59d302c 	ldr	r3, [sp, #44]	; 0x2c
 2000db8:	e59d2110 	ldr	r2, [sp, #272]	; 0x110
 2000dbc:	e1a0c004 	mov	ip, r4
 2000dc0:	e58d8094 	str	r8, [sp, #148]	; 0x94
 2000dc4:	e1a08007 	mov	r8, r7
 2000dc8:	e2431001 	sub	r1, r3, #1
 2000dcc:	e0822003 	add	r2, r2, r3
 2000dd0:	e58d10a0 	str	r1, [sp, #160]	; 0xa0
 2000dd4:	e58d2060 	str	r2, [sp, #96]	; 0x60
 2000dd8:	e2831001 	add	r1, r3, #1
 2000ddc:	e59d2114 	ldr	r2, [sp, #276]	; 0x114
 2000de0:	e58d1048 	str	r1, [sp, #72]	; 0x48
 2000de4:	e2831002 	add	r1, r3, #2
 2000de8:	e58d1050 	str	r1, [sp, #80]	; 0x50
 2000dec:	e2831003 	add	r1, r3, #3
 2000df0:	e0822003 	add	r2, r2, r3
 2000df4:	e58d1054 	str	r1, [sp, #84]	; 0x54
 2000df8:	e1a07002 	mov	r7, r2
 2000dfc:	e2831004 	add	r1, r3, #4
 2000e00:	e2833005 	add	r3, r3, #5
 2000e04:	e58d105c 	str	r1, [sp, #92]	; 0x5c
 2000e08:	e58d3058 	str	r3, [sp, #88]	; 0x58
 2000e0c:	e59d3084 	ldr	r3, [sp, #132]	; 0x84
 2000e10:	f2c0e050 	vmov.i32	q15, #0	; 0x00000000
 2000e14:	e3530000 	cmp	r3, #0
 2000e18:	f22e21fe 	vorr	q1, q15, q15
 2000e1c:	f22e01fe 	vorr	q0, q15, q15
 2000e20:	f26e41fe 	vorr	q10, q15, q15
 2000e24:	f26e61fe 	vorr	q11, q15, q15
 2000e28:	f26e81fe 	vorr	q12, q15, q15
 2000e2c:	f26ea1fe 	vorr	q13, q15, q15
 2000e30:	f26ec1fe 	vorr	q14, q15, q15
 2000e34:	da000037 	ble	2000f18 <benchmark+0xd78>
 2000e38:	e59d3090 	ldr	r3, [sp, #144]	; 0x90
 2000e3c:	e59d2080 	ldr	r2, [sp, #128]	; 0x80
 2000e40:	e58d9008 	str	r9, [sp, #8]
 2000e44:	e2834008 	add	r4, r3, #8
 2000e48:	e59d3064 	ldr	r3, [sp, #100]	; 0x64
 2000e4c:	e0844006 	add	r4, r4, r6
 2000e50:	e0831006 	add	r1, r3, r6
 2000e54:	e1a09003 	mov	r9, r3
 2000e58:	e0413009 	sub	r3, r1, r9
 2000e5c:	f421575d 	vld1.16	{d5}, [r1 :64]!
 2000e60:	f423475c 	vld1.16	{d4}, [r3 :64], ip
 2000e64:	e1510004 	cmp	r1, r4
 2000e68:	f4236759 	vld1.16	{d6}, [r3 :64], r9
 2000e6c:	f423775f 	vld1.16	{d7}, [r3 :64]
 2000e70:	e1a03002 	mov	r3, r2
 2000e74:	f4632a6d 	vld1.16	{d18-d19}, [r3 :128]!
 2000e78:	f2d2c2c4 	vmlal.s16	q14, d18, d4[0]
 2000e7c:	f2d3a2c4 	vmlal.s16	q13, d19, d4[0]
 2000e80:	f2d282c5 	vmlal.s16	q12, d18, d5[0]
 2000e84:	f2d362c5 	vmlal.s16	q11, d19, d5[0]
 2000e88:	f2d242c6 	vmlal.s16	q10, d18, d6[0]
 2000e8c:	f29302c6 	vmlal.s16	q0, d19, d6[0]
 2000e90:	f29222c7 	vmlal.s16	q1, d18, d7[0]
 2000e94:	f2d3e2c7 	vmlal.s16	q15, d19, d7[0]
 2000e98:	f4630a6f 	vld1.16	{d16-d17}, [r3 :128]
 2000e9c:	e2823020 	add	r3, r2, #32
 2000ea0:	f2d0c2cc 	vmlal.s16	q14, d16, d4[1]
 2000ea4:	f2d1a2cc 	vmlal.s16	q13, d17, d4[1]
 2000ea8:	f2d082cd 	vmlal.s16	q12, d16, d5[1]
 2000eac:	f2d162cd 	vmlal.s16	q11, d17, d5[1]
 2000eb0:	f2d042ce 	vmlal.s16	q10, d16, d6[1]
 2000eb4:	f29102ce 	vmlal.s16	q0, d17, d6[1]
 2000eb8:	f29022cf 	vmlal.s16	q1, d16, d7[1]
 2000ebc:	f2d1e2cf 	vmlal.s16	q15, d17, d7[1]
 2000ec0:	f4630a6f 	vld1.16	{d16-d17}, [r3 :128]
 2000ec4:	e2823030 	add	r3, r2, #48	; 0x30
 2000ec8:	e2822040 	add	r2, r2, #64	; 0x40
 2000ecc:	f2d0c2e4 	vmlal.s16	q14, d16, d4[2]
 2000ed0:	f2d1a2e4 	vmlal.s16	q13, d17, d4[2]
 2000ed4:	f2d082e5 	vmlal.s16	q12, d16, d5[2]
 2000ed8:	f2d162e5 	vmlal.s16	q11, d17, d5[2]
 2000edc:	f2d042e6 	vmlal.s16	q10, d16, d6[2]
 2000ee0:	f29102e6 	vmlal.s16	q0, d17, d6[2]
 2000ee4:	f29022e7 	vmlal.s16	q1, d16, d7[2]
 2000ee8:	f2d1e2e7 	vmlal.s16	q15, d17, d7[2]
 2000eec:	f4630a6f 	vld1.16	{d16-d17}, [r3 :128]
 2000ef0:	f2d0c2ec 	vmlal.s16	q14, d16, d4[3]
 2000ef4:	f2d1a2ec 	vmlal.s16	q13, d17, d4[3]
 2000ef8:	f2d082ed 	vmlal.s16	q12, d16, d5[3]
 2000efc:	f2d162ed 	vmlal.s16	q11, d17, d5[3]
 2000f00:	f2d042ee 	vmlal.s16	q10, d16, d6[3]
 2000f04:	f29102ee 	vmlal.s16	q0, d17, d6[3]
 2000f08:	f29022ef 	vmlal.s16	q1, d16, d7[3]
 2000f0c:	f2d1e2ef 	vmlal.s16	q15, d17, d7[3]
 2000f10:	1affffd0 	bne	2000e58 <benchmark+0xcb8>
 2000f14:	e59d9008 	ldr	r9, [sp, #8]
 2000f18:	e59d30a0 	ldr	r3, [sp, #160]	; 0xa0
 2000f1c:	e1590003 	cmp	r9, r3
 2000f20:	e28d3e15 	add	r3, sp, #336	; 0x150
 2000f24:	f443ca9f 	vst1.32	{d28-d29}, [r3 :64]
 2000f28:	e28d3e16 	add	r3, sp, #352	; 0x160
 2000f2c:	f443aa9f 	vst1.32	{d26-d27}, [r3 :64]
 2000f30:	e28d3e17 	add	r3, sp, #368	; 0x170
 2000f34:	f4438a9f 	vst1.32	{d24-d25}, [r3 :64]
 2000f38:	e28d3d06 	add	r3, sp, #384	; 0x180
 2000f3c:	f4436a9f 	vst1.32	{d22-d23}, [r3 :64]
 2000f40:	e28d3e19 	add	r3, sp, #400	; 0x190
 2000f44:	f4434a9f 	vst1.32	{d20-d21}, [r3 :64]
 2000f48:	e28d3e1a 	add	r3, sp, #416	; 0x1a0
 2000f4c:	f4030a9f 	vst1.32	{d0-d1}, [r3 :64]
 2000f50:	e28d3e1b 	add	r3, sp, #432	; 0x1b0
 2000f54:	f4032a9f 	vst1.32	{d2-d3}, [r3 :64]
 2000f58:	e28d3d07 	add	r3, sp, #448	; 0x1c0
 2000f5c:	f443ea9f 	vst1.32	{d30-d31}, [r3 :64]
 2000f60:	e59d3068 	ldr	r3, [sp, #104]	; 0x68
 2000f64:	da00018b 	ble	2001598 <benchmark+0x13f8>
 2000f68:	e59d1094 	ldr	r1, [sp, #148]	; 0x94
 2000f6c:	e1a02007 	mov	r2, r7
 2000f70:	e58d7074 	str	r7, [sp, #116]	; 0x74
 2000f74:	e58de008 	str	lr, [sp, #8]
 2000f78:	e0833001 	add	r3, r3, r1
 2000f7c:	e1a07001 	mov	r7, r1
 2000f80:	e2833201 	add	r3, r3, #268435456	; 0x10000000
 2000f84:	e58de06c 	str	lr, [sp, #108]	; 0x6c
 2000f88:	e2833601 	add	r3, r3, #1048576	; 0x100000
 2000f8c:	e58dc070 	str	ip, [sp, #112]	; 0x70
 2000f90:	e58d3018 	str	r3, [sp, #24]
 2000f94:	e59d3098 	ldr	r3, [sp, #152]	; 0x98
 2000f98:	e58d0078 	str	r0, [sp, #120]	; 0x78
 2000f9c:	e58d607c 	str	r6, [sp, #124]	; 0x7c
 2000fa0:	e0833001 	add	r3, r3, r1
 2000fa4:	e2833201 	add	r3, r3, #268435456	; 0x10000000
 2000fa8:	e2833601 	add	r3, r3, #1048576	; 0x100000
 2000fac:	e58d3020 	str	r3, [sp, #32]
 2000fb0:	e59d309c 	ldr	r3, [sp, #156]	; 0x9c
 2000fb4:	e0833001 	add	r3, r3, r1
 2000fb8:	e2833201 	add	r3, r3, #268435456	; 0x10000000
 2000fbc:	e58d3024 	str	r3, [sp, #36]	; 0x24
 2000fc0:	e28d3f63 	add	r3, sp, #396	; 0x18c
 2000fc4:	e59d002c 	ldr	r0, [sp, #44]	; 0x2c
 2000fc8:	e59d1018 	ldr	r1, [sp, #24]
 2000fcc:	f5d3f000 	pld	[r3]
 2000fd0:	e1590000 	cmp	r9, r0
 2000fd4:	e513003c 	ldr	r0, [r3, #-60]	; 0xffffffc4
 2000fd8:	e5911000 	ldr	r1, [r1]
 2000fdc:	e0811000 	add	r1, r1, r0
 2000fe0:	e0c10195 	smull	r0, r1, r5, r1
 2000fe4:	e59d0034 	ldr	r0, [sp, #52]	; 0x34
 2000fe8:	e2400001 	sub	r0, r0, #1
 2000fec:	e0881001 	add	r1, r8, r1
 2000ff0:	e08a1051 	add	r1, sl, r1, asr r0
 2000ff4:	e6e81011 	usat	r1, #8, r1
 2000ff8:	e5c21000 	strb	r1, [r2]
 2000ffc:	e59d1038 	ldr	r1, [sp, #56]	; 0x38
 2001000:	e5136038 	ldr	r6, [r3, #-56]	; 0xffffffc8
 2001004:	e081c007 	add	ip, r1, r7
 2001008:	e59d103c 	ldr	r1, [sp, #60]	; 0x3c
 200100c:	e28cc201 	add	ip, ip, #268435456	; 0x10000000
 2001010:	e28cc601 	add	ip, ip, #1048576	; 0x100000
 2001014:	e0814007 	add	r4, r1, r7
 2001018:	e59d1040 	ldr	r1, [sp, #64]	; 0x40
 200101c:	e2844201 	add	r4, r4, #268435456	; 0x10000000
 2001020:	e2844601 	add	r4, r4, #1048576	; 0x100000
 2001024:	e081e007 	add	lr, r1, r7
 2001028:	e59d1044 	ldr	r1, [sp, #68]	; 0x44
 200102c:	e28ee201 	add	lr, lr, #268435456	; 0x10000000
 2001030:	e28ee601 	add	lr, lr, #1048576	; 0x100000
 2001034:	e0811007 	add	r1, r1, r7
 2001038:	e2811201 	add	r1, r1, #268435456	; 0x10000000
 200103c:	e2811601 	add	r1, r1, #1048576	; 0x100000
 2001040:	e58d1014 	str	r1, [sp, #20]
 2001044:	e59d1024 	ldr	r1, [sp, #36]	; 0x24
 2001048:	e2811601 	add	r1, r1, #1048576	; 0x100000
 200104c:	e58d100c 	str	r1, [sp, #12]
 2001050:	e59d1020 	ldr	r1, [sp, #32]
 2001054:	e5911000 	ldr	r1, [r1]
 2001058:	e0811006 	add	r1, r1, r6
 200105c:	e0c16195 	smull	r6, r1, r5, r1
 2001060:	e0881001 	add	r1, r8, r1
 2001064:	e08a1051 	add	r1, sl, r1, asr r0
 2001068:	e6e81011 	usat	r1, #8, r1
 200106c:	e5c21001 	strb	r1, [r2, #1]
 2001070:	da000041 	ble	200117c <benchmark+0xfdc>
 2001074:	e59d604c 	ldr	r6, [sp, #76]	; 0x4c
 2001078:	e5961000 	ldr	r1, [r6]
 200107c:	e59d6048 	ldr	r6, [sp, #72]	; 0x48
 2001080:	e1590006 	cmp	r9, r6
 2001084:	e5136034 	ldr	r6, [r3, #-52]	; 0xffffffcc
 2001088:	e0811006 	add	r1, r1, r6
 200108c:	e0c16195 	smull	r6, r1, r5, r1
 2001090:	e0881001 	add	r1, r8, r1
 2001094:	e08a1051 	add	r1, sl, r1, asr r0
 2001098:	e6e81011 	usat	r1, #8, r1
 200109c:	e5c21002 	strb	r1, [r2, #2]
 20010a0:	da000035 	ble	200117c <benchmark+0xfdc>
 20010a4:	e59d6050 	ldr	r6, [sp, #80]	; 0x50
 20010a8:	e59d100c 	ldr	r1, [sp, #12]
 20010ac:	e1590006 	cmp	r9, r6
 20010b0:	e5136030 	ldr	r6, [r3, #-48]	; 0xffffffd0
 20010b4:	e5911000 	ldr	r1, [r1]
 20010b8:	e0811006 	add	r1, r1, r6
 20010bc:	e0c16195 	smull	r6, r1, r5, r1
 20010c0:	e0881001 	add	r1, r8, r1
 20010c4:	e08a1051 	add	r1, sl, r1, asr r0
 20010c8:	e6e81011 	usat	r1, #8, r1
 20010cc:	e5c21003 	strb	r1, [r2, #3]
 20010d0:	da000029 	ble	200117c <benchmark+0xfdc>
 20010d4:	e59c1000 	ldr	r1, [ip]
 20010d8:	e59dc054 	ldr	ip, [sp, #84]	; 0x54
 20010dc:	e159000c 	cmp	r9, ip
 20010e0:	e513c02c 	ldr	ip, [r3, #-44]	; 0xffffffd4
 20010e4:	e081100c 	add	r1, r1, ip
 20010e8:	e0c1c195 	smull	ip, r1, r5, r1
 20010ec:	e0881001 	add	r1, r8, r1
 20010f0:	e08a1051 	add	r1, sl, r1, asr r0
 20010f4:	e6e81011 	usat	r1, #8, r1
 20010f8:	e5c21004 	strb	r1, [r2, #4]
 20010fc:	da00001e 	ble	200117c <benchmark+0xfdc>
 2001100:	e59dc05c 	ldr	ip, [sp, #92]	; 0x5c
 2001104:	e5941000 	ldr	r1, [r4]
 2001108:	e159000c 	cmp	r9, ip
 200110c:	e513c028 	ldr	ip, [r3, #-40]	; 0xffffffd8
 2001110:	e081100c 	add	r1, r1, ip
 2001114:	e0c1c195 	smull	ip, r1, r5, r1
 2001118:	e0881001 	add	r1, r8, r1
 200111c:	e08a1051 	add	r1, sl, r1, asr r0
 2001120:	e6e81011 	usat	r1, #8, r1
 2001124:	e5c21005 	strb	r1, [r2, #5]
 2001128:	da000013 	ble	200117c <benchmark+0xfdc>
 200112c:	e59dc058 	ldr	ip, [sp, #88]	; 0x58
 2001130:	e59e1000 	ldr	r1, [lr]
 2001134:	e159000c 	cmp	r9, ip
 2001138:	e513c024 	ldr	ip, [r3, #-36]	; 0xffffffdc
 200113c:	e081100c 	add	r1, r1, ip
 2001140:	e0c1c195 	smull	ip, r1, r5, r1
 2001144:	e0881001 	add	r1, r8, r1
 2001148:	e08a1051 	add	r1, sl, r1, asr r0
 200114c:	e6e81011 	usat	r1, #8, r1
 2001150:	e5c21006 	strb	r1, [r2, #6]
 2001154:	da000008 	ble	200117c <benchmark+0xfdc>
 2001158:	e59d1014 	ldr	r1, [sp, #20]
 200115c:	e513c020 	ldr	ip, [r3, #-32]	; 0xffffffe0
 2001160:	e5911000 	ldr	r1, [r1]
 2001164:	e081100c 	add	r1, r1, ip
 2001168:	e0c1c195 	smull	ip, r1, r5, r1
 200116c:	e0881001 	add	r1, r8, r1
 2001170:	e08a1051 	add	r1, sl, r1, asr r0
 2001174:	e6e81011 	usat	r1, #8, r1
 2001178:	e5c21007 	strb	r1, [r2, #7]
 200117c:	e59d1008 	ldr	r1, [sp, #8]
 2001180:	e28d0f7b 	add	r0, sp, #492	; 0x1ec
 2001184:	e1530000 	cmp	r3, r0
 2001188:	e0822009 	add	r2, r2, r9
 200118c:	e2833020 	add	r3, r3, #32
 2001190:	e2811001 	add	r1, r1, #1
 2001194:	e58d1008 	str	r1, [sp, #8]
 2001198:	0a000002 	beq	20011a8 <benchmark+0x1008>
 200119c:	e59d0030 	ldr	r0, [sp, #48]	; 0x30
 20011a0:	e1500001 	cmp	r0, r1
 20011a4:	caffff86 	bgt	2000fc4 <benchmark+0xe24>
 20011a8:	e59de06c 	ldr	lr, [sp, #108]	; 0x6c
 20011ac:	e59dc070 	ldr	ip, [sp, #112]	; 0x70
 20011b0:	e59d7074 	ldr	r7, [sp, #116]	; 0x74
 20011b4:	e59d0078 	ldr	r0, [sp, #120]	; 0x78
 20011b8:	e59d607c 	ldr	r6, [sp, #124]	; 0x7c
 20011bc:	e59d3060 	ldr	r3, [sp, #96]	; 0x60
 20011c0:	e28ee004 	add	lr, lr, #4
 20011c4:	e0877000 	add	r7, r7, r0
 20011c8:	e0833000 	add	r3, r3, r0
 20011cc:	e58d3060 	str	r3, [sp, #96]	; 0x60
 20011d0:	e59d30a4 	ldr	r3, [sp, #164]	; 0xa4
 20011d4:	e15e0003 	cmp	lr, r3
 20011d8:	e59d3088 	ldr	r3, [sp, #136]	; 0x88
 20011dc:	e0866003 	add	r6, r6, r3
 20011e0:	baffff09 	blt	2000e0c <benchmark+0xc6c>
 20011e4:	e59d30a8 	ldr	r3, [sp, #168]	; 0xa8
 20011e8:	e1a0400c 	mov	r4, ip
 20011ec:	e1a0c00e 	mov	ip, lr
 20011f0:	e1a06009 	mov	r6, r9
 20011f4:	e59de14c 	ldr	lr, [sp, #332]	; 0x14c
 20011f8:	e153000c 	cmp	r3, ip
 20011fc:	da00005d 	ble	2001378 <benchmark+0x11d8>
 2001200:	e59d308c 	ldr	r3, [sp, #140]	; 0x8c
 2001204:	e59d0064 	ldr	r0, [sp, #100]	; 0x64
 2001208:	e59d8088 	ldr	r8, [sp, #136]	; 0x88
 200120c:	e04c2003 	sub	r2, ip, r3
 2001210:	e59d3084 	ldr	r3, [sp, #132]	; 0x84
 2001214:	e0223293 	mla	r2, r3, r2, r3
 2001218:	e59d3090 	ldr	r3, [sp, #144]	; 0x90
 200121c:	e2839008 	add	r9, r3, #8
 2001220:	e59d30a8 	ldr	r3, [sp, #168]	; 0xa8
 2001224:	e08e2082 	add	r2, lr, r2, lsl #1
 2001228:	e59d5084 	ldr	r5, [sp, #132]	; 0x84
 200122c:	f2c00050 	vmov.i32	q8, #0	; 0x00000000
 2001230:	e3550000 	cmp	r5, #0
 2001234:	f260e1f0 	vorr	q15, q8, q8
 2001238:	f22021f0 	vorr	q1, q8, q8
 200123c:	f26021f0 	vorr	q9, q8, q8
 2001240:	f26061f0 	vorr	q11, q8, q8
 2001244:	f26081f0 	vorr	q12, q8, q8
 2001248:	f260a1f0 	vorr	q13, q8, q8
 200124c:	f260c1f0 	vorr	q14, q8, q8
 2001250:	da000034 	ble	2001328 <benchmark+0x1188>
 2001254:	e59d5080 	ldr	r5, [sp, #128]	; 0x80
 2001258:	e042a000 	sub	sl, r2, r0
 200125c:	e08aa009 	add	sl, sl, r9
 2001260:	e1a07002 	mov	r7, r2
 2001264:	e58d3008 	str	r3, [sp, #8]
 2001268:	e0473000 	sub	r3, r7, r0
 200126c:	f427575d 	vld1.16	{d5}, [r7 :64]!
 2001270:	f4234754 	vld1.16	{d4}, [r3 :64], r4
 2001274:	e157000a 	cmp	r7, sl
 2001278:	f4236750 	vld1.16	{d6}, [r3 :64], r0
 200127c:	f423775f 	vld1.16	{d7}, [r3 :64]
 2001280:	e1a03005 	mov	r3, r5
 2001284:	f4230a6d 	vld1.16	{d0-d1}, [r3 :128]!
 2001288:	f2d0c244 	vmlal.s16	q14, d0, d4[0]
 200128c:	f2d1a244 	vmlal.s16	q13, d1, d4[0]
 2001290:	f2d08245 	vmlal.s16	q12, d0, d5[0]
 2001294:	f2d16245 	vmlal.s16	q11, d1, d5[0]
 2001298:	f2d02246 	vmlal.s16	q9, d0, d6[0]
 200129c:	f2912246 	vmlal.s16	q1, d1, d6[0]
 20012a0:	f2d0e247 	vmlal.s16	q15, d0, d7[0]
 20012a4:	f2d10247 	vmlal.s16	q8, d1, d7[0]
 20012a8:	f4634a6f 	vld1.16	{d20-d21}, [r3 :128]
 20012ac:	e2853020 	add	r3, r5, #32
 20012b0:	f2d4c2cc 	vmlal.s16	q14, d20, d4[1]
 20012b4:	f2d5a2cc 	vmlal.s16	q13, d21, d4[1]
 20012b8:	f2d482cd 	vmlal.s16	q12, d20, d5[1]
 20012bc:	f2d562cd 	vmlal.s16	q11, d21, d5[1]
 20012c0:	f2d422ce 	vmlal.s16	q9, d20, d6[1]
 20012c4:	f29522ce 	vmlal.s16	q1, d21, d6[1]
 20012c8:	f2d4e2cf 	vmlal.s16	q15, d20, d7[1]
 20012cc:	f2d502cf 	vmlal.s16	q8, d21, d7[1]
 20012d0:	f4634a6f 	vld1.16	{d20-d21}, [r3 :128]
 20012d4:	e2853030 	add	r3, r5, #48	; 0x30
 20012d8:	e2855040 	add	r5, r5, #64	; 0x40
 20012dc:	f2d4c2e4 	vmlal.s16	q14, d20, d4[2]
 20012e0:	f2d5a2e4 	vmlal.s16	q13, d21, d4[2]
 20012e4:	f2d482e5 	vmlal.s16	q12, d20, d5[2]
 20012e8:	f2d562e5 	vmlal.s16	q11, d21, d5[2]
 20012ec:	f2d422e6 	vmlal.s16	q9, d20, d6[2]
 20012f0:	f29522e6 	vmlal.s16	q1, d21, d6[2]
 20012f4:	f2d4e2e7 	vmlal.s16	q15, d20, d7[2]
 20012f8:	f2d502e7 	vmlal.s16	q8, d21, d7[2]
 20012fc:	f4634a6f 	vld1.16	{d20-d21}, [r3 :128]
 2001300:	f2d4c2ec 	vmlal.s16	q14, d20, d4[3]
 2001304:	f2d5a2ec 	vmlal.s16	q13, d21, d4[3]
 2001308:	f2d482ed 	vmlal.s16	q12, d20, d5[3]
 200130c:	f2d562ed 	vmlal.s16	q11, d21, d5[3]
 2001310:	f2d422ee 	vmlal.s16	q9, d20, d6[3]
 2001314:	f29522ee 	vmlal.s16	q1, d21, d6[3]
 2001318:	f2d4e2ef 	vmlal.s16	q15, d20, d7[3]
 200131c:	f2d502ef 	vmlal.s16	q8, d21, d7[3]
 2001320:	1affffd0 	bne	2001268 <benchmark+0x10c8>
 2001324:	e59d3008 	ldr	r3, [sp, #8]
 2001328:	e28d5e15 	add	r5, sp, #336	; 0x150
 200132c:	e28cc004 	add	ip, ip, #4
 2001330:	e153000c 	cmp	r3, ip
 2001334:	e0822008 	add	r2, r2, r8
 2001338:	f445ca9f 	vst1.32	{d28-d29}, [r5 :64]
 200133c:	e28d5e16 	add	r5, sp, #352	; 0x160
 2001340:	f445aa9f 	vst1.32	{d26-d27}, [r5 :64]
 2001344:	e28d5e17 	add	r5, sp, #368	; 0x170
 2001348:	f4458a9f 	vst1.32	{d24-d25}, [r5 :64]
 200134c:	e28d5d06 	add	r5, sp, #384	; 0x180
 2001350:	f4456a9f 	vst1.32	{d22-d23}, [r5 :64]
 2001354:	e28d5e19 	add	r5, sp, #400	; 0x190
 2001358:	f4452a9f 	vst1.32	{d18-d19}, [r5 :64]
 200135c:	e28d5e1a 	add	r5, sp, #416	; 0x1a0
 2001360:	f4052a9f 	vst1.32	{d2-d3}, [r5 :64]
 2001364:	e28d5e1b 	add	r5, sp, #432	; 0x1b0
 2001368:	f445ea9f 	vst1.32	{d30-d31}, [r5 :64]
 200136c:	e28d5d07 	add	r5, sp, #448	; 0x1c0
 2001370:	f4450a9f 	vst1.32	{d16-d17}, [r5 :64]
 2001374:	caffffab 	bgt	2001228 <benchmark+0x1088>
 2001378:	e59d2080 	ldr	r2, [sp, #128]	; 0x80
 200137c:	e59d10f0 	ldr	r1, [sp, #240]	; 0xf0
 2001380:	e59d302c 	ldr	r3, [sp, #44]	; 0x2c
 2001384:	e0822001 	add	r2, r2, r1
 2001388:	e58d2080 	str	r2, [sp, #128]	; 0x80
 200138c:	e2833008 	add	r3, r3, #8
 2001390:	e59d20fc 	ldr	r2, [sp, #252]	; 0xfc
 2001394:	e58d302c 	str	r3, [sp, #44]	; 0x2c
 2001398:	e1530002 	cmp	r3, r2
 200139c:	e59d3068 	ldr	r3, [sp, #104]	; 0x68
 20013a0:	e2833020 	add	r3, r3, #32
 20013a4:	e58d3068 	str	r3, [sp, #104]	; 0x68
 20013a8:	1afffe5a 	bne	2000d18 <benchmark+0xb78>
 20013ac:	e59dc140 	ldr	ip, [sp, #320]	; 0x140
 20013b0:	e59d9144 	ldr	r9, [sp, #324]	; 0x144
 20013b4:	e59d10b0 	ldr	r1, [sp, #176]	; 0xb0
 20013b8:	e59d2130 	ldr	r2, [sp, #304]	; 0x130
 20013bc:	e59d308c 	ldr	r3, [sp, #140]	; 0x8c
 20013c0:	e0811002 	add	r1, r1, r2
 20013c4:	e0499002 	sub	r9, r9, r2
 20013c8:	e58d10b0 	str	r1, [sp, #176]	; 0xb0
 20013cc:	e2833020 	add	r3, r3, #32
 20013d0:	e59d1030 	ldr	r1, [sp, #48]	; 0x30
 20013d4:	e58d308c 	str	r3, [sp, #140]	; 0x8c
 20013d8:	e1530001 	cmp	r3, r1
 20013dc:	bafffd52 	blt	200092c <benchmark+0x78c>
 20013e0:	e28d7f4d 	add	r7, sp, #308	; 0x134
 20013e4:	e59d612c 	ldr	r6, [sp, #300]	; 0x12c
 20013e8:	e8970380 	ldm	r7, {r7, r8, r9}
 20013ec:	f57ff06f 	isb	sy
 20013f0:	ee193f1d 	mrc	15, 0, r3, cr9, cr13, {0}
 20013f4:	e59d2108 	ldr	r2, [sp, #264]	; 0x108
 20013f8:	e59d10b4 	ldr	r1, [sp, #180]	; 0xb4
 20013fc:	e0433002 	sub	r3, r3, r2
 2001400:	e59d20e4 	ldr	r2, [sp, #228]	; 0xe4
 2001404:	e281102c 	add	r1, r1, #44	; 0x2c
 2001408:	e4823004 	str	r3, [r2], #4
 200140c:	e59d30d0 	ldr	r3, [sp, #208]	; 0xd0
 2001410:	e58d20e4 	str	r2, [sp, #228]	; 0xe4
 2001414:	e511204c 	ldr	r2, [r1, #-76]	; 0xffffffb4
 2001418:	e2833001 	add	r3, r3, #1
 200141c:	e3530007 	cmp	r3, #7
 2001420:	e58d30d0 	str	r3, [sp, #208]	; 0xd0
 2001424:	e5113054 	ldr	r3, [r1, #-84]	; 0xffffffac
 2001428:	e0030293 	mul	r3, r3, r2
 200142c:	e0030392 	mul	r3, r2, r3
 2001430:	e5112050 	ldr	r2, [r1, #-80]	; 0xffffffb0
 2001434:	e58d10b4 	str	r1, [sp, #180]	; 0xb4
 2001438:	e59d10b8 	ldr	r1, [sp, #184]	; 0xb8
 200143c:	e2822007 	add	r2, r2, #7
 2001440:	e2833003 	add	r3, r3, #3
 2001444:	e3c22007 	bic	r2, r2, #7
 2001448:	e3c33003 	bic	r3, r3, #3
 200144c:	e0231392 	mla	r3, r2, r3, r1
 2001450:	e58d30b8 	str	r3, [sp, #184]	; 0xb8
 2001454:	1afffcc9 	bne	2000780 <benchmark+0x5e0>
 2001458:	e51f2860 	ldr	r2, [pc, #-2144]	; 2000c00 <benchmark+0xa60>
 200145c:	e1a04007 	mov	r4, r7
 2001460:	e1a07006 	mov	r7, r6
 2001464:	e1a06008 	mov	r6, r8
 2001468:	e59d8120 	ldr	r8, [sp, #288]	; 0x120
 200146c:	e286601c 	add	r6, r6, #28
 2001470:	e5d23000 	ldrb	r3, [r2]
 2001474:	e2895b03 	add	r5, r9, #3072	; 0xc00
 2001478:	f5d4f000 	pld	[r4]
 200147c:	e2888001 	add	r8, r8, #1
 2001480:	f5d4f001 	pld	[r4, #1]
 2001484:	e544300a 	strb	r3, [r4, #-10]
 2001488:	e1580007 	cmp	r8, r7
 200148c:	e5d23001 	ldrb	r3, [r2, #1]
 2001490:	f5d4f002 	pld	[r4, #2]
 2001494:	f5d4f003 	pld	[r4, #3]
 2001498:	e284400a 	add	r4, r4, #10
 200149c:	e5443013 	strb	r3, [r4, #-19]	; 0xffffffed
 20014a0:	e5d23002 	ldrb	r3, [r2, #2]
 20014a4:	e5443012 	strb	r3, [r4, #-18]	; 0xffffffee
 20014a8:	e5d23003 	ldrb	r3, [r2, #3]
 20014ac:	e5443011 	strb	r3, [r4, #-17]	; 0xffffffef
 20014b0:	e5d23004 	ldrb	r3, [r2, #4]
 20014b4:	e5443010 	strb	r3, [r4, #-16]
 20014b8:	e5d23005 	ldrb	r3, [r2, #5]
 20014bc:	e544300f 	strb	r3, [r4, #-15]
 20014c0:	e5d23006 	ldrb	r3, [r2, #6]
 20014c4:	e544300e 	strb	r3, [r4, #-14]
 20014c8:	e5d23007 	ldrb	r3, [r2, #7]
 20014cc:	e544300d 	strb	r3, [r4, #-13]
 20014d0:	e5d23008 	ldrb	r3, [r2, #8]
 20014d4:	e544300c 	strb	r3, [r4, #-12]
 20014d8:	e5d23009 	ldrb	r3, [r2, #9]
 20014dc:	e3a02000 	mov	r2, #0
 20014e0:	e3412060 	movt	r2, #4192	; 0x1060
 20014e4:	e544300b 	strb	r3, [r4, #-11]
 20014e8:	e582800c 	str	r8, [r2, #12]
 20014ec:	1afffc7e 	bne	20006ec <benchmark+0x54c>
 20014f0:	f57ff04f 	dsb	sy
 20014f4:	e0873087 	add	r3, r7, r7, lsl #1
 20014f8:	e30c0afe 	movw	r0, #51966	; 0xcafe
 20014fc:	e3091dc5 	movw	r1, #40389	; 0x9dc5
 2001500:	e300c193 	movw	ip, #403	; 0x193
 2001504:	e34c010d 	movt	r0, #49421	; 0xc10d
 2001508:	e1a03503 	lsl	r3, r3, #10
 200150c:	e5820000 	str	r0, [r2]
 2001510:	e348111c 	movt	r1, #33052	; 0x811c
 2001514:	e340c100 	movt	ip, #256	; 0x100
 2001518:	e3a02000 	mov	r2, #0
 200151c:	e2820411 	add	r0, r2, #285212672	; 0x11000000
 2001520:	e2822001 	add	r2, r2, #1
 2001524:	e5d00000 	ldrb	r0, [r0]
 2001528:	e1520003 	cmp	r2, r3
 200152c:	e0211000 	eor	r1, r1, r0
 2001530:	e001019c 	mul	r1, ip, r1
 2001534:	3afffff8 	bcc	200151c <benchmark+0x137c>
 2001538:	e0877107 	add	r7, r7, r7, lsl #2
 200153c:	e3a00a01 	mov	r0, #4096	; 0x1000
 2001540:	e3410060 	movt	r0, #4192	; 0x1060
 2001544:	e3092dc5 	movw	r2, #40389	; 0x9dc5
 2001548:	e300e193 	movw	lr, #403	; 0x193
 200154c:	e0803087 	add	r3, r0, r7, lsl #1
 2001550:	e3a0c000 	mov	ip, #0
 2001554:	e348211c 	movt	r2, #33052	; 0x811c
 2001558:	e340e100 	movt	lr, #256	; 0x100
 200155c:	e341c060 	movt	ip, #4192	; 0x1060
 2001560:	e58c1018 	str	r1, [ip, #24]
 2001564:	e4d01001 	ldrb	r1, [r0], #1
 2001568:	e1500003 	cmp	r0, r3
 200156c:	e0222001 	eor	r2, r2, r1
 2001570:	e002029e 	mul	r2, lr, r2
 2001574:	1afffffa 	bne	2001564 <benchmark+0x13c4>
 2001578:	e3a03000 	mov	r3, #0
 200157c:	e3413060 	movt	r3, #4192	; 0x1060
 2001580:	e3a01001 	mov	r1, #1
 2001584:	e583201c 	str	r2, [r3, #28]
 2001588:	e5831020 	str	r1, [r3, #32]
 200158c:	eafffffe 	b	200158c <benchmark+0x13ec>
 2001590:	e3a00000 	mov	r0, #0
 2001594:	eafffd3b 	b	2000a88 <benchmark+0x8e8>
 2001598:	e59d2094 	ldr	r2, [sp, #148]	; 0x94
 200159c:	e3a01001 	mov	r1, #1
 20015a0:	e59d4034 	ldr	r4, [sp, #52]	; 0x34
 20015a4:	e0833002 	add	r3, r3, r2
 20015a8:	e2833201 	add	r3, r3, #268435456	; 0x10000000
 20015ac:	e2833601 	add	r3, r3, #1048576	; 0x100000
 20015b0:	e1a02003 	mov	r2, r3
 20015b4:	e59d3150 	ldr	r3, [sp, #336]	; 0x150
 20015b8:	e58d200c 	str	r2, [sp, #12]
 20015bc:	e5922000 	ldr	r2, [r2]
 20015c0:	e0833002 	add	r3, r3, r2
 20015c4:	e0c32395 	smull	r2, r3, r5, r3
 20015c8:	e2442002 	sub	r2, r4, #2
 20015cc:	e1a01211 	lsl	r1, r1, r2
 20015d0:	e2442001 	sub	r2, r4, #1
 20015d4:	e59d4030 	ldr	r4, [sp, #48]	; 0x30
 20015d8:	e58d2008 	str	r2, [sp, #8]
 20015dc:	e0813003 	add	r3, r1, r3
 20015e0:	e08a3253 	add	r3, sl, r3, asr r2
 20015e4:	e6e83013 	usat	r3, #8, r3
 20015e8:	e5c73000 	strb	r3, [r7]
 20015ec:	e28e3001 	add	r3, lr, #1
 20015f0:	e1530004 	cmp	r3, r4
 20015f4:	aafffef0 	bge	20011bc <benchmark+0x101c>
 20015f8:	e59d300c 	ldr	r3, [sp, #12]
 20015fc:	e59d2170 	ldr	r2, [sp, #368]	; 0x170
 2001600:	e5933000 	ldr	r3, [r3]
 2001604:	e0833002 	add	r3, r3, r2
 2001608:	e0c23395 	smull	r3, r2, r5, r3
 200160c:	e0813002 	add	r3, r1, r2
 2001610:	e59d2008 	ldr	r2, [sp, #8]
 2001614:	e08a3253 	add	r3, sl, r3, asr r2
 2001618:	e28e2002 	add	r2, lr, #2
 200161c:	e1540002 	cmp	r4, r2
 2001620:	e59d4148 	ldr	r4, [sp, #328]	; 0x148
 2001624:	e6e83013 	usat	r3, #8, r3
 2001628:	e0872004 	add	r2, r7, r4
 200162c:	e59d40b0 	ldr	r4, [sp, #176]	; 0xb0
 2001630:	e7c23004 	strb	r3, [r2, r4]
 2001634:	dafffee0 	ble	20011bc <benchmark+0x101c>
 2001638:	e59d300c 	ldr	r3, [sp, #12]
 200163c:	e59d4060 	ldr	r4, [sp, #96]	; 0x60
 2001640:	e5932000 	ldr	r2, [r3]
 2001644:	e59d3190 	ldr	r3, [sp, #400]	; 0x190
 2001648:	e0833002 	add	r3, r3, r2
 200164c:	e0c32395 	smull	r2, r3, r5, r3
 2001650:	e59d2008 	ldr	r2, [sp, #8]
 2001654:	e0813003 	add	r3, r1, r3
 2001658:	e08a3253 	add	r3, sl, r3, asr r2
 200165c:	e6e83013 	usat	r3, #8, r3
 2001660:	e5c43000 	strb	r3, [r4]
 2001664:	e28e3003 	add	r3, lr, #3
 2001668:	e59d4030 	ldr	r4, [sp, #48]	; 0x30
 200166c:	e1540003 	cmp	r4, r3
 2001670:	dafffed1 	ble	20011bc <benchmark+0x101c>
 2001674:	e59d300c 	ldr	r3, [sp, #12]
 2001678:	e59d21b0 	ldr	r2, [sp, #432]	; 0x1b0
 200167c:	e59d40b0 	ldr	r4, [sp, #176]	; 0xb0
 2001680:	e5933000 	ldr	r3, [r3]
 2001684:	e0833002 	add	r3, r3, r2
 2001688:	e0c23395 	smull	r3, r2, r5, r3
 200168c:	e0813002 	add	r3, r1, r2
 2001690:	e59d2008 	ldr	r2, [sp, #8]
 2001694:	e59d1118 	ldr	r1, [sp, #280]	; 0x118
 2001698:	e08a3253 	add	r3, sl, r3, asr r2
 200169c:	e59d2060 	ldr	r2, [sp, #96]	; 0x60
 20016a0:	e6e83013 	usat	r3, #8, r3
 20016a4:	e0812002 	add	r2, r1, r2
 20016a8:	e59d10c0 	ldr	r1, [sp, #192]	; 0xc0
 20016ac:	e0441001 	sub	r1, r4, r1
 20016b0:	e7c23001 	strb	r3, [r2, r1]
 20016b4:	eafffec0 	b	20011bc <benchmark+0x101c>
 20016b8:	e5521400 	ldrb	r1, [r2, #-1024]	; 0xfffffc00
 20016bc:	e2833003 	add	r3, r3, #3
 20016c0:	e2822001 	add	r2, r2, #1
 20016c4:	e5431003 	strb	r1, [r3, #-3]
 20016c8:	e5521001 	ldrb	r1, [r2, #-1]
 20016cc:	e5431002 	strb	r1, [r3, #-2]
 20016d0:	e5d213ff 	ldrb	r1, [r2, #1023]	; 0x3ff
 20016d4:	e5431001 	strb	r1, [r3, #-1]
 20016d8:	e51f1adc 	ldr	r1, [pc, #-2780]	; 2000c04 <benchmark+0xa64>
 20016dc:	e1530001 	cmp	r3, r1
 20016e0:	1afffff4 	bne	20016b8 <benchmark+0x1518>
 20016e4:	eafffc17 	b	2000748 <benchmark+0x5a8>
 20016e8:	e3a0e000 	mov	lr, #0
 20016ec:	eafffb48 	b	2000414 <benchmark+0x274>
 20016f0:	e59de004 	ldr	lr, [sp, #4]
 20016f4:	e14291ba 	strh	r9, [r2, #-26]	; 0xffffffe6
 20016f8:	e15a000e 	cmp	sl, lr
 20016fc:	da0000f0 	ble	2001ac4 <benchmark+0x1924>
 2001700:	e1580003 	cmp	r8, r3
 2001704:	c083e000 	addgt	lr, r3, r0
 2001708:	cafffb26 	bgt	20003a8 <benchmark+0x208>
 200170c:	e1a04084 	lsl	r4, r4, #1
 2001710:	e15a000c 	cmp	sl, ip
 2001714:	e18690b4 	strh	r9, [r6, r4]
 2001718:	da0000de 	ble	2001a98 <benchmark+0x18f8>
 200171c:	e15a0007 	cmp	sl, r7
 2001720:	e14291b6 	strh	r9, [r2, #-22]	; 0xffffffea
 2001724:	daffffef 	ble	20016e8 <benchmark+0x1548>
 2001728:	e1a0e081 	lsl	lr, r1, #1
 200172c:	e2814001 	add	r4, r1, #1
 2001730:	e18690be 	strh	r9, [r6, lr]
 2001734:	e3a0e000 	mov	lr, #0
 2001738:	eafffb46 	b	2000458 <benchmark+0x2b8>
 200173c:	e0833000 	add	r3, r3, r0
 2001740:	e58d2034 	str	r2, [sp, #52]	; 0x34
 2001744:	e58d3038 	str	r3, [sp, #56]	; 0x38
 2001748:	e28b1010 	add	r1, fp, #16
 200174c:	e59d202c 	ldr	r2, [sp, #44]	; 0x2c
 2001750:	e0861081 	add	r1, r6, r1, lsl #1
 2001754:	e59d3008 	ldr	r3, [sp, #8]
 2001758:	e287e001 	add	lr, r7, #1
 200175c:	e58de050 	str	lr, [sp, #80]	; 0x50
 2001760:	e58db058 	str	fp, [sp, #88]	; 0x58
 2001764:	e0433002 	sub	r3, r3, r2
 2001768:	e2472005 	sub	r2, r7, #5
 200176c:	e58d204c 	str	r2, [sp, #76]	; 0x4c
 2001770:	e2472003 	sub	r2, r7, #3
 2001774:	e58d2028 	str	r2, [sp, #40]	; 0x28
 2001778:	e0833000 	add	r3, r3, r0
 200177c:	e59d2014 	ldr	r2, [sp, #20]
 2001780:	e58d303c 	str	r3, [sp, #60]	; 0x3c
 2001784:	e28b3006 	add	r3, fp, #6
 2001788:	e0802002 	add	r2, r0, r2
 200178c:	e58d2040 	str	r2, [sp, #64]	; 0x40
 2001790:	e3a02000 	mov	r2, #0
 2001794:	e59de04c 	ldr	lr, [sp, #76]	; 0x4c
 2001798:	f5d1f000 	pld	[r1]
 200179c:	e15a000e 	cmp	sl, lr
 20017a0:	e59de034 	ldr	lr, [sp, #52]	; 0x34
 20017a4:	e082e00e 	add	lr, r2, lr
 20017a8:	e28ee201 	add	lr, lr, #268435456	; 0x10000000
 20017ac:	e28ee601 	add	lr, lr, #1048576	; 0x100000
 20017b0:	e5dee000 	ldrb	lr, [lr]
 20017b4:	e24ee080 	sub	lr, lr, #128	; 0x80
 20017b8:	e141e2b0 	strh	lr, [r1, #-32]	; 0xffffffe0
 20017bc:	d3a0e000 	movle	lr, #0
 20017c0:	da000006 	ble	20017e0 <benchmark+0x1640>
 20017c4:	e59de038 	ldr	lr, [sp, #56]	; 0x38
 20017c8:	e082e00e 	add	lr, r2, lr
 20017cc:	e28ee201 	add	lr, lr, #268435456	; 0x10000000
 20017d0:	e28ee601 	add	lr, lr, #1048576	; 0x100000
 20017d4:	e5dee000 	ldrb	lr, [lr]
 20017d8:	e24ee080 	sub	lr, lr, #128	; 0x80
 20017dc:	e6bfe07e 	sxth	lr, lr
 20017e0:	e141e1be 	strh	lr, [r1, #-30]	; 0xffffffe2
 20017e4:	e59de028 	ldr	lr, [sp, #40]	; 0x28
 20017e8:	f5d1f002 	pld	[r1, #2]
 20017ec:	e15a000e 	cmp	sl, lr
 20017f0:	e59de03c 	ldr	lr, [sp, #60]	; 0x3c
 20017f4:	e082e00e 	add	lr, r2, lr
 20017f8:	e28ee201 	add	lr, lr, #268435456	; 0x10000000
 20017fc:	e28ee601 	add	lr, lr, #1048576	; 0x100000
 2001800:	e5dee000 	ldrb	lr, [lr]
 2001804:	e24ee080 	sub	lr, lr, #128	; 0x80
 2001808:	e141e1bc 	strh	lr, [r1, #-28]	; 0xffffffe4
 200180c:	da0000d4 	ble	2001b64 <benchmark+0x19c4>
 2001810:	e59de004 	ldr	lr, [sp, #4]
 2001814:	e15a000e 	cmp	sl, lr
 2001818:	e59de040 	ldr	lr, [sp, #64]	; 0x40
 200181c:	e082e00e 	add	lr, r2, lr
 2001820:	e28ee201 	add	lr, lr, #268435456	; 0x10000000
 2001824:	e28ee601 	add	lr, lr, #1048576	; 0x100000
 2001828:	e5dee000 	ldrb	lr, [lr]
 200182c:	e24ee080 	sub	lr, lr, #128	; 0x80
 2001830:	e141e1ba 	strh	lr, [r1, #-26]	; 0xffffffe6
 2001834:	da0000ba 	ble	2001b24 <benchmark+0x1984>
 2001838:	e59d4010 	ldr	r4, [sp, #16]
 200183c:	e082e000 	add	lr, r2, r0
 2001840:	e15a000c 	cmp	sl, ip
 2001844:	e08e4004 	add	r4, lr, r4
 2001848:	e2844201 	add	r4, r4, #268435456	; 0x10000000
 200184c:	e2844601 	add	r4, r4, #1048576	; 0x100000
 2001850:	e5d44000 	ldrb	r4, [r4]
 2001854:	e2444080 	sub	r4, r4, #128	; 0x80
 2001858:	e14141b8 	strh	r4, [r1, #-24]	; 0xffffffe8
 200185c:	e2434001 	sub	r4, r3, #1
 2001860:	da0000db 	ble	2001bd4 <benchmark+0x1a34>
 2001864:	e59db008 	ldr	fp, [sp, #8]
 2001868:	e1a04084 	lsl	r4, r4, #1
 200186c:	e15a0007 	cmp	sl, r7
 2001870:	e08eb00b 	add	fp, lr, fp
 2001874:	e28bb201 	add	fp, fp, #268435456	; 0x10000000
 2001878:	e28bb601 	add	fp, fp, #1048576	; 0x100000
 200187c:	e5dbb000 	ldrb	fp, [fp]
 2001880:	e24bb080 	sub	fp, fp, #128	; 0x80
 2001884:	e186b0b4 	strh	fp, [r6, r4]
 2001888:	da00008b 	ble	2001abc <benchmark+0x191c>
 200188c:	e59d400c 	ldr	r4, [sp, #12]
 2001890:	e08ee004 	add	lr, lr, r4
 2001894:	e28ee201 	add	lr, lr, #268435456	; 0x10000000
 2001898:	e28ee601 	add	lr, lr, #1048576	; 0x100000
 200189c:	e5dee000 	ldrb	lr, [lr]
 20018a0:	e24ee080 	sub	lr, lr, #128	; 0x80
 20018a4:	e6bfe07e 	sxth	lr, lr
 20018a8:	e59db050 	ldr	fp, [sp, #80]	; 0x50
 20018ac:	e1a04083 	lsl	r4, r3, #1
 20018b0:	e186e0b4 	strh	lr, [r6, r4]
 20018b4:	e283e001 	add	lr, r3, #1
 20018b8:	e15a000b 	cmp	sl, fp
 20018bc:	d3a0b000 	movle	fp, #0
 20018c0:	c3a0b001 	movgt	fp, #1
 20018c4:	e1520008 	cmp	r2, r8
 20018c8:	a3a0b000 	movge	fp, #0
 20018cc:	e35b0000 	cmp	fp, #0
 20018d0:	159d4020 	ldrne	r4, [sp, #32]
 20018d4:	01a0400b 	moveq	r4, fp
 20018d8:	10824004 	addne	r4, r2, r4
 20018dc:	10844000 	addne	r4, r4, r0
 20018e0:	12844201 	addne	r4, r4, #268435456	; 0x10000000
 20018e4:	12844601 	addne	r4, r4, #1048576	; 0x100000
 20018e8:	15d44000 	ldrbne	r4, [r4]
 20018ec:	12444080 	subne	r4, r4, #128	; 0x80
 20018f0:	16bf4074 	sxthne	r4, r4
 20018f4:	e1a0e08e 	lsl	lr, lr, #1
 20018f8:	e2822001 	add	r2, r2, #1
 20018fc:	e2811010 	add	r1, r1, #16
 2001900:	e18640be 	strh	r4, [r6, lr]
 2001904:	e59de030 	ldr	lr, [sp, #48]	; 0x30
 2001908:	e152000e 	cmp	r2, lr
 200190c:	e283e008 	add	lr, r3, #8
 2001910:	ba00004d 	blt	2001a4c <benchmark+0x18ac>
 2001914:	e59d1018 	ldr	r1, [sp, #24]
 2001918:	e59db058 	ldr	fp, [sp, #88]	; 0x58
 200191c:	e1520001 	cmp	r2, r1
 2001920:	aafffb3e 	bge	2000620 <benchmark+0x480>
 2001924:	e2833002 	add	r3, r3, #2
 2001928:	e1a0100e 	mov	r1, lr
 200192c:	e287e001 	add	lr, r7, #1
 2001930:	e0863083 	add	r3, r6, r3, lsl #1
 2001934:	e58de034 	str	lr, [sp, #52]	; 0x34
 2001938:	ea000010 	b	2001980 <benchmark+0x17e0>
 200193c:	e15a000c 	cmp	sl, ip
 2001940:	da00004b 	ble	2001a74 <benchmark+0x18d4>
 2001944:	e15a0007 	cmp	sl, r7
 2001948:	e1c390ba 	strh	r9, [r3, #10]
 200194c:	da00002b 	ble	2001a00 <benchmark+0x1860>
 2001950:	e1a0e081 	lsl	lr, r1, #1
 2001954:	e2814001 	add	r4, r1, #1
 2001958:	e18690be 	strh	r9, [r6, lr]
 200195c:	e3a0e000 	mov	lr, #0
 2001960:	e1a04084 	lsl	r4, r4, #1
 2001964:	e2822001 	add	r2, r2, #1
 2001968:	e2833010 	add	r3, r3, #16
 200196c:	e186e0b4 	strh	lr, [r6, r4]
 2001970:	e2811008 	add	r1, r1, #8
 2001974:	e59de018 	ldr	lr, [sp, #24]
 2001978:	e15e0002 	cmp	lr, r2
 200197c:	dafffb27 	ble	2000620 <benchmark+0x480>
 2001980:	e59d4004 	ldr	r4, [sp, #4]
 2001984:	e241e002 	sub	lr, r1, #2
 2001988:	e1a0e08e 	lsl	lr, lr, #1
 200198c:	f5d3f030 	pld	[r3, #48]	; 0x30
 2001990:	e5839000 	str	r9, [r3]
 2001994:	e15a0004 	cmp	sl, r4
 2001998:	e1c390b4 	strh	r9, [r3, #4]
 200199c:	e1c390b6 	strh	r9, [r3, #6]
 20019a0:	e18690be 	strh	r9, [r6, lr]
 20019a4:	caffffe4 	bgt	200193c <benchmark+0x179c>
 20019a8:	e15a000c 	cmp	sl, ip
 20019ac:	da000030 	ble	2001a74 <benchmark+0x18d4>
 20019b0:	e1580002 	cmp	r8, r2
 20019b4:	da000026 	ble	2001a54 <benchmark+0x18b4>
 20019b8:	e59d4008 	ldr	r4, [sp, #8]
 20019bc:	e082e000 	add	lr, r2, r0
 20019c0:	e15a0007 	cmp	sl, r7
 20019c4:	e08e4004 	add	r4, lr, r4
 20019c8:	e2844201 	add	r4, r4, #268435456	; 0x10000000
 20019cc:	e2844601 	add	r4, r4, #1048576	; 0x100000
 20019d0:	e5d44000 	ldrb	r4, [r4]
 20019d4:	e2444080 	sub	r4, r4, #128	; 0x80
 20019d8:	e1c340ba 	strh	r4, [r3, #10]
 20019dc:	da000007 	ble	2001a00 <benchmark+0x1860>
 20019e0:	e59d400c 	ldr	r4, [sp, #12]
 20019e4:	e08ee004 	add	lr, lr, r4
 20019e8:	e28ee201 	add	lr, lr, #268435456	; 0x10000000
 20019ec:	e28ee601 	add	lr, lr, #1048576	; 0x100000
 20019f0:	e5dee000 	ldrb	lr, [lr]
 20019f4:	e24ee080 	sub	lr, lr, #128	; 0x80
 20019f8:	e6bfe07e 	sxth	lr, lr
 20019fc:	ea000000 	b	2001a04 <benchmark+0x1864>
 2001a00:	e3a0e000 	mov	lr, #0
 2001a04:	e1a04081 	lsl	r4, r1, #1
 2001a08:	e186e0b4 	strh	lr, [r6, r4]
 2001a0c:	e2814001 	add	r4, r1, #1
 2001a10:	e59de034 	ldr	lr, [sp, #52]	; 0x34
 2001a14:	e15a000e 	cmp	sl, lr
 2001a18:	c1580002 	cmpgt	r8, r2
 2001a1c:	c3a0e001 	movgt	lr, #1
 2001a20:	d3a0e000 	movle	lr, #0
 2001a24:	daffffcd 	ble	2001960 <benchmark+0x17c0>
 2001a28:	e59de020 	ldr	lr, [sp, #32]
 2001a2c:	e082e00e 	add	lr, r2, lr
 2001a30:	e08ee000 	add	lr, lr, r0
 2001a34:	e28ee201 	add	lr, lr, #268435456	; 0x10000000
 2001a38:	e28ee601 	add	lr, lr, #1048576	; 0x100000
 2001a3c:	e5dee000 	ldrb	lr, [lr]
 2001a40:	e24ee080 	sub	lr, lr, #128	; 0x80
 2001a44:	e6bfe07e 	sxth	lr, lr
 2001a48:	eaffffc4 	b	2001960 <benchmark+0x17c0>
 2001a4c:	e1a0300e 	mov	r3, lr
 2001a50:	eaffff4f 	b	2001794 <benchmark+0x15f4>
 2001a54:	e15a0007 	cmp	sl, r7
 2001a58:	e3a0e000 	mov	lr, #0
 2001a5c:	e1c3e0ba 	strh	lr, [r3, #10]
 2001a60:	caffffba 	bgt	2001950 <benchmark+0x17b0>
 2001a64:	e1c3e0bc 	strh	lr, [r3, #12]
 2001a68:	e2814001 	add	r4, r1, #1
 2001a6c:	e3a0e000 	mov	lr, #0
 2001a70:	eaffffba 	b	2001960 <benchmark+0x17c0>
 2001a74:	e241e001 	sub	lr, r1, #1
 2001a78:	e15a0007 	cmp	sl, r7
 2001a7c:	e1a0e08e 	lsl	lr, lr, #1
 2001a80:	e18690be 	strh	r9, [r6, lr]
 2001a84:	daffffdd 	ble	2001a00 <benchmark+0x1860>
 2001a88:	e1580002 	cmp	r8, r2
 2001a8c:	c082e000 	addgt	lr, r2, r0
 2001a90:	caffffd2 	bgt	20019e0 <benchmark+0x1840>
 2001a94:	eaffffad 	b	2001950 <benchmark+0x17b0>
 2001a98:	e2414001 	sub	r4, r1, #1
 2001a9c:	e1a04084 	lsl	r4, r4, #1
 2001aa0:	e15a0007 	cmp	sl, r7
 2001aa4:	e18690b4 	strh	r9, [r6, r4]
 2001aa8:	daffff0e 	ble	20016e8 <benchmark+0x1548>
 2001aac:	e1580003 	cmp	r8, r3
 2001ab0:	c083e000 	addgt	lr, r3, r0
 2001ab4:	cafffa4f 	bgt	20003f8 <benchmark+0x258>
 2001ab8:	eaffff1a 	b	2001728 <benchmark+0x1588>
 2001abc:	e3a0e000 	mov	lr, #0
 2001ac0:	eaffff78 	b	20018a8 <benchmark+0x1708>
 2001ac4:	e1a04084 	lsl	r4, r4, #1
 2001ac8:	e15a000c 	cmp	sl, ip
 2001acc:	e18690b4 	strh	r9, [r6, r4]
 2001ad0:	e2414001 	sub	r4, r1, #1
 2001ad4:	dafffff0 	ble	2001a9c <benchmark+0x18fc>
 2001ad8:	e1580003 	cmp	r8, r3
 2001adc:	c083e000 	addgt	lr, r3, r0
 2001ae0:	cafffa3a 	bgt	20003d0 <benchmark+0x230>
 2001ae4:	ea000006 	b	2001b04 <benchmark+0x1964>
 2001ae8:	e15a000e 	cmp	sl, lr
 2001aec:	e14291ba 	strh	r9, [r2, #-26]	; 0xffffffe6
 2001af0:	caffff05 	bgt	200170c <benchmark+0x156c>
 2001af4:	e1a04084 	lsl	r4, r4, #1
 2001af8:	e15a000c 	cmp	sl, ip
 2001afc:	e18690b4 	strh	r9, [r6, r4]
 2001b00:	daffffe4 	ble	2001a98 <benchmark+0x18f8>
 2001b04:	e15a0007 	cmp	sl, r7
 2001b08:	e14291b6 	strh	r9, [r2, #-22]	; 0xffffffea
 2001b0c:	caffff05 	bgt	2001728 <benchmark+0x1588>
 2001b10:	e3a0e000 	mov	lr, #0
 2001b14:	e2814001 	add	r4, r1, #1
 2001b18:	e142e1b4 	strh	lr, [r2, #-20]	; 0xffffffec
 2001b1c:	e3a0e000 	mov	lr, #0
 2001b20:	eafffa4c 	b	2000458 <benchmark+0x2b8>
 2001b24:	e15a000c 	cmp	sl, ip
 2001b28:	e2434001 	sub	r4, r3, #1
 2001b2c:	e14191b8 	strh	r9, [r1, #-24]	; 0xffffffe8
 2001b30:	da000027 	ble	2001bd4 <benchmark+0x1a34>
 2001b34:	e1520008 	cmp	r2, r8
 2001b38:	b082e000 	addlt	lr, r2, r0
 2001b3c:	baffff48 	blt	2001864 <benchmark+0x16c4>
 2001b40:	e15a0007 	cmp	sl, r7
 2001b44:	e3a0e000 	mov	lr, #0
 2001b48:	e141e1b6 	strh	lr, [r1, #-22]	; 0xffffffea
 2001b4c:	ca000012 	bgt	2001b9c <benchmark+0x19fc>
 2001b50:	e3a0e000 	mov	lr, #0
 2001b54:	e3a04000 	mov	r4, #0
 2001b58:	e141e1b4 	strh	lr, [r1, #-20]	; 0xffffffec
 2001b5c:	e283e001 	add	lr, r3, #1
 2001b60:	eaffff63 	b	20018f4 <benchmark+0x1754>
 2001b64:	e59de004 	ldr	lr, [sp, #4]
 2001b68:	e14191ba 	strh	r9, [r1, #-26]	; 0xffffffe6
 2001b6c:	e15a000e 	cmp	sl, lr
 2001b70:	daffffeb 	ble	2001b24 <benchmark+0x1984>
 2001b74:	e1520008 	cmp	r2, r8
 2001b78:	baffff2e 	blt	2001838 <benchmark+0x1698>
 2001b7c:	e15a000c 	cmp	sl, ip
 2001b80:	e14191b8 	strh	r9, [r1, #-24]	; 0xffffffe8
 2001b84:	ca000009 	bgt	2001bb0 <benchmark+0x1a10>
 2001b88:	e243e001 	sub	lr, r3, #1
 2001b8c:	e15a0007 	cmp	sl, r7
 2001b90:	e1a0e08e 	lsl	lr, lr, #1
 2001b94:	e18690be 	strh	r9, [r6, lr]
 2001b98:	daffffc7 	ble	2001abc <benchmark+0x191c>
 2001b9c:	e1a0e083 	lsl	lr, r3, #1
 2001ba0:	e3a04000 	mov	r4, #0
 2001ba4:	e18690be 	strh	r9, [r6, lr]
 2001ba8:	e283e001 	add	lr, r3, #1
 2001bac:	eaffff50 	b	20018f4 <benchmark+0x1754>
 2001bb0:	e15a0007 	cmp	sl, r7
 2001bb4:	e14191b6 	strh	r9, [r1, #-22]	; 0xffffffea
 2001bb8:	cafffff7 	bgt	2001b9c <benchmark+0x19fc>
 2001bbc:	e1a0e083 	lsl	lr, r3, #1
 2001bc0:	e3a04000 	mov	r4, #0
 2001bc4:	e18640be 	strh	r4, [r6, lr]
 2001bc8:	e283e001 	add	lr, r3, #1
 2001bcc:	e3a04000 	mov	r4, #0
 2001bd0:	eaffff47 	b	20018f4 <benchmark+0x1754>
 2001bd4:	e1a04084 	lsl	r4, r4, #1
 2001bd8:	e15a0007 	cmp	sl, r7
 2001bdc:	e18690b4 	strh	r9, [r6, r4]
 2001be0:	daffffb5 	ble	2001abc <benchmark+0x191c>
 2001be4:	e1520008 	cmp	r2, r8
 2001be8:	b082e000 	addlt	lr, r2, r0
 2001bec:	baffff26 	blt	200188c <benchmark+0x16ec>
 2001bf0:	eaffffe9 	b	2001b9c <benchmark+0x19fc>
 2001bf4:	f57ff04f 	dsb	sy
 2001bf8:	e30c2afe 	movw	r2, #51966	; 0xcafe
 2001bfc:	e3093dc5 	movw	r3, #40389	; 0x9dc5
 2001c00:	e348311c 	movt	r3, #33052	; 0x811c
 2001c04:	e34c210d 	movt	r2, #49421	; 0xc10d
 2001c08:	e5812000 	str	r2, [r1]
 2001c0c:	e1a02003 	mov	r2, r3
 2001c10:	e5813018 	str	r3, [r1, #24]
 2001c14:	eafffe57 	b	2001578 <benchmark+0x13d8>

02001c18 <__divsi3>:
 2001c18:	2900      	cmp	r1, #0
 2001c1a:	f000 813e 	beq.w	2001e9a <.divsi3_skip_div0_test+0x27c>

02001c1e <.divsi3_skip_div0_test>:
 2001c1e:	ea80 0c01 	eor.w	ip, r0, r1
 2001c22:	bf48      	it	mi
 2001c24:	4249      	negmi	r1, r1
 2001c26:	1e4a      	subs	r2, r1, #1
 2001c28:	f000 811f 	beq.w	2001e6a <.divsi3_skip_div0_test+0x24c>
 2001c2c:	0003      	movs	r3, r0
 2001c2e:	bf48      	it	mi
 2001c30:	4243      	negmi	r3, r0
 2001c32:	428b      	cmp	r3, r1
 2001c34:	f240 811e 	bls.w	2001e74 <.divsi3_skip_div0_test+0x256>
 2001c38:	4211      	tst	r1, r2
 2001c3a:	f000 8123 	beq.w	2001e84 <.divsi3_skip_div0_test+0x266>
 2001c3e:	fab3 f283 	clz	r2, r3
 2001c42:	fab1 f081 	clz	r0, r1
 2001c46:	eba0 0202 	sub.w	r2, r0, r2
 2001c4a:	f1c2 021f 	rsb	r2, r2, #31
 2001c4e:	a004      	add	r0, pc, #16	; (adr r0, 2001c60 <.divsi3_skip_div0_test+0x42>)
 2001c50:	eb00 1202 	add.w	r2, r0, r2, lsl #4
 2001c54:	f04f 0000 	mov.w	r0, #0
 2001c58:	4697      	mov	pc, r2
 2001c5a:	bf00      	nop
 2001c5c:	f3af 8000 	nop.w
 2001c60:	ebb3 7fc1 	cmp.w	r3, r1, lsl #31
 2001c64:	bf00      	nop
 2001c66:	eb40 0000 	adc.w	r0, r0, r0
 2001c6a:	bf28      	it	cs
 2001c6c:	eba3 73c1 	subcs.w	r3, r3, r1, lsl #31
 2001c70:	ebb3 7f81 	cmp.w	r3, r1, lsl #30
 2001c74:	bf00      	nop
 2001c76:	eb40 0000 	adc.w	r0, r0, r0
 2001c7a:	bf28      	it	cs
 2001c7c:	eba3 7381 	subcs.w	r3, r3, r1, lsl #30
 2001c80:	ebb3 7f41 	cmp.w	r3, r1, lsl #29
 2001c84:	bf00      	nop
 2001c86:	eb40 0000 	adc.w	r0, r0, r0
 2001c8a:	bf28      	it	cs
 2001c8c:	eba3 7341 	subcs.w	r3, r3, r1, lsl #29
 2001c90:	ebb3 7f01 	cmp.w	r3, r1, lsl #28
 2001c94:	bf00      	nop
 2001c96:	eb40 0000 	adc.w	r0, r0, r0
 2001c9a:	bf28      	it	cs
 2001c9c:	eba3 7301 	subcs.w	r3, r3, r1, lsl #28
 2001ca0:	ebb3 6fc1 	cmp.w	r3, r1, lsl #27
 2001ca4:	bf00      	nop
 2001ca6:	eb40 0000 	adc.w	r0, r0, r0
 2001caa:	bf28      	it	cs
 2001cac:	eba3 63c1 	subcs.w	r3, r3, r1, lsl #27
 2001cb0:	ebb3 6f81 	cmp.w	r3, r1, lsl #26
 2001cb4:	bf00      	nop
 2001cb6:	eb40 0000 	adc.w	r0, r0, r0
 2001cba:	bf28      	it	cs
 2001cbc:	eba3 6381 	subcs.w	r3, r3, r1, lsl #26
 2001cc0:	ebb3 6f41 	cmp.w	r3, r1, lsl #25
 2001cc4:	bf00      	nop
 2001cc6:	eb40 0000 	adc.w	r0, r0, r0
 2001cca:	bf28      	it	cs
 2001ccc:	eba3 6341 	subcs.w	r3, r3, r1, lsl #25
 2001cd0:	ebb3 6f01 	cmp.w	r3, r1, lsl #24
 2001cd4:	bf00      	nop
 2001cd6:	eb40 0000 	adc.w	r0, r0, r0
 2001cda:	bf28      	it	cs
 2001cdc:	eba3 6301 	subcs.w	r3, r3, r1, lsl #24
 2001ce0:	ebb3 5fc1 	cmp.w	r3, r1, lsl #23
 2001ce4:	bf00      	nop
 2001ce6:	eb40 0000 	adc.w	r0, r0, r0
 2001cea:	bf28      	it	cs
 2001cec:	eba3 53c1 	subcs.w	r3, r3, r1, lsl #23
 2001cf0:	ebb3 5f81 	cmp.w	r3, r1, lsl #22
 2001cf4:	bf00      	nop
 2001cf6:	eb40 0000 	adc.w	r0, r0, r0
 2001cfa:	bf28      	it	cs
 2001cfc:	eba3 5381 	subcs.w	r3, r3, r1, lsl #22
 2001d00:	ebb3 5f41 	cmp.w	r3, r1, lsl #21
 2001d04:	bf00      	nop
 2001d06:	eb40 0000 	adc.w	r0, r0, r0
 2001d0a:	bf28      	it	cs
 2001d0c:	eba3 5341 	subcs.w	r3, r3, r1, lsl #21
 2001d10:	ebb3 5f01 	cmp.w	r3, r1, lsl #20
 2001d14:	bf00      	nop
 2001d16:	eb40 0000 	adc.w	r0, r0, r0
 2001d1a:	bf28      	it	cs
 2001d1c:	eba3 5301 	subcs.w	r3, r3, r1, lsl #20
 2001d20:	ebb3 4fc1 	cmp.w	r3, r1, lsl #19
 2001d24:	bf00      	nop
 2001d26:	eb40 0000 	adc.w	r0, r0, r0
 2001d2a:	bf28      	it	cs
 2001d2c:	eba3 43c1 	subcs.w	r3, r3, r1, lsl #19
 2001d30:	ebb3 4f81 	cmp.w	r3, r1, lsl #18
 2001d34:	bf00      	nop
 2001d36:	eb40 0000 	adc.w	r0, r0, r0
 2001d3a:	bf28      	it	cs
 2001d3c:	eba3 4381 	subcs.w	r3, r3, r1, lsl #18
 2001d40:	ebb3 4f41 	cmp.w	r3, r1, lsl #17
 2001d44:	bf00      	nop
 2001d46:	eb40 0000 	adc.w	r0, r0, r0
 2001d4a:	bf28      	it	cs
 2001d4c:	eba3 4341 	subcs.w	r3, r3, r1, lsl #17
 2001d50:	ebb3 4f01 	cmp.w	r3, r1, lsl #16
 2001d54:	bf00      	nop
 2001d56:	eb40 0000 	adc.w	r0, r0, r0
 2001d5a:	bf28      	it	cs
 2001d5c:	eba3 4301 	subcs.w	r3, r3, r1, lsl #16
 2001d60:	ebb3 3fc1 	cmp.w	r3, r1, lsl #15
 2001d64:	bf00      	nop
 2001d66:	eb40 0000 	adc.w	r0, r0, r0
 2001d6a:	bf28      	it	cs
 2001d6c:	eba3 33c1 	subcs.w	r3, r3, r1, lsl #15
 2001d70:	ebb3 3f81 	cmp.w	r3, r1, lsl #14
 2001d74:	bf00      	nop
 2001d76:	eb40 0000 	adc.w	r0, r0, r0
 2001d7a:	bf28      	it	cs
 2001d7c:	eba3 3381 	subcs.w	r3, r3, r1, lsl #14
 2001d80:	ebb3 3f41 	cmp.w	r3, r1, lsl #13
 2001d84:	bf00      	nop
 2001d86:	eb40 0000 	adc.w	r0, r0, r0
 2001d8a:	bf28      	it	cs
 2001d8c:	eba3 3341 	subcs.w	r3, r3, r1, lsl #13
 2001d90:	ebb3 3f01 	cmp.w	r3, r1, lsl #12
 2001d94:	bf00      	nop
 2001d96:	eb40 0000 	adc.w	r0, r0, r0
 2001d9a:	bf28      	it	cs
 2001d9c:	eba3 3301 	subcs.w	r3, r3, r1, lsl #12
 2001da0:	ebb3 2fc1 	cmp.w	r3, r1, lsl #11
 2001da4:	bf00      	nop
 2001da6:	eb40 0000 	adc.w	r0, r0, r0
 2001daa:	bf28      	it	cs
 2001dac:	eba3 23c1 	subcs.w	r3, r3, r1, lsl #11
 2001db0:	ebb3 2f81 	cmp.w	r3, r1, lsl #10
 2001db4:	bf00      	nop
 2001db6:	eb40 0000 	adc.w	r0, r0, r0
 2001dba:	bf28      	it	cs
 2001dbc:	eba3 2381 	subcs.w	r3, r3, r1, lsl #10
 2001dc0:	ebb3 2f41 	cmp.w	r3, r1, lsl #9
 2001dc4:	bf00      	nop
 2001dc6:	eb40 0000 	adc.w	r0, r0, r0
 2001dca:	bf28      	it	cs
 2001dcc:	eba3 2341 	subcs.w	r3, r3, r1, lsl #9
 2001dd0:	ebb3 2f01 	cmp.w	r3, r1, lsl #8
 2001dd4:	bf00      	nop
 2001dd6:	eb40 0000 	adc.w	r0, r0, r0
 2001dda:	bf28      	it	cs
 2001ddc:	eba3 2301 	subcs.w	r3, r3, r1, lsl #8
 2001de0:	ebb3 1fc1 	cmp.w	r3, r1, lsl #7
 2001de4:	bf00      	nop
 2001de6:	eb40 0000 	adc.w	r0, r0, r0
 2001dea:	bf28      	it	cs
 2001dec:	eba3 13c1 	subcs.w	r3, r3, r1, lsl #7
 2001df0:	ebb3 1f81 	cmp.w	r3, r1, lsl #6
 2001df4:	bf00      	nop
 2001df6:	eb40 0000 	adc.w	r0, r0, r0
 2001dfa:	bf28      	it	cs
 2001dfc:	eba3 1381 	subcs.w	r3, r3, r1, lsl #6
 2001e00:	ebb3 1f41 	cmp.w	r3, r1, lsl #5
 2001e04:	bf00      	nop
 2001e06:	eb40 0000 	adc.w	r0, r0, r0
 2001e0a:	bf28      	it	cs
 2001e0c:	eba3 1341 	subcs.w	r3, r3, r1, lsl #5
 2001e10:	ebb3 1f01 	cmp.w	r3, r1, lsl #4
 2001e14:	bf00      	nop
 2001e16:	eb40 0000 	adc.w	r0, r0, r0
 2001e1a:	bf28      	it	cs
 2001e1c:	eba3 1301 	subcs.w	r3, r3, r1, lsl #4
 2001e20:	ebb3 0fc1 	cmp.w	r3, r1, lsl #3
 2001e24:	bf00      	nop
 2001e26:	eb40 0000 	adc.w	r0, r0, r0
 2001e2a:	bf28      	it	cs
 2001e2c:	eba3 03c1 	subcs.w	r3, r3, r1, lsl #3
 2001e30:	ebb3 0f81 	cmp.w	r3, r1, lsl #2
 2001e34:	bf00      	nop
 2001e36:	eb40 0000 	adc.w	r0, r0, r0
 2001e3a:	bf28      	it	cs
 2001e3c:	eba3 0381 	subcs.w	r3, r3, r1, lsl #2
 2001e40:	ebb3 0f41 	cmp.w	r3, r1, lsl #1
 2001e44:	bf00      	nop
 2001e46:	eb40 0000 	adc.w	r0, r0, r0
 2001e4a:	bf28      	it	cs
 2001e4c:	eba3 0341 	subcs.w	r3, r3, r1, lsl #1
 2001e50:	ebb3 0f01 	cmp.w	r3, r1
 2001e54:	bf00      	nop
 2001e56:	eb40 0000 	adc.w	r0, r0, r0
 2001e5a:	bf28      	it	cs
 2001e5c:	eba3 0301 	subcs.w	r3, r3, r1
 2001e60:	f1bc 0f00 	cmp.w	ip, #0
 2001e64:	bf48      	it	mi
 2001e66:	4240      	negmi	r0, r0
 2001e68:	4770      	bx	lr
 2001e6a:	ea9c 0f00 	teq	ip, r0
 2001e6e:	bf48      	it	mi
 2001e70:	4240      	negmi	r0, r0
 2001e72:	4770      	bx	lr
 2001e74:	bf38      	it	cc
 2001e76:	2000      	movcc	r0, #0
 2001e78:	bf04      	itt	eq
 2001e7a:	ea4f 70ec 	moveq.w	r0, ip, asr #31
 2001e7e:	f040 0001 	orreq.w	r0, r0, #1
 2001e82:	4770      	bx	lr
 2001e84:	fab1 f281 	clz	r2, r1
 2001e88:	f1c2 021f 	rsb	r2, r2, #31
 2001e8c:	f1bc 0f00 	cmp.w	ip, #0
 2001e90:	fa23 f002 	lsr.w	r0, r3, r2
 2001e94:	bf48      	it	mi
 2001e96:	4240      	negmi	r0, r0
 2001e98:	4770      	bx	lr
 2001e9a:	2800      	cmp	r0, #0
 2001e9c:	bfc8      	it	gt
 2001e9e:	f06f 4000 	mvngt.w	r0, #2147483648	; 0x80000000
 2001ea2:	bfb8      	it	lt
 2001ea4:	f04f 4000 	movlt.w	r0, #2147483648	; 0x80000000
 2001ea8:	f000 b80e 	b.w	2001ec8 <__aeabi_idiv0>

02001eac <__aeabi_idivmod>:
 2001eac:	2900      	cmp	r1, #0
 2001eae:	d0f4      	beq.n	2001e9a <.divsi3_skip_div0_test+0x27c>
 2001eb0:	e92d 4003 	stmdb	sp!, {r0, r1, lr}
 2001eb4:	f7ff feb3 	bl	2001c1e <.divsi3_skip_div0_test>
 2001eb8:	e8bd 4006 	ldmia.w	sp!, {r1, r2, lr}
 2001ebc:	fb02 f300 	mul.w	r3, r2, r0
 2001ec0:	eba1 0103 	sub.w	r1, r1, r3
 2001ec4:	4770      	bx	lr
 2001ec6:	bf00      	nop

02001ec8 <__aeabi_idiv0>:
 2001ec8:	4770      	bx	lr
 2001eca:	bf00      	nop
