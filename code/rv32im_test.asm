
rv32i_test.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00001137          	lui	sp,0x1
   4:	0e8000ef          	jal	ra,ec <main>

00000008 <halt>:
   8:	0000006f          	j	8 <halt>

0000000c <rv32im_stress_test>:
   c:	fc010113          	addi	sp,sp,-64 # fc0 <main+0xed4>
  10:	02812e23          	sw	s0,60(sp)
  14:	04010413          	addi	s0,sp,64
  18:	fca42623          	sw	a0,-52(s0)
  1c:	fcb42423          	sw	a1,-56(s0)
  20:	fcc42783          	lw	a5,-52(s0)
  24:	fef42623          	sw	a5,-20(s0)
  28:	fec42703          	lw	a4,-20(s0)
  2c:	fc842783          	lw	a5,-56(s0)
  30:	02f707b3          	mul	a5,a4,a5
  34:	fef42423          	sw	a5,-24(s0)
  38:	fe842783          	lw	a5,-24(s0)
  3c:	01f7d713          	srli	a4,a5,0x1f
  40:	00f707b3          	add	a5,a4,a5
  44:	4017d793          	srai	a5,a5,0x1
  48:	fef42223          	sw	a5,-28(s0)
  4c:	fe442703          	lw	a4,-28(s0)
  50:	00700793          	li	a5,7
  54:	02f767b3          	rem	a5,a4,a5
  58:	fef42023          	sw	a5,-32(s0)
  5c:	fe042783          	lw	a5,-32(s0)
  60:	00f78793          	addi	a5,a5,15
  64:	fef42623          	sw	a5,-20(s0)
  68:	fec42703          	lw	a4,-20(s0)
  6c:	fc842783          	lw	a5,-56(s0)
  70:	40f707b3          	sub	a5,a4,a5
  74:	fef42623          	sw	a5,-20(s0)
  78:	fec42783          	lw	a5,-20(s0)
  7c:	0aa7c793          	xori	a5,a5,170
  80:	fef42623          	sw	a5,-20(s0)
  84:	fec42783          	lw	a5,-20(s0)
  88:	0017e793          	ori	a5,a5,1
  8c:	fef42623          	sw	a5,-20(s0)
  90:	fec42783          	lw	a5,-20(s0)
  94:	0ff7f793          	andi	a5,a5,255
  98:	fef42623          	sw	a5,-20(s0)
  9c:	fec42783          	lw	a5,-20(s0)
  a0:	00279793          	slli	a5,a5,0x2
  a4:	fef42623          	sw	a5,-20(s0)
  a8:	fec42783          	lw	a5,-20(s0)
  ac:	4017d793          	srai	a5,a5,0x1
  b0:	fef42623          	sw	a5,-20(s0)
  b4:	f9c00793          	li	a5,-100
  b8:	fcf42e23          	sw	a5,-36(s0)
  bc:	fdc42783          	lw	a5,-36(s0)
  c0:	4027d793          	srai	a5,a5,0x2
  c4:	fcf42e23          	sw	a5,-36(s0)
  c8:	fec42703          	lw	a4,-20(s0)
  cc:	fdc42783          	lw	a5,-36(s0)
  d0:	00f707b3          	add	a5,a4,a5
  d4:	fef42623          	sw	a5,-20(s0)
  d8:	fec42783          	lw	a5,-20(s0)
  dc:	00078513          	mv	a0,a5
  e0:	03c12403          	lw	s0,60(sp)
  e4:	04010113          	addi	sp,sp,64
  e8:	00008067          	ret

000000ec <main>:
  ec:	fe010113          	addi	sp,sp,-32
  f0:	00112e23          	sw	ra,28(sp)
  f4:	00812c23          	sw	s0,24(sp)
  f8:	02010413          	addi	s0,sp,32
  fc:	00100793          	li	a5,1
 100:	fef42623          	sw	a5,-20(s0)
 104:	000027b7          	lui	a5,0x2
 108:	00078793          	mv	a5,a5
 10c:	0007a703          	lw	a4,0(a5) # 2000 <test_array>
 110:	000027b7          	lui	a5,0x2
 114:	00078793          	mv	a5,a5
 118:	0047a783          	lw	a5,4(a5) # 2004 <test_array+0x4>
 11c:	00078593          	mv	a1,a5
 120:	00070513          	mv	a0,a4
 124:	ee9ff0ef          	jal	ra,c <rv32im_stress_test>
 128:	00050713          	mv	a4,a0
 12c:	000027b7          	lui	a5,0x2
 130:	00078793          	mv	a5,a5
 134:	00e7a423          	sw	a4,8(a5) # 2008 <test_array+0x8>
 138:	000027b7          	lui	a5,0x2
 13c:	00c78793          	addi	a5,a5,12 # 200c <test_array+0xc>
 140:	fef42423          	sw	a5,-24(s0)
 144:	fe842783          	lw	a5,-24(s0)
 148:	01100713          	li	a4,17
 14c:	00e78023          	sb	a4,0(a5)
 150:	fe842783          	lw	a5,-24(s0)
 154:	00178793          	addi	a5,a5,1
 158:	02200713          	li	a4,34
 15c:	00e78023          	sb	a4,0(a5)
 160:	000027b7          	lui	a5,0x2
 164:	00c78793          	addi	a5,a5,12 # 200c <test_array+0xc>
 168:	fef42223          	sw	a5,-28(s0)
 16c:	fe442783          	lw	a5,-28(s0)
 170:	00278793          	addi	a5,a5,2
 174:	00003737          	lui	a4,0x3
 178:	34470713          	addi	a4,a4,836 # 3344 <test_array+0x1344>
 17c:	00e79023          	sh	a4,0(a5)
 180:	fe842783          	lw	a5,-24(s0)
 184:	00178793          	addi	a5,a5,1
 188:	0007c783          	lbu	a5,0(a5)
 18c:	0ff7f793          	andi	a5,a5,255
 190:	fef401a3          	sb	a5,-29(s0)
 194:	fe442783          	lw	a5,-28(s0)
 198:	0027d783          	lhu	a5,2(a5)
 19c:	01079793          	slli	a5,a5,0x10
 1a0:	4107d793          	srai	a5,a5,0x10
 1a4:	fef41023          	sh	a5,-32(s0)
 1a8:	fe344783          	lbu	a5,-29(s0)
 1ac:	0ff7f713          	andi	a4,a5,255
 1b0:	02200793          	li	a5,34
 1b4:	00f70463          	beq	a4,a5,1bc <main+0xd0>
 1b8:	fe042623          	sw	zero,-20(s0)
 1bc:	fe045783          	lhu	a5,-32(s0)
 1c0:	01079713          	slli	a4,a5,0x10
 1c4:	41075713          	srai	a4,a4,0x10
 1c8:	000037b7          	lui	a5,0x3
 1cc:	34478793          	addi	a5,a5,836 # 3344 <test_array+0x1344>
 1d0:	00f70463          	beq	a4,a5,1d8 <main+0xec>
 1d4:	fe042623          	sw	zero,-20(s0)
 1d8:	000027b7          	lui	a5,0x2
 1dc:	00078793          	mv	a5,a5
 1e0:	0087a703          	lw	a4,8(a5) # 2008 <test_array+0x8>
 1e4:	18500793          	li	a5,389
 1e8:	00f70463          	beq	a4,a5,1f0 <main+0x104>
 1ec:	fe042623          	sw	zero,-20(s0)
 1f0:	fec42783          	lw	a5,-20(s0)
 1f4:	00078a63          	beqz	a5,208 <main+0x11c>
 1f8:	000017b7          	lui	a5,0x1
 1fc:	00100713          	li	a4,1
 200:	00e7a023          	sw	a4,0(a5) # 1000 <main+0xf14>
 204:	0100006f          	j	214 <main+0x128>
 208:	000017b7          	lui	a5,0x1
 20c:	00200713          	li	a4,2
 210:	00e7a023          	sw	a4,0(a5) # 1000 <main+0xf14>
 214:	0000006f          	j	214 <main+0x128>

Disassembly of section .data:

00002000 <test_array>:
    2000:	0019                	c.nop	6
    2002:	0000                	unimp
    2004:	0004                	0x4
	...

Disassembly of section .riscv.attributes:

00000000 <.riscv.attributes>:
   0:	2041                	jal	80 <rv32im_stress_test+0x74>
   2:	0000                	unimp
   4:	7200                	flw	fs0,32(a2)
   6:	7369                	lui	t1,0xffffa
   8:	01007663          	bgeu	zero,a6,14 <rv32im_stress_test+0x8>
   c:	0016                	c.slli	zero,0x5
   e:	0000                	unimp
  10:	1004                	addi	s1,sp,32
  12:	7205                	lui	tp,0xfffe1
  14:	3376                	fld	ft6,376(sp)
  16:	6932                	flw	fs2,12(sp)
  18:	7032                	flw	ft0,44(sp)
  1a:	5f30                	lw	a2,120(a4)
  1c:	326d                	jal	fffff9c6 <test_array+0xffffd9c6>
  1e:	3070                	fld	fa2,224(s0)
	...

Disassembly of section .comment:

00000000 <.comment>:
   0:	3a434347          	fmsub.d	ft6,ft6,ft4,ft7,rmm
   4:	2820                	fld	fs0,80(s0)
   6:	2029                	jal	10 <rv32im_stress_test+0x4>
   8:	3031                	jal	fffff814 <test_array+0xffffd814>
   a:	322e                	fld	ft4,232(sp)
   c:	302e                	fld	ft0,232(sp)
	...
