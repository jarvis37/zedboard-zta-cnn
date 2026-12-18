
test.elf:     file format elf32-littleriscv


Disassembly of section .text:

00010000 <_start>:
   10000:	00030137          	lui	sp,0x30
   10004:	0040006f          	j	10008 <test>

00010008 <test>:
   10008:	525637b7          	lui	a5,0x52563
   1000c:	33278793          	addi	a5,a5,818 # 52563332 <lengths+0x52553176>
   10010:	00020737          	lui	a4,0x20
   10014:	00f72023          	sw	a5,0(a4) # 20000 <lengths+0xfe44>
   10018:	0330000f          	fence	rw,rw
   1001c:	00010637          	lui	a2,0x10
   10020:	00000793          	li	a5,0
   10024:	00040837          	lui	a6,0x40
   10028:	20360613          	addi	a2,a2,515 # 10203 <lengths+0x47>
   1002c:	deb00537          	lui	a0,0xdeb00
   10030:	40000593          	li	a1,1024
   10034:	02c786b3          	mul	a3,a5,a2
   10038:	00279713          	slli	a4,a5,0x2
   1003c:	01070733          	add	a4,a4,a6
   10040:	00178793          	addi	a5,a5,1
   10044:	00a6c6b3          	xor	a3,a3,a0
   10048:	00d72023          	sw	a3,0(a4)
   1004c:	feb794e3          	bne	a5,a1,10034 <test+0x2c>
   10050:	0330000f          	fence	rw,rw
   10054:	000106b7          	lui	a3,0x10
   10058:	00000713          	li	a4,0
   1005c:	00000793          	li	a5,0
   10060:	00040537          	lui	a0,0x40
   10064:	20368693          	addi	a3,a3,515 # 10203 <lengths+0x47>
   10068:	deb00837          	lui	a6,0xdeb00
   1006c:	40000593          	li	a1,1024
   10070:	00271613          	slli	a2,a4,0x2
   10074:	00a60633          	add	a2,a2,a0
   10078:	00062883          	lw	a7,0(a2)
   1007c:	02d70633          	mul	a2,a4,a3
   10080:	01064633          	xor	a2,a2,a6
   10084:	00c88463          	beq	a7,a2,1008c <test+0x84>
   10088:	00178793          	addi	a5,a5,1
   1008c:	00170713          	addi	a4,a4,1
   10090:	feb710e3          	bne	a4,a1,10070 <test+0x68>
   10094:	00020737          	lui	a4,0x20
   10098:	444456b7          	lui	a3,0x44445
   1009c:	000105b7          	lui	a1,0x10
   100a0:	00f72223          	sw	a5,4(a4) # 20004 <lengths+0xfe48>
   100a4:	23168693          	addi	a3,a3,561 # 44445231 <lengths+0x44435075>
   100a8:	00020737          	lui	a4,0x20
   100ac:	16858593          	addi	a1,a1,360 # 10168 <hashes>
   100b0:	811ca837          	lui	a6,0x811ca
   100b4:	01000337          	lui	t1,0x1000
   100b8:	000208b7          	lui	a7,0x20
   100bc:	00d72423          	sw	a3,8(a4) # 20008 <lengths+0xfe4c>
   100c0:	00000513          	li	a0,0
   100c4:	00000693          	li	a3,0
   100c8:	05458f93          	addi	t6,a1,84
   100cc:	dc580813          	addi	a6,a6,-571 # 811c9dc5 <lengths+0x811b9c09>
   100d0:	00100eb7          	lui	t4,0x100
   100d4:	19330313          	addi	t1,t1,403 # 1000193 <lengths+0xfeffd7>
   100d8:	01088893          	addi	a7,a7,16 # 20010 <lengths+0xfe54>
   100dc:	05400293          	li	t0,84
   100e0:	00df8733          	add	a4,t6,a3
   100e4:	00072f03          	lw	t5,0(a4)
   100e8:	00000613          	li	a2,0
   100ec:	00080713          	mv	a4,a6
   100f0:	01d50e33          	add	t3,a0,t4
   100f4:	0180006f          	j	1010c <test+0x104>
   100f8:	00ce03b3          	add	t2,t3,a2
   100fc:	0003c383          	lbu	t2,0(t2)
   10100:	00160613          	addi	a2,a2,1
   10104:	00e3c733          	xor	a4,t2,a4
   10108:	02670733          	mul	a4,a4,t1
   1010c:	fecf16e3          	bne	t5,a2,100f8 <test+0xf0>
   10110:	01168e33          	add	t3,a3,a7
   10114:	00ee2023          	sw	a4,0(t3)
   10118:	00d58e33          	add	t3,a1,a3
   1011c:	000e2e03          	lw	t3,0(t3)
   10120:	00ee0463          	beq	t3,a4,10128 <test+0x120>
   10124:	00178793          	addi	a5,a5,1
   10128:	00468693          	addi	a3,a3,4
   1012c:	00c50533          	add	a0,a0,a2
   10130:	fa5698e3          	bne	a3,t0,100e0 <test+0xd8>
   10134:	00020737          	lui	a4,0x20
   10138:	00f72623          	sw	a5,12(a4) # 2000c <lengths+0xfe50>
   1013c:	0330000f          	fence	rw,rw
   10140:	600dd737          	lui	a4,0x600dd
   10144:	afe70713          	addi	a4,a4,-1282 # 600dcafe <lengths+0x600cc942>
   10148:	00078663          	beqz	a5,10154 <test+0x14c>
   1014c:	bad01737          	lui	a4,0xbad01
   10150:	bad70713          	addi	a4,a4,-1107 # bad00bad <lengths+0xbacf09f1>
   10154:	000207b7          	lui	a5,0x20
   10158:	00e7a023          	sw	a4,0(a5) # 20000 <lengths+0xfe44>
   1015c:	0330000f          	fence	rw,rw
   10160:	00000013          	nop
   10164:	ffdff06f          	j	10160 <test+0x158>
