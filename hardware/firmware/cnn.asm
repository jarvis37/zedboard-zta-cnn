
cnn.elf:     file format elf32-littleriscv


Disassembly of section .text:

00010000 <_start>:
   10000:	00030137          	lui	sp,0x30
   10004:	0040006f          	j	10008 <test>

00010008 <test>:
   10008:	f4010113          	addi	sp,sp,-192 # 2ff40 <layers+0x1f584>
   1000c:	434e57b7          	lui	a5,0x434e5
   10010:	0a112e23          	sw	ra,188(sp)
   10014:	0a812c23          	sw	s0,184(sp)
   10018:	0a912a23          	sw	s1,180(sp)
   1001c:	0b212823          	sw	s2,176(sp)
   10020:	0b312623          	sw	s3,172(sp)
   10024:	09912a23          	sw	s9,148(sp)
   10028:	00020e37          	lui	t3,0x20
   1002c:	00020737          	lui	a4,0x20
   10030:	0b412423          	sw	s4,168(sp)
   10034:	09712e23          	sw	s7,156(sp)
   10038:	09812c23          	sw	s8,152(sp)
   1003c:	e0078093          	addi	ra,a5,-512 # 434e4e00 <layers+0x434d4444>
   10040:	00020fb7          	lui	t6,0x20
   10044:	000025b7          	lui	a1,0x2
   10048:	00001eb7          	lui	t4,0x1
   1004c:	000112b7          	lui	t0,0x11
   10050:	00172023          	sw	ra,0(a4) # 20000 <layers+0xf644>
   10054:	00020337          	lui	t1,0x20
   10058:	00ce0913          	addi	s2,t3,12 # 2000c <layers+0xf650>
   1005c:	001506b7          	lui	a3,0x150
   10060:	00020637          	lui	a2,0x20
   10064:	00189837          	lui	a6,0x189
   10068:	00000893          	li	a7,0
   1006c:	9bc28393          	addi	t2,t0,-1604 # 109bc <layers>
   10070:	008f8413          	addi	s0,t6,8 # 20008 <layers+0xf64c>
   10074:	08058493          	addi	s1,a1,128 # 2080 <_start-0xdf80>
   10078:	c36e8993          	addi	s3,t4,-970 # c36 <_start-0xf3ca>
   1007c:	00430f13          	addi	t5,t1,4 # 20004 <layers+0xf648>
   10080:	00000713          	li	a4,0
   10084:	47568693          	addi	a3,a3,1141 # 150475 <layers+0x13fab9>
   10088:	03460613          	addi	a2,a2,52 # 20034 <layers+0xf678>
   1008c:	00000513          	li	a0,0
   10090:	04712423          	sw	t2,72(sp)
   10094:	68880813          	addi	a6,a6,1672 # 189688 <layers+0x178ccc>
   10098:	0ff00c93          	li	s9,255
   1009c:	04912623          	sw	s1,76(sp)
   100a0:	05212823          	sw	s2,80(sp)
   100a4:	05312a23          	sw	s3,84(sp)
   100a8:	00088313          	mv	t1,a7
   100ac:	00040e13          	mv	t3,s0
   100b0:	00040a37          	lui	s4,0x40
   100b4:	060a0893          	addi	a7,s4,96 # 40060 <layers+0x2f6a4>
   100b8:	3e000e93          	li	t4,992
   100bc:	010505b3          	add	a1,a0,a6
   100c0:	41158bb3          	sub	s7,a1,a7
   100c4:	fa088c13          	addi	s8,a7,-96
   100c8:	000bc783          	lbu	a5,0(s7)
   100cc:	003c0293          	addi	t0,s8,3
   100d0:	006c0913          	addi	s2,s8,6
   100d4:	00fc0023          	sb	a5,0(s8)
   100d8:	fffbc083          	lbu	ra,-1(s7)
   100dc:	009c0493          	addi	s1,s8,9
   100e0:	00cc0413          	addi	s0,s8,12
   100e4:	001c00a3          	sb	ra,1(s8)
   100e8:	ffebcf83          	lbu	t6,-2(s7)
   100ec:	00fc0793          	addi	a5,s8,15
   100f0:	012c0393          	addi	t2,s8,18
   100f4:	01fc0123          	sb	t6,2(s8)
   100f8:	003bc983          	lbu	s3,3(s7)
   100fc:	015c0f93          	addi	t6,s8,21
   10100:	018b8b93          	addi	s7,s7,24
   10104:	013c01a3          	sb	s3,3(s8)
   10108:	feabca03          	lbu	s4,-22(s7)
   1010c:	018c0c13          	addi	s8,s8,24
   10110:	014280a3          	sb	s4,1(t0)
   10114:	fe9bc083          	lbu	ra,-23(s7)
   10118:	00128123          	sb	ra,2(t0)
   1011c:	feebc283          	lbu	t0,-18(s7)
   10120:	fe5c0723          	sb	t0,-18(s8)
   10124:	fedbc983          	lbu	s3,-19(s7)
   10128:	013900a3          	sb	s3,1(s2)
   1012c:	fecbca03          	lbu	s4,-20(s7)
   10130:	01490123          	sb	s4,2(s2)
   10134:	ff1bc903          	lbu	s2,-15(s7)
   10138:	ff2c08a3          	sb	s2,-15(s8)
   1013c:	ff0bc083          	lbu	ra,-16(s7)
   10140:	001480a3          	sb	ra,1(s1)
   10144:	fefbc283          	lbu	t0,-17(s7)
   10148:	00548123          	sb	t0,2(s1)
   1014c:	ff4bc483          	lbu	s1,-12(s7)
   10150:	fe9c0a23          	sb	s1,-12(s8)
   10154:	ff3bc983          	lbu	s3,-13(s7)
   10158:	013400a3          	sb	s3,1(s0)
   1015c:	ff2bca03          	lbu	s4,-14(s7)
   10160:	01440123          	sb	s4,2(s0)
   10164:	ff7bc403          	lbu	s0,-9(s7)
   10168:	fe8c0ba3          	sb	s0,-9(s8)
   1016c:	ff6bc903          	lbu	s2,-10(s7)
   10170:	012780a3          	sb	s2,1(a5)
   10174:	ff5bc083          	lbu	ra,-11(s7)
   10178:	00178123          	sb	ra,2(a5)
   1017c:	ffabc783          	lbu	a5,-6(s7)
   10180:	fefc0d23          	sb	a5,-6(s8)
   10184:	ff9bc283          	lbu	t0,-7(s7)
   10188:	005380a3          	sb	t0,1(t2)
   1018c:	ff8bc483          	lbu	s1,-8(s7)
   10190:	00938123          	sb	s1,2(t2)
   10194:	ffdbc383          	lbu	t2,-3(s7)
   10198:	fe7c0ea3          	sb	t2,-3(s8)
   1019c:	ffcbc983          	lbu	s3,-4(s7)
   101a0:	013f80a3          	sb	s3,1(t6)
   101a4:	ffbbca03          	lbu	s4,-5(s7)
   101a8:	014f8123          	sb	s4,2(t6)
   101ac:	f1889ee3          	bne	a7,s8,100c8 <test+0xc0>
   101b0:	fe0e8e93          	addi	t4,t4,-32
   101b4:	fe000b93          	li	s7,-32
   101b8:	06088893          	addi	a7,a7,96
   101bc:	f17e92e3          	bne	t4,s7,100c0 <test+0xb8>
   101c0:	00060093          	mv	ra,a2
   101c4:	000f0e93          	mv	t4,t5
   101c8:	00030613          	mv	a2,t1
   101cc:	04812b83          	lw	s7,72(sp)
   101d0:	00000593          	li	a1,0
   101d4:	00070493          	mv	s1,a4
   101d8:	00cea023          	sw	a2,0(t4)
   101dc:	00050713          	mv	a4,a0
   101e0:	000e0513          	mv	a0,t3
   101e4:	00068413          	mv	s0,a3
   101e8:	00b52023          	sw	a1,0(a0)
   101ec:	00600693          	li	a3,6
   101f0:	000507b7          	lui	a5,0x50
   101f4:	00040c37          	lui	s8,0x40
   101f8:	00080393          	mv	t2,a6
   101fc:	28d58c63          	beq	a1,a3,10494 <test+0x48c>
   10200:	000bae03          	lw	t3,0(s7)
   10204:	004baf03          	lw	t5,4(s7)
   10208:	00cbaf83          	lw	t6,12(s7)
   1020c:	61c05663          	blez	t3,10818 <test+0x810>
   10210:	09a12823          	sw	s10,144(sp)
   10214:	03ff0d33          	mul	s10,t5,t6
   10218:	0b512223          	sw	s5,164(sp)
   1021c:	018baa83          	lw	s5,24(s7)
   10220:	0b612023          	sw	s6,160(sp)
   10224:	010ba283          	lw	t0,16(s7)
   10228:	008bab03          	lw	s6,8(s7)
   1022c:	09b12623          	sw	s11,140(sp)
   10230:	00078313          	mv	t1,a5
   10234:	00100db7          	lui	s11,0x100
   10238:	00048993          	mv	s3,s1
   1023c:	03cf06b3          	mul	a3,t5,t3
   10240:	00078493          	mv	s1,a5
   10244:	00070793          	mv	a5,a4
   10248:	00060913          	mv	s2,a2
   1024c:	00058713          	mv	a4,a1
   10250:	000e8613          	mv	a2,t4
   10254:	015d8db3          	add	s11,s11,s5
   10258:	00000893          	li	a7,0
   1025c:	000e0e93          	mv	t4,t3
   10260:	000d0813          	mv	a6,s10
   10264:	00078593          	mv	a1,a5
   10268:	00000a13          	li	s4,0
   1026c:	5b605063          	blez	s6,1080c <test+0x804>
   10270:	06912023          	sw	s1,96(sp)
   10274:	06812423          	sw	s0,104(sp)
   10278:	06112623          	sw	ra,108(sp)
   1027c:	000a0a93          	mv	s5,s4
   10280:	00050493          	mv	s1,a0
   10284:	00068a13          	mv	s4,a3
   10288:	05312c23          	sw	s3,88(sp)
   1028c:	05212e23          	sw	s2,92(sp)
   10290:	06b12223          	sw	a1,100(sp)
   10294:	00028093          	mv	ra,t0
   10298:	01012a23          	sw	a6,20(sp)
   1029c:	000f8e13          	mv	t3,t6
   102a0:	00088693          	mv	a3,a7
   102a4:	00038413          	mv	s0,t2
   102a8:	000b0513          	mv	a0,s6
   102ac:	024bad03          	lw	s10,36(s7)
   102b0:	01cbaf83          	lw	t6,28(s7)
   102b4:	020ba883          	lw	a7,32(s7)
   102b8:	028ba283          	lw	t0,40(s7)
   102bc:	ffed0793          	addi	a5,s10,-2
   102c0:	00100393          	li	t2,1
   102c4:	00f39933          	sll	s2,t2,a5
   102c8:	fffd0993          	addi	s3,s10,-1
   102cc:	00100b37          	lui	s6,0x100
   102d0:	00030593          	mv	a1,t1
   102d4:	00a30333          	add	t1,t1,a0
   102d8:	01fb0fb3          	add	t6,s6,t6
   102dc:	000d8793          	mv	a5,s11
   102e0:	07b12a23          	sw	s11,116(sp)
   102e4:	06e12823          	sw	a4,112(sp)
   102e8:	03112a23          	sw	a7,52(sp)
   102ec:	03212c23          	sw	s2,56(sp)
   102f0:	03312e23          	sw	s3,60(sp)
   102f4:	04512023          	sw	t0,64(sp)
   102f8:	06112c23          	sw	ra,120(sp)
   102fc:	05712223          	sw	s7,68(sp)
   10300:	06a12e23          	sw	a0,124(sp)
   10304:	02612823          	sw	t1,48(sp)
   10308:	00040d93          	mv	s11,s0
   1030c:	00060d13          	mv	s10,a2
   10310:	00048b13          	mv	s6,s1
   10314:	000fa703          	lw	a4,0(t6)
   10318:	07c05e63          	blez	t3,10394 <test+0x38c>
   1031c:	04412b83          	lw	s7,68(sp)
   10320:	02d12023          	sw	a3,32(sp)
   10324:	03c12223          	sw	t3,36(sp)
   10328:	014ba483          	lw	s1,20(s7)
   1032c:	02b12423          	sw	a1,40(sp)
   10330:	01512c23          	sw	s5,24(sp)
   10334:	409680b3          	sub	ra,a3,s1
   10338:	03d08633          	mul	a2,ra,t4
   1033c:	409e0433          	sub	s0,t3,s1
   10340:	00868533          	add	a0,a3,s0
   10344:	00912e23          	sw	s1,28(sp)
   10348:	008a8433          	add	s0,s5,s0
   1034c:	03f12623          	sw	t6,44(sp)
   10350:	409608b3          	sub	a7,a2,s1
   10354:	015882b3          	add	t0,a7,s5
   10358:	03e28633          	mul	a2,t0,t5
   1035c:	00050493          	mv	s1,a0
   10360:	000b0293          	mv	t0,s6
   10364:	29d0e663          	bltu	ra,t4,105f0 <test+0x5e8>
   10368:	01412903          	lw	s2,20(sp)
   1036c:	012787b3          	add	a5,a5,s2
   10370:	00108093          	addi	ra,ra,1
   10374:	01460633          	add	a2,a2,s4
   10378:	fe1496e3          	bne	s1,ra,10364 <test+0x35c>
   1037c:	02012683          	lw	a3,32(sp)
   10380:	02412e03          	lw	t3,36(sp)
   10384:	02812583          	lw	a1,40(sp)
   10388:	01812a83          	lw	s5,24(sp)
   1038c:	02c12f83          	lw	t6,44(sp)
   10390:	00028b13          	mv	s6,t0
   10394:	03812883          	lw	a7,56(sp)
   10398:	03c12b83          	lw	s7,60(sp)
   1039c:	04012383          	lw	t2,64(sp)
   103a0:	03412403          	lw	s0,52(sp)
   103a4:	028712b3          	mulh	t0,a4,s0
   103a8:	01128733          	add	a4,t0,a7
   103ac:	417759b3          	sra	s3,a4,s7
   103b0:	00798333          	add	t1,s3,t2
   103b4:	00158593          	addi	a1,a1,1
   103b8:	446cd263          	bge	s9,t1,107fc <test+0x7f4>
   103bc:	0ff00493          	li	s1,255
   103c0:	03012903          	lw	s2,48(sp)
   103c4:	fe958fa3          	sb	s1,-1(a1)
   103c8:	004f8f93          	addi	t6,t6,4
   103cc:	f52594e3          	bne	a1,s2,10314 <test+0x30c>
   103d0:	07812083          	lw	ra,120(sp)
   103d4:	000d8413          	mv	s0,s11
   103d8:	07012703          	lw	a4,112(sp)
   103dc:	001a8ab3          	add	s5,s5,ra
   103e0:	04412b83          	lw	s7,68(sp)
   103e4:	07c12503          	lw	a0,124(sp)
   103e8:	07412d83          	lw	s11,116(sp)
   103ec:	00090313          	mv	t1,s2
   103f0:	000d0613          	mv	a2,s10
   103f4:	000b0493          	mv	s1,s6
   103f8:	ebdacae3          	blt	s5,t4,102ac <test+0x2a4>
   103fc:	00008293          	mv	t0,ra
   10400:	00050b13          	mv	s6,a0
   10404:	00040393          	mv	t2,s0
   10408:	00048513          	mv	a0,s1
   1040c:	05812983          	lw	s3,88(sp)
   10410:	05c12903          	lw	s2,92(sp)
   10414:	06412583          	lw	a1,100(sp)
   10418:	06c12083          	lw	ra,108(sp)
   1041c:	01412803          	lw	a6,20(sp)
   10420:	06812403          	lw	s0,104(sp)
   10424:	06012483          	lw	s1,96(sp)
   10428:	00068893          	mv	a7,a3
   1042c:	000e0f93          	mv	t6,t3
   10430:	000a0693          	mv	a3,s4
   10434:	005888b3          	add	a7,a7,t0
   10438:	e3d8c8e3          	blt	a7,t4,10268 <test+0x260>
   1043c:	00070d13          	mv	s10,a4
   10440:	00058a13          	mv	s4,a1
   10444:	00058713          	mv	a4,a1
   10448:	00700f13          	li	t5,7
   1044c:	001d0593          	addi	a1,s10,1
   10450:	00048793          	mv	a5,s1
   10454:	00060e93          	mv	t4,a2
   10458:	00098493          	mv	s1,s3
   1045c:	00090613          	mv	a2,s2
   10460:	02cb8b93          	addi	s7,s7,44
   10464:	3de58063          	beq	a1,t5,10824 <test+0x81c>
   10468:	0a412a83          	lw	s5,164(sp)
   1046c:	0a012b03          	lw	s6,160(sp)
   10470:	09012d03          	lw	s10,144(sp)
   10474:	08c12d83          	lw	s11,140(sp)
   10478:	00cea023          	sw	a2,0(t4)
   1047c:	000c0313          	mv	t1,s8
   10480:	00b52023          	sw	a1,0(a0)
   10484:	00600693          	li	a3,6
   10488:	00078c13          	mv	s8,a5
   1048c:	00030793          	mv	a5,t1
   10490:	d6d598e3          	bne	a1,a3,10200 <test+0x1f8>
   10494:	04c12e03          	lw	t3,76(sp)
   10498:	00002837          	lui	a6,0x2
   1049c:	000c0313          	mv	t1,s8
   104a0:	010c08b3          	add	a7,s8,a6
   104a4:	01cc0e33          	add	t3,s8,t3
   104a8:	40688f33          	sub	t5,a7,t1
   104ac:	f80f0f93          	addi	t6,t5,-128
   104b0:	007fd913          	srli	s2,t6,0x7
   104b4:	00190293          	addi	t0,s2,1
   104b8:	0072f993          	andi	s3,t0,7
   104bc:	00030f13          	mv	t5,t1
   104c0:	02000693          	li	a3,32
   104c4:	08098663          	beqz	s3,10550 <test+0x548>
   104c8:	00100a13          	li	s4,1
   104cc:	07498a63          	beq	s3,s4,10540 <test+0x538>
   104d0:	00200813          	li	a6,2
   104d4:	07098063          	beq	s3,a6,10534 <test+0x52c>
   104d8:	00300f93          	li	t6,3
   104dc:	05f98663          	beq	s3,t6,10528 <test+0x520>
   104e0:	00400913          	li	s2,4
   104e4:	03298c63          	beq	s3,s2,1051c <test+0x514>
   104e8:	00500293          	li	t0,5
   104ec:	02598263          	beq	s3,t0,10510 <test+0x508>
   104f0:	00600a13          	li	s4,6
   104f4:	01498863          	beq	s3,s4,10504 <test+0x4fc>
   104f8:	00034683          	lbu	a3,0(t1)
   104fc:	08030f13          	addi	t5,t1,128
   10500:	02068693          	addi	a3,a3,32
   10504:	000f4983          	lbu	s3,0(t5)
   10508:	080f0f13          	addi	t5,t5,128
   1050c:	013686b3          	add	a3,a3,s3
   10510:	000f4803          	lbu	a6,0(t5)
   10514:	080f0f13          	addi	t5,t5,128
   10518:	010686b3          	add	a3,a3,a6
   1051c:	000f4f83          	lbu	t6,0(t5)
   10520:	080f0f13          	addi	t5,t5,128
   10524:	01f686b3          	add	a3,a3,t6
   10528:	000f4903          	lbu	s2,0(t5)
   1052c:	080f0f13          	addi	t5,t5,128
   10530:	012686b3          	add	a3,a3,s2
   10534:	000f4283          	lbu	t0,0(t5)
   10538:	080f0f13          	addi	t5,t5,128
   1053c:	005686b3          	add	a3,a3,t0
   10540:	000f4a03          	lbu	s4,0(t5)
   10544:	080f0f13          	addi	t5,t5,128
   10548:	014686b3          	add	a3,a3,s4
   1054c:	05e88663          	beq	a7,t5,10598 <test+0x590>
   10550:	000f4983          	lbu	s3,0(t5)
   10554:	080f4283          	lbu	t0,128(t5)
   10558:	100f4f83          	lbu	t6,256(t5)
   1055c:	180f4803          	lbu	a6,384(t5)
   10560:	01368a33          	add	s4,a3,s3
   10564:	005a06b3          	add	a3,s4,t0
   10568:	200f4903          	lbu	s2,512(t5)
   1056c:	280f4983          	lbu	s3,640(t5)
   10570:	01f682b3          	add	t0,a3,t6
   10574:	01028a33          	add	s4,t0,a6
   10578:	300f4f83          	lbu	t6,768(t5)
   1057c:	380f4803          	lbu	a6,896(t5)
   10580:	012a0933          	add	s2,s4,s2
   10584:	013906b3          	add	a3,s2,s3
   10588:	01f689b3          	add	s3,a3,t6
   1058c:	400f0f13          	addi	t5,t5,1024
   10590:	010986b3          	add	a3,s3,a6
   10594:	fbe89ee3          	bne	a7,t5,10550 <test+0x548>
   10598:	4066df13          	srai	t5,a3,0x6
   1059c:	01e30023          	sb	t5,0(t1)
   105a0:	00188893          	addi	a7,a7,1
   105a4:	00130313          	addi	t1,t1,1
   105a8:	f11e10e3          	bne	t3,a7,104a8 <test+0x4a0>
   105ac:	000bae03          	lw	t3,0(s7)
   105b0:	004baf03          	lw	t5,4(s7)
   105b4:	00cbaf83          	lw	t6,12(s7)
   105b8:	c5c04ce3          	bgtz	t3,10210 <test+0x208>
   105bc:	00060c13          	mv	s8,a2
   105c0:	00050e13          	mv	t3,a0
   105c4:	00040693          	mv	a3,s0
   105c8:	00070513          	mv	a0,a4
   105cc:	00008613          	mv	a2,ra
   105d0:	00038813          	mv	a6,t2
   105d4:	000e8f13          	mv	t5,t4
   105d8:	00048713          	mv	a4,s1
   105dc:	0b512223          	sw	s5,164(sp)
   105e0:	0b612023          	sw	s6,160(sp)
   105e4:	09a12823          	sw	s10,144(sp)
   105e8:	09b12623          	sw	s11,140(sp)
   105ec:	2580006f          	j	10844 <test+0x83c>
   105f0:	01812e03          	lw	t3,24(sp)
   105f4:	01c12a83          	lw	s5,28(sp)
   105f8:	00060813          	mv	a6,a2
   105fc:	00912823          	sw	s1,16(sp)
   10600:	415e0533          	sub	a0,t3,s5
   10604:	00060913          	mv	s2,a2
   10608:	03d56063          	bltu	a0,t4,10628 <test+0x620>
   1060c:	01e787b3          	add	a5,a5,t5
   10610:	00150513          	addi	a0,a0,1
   10614:	01e80833          	add	a6,a6,t5
   10618:	fea418e3          	bne	s0,a0,10608 <test+0x600>
   1061c:	01012483          	lw	s1,16(sp)
   10620:	00090613          	mv	a2,s2
   10624:	d4dff06f          	j	10370 <test+0x368>
   10628:	ffe054e3          	blez	t5,10610 <test+0x608>
   1062c:	007f7593          	andi	a1,t5,7
   10630:	010c0633          	add	a2,s8,a6
   10634:	01e784b3          	add	s1,a5,t5
   10638:	0e058e63          	beqz	a1,10734 <test+0x72c>
   1063c:	00100693          	li	a3,1
   10640:	0cd58a63          	beq	a1,a3,10714 <test+0x70c>
   10644:	00200f93          	li	t6,2
   10648:	0bf58863          	beq	a1,t6,106f8 <test+0x6f0>
   1064c:	00300393          	li	t2,3
   10650:	08758663          	beq	a1,t2,106dc <test+0x6d4>
   10654:	00400993          	li	s3,4
   10658:	07358463          	beq	a1,s3,106c0 <test+0x6b8>
   1065c:	00500b13          	li	s6,5
   10660:	05658263          	beq	a1,s6,106a4 <test+0x69c>
   10664:	00600313          	li	t1,6
   10668:	02658063          	beq	a1,t1,10688 <test+0x680>
   1066c:	0007cb83          	lbu	s7,0(a5) # 50000 <layers+0x3f644>
   10670:	00064883          	lbu	a7,0(a2)
   10674:	00178793          	addi	a5,a5,1
   10678:	f80b8e13          	addi	t3,s7,-128
   1067c:	031e0ab3          	mul	s5,t3,a7
   10680:	00160613          	addi	a2,a2,1
   10684:	01570733          	add	a4,a4,s5
   10688:	0007c583          	lbu	a1,0(a5)
   1068c:	00064683          	lbu	a3,0(a2)
   10690:	00178793          	addi	a5,a5,1
   10694:	f8058f93          	addi	t6,a1,-128
   10698:	02df83b3          	mul	t2,t6,a3
   1069c:	00160613          	addi	a2,a2,1
   106a0:	00770733          	add	a4,a4,t2
   106a4:	0007c983          	lbu	s3,0(a5)
   106a8:	00064b03          	lbu	s6,0(a2)
   106ac:	00178793          	addi	a5,a5,1
   106b0:	f8098313          	addi	t1,s3,-128
   106b4:	03630bb3          	mul	s7,t1,s6
   106b8:	00160613          	addi	a2,a2,1
   106bc:	01770733          	add	a4,a4,s7
   106c0:	0007ce03          	lbu	t3,0(a5)
   106c4:	00064883          	lbu	a7,0(a2)
   106c8:	00178793          	addi	a5,a5,1
   106cc:	f80e0a93          	addi	s5,t3,-128
   106d0:	031a85b3          	mul	a1,s5,a7
   106d4:	00160613          	addi	a2,a2,1
   106d8:	00b70733          	add	a4,a4,a1
   106dc:	0007c683          	lbu	a3,0(a5)
   106e0:	00064f83          	lbu	t6,0(a2)
   106e4:	00178793          	addi	a5,a5,1
   106e8:	f8068393          	addi	t2,a3,-128
   106ec:	03f389b3          	mul	s3,t2,t6
   106f0:	00160613          	addi	a2,a2,1
   106f4:	01370733          	add	a4,a4,s3
   106f8:	0007cb03          	lbu	s6,0(a5)
   106fc:	00064303          	lbu	t1,0(a2)
   10700:	00178793          	addi	a5,a5,1
   10704:	f80b0b93          	addi	s7,s6,-128 # fff80 <layers+0xef5c4>
   10708:	026b8e33          	mul	t3,s7,t1
   1070c:	00160613          	addi	a2,a2,1
   10710:	01c70733          	add	a4,a4,t3
   10714:	0007ca83          	lbu	s5,0(a5)
   10718:	00064883          	lbu	a7,0(a2)
   1071c:	00178793          	addi	a5,a5,1
   10720:	f80a8593          	addi	a1,s5,-128
   10724:	031586b3          	mul	a3,a1,a7
   10728:	00160613          	addi	a2,a2,1
   1072c:	00d70733          	add	a4,a4,a3
   10730:	ee9780e3          	beq	a5,s1,10610 <test+0x608>
   10734:	01812223          	sw	s8,4(sp)
   10738:	01d12423          	sw	t4,8(sp)
   1073c:	01e12623          	sw	t5,12(sp)
   10740:	0007c383          	lbu	t2,0(a5)
   10744:	0017cf83          	lbu	t6,1(a5)
   10748:	00064983          	lbu	s3,0(a2)
   1074c:	00164583          	lbu	a1,1(a2)
   10750:	0027cf03          	lbu	t5,2(a5)
   10754:	f8038b13          	addi	s6,t2,-128
   10758:	0037ce83          	lbu	t4,3(a5)
   1075c:	00264c03          	lbu	s8,2(a2)
   10760:	033b06b3          	mul	a3,s6,s3
   10764:	0047ce03          	lbu	t3,4(a5)
   10768:	00364b83          	lbu	s7,3(a2)
   1076c:	f80f8393          	addi	t2,t6,-128
   10770:	0057c303          	lbu	t1,5(a5)
   10774:	00464b03          	lbu	s6,4(a2)
   10778:	f80f0f13          	addi	t5,t5,-128
   1077c:	0067c883          	lbu	a7,6(a5)
   10780:	00564a83          	lbu	s5,5(a2)
   10784:	f80e8e93          	addi	t4,t4,-128
   10788:	02b38fb3          	mul	t6,t2,a1
   1078c:	00664983          	lbu	s3,6(a2)
   10790:	0077c583          	lbu	a1,7(a5)
   10794:	f80e0e13          	addi	t3,t3,-128
   10798:	00764383          	lbu	t2,7(a2)
   1079c:	f8030313          	addi	t1,t1,-128
   107a0:	f8088893          	addi	a7,a7,-128
   107a4:	f8058593          	addi	a1,a1,-128
   107a8:	00d70733          	add	a4,a4,a3
   107ac:	00878793          	addi	a5,a5,8
   107b0:	038f0c33          	mul	s8,t5,s8
   107b4:	01f706b3          	add	a3,a4,t6
   107b8:	00860613          	addi	a2,a2,8
   107bc:	037e8bb3          	mul	s7,t4,s7
   107c0:	01868f33          	add	t5,a3,s8
   107c4:	036e0b33          	mul	s6,t3,s6
   107c8:	017f0eb3          	add	t4,t5,s7
   107cc:	03530ab3          	mul	s5,t1,s5
   107d0:	016e8e33          	add	t3,t4,s6
   107d4:	033889b3          	mul	s3,a7,s3
   107d8:	015e0fb3          	add	t6,t3,s5
   107dc:	027583b3          	mul	t2,a1,t2
   107e0:	013f8333          	add	t1,t6,s3
   107e4:	00730733          	add	a4,t1,t2
   107e8:	f4979ce3          	bne	a5,s1,10740 <test+0x738>
   107ec:	00412c03          	lw	s8,4(sp)
   107f0:	00812e83          	lw	t4,8(sp)
   107f4:	00c12f03          	lw	t5,12(sp)
   107f8:	e19ff06f          	j	10610 <test+0x608>
   107fc:	fff34513          	not	a0,t1
   10800:	41f55813          	srai	a6,a0,0x1f
   10804:	010374b3          	and	s1,t1,a6
   10808:	bb9ff06f          	j	103c0 <test+0x3b8>
   1080c:	005a0a33          	add	s4,s4,t0
   10810:	a5da4ee3          	blt	s4,t4,1026c <test+0x264>
   10814:	c21ff06f          	j	10434 <test+0x42c>
   10818:	00158593          	addi	a1,a1,1
   1081c:	02cb8b93          	addi	s7,s7,44
   10820:	c59ff06f          	j	10478 <test+0x470>
   10824:	00050e13          	mv	t3,a0
   10828:	00090c13          	mv	s8,s2
   1082c:	00040693          	mv	a3,s0
   10830:	00008613          	mv	a2,ra
   10834:	00038813          	mv	a6,t2
   10838:	000e8f13          	mv	t5,t4
   1083c:	000a0513          	mv	a0,s4
   10840:	00098713          	mv	a4,s3
   10844:	0007cb03          	lbu	s6,0(a5)
   10848:	001c0313          	addi	t1,s8,1 # 40001 <layers+0x2f645>
   1084c:	00a00e93          	li	t4,10
   10850:	fd662e23          	sw	s6,-36(a2)
   10854:	0017cc03          	lbu	s8,1(a5)
   10858:	0007c583          	lbu	a1,0(a5)
   1085c:	ff76cd83          	lbu	s11,-9(a3)
   10860:	ff862023          	sw	s8,-32(a2)
   10864:	0027c283          	lbu	t0,2(a5)
   10868:	ff86ca03          	lbu	s4,-8(a3)
   1086c:	0017cb83          	lbu	s7,1(a5)
   10870:	fe562223          	sw	t0,-28(a2)
   10874:	0037c983          	lbu	s3,3(a5)
   10878:	0027c483          	lbu	s1,2(a5)
   1087c:	ff96cc03          	lbu	s8,-7(a3)
   10880:	ff362423          	sw	s3,-24(a2)
   10884:	0047c383          	lbu	t2,4(a5)
   10888:	0037c883          	lbu	a7,3(a5)
   1088c:	ffa6cb03          	lbu	s6,-6(a3)
   10890:	fe762623          	sw	t2,-20(a2)
   10894:	0057cf83          	lbu	t6,5(a5)
   10898:	0047c983          	lbu	s3,4(a5)
   1089c:	ffb6ca83          	lbu	s5,-5(a3)
   108a0:	fff62823          	sw	t6,-16(a2)
   108a4:	0067c903          	lbu	s2,6(a5)
   108a8:	ffc6c083          	lbu	ra,-4(a3)
   108ac:	0057c383          	lbu	t2,5(a5)
   108b0:	ff262a23          	sw	s2,-12(a2)
   108b4:	0077c403          	lbu	s0,7(a5)
   108b8:	0067c283          	lbu	t0,6(a5)
   108bc:	ffd6c903          	lbu	s2,-3(a3)
   108c0:	fe862c23          	sw	s0,-8(a2)
   108c4:	0077cf83          	lbu	t6,7(a5)
   108c8:	ffe6c403          	lbu	s0,-2(a3)
   108cc:	0087cd03          	lbu	s10,8(a5)
   108d0:	41b58db3          	sub	s11,a1,s11
   108d4:	01b035b3          	snez	a1,s11
   108d8:	ffa62e23          	sw	s10,-4(a2)
   108dc:	414b8bb3          	sub	s7,s7,s4
   108e0:	00b70733          	add	a4,a4,a1
   108e4:	0097ca03          	lbu	s4,9(a5)
   108e8:	01703d33          	snez	s10,s7
   108ec:	41848c33          	sub	s8,s1,s8
   108f0:	01a70db3          	add	s11,a4,s10
   108f4:	018034b3          	snez	s1,s8
   108f8:	41688b33          	sub	s6,a7,s6
   108fc:	009d8bb3          	add	s7,s11,s1
   10900:	016035b3          	snez	a1,s6
   10904:	41598ab3          	sub	s5,s3,s5
   10908:	fff6cd03          	lbu	s10,-1(a3)
   1090c:	0087c883          	lbu	a7,8(a5)
   10910:	00bb8733          	add	a4,s7,a1
   10914:	01462023          	sw	s4,0(a2)
   10918:	015039b3          	snez	s3,s5
   1091c:	401383b3          	sub	t2,t2,ra
   10920:	0097ca03          	lbu	s4,9(a5)
   10924:	0006c083          	lbu	ra,0(a3)
   10928:	013707b3          	add	a5,a4,s3
   1092c:	00703c33          	snez	s8,t2
   10930:	41228933          	sub	s2,t0,s2
   10934:	408f8433          	sub	s0,t6,s0
   10938:	01878db3          	add	s11,a5,s8
   1093c:	012032b3          	snez	t0,s2
   10940:	41a88b33          	sub	s6,a7,s10
   10944:	005d8fb3          	add	t6,s11,t0
   10948:	008034b3          	snez	s1,s0
   1094c:	05012983          	lw	s3,80(sp)
   10950:	009f8bb3          	add	s7,t6,s1
   10954:	016035b3          	snez	a1,s6
   10958:	401a0ab3          	sub	s5,s4,ra
   1095c:	05412383          	lw	t2,84(sp)
   10960:	00bb8d33          	add	s10,s7,a1
   10964:	015038b3          	snez	a7,s5
   10968:	011d0733          	add	a4,s10,a7
   1096c:	00e9a023          	sw	a4,0(s3)
   10970:	02860613          	addi	a2,a2,40
   10974:	00a68693          	addi	a3,a3,10
   10978:	00750533          	add	a0,a0,t2
   1097c:	01d30c63          	beq	t1,t4,10994 <test+0x98c>
   10980:	0a412a83          	lw	s5,164(sp)
   10984:	0a012b03          	lw	s6,160(sp)
   10988:	09012d03          	lw	s10,144(sp)
   1098c:	08c12d83          	lw	s11,140(sp)
   10990:	f20ff06f          	j	100b0 <test+0xa8>
   10994:	c10ddcb7          	lui	s9,0xc10dd
   10998:	afec8813          	addi	a6,s9,-1282 # c10dcafe <layers+0xc10cc142>
   1099c:	00070663          	beqz	a4,109a8 <test+0x9a0>
   109a0:	bad01e37          	lui	t3,0xbad01
   109a4:	bade0813          	addi	a6,t3,-1107 # bad00bad <layers+0xbacf01f1>
   109a8:	00020f37          	lui	t5,0x20
   109ac:	010f2023          	sw	a6,0(t5) # 20000 <layers+0xf644>
   109b0:	00000013          	nop
   109b4:	00000013          	nop
   109b8:	ff9ff06f          	j	109b0 <test+0x9a8>
