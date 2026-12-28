
struct_stack.hex:     file format ihex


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
  40:	0c 94 a6 00 	jmp	0x14c	;  0x14c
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
  7e:	aa 30       	cpi	r26, 0x0A	; 10
  80:	b2 07       	cpc	r27, r18
  82:	e1 f7       	brne	.-8      	;  0x7c
  84:	0e 94 f0 00 	call	0x1e0	;  0x1e0
  88:	0c 94 47 01 	jmp	0x28e	;  0x28e
  8c:	0c 94 00 00 	jmp	0	;  0x0
  90:	fc 01       	movw	r30, r24
  92:	80 81       	ld	r24, Z
  94:	68 0f       	add	r22, r24
  96:	60 83       	st	Z, r22
  98:	81 81       	ldd	r24, Z+1	; 0x01
  9a:	92 81       	ldd	r25, Z+2	; 0x02
  9c:	68 0f       	add	r22, r24
  9e:	79 2f       	mov	r23, r25
  a0:	71 1d       	adc	r23, r1
  a2:	72 83       	std	Z+2, r23	; 0x02
  a4:	61 83       	std	Z+1, r22	; 0x01
  a6:	83 8d       	ldd	r24, Z+27	; 0x1b
  a8:	94 8d       	ldd	r25, Z+28	; 0x1c
  aa:	a5 8d       	ldd	r26, Z+29	; 0x1d
  ac:	b6 8d       	ldd	r27, Z+30	; 0x1e
  ae:	86 0f       	add	r24, r22
  b0:	97 1f       	adc	r25, r23
  b2:	a1 1d       	adc	r26, r1
  b4:	b1 1d       	adc	r27, r1
  b6:	83 8f       	std	Z+27, r24	; 0x1b
  b8:	94 8f       	std	Z+28, r25	; 0x1c
  ba:	a5 8f       	std	Z+29, r26	; 0x1d
  bc:	b6 8f       	std	Z+30, r27	; 0x1e
  be:	87 8d       	ldd	r24, Z+31	; 0x1f
  c0:	92 8d       	ldd	r25, Z+26	; 0x1a
  c2:	89 27       	eor	r24, r25
  c4:	87 8f       	std	Z+31, r24	; 0x1f
  c6:	08 95       	ret
  c8:	1f 93       	push	r17
  ca:	cf 93       	push	r28
  cc:	df 93       	push	r29
  ce:	cd b7       	in	r28, 0x3d	; 61
  d0:	de b7       	in	r29, 0x3e	; 62
  d2:	c0 55       	subi	r28, 0x50	; 80
  d4:	d1 09       	sbc	r29, r1
  d6:	0f b6       	in	r0, 0x3f	; 63
  d8:	f8 94       	cli
  da:	de bf       	out	0x3e, r29	; 62
  dc:	0f be       	out	0x3f, r0	; 63
  de:	cd bf       	out	0x3d, r28	; 61
  e0:	18 2f       	mov	r17, r24
  e2:	68 2f       	mov	r22, r24
  e4:	70 e0       	ldi	r23, 0x00	; 0
  e6:	40 e2       	ldi	r20, 0x20	; 32
  e8:	50 e0       	ldi	r21, 0x00	; 0
  ea:	ce 01       	movw	r24, r28
  ec:	c1 96       	adiw	r24, 0x31	; 49
  ee:	0e 94 40 01 	call	0x280	;  0x280
  f2:	90 e0       	ldi	r25, 0x00	; 0
  f4:	80 e0       	ldi	r24, 0x00	; 0
  f6:	21 2f       	mov	r18, r17
  f8:	28 0f       	add	r18, r24
  fa:	e1 e0       	ldi	r30, 0x01	; 1
  fc:	f0 e0       	ldi	r31, 0x00	; 0
  fe:	ec 0f       	add	r30, r28
 100:	fd 1f       	adc	r31, r29
 102:	e8 0f       	add	r30, r24
 104:	f9 1f       	adc	r31, r25
 106:	20 83       	st	Z, r18
 108:	01 96       	adiw	r24, 0x01	; 1
 10a:	80 33       	cpi	r24, 0x30	; 48
 10c:	91 05       	cpc	r25, r1
 10e:	99 f7       	brne	.-26     	;  0xf6
 110:	6e 81       	ldd	r22, Y+6	; 0x06
 112:	ce 01       	movw	r24, r28
 114:	c1 96       	adiw	r24, 0x31	; 49
 116:	0e 94 48 00 	call	0x90	;  0x90
 11a:	69 a5       	ldd	r22, Y+41	; 0x29
 11c:	ce 01       	movw	r24, r28
 11e:	c1 96       	adiw	r24, 0x31	; 49
 120:	0e 94 48 00 	call	0x90	;  0x90
 124:	88 a9       	ldd	r24, Y+48	; 0x30
 126:	61 96       	adiw	r28, 0x11	; 17
 128:	9f ad       	ldd	r25, Y+63	; 0x3f
 12a:	61 97       	sbiw	r28, 0x11	; 17
 12c:	89 0f       	add	r24, r25
 12e:	2d 96       	adiw	r28, 0x0d	; 13
 130:	9f ad       	ldd	r25, Y+63	; 0x3f
 132:	2d 97       	sbiw	r28, 0x0d	; 13
 134:	89 0f       	add	r24, r25
 136:	c0 5b       	subi	r28, 0xB0	; 176
 138:	df 4f       	sbci	r29, 0xFF	; 255
 13a:	0f b6       	in	r0, 0x3f	; 63
 13c:	f8 94       	cli
 13e:	de bf       	out	0x3e, r29	; 62
 140:	0f be       	out	0x3f, r0	; 63
 142:	cd bf       	out	0x3d, r28	; 61
 144:	df 91       	pop	r29
 146:	cf 91       	pop	r28
 148:	1f 91       	pop	r17
 14a:	08 95       	ret
 14c:	1f 92       	push	r1
 14e:	0f 92       	push	r0
 150:	0f b6       	in	r0, 0x3f	; 63
 152:	0f 92       	push	r0
 154:	11 24       	eor	r1, r1
 156:	2f 93       	push	r18
 158:	3f 93       	push	r19
 15a:	8f 93       	push	r24
 15c:	9f 93       	push	r25
 15e:	af 93       	push	r26
 160:	bf 93       	push	r27
 162:	80 91 06 01 	lds	r24, 0x0106	;  0x800106
 166:	90 91 07 01 	lds	r25, 0x0107	;  0x800107
 16a:	a0 91 08 01 	lds	r26, 0x0108	;  0x800108
 16e:	b0 91 09 01 	lds	r27, 0x0109	;  0x800109
 172:	30 91 05 01 	lds	r19, 0x0105	;  0x800105
 176:	23 e0       	ldi	r18, 0x03	; 3
 178:	23 0f       	add	r18, r19
 17a:	2d 37       	cpi	r18, 0x7D	; 125
 17c:	58 f5       	brcc	.+86     	;  0x1d4
 17e:	01 96       	adiw	r24, 0x01	; 1
 180:	a1 1d       	adc	r26, r1
 182:	b1 1d       	adc	r27, r1
 184:	20 93 05 01 	sts	0x0105, r18	;  0x800105
 188:	80 93 06 01 	sts	0x0106, r24	;  0x800106
 18c:	90 93 07 01 	sts	0x0107, r25	;  0x800107
 190:	a0 93 08 01 	sts	0x0108, r26	;  0x800108
 194:	b0 93 09 01 	sts	0x0109, r27	;  0x800109
 198:	80 91 01 01 	lds	r24, 0x0101	;  0x800101
 19c:	90 91 02 01 	lds	r25, 0x0102	;  0x800102
 1a0:	a0 91 03 01 	lds	r26, 0x0103	;  0x800103
 1a4:	b0 91 04 01 	lds	r27, 0x0104	;  0x800104
 1a8:	01 96       	adiw	r24, 0x01	; 1
 1aa:	a1 1d       	adc	r26, r1
 1ac:	b1 1d       	adc	r27, r1
 1ae:	80 93 01 01 	sts	0x0101, r24	;  0x800101
 1b2:	90 93 02 01 	sts	0x0102, r25	;  0x800102
 1b6:	a0 93 03 01 	sts	0x0103, r26	;  0x800103
 1ba:	b0 93 04 01 	sts	0x0104, r27	;  0x800104
 1be:	bf 91       	pop	r27
 1c0:	af 91       	pop	r26
 1c2:	9f 91       	pop	r25
 1c4:	8f 91       	pop	r24
 1c6:	3f 91       	pop	r19
 1c8:	2f 91       	pop	r18
 1ca:	0f 90       	pop	r0
 1cc:	0f be       	out	0x3f, r0	; 63
 1ce:	0f 90       	pop	r0
 1d0:	1f 90       	pop	r1
 1d2:	18 95       	reti
 1d4:	26 e8       	ldi	r18, 0x86	; 134
 1d6:	23 0f       	add	r18, r19
 1d8:	02 96       	adiw	r24, 0x02	; 2
 1da:	a1 1d       	adc	r26, r1
 1dc:	b1 1d       	adc	r27, r1
 1de:	d2 cf       	rjmp	.-92     	;  0x184
 1e0:	78 94       	sei
 1e2:	84 b5       	in	r24, 0x24	; 36
 1e4:	82 60       	ori	r24, 0x02	; 2
 1e6:	84 bd       	out	0x24, r24	; 36
 1e8:	84 b5       	in	r24, 0x24	; 36
 1ea:	81 60       	ori	r24, 0x01	; 1
 1ec:	84 bd       	out	0x24, r24	; 36
 1ee:	85 b5       	in	r24, 0x25	; 37
 1f0:	82 60       	ori	r24, 0x02	; 2
 1f2:	85 bd       	out	0x25, r24	; 37
 1f4:	85 b5       	in	r24, 0x25	; 37
 1f6:	81 60       	ori	r24, 0x01	; 1
 1f8:	85 bd       	out	0x25, r24	; 37
 1fa:	80 91 6e 00 	lds	r24, 0x006E	;  0x80006e
 1fe:	81 60       	ori	r24, 0x01	; 1
 200:	80 93 6e 00 	sts	0x006E, r24	;  0x80006e
 204:	10 92 81 00 	sts	0x0081, r1	;  0x800081
 208:	80 91 81 00 	lds	r24, 0x0081	;  0x800081
 20c:	82 60       	ori	r24, 0x02	; 2
 20e:	80 93 81 00 	sts	0x0081, r24	;  0x800081
 212:	80 91 81 00 	lds	r24, 0x0081	;  0x800081
 216:	81 60       	ori	r24, 0x01	; 1
 218:	80 93 81 00 	sts	0x0081, r24	;  0x800081
 21c:	80 91 80 00 	lds	r24, 0x0080	;  0x800080
 220:	81 60       	ori	r24, 0x01	; 1
 222:	80 93 80 00 	sts	0x0080, r24	;  0x800080
 226:	80 91 b1 00 	lds	r24, 0x00B1	;  0x8000b1
 22a:	84 60       	ori	r24, 0x04	; 4
 22c:	80 93 b1 00 	sts	0x00B1, r24	;  0x8000b1
 230:	80 91 b0 00 	lds	r24, 0x00B0	;  0x8000b0
 234:	81 60       	ori	r24, 0x01	; 1
 236:	80 93 b0 00 	sts	0x00B0, r24	;  0x8000b0
 23a:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 23e:	84 60       	ori	r24, 0x04	; 4
 240:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 244:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 248:	82 60       	ori	r24, 0x02	; 2
 24a:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 24e:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 252:	81 60       	ori	r24, 0x01	; 1
 254:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 258:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 25c:	80 68       	ori	r24, 0x80	; 128
 25e:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 262:	10 92 c1 00 	sts	0x00C1, r1	;  0x8000c1
 266:	c0 e0       	ldi	r28, 0x00	; 0
 268:	d0 e0       	ldi	r29, 0x00	; 0
 26a:	80 91 00 01 	lds	r24, 0x0100	;  0x800100
 26e:	0e 94 64 00 	call	0xc8	;  0xc8
 272:	80 93 00 01 	sts	0x0100, r24	;  0x800100
 276:	20 97       	sbiw	r28, 0x00	; 0
 278:	c1 f3       	breq	.-16     	;  0x26a
 27a:	0e 94 00 00 	call	0	;  0x0
 27e:	f5 cf       	rjmp	.-22     	;  0x26a
 280:	dc 01       	movw	r26, r24
 282:	01 c0       	rjmp	.+2      	;  0x286
 284:	6d 93       	st	X+, r22
 286:	41 50       	subi	r20, 0x01	; 1
 288:	50 40       	sbci	r21, 0x00	; 0
 28a:	e0 f7       	brcc	.-8      	;  0x284
 28c:	08 95       	ret
 28e:	f8 94       	cli
 290:	ff cf       	rjmp	.-2      	;  0x290
