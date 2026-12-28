
arithmetic.with_bootloader.hex:     file format ihex


Disassembly of section .sec1:

00000000 <.sec1>:
   0:	0c 94 34 00 	jmp	0x68	;  0x68
   4:	0c 94 51 00 	jmp	0xa2	;  0xa2
   8:	0c 94 51 00 	jmp	0xa2	;  0xa2
   c:	0c 94 51 00 	jmp	0xa2	;  0xa2
  10:	0c 94 51 00 	jmp	0xa2	;  0xa2
  14:	0c 94 51 00 	jmp	0xa2	;  0xa2
  18:	0c 94 51 00 	jmp	0xa2	;  0xa2
  1c:	0c 94 51 00 	jmp	0xa2	;  0xa2
  20:	0c 94 51 00 	jmp	0xa2	;  0xa2
  24:	0c 94 51 00 	jmp	0xa2	;  0xa2
  28:	0c 94 51 00 	jmp	0xa2	;  0xa2
  2c:	0c 94 51 00 	jmp	0xa2	;  0xa2
  30:	0c 94 51 00 	jmp	0xa2	;  0xa2
  34:	0c 94 51 00 	jmp	0xa2	;  0xa2
  38:	0c 94 51 00 	jmp	0xa2	;  0xa2
  3c:	0c 94 51 00 	jmp	0xa2	;  0xa2
  40:	0c 94 53 00 	jmp	0xa6	;  0xa6
  44:	0c 94 51 00 	jmp	0xa2	;  0xa2
  48:	0c 94 51 00 	jmp	0xa2	;  0xa2
  4c:	0c 94 51 00 	jmp	0xa2	;  0xa2
  50:	0c 94 51 00 	jmp	0xa2	;  0xa2
  54:	0c 94 51 00 	jmp	0xa2	;  0xa2
  58:	0c 94 51 00 	jmp	0xa2	;  0xa2
  5c:	0c 94 51 00 	jmp	0xa2	;  0xa2
  60:	0c 94 51 00 	jmp	0xa2	;  0xa2
  64:	0c 94 51 00 	jmp	0xa2	;  0xa2
  68:	11 24       	eor	r1, r1
  6a:	1f be       	out	0x3f, r1	; 63
  6c:	cf ef       	ldi	r28, 0xFF	; 255
  6e:	d8 e0       	ldi	r29, 0x08	; 8
  70:	de bf       	out	0x3e, r29	; 62
  72:	cd bf       	out	0x3d, r28	; 61
  74:	11 e0       	ldi	r17, 0x01	; 1
  76:	a0 e0       	ldi	r26, 0x00	; 0
  78:	b1 e0       	ldi	r27, 0x01	; 1
  7a:	ec e0       	ldi	r30, 0x0C	; 12
  7c:	f4 e0       	ldi	r31, 0x04	; 4
  7e:	02 c0       	rjmp	.+4      	;  0x84
  80:	05 90       	lpm	r0, Z+
  82:	0d 92       	st	X+, r0
  84:	ac 30       	cpi	r26, 0x0C	; 12
  86:	b1 07       	cpc	r27, r17
  88:	d9 f7       	brne	.-10     	;  0x80
  8a:	21 e0       	ldi	r18, 0x01	; 1
  8c:	ac e0       	ldi	r26, 0x0C	; 12
  8e:	b1 e0       	ldi	r27, 0x01	; 1
  90:	01 c0       	rjmp	.+2      	;  0x94
  92:	1d 92       	st	X+, r1
  94:	a9 31       	cpi	r26, 0x19	; 25
  96:	b2 07       	cpc	r27, r18
  98:	e1 f7       	brne	.-8      	;  0x92
  9a:	0e 94 9d 00 	call	0x13a	;  0x13a
  9e:	0c 94 04 02 	jmp	0x408	;  0x408
  a2:	0c 94 00 00 	jmp	0	;  0x0
  a6:	1f 92       	push	r1
  a8:	0f 92       	push	r0
  aa:	0f b6       	in	r0, 0x3f	; 63
  ac:	0f 92       	push	r0
  ae:	11 24       	eor	r1, r1
  b0:	2f 93       	push	r18
  b2:	3f 93       	push	r19
  b4:	8f 93       	push	r24
  b6:	9f 93       	push	r25
  b8:	af 93       	push	r26
  ba:	bf 93       	push	r27
  bc:	80 91 15 01 	lds	r24, 0x0115	;  0x800115
  c0:	90 91 16 01 	lds	r25, 0x0116	;  0x800116
  c4:	a0 91 17 01 	lds	r26, 0x0117	;  0x800117
  c8:	b0 91 18 01 	lds	r27, 0x0118	;  0x800118
  cc:	30 91 14 01 	lds	r19, 0x0114	;  0x800114
  d0:	23 e0       	ldi	r18, 0x03	; 3
  d2:	23 0f       	add	r18, r19
  d4:	2d 37       	cpi	r18, 0x7D	; 125
  d6:	58 f5       	brcc	.+86     	;  0x12e
  d8:	01 96       	adiw	r24, 0x01	; 1
  da:	a1 1d       	adc	r26, r1
  dc:	b1 1d       	adc	r27, r1
  de:	20 93 14 01 	sts	0x0114, r18	;  0x800114
  e2:	80 93 15 01 	sts	0x0115, r24	;  0x800115
  e6:	90 93 16 01 	sts	0x0116, r25	;  0x800116
  ea:	a0 93 17 01 	sts	0x0117, r26	;  0x800117
  ee:	b0 93 18 01 	sts	0x0118, r27	;  0x800118
  f2:	80 91 10 01 	lds	r24, 0x0110	;  0x800110
  f6:	90 91 11 01 	lds	r25, 0x0111	;  0x800111
  fa:	a0 91 12 01 	lds	r26, 0x0112	;  0x800112
  fe:	b0 91 13 01 	lds	r27, 0x0113	;  0x800113
 102:	01 96       	adiw	r24, 0x01	; 1
 104:	a1 1d       	adc	r26, r1
 106:	b1 1d       	adc	r27, r1
 108:	80 93 10 01 	sts	0x0110, r24	;  0x800110
 10c:	90 93 11 01 	sts	0x0111, r25	;  0x800111
 110:	a0 93 12 01 	sts	0x0112, r26	;  0x800112
 114:	b0 93 13 01 	sts	0x0113, r27	;  0x800113
 118:	bf 91       	pop	r27
 11a:	af 91       	pop	r26
 11c:	9f 91       	pop	r25
 11e:	8f 91       	pop	r24
 120:	3f 91       	pop	r19
 122:	2f 91       	pop	r18
 124:	0f 90       	pop	r0
 126:	0f be       	out	0x3f, r0	; 63
 128:	0f 90       	pop	r0
 12a:	1f 90       	pop	r1
 12c:	18 95       	reti
 12e:	26 e8       	ldi	r18, 0x86	; 134
 130:	23 0f       	add	r18, r19
 132:	02 96       	adiw	r24, 0x02	; 2
 134:	a1 1d       	adc	r26, r1
 136:	b1 1d       	adc	r27, r1
 138:	d2 cf       	rjmp	.-92     	;  0xde
 13a:	78 94       	sei
 13c:	84 b5       	in	r24, 0x24	; 36
 13e:	82 60       	ori	r24, 0x02	; 2
 140:	84 bd       	out	0x24, r24	; 36
 142:	84 b5       	in	r24, 0x24	; 36
 144:	81 60       	ori	r24, 0x01	; 1
 146:	84 bd       	out	0x24, r24	; 36
 148:	85 b5       	in	r24, 0x25	; 37
 14a:	82 60       	ori	r24, 0x02	; 2
 14c:	85 bd       	out	0x25, r24	; 37
 14e:	85 b5       	in	r24, 0x25	; 37
 150:	81 60       	ori	r24, 0x01	; 1
 152:	85 bd       	out	0x25, r24	; 37
 154:	80 91 6e 00 	lds	r24, 0x006E	;  0x80006e
 158:	81 60       	ori	r24, 0x01	; 1
 15a:	80 93 6e 00 	sts	0x006E, r24	;  0x80006e
 15e:	10 92 81 00 	sts	0x0081, r1	;  0x800081
 162:	80 91 81 00 	lds	r24, 0x0081	;  0x800081
 166:	82 60       	ori	r24, 0x02	; 2
 168:	80 93 81 00 	sts	0x0081, r24	;  0x800081
 16c:	80 91 81 00 	lds	r24, 0x0081	;  0x800081
 170:	81 60       	ori	r24, 0x01	; 1
 172:	80 93 81 00 	sts	0x0081, r24	;  0x800081
 176:	80 91 80 00 	lds	r24, 0x0080	;  0x800080
 17a:	81 60       	ori	r24, 0x01	; 1
 17c:	80 93 80 00 	sts	0x0080, r24	;  0x800080
 180:	80 91 b1 00 	lds	r24, 0x00B1	;  0x8000b1
 184:	84 60       	ori	r24, 0x04	; 4
 186:	80 93 b1 00 	sts	0x00B1, r24	;  0x8000b1
 18a:	80 91 b0 00 	lds	r24, 0x00B0	;  0x8000b0
 18e:	81 60       	ori	r24, 0x01	; 1
 190:	80 93 b0 00 	sts	0x00B0, r24	;  0x8000b0
 194:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 198:	84 60       	ori	r24, 0x04	; 4
 19a:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 19e:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 1a2:	82 60       	ori	r24, 0x02	; 2
 1a4:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 1a8:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 1ac:	81 60       	ori	r24, 0x01	; 1
 1ae:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 1b2:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 1b6:	80 68       	ori	r24, 0x80	; 128
 1b8:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 1bc:	10 92 c1 00 	sts	0x00C1, r1	;  0x8000c1
 1c0:	47 e0       	ldi	r20, 0x07	; 7
 1c2:	c4 2e       	mov	r12, r20
 1c4:	d1 2c       	mov	r13, r1
 1c6:	e1 2c       	mov	r14, r1
 1c8:	f1 2c       	mov	r15, r1
 1ca:	c0 e0       	ldi	r28, 0x00	; 0
 1cc:	d0 e0       	ldi	r29, 0x00	; 0
 1ce:	80 91 0b 01 	lds	r24, 0x010B	;  0x80010b
 1d2:	90 91 0a 01 	lds	r25, 0x010A	;  0x80010a
 1d6:	89 9f       	mul	r24, r25
 1d8:	c0 01       	movw	r24, r0
 1da:	11 24       	eor	r1, r1
 1dc:	09 2e       	mov	r0, r25
 1de:	00 0c       	add	r0, r0
 1e0:	aa 0b       	sbc	r26, r26
 1e2:	bb 0b       	sbc	r27, r27
 1e4:	80 93 0c 01 	sts	0x010C, r24	;  0x80010c
 1e8:	90 93 0d 01 	sts	0x010D, r25	;  0x80010d
 1ec:	a0 93 0e 01 	sts	0x010E, r26	;  0x80010e
 1f0:	b0 93 0f 01 	sts	0x010F, r27	;  0x80010f
 1f4:	20 91 09 01 	lds	r18, 0x0109	;  0x800109
 1f8:	a0 91 08 01 	lds	r26, 0x0108	;  0x800108
 1fc:	02 2e       	mov	r0, r18
 1fe:	00 0c       	add	r0, r0
 200:	33 0b       	sbc	r19, r19
 202:	0a 2e       	mov	r0, r26
 204:	00 0c       	add	r0, r0
 206:	bb 0b       	sbc	r27, r27
 208:	0e 94 b1 01 	call	0x362	;  0x362
 20c:	60 93 0c 01 	sts	0x010C, r22	;  0x80010c
 210:	70 93 0d 01 	sts	0x010D, r23	;  0x80010d
 214:	80 93 0e 01 	sts	0x010E, r24	;  0x80010e
 218:	90 93 0f 01 	sts	0x010F, r25	;  0x80010f
 21c:	30 91 09 01 	lds	r19, 0x0109	;  0x800109
 220:	20 91 0a 01 	lds	r18, 0x010A	;  0x80010a
 224:	32 03       	mulsu	r19, r18
 226:	c0 01       	movw	r24, r0
 228:	11 24       	eor	r1, r1
 22a:	09 2e       	mov	r0, r25
 22c:	00 0c       	add	r0, r0
 22e:	aa 0b       	sbc	r26, r26
 230:	bb 0b       	sbc	r27, r27
 232:	80 93 0c 01 	sts	0x010C, r24	;  0x80010c
 236:	90 93 0d 01 	sts	0x010D, r25	;  0x80010d
 23a:	a0 93 0e 01 	sts	0x010E, r26	;  0x80010e
 23e:	b0 93 0f 01 	sts	0x010F, r27	;  0x80010f
 242:	80 91 06 01 	lds	r24, 0x0106	;  0x800106
 246:	90 91 07 01 	lds	r25, 0x0107	;  0x800107
 24a:	96 95       	lsr	r25
 24c:	87 95       	ror	r24
 24e:	90 93 07 01 	sts	0x0107, r25	;  0x800107
 252:	80 93 06 01 	sts	0x0106, r24	;  0x800106
 256:	80 91 04 01 	lds	r24, 0x0104	;  0x800104
 25a:	90 91 05 01 	lds	r25, 0x0105	;  0x800105
 25e:	95 95       	asr	r25
 260:	87 95       	ror	r24
 262:	90 93 05 01 	sts	0x0105, r25	;  0x800105
 266:	80 93 04 01 	sts	0x0104, r24	;  0x800104
 26a:	20 91 0b 01 	lds	r18, 0x010B	;  0x80010b
 26e:	80 91 0b 01 	lds	r24, 0x010B	;  0x80010b
 272:	90 e1       	ldi	r25, 0x10	; 16
 274:	29 9f       	mul	r18, r25
 276:	90 01       	movw	r18, r0
 278:	11 24       	eor	r1, r1
 27a:	82 95       	swap	r24
 27c:	8f 70       	andi	r24, 0x0F	; 15
 27e:	82 2b       	or	r24, r18
 280:	80 93 0b 01 	sts	0x010B, r24	;  0x80010b
 284:	80 91 09 01 	lds	r24, 0x0109	;  0x800109
 288:	81 95       	neg	r24
 28a:	80 93 09 01 	sts	0x0109, r24	;  0x800109
 28e:	90 91 09 01 	lds	r25, 0x0109	;  0x800109
 292:	80 91 08 01 	lds	r24, 0x0108	;  0x800108
 296:	98 17       	cp	r25, r24
 298:	64 f5       	brge	.+88     	;  0x2f2
 29a:	a0 91 04 01 	lds	r26, 0x0104	;  0x800104
 29e:	b0 91 05 01 	lds	r27, 0x0105	;  0x800105
 2a2:	20 91 00 01 	lds	r18, 0x0100	;  0x800100
 2a6:	30 91 01 01 	lds	r19, 0x0101	;  0x800101
 2aa:	40 91 02 01 	lds	r20, 0x0102	;  0x800102
 2ae:	50 91 03 01 	lds	r21, 0x0103	;  0x800103
 2b2:	0e 94 cf 01 	call	0x39e	;  0x39e
 2b6:	60 93 00 01 	sts	0x0100, r22	;  0x800100
 2ba:	70 93 01 01 	sts	0x0101, r23	;  0x800101
 2be:	80 93 02 01 	sts	0x0102, r24	;  0x800102
 2c2:	90 93 03 01 	sts	0x0103, r25	;  0x800103
 2c6:	80 91 00 01 	lds	r24, 0x0100	;  0x800100
 2ca:	90 91 01 01 	lds	r25, 0x0101	;  0x800101
 2ce:	a0 91 02 01 	lds	r26, 0x0102	;  0x800102
 2d2:	b0 91 03 01 	lds	r27, 0x0103	;  0x800103
 2d6:	80 93 0c 01 	sts	0x010C, r24	;  0x80010c
 2da:	90 93 0d 01 	sts	0x010D, r25	;  0x80010d
 2de:	a0 93 0e 01 	sts	0x010E, r26	;  0x80010e
 2e2:	b0 93 0f 01 	sts	0x010F, r27	;  0x80010f
 2e6:	20 97       	sbiw	r28, 0x00	; 0
 2e8:	09 f4       	brne	.+2      	;  0x2ec
 2ea:	71 cf       	rjmp	.-286    	;  0x1ce
 2ec:	0e 94 00 00 	call	0	;  0x0
 2f0:	6e cf       	rjmp	.-292    	;  0x1ce
 2f2:	80 91 09 01 	lds	r24, 0x0109	;  0x800109
 2f6:	87 ff       	sbrs	r24, 7
 2f8:	e6 cf       	rjmp	.-52     	;  0x2c6
 2fa:	60 91 00 01 	lds	r22, 0x0100	;  0x800100
 2fe:	70 91 01 01 	lds	r23, 0x0101	;  0x800101
 302:	80 91 02 01 	lds	r24, 0x0102	;  0x800102
 306:	90 91 03 01 	lds	r25, 0x0103	;  0x800103
 30a:	a7 01       	movw	r20, r14
 30c:	96 01       	movw	r18, r12
 30e:	0e 94 92 01 	call	0x324	;  0x324
 312:	20 93 00 01 	sts	0x0100, r18	;  0x800100
 316:	30 93 01 01 	sts	0x0101, r19	;  0x800101
 31a:	40 93 02 01 	sts	0x0102, r20	;  0x800102
 31e:	50 93 03 01 	sts	0x0103, r21	;  0x800103
 322:	d1 cf       	rjmp	.-94     	;  0x2c6
 324:	05 2e       	mov	r0, r21
 326:	97 fb       	bst	r25, 7
 328:	1e f4       	brtc	.+6      	;  0x330
 32a:	00 94       	com	r0
 32c:	0e 94 a9 01 	call	0x352	;  0x352
 330:	57 fd       	sbrc	r21, 7
 332:	07 d0       	rcall	.+14     	;  0x342
 334:	0e 94 d7 01 	call	0x3ae	;  0x3ae
 338:	07 fc       	sbrc	r0, 7
 33a:	03 d0       	rcall	.+6      	;  0x342
 33c:	4e f4       	brtc	.+18     	;  0x350
 33e:	0c 94 a9 01 	jmp	0x352	;  0x352
 342:	50 95       	com	r21
 344:	40 95       	com	r20
 346:	30 95       	com	r19
 348:	21 95       	neg	r18
 34a:	3f 4f       	sbci	r19, 0xFF	; 255
 34c:	4f 4f       	sbci	r20, 0xFF	; 255
 34e:	5f 4f       	sbci	r21, 0xFF	; 255
 350:	08 95       	ret
 352:	90 95       	com	r25
 354:	80 95       	com	r24
 356:	70 95       	com	r23
 358:	61 95       	neg	r22
 35a:	7f 4f       	sbci	r23, 0xFF	; 255
 35c:	8f 4f       	sbci	r24, 0xFF	; 255
 35e:	9f 4f       	sbci	r25, 0xFF	; 255
 360:	08 95       	ret
 362:	0e 94 b9 01 	call	0x372	;  0x372
 366:	33 23       	and	r19, r19
 368:	12 f4       	brpl	.+4      	;  0x36e
 36a:	8a 1b       	sub	r24, r26
 36c:	9b 0b       	sbc	r25, r27
 36e:	0c 94 ca 01 	jmp	0x394	;  0x394
 372:	a2 9f       	mul	r26, r18
 374:	b0 01       	movw	r22, r0
 376:	b3 9f       	mul	r27, r19
 378:	c0 01       	movw	r24, r0
 37a:	a3 9f       	mul	r26, r19
 37c:	70 0d       	add	r23, r0
 37e:	81 1d       	adc	r24, r1
 380:	11 24       	eor	r1, r1
 382:	91 1d       	adc	r25, r1
 384:	b2 9f       	mul	r27, r18
 386:	70 0d       	add	r23, r0
 388:	81 1d       	adc	r24, r1
 38a:	11 24       	eor	r1, r1
 38c:	91 1d       	adc	r25, r1
 38e:	08 95       	ret
 390:	0e 94 b9 01 	call	0x372	;  0x372
 394:	b7 ff       	sbrs	r27, 7
 396:	08 95       	ret
 398:	82 1b       	sub	r24, r18
 39a:	93 0b       	sbc	r25, r19
 39c:	08 95       	ret
 39e:	b7 ff       	sbrs	r27, 7
 3a0:	0c 94 f9 01 	jmp	0x3f2	;  0x3f2
 3a4:	0e 94 f9 01 	call	0x3f2	;  0x3f2
 3a8:	82 1b       	sub	r24, r18
 3aa:	93 0b       	sbc	r25, r19
 3ac:	08 95       	ret
 3ae:	a1 e2       	ldi	r26, 0x21	; 33
 3b0:	1a 2e       	mov	r1, r26
 3b2:	aa 1b       	sub	r26, r26
 3b4:	bb 1b       	sub	r27, r27
 3b6:	fd 01       	movw	r30, r26
 3b8:	0d c0       	rjmp	.+26     	;  0x3d4
 3ba:	aa 1f       	adc	r26, r26
 3bc:	bb 1f       	adc	r27, r27
 3be:	ee 1f       	adc	r30, r30
 3c0:	ff 1f       	adc	r31, r31
 3c2:	a2 17       	cp	r26, r18
 3c4:	b3 07       	cpc	r27, r19
 3c6:	e4 07       	cpc	r30, r20
 3c8:	f5 07       	cpc	r31, r21
 3ca:	20 f0       	brcs	.+8      	;  0x3d4
 3cc:	a2 1b       	sub	r26, r18
 3ce:	b3 0b       	sbc	r27, r19
 3d0:	e4 0b       	sbc	r30, r20
 3d2:	f5 0b       	sbc	r31, r21
 3d4:	66 1f       	adc	r22, r22
 3d6:	77 1f       	adc	r23, r23
 3d8:	88 1f       	adc	r24, r24
 3da:	99 1f       	adc	r25, r25
 3dc:	1a 94       	dec	r1
 3de:	69 f7       	brne	.-38     	;  0x3ba
 3e0:	60 95       	com	r22
 3e2:	70 95       	com	r23
 3e4:	80 95       	com	r24
 3e6:	90 95       	com	r25
 3e8:	9b 01       	movw	r18, r22
 3ea:	ac 01       	movw	r20, r24
 3ec:	bd 01       	movw	r22, r26
 3ee:	cf 01       	movw	r24, r30
 3f0:	08 95       	ret
 3f2:	0e 94 b9 01 	call	0x372	;  0x372
 3f6:	a5 9f       	mul	r26, r21
 3f8:	90 0d       	add	r25, r0
 3fa:	b4 9f       	mul	r27, r20
 3fc:	90 0d       	add	r25, r0
 3fe:	a4 9f       	mul	r26, r20
 400:	80 0d       	add	r24, r0
 402:	91 1d       	adc	r25, r1
 404:	11 24       	eor	r1, r1
 406:	08 95       	ret
 408:	f8 94       	cli
 40a:	ff cf       	rjmp	.-2      	;  0x40a
 40c:	90 ee       	ldi	r25, 0xE0	; 224
 40e:	fe ff       	.word	0xfffe	; ????
 410:	2e fb       	.word	0xfb2e	; ????
 412:	22 c8       	rjmp	.-4028   	;  0xfffff458
 414:	5a f4       	brpl	.+22     	;  0x42c
 416:	c8 25       	eor	r28, r8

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
