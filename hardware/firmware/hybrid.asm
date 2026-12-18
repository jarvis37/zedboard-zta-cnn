
hybrid.elf:     file format elf32-littleriscv


Disassembly of section .text:

00010000 <_start>:
   10000:	00030137          	lui	sp,0x30
   10004:	0040006f          	j	10008 <test>

00010008 <test>:
   10008:	00011537          	lui	a0,0x11
   1000c:	f4010113          	addi	sp,sp,-192 # 2ff40 <last_image+0x1e600>
   10010:	72850513          	addi	a0,a0,1832 # 11728 <zta_pcore_img>
   10014:	0a112e23          	sw	ra,188(sp)
   10018:	00001097          	auipc	ra,0x1
   1001c:	2d0080e7          	jalr	720(ra) # 112e8 <ztaInitPcore>
   10020:	00100513          	li	a0,1
   10024:	00001097          	auipc	ra,0x1
   10028:	5b0080e7          	jalr	1456(ra) # 115d4 <ztaJobDone>
   1002c:	0007a2b7          	lui	t0,0x7a
   10030:	80002637          	lui	a2,0x80002
   10034:	800016b7          	lui	a3,0x80001
   10038:	80003737          	lui	a4,0x80003
   1003c:	800017b7          	lui	a5,0x80001
   10040:	12028f13          	addi	t5,t0,288 # 7a120 <last_image+0x687e0>
   10044:	80060313          	addi	t1,a2,-2048 # 80001800 <last_image+0x7ffefec0>
   10048:	60068393          	addi	t2,a3,1536 # 80001600 <last_image+0x7ffefcc0>
   1004c:	20070e13          	addi	t3,a4,512 # 80003200 <last_image+0x7fff18c0>
   10050:	40078e93          	addi	t4,a5,1024 # 80001400 <last_image+0x7ffefac0>
   10054:	00100593          	li	a1,1
   10058:	00032803          	lw	a6,0(t1)
   1005c:	00080a63          	beqz	a6,10070 <test+0x68>
   10060:	0003a803          	lw	a6,0(t2)
   10064:	000e2083          	lw	ra,0(t3)
   10068:	000ea883          	lw	a7,0(t4)
   1006c:	0cb08663          	beq	ra,a1,10138 <test+0x130>
   10070:	00032883          	lw	a7,0(t1)
   10074:	ffff0f13          	addi	t5,t5,-1
   10078:	00088a63          	beqz	a7,1008c <test+0x84>
   1007c:	0003a803          	lw	a6,0(t2)
   10080:	000e2f83          	lw	t6,0(t3)
   10084:	000ea883          	lw	a7,0(t4)
   10088:	0abf8863          	beq	t6,a1,10138 <test+0x130>
   1008c:	00032503          	lw	a0,0(t1)
   10090:	00050a63          	beqz	a0,100a4 <test+0x9c>
   10094:	0003a803          	lw	a6,0(t2)
   10098:	000e2283          	lw	t0,0(t3)
   1009c:	000ea883          	lw	a7,0(t4)
   100a0:	08b28c63          	beq	t0,a1,10138 <test+0x130>
   100a4:	00032603          	lw	a2,0(t1)
   100a8:	00060a63          	beqz	a2,100bc <test+0xb4>
   100ac:	0003a803          	lw	a6,0(t2)
   100b0:	000e2683          	lw	a3,0(t3)
   100b4:	000ea883          	lw	a7,0(t4)
   100b8:	08b68063          	beq	a3,a1,10138 <test+0x130>
   100bc:	00032703          	lw	a4,0(t1)
   100c0:	00070a63          	beqz	a4,100d4 <test+0xcc>
   100c4:	0003a803          	lw	a6,0(t2)
   100c8:	000e2783          	lw	a5,0(t3)
   100cc:	000ea883          	lw	a7,0(t4)
   100d0:	06b78463          	beq	a5,a1,10138 <test+0x130>
   100d4:	00032803          	lw	a6,0(t1)
   100d8:	00080a63          	beqz	a6,100ec <test+0xe4>
   100dc:	0003a803          	lw	a6,0(t2)
   100e0:	000e2083          	lw	ra,0(t3)
   100e4:	000ea883          	lw	a7,0(t4)
   100e8:	04b08863          	beq	ra,a1,10138 <test+0x130>
   100ec:	00032883          	lw	a7,0(t1)
   100f0:	00088a63          	beqz	a7,10104 <test+0xfc>
   100f4:	0003a803          	lw	a6,0(t2)
   100f8:	000e2f83          	lw	t6,0(t3)
   100fc:	000ea883          	lw	a7,0(t4)
   10100:	02bf8c63          	beq	t6,a1,10138 <test+0x130>
   10104:	00032503          	lw	a0,0(t1)
   10108:	00050a63          	beqz	a0,1011c <test+0x114>
   1010c:	0003a803          	lw	a6,0(t2)
   10110:	000e2283          	lw	t0,0(t3)
   10114:	000ea883          	lw	a7,0(t4)
   10118:	02b28063          	beq	t0,a1,10138 <test+0x130>
   1011c:	ff9f0f13          	addi	t5,t5,-7
   10120:	f20f1ce3          	bnez	t5,10058 <test+0x50>
   10124:	dead0437          	lui	s0,0xdead0
   10128:	00140493          	addi	s1,s0,1 # dead0001 <last_image+0xdeabe6c1>
   1012c:	00020937          	lui	s2,0x20
   10130:	00992023          	sw	s1,0(s2) # 20000 <last_image+0xe6c0>
   10134:	0000006f          	j	10134 <test+0x12c>
   10138:	0b312623          	sw	s3,172(sp)
   1013c:	434e59b7          	lui	s3,0x434e5
   10140:	0a812c23          	sw	s0,184(sp)
   10144:	0b212823          	sw	s2,176(sp)
   10148:	0b412423          	sw	s4,168(sp)
   1014c:	0b512223          	sw	s5,164(sp)
   10150:	0b612023          	sw	s6,160(sp)
   10154:	09712e23          	sw	s7,156(sp)
   10158:	09812c23          	sw	s8,152(sp)
   1015c:	09912a23          	sw	s9,148(sp)
   10160:	09a12823          	sw	s10,144(sp)
   10164:	09b12623          	sw	s11,140(sp)
   10168:	0a912a23          	sw	s1,180(sp)
   1016c:	e0098a13          	addi	s4,s3,-512 # 434e4e00 <last_image+0x434d34c0>
   10170:	00020bb7          	lui	s7,0x20
   10174:	00011d37          	lui	s10,0x11
   10178:	80001cb7          	lui	s9,0x80001
   1017c:	00150ab7          	lui	s5,0x150
   10180:	00020b37          	lui	s6,0x20
   10184:	014ba023          	sw	s4,0(s7) # 20000 <last_image+0xe6c0>
   10188:	00000c13          	li	s8,0
   1018c:	620d0313          	addi	t1,s10,1568 # 11620 <layers+0x2c>
   10190:	400c8913          	addi	s2,s9,1024 # 80001400 <last_image+0x7ffefac0>
   10194:	00000d93          	li	s11,0
   10198:	475a8a93          	addi	s5,s5,1141 # 150475 <last_image+0x13eb35>
   1019c:	034b0b13          	addi	s6,s6,52 # 20034 <last_image+0xe6f4>
   101a0:	00000413          	li	s0,0
   101a4:	04612a23          	sw	t1,84(sp)
   101a8:	000c0c93          	mv	s9,s8
   101ac:	001893b7          	lui	t2,0x189
   101b0:	00040e37          	lui	t3,0x40
   101b4:	68838e93          	addi	t4,t2,1672 # 189688 <last_image+0x177d48>
   101b8:	060e0693          	addi	a3,t3,96 # 40060 <last_image+0x2e720>
   101bc:	3e000593          	li	a1,992
   101c0:	01dd8633          	add	a2,s11,t4
   101c4:	fe000093          	li	ra,-32
   101c8:	40d607b3          	sub	a5,a2,a3
   101cc:	fa068713          	addi	a4,a3,-96
   101d0:	0007c803          	lbu	a6,0(a5)
   101d4:	00370f93          	addi	t6,a4,3
   101d8:	00670493          	addi	s1,a4,6
   101dc:	01070023          	sb	a6,0(a4)
   101e0:	fff7c883          	lbu	a7,-1(a5)
   101e4:	00970993          	addi	s3,a4,9
   101e8:	00c70a13          	addi	s4,a4,12
   101ec:	011700a3          	sb	a7,1(a4)
   101f0:	ffe7c503          	lbu	a0,-2(a5)
   101f4:	00f70b93          	addi	s7,a4,15
   101f8:	01270c13          	addi	s8,a4,18
   101fc:	00a70123          	sb	a0,2(a4)
   10200:	0037c283          	lbu	t0,3(a5)
   10204:	01570d13          	addi	s10,a4,21
   10208:	01878793          	addi	a5,a5,24
   1020c:	005701a3          	sb	t0,3(a4)
   10210:	fea7cf03          	lbu	t5,-22(a5)
   10214:	01870713          	addi	a4,a4,24
   10218:	01ef80a3          	sb	t5,1(t6)
   1021c:	fe97c303          	lbu	t1,-23(a5)
   10220:	006f8123          	sb	t1,2(t6)
   10224:	fee7c383          	lbu	t2,-18(a5)
   10228:	fe770723          	sb	t2,-18(a4)
   1022c:	fed7ce03          	lbu	t3,-19(a5)
   10230:	01c480a3          	sb	t3,1(s1)
   10234:	fec7ce83          	lbu	t4,-20(a5)
   10238:	01d48123          	sb	t4,2(s1)
   1023c:	ff17c803          	lbu	a6,-15(a5)
   10240:	ff0708a3          	sb	a6,-15(a4)
   10244:	ff07cf83          	lbu	t6,-16(a5)
   10248:	01f980a3          	sb	t6,1(s3)
   1024c:	fef7c483          	lbu	s1,-17(a5)
   10250:	00998123          	sb	s1,2(s3)
   10254:	ff47c883          	lbu	a7,-12(a5)
   10258:	ff170a23          	sb	a7,-12(a4)
   1025c:	ff37c983          	lbu	s3,-13(a5)
   10260:	013a00a3          	sb	s3,1(s4)
   10264:	ff27c503          	lbu	a0,-14(a5)
   10268:	00aa0123          	sb	a0,2(s4)
   1026c:	ff77ca03          	lbu	s4,-9(a5)
   10270:	ff470ba3          	sb	s4,-9(a4)
   10274:	ff67c283          	lbu	t0,-10(a5)
   10278:	005b80a3          	sb	t0,1(s7)
   1027c:	ff57cf03          	lbu	t5,-11(a5)
   10280:	01eb8123          	sb	t5,2(s7)
   10284:	ffa7cb83          	lbu	s7,-6(a5)
   10288:	ff770d23          	sb	s7,-6(a4)
   1028c:	ff97c303          	lbu	t1,-7(a5)
   10290:	006c00a3          	sb	t1,1(s8)
   10294:	ff87c383          	lbu	t2,-8(a5)
   10298:	007c0123          	sb	t2,2(s8)
   1029c:	ffd7cc03          	lbu	s8,-3(a5)
   102a0:	ff870ea3          	sb	s8,-3(a4)
   102a4:	ffc7ce03          	lbu	t3,-4(a5)
   102a8:	01cd00a3          	sb	t3,1(s10)
   102ac:	ffb7ce83          	lbu	t4,-5(a5)
   102b0:	01dd0123          	sb	t4,2(s10)
   102b4:	f0e69ee3          	bne	a3,a4,101d0 <test+0x1c8>
   102b8:	fe058593          	addi	a1,a1,-32
   102bc:	06068693          	addi	a3,a3,96
   102c0:	f01594e3          	bne	a1,ra,101c8 <test+0x1c0>
   102c4:	00020737          	lui	a4,0x20
   102c8:	000207b7          	lui	a5,0x20
   102cc:	01972223          	sw	s9,4(a4) # 20004 <last_image+0xe6c4>
   102d0:	00040813          	mv	a6,s0
   102d4:	0007a423          	sw	zero,8(a5) # 20008 <last_image+0xe6c8>
   102d8:	00000a13          	li	s4,0
   102dc:	00900b93          	li	s7,9
   102e0:	00040d37          	lui	s10,0x40
   102e4:	000b0413          	mv	s0,s6
   102e8:	000a8613          	mv	a2,s5
   102ec:	00000b13          	li	s6,0
   102f0:	000c8713          	mv	a4,s9
   102f4:	000d8513          	mv	a0,s11
   102f8:	000a0a93          	mv	s5,s4
   102fc:	00040593          	mv	a1,s0
   10300:	002b1c93          	slli	s9,s6,0x2
   10304:	000a8d93          	mv	s11,s5
   10308:	000800b7          	lui	ra,0x80
   1030c:	00000413          	li	s0,0
   10310:	00300f93          	li	t6,3
   10314:	01f00393          	li	t2,31
   10318:	01b00293          	li	t0,27
   1031c:	6c000493          	li	s1,1728
   10320:	01fdfe13          	andi	t3,s11,31
   10324:	fffe0993          	addi	s3,t3,-1
   10328:	405ddf13          	srai	t5,s11,0x5
   1032c:	00000893          	li	a7,0
   10330:	0333e663          	bltu	t2,s3,1035c <test+0x354>
   10334:	ffff0313          	addi	t1,t5,-1
   10338:	0263e263          	bltu	t2,t1,1035c <test+0x354>
   1033c:	00531893          	slli	a7,t1,0x5
   10340:	01388c33          	add	s8,a7,s3
   10344:	001c1e93          	slli	t4,s8,0x1
   10348:	018e86b3          	add	a3,t4,s8
   1034c:	00dd07b3          	add	a5,s10,a3
   10350:	0007ca03          	lbu	s4,0(a5)
   10354:	419a59b3          	sra	s3,s4,s9
   10358:	00f9f893          	andi	a7,s3,15
   1035c:	00100c13          	li	s8,1
   10360:	03fc4333          	div	t1,s8,t6
   10364:	01109023          	sh	a7,0(ra) # 80000 <last_image+0x6e6c0>
   10368:	00208e93          	addi	t4,ra,2
   1036c:	00000a13          	li	s4,0
   10370:	03f366b3          	rem	a3,t1,t6
   10374:	01c687b3          	add	a5,a3,t3
   10378:	fff78993          	addi	s3,a5,-1
   1037c:	0333ee63          	bltu	t2,s3,103b8 <test+0x3b0>
   10380:	037c48b3          	div	a7,s8,s7
   10384:	01e88333          	add	t1,a7,t5
   10388:	fff30693          	addi	a3,t1,-1
   1038c:	02d3e663          	bltu	t2,a3,103b8 <test+0x3b0>
   10390:	03fc6a33          	rem	s4,s8,t6
   10394:	00569793          	slli	a5,a3,0x5
   10398:	013788b3          	add	a7,a5,s3
   1039c:	00189993          	slli	s3,a7,0x1
   103a0:	01198333          	add	t1,s3,a7
   103a4:	014306b3          	add	a3,t1,s4
   103a8:	00dd0a33          	add	s4,s10,a3
   103ac:	000a4783          	lbu	a5,0(s4)
   103b0:	4197d8b3          	sra	a7,a5,s9
   103b4:	00f8fa13          	andi	s4,a7,15
   103b8:	014e9023          	sh	s4,0(t4)
   103bc:	001c0793          	addi	a5,s8,1
   103c0:	002e8893          	addi	a7,t4,2
   103c4:	03f7cc33          	div	s8,a5,t6
   103c8:	00000993          	li	s3,0
   103cc:	03fc6eb3          	rem	t4,s8,t6
   103d0:	01ce8333          	add	t1,t4,t3
   103d4:	fff30693          	addi	a3,t1,-1
   103d8:	02d3ee63          	bltu	t2,a3,10414 <test+0x40c>
   103dc:	0377ca33          	div	s4,a5,s7
   103e0:	01ea0c33          	add	s8,s4,t5
   103e4:	fffc0e93          	addi	t4,s8,-1
   103e8:	03d3e663          	bltu	t2,t4,10414 <test+0x40c>
   103ec:	03f7e9b3          	rem	s3,a5,t6
   103f0:	005e9313          	slli	t1,t4,0x5
   103f4:	00d306b3          	add	a3,t1,a3
   103f8:	00169a13          	slli	s4,a3,0x1
   103fc:	00da0c33          	add	s8,s4,a3
   10400:	013c0eb3          	add	t4,s8,s3
   10404:	01dd09b3          	add	s3,s10,t4
   10408:	0009c303          	lbu	t1,0(s3)
   1040c:	419356b3          	sra	a3,t1,s9
   10410:	00f6f993          	andi	s3,a3,15
   10414:	00178793          	addi	a5,a5,1
   10418:	03f7ca33          	div	s4,a5,t6
   1041c:	01389023          	sh	s3,0(a7)
   10420:	00288893          	addi	a7,a7,2
   10424:	00000993          	li	s3,0
   10428:	03fa6c33          	rem	s8,s4,t6
   1042c:	01cc0eb3          	add	t4,s8,t3
   10430:	fffe8313          	addi	t1,t4,-1
   10434:	0263ee63          	bltu	t2,t1,10470 <test+0x468>
   10438:	0377c6b3          	div	a3,a5,s7
   1043c:	01e68a33          	add	s4,a3,t5
   10440:	fffa0c13          	addi	s8,s4,-1
   10444:	0383e663          	bltu	t2,s8,10470 <test+0x468>
   10448:	03f7e9b3          	rem	s3,a5,t6
   1044c:	005c1e93          	slli	t4,s8,0x5
   10450:	006e8333          	add	t1,t4,t1
   10454:	00131693          	slli	a3,t1,0x1
   10458:	00668a33          	add	s4,a3,t1
   1045c:	013a0c33          	add	s8,s4,s3
   10460:	018d09b3          	add	s3,s10,s8
   10464:	0009ce83          	lbu	t4,0(s3)
   10468:	419ed333          	sra	t1,t4,s9
   1046c:	00f37993          	andi	s3,t1,15
   10470:	00178693          	addi	a3,a5,1
   10474:	03f6ca33          	div	s4,a3,t6
   10478:	01389023          	sh	s3,0(a7)
   1047c:	00000993          	li	s3,0
   10480:	03fa6c33          	rem	s8,s4,t6
   10484:	01cc0eb3          	add	t4,s8,t3
   10488:	fffe8313          	addi	t1,t4,-1
   1048c:	0263ee63          	bltu	t2,t1,104c8 <test+0x4c0>
   10490:	0376ca33          	div	s4,a3,s7
   10494:	01ea0c33          	add	s8,s4,t5
   10498:	fffc0e93          	addi	t4,s8,-1
   1049c:	03d3e663          	bltu	t2,t4,104c8 <test+0x4c0>
   104a0:	03f6e6b3          	rem	a3,a3,t6
   104a4:	005e9993          	slli	s3,t4,0x5
   104a8:	00698333          	add	t1,s3,t1
   104ac:	00131a13          	slli	s4,t1,0x1
   104b0:	006a0c33          	add	s8,s4,t1
   104b4:	00dc0eb3          	add	t4,s8,a3
   104b8:	01dd06b3          	add	a3,s10,t4
   104bc:	0006c983          	lbu	s3,0(a3)
   104c0:	4199d333          	sra	t1,s3,s9
   104c4:	00f37993          	andi	s3,t1,15
   104c8:	00278a13          	addi	s4,a5,2
   104cc:	03fa4c33          	div	s8,s4,t6
   104d0:	01389123          	sh	s3,2(a7)
   104d4:	00000993          	li	s3,0
   104d8:	03fc6eb3          	rem	t4,s8,t6
   104dc:	01ce86b3          	add	a3,t4,t3
   104e0:	fff68313          	addi	t1,a3,-1
   104e4:	0263ee63          	bltu	t2,t1,10520 <test+0x518>
   104e8:	037a4c33          	div	s8,s4,s7
   104ec:	01ec0eb3          	add	t4,s8,t5
   104f0:	fffe8693          	addi	a3,t4,-1
   104f4:	02d3e663          	bltu	t2,a3,10520 <test+0x518>
   104f8:	03fa6a33          	rem	s4,s4,t6
   104fc:	00569993          	slli	s3,a3,0x5
   10500:	00698333          	add	t1,s3,t1
   10504:	00131c13          	slli	s8,t1,0x1
   10508:	006c0eb3          	add	t4,s8,t1
   1050c:	014e86b3          	add	a3,t4,s4
   10510:	00dd0a33          	add	s4,s10,a3
   10514:	000a4983          	lbu	s3,0(s4)
   10518:	4199d333          	sra	t1,s3,s9
   1051c:	00f37993          	andi	s3,t1,15
   10520:	00378e93          	addi	t4,a5,3
   10524:	03fecc33          	div	s8,t4,t6
   10528:	01389223          	sh	s3,4(a7)
   1052c:	00000993          	li	s3,0
   10530:	03fc66b3          	rem	a3,s8,t6
   10534:	01c68a33          	add	s4,a3,t3
   10538:	fffa0313          	addi	t1,s4,-1
   1053c:	0263ee63          	bltu	t2,t1,10578 <test+0x570>
   10540:	037ecc33          	div	s8,t4,s7
   10544:	01ec06b3          	add	a3,s8,t5
   10548:	fff68c13          	addi	s8,a3,-1
   1054c:	0383e663          	bltu	t2,s8,10578 <test+0x570>
   10550:	03feeeb3          	rem	t4,t4,t6
   10554:	005c1993          	slli	s3,s8,0x5
   10558:	00698a33          	add	s4,s3,t1
   1055c:	001a1313          	slli	t1,s4,0x1
   10560:	014306b3          	add	a3,t1,s4
   10564:	01d68c33          	add	s8,a3,t4
   10568:	018d0eb3          	add	t4,s10,s8
   1056c:	000ec983          	lbu	s3,0(t4)
   10570:	4199da33          	sra	s4,s3,s9
   10574:	00fa7993          	andi	s3,s4,15
   10578:	01389323          	sh	s3,6(a7)
   1057c:	00478793          	addi	a5,a5,4
   10580:	00888893          	addi	a7,a7,8
   10584:	e45790e3          	bne	a5,t0,103c4 <test+0x3bc>
   10588:	01b40413          	addi	s0,s0,27
   1058c:	001d8d93          	addi	s11,s11,1
   10590:	03608093          	addi	ra,ra,54
   10594:	d89416e3          	bne	s0,s1,10320 <test+0x318>
   10598:	00100db7          	lui	s11,0x100
   1059c:	80001cb7          	lui	s9,0x80001
   105a0:	800030b7          	lui	ra,0x80003
   105a4:	00004437          	lui	s0,0x4
   105a8:	00010fb7          	lui	t6,0x10
   105ac:	25bd8d93          	addi	s11,s11,603 # 10025b <last_image+0xee91b>
   105b0:	00000493          	li	s1,0
   105b4:	fff40413          	addi	s0,s0,-1 # 3fff <_start-0xc001>
   105b8:	00100993          	li	s3,1
   105bc:	ffff8a13          	addi	s4,t6,-1 # ffff <_start-0x1>
   105c0:	600c8c93          	addi	s9,s9,1536 # 80001600 <last_image+0x7ffefcc0>
   105c4:	20008c13          	addi	s8,ra,512 # 80003200 <last_image+0x7fff18c0>
   105c8:	00e12423          	sw	a4,8(sp)
   105cc:	00050293          	mv	t0,a0
   105d0:	00c12623          	sw	a2,12(sp)
   105d4:	00b12823          	sw	a1,16(sp)
   105d8:	00082737          	lui	a4,0x82
   105dc:	000d8513          	mv	a0,s11
   105e0:	00082637          	lui	a2,0x82
   105e4:	1b070593          	addi	a1,a4,432 # 821b0 <last_image+0x70870>
   105e8:	fe554383          	lbu	t2,-27(a0)
   105ec:	01060613          	addi	a2,a2,16 # 82010 <last_image+0x706d0>
   105f0:	00150513          	addi	a0,a0,1
   105f4:	f8038e13          	addi	t3,t2,-128
   105f8:	010e1f13          	slli	t5,t3,0x10
   105fc:	410f5313          	srai	t1,t5,0x10
   10600:	fe661823          	sh	t1,-16(a2)
   10604:	fff54683          	lbu	a3,-1(a0)
   10608:	f8068e93          	addi	t4,a3,-128
   1060c:	010e9793          	slli	a5,t4,0x10
   10610:	4107d893          	srai	a7,a5,0x10
   10614:	ff161923          	sh	a7,-14(a2)
   10618:	01a54083          	lbu	ra,26(a0)
   1061c:	f8008f93          	addi	t6,ra,-128
   10620:	010f9713          	slli	a4,t6,0x10
   10624:	41075393          	srai	t2,a4,0x10
   10628:	fe761a23          	sh	t2,-12(a2)
   1062c:	03554e03          	lbu	t3,53(a0)
   10630:	f80e0f13          	addi	t5,t3,-128
   10634:	010f1313          	slli	t1,t5,0x10
   10638:	41035693          	srai	a3,t1,0x10
   1063c:	fed61b23          	sh	a3,-10(a2)
   10640:	05054e83          	lbu	t4,80(a0)
   10644:	f80e8793          	addi	a5,t4,-128
   10648:	01079893          	slli	a7,a5,0x10
   1064c:	4108d093          	srai	ra,a7,0x10
   10650:	fe161c23          	sh	ra,-8(a2)
   10654:	06b54f83          	lbu	t6,107(a0)
   10658:	f80f8713          	addi	a4,t6,-128
   1065c:	01071393          	slli	t2,a4,0x10
   10660:	4103de13          	srai	t3,t2,0x10
   10664:	ffc61d23          	sh	t3,-6(a2)
   10668:	08654f03          	lbu	t5,134(a0)
   1066c:	f80f0313          	addi	t1,t5,-128
   10670:	01031693          	slli	a3,t1,0x10
   10674:	4106de93          	srai	t4,a3,0x10
   10678:	ffd61e23          	sh	t4,-4(a2)
   1067c:	0a154783          	lbu	a5,161(a0)
   10680:	f8078893          	addi	a7,a5,-128
   10684:	01089093          	slli	ra,a7,0x10
   10688:	4100df93          	srai	t6,ra,0x10
   1068c:	fff61f23          	sh	t6,-2(a2)
   10690:	f4b61ce3          	bne	a2,a1,105e8 <test+0x5e0>
   10694:	01012c23          	sw	a6,24(sp)
   10698:	00512a23          	sw	t0,20(sp)
   1069c:	0330000f          	fence	rw,rw
   106a0:	80001837          	lui	a6,0x80001
   106a4:	000012b7          	lui	t0,0x1
   106a8:	02582a23          	sw	t0,52(a6) # 80001034 <last_image+0x7ffef6f4>
   106ac:	02082c23          	sw	zero,56(a6)
   106b0:	02882e23          	sw	s0,60(a6)
   106b4:	04082e23          	sw	zero,92(a6)
   106b8:	01a00613          	li	a2,26
   106bc:	04c82223          	sw	a2,68(a6)
   106c0:	00800593          	li	a1,8
   106c4:	04b82023          	sw	a1,64(a6)
   106c8:	0d700713          	li	a4,215
   106cc:	04e82423          	sw	a4,72(a6)
   106d0:	06082023          	sw	zero,96(a6)
   106d4:	00700e13          	li	t3,7
   106d8:	01c82a23          	sw	t3,20(a6)
   106dc:	03382023          	sw	s3,32(a6)
   106e0:	02e82823          	sw	a4,48(a6)
   106e4:	00080537          	lui	a0,0x80
   106e8:	06082223          	sw	zero,100(a6)
   106ec:	00850393          	addi	t2,a0,8 # 80008 <last_image+0x6e6c8>
   106f0:	00782823          	sw	t2,16(a6)
   106f4:	00080f37          	lui	t5,0x80
   106f8:	0d800313          	li	t1,216
   106fc:	06682423          	sw	t1,104(a6)
   10700:	07ff0693          	addi	a3,t5,127 # 8007f <last_image+0x6e73f>
   10704:	04d82623          	sw	a3,76(a6)
   10708:	03382023          	sw	s3,32(a6)
   1070c:	00e82a23          	sw	a4,20(a6)
   10710:	02e82823          	sw	a4,48(a6)
   10714:	06082223          	sw	zero,100(a6)
   10718:	000fdeb7          	lui	t4,0xfd
   1071c:	000417b7          	lui	a5,0x41
   10720:	00f82823          	sw	a5,16(a6)
   10724:	07de8713          	addi	a4,t4,125 # fd07d <last_image+0xeb73d>
   10728:	000600b7          	lui	ra,0x60
   1072c:	04e82623          	sw	a4,76(a6)
   10730:	800018b7          	lui	a7,0x80001
   10734:	00108513          	addi	a0,ra,1 # 60001 <last_image+0x4e6c1>
   10738:	a0a8a023          	sw	a0,-1536(a7) # 80000a00 <last_image+0x7ffef0c0>
   1073c:	02582a23          	sw	t0,52(a6)
   10740:	00300693          	li	a3,3
   10744:	02d82c23          	sw	a3,56(a6)
   10748:	02882e23          	sw	s0,60(a6)
   1074c:	04082e23          	sw	zero,92(a6)
   10750:	10000393          	li	t2,256
   10754:	04782023          	sw	t2,64(a6)
   10758:	00f00f93          	li	t6,15
   1075c:	05f82223          	sw	t6,68(a6)
   10760:	05482423          	sw	s4,72(a6)
   10764:	06082023          	sw	zero,96(a6)
   10768:	00c82a23          	sw	a2,20(a6)
   1076c:	03382023          	sw	s3,32(a6)
   10770:	02c82823          	sw	a2,48(a6)
   10774:	06082223          	sw	zero,100(a6)
   10778:	01000613          	li	a2,16
   1077c:	00c82823          	sw	a2,16(a6)
   10780:	000fc337          	lui	t1,0xfc
   10784:	6c000f13          	li	t5,1728
   10788:	07e82423          	sw	t5,104(a6)
   1078c:	07f30e93          	addi	t4,t1,127 # fc07f <last_image+0xea73f>
   10790:	05d82623          	sw	t4,76(a6)
   10794:	03382023          	sw	s3,32(a6)
   10798:	6bf00793          	li	a5,1727
   1079c:	00f82a23          	sw	a5,20(a6)
   107a0:	02f82823          	sw	a5,48(a6)
   107a4:	06082223          	sw	zero,100(a6)
   107a8:	01a82823          	sw	s10,16(a6)
   107ac:	04e82623          	sw	a4,76(a6)
   107b0:	3c8c0737          	lui	a4,0x3c8c0
   107b4:	a0a8a023          	sw	a0,-1536(a7)
   107b8:	00470093          	addi	ra,a4,4 # 3c8c0004 <last_image+0x3c8ae6c4>
   107bc:	a018a023          	sw	ra,-1536(a7)
   107c0:	03382023          	sw	s3,32(a6)
   107c4:	1ff00f13          	li	t5,511
   107c8:	01e82a23          	sw	t5,20(a6)
   107cc:	03e82823          	sw	t5,48(a6)
   107d0:	06082223          	sw	zero,100(a6)
   107d4:	00042637          	lui	a2,0x42
   107d8:	00c82823          	sw	a2,16(a6)
   107dc:	20000793          	li	a5,512
   107e0:	000fd337          	lui	t1,0xfd
   107e4:	06f82423          	sw	a5,104(a6)
   107e8:	07f30e93          	addi	t4,t1,127 # fd07f <last_image+0xeb73f>
   107ec:	05d82623          	sw	t4,76(a6)
   107f0:	02582a23          	sw	t0,52(a6)
   107f4:	02d82c23          	sw	a3,56(a6)
   107f8:	02882e23          	sw	s0,60(a6)
   107fc:	04082e23          	sw	zero,92(a6)
   10800:	04782023          	sw	t2,64(a6)
   10804:	05f82223          	sw	t6,68(a6)
   10808:	05482423          	sw	s4,72(a6)
   1080c:	06082023          	sw	zero,96(a6)
   10810:	01c82a23          	sw	t3,20(a6)
   10814:	03382023          	sw	s3,32(a6)
   10818:	03c82823          	sw	t3,48(a6)
   1081c:	06082223          	sw	zero,100(a6)
   10820:	000fc737          	lui	a4,0xfc
   10824:	07d70093          	addi	ra,a4,125 # fc07d <last_image+0xea73d>
   10828:	00082823          	sw	zero,16(a6)
   1082c:	04182623          	sw	ra,76(a6)
   10830:	a0a8a023          	sw	a0,-1536(a7)
   10834:	03382023          	sw	s3,32(a6)
   10838:	01e82a23          	sw	t5,20(a6)
   1083c:	03e82823          	sw	t5,48(a6)
   10840:	00042f37          	lui	t5,0x42
   10844:	06082223          	sw	zero,100(a6)
   10848:	200f0613          	addi	a2,t5,512 # 42200 <last_image+0x308c0>
   1084c:	00c82823          	sw	a2,16(a6)
   10850:	06f82423          	sw	a5,104(a6)
   10854:	05d82623          	sw	t4,76(a6)
   10858:	02582a23          	sw	t0,52(a6)
   1085c:	02d82c23          	sw	a3,56(a6)
   10860:	02882e23          	sw	s0,60(a6)
   10864:	04082e23          	sw	zero,92(a6)
   10868:	04782023          	sw	t2,64(a6)
   1086c:	05f82223          	sw	t6,68(a6)
   10870:	05482423          	sw	s4,72(a6)
   10874:	06082023          	sw	zero,96(a6)
   10878:	01c82a23          	sw	t3,20(a6)
   1087c:	03382023          	sw	s3,32(a6)
   10880:	03c82823          	sw	t3,48(a6)
   10884:	06082223          	sw	zero,100(a6)
   10888:	00b82823          	sw	a1,16(a6)
   1088c:	04182623          	sw	ra,76(a6)
   10890:	a0a8a023          	sw	a0,-1536(a7)
   10894:	07800813          	li	a6,120
   10898:	a108a023          	sw	a6,-1536(a7)
   1089c:	00100513          	li	a0,1
   108a0:	00001097          	auipc	ra,0x1
   108a4:	d34080e7          	jalr	-716(ra) # 115d4 <ztaJobDone>
   108a8:	0007a2b7          	lui	t0,0x7a
   108ac:	12028693          	addi	a3,t0,288 # 7a120 <last_image+0x687e0>
   108b0:	01812803          	lw	a6,24(sp)
   108b4:	01412283          	lw	t0,20(sp)
   108b8:	800025b7          	lui	a1,0x80002
   108bc:	80058e13          	addi	t3,a1,-2048 # 80001800 <last_image+0x7ffefec0>
   108c0:	000e2883          	lw	a7,0(t3)
   108c4:	00088a63          	beqz	a7,108d8 <test+0x8d0>
   108c8:	000ca703          	lw	a4,0(s9)
   108cc:	000c2503          	lw	a0,0(s8)
   108d0:	00092603          	lw	a2,0(s2)
   108d4:	0d350663          	beq	a0,s3,109a0 <test+0x998>
   108d8:	000e2383          	lw	t2,0(t3)
   108dc:	fff68693          	addi	a3,a3,-1
   108e0:	00038a63          	beqz	t2,108f4 <test+0x8ec>
   108e4:	000ca703          	lw	a4,0(s9)
   108e8:	000c2f83          	lw	t6,0(s8)
   108ec:	00092603          	lw	a2,0(s2)
   108f0:	0b3f8863          	beq	t6,s3,109a0 <test+0x998>
   108f4:	000e2783          	lw	a5,0(t3)
   108f8:	00078a63          	beqz	a5,1090c <test+0x904>
   108fc:	000ca703          	lw	a4,0(s9)
   10900:	000c2303          	lw	t1,0(s8)
   10904:	00092603          	lw	a2,0(s2)
   10908:	09330c63          	beq	t1,s3,109a0 <test+0x998>
   1090c:	000e2e83          	lw	t4,0(t3)
   10910:	000e8a63          	beqz	t4,10924 <test+0x91c>
   10914:	000ca703          	lw	a4,0(s9)
   10918:	000c2703          	lw	a4,0(s8)
   1091c:	00092603          	lw	a2,0(s2)
   10920:	09370063          	beq	a4,s3,109a0 <test+0x998>
   10924:	000e2083          	lw	ra,0(t3)
   10928:	00008a63          	beqz	ra,1093c <test+0x934>
   1092c:	000ca703          	lw	a4,0(s9)
   10930:	000c2f03          	lw	t5,0(s8)
   10934:	00092603          	lw	a2,0(s2)
   10938:	073f0463          	beq	t5,s3,109a0 <test+0x998>
   1093c:	000e2603          	lw	a2,0(t3)
   10940:	00060a63          	beqz	a2,10954 <test+0x94c>
   10944:	000ca703          	lw	a4,0(s9)
   10948:	000c2583          	lw	a1,0(s8)
   1094c:	00092603          	lw	a2,0(s2)
   10950:	05358863          	beq	a1,s3,109a0 <test+0x998>
   10954:	000e2883          	lw	a7,0(t3)
   10958:	00088a63          	beqz	a7,1096c <test+0x964>
   1095c:	000ca703          	lw	a4,0(s9)
   10960:	000c2503          	lw	a0,0(s8)
   10964:	00092603          	lw	a2,0(s2)
   10968:	03350c63          	beq	a0,s3,109a0 <test+0x998>
   1096c:	000e2383          	lw	t2,0(t3)
   10970:	00038a63          	beqz	t2,10984 <test+0x97c>
   10974:	000ca703          	lw	a4,0(s9)
   10978:	000c2f83          	lw	t6,0(s8)
   1097c:	00092603          	lw	a2,0(s2)
   10980:	033f8063          	beq	t6,s3,109a0 <test+0x998>
   10984:	ff968693          	addi	a3,a3,-7
   10988:	f2069ce3          	bnez	a3,108c0 <test+0x8b8>
   1098c:	dead0937          	lui	s2,0xdead0
   10990:	00190b93          	addi	s7,s2,1 # dead0001 <last_image+0xdeabe6c1>
   10994:	00020d37          	lui	s10,0x20
   10998:	017d2023          	sw	s7,0(s10) # 20000 <last_image+0xe6c0>
   1099c:	0000006f          	j	1099c <test+0x994>
   109a0:	0000500f          	.word	0x0000500f
   109a4:	4e0b0863          	beqz	s6,10e94 <test+0xe8c>
   109a8:	40b840b7          	lui	ra,0x40b84
   109ac:	00749f13          	slli	t5,s1,0x7
   109b0:	00084fb7          	lui	t6,0x84
   109b4:	00000513          	li	a0,0
   109b8:	00002eb7          	lui	t4,0x2
   109bc:	00100e37          	lui	t3,0x100
   109c0:	21208313          	addi	t1,ra,530 # 40b84212 <last_image+0x40b728d2>
   109c4:	000505b7          	lui	a1,0x50
   109c8:	0ff00613          	li	a2,255
   109cc:	20000713          	li	a4,512
   109d0:	08c0006f          	j	10a5c <test+0xa54>
   109d4:	0ff00793          	li	a5,255
   109d8:	00f08023          	sb	a5,0(ra)
   109dc:	00150513          	addi	a0,a0,1
   109e0:	002fd083          	lhu	ra,2(t6) # 84002 <last_image+0x726c2>
   109e4:	00757693          	andi	a3,a0,7
   109e8:	002f8393          	addi	t2,t6,2
   109ec:	009688b3          	add	a7,a3,s1
   109f0:	007f0fb3          	add	t6,t5,t2
   109f4:	00289693          	slli	a3,a7,0x2
   109f8:	01fe87b3          	add	a5,t4,t6
   109fc:	01009093          	slli	ra,ra,0x10
   10a00:	00de0fb3          	add	t6,t3,a3
   10a04:	00079783          	lh	a5,0(a5) # 41000 <last_image+0x2f6c0>
   10a08:	4100d693          	srai	a3,ra,0x10
   10a0c:	5acfaf83          	lw	t6,1452(t6)
   10a10:	00469093          	slli	ra,a3,0x4
   10a14:	40355693          	srai	a3,a0,0x3
   10a18:	001787b3          	add	a5,a5,ra
   10a1c:	015680b3          	add	ra,a3,s5
   10a20:	01f78fb3          	add	t6,a5,t6
   10a24:	00509693          	slli	a3,ra,0x5
   10a28:	026f97b3          	mulh	a5,t6,t1
   10a2c:	02078093          	addi	ra,a5,32
   10a30:	4060d793          	srai	a5,ra,0x6
   10a34:	011686b3          	add	a3,a3,a7
   10a38:	fff7cf93          	not	t6,a5
   10a3c:	41ffd893          	srai	a7,t6,0x1f
   10a40:	00d580b3          	add	ra,a1,a3
   10a44:	08f65263          	bge	a2,a5,10ac8 <test+0xac0>
   10a48:	0ff00793          	li	a5,255
   10a4c:	00f08023          	sb	a5,0(ra)
   10a50:	00150513          	addi	a0,a0,1
   10a54:	00238f93          	addi	t6,t2,2
   10a58:	08e50263          	beq	a0,a4,10adc <test+0xad4>
   10a5c:	000fd083          	lhu	ra,0(t6)
   10a60:	00757893          	andi	a7,a0,7
   10a64:	009888b3          	add	a7,a7,s1
   10a68:	01ff03b3          	add	t2,t5,t6
   10a6c:	00289693          	slli	a3,a7,0x2
   10a70:	007e87b3          	add	a5,t4,t2
   10a74:	01009093          	slli	ra,ra,0x10
   10a78:	00de03b3          	add	t2,t3,a3
   10a7c:	00079783          	lh	a5,0(a5)
   10a80:	4100d693          	srai	a3,ra,0x10
   10a84:	5ac3a383          	lw	t2,1452(t2)
   10a88:	00469093          	slli	ra,a3,0x4
   10a8c:	40355693          	srai	a3,a0,0x3
   10a90:	001787b3          	add	a5,a5,ra
   10a94:	015680b3          	add	ra,a3,s5
   10a98:	007783b3          	add	t2,a5,t2
   10a9c:	00509693          	slli	a3,ra,0x5
   10aa0:	026397b3          	mulh	a5,t2,t1
   10aa4:	02078093          	addi	ra,a5,32
   10aa8:	4060d793          	srai	a5,ra,0x6
   10aac:	011686b3          	add	a3,a3,a7
   10ab0:	fff7c393          	not	t2,a5
   10ab4:	41f3d893          	srai	a7,t2,0x1f
   10ab8:	00d580b3          	add	ra,a1,a3
   10abc:	f0f64ce3          	blt	a2,a5,109d4 <test+0x9cc>
   10ac0:	0117f7b3          	and	a5,a5,a7
   10ac4:	f15ff06f          	j	109d8 <test+0x9d0>
   10ac8:	0117f7b3          	and	a5,a5,a7
   10acc:	00f08023          	sb	a5,0(ra)
   10ad0:	00150513          	addi	a0,a0,1
   10ad4:	00238f93          	addi	t6,t2,2
   10ad8:	f8e512e3          	bne	a0,a4,10a5c <test+0xa54>
   10adc:	00848493          	addi	s1,s1,8
   10ae0:	02000f13          	li	t5,32
   10ae4:	0d8d8d93          	addi	s11,s11,216
   10ae8:	afe498e3          	bne	s1,t5,105d8 <test+0x5d0>
   10aec:	000a8993          	mv	s3,s5
   10af0:	04098a13          	addi	s4,s3,64
   10af4:	40000c13          	li	s8,1024
   10af8:	00812c83          	lw	s9,8(sp)
   10afc:	00c12a83          	lw	s5,12(sp)
   10b00:	01012403          	lw	s0,16(sp)
   10b04:	00028d93          	mv	s11,t0
   10b08:	ff8a1063          	bne	s4,s8,102e8 <test+0x2e0>
   10b0c:	000202b7          	lui	t0,0x20
   10b10:	00020d37          	lui	s10,0x20
   10b14:	00428713          	addi	a4,t0,4 # 20004 <last_image+0xe6c4>
   10b18:	05412b83          	lw	s7,84(sp)
   10b1c:	000b0993          	mv	s3,s6
   10b20:	008d0593          	addi	a1,s10,8 # 20008 <last_image+0xe6c8>
   10b24:	01972023          	sw	s9,0(a4)
   10b28:	00002eb7          	lui	t4,0x2
   10b2c:	0135a023          	sw	s3,0(a1) # 50000 <last_image+0x3e6c0>
   10b30:	00600e13          	li	t3,6
   10b34:	00040b13          	mv	s6,s0
   10b38:	00050c37          	lui	s8,0x50
   10b3c:	00080413          	mv	s0,a6
   10b40:	000403b7          	lui	t2,0x40
   10b44:	080e8613          	addi	a2,t4,128 # 2080 <_start-0xdf80>
   10b48:	0ff00d13          	li	s10,255
   10b4c:	23c98863          	beq	s3,t3,10d7c <test+0xd74>
   10b50:	000bae83          	lw	t4,0(s7)
   10b54:	004baf03          	lw	t5,4(s7)
   10b58:	00cbaf83          	lw	t6,12(s7)
   10b5c:	1fd05a63          	blez	t4,10d50 <test+0xd48>
   10b60:	03ef8e33          	mul	t3,t6,t5
   10b64:	018ba283          	lw	t0,24(s7)
   10b68:	008ba303          	lw	t1,8(s7)
   10b6c:	001006b7          	lui	a3,0x100
   10b70:	010ba503          	lw	a0,16(s7)
   10b74:	005680b3          	add	ra,a3,t0
   10b78:	04612623          	sw	t1,76(sp)
   10b7c:	00058293          	mv	t0,a1
   10b80:	04112823          	sw	ra,80(sp)
   10b84:	00038813          	mv	a6,t2
   10b88:	03df0a33          	mul	s4,t5,t4
   10b8c:	00000693          	li	a3,0
   10b90:	00090593          	mv	a1,s2
   10b94:	00000913          	li	s2,0
   10b98:	04c12783          	lw	a5,76(sp)
   10b9c:	5ef05e63          	blez	a5,11198 <test+0x1190>
   10ba0:	01c12e23          	sw	t3,28(sp)
   10ba4:	07512223          	sw	s5,100(sp)
   10ba8:	06912823          	sw	s1,112(sp)
   10bac:	05912c23          	sw	s9,88(sp)
   10bb0:	000f8e13          	mv	t3,t6
   10bb4:	04812e23          	sw	s0,92(sp)
   10bb8:	07b12023          	sw	s11,96(sp)
   10bbc:	07612423          	sw	s6,104(sp)
   10bc0:	07312623          	sw	s3,108(sp)
   10bc4:	06712a23          	sw	t2,116(sp)
   10bc8:	00090a93          	mv	s5,s2
   10bcc:	00080793          	mv	a5,a6
   10bd0:	06e12c23          	sw	a4,120(sp)
   10bd4:	00028493          	mv	s1,t0
   10bd8:	00058093          	mv	ra,a1
   10bdc:	024bac83          	lw	s9,36(s7)
   10be0:	04c12383          	lw	t2,76(sp)
   10be4:	01cbad83          	lw	s11,28(s7)
   10be8:	020ba983          	lw	s3,32(s7)
   10bec:	028bab03          	lw	s6,40(s7)
   10bf0:	ffec8413          	addi	s0,s9,-2
   10bf4:	00778333          	add	t1,a5,t2
   10bf8:	00078593          	mv	a1,a5
   10bfc:	00100713          	li	a4,1
   10c00:	05012783          	lw	a5,80(sp)
   10c04:	fffc8913          	addi	s2,s9,-1
   10c08:	001002b7          	lui	t0,0x100
   10c0c:	008718b3          	sll	a7,a4,s0
   10c10:	01b28fb3          	add	t6,t0,s11
   10c14:	03312c23          	sw	s3,56(sp)
   10c18:	03112e23          	sw	a7,60(sp)
   10c1c:	05212023          	sw	s2,64(sp)
   10c20:	05612223          	sw	s6,68(sp)
   10c24:	06a12e23          	sw	a0,124(sp)
   10c28:	05712423          	sw	s7,72(sp)
   10c2c:	02612a23          	sw	t1,52(sp)
   10c30:	00048d93          	mv	s11,s1
   10c34:	00060c93          	mv	s9,a2
   10c38:	00008293          	mv	t0,ra
   10c3c:	000fa703          	lw	a4,0(t6)
   10c40:	07c05663          	blez	t3,10cac <test+0xca4>
   10c44:	04812483          	lw	s1,72(sp)
   10c48:	02b12223          	sw	a1,36(sp)
   10c4c:	02d12423          	sw	a3,40(sp)
   10c50:	0144ab83          	lw	s7,20(s1)
   10c54:	03c12623          	sw	t3,44(sp)
   10c58:	03f12823          	sw	t6,48(sp)
   10c5c:	417680b3          	sub	ra,a3,s7
   10c60:	03d08633          	mul	a2,ra,t4
   10c64:	417e0533          	sub	a0,t3,s7
   10c68:	00a689b3          	add	s3,a3,a0
   10c6c:	00aa8433          	add	s0,s5,a0
   10c70:	03712023          	sw	s7,32(sp)
   10c74:	00098493          	mv	s1,s3
   10c78:	41760b33          	sub	s6,a2,s7
   10c7c:	015b08b3          	add	a7,s6,s5
   10c80:	03e88633          	mul	a2,a7,t5
   10c84:	2fd0ea63          	bltu	ra,t4,10f78 <test+0xf70>
   10c88:	01c12903          	lw	s2,28(sp)
   10c8c:	012787b3          	add	a5,a5,s2
   10c90:	00108093          	addi	ra,ra,1
   10c94:	01460633          	add	a2,a2,s4
   10c98:	fe1496e3          	bne	s1,ra,10c84 <test+0xc7c>
   10c9c:	02412583          	lw	a1,36(sp)
   10ca0:	02812683          	lw	a3,40(sp)
   10ca4:	02c12e03          	lw	t3,44(sp)
   10ca8:	03012f83          	lw	t6,48(sp)
   10cac:	03812403          	lw	s0,56(sp)
   10cb0:	028718b3          	mulh	a7,a4,s0
   10cb4:	03c12703          	lw	a4,60(sp)
   10cb8:	04012b03          	lw	s6,64(sp)
   10cbc:	04412383          	lw	t2,68(sp)
   10cc0:	00e88bb3          	add	s7,a7,a4
   10cc4:	416bd9b3          	sra	s3,s7,s6
   10cc8:	00798333          	add	t1,s3,t2
   10ccc:	00158593          	addi	a1,a1,1
   10cd0:	4a6d5c63          	bge	s10,t1,11188 <test+0x1180>
   10cd4:	0ff00493          	li	s1,255
   10cd8:	03412903          	lw	s2,52(sp)
   10cdc:	fe958fa3          	sb	s1,-1(a1)
   10ce0:	004f8f93          	addi	t6,t6,4
   10ce4:	f5259ce3          	bne	a1,s2,10c3c <test+0xc34>
   10ce8:	07c12503          	lw	a0,124(sp)
   10cec:	04812b83          	lw	s7,72(sp)
   10cf0:	00090793          	mv	a5,s2
   10cf4:	00aa8ab3          	add	s5,s5,a0
   10cf8:	000d8493          	mv	s1,s11
   10cfc:	000c8613          	mv	a2,s9
   10d00:	00028093          	mv	ra,t0
   10d04:	eddacce3          	blt	s5,t4,10bdc <test+0xbd4>
   10d08:	000e0f93          	mv	t6,t3
   10d0c:	00048293          	mv	t0,s1
   10d10:	05812c83          	lw	s9,88(sp)
   10d14:	01c12e03          	lw	t3,28(sp)
   10d18:	05c12403          	lw	s0,92(sp)
   10d1c:	06012d83          	lw	s11,96(sp)
   10d20:	06412a83          	lw	s5,100(sp)
   10d24:	06812b03          	lw	s6,104(sp)
   10d28:	06c12983          	lw	s3,108(sp)
   10d2c:	07412383          	lw	t2,116(sp)
   10d30:	07812703          	lw	a4,120(sp)
   10d34:	07012483          	lw	s1,112(sp)
   10d38:	00090813          	mv	a6,s2
   10d3c:	00008593          	mv	a1,ra
   10d40:	00a686b3          	add	a3,a3,a0
   10d44:	e5d6c8e3          	blt	a3,t4,10b94 <test+0xb8c>
   10d48:	00058913          	mv	s2,a1
   10d4c:	00028593          	mv	a1,t0
   10d50:	00198993          	addi	s3,s3,1
   10d54:	00700f13          	li	t5,7
   10d58:	000c0e93          	mv	t4,s8
   10d5c:	02cb8b93          	addi	s7,s7,44
   10d60:	00038c13          	mv	s8,t2
   10d64:	45e98063          	beq	s3,t5,111a4 <test+0x119c>
   10d68:	01972023          	sw	s9,0(a4)
   10d6c:	0135a023          	sw	s3,0(a1)
   10d70:	00600e13          	li	t3,6
   10d74:	000e8393          	mv	t2,t4
   10d78:	ddc99ce3          	bne	s3,t3,10b50 <test+0xb48>
   10d7c:	00002337          	lui	t1,0x2
   10d80:	006c08b3          	add	a7,s8,t1
   10d84:	000c0513          	mv	a0,s8
   10d88:	00cc0333          	add	t1,s8,a2
   10d8c:	40a886b3          	sub	a3,a7,a0
   10d90:	f8068093          	addi	ra,a3,-128 # fff80 <last_image+0xee640>
   10d94:	0070d793          	srli	a5,ra,0x7
   10d98:	00178f93          	addi	t6,a5,1
   10d9c:	007ff813          	andi	a6,t6,7
   10da0:	00050e13          	mv	t3,a0
   10da4:	00048693          	mv	a3,s1
   10da8:	08080663          	beqz	a6,10e34 <test+0xe2c>
   10dac:	00100f13          	li	t5,1
   10db0:	07e80a63          	beq	a6,t5,10e24 <test+0xe1c>
   10db4:	00200a13          	li	s4,2
   10db8:	07480063          	beq	a6,s4,10e18 <test+0xe10>
   10dbc:	00300293          	li	t0,3
   10dc0:	04580663          	beq	a6,t0,10e0c <test+0xe04>
   10dc4:	00400e93          	li	t4,4
   10dc8:	03d80c63          	beq	a6,t4,10e00 <test+0xdf8>
   10dcc:	00500093          	li	ra,5
   10dd0:	02180263          	beq	a6,ra,10df4 <test+0xdec>
   10dd4:	00600793          	li	a5,6
   10dd8:	00f80863          	beq	a6,a5,10de8 <test+0xde0>
   10ddc:	00054683          	lbu	a3,0(a0)
   10de0:	08050e13          	addi	t3,a0,128
   10de4:	00d486b3          	add	a3,s1,a3
   10de8:	000e4f83          	lbu	t6,0(t3) # 100000 <last_image+0xee6c0>
   10dec:	080e0e13          	addi	t3,t3,128
   10df0:	01f686b3          	add	a3,a3,t6
   10df4:	000e4803          	lbu	a6,0(t3)
   10df8:	080e0e13          	addi	t3,t3,128
   10dfc:	010686b3          	add	a3,a3,a6
   10e00:	000e4f03          	lbu	t5,0(t3)
   10e04:	080e0e13          	addi	t3,t3,128
   10e08:	01e686b3          	add	a3,a3,t5
   10e0c:	000e4a03          	lbu	s4,0(t3)
   10e10:	080e0e13          	addi	t3,t3,128
   10e14:	014686b3          	add	a3,a3,s4
   10e18:	000e4283          	lbu	t0,0(t3)
   10e1c:	080e0e13          	addi	t3,t3,128
   10e20:	005686b3          	add	a3,a3,t0
   10e24:	000e4e83          	lbu	t4,0(t3)
   10e28:	080e0e13          	addi	t3,t3,128
   10e2c:	01d686b3          	add	a3,a3,t4
   10e30:	05c88663          	beq	a7,t3,10e7c <test+0xe74>
   10e34:	000e4083          	lbu	ra,0(t3)
   10e38:	080e4783          	lbu	a5,128(t3)
   10e3c:	100e4f03          	lbu	t5,256(t3)
   10e40:	00168fb3          	add	t6,a3,ra
   10e44:	180e4803          	lbu	a6,384(t3)
   10e48:	200e4a03          	lbu	s4,512(t3)
   10e4c:	00ff82b3          	add	t0,t6,a5
   10e50:	01e286b3          	add	a3,t0,t5
   10e54:	280e4e83          	lbu	t4,640(t3)
   10e58:	300e4083          	lbu	ra,768(t3)
   10e5c:	010687b3          	add	a5,a3,a6
   10e60:	380e4f03          	lbu	t5,896(t3)
   10e64:	01478833          	add	a6,a5,s4
   10e68:	01d80fb3          	add	t6,a6,t4
   10e6c:	001f8a33          	add	s4,t6,ra
   10e70:	400e0e13          	addi	t3,t3,1024
   10e74:	01ea06b3          	add	a3,s4,t5
   10e78:	fbc89ee3          	bne	a7,t3,10e34 <test+0xe2c>
   10e7c:	4066de13          	srai	t3,a3,0x6
   10e80:	01c50023          	sb	t3,0(a0)
   10e84:	00188893          	addi	a7,a7,1
   10e88:	00150513          	addi	a0,a0,1
   10e8c:	f11310e3          	bne	t1,a7,10d8c <test+0xd84>
   10e90:	cc1ff06f          	j	10b50 <test+0xb48>
   10e94:	00084e37          	lui	t3,0x84
   10e98:	00749e93          	slli	t4,s1,0x7
   10e9c:	000847b7          	lui	a5,0x84
   10ea0:	000020b7          	lui	ra,0x2
   10ea4:	400e0313          	addi	t1,t3,1024 # 84400 <last_image+0x72ac0>
   10ea8:	0007df03          	lhu	t5,0(a5) # 84000 <last_image+0x726c0>
   10eac:	01d78733          	add	a4,a5,t4
   10eb0:	00e08633          	add	a2,ra,a4
   10eb4:	01e61023          	sh	t5,0(a2) # 42000 <last_image+0x306c0>
   10eb8:	0027d583          	lhu	a1,2(a5)
   10ebc:	00278893          	addi	a7,a5,2
   10ec0:	01d88533          	add	a0,a7,t4
   10ec4:	00a083b3          	add	t2,ra,a0
   10ec8:	00b39023          	sh	a1,0(t2) # 40000 <last_image+0x2e6c0>
   10ecc:	0047df83          	lhu	t6,4(a5)
   10ed0:	00478693          	addi	a3,a5,4
   10ed4:	01d68e33          	add	t3,a3,t4
   10ed8:	01c08f33          	add	t5,ra,t3
   10edc:	01ff1023          	sh	t6,0(t5)
   10ee0:	0067d603          	lhu	a2,6(a5)
   10ee4:	00678713          	addi	a4,a5,6
   10ee8:	01d705b3          	add	a1,a4,t4
   10eec:	00b088b3          	add	a7,ra,a1
   10ef0:	00c89023          	sh	a2,0(a7)
   10ef4:	0087d503          	lhu	a0,8(a5)
   10ef8:	00878393          	addi	t2,a5,8
   10efc:	01d38fb3          	add	t6,t2,t4
   10f00:	01f086b3          	add	a3,ra,t6
   10f04:	00a69023          	sh	a0,0(a3)
   10f08:	00a7de03          	lhu	t3,10(a5)
   10f0c:	00a78f13          	addi	t5,a5,10
   10f10:	01df0633          	add	a2,t5,t4
   10f14:	00c08733          	add	a4,ra,a2
   10f18:	01c71023          	sh	t3,0(a4)
   10f1c:	00c7d583          	lhu	a1,12(a5)
   10f20:	00c78893          	addi	a7,a5,12
   10f24:	01d88533          	add	a0,a7,t4
   10f28:	00a083b3          	add	t2,ra,a0
   10f2c:	00b39023          	sh	a1,0(t2)
   10f30:	00e7df83          	lhu	t6,14(a5)
   10f34:	00e78693          	addi	a3,a5,14
   10f38:	01d68e33          	add	t3,a3,t4
   10f3c:	01c08f33          	add	t5,ra,t3
   10f40:	01ff1023          	sh	t6,0(t5)
   10f44:	01078793          	addi	a5,a5,16
   10f48:	f66790e3          	bne	a5,t1,10ea8 <test+0xea0>
   10f4c:	00848493          	addi	s1,s1,8
   10f50:	02000e93          	li	t4,32
   10f54:	01d48663          	beq	s1,t4,10f60 <test+0xf58>
   10f58:	0d8d8d93          	addi	s11,s11,216
   10f5c:	e7cff06f          	j	105d8 <test+0x5d0>
   10f60:	00812703          	lw	a4,8(sp)
   10f64:	00c12603          	lw	a2,12(sp)
   10f68:	01012583          	lw	a1,16(sp)
   10f6c:	00028513          	mv	a0,t0
   10f70:	00100b13          	li	s6,1
   10f74:	b8cff06f          	j	10300 <test+0x2f8>
   10f78:	02012683          	lw	a3,32(sp)
   10f7c:	00060813          	mv	a6,a2
   10f80:	00912a23          	sw	s1,20(sp)
   10f84:	40da8533          	sub	a0,s5,a3
   10f88:	01412c23          	sw	s4,24(sp)
   10f8c:	00060913          	mv	s2,a2
   10f90:	03d56263          	bltu	a0,t4,10fb4 <test+0xfac>
   10f94:	01e787b3          	add	a5,a5,t5
   10f98:	00150513          	addi	a0,a0,1
   10f9c:	01e80833          	add	a6,a6,t5
   10fa0:	fea418e3          	bne	s0,a0,10f90 <test+0xf88>
   10fa4:	01412483          	lw	s1,20(sp)
   10fa8:	01812a03          	lw	s4,24(sp)
   10fac:	00090613          	mv	a2,s2
   10fb0:	ce1ff06f          	j	10c90 <test+0xc88>
   10fb4:	ffe052e3          	blez	t5,10f98 <test+0xf90>
   10fb8:	007f7593          	andi	a1,t5,7
   10fbc:	010c0633          	add	a2,s8,a6
   10fc0:	01e784b3          	add	s1,a5,t5
   10fc4:	0e058e63          	beqz	a1,110c0 <test+0x10b8>
   10fc8:	00100a13          	li	s4,1
   10fcc:	0d458a63          	beq	a1,s4,110a0 <test+0x1098>
   10fd0:	00200e13          	li	t3,2
   10fd4:	0bc58863          	beq	a1,t3,11084 <test+0x107c>
   10fd8:	00300f93          	li	t6,3
   10fdc:	09f58663          	beq	a1,t6,11068 <test+0x1060>
   10fe0:	00400393          	li	t2,4
   10fe4:	06758463          	beq	a1,t2,1104c <test+0x1044>
   10fe8:	00500313          	li	t1,5
   10fec:	04658263          	beq	a1,t1,11030 <test+0x1028>
   10ff0:	00600b93          	li	s7,6
   10ff4:	03758063          	beq	a1,s7,11014 <test+0x100c>
   10ff8:	0007c983          	lbu	s3,0(a5)
   10ffc:	00064b03          	lbu	s6,0(a2)
   11000:	00178793          	addi	a5,a5,1
   11004:	f8098893          	addi	a7,s3,-128
   11008:	036886b3          	mul	a3,a7,s6
   1100c:	00160613          	addi	a2,a2,1
   11010:	00d70733          	add	a4,a4,a3
   11014:	0007c583          	lbu	a1,0(a5)
   11018:	00064a03          	lbu	s4,0(a2)
   1101c:	00178793          	addi	a5,a5,1
   11020:	f8058e13          	addi	t3,a1,-128
   11024:	034e0fb3          	mul	t6,t3,s4
   11028:	00160613          	addi	a2,a2,1
   1102c:	01f70733          	add	a4,a4,t6
   11030:	0007c383          	lbu	t2,0(a5)
   11034:	00064303          	lbu	t1,0(a2)
   11038:	00178793          	addi	a5,a5,1
   1103c:	f8038b93          	addi	s7,t2,-128
   11040:	026b89b3          	mul	s3,s7,t1
   11044:	00160613          	addi	a2,a2,1
   11048:	01370733          	add	a4,a4,s3
   1104c:	0007c883          	lbu	a7,0(a5)
   11050:	00064b03          	lbu	s6,0(a2)
   11054:	00178793          	addi	a5,a5,1
   11058:	f8088693          	addi	a3,a7,-128
   1105c:	036685b3          	mul	a1,a3,s6
   11060:	00160613          	addi	a2,a2,1
   11064:	00b70733          	add	a4,a4,a1
   11068:	0007ca03          	lbu	s4,0(a5)
   1106c:	00064e03          	lbu	t3,0(a2)
   11070:	00178793          	addi	a5,a5,1
   11074:	f80a0f93          	addi	t6,s4,-128
   11078:	03cf83b3          	mul	t2,t6,t3
   1107c:	00160613          	addi	a2,a2,1
   11080:	00770733          	add	a4,a4,t2
   11084:	0007c303          	lbu	t1,0(a5)
   11088:	00064b83          	lbu	s7,0(a2)
   1108c:	00178793          	addi	a5,a5,1
   11090:	f8030993          	addi	s3,t1,-128 # 1f80 <_start-0xe080>
   11094:	037988b3          	mul	a7,s3,s7
   11098:	00160613          	addi	a2,a2,1
   1109c:	01170733          	add	a4,a4,a7
   110a0:	0007c683          	lbu	a3,0(a5)
   110a4:	00064b03          	lbu	s6,0(a2)
   110a8:	00178793          	addi	a5,a5,1
   110ac:	f8068593          	addi	a1,a3,-128
   110b0:	03658a33          	mul	s4,a1,s6
   110b4:	00160613          	addi	a2,a2,1
   110b8:	01470733          	add	a4,a4,s4
   110bc:	ec978ee3          	beq	a5,s1,10f98 <test+0xf90>
   110c0:	01d12423          	sw	t4,8(sp)
   110c4:	01e12623          	sw	t5,12(sp)
   110c8:	01812823          	sw	s8,16(sp)
   110cc:	0007ce03          	lbu	t3,0(a5)
   110d0:	00064383          	lbu	t2,0(a2)
   110d4:	0017cf83          	lbu	t6,1(a5)
   110d8:	00164583          	lbu	a1,1(a2)
   110dc:	0027cf03          	lbu	t5,2(a5)
   110e0:	f80e0313          	addi	t1,t3,-128
   110e4:	0037ce83          	lbu	t4,3(a5)
   110e8:	00264c03          	lbu	s8,2(a2)
   110ec:	027306b3          	mul	a3,t1,t2
   110f0:	0047ce03          	lbu	t3,4(a5)
   110f4:	00364b83          	lbu	s7,3(a2)
   110f8:	f80f8f93          	addi	t6,t6,-128
   110fc:	0057c303          	lbu	t1,5(a5)
   11100:	00464b03          	lbu	s6,4(a2)
   11104:	f80f0f13          	addi	t5,t5,-128
   11108:	0067c883          	lbu	a7,6(a5)
   1110c:	00564a03          	lbu	s4,5(a2)
   11110:	f80e8e93          	addi	t4,t4,-128
   11114:	02bf8fb3          	mul	t6,t6,a1
   11118:	00664983          	lbu	s3,6(a2)
   1111c:	0077c583          	lbu	a1,7(a5)
   11120:	f80e0e13          	addi	t3,t3,-128
   11124:	00764383          	lbu	t2,7(a2)
   11128:	f8030313          	addi	t1,t1,-128
   1112c:	f8088893          	addi	a7,a7,-128
   11130:	f8058593          	addi	a1,a1,-128
   11134:	00d70733          	add	a4,a4,a3
   11138:	00878793          	addi	a5,a5,8
   1113c:	038f0c33          	mul	s8,t5,s8
   11140:	01f706b3          	add	a3,a4,t6
   11144:	00860613          	addi	a2,a2,8
   11148:	037e8bb3          	mul	s7,t4,s7
   1114c:	01868f33          	add	t5,a3,s8
   11150:	036e0b33          	mul	s6,t3,s6
   11154:	017f0eb3          	add	t4,t5,s7
   11158:	03430a33          	mul	s4,t1,s4
   1115c:	016e8e33          	add	t3,t4,s6
   11160:	033889b3          	mul	s3,a7,s3
   11164:	014e0fb3          	add	t6,t3,s4
   11168:	027583b3          	mul	t2,a1,t2
   1116c:	013f8333          	add	t1,t6,s3
   11170:	00730733          	add	a4,t1,t2
   11174:	f4979ce3          	bne	a5,s1,110cc <test+0x10c4>
   11178:	00812e83          	lw	t4,8(sp)
   1117c:	00c12f03          	lw	t5,12(sp)
   11180:	01012c03          	lw	s8,16(sp)
   11184:	e15ff06f          	j	10f98 <test+0xf90>
   11188:	fff34513          	not	a0,t1
   1118c:	41f55813          	srai	a6,a0,0x1f
   11190:	010374b3          	and	s1,t1,a6
   11194:	b45ff06f          	j	10cd8 <test+0xcd0>
   11198:	00a90933          	add	s2,s2,a0
   1119c:	9fd94ee3          	blt	s2,t4,10b98 <test+0xb90>
   111a0:	ba1ff06f          	j	10d40 <test+0xd38>
   111a4:	0003cd03          	lbu	s10,0(t2)
   111a8:	fdab2e23          	sw	s10,-36(s6)
   111ac:	0003cc03          	lbu	s8,0(t2)
   111b0:	ff7aca03          	lbu	s4,-9(s5)
   111b4:	014c0463          	beq	s8,s4,111bc <test+0x11b4>
   111b8:	00140413          	addi	s0,s0,1
   111bc:	0013c603          	lbu	a2,1(t2)
   111c0:	fecb2023          	sw	a2,-32(s6)
   111c4:	0013ce03          	lbu	t3,1(t2)
   111c8:	ff8ac283          	lbu	t0,-8(s5)
   111cc:	005e0463          	beq	t3,t0,111d4 <test+0x11cc>
   111d0:	00140413          	addi	s0,s0,1
   111d4:	0023c883          	lbu	a7,2(t2)
   111d8:	ff1b2223          	sw	a7,-28(s6)
   111dc:	0023cb83          	lbu	s7,2(t2)
   111e0:	ff9ac703          	lbu	a4,-7(s5)
   111e4:	00eb8463          	beq	s7,a4,111ec <test+0x11e4>
   111e8:	00140413          	addi	s0,s0,1
   111ec:	0033c983          	lbu	s3,3(t2)
   111f0:	ff3b2423          	sw	s3,-24(s6)
   111f4:	0033c303          	lbu	t1,3(t2)
   111f8:	ffaac583          	lbu	a1,-6(s5)
   111fc:	00b30463          	beq	t1,a1,11204 <test+0x11fc>
   11200:	00140413          	addi	s0,s0,1
   11204:	0043c803          	lbu	a6,4(t2)
   11208:	ff0b2623          	sw	a6,-20(s6)
   1120c:	0043cf83          	lbu	t6,4(t2)
   11210:	ffbac503          	lbu	a0,-5(s5)
   11214:	00af8463          	beq	t6,a0,1121c <test+0x1214>
   11218:	00140413          	addi	s0,s0,1
   1121c:	0053c783          	lbu	a5,5(t2)
   11220:	fefb2823          	sw	a5,-16(s6)
   11224:	0053c483          	lbu	s1,5(t2)
   11228:	ffcac083          	lbu	ra,-4(s5)
   1122c:	00148463          	beq	s1,ra,11234 <test+0x122c>
   11230:	00140413          	addi	s0,s0,1
   11234:	0063c683          	lbu	a3,6(t2)
   11238:	fedb2a23          	sw	a3,-12(s6)
   1123c:	0063ce83          	lbu	t4,6(t2)
   11240:	ffdacf03          	lbu	t5,-3(s5)
   11244:	01ee8463          	beq	t4,t5,1124c <test+0x1244>
   11248:	00140413          	addi	s0,s0,1
   1124c:	0073cd03          	lbu	s10,7(t2)
   11250:	ffab2c23          	sw	s10,-8(s6)
   11254:	0073cc03          	lbu	s8,7(t2)
   11258:	ffeaca03          	lbu	s4,-2(s5)
   1125c:	014c0463          	beq	s8,s4,11264 <test+0x125c>
   11260:	00140413          	addi	s0,s0,1
   11264:	0083c603          	lbu	a2,8(t2)
   11268:	fecb2e23          	sw	a2,-4(s6)
   1126c:	0083ce03          	lbu	t3,8(t2)
   11270:	fffac283          	lbu	t0,-1(s5)
   11274:	005e0463          	beq	t3,t0,1127c <test+0x1274>
   11278:	00140413          	addi	s0,s0,1
   1127c:	0093c883          	lbu	a7,9(t2)
   11280:	011b2023          	sw	a7,0(s6)
   11284:	0093c383          	lbu	t2,9(t2)
   11288:	000acb83          	lbu	s7,0(s5)
   1128c:	01738463          	beq	t2,s7,11294 <test+0x128c>
   11290:	00140413          	addi	s0,s0,1
   11294:	00020737          	lui	a4,0x20
   11298:	000019b7          	lui	s3,0x1
   1129c:	c3698313          	addi	t1,s3,-970 # c36 <_start-0xf3ca>
   112a0:	001c8c93          	addi	s9,s9,1
   112a4:	00a00593          	li	a1,10
   112a8:	00872623          	sw	s0,12(a4) # 2000c <last_image+0xe6cc>
   112ac:	028b0b13          	addi	s6,s6,40
   112b0:	00aa8a93          	addi	s5,s5,10
   112b4:	006d8db3          	add	s11,s11,t1
   112b8:	00bc8463          	beq	s9,a1,112c0 <test+0x12b8>
   112bc:	ef1fe06f          	j	101ac <test+0x1a4>
   112c0:	c10dddb7          	lui	s11,0xc10dd
   112c4:	afed8a93          	addi	s5,s11,-1282 # c10dcafe <last_image+0xc10cb1be>
   112c8:	00040663          	beqz	s0,112d4 <test+0x12cc>
   112cc:	bad01cb7          	lui	s9,0xbad01
   112d0:	badc8a93          	addi	s5,s9,-1107 # bad00bad <last_image+0xbacef26d>
   112d4:	00020437          	lui	s0,0x20
   112d8:	01542023          	sw	s5,0(s0) # 20000 <last_image+0xe6c0>
   112dc:	00000013          	nop
   112e0:	00000013          	nop
   112e4:	ff9ff06f          	j	112dc <test+0x12d4>

000112e8 <ztaInitPcore>:
   112e8:	000127b7          	lui	a5,0x12
   112ec:	94078313          	addi	t1,a5,-1728 # 11940 <last_image>
   112f0:	00032703          	lw	a4,0(t1)
   112f4:	22a70e63          	beq	a4,a0,11530 <ztaInitPcore+0x248>
   112f8:	00055683          	lhu	a3,0(a0)
   112fc:	00250593          	addi	a1,a0,2
   11300:	fe010113          	addi	sp,sp,-32
   11304:	ffe6f613          	andi	a2,a3,-2
   11308:	00c588b3          	add	a7,a1,a2
   1130c:	0008d383          	lhu	t2,0(a7)
   11310:	00a32023          	sw	a0,0(t1)
   11314:	800012b7          	lui	t0,0x80001
   11318:	4013d513          	srai	a0,t2,0x1
   1131c:	80001fb7          	lui	t6,0x80001
   11320:	00350313          	addi	t1,a0,3
   11324:	2002a023          	sw	zero,512(t0) # 80001200 <last_image+0x7ffef8c0>
   11328:	a00f8f93          	addi	t6,t6,-1536 # 80000a00 <last_image+0x7ffef0c0>
   1132c:	05800813          	li	a6,88
   11330:	01031e13          	slli	t3,t1,0x10
   11334:	010fa023          	sw	a6,0(t6)
   11338:	012e5e93          	srli	t4,t3,0x12
   1133c:	20028293          	addi	t0,t0,512
   11340:	800017b7          	lui	a5,0x80001
   11344:	ffc37513          	andi	a0,t1,-4
   11348:	0a0e9a63          	bnez	t4,113fc <ztaInitPcore+0x114>
   1134c:	0002a023          	sw	zero,0(t0)
   11350:	80001fb7          	lui	t6,0x80001
   11354:	00100293          	li	t0,1
   11358:	025fa023          	sw	t0,32(t6) # 80001020 <last_image+0x7ffef6e0>
   1135c:	00300793          	li	a5,3
   11360:	00ffaa23          	sw	a5,20(t6)
   11364:	02ffa823          	sw	a5,48(t6)
   11368:	060fa223          	sw	zero,100(t6)
   1136c:	00400393          	li	t2,4
   11370:	4036df13          	srai	t5,a3,0x3
   11374:	047fa023          	sw	t2,64(t6)
   11378:	ffff0693          	addi	a3,t5,-1
   1137c:	04dfa223          	sw	a3,68(t6)
   11380:	04dfa423          	sw	a3,72(t6)
   11384:	060fa023          	sw	zero,96(t6)
   11388:	00180537          	lui	a0,0x180
   1138c:	00afa823          	sw	a0,16(t6)
   11390:	002f1e13          	slli	t3,t5,0x2
   11394:	000fceb7          	lui	t4,0xfc
   11398:	07cfa423          	sw	t3,104(t6)
   1139c:	07fe8713          	addi	a4,t4,127 # fc07f <last_image+0xea73f>
   113a0:	04efa623          	sw	a4,76(t6)
   113a4:	047fa023          	sw	t2,64(t6)
   113a8:	04dfa223          	sw	a3,68(t6)
   113ac:	fffe0313          	addi	t1,t3,-1
   113b0:	046fa423          	sw	t1,72(t6)
   113b4:	060fa023          	sw	zero,96(t6)
   113b8:	025fa023          	sw	t0,32(t6)
   113bc:	00ffaa23          	sw	a5,20(t6)
   113c0:	02ffa823          	sw	a5,48(t6)
   113c4:	060fa223          	sw	zero,100(t6)
   113c8:	0015d593          	srli	a1,a1,0x1
   113cc:	000fd637          	lui	a2,0xfd
   113d0:	00bfa823          	sw	a1,16(t6)
   113d4:	07d60813          	addi	a6,a2,125 # fd07d <last_image+0xeb73d>
   113d8:	000602b7          	lui	t0,0x60
   113dc:	050fa623          	sw	a6,76(t6)
   113e0:	800018b7          	lui	a7,0x80001
   113e4:	00128f93          	addi	t6,t0,1 # 60001 <last_image+0x4e6c1>
   113e8:	a1f8a023          	sw	t6,-1536(a7) # 80000a00 <last_image+0x7ffef0c0>
   113ec:	07800793          	li	a5,120
   113f0:	a0f8a023          	sw	a5,-1536(a7)
   113f4:	02010113          	addi	sp,sp,32
   113f8:	00008067          	ret
   113fc:	00812e23          	sw	s0,28(sp)
   11400:	00912c23          	sw	s1,24(sp)
   11404:	01212a23          	sw	s2,20(sp)
   11408:	01312823          	sw	s3,16(sp)
   1140c:	01412623          	sw	s4,12(sp)
   11410:	000013b7          	lui	t2,0x1
   11414:	0477a023          	sw	t2,64(a5) # 80001040 <last_image+0x7ffef700>
   11418:	00004f37          	lui	t5,0x4
   1141c:	0407a223          	sw	zero,68(a5)
   11420:	ffff0f13          	addi	t5,t5,-1 # 3fff <_start-0xc001>
   11424:	05e7a423          	sw	t5,72(a5)
   11428:	0607a023          	sw	zero,96(a5)
   1142c:	fff50a13          	addi	s4,a0,-1 # 17ffff <last_image+0x16e6bf>
   11430:	0147aa23          	sw	s4,20(a5)
   11434:	00100e13          	li	t3,1
   11438:	03c7a023          	sw	t3,32(a5)
   1143c:	fff38993          	addi	s3,t2,-1 # fff <_start-0xf001>
   11440:	0337a823          	sw	s3,48(a5)
   11444:	0607a223          	sw	zero,100(a5)
   11448:	00080937          	lui	s2,0x80
   1144c:	0127a823          	sw	s2,16(a5)
   11450:	00080437          	lui	s0,0x80
   11454:	06a7a423          	sw	a0,104(a5)
   11458:	07f40e93          	addi	t4,s0,127 # 8007f <last_image+0x6e73f>
   1145c:	05d7a623          	sw	t4,76(a5)
   11460:	40235713          	srai	a4,t1,0x2
   11464:	00400493          	li	s1,4
   11468:	0497a023          	sw	s1,64(a5)
   1146c:	fff70413          	addi	s0,a4,-1
   11470:	00271613          	slli	a2,a4,0x2
   11474:	0487a223          	sw	s0,68(a5)
   11478:	fff60713          	addi	a4,a2,-1
   1147c:	04e7a423          	sw	a4,72(a5)
   11480:	0607a023          	sw	zero,96(a5)
   11484:	03c7a023          	sw	t3,32(a5)
   11488:	00300313          	li	t1,3
   1148c:	0067aa23          	sw	t1,20(a5)
   11490:	0267a823          	sw	t1,48(a5)
   11494:	00288893          	addi	a7,a7,2
   11498:	0607a223          	sw	zero,100(a5)
   1149c:	0018d613          	srli	a2,a7,0x1
   114a0:	000fd837          	lui	a6,0xfd
   114a4:	00c7a823          	sw	a2,16(a5)
   114a8:	07d80893          	addi	a7,a6,125 # fd07d <last_image+0xeb73d>
   114ac:	00060837          	lui	a6,0x60
   114b0:	0517a623          	sw	a7,76(a5)
   114b4:	00180813          	addi	a6,a6,1 # 60001 <last_image+0x4e6c1>
   114b8:	010fa023          	sw	a6,0(t6)
   114bc:	0002a023          	sw	zero,0(t0)
   114c0:	0477a023          	sw	t2,64(a5)
   114c4:	0407a223          	sw	zero,68(a5)
   114c8:	05e7a423          	sw	t5,72(a5)
   114cc:	0607a023          	sw	zero,96(a5)
   114d0:	0147aa23          	sw	s4,20(a5)
   114d4:	03c7a023          	sw	t3,32(a5)
   114d8:	0337a823          	sw	s3,48(a5)
   114dc:	0607a223          	sw	zero,100(a5)
   114e0:	0127a823          	sw	s2,16(a5)
   114e4:	06a7a423          	sw	a0,104(a5)
   114e8:	05d7a623          	sw	t4,76(a5)
   114ec:	0497a023          	sw	s1,64(a5)
   114f0:	0487a223          	sw	s0,68(a5)
   114f4:	04e7a423          	sw	a4,72(a5)
   114f8:	0607a023          	sw	zero,96(a5)
   114fc:	03c7a023          	sw	t3,32(a5)
   11500:	0067aa23          	sw	t1,20(a5)
   11504:	0267a823          	sw	t1,48(a5)
   11508:	0607a223          	sw	zero,100(a5)
   1150c:	00c7a823          	sw	a2,16(a5)
   11510:	0517a623          	sw	a7,76(a5)
   11514:	01c12403          	lw	s0,28(sp)
   11518:	01812483          	lw	s1,24(sp)
   1151c:	01412903          	lw	s2,20(sp)
   11520:	01012983          	lw	s3,16(sp)
   11524:	00c12a03          	lw	s4,12(sp)
   11528:	010fa023          	sw	a6,0(t6)
   1152c:	e25ff06f          	j	11350 <ztaInitPcore+0x68>
   11530:	00008067          	ret

00011534 <ztaInitStream>:
   11534:	08050e63          	beqz	a0,115d0 <ztaInitStream+0x9c>
   11538:	800017b7          	lui	a5,0x80001
   1153c:	00100693          	li	a3,1
   11540:	00055703          	lhu	a4,0(a0)
   11544:	02d7a023          	sw	a3,32(a5) # 80001020 <last_image+0x7ffef6e0>
   11548:	00d7aa23          	sw	a3,20(a5)
   1154c:	02d7a823          	sw	a3,48(a5)
   11550:	0607a223          	sw	zero,100(a5)
   11554:	00200613          	li	a2,2
   11558:	04c7a023          	sw	a2,64(a5)
   1155c:	1ff00293          	li	t0,511
   11560:	0457a223          	sw	t0,68(a5)
   11564:	0457a423          	sw	t0,72(a5)
   11568:	0607a023          	sw	zero,96(a5)
   1156c:	00100337          	lui	t1,0x100
   11570:	0067a823          	sw	t1,16(a5)
   11574:	000fc3b7          	lui	t2,0xfc
   11578:	40000593          	li	a1,1024
   1157c:	06b7a423          	sw	a1,104(a5)
   11580:	07f38813          	addi	a6,t2,127 # fc07f <last_image+0xea73f>
   11584:	0507a623          	sw	a6,76(a5)
   11588:	00871893          	slli	a7,a4,0x8
   1158c:	02d7a023          	sw	a3,32(a5)
   11590:	fff88e13          	addi	t3,a7,-1
   11594:	01c7aa23          	sw	t3,20(a5)
   11598:	03c7a823          	sw	t3,48(a5)
   1159c:	00250513          	addi	a0,a0,2
   115a0:	0607a223          	sw	zero,100(a5)
   115a4:	00155e93          	srli	t4,a0,0x1
   115a8:	000fdf37          	lui	t5,0xfd
   115ac:	01d7a823          	sw	t4,16(a5)
   115b0:	07df0713          	addi	a4,t5,125 # fd07d <last_image+0xeb73d>
   115b4:	000606b7          	lui	a3,0x60
   115b8:	04e7a623          	sw	a4,76(a5)
   115bc:	80001fb7          	lui	t6,0x80001
   115c0:	00168793          	addi	a5,a3,1 # 60001 <last_image+0x4e6c1>
   115c4:	a0ffa023          	sw	a5,-1536(t6) # 80000a00 <last_image+0x7ffef0c0>
   115c8:	07800613          	li	a2,120
   115cc:	a0cfa023          	sw	a2,-1536(t6)
   115d0:	00008067          	ret

000115d4 <ztaJobDone>:
   115d4:	80003737          	lui	a4,0x80003
   115d8:	e0072023          	sw	zero,-512(a4) # 80002e00 <last_image+0x7fff14c0>
   115dc:	800036b7          	lui	a3,0x80003
   115e0:	800017b7          	lui	a5,0x80001
   115e4:	00a6a023          	sw	a0,0(a3) # 80003000 <last_image+0x7fff16c0>
   115e8:	07e00293          	li	t0,126
   115ec:	a057a023          	sw	t0,-1536(a5) # 80000a00 <last_image+0x7ffef0c0>
   115f0:	00008067          	ret
