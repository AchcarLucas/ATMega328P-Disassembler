
interrupts.hex:     file format ihex


Disassembly of section .sec1:

00000000 <.sec1>:
   0:	0c 94 34 00 	jmp	0x68	;  0x68
   4:	0c 94 ab 00 	jmp	0x156	;  0x156
   8:	0c 94 46 00 	jmp	0x8c	;  0x8c
   c:	0c 94 46 00 	jmp	0x8c	;  0x8c
  10:	0c 94 46 00 	jmp	0x8c	;  0x8c
  14:	0c 94 46 00 	jmp	0x8c	;  0x8c
  18:	0c 94 46 00 	jmp	0x8c	;  0x8c
  1c:	0c 94 46 00 	jmp	0x8c	;  0x8c
  20:	0c 94 46 00 	jmp	0x8c	;  0x8c
  24:	0c 94 46 00 	jmp	0x8c	;  0x8c
  28:	0c 94 46 00 	jmp	0x8c	;  0x8c
  2c:	0c 94 92 00 	jmp	0x124	;  0x124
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
  7e:	ac 30       	cpi	r26, 0x0C	; 12
  80:	b2 07       	cpc	r27, r18
  82:	e1 f7       	brne	.-8      	;  0x7c
  84:	0e 94 bc 00 	call	0x178	;  0x178
  88:	0c 94 3e 01 	jmp	0x27c	;  0x27c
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
  a6:	80 91 08 01 	lds	r24, 0x0108	;  0x800108
  aa:	90 91 09 01 	lds	r25, 0x0109	;  0x800109
  ae:	a0 91 0a 01 	lds	r26, 0x010A	;  0x80010a
  b2:	b0 91 0b 01 	lds	r27, 0x010B	;  0x80010b
  b6:	30 91 07 01 	lds	r19, 0x0107	;  0x800107
  ba:	23 e0       	ldi	r18, 0x03	; 3
  bc:	23 0f       	add	r18, r19
  be:	2d 37       	cpi	r18, 0x7D	; 125
  c0:	58 f5       	brcc	.+86     	;  0x118
  c2:	01 96       	adiw	r24, 0x01	; 1
  c4:	a1 1d       	adc	r26, r1
  c6:	b1 1d       	adc	r27, r1
  c8:	20 93 07 01 	sts	0x0107, r18	;  0x800107
  cc:	80 93 08 01 	sts	0x0108, r24	;  0x800108
  d0:	90 93 09 01 	sts	0x0109, r25	;  0x800109
  d4:	a0 93 0a 01 	sts	0x010A, r26	;  0x80010a
  d8:	b0 93 0b 01 	sts	0x010B, r27	;  0x80010b
  dc:	80 91 03 01 	lds	r24, 0x0103	;  0x800103
  e0:	90 91 04 01 	lds	r25, 0x0104	;  0x800104
  e4:	a0 91 05 01 	lds	r26, 0x0105	;  0x800105
  e8:	b0 91 06 01 	lds	r27, 0x0106	;  0x800106
  ec:	01 96       	adiw	r24, 0x01	; 1
  ee:	a1 1d       	adc	r26, r1
  f0:	b1 1d       	adc	r27, r1
  f2:	80 93 03 01 	sts	0x0103, r24	;  0x800103
  f6:	90 93 04 01 	sts	0x0104, r25	;  0x800104
  fa:	a0 93 05 01 	sts	0x0105, r26	;  0x800105
  fe:	b0 93 06 01 	sts	0x0106, r27	;  0x800106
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
 124:	1f 92       	push	r1
 126:	0f 92       	push	r0
 128:	0f b6       	in	r0, 0x3f	; 63
 12a:	0f 92       	push	r0
 12c:	11 24       	eor	r1, r1
 12e:	8f 93       	push	r24
 130:	9f 93       	push	r25
 132:	80 91 01 01 	lds	r24, 0x0101	;  0x800101
 136:	90 91 02 01 	lds	r25, 0x0102	;  0x800102
 13a:	01 96       	adiw	r24, 0x01	; 1
 13c:	90 93 02 01 	sts	0x0102, r25	;  0x800102
 140:	80 93 01 01 	sts	0x0101, r24	;  0x800101
 144:	80 e2       	ldi	r24, 0x20	; 32
 146:	83 b9       	out	0x03, r24	; 3
 148:	9f 91       	pop	r25
 14a:	8f 91       	pop	r24
 14c:	0f 90       	pop	r0
 14e:	0f be       	out	0x3f, r0	; 63
 150:	0f 90       	pop	r0
 152:	1f 90       	pop	r1
 154:	18 95       	reti
 156:	1f 92       	push	r1
 158:	0f 92       	push	r0
 15a:	0f b6       	in	r0, 0x3f	; 63
 15c:	0f 92       	push	r0
 15e:	11 24       	eor	r1, r1
 160:	8f 93       	push	r24
 162:	80 91 00 01 	lds	r24, 0x0100	;  0x800100
 166:	8f 5f       	subi	r24, 0xFF	; 255
 168:	80 93 00 01 	sts	0x0100, r24	;  0x800100
 16c:	8f 91       	pop	r24
 16e:	0f 90       	pop	r0
 170:	0f be       	out	0x3f, r0	; 63
 172:	0f 90       	pop	r0
 174:	1f 90       	pop	r1
 176:	18 95       	reti
 178:	78 94       	sei
 17a:	84 b5       	in	r24, 0x24	; 36
 17c:	82 60       	ori	r24, 0x02	; 2
 17e:	84 bd       	out	0x24, r24	; 36
 180:	84 b5       	in	r24, 0x24	; 36
 182:	81 60       	ori	r24, 0x01	; 1
 184:	84 bd       	out	0x24, r24	; 36
 186:	85 b5       	in	r24, 0x25	; 37
 188:	82 60       	ori	r24, 0x02	; 2
 18a:	85 bd       	out	0x25, r24	; 37
 18c:	85 b5       	in	r24, 0x25	; 37
 18e:	81 60       	ori	r24, 0x01	; 1
 190:	85 bd       	out	0x25, r24	; 37
 192:	80 91 6e 00 	lds	r24, 0x006E	;  0x80006e
 196:	81 60       	ori	r24, 0x01	; 1
 198:	80 93 6e 00 	sts	0x006E, r24	;  0x80006e
 19c:	10 92 81 00 	sts	0x0081, r1	;  0x800081
 1a0:	80 91 81 00 	lds	r24, 0x0081	;  0x800081
 1a4:	82 60       	ori	r24, 0x02	; 2
 1a6:	80 93 81 00 	sts	0x0081, r24	;  0x800081
 1aa:	80 91 81 00 	lds	r24, 0x0081	;  0x800081
 1ae:	81 60       	ori	r24, 0x01	; 1
 1b0:	80 93 81 00 	sts	0x0081, r24	;  0x800081
 1b4:	80 91 80 00 	lds	r24, 0x0080	;  0x800080
 1b8:	81 60       	ori	r24, 0x01	; 1
 1ba:	80 93 80 00 	sts	0x0080, r24	;  0x800080
 1be:	80 91 b1 00 	lds	r24, 0x00B1	;  0x8000b1
 1c2:	84 60       	ori	r24, 0x04	; 4
 1c4:	80 93 b1 00 	sts	0x00B1, r24	;  0x8000b1
 1c8:	80 91 b0 00 	lds	r24, 0x00B0	;  0x8000b0
 1cc:	81 60       	ori	r24, 0x01	; 1
 1ce:	80 93 b0 00 	sts	0x00B0, r24	;  0x8000b0
 1d2:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 1d6:	84 60       	ori	r24, 0x04	; 4
 1d8:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 1dc:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 1e0:	82 60       	ori	r24, 0x02	; 2
 1e2:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 1e6:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 1ea:	81 60       	ori	r24, 0x01	; 1
 1ec:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 1f0:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 1f4:	80 68       	ori	r24, 0x80	; 128
 1f6:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 1fa:	10 92 c1 00 	sts	0x00C1, r1	;  0x8000c1
 1fe:	f8 94       	cli
 200:	25 9a       	sbi	0x04, 5	; 4
 202:	82 e0       	ldi	r24, 0x02	; 2
 204:	80 93 69 00 	sts	0x0069, r24	;  0x800069
 208:	e8 9a       	sbi	0x1d, 0	; 29
 20a:	10 92 80 00 	sts	0x0080, r1	;  0x800080
 20e:	9c e0       	ldi	r25, 0x0C	; 12
 210:	90 93 81 00 	sts	0x0081, r25	;  0x800081
 214:	21 e1       	ldi	r18, 0x11	; 17
 216:	3a e7       	ldi	r19, 0x7A	; 122
 218:	30 93 89 00 	sts	0x0089, r19	;  0x800089
 21c:	20 93 88 00 	sts	0x0088, r18	;  0x800088
 220:	80 93 6f 00 	sts	0x006F, r24	;  0x80006f
 224:	88 e1       	ldi	r24, 0x18	; 24
 226:	9f e0       	ldi	r25, 0x0F	; 15
 228:	0f b6       	in	r0, 0x3f	; 63
 22a:	f8 94       	cli
 22c:	a8 95       	wdr
 22e:	80 93 60 00 	sts	0x0060, r24	;  0x800060
 232:	0f be       	out	0x3f, r0	; 63
 234:	90 93 60 00 	sts	0x0060, r25	;  0x800060
 238:	83 b7       	in	r24, 0x33	; 51
 23a:	81 7f       	andi	r24, 0xF1	; 241
 23c:	83 bf       	out	0x33, r24	; 51
 23e:	78 94       	sei
 240:	c0 e0       	ldi	r28, 0x00	; 0
 242:	d0 e0       	ldi	r29, 0x00	; 0
 244:	a8 95       	wdr
 246:	83 b7       	in	r24, 0x33	; 51
 248:	81 60       	ori	r24, 0x01	; 1
 24a:	83 bf       	out	0x33, r24	; 51
 24c:	88 95       	sleep
 24e:	83 b7       	in	r24, 0x33	; 51
 250:	8e 7f       	andi	r24, 0xFE	; 254
 252:	83 bf       	out	0x33, r24	; 51
 254:	f8 94       	cli
 256:	80 91 01 01 	lds	r24, 0x0101	;  0x800101
 25a:	90 91 02 01 	lds	r25, 0x0102	;  0x800102
 25e:	78 94       	sei
 260:	85 36       	cpi	r24, 0x65	; 101
 262:	91 05       	cpc	r25, r1
 264:	30 f0       	brcs	.+12     	;  0x272
 266:	80 91 00 01 	lds	r24, 0x0100	;  0x800100
 26a:	84 30       	cpi	r24, 0x04	; 4
 26c:	10 f0       	brcs	.+4      	;  0x272
 26e:	10 92 00 01 	sts	0x0100, r1	;  0x800100
 272:	20 97       	sbiw	r28, 0x00	; 0
 274:	39 f3       	breq	.-50     	;  0x244
 276:	0e 94 00 00 	call	0	;  0x0
 27a:	e4 cf       	rjmp	.-56     	;  0x244
 27c:	f8 94       	cli
 27e:	ff cf       	rjmp	.-2      	;  0x27e
