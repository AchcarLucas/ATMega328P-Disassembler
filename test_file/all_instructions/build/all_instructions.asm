
all_instructions.hex:     file format ihex


Disassembly of section .sec1:

00000000 <.sec1>:
   0:	0c 94 34 00 	jmp	0x68	;  0x68
   4:	0c 94 46 00 	jmp	0x8c	;  0x8c
   8:	0c 94 46 00 	jmp	0x8c	;  0x8c
   c:	0c 94 46 00 	jmp	0x8c	;  0x8c
  10:	0c 94 46 00 	jmp	0x8c	;  0x8c
  14:	0c 94 46 00 	jmp	0x8c	;  0x8c
  18:	0c 94 46 00 	jmp	0x8c	;  0x8c
  1c:	0c 94 46 00 	jmp	0x8c	;  0x8c
  20:	0c 94 46 00 	jmp	0x8c	;  0x8c
  24:	0c 94 46 00 	jmp	0x8c	;  0x8c
  28:	0c 94 46 00 	jmp	0x8c	;  0x8c
  2c:	0c 94 46 00 	jmp	0x8c	;  0x8c
  30:	0c 94 46 00 	jmp	0x8c	;  0x8c
  34:	0c 94 46 00 	jmp	0x8c	;  0x8c
  38:	0c 94 46 00 	jmp	0x8c	;  0x8c
  3c:	0c 94 46 00 	jmp	0x8c	;  0x8c
  40:	0c 94 48 00 	jmp	0x90	;  0x90
  44:	0c 94 46 00 	jmp	0x8c	;  0x8c
  48:	0c 94 46 00 	jmp	0x8c	;  0x8c
  4c:	0c 94 46 00 	jmp	0x8c	;  0x8c
  50:	0c 94 46 00 	jmp	0x8c	;  0x8c
  54:	0c 94 46 00 	jmp	0x8c	;  0x8c
  58:	0c 94 46 00 	jmp	0x8c	;  0x8c
  5c:	0c 94 46 00 	jmp	0x8c	;  0x8c
  60:	0c 94 46 00 	jmp	0x8c	;  0x8c
  64:	0c 94 46 00 	jmp	0x8c	;  0x8c
  68:	11 24       	eor	r1, r1
  6a:	1f be       	out	0x3f, r1	; 63
  6c:	cf ef       	ldi	r28, 0xFF	; 255
  6e:	d8 e0       	ldi	r29, 0x08	; 8
  70:	de bf       	out	0x3e, r29	; 62
  72:	cd bf       	out	0x3d, r28	; 61
  74:	21 e0       	ldi	r18, 0x01	; 1
  76:	a0 e0       	ldi	r26, 0x00	; 0
  78:	b1 e0       	ldi	r27, 0x01	; 1
  7a:	01 c0       	rjmp	.+2      	;  0x7e
  7c:	1d 92       	st	X+, r1
  7e:	a9 30       	cpi	r26, 0x09	; 9
  80:	b2 07       	cpc	r27, r18
  82:	e1 f7       	brne	.-8      	;  0x7c
  84:	0e 94 15 02 	call	0x42a	;  0x42a
  88:	0c 94 61 02 	jmp	0x4c2	;  0x4c2
  8c:	0c 94 00 00 	jmp	0	;  0x0
  90:	1f 92       	push	r1
  92:	0f 92       	push	r0
  94:	0f b6       	in	r0, 0x3f	; 63
  96:	0f 92       	push	r0
  98:	11 24       	eor	r1, r1
  9a:	2f 93       	push	r18
  9c:	3f 93       	push	r19
  9e:	8f 93       	push	r24
  a0:	9f 93       	push	r25
  a2:	af 93       	push	r26
  a4:	bf 93       	push	r27
  a6:	80 91 05 01 	lds	r24, 0x0105	;  0x800105
  aa:	90 91 06 01 	lds	r25, 0x0106	;  0x800106
  ae:	a0 91 07 01 	lds	r26, 0x0107	;  0x800107
  b2:	b0 91 08 01 	lds	r27, 0x0108	;  0x800108
  b6:	30 91 04 01 	lds	r19, 0x0104	;  0x800104
  ba:	23 e0       	ldi	r18, 0x03	; 3
  bc:	23 0f       	add	r18, r19
  be:	2d 37       	cpi	r18, 0x7D	; 125
  c0:	58 f5       	brcc	.+86     	;  0x118
  c2:	01 96       	adiw	r24, 0x01	; 1
  c4:	a1 1d       	adc	r26, r1
  c6:	b1 1d       	adc	r27, r1
  c8:	20 93 04 01 	sts	0x0104, r18	;  0x800104
  cc:	80 93 05 01 	sts	0x0105, r24	;  0x800105
  d0:	90 93 06 01 	sts	0x0106, r25	;  0x800106
  d4:	a0 93 07 01 	sts	0x0107, r26	;  0x800107
  d8:	b0 93 08 01 	sts	0x0108, r27	;  0x800108
  dc:	80 91 00 01 	lds	r24, 0x0100	;  0x800100
  e0:	90 91 01 01 	lds	r25, 0x0101	;  0x800101
  e4:	a0 91 02 01 	lds	r26, 0x0102	;  0x800102
  e8:	b0 91 03 01 	lds	r27, 0x0103	;  0x800103
  ec:	01 96       	adiw	r24, 0x01	; 1
  ee:	a1 1d       	adc	r26, r1
  f0:	b1 1d       	adc	r27, r1
  f2:	80 93 00 01 	sts	0x0100, r24	;  0x800100
  f6:	90 93 01 01 	sts	0x0101, r25	;  0x800101
  fa:	a0 93 02 01 	sts	0x0102, r26	;  0x800102
  fe:	b0 93 03 01 	sts	0x0103, r27	;  0x800103
 102:	bf 91       	pop	r27
 104:	af 91       	pop	r26
 106:	9f 91       	pop	r25
 108:	8f 91       	pop	r24
 10a:	3f 91       	pop	r19
 10c:	2f 91       	pop	r18
 10e:	0f 90       	pop	r0
 110:	0f be       	out	0x3f, r0	; 63
 112:	0f 90       	pop	r0
 114:	1f 90       	pop	r1
 116:	18 95       	reti
 118:	26 e8       	ldi	r18, 0x86	; 134
 11a:	23 0f       	add	r18, r19
 11c:	02 96       	adiw	r24, 0x02	; 2
 11e:	a1 1d       	adc	r26, r1
 120:	b1 1d       	adc	r27, r1
 122:	d2 cf       	rjmp	.-92     	;  0xc8
 124:	0f 0e       	add	r0, r31
 126:	f0 0d       	add	r31, r0
 128:	f0 0e       	add	r15, r16
 12a:	0f 0d       	add	r16, r15
 12c:	0f 1e       	adc	r0, r31
 12e:	f0 1d       	adc	r31, r0
 130:	f0 1e       	adc	r15, r16
 132:	0f 1d       	adc	r16, r15
 134:	0f 1a       	sub	r0, r31
 136:	f0 19       	sub	r31, r0
 138:	f0 1a       	sub	r15, r16
 13a:	0f 19       	sub	r16, r15
 13c:	0f 0a       	sbc	r0, r31
 13e:	f0 09       	sbc	r31, r0
 140:	f0 0a       	sbc	r15, r16
 142:	0f 09       	sbc	r16, r15
 144:	0f 22       	and	r0, r31
 146:	f0 21       	and	r31, r0
 148:	f0 22       	and	r15, r16
 14a:	0f 21       	and	r16, r15
 14c:	0f 2a       	or	r0, r31
 14e:	f0 29       	or	r31, r0
 150:	f0 2a       	or	r15, r16
 152:	0f 29       	or	r16, r15
 154:	0f 26       	eor	r0, r31
 156:	f0 25       	eor	r31, r0
 158:	f0 26       	eor	r15, r16
 15a:	0f 25       	eor	r16, r15
 15c:	0f 16       	cp	r0, r31
 15e:	f0 15       	cp	r31, r0
 160:	f0 16       	cp	r15, r16
 162:	0f 15       	cp	r16, r15
 164:	0f 06       	cpc	r0, r31
 166:	f0 05       	cpc	r31, r0
 168:	f0 06       	cpc	r15, r16
 16a:	0f 05       	cpc	r16, r15
 16c:	0f 9e       	mul	r0, r31
 16e:	f0 9d       	mul	r31, r0
 170:	f0 9e       	mul	r15, r16
 172:	0f 9d       	mul	r16, r15
 174:	0f 2e       	mov	r0, r31
 176:	f0 2d       	mov	r31, r0
 178:	f0 2e       	mov	r15, r16
 17a:	0f 2d       	mov	r16, r15
 17c:	00 50       	subi	r16, 0x00	; 0
 17e:	fe 5f       	subi	r31, 0xFE	; 254
 180:	55 5a       	subi	r21, 0xA5	; 165
 182:	00 40       	sbci	r16, 0x00	; 0
 184:	fe 4f       	sbci	r31, 0xFE	; 254
 186:	55 4a       	sbci	r21, 0xA5	; 165
 188:	00 70       	andi	r16, 0x00	; 0
 18a:	fe 7f       	andi	r31, 0xFE	; 254
 18c:	55 7a       	andi	r21, 0xA5	; 165
 18e:	00 60       	ori	r16, 0x00	; 0
 190:	fe 6f       	ori	r31, 0xFE	; 254
 192:	55 6a       	ori	r21, 0xA5	; 165
 194:	00 30       	cpi	r16, 0x00	; 0
 196:	fe 3f       	cpi	r31, 0xFE	; 254
 198:	55 3a       	cpi	r21, 0xA5	; 165
 19a:	00 e0       	ldi	r16, 0x00	; 0
 19c:	fe ef       	ldi	r31, 0xFE	; 254
 19e:	55 ea       	ldi	r21, 0xA5	; 165
 1a0:	00 96       	adiw	r24, 0x00	; 0
 1a2:	1f 96       	adiw	r26, 0x0f	; 15
 1a4:	60 96       	adiw	r28, 0x10	; 16
 1a6:	ff 96       	adiw	r30, 0x3f	; 63
 1a8:	00 97       	sbiw	r24, 0x00	; 0
 1aa:	1f 97       	sbiw	r26, 0x0f	; 15
 1ac:	60 97       	sbiw	r28, 0x10	; 16
 1ae:	ff 97       	sbiw	r30, 0x3f	; 63
 1b0:	00 94       	com	r0
 1b2:	f0 95       	com	r31
 1b4:	01 94       	neg	r0
 1b6:	f1 95       	neg	r31
 1b8:	03 94       	inc	r0
 1ba:	f3 95       	inc	r31
 1bc:	0a 94       	dec	r0
 1be:	fa 95       	dec	r31
 1c0:	05 94       	asr	r0
 1c2:	f5 95       	asr	r31
 1c4:	06 94       	lsr	r0
 1c6:	f6 95       	lsr	r31
 1c8:	07 94       	ror	r0
 1ca:	f7 95       	ror	r31
 1cc:	02 94       	swap	r0
 1ce:	f2 95       	swap	r31
 1d0:	0f 92       	push	r0
 1d2:	ff 93       	push	r31
 1d4:	0f 90       	pop	r0
 1d6:	ff 91       	pop	r31
 1d8:	0f 02       	muls	r16, r31
 1da:	f0 02       	muls	r31, r16
 1dc:	07 03       	mulsu	r16, r23
 1de:	70 03       	mulsu	r23, r16
 1e0:	0f 03       	fmul	r16, r23
 1e2:	78 03       	fmul	r23, r16
 1e4:	87 03       	fmuls	r16, r23
 1e6:	f0 03       	fmuls	r23, r16
 1e8:	8f 03       	fmulsu	r16, r23
 1ea:	f8 03       	fmulsu	r23, r16
 1ec:	0f 01       	movw	r0, r30
 1ee:	f0 01       	movw	r30, r0
 1f0:	0c 90       	ld	r0, X
 1f2:	9c 91       	ld	r25, X
 1f4:	0c 92       	st	X, r0
 1f6:	9c 93       	st	X, r25
 1f8:	0d 90       	ld	r0, X+
 1fa:	9d 91       	ld	r25, X+
 1fc:	0d 92       	st	X+, r0
 1fe:	9d 93       	st	X+, r25
 200:	0e 90       	ld	r0, -X
 202:	9e 91       	ld	r25, -X
 204:	0e 92       	st	-X, r0
 206:	9e 93       	st	-X, r25
 208:	08 80       	ld	r0, Y
 20a:	98 81       	ld	r25, Y
 20c:	08 82       	st	Y, r0
 20e:	98 83       	st	Y, r25
 210:	09 90       	ld	r0, Y+
 212:	99 91       	ld	r25, Y+
 214:	09 92       	st	Y+, r0
 216:	99 93       	st	Y+, r25
 218:	0a 90       	ld	r0, -Y
 21a:	9a 91       	ld	r25, -Y
 21c:	0a 92       	st	-Y, r0
 21e:	9a 93       	st	-Y, r25
 220:	00 80       	ld	r0, Z
 222:	90 81       	ld	r25, Z
 224:	00 82       	st	Z, r0
 226:	90 83       	st	Z, r25
 228:	01 90       	ld	r0, Z+
 22a:	91 91       	ld	r25, Z+
 22c:	01 92       	st	Z+, r0
 22e:	91 93       	st	Z+, r25
 230:	02 90       	ld	r0, -Z
 232:	92 91       	ld	r25, -Z
 234:	02 92       	st	-Z, r0
 236:	92 93       	st	-Z, r25
 238:	09 80       	ldd	r0, Y+1	; 0x01
 23a:	f1 81       	ldd	r31, Z+1	; 0x01
 23c:	f9 83       	std	Y+1, r31	; 0x01
 23e:	01 82       	std	Z+1, r0	; 0x01
 240:	0f 80       	ldd	r0, Y+7	; 0x07
 242:	f7 81       	ldd	r31, Z+7	; 0x07
 244:	ff 83       	std	Y+7, r31	; 0x07
 246:	07 82       	std	Z+7, r0	; 0x07
 248:	08 84       	ldd	r0, Y+8	; 0x08
 24a:	f0 85       	ldd	r31, Z+8	; 0x08
 24c:	f8 87       	std	Y+8, r31	; 0x08
 24e:	00 86       	std	Z+8, r0	; 0x08
 250:	08 8c       	ldd	r0, Y+24	; 0x18
 252:	f0 8d       	ldd	r31, Z+24	; 0x18
 254:	f8 8f       	std	Y+24, r31	; 0x18
 256:	00 8e       	std	Z+24, r0	; 0x18
 258:	0f 8c       	ldd	r0, Y+31	; 0x1f
 25a:	f7 8d       	ldd	r31, Z+31	; 0x1f
 25c:	ff 8f       	std	Y+31, r31	; 0x1f
 25e:	07 8e       	std	Z+31, r0	; 0x1f
 260:	08 a0       	ldd	r0, Y+32	; 0x20
 262:	f0 a1       	ldd	r31, Z+32	; 0x20
 264:	f8 a3       	std	Y+32, r31	; 0x20
 266:	00 a2       	std	Z+32, r0	; 0x20
 268:	0f a4       	ldd	r0, Y+47	; 0x2f
 26a:	f7 a5       	ldd	r31, Z+47	; 0x2f
 26c:	ff a7       	std	Y+47, r31	; 0x2f
 26e:	07 a6       	std	Z+47, r0	; 0x2f
 270:	0f ac       	ldd	r0, Y+63	; 0x3f
 272:	f7 ad       	ldd	r31, Z+63	; 0x3f
 274:	ff af       	std	Y+63, r31	; 0x3f
 276:	07 ae       	std	Z+63, r0	; 0x3f
 278:	00 90 00 01 	lds	r0, 0x0100	;  0x800100
 27c:	f0 91 ff ff 	lds	r31, 0xFFFF	;  0x80ffff
 280:	f0 93 00 01 	sts	0x0100, r31	;  0x800100
 284:	00 92 ff ff 	sts	0xFFFF, r0	;  0x80ffff
 288:	c8 95       	lpm
 28a:	04 90       	lpm	r0, Z
 28c:	f4 91       	lpm	r31, Z
 28e:	05 90       	lpm	r0, Z+
 290:	d5 91       	lpm	r29, Z+
 292:	e8 95       	spm
 294:	00 b0       	in	r0, 0x00	; 0
 296:	ff b7       	in	r31, 0x3f	; 63
 298:	05 b5       	in	r16, 0x25	; 37
 29a:	f0 b9       	out	0x00, r31	; 0
 29c:	0f be       	out	0x3f, r0	; 63
 29e:	1a bb       	out	0x1a, r17	; 26
 2a0:	07 9a       	sbi	0x00, 7	; 0
 2a2:	f8 9a       	sbi	0x1f, 0	; 31
 2a4:	07 98       	cbi	0x00, 7	; 0
 2a6:	f8 98       	cbi	0x1f, 0	; 31
 2a8:	07 fa       	bst	r0, 7
 2aa:	f0 fb       	bst	r31, 0
 2ac:	07 f8       	bld	r0, 7
 2ae:	f0 f9       	bld	r31, 0
 2b0:	08 94       	sec
 2b2:	18 94       	sez
 2b4:	28 94       	sen
 2b6:	38 94       	sev
 2b8:	48 94       	ses
 2ba:	58 94       	seh
 2bc:	68 94       	set
 2be:	78 94       	sei
 2c0:	88 94       	clc
 2c2:	98 94       	clz
 2c4:	a8 94       	cln
 2c6:	b8 94       	clv
 2c8:	c8 94       	cls
 2ca:	d8 94       	clh
 2cc:	e8 94       	clt
 2ce:	f8 94       	cli
 2d0:	0f 12       	cpse	r0, r31
 2d2:	00 00       	nop
 2d4:	07 fc       	sbrc	r0, 7
 2d6:	00 00       	nop
 2d8:	f0 ff       	sbrs	r31, 0
 2da:	00 00       	nop
 2dc:	f8 99       	sbic	0x1f, 0	; 31
 2de:	00 00       	nop
 2e0:	07 9b       	sbis	0x00, 7	; 0
 2e2:	00 91 00 01 	lds	r16, 0x0100	;  0x800100
 2e6:	00 00       	nop
 2e8:	f0 f3       	brcs	.-4      	;  0x2e6
 2ea:	08 f0       	brcs	.+2      	;  0x2ee
 2ec:	00 00       	nop
 2ee:	00 00       	nop
 2f0:	00 00       	nop
 2f2:	f1 f3       	breq	.-4      	;  0x2f0
 2f4:	09 f0       	breq	.+2      	;  0x2f8
 2f6:	00 00       	nop
 2f8:	00 00       	nop
 2fa:	00 00       	nop
 2fc:	f2 f3       	brmi	.-4      	;  0x2fa
 2fe:	0a f0       	brmi	.+2      	;  0x302
 300:	00 00       	nop
 302:	00 00       	nop
 304:	00 00       	nop
 306:	f3 f3       	brvs	.-4      	;  0x304
 308:	0b f0       	brvs	.+2      	;  0x30c
 30a:	00 00       	nop
 30c:	00 00       	nop
 30e:	00 00       	nop
 310:	f4 f3       	brlt	.-4      	;  0x30e
 312:	0c f0       	brlt	.+2      	;  0x316
 314:	00 00       	nop
 316:	00 00       	nop
 318:	00 00       	nop
 31a:	f5 f3       	brhs	.-4      	;  0x318
 31c:	0d f0       	brhs	.+2      	;  0x320
 31e:	00 00       	nop
 320:	00 00       	nop
 322:	00 00       	nop
 324:	f6 f3       	brts	.-4      	;  0x322
 326:	0e f0       	brts	.+2      	;  0x32a
 328:	00 00       	nop
 32a:	00 00       	nop
 32c:	00 00       	nop
 32e:	f7 f3       	brie	.-4      	;  0x32c
 330:	0f f0       	brie	.+2      	;  0x334
 332:	00 00       	nop
 334:	00 00       	nop
 336:	00 00       	nop
 338:	f0 f7       	brcc	.-4      	;  0x336
 33a:	08 f4       	brcc	.+2      	;  0x33e
 33c:	00 00       	nop
 33e:	00 00       	nop
 340:	00 00       	nop
 342:	f1 f7       	brne	.-4      	;  0x340
 344:	09 f4       	brne	.+2      	;  0x348
 346:	00 00       	nop
 348:	00 00       	nop
 34a:	00 00       	nop
 34c:	f2 f7       	brpl	.-4      	;  0x34a
 34e:	0a f4       	brpl	.+2      	;  0x352
 350:	00 00       	nop
 352:	00 00       	nop
 354:	00 00       	nop
 356:	f3 f7       	brvc	.-4      	;  0x354
 358:	0b f4       	brvc	.+2      	;  0x35c
 35a:	00 00       	nop
 35c:	00 00       	nop
 35e:	00 00       	nop
 360:	f4 f7       	brge	.-4      	;  0x35e
 362:	0c f4       	brge	.+2      	;  0x366
 364:	00 00       	nop
 366:	00 00       	nop
 368:	00 00       	nop
 36a:	f5 f7       	brhc	.-4      	;  0x368
 36c:	0d f4       	brhc	.+2      	;  0x370
 36e:	00 00       	nop
 370:	00 00       	nop
 372:	00 00       	nop
 374:	f6 f7       	brtc	.-4      	;  0x372
 376:	0e f4       	brtc	.+2      	;  0x37a
 378:	00 00       	nop
 37a:	00 00       	nop
 37c:	00 00       	nop
 37e:	f7 f7       	brid	.-4      	;  0x37c
 380:	0f f4       	brid	.+2      	;  0x384
 382:	00 00       	nop
 384:	00 00       	nop
 386:	f9 f1       	breq	.+126    	;  0x406
	...
 404:	00 00       	nop
 406:	01 f6       	brne	.-128    	;  0x388
 408:	01 c0       	rjmp	.+2      	;  0x40c
 40a:	08 95       	ret
 40c:	fe df       	rcall	.-4      	;  0x40a
 40e:	0e 94 05 02 	call	0x40a	;  0x40a
 412:	02 d0       	rcall	.+4      	;  0x418
 414:	0c 94 0d 02 	jmp	0x41a	;  0x41a
 418:	18 95       	reti
 41a:	09 95       	icall
 41c:	00 00       	nop
 41e:	88 95       	sleep
 420:	a8 95       	wdr
 422:	98 95       	break
 424:	00 fd       	sbrc	r16, 0
 426:	09 94       	ijmp
 428:	08 95       	ret
 42a:	78 94       	sei
 42c:	84 b5       	in	r24, 0x24	; 36
 42e:	82 60       	ori	r24, 0x02	; 2
 430:	84 bd       	out	0x24, r24	; 36
 432:	84 b5       	in	r24, 0x24	; 36
 434:	81 60       	ori	r24, 0x01	; 1
 436:	84 bd       	out	0x24, r24	; 36
 438:	85 b5       	in	r24, 0x25	; 37
 43a:	82 60       	ori	r24, 0x02	; 2
 43c:	85 bd       	out	0x25, r24	; 37
 43e:	85 b5       	in	r24, 0x25	; 37
 440:	81 60       	ori	r24, 0x01	; 1
 442:	85 bd       	out	0x25, r24	; 37
 444:	80 91 6e 00 	lds	r24, 0x006E	;  0x80006e
 448:	81 60       	ori	r24, 0x01	; 1
 44a:	80 93 6e 00 	sts	0x006E, r24	;  0x80006e
 44e:	10 92 81 00 	sts	0x0081, r1	;  0x800081
 452:	80 91 81 00 	lds	r24, 0x0081	;  0x800081
 456:	82 60       	ori	r24, 0x02	; 2
 458:	80 93 81 00 	sts	0x0081, r24	;  0x800081
 45c:	80 91 81 00 	lds	r24, 0x0081	;  0x800081
 460:	81 60       	ori	r24, 0x01	; 1
 462:	80 93 81 00 	sts	0x0081, r24	;  0x800081
 466:	80 91 80 00 	lds	r24, 0x0080	;  0x800080
 46a:	81 60       	ori	r24, 0x01	; 1
 46c:	80 93 80 00 	sts	0x0080, r24	;  0x800080
 470:	80 91 b1 00 	lds	r24, 0x00B1	;  0x8000b1
 474:	84 60       	ori	r24, 0x04	; 4
 476:	80 93 b1 00 	sts	0x00B1, r24	;  0x8000b1
 47a:	80 91 b0 00 	lds	r24, 0x00B0	;  0x8000b0
 47e:	81 60       	ori	r24, 0x01	; 1
 480:	80 93 b0 00 	sts	0x00B0, r24	;  0x8000b0
 484:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 488:	84 60       	ori	r24, 0x04	; 4
 48a:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 48e:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 492:	82 60       	ori	r24, 0x02	; 2
 494:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 498:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 49c:	81 60       	ori	r24, 0x01	; 1
 49e:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 4a2:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 4a6:	80 68       	ori	r24, 0x80	; 128
 4a8:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 4ac:	10 92 c1 00 	sts	0x00C1, r1	;  0x8000c1
 4b0:	0e 94 92 00 	call	0x124	;  0x124
 4b4:	c0 e0       	ldi	r28, 0x00	; 0
 4b6:	d0 e0       	ldi	r29, 0x00	; 0
 4b8:	20 97       	sbiw	r28, 0x00	; 0
 4ba:	f1 f3       	breq	.-4      	;  0x4b8
 4bc:	0e 94 00 00 	call	0	;  0x0
 4c0:	fb cf       	rjmp	.-10     	;  0x4b8
 4c2:	f8 94       	cli
 4c4:	ff cf       	rjmp	.-2      	;  0x4c4
