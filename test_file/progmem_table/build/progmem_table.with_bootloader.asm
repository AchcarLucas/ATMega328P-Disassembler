
progmem_table.with_bootloader.hex:     file format ihex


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
