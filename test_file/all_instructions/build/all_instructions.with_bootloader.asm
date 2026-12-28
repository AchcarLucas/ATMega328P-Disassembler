
all_instructions.with_bootloader.hex:     file format ihex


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
