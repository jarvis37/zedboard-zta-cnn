.syntax unified
.cpu cortex-a9
.fpu neon
.arm
.section .start,"ax"
.global _start
_start:
 cpsid if
 ldr sp,=0x03fff000
 mov r0,#0
 mcr p15,0,r0,c7,c5,0
 mcr p15,0,r0,c7,c5,6
 mcr p15,0,r0,c8,c7,0
 mcr p15,2,r0,c0,c0,0
 isb
 mrc p15,1,r0,c0,c0,0
 ubfx r1,r0,#3,#10
 ubfx r2,r0,#13,#15
 clz r3,r1
 mov r4,r1
1: mov r5,r2
2: lsl r6,r4,r3
 orr r6,r6,r5,lsl #5
 mcr p15,0,r6,c7,c6,2
 subs r5,r5,#1
 bpl 2b
 subs r4,r4,#1
 bpl 1b
 dsb
 mrc p15,0,r0,c1,c0,2
 orr r0,r0,#0xf00000
 mcr p15,0,r0,c1,c0,2
 isb
 mov r0,#0x40000000
 vmsr fpexc,r0
 bl setup
 mov r0,#7
 mcr p15,0,r0,c9,c12,0
 mov r0,#0x80000000
 mcr p15,0,r0,c9,c12,1
 isb
 bl benchmark
3: b 3b
