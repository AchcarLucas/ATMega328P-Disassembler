
progmem_table.hex:     file format ihex


Disassembly of section .sec1:

00000000 <.sec1>:
   0:	0c 94 45 00 	jmp	0x8a	;  0x8a
   4:	0c 94 57 00 	jmp	0xae	;  0xae
   8:	0c 94 57 00 	jmp	0xae	;  0xae
   c:	0c 94 57 00 	jmp	0xae	;  0xae
  10:	0c 94 57 00 	jmp	0xae	;  0xae
  14:	0c 94 57 00 	jmp	0xae	;  0xae
  18:	0c 94 57 00 	jmp	0xae	;  0xae
  1c:	0c 94 57 00 	jmp	0xae	;  0xae
  20:	0c 94 57 00 	jmp	0xae	;  0xae
  24:	0c 94 57 00 	jmp	0xae	;  0xae
  28:	0c 94 57 00 	jmp	0xae	;  0xae
  2c:	0c 94 57 00 	jmp	0xae	;  0xae
  30:	0c 94 57 00 	jmp	0xae	;  0xae
  34:	0c 94 57 00 	jmp	0xae	;  0xae
  38:	0c 94 57 00 	jmp	0xae	;  0xae
  3c:	0c 94 57 00 	jmp	0xae	;  0xae
  40:	0c 94 5d 00 	jmp	0xba	;  0xba
  44:	0c 94 57 00 	jmp	0xae	;  0xae
  48:	0c 94 57 00 	jmp	0xae	;  0xae
  4c:	0c 94 57 00 	jmp	0xae	;  0xae
  50:	0c 94 57 00 	jmp	0xae	;  0xae
  54:	0c 94 57 00 	jmp	0xae	;  0xae
  58:	0c 94 57 00 	jmp	0xae	;  0xae
  5c:	0c 94 57 00 	jmp	0xae	;  0xae
  60:	0c 94 57 00 	jmp	0xae	;  0xae
  64:	0c 94 57 00 	jmp	0xae	;  0xae
  68:	4c 45       	sbci	r20, 0x5C	; 92
  6a:	44 20       	and	r4, r4
  6c:	64 65       	ori	r22, 0x54	; 84
  6e:	73 6c       	ori	r23, 0xC3	; 195
  70:	69 67       	ori	r22, 0x79	; 121
  72:	61 64       	ori	r22, 0x41	; 65
  74:	6f 00       	.word	0x006f	; ????
  76:	4c 45       	sbci	r20, 0x5C	; 92
  78:	44 20       	and	r4, r4
  7a:	6c 69       	ori	r22, 0x9C	; 156
  7c:	67 61       	ori	r22, 0x17	; 23
  7e:	64 6f       	ori	r22, 0xF4	; 244
  80:	00 76       	andi	r16, 0x60	; 96
  82:	00 68       	ori	r16, 0x80	; 128
  84:	00 5b       	subi	r16, 0xB0	; 176
  86:	00 59       	subi	r16, 0x90	; 144
  88:	00 00       	nop
  8a:	11 24       	eor	r1, r1
  8c:	1f be       	out	0x3f, r1	; 63
  8e:	cf ef       	ldi	r28, 0xFF	; 255
  90:	d8 e0       	ldi	r29, 0x08	; 8
  92:	de bf       	out	0x3e, r29	; 62
  94:	cd bf       	out	0x3d, r28	; 61
  96:	21 e0       	ldi	r18, 0x01	; 1
  98:	a0 e0       	ldi	r26, 0x00	; 0
  9a:	b1 e0       	ldi	r27, 0x01	; 1
  9c:	01 c0       	rjmp	.+2      	;  0xa0
  9e:	1d 92       	st	X+, r1
  a0:	ab 30       	cpi	r26, 0x0B	; 11
  a2:	b2 07       	cpc	r27, r18
  a4:	e1 f7       	brne	.-8      	;  0x9e
  a6:	0e 94 a7 00 	call	0x14e	;  0x14e
  aa:	0c 94 16 01 	jmp	0x22c	;  0x22c
  ae:	0c 94 00 00 	jmp	0	;  0x0
  b2:	2d 98       	cbi	0x05, 5	; 5
  b4:	08 95       	ret
  b6:	2d 9a       	sbi	0x05, 5	; 5
  b8:	08 95       	ret
  ba:	1f 92       	push	r1
  bc:	0f 92       	push	r0
  be:	0f b6       	in	r0, 0x3f	; 63
  c0:	0f 92       	push	r0
  c2:	11 24       	eor	r1, r1
  c4:	2f 93       	push	r18
  c6:	3f 93       	push	r19
  c8:	8f 93       	push	r24
  ca:	9f 93       	push	r25
  cc:	af 93       	push	r26
  ce:	bf 93       	push	r27
  d0:	80 91 07 01 	lds	r24, 0x0107	;  0x800107
  d4:	90 91 08 01 	lds	r25, 0x0108	;  0x800108
  d8:	a0 91 09 01 	lds	r26, 0x0109	;  0x800109
  dc:	b0 91 0a 01 	lds	r27, 0x010A	;  0x80010a
  e0:	30 91 06 01 	lds	r19, 0x0106	;  0x800106
  e4:	23 e0       	ldi	r18, 0x03	; 3
  e6:	23 0f       	add	r18, r19
  e8:	2d 37       	cpi	r18, 0x7D	; 125
  ea:	58 f5       	brcc	.+86     	;  0x142
  ec:	01 96       	adiw	r24, 0x01	; 1
  ee:	a1 1d       	adc	r26, r1
  f0:	b1 1d       	adc	r27, r1
  f2:	20 93 06 01 	sts	0x0106, r18	;  0x800106
  f6:	80 93 07 01 	sts	0x0107, r24	;  0x800107
  fa:	90 93 08 01 	sts	0x0108, r25	;  0x800108
  fe:	a0 93 09 01 	sts	0x0109, r26	;  0x800109
 102:	b0 93 0a 01 	sts	0x010A, r27	;  0x80010a
 106:	80 91 02 01 	lds	r24, 0x0102	;  0x800102
 10a:	90 91 03 01 	lds	r25, 0x0103	;  0x800103
 10e:	a0 91 04 01 	lds	r26, 0x0104	;  0x800104
 112:	b0 91 05 01 	lds	r27, 0x0105	;  0x800105
 116:	01 96       	adiw	r24, 0x01	; 1
 118:	a1 1d       	adc	r26, r1
 11a:	b1 1d       	adc	r27, r1
 11c:	80 93 02 01 	sts	0x0102, r24	;  0x800102
 120:	90 93 03 01 	sts	0x0103, r25	;  0x800103
 124:	a0 93 04 01 	sts	0x0104, r26	;  0x800104
 128:	b0 93 05 01 	sts	0x0105, r27	;  0x800105
 12c:	bf 91       	pop	r27
 12e:	af 91       	pop	r26
 130:	9f 91       	pop	r25
 132:	8f 91       	pop	r24
 134:	3f 91       	pop	r19
 136:	2f 91       	pop	r18
 138:	0f 90       	pop	r0
 13a:	0f be       	out	0x3f, r0	; 63
 13c:	0f 90       	pop	r0
 13e:	1f 90       	pop	r1
 140:	18 95       	reti
 142:	26 e8       	ldi	r18, 0x86	; 134
 144:	23 0f       	add	r18, r19
 146:	02 96       	adiw	r24, 0x02	; 2
 148:	a1 1d       	adc	r26, r1
 14a:	b1 1d       	adc	r27, r1
 14c:	d2 cf       	rjmp	.-92     	;  0xf2
 14e:	78 94       	sei
 150:	84 b5       	in	r24, 0x24	; 36
 152:	82 60       	ori	r24, 0x02	; 2
 154:	84 bd       	out	0x24, r24	; 36
 156:	84 b5       	in	r24, 0x24	; 36
 158:	81 60       	ori	r24, 0x01	; 1
 15a:	84 bd       	out	0x24, r24	; 36
 15c:	85 b5       	in	r24, 0x25	; 37
 15e:	82 60       	ori	r24, 0x02	; 2
 160:	85 bd       	out	0x25, r24	; 37
 162:	85 b5       	in	r24, 0x25	; 37
 164:	81 60       	ori	r24, 0x01	; 1
 166:	85 bd       	out	0x25, r24	; 37
 168:	80 91 6e 00 	lds	r24, 0x006E	;  0x80006e
 16c:	81 60       	ori	r24, 0x01	; 1
 16e:	80 93 6e 00 	sts	0x006E, r24	;  0x80006e
 172:	10 92 81 00 	sts	0x0081, r1	;  0x800081
 176:	80 91 81 00 	lds	r24, 0x0081	;  0x800081
 17a:	82 60       	ori	r24, 0x02	; 2
 17c:	80 93 81 00 	sts	0x0081, r24	;  0x800081
 180:	80 91 81 00 	lds	r24, 0x0081	;  0x800081
 184:	81 60       	ori	r24, 0x01	; 1
 186:	80 93 81 00 	sts	0x0081, r24	;  0x800081
 18a:	80 91 80 00 	lds	r24, 0x0080	;  0x800080
 18e:	81 60       	ori	r24, 0x01	; 1
 190:	80 93 80 00 	sts	0x0080, r24	;  0x800080
 194:	80 91 b1 00 	lds	r24, 0x00B1	;  0x8000b1
 198:	84 60       	ori	r24, 0x04	; 4
 19a:	80 93 b1 00 	sts	0x00B1, r24	;  0x8000b1
 19e:	80 91 b0 00 	lds	r24, 0x00B0	;  0x8000b0
 1a2:	81 60       	ori	r24, 0x01	; 1
 1a4:	80 93 b0 00 	sts	0x00B0, r24	;  0x8000b0
 1a8:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 1ac:	84 60       	ori	r24, 0x04	; 4
 1ae:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 1b2:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 1b6:	82 60       	ori	r24, 0x02	; 2
 1b8:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 1bc:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 1c0:	81 60       	ori	r24, 0x01	; 1
 1c2:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 1c6:	80 91 7a 00 	lds	r24, 0x007A	;  0x80007a
 1ca:	80 68       	ori	r24, 0x80	; 128
 1cc:	80 93 7a 00 	sts	0x007A, r24	;  0x80007a
 1d0:	10 92 c1 00 	sts	0x00C1, r1	;  0x8000c1
 1d4:	25 9a       	sbi	0x04, 5	; 4
 1d6:	90 e0       	ldi	r25, 0x00	; 0
 1d8:	e9 2e       	mov	r14, r25
 1da:	90 e0       	ldi	r25, 0x00	; 0
 1dc:	f9 2e       	mov	r15, r25
 1de:	80 91 01 01 	lds	r24, 0x0101	;  0x800101
 1e2:	08 2f       	mov	r16, r24
 1e4:	01 70       	andi	r16, 0x01	; 1
 1e6:	10 e0       	ldi	r17, 0x00	; 0
 1e8:	e8 01       	movw	r28, r16
 1ea:	cc 0f       	add	r28, r28
 1ec:	dd 1f       	adc	r29, r29
 1ee:	fe 01       	movw	r30, r28
 1f0:	eb 57       	subi	r30, 0x7B	; 123
 1f2:	ff 4f       	sbci	r31, 0xFF	; 255
 1f4:	85 91       	lpm	r24, Z+
 1f6:	94 91       	lpm	r25, Z
 1f8:	fc 01       	movw	r30, r24
 1fa:	09 95       	icall
 1fc:	fe 01       	movw	r30, r28
 1fe:	ef 57       	subi	r30, 0x7F	; 127
 200:	ff 4f       	sbci	r31, 0xFF	; 255
 202:	85 91       	lpm	r24, Z+
 204:	94 91       	lpm	r25, Z
 206:	fc 01       	movw	r30, r24
 208:	84 91       	lpm	r24, Z
 20a:	31 96       	adiw	r30, 0x01	; 1
 20c:	88 23       	and	r24, r24
 20e:	19 f0       	breq	.+6      	;  0x216
 210:	80 93 00 01 	sts	0x0100, r24	;  0x800100
 214:	f9 cf       	rjmp	.-14     	;  0x208
 216:	80 91 01 01 	lds	r24, 0x0101	;  0x800101
 21a:	8f 5f       	subi	r24, 0xFF	; 255
 21c:	80 93 01 01 	sts	0x0101, r24	;  0x800101
 220:	e1 14       	cp	r14, r1
 222:	f1 04       	cpc	r15, r1
 224:	e1 f2       	breq	.-72     	;  0x1de
 226:	0e 94 00 00 	call	0	;  0x0
 22a:	d9 cf       	rjmp	.-78     	;  0x1de
 22c:	f8 94       	cli
 22e:	ff cf       	rjmp	.-2      	;  0x22e
