
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/stringsearch/stringsearch.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00030237          	lui	tp,0x30
   8:	028000ef          	jal	30 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.getchar_uart:

00000018 <getchar_uart>:
  18:	400007b7          	lui	a5,0x40000
  1c:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
  20:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000024 <putchar_uart>:
  24:	400007b7          	lui	a5,0x40000
  28:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  2c:	00008067          	ret

Disassembly of section .text.main:

00000030 <main>:
  30:	ff010113          	addi	sp,sp,-16 # 5fff0 <len+0x1fbec>
  34:	00112623          	sw	ra,12(sp)
  38:	240000ef          	jal	278 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.strlen:

0000004c <strlen>:
  4c:	00054783          	lbu	a5,0(a0)
  50:	00078e63          	beqz	a5,6c <strlen+0x20>
  54:	00050793          	mv	a5,a0
  58:	00178793          	addi	a5,a5,1
  5c:	0007c703          	lbu	a4,0(a5)
  60:	fe071ce3          	bnez	a4,58 <strlen+0xc>
  64:	40a78533          	sub	a0,a5,a0
  68:	00008067          	ret
  6c:	00050793          	mv	a5,a0
  70:	ff5ff06f          	j	64 <strlen+0x18>

Disassembly of section .text.strncmp:

00000074 <strncmp>:
  74:	02060a63          	beqz	a2,a8 <strncmp+0x34>
  78:	00c50633          	add	a2,a0,a2
  7c:	00054783          	lbu	a5,0(a0)
  80:	0005c703          	lbu	a4,0(a1)
  84:	00e79e63          	bne	a5,a4,a0 <strncmp+0x2c>
  88:	02078463          	beqz	a5,b0 <strncmp+0x3c>
  8c:	00150513          	addi	a0,a0,1
  90:	00158593          	addi	a1,a1,1
  94:	fea614e3          	bne	a2,a0,7c <strncmp+0x8>
  98:	00000513          	li	a0,0
  9c:	00008067          	ret
  a0:	40e78533          	sub	a0,a5,a4
  a4:	00008067          	ret
  a8:	00000513          	li	a0,0
  ac:	00008067          	ret
  b0:	00000513          	li	a0,0
  b4:	00008067          	ret

Disassembly of section .text.init_search:

000000b8 <init_search>:
  b8:	ff010113          	addi	sp,sp,-16
  bc:	00112623          	sw	ra,12(sp)
  c0:	00812423          	sw	s0,8(sp)
  c4:	00050413          	mv	s0,a0
  c8:	f85ff0ef          	jal	4c <strlen>
  cc:	000407b7          	lui	a5,0x40
  d0:	40a7a223          	sw	a0,1028(a5) # 40404 <len>
  d4:	000407b7          	lui	a5,0x40
  d8:	00078793          	mv	a5,a5
  dc:	40078713          	addi	a4,a5,1024 # 40400 <findme>
  e0:	00a7a023          	sw	a0,0(a5)
  e4:	00478793          	addi	a5,a5,4
  e8:	fee79ce3          	bne	a5,a4,e0 <init_search+0x28>
  ec:	02050c63          	beqz	a0,124 <init_search+0x6c>
  f0:	00850833          	add	a6,a0,s0
  f4:	00040713          	mv	a4,s0
  f8:	000405b7          	lui	a1,0x40
  fc:	00058593          	mv	a1,a1
 100:	fff40613          	addi	a2,s0,-1
 104:	00a60633          	add	a2,a2,a0
 108:	00074783          	lbu	a5,0(a4)
 10c:	00279793          	slli	a5,a5,0x2
 110:	00f587b3          	add	a5,a1,a5
 114:	40e606b3          	sub	a3,a2,a4
 118:	00d7a023          	sw	a3,0(a5)
 11c:	00170713          	addi	a4,a4,1
 120:	ff0714e3          	bne	a4,a6,108 <init_search+0x50>
 124:	000407b7          	lui	a5,0x40
 128:	4087a023          	sw	s0,1024(a5) # 40400 <findme>
 12c:	00c12083          	lw	ra,12(sp)
 130:	00812403          	lw	s0,8(sp)
 134:	01010113          	addi	sp,sp,16
 138:	00008067          	ret

Disassembly of section .text.strsearch:

0000013c <strsearch>:
 13c:	fd010113          	addi	sp,sp,-48
 140:	02112623          	sw	ra,44(sp)
 144:	02812423          	sw	s0,40(sp)
 148:	03212023          	sw	s2,32(sp)
 14c:	01812423          	sw	s8,8(sp)
 150:	00050913          	mv	s2,a0
 154:	000407b7          	lui	a5,0x40
 158:	4047a403          	lw	s0,1028(a5) # 40404 <len>
 15c:	fff40413          	addi	s0,s0,-1
 160:	eedff0ef          	jal	4c <strlen>
 164:	04a47063          	bgeu	s0,a0,1a4 <strsearch+0x68>
 168:	02912223          	sw	s1,36(sp)
 16c:	01312e23          	sw	s3,28(sp)
 170:	01412c23          	sw	s4,24(sp)
 174:	01512a23          	sw	s5,20(sp)
 178:	01612823          	sw	s6,16(sp)
 17c:	01712623          	sw	s7,12(sp)
 180:	00050493          	mv	s1,a0
 184:	00000793          	li	a5,0
 188:	000409b7          	lui	s3,0x40
 18c:	00098993          	mv	s3,s3
 190:	00040b37          	lui	s6,0x40
 194:	00100a93          	li	s5,1
 198:	00040a37          	lui	s4,0x40
 19c:	00000b93          	li	s7,0
 1a0:	0380006f          	j	1d8 <strsearch+0x9c>
 1a4:	00000c13          	li	s8,0
 1a8:	0980006f          	j	240 <strsearch+0x104>
 1ac:	404b2603          	lw	a2,1028(s6) # 40404 <len>
 1b0:	40ca8c33          	sub	s8,s5,a2
 1b4:	008c0c33          	add	s8,s8,s0
 1b8:	01890c33          	add	s8,s2,s8
 1bc:	000c0593          	mv	a1,s8
 1c0:	400a2503          	lw	a0,1024(s4) # 40400 <findme>
 1c4:	eb1ff0ef          	jal	74 <strncmp>
 1c8:	08050a63          	beqz	a0,25c <strsearch+0x120>
 1cc:	00140413          	addi	s0,s0,1
 1d0:	000b8793          	mv	a5,s7
 1d4:	02947663          	bgeu	s0,s1,200 <strsearch+0xc4>
 1d8:	04947463          	bgeu	s0,s1,220 <strsearch+0xe4>
 1dc:	008907b3          	add	a5,s2,s0
 1e0:	0007c783          	lbu	a5,0(a5)
 1e4:	00279793          	slli	a5,a5,0x2
 1e8:	00f987b3          	add	a5,s3,a5
 1ec:	0007a783          	lw	a5,0(a5)
 1f0:	fa078ee3          	beqz	a5,1ac <strsearch+0x70>
 1f4:	00f40433          	add	s0,s0,a5
 1f8:	fe9462e3          	bltu	s0,s1,1dc <strsearch+0xa0>
 1fc:	fd9ff06f          	j	1d4 <strsearch+0x98>
 200:	00000c13          	li	s8,0
 204:	02412483          	lw	s1,36(sp)
 208:	01c12983          	lw	s3,28(sp)
 20c:	01812a03          	lw	s4,24(sp)
 210:	01412a83          	lw	s5,20(sp)
 214:	01012b03          	lw	s6,16(sp)
 218:	00c12b83          	lw	s7,12(sp)
 21c:	0240006f          	j	240 <strsearch+0x104>
 220:	f80786e3          	beqz	a5,1ac <strsearch+0x70>
 224:	00000c13          	li	s8,0
 228:	02412483          	lw	s1,36(sp)
 22c:	01c12983          	lw	s3,28(sp)
 230:	01812a03          	lw	s4,24(sp)
 234:	01412a83          	lw	s5,20(sp)
 238:	01012b03          	lw	s6,16(sp)
 23c:	00c12b83          	lw	s7,12(sp)
 240:	000c0513          	mv	a0,s8
 244:	02c12083          	lw	ra,44(sp)
 248:	02812403          	lw	s0,40(sp)
 24c:	02012903          	lw	s2,32(sp)
 250:	00812c03          	lw	s8,8(sp)
 254:	03010113          	addi	sp,sp,48
 258:	00008067          	ret
 25c:	02412483          	lw	s1,36(sp)
 260:	01c12983          	lw	s3,28(sp)
 264:	01812a03          	lw	s4,24(sp)
 268:	01412a83          	lw	s5,20(sp)
 26c:	01012b03          	lw	s6,16(sp)
 270:	00c12b83          	lw	s7,12(sp)
 274:	fcdff06f          	j	240 <strsearch+0x104>

Disassembly of section .text.benchmark_main:

00000278 <benchmark_main>:
 278:	fb010113          	addi	sp,sp,-80
 27c:	04112623          	sw	ra,76(sp)
 280:	04812423          	sw	s0,72(sp)
 284:	04912223          	sw	s1,68(sp)
 288:	35000793          	li	a5,848
 28c:	0007ae83          	lw	t4,0(a5)
 290:	0047ae03          	lw	t3,4(a5)
 294:	0087a303          	lw	t1,8(a5)
 298:	00c7a883          	lw	a7,12(a5)
 29c:	0107a803          	lw	a6,16(a5)
 2a0:	0147a503          	lw	a0,20(a5)
 2a4:	0187a583          	lw	a1,24(a5)
 2a8:	01c7a603          	lw	a2,28(a5)
 2ac:	0207a683          	lw	a3,32(a5)
 2b0:	0247a703          	lw	a4,36(a5)
 2b4:	0287a783          	lw	a5,40(a5)
 2b8:	01d12a23          	sw	t4,20(sp)
 2bc:	01c12c23          	sw	t3,24(sp)
 2c0:	00612e23          	sw	t1,28(sp)
 2c4:	03112023          	sw	a7,32(sp)
 2c8:	03012223          	sw	a6,36(sp)
 2cc:	02a12423          	sw	a0,40(sp)
 2d0:	02b12623          	sw	a1,44(sp)
 2d4:	02c12823          	sw	a2,48(sp)
 2d8:	02d12a23          	sw	a3,52(sp)
 2dc:	02e12c23          	sw	a4,56(sp)
 2e0:	02f12e23          	sw	a5,60(sp)
 2e4:	00012623          	sw	zero,12(sp)
 2e8:	00011823          	sh	zero,16(sp)
 2ec:	00c10413          	addi	s0,sp,12
 2f0:	01110493          	addi	s1,sp,17
 2f4:	d25ff0ef          	jal	18 <getchar_uart>
 2f8:	0ff57513          	zext.b	a0,a0
 2fc:	00a40023          	sb	a0,0(s0)
 300:	00050663          	beqz	a0,30c <benchmark_main+0x94>
 304:	00140413          	addi	s0,s0,1
 308:	fe9416e3          	bne	s0,s1,2f4 <benchmark_main+0x7c>
 30c:	00c10513          	addi	a0,sp,12
 310:	da9ff0ef          	jal	b8 <init_search>
 314:	01410513          	addi	a0,sp,20
 318:	e25ff0ef          	jal	13c <strsearch>
 31c:	00050793          	mv	a5,a0
 320:	fff00513          	li	a0,-1
 324:	00078463          	beqz	a5,32c <benchmark_main+0xb4>
 328:	0007c503          	lbu	a0,0(a5)
 32c:	cf9ff0ef          	jal	24 <putchar_uart>
 330:	00000513          	li	a0,0
 334:	cf1ff0ef          	jal	24 <putchar_uart>
 338:	00000513          	li	a0,0
 33c:	04c12083          	lw	ra,76(sp)
 340:	04812403          	lw	s0,72(sp)
 344:	04412483          	lw	s1,68(sp)
 348:	05010113          	addi	sp,sp,80
 34c:	00008067          	ret
