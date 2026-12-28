
serial.with_bootloader.hex:     file format ihex


Disassembly of section .sec1:

00000000 <.sec1>:
   0:	0c 94 35 00 	jmp	0x6a	;  0x6a
   4:	0c 94 5d 00 	jmp	0xba	;  0xba
   8:	0c 94 5d 00 	jmp	0xba	;  0xba
   c:	0c 94 5d 00 	jmp	0xba	;  0xba
  10:	0c 94 5d 00 	jmp	0xba	;  0xba
  14:	0c 94 5d 00 	jmp	0xba	;  0xba
  18:	0c 94 5d 00 	jmp	0xba	;  0xba
  1c:	0c 94 5d 00 	jmp	0xba	;  0xba
  20:	0c 94 5d 00 	jmp	0xba	;  0xba
  24:	0c 94 5d 00 	jmp	0xba	;  0xba
  28:	0c 94 5d 00 	jmp	0xba	;  0xba
  2c:	0c 94 5d 00 	jmp	0xba	;  0xba
  30:	0c 94 5d 00 	jmp	0xba	;  0xba
  34:	0c 94 5d 00 	jmp	0xba	;  0xba
  38:	0c 94 5d 00 	jmp	0xba	;  0xba
  3c:	0c 94 5d 00 	jmp	0xba	;  0xba
  40:	0c 94 9e 01 	jmp	0x33c	;  0x33c
  44:	0c 94 5d 00 	jmp	0xba	;  0xba
  48:	0c 94 0e 02 	jmp	0x41c	;  0x41c
  4c:	0c 94 e8 01 	jmp	0x3d0	;  0x3d0
  50:	0c 94 5d 00 	jmp	0xba	;  0xba
  54:	0c 94 5d 00 	jmp	0xba	;  0xba
  58:	0c 94 5d 00 	jmp	0xba	;  0xba
  5c:	0c 94 5d 00 	jmp	0xba	;  0xba
  60:	0c 94 5d 00 	jmp	0xba	;  0xba
  64:	0c 94 5d 00 	jmp	0xba	;  0xba
  68:	58 03       	fmul	r21, r16
  6a:	11 24       	eor	r1, r1
  6c:	1f be       	out	0x3f, r1	; 63
  6e:	cf ef       	ldi	r28, 0xFF	; 255
  70:	d8 e0       	ldi	r29, 0x08	; 8
  72:	de bf       	out	0x3e, r29	; 62
  74:	cd bf       	out	0x3d, r28	; 61
  76:	11 e0       	ldi	r17, 0x01	; 1
  78:	a0 e0       	ldi	r26, 0x00	; 0
  7a:	b1 e0       	ldi	r27, 0x01	; 1
  7c:	ee e5       	ldi	r30, 0x5E	; 94
  7e:	f7 e0       	ldi	r31, 0x07	; 7
  80:	02 c0       	rjmp	.+4      	;  0x86
  82:	05 90       	lpm	r0, Z+
  84:	0d 92       	st	X+, r0
  86:	aa 33       	cpi	r26, 0x3A	; 58
  88:	b1 07       	cpc	r27, r17
  8a:	d9 f7       	brne	.-10     	;  0x82
  8c:	21 e0       	ldi	r18, 0x01	; 1
  8e:	aa e3       	ldi	r26, 0x3A	; 58
  90:	b1 e0       	ldi	r27, 0x01	; 1
  92:	01 c0       	rjmp	.+2      	;  0x96
  94:	1d 92       	st	X+, r1
  96:	a0 3e       	cpi	r26, 0xE0	; 224
  98:	b2 07       	cpc	r27, r18
  9a:	e1 f7       	brne	.-8      	;  0x94
  9c:	10 e0       	ldi	r17, 0x00	; 0
  9e:	c5 e3       	ldi	r28, 0x35	; 53
  a0:	d0 e0       	ldi	r29, 0x00	; 0
  a2:	04 c0       	rjmp	.+8      	;  0xac
  a4:	21 97       	sbiw	r28, 0x01	; 1
  a6:	fe 01       	movw	r30, r28
  a8:	0e 94 a7 03 	call	0x74e	;  0x74e
  ac:	c4 33       	cpi	r28, 0x34	; 52
  ae:	d1 07       	cpc	r29, r17
  b0:	c9 f7       	brne	.-14     	;  0xa4
  b2:	0e 94 40 02 	call	0x480	;  0x480
  b6:	0c 94 ad 03 	jmp	0x75a	;  0x75a
  ba:	0c 94 00 00 	jmp	0	;  0x0
  be:	3f b7       	in	r19, 0x3f	; 63
  c0:	f8 94       	cli
  c2:	80 91 3f 01 	lds	r24, 0x013F	;  0x80013f
  c6:	90 91 40 01 	lds	r25, 0x0140	;  0x800140
  ca:	a0 91 41 01 	lds	r26, 0x0141	;  0x800141
  ce:	b0 91 42 01 	lds	r27, 0x0142	;  0x800142
  d2:	26 b5       	in	r18, 0x26	; 38
  d4:	a8 9b       	sbis	0x15, 0	; 21
  d6:	05 c0       	rjmp	.+10     	;  0xe2
  d8:	2f 3f       	cpi	r18, 0xFF	; 255
  da:	19 f0       	breq	.+6      	;  0xe2
  dc:	01 96       	adiw	r24, 0x01	; 1
  de:	a1 1d       	adc	r26, r1
  e0:	b1 1d       	adc	r27, r1
  e2:	3f bf       	out	0x3f, r19	; 63
  e4:	ba 2f       	mov	r27, r26
  e6:	a9 2f       	mov	r26, r25
  e8:	98 2f       	mov	r25, r24
  ea:	88 27       	eor	r24, r24
  ec:	bc 01       	movw	r22, r24
  ee:	cd 01       	movw	r24, r26
  f0:	62 0f       	add	r22, r18
  f2:	71 1d       	adc	r23, r1
  f4:	81 1d       	adc	r24, r1
  f6:	91 1d       	adc	r25, r1
  f8:	42 e0       	ldi	r20, 0x02	; 2
  fa:	66 0f       	add	r22, r22
  fc:	77 1f       	adc	r23, r23
  fe:	88 1f       	adc	r24, r24
 100:	99 1f       	adc	r25, r25
 102:	4a 95       	dec	r20
 104:	d1 f7       	brne	.-12     	;  0xfa
 106:	08 95       	ret
 108:	af 92       	push	r10
 10a:	bf 92       	push	r11
 10c:	cf 92       	push	r12
 10e:	df 92       	push	r13
 110:	ef 92       	push	r14
 112:	ff 92       	push	r15
 114:	0f 93       	push	r16
 116:	1f 93       	push	r17
 118:	cf 93       	push	r28
 11a:	df 93       	push	r29
 11c:	6c 01       	movw	r12, r24
 11e:	7b 01       	movw	r14, r22
 120:	8b 01       	movw	r16, r22
 122:	04 0f       	add	r16, r20
 124:	15 1f       	adc	r17, r21
 126:	eb 01       	movw	r28, r22
 128:	5e 01       	movw	r10, r28
 12a:	ae 18       	sub	r10, r14
 12c:	bf 08       	sbc	r11, r15
 12e:	c0 17       	cp	r28, r16
 130:	d1 07       	cpc	r29, r17
 132:	59 f0       	breq	.+22     	;  0x14a
 134:	69 91       	ld	r22, Y+
 136:	d6 01       	movw	r26, r12
 138:	ed 91       	ld	r30, X+
 13a:	fc 91       	ld	r31, X
 13c:	01 90       	ld	r0, Z+
 13e:	f0 81       	ld	r31, Z
 140:	e0 2d       	mov	r30, r0
 142:	c6 01       	movw	r24, r12
 144:	09 95       	icall
 146:	89 2b       	or	r24, r25
 148:	79 f7       	brne	.-34     	;  0x128
 14a:	c5 01       	movw	r24, r10
 14c:	df 91       	pop	r29
 14e:	cf 91       	pop	r28
 150:	1f 91       	pop	r17
 152:	0f 91       	pop	r16
 154:	ff 90       	pop	r15
 156:	ef 90       	pop	r14
 158:	df 90       	pop	r13
 15a:	cf 90       	pop	r12
 15c:	bf 90       	pop	r11
 15e:	af 90       	pop	r10
 160:	08 95       	ret
 162:	fc 01       	movw	r30, r24
 164:	53 8d       	ldd	r21, Z+27	; 0x1b
 166:	44 8d       	ldd	r20, Z+28	; 0x1c
 168:	25 2f       	mov	r18, r21
 16a:	30 e0       	ldi	r19, 0x00	; 0
 16c:	84 2f       	mov	r24, r20
 16e:	90 e0       	ldi	r25, 0x00	; 0
 170:	82 1b       	sub	r24, r18
 172:	93 0b       	sbc	r25, r19
 174:	54 17       	cp	r21, r20
 176:	10 f0       	brcs	.+4      	;  0x17c
 178:	cf 96       	adiw	r24, 0x3f	; 63
 17a:	08 95       	ret
 17c:	01 97       	sbiw	r24, 0x01	; 1
 17e:	08 95       	ret
 180:	fc 01       	movw	r30, r24
 182:	91 8d       	ldd	r25, Z+25	; 0x19
 184:	82 8d       	ldd	r24, Z+26	; 0x1a
 186:	98 17       	cp	r25, r24
 188:	61 f0       	breq	.+24     	;  0x1a2
 18a:	a2 8d       	ldd	r26, Z+26	; 0x1a
 18c:	ae 0f       	add	r26, r30
 18e:	bf 2f       	mov	r27, r31
 190:	b1 1d       	adc	r27, r1
 192:	5d 96       	adiw	r26, 0x1d	; 29
 194:	8c 91       	ld	r24, X
 196:	92 8d       	ldd	r25, Z+26	; 0x1a
 198:	9f 5f       	subi	r25, 0xFF	; 255
 19a:	9f 73       	andi	r25, 0x3F	; 63
 19c:	92 8f       	std	Z+26, r25	; 0x1a
 19e:	90 e0       	ldi	r25, 0x00	; 0
 1a0:	08 95       	ret
 1a2:	8f ef       	ldi	r24, 0xFF	; 255
 1a4:	9f ef       	ldi	r25, 0xFF	; 255
 1a6:	08 95       	ret
 1a8:	fc 01       	movw	r30, r24
 1aa:	91 8d       	ldd	r25, Z+25	; 0x19
 1ac:	82 8d       	ldd	r24, Z+26	; 0x1a
 1ae:	98 17       	cp	r25, r24
 1b0:	31 f0       	breq	.+12     	;  0x1be
 1b2:	82 8d       	ldd	r24, Z+26	; 0x1a
 1b4:	e8 0f       	add	r30, r24
 1b6:	f1 1d       	adc	r31, r1
 1b8:	85 8d       	ldd	r24, Z+29	; 0x1d
 1ba:	90 e0       	ldi	r25, 0x00	; 0
 1bc:	08 95       	ret
 1be:	8f ef       	ldi	r24, 0xFF	; 255
 1c0:	9f ef       	ldi	r25, 0xFF	; 255
 1c2:	08 95       	ret
 1c4:	fc 01       	movw	r30, r24
 1c6:	91 8d       	ldd	r25, Z+25	; 0x19
 1c8:	22 8d       	ldd	r18, Z+26	; 0x1a
 1ca:	89 2f       	mov	r24, r25
 1cc:	90 e0       	ldi	r25, 0x00	; 0
 1ce:	80 5c       	subi	r24, 0xC0	; 192
 1d0:	9f 4f       	sbci	r25, 0xFF	; 255
 1d2:	82 1b       	sub	r24, r18
 1d4:	91 09       	sbc	r25, r1
 1d6:	8f 73       	andi	r24, 0x3F	; 63
 1d8:	99 27       	eor	r25, r25
 1da:	08 95       	ret
 1dc:	83 e4       	ldi	r24, 0x43	; 67
 1de:	91 e0       	ldi	r25, 0x01	; 1
 1e0:	0e 94 e2 00 	call	0x1c4	;  0x1c4
 1e4:	21 e0       	ldi	r18, 0x01	; 1
 1e6:	89 2b       	or	r24, r25
 1e8:	09 f4       	brne	.+2      	;  0x1ec
 1ea:	20 e0       	ldi	r18, 0x00	; 0
 1ec:	82 2f       	mov	r24, r18
 1ee:	08 95       	ret
 1f0:	80 e0       	ldi	r24, 0x00	; 0
 1f2:	90 e0       	ldi	r25, 0x00	; 0
 1f4:	89 2b       	or	r24, r25
 1f6:	29 f0       	breq	.+10     	;  0x202
 1f8:	0e 94 ee 00 	call	0x1dc	;  0x1dc
 1fc:	81 11       	cpse	r24, r1
 1fe:	0c 94 00 00 	jmp	0	;  0x0
 202:	08 95       	ret
 204:	fc 01       	movw	r30, r24
 206:	a4 8d       	ldd	r26, Z+28	; 0x1c
 208:	a8 0f       	add	r26, r24
 20a:	b9 2f       	mov	r27, r25
 20c:	b1 1d       	adc	r27, r1
 20e:	a3 5a       	subi	r26, 0xA3	; 163
 210:	bf 4f       	sbci	r27, 0xFF	; 255
 212:	2c 91       	ld	r18, X
 214:	84 8d       	ldd	r24, Z+28	; 0x1c
 216:	90 e0       	ldi	r25, 0x00	; 0
 218:	01 96       	adiw	r24, 0x01	; 1
 21a:	8f 73       	andi	r24, 0x3F	; 63
 21c:	99 27       	eor	r25, r25
 21e:	84 8f       	std	Z+28, r24	; 0x1c
 220:	a6 89       	ldd	r26, Z+22	; 0x16
 222:	b7 89       	ldd	r27, Z+23	; 0x17
 224:	2c 93       	st	X, r18
 226:	a0 89       	ldd	r26, Z+16	; 0x10
 228:	b1 89       	ldd	r27, Z+17	; 0x11
 22a:	8c 91       	ld	r24, X
 22c:	83 70       	andi	r24, 0x03	; 3
 22e:	80 64       	ori	r24, 0x40	; 64
 230:	8c 93       	st	X, r24
 232:	93 8d       	ldd	r25, Z+27	; 0x1b
 234:	84 8d       	ldd	r24, Z+28	; 0x1c
 236:	98 13       	cpse	r25, r24
 238:	06 c0       	rjmp	.+12     	;  0x246
 23a:	02 88       	ldd	r0, Z+18	; 0x12
 23c:	f3 89       	ldd	r31, Z+19	; 0x13
 23e:	e0 2d       	mov	r30, r0
 240:	80 81       	ld	r24, Z
 242:	8f 7d       	andi	r24, 0xDF	; 223
 244:	80 83       	st	Z, r24
 246:	08 95       	ret
 248:	ef 92       	push	r14
 24a:	ff 92       	push	r15
 24c:	0f 93       	push	r16
 24e:	1f 93       	push	r17
 250:	cf 93       	push	r28
 252:	df 93       	push	r29
 254:	ec 01       	movw	r28, r24
 256:	81 e0       	ldi	r24, 0x01	; 1
 258:	88 8f       	std	Y+24, r24	; 0x18
 25a:	9b 8d       	ldd	r25, Y+27	; 0x1b
 25c:	8c 8d       	ldd	r24, Y+28	; 0x1c
 25e:	98 13       	cpse	r25, r24
 260:	1a c0       	rjmp	.+52     	;  0x296
 262:	e8 89       	ldd	r30, Y+16	; 0x10
 264:	f9 89       	ldd	r31, Y+17	; 0x11
 266:	80 81       	ld	r24, Z
 268:	85 ff       	sbrs	r24, 5
 26a:	15 c0       	rjmp	.+42     	;  0x296
 26c:	9f b7       	in	r25, 0x3f	; 63
 26e:	f8 94       	cli
 270:	ee 89       	ldd	r30, Y+22	; 0x16
 272:	ff 89       	ldd	r31, Y+23	; 0x17
 274:	60 83       	st	Z, r22
 276:	e8 89       	ldd	r30, Y+16	; 0x10
 278:	f9 89       	ldd	r31, Y+17	; 0x11
 27a:	80 81       	ld	r24, Z
 27c:	83 70       	andi	r24, 0x03	; 3
 27e:	80 64       	ori	r24, 0x40	; 64
 280:	80 83       	st	Z, r24
 282:	9f bf       	out	0x3f, r25	; 63
 284:	81 e0       	ldi	r24, 0x01	; 1
 286:	90 e0       	ldi	r25, 0x00	; 0
 288:	df 91       	pop	r29
 28a:	cf 91       	pop	r28
 28c:	1f 91       	pop	r17
 28e:	0f 91       	pop	r16
 290:	ff 90       	pop	r15
 292:	ef 90       	pop	r14
 294:	08 95       	ret
 296:	f6 2e       	mov	r15, r22
 298:	0b 8d       	ldd	r16, Y+27	; 0x1b
 29a:	10 e0       	ldi	r17, 0x00	; 0
 29c:	0f 5f       	subi	r16, 0xFF	; 255
 29e:	1f 4f       	sbci	r17, 0xFF	; 255
 2a0:	0f 73       	andi	r16, 0x3F	; 63
 2a2:	11 27       	eor	r17, r17
 2a4:	e0 2e       	mov	r14, r16
 2a6:	8c 8d       	ldd	r24, Y+28	; 0x1c
 2a8:	8e 11       	cpse	r24, r14
 2aa:	0c c0       	rjmp	.+24     	;  0x2c4
 2ac:	0f b6       	in	r0, 0x3f	; 63
 2ae:	07 fc       	sbrc	r0, 7
 2b0:	fa cf       	rjmp	.-12     	;  0x2a6
 2b2:	e8 89       	ldd	r30, Y+16	; 0x10
 2b4:	f9 89       	ldd	r31, Y+17	; 0x11
 2b6:	80 81       	ld	r24, Z
 2b8:	85 ff       	sbrs	r24, 5
 2ba:	f5 cf       	rjmp	.-22     	;  0x2a6
 2bc:	ce 01       	movw	r24, r28
 2be:	0e 94 02 01 	call	0x204	;  0x204
 2c2:	f1 cf       	rjmp	.-30     	;  0x2a6
 2c4:	eb 8d       	ldd	r30, Y+27	; 0x1b
 2c6:	ec 0f       	add	r30, r28
 2c8:	fd 2f       	mov	r31, r29
 2ca:	f1 1d       	adc	r31, r1
 2cc:	e3 5a       	subi	r30, 0xA3	; 163
 2ce:	ff 4f       	sbci	r31, 0xFF	; 255
 2d0:	f0 82       	st	Z, r15
 2d2:	9f b7       	in	r25, 0x3f	; 63
 2d4:	f8 94       	cli
 2d6:	0b 8f       	std	Y+27, r16	; 0x1b
 2d8:	ea 89       	ldd	r30, Y+18	; 0x12
 2da:	fb 89       	ldd	r31, Y+19	; 0x13
 2dc:	80 81       	ld	r24, Z
 2de:	80 62       	ori	r24, 0x20	; 32
 2e0:	cf cf       	rjmp	.-98     	;  0x280
 2e2:	cf 93       	push	r28
 2e4:	df 93       	push	r29
 2e6:	ec 01       	movw	r28, r24
 2e8:	88 8d       	ldd	r24, Y+24	; 0x18
 2ea:	88 23       	and	r24, r24
 2ec:	b9 f0       	breq	.+46     	;  0x31c
 2ee:	aa 89       	ldd	r26, Y+18	; 0x12
 2f0:	bb 89       	ldd	r27, Y+19	; 0x13
 2f2:	e8 89       	ldd	r30, Y+16	; 0x10
 2f4:	f9 89       	ldd	r31, Y+17	; 0x11
 2f6:	8c 91       	ld	r24, X
 2f8:	85 fd       	sbrc	r24, 5
 2fa:	03 c0       	rjmp	.+6      	;  0x302
 2fc:	80 81       	ld	r24, Z
 2fe:	86 fd       	sbrc	r24, 6
 300:	0d c0       	rjmp	.+26     	;  0x31c
 302:	0f b6       	in	r0, 0x3f	; 63
 304:	07 fc       	sbrc	r0, 7
 306:	f7 cf       	rjmp	.-18     	;  0x2f6
 308:	8c 91       	ld	r24, X
 30a:	85 ff       	sbrs	r24, 5
 30c:	f2 cf       	rjmp	.-28     	;  0x2f2
 30e:	80 81       	ld	r24, Z
 310:	85 ff       	sbrs	r24, 5
 312:	ed cf       	rjmp	.-38     	;  0x2ee
 314:	ce 01       	movw	r24, r28
 316:	0e 94 02 01 	call	0x204	;  0x204
 31a:	e9 cf       	rjmp	.-46     	;  0x2ee
 31c:	df 91       	pop	r29
 31e:	cf 91       	pop	r28
 320:	08 95       	ret
 322:	fc 01       	movw	r30, r24
 324:	01 90       	ld	r0, Z+
 326:	00 20       	and	r0, r0
 328:	e9 f7       	brne	.-6      	;  0x324
 32a:	31 97       	sbiw	r30, 0x01	; 1
 32c:	af 01       	movw	r20, r30
 32e:	48 1b       	sub	r20, r24
 330:	59 0b       	sbc	r21, r25
 332:	bc 01       	movw	r22, r24
 334:	83 e4       	ldi	r24, 0x43	; 67
 336:	91 e0       	ldi	r25, 0x01	; 1
 338:	0c 94 84 00 	jmp	0x108	;  0x108
 33c:	1f 92       	push	r1
 33e:	0f 92       	push	r0
 340:	0f b6       	in	r0, 0x3f	; 63
 342:	0f 92       	push	r0
 344:	11 24       	eor	r1, r1
 346:	2f 93       	push	r18
 348:	3f 93       	push	r19
 34a:	8f 93       	push	r24
 34c:	9f 93       	push	r25
 34e:	af 93       	push	r26
 350:	bf 93       	push	r27
 352:	80 91 3b 01 	lds	r24, 0x013B	;  0x80013b
 356:	90 91 3c 01 	lds	r25, 0x013C	;  0x80013c
 35a:	a0 91 3d 01 	lds	r26, 0x013D	;  0x80013d
 35e:	b0 91 3e 01 	lds	r27, 0x013E	;  0x80013e
 362:	30 91 3a 01 	lds	r19, 0x013A	;  0x80013a
 366:	23 e0       	ldi	r18, 0x03	; 3
 368:	23 0f       	add	r18, r19
 36a:	2d 37       	cpi	r18, 0x7D	; 125
 36c:	58 f5       	brcc	.+86     	;  0x3c4
 36e:	01 96       	adiw	r24, 0x01	; 1
 370:	a1 1d       	adc	r26, r1
 372:	b1 1d       	adc	r27, r1
 374:	20 93 3a 01 	sts	0x013A, r18	;  0x80013a
 378:	80 93 3b 01 	sts	0x013B, r24	;  0x80013b
 37c:	90 93 3c 01 	sts	0x013C, r25	;  0x80013c
 380:	a0 93 3d 01 	sts	0x013D, r26	;  0x80013d
 384:	b0 93 3e 01 	sts	0x013E, r27	;  0x80013e
 388:	80 91 3f 01 	lds	r24, 0x013F	;  0x80013f
 38c:	90 91 40 01 	lds	r25, 0x0140	;  0x800140
 390:	a0 91 41 01 	lds	r26, 0x0141	;  0x800141
 394:	b0 91 42 01 	lds	r27, 0x0142	;  0x800142
 398:	01 96       	adiw	r24, 0x01	; 1
 39a:	a1 1d       	adc	r26, r1
 39c:	b1 1d       	adc	r27, r1
 39e:	80 93 3f 01 	sts	0x013F, r24	;  0x80013f
 3a2:	90 93 40 01 	sts	0x0140, r25	;  0x800140
 3a6:	a0 93 41 01 	sts	0x0141, r26	;  0x800141
 3aa:	b0 93 42 01 	sts	0x0142, r27	;  0x800142
 3ae:	bf 91       	pop	r27
 3b0:	af 91       	pop	r26
 3b2:	9f 91       	pop	r25
 3b4:	8f 91       	pop	r24
 3b6:	3f 91       	pop	r19
 3b8:	2f 91       	pop	r18
 3ba:	0f 90       	pop	r0
 3bc:	0f be       	out	0x3f, r0	; 63
 3be:	0f 90       	pop	r0
 3c0:	1f 90       	pop	r1
 3c2:	18 95       	reti
 3c4:	26 e8       	ldi	r18, 0x86	; 134
 3c6:	23 0f       	add	r18, r19
 3c8:	02 96       	adiw	r24, 0x02	; 2
 3ca:	a1 1d       	adc	r26, r1
 3cc:	b1 1d       	adc	r27, r1
 3ce:	d2 cf       	rjmp	.-92     	;  0x374
 3d0:	1f 92       	push	r1
 3d2:	0f 92       	push	r0
 3d4:	0f b6       	in	r0, 0x3f	; 63
 3d6:	0f 92       	push	r0
 3d8:	11 24       	eor	r1, r1
 3da:	2f 93       	push	r18
 3dc:	3f 93       	push	r19
 3de:	4f 93       	push	r20
 3e0:	5f 93       	push	r21
 3e2:	6f 93       	push	r22
 3e4:	7f 93       	push	r23
 3e6:	8f 93       	push	r24
 3e8:	9f 93       	push	r25
 3ea:	af 93       	push	r26
 3ec:	bf 93       	push	r27
 3ee:	ef 93       	push	r30
 3f0:	ff 93       	push	r31
 3f2:	83 e4       	ldi	r24, 0x43	; 67
 3f4:	91 e0       	ldi	r25, 0x01	; 1
 3f6:	0e 94 02 01 	call	0x204	;  0x204
 3fa:	ff 91       	pop	r31
 3fc:	ef 91       	pop	r30
 3fe:	bf 91       	pop	r27
 400:	af 91       	pop	r26
 402:	9f 91       	pop	r25
 404:	8f 91       	pop	r24
 406:	7f 91       	pop	r23
 408:	6f 91       	pop	r22
 40a:	5f 91       	pop	r21
 40c:	4f 91       	pop	r20
 40e:	3f 91       	pop	r19
 410:	2f 91       	pop	r18
 412:	0f 90       	pop	r0
 414:	0f be       	out	0x3f, r0	; 63
 416:	0f 90       	pop	r0
 418:	1f 90       	pop	r1
 41a:	18 95       	reti
 41c:	1f 92       	push	r1
 41e:	0f 92       	push	r0
 420:	0f b6       	in	r0, 0x3f	; 63
 422:	0f 92       	push	r0
 424:	11 24       	eor	r1, r1
 426:	2f 93       	push	r18
 428:	8f 93       	push	r24
 42a:	9f 93       	push	r25
 42c:	ef 93       	push	r30
 42e:	ff 93       	push	r31
 430:	e0 91 53 01 	lds	r30, 0x0153	;  0x800153
 434:	f0 91 54 01 	lds	r31, 0x0154	;  0x800154
 438:	80 81       	ld	r24, Z
 43a:	e0 91 59 01 	lds	r30, 0x0159	;  0x800159
 43e:	f0 91 5a 01 	lds	r31, 0x015A	;  0x80015a
 442:	82 fd       	sbrc	r24, 2
 444:	1b c0       	rjmp	.+54     	;  0x47c
 446:	90 81       	ld	r25, Z
 448:	80 91 5c 01 	lds	r24, 0x015C	;  0x80015c
 44c:	8f 5f       	subi	r24, 0xFF	; 255
 44e:	8f 73       	andi	r24, 0x3F	; 63
 450:	20 91 5d 01 	lds	r18, 0x015D	;  0x80015d
 454:	82 17       	cp	r24, r18
 456:	41 f0       	breq	.+16     	;  0x468
 458:	e0 91 5c 01 	lds	r30, 0x015C	;  0x80015c
 45c:	f0 e0       	ldi	r31, 0x00	; 0
 45e:	ed 5b       	subi	r30, 0xBD	; 189
 460:	fe 4f       	sbci	r31, 0xFE	; 254
 462:	95 8f       	std	Z+29, r25	; 0x1d
 464:	80 93 5c 01 	sts	0x015C, r24	;  0x80015c
 468:	ff 91       	pop	r31
 46a:	ef 91       	pop	r30
 46c:	9f 91       	pop	r25
 46e:	8f 91       	pop	r24
 470:	2f 91       	pop	r18
 472:	0f 90       	pop	r0
 474:	0f be       	out	0x3f, r0	; 63
 476:	0f 90       	pop	r0
 478:	1f 90       	pop	r1
 47a:	18 95       	reti
 47c:	80 81       	ld	r24, Z
 47e:	f4 cf       	rjmp	.-24     	;  0x468
 480:	cf 93       	push	r28
 482:	df 93       	push	r29
 484:	cd b7       	in	r28, 0x3d	; 61
 486:	de b7       	in	r29, 0x3e	; 62
 488:	a1 97       	sbiw	r28, 0x21	; 33
 48a:	0f b6       	in	r0, 0x3f	; 63
 48c:	f8 94       	cli
 48e:	de bf       	out	0x3e, r29	; 62
 490:	0f be       	out	0x3f, r0	; 63
 492:	cd bf       	out	0x3d, r28	; 61
 494:	78 94       	sei
 496:	84 b5       	in	r24, 0x24	; 36
 498:	82 60       	ori	r24, 0x02	; 2
 49a:	84 bd       	out	0x24, r24	; 36
 49c:	84 b5       	in	r24, 0x24	; 36
 49e:	81 60       	ori	r24, 0x01	; 1
 4a0:	84 bd       	out	0x24, r24	; 36
 4a2:	85 b5       	in	r24, 0x25	; 37
 4a4:	82 60       	ori	r24, 0x02	; 2
 4a6:	85 bd       	out	0x25, r24	; 37
 4a8:	85 b5       	in	r24, 0x25	; 37
 4aa:	81 60       	ori	r24, 0x01	; 1
 4ac:	85 bd       	out	0x25, r24	; 37
 4ae:	80 91 6e 00 	lds	r24, 0x006E	;  0x80006e
 4b2:	81 60       	ori	r24, 0x01	; 1
 4b4:	80 93 6e 00 	sts	0x006E, r24	;  0x80006e
 4b8:	10 92 81 00 	sts	0x0081, r1	;  0x800081
 4bc:	80 91 81 00 	lds	r24, 0x0081	;  0x800081
 4c0:	82 60       	ori	r24, 0x02	; 2
 4c2:	80 93 81 00 	sts	0x0081, r24	;  0x800081
 4c6:	80 91 81 00 	lds	r24, 0x0081	;  0x800081
 4ca:	81 60       	ori	r24, 0x01	; 1
 4cc:	80 93 81 00 	sts	0x0081, r24	;  0x800081
 4d0:	80 91 80 00 	lds	r24, 0x0080	;  0x800080
 4d4:	81 60       	ori	r24, 0x01	; 1
 4d6:	80 93 80 00 	sts	0x0080, r24	;  0x800080
 4da:	80 91 b1 00 	lds	r24, 0x00B1	;  0x8000b1
 4de:	84 60       	ori	r24, 0x04	; 4
 4e0:	80 93 b1 00 	sts	0x00B1, r24	;  0x8000b1
 4e4:	80 91 b0 00 	lds	r24, 0x00B0	;  0x8000b0
 4e8:	81 60       	ori	r24, 0x01	; 1
 4ea:	80 93 b0 00 	sts	0x00B0, r24	;  0x8000b0
 4ee:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 4f2:	84 60       	ori	r24, 0x04	; 4
 4f4:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 4f8:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 4fc:	82 60       	ori	r24, 0x02	; 2
 4fe:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 502:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 506:	81 60       	ori	r24, 0x01	; 1
 508:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 50c:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 510:	80 68       	ori	r24, 0x80	; 128
 512:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 516:	10 92 c1 00 	sts	0x00C1, r1	;  0x8000c1
 51a:	e0 91 53 01 	lds	r30, 0x0153	;  0x800153
 51e:	f0 91 54 01 	lds	r31, 0x0154	;  0x800154
 522:	82 e0       	ldi	r24, 0x02	; 2
 524:	80 83       	st	Z, r24
 526:	e0 91 4f 01 	lds	r30, 0x014F	;  0x80014f
 52a:	f0 91 50 01 	lds	r31, 0x0150	;  0x800150
 52e:	10 82       	st	Z, r1
 530:	e0 91 51 01 	lds	r30, 0x0151	;  0x800151
 534:	f0 91 52 01 	lds	r31, 0x0152	;  0x800152
 538:	8f ec       	ldi	r24, 0xCF	; 207
 53a:	80 83       	st	Z, r24
 53c:	10 92 5b 01 	sts	0x015B, r1	;  0x80015b
 540:	e0 91 57 01 	lds	r30, 0x0157	;  0x800157
 544:	f0 91 58 01 	lds	r31, 0x0158	;  0x800158
 548:	86 e0       	ldi	r24, 0x06	; 6
 54a:	80 83       	st	Z, r24
 54c:	e0 91 55 01 	lds	r30, 0x0155	;  0x800155
 550:	f0 91 56 01 	lds	r31, 0x0156	;  0x800156
 554:	80 81       	ld	r24, Z
 556:	80 61       	ori	r24, 0x10	; 16
 558:	80 83       	st	Z, r24
 55a:	e0 91 55 01 	lds	r30, 0x0155	;  0x800155
 55e:	f0 91 56 01 	lds	r31, 0x0156	;  0x800156
 562:	80 81       	ld	r24, Z
 564:	88 60       	ori	r24, 0x08	; 8
 566:	80 83       	st	Z, r24
 568:	e0 91 55 01 	lds	r30, 0x0155	;  0x800155
 56c:	f0 91 56 01 	lds	r31, 0x0156	;  0x800156
 570:	80 81       	ld	r24, Z
 572:	80 68       	ori	r24, 0x80	; 128
 574:	80 83       	st	Z, r24
 576:	e0 91 55 01 	lds	r30, 0x0155	;  0x800155
 57a:	f0 91 56 01 	lds	r31, 0x0156	;  0x800156
 57e:	80 81       	ld	r24, Z
 580:	8f 7d       	andi	r24, 0xDF	; 223
 582:	80 83       	st	Z, r24
 584:	84 e1       	ldi	r24, 0x14	; 20
 586:	91 e0       	ldi	r25, 0x01	; 1
 588:	0e 94 91 01 	call	0x322	;  0x322
 58c:	8c e2       	ldi	r24, 0x2C	; 44
 58e:	91 e0       	ldi	r25, 0x01	; 1
 590:	0e 94 91 01 	call	0x322	;  0x322
 594:	9a e0       	ldi	r25, 0x0A	; 10
 596:	89 2e       	mov	r8, r25
 598:	91 2c       	mov	r9, r1
 59a:	a1 2c       	mov	r10, r1
 59c:	b1 2c       	mov	r11, r1
 59e:	00 e0       	ldi	r16, 0x00	; 0
 5a0:	10 e0       	ldi	r17, 0x00	; 0
 5a2:	8f e2       	ldi	r24, 0x2F	; 47
 5a4:	91 e0       	ldi	r25, 0x01	; 1
 5a6:	0e 94 91 01 	call	0x322	;  0x322
 5aa:	c0 90 00 01 	lds	r12, 0x0100	;  0x800100
 5ae:	d0 90 01 01 	lds	r13, 0x0101	;  0x800101
 5b2:	0d 2c       	mov	r0, r13
 5b4:	00 0c       	add	r0, r0
 5b6:	ee 08       	sbc	r14, r14
 5b8:	ff 08       	sbc	r15, r15
 5ba:	f7 fe       	sbrs	r15, 7
 5bc:	63 c0       	rjmp	.+198    	;  0x684
 5be:	6d e2       	ldi	r22, 0x2D	; 45
 5c0:	83 e4       	ldi	r24, 0x43	; 67
 5c2:	91 e0       	ldi	r25, 0x01	; 1
 5c4:	0e 94 24 01 	call	0x248	;  0x248
 5c8:	22 27       	eor	r18, r18
 5ca:	33 27       	eor	r19, r19
 5cc:	a9 01       	movw	r20, r18
 5ce:	2c 19       	sub	r18, r12
 5d0:	3d 09       	sbc	r19, r13
 5d2:	4e 09       	sbc	r20, r14
 5d4:	5f 09       	sbc	r21, r15
 5d6:	19 a2       	std	Y+33, r1	; 0x21
 5d8:	ce 01       	movw	r24, r28
 5da:	81 96       	adiw	r24, 0x21	; 33
 5dc:	7c 01       	movw	r14, r24
 5de:	ca 01       	movw	r24, r20
 5e0:	b9 01       	movw	r22, r18
 5e2:	a5 01       	movw	r20, r10
 5e4:	94 01       	movw	r18, r8
 5e6:	0e 94 85 03 	call	0x70a	;  0x70a
 5ea:	60 5d       	subi	r22, 0xD0	; 208
 5ec:	f7 01       	movw	r30, r14
 5ee:	62 93       	st	-Z, r22
 5f0:	7f 01       	movw	r14, r30
 5f2:	21 15       	cp	r18, r1
 5f4:	31 05       	cpc	r19, r1
 5f6:	41 05       	cpc	r20, r1
 5f8:	51 05       	cpc	r21, r1
 5fa:	89 f7       	brne	.-30     	;  0x5de
 5fc:	e1 14       	cp	r14, r1
 5fe:	f1 04       	cpc	r15, r1
 600:	19 f0       	breq	.+6      	;  0x608
 602:	c7 01       	movw	r24, r14
 604:	0e 94 91 01 	call	0x322	;  0x322
 608:	8c e2       	ldi	r24, 0x2C	; 44
 60a:	91 e0       	ldi	r25, 0x01	; 1
 60c:	0e 94 91 01 	call	0x322	;  0x322
 610:	80 91 00 01 	lds	r24, 0x0100	;  0x800100
 614:	90 91 01 01 	lds	r25, 0x0101	;  0x800101
 618:	01 96       	adiw	r24, 0x01	; 1
 61a:	90 93 01 01 	sts	0x0101, r25	;  0x800101
 61e:	80 93 00 01 	sts	0x0100, r24	;  0x800100
 622:	0e 94 5f 00 	call	0xbe	;  0xbe
 626:	2b 01       	movw	r4, r22
 628:	3c 01       	movw	r6, r24
 62a:	88 ee       	ldi	r24, 0xE8	; 232
 62c:	c8 2e       	mov	r12, r24
 62e:	83 e0       	ldi	r24, 0x03	; 3
 630:	d8 2e       	mov	r13, r24
 632:	e1 2c       	mov	r14, r1
 634:	f1 2c       	mov	r15, r1
 636:	0e 94 5f 00 	call	0xbe	;  0xbe
 63a:	64 19       	sub	r22, r4
 63c:	75 09       	sbc	r23, r5
 63e:	86 09       	sbc	r24, r6
 640:	97 09       	sbc	r25, r7
 642:	68 3e       	cpi	r22, 0xE8	; 232
 644:	73 40       	sbci	r23, 0x03	; 3
 646:	81 05       	cpc	r24, r1
 648:	91 05       	cpc	r25, r1
 64a:	a8 f3       	brcs	.-22     	;  0x636
 64c:	f1 e0       	ldi	r31, 0x01	; 1
 64e:	cf 1a       	sub	r12, r31
 650:	d1 08       	sbc	r13, r1
 652:	e1 08       	sbc	r14, r1
 654:	f1 08       	sbc	r15, r1
 656:	28 ee       	ldi	r18, 0xE8	; 232
 658:	42 0e       	add	r4, r18
 65a:	23 e0       	ldi	r18, 0x03	; 3
 65c:	52 1e       	adc	r5, r18
 65e:	61 1c       	adc	r6, r1
 660:	71 1c       	adc	r7, r1
 662:	c1 14       	cp	r12, r1
 664:	d1 04       	cpc	r13, r1
 666:	e1 04       	cpc	r14, r1
 668:	f1 04       	cpc	r15, r1
 66a:	29 f7       	brne	.-54     	;  0x636
 66c:	01 15       	cp	r16, r1
 66e:	11 05       	cpc	r17, r1
 670:	09 f4       	brne	.+2      	;  0x674
 672:	97 cf       	rjmp	.-210    	;  0x5a2
 674:	0e 94 ee 00 	call	0x1dc	;  0x1dc
 678:	88 23       	and	r24, r24
 67a:	09 f4       	brne	.+2      	;  0x67e
 67c:	92 cf       	rjmp	.-220    	;  0x5a2
 67e:	0e 94 00 00 	call	0	;  0x0
 682:	8f cf       	rjmp	.-226    	;  0x5a2
 684:	a7 01       	movw	r20, r14
 686:	96 01       	movw	r18, r12
 688:	19 a2       	std	Y+33, r1	; 0x21
 68a:	ce 01       	movw	r24, r28
 68c:	81 96       	adiw	r24, 0x21	; 33
 68e:	7c 01       	movw	r14, r24
 690:	ca 01       	movw	r24, r20
 692:	b9 01       	movw	r22, r18
 694:	a5 01       	movw	r20, r10
 696:	94 01       	movw	r18, r8
 698:	0e 94 85 03 	call	0x70a	;  0x70a
 69c:	60 5d       	subi	r22, 0xD0	; 208
 69e:	f7 01       	movw	r30, r14
 6a0:	62 93       	st	-Z, r22
 6a2:	7f 01       	movw	r14, r30
 6a4:	21 15       	cp	r18, r1
 6a6:	31 05       	cpc	r19, r1
 6a8:	41 05       	cpc	r20, r1
 6aa:	51 05       	cpc	r21, r1
 6ac:	89 f7       	brne	.-30     	;  0x690
 6ae:	a6 cf       	rjmp	.-180    	;  0x5fc
 6b0:	e3 e4       	ldi	r30, 0x43	; 67
 6b2:	f1 e0       	ldi	r31, 0x01	; 1
 6b4:	13 82       	std	Z+3, r1	; 0x03
 6b6:	12 82       	std	Z+2, r1	; 0x02
 6b8:	88 ee       	ldi	r24, 0xE8	; 232
 6ba:	93 e0       	ldi	r25, 0x03	; 3
 6bc:	a0 e0       	ldi	r26, 0x00	; 0
 6be:	b0 e0       	ldi	r27, 0x00	; 0
 6c0:	84 83       	std	Z+4, r24	; 0x04
 6c2:	95 83       	std	Z+5, r25	; 0x05
 6c4:	a6 83       	std	Z+6, r26	; 0x06
 6c6:	b7 83       	std	Z+7, r27	; 0x07
 6c8:	86 e0       	ldi	r24, 0x06	; 6
 6ca:	91 e0       	ldi	r25, 0x01	; 1
 6cc:	91 83       	std	Z+1, r25	; 0x01
 6ce:	80 83       	st	Z, r24
 6d0:	85 ec       	ldi	r24, 0xC5	; 197
 6d2:	90 e0       	ldi	r25, 0x00	; 0
 6d4:	95 87       	std	Z+13, r25	; 0x0d
 6d6:	84 87       	std	Z+12, r24	; 0x0c
 6d8:	84 ec       	ldi	r24, 0xC4	; 196
 6da:	90 e0       	ldi	r25, 0x00	; 0
 6dc:	97 87       	std	Z+15, r25	; 0x0f
 6de:	86 87       	std	Z+14, r24	; 0x0e
 6e0:	80 ec       	ldi	r24, 0xC0	; 192
 6e2:	90 e0       	ldi	r25, 0x00	; 0
 6e4:	91 8b       	std	Z+17, r25	; 0x11
 6e6:	80 8b       	std	Z+16, r24	; 0x10
 6e8:	81 ec       	ldi	r24, 0xC1	; 193
 6ea:	90 e0       	ldi	r25, 0x00	; 0
 6ec:	93 8b       	std	Z+19, r25	; 0x13
 6ee:	82 8b       	std	Z+18, r24	; 0x12
 6f0:	82 ec       	ldi	r24, 0xC2	; 194
 6f2:	90 e0       	ldi	r25, 0x00	; 0
 6f4:	95 8b       	std	Z+21, r25	; 0x15
 6f6:	84 8b       	std	Z+20, r24	; 0x14
 6f8:	86 ec       	ldi	r24, 0xC6	; 198
 6fa:	90 e0       	ldi	r25, 0x00	; 0
 6fc:	97 8b       	std	Z+23, r25	; 0x17
 6fe:	86 8b       	std	Z+22, r24	; 0x16
 700:	11 8e       	std	Z+25, r1	; 0x19
 702:	12 8e       	std	Z+26, r1	; 0x1a
 704:	13 8e       	std	Z+27, r1	; 0x1b
 706:	14 8e       	std	Z+28, r1	; 0x1c
 708:	08 95       	ret
 70a:	a1 e2       	ldi	r26, 0x21	; 33
 70c:	1a 2e       	mov	r1, r26
 70e:	aa 1b       	sub	r26, r26
 710:	bb 1b       	sub	r27, r27
 712:	fd 01       	movw	r30, r26
 714:	0d c0       	rjmp	.+26     	;  0x730
 716:	aa 1f       	adc	r26, r26
 718:	bb 1f       	adc	r27, r27
 71a:	ee 1f       	adc	r30, r30
 71c:	ff 1f       	adc	r31, r31
 71e:	a2 17       	cp	r26, r18
 720:	b3 07       	cpc	r27, r19
 722:	e4 07       	cpc	r30, r20
 724:	f5 07       	cpc	r31, r21
 726:	20 f0       	brcs	.+8      	;  0x730
 728:	a2 1b       	sub	r26, r18
 72a:	b3 0b       	sbc	r27, r19
 72c:	e4 0b       	sbc	r30, r20
 72e:	f5 0b       	sbc	r31, r21
 730:	66 1f       	adc	r22, r22
 732:	77 1f       	adc	r23, r23
 734:	88 1f       	adc	r24, r24
 736:	99 1f       	adc	r25, r25
 738:	1a 94       	dec	r1
 73a:	69 f7       	brne	.-38     	;  0x716
 73c:	60 95       	com	r22
 73e:	70 95       	com	r23
 740:	80 95       	com	r24
 742:	90 95       	com	r25
 744:	9b 01       	movw	r18, r22
 746:	ac 01       	movw	r20, r24
 748:	bd 01       	movw	r22, r26
 74a:	cf 01       	movw	r24, r30
 74c:	08 95       	ret
 74e:	ee 0f       	add	r30, r30
 750:	ff 1f       	adc	r31, r31
 752:	05 90       	lpm	r0, Z+
 754:	f4 91       	lpm	r31, Z
 756:	e0 2d       	mov	r30, r0
 758:	09 94       	ijmp
 75a:	f8 94       	cli
 75c:	ff cf       	rjmp	.-2      	;  0x75c
 75e:	01 00       	.word	0x0001	; ????
 760:	00 00       	nop
 762:	00 00       	nop
 764:	24 01       	movw	r4, r8
 766:	84 00       	.word	0x0084	; ????
 768:	b1 00       	.word	0x00b1	; ????
 76a:	71 01       	movw	r14, r2
 76c:	e2 00       	.word	0x00e2	; ????
 76e:	c0 00       	.word	0x00c0	; ????
 770:	d4 00       	.word	0x00d4	; ????
 772:	41 54       	subi	r20, 0x41	; 65
 774:	4d 65       	ori	r20, 0x5D	; 93
 776:	67 61       	ori	r22, 0x17	; 23
 778:	33 32       	cpi	r19, 0x23	; 35
 77a:	38 50       	subi	r19, 0x08	; 8
 77c:	2d 44       	sbci	r18, 0x4D	; 77
 77e:	69 73       	andi	r22, 0x39	; 57
 780:	61 73       	andi	r22, 0x31	; 49
 782:	73 65       	ori	r23, 0x53	; 83
 784:	6d 62       	ori	r22, 0x2D	; 45
 786:	6c 65       	ori	r22, 0x5C	; 92
 788:	72 00       	.word	0x0072	; ????
 78a:	0d 0a       	sbc	r0, r29
 78c:	00 63       	ori	r16, 0x30	; 48
 78e:	6f 75       	andi	r22, 0x5F	; 95
 790:	6e 74       	andi	r22, 0x4E	; 78
 792:	65 72       	andi	r22, 0x25	; 37
 794:	20 3d       	cpi	r18, 0xD0	; 208
 796:	20 00       	.word	0x0020	; ????

Disassembly of section .sec2:

00007e00 <.sec2>:
    7e00:	11 24       	eor	r1, r1
    7e02:	84 b7       	in	r24, 0x34	; 52
    7e04:	14 be       	out	0x34, r1	; 52
    7e06:	81 ff       	sbrs	r24, 1
    7e08:	f0 d0       	rcall	.+480    	;  0x7fea
    7e0a:	85 e0       	ldi	r24, 0x05	; 5
    7e0c:	80 93 81 00 	sts	0x0081, r24	;  0x800081
    7e10:	82 e0       	ldi	r24, 0x02	; 2
    7e12:	80 93 c0 00 	sts	0x00C0, r24	;  0x8000c0
    7e16:	88 e1       	ldi	r24, 0x18	; 24
    7e18:	80 93 c1 00 	sts	0x00C1, r24	;  0x8000c1
    7e1c:	86 e0       	ldi	r24, 0x06	; 6
    7e1e:	80 93 c2 00 	sts	0x00C2, r24	;  0x8000c2
    7e22:	80 e1       	ldi	r24, 0x10	; 16
    7e24:	80 93 c4 00 	sts	0x00C4, r24	;  0x8000c4
    7e28:	8e e0       	ldi	r24, 0x0E	; 14
    7e2a:	c9 d0       	rcall	.+402    	;  0x7fbe
    7e2c:	25 9a       	sbi	0x04, 5	; 4
    7e2e:	86 e0       	ldi	r24, 0x06	; 6
    7e30:	20 e3       	ldi	r18, 0x30	; 48
    7e32:	3c ef       	ldi	r19, 0xFC	; 252
    7e34:	91 e0       	ldi	r25, 0x01	; 1
    7e36:	30 93 85 00 	sts	0x0085, r19	;  0x800085
    7e3a:	20 93 84 00 	sts	0x0084, r18	;  0x800084
    7e3e:	96 bb       	out	0x16, r25	; 22
    7e40:	b0 9b       	sbis	0x16, 0	; 22
    7e42:	fe cf       	rjmp	.-4      	;  0x7e40
    7e44:	1d 9a       	sbi	0x03, 5	; 3
    7e46:	a8 95       	wdr
    7e48:	81 50       	subi	r24, 0x01	; 1
    7e4a:	a9 f7       	brne	.-22     	;  0x7e36
    7e4c:	cc 24       	eor	r12, r12
    7e4e:	dd 24       	eor	r13, r13
    7e50:	88 24       	eor	r8, r8
    7e52:	83 94       	inc	r8
    7e54:	b5 e0       	ldi	r27, 0x05	; 5
    7e56:	ab 2e       	mov	r10, r27
    7e58:	a1 e1       	ldi	r26, 0x11	; 17
    7e5a:	9a 2e       	mov	r9, r26
    7e5c:	f3 e0       	ldi	r31, 0x03	; 3
    7e5e:	bf 2e       	mov	r11, r31
    7e60:	a2 d0       	rcall	.+324    	;  0x7fa6
    7e62:	81 34       	cpi	r24, 0x41	; 65
    7e64:	61 f4       	brne	.+24     	;  0x7e7e
    7e66:	9f d0       	rcall	.+318    	;  0x7fa6
    7e68:	08 2f       	mov	r16, r24
    7e6a:	af d0       	rcall	.+350    	;  0x7fca
    7e6c:	02 38       	cpi	r16, 0x82	; 130
    7e6e:	11 f0       	breq	.+4      	;  0x7e74
    7e70:	01 38       	cpi	r16, 0x81	; 129
    7e72:	11 f4       	brne	.+4      	;  0x7e78
    7e74:	84 e0       	ldi	r24, 0x04	; 4
    7e76:	01 c0       	rjmp	.+2      	;  0x7e7a
    7e78:	83 e0       	ldi	r24, 0x03	; 3
    7e7a:	8d d0       	rcall	.+282    	;  0x7f96
    7e7c:	89 c0       	rjmp	.+274    	;  0x7f90
    7e7e:	82 34       	cpi	r24, 0x42	; 66
    7e80:	11 f4       	brne	.+4      	;  0x7e86
    7e82:	84 e1       	ldi	r24, 0x14	; 20
    7e84:	03 c0       	rjmp	.+6      	;  0x7e8c
    7e86:	85 34       	cpi	r24, 0x45	; 69
    7e88:	19 f4       	brne	.+6      	;  0x7e90
    7e8a:	85 e0       	ldi	r24, 0x05	; 5
    7e8c:	a6 d0       	rcall	.+332    	;  0x7fda
    7e8e:	80 c0       	rjmp	.+256    	;  0x7f90
    7e90:	85 35       	cpi	r24, 0x55	; 85
    7e92:	79 f4       	brne	.+30     	;  0x7eb2
    7e94:	88 d0       	rcall	.+272    	;  0x7fa6
    7e96:	e8 2e       	mov	r14, r24
    7e98:	ff 24       	eor	r15, r15
    7e9a:	85 d0       	rcall	.+266    	;  0x7fa6
    7e9c:	08 2f       	mov	r16, r24
    7e9e:	10 e0       	ldi	r17, 0x00	; 0
    7ea0:	10 2f       	mov	r17, r16
    7ea2:	00 27       	eor	r16, r16
    7ea4:	0e 29       	or	r16, r14
    7ea6:	1f 29       	or	r17, r15
    7ea8:	00 0f       	add	r16, r16
    7eaa:	11 1f       	adc	r17, r17
    7eac:	8e d0       	rcall	.+284    	;  0x7fca
    7eae:	68 01       	movw	r12, r16
    7eb0:	6f c0       	rjmp	.+222    	;  0x7f90
    7eb2:	86 35       	cpi	r24, 0x56	; 86
    7eb4:	21 f4       	brne	.+8      	;  0x7ebe
    7eb6:	84 e0       	ldi	r24, 0x04	; 4
    7eb8:	90 d0       	rcall	.+288    	;  0x7fda
    7eba:	80 e0       	ldi	r24, 0x00	; 0
    7ebc:	de cf       	rjmp	.-68     	;  0x7e7a
    7ebe:	84 36       	cpi	r24, 0x64	; 100
    7ec0:	09 f0       	breq	.+2      	;  0x7ec4
    7ec2:	40 c0       	rjmp	.+128    	;  0x7f44
    7ec4:	70 d0       	rcall	.+224    	;  0x7fa6
    7ec6:	6f d0       	rcall	.+222    	;  0x7fa6
    7ec8:	08 2f       	mov	r16, r24
    7eca:	6d d0       	rcall	.+218    	;  0x7fa6
    7ecc:	80 e0       	ldi	r24, 0x00	; 0
    7ece:	c8 16       	cp	r12, r24
    7ed0:	80 e7       	ldi	r24, 0x70	; 112
    7ed2:	d8 06       	cpc	r13, r24
    7ed4:	18 f4       	brcc	.+6      	;  0x7edc
    7ed6:	f6 01       	movw	r30, r12
    7ed8:	b7 be       	out	0x37, r11	; 55
    7eda:	e8 95       	spm
    7edc:	c0 e0       	ldi	r28, 0x00	; 0
    7ede:	d1 e0       	ldi	r29, 0x01	; 1
    7ee0:	62 d0       	rcall	.+196    	;  0x7fa6
    7ee2:	89 93       	st	Y+, r24
    7ee4:	0c 17       	cp	r16, r28
    7ee6:	e1 f7       	brne	.-8      	;  0x7ee0
    7ee8:	f0 e0       	ldi	r31, 0x00	; 0
    7eea:	cf 16       	cp	r12, r31
    7eec:	f0 e7       	ldi	r31, 0x70	; 112
    7eee:	df 06       	cpc	r13, r31
    7ef0:	18 f0       	brcs	.+6      	;  0x7ef8
    7ef2:	f6 01       	movw	r30, r12
    7ef4:	b7 be       	out	0x37, r11	; 55
    7ef6:	e8 95       	spm
    7ef8:	68 d0       	rcall	.+208    	;  0x7fca
    7efa:	07 b6       	in	r0, 0x37	; 55
    7efc:	00 fc       	sbrc	r0, 0
    7efe:	fd cf       	rjmp	.-6      	;  0x7efa
    7f00:	a6 01       	movw	r20, r12
    7f02:	a0 e0       	ldi	r26, 0x00	; 0
    7f04:	b1 e0       	ldi	r27, 0x01	; 1
    7f06:	2c 91       	ld	r18, X
    7f08:	30 e0       	ldi	r19, 0x00	; 0
    7f0a:	11 96       	adiw	r26, 0x01	; 1
    7f0c:	8c 91       	ld	r24, X
    7f0e:	11 97       	sbiw	r26, 0x01	; 1
    7f10:	90 e0       	ldi	r25, 0x00	; 0
    7f12:	98 2f       	mov	r25, r24
    7f14:	88 27       	eor	r24, r24
    7f16:	82 2b       	or	r24, r18
    7f18:	93 2b       	or	r25, r19
    7f1a:	12 96       	adiw	r26, 0x02	; 2
    7f1c:	fa 01       	movw	r30, r20
    7f1e:	0c 01       	movw	r0, r24
    7f20:	87 be       	out	0x37, r8	; 55
    7f22:	e8 95       	spm
    7f24:	11 24       	eor	r1, r1
    7f26:	4e 5f       	subi	r20, 0xFE	; 254
    7f28:	5f 4f       	sbci	r21, 0xFF	; 255
    7f2a:	f1 e0       	ldi	r31, 0x01	; 1
    7f2c:	a0 38       	cpi	r26, 0x80	; 128
    7f2e:	bf 07       	cpc	r27, r31
    7f30:	51 f7       	brne	.-44     	;  0x7f06
    7f32:	f6 01       	movw	r30, r12
    7f34:	a7 be       	out	0x37, r10	; 55
    7f36:	e8 95       	spm
    7f38:	07 b6       	in	r0, 0x37	; 55
    7f3a:	00 fc       	sbrc	r0, 0
    7f3c:	fd cf       	rjmp	.-6      	;  0x7f38
    7f3e:	97 be       	out	0x37, r9	; 55
    7f40:	e8 95       	spm
    7f42:	26 c0       	rjmp	.+76     	;  0x7f90
    7f44:	84 37       	cpi	r24, 0x74	; 116
    7f46:	b1 f4       	brne	.+44     	;  0x7f74
    7f48:	2e d0       	rcall	.+92     	;  0x7fa6
    7f4a:	2d d0       	rcall	.+90     	;  0x7fa6
    7f4c:	f8 2e       	mov	r15, r24
    7f4e:	2b d0       	rcall	.+86     	;  0x7fa6
    7f50:	3c d0       	rcall	.+120    	;  0x7fca
    7f52:	f6 01       	movw	r30, r12
    7f54:	ef 2c       	mov	r14, r15
    7f56:	8f 01       	movw	r16, r30
    7f58:	0f 5f       	subi	r16, 0xFF	; 255
    7f5a:	1f 4f       	sbci	r17, 0xFF	; 255
    7f5c:	84 91       	lpm	r24, Z
    7f5e:	1b d0       	rcall	.+54     	;  0x7f96
    7f60:	ea 94       	dec	r14
    7f62:	f8 01       	movw	r30, r16
    7f64:	c1 f7       	brne	.-16     	;  0x7f56
    7f66:	08 94       	sec
    7f68:	c1 1c       	adc	r12, r1
    7f6a:	d1 1c       	adc	r13, r1
    7f6c:	fa 94       	dec	r15
    7f6e:	cf 0c       	add	r12, r15
    7f70:	d1 1c       	adc	r13, r1
    7f72:	0e c0       	rjmp	.+28     	;  0x7f90
    7f74:	85 37       	cpi	r24, 0x75	; 117
    7f76:	39 f4       	brne	.+14     	;  0x7f86
    7f78:	28 d0       	rcall	.+80     	;  0x7fca
    7f7a:	8e e1       	ldi	r24, 0x1E	; 30
    7f7c:	0c d0       	rcall	.+24     	;  0x7f96
    7f7e:	85 e9       	ldi	r24, 0x95	; 149
    7f80:	0a d0       	rcall	.+20     	;  0x7f96
    7f82:	8f e0       	ldi	r24, 0x0F	; 15
    7f84:	7a cf       	rjmp	.-268    	;  0x7e7a
    7f86:	81 35       	cpi	r24, 0x51	; 81
    7f88:	11 f4       	brne	.+4      	;  0x7f8e
    7f8a:	88 e0       	ldi	r24, 0x08	; 8
    7f8c:	18 d0       	rcall	.+48     	;  0x7fbe
    7f8e:	1d d0       	rcall	.+58     	;  0x7fca
    7f90:	80 e1       	ldi	r24, 0x10	; 16
    7f92:	01 d0       	rcall	.+2      	;  0x7f96
    7f94:	65 cf       	rjmp	.-310    	;  0x7e60
    7f96:	98 2f       	mov	r25, r24
    7f98:	80 91 c0 00 	lds	r24, 0x00C0	;  0x8000c0
    7f9c:	85 ff       	sbrs	r24, 5
    7f9e:	fc cf       	rjmp	.-8      	;  0x7f98
    7fa0:	90 93 c6 00 	sts	0x00C6, r25	;  0x8000c6
    7fa4:	08 95       	ret
    7fa6:	80 91 c0 00 	lds	r24, 0x00C0	;  0x8000c0
    7faa:	87 ff       	sbrs	r24, 7
    7fac:	fc cf       	rjmp	.-8      	;  0x7fa6
    7fae:	80 91 c0 00 	lds	r24, 0x00C0	;  0x8000c0
    7fb2:	84 fd       	sbrc	r24, 4
    7fb4:	01 c0       	rjmp	.+2      	;  0x7fb8
    7fb6:	a8 95       	wdr
    7fb8:	80 91 c6 00 	lds	r24, 0x00C6	;  0x8000c6
    7fbc:	08 95       	ret
    7fbe:	e0 e6       	ldi	r30, 0x60	; 96
    7fc0:	f0 e0       	ldi	r31, 0x00	; 0
    7fc2:	98 e1       	ldi	r25, 0x18	; 24
    7fc4:	90 83       	st	Z, r25
    7fc6:	80 83       	st	Z, r24
    7fc8:	08 95       	ret
    7fca:	ed df       	rcall	.-38     	;  0x7fa6
    7fcc:	80 32       	cpi	r24, 0x20	; 32
    7fce:	19 f0       	breq	.+6      	;  0x7fd6
    7fd0:	88 e0       	ldi	r24, 0x08	; 8
    7fd2:	f5 df       	rcall	.-22     	;  0x7fbe
    7fd4:	ff cf       	rjmp	.-2      	;  0x7fd4
    7fd6:	84 e1       	ldi	r24, 0x14	; 20
    7fd8:	de cf       	rjmp	.-68     	;  0x7f96
    7fda:	1f 93       	push	r17
    7fdc:	18 2f       	mov	r17, r24
    7fde:	e3 df       	rcall	.-58     	;  0x7fa6
    7fe0:	11 50       	subi	r17, 0x01	; 1
    7fe2:	e9 f7       	brne	.-6      	;  0x7fde
    7fe4:	f2 df       	rcall	.-28     	;  0x7fca
    7fe6:	1f 91       	pop	r17
    7fe8:	08 95       	ret
    7fea:	80 e0       	ldi	r24, 0x00	; 0
    7fec:	e8 df       	rcall	.-48     	;  0x7fbe
    7fee:	ee 27       	eor	r30, r30
    7ff0:	ff 27       	eor	r31, r31
    7ff2:	09 94       	ijmp

Disassembly of section .sec3:

00007ffe <.sec3>:
    7ffe:	04 04       	cpc	r0, r4
