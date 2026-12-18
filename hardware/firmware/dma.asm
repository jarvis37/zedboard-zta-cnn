
dma.elf:     file format elf32-littleriscv


Disassembly of section .text:

00010000 <_start>:
   10000:	00030137          	lui	sp,0x30
   10004:	0040006f          	j	10008 <test>

00010008 <test>:
   10008:	ff010113          	addi	sp,sp,-16 # 2fff0 <INBUF+0x1efe0>
   1000c:	444d47b7          	lui	a5,0x444d4
   10010:	10178793          	addi	a5,a5,257 # 444d4101 <INBUF+0x444c30f1>
   10014:	00020737          	lui	a4,0x20
   10018:	00112623          	sw	ra,12(sp)
   1001c:	00812423          	sw	s0,8(sp)
   10020:	00f72023          	sw	a5,0(a4) # 20000 <INBUF+0xeff0>
   10024:	00050737          	lui	a4,0x50
   10028:	000507b7          	lui	a5,0x50
   1002c:	00010637          	lui	a2,0x10
   10030:	40070713          	addi	a4,a4,1024 # 50400 <INBUF+0x3f3f0>
   10034:	03f7f693          	andi	a3,a5,63
   10038:	00d78023          	sb	a3,0(a5) # 50000 <INBUF+0x3eff0>
   1003c:	00c786b3          	add	a3,a5,a2
   10040:	00068023          	sb	zero,0(a3)
   10044:	00178793          	addi	a5,a5,1
   10048:	fee796e3          	bne	a5,a4,10034 <test+0x2c>
   1004c:	0330000f          	fence	rw,rw
   10050:	444d47b7          	lui	a5,0x444d4
   10054:	10278793          	addi	a5,a5,258 # 444d4102 <INBUF+0x444c30f2>
   10058:	00020737          	lui	a4,0x20
   1005c:	00f72023          	sw	a5,0(a4) # 20000 <INBUF+0xeff0>
   10060:	00700513          	li	a0,7
   10064:	00000097          	auipc	ra,0x0
   10068:	620080e7          	jalr	1568(ra) # 10684 <ztaJobDone>
   1006c:	000187b7          	lui	a5,0x18
   10070:	80002737          	lui	a4,0x80002
   10074:	6a078793          	addi	a5,a5,1696 # 186a0 <INBUF+0x7690>
   10078:	80070713          	addi	a4,a4,-2048 # 80001800 <INBUF+0x7fff07f0>
   1007c:	00072683          	lw	a3,0(a4)
   10080:	2e068e63          	beqz	a3,1037c <test+0x374>
   10084:	800017b7          	lui	a5,0x80001
   10088:	6007a703          	lw	a4,1536(a5) # 80001600 <INBUF+0x7fff05f0>
   1008c:	000207b7          	lui	a5,0x20
   10090:	00e7a823          	sw	a4,16(a5) # 20010 <INBUF+0xf000>
   10094:	800037b7          	lui	a5,0x80003
   10098:	2007a703          	lw	a4,512(a5) # 80003200 <INBUF+0x7fff21f0>
   1009c:	000207b7          	lui	a5,0x20
   100a0:	00e7aa23          	sw	a4,20(a5) # 20014 <INBUF+0xf004>
   100a4:	800017b7          	lui	a5,0x80001
   100a8:	4007a703          	lw	a4,1024(a5) # 80001400 <INBUF+0x7fff03f0>
   100ac:	000207b7          	lui	a5,0x20
   100b0:	00e7ac23          	sw	a4,24(a5) # 20018 <INBUF+0xf008>
   100b4:	00010737          	lui	a4,0x10
   100b8:	000707b7          	lui	a5,0x70
   100bc:	000706b7          	lui	a3,0x70
   100c0:	6a470713          	addi	a4,a4,1700 # 106a4 <zta_pcore_img>
   100c4:	00678793          	addi	a5,a5,6 # 70006 <INBUF+0x5eff6>
   100c8:	06c68693          	addi	a3,a3,108 # 7006c <INBUF+0x5f05c>
   100cc:	00075603          	lhu	a2,0(a4)
   100d0:	00278793          	addi	a5,a5,2
   100d4:	00270713          	addi	a4,a4,2
   100d8:	fec79f23          	sh	a2,-2(a5)
   100dc:	fed798e3          	bne	a5,a3,100cc <test+0xc4>
   100e0:	0330000f          	fence	rw,rw
   100e4:	00070537          	lui	a0,0x70
   100e8:	00650513          	addi	a0,a0,6 # 70006 <INBUF+0x5eff6>
   100ec:	00000097          	auipc	ra,0x0
   100f0:	2b4080e7          	jalr	692(ra) # 103a0 <ztaInitPcore>
   100f4:	00800513          	li	a0,8
   100f8:	00000097          	auipc	ra,0x0
   100fc:	58c080e7          	jalr	1420(ra) # 10684 <ztaJobDone>
   10100:	000187b7          	lui	a5,0x18
   10104:	80002737          	lui	a4,0x80002
   10108:	6a078793          	addi	a5,a5,1696 # 186a0 <INBUF+0x7690>
   1010c:	80070713          	addi	a4,a4,-2048 # 80001800 <INBUF+0x7fff07f0>
   10110:	00072683          	lw	a3,0(a4)
   10114:	26068a63          	beqz	a3,10388 <test+0x380>
   10118:	800017b7          	lui	a5,0x80001
   1011c:	6007a703          	lw	a4,1536(a5) # 80001600 <INBUF+0x7fff05f0>
   10120:	000207b7          	lui	a5,0x20
   10124:	00e7ae23          	sw	a4,28(a5) # 2001c <INBUF+0xf00c>
   10128:	800037b7          	lui	a5,0x80003
   1012c:	2007a703          	lw	a4,512(a5) # 80003200 <INBUF+0x7fff21f0>
   10130:	000207b7          	lui	a5,0x20
   10134:	02e7a023          	sw	a4,32(a5) # 20020 <INBUF+0xf010>
   10138:	800017b7          	lui	a5,0x80001
   1013c:	4007a703          	lw	a4,1024(a5) # 80001400 <INBUF+0x7fff03f0>
   10140:	000207b7          	lui	a5,0x20
   10144:	02e7a223          	sw	a4,36(a5) # 20024 <INBUF+0xf014>
   10148:	444d47b7          	lui	a5,0x444d4
   1014c:	00020437          	lui	s0,0x20
   10150:	10378793          	addi	a5,a5,259 # 444d4103 <INBUF+0x444c30f3>
   10154:	00f42023          	sw	a5,0(s0) # 20000 <INBUF+0xeff0>
   10158:	00001fb7          	lui	t6,0x1
   1015c:	800017b7          	lui	a5,0x80001
   10160:	03f7aa23          	sw	t6,52(a5) # 80001034 <INBUF+0x7fff0024>
   10164:	00300f13          	li	t5,3
   10168:	00004837          	lui	a6,0x4
   1016c:	03e7ac23          	sw	t5,56(a5)
   10170:	fff80813          	addi	a6,a6,-1 # 3fff <_start-0xc001>
   10174:	0307ae23          	sw	a6,60(a5)
   10178:	0407ae23          	sw	zero,92(a5)
   1017c:	10000e93          	li	t4,256
   10180:	05d7a023          	sw	t4,64(a5)
   10184:	00f00e13          	li	t3,15
   10188:	00010537          	lui	a0,0x10
   1018c:	05c7a223          	sw	t3,68(a5)
   10190:	fff50513          	addi	a0,a0,-1 # ffff <_start-0x1>
   10194:	04a7a423          	sw	a0,72(a5)
   10198:	0607a023          	sw	zero,96(a5)
   1019c:	00700613          	li	a2,7
   101a0:	00c7aa23          	sw	a2,20(a5)
   101a4:	00100593          	li	a1,1
   101a8:	02b7a023          	sw	a1,32(a5)
   101ac:	02c7a823          	sw	a2,48(a5)
   101b0:	0607a223          	sw	zero,100(a5)
   101b4:	0007a823          	sw	zero,16(a5)
   101b8:	20000293          	li	t0,512
   101bc:	000fc737          	lui	a4,0xfc
   101c0:	0657a423          	sw	t0,104(a5)
   101c4:	05f70713          	addi	a4,a4,95 # fc05f <INBUF+0xeb04f>
   101c8:	04e7a623          	sw	a4,76(a5)
   101cc:	02b7a023          	sw	a1,32(a5)
   101d0:	1ff00893          	li	a7,511
   101d4:	0117aa23          	sw	a7,20(a5)
   101d8:	0317a823          	sw	a7,48(a5)
   101dc:	0607a223          	sw	zero,100(a5)
   101e0:	00050737          	lui	a4,0x50
   101e4:	00e7a823          	sw	a4,16(a5)
   101e8:	000fd737          	lui	a4,0xfd
   101ec:	05d70713          	addi	a4,a4,93 # fd05d <INBUF+0xec04d>
   101f0:	000606b7          	lui	a3,0x60
   101f4:	04e7a623          	sw	a4,76(a5)
   101f8:	00168693          	addi	a3,a3,1 # 60001 <INBUF+0x4eff1>
   101fc:	80001737          	lui	a4,0x80001
   10200:	3c8c0337          	lui	t1,0x3c8c0
   10204:	a0d72023          	sw	a3,-1536(a4) # 80000a00 <INBUF+0x7ffef9f0>
   10208:	00430313          	addi	t1,t1,4 # 3c8c0004 <INBUF+0x3c8aeff4>
   1020c:	a0672023          	sw	t1,-1536(a4)
   10210:	02b7a023          	sw	a1,32(a5)
   10214:	0117aa23          	sw	a7,20(a5)
   10218:	0317a823          	sw	a7,48(a5)
   1021c:	0607a223          	sw	zero,100(a5)
   10220:	000608b7          	lui	a7,0x60
   10224:	0117a823          	sw	a7,16(a5)
   10228:	000fd8b7          	lui	a7,0xfd
   1022c:	0657a423          	sw	t0,104(a5)
   10230:	05f88893          	addi	a7,a7,95 # fd05f <INBUF+0xec04f>
   10234:	0517a623          	sw	a7,76(a5)
   10238:	03f7aa23          	sw	t6,52(a5)
   1023c:	03e7ac23          	sw	t5,56(a5)
   10240:	0307ae23          	sw	a6,60(a5)
   10244:	0407ae23          	sw	zero,92(a5)
   10248:	05d7a023          	sw	t4,64(a5)
   1024c:	05c7a223          	sw	t3,68(a5)
   10250:	04a7a423          	sw	a0,72(a5)
   10254:	0607a023          	sw	zero,96(a5)
   10258:	00c7aa23          	sw	a2,20(a5)
   1025c:	02b7a023          	sw	a1,32(a5)
   10260:	02c7a823          	sw	a2,48(a5)
   10264:	0607a223          	sw	zero,100(a5)
   10268:	00800613          	li	a2,8
   1026c:	00c7a823          	sw	a2,16(a5)
   10270:	000fc637          	lui	a2,0xfc
   10274:	05d60613          	addi	a2,a2,93 # fc05d <INBUF+0xeb04d>
   10278:	04c7a623          	sw	a2,76(a5)
   1027c:	a0d72023          	sw	a3,-1536(a4)
   10280:	07800793          	li	a5,120
   10284:	a0f72023          	sw	a5,-1536(a4)
   10288:	444d47b7          	lui	a5,0x444d4
   1028c:	10478793          	addi	a5,a5,260 # 444d4104 <INBUF+0x444c30f4>
   10290:	00f42023          	sw	a5,0(s0)
   10294:	00100513          	li	a0,1
   10298:	00000097          	auipc	ra,0x0
   1029c:	3ec080e7          	jalr	1004(ra) # 10684 <ztaJobDone>
   102a0:	444d47b7          	lui	a5,0x444d4
   102a4:	10578793          	addi	a5,a5,261 # 444d4105 <INBUF+0x444c30f5>
   102a8:	00f42023          	sw	a5,0(s0)
   102ac:	80002737          	lui	a4,0x80002
   102b0:	000f47b7          	lui	a5,0xf4
   102b4:	24078793          	addi	a5,a5,576 # f4240 <INBUF+0xe3230>
   102b8:	80070713          	addi	a4,a4,-2048 # 80001800 <INBUF+0x7fff07f0>
   102bc:	00072683          	lw	a3,0(a4)
   102c0:	0c068a63          	beqz	a3,10394 <test+0x38c>
   102c4:	800017b7          	lui	a5,0x80001
   102c8:	60078793          	addi	a5,a5,1536 # 80001600 <INBUF+0x7fff05f0>
   102cc:	0007a783          	lw	a5,0(a5)
   102d0:	800037b7          	lui	a5,0x80003
   102d4:	2007a703          	lw	a4,512(a5) # 80003200 <INBUF+0x7fff21f0>
   102d8:	000207b7          	lui	a5,0x20
   102dc:	00e7a223          	sw	a4,4(a5) # 20004 <INBUF+0xeff4>
   102e0:	800017b7          	lui	a5,0x80001
   102e4:	40078793          	addi	a5,a5,1024 # 80001400 <INBUF+0x7fff03f0>
   102e8:	0007a783          	lw	a5,0(a5)
   102ec:	00020737          	lui	a4,0x20
   102f0:	444d47b7          	lui	a5,0x444d4
   102f4:	10678793          	addi	a5,a5,262 # 444d4106 <INBUF+0x444c30f6>
   102f8:	00f72023          	sw	a5,0(a4) # 20000 <INBUF+0xeff0>
   102fc:	0330000f          	fence	rw,rw
   10300:	0000500f          	.word	0x0000500f
   10304:	00000793          	li	a5,0
   10308:	00000713          	li	a4,0
   1030c:	000605b7          	lui	a1,0x60
   10310:	20000613          	li	a2,512
   10314:	00b786b3          	add	a3,a5,a1
   10318:	0006c503          	lbu	a0,0(a3)
   1031c:	03f7f693          	andi	a3,a5,63
   10320:	00168693          	addi	a3,a3,1
   10324:	00d50463          	beq	a0,a3,1032c <test+0x324>
   10328:	00170713          	addi	a4,a4,1
   1032c:	00178793          	addi	a5,a5,1
   10330:	fec792e3          	bne	a5,a2,10314 <test+0x30c>
   10334:	000207b7          	lui	a5,0x20
   10338:	00e7a423          	sw	a4,8(a5) # 20008 <INBUF+0xeff8>
   1033c:	000206b7          	lui	a3,0x20
   10340:	0006a603          	lw	a2,0(a3) # 20000 <INBUF+0xeff0>
   10344:	444d47b7          	lui	a5,0x444d4
   10348:	10678793          	addi	a5,a5,262 # 444d4106 <INBUF+0x444c30f6>
   1034c:	02f61263          	bne	a2,a5,10370 <test+0x368>
   10350:	000207b7          	lui	a5,0x20
   10354:	0047a603          	lw	a2,4(a5) # 20004 <INBUF+0xeff4>
   10358:	00100793          	li	a5,1
   1035c:	00f61a63          	bne	a2,a5,10370 <test+0x368>
   10360:	00071863          	bnez	a4,10370 <test+0x368>
   10364:	d00dd7b7          	lui	a5,0xd00dd
   10368:	afe78793          	addi	a5,a5,-1282 # d00dcafe <INBUF+0xd00cbaee>
   1036c:	00f6a023          	sw	a5,0(a3)
   10370:	0330000f          	fence	rw,rw
   10374:	00000013          	nop
   10378:	ffdff06f          	j	10374 <test+0x36c>
   1037c:	fff78793          	addi	a5,a5,-1
   10380:	ce079ee3          	bnez	a5,1007c <test+0x74>
   10384:	d31ff06f          	j	100b4 <test+0xac>
   10388:	fff78793          	addi	a5,a5,-1
   1038c:	d80792e3          	bnez	a5,10110 <test+0x108>
   10390:	db9ff06f          	j	10148 <test+0x140>
   10394:	fff78793          	addi	a5,a5,-1
   10398:	f20792e3          	bnez	a5,102bc <test+0x2b4>
   1039c:	f61ff06f          	j	102fc <test+0x2f4>

000103a0 <ztaInitPcore>:
   103a0:	000107b7          	lui	a5,0x10
   103a4:	70c78793          	addi	a5,a5,1804 # 1070c <last_image>
   103a8:	0007a703          	lw	a4,0(a5)
   103ac:	22a70c63          	beq	a4,a0,105e4 <ztaInitPcore+0x244>
   103b0:	00055683          	lhu	a3,0(a0)
   103b4:	fe010113          	addi	sp,sp,-32
   103b8:	00812e23          	sw	s0,28(sp)
   103bc:	00912c23          	sw	s1,24(sp)
   103c0:	01212a23          	sw	s2,20(sp)
   103c4:	01312823          	sw	s3,16(sp)
   103c8:	01412623          	sw	s4,12(sp)
   103cc:	00a7a023          	sw	a0,0(a5)
   103d0:	ffe6f613          	andi	a2,a3,-2
   103d4:	00250513          	addi	a0,a0,2
   103d8:	00c50633          	add	a2,a0,a2
   103dc:	00065703          	lhu	a4,0(a2)
   103e0:	80001837          	lui	a6,0x80001
   103e4:	800015b7          	lui	a1,0x80001
   103e8:	40175713          	srai	a4,a4,0x1
   103ec:	05800893          	li	a7,88
   103f0:	00370713          	addi	a4,a4,3
   103f4:	a0058593          	addi	a1,a1,-1536 # 80000a00 <INBUF+0x7ffef9f0>
   103f8:	20082023          	sw	zero,512(a6) # 80001200 <INBUF+0x7fff01f0>
   103fc:	0115a023          	sw	a7,0(a1)
   10400:	01071893          	slli	a7,a4,0x10
   10404:	0128d893          	srli	a7,a7,0x12
   10408:	20080813          	addi	a6,a6,512
   1040c:	800017b7          	lui	a5,0x80001
   10410:	ffc77293          	andi	t0,a4,-4
   10414:	0c089263          	bnez	a7,104d8 <ztaInitPcore+0x138>
   10418:	00082023          	sw	zero,0(a6)
   1041c:	800017b7          	lui	a5,0x80001
   10420:	00100813          	li	a6,1
   10424:	0307a023          	sw	a6,32(a5) # 80001020 <INBUF+0x7fff0010>
   10428:	00300613          	li	a2,3
   1042c:	00c7aa23          	sw	a2,20(a5)
   10430:	02c7a823          	sw	a2,48(a5)
   10434:	0607a223          	sw	zero,100(a5)
   10438:	00400893          	li	a7,4
   1043c:	4036d713          	srai	a4,a3,0x3
   10440:	0517a023          	sw	a7,64(a5)
   10444:	fff70693          	addi	a3,a4,-1
   10448:	04d7a223          	sw	a3,68(a5)
   1044c:	04d7a423          	sw	a3,72(a5)
   10450:	0607a023          	sw	zero,96(a5)
   10454:	001805b7          	lui	a1,0x180
   10458:	00b7a823          	sw	a1,16(a5)
   1045c:	00271713          	slli	a4,a4,0x2
   10460:	000fc5b7          	lui	a1,0xfc
   10464:	06e7a423          	sw	a4,104(a5)
   10468:	07f58593          	addi	a1,a1,127 # fc07f <INBUF+0xeb06f>
   1046c:	04b7a623          	sw	a1,76(a5)
   10470:	0517a023          	sw	a7,64(a5)
   10474:	04d7a223          	sw	a3,68(a5)
   10478:	fff70713          	addi	a4,a4,-1
   1047c:	04e7a423          	sw	a4,72(a5)
   10480:	0607a023          	sw	zero,96(a5)
   10484:	0307a023          	sw	a6,32(a5)
   10488:	00c7aa23          	sw	a2,20(a5)
   1048c:	02c7a823          	sw	a2,48(a5)
   10490:	0607a223          	sw	zero,100(a5)
   10494:	00155513          	srli	a0,a0,0x1
   10498:	000fd737          	lui	a4,0xfd
   1049c:	00a7a823          	sw	a0,16(a5)
   104a0:	07d70713          	addi	a4,a4,125 # fd07d <INBUF+0xec06d>
   104a4:	04e7a623          	sw	a4,76(a5)
   104a8:	00060737          	lui	a4,0x60
   104ac:	01c12403          	lw	s0,28(sp)
   104b0:	00170713          	addi	a4,a4,1 # 60001 <INBUF+0x4eff1>
   104b4:	a0e7a023          	sw	a4,-1536(a5)
   104b8:	07800713          	li	a4,120
   104bc:	a0e7a023          	sw	a4,-1536(a5)
   104c0:	01812483          	lw	s1,24(sp)
   104c4:	01412903          	lw	s2,20(sp)
   104c8:	01012983          	lw	s3,16(sp)
   104cc:	00c12a03          	lw	s4,12(sp)
   104d0:	02010113          	addi	sp,sp,32
   104d4:	00008067          	ret
   104d8:	000013b7          	lui	t2,0x1
   104dc:	0477a023          	sw	t2,64(a5)
   104e0:	00004fb7          	lui	t6,0x4
   104e4:	0407a223          	sw	zero,68(a5)
   104e8:	ffff8f93          	addi	t6,t6,-1 # 3fff <_start-0xc001>
   104ec:	05f7a423          	sw	t6,72(a5)
   104f0:	0607a023          	sw	zero,96(a5)
   104f4:	fff28a13          	addi	s4,t0,-1
   104f8:	0147aa23          	sw	s4,20(a5)
   104fc:	00100e93          	li	t4,1
   10500:	03d7a023          	sw	t4,32(a5)
   10504:	fff38993          	addi	s3,t2,-1 # fff <_start-0xf001>
   10508:	0337a823          	sw	s3,48(a5)
   1050c:	0607a223          	sw	zero,100(a5)
   10510:	00080937          	lui	s2,0x80
   10514:	0127a823          	sw	s2,16(a5)
   10518:	00080f37          	lui	t5,0x80
   1051c:	0657a423          	sw	t0,104(a5)
   10520:	07ff0f13          	addi	t5,t5,127 # 8007f <INBUF+0x6f06f>
   10524:	05e7a623          	sw	t5,76(a5)
   10528:	40275713          	srai	a4,a4,0x2
   1052c:	00400493          	li	s1,4
   10530:	0497a023          	sw	s1,64(a5)
   10534:	fff70413          	addi	s0,a4,-1
   10538:	00271713          	slli	a4,a4,0x2
   1053c:	0487a223          	sw	s0,68(a5)
   10540:	fff70713          	addi	a4,a4,-1
   10544:	04e7a423          	sw	a4,72(a5)
   10548:	0607a023          	sw	zero,96(a5)
   1054c:	03d7a023          	sw	t4,32(a5)
   10550:	00300e13          	li	t3,3
   10554:	01c7aa23          	sw	t3,20(a5)
   10558:	03c7a823          	sw	t3,48(a5)
   1055c:	00260613          	addi	a2,a2,2
   10560:	0607a223          	sw	zero,100(a5)
   10564:	00165613          	srli	a2,a2,0x1
   10568:	000fd337          	lui	t1,0xfd
   1056c:	00c7a823          	sw	a2,16(a5)
   10570:	07d30313          	addi	t1,t1,125 # fd07d <INBUF+0xec06d>
   10574:	000608b7          	lui	a7,0x60
   10578:	0467a623          	sw	t1,76(a5)
   1057c:	00188893          	addi	a7,a7,1 # 60001 <INBUF+0x4eff1>
   10580:	0115a023          	sw	a7,0(a1)
   10584:	00082023          	sw	zero,0(a6)
   10588:	0477a023          	sw	t2,64(a5)
   1058c:	0407a223          	sw	zero,68(a5)
   10590:	05f7a423          	sw	t6,72(a5)
   10594:	0607a023          	sw	zero,96(a5)
   10598:	0147aa23          	sw	s4,20(a5)
   1059c:	03d7a023          	sw	t4,32(a5)
   105a0:	0337a823          	sw	s3,48(a5)
   105a4:	0607a223          	sw	zero,100(a5)
   105a8:	0127a823          	sw	s2,16(a5)
   105ac:	0657a423          	sw	t0,104(a5)
   105b0:	05e7a623          	sw	t5,76(a5)
   105b4:	0497a023          	sw	s1,64(a5)
   105b8:	0487a223          	sw	s0,68(a5)
   105bc:	04e7a423          	sw	a4,72(a5)
   105c0:	0607a023          	sw	zero,96(a5)
   105c4:	03d7a023          	sw	t4,32(a5)
   105c8:	01c7aa23          	sw	t3,20(a5)
   105cc:	03c7a823          	sw	t3,48(a5)
   105d0:	0607a223          	sw	zero,100(a5)
   105d4:	00c7a823          	sw	a2,16(a5)
   105d8:	0467a623          	sw	t1,76(a5)
   105dc:	0115a023          	sw	a7,0(a1)
   105e0:	e3dff06f          	j	1041c <ztaInitPcore+0x7c>
   105e4:	00008067          	ret

000105e8 <ztaInitStream>:
   105e8:	08050c63          	beqz	a0,10680 <ztaInitStream+0x98>
   105ec:	800017b7          	lui	a5,0x80001
   105f0:	00100693          	li	a3,1
   105f4:	00055703          	lhu	a4,0(a0)
   105f8:	02d7a023          	sw	a3,32(a5) # 80001020 <INBUF+0x7fff0010>
   105fc:	00d7aa23          	sw	a3,20(a5)
   10600:	02d7a823          	sw	a3,48(a5)
   10604:	0607a223          	sw	zero,100(a5)
   10608:	00200613          	li	a2,2
   1060c:	04c7a023          	sw	a2,64(a5)
   10610:	1ff00613          	li	a2,511
   10614:	04c7a223          	sw	a2,68(a5)
   10618:	04c7a423          	sw	a2,72(a5)
   1061c:	0607a023          	sw	zero,96(a5)
   10620:	00100637          	lui	a2,0x100
   10624:	00c7a823          	sw	a2,16(a5)
   10628:	40000613          	li	a2,1024
   1062c:	06c7a423          	sw	a2,104(a5)
   10630:	000fc637          	lui	a2,0xfc
   10634:	07f60613          	addi	a2,a2,127 # fc07f <INBUF+0xeb06f>
   10638:	04c7a623          	sw	a2,76(a5)
   1063c:	00871713          	slli	a4,a4,0x8
   10640:	02d7a023          	sw	a3,32(a5)
   10644:	fff70713          	addi	a4,a4,-1
   10648:	00e7aa23          	sw	a4,20(a5)
   1064c:	02e7a823          	sw	a4,48(a5)
   10650:	00250513          	addi	a0,a0,2
   10654:	0607a223          	sw	zero,100(a5)
   10658:	00155513          	srli	a0,a0,0x1
   1065c:	000fd737          	lui	a4,0xfd
   10660:	00a7a823          	sw	a0,16(a5)
   10664:	07d70713          	addi	a4,a4,125 # fd07d <INBUF+0xec06d>
   10668:	04e7a623          	sw	a4,76(a5)
   1066c:	00060737          	lui	a4,0x60
   10670:	00170713          	addi	a4,a4,1 # 60001 <INBUF+0x4eff1>
   10674:	a0e7a023          	sw	a4,-1536(a5)
   10678:	07800713          	li	a4,120
   1067c:	a0e7a023          	sw	a4,-1536(a5)
   10680:	00008067          	ret

00010684 <ztaJobDone>:
   10684:	800037b7          	lui	a5,0x80003
   10688:	e007a023          	sw	zero,-512(a5) # 80002e00 <INBUF+0x7fff1df0>
   1068c:	800037b7          	lui	a5,0x80003
   10690:	00a7a023          	sw	a0,0(a5) # 80003000 <INBUF+0x7fff1ff0>
   10694:	07e00713          	li	a4,126
   10698:	800017b7          	lui	a5,0x80001
   1069c:	a0e7a023          	sw	a4,-1536(a5) # 80000a00 <INBUF+0x7ffef9f0>
   106a0:	00008067          	ret
