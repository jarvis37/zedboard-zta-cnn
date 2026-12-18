
validate.elf:     file format elf32-littleriscv


Disassembly of section .text:

00010000 <_start>:
   10000:	00030137          	lui	sp,0x30
   10004:	0040006f          	j	10008 <test>

00010008 <test>:
   10008:	f0010113          	addi	sp,sp,-256 # 2ff00 <last_image+0x1d6d4>
   1000c:	0e112e23          	sw	ra,252(sp)
   10010:	0e812c23          	sw	s0,248(sp)
   10014:	0e912a23          	sw	s1,244(sp)
   10018:	0f212823          	sw	s2,240(sp)
   1001c:	0f312623          	sw	s3,236(sp)
   10020:	0f412423          	sw	s4,232(sp)
   10024:	0f512223          	sw	s5,228(sp)
   10028:	0f612023          	sw	s6,224(sp)
   1002c:	0d712e23          	sw	s7,220(sp)
   10030:	0d812c23          	sw	s8,216(sp)
   10034:	0d912a23          	sw	s9,212(sp)
   10038:	0da12823          	sw	s10,208(sp)
   1003c:	0db12623          	sw	s11,204(sp)
   10040:	000c1737          	lui	a4,0xc1
   10044:	000c07b7          	lui	a5,0xc0
   10048:	000c06b7          	lui	a3,0xc0
   1004c:	21070093          	addi	ra,a4,528 # c1210 <last_image+0xae9e4>
   10050:	0006a023          	sw	zero,0(a3) # c0000 <last_image+0xad7d4>
   10054:	00478293          	addi	t0,a5,4 # c0004 <last_image+0xad7d8>
   10058:	0002a023          	sw	zero,0(t0)
   1005c:	0002a223          	sw	zero,4(t0)
   10060:	0002a423          	sw	zero,8(t0)
   10064:	0002a623          	sw	zero,12(t0)
   10068:	0002a823          	sw	zero,16(t0)
   1006c:	0002aa23          	sw	zero,20(t0)
   10070:	0002ac23          	sw	zero,24(t0)
   10074:	0002ae23          	sw	zero,28(t0)
   10078:	0202a023          	sw	zero,32(t0)
   1007c:	0202a223          	sw	zero,36(t0)
   10080:	0202a423          	sw	zero,40(t0)
   10084:	02c28293          	addi	t0,t0,44
   10088:	fc1298e3          	bne	t0,ra,10058 <test+0x50>
   1008c:	00200437          	lui	s0,0x200
   10090:	00012337          	lui	t1,0x12
   10094:	808083b7          	lui	t2,0x80808
   10098:	00000613          	li	a2,0
   1009c:	00740493          	addi	s1,s0,7 # 200007 <last_image+0x1ed7db>
   100a0:	1a830a13          	addi	s4,t1,424 # 121a8 <layers>
   100a4:	00000e93          	li	t4,0
   100a8:	00000c13          	li	s8,0
   100ac:	00000e13          	li	t3,0
   100b0:	fff00c93          	li	s9,-1
   100b4:	02000b13          	li	s6,32
   100b8:	00100bb7          	lui	s7,0x100
   100bc:	08038793          	addi	a5,t2,128 # 80808080 <last_image+0x807f5854>
   100c0:	02912623          	sw	s1,44(sp)
   100c4:	01700d13          	li	s10,23
   100c8:	00060693          	mv	a3,a2
   100cc:	3d605c63          	blez	s6,104a4 <test+0x49c>
   100d0:	00b69813          	slli	a6,a3,0xb
   100d4:	00000593          	li	a1,0
   100d8:	01ca2503          	lw	a0,28(s4)
   100dc:	4035d893          	srai	a7,a1,0x3
   100e0:	00259913          	slli	s2,a1,0x2
   100e4:	00a909b3          	add	s3,s2,a0
   100e8:	00189a93          	slli	s5,a7,0x1
   100ec:	011a8f33          	add	t5,s5,a7
   100f0:	0075fb13          	andi	s6,a1,7
   100f4:	013b8db3          	add	s11,s7,s3
   100f8:	000daf83          	lw	t6,0(s11)
   100fc:	005f1713          	slli	a4,t5,0x5
   10100:	001b1093          	slli	ra,s6,0x1
   10104:	001702b3          	add	t0,a4,ra
   10108:	01028333          	add	t1,t0,a6
   1010c:	000b03b7          	lui	t2,0xb0
   10110:	00638433          	add	s0,t2,t1
   10114:	40bfd493          	srai	s1,t6,0xb
   10118:	7ffff613          	andi	a2,t6,2047
   1011c:	00941023          	sh	s1,0(s0)
   10120:	00c41823          	sh	a2,16(s0)
   10124:	020a2503          	lw	a0,32(s4)
   10128:	00100313          	li	t1,1
   1012c:	00158593          	addi	a1,a1,1
   10130:	7ff57893          	andi	a7,a0,2047
   10134:	03141023          	sh	a7,32(s0)
   10138:	020a2903          	lw	s2,32(s4)
   1013c:	40b95993          	srai	s3,s2,0xb
   10140:	7ff9fa93          	andi	s5,s3,2047
   10144:	03541823          	sh	s5,48(s0)
   10148:	020a2b03          	lw	s6,32(s4)
   1014c:	416b5d93          	srai	s11,s6,0x16
   10150:	05b41023          	sh	s11,64(s0)
   10154:	024a2f03          	lw	t5,36(s4)
   10158:	028a2f83          	lw	t6,40(s4)
   1015c:	ffef0713          	addi	a4,t5,-2
   10160:	ffdf0093          	addi	ra,t5,-3
   10164:	00ef92b3          	sll	t0,t6,a4
   10168:	001313b3          	sll	t2,t1,ra
   1016c:	007284b3          	add	s1,t0,t2
   10170:	04941823          	sh	s1,80(s0)
   10174:	008a2403          	lw	s0,8(s4)
   10178:	f685c0e3          	blt	a1,s0,100d8 <test+0xd0>
   1017c:	00ca2803          	lw	a6,12(s4)
   10180:	004a2503          	lw	a0,4(s4)
   10184:	00400893          	li	a7,4
   10188:	03080633          	mul	a2,a6,a6
   1018c:	02a60633          	mul	a2,a2,a0
   10190:	01f60593          	addi	a1,a2,31
   10194:	fe05f513          	andi	a0,a1,-32
   10198:	5598fe63          	bgeu	a7,s9,106f4 <test+0x6ec>
   1019c:	30805463          	blez	s0,104a4 <test+0x49c>
   101a0:	30a05263          	blez	a0,104a4 <test+0x49c>
   101a4:	74068863          	beqz	a3,108f4 <test+0x8ec>
   101a8:	00261913          	slli	s2,a2,0x2
   101ac:	00000d93          	li	s11,0
   101b0:	00351313          	slli	t1,a0,0x3
   101b4:	00100413          	li	s0,1
   101b8:	00200093          	li	ra,2
   101bc:	00300393          	li	t2,3
   101c0:	00400293          	li	t0,4
   101c4:	00500b13          	li	s6,5
   101c8:	00600a93          	li	s5,6
   101cc:	00700993          	li	s3,7
   101d0:	00000f93          	li	t6,0
   101d4:	00c908b3          	add	a7,s2,a2
   101d8:	03812823          	sw	s8,48(sp)
   101dc:	03912a23          	sw	s9,52(sp)
   101e0:	02a12223          	sw	a0,36(sp)
   101e4:	02d12c23          	sw	a3,56(sp)
   101e8:	01b12223          	sw	s11,4(sp)
   101ec:	01812c23          	sw	s8,24(sp)
   101f0:	01212423          	sw	s2,8(sp)
   101f4:	02f12e23          	sw	a5,60(sp)
   101f8:	00812483          	lw	s1,8(sp)
   101fc:	00412503          	lw	a0,4(sp)
   10200:	00960833          	add	a6,a2,s1
   10204:	00c505b3          	add	a1,a0,a2
   10208:	00c80cb3          	add	s9,a6,a2
   1020c:	00c58f33          	add	t5,a1,a2
   10210:	00cc87b3          	add	a5,s9,a2
   10214:	00b12823          	sw	a1,16(sp)
   10218:	01e12a23          	sw	t5,20(sp)
   1021c:	00f12623          	sw	a5,12(sp)
   10220:	00cf04b3          	add	s1,t5,a2
   10224:	4cc05463          	blez	a2,106ec <test+0x6e4>
   10228:	02412c03          	lw	s8,36(sp)
   1022c:	00060693          	mv	a3,a2
   10230:	00cc5463          	bge	s8,a2,10238 <test+0x230>
   10234:	000c0693          	mv	a3,s8
   10238:	02c12703          	lw	a4,44(sp)
   1023c:	01812903          	lw	s2,24(sp)
   10240:	00060d93          	mv	s11,a2
   10244:	00068593          	mv	a1,a3
   10248:	00e907b3          	add	a5,s2,a4
   1024c:	01012e23          	sw	a6,28(sp)
   10250:	00000713          	li	a4,0
   10254:	03912023          	sw	s9,32(sp)
   10258:	03112423          	sw	a7,40(sp)
   1025c:	008a2883          	lw	a7,8(s4)
   10260:	ffa78c93          	addi	s9,a5,-6
   10264:	fff78813          	addi	a6,a5,-1
   10268:	ff978c13          	addi	s8,a5,-7
   1026c:	ffb78913          	addi	s2,a5,-5
   10270:	ffc78f13          	addi	t5,a5,-4
   10274:	ffd78513          	addi	a0,a5,-3
   10278:	ffe78613          	addi	a2,a5,-2
   1027c:	451fc863          	blt	t6,a7,106cc <test+0x6c4>
   10280:	00000893          	li	a7,0
   10284:	011c0023          	sb	a7,0(s8)
   10288:	008a2c03          	lw	s8,8(s4)
   1028c:	43844063          	blt	s0,s8,106ac <test+0x6a4>
   10290:	00000893          	li	a7,0
   10294:	011c8023          	sb	a7,0(s9)
   10298:	008a2c83          	lw	s9,8(s4)
   1029c:	3f90c863          	blt	ra,s9,1068c <test+0x684>
   102a0:	00000893          	li	a7,0
   102a4:	01190023          	sb	a7,0(s2)
   102a8:	008a2903          	lw	s2,8(s4)
   102ac:	3d23c263          	blt	t2,s2,10670 <test+0x668>
   102b0:	00000c93          	li	s9,0
   102b4:	019f0023          	sb	s9,0(t5)
   102b8:	008a2f03          	lw	t5,8(s4)
   102bc:	39e2ca63          	blt	t0,t5,10650 <test+0x648>
   102c0:	00000c13          	li	s8,0
   102c4:	01850023          	sb	s8,0(a0)
   102c8:	008a2503          	lw	a0,8(s4)
   102cc:	36ab4263          	blt	s6,a0,10630 <test+0x628>
   102d0:	00000513          	li	a0,0
   102d4:	00a60023          	sb	a0,0(a2)
   102d8:	008a2603          	lw	a2,8(s4)
   102dc:	32caca63          	blt	s5,a2,10610 <test+0x608>
   102e0:	00000513          	li	a0,0
   102e4:	00a80023          	sb	a0,0(a6)
   102e8:	008a2803          	lw	a6,8(s4)
   102ec:	3109d863          	bge	s3,a6,105fc <test+0x5f4>
   102f0:	00c12883          	lw	a7,12(sp)
   102f4:	018a2603          	lw	a2,24(s4)
   102f8:	011706b3          	add	a3,a4,a7
   102fc:	00c68933          	add	s2,a3,a2
   10300:	012b8cb3          	add	s9,s7,s2
   10304:	000ccf03          	lbu	t5,0(s9)
   10308:	00170713          	addi	a4,a4,1
   1030c:	f80f0c13          	addi	s8,t5,-128
   10310:	01878023          	sb	s8,0(a5)
   10314:	2eb74a63          	blt	a4,a1,10608 <test+0x600>
   10318:	02412783          	lw	a5,36(sp)
   1031c:	02812883          	lw	a7,40(sp)
   10320:	000d8613          	mv	a2,s11
   10324:	12f75463          	bge	a4,a5,1044c <test+0x444>
   10328:	01812503          	lw	a0,24(sp)
   1032c:	00ee0db3          	add	s11,t3,a4
   10330:	02412c83          	lw	s9,36(sp)
   10334:	003d9593          	slli	a1,s11,0x3
   10338:	00ae8833          	add	a6,t4,a0
   1033c:	010586b3          	add	a3,a1,a6
   10340:	00200937          	lui	s2,0x200
   10344:	012687b3          	add	a5,a3,s2
   10348:	00100f13          	li	t5,1
   1034c:	01975463          	bge	a4,s9,10354 <test+0x34c>
   10350:	40ec8f33          	sub	t5,s9,a4
   10354:	003f1713          	slli	a4,t5,0x3
   10358:	00d70c33          	add	s8,a4,a3
   1035c:	00200db7          	lui	s11,0x200
   10360:	01bc05b3          	add	a1,s8,s11
   10364:	40f58533          	sub	a0,a1,a5
   10368:	ff850813          	addi	a6,a0,-8
   1036c:	00385693          	srli	a3,a6,0x3
   10370:	00168913          	addi	s2,a3,1
   10374:	00797c93          	andi	s9,s2,7
   10378:	080c8663          	beqz	s9,10404 <test+0x3fc>
   1037c:	00100f13          	li	t5,1
   10380:	07ec8a63          	beq	s9,t5,103f4 <test+0x3ec>
   10384:	00200713          	li	a4,2
   10388:	06ec8063          	beq	s9,a4,103e8 <test+0x3e0>
   1038c:	00300c13          	li	s8,3
   10390:	058c8663          	beq	s9,s8,103dc <test+0x3d4>
   10394:	00400d93          	li	s11,4
   10398:	03bc8c63          	beq	s9,s11,103d0 <test+0x3c8>
   1039c:	00500513          	li	a0,5
   103a0:	02ac8263          	beq	s9,a0,103c4 <test+0x3bc>
   103a4:	00600813          	li	a6,6
   103a8:	010c8863          	beq	s9,a6,103b8 <test+0x3b0>
   103ac:	0007a023          	sw	zero,0(a5)
   103b0:	0007a223          	sw	zero,4(a5)
   103b4:	00878793          	addi	a5,a5,8
   103b8:	0007a023          	sw	zero,0(a5)
   103bc:	0007a223          	sw	zero,4(a5)
   103c0:	00878793          	addi	a5,a5,8
   103c4:	0007a023          	sw	zero,0(a5)
   103c8:	0007a223          	sw	zero,4(a5)
   103cc:	00878793          	addi	a5,a5,8
   103d0:	0007a023          	sw	zero,0(a5)
   103d4:	0007a223          	sw	zero,4(a5)
   103d8:	00878793          	addi	a5,a5,8
   103dc:	0007a023          	sw	zero,0(a5)
   103e0:	0007a223          	sw	zero,4(a5)
   103e4:	00878793          	addi	a5,a5,8
   103e8:	0007a023          	sw	zero,0(a5)
   103ec:	0007a223          	sw	zero,4(a5)
   103f0:	00878793          	addi	a5,a5,8
   103f4:	0007a023          	sw	zero,0(a5)
   103f8:	0007a223          	sw	zero,4(a5)
   103fc:	00878793          	addi	a5,a5,8
   10400:	04b78663          	beq	a5,a1,1044c <test+0x444>
   10404:	0007a023          	sw	zero,0(a5)
   10408:	0007a223          	sw	zero,4(a5)
   1040c:	0007a423          	sw	zero,8(a5)
   10410:	0007a623          	sw	zero,12(a5)
   10414:	0007a823          	sw	zero,16(a5)
   10418:	0007aa23          	sw	zero,20(a5)
   1041c:	0007ac23          	sw	zero,24(a5)
   10420:	0007ae23          	sw	zero,28(a5)
   10424:	0207a023          	sw	zero,32(a5)
   10428:	0207a223          	sw	zero,36(a5)
   1042c:	0207a423          	sw	zero,40(a5)
   10430:	0207a623          	sw	zero,44(a5)
   10434:	0207a823          	sw	zero,48(a5)
   10438:	0207aa23          	sw	zero,52(a5)
   1043c:	0207ac23          	sw	zero,56(a5)
   10440:	0207ae23          	sw	zero,60(a5)
   10444:	04078793          	addi	a5,a5,64
   10448:	fab79ee3          	bne	a5,a1,10404 <test+0x3fc>
   1044c:	01812c83          	lw	s9,24(sp)
   10450:	00c12683          	lw	a3,12(sp)
   10454:	008a2583          	lw	a1,8(s4)
   10458:	006c8f33          	add	t5,s9,t1
   1045c:	00d88933          	add	s2,a7,a3
   10460:	009884b3          	add	s1,a7,s1
   10464:	008f8f93          	addi	t6,t6,8
   10468:	01212423          	sw	s2,8(sp)
   1046c:	01e12c23          	sw	t5,24(sp)
   10470:	00912223          	sw	s1,4(sp)
   10474:	00898993          	addi	s3,s3,8
   10478:	008a8a93          	addi	s5,s5,8
   1047c:	008b0b13          	addi	s6,s6,8
   10480:	00828293          	addi	t0,t0,8
   10484:	00838393          	addi	t2,t2,8 # b0008 <last_image+0x9d7dc>
   10488:	00808093          	addi	ra,ra,8
   1048c:	00840413          	addi	s0,s0,8
   10490:	d6bfc4e3          	blt	t6,a1,101f8 <test+0x1f0>
   10494:	03012c03          	lw	s8,48(sp)
   10498:	03412c83          	lw	s9,52(sp)
   1049c:	03812683          	lw	a3,56(sp)
   104a0:	03c12783          	lw	a5,60(sp)
   104a4:	000408b7          	lui	a7,0x40
   104a8:	00008637          	lui	a2,0x8
   104ac:	00168693          	addi	a3,a3,1
   104b0:	00700313          	li	t1,7
   104b4:	02ca0a13          	addi	s4,s4,44
   104b8:	001c8c93          	addi	s9,s9,1
   104bc:	00ce0e33          	add	t3,t3,a2
   104c0:	011c0c33          	add	s8,s8,a7
   104c4:	411e8eb3          	sub	t4,t4,a7
   104c8:	00668663          	beq	a3,t1,104d4 <test+0x4cc>
   104cc:	008a2b03          	lw	s6,8(s4)
   104d0:	bfdff06f          	j	100cc <test+0xc4>
   104d4:	00012bb7          	lui	s7,0x12
   104d8:	2dcb8513          	addi	a0,s7,732 # 122dc <zta_pcore_img>
   104dc:	00002097          	auipc	ra,0x2
   104e0:	9c0080e7          	jalr	-1600(ra) # 11e9c <ztaInitPcore>
   104e4:	00100513          	li	a0,1
   104e8:	00002097          	auipc	ra,0x2
   104ec:	ca0080e7          	jalr	-864(ra) # 12188 <ztaJobDone>
   104f0:	0007ad37          	lui	s10,0x7a
   104f4:	80002a37          	lui	s4,0x80002
   104f8:	80001e37          	lui	t3,0x80001
   104fc:	80003eb7          	lui	t4,0x80003
   10500:	80001c37          	lui	s8,0x80001
   10504:	120d0b93          	addi	s7,s10,288 # 7a120 <last_image+0x678f4>
   10508:	800a0c93          	addi	s9,s4,-2048 # 80001800 <last_image+0x7ffeefd4>
   1050c:	600e0693          	addi	a3,t3,1536 # 80001600 <last_image+0x7ffeedd4>
   10510:	200e8d93          	addi	s11,t4,512 # 80003200 <last_image+0x7fff09d4>
   10514:	400c0793          	addi	a5,s8,1024 # 80001400 <last_image+0x7ffeebd4>
   10518:	00100413          	li	s0,1
   1051c:	000ca903          	lw	s2,0(s9)
   10520:	00090a63          	beqz	s2,10534 <test+0x52c>
   10524:	0006a803          	lw	a6,0(a3)
   10528:	000da083          	lw	ra,0(s11) # 200000 <last_image+0x1ed7d4>
   1052c:	0007a883          	lw	a7,0(a5)
   10530:	04808ce3          	beq	ra,s0,10d88 <test+0xd80>
   10534:	000ca803          	lw	a6,0(s9)
   10538:	fffb8513          	addi	a0,s7,-1
   1053c:	00080a63          	beqz	a6,10550 <test+0x548>
   10540:	0006a803          	lw	a6,0(a3)
   10544:	000da583          	lw	a1,0(s11)
   10548:	0007a883          	lw	a7,0(a5)
   1054c:	02858ee3          	beq	a1,s0,10d88 <test+0xd80>
   10550:	000ca483          	lw	s1,0(s9)
   10554:	00048a63          	beqz	s1,10568 <test+0x560>
   10558:	0006a803          	lw	a6,0(a3)
   1055c:	000daa83          	lw	s5,0(s11)
   10560:	0007a883          	lw	a7,0(a5)
   10564:	028a82e3          	beq	s5,s0,10d88 <test+0xd80>
   10568:	000ca983          	lw	s3,0(s9)
   1056c:	00098a63          	beqz	s3,10580 <test+0x578>
   10570:	0006a803          	lw	a6,0(a3)
   10574:	000da703          	lw	a4,0(s11)
   10578:	0007a883          	lw	a7,0(a5)
   1057c:	008706e3          	beq	a4,s0,10d88 <test+0xd80>
   10580:	000cab03          	lw	s6,0(s9)
   10584:	000b0a63          	beqz	s6,10598 <test+0x590>
   10588:	0006a803          	lw	a6,0(a3)
   1058c:	000daf03          	lw	t5,0(s11)
   10590:	0007a883          	lw	a7,0(a5)
   10594:	7e8f0a63          	beq	t5,s0,10d88 <test+0xd80>
   10598:	000ca283          	lw	t0,0(s9)
   1059c:	00028a63          	beqz	t0,105b0 <test+0x5a8>
   105a0:	0006a803          	lw	a6,0(a3)
   105a4:	000da383          	lw	t2,0(s11)
   105a8:	0007a883          	lw	a7,0(a5)
   105ac:	7c838e63          	beq	t2,s0,10d88 <test+0xd80>
   105b0:	000caf83          	lw	t6,0(s9)
   105b4:	000f8a63          	beqz	t6,105c8 <test+0x5c0>
   105b8:	0006a803          	lw	a6,0(a3)
   105bc:	000da603          	lw	a2,0(s11)
   105c0:	0007a883          	lw	a7,0(a5)
   105c4:	7c860263          	beq	a2,s0,10d88 <test+0xd80>
   105c8:	000ca883          	lw	a7,0(s9)
   105cc:	00088a63          	beqz	a7,105e0 <test+0x5d8>
   105d0:	0006a803          	lw	a6,0(a3)
   105d4:	000da303          	lw	t1,0(s11)
   105d8:	0007a883          	lw	a7,0(a5)
   105dc:	7a830663          	beq	t1,s0,10d88 <test+0xd80>
   105e0:	ff950b93          	addi	s7,a0,-7
   105e4:	f20b9ce3          	bnez	s7,1051c <test+0x514>
   105e8:	dead0d37          	lui	s10,0xdead0
   105ec:	001d0a13          	addi	s4,s10,1 # dead0001 <last_image+0xdeabd7d5>
   105f0:	00020e37          	lui	t3,0x20
   105f4:	014e2023          	sw	s4,0(t3) # 20000 <last_image+0xd7d4>
   105f8:	0000006f          	j	105f8 <test+0x5f0>
   105fc:	00078023          	sb	zero,0(a5)
   10600:	00170713          	addi	a4,a4,1
   10604:	d0b75ae3          	bge	a4,a1,10318 <test+0x310>
   10608:	00878793          	addi	a5,a5,8
   1060c:	c51ff06f          	j	1025c <test+0x254>
   10610:	02012683          	lw	a3,32(sp)
   10614:	018a2883          	lw	a7,24(s4)
   10618:	00d70933          	add	s2,a4,a3
   1061c:	01190cb3          	add	s9,s2,a7
   10620:	019b8f33          	add	t5,s7,s9
   10624:	000f4c03          	lbu	s8,0(t5)
   10628:	080c4513          	xori	a0,s8,128
   1062c:	cb9ff06f          	j	102e4 <test+0x2dc>
   10630:	01c12683          	lw	a3,28(sp)
   10634:	018a2883          	lw	a7,24(s4)
   10638:	00d70933          	add	s2,a4,a3
   1063c:	01190cb3          	add	s9,s2,a7
   10640:	019b8f33          	add	t5,s7,s9
   10644:	000f4c03          	lbu	s8,0(t5)
   10648:	080c4513          	xori	a0,s8,128
   1064c:	c89ff06f          	j	102d4 <test+0x2cc>
   10650:	00812683          	lw	a3,8(sp)
   10654:	018a2c03          	lw	s8,24(s4)
   10658:	00d708b3          	add	a7,a4,a3
   1065c:	01888933          	add	s2,a7,s8
   10660:	012b8cb3          	add	s9,s7,s2
   10664:	000ccf03          	lbu	t5,0(s9)
   10668:	080f4c13          	xori	s8,t5,128
   1066c:	c59ff06f          	j	102c4 <test+0x2bc>
   10670:	018a2c83          	lw	s9,24(s4)
   10674:	00970c33          	add	s8,a4,s1
   10678:	019c06b3          	add	a3,s8,s9
   1067c:	00db88b3          	add	a7,s7,a3
   10680:	0008c903          	lbu	s2,0(a7) # 40000 <last_image+0x2d7d4>
   10684:	08094c93          	xori	s9,s2,128
   10688:	c2dff06f          	j	102b4 <test+0x2ac>
   1068c:	01412683          	lw	a3,20(sp)
   10690:	018a2c03          	lw	s8,24(s4)
   10694:	00d708b3          	add	a7,a4,a3
   10698:	01888cb3          	add	s9,a7,s8
   1069c:	019b8c33          	add	s8,s7,s9
   106a0:	000c4683          	lbu	a3,0(s8)
   106a4:	0806c893          	xori	a7,a3,128
   106a8:	bfdff06f          	j	102a4 <test+0x29c>
   106ac:	01012683          	lw	a3,16(sp)
   106b0:	018a2883          	lw	a7,24(s4)
   106b4:	00d70c33          	add	s8,a4,a3
   106b8:	011c08b3          	add	a7,s8,a7
   106bc:	011b86b3          	add	a3,s7,a7
   106c0:	0006cc03          	lbu	s8,0(a3)
   106c4:	080c4893          	xori	a7,s8,128
   106c8:	bcdff06f          	j	10294 <test+0x28c>
   106cc:	00412683          	lw	a3,4(sp)
   106d0:	018a2883          	lw	a7,24(s4)
   106d4:	00d706b3          	add	a3,a4,a3
   106d8:	011686b3          	add	a3,a3,a7
   106dc:	00db88b3          	add	a7,s7,a3
   106e0:	0008c683          	lbu	a3,0(a7)
   106e4:	0806c893          	xori	a7,a3,128
   106e8:	b9dff06f          	j	10284 <test+0x27c>
   106ec:	00000713          	li	a4,0
   106f0:	c39ff06f          	j	10328 <test+0x320>
   106f4:	da8058e3          	blez	s0,104a4 <test+0x49c>
   106f8:	00161893          	slli	a7,a2,0x1
   106fc:	00c88333          	add	t1,a7,a2
   10700:	00261d93          	slli	s11,a2,0x2
   10704:	dac050e3          	blez	a2,104a4 <test+0x49c>
   10708:	00200737          	lui	a4,0x200
   1070c:	00361413          	slli	s0,a2,0x3
   10710:	00351913          	slli	s2,a0,0x3
   10714:	00ec0fb3          	add	t6,s8,a4
   10718:	00000393          	li	t2,0
   1071c:	00000293          	li	t0,0
   10720:	017600b3          	add	ra,a2,s7
   10724:	018a2503          	lw	a0,24(s4)
   10728:	000f8813          	mv	a6,t6
   1072c:	00a385b3          	add	a1,t2,a0
   10730:	00bb8533          	add	a0,s7,a1
   10734:	00b08f33          	add	t5,ra,a1
   10738:	40af09b3          	sub	s3,t5,a0
   1073c:	01b58ab3          	add	s5,a1,s11
   10740:	0019fb13          	andi	s6,s3,1
   10744:	015b85b3          	add	a1,s7,s5
   10748:	080b0663          	beqz	s6,107d4 <test+0x7cc>
   1074c:	00a604b3          	add	s1,a2,a0
   10750:	00a88833          	add	a6,a7,a0
   10754:	0004c703          	lbu	a4,0(s1)
   10758:	00084983          	lbu	s3,0(a6)
   1075c:	00a30b33          	add	s6,t1,a0
   10760:	00054a83          	lbu	s5,0(a0)
   10764:	000b4483          	lbu	s1,0(s6)
   10768:	00871813          	slli	a6,a4,0x8
   1076c:	01099713          	slli	a4,s3,0x10
   10770:	00e869b3          	or	s3,a6,a4
   10774:	0159eb33          	or	s6,s3,s5
   10778:	01849a93          	slli	s5,s1,0x18
   1077c:	015b64b3          	or	s1,s6,s5
   10780:	00f4c833          	xor	a6,s1,a5
   10784:	010fa023          	sw	a6,0(t6)
   10788:	00b60733          	add	a4,a2,a1
   1078c:	00b889b3          	add	s3,a7,a1
   10790:	00074b03          	lbu	s6,0(a4) # 200000 <last_image+0x1ed7d4>
   10794:	0009c483          	lbu	s1,0(s3)
   10798:	00b30833          	add	a6,t1,a1
   1079c:	0005ca83          	lbu	s5,0(a1)
   107a0:	00084803          	lbu	a6,0(a6)
   107a4:	01049993          	slli	s3,s1,0x10
   107a8:	008b1713          	slli	a4,s6,0x8
   107ac:	01376b33          	or	s6,a4,s3
   107b0:	015b64b3          	or	s1,s6,s5
   107b4:	01881a93          	slli	s5,a6,0x18
   107b8:	0154e733          	or	a4,s1,s5
   107bc:	008f8813          	addi	a6,t6,8
   107c0:	00f749b3          	xor	s3,a4,a5
   107c4:	ff382e23          	sw	s3,-4(a6)
   107c8:	00150513          	addi	a0,a0,1
   107cc:	00158593          	addi	a1,a1,1
   107d0:	11e50663          	beq	a0,t5,108dc <test+0x8d4>
   107d4:	00a60b33          	add	s6,a2,a0
   107d8:	00a884b3          	add	s1,a7,a0
   107dc:	000b4703          	lbu	a4,0(s6)
   107e0:	0004cb03          	lbu	s6,0(s1)
   107e4:	00a309b3          	add	s3,t1,a0
   107e8:	00054a83          	lbu	s5,0(a0)
   107ec:	0009c483          	lbu	s1,0(s3)
   107f0:	00871713          	slli	a4,a4,0x8
   107f4:	010b1b13          	slli	s6,s6,0x10
   107f8:	016769b3          	or	s3,a4,s6
   107fc:	0159eab3          	or	s5,s3,s5
   10800:	01849493          	slli	s1,s1,0x18
   10804:	009ae733          	or	a4,s5,s1
   10808:	00f74b33          	xor	s6,a4,a5
   1080c:	01682023          	sw	s6,0(a6)
   10810:	00b60ab3          	add	s5,a2,a1
   10814:	00b889b3          	add	s3,a7,a1
   10818:	000ac483          	lbu	s1,0(s5)
   1081c:	0009cb03          	lbu	s6,0(s3)
   10820:	00b30733          	add	a4,t1,a1
   10824:	0005ca83          	lbu	s5,0(a1)
   10828:	00074983          	lbu	s3,0(a4)
   1082c:	00849493          	slli	s1,s1,0x8
   10830:	010b1b13          	slli	s6,s6,0x10
   10834:	0164e733          	or	a4,s1,s6
   10838:	01576ab3          	or	s5,a4,s5
   1083c:	01899993          	slli	s3,s3,0x18
   10840:	013ae4b3          	or	s1,s5,s3
   10844:	00f4cb33          	xor	s6,s1,a5
   10848:	00150993          	addi	s3,a0,1
   1084c:	01682223          	sw	s6,4(a6)
   10850:	01360733          	add	a4,a2,s3
   10854:	01388ab3          	add	s5,a7,s3
   10858:	000acb03          	lbu	s6,0(s5)
   1085c:	00074483          	lbu	s1,0(a4)
   10860:	013309b3          	add	s3,t1,s3
   10864:	00154a83          	lbu	s5,1(a0)
   10868:	0009c983          	lbu	s3,0(s3)
   1086c:	00849713          	slli	a4,s1,0x8
   10870:	010b1493          	slli	s1,s6,0x10
   10874:	00976b33          	or	s6,a4,s1
   10878:	015b6ab3          	or	s5,s6,s5
   1087c:	01899993          	slli	s3,s3,0x18
   10880:	013ae733          	or	a4,s5,s3
   10884:	00158493          	addi	s1,a1,1
   10888:	00f74b33          	xor	s6,a4,a5
   1088c:	01682423          	sw	s6,8(a6)
   10890:	009609b3          	add	s3,a2,s1
   10894:	00988ab3          	add	s5,a7,s1
   10898:	0009c703          	lbu	a4,0(s3)
   1089c:	000acb03          	lbu	s6,0(s5)
   108a0:	009304b3          	add	s1,t1,s1
   108a4:	0015ca83          	lbu	s5,1(a1)
   108a8:	0004c983          	lbu	s3,0(s1)
   108ac:	00871713          	slli	a4,a4,0x8
   108b0:	010b1b13          	slli	s6,s6,0x10
   108b4:	016764b3          	or	s1,a4,s6
   108b8:	0154eab3          	or	s5,s1,s5
   108bc:	01899993          	slli	s3,s3,0x18
   108c0:	013ae733          	or	a4,s5,s3
   108c4:	01080813          	addi	a6,a6,16
   108c8:	00f74b33          	xor	s6,a4,a5
   108cc:	ff682e23          	sw	s6,-4(a6)
   108d0:	00250513          	addi	a0,a0,2
   108d4:	00258593          	addi	a1,a1,2
   108d8:	efe51ee3          	bne	a0,t5,107d4 <test+0x7cc>
   108dc:	008a2f03          	lw	t5,8(s4)
   108e0:	00828293          	addi	t0,t0,8
   108e4:	008383b3          	add	t2,t2,s0
   108e8:	012f8fb3          	add	t6,t6,s2
   108ec:	e3e2cce3          	blt	t0,t5,10724 <test+0x71c>
   108f0:	bb5ff06f          	j	104a4 <test+0x49c>
   108f4:	00261693          	slli	a3,a2,0x2
   108f8:	00d12223          	sw	a3,4(sp)
   108fc:	00c688b3          	add	a7,a3,a2
   10900:	00351313          	slli	t1,a0,0x3
   10904:	000c0813          	mv	a6,s8
   10908:	00000393          	li	t2,0
   1090c:	00012423          	sw	zero,8(sp)
   10910:	00100413          	li	s0,1
   10914:	00200093          	li	ra,2
   10918:	00300d93          	li	s11,3
   1091c:	00400913          	li	s2,4
   10920:	00500b13          	li	s6,5
   10924:	00600a93          	li	s5,6
   10928:	00700993          	li	s3,7
   1092c:	03812c23          	sw	s8,56(sp)
   10930:	03912e23          	sw	s9,60(sp)
   10934:	03c12823          	sw	t3,48(sp)
   10938:	03d12a23          	sw	t4,52(sp)
   1093c:	00078693          	mv	a3,a5
   10940:	00812c03          	lw	s8,8(sp)
   10944:	00412e03          	lw	t3,4(sp)
   10948:	01860cb3          	add	s9,a2,s8
   1094c:	00ce0eb3          	add	t4,t3,a2
   10950:	00ce87b3          	add	a5,t4,a2
   10954:	00cc8f33          	add	t5,s9,a2
   10958:	00c78733          	add	a4,a5,a2
   1095c:	00cf0fb3          	add	t6,t5,a2
   10960:	00e12623          	sw	a4,12(sp)
   10964:	00f12a23          	sw	a5,20(sp)
   10968:	01f12823          	sw	t6,16(sp)
   1096c:	00000713          	li	a4,0
   10970:	1cc05263          	blez	a2,10b34 <test+0xb2c>
   10974:	00060f93          	mv	t6,a2
   10978:	00c55463          	bge	a0,a2,10980 <test+0x978>
   1097c:	00050f93          	mv	t6,a0
   10980:	02c12283          	lw	t0,44(sp)
   10984:	00000713          	li	a4,0
   10988:	f3000593          	li	a1,-208
   1098c:	005807b3          	add	a5,a6,t0
   10990:	02c12223          	sw	a2,36(sp)
   10994:	02a12423          	sw	a0,40(sp)
   10998:	01d12c23          	sw	t4,24(sp)
   1099c:	01e12e23          	sw	t5,28(sp)
   109a0:	03912023          	sw	s9,32(sp)
   109a4:	008a2c83          	lw	s9,8(s4)
   109a8:	ffa78513          	addi	a0,a5,-6
   109ac:	fff78e13          	addi	t3,a5,-1
   109b0:	ff978c13          	addi	s8,a5,-7
   109b4:	ffb78e93          	addi	t4,a5,-5
   109b8:	ffc78f13          	addi	t5,a5,-4
   109bc:	ffd78293          	addi	t0,a5,-3
   109c0:	ffe78493          	addi	s1,a5,-2
   109c4:	00000613          	li	a2,0
   109c8:	0393d463          	bge	t2,s9,109f0 <test+0x9e8>
   109cc:	00812603          	lw	a2,8(sp)
   109d0:	018a2c83          	lw	s9,24(s4)
   109d4:	01960cb3          	add	s9,a2,s9
   109d8:	00058613          	mv	a2,a1
   109dc:	36ed5e63          	bge	s10,a4,10d58 <test+0xd50>
   109e0:	00cc8cb3          	add	s9,s9,a2
   109e4:	019b8633          	add	a2,s7,s9
   109e8:	00064c83          	lbu	s9,0(a2) # 8000 <_start-0x8000>
   109ec:	080cc613          	xori	a2,s9,128
   109f0:	00cc0023          	sb	a2,0(s8)
   109f4:	008a2c03          	lw	s8,8(s4)
   109f8:	2f844063          	blt	s0,s8,10cd8 <test+0xcd0>
   109fc:	00000c93          	li	s9,0
   10a00:	01950023          	sb	s9,0(a0)
   10a04:	008a2503          	lw	a0,8(s4)
   10a08:	00000c93          	li	s9,0
   10a0c:	02a0d463          	bge	ra,a0,10a34 <test+0xa2c>
   10a10:	018a2c83          	lw	s9,24(s4)
   10a14:	01c12c03          	lw	s8,28(sp)
   10a18:	019c0533          	add	a0,s8,s9
   10a1c:	00058c93          	mv	s9,a1
   10a20:	34ed5263          	bge	s10,a4,10d64 <test+0xd5c>
   10a24:	01950c33          	add	s8,a0,s9
   10a28:	018b8533          	add	a0,s7,s8
   10a2c:	00054603          	lbu	a2,0(a0)
   10a30:	08064c93          	xori	s9,a2,128
   10a34:	019e8023          	sb	s9,0(t4)
   10a38:	008a2e83          	lw	t4,8(s4)
   10a3c:	2dddc263          	blt	s11,t4,10d00 <test+0xcf8>
   10a40:	00000c13          	li	s8,0
   10a44:	018f0023          	sb	s8,0(t5)
   10a48:	008a2f03          	lw	t5,8(s4)
   10a4c:	00000513          	li	a0,0
   10a50:	03e95463          	bge	s2,t5,10a78 <test+0xa70>
   10a54:	018a2e83          	lw	t4,24(s4)
   10a58:	00412c03          	lw	s8,4(sp)
   10a5c:	00058c93          	mv	s9,a1
   10a60:	01dc0533          	add	a0,s8,t4
   10a64:	2ced5863          	bge	s10,a4,10d34 <test+0xd2c>
   10a68:	01950f33          	add	t5,a0,s9
   10a6c:	01eb8eb3          	add	t4,s7,t5
   10a70:	000ecc03          	lbu	s8,0(t4)
   10a74:	080c4513          	xori	a0,s8,128
   10a78:	00a28023          	sb	a0,0(t0)
   10a7c:	008a2283          	lw	t0,8(s4)
   10a80:	00000613          	li	a2,0
   10a84:	025b5463          	bge	s6,t0,10aac <test+0xaa4>
   10a88:	018a2c83          	lw	s9,24(s4)
   10a8c:	01812603          	lw	a2,24(sp)
   10a90:	00058c13          	mv	s8,a1
   10a94:	01960f33          	add	t5,a2,s9
   10a98:	2aed5463          	bge	s10,a4,10d40 <test+0xd38>
   10a9c:	018f0533          	add	a0,t5,s8
   10aa0:	00ab82b3          	add	t0,s7,a0
   10aa4:	0002cc83          	lbu	s9,0(t0)
   10aa8:	080cc613          	xori	a2,s9,128
   10aac:	00c48023          	sb	a2,0(s1)
   10ab0:	008a2483          	lw	s1,8(s4)
   10ab4:	00000f13          	li	t5,0
   10ab8:	029ad463          	bge	s5,s1,10ae0 <test+0xad8>
   10abc:	018a2f03          	lw	t5,24(s4)
   10ac0:	01412e83          	lw	t4,20(sp)
   10ac4:	00058293          	mv	t0,a1
   10ac8:	01ee8c33          	add	s8,t4,t5
   10acc:	24ed5e63          	bge	s10,a4,10d28 <test+0xd20>
   10ad0:	005c0cb3          	add	s9,s8,t0
   10ad4:	019b8633          	add	a2,s7,s9
   10ad8:	00064483          	lbu	s1,0(a2)
   10adc:	0804cf13          	xori	t5,s1,128
   10ae0:	01ee0023          	sb	t5,0(t3)
   10ae4:	008a2e03          	lw	t3,8(s4)
   10ae8:	00000e93          	li	t4,0
   10aec:	03c9d463          	bge	s3,t3,10b14 <test+0xb0c>
   10af0:	018a2e83          	lw	t4,24(s4)
   10af4:	00c12c03          	lw	s8,12(sp)
   10af8:	00058c93          	mv	s9,a1
   10afc:	01dc0533          	add	a0,s8,t4
   10b00:	26ed5863          	bge	s10,a4,10d70 <test+0xd68>
   10b04:	01950633          	add	a2,a0,s9
   10b08:	00cb84b3          	add	s1,s7,a2
   10b0c:	0004cf03          	lbu	t5,0(s1)
   10b10:	080f4e93          	xori	t4,t5,128
   10b14:	01d78023          	sb	t4,0(a5)
   10b18:	00170713          	addi	a4,a4,1
   10b1c:	00878793          	addi	a5,a5,8
   10b20:	00958593          	addi	a1,a1,9
   10b24:	e9f740e3          	blt	a4,t6,109a4 <test+0x99c>
   10b28:	02812503          	lw	a0,40(sp)
   10b2c:	02412603          	lw	a2,36(sp)
   10b30:	12a75463          	bge	a4,a0,10c58 <test+0xc50>
   10b34:	03012f83          	lw	t6,48(sp)
   10b38:	03412283          	lw	t0,52(sp)
   10b3c:	00200f37          	lui	t5,0x200
   10b40:	00ef8e33          	add	t3,t6,a4
   10b44:	003e1c13          	slli	s8,t3,0x3
   10b48:	01028cb3          	add	s9,t0,a6
   10b4c:	019c04b3          	add	s1,s8,s9
   10b50:	01e487b3          	add	a5,s1,t5
   10b54:	00100e93          	li	t4,1
   10b58:	00a75463          	bge	a4,a0,10b60 <test+0xb58>
   10b5c:	40e50eb3          	sub	t4,a0,a4
   10b60:	003e9713          	slli	a4,t4,0x3
   10b64:	009705b3          	add	a1,a4,s1
   10b68:	00200fb7          	lui	t6,0x200
   10b6c:	01f58e33          	add	t3,a1,t6
   10b70:	40fe0c33          	sub	s8,t3,a5
   10b74:	ff8c0293          	addi	t0,s8,-8
   10b78:	0032dc93          	srli	s9,t0,0x3
   10b7c:	001c8493          	addi	s1,s9,1
   10b80:	0074ff13          	andi	t5,s1,7
   10b84:	080f0663          	beqz	t5,10c10 <test+0xc08>
   10b88:	00100e93          	li	t4,1
   10b8c:	07df0a63          	beq	t5,t4,10c00 <test+0xbf8>
   10b90:	00200713          	li	a4,2
   10b94:	06ef0063          	beq	t5,a4,10bf4 <test+0xbec>
   10b98:	00300593          	li	a1,3
   10b9c:	04bf0663          	beq	t5,a1,10be8 <test+0xbe0>
   10ba0:	00400f93          	li	t6,4
   10ba4:	03ff0c63          	beq	t5,t6,10bdc <test+0xbd4>
   10ba8:	00500c13          	li	s8,5
   10bac:	038f0263          	beq	t5,s8,10bd0 <test+0xbc8>
   10bb0:	00600293          	li	t0,6
   10bb4:	005f0863          	beq	t5,t0,10bc4 <test+0xbbc>
   10bb8:	0007a023          	sw	zero,0(a5)
   10bbc:	0007a223          	sw	zero,4(a5)
   10bc0:	00878793          	addi	a5,a5,8
   10bc4:	0007a023          	sw	zero,0(a5)
   10bc8:	0007a223          	sw	zero,4(a5)
   10bcc:	00878793          	addi	a5,a5,8
   10bd0:	0007a023          	sw	zero,0(a5)
   10bd4:	0007a223          	sw	zero,4(a5)
   10bd8:	00878793          	addi	a5,a5,8
   10bdc:	0007a023          	sw	zero,0(a5)
   10be0:	0007a223          	sw	zero,4(a5)
   10be4:	00878793          	addi	a5,a5,8
   10be8:	0007a023          	sw	zero,0(a5)
   10bec:	0007a223          	sw	zero,4(a5)
   10bf0:	00878793          	addi	a5,a5,8
   10bf4:	0007a023          	sw	zero,0(a5)
   10bf8:	0007a223          	sw	zero,4(a5)
   10bfc:	00878793          	addi	a5,a5,8
   10c00:	0007a023          	sw	zero,0(a5)
   10c04:	0007a223          	sw	zero,4(a5)
   10c08:	00878793          	addi	a5,a5,8
   10c0c:	04fe0663          	beq	t3,a5,10c58 <test+0xc50>
   10c10:	0007a023          	sw	zero,0(a5)
   10c14:	0007a223          	sw	zero,4(a5)
   10c18:	0007a423          	sw	zero,8(a5)
   10c1c:	0007a623          	sw	zero,12(a5)
   10c20:	0007a823          	sw	zero,16(a5)
   10c24:	0007aa23          	sw	zero,20(a5)
   10c28:	0007ac23          	sw	zero,24(a5)
   10c2c:	0007ae23          	sw	zero,28(a5)
   10c30:	0207a023          	sw	zero,32(a5)
   10c34:	0207a223          	sw	zero,36(a5)
   10c38:	0207a423          	sw	zero,40(a5)
   10c3c:	0207a623          	sw	zero,44(a5)
   10c40:	0207a823          	sw	zero,48(a5)
   10c44:	0207aa23          	sw	zero,52(a5)
   10c48:	0207ac23          	sw	zero,56(a5)
   10c4c:	0207ae23          	sw	zero,60(a5)
   10c50:	04078793          	addi	a5,a5,64
   10c54:	fafe1ee3          	bne	t3,a5,10c10 <test+0xc08>
   10c58:	01012c83          	lw	s9,16(sp)
   10c5c:	00c12f03          	lw	t5,12(sp)
   10c60:	008a2e03          	lw	t3,8(s4)
   10c64:	011c84b3          	add	s1,s9,a7
   10c68:	011f0eb3          	add	t4,t5,a7
   10c6c:	00838393          	addi	t2,t2,8
   10c70:	00912423          	sw	s1,8(sp)
   10c74:	01d12223          	sw	t4,4(sp)
   10c78:	00898993          	addi	s3,s3,8
   10c7c:	008a8a93          	addi	s5,s5,8
   10c80:	008b0b13          	addi	s6,s6,8
   10c84:	00890913          	addi	s2,s2,8 # 200008 <last_image+0x1ed7dc>
   10c88:	008d8d93          	addi	s11,s11,8
   10c8c:	00808093          	addi	ra,ra,8
   10c90:	00840413          	addi	s0,s0,8
   10c94:	00680833          	add	a6,a6,t1
   10c98:	cbc3c4e3          	blt	t2,t3,10940 <test+0x938>
   10c9c:	03812083          	lw	ra,56(sp)
   10ca0:	03c12303          	lw	t1,60(sp)
   10ca4:	03012383          	lw	t2,48(sp)
   10ca8:	03412403          	lw	s0,52(sp)
   10cac:	00040837          	lui	a6,0x40
   10cb0:	00068793          	mv	a5,a3
   10cb4:	000086b7          	lui	a3,0x8
   10cb8:	02ca0a13          	addi	s4,s4,44
   10cbc:	00d38e33          	add	t3,t2,a3
   10cc0:	00130c93          	addi	s9,t1,1
   10cc4:	01008c33          	add	s8,ra,a6
   10cc8:	41040eb3          	sub	t4,s0,a6
   10ccc:	00100693          	li	a3,1
   10cd0:	008a2b03          	lw	s6,8(s4)
   10cd4:	bf8ff06f          	j	100cc <test+0xc4>
   10cd8:	02012603          	lw	a2,32(sp)
   10cdc:	018a2c03          	lw	s8,24(s4)
   10ce0:	01860cb3          	add	s9,a2,s8
   10ce4:	00058613          	mv	a2,a1
   10ce8:	06ed5263          	bge	s10,a4,10d4c <test+0xd44>
   10cec:	00cc8cb3          	add	s9,s9,a2
   10cf0:	019b8c33          	add	s8,s7,s9
   10cf4:	000c4603          	lbu	a2,0(s8)
   10cf8:	08064c93          	xori	s9,a2,128
   10cfc:	d05ff06f          	j	10a00 <test+0x9f8>
   10d00:	018a2503          	lw	a0,24(s4)
   10d04:	01012603          	lw	a2,16(sp)
   10d08:	00058c13          	mv	s8,a1
   10d0c:	00a60cb3          	add	s9,a2,a0
   10d10:	06ed5663          	bge	s10,a4,10d7c <test+0xd74>
   10d14:	018c8533          	add	a0,s9,s8
   10d18:	00ab8633          	add	a2,s7,a0
   10d1c:	00064c83          	lbu	s9,0(a2)
   10d20:	080ccc13          	xori	s8,s9,128
   10d24:	d21ff06f          	j	10a44 <test+0xa3c>
   10d28:	40375513          	srai	a0,a4,0x3
   10d2c:	00e502b3          	add	t0,a0,a4
   10d30:	da1ff06f          	j	10ad0 <test+0xac8>
   10d34:	40375613          	srai	a2,a4,0x3
   10d38:	00e60cb3          	add	s9,a2,a4
   10d3c:	d2dff06f          	j	10a68 <test+0xa60>
   10d40:	40375e93          	srai	t4,a4,0x3
   10d44:	00ee8c33          	add	s8,t4,a4
   10d48:	d55ff06f          	j	10a9c <test+0xa94>
   10d4c:	40375c13          	srai	s8,a4,0x3
   10d50:	00ec0633          	add	a2,s8,a4
   10d54:	f99ff06f          	j	10cec <test+0xce4>
   10d58:	40375613          	srai	a2,a4,0x3
   10d5c:	00e60633          	add	a2,a2,a4
   10d60:	c81ff06f          	j	109e0 <test+0x9d8>
   10d64:	40375613          	srai	a2,a4,0x3
   10d68:	00e60cb3          	add	s9,a2,a4
   10d6c:	cb9ff06f          	j	10a24 <test+0xa1c>
   10d70:	40375293          	srai	t0,a4,0x3
   10d74:	00e28cb3          	add	s9,t0,a4
   10d78:	d8dff06f          	j	10b04 <test+0xafc>
   10d7c:	40375e93          	srai	t4,a4,0x3
   10d80:	00ee8c33          	add	s8,t4,a4
   10d84:	f91ff06f          	j	10d14 <test+0xd0c>
   10d88:	00020eb7          	lui	t4,0x20
   10d8c:	014ea903          	lw	s2,20(t4) # 20014 <last_image+0xd7e8>
   10d90:	00002c37          	lui	s8,0x2
   10d94:	70fc0c93          	addi	s9,s8,1807 # 270f <_start-0xd8f1>
   10d98:	fff90693          	addi	a3,s2,-1
   10d9c:	04dceae3          	bltu	s9,a3,115f0 <test+0x15e8>
   10da0:	434e5db7          	lui	s11,0x434e5
   10da4:	e00d8793          	addi	a5,s11,-512 # 434e4e00 <last_image+0x434d25d4>
   10da8:	00060437          	lui	s0,0x60
   10dac:	000040b7          	lui	ra,0x4
   10db0:	00fea023          	sw	a5,0(t4)
   10db4:	01000ab7          	lui	s5,0x1000
   10db8:	006004b7          	lui	s1,0x600
   10dbc:	00000a13          	li	s4,0
   10dc0:	fff08c13          	addi	s8,ra,-1 # 3fff <_start-0xc001>
   10dc4:	00140b93          	addi	s7,s0,1 # 60001 <last_image+0x4d7d5>
   10dc8:	00001837          	lui	a6,0x1
   10dcc:	82080513          	addi	a0,a6,-2016 # 820 <_start-0xf7e0>
   10dd0:	000c05b7          	lui	a1,0xc0
   10dd4:	00aa8633          	add	a2,s5,a0
   10dd8:	08c58593          	addi	a1,a1,140 # c008c <last_image+0xad860>
   10ddc:	02200513          	li	a0,34
   10de0:	46200813          	li	a6,1122
   10de4:	00000993          	li	s3,0
   10de8:	fe060393          	addi	t2,a2,-32
   10dec:	00058f93          	mv	t6,a1
   10df0:	06098a63          	beqz	s3,10e64 <test+0xe5c>
   10df4:	c003c703          	lbu	a4,-1024(t2)
   10df8:	0003cb03          	lbu	s6,0(t2)
   10dfc:	8003cf03          	lbu	t5,-2048(t2)
   10e00:	00871293          	slli	t0,a4,0x8
   10e04:	010b1393          	slli	t2,s6,0x10
   10e08:	0072efb3          	or	t6,t0,t2
   10e0c:	01efe8b3          	or	a7,t6,t5
   10e10:	0115a023          	sw	a7,0(a1)
   10e14:	be164303          	lbu	t1,-1055(a2)
   10e18:	fe164d03          	lbu	s10,-31(a2)
   10e1c:	fe160e13          	addi	t3,a2,-31
   10e20:	800e4e83          	lbu	t4,-2048(t3)
   10e24:	00831c93          	slli	s9,t1,0x8
   10e28:	010d1693          	slli	a3,s10,0x10
   10e2c:	00dcedb3          	or	s11,s9,a3
   10e30:	01dde7b3          	or	a5,s11,t4
   10e34:	00f5a223          	sw	a5,4(a1)
   10e38:	be264403          	lbu	s0,-1054(a2)
   10e3c:	fe264083          	lbu	ra,-30(a2)
   10e40:	801e4983          	lbu	s3,-2047(t3)
   10e44:	00841713          	slli	a4,s0,0x8
   10e48:	01009b13          	slli	s6,ra,0x10
   10e4c:	01676f33          	or	t5,a4,s6
   10e50:	013f62b3          	or	t0,t5,s3
   10e54:	0055a423          	sw	t0,8(a1)
   10e58:	fe360393          	addi	t2,a2,-29
   10e5c:	00c58f93          	addi	t6,a1,12
   10e60:	08c38863          	beq	t2,a2,10ef0 <test+0xee8>
   10e64:	c003cd03          	lbu	s10,-1024(t2)
   10e68:	0003c883          	lbu	a7,0(t2)
   10e6c:	8003c303          	lbu	t1,-2048(t2)
   10e70:	008d1e13          	slli	t3,s10,0x8
   10e74:	01089e93          	slli	t4,a7,0x10
   10e78:	01de6cb3          	or	s9,t3,t4
   10e7c:	006ce6b3          	or	a3,s9,t1
   10e80:	00dfa023          	sw	a3,0(t6) # 200000 <last_image+0x1ed7d4>
   10e84:	c013cd83          	lbu	s11,-1023(t2)
   10e88:	0013c783          	lbu	a5,1(t2)
   10e8c:	8013c403          	lbu	s0,-2047(t2)
   10e90:	008d9093          	slli	ra,s11,0x8
   10e94:	01079993          	slli	s3,a5,0x10
   10e98:	0130e733          	or	a4,ra,s3
   10e9c:	00876b33          	or	s6,a4,s0
   10ea0:	016fa223          	sw	s6,4(t6)
   10ea4:	c023cf03          	lbu	t5,-1022(t2)
   10ea8:	0023c283          	lbu	t0,2(t2)
   10eac:	8023cd03          	lbu	s10,-2046(t2)
   10eb0:	008f1313          	slli	t1,t5,0x8
   10eb4:	01029893          	slli	a7,t0,0x10
   10eb8:	01136e33          	or	t3,t1,a7
   10ebc:	01ae6eb3          	or	t4,t3,s10
   10ec0:	01dfa423          	sw	t4,8(t6)
   10ec4:	c033cc83          	lbu	s9,-1021(t2)
   10ec8:	0033c683          	lbu	a3,3(t2)
   10ecc:	8033cd83          	lbu	s11,-2045(t2)
   10ed0:	008c9793          	slli	a5,s9,0x8
   10ed4:	01069413          	slli	s0,a3,0x10
   10ed8:	0087e0b3          	or	ra,a5,s0
   10edc:	01b0e9b3          	or	s3,ra,s11
   10ee0:	013fa623          	sw	s3,12(t6)
   10ee4:	00438393          	addi	t2,t2,4
   10ee8:	010f8f93          	addi	t6,t6,16
   10eec:	f6c39ce3          	bne	t2,a2,10e64 <test+0xe5c>
   10ef0:	02250513          	addi	a0,a0,34
   10ef4:	08858593          	addi	a1,a1,136
   10ef8:	02038613          	addi	a2,t2,32
   10efc:	ef0514e3          	bne	a0,a6,10de4 <test+0xddc>
   10f00:	000123b7          	lui	t2,0x12
   10f04:	1a838f93          	addi	t6,t2,424 # 121a8 <layers>
   10f08:	00040837          	lui	a6,0x40
   10f0c:	05f12023          	sw	t6,64(sp)
   10f10:	00090713          	mv	a4,s2
   10f14:	04012a23          	sw	zero,84(sp)
   10f18:	00048913          	mv	s2,s1
   10f1c:	000509b7          	lui	s3,0x50
   10f20:	09012023          	sw	a6,128(sp)
   10f24:	000a0f93          	mv	t6,s4
   10f28:	000a8f13          	mv	t5,s5
   10f2c:	000b8493          	mv	s1,s7
   10f30:	00020ab7          	lui	s5,0x20
   10f34:	01faa223          	sw	t6,4(s5) # 20004 <last_image+0xd7d8>
   10f38:	05412a03          	lw	s4,84(sp)
   10f3c:	00020bb7          	lui	s7,0x20
   10f40:	00600b13          	li	s6,6
   10f44:	014ba423          	sw	s4,8(s7) # 20008 <last_image+0xd7dc>
   10f48:	636a08e3          	beq	s4,s6,11d78 <test+0x1d70>
   10f4c:	04012c83          	lw	s9,64(sp)
   10f50:	000cae83          	lw	t4,0(s9)
   10f54:	010ca683          	lw	a3,16(s9)
   10f58:	00ccad83          	lw	s11,12(s9)
   10f5c:	004ca083          	lw	ra,4(s9)
   10f60:	02decbb3          	div	s7,t4,a3
   10f64:	008ca403          	lw	s0,8(s9)
   10f68:	06812423          	sw	s0,104(sp)
   10f6c:	03bd83b3          	mul	t2,s11,s11
   10f70:	021387b3          	mul	a5,t2,ra
   10f74:	037b8a33          	mul	s4,s7,s7
   10f78:	01f78293          	addi	t0,a5,31
   10f7c:	fe02fd13          	andi	s10,t0,-32
   10f80:	540a0063          	beqz	s4,114c0 <test+0x14b8>
   10f84:	000e8893          	mv	a7,t4
   10f88:	021e8eb3          	mul	t4,t4,ra
   10f8c:	06812583          	lw	a1,104(sp)
   10f90:	05412e03          	lw	t3,84(sp)
   10f94:	00014537          	lui	a0,0x14
   10f98:	fff58813          	addi	a6,a1,-1
   10f9c:	00385b13          	srli	s6,a6,0x3
   10fa0:	00150313          	addi	t1,a0,1 # 14001 <last_image+0x17d5>
   10fa4:	006b0533          	add	a0,s6,t1
   10fa8:	00be1613          	slli	a2,t3,0xb
   10fac:	000b07b7          	lui	a5,0xb0
   10fb0:	00659a93          	slli	s5,a1,0x6
   10fb4:	4052dd93          	srai	s11,t0,0x5
   10fb8:	006d1693          	slli	a3,s10,0x6
   10fbc:	00f602b3          	add	t0,a2,a5
   10fc0:	012e1593          	slli	a1,t3,0x12
   10fc4:	00351613          	slli	a2,a0,0x3
   10fc8:	00080337          	lui	t1,0x80
   10fcc:	003d1d13          	slli	s10,s10,0x3
   10fd0:	00200e37          	lui	t3,0x200
   10fd4:	07012a23          	sw	a6,116(sp)
   10fd8:	80001cb7          	lui	s9,0x80001
   10fdc:	3c8c0837          	lui	a6,0x3c8c0
   10fe0:	00080b37          	lui	s6,0x80
   10fe4:	000fd3b7          	lui	t2,0xfd
   10fe8:	01c585b3          	add	a1,a1,t3
   10fec:	fffa8513          	addi	a0,s5,-1
   10ff0:	a00c8c93          	addi	s9,s9,-1536 # 80000a00 <last_image+0x7ffee1d4>
   10ff4:	00480813          	addi	a6,a6,4 # 3c8c0004 <last_image+0x3c8ad7d8>
   10ff8:	008b0b13          	addi	s6,s6,8 # 80008 <last_image+0x6d7dc>
   10ffc:	08d12e23          	sw	a3,156(sp)
   11000:	0a512023          	sw	t0,160(sp)
   11004:	05a12e23          	sw	s10,92(sp)
   11008:	06c12023          	sw	a2,96(sp)
   1100c:	fffb8d13          	addi	s10,s7,-1
   11010:	05f30613          	addi	a2,t1,95 # 8005f <last_image+0x6d833>
   11014:	004006b7          	lui	a3,0x400
   11018:	00010337          	lui	t1,0x10
   1101c:	04000293          	li	t0,64
   11020:	fff08793          	addi	a5,ra,-1
   11024:	05d38393          	addi	t2,t2,93 # fd05d <last_image+0xea831>
   11028:	07012223          	sw	a6,100(sp)
   1102c:	03a12623          	sw	s10,44(sp)
   11030:	0ae12823          	sw	a4,176(sp)
   11034:	fff30d13          	addi	s10,t1,-1 # ffff <_start-0x1>
   11038:	09312423          	sw	s3,136(sp)
   1103c:	000b8313          	mv	t1,s7
   11040:	0b512223          	sw	s5,164(sp)
   11044:	0b312a23          	sw	s3,180(sp)
   11048:	0b412423          	sw	s4,168(sp)
   1104c:	00048993          	mv	s3,s1
   11050:	000c8a13          	mv	s4,s9
   11054:	000b0493          	mv	s1,s6
   11058:	000d8b93          	mv	s7,s11
   1105c:	06a12823          	sw	a0,112(sp)
   11060:	06d12623          	sw	a3,108(sp)
   11064:	00000e13          	li	t3,0
   11068:	02f12423          	sw	a5,40(sp)
   1106c:	00712423          	sw	t2,8(sp)
   11070:	0bf12623          	sw	t6,172(sp)
   11074:	00058813          	mv	a6,a1
   11078:	00028713          	mv	a4,t0
   1107c:	0b212c23          	sw	s2,184(sp)
   11080:	0be12e23          	sw	t5,188(sp)
   11084:	00088c93          	mv	s9,a7
   11088:	00060a93          	mv	s5,a2
   1108c:	00008b13          	mv	s6,ra
   11090:	000e8d93          	mv	s11,t4
   11094:	05412903          	lw	s2,84(sp)
   11098:	7c090663          	beqz	s2,11864 <test+0x185c>
   1109c:	00600f93          	li	t6,6
   110a0:	09f90ee3          	beq	s2,t6,1193c <test+0x1934>
   110a4:	0330000f          	fence	rw,rw
   110a8:	06812903          	lw	s2,104(sp)
   110ac:	3d205663          	blez	s2,11478 <test+0x1470>
   110b0:	04000f13          	li	t5,64
   110b4:	026f4eb3          	div	t4,t5,t1
   110b8:	08812603          	lw	a2,136(sp)
   110bc:	0a012f83          	lw	t6,160(sp)
   110c0:	000a00b7          	lui	ra,0xa0
   110c4:	401603b3          	sub	t2,a2,ra
   110c8:	08e12c23          	sw	a4,152(sp)
   110cc:	000a8713          	mv	a4,s5
   110d0:	02112c23          	sw	ra,56(sp)
   110d4:	03f12a23          	sw	t6,52(sp)
   110d8:	06712c23          	sw	t2,120(sp)
   110dc:	000c8a93          	mv	s5,s9
   110e0:	03012e23          	sw	a6,60(sp)
   110e4:	00048c93          	mv	s9,s1
   110e8:	00f00913          	li	s2,15
   110ec:	800017b7          	lui	a5,0x80001
   110f0:	00001f37          	lui	t5,0x1
   110f4:	00800f93          	li	t6,8
   110f8:	0ff00413          	li	s0,255
   110fc:	00700293          	li	t0,7
   11100:	00100393          	li	t2,1
   11104:	10000093          	li	ra,256
   11108:	08612623          	sw	t1,140(sp)
   1110c:	09c12823          	sw	t3,144(sp)
   11110:	09012a23          	sw	a6,148(sp)
   11114:	00070493          	mv	s1,a4
   11118:	026e48b3          	div	a7,t3,t1
   1111c:	fffe8593          	addi	a1,t4,-1
   11120:	02b12223          	sw	a1,36(sp)
   11124:	09112223          	sw	a7,132(sp)
   11128:	04012e03          	lw	t3,64(sp)
   1112c:	05412503          	lw	a0,84(sp)
   11130:	00600313          	li	t1,6
   11134:	024e2803          	lw	a6,36(t3) # 200024 <last_image+0x1ed7f8>
   11138:	ffe80693          	addi	a3,a6,-2
   1113c:	02d12823          	sw	a3,48(sp)
   11140:	6c650663          	beq	a0,t1,1180c <test+0x1804>
   11144:	07812703          	lw	a4,120(sp)
   11148:	03812e03          	lw	t3,56(sp)
   1114c:	01c70833          	add	a6,a4,t3
   11150:	05012823          	sw	a6,80(sp)
   11154:	68051a63          	bnez	a0,117e8 <test+0x17e0>
   11158:	07412303          	lw	t1,116(sp)
   1115c:	07012683          	lw	a3,112(sp)
   11160:	06812503          	lw	a0,104(sp)
   11164:	04612623          	sw	t1,76(sp)
   11168:	04d12423          	sw	a3,72(sp)
   1116c:	04a12223          	sw	a0,68(sp)
   11170:	00012223          	sw	zero,4(sp)
   11174:	04012e03          	lw	t3,64(sp)
   11178:	06412803          	lw	a6,100(sp)
   1117c:	010e2703          	lw	a4,16(t3)
   11180:	014e2683          	lw	a3,20(t3)
   11184:	010a2023          	sw	a6,0(s4)
   11188:	11705c63          	blez	s7,112a0 <test+0x1298>
   1118c:	00412303          	lw	t1,4(sp)
   11190:	46031863          	bnez	t1,11600 <test+0x15f8>
   11194:	01b12223          	sw	s11,4(sp)
   11198:	06c12583          	lw	a1,108(sp)
   1119c:	03c12603          	lw	a2,60(sp)
   111a0:	00812d83          	lw	s11,8(sp)
   111a4:	00001537          	lui	a0,0x1
   111a8:	000fce37          	lui	t3,0xfc
   111ac:	000fd337          	lui	t1,0xfd
   111b0:	3c8c08b7          	lui	a7,0x3c8c0
   111b4:	00000693          	li	a3,0
   111b8:	01f00713          	li	a4,31
   111bc:	00300e93          	li	t4,3
   111c0:	80050813          	addi	a6,a0,-2048 # 800 <_start-0xf800>
   111c4:	09fe0e13          	addi	t3,t3,159 # fc09f <last_image+0xe9873>
   111c8:	09d30313          	addi	t1,t1,157 # fd09d <last_image+0xea871>
   111cc:	20488893          	addi	a7,a7,516 # 3c8c0204 <last_image+0x3c8ad9d8>
   111d0:	03e7aa23          	sw	t5,52(a5) # 80001034 <last_image+0x7ffee808>
   111d4:	0207ac23          	sw	zero,56(a5)
   111d8:	0387ae23          	sw	s8,60(a5)
   111dc:	0407ae23          	sw	zero,92(a5)
   111e0:	04e7a223          	sw	a4,68(a5)
   111e4:	05f7a023          	sw	t6,64(a5)
   111e8:	0487a423          	sw	s0,72(a5)
   111ec:	0607a023          	sw	zero,96(a5)
   111f0:	0057aa23          	sw	t0,20(a5)
   111f4:	0277a023          	sw	t2,32(a5)
   111f8:	0287a823          	sw	s0,48(a5)
   111fc:	0607a223          	sw	zero,100(a5)
   11200:	0197a823          	sw	s9,16(a5)
   11204:	0617a423          	sw	ra,104(a5)
   11208:	0497a623          	sw	s1,76(a5)
   1120c:	0277a023          	sw	t2,32(a5)
   11210:	0087aa23          	sw	s0,20(a5)
   11214:	0287a823          	sw	s0,48(a5)
   11218:	0607a223          	sw	zero,100(a5)
   1121c:	00c7a823          	sw	a2,16(a5)
   11220:	05b7a623          	sw	s11,76(a5)
   11224:	013a2023          	sw	s3,0(s4)
   11228:	03e7aa23          	sw	t5,52(a5)
   1122c:	03d7ac23          	sw	t4,56(a5)
   11230:	0387ae23          	sw	s8,60(a5)
   11234:	0407ae23          	sw	zero,92(a5)
   11238:	0417a023          	sw	ra,64(a5)
   1123c:	0527a223          	sw	s2,68(a5)
   11240:	05a7a423          	sw	s10,72(a5)
   11244:	0607a023          	sw	zero,96(a5)
   11248:	00e7aa23          	sw	a4,20(a5)
   1124c:	0277a023          	sw	t2,32(a5)
   11250:	02e7a823          	sw	a4,48(a5)
   11254:	01800513          	li	a0,24
   11258:	0607a223          	sw	zero,100(a5)
   1125c:	00a7a823          	sw	a0,16(a5)
   11260:	0707a423          	sw	a6,104(a5)
   11264:	05c7a623          	sw	t3,76(a5)
   11268:	0277a023          	sw	t2,32(a5)
   1126c:	7ff00513          	li	a0,2047
   11270:	00a7aa23          	sw	a0,20(a5)
   11274:	02a7a823          	sw	a0,48(a5)
   11278:	0607a223          	sw	zero,100(a5)
   1127c:	00b7a823          	sw	a1,16(a5)
   11280:	0467a623          	sw	t1,76(a5)
   11284:	013a2023          	sw	s3,0(s4)
   11288:	011a2023          	sw	a7,0(s4)
   1128c:	00168693          	addi	a3,a3,1 # 400001 <last_image+0x3ed7d5>
   11290:	010585b3          	add	a1,a1,a6
   11294:	10060613          	addi	a2,a2,256
   11298:	f2db9ce3          	bne	s7,a3,111d0 <test+0x11c8>
   1129c:	00412d83          	lw	s11,4(sp)
   112a0:	03e7aa23          	sw	t5,52(a5)
   112a4:	0207ac23          	sw	zero,56(a5)
   112a8:	0387ae23          	sw	s8,60(a5)
   112ac:	0407ae23          	sw	zero,92(a5)
   112b0:	00500e93          	li	t4,5
   112b4:	05d7a223          	sw	t4,68(a5)
   112b8:	05f7a023          	sw	t6,64(a5)
   112bc:	0487a423          	sw	s0,72(a5)
   112c0:	0607a023          	sw	zero,96(a5)
   112c4:	0057aa23          	sw	t0,20(a5)
   112c8:	0277a023          	sw	t2,32(a5)
   112cc:	0287a823          	sw	s0,48(a5)
   112d0:	0607a223          	sw	zero,100(a5)
   112d4:	0197a823          	sw	s9,16(a5)
   112d8:	00080737          	lui	a4,0x80
   112dc:	03000813          	li	a6,48
   112e0:	0707a423          	sw	a6,104(a5)
   112e4:	07f70e13          	addi	t3,a4,127 # 8007f <last_image+0x6d853>
   112e8:	05c7a623          	sw	t3,76(a5)
   112ec:	0277a023          	sw	t2,32(a5)
   112f0:	02f00313          	li	t1,47
   112f4:	0067aa23          	sw	t1,20(a5)
   112f8:	0267a823          	sw	t1,48(a5)
   112fc:	0607a223          	sw	zero,100(a5)
   11300:	03412883          	lw	a7,52(sp)
   11304:	000fd6b7          	lui	a3,0xfd
   11308:	07d68593          	addi	a1,a3,125 # fd07d <last_image+0xea851>
   1130c:	0018d513          	srli	a0,a7,0x1
   11310:	00a7a823          	sw	a0,16(a5)
   11314:	04b7a623          	sw	a1,76(a5)
   11318:	3c8c2637          	lui	a2,0x3c8c2
   1131c:	013a2023          	sw	s3,0(s4)
   11320:	20460813          	addi	a6,a2,516 # 3c8c2204 <last_image+0x3c8af9d8>
   11324:	3c8c3737          	lui	a4,0x3c8c3
   11328:	010a2023          	sw	a6,0(s4)
   1132c:	90470e13          	addi	t3,a4,-1788 # 3c8c2904 <last_image+0x3c8b00d8>
   11330:	3c8c3337          	lui	t1,0x3c8c3
   11334:	01ca2023          	sw	t3,0(s4)
   11338:	b0430893          	addi	a7,t1,-1276 # 3c8c2b04 <last_image+0x3c8b02d8>
   1133c:	3c8c3537          	lui	a0,0x3c8c3
   11340:	011a2023          	sw	a7,0(s4)
   11344:	d0450693          	addi	a3,a0,-764 # 3c8c2d04 <last_image+0x3c8b04d8>
   11348:	00da2023          	sw	a3,0(s4)
   1134c:	03012603          	lw	a2,48(sp)
   11350:	00400593          	li	a1,4
   11354:	4eb60063          	beq	a2,a1,11834 <test+0x182c>
   11358:	4fd60e63          	beq	a2,t4,11854 <test+0x184c>
   1135c:	00600e93          	li	t4,6
   11360:	4fd60263          	beq	a2,t4,11844 <test+0x183c>
   11364:	00561863          	bne	a2,t0,11374 <test+0x136c>
   11368:	3c8c5837          	lui	a6,0x3c8c5
   1136c:	90480713          	addi	a4,a6,-1788 # 3c8c4904 <last_image+0x3c8b20d8>
   11370:	00ea2023          	sw	a4,0(s4)
   11374:	3c8c5eb7          	lui	t4,0x3c8c5
   11378:	c04e8693          	addi	a3,t4,-1020 # 3c8c4c04 <last_image+0x3c8b23d8>
   1137c:	3c8c5837          	lui	a6,0x3c8c5
   11380:	00da2023          	sw	a3,0(s4)
   11384:	00480713          	addi	a4,a6,4 # 3c8c5004 <last_image+0x3c8b27d8>
   11388:	00ea2023          	sw	a4,0(s4)
   1138c:	04412e03          	lw	t3,68(sp)
   11390:	03f00313          	li	t1,63
   11394:	000fd637          	lui	a2,0xfd
   11398:	05c7a023          	sw	t3,64(a5)
   1139c:	0467a223          	sw	t1,68(a5)
   113a0:	04812883          	lw	a7,72(sp)
   113a4:	20000e93          	li	t4,512
   113a8:	09f60693          	addi	a3,a2,159 # fd09f <last_image+0xea873>
   113ac:	0517a423          	sw	a7,72(a5)
   113b0:	0607a023          	sw	zero,96(a5)
   113b4:	0277a023          	sw	t2,32(a5)
   113b8:	0057aa23          	sw	t0,20(a5)
   113bc:	04c12503          	lw	a0,76(sp)
   113c0:	00300813          	li	a6,3
   113c4:	000fc737          	lui	a4,0xfc
   113c8:	02a7a823          	sw	a0,48(a5)
   113cc:	0607a223          	sw	zero,100(a5)
   113d0:	05012583          	lw	a1,80(sp)
   113d4:	09d70e13          	addi	t3,a4,157 # fc09d <last_image+0xe9871>
   113d8:	07800313          	li	t1,120
   113dc:	00b7a823          	sw	a1,16(a5)
   113e0:	07d7a423          	sw	t4,104(a5)
   113e4:	04d7a623          	sw	a3,76(a5)
   113e8:	03e7aa23          	sw	t5,52(a5)
   113ec:	0307ac23          	sw	a6,56(a5)
   113f0:	0387ae23          	sw	s8,60(a5)
   113f4:	0407ae23          	sw	zero,92(a5)
   113f8:	0417a023          	sw	ra,64(a5)
   113fc:	0527a223          	sw	s2,68(a5)
   11400:	05a7a423          	sw	s10,72(a5)
   11404:	0607a023          	sw	zero,96(a5)
   11408:	0057aa23          	sw	t0,20(a5)
   1140c:	0277a023          	sw	t2,32(a5)
   11410:	0257a823          	sw	t0,48(a5)
   11414:	0607a223          	sw	zero,100(a5)
   11418:	0007a823          	sw	zero,16(a5)
   1141c:	05c7a623          	sw	t3,76(a5)
   11420:	013a2023          	sw	s3,0(s4)
   11424:	006a2023          	sw	t1,0(s4)
   11428:	03812883          	lw	a7,56(sp)
   1142c:	03412583          	lw	a1,52(sp)
   11430:	03c12e83          	lw	t4,60(sp)
   11434:	05c12683          	lw	a3,92(sp)
   11438:	06012703          	lw	a4,96(sp)
   1143c:	00888513          	addi	a0,a7,8
   11440:	06058613          	addi	a2,a1,96
   11444:	00de8833          	add	a6,t4,a3
   11448:	02a12c23          	sw	a0,56(sp)
   1144c:	02c12a23          	sw	a2,52(sp)
   11450:	03012e23          	sw	a6,60(sp)
   11454:	cca71ae3          	bne	a4,a0,11128 <test+0x1120>
   11458:	08c12303          	lw	t1,140(sp)
   1145c:	09012e03          	lw	t3,144(sp)
   11460:	09412803          	lw	a6,148(sp)
   11464:	09812703          	lw	a4,152(sp)
   11468:	00048913          	mv	s2,s1
   1146c:	000c8493          	mv	s1,s9
   11470:	000a8c93          	mv	s9,s5
   11474:	00090a93          	mv	s5,s2
   11478:	06c12783          	lw	a5,108(sp)
   1147c:	08812403          	lw	s0,136(sp)
   11480:	09c12f03          	lw	t5,156(sp)
   11484:	0a412283          	lw	t0,164(sp)
   11488:	0a812083          	lw	ra,168(sp)
   1148c:	01e78fb3          	add	t6,a5,t5
   11490:	005403b3          	add	t2,s0,t0
   11494:	040e0e13          	addi	t3,t3,64
   11498:	07f12623          	sw	t6,108(sp)
   1149c:	08712423          	sw	t2,136(sp)
   114a0:	04070713          	addi	a4,a4,64
   114a4:	be1e48e3          	blt	t3,ra,11094 <test+0x108c>
   114a8:	00098493          	mv	s1,s3
   114ac:	0ac12f83          	lw	t6,172(sp)
   114b0:	0b012703          	lw	a4,176(sp)
   114b4:	0b812903          	lw	s2,184(sp)
   114b8:	0bc12f03          	lw	t5,188(sp)
   114bc:	0b412983          	lw	s3,180(sp)
   114c0:	00100513          	li	a0,1
   114c4:	01e12623          	sw	t5,12(sp)
   114c8:	00e12423          	sw	a4,8(sp)
   114cc:	01f12223          	sw	t6,4(sp)
   114d0:	00001097          	auipc	ra,0x1
   114d4:	cb8080e7          	jalr	-840(ra) # 12188 <ztaJobDone>
   114d8:	00412f83          	lw	t6,4(sp)
   114dc:	00812703          	lw	a4,8(sp)
   114e0:	00c12f03          	lw	t5,12(sp)
   114e4:	0007ad37          	lui	s10,0x7a
   114e8:	80002a37          	lui	s4,0x80002
   114ec:	80001b37          	lui	s6,0x80001
   114f0:	80003bb7          	lui	s7,0x80003
   114f4:	80001db7          	lui	s11,0x80001
   114f8:	120d0813          	addi	a6,s10,288 # 7a120 <last_image+0x678f4>
   114fc:	800a0513          	addi	a0,s4,-2048 # 80001800 <last_image+0x7ffeefd4>
   11500:	600b0593          	addi	a1,s6,1536 # 80001600 <last_image+0x7ffeedd4>
   11504:	200b8613          	addi	a2,s7,512 # 80003200 <last_image+0x7fff09d4>
   11508:	400d8e93          	addi	t4,s11,1024 # 80001400 <last_image+0x7ffeebd4>
   1150c:	00100693          	li	a3,1
   11510:	00052883          	lw	a7,0(a0)
   11514:	00088a63          	beqz	a7,11528 <test+0x1520>
   11518:	0005a883          	lw	a7,0(a1)
   1151c:	00062e03          	lw	t3,0(a2)
   11520:	000ea303          	lw	t1,0(t4)
   11524:	68de0263          	beq	t3,a3,11ba8 <test+0x1ba0>
   11528:	00052303          	lw	t1,0(a0)
   1152c:	fff80813          	addi	a6,a6,-1
   11530:	00030a63          	beqz	t1,11544 <test+0x153c>
   11534:	0005a883          	lw	a7,0(a1)
   11538:	00062c83          	lw	s9,0(a2)
   1153c:	000ea303          	lw	t1,0(t4)
   11540:	66dc8463          	beq	s9,a3,11ba8 <test+0x1ba0>
   11544:	00052a83          	lw	s5,0(a0)
   11548:	000a8a63          	beqz	s5,1155c <test+0x1554>
   1154c:	0005a883          	lw	a7,0(a1)
   11550:	00062783          	lw	a5,0(a2)
   11554:	000ea303          	lw	t1,0(t4)
   11558:	64d78863          	beq	a5,a3,11ba8 <test+0x1ba0>
   1155c:	00052403          	lw	s0,0(a0)
   11560:	00040a63          	beqz	s0,11574 <test+0x156c>
   11564:	0005a883          	lw	a7,0(a1)
   11568:	00062283          	lw	t0,0(a2)
   1156c:	000ea303          	lw	t1,0(t4)
   11570:	62d28c63          	beq	t0,a3,11ba8 <test+0x1ba0>
   11574:	00052383          	lw	t2,0(a0)
   11578:	00038a63          	beqz	t2,1158c <test+0x1584>
   1157c:	0005a883          	lw	a7,0(a1)
   11580:	00062083          	lw	ra,0(a2)
   11584:	000ea303          	lw	t1,0(t4)
   11588:	62d08063          	beq	ra,a3,11ba8 <test+0x1ba0>
   1158c:	00052d03          	lw	s10,0(a0)
   11590:	000d0a63          	beqz	s10,115a4 <test+0x159c>
   11594:	0005a883          	lw	a7,0(a1)
   11598:	00062a03          	lw	s4,0(a2)
   1159c:	000ea303          	lw	t1,0(t4)
   115a0:	60da0463          	beq	s4,a3,11ba8 <test+0x1ba0>
   115a4:	00052b03          	lw	s6,0(a0)
   115a8:	000b0a63          	beqz	s6,115bc <test+0x15b4>
   115ac:	0005a883          	lw	a7,0(a1)
   115b0:	00062b83          	lw	s7,0(a2)
   115b4:	000ea303          	lw	t1,0(t4)
   115b8:	5edb8863          	beq	s7,a3,11ba8 <test+0x1ba0>
   115bc:	00052d83          	lw	s11,0(a0)
   115c0:	000d8a63          	beqz	s11,115d4 <test+0x15cc>
   115c4:	0005a883          	lw	a7,0(a1)
   115c8:	00062883          	lw	a7,0(a2)
   115cc:	000ea303          	lw	t1,0(t4)
   115d0:	5cd88c63          	beq	a7,a3,11ba8 <test+0x1ba0>
   115d4:	ff980813          	addi	a6,a6,-7
   115d8:	f2081ce3          	bnez	a6,11510 <test+0x1508>
   115dc:	dead0c37          	lui	s8,0xdead0
   115e0:	001c0993          	addi	s3,s8,1 # dead0001 <last_image+0xdeabd7d5>
   115e4:	00020937          	lui	s2,0x20
   115e8:	01392023          	sw	s3,0(s2) # 20000 <last_image+0xd7d4>
   115ec:	0000006f          	j	115ec <test+0x15e4>
   115f0:	bad00c37          	lui	s8,0xbad00
   115f4:	002c0b93          	addi	s7,s8,2 # bad00002 <last_image+0xbaced7d6>
   115f8:	017ea023          	sw	s7,0(t4)
   115fc:	0000006f          	j	115fc <test+0x15f4>
   11600:	08412503          	lw	a0,132(sp)
   11604:	02ed8833          	mul	a6,s11,a4
   11608:	fff70e93          	addi	t4,a4,-1
   1160c:	001eb613          	seqz	a2,t4
   11610:	000015b7          	lui	a1,0x1
   11614:	000fceb7          	lui	t4,0xfc
   11618:	40c00333          	neg	t1,a2
   1161c:	04c12c23          	sw	a2,88(sp)
   11620:	03c12883          	lw	a7,60(sp)
   11624:	06612e23          	sw	t1,124(sp)
   11628:	00000613          	li	a2,0
   1162c:	02a70e33          	mul	t3,a4,a0
   11630:	01012823          	sw	a6,16(sp)
   11634:	01f00513          	li	a0,31
   11638:	00000813          	li	a6,0
   1163c:	02eb0733          	mul	a4,s6,a4
   11640:	40de0e33          	sub	t3,t3,a3
   11644:	80058693          	addi	a3,a1,-2048 # 800 <_start-0xf800>
   11648:	09fe8593          	addi	a1,t4,159 # fc09f <last_image+0xe9873>
   1164c:	00b12c23          	sw	a1,24(sp)
   11650:	000fdeb7          	lui	t4,0xfd
   11654:	3c8c05b7          	lui	a1,0x3c8c0
   11658:	00d12a23          	sw	a3,20(sp)
   1165c:	09de8693          	addi	a3,t4,157 # fd09d <last_image+0xea871>
   11660:	20458e93          	addi	t4,a1,516 # 3c8c0204 <last_image+0x3c8ad9d8>
   11664:	00d12e23          	sw	a3,28(sp)
   11668:	03d12023          	sw	t4,32(sp)
   1166c:	00e12623          	sw	a4,12(sp)
   11670:	0100006f          	j	11680 <test+0x1678>
   11674:	02012683          	lw	a3,32(sp)
   11678:	00da2023          	sw	a3,0(s4)
   1167c:	c30b82e3          	beq	s7,a6,112a0 <test+0x1298>
   11680:	03e7aa23          	sw	t5,52(a5)
   11684:	0207ac23          	sw	zero,56(a5)
   11688:	0387ae23          	sw	s8,60(a5)
   1168c:	0407ae23          	sw	zero,92(a5)
   11690:	04a7a223          	sw	a0,68(a5)
   11694:	05f7a023          	sw	t6,64(a5)
   11698:	0487a423          	sw	s0,72(a5)
   1169c:	0607a023          	sw	zero,96(a5)
   116a0:	0057aa23          	sw	t0,20(a5)
   116a4:	0277a023          	sw	t2,32(a5)
   116a8:	0287a823          	sw	s0,48(a5)
   116ac:	0607a223          	sw	zero,100(a5)
   116b0:	0197a823          	sw	s9,16(a5)
   116b4:	0617a423          	sw	ra,104(a5)
   116b8:	0497a623          	sw	s1,76(a5)
   116bc:	0277a023          	sw	t2,32(a5)
   116c0:	0087aa23          	sw	s0,20(a5)
   116c4:	0287a823          	sw	s0,48(a5)
   116c8:	0607a223          	sw	zero,100(a5)
   116cc:	0117a823          	sw	a7,16(a5)
   116d0:	00812683          	lw	a3,8(sp)
   116d4:	00300593          	li	a1,3
   116d8:	01800713          	li	a4,24
   116dc:	04d7a623          	sw	a3,76(a5)
   116e0:	013a2023          	sw	s3,0(s4)
   116e4:	03e7aa23          	sw	t5,52(a5)
   116e8:	02b7ac23          	sw	a1,56(a5)
   116ec:	0387ae23          	sw	s8,60(a5)
   116f0:	0407ae23          	sw	zero,92(a5)
   116f4:	0417a023          	sw	ra,64(a5)
   116f8:	0527a223          	sw	s2,68(a5)
   116fc:	05a7a423          	sw	s10,72(a5)
   11700:	0607a023          	sw	zero,96(a5)
   11704:	00a7aa23          	sw	a0,20(a5)
   11708:	0277a023          	sw	t2,32(a5)
   1170c:	02a7a823          	sw	a0,48(a5)
   11710:	0607a223          	sw	zero,100(a5)
   11714:	00e7a823          	sw	a4,16(a5)
   11718:	41ca8eb3          	sub	t4,s5,t3
   1171c:	03be85b3          	mul	a1,t4,s11
   11720:	01412e83          	lw	t4,20(sp)
   11724:	406a86b3          	sub	a3,s5,t1
   11728:	00180813          	addi	a6,a6,1
   1172c:	07d7a423          	sw	t4,104(a5)
   11730:	01812e83          	lw	t4,24(sp)
   11734:	10088893          	addi	a7,a7,256
   11738:	05d7a623          	sw	t4,76(a5)
   1173c:	01012e83          	lw	t4,16(sp)
   11740:	03cd8733          	mul	a4,s11,t3
   11744:	fff58593          	addi	a1,a1,-1
   11748:	03d7aa23          	sw	t4,52(a5)
   1174c:	02412e83          	lw	t4,36(sp)
   11750:	03d7ac23          	sw	t4,56(a5)
   11754:	02b7ae23          	sw	a1,60(a5)
   11758:	02812e83          	lw	t4,40(sp)
   1175c:	04e7ae23          	sw	a4,92(a5)
   11760:	00c12583          	lw	a1,12(sp)
   11764:	036686b3          	mul	a3,a3,s6
   11768:	40ce8eb3          	sub	t4,t4,a2
   1176c:	04b7a023          	sw	a1,64(a5)
   11770:	02c12583          	lw	a1,44(sp)
   11774:	04b7a223          	sw	a1,68(a5)
   11778:	026b05b3          	mul	a1,s6,t1
   1177c:	fff68693          	addi	a3,a3,-1
   11780:	04d7a423          	sw	a3,72(a5)
   11784:	06b7a023          	sw	a1,96(a5)
   11788:	0277a023          	sw	t2,32(a5)
   1178c:	00a7aa23          	sw	a0,20(a5)
   11790:	03d7a823          	sw	t4,48(a5)
   11794:	06c7a223          	sw	a2,100(a5)
   11798:	00b70733          	add	a4,a4,a1
   1179c:	00412583          	lw	a1,4(sp)
   117a0:	00c70eb3          	add	t4,a4,a2
   117a4:	02060613          	addi	a2,a2,32
   117a8:	00be86b3          	add	a3,t4,a1
   117ac:	00d7a823          	sw	a3,16(a5)
   117b0:	0607a823          	sw	zero,112(a5)
   117b4:	01c12703          	lw	a4,28(sp)
   117b8:	04e7a623          	sw	a4,76(a5)
   117bc:	013a2023          	sw	s3,0(s4)
   117c0:	eacb1ae3          	bne	s6,a2,11674 <test+0x166c>
   117c4:	05812603          	lw	a2,88(sp)
   117c8:	00130313          	addi	t1,t1,1
   117cc:	00163e93          	seqz	t4,a2
   117d0:	002e8593          	addi	a1,t4,2
   117d4:	00000613          	li	a2,0
   117d8:	e8659ee3          	bne	a1,t1,11674 <test+0x166c>
   117dc:	07c12303          	lw	t1,124(sp)
   117e0:	001e0e13          	addi	t3,t3,1
   117e4:	e91ff06f          	j	11674 <test+0x166c>
   117e8:	08012e83          	lw	t4,128(sp)
   117ec:	07412603          	lw	a2,116(sp)
   117f0:	07012883          	lw	a7,112(sp)
   117f4:	06812583          	lw	a1,104(sp)
   117f8:	01d12223          	sw	t4,4(sp)
   117fc:	04c12623          	sw	a2,76(sp)
   11800:	05112423          	sw	a7,72(sp)
   11804:	04b12223          	sw	a1,68(sp)
   11808:	96dff06f          	j	11174 <test+0x116c>
   1180c:	03812e83          	lw	t4,56(sp)
   11810:	00f00613          	li	a2,15
   11814:	3ff00893          	li	a7,1023
   11818:	01000593          	li	a1,16
   1181c:	05d12823          	sw	t4,80(sp)
   11820:	04c12623          	sw	a2,76(sp)
   11824:	05112423          	sw	a7,72(sp)
   11828:	04b12223          	sw	a1,68(sp)
   1182c:	00012223          	sw	zero,4(sp)
   11830:	945ff06f          	j	11174 <test+0x116c>
   11834:	3c8c45b7          	lui	a1,0x3c8c4
   11838:	30458613          	addi	a2,a1,772 # 3c8c4304 <last_image+0x3c8b1ad8>
   1183c:	00ca2023          	sw	a2,0(s4)
   11840:	b35ff06f          	j	11374 <test+0x136c>
   11844:	3c8c4e37          	lui	t3,0x3c8c4
   11848:	704e0313          	addi	t1,t3,1796 # 3c8c4704 <last_image+0x3c8b1ed8>
   1184c:	006a2023          	sw	t1,0(s4)
   11850:	b25ff06f          	j	11374 <test+0x136c>
   11854:	3c8c48b7          	lui	a7,0x3c8c4
   11858:	50488513          	addi	a0,a7,1284 # 3c8c4504 <last_image+0x3c8b1cd8>
   1185c:	00aa2023          	sw	a0,0(s4)
   11860:	b15ff06f          	j	11374 <test+0x136c>
   11864:	06c12783          	lw	a5,108(sp)
   11868:	000e0513          	mv	a0,t3
   1186c:	000c0937          	lui	s2,0xc0
   11870:	ffff0f37          	lui	t5,0xffff0
   11874:	40555393          	srai	t2,a0,0x5
   11878:	00439693          	slli	a3,t2,0x4
   1187c:	00768eb3          	add	t4,a3,t2
   11880:	01f57593          	andi	a1,a0,31
   11884:	001e9413          	slli	s0,t4,0x1
   11888:	00b402b3          	add	t0,s0,a1
   1188c:	00229613          	slli	a2,t0,0x2
   11890:	00c908b3          	add	a7,s2,a2
   11894:	0048a083          	lw	ra,4(a7)
   11898:	0088a683          	lw	a3,8(a7)
   1189c:	0008af83          	lw	t6,0(a7)
   118a0:	01809393          	slli	t2,ra,0x18
   118a4:	0080de93          	srli	t4,ra,0x8
   118a8:	01069593          	slli	a1,a3,0x10
   118ac:	007fe433          	or	s0,t6,t2
   118b0:	00bee2b3          	or	t0,t4,a1
   118b4:	0087a023          	sw	s0,0(a5)
   118b8:	0057a223          	sw	t0,4(a5)
   118bc:	08c8a603          	lw	a2,140(a7)
   118c0:	0908af83          	lw	t6,144(a7)
   118c4:	0888ae83          	lw	t4,136(a7)
   118c8:	01861093          	slli	ra,a2,0x18
   118cc:	00865593          	srli	a1,a2,0x8
   118d0:	010f9393          	slli	t2,t6,0x10
   118d4:	001ee433          	or	s0,t4,ra
   118d8:	0075e2b3          	or	t0,a1,t2
   118dc:	0087a423          	sw	s0,8(a5)
   118e0:	0057a623          	sw	t0,12(a5)
   118e4:	1188ae83          	lw	t4,280(a7)
   118e8:	1148a583          	lw	a1,276(a7)
   118ec:	1108a883          	lw	a7,272(a7)
   118f0:	0106d693          	srli	a3,a3,0x10
   118f4:	01eef0b3          	and	ra,t4,t5
   118f8:	010fdf93          	srli	t6,t6,0x10
   118fc:	01859613          	slli	a2,a1,0x18
   11900:	010e9413          	slli	s0,t4,0x10
   11904:	0085d393          	srli	t2,a1,0x8
   11908:	0016e2b3          	or	t0,a3,ra
   1190c:	008f9e93          	slli	t4,t6,0x8
   11910:	00c8e8b3          	or	a7,a7,a2
   11914:	0083e5b3          	or	a1,t2,s0
   11918:	01d2e6b3          	or	a3,t0,t4
   1191c:	0117a823          	sw	a7,16(a5)
   11920:	00b7aa23          	sw	a1,20(a5)
   11924:	00d7ac23          	sw	a3,24(a5)
   11928:	0007ae23          	sw	zero,28(a5)
   1192c:	00150513          	addi	a0,a0,1
   11930:	02078793          	addi	a5,a5,32
   11934:	f4e510e3          	bne	a0,a4,11874 <test+0x186c>
   11938:	f6cff06f          	j	110a4 <test+0x109c>
   1193c:	f7605463          	blez	s6,110a4 <test+0x109c>
   11940:	08012783          	lw	a5,128(sp)
   11944:	fffb0093          	addi	ra,s6,-1
   11948:	fe00f893          	andi	a7,ra,-32
   1194c:	02078413          	addi	s0,a5,32
   11950:	00888933          	add	s2,a7,s0
   11954:	40f90eb3          	sub	t4,s2,a5
   11958:	fe0e8593          	addi	a1,t4,-32
   1195c:	0055d513          	srli	a0,a1,0x5
   11960:	00150693          	addi	a3,a0,1
   11964:	000012b7          	lui	t0,0x1
   11968:	0036f613          	andi	a2,a3,3
   1196c:	80028f13          	addi	t5,t0,-2048 # 800 <_start-0xf800>
   11970:	06c12683          	lw	a3,108(sp)
   11974:	0e060c63          	beqz	a2,11a6c <test+0x1a64>
   11978:	00100393          	li	t2,1
   1197c:	0a760263          	beq	a2,t2,11a20 <test+0x1a18>
   11980:	00200f93          	li	t6,2
   11984:	05f60a63          	beq	a2,t6,119d8 <test+0x19d0>
   11988:	08012083          	lw	ra,128(sp)
   1198c:	00040793          	mv	a5,s0
   11990:	06c12403          	lw	s0,108(sp)
   11994:	0000a883          	lw	a7,0(ra)
   11998:	01e406b3          	add	a3,s0,t5
   1199c:	01142023          	sw	a7,0(s0)
   119a0:	0040ae83          	lw	t4,4(ra)
   119a4:	01d42223          	sw	t4,4(s0)
   119a8:	0080a583          	lw	a1,8(ra)
   119ac:	00b42423          	sw	a1,8(s0)
   119b0:	00c0a503          	lw	a0,12(ra)
   119b4:	00a42623          	sw	a0,12(s0)
   119b8:	0100a283          	lw	t0,16(ra)
   119bc:	00542823          	sw	t0,16(s0)
   119c0:	0140a603          	lw	a2,20(ra)
   119c4:	00c42a23          	sw	a2,20(s0)
   119c8:	0180a383          	lw	t2,24(ra)
   119cc:	00742c23          	sw	t2,24(s0)
   119d0:	01c0af83          	lw	t6,28(ra)
   119d4:	01f42e23          	sw	t6,28(s0)
   119d8:	0007a083          	lw	ra,0(a5)
   119dc:	02078793          	addi	a5,a5,32
   119e0:	0016a023          	sw	ra,0(a3)
   119e4:	fe47a883          	lw	a7,-28(a5)
   119e8:	0116a223          	sw	a7,4(a3)
   119ec:	fe87a403          	lw	s0,-24(a5)
   119f0:	0086a423          	sw	s0,8(a3)
   119f4:	fec7ae83          	lw	t4,-20(a5)
   119f8:	01d6a623          	sw	t4,12(a3)
   119fc:	ff07a583          	lw	a1,-16(a5)
   11a00:	00b6a823          	sw	a1,16(a3)
   11a04:	ff47a503          	lw	a0,-12(a5)
   11a08:	00a6aa23          	sw	a0,20(a3)
   11a0c:	ff87a283          	lw	t0,-8(a5)
   11a10:	0056ac23          	sw	t0,24(a3)
   11a14:	ffc7a603          	lw	a2,-4(a5)
   11a18:	00c6ae23          	sw	a2,28(a3)
   11a1c:	01e686b3          	add	a3,a3,t5
   11a20:	0007a383          	lw	t2,0(a5)
   11a24:	02078793          	addi	a5,a5,32
   11a28:	0076a023          	sw	t2,0(a3)
   11a2c:	fe47af83          	lw	t6,-28(a5)
   11a30:	01f6a223          	sw	t6,4(a3)
   11a34:	fe87a083          	lw	ra,-24(a5)
   11a38:	0016a423          	sw	ra,8(a3)
   11a3c:	fec7a883          	lw	a7,-20(a5)
   11a40:	0116a623          	sw	a7,12(a3)
   11a44:	ff07a403          	lw	s0,-16(a5)
   11a48:	0086a823          	sw	s0,16(a3)
   11a4c:	ff47ae83          	lw	t4,-12(a5)
   11a50:	01d6aa23          	sw	t4,20(a3)
   11a54:	ff87a583          	lw	a1,-8(a5)
   11a58:	00b6ac23          	sw	a1,24(a3)
   11a5c:	ffc7a503          	lw	a0,-4(a5)
   11a60:	00a6ae23          	sw	a0,28(a3)
   11a64:	01e686b3          	add	a3,a3,t5
   11a68:	e2f90e63          	beq	s2,a5,110a4 <test+0x109c>
   11a6c:	0007a283          	lw	t0,0(a5)
   11a70:	00001637          	lui	a2,0x1
   11a74:	80060093          	addi	ra,a2,-2048 # 800 <_start-0xf800>
   11a78:	0056a023          	sw	t0,0(a3)
   11a7c:	0047a383          	lw	t2,4(a5)
   11a80:	01e688b3          	add	a7,a3,t5
   11a84:	00188eb3          	add	t4,a7,ra
   11a88:	0076a223          	sw	t2,4(a3)
   11a8c:	0087a403          	lw	s0,8(a5)
   11a90:	02078f93          	addi	t6,a5,32
   11a94:	04078513          	addi	a0,a5,64
   11a98:	0086a423          	sw	s0,8(a3)
   11a9c:	00c7a583          	lw	a1,12(a5)
   11aa0:	06078093          	addi	ra,a5,96
   11aa4:	08078793          	addi	a5,a5,128
   11aa8:	00b6a623          	sw	a1,12(a3)
   11aac:	f907a603          	lw	a2,-112(a5)
   11ab0:	000012b7          	lui	t0,0x1
   11ab4:	000025b7          	lui	a1,0x2
   11ab8:	00c6a823          	sw	a2,16(a3)
   11abc:	f947a403          	lw	s0,-108(a5)
   11ac0:	005883b3          	add	t2,a7,t0
   11ac4:	80058293          	addi	t0,a1,-2048 # 1800 <_start-0xe800>
   11ac8:	0086aa23          	sw	s0,20(a3)
   11acc:	f987a603          	lw	a2,-104(a5)
   11ad0:	00c6ac23          	sw	a2,24(a3)
   11ad4:	f9c7a583          	lw	a1,-100(a5)
   11ad8:	00b6ae23          	sw	a1,28(a3)
   11adc:	fa07a403          	lw	s0,-96(a5)
   11ae0:	005886b3          	add	a3,a7,t0
   11ae4:	0088a023          	sw	s0,0(a7)
   11ae8:	004fa283          	lw	t0,4(t6)
   11aec:	0058a223          	sw	t0,4(a7)
   11af0:	008fa603          	lw	a2,8(t6)
   11af4:	00c8a423          	sw	a2,8(a7)
   11af8:	00cfa583          	lw	a1,12(t6)
   11afc:	00b8a623          	sw	a1,12(a7)
   11b00:	010fa403          	lw	s0,16(t6)
   11b04:	0088a823          	sw	s0,16(a7)
   11b08:	014fa283          	lw	t0,20(t6)
   11b0c:	0058aa23          	sw	t0,20(a7)
   11b10:	018fa603          	lw	a2,24(t6)
   11b14:	00c8ac23          	sw	a2,24(a7)
   11b18:	01cfaf83          	lw	t6,28(t6)
   11b1c:	01f8ae23          	sw	t6,28(a7)
   11b20:	fc07a883          	lw	a7,-64(a5)
   11b24:	011ea023          	sw	a7,0(t4)
   11b28:	00452583          	lw	a1,4(a0)
   11b2c:	00bea223          	sw	a1,4(t4)
   11b30:	00852403          	lw	s0,8(a0)
   11b34:	008ea423          	sw	s0,8(t4)
   11b38:	00c52283          	lw	t0,12(a0)
   11b3c:	005ea623          	sw	t0,12(t4)
   11b40:	01052603          	lw	a2,16(a0)
   11b44:	00cea823          	sw	a2,16(t4)
   11b48:	01452f83          	lw	t6,20(a0)
   11b4c:	01feaa23          	sw	t6,20(t4)
   11b50:	01852883          	lw	a7,24(a0)
   11b54:	011eac23          	sw	a7,24(t4)
   11b58:	01c52503          	lw	a0,28(a0)
   11b5c:	00aeae23          	sw	a0,28(t4)
   11b60:	fe07ae83          	lw	t4,-32(a5)
   11b64:	01d3a023          	sw	t4,0(t2)
   11b68:	0040a583          	lw	a1,4(ra)
   11b6c:	00b3a223          	sw	a1,4(t2)
   11b70:	0080a403          	lw	s0,8(ra)
   11b74:	0083a423          	sw	s0,8(t2)
   11b78:	00c0a283          	lw	t0,12(ra)
   11b7c:	0053a623          	sw	t0,12(t2)
   11b80:	0100a603          	lw	a2,16(ra)
   11b84:	00c3a823          	sw	a2,16(t2)
   11b88:	0140af83          	lw	t6,20(ra)
   11b8c:	01f3aa23          	sw	t6,20(t2)
   11b90:	0180a883          	lw	a7,24(ra)
   11b94:	0113ac23          	sw	a7,24(t2)
   11b98:	01c0a083          	lw	ra,28(ra)
   11b9c:	0013ae23          	sw	ra,28(t2)
   11ba0:	ecf916e3          	bne	s2,a5,11a6c <test+0x1a64>
   11ba4:	d00ff06f          	j	110a4 <test+0x109c>
   11ba8:	0000500f          	.word	0x0000500f
   11bac:	05412583          	lw	a1,84(sp)
   11bb0:	00600513          	li	a0,6
   11bb4:	02a58663          	beq	a1,a0,11be0 <test+0x1bd8>
   11bb8:	05412e83          	lw	t4,84(sp)
   11bbc:	04012e03          	lw	t3,64(sp)
   11bc0:	08012603          	lw	a2,128(sp)
   11bc4:	001e8693          	addi	a3,t4,1
   11bc8:	02ce0313          	addi	t1,t3,44
   11bcc:	09312023          	sw	s3,128(sp)
   11bd0:	04d12a23          	sw	a3,84(sp)
   11bd4:	04612023          	sw	t1,64(sp)
   11bd8:	00060993          	mv	s3,a2
   11bdc:	b54ff06f          	j	10f30 <test+0xf28>
   11be0:	00048b93          	mv	s7,s1
   11be4:	00090493          	mv	s1,s2
   11be8:	00070913          	mv	s2,a4
   11bec:	000a0737          	lui	a4,0xa0
   11bf0:	00074c83          	lbu	s9,0(a4) # a0000 <last_image+0x8d7d4>
   11bf4:	000a07b7          	lui	a5,0xa0
   11bf8:	000a02b7          	lui	t0,0xa0
   11bfc:	01998023          	sb	s9,0(s3) # 50000 <last_image+0x3d7d4>
   11c00:	00174a83          	lbu	s5,1(a4)
   11c04:	000a00b7          	lui	ra,0xa0
   11c08:	000a0a37          	lui	s4,0xa0
   11c0c:	015980a3          	sb	s5,1(s3)
   11c10:	0027c403          	lbu	s0,2(a5) # a0002 <last_image+0x8d7d6>
   11c14:	000a0db7          	lui	s11,0xa0
   11c18:	000a0837          	lui	a6,0xa0
   11c1c:	00898123          	sb	s0,2(s3)
   11c20:	0032c383          	lbu	t2,3(t0) # a0003 <last_image+0x8d7d7>
   11c24:	000a05b7          	lui	a1,0xa0
   11c28:	000a0eb7          	lui	t4,0xa0
   11c2c:	007981a3          	sb	t2,3(s3)
   11c30:	0040cd03          	lbu	s10,4(ra) # a0004 <last_image+0x8d7d8>
   11c34:	009e8693          	addi	a3,t4,9 # a0009 <last_image+0x8d7dd>
   11c38:	00a48493          	addi	s1,s1,10 # 60000a <last_image+0x5ed7de>
   11c3c:	01a98223          	sb	s10,4(s3)
   11c40:	005a4b03          	lbu	s6,5(s4) # a0005 <last_image+0x8d7d9>
   11c44:	001f8a13          	addi	s4,t6,1
   11c48:	00001737          	lui	a4,0x1
   11c4c:	016982a3          	sb	s6,5(s3)
   11c50:	006dc883          	lbu	a7,6(s11) # a0006 <last_image+0x8d7da>
   11c54:	c0070793          	addi	a5,a4,-1024 # c00 <_start-0xf400>
   11c58:	00ff0ab3          	add	s5,t5,a5
   11c5c:	01198323          	sb	a7,6(s3)
   11c60:	00784503          	lbu	a0,7(a6) # a0007 <last_image+0x8d7db>
   11c64:	00020337          	lui	t1,0x20
   11c68:	00a983a3          	sb	a0,7(s3)
   11c6c:	0085c603          	lbu	a2,8(a1) # a0008 <last_image+0x8d7dc>
   11c70:	00c98423          	sb	a2,8(s3)
   11c74:	0006ce03          	lbu	t3,0(a3)
   11c78:	01c984a3          	sb	t3,9(s3)
   11c7c:	ff948b23          	sb	s9,-10(s1)
   11c80:	0019cf83          	lbu	t6,1(s3)
   11c84:	fff48ba3          	sb	t6,-9(s1)
   11c88:	0029cc83          	lbu	s9,2(s3)
   11c8c:	ff948c23          	sb	s9,-8(s1)
   11c90:	0039c403          	lbu	s0,3(s3)
   11c94:	fe848ca3          	sb	s0,-7(s1)
   11c98:	0049cf03          	lbu	t5,4(s3)
   11c9c:	ffe48d23          	sb	t5,-6(s1)
   11ca0:	0059c283          	lbu	t0,5(s3)
   11ca4:	fe548da3          	sb	t0,-5(s1)
   11ca8:	0069c383          	lbu	t2,6(s3)
   11cac:	fe748e23          	sb	t2,-4(s1)
   11cb0:	0079c083          	lbu	ra,7(s3)
   11cb4:	fe148ea3          	sb	ra,-3(s1)
   11cb8:	0089cd03          	lbu	s10,8(s3)
   11cbc:	ffa48f23          	sb	s10,-2(s1)
   11cc0:	0099c983          	lbu	s3,9(s3)
   11cc4:	ff348fa3          	sb	s3,-1(s1)
   11cc8:	01432623          	sw	s4,12(t1) # 2000c <last_image+0xd7e0>
   11ccc:	8f2a1e63          	bne	s4,s2,10dc8 <test+0xdc0>
   11cd0:	0330000f          	fence	rw,rw
   11cd4:	02f90c33          	mul	s8,s2,a5
   11cd8:	c10ddbb7          	lui	s7,0xc10dd
   11cdc:	afeb8b13          	addi	s6,s7,-1282 # c10dcafe <last_image+0xc10ca2d2>
   11ce0:	811cadb7          	lui	s11,0x811ca
   11ce4:	010008b7          	lui	a7,0x1000
   11ce8:	00020837          	lui	a6,0x20
   11cec:	01682023          	sw	s6,0(a6) # 20000 <last_image+0xd7d4>
   11cf0:	00000613          	li	a2,0
   11cf4:	dc5d8313          	addi	t1,s11,-571 # 811c9dc5 <last_image+0x811b7599>
   11cf8:	01000537          	lui	a0,0x1000
   11cfc:	19388593          	addi	a1,a7,403 # 1000193 <last_image+0xfed967>
   11d00:	00c50eb3          	add	t4,a0,a2
   11d04:	000ec683          	lbu	a3,0(t4)
   11d08:	00160613          	addi	a2,a2,1
   11d0c:	0066ce33          	xor	t3,a3,t1
   11d10:	02be0333          	mul	t1,t3,a1
   11d14:	ff8666e3          	bltu	a2,s8,11d00 <test+0x1cf8>
   11d18:	00a00413          	li	s0,10
   11d1c:	00020a37          	lui	s4,0x20
   11d20:	811cafb7          	lui	t6,0x811ca
   11d24:	01000737          	lui	a4,0x1000
   11d28:	00000293          	li	t0,0
   11d2c:	dc5f8393          	addi	t2,t6,-571 # 811c9dc5 <last_image+0x811b7599>
   11d30:	00600cb7          	lui	s9,0x600
   11d34:	19370493          	addi	s1,a4,403 # 1000193 <last_image+0xfed967>
   11d38:	02890933          	mul	s2,s2,s0
   11d3c:	006a2c23          	sw	t1,24(s4) # 20018 <last_image+0xd7ec>
   11d40:	01928ab3          	add	s5,t0,s9
   11d44:	000acf03          	lbu	t5,0(s5)
   11d48:	00128293          	addi	t0,t0,1
   11d4c:	007f47b3          	xor	a5,t5,t2
   11d50:	029783b3          	mul	t2,a5,s1
   11d54:	ff22e6e3          	bltu	t0,s2,11d40 <test+0x1d38>
   11d58:	000200b7          	lui	ra,0x20
   11d5c:	00020d37          	lui	s10,0x20
   11d60:	0070ae23          	sw	t2,28(ra) # 2001c <last_image+0xd7f0>
   11d64:	00100993          	li	s3,1
   11d68:	033d2023          	sw	s3,32(s10) # 20020 <last_image+0xd7f4>
   11d6c:	00000013          	nop
   11d70:	00000013          	nop
   11d74:	ff9ff06f          	j	11d6c <test+0x1d64>
   11d78:	08012883          	lw	a7,128(sp)
   11d7c:	000022b7          	lui	t0,0x2
   11d80:	08028d13          	addi	s10,t0,128 # 2080 <_start-0xdf80>
   11d84:	00002337          	lui	t1,0x2
   11d88:	00088e13          	mv	t3,a7
   11d8c:	00688333          	add	t1,a7,t1
   11d90:	01a88eb3          	add	t4,a7,s10
   11d94:	41c30cb3          	sub	s9,t1,t3
   11d98:	f80c8693          	addi	a3,s9,-128 # 5fff80 <last_image+0x5ed754>
   11d9c:	0076dd93          	srli	s11,a3,0x7
   11da0:	001d8793          	addi	a5,s11,1
   11da4:	0077f413          	andi	s0,a5,7
   11da8:	000e0c93          	mv	s9,t3
   11dac:	02000693          	li	a3,32
   11db0:	08040663          	beqz	s0,11e3c <test+0x1e34>
   11db4:	00100093          	li	ra,1
   11db8:	06140a63          	beq	s0,ra,11e2c <test+0x1e24>
   11dbc:	00200513          	li	a0,2
   11dc0:	06a40063          	beq	s0,a0,11e20 <test+0x1e18>
   11dc4:	00300593          	li	a1,3
   11dc8:	04b40663          	beq	s0,a1,11e14 <test+0x1e0c>
   11dcc:	00400393          	li	t2,4
   11dd0:	02740c63          	beq	s0,t2,11e08 <test+0x1e00>
   11dd4:	00500813          	li	a6,5
   11dd8:	03040263          	beq	s0,a6,11dfc <test+0x1df4>
   11ddc:	00600a93          	li	s5,6
   11de0:	01540863          	beq	s0,s5,11df0 <test+0x1de8>
   11de4:	000e4603          	lbu	a2,0(t3)
   11de8:	080e0c93          	addi	s9,t3,128
   11dec:	02060693          	addi	a3,a2,32
   11df0:	000ccb83          	lbu	s7,0(s9)
   11df4:	080c8c93          	addi	s9,s9,128
   11df8:	017686b3          	add	a3,a3,s7
   11dfc:	000cca03          	lbu	s4,0(s9)
   11e00:	080c8c93          	addi	s9,s9,128
   11e04:	014686b3          	add	a3,a3,s4
   11e08:	000ccb03          	lbu	s6,0(s9)
   11e0c:	080c8c93          	addi	s9,s9,128
   11e10:	016686b3          	add	a3,a3,s6
   11e14:	000cc283          	lbu	t0,0(s9)
   11e18:	080c8c93          	addi	s9,s9,128
   11e1c:	005686b3          	add	a3,a3,t0
   11e20:	000ccd03          	lbu	s10,0(s9)
   11e24:	080c8c93          	addi	s9,s9,128
   11e28:	01a686b3          	add	a3,a3,s10
   11e2c:	000cc883          	lbu	a7,0(s9)
   11e30:	080c8c93          	addi	s9,s9,128
   11e34:	011686b3          	add	a3,a3,a7
   11e38:	046c8663          	beq	s9,t1,11e84 <test+0x1e7c>
   11e3c:	000ccd83          	lbu	s11,0(s9)
   11e40:	080cc403          	lbu	s0,128(s9)
   11e44:	100cc083          	lbu	ra,256(s9)
   11e48:	180cc383          	lbu	t2,384(s9)
   11e4c:	01b687b3          	add	a5,a3,s11
   11e50:	200cc803          	lbu	a6,512(s9)
   11e54:	008785b3          	add	a1,a5,s0
   11e58:	280cc503          	lbu	a0,640(s9)
   11e5c:	00158ab3          	add	s5,a1,ra
   11e60:	300ccb83          	lbu	s7,768(s9)
   11e64:	007a8a33          	add	s4,s5,t2
   11e68:	380cc603          	lbu	a2,896(s9)
   11e6c:	010a0b33          	add	s6,s4,a6
   11e70:	00ab02b3          	add	t0,s6,a0
   11e74:	01728d33          	add	s10,t0,s7
   11e78:	400c8c93          	addi	s9,s9,1024
   11e7c:	00cd06b3          	add	a3,s10,a2
   11e80:	fa6c9ee3          	bne	s9,t1,11e3c <test+0x1e34>
   11e84:	4066d893          	srai	a7,a3,0x6
   11e88:	011e0023          	sb	a7,0(t3)
   11e8c:	00130313          	addi	t1,t1,1 # 2001 <_start-0xdfff>
   11e90:	001e0e13          	addi	t3,t3,1
   11e94:	f1d310e3          	bne	t1,t4,11d94 <test+0x1d8c>
   11e98:	8b4ff06f          	j	10f4c <test+0xf44>

00011e9c <ztaInitPcore>:
   11e9c:	000137b7          	lui	a5,0x13
   11ea0:	82c78313          	addi	t1,a5,-2004 # 1282c <last_image>
   11ea4:	00032703          	lw	a4,0(t1)
   11ea8:	22a70e63          	beq	a4,a0,120e4 <ztaInitPcore+0x248>
   11eac:	00055683          	lhu	a3,0(a0) # 1000000 <last_image+0xfed7d4>
   11eb0:	00250593          	addi	a1,a0,2
   11eb4:	fe010113          	addi	sp,sp,-32
   11eb8:	ffe6f613          	andi	a2,a3,-2
   11ebc:	00c588b3          	add	a7,a1,a2
   11ec0:	0008d383          	lhu	t2,0(a7)
   11ec4:	00a32023          	sw	a0,0(t1)
   11ec8:	800012b7          	lui	t0,0x80001
   11ecc:	4013d513          	srai	a0,t2,0x1
   11ed0:	80001fb7          	lui	t6,0x80001
   11ed4:	00350313          	addi	t1,a0,3
   11ed8:	2002a023          	sw	zero,512(t0) # 80001200 <last_image+0x7ffee9d4>
   11edc:	a00f8f93          	addi	t6,t6,-1536 # 80000a00 <last_image+0x7ffee1d4>
   11ee0:	05800813          	li	a6,88
   11ee4:	01031e13          	slli	t3,t1,0x10
   11ee8:	010fa023          	sw	a6,0(t6)
   11eec:	012e5e93          	srli	t4,t3,0x12
   11ef0:	20028293          	addi	t0,t0,512
   11ef4:	800017b7          	lui	a5,0x80001
   11ef8:	ffc37513          	andi	a0,t1,-4
   11efc:	0a0e9a63          	bnez	t4,11fb0 <ztaInitPcore+0x114>
   11f00:	0002a023          	sw	zero,0(t0)
   11f04:	80001fb7          	lui	t6,0x80001
   11f08:	00100293          	li	t0,1
   11f0c:	025fa023          	sw	t0,32(t6) # 80001020 <last_image+0x7ffee7f4>
   11f10:	00300793          	li	a5,3
   11f14:	00ffaa23          	sw	a5,20(t6)
   11f18:	02ffa823          	sw	a5,48(t6)
   11f1c:	060fa223          	sw	zero,100(t6)
   11f20:	00400393          	li	t2,4
   11f24:	4036df13          	srai	t5,a3,0x3
   11f28:	047fa023          	sw	t2,64(t6)
   11f2c:	ffff0693          	addi	a3,t5,-1 # fffeffff <last_image+0xfffdd7d3>
   11f30:	04dfa223          	sw	a3,68(t6)
   11f34:	04dfa423          	sw	a3,72(t6)
   11f38:	060fa023          	sw	zero,96(t6)
   11f3c:	00180537          	lui	a0,0x180
   11f40:	00afa823          	sw	a0,16(t6)
   11f44:	002f1e13          	slli	t3,t5,0x2
   11f48:	000fceb7          	lui	t4,0xfc
   11f4c:	07cfa423          	sw	t3,104(t6)
   11f50:	07fe8713          	addi	a4,t4,127 # fc07f <last_image+0xe9853>
   11f54:	04efa623          	sw	a4,76(t6)
   11f58:	047fa023          	sw	t2,64(t6)
   11f5c:	04dfa223          	sw	a3,68(t6)
   11f60:	fffe0313          	addi	t1,t3,-1
   11f64:	046fa423          	sw	t1,72(t6)
   11f68:	060fa023          	sw	zero,96(t6)
   11f6c:	025fa023          	sw	t0,32(t6)
   11f70:	00ffaa23          	sw	a5,20(t6)
   11f74:	02ffa823          	sw	a5,48(t6)
   11f78:	060fa223          	sw	zero,100(t6)
   11f7c:	0015d593          	srli	a1,a1,0x1
   11f80:	000fd637          	lui	a2,0xfd
   11f84:	00bfa823          	sw	a1,16(t6)
   11f88:	07d60813          	addi	a6,a2,125 # fd07d <last_image+0xea851>
   11f8c:	000602b7          	lui	t0,0x60
   11f90:	050fa623          	sw	a6,76(t6)
   11f94:	800018b7          	lui	a7,0x80001
   11f98:	00128f93          	addi	t6,t0,1 # 60001 <last_image+0x4d7d5>
   11f9c:	a1f8a023          	sw	t6,-1536(a7) # 80000a00 <last_image+0x7ffee1d4>
   11fa0:	07800793          	li	a5,120
   11fa4:	a0f8a023          	sw	a5,-1536(a7)
   11fa8:	02010113          	addi	sp,sp,32
   11fac:	00008067          	ret
   11fb0:	00812e23          	sw	s0,28(sp)
   11fb4:	00912c23          	sw	s1,24(sp)
   11fb8:	01212a23          	sw	s2,20(sp)
   11fbc:	01312823          	sw	s3,16(sp)
   11fc0:	01412623          	sw	s4,12(sp)
   11fc4:	000013b7          	lui	t2,0x1
   11fc8:	0477a023          	sw	t2,64(a5) # 80001040 <last_image+0x7ffee814>
   11fcc:	00004f37          	lui	t5,0x4
   11fd0:	0407a223          	sw	zero,68(a5)
   11fd4:	ffff0f13          	addi	t5,t5,-1 # 3fff <_start-0xc001>
   11fd8:	05e7a423          	sw	t5,72(a5)
   11fdc:	0607a023          	sw	zero,96(a5)
   11fe0:	fff50a13          	addi	s4,a0,-1 # 17ffff <last_image+0x16d7d3>
   11fe4:	0147aa23          	sw	s4,20(a5)
   11fe8:	00100e13          	li	t3,1
   11fec:	03c7a023          	sw	t3,32(a5)
   11ff0:	fff38993          	addi	s3,t2,-1 # fff <_start-0xf001>
   11ff4:	0337a823          	sw	s3,48(a5)
   11ff8:	0607a223          	sw	zero,100(a5)
   11ffc:	00080937          	lui	s2,0x80
   12000:	0127a823          	sw	s2,16(a5)
   12004:	00080437          	lui	s0,0x80
   12008:	06a7a423          	sw	a0,104(a5)
   1200c:	07f40e93          	addi	t4,s0,127 # 8007f <last_image+0x6d853>
   12010:	05d7a623          	sw	t4,76(a5)
   12014:	40235713          	srai	a4,t1,0x2
   12018:	00400493          	li	s1,4
   1201c:	0497a023          	sw	s1,64(a5)
   12020:	fff70413          	addi	s0,a4,-1
   12024:	00271613          	slli	a2,a4,0x2
   12028:	0487a223          	sw	s0,68(a5)
   1202c:	fff60713          	addi	a4,a2,-1
   12030:	04e7a423          	sw	a4,72(a5)
   12034:	0607a023          	sw	zero,96(a5)
   12038:	03c7a023          	sw	t3,32(a5)
   1203c:	00300313          	li	t1,3
   12040:	0067aa23          	sw	t1,20(a5)
   12044:	0267a823          	sw	t1,48(a5)
   12048:	00288893          	addi	a7,a7,2
   1204c:	0607a223          	sw	zero,100(a5)
   12050:	0018d613          	srli	a2,a7,0x1
   12054:	000fd837          	lui	a6,0xfd
   12058:	00c7a823          	sw	a2,16(a5)
   1205c:	07d80893          	addi	a7,a6,125 # fd07d <last_image+0xea851>
   12060:	00060837          	lui	a6,0x60
   12064:	0517a623          	sw	a7,76(a5)
   12068:	00180813          	addi	a6,a6,1 # 60001 <last_image+0x4d7d5>
   1206c:	010fa023          	sw	a6,0(t6)
   12070:	0002a023          	sw	zero,0(t0)
   12074:	0477a023          	sw	t2,64(a5)
   12078:	0407a223          	sw	zero,68(a5)
   1207c:	05e7a423          	sw	t5,72(a5)
   12080:	0607a023          	sw	zero,96(a5)
   12084:	0147aa23          	sw	s4,20(a5)
   12088:	03c7a023          	sw	t3,32(a5)
   1208c:	0337a823          	sw	s3,48(a5)
   12090:	0607a223          	sw	zero,100(a5)
   12094:	0127a823          	sw	s2,16(a5)
   12098:	06a7a423          	sw	a0,104(a5)
   1209c:	05d7a623          	sw	t4,76(a5)
   120a0:	0497a023          	sw	s1,64(a5)
   120a4:	0487a223          	sw	s0,68(a5)
   120a8:	04e7a423          	sw	a4,72(a5)
   120ac:	0607a023          	sw	zero,96(a5)
   120b0:	03c7a023          	sw	t3,32(a5)
   120b4:	0067aa23          	sw	t1,20(a5)
   120b8:	0267a823          	sw	t1,48(a5)
   120bc:	0607a223          	sw	zero,100(a5)
   120c0:	00c7a823          	sw	a2,16(a5)
   120c4:	0517a623          	sw	a7,76(a5)
   120c8:	010fa023          	sw	a6,0(t6)
   120cc:	01c12403          	lw	s0,28(sp)
   120d0:	01812483          	lw	s1,24(sp)
   120d4:	01412903          	lw	s2,20(sp)
   120d8:	01012983          	lw	s3,16(sp)
   120dc:	00c12a03          	lw	s4,12(sp)
   120e0:	e25ff06f          	j	11f04 <ztaInitPcore+0x68>
   120e4:	00008067          	ret

000120e8 <ztaInitStream>:
   120e8:	08050e63          	beqz	a0,12184 <ztaInitStream+0x9c>
   120ec:	800017b7          	lui	a5,0x80001
   120f0:	00100693          	li	a3,1
   120f4:	00055703          	lhu	a4,0(a0)
   120f8:	02d7a023          	sw	a3,32(a5) # 80001020 <last_image+0x7ffee7f4>
   120fc:	00d7aa23          	sw	a3,20(a5)
   12100:	02d7a823          	sw	a3,48(a5)
   12104:	0607a223          	sw	zero,100(a5)
   12108:	00200613          	li	a2,2
   1210c:	04c7a023          	sw	a2,64(a5)
   12110:	1ff00293          	li	t0,511
   12114:	0457a223          	sw	t0,68(a5)
   12118:	0457a423          	sw	t0,72(a5)
   1211c:	0607a023          	sw	zero,96(a5)
   12120:	00100337          	lui	t1,0x100
   12124:	0067a823          	sw	t1,16(a5)
   12128:	000fc3b7          	lui	t2,0xfc
   1212c:	40000593          	li	a1,1024
   12130:	06b7a423          	sw	a1,104(a5)
   12134:	07f38813          	addi	a6,t2,127 # fc07f <last_image+0xe9853>
   12138:	0507a623          	sw	a6,76(a5)
   1213c:	00871893          	slli	a7,a4,0x8
   12140:	02d7a023          	sw	a3,32(a5)
   12144:	fff88e13          	addi	t3,a7,-1
   12148:	01c7aa23          	sw	t3,20(a5)
   1214c:	03c7a823          	sw	t3,48(a5)
   12150:	00250513          	addi	a0,a0,2
   12154:	0607a223          	sw	zero,100(a5)
   12158:	00155e93          	srli	t4,a0,0x1
   1215c:	000fdf37          	lui	t5,0xfd
   12160:	01d7a823          	sw	t4,16(a5)
   12164:	07df0713          	addi	a4,t5,125 # fd07d <last_image+0xea851>
   12168:	000606b7          	lui	a3,0x60
   1216c:	04e7a623          	sw	a4,76(a5)
   12170:	80001fb7          	lui	t6,0x80001
   12174:	00168793          	addi	a5,a3,1 # 60001 <last_image+0x4d7d5>
   12178:	a0ffa023          	sw	a5,-1536(t6) # 80000a00 <last_image+0x7ffee1d4>
   1217c:	07800613          	li	a2,120
   12180:	a0cfa023          	sw	a2,-1536(t6)
   12184:	00008067          	ret

00012188 <ztaJobDone>:
   12188:	80003737          	lui	a4,0x80003
   1218c:	e0072023          	sw	zero,-512(a4) # 80002e00 <last_image+0x7fff05d4>
   12190:	800036b7          	lui	a3,0x80003
   12194:	800017b7          	lui	a5,0x80001
   12198:	00a6a023          	sw	a0,0(a3) # 80003000 <last_image+0x7fff07d4>
   1219c:	07e00293          	li	t0,126
   121a0:	a057a023          	sw	t0,-1536(a5) # 80000a00 <last_image+0x7ffee1d4>
   121a4:	00008067          	ret
