
validate.elf:     file format elf32-littleriscv


Disassembly of section .text:

00010000 <_start>:
   10000:	00030137          	lui	sp,0x30
   10004:	0040006f          	j	10008 <test>

00010008 <test>:
   10008:	ef010113          	addi	sp,sp,-272 # 2fef0 <last_image+0x1d5f8>
   1000c:	10112623          	sw	ra,268(sp)
   10010:	10812423          	sw	s0,264(sp)
   10014:	10912223          	sw	s1,260(sp)
   10018:	11212023          	sw	s2,256(sp)
   1001c:	0f312e23          	sw	s3,252(sp)
   10020:	0f412c23          	sw	s4,248(sp)
   10024:	0f512a23          	sw	s5,244(sp)
   10028:	0f612823          	sw	s6,240(sp)
   1002c:	0f712623          	sw	s7,236(sp)
   10030:	0f812423          	sw	s8,232(sp)
   10034:	0f912223          	sw	s9,228(sp)
   10038:	0fa12023          	sw	s10,224(sp)
   1003c:	0db12e23          	sw	s11,220(sp)
   10040:	000c1737          	lui	a4,0xc1
   10044:	000c07b7          	lui	a5,0xc0
   10048:	000c06b7          	lui	a3,0xc0
   1004c:	21070093          	addi	ra,a4,528 # c1210 <last_image+0xae918>
   10050:	0006a023          	sw	zero,0(a3) # c0000 <last_image+0xad708>
   10054:	00478293          	addi	t0,a5,4 # c0004 <last_image+0xad70c>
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
   1009c:	00740493          	addi	s1,s0,7 # 200007 <last_image+0x1ed70f>
   100a0:	27430a13          	addi	s4,t1,628 # 12274 <layers>
   100a4:	00000e93          	li	t4,0
   100a8:	00000c13          	li	s8,0
   100ac:	00000e13          	li	t3,0
   100b0:	fff00c93          	li	s9,-1
   100b4:	02000f93          	li	t6,32
   100b8:	00100bb7          	lui	s7,0x100
   100bc:	08038793          	addi	a5,t2,128 # 80808080 <last_image+0x807f5788>
   100c0:	02912a23          	sw	s1,52(sp)
   100c4:	01700d13          	li	s10,23
   100c8:	00060693          	mv	a3,a2
   100cc:	3df05c63          	blez	t6,104a4 <test+0x49c>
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
   101d8:	02d12c23          	sw	a3,56(sp)
   101dc:	03912e23          	sw	s9,60(sp)
   101e0:	02a12623          	sw	a0,44(sp)
   101e4:	05812023          	sw	s8,64(sp)
   101e8:	01b12623          	sw	s11,12(sp)
   101ec:	03812023          	sw	s8,32(sp)
   101f0:	01212823          	sw	s2,16(sp)
   101f4:	04f12223          	sw	a5,68(sp)
   101f8:	01012483          	lw	s1,16(sp)
   101fc:	00c12503          	lw	a0,12(sp)
   10200:	00960833          	add	a6,a2,s1
   10204:	00c505b3          	add	a1,a0,a2
   10208:	00c80cb3          	add	s9,a6,a2
   1020c:	00c58f33          	add	t5,a1,a2
   10210:	00cc87b3          	add	a5,s9,a2
   10214:	00b12c23          	sw	a1,24(sp)
   10218:	01e12e23          	sw	t5,28(sp)
   1021c:	00f12a23          	sw	a5,20(sp)
   10220:	00cf04b3          	add	s1,t5,a2
   10224:	4cc05463          	blez	a2,106ec <test+0x6e4>
   10228:	02c12c03          	lw	s8,44(sp)
   1022c:	00060693          	mv	a3,a2
   10230:	00cc5463          	bge	s8,a2,10238 <test+0x230>
   10234:	000c0693          	mv	a3,s8
   10238:	03412703          	lw	a4,52(sp)
   1023c:	02012903          	lw	s2,32(sp)
   10240:	00060d93          	mv	s11,a2
   10244:	00068593          	mv	a1,a3
   10248:	00e907b3          	add	a5,s2,a4
   1024c:	03012223          	sw	a6,36(sp)
   10250:	00000713          	li	a4,0
   10254:	03912423          	sw	s9,40(sp)
   10258:	03112823          	sw	a7,48(sp)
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
   102f0:	01412883          	lw	a7,20(sp)
   102f4:	018a2603          	lw	a2,24(s4)
   102f8:	011706b3          	add	a3,a4,a7
   102fc:	00c68933          	add	s2,a3,a2
   10300:	012b8cb3          	add	s9,s7,s2
   10304:	000ccf03          	lbu	t5,0(s9)
   10308:	00170713          	addi	a4,a4,1
   1030c:	f80f0c13          	addi	s8,t5,-128
   10310:	01878023          	sb	s8,0(a5)
   10314:	2eb74a63          	blt	a4,a1,10608 <test+0x600>
   10318:	02c12783          	lw	a5,44(sp)
   1031c:	03012883          	lw	a7,48(sp)
   10320:	000d8613          	mv	a2,s11
   10324:	12f75463          	bge	a4,a5,1044c <test+0x444>
   10328:	02012503          	lw	a0,32(sp)
   1032c:	00ee0db3          	add	s11,t3,a4
   10330:	02c12c83          	lw	s9,44(sp)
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
   1044c:	02012c83          	lw	s9,32(sp)
   10450:	01412683          	lw	a3,20(sp)
   10454:	008a2583          	lw	a1,8(s4)
   10458:	006c8f33          	add	t5,s9,t1
   1045c:	00d88933          	add	s2,a7,a3
   10460:	009884b3          	add	s1,a7,s1
   10464:	008f8f93          	addi	t6,t6,8
   10468:	01212823          	sw	s2,16(sp)
   1046c:	03e12023          	sw	t5,32(sp)
   10470:	00912623          	sw	s1,12(sp)
   10474:	00898993          	addi	s3,s3,8
   10478:	008a8a93          	addi	s5,s5,8
   1047c:	008b0b13          	addi	s6,s6,8
   10480:	00828293          	addi	t0,t0,8
   10484:	00838393          	addi	t2,t2,8 # b0008 <last_image+0x9d710>
   10488:	00808093          	addi	ra,ra,8
   1048c:	00840413          	addi	s0,s0,8
   10490:	d6bfc4e3          	blt	t6,a1,101f8 <test+0x1f0>
   10494:	03812683          	lw	a3,56(sp)
   10498:	03c12c83          	lw	s9,60(sp)
   1049c:	04012c03          	lw	s8,64(sp)
   104a0:	04412783          	lw	a5,68(sp)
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
   104cc:	008a2f83          	lw	t6,8(s4)
   104d0:	bfdff06f          	j	100cc <test+0xc4>
   104d4:	00012bb7          	lui	s7,0x12
   104d8:	3a8b8513          	addi	a0,s7,936 # 123a8 <zta_pcore_img>
   104dc:	00002097          	auipc	ra,0x2
   104e0:	a8c080e7          	jalr	-1396(ra) # 11f68 <ztaInitPcore>
   104e4:	00100513          	li	a0,1
   104e8:	00002097          	auipc	ra,0x2
   104ec:	d6c080e7          	jalr	-660(ra) # 12254 <ztaJobDone>
   104f0:	0007ad37          	lui	s10,0x7a
   104f4:	80002a37          	lui	s4,0x80002
   104f8:	80001e37          	lui	t3,0x80001
   104fc:	80003eb7          	lui	t4,0x80003
   10500:	80001c37          	lui	s8,0x80001
   10504:	120d0f13          	addi	t5,s10,288 # 7a120 <last_image+0x67828>
   10508:	800a0c93          	addi	s9,s4,-2048 # 80001800 <last_image+0x7ffeef08>
   1050c:	600e0693          	addi	a3,t3,1536 # 80001600 <last_image+0x7ffeed08>
   10510:	200e8d93          	addi	s11,t4,512 # 80003200 <last_image+0x7fff0908>
   10514:	400c0793          	addi	a5,s8,1024 # 80001400 <last_image+0x7ffeeb08>
   10518:	00100413          	li	s0,1
   1051c:	000ca903          	lw	s2,0(s9)
   10520:	00090a63          	beqz	s2,10534 <test+0x52c>
   10524:	0006a803          	lw	a6,0(a3)
   10528:	000dab03          	lw	s6,0(s11) # 200000 <last_image+0x1ed708>
   1052c:	0007a803          	lw	a6,0(a5)
   10530:	048b0ce3          	beq	s6,s0,10d88 <test+0xd80>
   10534:	000ca083          	lw	ra,0(s9)
   10538:	ffff0513          	addi	a0,t5,-1
   1053c:	00008a63          	beqz	ra,10550 <test+0x548>
   10540:	0006a803          	lw	a6,0(a3)
   10544:	000dab03          	lw	s6,0(s11)
   10548:	0007a803          	lw	a6,0(a5)
   1054c:	028b0ee3          	beq	s6,s0,10d88 <test+0xd80>
   10550:	000ca803          	lw	a6,0(s9)
   10554:	00080a63          	beqz	a6,10568 <test+0x560>
   10558:	0006a803          	lw	a6,0(a3)
   1055c:	000dab03          	lw	s6,0(s11)
   10560:	0007a803          	lw	a6,0(a5)
   10564:	028b02e3          	beq	s6,s0,10d88 <test+0xd80>
   10568:	000ca583          	lw	a1,0(s9)
   1056c:	00058a63          	beqz	a1,10580 <test+0x578>
   10570:	0006a803          	lw	a6,0(a3)
   10574:	000dab03          	lw	s6,0(s11)
   10578:	0007a803          	lw	a6,0(a5)
   1057c:	008b06e3          	beq	s6,s0,10d88 <test+0xd80>
   10580:	000ca483          	lw	s1,0(s9)
   10584:	00048a63          	beqz	s1,10598 <test+0x590>
   10588:	0006a803          	lw	a6,0(a3)
   1058c:	000dab03          	lw	s6,0(s11)
   10590:	0007a803          	lw	a6,0(a5)
   10594:	7e8b0a63          	beq	s6,s0,10d88 <test+0xd80>
   10598:	000caa83          	lw	s5,0(s9)
   1059c:	000a8a63          	beqz	s5,105b0 <test+0x5a8>
   105a0:	0006a803          	lw	a6,0(a3)
   105a4:	000dab03          	lw	s6,0(s11)
   105a8:	0007a803          	lw	a6,0(a5)
   105ac:	7c8b0e63          	beq	s6,s0,10d88 <test+0xd80>
   105b0:	000ca983          	lw	s3,0(s9)
   105b4:	00098a63          	beqz	s3,105c8 <test+0x5c0>
   105b8:	0006a803          	lw	a6,0(a3)
   105bc:	000dab03          	lw	s6,0(s11)
   105c0:	0007a803          	lw	a6,0(a5)
   105c4:	7c8b0263          	beq	s6,s0,10d88 <test+0xd80>
   105c8:	000ca703          	lw	a4,0(s9)
   105cc:	00070a63          	beqz	a4,105e0 <test+0x5d8>
   105d0:	0006a803          	lw	a6,0(a3)
   105d4:	000dab03          	lw	s6,0(s11)
   105d8:	0007a803          	lw	a6,0(a5)
   105dc:	7a8b0663          	beq	s6,s0,10d88 <test+0xd80>
   105e0:	ff950f13          	addi	t5,a0,-7
   105e4:	f20f1ce3          	bnez	t5,1051c <test+0x514>
   105e8:	dead02b7          	lui	t0,0xdead0
   105ec:	00128393          	addi	t2,t0,1 # dead0001 <last_image+0xdeabd709>
   105f0:	00020fb7          	lui	t6,0x20
   105f4:	007fa023          	sw	t2,0(t6) # 20000 <last_image+0xd708>
   105f8:	0000006f          	j	105f8 <test+0x5f0>
   105fc:	00078023          	sb	zero,0(a5)
   10600:	00170713          	addi	a4,a4,1
   10604:	d0b75ae3          	bge	a4,a1,10318 <test+0x310>
   10608:	00878793          	addi	a5,a5,8
   1060c:	c51ff06f          	j	1025c <test+0x254>
   10610:	02812683          	lw	a3,40(sp)
   10614:	018a2883          	lw	a7,24(s4)
   10618:	00d70933          	add	s2,a4,a3
   1061c:	01190cb3          	add	s9,s2,a7
   10620:	019b8f33          	add	t5,s7,s9
   10624:	000f4c03          	lbu	s8,0(t5)
   10628:	080c4513          	xori	a0,s8,128
   1062c:	cb9ff06f          	j	102e4 <test+0x2dc>
   10630:	02412683          	lw	a3,36(sp)
   10634:	018a2883          	lw	a7,24(s4)
   10638:	00d70933          	add	s2,a4,a3
   1063c:	01190cb3          	add	s9,s2,a7
   10640:	019b8f33          	add	t5,s7,s9
   10644:	000f4c03          	lbu	s8,0(t5)
   10648:	080c4513          	xori	a0,s8,128
   1064c:	c89ff06f          	j	102d4 <test+0x2cc>
   10650:	01012683          	lw	a3,16(sp)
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
   10680:	0008c903          	lbu	s2,0(a7) # 40000 <last_image+0x2d708>
   10684:	08094c93          	xori	s9,s2,128
   10688:	c2dff06f          	j	102b4 <test+0x2ac>
   1068c:	01c12683          	lw	a3,28(sp)
   10690:	018a2c03          	lw	s8,24(s4)
   10694:	00d708b3          	add	a7,a4,a3
   10698:	01888cb3          	add	s9,a7,s8
   1069c:	019b8c33          	add	s8,s7,s9
   106a0:	000c4683          	lbu	a3,0(s8)
   106a4:	0806c893          	xori	a7,a3,128
   106a8:	bfdff06f          	j	102a4 <test+0x29c>
   106ac:	01812683          	lw	a3,24(sp)
   106b0:	018a2883          	lw	a7,24(s4)
   106b4:	00d70c33          	add	s8,a4,a3
   106b8:	011c08b3          	add	a7,s8,a7
   106bc:	011b86b3          	add	a3,s7,a7
   106c0:	0006cc03          	lbu	s8,0(a3)
   106c4:	080c4893          	xori	a7,s8,128
   106c8:	bcdff06f          	j	10294 <test+0x28c>
   106cc:	00c12683          	lw	a3,12(sp)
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
   10790:	00074b03          	lbu	s6,0(a4) # 200000 <last_image+0x1ed708>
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
   107d0:	10af0663          	beq	t5,a0,108dc <test+0x8d4>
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
   108d8:	eeaf1ee3          	bne	t5,a0,107d4 <test+0x7cc>
   108dc:	008a2f03          	lw	t5,8(s4)
   108e0:	00828293          	addi	t0,t0,8
   108e4:	008383b3          	add	t2,t2,s0
   108e8:	012f8fb3          	add	t6,t6,s2
   108ec:	e3e2cce3          	blt	t0,t5,10724 <test+0x71c>
   108f0:	bb5ff06f          	j	104a4 <test+0x49c>
   108f4:	00261693          	slli	a3,a2,0x2
   108f8:	00d12623          	sw	a3,12(sp)
   108fc:	00c688b3          	add	a7,a3,a2
   10900:	00351313          	slli	t1,a0,0x3
   10904:	000c0813          	mv	a6,s8
   10908:	00000393          	li	t2,0
   1090c:	00012823          	sw	zero,16(sp)
   10910:	00100413          	li	s0,1
   10914:	00200093          	li	ra,2
   10918:	00300d93          	li	s11,3
   1091c:	00400913          	li	s2,4
   10920:	00500b13          	li	s6,5
   10924:	00600a93          	li	s5,6
   10928:	00700993          	li	s3,7
   1092c:	05912023          	sw	s9,64(sp)
   10930:	03c12c23          	sw	t3,56(sp)
   10934:	03d12e23          	sw	t4,60(sp)
   10938:	05812223          	sw	s8,68(sp)
   1093c:	00078693          	mv	a3,a5
   10940:	01012c03          	lw	s8,16(sp)
   10944:	00c12e03          	lw	t3,12(sp)
   10948:	01860cb3          	add	s9,a2,s8
   1094c:	00ce0eb3          	add	t4,t3,a2
   10950:	00ce87b3          	add	a5,t4,a2
   10954:	00cc8f33          	add	t5,s9,a2
   10958:	00c78733          	add	a4,a5,a2
   1095c:	00cf0fb3          	add	t6,t5,a2
   10960:	00e12a23          	sw	a4,20(sp)
   10964:	00f12e23          	sw	a5,28(sp)
   10968:	01f12c23          	sw	t6,24(sp)
   1096c:	00000713          	li	a4,0
   10970:	1cc05263          	blez	a2,10b34 <test+0xb2c>
   10974:	00060f93          	mv	t6,a2
   10978:	00c55463          	bge	a0,a2,10980 <test+0x978>
   1097c:	00050f93          	mv	t6,a0
   10980:	03412283          	lw	t0,52(sp)
   10984:	00000713          	li	a4,0
   10988:	f3000593          	li	a1,-208
   1098c:	005807b3          	add	a5,a6,t0
   10990:	02c12623          	sw	a2,44(sp)
   10994:	02a12823          	sw	a0,48(sp)
   10998:	03d12023          	sw	t4,32(sp)
   1099c:	03e12223          	sw	t5,36(sp)
   109a0:	03912423          	sw	s9,40(sp)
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
   109cc:	01012603          	lw	a2,16(sp)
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
   10a14:	02412c03          	lw	s8,36(sp)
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
   10a58:	00c12c03          	lw	s8,12(sp)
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
   10a8c:	02012603          	lw	a2,32(sp)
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
   10ac0:	01c12e83          	lw	t4,28(sp)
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
   10af4:	01412c03          	lw	s8,20(sp)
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
   10b28:	03012503          	lw	a0,48(sp)
   10b2c:	02c12603          	lw	a2,44(sp)
   10b30:	12a75463          	bge	a4,a0,10c58 <test+0xc50>
   10b34:	03812f83          	lw	t6,56(sp)
   10b38:	03c12283          	lw	t0,60(sp)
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
   10c58:	01812c83          	lw	s9,24(sp)
   10c5c:	01412f03          	lw	t5,20(sp)
   10c60:	008a2e03          	lw	t3,8(s4)
   10c64:	011c84b3          	add	s1,s9,a7
   10c68:	011f0eb3          	add	t4,t5,a7
   10c6c:	00838393          	addi	t2,t2,8
   10c70:	00912823          	sw	s1,16(sp)
   10c74:	01d12623          	sw	t4,12(sp)
   10c78:	00898993          	addi	s3,s3,8
   10c7c:	008a8a93          	addi	s5,s5,8
   10c80:	008b0b13          	addi	s6,s6,8
   10c84:	00890913          	addi	s2,s2,8 # 200008 <last_image+0x1ed710>
   10c88:	008d8d93          	addi	s11,s11,8
   10c8c:	00808093          	addi	ra,ra,8
   10c90:	00840413          	addi	s0,s0,8
   10c94:	00680833          	add	a6,a6,t1
   10c98:	cbc3c4e3          	blt	t2,t3,10940 <test+0x938>
   10c9c:	04012083          	lw	ra,64(sp)
   10ca0:	03812303          	lw	t1,56(sp)
   10ca4:	03c12383          	lw	t2,60(sp)
   10ca8:	04412403          	lw	s0,68(sp)
   10cac:	00040837          	lui	a6,0x40
   10cb0:	00068793          	mv	a5,a3
   10cb4:	000086b7          	lui	a3,0x8
   10cb8:	02ca0a13          	addi	s4,s4,44
   10cbc:	00d30e33          	add	t3,t1,a3
   10cc0:	00108c93          	addi	s9,ra,1
   10cc4:	01040c33          	add	s8,s0,a6
   10cc8:	41038eb3          	sub	t4,t2,a6
   10ccc:	00100693          	li	a3,1
   10cd0:	008a2f83          	lw	t6,8(s4)
   10cd4:	bf8ff06f          	j	100cc <test+0xc4>
   10cd8:	02812603          	lw	a2,40(sp)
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
   10d04:	01812603          	lw	a2,24(sp)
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
   10d88:	00020637          	lui	a2,0x20
   10d8c:	01462483          	lw	s1,20(a2) # 20014 <last_image+0xd71c>
   10d90:	000028b7          	lui	a7,0x2
   10d94:	70f88313          	addi	t1,a7,1807 # 270f <_start-0xd8f1>
   10d98:	fff48b93          	addi	s7,s1,-1
   10d9c:	097364e3          	bltu	t1,s7,11624 <test+0x161c>
   10da0:	434e5d37          	lui	s10,0x434e5
   10da4:	e00d0a13          	addi	s4,s10,-512 # 434e4e00 <last_image+0x434d2508>
   10da8:	00060e37          	lui	t3,0x60
   10dac:	00004eb7          	lui	t4,0x4
   10db0:	01462023          	sw	s4,0(a2)
   10db4:	01000937          	lui	s2,0x1000
   10db8:	00000f93          	li	t6,0
   10dbc:	fffe8c13          	addi	s8,t4,-1 # 3fff <_start-0xc001>
   10dc0:	001e0b93          	addi	s7,t3,1 # 60001 <last_image+0x4d709>
   10dc4:	000b0a13          	mv	s4,s6
   10dc8:	000016b7          	lui	a3,0x1
   10dcc:	006f0cb7          	lui	s9,0x6f0
   10dd0:	82068d93          	addi	s11,a3,-2016 # 820 <_start-0xf7e0>
   10dd4:	000c07b7          	lui	a5,0xc0
   10dd8:	01b90633          	add	a2,s2,s11
   10ddc:	02200513          	li	a0,34
   10de0:	08c78593          	addi	a1,a5,140 # c008c <last_image+0xad794>
   10de4:	46200813          	li	a6,1122
   10de8:	054ca023          	sw	s4,64(s9) # 6f0040 <last_image+0x6dd748>
   10dec:	00000413          	li	s0,0
   10df0:	fe060f13          	addi	t5,a2,-32
   10df4:	00058293          	mv	t0,a1
   10df8:	06040a63          	beqz	s0,10e6c <test+0xe64>
   10dfc:	c00f4083          	lbu	ra,-1024(t5) # 1ffc00 <last_image+0x1ed308>
   10e00:	000f4a83          	lbu	s5,0(t5)
   10e04:	800f4983          	lbu	s3,-2048(t5)
   10e08:	00809b13          	slli	s6,ra,0x8
   10e0c:	010a9713          	slli	a4,s5,0x10
   10e10:	00eb6f33          	or	t5,s6,a4
   10e14:	013f62b3          	or	t0,t5,s3
   10e18:	0055a023          	sw	t0,0(a1)
   10e1c:	be164383          	lbu	t2,-1055(a2)
   10e20:	fe164303          	lbu	t1,-31(a2)
   10e24:	fe160d13          	addi	s10,a2,-31
   10e28:	800d4883          	lbu	a7,-2048(s10)
   10e2c:	00839e13          	slli	t3,t2,0x8
   10e30:	01031e93          	slli	t4,t1,0x10
   10e34:	01de6cb3          	or	s9,t3,t4
   10e38:	011ce6b3          	or	a3,s9,a7
   10e3c:	00d5a223          	sw	a3,4(a1)
   10e40:	be264d83          	lbu	s11,-1054(a2)
   10e44:	fe264783          	lbu	a5,-30(a2)
   10e48:	801d4403          	lbu	s0,-2047(s10)
   10e4c:	008d9093          	slli	ra,s11,0x8
   10e50:	01079a93          	slli	s5,a5,0x10
   10e54:	0150e9b3          	or	s3,ra,s5
   10e58:	0089eb33          	or	s6,s3,s0
   10e5c:	0165a423          	sw	s6,8(a1)
   10e60:	fe360f13          	addi	t5,a2,-29
   10e64:	00c58293          	addi	t0,a1,12
   10e68:	08cf0863          	beq	t5,a2,10ef8 <test+0xef0>
   10e6c:	c00f4703          	lbu	a4,-1024(t5)
   10e70:	000f4383          	lbu	t2,0(t5)
   10e74:	800f4303          	lbu	t1,-2048(t5)
   10e78:	00871d13          	slli	s10,a4,0x8
   10e7c:	01039893          	slli	a7,t2,0x10
   10e80:	011d6e33          	or	t3,s10,a7
   10e84:	006e6eb3          	or	t4,t3,t1
   10e88:	01d2a023          	sw	t4,0(t0)
   10e8c:	c01f4c83          	lbu	s9,-1023(t5)
   10e90:	001f4683          	lbu	a3,1(t5)
   10e94:	801f4d83          	lbu	s11,-2047(t5)
   10e98:	008c9793          	slli	a5,s9,0x8
   10e9c:	01069413          	slli	s0,a3,0x10
   10ea0:	0087e0b3          	or	ra,a5,s0
   10ea4:	01b0eab3          	or	s5,ra,s11
   10ea8:	0152a223          	sw	s5,4(t0)
   10eac:	c02f4983          	lbu	s3,-1022(t5)
   10eb0:	002f4b03          	lbu	s6,2(t5)
   10eb4:	802f4383          	lbu	t2,-2046(t5)
   10eb8:	00899713          	slli	a4,s3,0x8
   10ebc:	010b1313          	slli	t1,s6,0x10
   10ec0:	00676d33          	or	s10,a4,t1
   10ec4:	007d68b3          	or	a7,s10,t2
   10ec8:	0112a423          	sw	a7,8(t0)
   10ecc:	c03f4e03          	lbu	t3,-1021(t5)
   10ed0:	003f4e83          	lbu	t4,3(t5)
   10ed4:	803f4c83          	lbu	s9,-2045(t5)
   10ed8:	008e1693          	slli	a3,t3,0x8
   10edc:	010e9d93          	slli	s11,t4,0x10
   10ee0:	01b6e7b3          	or	a5,a3,s11
   10ee4:	0197e433          	or	s0,a5,s9
   10ee8:	0082a623          	sw	s0,12(t0)
   10eec:	004f0f13          	addi	t5,t5,4
   10ef0:	01028293          	addi	t0,t0,16
   10ef4:	f6cf1ce3          	bne	t5,a2,10e6c <test+0xe64>
   10ef8:	02250513          	addi	a0,a0,34
   10efc:	08858593          	addi	a1,a1,136
   10f00:	020f0613          	addi	a2,t5,32
   10f04:	ef0514e3          	bne	a0,a6,10dec <test+0xde4>
   10f08:	000122b7          	lui	t0,0x12
   10f0c:	006f0f37          	lui	t5,0x6f0
   10f10:	27428813          	addi	a6,t0,628 # 12274 <layers>
   10f14:	000400b7          	lui	ra,0x40
   10f18:	044f0293          	addi	t0,t5,68 # 6f0044 <last_image+0x6dd74c>
   10f1c:	000f8e93          	mv	t4,t6
   10f20:	00048713          	mv	a4,s1
   10f24:	05012423          	sw	a6,72(sp)
   10f28:	04012e23          	sw	zero,92(sp)
   10f2c:	000509b7          	lui	s3,0x50
   10f30:	08112423          	sw	ra,136(sp)
   10f34:	001a0f13          	addi	t5,s4,1
   10f38:	000a0f93          	mv	t6,s4
   10f3c:	000b8493          	mv	s1,s7
   10f40:	00020bb7          	lui	s7,0x20
   10f44:	01dba223          	sw	t4,4(s7) # 20004 <last_image+0xd70c>
   10f48:	05c12a83          	lw	s5,92(sp)
   10f4c:	00020a37          	lui	s4,0x20
   10f50:	00600393          	li	t2,6
   10f54:	015f0b33          	add	s6,t5,s5
   10f58:	015a2423          	sw	s5,8(s4) # 20008 <last_image+0xd710>
   10f5c:	0162a023          	sw	s6,0(t0)
   10f60:	6c7a8ce3          	beq	s5,t2,11e38 <test+0x1e30>
   10f64:	04812083          	lw	ra,72(sp)
   10f68:	0000a503          	lw	a0,0(ra) # 40000 <last_image+0x2d708>
   10f6c:	0100a583          	lw	a1,16(ra)
   10f70:	00c0aa03          	lw	s4,12(ra)
   10f74:	0040ab83          	lw	s7,4(ra)
   10f78:	02b54ab3          	div	s5,a0,a1
   10f7c:	0080ab03          	lw	s6,8(ra)
   10f80:	07612823          	sw	s6,112(sp)
   10f84:	034a03b3          	mul	t2,s4,s4
   10f88:	09512e23          	sw	s5,156(sp)
   10f8c:	03738633          	mul	a2,t2,s7
   10f90:	035a8a33          	mul	s4,s5,s5
   10f94:	01f60e13          	addi	t3,a2,31
   10f98:	fe0e7c93          	andi	s9,t3,-32
   10f9c:	540a0463          	beqz	s4,114e4 <test+0x14dc>
   10fa0:	037503b3          	mul	t2,a0,s7
   10fa4:	07012d03          	lw	s10,112(sp)
   10fa8:	05c12303          	lw	t1,92(sp)
   10fac:	000147b7          	lui	a5,0x14
   10fb0:	fffd0d93          	addi	s11,s10,-1
   10fb4:	003dd413          	srli	s0,s11,0x3
   10fb8:	07b12c23          	sw	s11,120(sp)
   10fbc:	405e5d93          	srai	s11,t3,0x5
   10fc0:	006c9e13          	slli	t3,s9,0x6
   10fc4:	003c9c93          	slli	s9,s9,0x3
   10fc8:	00178813          	addi	a6,a5,1 # 14001 <last_image+0x1709>
   10fcc:	07912423          	sw	s9,104(sp)
   10fd0:	09c12c83          	lw	s9,156(sp)
   10fd4:	006d1a93          	slli	s5,s10,0x6
   10fd8:	00b31693          	slli	a3,t1,0xb
   10fdc:	00050893          	mv	a7,a0
   10fe0:	000b0d37          	lui	s10,0xb0
   10fe4:	01040533          	add	a0,s0,a6
   10fe8:	01a687b3          	add	a5,a3,s10
   10fec:	01231593          	slli	a1,t1,0x12
   10ff0:	002006b7          	lui	a3,0x200
   10ff4:	00080337          	lui	t1,0x80
   10ff8:	00351513          	slli	a0,a0,0x3
   10ffc:	80001637          	lui	a2,0x80001
   11000:	3c8c0837          	lui	a6,0x3c8c0
   11004:	00080b37          	lui	s6,0x80
   11008:	000fd0b7          	lui	ra,0xfd
   1100c:	00d585b3          	add	a1,a1,a3
   11010:	00400d37          	lui	s10,0x400
   11014:	fffc8693          	addi	a3,s9,-1
   11018:	008b0b13          	addi	s6,s6,8 # 80008 <last_image+0x6d710>
   1101c:	0bc12023          	sw	t3,160(sp)
   11020:	0af12223          	sw	a5,164(sp)
   11024:	fffa8e13          	addi	t3,s5,-1
   11028:	fffb8793          	addi	a5,s7,-1
   1102c:	06a12223          	sw	a0,100(sp)
   11030:	a0060613          	addi	a2,a2,-1536 # 80000a00 <last_image+0x7ffee108>
   11034:	05f30513          	addi	a0,t1,95 # 8005f <last_image+0x6d767>
   11038:	00480813          	addi	a6,a6,4 # 3c8c0004 <last_image+0x3c8ad70c>
   1103c:	00010337          	lui	t1,0x10
   11040:	05d08093          	addi	ra,ra,93 # fd05d <last_image+0xea765>
   11044:	0ab12423          	sw	a1,168(sp)
   11048:	07c12e23          	sw	t3,124(sp)
   1104c:	07a12a23          	sw	s10,116(sp)
   11050:	fff30c93          	addi	s9,t1,-1 # ffff <_start-0x1>
   11054:	0b512623          	sw	s5,172(sp)
   11058:	00098313          	mv	t1,s3
   1105c:	0d312223          	sw	s3,196(sp)
   11060:	0b412823          	sw	s4,176(sp)
   11064:	000b8d13          	mv	s10,s7
   11068:	00048993          	mv	s3,s1
   1106c:	04000593          	li	a1,64
   11070:	000b0493          	mv	s1,s6
   11074:	00000e13          	li	t3,0
   11078:	000d8b13          	mv	s6,s11
   1107c:	07012623          	sw	a6,108(sp)
   11080:	02f12823          	sw	a5,48(sp)
   11084:	02d12a23          	sw	a3,52(sp)
   11088:	00112823          	sw	ra,16(sp)
   1108c:	0bd12a23          	sw	t4,180(sp)
   11090:	0ae12c23          	sw	a4,184(sp)
   11094:	0bf12e23          	sw	t6,188(sp)
   11098:	0d212023          	sw	s2,192(sp)
   1109c:	0c512423          	sw	t0,200(sp)
   110a0:	00038a93          	mv	s5,t2
   110a4:	0de12623          	sw	t5,204(sp)
   110a8:	00060a13          	mv	s4,a2
   110ac:	00050b93          	mv	s7,a0
   110b0:	00088d93          	mv	s11,a7
   110b4:	05c12903          	lw	s2,92(sp)
   110b8:	7e090063          	beqz	s2,11898 <test+0x1890>
   110bc:	00600713          	li	a4,6
   110c0:	0ae908e3          	beq	s2,a4,11970 <test+0x1968>
   110c4:	0330000f          	fence	rw,rw
   110c8:	07012f03          	lw	t5,112(sp)
   110cc:	3de05863          	blez	t5,1149c <test+0x1494>
   110d0:	09c12683          	lw	a3,156(sp)
   110d4:	04000913          	li	s2,64
   110d8:	0a812083          	lw	ra,168(sp)
   110dc:	02d94833          	div	a6,s2,a3
   110e0:	0a412f83          	lw	t6,164(sp)
   110e4:	000a03b7          	lui	t2,0xa0
   110e8:	407308b3          	sub	a7,t1,t2
   110ec:	08b12c23          	sw	a1,152(sp)
   110f0:	000b8593          	mv	a1,s7
   110f4:	04712023          	sw	t2,64(sp)
   110f8:	04112223          	sw	ra,68(sp)
   110fc:	03f12e23          	sw	t6,60(sp)
   11100:	000a8b93          	mv	s7,s5
   11104:	00f00913          	li	s2,15
   11108:	000d0a93          	mv	s5,s10
   1110c:	09112023          	sw	a7,128(sp)
   11110:	00048d13          	mv	s10,s1
   11114:	800017b7          	lui	a5,0x80001
   11118:	00001f37          	lui	t5,0x1
   1111c:	00800f93          	li	t6,8
   11120:	0ff00413          	li	s0,255
   11124:	00700093          	li	ra,7
   11128:	00100393          	li	t2,1
   1112c:	10000293          	li	t0,256
   11130:	08612823          	sw	t1,144(sp)
   11134:	09c12a23          	sw	t3,148(sp)
   11138:	00058493          	mv	s1,a1
   1113c:	02de4733          	div	a4,t3,a3
   11140:	fff80e93          	addi	t4,a6,-1
   11144:	03d12623          	sw	t4,44(sp)
   11148:	08e12623          	sw	a4,140(sp)
   1114c:	04812e03          	lw	t3,72(sp)
   11150:	05c12683          	lw	a3,92(sp)
   11154:	00600613          	li	a2,6
   11158:	024e2303          	lw	t1,36(t3)
   1115c:	ffe30513          	addi	a0,t1,-2
   11160:	02a12c23          	sw	a0,56(sp)
   11164:	6cc68e63          	beq	a3,a2,11840 <test+0x1838>
   11168:	08012583          	lw	a1,128(sp)
   1116c:	04012e03          	lw	t3,64(sp)
   11170:	01c58333          	add	t1,a1,t3
   11174:	04612c23          	sw	t1,88(sp)
   11178:	6a069263          	bnez	a3,1181c <test+0x1814>
   1117c:	07812603          	lw	a2,120(sp)
   11180:	07c12503          	lw	a0,124(sp)
   11184:	07012683          	lw	a3,112(sp)
   11188:	04c12a23          	sw	a2,84(sp)
   1118c:	04a12823          	sw	a0,80(sp)
   11190:	04d12623          	sw	a3,76(sp)
   11194:	00012623          	sw	zero,12(sp)
   11198:	04812583          	lw	a1,72(sp)
   1119c:	06c12e03          	lw	t3,108(sp)
   111a0:	0105a703          	lw	a4,16(a1)
   111a4:	0145a503          	lw	a0,20(a1)
   111a8:	01ca2023          	sw	t3,0(s4)
   111ac:	11605c63          	blez	s6,112c4 <test+0x12bc>
   111b0:	00c12303          	lw	t1,12(sp)
   111b4:	48031063          	bnez	t1,11634 <test+0x162c>
   111b8:	01b12623          	sw	s11,12(sp)
   111bc:	07412583          	lw	a1,116(sp)
   111c0:	04412603          	lw	a2,68(sp)
   111c4:	01012d83          	lw	s11,16(sp)
   111c8:	00001537          	lui	a0,0x1
   111cc:	000fce37          	lui	t3,0xfc
   111d0:	000fd337          	lui	t1,0xfd
   111d4:	3c8c08b7          	lui	a7,0x3c8c0
   111d8:	00000693          	li	a3,0
   111dc:	01f00713          	li	a4,31
   111e0:	00300e93          	li	t4,3
   111e4:	80050813          	addi	a6,a0,-2048 # 800 <_start-0xf800>
   111e8:	09fe0e13          	addi	t3,t3,159 # fc09f <last_image+0xe97a7>
   111ec:	09d30313          	addi	t1,t1,157 # fd09d <last_image+0xea7a5>
   111f0:	20488893          	addi	a7,a7,516 # 3c8c0204 <last_image+0x3c8ad90c>
   111f4:	03e7aa23          	sw	t5,52(a5) # 80001034 <last_image+0x7ffee73c>
   111f8:	0207ac23          	sw	zero,56(a5)
   111fc:	0387ae23          	sw	s8,60(a5)
   11200:	0407ae23          	sw	zero,92(a5)
   11204:	04e7a223          	sw	a4,68(a5)
   11208:	05f7a023          	sw	t6,64(a5)
   1120c:	0487a423          	sw	s0,72(a5)
   11210:	0607a023          	sw	zero,96(a5)
   11214:	0017aa23          	sw	ra,20(a5)
   11218:	0277a023          	sw	t2,32(a5)
   1121c:	0287a823          	sw	s0,48(a5)
   11220:	0607a223          	sw	zero,100(a5)
   11224:	01a7a823          	sw	s10,16(a5)
   11228:	0657a423          	sw	t0,104(a5)
   1122c:	0497a623          	sw	s1,76(a5)
   11230:	0277a023          	sw	t2,32(a5)
   11234:	0087aa23          	sw	s0,20(a5)
   11238:	0287a823          	sw	s0,48(a5)
   1123c:	0607a223          	sw	zero,100(a5)
   11240:	00c7a823          	sw	a2,16(a5)
   11244:	05b7a623          	sw	s11,76(a5)
   11248:	013a2023          	sw	s3,0(s4)
   1124c:	03e7aa23          	sw	t5,52(a5)
   11250:	03d7ac23          	sw	t4,56(a5)
   11254:	0387ae23          	sw	s8,60(a5)
   11258:	0407ae23          	sw	zero,92(a5)
   1125c:	0457a023          	sw	t0,64(a5)
   11260:	0527a223          	sw	s2,68(a5)
   11264:	0597a423          	sw	s9,72(a5)
   11268:	0607a023          	sw	zero,96(a5)
   1126c:	00e7aa23          	sw	a4,20(a5)
   11270:	0277a023          	sw	t2,32(a5)
   11274:	02e7a823          	sw	a4,48(a5)
   11278:	01800513          	li	a0,24
   1127c:	0607a223          	sw	zero,100(a5)
   11280:	00a7a823          	sw	a0,16(a5)
   11284:	0707a423          	sw	a6,104(a5)
   11288:	05c7a623          	sw	t3,76(a5)
   1128c:	0277a023          	sw	t2,32(a5)
   11290:	7ff00513          	li	a0,2047
   11294:	00a7aa23          	sw	a0,20(a5)
   11298:	02a7a823          	sw	a0,48(a5)
   1129c:	0607a223          	sw	zero,100(a5)
   112a0:	00b7a823          	sw	a1,16(a5)
   112a4:	0467a623          	sw	t1,76(a5)
   112a8:	013a2023          	sw	s3,0(s4)
   112ac:	011a2023          	sw	a7,0(s4)
   112b0:	00168693          	addi	a3,a3,1 # 200001 <last_image+0x1ed709>
   112b4:	010585b3          	add	a1,a1,a6
   112b8:	10060613          	addi	a2,a2,256
   112bc:	f2db1ce3          	bne	s6,a3,111f4 <test+0x11ec>
   112c0:	00c12d83          	lw	s11,12(sp)
   112c4:	03e7aa23          	sw	t5,52(a5)
   112c8:	0207ac23          	sw	zero,56(a5)
   112cc:	0387ae23          	sw	s8,60(a5)
   112d0:	0407ae23          	sw	zero,92(a5)
   112d4:	00500e93          	li	t4,5
   112d8:	05d7a223          	sw	t4,68(a5)
   112dc:	05f7a023          	sw	t6,64(a5)
   112e0:	0487a423          	sw	s0,72(a5)
   112e4:	0607a023          	sw	zero,96(a5)
   112e8:	0017aa23          	sw	ra,20(a5)
   112ec:	0277a023          	sw	t2,32(a5)
   112f0:	0287a823          	sw	s0,48(a5)
   112f4:	0607a223          	sw	zero,100(a5)
   112f8:	01a7a823          	sw	s10,16(a5)
   112fc:	00080737          	lui	a4,0x80
   11300:	03000813          	li	a6,48
   11304:	0707a423          	sw	a6,104(a5)
   11308:	07f70e13          	addi	t3,a4,127 # 8007f <last_image+0x6d787>
   1130c:	05c7a623          	sw	t3,76(a5)
   11310:	0277a023          	sw	t2,32(a5)
   11314:	02f00313          	li	t1,47
   11318:	0067aa23          	sw	t1,20(a5)
   1131c:	0267a823          	sw	t1,48(a5)
   11320:	0607a223          	sw	zero,100(a5)
   11324:	03c12883          	lw	a7,60(sp)
   11328:	000fd6b7          	lui	a3,0xfd
   1132c:	07d68593          	addi	a1,a3,125 # fd07d <last_image+0xea785>
   11330:	0018d513          	srli	a0,a7,0x1
   11334:	00a7a823          	sw	a0,16(a5)
   11338:	04b7a623          	sw	a1,76(a5)
   1133c:	3c8c2637          	lui	a2,0x3c8c2
   11340:	013a2023          	sw	s3,0(s4)
   11344:	20460813          	addi	a6,a2,516 # 3c8c2204 <last_image+0x3c8af90c>
   11348:	3c8c3737          	lui	a4,0x3c8c3
   1134c:	010a2023          	sw	a6,0(s4)
   11350:	90470e13          	addi	t3,a4,-1788 # 3c8c2904 <last_image+0x3c8b000c>
   11354:	3c8c3337          	lui	t1,0x3c8c3
   11358:	01ca2023          	sw	t3,0(s4)
   1135c:	b0430893          	addi	a7,t1,-1276 # 3c8c2b04 <last_image+0x3c8b020c>
   11360:	3c8c3537          	lui	a0,0x3c8c3
   11364:	011a2023          	sw	a7,0(s4)
   11368:	d0450693          	addi	a3,a0,-764 # 3c8c2d04 <last_image+0x3c8b040c>
   1136c:	00da2023          	sw	a3,0(s4)
   11370:	03812603          	lw	a2,56(sp)
   11374:	00400593          	li	a1,4
   11378:	4eb60863          	beq	a2,a1,11868 <test+0x1860>
   1137c:	51d60663          	beq	a2,t4,11888 <test+0x1880>
   11380:	00600e93          	li	t4,6
   11384:	4fd60a63          	beq	a2,t4,11878 <test+0x1870>
   11388:	00161863          	bne	a2,ra,11398 <test+0x1390>
   1138c:	3c8c5837          	lui	a6,0x3c8c5
   11390:	90480713          	addi	a4,a6,-1788 # 3c8c4904 <last_image+0x3c8b200c>
   11394:	00ea2023          	sw	a4,0(s4)
   11398:	3c8c5eb7          	lui	t4,0x3c8c5
   1139c:	c04e8693          	addi	a3,t4,-1020 # 3c8c4c04 <last_image+0x3c8b230c>
   113a0:	3c8c5837          	lui	a6,0x3c8c5
   113a4:	00da2023          	sw	a3,0(s4)
   113a8:	00480713          	addi	a4,a6,4 # 3c8c5004 <last_image+0x3c8b270c>
   113ac:	00ea2023          	sw	a4,0(s4)
   113b0:	04c12e03          	lw	t3,76(sp)
   113b4:	03f00313          	li	t1,63
   113b8:	000fd637          	lui	a2,0xfd
   113bc:	05c7a023          	sw	t3,64(a5)
   113c0:	0467a223          	sw	t1,68(a5)
   113c4:	05012883          	lw	a7,80(sp)
   113c8:	20000e93          	li	t4,512
   113cc:	09f60693          	addi	a3,a2,159 # fd09f <last_image+0xea7a7>
   113d0:	0517a423          	sw	a7,72(a5)
   113d4:	0607a023          	sw	zero,96(a5)
   113d8:	0277a023          	sw	t2,32(a5)
   113dc:	0017aa23          	sw	ra,20(a5)
   113e0:	05412503          	lw	a0,84(sp)
   113e4:	00300813          	li	a6,3
   113e8:	000fc737          	lui	a4,0xfc
   113ec:	02a7a823          	sw	a0,48(a5)
   113f0:	0607a223          	sw	zero,100(a5)
   113f4:	05812583          	lw	a1,88(sp)
   113f8:	09d70e13          	addi	t3,a4,157 # fc09d <last_image+0xe97a5>
   113fc:	07800313          	li	t1,120
   11400:	00b7a823          	sw	a1,16(a5)
   11404:	07d7a423          	sw	t4,104(a5)
   11408:	04d7a623          	sw	a3,76(a5)
   1140c:	03e7aa23          	sw	t5,52(a5)
   11410:	0307ac23          	sw	a6,56(a5)
   11414:	0387ae23          	sw	s8,60(a5)
   11418:	0407ae23          	sw	zero,92(a5)
   1141c:	0457a023          	sw	t0,64(a5)
   11420:	0527a223          	sw	s2,68(a5)
   11424:	0597a423          	sw	s9,72(a5)
   11428:	0607a023          	sw	zero,96(a5)
   1142c:	0017aa23          	sw	ra,20(a5)
   11430:	0277a023          	sw	t2,32(a5)
   11434:	0217a823          	sw	ra,48(a5)
   11438:	0607a223          	sw	zero,100(a5)
   1143c:	0007a823          	sw	zero,16(a5)
   11440:	05c7a623          	sw	t3,76(a5)
   11444:	013a2023          	sw	s3,0(s4)
   11448:	006a2023          	sw	t1,0(s4)
   1144c:	04012883          	lw	a7,64(sp)
   11450:	03c12583          	lw	a1,60(sp)
   11454:	04412e83          	lw	t4,68(sp)
   11458:	06812683          	lw	a3,104(sp)
   1145c:	06412703          	lw	a4,100(sp)
   11460:	00888513          	addi	a0,a7,8
   11464:	06058613          	addi	a2,a1,96
   11468:	00de8833          	add	a6,t4,a3
   1146c:	04a12023          	sw	a0,64(sp)
   11470:	02c12e23          	sw	a2,60(sp)
   11474:	05012223          	sw	a6,68(sp)
   11478:	cca71ae3          	bne	a4,a0,1114c <test+0x1144>
   1147c:	09012303          	lw	t1,144(sp)
   11480:	09412e03          	lw	t3,148(sp)
   11484:	09812583          	lw	a1,152(sp)
   11488:	00048913          	mv	s2,s1
   1148c:	000d0493          	mv	s1,s10
   11490:	000a8d13          	mv	s10,s5
   11494:	000b8a93          	mv	s5,s7
   11498:	00090b93          	mv	s7,s2
   1149c:	07412783          	lw	a5,116(sp)
   114a0:	0a012f03          	lw	t5,160(sp)
   114a4:	0ac12403          	lw	s0,172(sp)
   114a8:	0b012083          	lw	ra,176(sp)
   114ac:	01e78fb3          	add	t6,a5,t5
   114b0:	040e0e13          	addi	t3,t3,64
   114b4:	07f12a23          	sw	t6,116(sp)
   114b8:	04058593          	addi	a1,a1,64
   114bc:	00830333          	add	t1,t1,s0
   114c0:	be1e4ae3          	blt	t3,ra,110b4 <test+0x10ac>
   114c4:	00098493          	mv	s1,s3
   114c8:	0b412e83          	lw	t4,180(sp)
   114cc:	0b812703          	lw	a4,184(sp)
   114d0:	0bc12f83          	lw	t6,188(sp)
   114d4:	0c012903          	lw	s2,192(sp)
   114d8:	0c812283          	lw	t0,200(sp)
   114dc:	0cc12f03          	lw	t5,204(sp)
   114e0:	0c412983          	lw	s3,196(sp)
   114e4:	00100513          	li	a0,1
   114e8:	01e12e23          	sw	t5,28(sp)
   114ec:	00512c23          	sw	t0,24(sp)
   114f0:	01f12a23          	sw	t6,20(sp)
   114f4:	00e12823          	sw	a4,16(sp)
   114f8:	01d12623          	sw	t4,12(sp)
   114fc:	00001097          	auipc	ra,0x1
   11500:	d58080e7          	jalr	-680(ra) # 12254 <ztaJobDone>
   11504:	00c12e83          	lw	t4,12(sp)
   11508:	01012703          	lw	a4,16(sp)
   1150c:	01412f83          	lw	t6,20(sp)
   11510:	01812583          	lw	a1,24(sp)
   11514:	01c12f03          	lw	t5,28(sp)
   11518:	0007acb7          	lui	s9,0x7a
   1151c:	80002a37          	lui	s4,0x80002
   11520:	80001b37          	lui	s6,0x80001
   11524:	800033b7          	lui	t2,0x80003
   11528:	800012b7          	lui	t0,0x80001
   1152c:	120c8813          	addi	a6,s9,288 # 7a120 <last_image+0x67828>
   11530:	800a0d93          	addi	s11,s4,-2048 # 80001800 <last_image+0x7ffeef08>
   11534:	600b0613          	addi	a2,s6,1536 # 80001600 <last_image+0x7ffeed08>
   11538:	20038693          	addi	a3,t2,512 # 80003200 <last_image+0x7fff0908>
   1153c:	40028e13          	addi	t3,t0,1024 # 80001400 <last_image+0x7ffeeb08>
   11540:	00100513          	li	a0,1
   11544:	000da883          	lw	a7,0(s11)
   11548:	00088a63          	beqz	a7,1155c <test+0x1554>
   1154c:	00062883          	lw	a7,0(a2)
   11550:	0006ad03          	lw	s10,0(a3)
   11554:	000e2303          	lw	t1,0(t3)
   11558:	68ad0263          	beq	s10,a0,11bdc <test+0x1bd4>
   1155c:	000da303          	lw	t1,0(s11)
   11560:	fff80813          	addi	a6,a6,-1
   11564:	00030a63          	beqz	t1,11578 <test+0x1570>
   11568:	00062883          	lw	a7,0(a2)
   1156c:	0006aa83          	lw	s5,0(a3)
   11570:	000e2303          	lw	t1,0(t3)
   11574:	66aa8463          	beq	s5,a0,11bdc <test+0x1bd4>
   11578:	000dab83          	lw	s7,0(s11)
   1157c:	000b8a63          	beqz	s7,11590 <test+0x1588>
   11580:	00062883          	lw	a7,0(a2)
   11584:	0006a783          	lw	a5,0(a3)
   11588:	000e2303          	lw	t1,0(t3)
   1158c:	64a78863          	beq	a5,a0,11bdc <test+0x1bd4>
   11590:	000da403          	lw	s0,0(s11)
   11594:	00040a63          	beqz	s0,115a8 <test+0x15a0>
   11598:	00062883          	lw	a7,0(a2)
   1159c:	0006a083          	lw	ra,0(a3)
   115a0:	000e2303          	lw	t1,0(t3)
   115a4:	62a08c63          	beq	ra,a0,11bdc <test+0x1bd4>
   115a8:	000dac83          	lw	s9,0(s11)
   115ac:	000c8a63          	beqz	s9,115c0 <test+0x15b8>
   115b0:	00062883          	lw	a7,0(a2)
   115b4:	0006aa03          	lw	s4,0(a3)
   115b8:	000e2303          	lw	t1,0(t3)
   115bc:	62aa0063          	beq	s4,a0,11bdc <test+0x1bd4>
   115c0:	000dab03          	lw	s6,0(s11)
   115c4:	000b0a63          	beqz	s6,115d8 <test+0x15d0>
   115c8:	00062883          	lw	a7,0(a2)
   115cc:	0006a383          	lw	t2,0(a3)
   115d0:	000e2303          	lw	t1,0(t3)
   115d4:	60a38463          	beq	t2,a0,11bdc <test+0x1bd4>
   115d8:	000da283          	lw	t0,0(s11)
   115dc:	00028a63          	beqz	t0,115f0 <test+0x15e8>
   115e0:	00062883          	lw	a7,0(a2)
   115e4:	0006a883          	lw	a7,0(a3)
   115e8:	000e2303          	lw	t1,0(t3)
   115ec:	5ea88863          	beq	a7,a0,11bdc <test+0x1bd4>
   115f0:	000dad03          	lw	s10,0(s11)
   115f4:	000d0a63          	beqz	s10,11608 <test+0x1600>
   115f8:	00062883          	lw	a7,0(a2)
   115fc:	0006aa83          	lw	s5,0(a3)
   11600:	000e2303          	lw	t1,0(t3)
   11604:	5caa8c63          	beq	s5,a0,11bdc <test+0x1bd4>
   11608:	ff980813          	addi	a6,a6,-7
   1160c:	f2081ce3          	bnez	a6,11544 <test+0x153c>
   11610:	dead0c37          	lui	s8,0xdead0
   11614:	001c0993          	addi	s3,s8,1 # dead0001 <last_image+0xdeabd709>
   11618:	00020937          	lui	s2,0x20
   1161c:	01392023          	sw	s3,0(s2) # 20000 <last_image+0xd708>
   11620:	0000006f          	j	11620 <test+0x1618>
   11624:	bad00c37          	lui	s8,0xbad00
   11628:	002c0f13          	addi	t5,s8,2 # bad00002 <last_image+0xbaced70a>
   1162c:	01e62023          	sw	t5,0(a2)
   11630:	0000006f          	j	11630 <test+0x1628>
   11634:	08c12603          	lw	a2,140(sp)
   11638:	03770e33          	mul	t3,a4,s7
   1163c:	fff70813          	addi	a6,a4,-1
   11640:	000015b7          	lui	a1,0x1
   11644:	000fceb7          	lui	t4,0xfc
   11648:	00183893          	seqz	a7,a6
   1164c:	41100333          	neg	t1,a7
   11650:	07112023          	sw	a7,96(sp)
   11654:	08612223          	sw	t1,132(sp)
   11658:	04412883          	lw	a7,68(sp)
   1165c:	00000813          	li	a6,0
   11660:	02c706b3          	mul	a3,a4,a2
   11664:	01c12c23          	sw	t3,24(sp)
   11668:	00000613          	li	a2,0
   1166c:	03570733          	mul	a4,a4,s5
   11670:	40a68e33          	sub	t3,a3,a0
   11674:	80058693          	addi	a3,a1,-2048 # 800 <_start-0xf800>
   11678:	09fe8593          	addi	a1,t4,159 # fc09f <last_image+0xe97a7>
   1167c:	02b12023          	sw	a1,32(sp)
   11680:	000fdeb7          	lui	t4,0xfd
   11684:	3c8c05b7          	lui	a1,0x3c8c0
   11688:	00d12e23          	sw	a3,28(sp)
   1168c:	09de8693          	addi	a3,t4,157 # fd09d <last_image+0xea7a5>
   11690:	20458e93          	addi	t4,a1,516 # 3c8c0204 <last_image+0x3c8ad90c>
   11694:	01f00513          	li	a0,31
   11698:	02d12223          	sw	a3,36(sp)
   1169c:	03d12423          	sw	t4,40(sp)
   116a0:	00e12a23          	sw	a4,20(sp)
   116a4:	0100006f          	j	116b4 <test+0x16ac>
   116a8:	02812683          	lw	a3,40(sp)
   116ac:	00da2023          	sw	a3,0(s4)
   116b0:	c10b0ae3          	beq	s6,a6,112c4 <test+0x12bc>
   116b4:	03e7aa23          	sw	t5,52(a5)
   116b8:	0207ac23          	sw	zero,56(a5)
   116bc:	0387ae23          	sw	s8,60(a5)
   116c0:	0407ae23          	sw	zero,92(a5)
   116c4:	04a7a223          	sw	a0,68(a5)
   116c8:	05f7a023          	sw	t6,64(a5)
   116cc:	0487a423          	sw	s0,72(a5)
   116d0:	0607a023          	sw	zero,96(a5)
   116d4:	0017aa23          	sw	ra,20(a5)
   116d8:	0277a023          	sw	t2,32(a5)
   116dc:	0287a823          	sw	s0,48(a5)
   116e0:	0607a223          	sw	zero,100(a5)
   116e4:	01a7a823          	sw	s10,16(a5)
   116e8:	0657a423          	sw	t0,104(a5)
   116ec:	0497a623          	sw	s1,76(a5)
   116f0:	0277a023          	sw	t2,32(a5)
   116f4:	0087aa23          	sw	s0,20(a5)
   116f8:	0287a823          	sw	s0,48(a5)
   116fc:	0607a223          	sw	zero,100(a5)
   11700:	0117a823          	sw	a7,16(a5)
   11704:	01012683          	lw	a3,16(sp)
   11708:	00300593          	li	a1,3
   1170c:	01800713          	li	a4,24
   11710:	04d7a623          	sw	a3,76(a5)
   11714:	013a2023          	sw	s3,0(s4)
   11718:	03e7aa23          	sw	t5,52(a5)
   1171c:	02b7ac23          	sw	a1,56(a5)
   11720:	0387ae23          	sw	s8,60(a5)
   11724:	0407ae23          	sw	zero,92(a5)
   11728:	0457a023          	sw	t0,64(a5)
   1172c:	0527a223          	sw	s2,68(a5)
   11730:	0597a423          	sw	s9,72(a5)
   11734:	0607a023          	sw	zero,96(a5)
   11738:	00a7aa23          	sw	a0,20(a5)
   1173c:	0277a023          	sw	t2,32(a5)
   11740:	02a7a823          	sw	a0,48(a5)
   11744:	0607a223          	sw	zero,100(a5)
   11748:	00e7a823          	sw	a4,16(a5)
   1174c:	41cd8eb3          	sub	t4,s11,t3
   11750:	037e85b3          	mul	a1,t4,s7
   11754:	01c12e83          	lw	t4,28(sp)
   11758:	406d86b3          	sub	a3,s11,t1
   1175c:	00180813          	addi	a6,a6,1
   11760:	07d7a423          	sw	t4,104(a5)
   11764:	02012e83          	lw	t4,32(sp)
   11768:	10088893          	addi	a7,a7,256
   1176c:	05d7a623          	sw	t4,76(a5)
   11770:	01812e83          	lw	t4,24(sp)
   11774:	03cb8733          	mul	a4,s7,t3
   11778:	fff58593          	addi	a1,a1,-1
   1177c:	03d7aa23          	sw	t4,52(a5)
   11780:	02c12e83          	lw	t4,44(sp)
   11784:	03d7ac23          	sw	t4,56(a5)
   11788:	02b7ae23          	sw	a1,60(a5)
   1178c:	03012e83          	lw	t4,48(sp)
   11790:	04e7ae23          	sw	a4,92(a5)
   11794:	01412583          	lw	a1,20(sp)
   11798:	035686b3          	mul	a3,a3,s5
   1179c:	40ce8eb3          	sub	t4,t4,a2
   117a0:	04b7a023          	sw	a1,64(a5)
   117a4:	03412583          	lw	a1,52(sp)
   117a8:	04b7a223          	sw	a1,68(a5)
   117ac:	026a85b3          	mul	a1,s5,t1
   117b0:	fff68693          	addi	a3,a3,-1
   117b4:	04d7a423          	sw	a3,72(a5)
   117b8:	06b7a023          	sw	a1,96(a5)
   117bc:	0277a023          	sw	t2,32(a5)
   117c0:	00a7aa23          	sw	a0,20(a5)
   117c4:	03d7a823          	sw	t4,48(a5)
   117c8:	06c7a223          	sw	a2,100(a5)
   117cc:	00b70733          	add	a4,a4,a1
   117d0:	00c12583          	lw	a1,12(sp)
   117d4:	00c70eb3          	add	t4,a4,a2
   117d8:	02060613          	addi	a2,a2,32
   117dc:	00be86b3          	add	a3,t4,a1
   117e0:	00d7a823          	sw	a3,16(a5)
   117e4:	0607a823          	sw	zero,112(a5)
   117e8:	02412703          	lw	a4,36(sp)
   117ec:	04e7a623          	sw	a4,76(a5)
   117f0:	013a2023          	sw	s3,0(s4)
   117f4:	eaca9ae3          	bne	s5,a2,116a8 <test+0x16a0>
   117f8:	06012603          	lw	a2,96(sp)
   117fc:	00130313          	addi	t1,t1,1
   11800:	00163e93          	seqz	t4,a2
   11804:	002e8593          	addi	a1,t4,2
   11808:	00000613          	li	a2,0
   1180c:	e8659ee3          	bne	a1,t1,116a8 <test+0x16a0>
   11810:	08412303          	lw	t1,132(sp)
   11814:	001e0e13          	addi	t3,t3,1
   11818:	e91ff06f          	j	116a8 <test+0x16a0>
   1181c:	08812803          	lw	a6,136(sp)
   11820:	07812883          	lw	a7,120(sp)
   11824:	07c12703          	lw	a4,124(sp)
   11828:	07012e83          	lw	t4,112(sp)
   1182c:	01012623          	sw	a6,12(sp)
   11830:	05112a23          	sw	a7,84(sp)
   11834:	04e12823          	sw	a4,80(sp)
   11838:	05d12623          	sw	t4,76(sp)
   1183c:	95dff06f          	j	11198 <test+0x1190>
   11840:	04012803          	lw	a6,64(sp)
   11844:	00f00893          	li	a7,15
   11848:	3ff00713          	li	a4,1023
   1184c:	01000e93          	li	t4,16
   11850:	05012c23          	sw	a6,88(sp)
   11854:	05112a23          	sw	a7,84(sp)
   11858:	04e12823          	sw	a4,80(sp)
   1185c:	05d12623          	sw	t4,76(sp)
   11860:	00012623          	sw	zero,12(sp)
   11864:	935ff06f          	j	11198 <test+0x1190>
   11868:	3c8c45b7          	lui	a1,0x3c8c4
   1186c:	30458613          	addi	a2,a1,772 # 3c8c4304 <last_image+0x3c8b1a0c>
   11870:	00ca2023          	sw	a2,0(s4)
   11874:	b25ff06f          	j	11398 <test+0x1390>
   11878:	3c8c4e37          	lui	t3,0x3c8c4
   1187c:	704e0313          	addi	t1,t3,1796 # 3c8c4704 <last_image+0x3c8b1e0c>
   11880:	006a2023          	sw	t1,0(s4)
   11884:	b15ff06f          	j	11398 <test+0x1390>
   11888:	3c8c48b7          	lui	a7,0x3c8c4
   1188c:	50488513          	addi	a0,a7,1284 # 3c8c4504 <last_image+0x3c8b1c0c>
   11890:	00aa2023          	sw	a0,0(s4)
   11894:	b05ff06f          	j	11398 <test+0x1390>
   11898:	07412783          	lw	a5,116(sp)
   1189c:	000e0513          	mv	a0,t3
   118a0:	000c0f37          	lui	t5,0xc0
   118a4:	ffff0937          	lui	s2,0xffff0
   118a8:	40555813          	srai	a6,a0,0x5
   118ac:	00481713          	slli	a4,a6,0x4
   118b0:	010708b3          	add	a7,a4,a6
   118b4:	01f57e93          	andi	t4,a0,31
   118b8:	00189613          	slli	a2,a7,0x1
   118bc:	01d602b3          	add	t0,a2,t4
   118c0:	00229393          	slli	t2,t0,0x2
   118c4:	007f0433          	add	s0,t5,t2
   118c8:	00442083          	lw	ra,4(s0)
   118cc:	00842683          	lw	a3,8(s0)
   118d0:	00042f83          	lw	t6,0(s0)
   118d4:	01809813          	slli	a6,ra,0x18
   118d8:	0080d713          	srli	a4,ra,0x8
   118dc:	01069893          	slli	a7,a3,0x10
   118e0:	010feeb3          	or	t4,t6,a6
   118e4:	01176633          	or	a2,a4,a7
   118e8:	01d7a023          	sw	t4,0(a5)
   118ec:	00c7a223          	sw	a2,4(a5)
   118f0:	08c42383          	lw	t2,140(s0)
   118f4:	09042f83          	lw	t6,144(s0)
   118f8:	08842283          	lw	t0,136(s0)
   118fc:	01839093          	slli	ra,t2,0x18
   11900:	0083d813          	srli	a6,t2,0x8
   11904:	010f9713          	slli	a4,t6,0x10
   11908:	0012e8b3          	or	a7,t0,ra
   1190c:	00e86eb3          	or	t4,a6,a4
   11910:	0117a423          	sw	a7,8(a5)
   11914:	01d7a623          	sw	t4,12(a5)
   11918:	11842283          	lw	t0,280(s0)
   1191c:	11442603          	lw	a2,276(s0)
   11920:	11042403          	lw	s0,272(s0)
   11924:	0106d393          	srli	t2,a3,0x10
   11928:	0122f0b3          	and	ra,t0,s2
   1192c:	010fdf93          	srli	t6,t6,0x10
   11930:	01861693          	slli	a3,a2,0x18
   11934:	01029893          	slli	a7,t0,0x10
   11938:	00865813          	srli	a6,a2,0x8
   1193c:	0013e733          	or	a4,t2,ra
   11940:	008f9e93          	slli	t4,t6,0x8
   11944:	00d462b3          	or	t0,s0,a3
   11948:	01186633          	or	a2,a6,a7
   1194c:	01d76433          	or	s0,a4,t4
   11950:	0057a823          	sw	t0,16(a5)
   11954:	00c7aa23          	sw	a2,20(a5)
   11958:	0087ac23          	sw	s0,24(a5)
   1195c:	0007ae23          	sw	zero,28(a5)
   11960:	00150513          	addi	a0,a0,1
   11964:	02078793          	addi	a5,a5,32
   11968:	f4b510e3          	bne	a0,a1,118a8 <test+0x18a0>
   1196c:	f58ff06f          	j	110c4 <test+0x10bc>
   11970:	f5a05a63          	blez	s10,110c4 <test+0x10bc>
   11974:	08812783          	lw	a5,136(sp)
   11978:	fffd0e93          	addi	t4,s10,-1 # 3fffff <last_image+0x3ed707>
   1197c:	fe0ef293          	andi	t0,t4,-32
   11980:	02078893          	addi	a7,a5,32
   11984:	01128f33          	add	t5,t0,a7
   11988:	40ff03b3          	sub	t2,t5,a5
   1198c:	fe038413          	addi	s0,t2,-32
   11990:	00545613          	srli	a2,s0,0x5
   11994:	00160813          	addi	a6,a2,1
   11998:	00001537          	lui	a0,0x1
   1199c:	00387693          	andi	a3,a6,3
   119a0:	07412703          	lw	a4,116(sp)
   119a4:	80050913          	addi	s2,a0,-2048 # 800 <_start-0xf800>
   119a8:	0e068c63          	beqz	a3,11aa0 <test+0x1a98>
   119ac:	00100093          	li	ra,1
   119b0:	0a168263          	beq	a3,ra,11a54 <test+0x1a4c>
   119b4:	00200f93          	li	t6,2
   119b8:	05f68a63          	beq	a3,t6,11a0c <test+0x1a04>
   119bc:	08812e83          	lw	t4,136(sp)
   119c0:	00088793          	mv	a5,a7
   119c4:	07412883          	lw	a7,116(sp)
   119c8:	000ea283          	lw	t0,0(t4)
   119cc:	01288733          	add	a4,a7,s2
   119d0:	0058a023          	sw	t0,0(a7)
   119d4:	004ea383          	lw	t2,4(t4)
   119d8:	0078a223          	sw	t2,4(a7)
   119dc:	008ea403          	lw	s0,8(t4)
   119e0:	0088a423          	sw	s0,8(a7)
   119e4:	00cea603          	lw	a2,12(t4)
   119e8:	00c8a623          	sw	a2,12(a7)
   119ec:	010ea803          	lw	a6,16(t4)
   119f0:	0108a823          	sw	a6,16(a7)
   119f4:	014ea503          	lw	a0,20(t4)
   119f8:	00a8aa23          	sw	a0,20(a7)
   119fc:	018ea683          	lw	a3,24(t4)
   11a00:	00d8ac23          	sw	a3,24(a7)
   11a04:	01cea083          	lw	ra,28(t4)
   11a08:	0018ae23          	sw	ra,28(a7)
   11a0c:	0007af83          	lw	t6,0(a5)
   11a10:	02078793          	addi	a5,a5,32
   11a14:	01f72023          	sw	t6,0(a4)
   11a18:	fe47ae83          	lw	t4,-28(a5)
   11a1c:	01d72223          	sw	t4,4(a4)
   11a20:	fe87a283          	lw	t0,-24(a5)
   11a24:	00572423          	sw	t0,8(a4)
   11a28:	fec7a883          	lw	a7,-20(a5)
   11a2c:	01172623          	sw	a7,12(a4)
   11a30:	ff07a383          	lw	t2,-16(a5)
   11a34:	00772823          	sw	t2,16(a4)
   11a38:	ff47a403          	lw	s0,-12(a5)
   11a3c:	00872a23          	sw	s0,20(a4)
   11a40:	ff87a603          	lw	a2,-8(a5)
   11a44:	00c72c23          	sw	a2,24(a4)
   11a48:	ffc7a803          	lw	a6,-4(a5)
   11a4c:	01072e23          	sw	a6,28(a4)
   11a50:	01270733          	add	a4,a4,s2
   11a54:	0007a503          	lw	a0,0(a5)
   11a58:	02078793          	addi	a5,a5,32
   11a5c:	00a72023          	sw	a0,0(a4)
   11a60:	fe47a683          	lw	a3,-28(a5)
   11a64:	00d72223          	sw	a3,4(a4)
   11a68:	fe87a083          	lw	ra,-24(a5)
   11a6c:	00172423          	sw	ra,8(a4)
   11a70:	fec7af83          	lw	t6,-20(a5)
   11a74:	01f72623          	sw	t6,12(a4)
   11a78:	ff07ae83          	lw	t4,-16(a5)
   11a7c:	01d72823          	sw	t4,16(a4)
   11a80:	ff47a283          	lw	t0,-12(a5)
   11a84:	00572a23          	sw	t0,20(a4)
   11a88:	ff87a883          	lw	a7,-8(a5)
   11a8c:	01172c23          	sw	a7,24(a4)
   11a90:	ffc7a383          	lw	t2,-4(a5)
   11a94:	00772e23          	sw	t2,28(a4)
   11a98:	01270733          	add	a4,a4,s2
   11a9c:	e2ff0463          	beq	t5,a5,110c4 <test+0x10bc>
   11aa0:	0007a403          	lw	s0,0(a5)
   11aa4:	000016b7          	lui	a3,0x1
   11aa8:	01270633          	add	a2,a4,s2
   11aac:	00872023          	sw	s0,0(a4)
   11ab0:	0047a503          	lw	a0,4(a5)
   11ab4:	80068093          	addi	ra,a3,-2048 # 800 <_start-0xf800>
   11ab8:	00160eb3          	add	t4,a2,ra
   11abc:	00a72223          	sw	a0,4(a4)
   11ac0:	0087af83          	lw	t6,8(a5)
   11ac4:	02078813          	addi	a6,a5,32
   11ac8:	04078893          	addi	a7,a5,64
   11acc:	01f72423          	sw	t6,8(a4)
   11ad0:	00c7a283          	lw	t0,12(a5)
   11ad4:	06078093          	addi	ra,a5,96
   11ad8:	000013b7          	lui	t2,0x1
   11adc:	00572623          	sw	t0,12(a4)
   11ae0:	0107a403          	lw	s0,16(a5)
   11ae4:	08078793          	addi	a5,a5,128
   11ae8:	00760533          	add	a0,a2,t2
   11aec:	00872823          	sw	s0,16(a4)
   11af0:	f947af83          	lw	t6,-108(a5)
   11af4:	000026b7          	lui	a3,0x2
   11af8:	80068293          	addi	t0,a3,-2048 # 1800 <_start-0xe800>
   11afc:	01f72a23          	sw	t6,20(a4)
   11b00:	f987a383          	lw	t2,-104(a5)
   11b04:	00772c23          	sw	t2,24(a4)
   11b08:	f9c7a403          	lw	s0,-100(a5)
   11b0c:	00872e23          	sw	s0,28(a4)
   11b10:	fa07a683          	lw	a3,-96(a5)
   11b14:	00560733          	add	a4,a2,t0
   11b18:	00d62023          	sw	a3,0(a2)
   11b1c:	00482f83          	lw	t6,4(a6)
   11b20:	01f62223          	sw	t6,4(a2)
   11b24:	00882283          	lw	t0,8(a6)
   11b28:	00562423          	sw	t0,8(a2)
   11b2c:	00c82383          	lw	t2,12(a6)
   11b30:	00762623          	sw	t2,12(a2)
   11b34:	01082403          	lw	s0,16(a6)
   11b38:	00862823          	sw	s0,16(a2)
   11b3c:	01482683          	lw	a3,20(a6)
   11b40:	00d62a23          	sw	a3,20(a2)
   11b44:	01882f83          	lw	t6,24(a6)
   11b48:	01f62c23          	sw	t6,24(a2)
   11b4c:	01c82803          	lw	a6,28(a6)
   11b50:	01062e23          	sw	a6,28(a2)
   11b54:	fc07a603          	lw	a2,-64(a5)
   11b58:	00cea023          	sw	a2,0(t4)
   11b5c:	0048a283          	lw	t0,4(a7)
   11b60:	005ea223          	sw	t0,4(t4)
   11b64:	0088a383          	lw	t2,8(a7)
   11b68:	007ea423          	sw	t2,8(t4)
   11b6c:	00c8a403          	lw	s0,12(a7)
   11b70:	008ea623          	sw	s0,12(t4)
   11b74:	0108a683          	lw	a3,16(a7)
   11b78:	00dea823          	sw	a3,16(t4)
   11b7c:	0148af83          	lw	t6,20(a7)
   11b80:	01feaa23          	sw	t6,20(t4)
   11b84:	0188a803          	lw	a6,24(a7)
   11b88:	010eac23          	sw	a6,24(t4)
   11b8c:	01c8a883          	lw	a7,28(a7)
   11b90:	011eae23          	sw	a7,28(t4)
   11b94:	fe07ae83          	lw	t4,-32(a5)
   11b98:	01d52023          	sw	t4,0(a0)
   11b9c:	0040a603          	lw	a2,4(ra)
   11ba0:	00c52223          	sw	a2,4(a0)
   11ba4:	0080a283          	lw	t0,8(ra)
   11ba8:	00552423          	sw	t0,8(a0)
   11bac:	00c0a383          	lw	t2,12(ra)
   11bb0:	00752623          	sw	t2,12(a0)
   11bb4:	0100a403          	lw	s0,16(ra)
   11bb8:	00852823          	sw	s0,16(a0)
   11bbc:	0140a683          	lw	a3,20(ra)
   11bc0:	00d52a23          	sw	a3,20(a0)
   11bc4:	0180af83          	lw	t6,24(ra)
   11bc8:	01f52c23          	sw	t6,24(a0)
   11bcc:	01c0a083          	lw	ra,28(ra)
   11bd0:	00152e23          	sw	ra,28(a0)
   11bd4:	ecff16e3          	bne	t5,a5,11aa0 <test+0x1a98>
   11bd8:	cecff06f          	j	110c4 <test+0x10bc>
   11bdc:	0000500f          	.word	0x0000500f
   11be0:	05c12603          	lw	a2,92(sp)
   11be4:	00600d93          	li	s11,6
   11be8:	03b60863          	beq	a2,s11,11c18 <test+0x1c10>
   11bec:	05c12683          	lw	a3,92(sp)
   11bf0:	00458293          	addi	t0,a1,4
   11bf4:	04812583          	lw	a1,72(sp)
   11bf8:	08812e03          	lw	t3,136(sp)
   11bfc:	00168513          	addi	a0,a3,1
   11c00:	02c58313          	addi	t1,a1,44
   11c04:	09312423          	sw	s3,136(sp)
   11c08:	04a12e23          	sw	a0,92(sp)
   11c0c:	04612423          	sw	t1,72(sp)
   11c10:	000e0993          	mv	s3,t3
   11c14:	b2cff06f          	j	10f40 <test+0xf38>
   11c18:	000f8f13          	mv	t5,t6
   11c1c:	000a0fb7          	lui	t6,0xa0
   11c20:	00048b93          	mv	s7,s1
   11c24:	00070493          	mv	s1,a4
   11c28:	000fc703          	lbu	a4,0(t6) # a0000 <last_image+0x8d708>
   11c2c:	000a07b7          	lui	a5,0xa0
   11c30:	000a0cb7          	lui	s9,0xa0
   11c34:	00e98023          	sb	a4,0(s3) # 50000 <last_image+0x3d708>
   11c38:	001fc403          	lbu	s0,1(t6)
   11c3c:	000a0b37          	lui	s6,0xa0
   11c40:	000a08b7          	lui	a7,0xa0
   11c44:	008980a3          	sb	s0,1(s3)
   11c48:	0027c083          	lbu	ra,2(a5) # a0002 <last_image+0x8d70a>
   11c4c:	000a0ab7          	lui	s5,0xa0
   11c50:	000a0db7          	lui	s11,0xa0
   11c54:	00198123          	sb	ra,2(s3)
   11c58:	003cca03          	lbu	s4,3(s9) # a0003 <last_image+0x8d70b>
   11c5c:	007d8613          	addi	a2,s11,7 # a0007 <last_image+0x8d70f>
   11c60:	001e8f93          	addi	t6,t4,1
   11c64:	014981a3          	sb	s4,3(s3)
   11c68:	004b4383          	lbu	t2,4(s6) # a0004 <last_image+0x8d70c>
   11c6c:	00a00513          	li	a0,10
   11c70:	02af82b3          	mul	t0,t6,a0
   11c74:	00798223          	sb	t2,4(s3)
   11c78:	0058cd03          	lbu	s10,5(a7) # a0005 <last_image+0x8d70d>
   11c7c:	000a06b7          	lui	a3,0xa0
   11c80:	000a0337          	lui	t1,0xa0
   11c84:	01a982a3          	sb	s10,5(s3)
   11c88:	006ac803          	lbu	a6,6(s5) # a0006 <last_image+0x8d70e>
   11c8c:	006f0737          	lui	a4,0x6f0
   11c90:	006007b7          	lui	a5,0x600
   11c94:	01098323          	sb	a6,6(s3)
   11c98:	00064e03          	lbu	t3,0(a2)
   11c9c:	fff78093          	addi	ra,a5,-1 # 5fffff <last_image+0x5ed707>
   11ca0:	001f0cb3          	add	s9,t5,ra
   11ca4:	01c983a3          	sb	t3,7(s3)
   11ca8:	0086c583          	lbu	a1,8(a3) # a0008 <last_image+0x8d710>
   11cac:	00600b37          	lui	s6,0x600
   11cb0:	016f03b3          	add	t2,t5,s6
   11cb4:	00b98423          	sb	a1,8(s3)
   11cb8:	00934e83          	lbu	t4,9(t1) # a0009 <last_image+0x8d711>
   11cbc:	00600d37          	lui	s10,0x600
   11cc0:	001d0a93          	addi	s5,s10,1 # 600001 <last_image+0x5ed709>
   11cc4:	01d984a3          	sb	t4,9(s3)
   11cc8:	06572223          	sw	t0,100(a4) # 6f0064 <last_image+0x6dd76c>
   11ccc:	0009c403          	lbu	s0,0(s3)
   11cd0:	015f0833          	add	a6,t5,s5
   11cd4:	00600637          	lui	a2,0x600
   11cd8:	008c8023          	sb	s0,0(s9)
   11cdc:	0019ca03          	lbu	s4,1(s3)
   11ce0:	00260e13          	addi	t3,a2,2 # 600002 <last_image+0x5ed70a>
   11ce4:	01cf06b3          	add	a3,t5,t3
   11ce8:	01438023          	sb	s4,0(t2) # 1000 <_start-0xf000>
   11cec:	0029c883          	lbu	a7,2(s3)
   11cf0:	006002b7          	lui	t0,0x600
   11cf4:	00328593          	addi	a1,t0,3 # 600003 <last_image+0x5ed70b>
   11cf8:	01180023          	sb	a7,0(a6)
   11cfc:	0039cd83          	lbu	s11,3(s3)
   11d00:	00bf0333          	add	t1,t5,a1
   11d04:	00600737          	lui	a4,0x600
   11d08:	01b68023          	sb	s11,0(a3)
   11d0c:	0049c503          	lbu	a0,4(s3)
   11d10:	00470413          	addi	s0,a4,4 # 600004 <last_image+0x5ed70c>
   11d14:	008f07b3          	add	a5,t5,s0
   11d18:	00a30023          	sb	a0,0(t1)
   11d1c:	0059ce83          	lbu	t4,5(s3)
   11d20:	006000b7          	lui	ra,0x600
   11d24:	00508a13          	addi	s4,ra,5 # 600005 <last_image+0x5ed70d>
   11d28:	01d78023          	sb	t4,0(a5)
   11d2c:	0069cc83          	lbu	s9,6(s3)
   11d30:	014f0b33          	add	s6,t5,s4
   11d34:	006008b7          	lui	a7,0x600
   11d38:	019b0023          	sb	s9,0(s6) # 600000 <last_image+0x5ed708>
   11d3c:	0079c383          	lbu	t2,7(s3)
   11d40:	00688d13          	addi	s10,a7,6 # 600006 <last_image+0x5ed70e>
   11d44:	01af0ab3          	add	s5,t5,s10
   11d48:	007a8023          	sb	t2,0(s5)
   11d4c:	0089c803          	lbu	a6,8(s3)
   11d50:	00600db7          	lui	s11,0x600
   11d54:	007d8613          	addi	a2,s11,7 # 600007 <last_image+0x5ed70f>
   11d58:	00cf0e33          	add	t3,t5,a2
   11d5c:	010e0023          	sb	a6,0(t3)
   11d60:	0099c983          	lbu	s3,9(s3)
   11d64:	006006b7          	lui	a3,0x600
   11d68:	00868513          	addi	a0,a3,8 # 600008 <last_image+0x5ed710>
   11d6c:	00af02b3          	add	t0,t5,a0
   11d70:	000205b7          	lui	a1,0x20
   11d74:	01328023          	sb	s3,0(t0)
   11d78:	00001337          	lui	t1,0x1
   11d7c:	c0030e93          	addi	t4,t1,-1024 # c00 <_start-0xf400>
   11d80:	01f5a623          	sw	t6,12(a1) # 2000c <last_image+0xd714>
   11d84:	00af0a13          	addi	s4,t5,10 # c000a <last_image+0xad712>
   11d88:	01d90933          	add	s2,s2,t4
   11d8c:	829f9e63          	bne	t6,s1,10dc8 <test+0xdc0>
   11d90:	0330000f          	fence	rw,rw
   11d94:	03d48c33          	mul	s8,s1,t4
   11d98:	c10ddf37          	lui	t5,0xc10dd
   11d9c:	afef0b93          	addi	s7,t5,-1282 # c10dcafe <last_image+0xc10ca206>
   11da0:	811cafb7          	lui	t6,0x811ca
   11da4:	01000437          	lui	s0,0x1000
   11da8:	00020737          	lui	a4,0x20
   11dac:	01772023          	sw	s7,0(a4) # 20000 <last_image+0xd708>
   11db0:	00000393          	li	t2,0
   11db4:	dc5f8d13          	addi	s10,t6,-571 # 811c9dc5 <last_image+0x811b74cd>
   11db8:	010000b7          	lui	ra,0x1000
   11dbc:	19340c93          	addi	s9,s0,403 # 1000193 <last_image+0xfed89b>
   11dc0:	007087b3          	add	a5,ra,t2
   11dc4:	0007cb03          	lbu	s6,0(a5)
   11dc8:	00138393          	addi	t2,t2,1
   11dcc:	01ab48b3          	xor	a7,s6,s10
   11dd0:	03988d33          	mul	s10,a7,s9
   11dd4:	ff83e6e3          	bltu	t2,s8,11dc0 <test+0x1db8>
   11dd8:	00a00e13          	li	t3,10
   11ddc:	00020ab7          	lui	s5,0x20
   11de0:	811ca837          	lui	a6,0x811ca
   11de4:	01000db7          	lui	s11,0x1000
   11de8:	00000693          	li	a3,0
   11dec:	dc580313          	addi	t1,a6,-571 # 811c9dc5 <last_image+0x811b74cd>
   11df0:	00600637          	lui	a2,0x600
   11df4:	193d8993          	addi	s3,s11,403 # 1000193 <last_image+0xfed89b>
   11df8:	03c484b3          	mul	s1,s1,t3
   11dfc:	01aaac23          	sw	s10,24(s5) # 20018 <last_image+0xd720>
   11e00:	00c68533          	add	a0,a3,a2
   11e04:	00054283          	lbu	t0,0(a0)
   11e08:	00168693          	addi	a3,a3,1
   11e0c:	0062c5b3          	xor	a1,t0,t1
   11e10:	03358333          	mul	t1,a1,s3
   11e14:	fe96e6e3          	bltu	a3,s1,11e00 <test+0x1df8>
   11e18:	00020eb7          	lui	t4,0x20
   11e1c:	00020a37          	lui	s4,0x20
   11e20:	006eae23          	sw	t1,28(t4) # 2001c <last_image+0xd724>
   11e24:	00100913          	li	s2,1
   11e28:	032a2023          	sw	s2,32(s4) # 20020 <last_image+0xd728>
   11e2c:	00000013          	nop
   11e30:	00000013          	nop
   11e34:	ff9ff06f          	j	11e2c <test+0x1e24>
   11e38:	08812e03          	lw	t3,136(sp)
   11e3c:	00002337          	lui	t1,0x2
   11e40:	08030d13          	addi	s10,t1,128 # 2080 <_start-0xdf80>
   11e44:	00002cb7          	lui	s9,0x2
   11e48:	000e0893          	mv	a7,t3
   11e4c:	019e0833          	add	a6,t3,s9
   11e50:	01ae0333          	add	t1,t3,s10
   11e54:	411806b3          	sub	a3,a6,a7
   11e58:	f8068d93          	addi	s11,a3,-128
   11e5c:	007dd793          	srli	a5,s11,0x7
   11e60:	00178413          	addi	s0,a5,1
   11e64:	00747513          	andi	a0,s0,7
   11e68:	00088693          	mv	a3,a7
   11e6c:	02000413          	li	s0,32
   11e70:	08050663          	beqz	a0,11efc <test+0x1ef4>
   11e74:	00100593          	li	a1,1
   11e78:	06b50a63          	beq	a0,a1,11eec <test+0x1ee4>
   11e7c:	00200093          	li	ra,2
   11e80:	06150063          	beq	a0,ra,11ee0 <test+0x1ed8>
   11e84:	00300b93          	li	s7,3
   11e88:	05750663          	beq	a0,s7,11ed4 <test+0x1ecc>
   11e8c:	00400a13          	li	s4,4
   11e90:	03450c63          	beq	a0,s4,11ec8 <test+0x1ec0>
   11e94:	00500a93          	li	s5,5
   11e98:	03550263          	beq	a0,s5,11ebc <test+0x1eb4>
   11e9c:	00600b13          	li	s6,6
   11ea0:	01650863          	beq	a0,s6,11eb0 <test+0x1ea8>
   11ea4:	0008c603          	lbu	a2,0(a7)
   11ea8:	08088693          	addi	a3,a7,128
   11eac:	02060413          	addi	s0,a2,32 # 600020 <last_image+0x5ed728>
   11eb0:	0006c383          	lbu	t2,0(a3)
   11eb4:	08068693          	addi	a3,a3,128
   11eb8:	00740433          	add	s0,s0,t2
   11ebc:	0006cd03          	lbu	s10,0(a3)
   11ec0:	08068693          	addi	a3,a3,128
   11ec4:	01a40433          	add	s0,s0,s10
   11ec8:	0006ce03          	lbu	t3,0(a3)
   11ecc:	08068693          	addi	a3,a3,128
   11ed0:	01c40433          	add	s0,s0,t3
   11ed4:	0006cc83          	lbu	s9,0(a3)
   11ed8:	08068693          	addi	a3,a3,128
   11edc:	01940433          	add	s0,s0,s9
   11ee0:	0006cd83          	lbu	s11,0(a3)
   11ee4:	08068693          	addi	a3,a3,128
   11ee8:	01b40433          	add	s0,s0,s11
   11eec:	0006c783          	lbu	a5,0(a3)
   11ef0:	08068693          	addi	a3,a3,128
   11ef4:	00f40433          	add	s0,s0,a5
   11ef8:	05068663          	beq	a3,a6,11f44 <test+0x1f3c>
   11efc:	0006c083          	lbu	ra,0(a3)
   11f00:	0806c503          	lbu	a0,128(a3)
   11f04:	1006c583          	lbu	a1,256(a3)
   11f08:	1806cb83          	lbu	s7,384(a3)
   11f0c:	00140a33          	add	s4,s0,ra
   11f10:	2006ca83          	lbu	s5,512(a3)
   11f14:	00aa0b33          	add	s6,s4,a0
   11f18:	2806c383          	lbu	t2,640(a3)
   11f1c:	00bb0633          	add	a2,s6,a1
   11f20:	3006cd03          	lbu	s10,768(a3)
   11f24:	01760e33          	add	t3,a2,s7
   11f28:	3806cc83          	lbu	s9,896(a3)
   11f2c:	015e0db3          	add	s11,t3,s5
   11f30:	007d87b3          	add	a5,s11,t2
   11f34:	01a78433          	add	s0,a5,s10
   11f38:	40068693          	addi	a3,a3,1024
   11f3c:	01940433          	add	s0,s0,s9
   11f40:	fb069ee3          	bne	a3,a6,11efc <test+0x1ef4>
   11f44:	40645813          	srai	a6,s0,0x6
   11f48:	01088023          	sb	a6,0(a7)
   11f4c:	00168813          	addi	a6,a3,1
   11f50:	00188893          	addi	a7,a7,1
   11f54:	f06810e3          	bne	a6,t1,11e54 <test+0x1e4c>
   11f58:	006f0337          	lui	t1,0x6f0
   11f5c:	008f8693          	addi	a3,t6,8
   11f60:	06d32023          	sw	a3,96(t1) # 6f0060 <last_image+0x6dd768>
   11f64:	800ff06f          	j	10f64 <test+0xf5c>

00011f68 <ztaInitPcore>:
   11f68:	000137b7          	lui	a5,0x13
   11f6c:	8f878313          	addi	t1,a5,-1800 # 128f8 <last_image>
   11f70:	00032703          	lw	a4,0(t1)
   11f74:	22a70e63          	beq	a4,a0,121b0 <ztaInitPcore+0x248>
   11f78:	00055683          	lhu	a3,0(a0)
   11f7c:	00250593          	addi	a1,a0,2
   11f80:	fe010113          	addi	sp,sp,-32
   11f84:	ffe6f613          	andi	a2,a3,-2
   11f88:	00c588b3          	add	a7,a1,a2
   11f8c:	0008d383          	lhu	t2,0(a7)
   11f90:	00a32023          	sw	a0,0(t1)
   11f94:	800012b7          	lui	t0,0x80001
   11f98:	4013d513          	srai	a0,t2,0x1
   11f9c:	80001fb7          	lui	t6,0x80001
   11fa0:	00350313          	addi	t1,a0,3
   11fa4:	2002a023          	sw	zero,512(t0) # 80001200 <last_image+0x7ffee908>
   11fa8:	a00f8f93          	addi	t6,t6,-1536 # 80000a00 <last_image+0x7ffee108>
   11fac:	05800813          	li	a6,88
   11fb0:	01031e13          	slli	t3,t1,0x10
   11fb4:	010fa023          	sw	a6,0(t6)
   11fb8:	012e5e93          	srli	t4,t3,0x12
   11fbc:	20028293          	addi	t0,t0,512
   11fc0:	800017b7          	lui	a5,0x80001
   11fc4:	ffc37513          	andi	a0,t1,-4
   11fc8:	0a0e9a63          	bnez	t4,1207c <ztaInitPcore+0x114>
   11fcc:	0002a023          	sw	zero,0(t0)
   11fd0:	80001fb7          	lui	t6,0x80001
   11fd4:	00100293          	li	t0,1
   11fd8:	025fa023          	sw	t0,32(t6) # 80001020 <last_image+0x7ffee728>
   11fdc:	00300793          	li	a5,3
   11fe0:	00ffaa23          	sw	a5,20(t6)
   11fe4:	02ffa823          	sw	a5,48(t6)
   11fe8:	060fa223          	sw	zero,100(t6)
   11fec:	00400393          	li	t2,4
   11ff0:	4036df13          	srai	t5,a3,0x3
   11ff4:	047fa023          	sw	t2,64(t6)
   11ff8:	ffff0693          	addi	a3,t5,-1
   11ffc:	04dfa223          	sw	a3,68(t6)
   12000:	04dfa423          	sw	a3,72(t6)
   12004:	060fa023          	sw	zero,96(t6)
   12008:	00180537          	lui	a0,0x180
   1200c:	00afa823          	sw	a0,16(t6)
   12010:	002f1e13          	slli	t3,t5,0x2
   12014:	000fceb7          	lui	t4,0xfc
   12018:	07cfa423          	sw	t3,104(t6)
   1201c:	07fe8713          	addi	a4,t4,127 # fc07f <last_image+0xe9787>
   12020:	04efa623          	sw	a4,76(t6)
   12024:	047fa023          	sw	t2,64(t6)
   12028:	04dfa223          	sw	a3,68(t6)
   1202c:	fffe0313          	addi	t1,t3,-1
   12030:	046fa423          	sw	t1,72(t6)
   12034:	060fa023          	sw	zero,96(t6)
   12038:	025fa023          	sw	t0,32(t6)
   1203c:	00ffaa23          	sw	a5,20(t6)
   12040:	02ffa823          	sw	a5,48(t6)
   12044:	060fa223          	sw	zero,100(t6)
   12048:	0015d593          	srli	a1,a1,0x1
   1204c:	000fd637          	lui	a2,0xfd
   12050:	00bfa823          	sw	a1,16(t6)
   12054:	07d60813          	addi	a6,a2,125 # fd07d <last_image+0xea785>
   12058:	000602b7          	lui	t0,0x60
   1205c:	050fa623          	sw	a6,76(t6)
   12060:	800018b7          	lui	a7,0x80001
   12064:	00128f93          	addi	t6,t0,1 # 60001 <last_image+0x4d709>
   12068:	a1f8a023          	sw	t6,-1536(a7) # 80000a00 <last_image+0x7ffee108>
   1206c:	07800793          	li	a5,120
   12070:	a0f8a023          	sw	a5,-1536(a7)
   12074:	02010113          	addi	sp,sp,32
   12078:	00008067          	ret
   1207c:	00812e23          	sw	s0,28(sp)
   12080:	00912c23          	sw	s1,24(sp)
   12084:	01212a23          	sw	s2,20(sp)
   12088:	01312823          	sw	s3,16(sp)
   1208c:	01412623          	sw	s4,12(sp)
   12090:	000013b7          	lui	t2,0x1
   12094:	0477a023          	sw	t2,64(a5) # 80001040 <last_image+0x7ffee748>
   12098:	00004f37          	lui	t5,0x4
   1209c:	0407a223          	sw	zero,68(a5)
   120a0:	ffff0f13          	addi	t5,t5,-1 # 3fff <_start-0xc001>
   120a4:	05e7a423          	sw	t5,72(a5)
   120a8:	0607a023          	sw	zero,96(a5)
   120ac:	fff50a13          	addi	s4,a0,-1 # 17ffff <last_image+0x16d707>
   120b0:	0147aa23          	sw	s4,20(a5)
   120b4:	00100e13          	li	t3,1
   120b8:	03c7a023          	sw	t3,32(a5)
   120bc:	fff38993          	addi	s3,t2,-1 # fff <_start-0xf001>
   120c0:	0337a823          	sw	s3,48(a5)
   120c4:	0607a223          	sw	zero,100(a5)
   120c8:	00080937          	lui	s2,0x80
   120cc:	0127a823          	sw	s2,16(a5)
   120d0:	00080437          	lui	s0,0x80
   120d4:	06a7a423          	sw	a0,104(a5)
   120d8:	07f40e93          	addi	t4,s0,127 # 8007f <last_image+0x6d787>
   120dc:	05d7a623          	sw	t4,76(a5)
   120e0:	40235713          	srai	a4,t1,0x2
   120e4:	00400493          	li	s1,4
   120e8:	0497a023          	sw	s1,64(a5)
   120ec:	fff70413          	addi	s0,a4,-1
   120f0:	00271613          	slli	a2,a4,0x2
   120f4:	0487a223          	sw	s0,68(a5)
   120f8:	fff60713          	addi	a4,a2,-1
   120fc:	04e7a423          	sw	a4,72(a5)
   12100:	0607a023          	sw	zero,96(a5)
   12104:	03c7a023          	sw	t3,32(a5)
   12108:	00300313          	li	t1,3
   1210c:	0067aa23          	sw	t1,20(a5)
   12110:	0267a823          	sw	t1,48(a5)
   12114:	00288893          	addi	a7,a7,2
   12118:	0607a223          	sw	zero,100(a5)
   1211c:	0018d613          	srli	a2,a7,0x1
   12120:	000fd837          	lui	a6,0xfd
   12124:	00c7a823          	sw	a2,16(a5)
   12128:	07d80893          	addi	a7,a6,125 # fd07d <last_image+0xea785>
   1212c:	00060837          	lui	a6,0x60
   12130:	0517a623          	sw	a7,76(a5)
   12134:	00180813          	addi	a6,a6,1 # 60001 <last_image+0x4d709>
   12138:	010fa023          	sw	a6,0(t6)
   1213c:	0002a023          	sw	zero,0(t0)
   12140:	0477a023          	sw	t2,64(a5)
   12144:	0407a223          	sw	zero,68(a5)
   12148:	05e7a423          	sw	t5,72(a5)
   1214c:	0607a023          	sw	zero,96(a5)
   12150:	0147aa23          	sw	s4,20(a5)
   12154:	03c7a023          	sw	t3,32(a5)
   12158:	0337a823          	sw	s3,48(a5)
   1215c:	0607a223          	sw	zero,100(a5)
   12160:	0127a823          	sw	s2,16(a5)
   12164:	06a7a423          	sw	a0,104(a5)
   12168:	05d7a623          	sw	t4,76(a5)
   1216c:	0497a023          	sw	s1,64(a5)
   12170:	0487a223          	sw	s0,68(a5)
   12174:	04e7a423          	sw	a4,72(a5)
   12178:	0607a023          	sw	zero,96(a5)
   1217c:	03c7a023          	sw	t3,32(a5)
   12180:	0067aa23          	sw	t1,20(a5)
   12184:	0267a823          	sw	t1,48(a5)
   12188:	0607a223          	sw	zero,100(a5)
   1218c:	00c7a823          	sw	a2,16(a5)
   12190:	0517a623          	sw	a7,76(a5)
   12194:	010fa023          	sw	a6,0(t6)
   12198:	01c12403          	lw	s0,28(sp)
   1219c:	01812483          	lw	s1,24(sp)
   121a0:	01412903          	lw	s2,20(sp)
   121a4:	01012983          	lw	s3,16(sp)
   121a8:	00c12a03          	lw	s4,12(sp)
   121ac:	e25ff06f          	j	11fd0 <ztaInitPcore+0x68>
   121b0:	00008067          	ret

000121b4 <ztaInitStream>:
   121b4:	08050e63          	beqz	a0,12250 <ztaInitStream+0x9c>
   121b8:	800017b7          	lui	a5,0x80001
   121bc:	00100693          	li	a3,1
   121c0:	00055703          	lhu	a4,0(a0)
   121c4:	02d7a023          	sw	a3,32(a5) # 80001020 <last_image+0x7ffee728>
   121c8:	00d7aa23          	sw	a3,20(a5)
   121cc:	02d7a823          	sw	a3,48(a5)
   121d0:	0607a223          	sw	zero,100(a5)
   121d4:	00200613          	li	a2,2
   121d8:	04c7a023          	sw	a2,64(a5)
   121dc:	1ff00293          	li	t0,511
   121e0:	0457a223          	sw	t0,68(a5)
   121e4:	0457a423          	sw	t0,72(a5)
   121e8:	0607a023          	sw	zero,96(a5)
   121ec:	00100337          	lui	t1,0x100
   121f0:	0067a823          	sw	t1,16(a5)
   121f4:	000fc3b7          	lui	t2,0xfc
   121f8:	40000593          	li	a1,1024
   121fc:	06b7a423          	sw	a1,104(a5)
   12200:	07f38813          	addi	a6,t2,127 # fc07f <last_image+0xe9787>
   12204:	0507a623          	sw	a6,76(a5)
   12208:	00871893          	slli	a7,a4,0x8
   1220c:	02d7a023          	sw	a3,32(a5)
   12210:	fff88e13          	addi	t3,a7,-1
   12214:	01c7aa23          	sw	t3,20(a5)
   12218:	03c7a823          	sw	t3,48(a5)
   1221c:	00250513          	addi	a0,a0,2
   12220:	0607a223          	sw	zero,100(a5)
   12224:	00155e93          	srli	t4,a0,0x1
   12228:	000fdf37          	lui	t5,0xfd
   1222c:	01d7a823          	sw	t4,16(a5)
   12230:	07df0713          	addi	a4,t5,125 # fd07d <last_image+0xea785>
   12234:	000606b7          	lui	a3,0x60
   12238:	04e7a623          	sw	a4,76(a5)
   1223c:	80001fb7          	lui	t6,0x80001
   12240:	00168793          	addi	a5,a3,1 # 60001 <last_image+0x4d709>
   12244:	a0ffa023          	sw	a5,-1536(t6) # 80000a00 <last_image+0x7ffee108>
   12248:	07800613          	li	a2,120
   1224c:	a0cfa023          	sw	a2,-1536(t6)
   12250:	00008067          	ret

00012254 <ztaJobDone>:
   12254:	80003737          	lui	a4,0x80003
   12258:	e0072023          	sw	zero,-512(a4) # 80002e00 <last_image+0x7fff0508>
   1225c:	800036b7          	lui	a3,0x80003
   12260:	800017b7          	lui	a5,0x80001
   12264:	00a6a023          	sw	a0,0(a3) # 80003000 <last_image+0x7fff0708>
   12268:	07e00293          	li	t0,126
   1226c:	a057a023          	sw	t0,-1536(a5) # 80000a00 <last_image+0x7ffee108>
   12270:	00008067          	ret
