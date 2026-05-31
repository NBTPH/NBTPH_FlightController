
build/FC_attempt2.elf:     file format elf32-littlearm


Disassembly of section .text:

080001a0 <__do_global_dtors_aux>:
 80001a0:	b510      	push	{r4, lr}
 80001a2:	4c05      	ldr	r4, [pc, #20]	; (80001b8 <__do_global_dtors_aux+0x18>)
 80001a4:	7823      	ldrb	r3, [r4, #0]
 80001a6:	b933      	cbnz	r3, 80001b6 <__do_global_dtors_aux+0x16>
 80001a8:	4b04      	ldr	r3, [pc, #16]	; (80001bc <__do_global_dtors_aux+0x1c>)
 80001aa:	b113      	cbz	r3, 80001b2 <__do_global_dtors_aux+0x12>
 80001ac:	4804      	ldr	r0, [pc, #16]	; (80001c0 <__do_global_dtors_aux+0x20>)
 80001ae:	f3af 8000 	nop.w
 80001b2:	2301      	movs	r3, #1
 80001b4:	7023      	strb	r3, [r4, #0]
 80001b6:	bd10      	pop	{r4, pc}
 80001b8:	20000220 	.word	0x20000220
 80001bc:	00000000 	.word	0x00000000
 80001c0:	0800a680 	.word	0x0800a680

080001c4 <frame_dummy>:
 80001c4:	b508      	push	{r3, lr}
 80001c6:	4b03      	ldr	r3, [pc, #12]	; (80001d4 <frame_dummy+0x10>)
 80001c8:	b11b      	cbz	r3, 80001d2 <frame_dummy+0xe>
 80001ca:	4903      	ldr	r1, [pc, #12]	; (80001d8 <frame_dummy+0x14>)
 80001cc:	4803      	ldr	r0, [pc, #12]	; (80001dc <frame_dummy+0x18>)
 80001ce:	f3af 8000 	nop.w
 80001d2:	bd08      	pop	{r3, pc}
 80001d4:	00000000 	.word	0x00000000
 80001d8:	20000224 	.word	0x20000224
 80001dc:	0800a680 	.word	0x0800a680

080001e0 <strlen>:
 80001e0:	4603      	mov	r3, r0
 80001e2:	f813 2b01 	ldrb.w	r2, [r3], #1
 80001e6:	2a00      	cmp	r2, #0
 80001e8:	d1fb      	bne.n	80001e2 <strlen+0x2>
 80001ea:	1a18      	subs	r0, r3, r0
 80001ec:	3801      	subs	r0, #1
 80001ee:	4770      	bx	lr

080001f0 <memchr>:
 80001f0:	f001 01ff 	and.w	r1, r1, #255	; 0xff
 80001f4:	2a10      	cmp	r2, #16
 80001f6:	db2b      	blt.n	8000250 <memchr+0x60>
 80001f8:	f010 0f07 	tst.w	r0, #7
 80001fc:	d008      	beq.n	8000210 <memchr+0x20>
 80001fe:	f810 3b01 	ldrb.w	r3, [r0], #1
 8000202:	3a01      	subs	r2, #1
 8000204:	428b      	cmp	r3, r1
 8000206:	d02d      	beq.n	8000264 <memchr+0x74>
 8000208:	f010 0f07 	tst.w	r0, #7
 800020c:	b342      	cbz	r2, 8000260 <memchr+0x70>
 800020e:	d1f6      	bne.n	80001fe <memchr+0xe>
 8000210:	b4f0      	push	{r4, r5, r6, r7}
 8000212:	ea41 2101 	orr.w	r1, r1, r1, lsl #8
 8000216:	ea41 4101 	orr.w	r1, r1, r1, lsl #16
 800021a:	f022 0407 	bic.w	r4, r2, #7
 800021e:	f07f 0700 	mvns.w	r7, #0
 8000222:	2300      	movs	r3, #0
 8000224:	e8f0 5602 	ldrd	r5, r6, [r0], #8
 8000228:	3c08      	subs	r4, #8
 800022a:	ea85 0501 	eor.w	r5, r5, r1
 800022e:	ea86 0601 	eor.w	r6, r6, r1
 8000232:	fa85 f547 	uadd8	r5, r5, r7
 8000236:	faa3 f587 	sel	r5, r3, r7
 800023a:	fa86 f647 	uadd8	r6, r6, r7
 800023e:	faa5 f687 	sel	r6, r5, r7
 8000242:	b98e      	cbnz	r6, 8000268 <memchr+0x78>
 8000244:	d1ee      	bne.n	8000224 <memchr+0x34>
 8000246:	bcf0      	pop	{r4, r5, r6, r7}
 8000248:	f001 01ff 	and.w	r1, r1, #255	; 0xff
 800024c:	f002 0207 	and.w	r2, r2, #7
 8000250:	b132      	cbz	r2, 8000260 <memchr+0x70>
 8000252:	f810 3b01 	ldrb.w	r3, [r0], #1
 8000256:	3a01      	subs	r2, #1
 8000258:	ea83 0301 	eor.w	r3, r3, r1
 800025c:	b113      	cbz	r3, 8000264 <memchr+0x74>
 800025e:	d1f8      	bne.n	8000252 <memchr+0x62>
 8000260:	2000      	movs	r0, #0
 8000262:	4770      	bx	lr
 8000264:	3801      	subs	r0, #1
 8000266:	4770      	bx	lr
 8000268:	2d00      	cmp	r5, #0
 800026a:	bf06      	itte	eq
 800026c:	4635      	moveq	r5, r6
 800026e:	3803      	subeq	r0, #3
 8000270:	3807      	subne	r0, #7
 8000272:	f015 0f01 	tst.w	r5, #1
 8000276:	d107      	bne.n	8000288 <memchr+0x98>
 8000278:	3001      	adds	r0, #1
 800027a:	f415 7f80 	tst.w	r5, #256	; 0x100
 800027e:	bf02      	ittt	eq
 8000280:	3001      	addeq	r0, #1
 8000282:	f415 3fc0 	tsteq.w	r5, #98304	; 0x18000
 8000286:	3001      	addeq	r0, #1
 8000288:	bcf0      	pop	{r4, r5, r6, r7}
 800028a:	3801      	subs	r0, #1
 800028c:	4770      	bx	lr
 800028e:	bf00      	nop

08000290 <__aeabi_drsub>:
 8000290:	f081 4100 	eor.w	r1, r1, #2147483648	; 0x80000000
 8000294:	e002      	b.n	800029c <__adddf3>
 8000296:	bf00      	nop

08000298 <__aeabi_dsub>:
 8000298:	f083 4300 	eor.w	r3, r3, #2147483648	; 0x80000000

0800029c <__adddf3>:
 800029c:	b530      	push	{r4, r5, lr}
 800029e:	ea4f 0441 	mov.w	r4, r1, lsl #1
 80002a2:	ea4f 0543 	mov.w	r5, r3, lsl #1
 80002a6:	ea94 0f05 	teq	r4, r5
 80002aa:	bf08      	it	eq
 80002ac:	ea90 0f02 	teqeq	r0, r2
 80002b0:	bf1f      	itttt	ne
 80002b2:	ea54 0c00 	orrsne.w	ip, r4, r0
 80002b6:	ea55 0c02 	orrsne.w	ip, r5, r2
 80002ba:	ea7f 5c64 	mvnsne.w	ip, r4, asr #21
 80002be:	ea7f 5c65 	mvnsne.w	ip, r5, asr #21
 80002c2:	f000 80e2 	beq.w	800048a <__adddf3+0x1ee>
 80002c6:	ea4f 5454 	mov.w	r4, r4, lsr #21
 80002ca:	ebd4 5555 	rsbs	r5, r4, r5, lsr #21
 80002ce:	bfb8      	it	lt
 80002d0:	426d      	neglt	r5, r5
 80002d2:	dd0c      	ble.n	80002ee <__adddf3+0x52>
 80002d4:	442c      	add	r4, r5
 80002d6:	ea80 0202 	eor.w	r2, r0, r2
 80002da:	ea81 0303 	eor.w	r3, r1, r3
 80002de:	ea82 0000 	eor.w	r0, r2, r0
 80002e2:	ea83 0101 	eor.w	r1, r3, r1
 80002e6:	ea80 0202 	eor.w	r2, r0, r2
 80002ea:	ea81 0303 	eor.w	r3, r1, r3
 80002ee:	2d36      	cmp	r5, #54	; 0x36
 80002f0:	bf88      	it	hi
 80002f2:	bd30      	pophi	{r4, r5, pc}
 80002f4:	f011 4f00 	tst.w	r1, #2147483648	; 0x80000000
 80002f8:	ea4f 3101 	mov.w	r1, r1, lsl #12
 80002fc:	f44f 1c80 	mov.w	ip, #1048576	; 0x100000
 8000300:	ea4c 3111 	orr.w	r1, ip, r1, lsr #12
 8000304:	d002      	beq.n	800030c <__adddf3+0x70>
 8000306:	4240      	negs	r0, r0
 8000308:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
 800030c:	f013 4f00 	tst.w	r3, #2147483648	; 0x80000000
 8000310:	ea4f 3303 	mov.w	r3, r3, lsl #12
 8000314:	ea4c 3313 	orr.w	r3, ip, r3, lsr #12
 8000318:	d002      	beq.n	8000320 <__adddf3+0x84>
 800031a:	4252      	negs	r2, r2
 800031c:	eb63 0343 	sbc.w	r3, r3, r3, lsl #1
 8000320:	ea94 0f05 	teq	r4, r5
 8000324:	f000 80a7 	beq.w	8000476 <__adddf3+0x1da>
 8000328:	f1a4 0401 	sub.w	r4, r4, #1
 800032c:	f1d5 0e20 	rsbs	lr, r5, #32
 8000330:	db0d      	blt.n	800034e <__adddf3+0xb2>
 8000332:	fa02 fc0e 	lsl.w	ip, r2, lr
 8000336:	fa22 f205 	lsr.w	r2, r2, r5
 800033a:	1880      	adds	r0, r0, r2
 800033c:	f141 0100 	adc.w	r1, r1, #0
 8000340:	fa03 f20e 	lsl.w	r2, r3, lr
 8000344:	1880      	adds	r0, r0, r2
 8000346:	fa43 f305 	asr.w	r3, r3, r5
 800034a:	4159      	adcs	r1, r3
 800034c:	e00e      	b.n	800036c <__adddf3+0xd0>
 800034e:	f1a5 0520 	sub.w	r5, r5, #32
 8000352:	f10e 0e20 	add.w	lr, lr, #32
 8000356:	2a01      	cmp	r2, #1
 8000358:	fa03 fc0e 	lsl.w	ip, r3, lr
 800035c:	bf28      	it	cs
 800035e:	f04c 0c02 	orrcs.w	ip, ip, #2
 8000362:	fa43 f305 	asr.w	r3, r3, r5
 8000366:	18c0      	adds	r0, r0, r3
 8000368:	eb51 71e3 	adcs.w	r1, r1, r3, asr #31
 800036c:	f001 4500 	and.w	r5, r1, #2147483648	; 0x80000000
 8000370:	d507      	bpl.n	8000382 <__adddf3+0xe6>
 8000372:	f04f 0e00 	mov.w	lr, #0
 8000376:	f1dc 0c00 	rsbs	ip, ip, #0
 800037a:	eb7e 0000 	sbcs.w	r0, lr, r0
 800037e:	eb6e 0101 	sbc.w	r1, lr, r1
 8000382:	f5b1 1f80 	cmp.w	r1, #1048576	; 0x100000
 8000386:	d31b      	bcc.n	80003c0 <__adddf3+0x124>
 8000388:	f5b1 1f00 	cmp.w	r1, #2097152	; 0x200000
 800038c:	d30c      	bcc.n	80003a8 <__adddf3+0x10c>
 800038e:	0849      	lsrs	r1, r1, #1
 8000390:	ea5f 0030 	movs.w	r0, r0, rrx
 8000394:	ea4f 0c3c 	mov.w	ip, ip, rrx
 8000398:	f104 0401 	add.w	r4, r4, #1
 800039c:	ea4f 5244 	mov.w	r2, r4, lsl #21
 80003a0:	f512 0f80 	cmn.w	r2, #4194304	; 0x400000
 80003a4:	f080 809a 	bcs.w	80004dc <__adddf3+0x240>
 80003a8:	f1bc 4f00 	cmp.w	ip, #2147483648	; 0x80000000
 80003ac:	bf08      	it	eq
 80003ae:	ea5f 0c50 	movseq.w	ip, r0, lsr #1
 80003b2:	f150 0000 	adcs.w	r0, r0, #0
 80003b6:	eb41 5104 	adc.w	r1, r1, r4, lsl #20
 80003ba:	ea41 0105 	orr.w	r1, r1, r5
 80003be:	bd30      	pop	{r4, r5, pc}
 80003c0:	ea5f 0c4c 	movs.w	ip, ip, lsl #1
 80003c4:	4140      	adcs	r0, r0
 80003c6:	eb41 0101 	adc.w	r1, r1, r1
 80003ca:	3c01      	subs	r4, #1
 80003cc:	bf28      	it	cs
 80003ce:	f5b1 1f80 	cmpcs.w	r1, #1048576	; 0x100000
 80003d2:	d2e9      	bcs.n	80003a8 <__adddf3+0x10c>
 80003d4:	f091 0f00 	teq	r1, #0
 80003d8:	bf04      	itt	eq
 80003da:	4601      	moveq	r1, r0
 80003dc:	2000      	moveq	r0, #0
 80003de:	fab1 f381 	clz	r3, r1
 80003e2:	bf08      	it	eq
 80003e4:	3320      	addeq	r3, #32
 80003e6:	f1a3 030b 	sub.w	r3, r3, #11
 80003ea:	f1b3 0220 	subs.w	r2, r3, #32
 80003ee:	da0c      	bge.n	800040a <__adddf3+0x16e>
 80003f0:	320c      	adds	r2, #12
 80003f2:	dd08      	ble.n	8000406 <__adddf3+0x16a>
 80003f4:	f102 0c14 	add.w	ip, r2, #20
 80003f8:	f1c2 020c 	rsb	r2, r2, #12
 80003fc:	fa01 f00c 	lsl.w	r0, r1, ip
 8000400:	fa21 f102 	lsr.w	r1, r1, r2
 8000404:	e00c      	b.n	8000420 <__adddf3+0x184>
 8000406:	f102 0214 	add.w	r2, r2, #20
 800040a:	bfd8      	it	le
 800040c:	f1c2 0c20 	rsble	ip, r2, #32
 8000410:	fa01 f102 	lsl.w	r1, r1, r2
 8000414:	fa20 fc0c 	lsr.w	ip, r0, ip
 8000418:	bfdc      	itt	le
 800041a:	ea41 010c 	orrle.w	r1, r1, ip
 800041e:	4090      	lslle	r0, r2
 8000420:	1ae4      	subs	r4, r4, r3
 8000422:	bfa2      	ittt	ge
 8000424:	eb01 5104 	addge.w	r1, r1, r4, lsl #20
 8000428:	4329      	orrge	r1, r5
 800042a:	bd30      	popge	{r4, r5, pc}
 800042c:	ea6f 0404 	mvn.w	r4, r4
 8000430:	3c1f      	subs	r4, #31
 8000432:	da1c      	bge.n	800046e <__adddf3+0x1d2>
 8000434:	340c      	adds	r4, #12
 8000436:	dc0e      	bgt.n	8000456 <__adddf3+0x1ba>
 8000438:	f104 0414 	add.w	r4, r4, #20
 800043c:	f1c4 0220 	rsb	r2, r4, #32
 8000440:	fa20 f004 	lsr.w	r0, r0, r4
 8000444:	fa01 f302 	lsl.w	r3, r1, r2
 8000448:	ea40 0003 	orr.w	r0, r0, r3
 800044c:	fa21 f304 	lsr.w	r3, r1, r4
 8000450:	ea45 0103 	orr.w	r1, r5, r3
 8000454:	bd30      	pop	{r4, r5, pc}
 8000456:	f1c4 040c 	rsb	r4, r4, #12
 800045a:	f1c4 0220 	rsb	r2, r4, #32
 800045e:	fa20 f002 	lsr.w	r0, r0, r2
 8000462:	fa01 f304 	lsl.w	r3, r1, r4
 8000466:	ea40 0003 	orr.w	r0, r0, r3
 800046a:	4629      	mov	r1, r5
 800046c:	bd30      	pop	{r4, r5, pc}
 800046e:	fa21 f004 	lsr.w	r0, r1, r4
 8000472:	4629      	mov	r1, r5
 8000474:	bd30      	pop	{r4, r5, pc}
 8000476:	f094 0f00 	teq	r4, #0
 800047a:	f483 1380 	eor.w	r3, r3, #1048576	; 0x100000
 800047e:	bf06      	itte	eq
 8000480:	f481 1180 	eoreq.w	r1, r1, #1048576	; 0x100000
 8000484:	3401      	addeq	r4, #1
 8000486:	3d01      	subne	r5, #1
 8000488:	e74e      	b.n	8000328 <__adddf3+0x8c>
 800048a:	ea7f 5c64 	mvns.w	ip, r4, asr #21
 800048e:	bf18      	it	ne
 8000490:	ea7f 5c65 	mvnsne.w	ip, r5, asr #21
 8000494:	d029      	beq.n	80004ea <__adddf3+0x24e>
 8000496:	ea94 0f05 	teq	r4, r5
 800049a:	bf08      	it	eq
 800049c:	ea90 0f02 	teqeq	r0, r2
 80004a0:	d005      	beq.n	80004ae <__adddf3+0x212>
 80004a2:	ea54 0c00 	orrs.w	ip, r4, r0
 80004a6:	bf04      	itt	eq
 80004a8:	4619      	moveq	r1, r3
 80004aa:	4610      	moveq	r0, r2
 80004ac:	bd30      	pop	{r4, r5, pc}
 80004ae:	ea91 0f03 	teq	r1, r3
 80004b2:	bf1e      	ittt	ne
 80004b4:	2100      	movne	r1, #0
 80004b6:	2000      	movne	r0, #0
 80004b8:	bd30      	popne	{r4, r5, pc}
 80004ba:	ea5f 5c54 	movs.w	ip, r4, lsr #21
 80004be:	d105      	bne.n	80004cc <__adddf3+0x230>
 80004c0:	0040      	lsls	r0, r0, #1
 80004c2:	4149      	adcs	r1, r1
 80004c4:	bf28      	it	cs
 80004c6:	f041 4100 	orrcs.w	r1, r1, #2147483648	; 0x80000000
 80004ca:	bd30      	pop	{r4, r5, pc}
 80004cc:	f514 0480 	adds.w	r4, r4, #4194304	; 0x400000
 80004d0:	bf3c      	itt	cc
 80004d2:	f501 1180 	addcc.w	r1, r1, #1048576	; 0x100000
 80004d6:	bd30      	popcc	{r4, r5, pc}
 80004d8:	f001 4500 	and.w	r5, r1, #2147483648	; 0x80000000
 80004dc:	f045 41fe 	orr.w	r1, r5, #2130706432	; 0x7f000000
 80004e0:	f441 0170 	orr.w	r1, r1, #15728640	; 0xf00000
 80004e4:	f04f 0000 	mov.w	r0, #0
 80004e8:	bd30      	pop	{r4, r5, pc}
 80004ea:	ea7f 5c64 	mvns.w	ip, r4, asr #21
 80004ee:	bf1a      	itte	ne
 80004f0:	4619      	movne	r1, r3
 80004f2:	4610      	movne	r0, r2
 80004f4:	ea7f 5c65 	mvnseq.w	ip, r5, asr #21
 80004f8:	bf1c      	itt	ne
 80004fa:	460b      	movne	r3, r1
 80004fc:	4602      	movne	r2, r0
 80004fe:	ea50 3401 	orrs.w	r4, r0, r1, lsl #12
 8000502:	bf06      	itte	eq
 8000504:	ea52 3503 	orrseq.w	r5, r2, r3, lsl #12
 8000508:	ea91 0f03 	teqeq	r1, r3
 800050c:	f441 2100 	orrne.w	r1, r1, #524288	; 0x80000
 8000510:	bd30      	pop	{r4, r5, pc}
 8000512:	bf00      	nop

08000514 <__aeabi_ui2d>:
 8000514:	f090 0f00 	teq	r0, #0
 8000518:	bf04      	itt	eq
 800051a:	2100      	moveq	r1, #0
 800051c:	4770      	bxeq	lr
 800051e:	b530      	push	{r4, r5, lr}
 8000520:	f44f 6480 	mov.w	r4, #1024	; 0x400
 8000524:	f104 0432 	add.w	r4, r4, #50	; 0x32
 8000528:	f04f 0500 	mov.w	r5, #0
 800052c:	f04f 0100 	mov.w	r1, #0
 8000530:	e750      	b.n	80003d4 <__adddf3+0x138>
 8000532:	bf00      	nop

08000534 <__aeabi_i2d>:
 8000534:	f090 0f00 	teq	r0, #0
 8000538:	bf04      	itt	eq
 800053a:	2100      	moveq	r1, #0
 800053c:	4770      	bxeq	lr
 800053e:	b530      	push	{r4, r5, lr}
 8000540:	f44f 6480 	mov.w	r4, #1024	; 0x400
 8000544:	f104 0432 	add.w	r4, r4, #50	; 0x32
 8000548:	f010 4500 	ands.w	r5, r0, #2147483648	; 0x80000000
 800054c:	bf48      	it	mi
 800054e:	4240      	negmi	r0, r0
 8000550:	f04f 0100 	mov.w	r1, #0
 8000554:	e73e      	b.n	80003d4 <__adddf3+0x138>
 8000556:	bf00      	nop

08000558 <__aeabi_f2d>:
 8000558:	0042      	lsls	r2, r0, #1
 800055a:	ea4f 01e2 	mov.w	r1, r2, asr #3
 800055e:	ea4f 0131 	mov.w	r1, r1, rrx
 8000562:	ea4f 7002 	mov.w	r0, r2, lsl #28
 8000566:	bf1f      	itttt	ne
 8000568:	f012 437f 	andsne.w	r3, r2, #4278190080	; 0xff000000
 800056c:	f093 4f7f 	teqne	r3, #4278190080	; 0xff000000
 8000570:	f081 5160 	eorne.w	r1, r1, #939524096	; 0x38000000
 8000574:	4770      	bxne	lr
 8000576:	f032 427f 	bics.w	r2, r2, #4278190080	; 0xff000000
 800057a:	bf08      	it	eq
 800057c:	4770      	bxeq	lr
 800057e:	f093 4f7f 	teq	r3, #4278190080	; 0xff000000
 8000582:	bf04      	itt	eq
 8000584:	f441 2100 	orreq.w	r1, r1, #524288	; 0x80000
 8000588:	4770      	bxeq	lr
 800058a:	b530      	push	{r4, r5, lr}
 800058c:	f44f 7460 	mov.w	r4, #896	; 0x380
 8000590:	f001 4500 	and.w	r5, r1, #2147483648	; 0x80000000
 8000594:	f021 4100 	bic.w	r1, r1, #2147483648	; 0x80000000
 8000598:	e71c      	b.n	80003d4 <__adddf3+0x138>
 800059a:	bf00      	nop

0800059c <__aeabi_ul2d>:
 800059c:	ea50 0201 	orrs.w	r2, r0, r1
 80005a0:	bf08      	it	eq
 80005a2:	4770      	bxeq	lr
 80005a4:	b530      	push	{r4, r5, lr}
 80005a6:	f04f 0500 	mov.w	r5, #0
 80005aa:	e00a      	b.n	80005c2 <__aeabi_l2d+0x16>

080005ac <__aeabi_l2d>:
 80005ac:	ea50 0201 	orrs.w	r2, r0, r1
 80005b0:	bf08      	it	eq
 80005b2:	4770      	bxeq	lr
 80005b4:	b530      	push	{r4, r5, lr}
 80005b6:	f011 4500 	ands.w	r5, r1, #2147483648	; 0x80000000
 80005ba:	d502      	bpl.n	80005c2 <__aeabi_l2d+0x16>
 80005bc:	4240      	negs	r0, r0
 80005be:	eb61 0141 	sbc.w	r1, r1, r1, lsl #1
 80005c2:	f44f 6480 	mov.w	r4, #1024	; 0x400
 80005c6:	f104 0432 	add.w	r4, r4, #50	; 0x32
 80005ca:	ea5f 5c91 	movs.w	ip, r1, lsr #22
 80005ce:	f43f aed8 	beq.w	8000382 <__adddf3+0xe6>
 80005d2:	f04f 0203 	mov.w	r2, #3
 80005d6:	ea5f 0cdc 	movs.w	ip, ip, lsr #3
 80005da:	bf18      	it	ne
 80005dc:	3203      	addne	r2, #3
 80005de:	ea5f 0cdc 	movs.w	ip, ip, lsr #3
 80005e2:	bf18      	it	ne
 80005e4:	3203      	addne	r2, #3
 80005e6:	eb02 02dc 	add.w	r2, r2, ip, lsr #3
 80005ea:	f1c2 0320 	rsb	r3, r2, #32
 80005ee:	fa00 fc03 	lsl.w	ip, r0, r3
 80005f2:	fa20 f002 	lsr.w	r0, r0, r2
 80005f6:	fa01 fe03 	lsl.w	lr, r1, r3
 80005fa:	ea40 000e 	orr.w	r0, r0, lr
 80005fe:	fa21 f102 	lsr.w	r1, r1, r2
 8000602:	4414      	add	r4, r2
 8000604:	e6bd      	b.n	8000382 <__adddf3+0xe6>
 8000606:	bf00      	nop

08000608 <__aeabi_dmul>:
 8000608:	b570      	push	{r4, r5, r6, lr}
 800060a:	f04f 0cff 	mov.w	ip, #255	; 0xff
 800060e:	f44c 6ce0 	orr.w	ip, ip, #1792	; 0x700
 8000612:	ea1c 5411 	ands.w	r4, ip, r1, lsr #20
 8000616:	bf1d      	ittte	ne
 8000618:	ea1c 5513 	andsne.w	r5, ip, r3, lsr #20
 800061c:	ea94 0f0c 	teqne	r4, ip
 8000620:	ea95 0f0c 	teqne	r5, ip
 8000624:	f000 f8de 	bleq	80007e4 <__aeabi_dmul+0x1dc>
 8000628:	442c      	add	r4, r5
 800062a:	ea81 0603 	eor.w	r6, r1, r3
 800062e:	ea21 514c 	bic.w	r1, r1, ip, lsl #21
 8000632:	ea23 534c 	bic.w	r3, r3, ip, lsl #21
 8000636:	ea50 3501 	orrs.w	r5, r0, r1, lsl #12
 800063a:	bf18      	it	ne
 800063c:	ea52 3503 	orrsne.w	r5, r2, r3, lsl #12
 8000640:	f441 1180 	orr.w	r1, r1, #1048576	; 0x100000
 8000644:	f443 1380 	orr.w	r3, r3, #1048576	; 0x100000
 8000648:	d038      	beq.n	80006bc <__aeabi_dmul+0xb4>
 800064a:	fba0 ce02 	umull	ip, lr, r0, r2
 800064e:	f04f 0500 	mov.w	r5, #0
 8000652:	fbe1 e502 	umlal	lr, r5, r1, r2
 8000656:	f006 4200 	and.w	r2, r6, #2147483648	; 0x80000000
 800065a:	fbe0 e503 	umlal	lr, r5, r0, r3
 800065e:	f04f 0600 	mov.w	r6, #0
 8000662:	fbe1 5603 	umlal	r5, r6, r1, r3
 8000666:	f09c 0f00 	teq	ip, #0
 800066a:	bf18      	it	ne
 800066c:	f04e 0e01 	orrne.w	lr, lr, #1
 8000670:	f1a4 04ff 	sub.w	r4, r4, #255	; 0xff
 8000674:	f5b6 7f00 	cmp.w	r6, #512	; 0x200
 8000678:	f564 7440 	sbc.w	r4, r4, #768	; 0x300
 800067c:	d204      	bcs.n	8000688 <__aeabi_dmul+0x80>
 800067e:	ea5f 0e4e 	movs.w	lr, lr, lsl #1
 8000682:	416d      	adcs	r5, r5
 8000684:	eb46 0606 	adc.w	r6, r6, r6
 8000688:	ea42 21c6 	orr.w	r1, r2, r6, lsl #11
 800068c:	ea41 5155 	orr.w	r1, r1, r5, lsr #21
 8000690:	ea4f 20c5 	mov.w	r0, r5, lsl #11
 8000694:	ea40 505e 	orr.w	r0, r0, lr, lsr #21
 8000698:	ea4f 2ece 	mov.w	lr, lr, lsl #11
 800069c:	f1b4 0cfd 	subs.w	ip, r4, #253	; 0xfd
 80006a0:	bf88      	it	hi
 80006a2:	f5bc 6fe0 	cmphi.w	ip, #1792	; 0x700
 80006a6:	d81e      	bhi.n	80006e6 <__aeabi_dmul+0xde>
 80006a8:	f1be 4f00 	cmp.w	lr, #2147483648	; 0x80000000
 80006ac:	bf08      	it	eq
 80006ae:	ea5f 0e50 	movseq.w	lr, r0, lsr #1
 80006b2:	f150 0000 	adcs.w	r0, r0, #0
 80006b6:	eb41 5104 	adc.w	r1, r1, r4, lsl #20
 80006ba:	bd70      	pop	{r4, r5, r6, pc}
 80006bc:	f006 4600 	and.w	r6, r6, #2147483648	; 0x80000000
 80006c0:	ea46 0101 	orr.w	r1, r6, r1
 80006c4:	ea40 0002 	orr.w	r0, r0, r2
 80006c8:	ea81 0103 	eor.w	r1, r1, r3
 80006cc:	ebb4 045c 	subs.w	r4, r4, ip, lsr #1
 80006d0:	bfc2      	ittt	gt
 80006d2:	ebd4 050c 	rsbsgt	r5, r4, ip
 80006d6:	ea41 5104 	orrgt.w	r1, r1, r4, lsl #20
 80006da:	bd70      	popgt	{r4, r5, r6, pc}
 80006dc:	f441 1180 	orr.w	r1, r1, #1048576	; 0x100000
 80006e0:	f04f 0e00 	mov.w	lr, #0
 80006e4:	3c01      	subs	r4, #1
 80006e6:	f300 80ab 	bgt.w	8000840 <__aeabi_dmul+0x238>
 80006ea:	f114 0f36 	cmn.w	r4, #54	; 0x36
 80006ee:	bfde      	ittt	le
 80006f0:	2000      	movle	r0, #0
 80006f2:	f001 4100 	andle.w	r1, r1, #2147483648	; 0x80000000
 80006f6:	bd70      	pople	{r4, r5, r6, pc}
 80006f8:	f1c4 0400 	rsb	r4, r4, #0
 80006fc:	3c20      	subs	r4, #32
 80006fe:	da35      	bge.n	800076c <__aeabi_dmul+0x164>
 8000700:	340c      	adds	r4, #12
 8000702:	dc1b      	bgt.n	800073c <__aeabi_dmul+0x134>
 8000704:	f104 0414 	add.w	r4, r4, #20
 8000708:	f1c4 0520 	rsb	r5, r4, #32
 800070c:	fa00 f305 	lsl.w	r3, r0, r5
 8000710:	fa20 f004 	lsr.w	r0, r0, r4
 8000714:	fa01 f205 	lsl.w	r2, r1, r5
 8000718:	ea40 0002 	orr.w	r0, r0, r2
 800071c:	f001 4200 	and.w	r2, r1, #2147483648	; 0x80000000
 8000720:	f021 4100 	bic.w	r1, r1, #2147483648	; 0x80000000
 8000724:	eb10 70d3 	adds.w	r0, r0, r3, lsr #31
 8000728:	fa21 f604 	lsr.w	r6, r1, r4
 800072c:	eb42 0106 	adc.w	r1, r2, r6
 8000730:	ea5e 0e43 	orrs.w	lr, lr, r3, lsl #1
 8000734:	bf08      	it	eq
 8000736:	ea20 70d3 	biceq.w	r0, r0, r3, lsr #31
 800073a:	bd70      	pop	{r4, r5, r6, pc}
 800073c:	f1c4 040c 	rsb	r4, r4, #12
 8000740:	f1c4 0520 	rsb	r5, r4, #32
 8000744:	fa00 f304 	lsl.w	r3, r0, r4
 8000748:	fa20 f005 	lsr.w	r0, r0, r5
 800074c:	fa01 f204 	lsl.w	r2, r1, r4
 8000750:	ea40 0002 	orr.w	r0, r0, r2
 8000754:	f001 4100 	and.w	r1, r1, #2147483648	; 0x80000000
 8000758:	eb10 70d3 	adds.w	r0, r0, r3, lsr #31
 800075c:	f141 0100 	adc.w	r1, r1, #0
 8000760:	ea5e 0e43 	orrs.w	lr, lr, r3, lsl #1
 8000764:	bf08      	it	eq
 8000766:	ea20 70d3 	biceq.w	r0, r0, r3, lsr #31
 800076a:	bd70      	pop	{r4, r5, r6, pc}
 800076c:	f1c4 0520 	rsb	r5, r4, #32
 8000770:	fa00 f205 	lsl.w	r2, r0, r5
 8000774:	ea4e 0e02 	orr.w	lr, lr, r2
 8000778:	fa20 f304 	lsr.w	r3, r0, r4
 800077c:	fa01 f205 	lsl.w	r2, r1, r5
 8000780:	ea43 0302 	orr.w	r3, r3, r2
 8000784:	fa21 f004 	lsr.w	r0, r1, r4
 8000788:	f001 4100 	and.w	r1, r1, #2147483648	; 0x80000000
 800078c:	fa21 f204 	lsr.w	r2, r1, r4
 8000790:	ea20 0002 	bic.w	r0, r0, r2
 8000794:	eb00 70d3 	add.w	r0, r0, r3, lsr #31
 8000798:	ea5e 0e43 	orrs.w	lr, lr, r3, lsl #1
 800079c:	bf08      	it	eq
 800079e:	ea20 70d3 	biceq.w	r0, r0, r3, lsr #31
 80007a2:	bd70      	pop	{r4, r5, r6, pc}
 80007a4:	f094 0f00 	teq	r4, #0
 80007a8:	d10f      	bne.n	80007ca <__aeabi_dmul+0x1c2>
 80007aa:	f001 4600 	and.w	r6, r1, #2147483648	; 0x80000000
 80007ae:	0040      	lsls	r0, r0, #1
 80007b0:	eb41 0101 	adc.w	r1, r1, r1
 80007b4:	f411 1f80 	tst.w	r1, #1048576	; 0x100000
 80007b8:	bf08      	it	eq
 80007ba:	3c01      	subeq	r4, #1
 80007bc:	d0f7      	beq.n	80007ae <__aeabi_dmul+0x1a6>
 80007be:	ea41 0106 	orr.w	r1, r1, r6
 80007c2:	f095 0f00 	teq	r5, #0
 80007c6:	bf18      	it	ne
 80007c8:	4770      	bxne	lr
 80007ca:	f003 4600 	and.w	r6, r3, #2147483648	; 0x80000000
 80007ce:	0052      	lsls	r2, r2, #1
 80007d0:	eb43 0303 	adc.w	r3, r3, r3
 80007d4:	f413 1f80 	tst.w	r3, #1048576	; 0x100000
 80007d8:	bf08      	it	eq
 80007da:	3d01      	subeq	r5, #1
 80007dc:	d0f7      	beq.n	80007ce <__aeabi_dmul+0x1c6>
 80007de:	ea43 0306 	orr.w	r3, r3, r6
 80007e2:	4770      	bx	lr
 80007e4:	ea94 0f0c 	teq	r4, ip
 80007e8:	ea0c 5513 	and.w	r5, ip, r3, lsr #20
 80007ec:	bf18      	it	ne
 80007ee:	ea95 0f0c 	teqne	r5, ip
 80007f2:	d00c      	beq.n	800080e <__aeabi_dmul+0x206>
 80007f4:	ea50 0641 	orrs.w	r6, r0, r1, lsl #1
 80007f8:	bf18      	it	ne
 80007fa:	ea52 0643 	orrsne.w	r6, r2, r3, lsl #1
 80007fe:	d1d1      	bne.n	80007a4 <__aeabi_dmul+0x19c>
 8000800:	ea81 0103 	eor.w	r1, r1, r3
 8000804:	f001 4100 	and.w	r1, r1, #2147483648	; 0x80000000
 8000808:	f04f 0000 	mov.w	r0, #0
 800080c:	bd70      	pop	{r4, r5, r6, pc}
 800080e:	ea50 0641 	orrs.w	r6, r0, r1, lsl #1
 8000812:	bf06      	itte	eq
 8000814:	4610      	moveq	r0, r2
 8000816:	4619      	moveq	r1, r3
 8000818:	ea52 0643 	orrsne.w	r6, r2, r3, lsl #1
 800081c:	d019      	beq.n	8000852 <__aeabi_dmul+0x24a>
 800081e:	ea94 0f0c 	teq	r4, ip
 8000822:	d102      	bne.n	800082a <__aeabi_dmul+0x222>
 8000824:	ea50 3601 	orrs.w	r6, r0, r1, lsl #12
 8000828:	d113      	bne.n	8000852 <__aeabi_dmul+0x24a>
 800082a:	ea95 0f0c 	teq	r5, ip
 800082e:	d105      	bne.n	800083c <__aeabi_dmul+0x234>
 8000830:	ea52 3603 	orrs.w	r6, r2, r3, lsl #12
 8000834:	bf1c      	itt	ne
 8000836:	4610      	movne	r0, r2
 8000838:	4619      	movne	r1, r3
 800083a:	d10a      	bne.n	8000852 <__aeabi_dmul+0x24a>
 800083c:	ea81 0103 	eor.w	r1, r1, r3
 8000840:	f001 4100 	and.w	r1, r1, #2147483648	; 0x80000000
 8000844:	f041 41fe 	orr.w	r1, r1, #2130706432	; 0x7f000000
 8000848:	f441 0170 	orr.w	r1, r1, #15728640	; 0xf00000
 800084c:	f04f 0000 	mov.w	r0, #0
 8000850:	bd70      	pop	{r4, r5, r6, pc}
 8000852:	f041 41fe 	orr.w	r1, r1, #2130706432	; 0x7f000000
 8000856:	f441 0178 	orr.w	r1, r1, #16252928	; 0xf80000
 800085a:	bd70      	pop	{r4, r5, r6, pc}

0800085c <__aeabi_ddiv>:
 800085c:	b570      	push	{r4, r5, r6, lr}
 800085e:	f04f 0cff 	mov.w	ip, #255	; 0xff
 8000862:	f44c 6ce0 	orr.w	ip, ip, #1792	; 0x700
 8000866:	ea1c 5411 	ands.w	r4, ip, r1, lsr #20
 800086a:	bf1d      	ittte	ne
 800086c:	ea1c 5513 	andsne.w	r5, ip, r3, lsr #20
 8000870:	ea94 0f0c 	teqne	r4, ip
 8000874:	ea95 0f0c 	teqne	r5, ip
 8000878:	f000 f8a7 	bleq	80009ca <__aeabi_ddiv+0x16e>
 800087c:	eba4 0405 	sub.w	r4, r4, r5
 8000880:	ea81 0e03 	eor.w	lr, r1, r3
 8000884:	ea52 3503 	orrs.w	r5, r2, r3, lsl #12
 8000888:	ea4f 3101 	mov.w	r1, r1, lsl #12
 800088c:	f000 8088 	beq.w	80009a0 <__aeabi_ddiv+0x144>
 8000890:	ea4f 3303 	mov.w	r3, r3, lsl #12
 8000894:	f04f 5580 	mov.w	r5, #268435456	; 0x10000000
 8000898:	ea45 1313 	orr.w	r3, r5, r3, lsr #4
 800089c:	ea43 6312 	orr.w	r3, r3, r2, lsr #24
 80008a0:	ea4f 2202 	mov.w	r2, r2, lsl #8
 80008a4:	ea45 1511 	orr.w	r5, r5, r1, lsr #4
 80008a8:	ea45 6510 	orr.w	r5, r5, r0, lsr #24
 80008ac:	ea4f 2600 	mov.w	r6, r0, lsl #8
 80008b0:	f00e 4100 	and.w	r1, lr, #2147483648	; 0x80000000
 80008b4:	429d      	cmp	r5, r3
 80008b6:	bf08      	it	eq
 80008b8:	4296      	cmpeq	r6, r2
 80008ba:	f144 04fd 	adc.w	r4, r4, #253	; 0xfd
 80008be:	f504 7440 	add.w	r4, r4, #768	; 0x300
 80008c2:	d202      	bcs.n	80008ca <__aeabi_ddiv+0x6e>
 80008c4:	085b      	lsrs	r3, r3, #1
 80008c6:	ea4f 0232 	mov.w	r2, r2, rrx
 80008ca:	1ab6      	subs	r6, r6, r2
 80008cc:	eb65 0503 	sbc.w	r5, r5, r3
 80008d0:	085b      	lsrs	r3, r3, #1
 80008d2:	ea4f 0232 	mov.w	r2, r2, rrx
 80008d6:	f44f 1080 	mov.w	r0, #1048576	; 0x100000
 80008da:	f44f 2c00 	mov.w	ip, #524288	; 0x80000
 80008de:	ebb6 0e02 	subs.w	lr, r6, r2
 80008e2:	eb75 0e03 	sbcs.w	lr, r5, r3
 80008e6:	bf22      	ittt	cs
 80008e8:	1ab6      	subcs	r6, r6, r2
 80008ea:	4675      	movcs	r5, lr
 80008ec:	ea40 000c 	orrcs.w	r0, r0, ip
 80008f0:	085b      	lsrs	r3, r3, #1
 80008f2:	ea4f 0232 	mov.w	r2, r2, rrx
 80008f6:	ebb6 0e02 	subs.w	lr, r6, r2
 80008fa:	eb75 0e03 	sbcs.w	lr, r5, r3
 80008fe:	bf22      	ittt	cs
 8000900:	1ab6      	subcs	r6, r6, r2
 8000902:	4675      	movcs	r5, lr
 8000904:	ea40 005c 	orrcs.w	r0, r0, ip, lsr #1
 8000908:	085b      	lsrs	r3, r3, #1
 800090a:	ea4f 0232 	mov.w	r2, r2, rrx
 800090e:	ebb6 0e02 	subs.w	lr, r6, r2
 8000912:	eb75 0e03 	sbcs.w	lr, r5, r3
 8000916:	bf22      	ittt	cs
 8000918:	1ab6      	subcs	r6, r6, r2
 800091a:	4675      	movcs	r5, lr
 800091c:	ea40 009c 	orrcs.w	r0, r0, ip, lsr #2
 8000920:	085b      	lsrs	r3, r3, #1
 8000922:	ea4f 0232 	mov.w	r2, r2, rrx
 8000926:	ebb6 0e02 	subs.w	lr, r6, r2
 800092a:	eb75 0e03 	sbcs.w	lr, r5, r3
 800092e:	bf22      	ittt	cs
 8000930:	1ab6      	subcs	r6, r6, r2
 8000932:	4675      	movcs	r5, lr
 8000934:	ea40 00dc 	orrcs.w	r0, r0, ip, lsr #3
 8000938:	ea55 0e06 	orrs.w	lr, r5, r6
 800093c:	d018      	beq.n	8000970 <__aeabi_ddiv+0x114>
 800093e:	ea4f 1505 	mov.w	r5, r5, lsl #4
 8000942:	ea45 7516 	orr.w	r5, r5, r6, lsr #28
 8000946:	ea4f 1606 	mov.w	r6, r6, lsl #4
 800094a:	ea4f 03c3 	mov.w	r3, r3, lsl #3
 800094e:	ea43 7352 	orr.w	r3, r3, r2, lsr #29
 8000952:	ea4f 02c2 	mov.w	r2, r2, lsl #3
 8000956:	ea5f 1c1c 	movs.w	ip, ip, lsr #4
 800095a:	d1c0      	bne.n	80008de <__aeabi_ddiv+0x82>
 800095c:	f411 1f80 	tst.w	r1, #1048576	; 0x100000
 8000960:	d10b      	bne.n	800097a <__aeabi_ddiv+0x11e>
 8000962:	ea41 0100 	orr.w	r1, r1, r0
 8000966:	f04f 0000 	mov.w	r0, #0
 800096a:	f04f 4c00 	mov.w	ip, #2147483648	; 0x80000000
 800096e:	e7b6      	b.n	80008de <__aeabi_ddiv+0x82>
 8000970:	f411 1f80 	tst.w	r1, #1048576	; 0x100000
 8000974:	bf04      	itt	eq
 8000976:	4301      	orreq	r1, r0
 8000978:	2000      	moveq	r0, #0
 800097a:	f1b4 0cfd 	subs.w	ip, r4, #253	; 0xfd
 800097e:	bf88      	it	hi
 8000980:	f5bc 6fe0 	cmphi.w	ip, #1792	; 0x700
 8000984:	f63f aeaf 	bhi.w	80006e6 <__aeabi_dmul+0xde>
 8000988:	ebb5 0c03 	subs.w	ip, r5, r3
 800098c:	bf04      	itt	eq
 800098e:	ebb6 0c02 	subseq.w	ip, r6, r2
 8000992:	ea5f 0c50 	movseq.w	ip, r0, lsr #1
 8000996:	f150 0000 	adcs.w	r0, r0, #0
 800099a:	eb41 5104 	adc.w	r1, r1, r4, lsl #20
 800099e:	bd70      	pop	{r4, r5, r6, pc}
 80009a0:	f00e 4e00 	and.w	lr, lr, #2147483648	; 0x80000000
 80009a4:	ea4e 3111 	orr.w	r1, lr, r1, lsr #12
 80009a8:	eb14 045c 	adds.w	r4, r4, ip, lsr #1
 80009ac:	bfc2      	ittt	gt
 80009ae:	ebd4 050c 	rsbsgt	r5, r4, ip
 80009b2:	ea41 5104 	orrgt.w	r1, r1, r4, lsl #20
 80009b6:	bd70      	popgt	{r4, r5, r6, pc}
 80009b8:	f441 1180 	orr.w	r1, r1, #1048576	; 0x100000
 80009bc:	f04f 0e00 	mov.w	lr, #0
 80009c0:	3c01      	subs	r4, #1
 80009c2:	e690      	b.n	80006e6 <__aeabi_dmul+0xde>
 80009c4:	ea45 0e06 	orr.w	lr, r5, r6
 80009c8:	e68d      	b.n	80006e6 <__aeabi_dmul+0xde>
 80009ca:	ea0c 5513 	and.w	r5, ip, r3, lsr #20
 80009ce:	ea94 0f0c 	teq	r4, ip
 80009d2:	bf08      	it	eq
 80009d4:	ea95 0f0c 	teqeq	r5, ip
 80009d8:	f43f af3b 	beq.w	8000852 <__aeabi_dmul+0x24a>
 80009dc:	ea94 0f0c 	teq	r4, ip
 80009e0:	d10a      	bne.n	80009f8 <__aeabi_ddiv+0x19c>
 80009e2:	ea50 3401 	orrs.w	r4, r0, r1, lsl #12
 80009e6:	f47f af34 	bne.w	8000852 <__aeabi_dmul+0x24a>
 80009ea:	ea95 0f0c 	teq	r5, ip
 80009ee:	f47f af25 	bne.w	800083c <__aeabi_dmul+0x234>
 80009f2:	4610      	mov	r0, r2
 80009f4:	4619      	mov	r1, r3
 80009f6:	e72c      	b.n	8000852 <__aeabi_dmul+0x24a>
 80009f8:	ea95 0f0c 	teq	r5, ip
 80009fc:	d106      	bne.n	8000a0c <__aeabi_ddiv+0x1b0>
 80009fe:	ea52 3503 	orrs.w	r5, r2, r3, lsl #12
 8000a02:	f43f aefd 	beq.w	8000800 <__aeabi_dmul+0x1f8>
 8000a06:	4610      	mov	r0, r2
 8000a08:	4619      	mov	r1, r3
 8000a0a:	e722      	b.n	8000852 <__aeabi_dmul+0x24a>
 8000a0c:	ea50 0641 	orrs.w	r6, r0, r1, lsl #1
 8000a10:	bf18      	it	ne
 8000a12:	ea52 0643 	orrsne.w	r6, r2, r3, lsl #1
 8000a16:	f47f aec5 	bne.w	80007a4 <__aeabi_dmul+0x19c>
 8000a1a:	ea50 0441 	orrs.w	r4, r0, r1, lsl #1
 8000a1e:	f47f af0d 	bne.w	800083c <__aeabi_dmul+0x234>
 8000a22:	ea52 0543 	orrs.w	r5, r2, r3, lsl #1
 8000a26:	f47f aeeb 	bne.w	8000800 <__aeabi_dmul+0x1f8>
 8000a2a:	e712      	b.n	8000852 <__aeabi_dmul+0x24a>

08000a2c <__gedf2>:
 8000a2c:	f04f 3cff 	mov.w	ip, #4294967295
 8000a30:	e006      	b.n	8000a40 <__cmpdf2+0x4>
 8000a32:	bf00      	nop

08000a34 <__ledf2>:
 8000a34:	f04f 0c01 	mov.w	ip, #1
 8000a38:	e002      	b.n	8000a40 <__cmpdf2+0x4>
 8000a3a:	bf00      	nop

08000a3c <__cmpdf2>:
 8000a3c:	f04f 0c01 	mov.w	ip, #1
 8000a40:	f84d cd04 	str.w	ip, [sp, #-4]!
 8000a44:	ea4f 0c41 	mov.w	ip, r1, lsl #1
 8000a48:	ea7f 5c6c 	mvns.w	ip, ip, asr #21
 8000a4c:	ea4f 0c43 	mov.w	ip, r3, lsl #1
 8000a50:	bf18      	it	ne
 8000a52:	ea7f 5c6c 	mvnsne.w	ip, ip, asr #21
 8000a56:	d01b      	beq.n	8000a90 <__cmpdf2+0x54>
 8000a58:	b001      	add	sp, #4
 8000a5a:	ea50 0c41 	orrs.w	ip, r0, r1, lsl #1
 8000a5e:	bf0c      	ite	eq
 8000a60:	ea52 0c43 	orrseq.w	ip, r2, r3, lsl #1
 8000a64:	ea91 0f03 	teqne	r1, r3
 8000a68:	bf02      	ittt	eq
 8000a6a:	ea90 0f02 	teqeq	r0, r2
 8000a6e:	2000      	moveq	r0, #0
 8000a70:	4770      	bxeq	lr
 8000a72:	f110 0f00 	cmn.w	r0, #0
 8000a76:	ea91 0f03 	teq	r1, r3
 8000a7a:	bf58      	it	pl
 8000a7c:	4299      	cmppl	r1, r3
 8000a7e:	bf08      	it	eq
 8000a80:	4290      	cmpeq	r0, r2
 8000a82:	bf2c      	ite	cs
 8000a84:	17d8      	asrcs	r0, r3, #31
 8000a86:	ea6f 70e3 	mvncc.w	r0, r3, asr #31
 8000a8a:	f040 0001 	orr.w	r0, r0, #1
 8000a8e:	4770      	bx	lr
 8000a90:	ea4f 0c41 	mov.w	ip, r1, lsl #1
 8000a94:	ea7f 5c6c 	mvns.w	ip, ip, asr #21
 8000a98:	d102      	bne.n	8000aa0 <__cmpdf2+0x64>
 8000a9a:	ea50 3c01 	orrs.w	ip, r0, r1, lsl #12
 8000a9e:	d107      	bne.n	8000ab0 <__cmpdf2+0x74>
 8000aa0:	ea4f 0c43 	mov.w	ip, r3, lsl #1
 8000aa4:	ea7f 5c6c 	mvns.w	ip, ip, asr #21
 8000aa8:	d1d6      	bne.n	8000a58 <__cmpdf2+0x1c>
 8000aaa:	ea52 3c03 	orrs.w	ip, r2, r3, lsl #12
 8000aae:	d0d3      	beq.n	8000a58 <__cmpdf2+0x1c>
 8000ab0:	f85d 0b04 	ldr.w	r0, [sp], #4
 8000ab4:	4770      	bx	lr
 8000ab6:	bf00      	nop

08000ab8 <__aeabi_cdrcmple>:
 8000ab8:	4684      	mov	ip, r0
 8000aba:	4610      	mov	r0, r2
 8000abc:	4662      	mov	r2, ip
 8000abe:	468c      	mov	ip, r1
 8000ac0:	4619      	mov	r1, r3
 8000ac2:	4663      	mov	r3, ip
 8000ac4:	e000      	b.n	8000ac8 <__aeabi_cdcmpeq>
 8000ac6:	bf00      	nop

08000ac8 <__aeabi_cdcmpeq>:
 8000ac8:	b501      	push	{r0, lr}
 8000aca:	f7ff ffb7 	bl	8000a3c <__cmpdf2>
 8000ace:	2800      	cmp	r0, #0
 8000ad0:	bf48      	it	mi
 8000ad2:	f110 0f00 	cmnmi.w	r0, #0
 8000ad6:	bd01      	pop	{r0, pc}

08000ad8 <__aeabi_dcmpeq>:
 8000ad8:	f84d ed08 	str.w	lr, [sp, #-8]!
 8000adc:	f7ff fff4 	bl	8000ac8 <__aeabi_cdcmpeq>
 8000ae0:	bf0c      	ite	eq
 8000ae2:	2001      	moveq	r0, #1
 8000ae4:	2000      	movne	r0, #0
 8000ae6:	f85d fb08 	ldr.w	pc, [sp], #8
 8000aea:	bf00      	nop

08000aec <__aeabi_dcmplt>:
 8000aec:	f84d ed08 	str.w	lr, [sp, #-8]!
 8000af0:	f7ff ffea 	bl	8000ac8 <__aeabi_cdcmpeq>
 8000af4:	bf34      	ite	cc
 8000af6:	2001      	movcc	r0, #1
 8000af8:	2000      	movcs	r0, #0
 8000afa:	f85d fb08 	ldr.w	pc, [sp], #8
 8000afe:	bf00      	nop

08000b00 <__aeabi_dcmple>:
 8000b00:	f84d ed08 	str.w	lr, [sp, #-8]!
 8000b04:	f7ff ffe0 	bl	8000ac8 <__aeabi_cdcmpeq>
 8000b08:	bf94      	ite	ls
 8000b0a:	2001      	movls	r0, #1
 8000b0c:	2000      	movhi	r0, #0
 8000b0e:	f85d fb08 	ldr.w	pc, [sp], #8
 8000b12:	bf00      	nop

08000b14 <__aeabi_dcmpge>:
 8000b14:	f84d ed08 	str.w	lr, [sp, #-8]!
 8000b18:	f7ff ffce 	bl	8000ab8 <__aeabi_cdrcmple>
 8000b1c:	bf94      	ite	ls
 8000b1e:	2001      	movls	r0, #1
 8000b20:	2000      	movhi	r0, #0
 8000b22:	f85d fb08 	ldr.w	pc, [sp], #8
 8000b26:	bf00      	nop

08000b28 <__aeabi_dcmpgt>:
 8000b28:	f84d ed08 	str.w	lr, [sp, #-8]!
 8000b2c:	f7ff ffc4 	bl	8000ab8 <__aeabi_cdrcmple>
 8000b30:	bf34      	ite	cc
 8000b32:	2001      	movcc	r0, #1
 8000b34:	2000      	movcs	r0, #0
 8000b36:	f85d fb08 	ldr.w	pc, [sp], #8
 8000b3a:	bf00      	nop

08000b3c <__aeabi_dcmpun>:
 8000b3c:	ea4f 0c41 	mov.w	ip, r1, lsl #1
 8000b40:	ea7f 5c6c 	mvns.w	ip, ip, asr #21
 8000b44:	d102      	bne.n	8000b4c <__aeabi_dcmpun+0x10>
 8000b46:	ea50 3c01 	orrs.w	ip, r0, r1, lsl #12
 8000b4a:	d10a      	bne.n	8000b62 <__aeabi_dcmpun+0x26>
 8000b4c:	ea4f 0c43 	mov.w	ip, r3, lsl #1
 8000b50:	ea7f 5c6c 	mvns.w	ip, ip, asr #21
 8000b54:	d102      	bne.n	8000b5c <__aeabi_dcmpun+0x20>
 8000b56:	ea52 3c03 	orrs.w	ip, r2, r3, lsl #12
 8000b5a:	d102      	bne.n	8000b62 <__aeabi_dcmpun+0x26>
 8000b5c:	f04f 0000 	mov.w	r0, #0
 8000b60:	4770      	bx	lr
 8000b62:	f04f 0001 	mov.w	r0, #1
 8000b66:	4770      	bx	lr

08000b68 <__aeabi_d2iz>:
 8000b68:	ea4f 0241 	mov.w	r2, r1, lsl #1
 8000b6c:	f512 1200 	adds.w	r2, r2, #2097152	; 0x200000
 8000b70:	d215      	bcs.n	8000b9e <__aeabi_d2iz+0x36>
 8000b72:	d511      	bpl.n	8000b98 <__aeabi_d2iz+0x30>
 8000b74:	f46f 7378 	mvn.w	r3, #992	; 0x3e0
 8000b78:	ebb3 5262 	subs.w	r2, r3, r2, asr #21
 8000b7c:	d912      	bls.n	8000ba4 <__aeabi_d2iz+0x3c>
 8000b7e:	ea4f 23c1 	mov.w	r3, r1, lsl #11
 8000b82:	f043 4300 	orr.w	r3, r3, #2147483648	; 0x80000000
 8000b86:	ea43 5350 	orr.w	r3, r3, r0, lsr #21
 8000b8a:	f011 4f00 	tst.w	r1, #2147483648	; 0x80000000
 8000b8e:	fa23 f002 	lsr.w	r0, r3, r2
 8000b92:	bf18      	it	ne
 8000b94:	4240      	negne	r0, r0
 8000b96:	4770      	bx	lr
 8000b98:	f04f 0000 	mov.w	r0, #0
 8000b9c:	4770      	bx	lr
 8000b9e:	ea50 3001 	orrs.w	r0, r0, r1, lsl #12
 8000ba2:	d105      	bne.n	8000bb0 <__aeabi_d2iz+0x48>
 8000ba4:	f011 4000 	ands.w	r0, r1, #2147483648	; 0x80000000
 8000ba8:	bf08      	it	eq
 8000baa:	f06f 4000 	mvneq.w	r0, #2147483648	; 0x80000000
 8000bae:	4770      	bx	lr
 8000bb0:	f04f 0000 	mov.w	r0, #0
 8000bb4:	4770      	bx	lr
 8000bb6:	bf00      	nop

08000bb8 <__aeabi_d2f>:
 8000bb8:	ea4f 0241 	mov.w	r2, r1, lsl #1
 8000bbc:	f1b2 43e0 	subs.w	r3, r2, #1879048192	; 0x70000000
 8000bc0:	bf24      	itt	cs
 8000bc2:	f5b3 1c00 	subscs.w	ip, r3, #2097152	; 0x200000
 8000bc6:	f1dc 5cfe 	rsbscs	ip, ip, #532676608	; 0x1fc00000
 8000bca:	d90d      	bls.n	8000be8 <__aeabi_d2f+0x30>
 8000bcc:	f001 4c00 	and.w	ip, r1, #2147483648	; 0x80000000
 8000bd0:	ea4f 02c0 	mov.w	r2, r0, lsl #3
 8000bd4:	ea4c 7050 	orr.w	r0, ip, r0, lsr #29
 8000bd8:	f1b2 4f00 	cmp.w	r2, #2147483648	; 0x80000000
 8000bdc:	eb40 0083 	adc.w	r0, r0, r3, lsl #2
 8000be0:	bf08      	it	eq
 8000be2:	f020 0001 	biceq.w	r0, r0, #1
 8000be6:	4770      	bx	lr
 8000be8:	f011 4f80 	tst.w	r1, #1073741824	; 0x40000000
 8000bec:	d121      	bne.n	8000c32 <__aeabi_d2f+0x7a>
 8000bee:	f113 7238 	adds.w	r2, r3, #48234496	; 0x2e00000
 8000bf2:	bfbc      	itt	lt
 8000bf4:	f001 4000 	andlt.w	r0, r1, #2147483648	; 0x80000000
 8000bf8:	4770      	bxlt	lr
 8000bfa:	f441 1180 	orr.w	r1, r1, #1048576	; 0x100000
 8000bfe:	ea4f 5252 	mov.w	r2, r2, lsr #21
 8000c02:	f1c2 0218 	rsb	r2, r2, #24
 8000c06:	f1c2 0c20 	rsb	ip, r2, #32
 8000c0a:	fa10 f30c 	lsls.w	r3, r0, ip
 8000c0e:	fa20 f002 	lsr.w	r0, r0, r2
 8000c12:	bf18      	it	ne
 8000c14:	f040 0001 	orrne.w	r0, r0, #1
 8000c18:	ea4f 23c1 	mov.w	r3, r1, lsl #11
 8000c1c:	ea4f 23d3 	mov.w	r3, r3, lsr #11
 8000c20:	fa03 fc0c 	lsl.w	ip, r3, ip
 8000c24:	ea40 000c 	orr.w	r0, r0, ip
 8000c28:	fa23 f302 	lsr.w	r3, r3, r2
 8000c2c:	ea4f 0343 	mov.w	r3, r3, lsl #1
 8000c30:	e7cc      	b.n	8000bcc <__aeabi_d2f+0x14>
 8000c32:	ea7f 5362 	mvns.w	r3, r2, asr #21
 8000c36:	d107      	bne.n	8000c48 <__aeabi_d2f+0x90>
 8000c38:	ea50 3301 	orrs.w	r3, r0, r1, lsl #12
 8000c3c:	bf1e      	ittt	ne
 8000c3e:	f04f 40fe 	movne.w	r0, #2130706432	; 0x7f000000
 8000c42:	f440 0040 	orrne.w	r0, r0, #12582912	; 0xc00000
 8000c46:	4770      	bxne	lr
 8000c48:	f001 4000 	and.w	r0, r1, #2147483648	; 0x80000000
 8000c4c:	f040 40fe 	orr.w	r0, r0, #2130706432	; 0x7f000000
 8000c50:	f440 0000 	orr.w	r0, r0, #8388608	; 0x800000
 8000c54:	4770      	bx	lr
 8000c56:	bf00      	nop

08000c58 <__aeabi_uldivmod>:
 8000c58:	b953      	cbnz	r3, 8000c70 <__aeabi_uldivmod+0x18>
 8000c5a:	b94a      	cbnz	r2, 8000c70 <__aeabi_uldivmod+0x18>
 8000c5c:	2900      	cmp	r1, #0
 8000c5e:	bf08      	it	eq
 8000c60:	2800      	cmpeq	r0, #0
 8000c62:	bf1c      	itt	ne
 8000c64:	f04f 31ff 	movne.w	r1, #4294967295
 8000c68:	f04f 30ff 	movne.w	r0, #4294967295
 8000c6c:	f000 b974 	b.w	8000f58 <__aeabi_idiv0>
 8000c70:	f1ad 0c08 	sub.w	ip, sp, #8
 8000c74:	e96d ce04 	strd	ip, lr, [sp, #-16]!
 8000c78:	f000 f806 	bl	8000c88 <__udivmoddi4>
 8000c7c:	f8dd e004 	ldr.w	lr, [sp, #4]
 8000c80:	e9dd 2302 	ldrd	r2, r3, [sp, #8]
 8000c84:	b004      	add	sp, #16
 8000c86:	4770      	bx	lr

08000c88 <__udivmoddi4>:
 8000c88:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
 8000c8c:	9d08      	ldr	r5, [sp, #32]
 8000c8e:	4604      	mov	r4, r0
 8000c90:	468e      	mov	lr, r1
 8000c92:	2b00      	cmp	r3, #0
 8000c94:	d14d      	bne.n	8000d32 <__udivmoddi4+0xaa>
 8000c96:	428a      	cmp	r2, r1
 8000c98:	4694      	mov	ip, r2
 8000c9a:	d969      	bls.n	8000d70 <__udivmoddi4+0xe8>
 8000c9c:	fab2 f282 	clz	r2, r2
 8000ca0:	b152      	cbz	r2, 8000cb8 <__udivmoddi4+0x30>
 8000ca2:	fa01 f302 	lsl.w	r3, r1, r2
 8000ca6:	f1c2 0120 	rsb	r1, r2, #32
 8000caa:	fa20 f101 	lsr.w	r1, r0, r1
 8000cae:	fa0c fc02 	lsl.w	ip, ip, r2
 8000cb2:	ea41 0e03 	orr.w	lr, r1, r3
 8000cb6:	4094      	lsls	r4, r2
 8000cb8:	ea4f 481c 	mov.w	r8, ip, lsr #16
 8000cbc:	0c21      	lsrs	r1, r4, #16
 8000cbe:	fbbe f6f8 	udiv	r6, lr, r8
 8000cc2:	fa1f f78c 	uxth.w	r7, ip
 8000cc6:	fb08 e316 	mls	r3, r8, r6, lr
 8000cca:	ea41 4303 	orr.w	r3, r1, r3, lsl #16
 8000cce:	fb06 f107 	mul.w	r1, r6, r7
 8000cd2:	4299      	cmp	r1, r3
 8000cd4:	d90a      	bls.n	8000cec <__udivmoddi4+0x64>
 8000cd6:	eb1c 0303 	adds.w	r3, ip, r3
 8000cda:	f106 30ff 	add.w	r0, r6, #4294967295
 8000cde:	f080 811f 	bcs.w	8000f20 <__udivmoddi4+0x298>
 8000ce2:	4299      	cmp	r1, r3
 8000ce4:	f240 811c 	bls.w	8000f20 <__udivmoddi4+0x298>
 8000ce8:	3e02      	subs	r6, #2
 8000cea:	4463      	add	r3, ip
 8000cec:	1a5b      	subs	r3, r3, r1
 8000cee:	b2a4      	uxth	r4, r4
 8000cf0:	fbb3 f0f8 	udiv	r0, r3, r8
 8000cf4:	fb08 3310 	mls	r3, r8, r0, r3
 8000cf8:	ea44 4403 	orr.w	r4, r4, r3, lsl #16
 8000cfc:	fb00 f707 	mul.w	r7, r0, r7
 8000d00:	42a7      	cmp	r7, r4
 8000d02:	d90a      	bls.n	8000d1a <__udivmoddi4+0x92>
 8000d04:	eb1c 0404 	adds.w	r4, ip, r4
 8000d08:	f100 33ff 	add.w	r3, r0, #4294967295
 8000d0c:	f080 810a 	bcs.w	8000f24 <__udivmoddi4+0x29c>
 8000d10:	42a7      	cmp	r7, r4
 8000d12:	f240 8107 	bls.w	8000f24 <__udivmoddi4+0x29c>
 8000d16:	4464      	add	r4, ip
 8000d18:	3802      	subs	r0, #2
 8000d1a:	ea40 4006 	orr.w	r0, r0, r6, lsl #16
 8000d1e:	1be4      	subs	r4, r4, r7
 8000d20:	2600      	movs	r6, #0
 8000d22:	b11d      	cbz	r5, 8000d2c <__udivmoddi4+0xa4>
 8000d24:	40d4      	lsrs	r4, r2
 8000d26:	2300      	movs	r3, #0
 8000d28:	e9c5 4300 	strd	r4, r3, [r5]
 8000d2c:	4631      	mov	r1, r6
 8000d2e:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
 8000d32:	428b      	cmp	r3, r1
 8000d34:	d909      	bls.n	8000d4a <__udivmoddi4+0xc2>
 8000d36:	2d00      	cmp	r5, #0
 8000d38:	f000 80ef 	beq.w	8000f1a <__udivmoddi4+0x292>
 8000d3c:	2600      	movs	r6, #0
 8000d3e:	e9c5 0100 	strd	r0, r1, [r5]
 8000d42:	4630      	mov	r0, r6
 8000d44:	4631      	mov	r1, r6
 8000d46:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
 8000d4a:	fab3 f683 	clz	r6, r3
 8000d4e:	2e00      	cmp	r6, #0
 8000d50:	d14a      	bne.n	8000de8 <__udivmoddi4+0x160>
 8000d52:	428b      	cmp	r3, r1
 8000d54:	d302      	bcc.n	8000d5c <__udivmoddi4+0xd4>
 8000d56:	4282      	cmp	r2, r0
 8000d58:	f200 80f9 	bhi.w	8000f4e <__udivmoddi4+0x2c6>
 8000d5c:	1a84      	subs	r4, r0, r2
 8000d5e:	eb61 0303 	sbc.w	r3, r1, r3
 8000d62:	2001      	movs	r0, #1
 8000d64:	469e      	mov	lr, r3
 8000d66:	2d00      	cmp	r5, #0
 8000d68:	d0e0      	beq.n	8000d2c <__udivmoddi4+0xa4>
 8000d6a:	e9c5 4e00 	strd	r4, lr, [r5]
 8000d6e:	e7dd      	b.n	8000d2c <__udivmoddi4+0xa4>
 8000d70:	b902      	cbnz	r2, 8000d74 <__udivmoddi4+0xec>
 8000d72:	deff      	udf	#255	; 0xff
 8000d74:	fab2 f282 	clz	r2, r2
 8000d78:	2a00      	cmp	r2, #0
 8000d7a:	f040 8092 	bne.w	8000ea2 <__udivmoddi4+0x21a>
 8000d7e:	eba1 010c 	sub.w	r1, r1, ip
 8000d82:	ea4f 471c 	mov.w	r7, ip, lsr #16
 8000d86:	fa1f fe8c 	uxth.w	lr, ip
 8000d8a:	2601      	movs	r6, #1
 8000d8c:	0c20      	lsrs	r0, r4, #16
 8000d8e:	fbb1 f3f7 	udiv	r3, r1, r7
 8000d92:	fb07 1113 	mls	r1, r7, r3, r1
 8000d96:	ea40 4101 	orr.w	r1, r0, r1, lsl #16
 8000d9a:	fb0e f003 	mul.w	r0, lr, r3
 8000d9e:	4288      	cmp	r0, r1
 8000da0:	d908      	bls.n	8000db4 <__udivmoddi4+0x12c>
 8000da2:	eb1c 0101 	adds.w	r1, ip, r1
 8000da6:	f103 38ff 	add.w	r8, r3, #4294967295
 8000daa:	d202      	bcs.n	8000db2 <__udivmoddi4+0x12a>
 8000dac:	4288      	cmp	r0, r1
 8000dae:	f200 80cb 	bhi.w	8000f48 <__udivmoddi4+0x2c0>
 8000db2:	4643      	mov	r3, r8
 8000db4:	1a09      	subs	r1, r1, r0
 8000db6:	b2a4      	uxth	r4, r4
 8000db8:	fbb1 f0f7 	udiv	r0, r1, r7
 8000dbc:	fb07 1110 	mls	r1, r7, r0, r1
 8000dc0:	ea44 4401 	orr.w	r4, r4, r1, lsl #16
 8000dc4:	fb0e fe00 	mul.w	lr, lr, r0
 8000dc8:	45a6      	cmp	lr, r4
 8000dca:	d908      	bls.n	8000dde <__udivmoddi4+0x156>
 8000dcc:	eb1c 0404 	adds.w	r4, ip, r4
 8000dd0:	f100 31ff 	add.w	r1, r0, #4294967295
 8000dd4:	d202      	bcs.n	8000ddc <__udivmoddi4+0x154>
 8000dd6:	45a6      	cmp	lr, r4
 8000dd8:	f200 80bb 	bhi.w	8000f52 <__udivmoddi4+0x2ca>
 8000ddc:	4608      	mov	r0, r1
 8000dde:	eba4 040e 	sub.w	r4, r4, lr
 8000de2:	ea40 4003 	orr.w	r0, r0, r3, lsl #16
 8000de6:	e79c      	b.n	8000d22 <__udivmoddi4+0x9a>
 8000de8:	f1c6 0720 	rsb	r7, r6, #32
 8000dec:	40b3      	lsls	r3, r6
 8000dee:	fa22 fc07 	lsr.w	ip, r2, r7
 8000df2:	ea4c 0c03 	orr.w	ip, ip, r3
 8000df6:	fa20 f407 	lsr.w	r4, r0, r7
 8000dfa:	fa01 f306 	lsl.w	r3, r1, r6
 8000dfe:	431c      	orrs	r4, r3
 8000e00:	40f9      	lsrs	r1, r7
 8000e02:	ea4f 491c 	mov.w	r9, ip, lsr #16
 8000e06:	fa00 f306 	lsl.w	r3, r0, r6
 8000e0a:	fbb1 f8f9 	udiv	r8, r1, r9
 8000e0e:	0c20      	lsrs	r0, r4, #16
 8000e10:	fa1f fe8c 	uxth.w	lr, ip
 8000e14:	fb09 1118 	mls	r1, r9, r8, r1
 8000e18:	ea40 4101 	orr.w	r1, r0, r1, lsl #16
 8000e1c:	fb08 f00e 	mul.w	r0, r8, lr
 8000e20:	4288      	cmp	r0, r1
 8000e22:	fa02 f206 	lsl.w	r2, r2, r6
 8000e26:	d90b      	bls.n	8000e40 <__udivmoddi4+0x1b8>
 8000e28:	eb1c 0101 	adds.w	r1, ip, r1
 8000e2c:	f108 3aff 	add.w	sl, r8, #4294967295
 8000e30:	f080 8088 	bcs.w	8000f44 <__udivmoddi4+0x2bc>
 8000e34:	4288      	cmp	r0, r1
 8000e36:	f240 8085 	bls.w	8000f44 <__udivmoddi4+0x2bc>
 8000e3a:	f1a8 0802 	sub.w	r8, r8, #2
 8000e3e:	4461      	add	r1, ip
 8000e40:	1a09      	subs	r1, r1, r0
 8000e42:	b2a4      	uxth	r4, r4
 8000e44:	fbb1 f0f9 	udiv	r0, r1, r9
 8000e48:	fb09 1110 	mls	r1, r9, r0, r1
 8000e4c:	ea44 4101 	orr.w	r1, r4, r1, lsl #16
 8000e50:	fb00 fe0e 	mul.w	lr, r0, lr
 8000e54:	458e      	cmp	lr, r1
 8000e56:	d908      	bls.n	8000e6a <__udivmoddi4+0x1e2>
 8000e58:	eb1c 0101 	adds.w	r1, ip, r1
 8000e5c:	f100 34ff 	add.w	r4, r0, #4294967295
 8000e60:	d26c      	bcs.n	8000f3c <__udivmoddi4+0x2b4>
 8000e62:	458e      	cmp	lr, r1
 8000e64:	d96a      	bls.n	8000f3c <__udivmoddi4+0x2b4>
 8000e66:	3802      	subs	r0, #2
 8000e68:	4461      	add	r1, ip
 8000e6a:	ea40 4008 	orr.w	r0, r0, r8, lsl #16
 8000e6e:	fba0 9402 	umull	r9, r4, r0, r2
 8000e72:	eba1 010e 	sub.w	r1, r1, lr
 8000e76:	42a1      	cmp	r1, r4
 8000e78:	46c8      	mov	r8, r9
 8000e7a:	46a6      	mov	lr, r4
 8000e7c:	d356      	bcc.n	8000f2c <__udivmoddi4+0x2a4>
 8000e7e:	d053      	beq.n	8000f28 <__udivmoddi4+0x2a0>
 8000e80:	b15d      	cbz	r5, 8000e9a <__udivmoddi4+0x212>
 8000e82:	ebb3 0208 	subs.w	r2, r3, r8
 8000e86:	eb61 010e 	sbc.w	r1, r1, lr
 8000e8a:	fa01 f707 	lsl.w	r7, r1, r7
 8000e8e:	fa22 f306 	lsr.w	r3, r2, r6
 8000e92:	40f1      	lsrs	r1, r6
 8000e94:	431f      	orrs	r7, r3
 8000e96:	e9c5 7100 	strd	r7, r1, [r5]
 8000e9a:	2600      	movs	r6, #0
 8000e9c:	4631      	mov	r1, r6
 8000e9e:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
 8000ea2:	f1c2 0320 	rsb	r3, r2, #32
 8000ea6:	40d8      	lsrs	r0, r3
 8000ea8:	fa0c fc02 	lsl.w	ip, ip, r2
 8000eac:	fa21 f303 	lsr.w	r3, r1, r3
 8000eb0:	4091      	lsls	r1, r2
 8000eb2:	4301      	orrs	r1, r0
 8000eb4:	ea4f 471c 	mov.w	r7, ip, lsr #16
 8000eb8:	fa1f fe8c 	uxth.w	lr, ip
 8000ebc:	fbb3 f0f7 	udiv	r0, r3, r7
 8000ec0:	fb07 3610 	mls	r6, r7, r0, r3
 8000ec4:	0c0b      	lsrs	r3, r1, #16
 8000ec6:	ea43 4306 	orr.w	r3, r3, r6, lsl #16
 8000eca:	fb00 f60e 	mul.w	r6, r0, lr
 8000ece:	429e      	cmp	r6, r3
 8000ed0:	fa04 f402 	lsl.w	r4, r4, r2
 8000ed4:	d908      	bls.n	8000ee8 <__udivmoddi4+0x260>
 8000ed6:	eb1c 0303 	adds.w	r3, ip, r3
 8000eda:	f100 38ff 	add.w	r8, r0, #4294967295
 8000ede:	d22f      	bcs.n	8000f40 <__udivmoddi4+0x2b8>
 8000ee0:	429e      	cmp	r6, r3
 8000ee2:	d92d      	bls.n	8000f40 <__udivmoddi4+0x2b8>
 8000ee4:	3802      	subs	r0, #2
 8000ee6:	4463      	add	r3, ip
 8000ee8:	1b9b      	subs	r3, r3, r6
 8000eea:	b289      	uxth	r1, r1
 8000eec:	fbb3 f6f7 	udiv	r6, r3, r7
 8000ef0:	fb07 3316 	mls	r3, r7, r6, r3
 8000ef4:	ea41 4103 	orr.w	r1, r1, r3, lsl #16
 8000ef8:	fb06 f30e 	mul.w	r3, r6, lr
 8000efc:	428b      	cmp	r3, r1
 8000efe:	d908      	bls.n	8000f12 <__udivmoddi4+0x28a>
 8000f00:	eb1c 0101 	adds.w	r1, ip, r1
 8000f04:	f106 38ff 	add.w	r8, r6, #4294967295
 8000f08:	d216      	bcs.n	8000f38 <__udivmoddi4+0x2b0>
 8000f0a:	428b      	cmp	r3, r1
 8000f0c:	d914      	bls.n	8000f38 <__udivmoddi4+0x2b0>
 8000f0e:	3e02      	subs	r6, #2
 8000f10:	4461      	add	r1, ip
 8000f12:	1ac9      	subs	r1, r1, r3
 8000f14:	ea46 4600 	orr.w	r6, r6, r0, lsl #16
 8000f18:	e738      	b.n	8000d8c <__udivmoddi4+0x104>
 8000f1a:	462e      	mov	r6, r5
 8000f1c:	4628      	mov	r0, r5
 8000f1e:	e705      	b.n	8000d2c <__udivmoddi4+0xa4>
 8000f20:	4606      	mov	r6, r0
 8000f22:	e6e3      	b.n	8000cec <__udivmoddi4+0x64>
 8000f24:	4618      	mov	r0, r3
 8000f26:	e6f8      	b.n	8000d1a <__udivmoddi4+0x92>
 8000f28:	454b      	cmp	r3, r9
 8000f2a:	d2a9      	bcs.n	8000e80 <__udivmoddi4+0x1f8>
 8000f2c:	ebb9 0802 	subs.w	r8, r9, r2
 8000f30:	eb64 0e0c 	sbc.w	lr, r4, ip
 8000f34:	3801      	subs	r0, #1
 8000f36:	e7a3      	b.n	8000e80 <__udivmoddi4+0x1f8>
 8000f38:	4646      	mov	r6, r8
 8000f3a:	e7ea      	b.n	8000f12 <__udivmoddi4+0x28a>
 8000f3c:	4620      	mov	r0, r4
 8000f3e:	e794      	b.n	8000e6a <__udivmoddi4+0x1e2>
 8000f40:	4640      	mov	r0, r8
 8000f42:	e7d1      	b.n	8000ee8 <__udivmoddi4+0x260>
 8000f44:	46d0      	mov	r8, sl
 8000f46:	e77b      	b.n	8000e40 <__udivmoddi4+0x1b8>
 8000f48:	3b02      	subs	r3, #2
 8000f4a:	4461      	add	r1, ip
 8000f4c:	e732      	b.n	8000db4 <__udivmoddi4+0x12c>
 8000f4e:	4630      	mov	r0, r6
 8000f50:	e709      	b.n	8000d66 <__udivmoddi4+0xde>
 8000f52:	4464      	add	r4, ip
 8000f54:	3802      	subs	r0, #2
 8000f56:	e742      	b.n	8000dde <__udivmoddi4+0x156>

08000f58 <__aeabi_idiv0>:
 8000f58:	4770      	bx	lr
 8000f5a:	bf00      	nop

08000f5c <send_uart_dma>:
 8000f5c:	b510      	push	{r4, lr}
 8000f5e:	4604      	mov	r4, r0
 8000f60:	f7ff f93e 	bl	80001e0 <strlen>
 8000f64:	2364      	movs	r3, #100	; 0x64
 8000f66:	b282      	uxth	r2, r0
 8000f68:	4621      	mov	r1, r4
 8000f6a:	4802      	ldr	r0, [pc, #8]	; (8000f74 <send_uart_dma+0x18>)
 8000f6c:	f004 ffaf 	bl	8005ece <HAL_UART_Transmit>
 8000f70:	bd10      	pop	{r4, pc}
 8000f72:	bf00      	nop
 8000f74:	200005d4 	.word	0x200005d4

08000f78 <map>:
 8000f78:	eeb4 0ae0 	vcmpe.f32	s0, s1
 8000f7c:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 8000f80:	d411      	bmi.n	8000fa6 <map+0x2e>
 8000f82:	eeb4 0ac1 	vcmpe.f32	s0, s2
 8000f86:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 8000f8a:	dc0f      	bgt.n	8000fac <map+0x34>
 8000f8c:	ee70 7a60 	vsub.f32	s15, s0, s1
 8000f90:	ee32 2a61 	vsub.f32	s4, s4, s3
 8000f94:	ee27 2a82 	vmul.f32	s4, s15, s4
 8000f98:	ee31 1a60 	vsub.f32	s2, s2, s1
 8000f9c:	ee82 0a01 	vdiv.f32	s0, s4, s2
 8000fa0:	ee30 0a21 	vadd.f32	s0, s0, s3
 8000fa4:	4770      	bx	lr
 8000fa6:	eeb0 0a61 	vmov.f32	s0, s3
 8000faa:	4770      	bx	lr
 8000fac:	eeb0 0a42 	vmov.f32	s0, s4
 8000fb0:	4770      	bx	lr

08000fb2 <Error_Handler>:
 8000fb2:	b672      	cpsid	i
 8000fb4:	e7fe      	b.n	8000fb4 <Error_Handler+0x2>
	...

08000fb8 <MX_USART1_UART_Init>:
 8000fb8:	b500      	push	{lr}
 8000fba:	b083      	sub	sp, #12
 8000fbc:	2300      	movs	r3, #0
 8000fbe:	9300      	str	r3, [sp, #0]
 8000fc0:	4a14      	ldr	r2, [pc, #80]	; (8001014 <MX_USART1_UART_Init+0x5c>)
 8000fc2:	6c51      	ldr	r1, [r2, #68]	; 0x44
 8000fc4:	f041 0110 	orr.w	r1, r1, #16
 8000fc8:	6451      	str	r1, [r2, #68]	; 0x44
 8000fca:	6c51      	ldr	r1, [r2, #68]	; 0x44
 8000fcc:	f001 0110 	and.w	r1, r1, #16
 8000fd0:	9100      	str	r1, [sp, #0]
 8000fd2:	9900      	ldr	r1, [sp, #0]
 8000fd4:	9301      	str	r3, [sp, #4]
 8000fd6:	6b11      	ldr	r1, [r2, #48]	; 0x30
 8000fd8:	f041 0101 	orr.w	r1, r1, #1
 8000fdc:	6311      	str	r1, [r2, #48]	; 0x30
 8000fde:	6b12      	ldr	r2, [r2, #48]	; 0x30
 8000fe0:	f002 0201 	and.w	r2, r2, #1
 8000fe4:	9201      	str	r2, [sp, #4]
 8000fe6:	9a01      	ldr	r2, [sp, #4]
 8000fe8:	480b      	ldr	r0, [pc, #44]	; (8001018 <MX_USART1_UART_Init+0x60>)
 8000fea:	4a0c      	ldr	r2, [pc, #48]	; (800101c <MX_USART1_UART_Init+0x64>)
 8000fec:	6002      	str	r2, [r0, #0]
 8000fee:	f44f 32e1 	mov.w	r2, #115200	; 0x1c200
 8000ff2:	6042      	str	r2, [r0, #4]
 8000ff4:	6183      	str	r3, [r0, #24]
 8000ff6:	220c      	movs	r2, #12
 8000ff8:	6142      	str	r2, [r0, #20]
 8000ffa:	61c3      	str	r3, [r0, #28]
 8000ffc:	6103      	str	r3, [r0, #16]
 8000ffe:	60c3      	str	r3, [r0, #12]
 8001000:	6083      	str	r3, [r0, #8]
 8001002:	f004 ff34 	bl	8005e6e <HAL_UART_Init>
 8001006:	b910      	cbnz	r0, 800100e <MX_USART1_UART_Init+0x56>
 8001008:	b003      	add	sp, #12
 800100a:	f85d fb04 	ldr.w	pc, [sp], #4
 800100e:	f7ff ffd0 	bl	8000fb2 <Error_Handler>
 8001012:	bf00      	nop
 8001014:	40023800 	.word	0x40023800
 8001018:	200005d4 	.word	0x200005d4
 800101c:	40011000 	.word	0x40011000

08001020 <SystemClock_Config>:
 8001020:	b500      	push	{lr}
 8001022:	b095      	sub	sp, #84	; 0x54
 8001024:	2230      	movs	r2, #48	; 0x30
 8001026:	2100      	movs	r1, #0
 8001028:	a808      	add	r0, sp, #32
 800102a:	f006 f815 	bl	8007058 <memset>
 800102e:	2300      	movs	r3, #0
 8001030:	9303      	str	r3, [sp, #12]
 8001032:	9304      	str	r3, [sp, #16]
 8001034:	9305      	str	r3, [sp, #20]
 8001036:	9306      	str	r3, [sp, #24]
 8001038:	9307      	str	r3, [sp, #28]
 800103a:	9301      	str	r3, [sp, #4]
 800103c:	4a1e      	ldr	r2, [pc, #120]	; (80010b8 <SystemClock_Config+0x98>)
 800103e:	6c11      	ldr	r1, [r2, #64]	; 0x40
 8001040:	f041 5180 	orr.w	r1, r1, #268435456	; 0x10000000
 8001044:	6411      	str	r1, [r2, #64]	; 0x40
 8001046:	6c12      	ldr	r2, [r2, #64]	; 0x40
 8001048:	f002 5280 	and.w	r2, r2, #268435456	; 0x10000000
 800104c:	9201      	str	r2, [sp, #4]
 800104e:	9a01      	ldr	r2, [sp, #4]
 8001050:	9302      	str	r3, [sp, #8]
 8001052:	4a1a      	ldr	r2, [pc, #104]	; (80010bc <SystemClock_Config+0x9c>)
 8001054:	6811      	ldr	r1, [r2, #0]
 8001056:	f441 4140 	orr.w	r1, r1, #49152	; 0xc000
 800105a:	6011      	str	r1, [r2, #0]
 800105c:	6812      	ldr	r2, [r2, #0]
 800105e:	f402 4240 	and.w	r2, r2, #49152	; 0xc000
 8001062:	9202      	str	r2, [sp, #8]
 8001064:	9a02      	ldr	r2, [sp, #8]
 8001066:	2202      	movs	r2, #2
 8001068:	9208      	str	r2, [sp, #32]
 800106a:	2101      	movs	r1, #1
 800106c:	910b      	str	r1, [sp, #44]	; 0x2c
 800106e:	2110      	movs	r1, #16
 8001070:	910c      	str	r1, [sp, #48]	; 0x30
 8001072:	920e      	str	r2, [sp, #56]	; 0x38
 8001074:	930f      	str	r3, [sp, #60]	; 0x3c
 8001076:	2308      	movs	r3, #8
 8001078:	9310      	str	r3, [sp, #64]	; 0x40
 800107a:	2364      	movs	r3, #100	; 0x64
 800107c:	9311      	str	r3, [sp, #68]	; 0x44
 800107e:	9212      	str	r2, [sp, #72]	; 0x48
 8001080:	2304      	movs	r3, #4
 8001082:	9313      	str	r3, [sp, #76]	; 0x4c
 8001084:	a808      	add	r0, sp, #32
 8001086:	f002 f9d9 	bl	800343c <HAL_RCC_OscConfig>
 800108a:	b988      	cbnz	r0, 80010b0 <SystemClock_Config+0x90>
 800108c:	230f      	movs	r3, #15
 800108e:	9303      	str	r3, [sp, #12]
 8001090:	2302      	movs	r3, #2
 8001092:	9304      	str	r3, [sp, #16]
 8001094:	2300      	movs	r3, #0
 8001096:	9305      	str	r3, [sp, #20]
 8001098:	f44f 5280 	mov.w	r2, #4096	; 0x1000
 800109c:	9206      	str	r2, [sp, #24]
 800109e:	9307      	str	r3, [sp, #28]
 80010a0:	2103      	movs	r1, #3
 80010a2:	a803      	add	r0, sp, #12
 80010a4:	f002 fc18 	bl	80038d8 <HAL_RCC_ClockConfig>
 80010a8:	b920      	cbnz	r0, 80010b4 <SystemClock_Config+0x94>
 80010aa:	b015      	add	sp, #84	; 0x54
 80010ac:	f85d fb04 	ldr.w	pc, [sp], #4
 80010b0:	f7ff ff7f 	bl	8000fb2 <Error_Handler>
 80010b4:	f7ff ff7d 	bl	8000fb2 <Error_Handler>
 80010b8:	40023800 	.word	0x40023800
 80010bc:	40007000 	.word	0x40007000

080010c0 <main>:
 80010c0:	b580      	push	{r7, lr}
 80010c2:	b088      	sub	sp, #32
 80010c4:	f005 fe58 	bl	8006d78 <HAL_Init>
 80010c8:	f7ff ffaa 	bl	8001020 <SystemClock_Config>
 80010cc:	2400      	movs	r4, #0
 80010ce:	4b87      	ldr	r3, [pc, #540]	; (80012ec <main+0x22c>)
 80010d0:	701c      	strb	r4, [r3, #0]
 80010d2:	4b87      	ldr	r3, [pc, #540]	; (80012f0 <main+0x230>)
 80010d4:	2202      	movs	r2, #2
 80010d6:	701a      	strb	r2, [r3, #0]
 80010d8:	4b86      	ldr	r3, [pc, #536]	; (80012f4 <main+0x234>)
 80010da:	2201      	movs	r2, #1
 80010dc:	701a      	strb	r2, [r3, #0]
 80010de:	f000 f965 	bl	80013ac <OUTPUT_PROTOCOL_INIT>
 80010e2:	f000 fb63 	bl	80017ac <INPUT_INIT>
 80010e6:	f7ff ff67 	bl	8000fb8 <MX_USART1_UART_Init>
 80010ea:	f000 fd71 	bl	8001bd0 <MPU6050_I2C_Initialization>
 80010ee:	f000 fe95 	bl	8001e1c <MPU6050_Initialization>
 80010f2:	4881      	ldr	r0, [pc, #516]	; (80012f8 <main+0x238>)
 80010f4:	f000 ff94 	bl	8002020 <MPU6050_Calibration>
 80010f8:	9407      	str	r4, [sp, #28]
 80010fa:	4a80      	ldr	r2, [pc, #512]	; (80012fc <main+0x23c>)
 80010fc:	6c13      	ldr	r3, [r2, #64]	; 0x40
 80010fe:	f043 0308 	orr.w	r3, r3, #8
 8001102:	6413      	str	r3, [r2, #64]	; 0x40
 8001104:	f5a2 320b 	sub.w	r2, r2, #142336	; 0x22c00
 8001108:	6813      	ldr	r3, [r2, #0]
 800110a:	f043 0301 	orr.w	r3, r3, #1
 800110e:	6013      	str	r3, [r2, #0]
 8001110:	4b76      	ldr	r3, [pc, #472]	; (80012ec <main+0x22c>)
 8001112:	781b      	ldrb	r3, [r3, #0]
 8001114:	2b01      	cmp	r3, #1
 8001116:	d031      	beq.n	800117c <main+0xbc>
 8001118:	2b02      	cmp	r3, #2
 800111a:	d04d      	beq.n	80011b8 <main+0xf8>
 800111c:	b10b      	cbz	r3, 8001122 <main+0x62>
 800111e:	f7ff ff48 	bl	8000fb2 <Error_Handler>
 8001122:	f000 fdf5 	bl	8001d10 <MPU6050_whoami_check>
 8001126:	4b76      	ldr	r3, [pc, #472]	; (8001300 <main+0x240>)
 8001128:	781b      	ldrb	r3, [r3, #0]
 800112a:	b1e3      	cbz	r3, 8001166 <main+0xa6>
 800112c:	f000 fa18 	bl	8001560 <OUTPUT_DMA_IT_ENABLE>
 8001130:	f000 fa2e 	bl	8001590 <send_dshot_arming_sequence>
 8001134:	4b72      	ldr	r3, [pc, #456]	; (8001300 <main+0x240>)
 8001136:	781b      	ldrb	r3, [r3, #0]
 8001138:	2b00      	cmp	r3, #0
 800113a:	d0e9      	beq.n	8001110 <main+0x50>
 800113c:	4b71      	ldr	r3, [pc, #452]	; (8001304 <main+0x244>)
 800113e:	781b      	ldrb	r3, [r3, #0]
 8001140:	2b00      	cmp	r3, #0
 8001142:	d0e5      	beq.n	8001110 <main+0x50>
 8001144:	f001 fec8 	bl	8002ed8 <ekf_mpu6050_create>
 8001148:	f000 fdce 	bl	8001ce8 <MPU6050_I2C_IT_ENABLE>
 800114c:	f000 fdda 	bl	8001d04 <MPU6050_EXTI_IT_ENABLE>
 8001150:	f000 fa14 	bl	800157c <OUTPUT_BASE_TIM_IT_ENABLE>
 8001154:	f000 fb9e 	bl	8001894 <RC_INPUT_IT_ENABLE>
 8001158:	486b      	ldr	r0, [pc, #428]	; (8001308 <main+0x248>)
 800115a:	f7ff feff 	bl	8000f5c <send_uart_dma>
 800115e:	4b63      	ldr	r3, [pc, #396]	; (80012ec <main+0x22c>)
 8001160:	2201      	movs	r2, #1
 8001162:	701a      	strb	r2, [r3, #0]
 8001164:	e7d4      	b.n	8001110 <main+0x50>
 8001166:	4869      	ldr	r0, [pc, #420]	; (800130c <main+0x24c>)
 8001168:	f003 fb2a 	bl	80047c0 <HAL_I2C_DeInit>
 800116c:	f000 fd30 	bl	8001bd0 <MPU6050_I2C_Initialization>
 8001170:	f000 fe54 	bl	8001e1c <MPU6050_Initialization>
 8001174:	4860      	ldr	r0, [pc, #384]	; (80012f8 <main+0x238>)
 8001176:	f000 ff53 	bl	8002020 <MPU6050_Calibration>
 800117a:	e7d7      	b.n	800112c <main+0x6c>
 800117c:	4b64      	ldr	r3, [pc, #400]	; (8001310 <main+0x250>)
 800117e:	781b      	ldrb	r3, [r3, #0]
 8001180:	b9a3      	cbnz	r3, 80011ac <main+0xec>
 8001182:	4b5f      	ldr	r3, [pc, #380]	; (8001300 <main+0x240>)
 8001184:	781b      	ldrb	r3, [r3, #0]
 8001186:	b113      	cbz	r3, 800118e <main+0xce>
 8001188:	4b5e      	ldr	r3, [pc, #376]	; (8001304 <main+0x244>)
 800118a:	781b      	ldrb	r3, [r3, #0]
 800118c:	b913      	cbnz	r3, 8001194 <main+0xd4>
 800118e:	4b57      	ldr	r3, [pc, #348]	; (80012ec <main+0x22c>)
 8001190:	2200      	movs	r2, #0
 8001192:	701a      	strb	r2, [r3, #0]
 8001194:	f000 fc26 	bl	80019e4 <arming_condition_loop>
 8001198:	f000 facc 	bl	8001734 <send_arming_command>
 800119c:	2800      	cmp	r0, #0
 800119e:	d0b7      	beq.n	8001110 <main+0x50>
 80011a0:	f001 f98e 	bl	80024c0 <Pitch_PID_init>
 80011a4:	4b51      	ldr	r3, [pc, #324]	; (80012ec <main+0x22c>)
 80011a6:	2202      	movs	r2, #2
 80011a8:	701a      	strb	r2, [r3, #0]
 80011aa:	e7b1      	b.n	8001110 <main+0x50>
 80011ac:	4b58      	ldr	r3, [pc, #352]	; (8001310 <main+0x250>)
 80011ae:	2200      	movs	r2, #0
 80011b0:	701a      	strb	r2, [r3, #0]
 80011b2:	f001 f87d 	bl	80022b0 <MPU6050_GetData>
 80011b6:	e7e4      	b.n	8001182 <main+0xc2>
 80011b8:	4b55      	ldr	r3, [pc, #340]	; (8001310 <main+0x250>)
 80011ba:	781b      	ldrb	r3, [r3, #0]
 80011bc:	b983      	cbnz	r3, 80011e0 <main+0x120>
 80011be:	9a07      	ldr	r2, [sp, #28]
 80011c0:	4b54      	ldr	r3, [pc, #336]	; (8001314 <main+0x254>)
 80011c2:	429a      	cmp	r2, r3
 80011c4:	d81e      	bhi.n	8001204 <main+0x144>
 80011c6:	9b07      	ldr	r3, [sp, #28]
 80011c8:	3301      	adds	r3, #1
 80011ca:	9307      	str	r3, [sp, #28]
 80011cc:	f000 fc48 	bl	8001a60 <disarming_condition_loop>
 80011d0:	f000 fad0 	bl	8001774 <send_disarming_command>
 80011d4:	2800      	cmp	r0, #0
 80011d6:	d09b      	beq.n	8001110 <main+0x50>
 80011d8:	4b44      	ldr	r3, [pc, #272]	; (80012ec <main+0x22c>)
 80011da:	2201      	movs	r2, #1
 80011dc:	701a      	strb	r2, [r3, #0]
 80011de:	e797      	b.n	8001110 <main+0x50>
 80011e0:	4b4b      	ldr	r3, [pc, #300]	; (8001310 <main+0x250>)
 80011e2:	2200      	movs	r2, #0
 80011e4:	701a      	strb	r2, [r3, #0]
 80011e6:	f001 f863 	bl	80022b0 <MPU6050_GetData>
 80011ea:	f001 fea1 	bl	8002f30 <ekf_mpu6050_loop>
 80011ee:	4b4a      	ldr	r3, [pc, #296]	; (8001318 <main+0x258>)
 80011f0:	edd3 0a01 	vldr	s1, [r3, #4]
 80011f4:	4b49      	ldr	r3, [pc, #292]	; (800131c <main+0x25c>)
 80011f6:	ed93 0a01 	vldr	s0, [r3, #4]
 80011fa:	f001 f97f 	bl	80024fc <Pitch_PID_loop>
 80011fe:	f001 f9b5 	bl	800256c <set_motor_mixing_stabilized_mode>
 8001202:	e7dc      	b.n	80011be <main+0xfe>
 8001204:	4b44      	ldr	r3, [pc, #272]	; (8001318 <main+0x258>)
 8001206:	685d      	ldr	r5, [r3, #4]
 8001208:	6818      	ldr	r0, [r3, #0]
 800120a:	f7ff f9a5 	bl	8000558 <__aeabi_f2d>
 800120e:	4606      	mov	r6, r0
 8001210:	460f      	mov	r7, r1
 8001212:	4c3d      	ldr	r4, [pc, #244]	; (8001308 <main+0x248>)
 8001214:	4628      	mov	r0, r5
 8001216:	f7ff f99f 	bl	8000558 <__aeabi_f2d>
 800121a:	e9cd 0100 	strd	r0, r1, [sp]
 800121e:	4632      	mov	r2, r6
 8001220:	463b      	mov	r3, r7
 8001222:	493f      	ldr	r1, [pc, #252]	; (8001320 <main+0x260>)
 8001224:	4620      	mov	r0, r4
 8001226:	f006 fbbd 	bl	80079a4 <siprintf>
 800122a:	4620      	mov	r0, r4
 800122c:	f7ff fe96 	bl	8000f5c <send_uart_dma>
 8001230:	4b3a      	ldr	r3, [pc, #232]	; (800131c <main+0x25c>)
 8001232:	685d      	ldr	r5, [r3, #4]
 8001234:	f8d3 8008 	ldr.w	r8, [r3, #8]
 8001238:	6818      	ldr	r0, [r3, #0]
 800123a:	f7ff f98d 	bl	8000558 <__aeabi_f2d>
 800123e:	4606      	mov	r6, r0
 8001240:	460f      	mov	r7, r1
 8001242:	4640      	mov	r0, r8
 8001244:	f7ff f988 	bl	8000558 <__aeabi_f2d>
 8001248:	e9cd 0102 	strd	r0, r1, [sp, #8]
 800124c:	4628      	mov	r0, r5
 800124e:	f7ff f983 	bl	8000558 <__aeabi_f2d>
 8001252:	e9cd 0100 	strd	r0, r1, [sp]
 8001256:	4632      	mov	r2, r6
 8001258:	463b      	mov	r3, r7
 800125a:	4932      	ldr	r1, [pc, #200]	; (8001324 <main+0x264>)
 800125c:	4620      	mov	r0, r4
 800125e:	f006 fba1 	bl	80079a4 <siprintf>
 8001262:	4620      	mov	r0, r4
 8001264:	f7ff fe7a 	bl	8000f5c <send_uart_dma>
 8001268:	4b2f      	ldr	r3, [pc, #188]	; (8001328 <main+0x268>)
 800126a:	685d      	ldr	r5, [r3, #4]
 800126c:	f8d3 8008 	ldr.w	r8, [r3, #8]
 8001270:	6818      	ldr	r0, [r3, #0]
 8001272:	f7ff f971 	bl	8000558 <__aeabi_f2d>
 8001276:	4606      	mov	r6, r0
 8001278:	460f      	mov	r7, r1
 800127a:	4640      	mov	r0, r8
 800127c:	f7ff f96c 	bl	8000558 <__aeabi_f2d>
 8001280:	e9cd 0102 	strd	r0, r1, [sp, #8]
 8001284:	4628      	mov	r0, r5
 8001286:	f7ff f967 	bl	8000558 <__aeabi_f2d>
 800128a:	e9cd 0100 	strd	r0, r1, [sp]
 800128e:	4632      	mov	r2, r6
 8001290:	463b      	mov	r3, r7
 8001292:	4926      	ldr	r1, [pc, #152]	; (800132c <main+0x26c>)
 8001294:	4620      	mov	r0, r4
 8001296:	f006 fb85 	bl	80079a4 <siprintf>
 800129a:	4620      	mov	r0, r4
 800129c:	f7ff fe5e 	bl	8000f5c <send_uart_dma>
 80012a0:	4b23      	ldr	r3, [pc, #140]	; (8001330 <main+0x270>)
 80012a2:	685d      	ldr	r5, [r3, #4]
 80012a4:	f8d3 8008 	ldr.w	r8, [r3, #8]
 80012a8:	f8d3 900c 	ldr.w	r9, [r3, #12]
 80012ac:	6818      	ldr	r0, [r3, #0]
 80012ae:	f7ff f953 	bl	8000558 <__aeabi_f2d>
 80012b2:	4606      	mov	r6, r0
 80012b4:	460f      	mov	r7, r1
 80012b6:	4648      	mov	r0, r9
 80012b8:	f7ff f94e 	bl	8000558 <__aeabi_f2d>
 80012bc:	e9cd 0104 	strd	r0, r1, [sp, #16]
 80012c0:	4640      	mov	r0, r8
 80012c2:	f7ff f949 	bl	8000558 <__aeabi_f2d>
 80012c6:	e9cd 0102 	strd	r0, r1, [sp, #8]
 80012ca:	4628      	mov	r0, r5
 80012cc:	f7ff f944 	bl	8000558 <__aeabi_f2d>
 80012d0:	e9cd 0100 	strd	r0, r1, [sp]
 80012d4:	4632      	mov	r2, r6
 80012d6:	463b      	mov	r3, r7
 80012d8:	4916      	ldr	r1, [pc, #88]	; (8001334 <main+0x274>)
 80012da:	4620      	mov	r0, r4
 80012dc:	f006 fb62 	bl	80079a4 <siprintf>
 80012e0:	4620      	mov	r0, r4
 80012e2:	f7ff fe3b 	bl	8000f5c <send_uart_dma>
 80012e6:	2300      	movs	r3, #0
 80012e8:	9307      	str	r3, [sp, #28]
 80012ea:	e76c      	b.n	80011c6 <main+0x106>
 80012ec:	2000023c 	.word	0x2000023c
 80012f0:	2000062c 	.word	0x2000062c
 80012f4:	20000778 	.word	0x20000778
 80012f8:	200007b0 	.word	0x200007b0
 80012fc:	40023800 	.word	0x40023800
 8001300:	200007f5 	.word	0x200007f5
 8001304:	20000748 	.word	0x20000748
 8001308:	20000240 	.word	0x20000240
 800130c:	20000460 	.word	0x20000460
 8001310:	200007f4 	.word	0x200007f4
 8001314:	000f423f 	.word	0x000f423f
 8001318:	20000784 	.word	0x20000784
 800131c:	2000074c 	.word	0x2000074c
 8001320:	0800a6a8 	.word	0x0800a6a8
 8001324:	0800a6cc 	.word	0x0800a6cc
 8001328:	20000818 	.word	0x20000818
 800132c:	0800a708 	.word	0x0800a708
 8001330:	2000061c 	.word	0x2000061c
 8001334:	0800a738 	.word	0x0800a738

08001338 <DSHOT_prepare_packet>:
 8001338:	0040      	lsls	r0, r0, #1
 800133a:	b283      	uxth	r3, r0
 800133c:	f3c0 100b 	ubfx	r0, r0, #4, #12
 8001340:	4058      	eors	r0, r3
 8001342:	ea80 2013 	eor.w	r0, r0, r3, lsr #8
 8001346:	011b      	lsls	r3, r3, #4
 8001348:	b29b      	uxth	r3, r3
 800134a:	f000 000f 	and.w	r0, r0, #15
 800134e:	4318      	orrs	r0, r3
 8001350:	4770      	bx	lr

08001352 <DSHOT_packet_to_PWM>:
 8001352:	2300      	movs	r3, #0
 8001354:	e006      	b.n	8001364 <DSHOT_packet_to_PWM+0x12>
 8001356:	2282      	movs	r2, #130	; 0x82
 8001358:	f841 2023 	str.w	r2, [r1, r3, lsl #2]
 800135c:	0040      	lsls	r0, r0, #1
 800135e:	b280      	uxth	r0, r0
 8001360:	3301      	adds	r3, #1
 8001362:	b2db      	uxtb	r3, r3
 8001364:	2b0f      	cmp	r3, #15
 8001366:	d804      	bhi.n	8001372 <DSHOT_packet_to_PWM+0x20>
 8001368:	f410 4f00 	tst.w	r0, #32768	; 0x8000
 800136c:	d1f3      	bne.n	8001356 <DSHOT_packet_to_PWM+0x4>
 800136e:	2237      	movs	r2, #55	; 0x37
 8001370:	e7f2      	b.n	8001358 <DSHOT_packet_to_PWM+0x6>
 8001372:	2300      	movs	r3, #0
 8001374:	640b      	str	r3, [r1, #64]	; 0x40
 8001376:	4770      	bx	lr

08001378 <Motor_Value_to_DShot_Value>:
 8001378:	b508      	push	{r3, lr}
 800137a:	ed9f 2a08 	vldr	s4, [pc, #32]	; 800139c <Motor_Value_to_DShot_Value+0x24>
 800137e:	eddf 1a08 	vldr	s3, [pc, #32]	; 80013a0 <Motor_Value_to_DShot_Value+0x28>
 8001382:	ed9f 1a08 	vldr	s2, [pc, #32]	; 80013a4 <Motor_Value_to_DShot_Value+0x2c>
 8001386:	eddf 0a08 	vldr	s1, [pc, #32]	; 80013a8 <Motor_Value_to_DShot_Value+0x30>
 800138a:	f7ff fdf5 	bl	8000f78 <map>
 800138e:	eebc 0ac0 	vcvt.u32.f32	s0, s0
 8001392:	ee10 3a10 	vmov	r3, s0
 8001396:	b298      	uxth	r0, r3
 8001398:	bd08      	pop	{r3, pc}
 800139a:	bf00      	nop
 800139c:	44ffe000 	.word	0x44ffe000
 80013a0:	42400000 	.word	0x42400000
 80013a4:	44f9e000 	.word	0x44f9e000
 80013a8:	00000000 	.word	0x00000000

080013ac <OUTPUT_PROTOCOL_INIT>:
 80013ac:	4b5f      	ldr	r3, [pc, #380]	; (800152c <OUTPUT_PROTOCOL_INIT+0x180>)
 80013ae:	781b      	ldrb	r3, [r3, #0]
 80013b0:	2b02      	cmp	r3, #2
 80013b2:	d000      	beq.n	80013b6 <OUTPUT_PROTOCOL_INIT+0xa>
 80013b4:	4770      	bx	lr
 80013b6:	b510      	push	{r4, lr}
 80013b8:	b08c      	sub	sp, #48	; 0x30
 80013ba:	2200      	movs	r2, #0
 80013bc:	9200      	str	r2, [sp, #0]
 80013be:	4b5c      	ldr	r3, [pc, #368]	; (8001530 <OUTPUT_PROTOCOL_INIT+0x184>)
 80013c0:	6c19      	ldr	r1, [r3, #64]	; 0x40
 80013c2:	f041 0101 	orr.w	r1, r1, #1
 80013c6:	6419      	str	r1, [r3, #64]	; 0x40
 80013c8:	6c19      	ldr	r1, [r3, #64]	; 0x40
 80013ca:	f001 0101 	and.w	r1, r1, #1
 80013ce:	9100      	str	r1, [sp, #0]
 80013d0:	9900      	ldr	r1, [sp, #0]
 80013d2:	9201      	str	r2, [sp, #4]
 80013d4:	6c19      	ldr	r1, [r3, #64]	; 0x40
 80013d6:	f041 0108 	orr.w	r1, r1, #8
 80013da:	6419      	str	r1, [r3, #64]	; 0x40
 80013dc:	6c19      	ldr	r1, [r3, #64]	; 0x40
 80013de:	f001 0108 	and.w	r1, r1, #8
 80013e2:	9101      	str	r1, [sp, #4]
 80013e4:	9901      	ldr	r1, [sp, #4]
 80013e6:	9202      	str	r2, [sp, #8]
 80013e8:	6c19      	ldr	r1, [r3, #64]	; 0x40
 80013ea:	f041 0104 	orr.w	r1, r1, #4
 80013ee:	6419      	str	r1, [r3, #64]	; 0x40
 80013f0:	6c19      	ldr	r1, [r3, #64]	; 0x40
 80013f2:	f001 0104 	and.w	r1, r1, #4
 80013f6:	9102      	str	r1, [sp, #8]
 80013f8:	9902      	ldr	r1, [sp, #8]
 80013fa:	9203      	str	r2, [sp, #12]
 80013fc:	6b19      	ldr	r1, [r3, #48]	; 0x30
 80013fe:	f041 0101 	orr.w	r1, r1, #1
 8001402:	6319      	str	r1, [r3, #48]	; 0x30
 8001404:	6b19      	ldr	r1, [r3, #48]	; 0x30
 8001406:	f001 0101 	and.w	r1, r1, #1
 800140a:	9103      	str	r1, [sp, #12]
 800140c:	9903      	ldr	r1, [sp, #12]
 800140e:	9204      	str	r2, [sp, #16]
 8001410:	6b19      	ldr	r1, [r3, #48]	; 0x30
 8001412:	f441 1100 	orr.w	r1, r1, #2097152	; 0x200000
 8001416:	6319      	str	r1, [r3, #48]	; 0x30
 8001418:	6b1b      	ldr	r3, [r3, #48]	; 0x30
 800141a:	f403 1300 	and.w	r3, r3, #2097152	; 0x200000
 800141e:	9304      	str	r3, [sp, #16]
 8001420:	9b04      	ldr	r3, [sp, #16]
 8001422:	4844      	ldr	r0, [pc, #272]	; (8001534 <OUTPUT_PROTOCOL_INIT+0x188>)
 8001424:	f04f 4380 	mov.w	r3, #1073741824	; 0x40000000
 8001428:	6003      	str	r3, [r0, #0]
 800142a:	6182      	str	r2, [r0, #24]
 800142c:	6102      	str	r2, [r0, #16]
 800142e:	6082      	str	r2, [r0, #8]
 8001430:	23a7      	movs	r3, #167	; 0xa7
 8001432:	60c3      	str	r3, [r0, #12]
 8001434:	6042      	str	r2, [r0, #4]
 8001436:	f005 f87b 	bl	8006530 <HAL_TIM_PWM_Init>
 800143a:	2800      	cmp	r0, #0
 800143c:	d161      	bne.n	8001502 <OUTPUT_PROTOCOL_INIT+0x156>
 800143e:	483e      	ldr	r0, [pc, #248]	; (8001538 <OUTPUT_PROTOCOL_INIT+0x18c>)
 8001440:	4b3e      	ldr	r3, [pc, #248]	; (800153c <OUTPUT_PROTOCOL_INIT+0x190>)
 8001442:	6003      	str	r3, [r0, #0]
 8001444:	2300      	movs	r3, #0
 8001446:	6183      	str	r3, [r0, #24]
 8001448:	6103      	str	r3, [r0, #16]
 800144a:	6083      	str	r3, [r0, #8]
 800144c:	22a7      	movs	r2, #167	; 0xa7
 800144e:	60c2      	str	r2, [r0, #12]
 8001450:	6043      	str	r3, [r0, #4]
 8001452:	f005 f86d 	bl	8006530 <HAL_TIM_PWM_Init>
 8001456:	2800      	cmp	r0, #0
 8001458:	d156      	bne.n	8001508 <OUTPUT_PROTOCOL_INIT+0x15c>
 800145a:	2200      	movs	r2, #0
 800145c:	9205      	str	r2, [sp, #20]
 800145e:	9206      	str	r2, [sp, #24]
 8001460:	9207      	str	r2, [sp, #28]
 8001462:	9208      	str	r2, [sp, #32]
 8001464:	9209      	str	r2, [sp, #36]	; 0x24
 8001466:	920a      	str	r2, [sp, #40]	; 0x28
 8001468:	920b      	str	r2, [sp, #44]	; 0x2c
 800146a:	2360      	movs	r3, #96	; 0x60
 800146c:	9305      	str	r3, [sp, #20]
 800146e:	f44f 7300 	mov.w	r3, #512	; 0x200
 8001472:	930b      	str	r3, [sp, #44]	; 0x2c
 8001474:	2308      	movs	r3, #8
 8001476:	9308      	str	r3, [sp, #32]
 8001478:	a905      	add	r1, sp, #20
 800147a:	482e      	ldr	r0, [pc, #184]	; (8001534 <OUTPUT_PROTOCOL_INIT+0x188>)
 800147c:	f005 f8e2 	bl	8006644 <HAL_TIM_PWM_ConfigChannel>
 8001480:	2800      	cmp	r0, #0
 8001482:	d144      	bne.n	800150e <OUTPUT_PROTOCOL_INIT+0x162>
 8001484:	2204      	movs	r2, #4
 8001486:	a905      	add	r1, sp, #20
 8001488:	482a      	ldr	r0, [pc, #168]	; (8001534 <OUTPUT_PROTOCOL_INIT+0x188>)
 800148a:	f005 f8db 	bl	8006644 <HAL_TIM_PWM_ConfigChannel>
 800148e:	2800      	cmp	r0, #0
 8001490:	d140      	bne.n	8001514 <OUTPUT_PROTOCOL_INIT+0x168>
 8001492:	2208      	movs	r2, #8
 8001494:	a905      	add	r1, sp, #20
 8001496:	4828      	ldr	r0, [pc, #160]	; (8001538 <OUTPUT_PROTOCOL_INIT+0x18c>)
 8001498:	f005 f8d4 	bl	8006644 <HAL_TIM_PWM_ConfigChannel>
 800149c:	2800      	cmp	r0, #0
 800149e:	d13c      	bne.n	800151a <OUTPUT_PROTOCOL_INIT+0x16e>
 80014a0:	220c      	movs	r2, #12
 80014a2:	a905      	add	r1, sp, #20
 80014a4:	4824      	ldr	r0, [pc, #144]	; (8001538 <OUTPUT_PROTOCOL_INIT+0x18c>)
 80014a6:	f005 f8cd 	bl	8006644 <HAL_TIM_PWM_ConfigChannel>
 80014aa:	2800      	cmp	r0, #0
 80014ac:	d138      	bne.n	8001520 <OUTPUT_PROTOCOL_INIT+0x174>
 80014ae:	4824      	ldr	r0, [pc, #144]	; (8001540 <OUTPUT_PROTOCOL_INIT+0x194>)
 80014b0:	4b24      	ldr	r3, [pc, #144]	; (8001544 <OUTPUT_PROTOCOL_INIT+0x198>)
 80014b2:	6003      	str	r3, [r0, #0]
 80014b4:	2300      	movs	r3, #0
 80014b6:	6183      	str	r3, [r0, #24]
 80014b8:	6103      	str	r3, [r0, #16]
 80014ba:	6083      	str	r3, [r0, #8]
 80014bc:	f64f 72ff 	movw	r2, #65535	; 0xffff
 80014c0:	60c2      	str	r2, [r0, #12]
 80014c2:	6043      	str	r3, [r0, #4]
 80014c4:	f005 f808 	bl	80064d8 <HAL_TIM_Base_Init>
 80014c8:	bb68      	cbnz	r0, 8001526 <OUTPUT_PROTOCOL_INIT+0x17a>
 80014ca:	2444      	movs	r4, #68	; 0x44
 80014cc:	4622      	mov	r2, r4
 80014ce:	2100      	movs	r1, #0
 80014d0:	481d      	ldr	r0, [pc, #116]	; (8001548 <OUTPUT_PROTOCOL_INIT+0x19c>)
 80014d2:	f005 fdc1 	bl	8007058 <memset>
 80014d6:	4622      	mov	r2, r4
 80014d8:	2100      	movs	r1, #0
 80014da:	481c      	ldr	r0, [pc, #112]	; (800154c <OUTPUT_PROTOCOL_INIT+0x1a0>)
 80014dc:	f005 fdbc 	bl	8007058 <memset>
 80014e0:	4622      	mov	r2, r4
 80014e2:	2100      	movs	r1, #0
 80014e4:	481a      	ldr	r0, [pc, #104]	; (8001550 <OUTPUT_PROTOCOL_INIT+0x1a4>)
 80014e6:	f005 fdb7 	bl	8007058 <memset>
 80014ea:	4622      	mov	r2, r4
 80014ec:	2100      	movs	r1, #0
 80014ee:	4819      	ldr	r0, [pc, #100]	; (8001554 <OUTPUT_PROTOCOL_INIT+0x1a8>)
 80014f0:	f005 fdb2 	bl	8007058 <memset>
 80014f4:	2300      	movs	r3, #0
 80014f6:	4a18      	ldr	r2, [pc, #96]	; (8001558 <OUTPUT_PROTOCOL_INIT+0x1ac>)
 80014f8:	7013      	strb	r3, [r2, #0]
 80014fa:	4a18      	ldr	r2, [pc, #96]	; (800155c <OUTPUT_PROTOCOL_INIT+0x1b0>)
 80014fc:	7013      	strb	r3, [r2, #0]
 80014fe:	b00c      	add	sp, #48	; 0x30
 8001500:	bd10      	pop	{r4, pc}
 8001502:	f7ff fd56 	bl	8000fb2 <Error_Handler>
 8001506:	e79a      	b.n	800143e <OUTPUT_PROTOCOL_INIT+0x92>
 8001508:	f7ff fd53 	bl	8000fb2 <Error_Handler>
 800150c:	e7a5      	b.n	800145a <OUTPUT_PROTOCOL_INIT+0xae>
 800150e:	f7ff fd50 	bl	8000fb2 <Error_Handler>
 8001512:	e7b7      	b.n	8001484 <OUTPUT_PROTOCOL_INIT+0xd8>
 8001514:	f7ff fd4d 	bl	8000fb2 <Error_Handler>
 8001518:	e7bb      	b.n	8001492 <OUTPUT_PROTOCOL_INIT+0xe6>
 800151a:	f7ff fd4a 	bl	8000fb2 <Error_Handler>
 800151e:	e7bf      	b.n	80014a0 <OUTPUT_PROTOCOL_INIT+0xf4>
 8001520:	f7ff fd47 	bl	8000fb2 <Error_Handler>
 8001524:	e7c3      	b.n	80014ae <OUTPUT_PROTOCOL_INIT+0x102>
 8001526:	f7ff fd44 	bl	8000fb2 <Error_Handler>
 800152a:	e7ce      	b.n	80014ca <OUTPUT_PROTOCOL_INIT+0x11e>
 800152c:	2000062c 	.word	0x2000062c
 8001530:	40023800 	.word	0x40023800
 8001534:	200004b4 	.word	0x200004b4
 8001538:	2000058c 	.word	0x2000058c
 800153c:	40000c00 	.word	0x40000c00
 8001540:	20000544 	.word	0x20000544
 8001544:	40000800 	.word	0x40000800
 8001548:	20000638 	.word	0x20000638
 800154c:	2000067c 	.word	0x2000067c
 8001550:	200006c0 	.word	0x200006c0
 8001554:	20000704 	.word	0x20000704
 8001558:	20000748 	.word	0x20000748
 800155c:	20000635 	.word	0x20000635

08001560 <OUTPUT_DMA_IT_ENABLE>:
 8001560:	b508      	push	{r3, lr}
 8001562:	2010      	movs	r0, #16
 8001564:	f005 fbae 	bl	8006cc4 <HAL_NVIC_EnableIRQ>
 8001568:	2011      	movs	r0, #17
 800156a:	f005 fbab 	bl	8006cc4 <HAL_NVIC_EnableIRQ>
 800156e:	200b      	movs	r0, #11
 8001570:	f005 fba8 	bl	8006cc4 <HAL_NVIC_EnableIRQ>
 8001574:	200c      	movs	r0, #12
 8001576:	f005 fba5 	bl	8006cc4 <HAL_NVIC_EnableIRQ>
 800157a:	bd08      	pop	{r3, pc}

0800157c <OUTPUT_BASE_TIM_IT_ENABLE>:
 800157c:	b508      	push	{r3, lr}
 800157e:	201e      	movs	r0, #30
 8001580:	f005 fba0 	bl	8006cc4 <HAL_NVIC_EnableIRQ>
 8001584:	4801      	ldr	r0, [pc, #4]	; (800158c <OUTPUT_BASE_TIM_IT_ENABLE+0x10>)
 8001586:	f004 fddf 	bl	8006148 <HAL_TIM_Base_Start_IT>
 800158a:	bd08      	pop	{r3, pc}
 800158c:	20000544 	.word	0x20000544

08001590 <send_dshot_arming_sequence>:
 8001590:	b538      	push	{r3, r4, r5, lr}
 8001592:	2400      	movs	r4, #0
 8001594:	e006      	b.n	80015a4 <send_dshot_arming_sequence+0x14>
 8001596:	4b1b      	ldr	r3, [pc, #108]	; (8001604 <send_dshot_arming_sequence+0x74>)
 8001598:	2200      	movs	r2, #0
 800159a:	701a      	strb	r2, [r3, #0]
 800159c:	2001      	movs	r0, #1
 800159e:	f005 fc17 	bl	8006dd0 <HAL_Delay>
 80015a2:	3401      	adds	r4, #1
 80015a4:	f5b4 6ffa 	cmp.w	r4, #2000	; 0x7d0
 80015a8:	d22a      	bcs.n	8001600 <send_dshot_arming_sequence+0x70>
 80015aa:	2000      	movs	r0, #0
 80015ac:	f7ff fec4 	bl	8001338 <DSHOT_prepare_packet>
 80015b0:	4d15      	ldr	r5, [pc, #84]	; (8001608 <send_dshot_arming_sequence+0x78>)
 80015b2:	4629      	mov	r1, r5
 80015b4:	f7ff fecd 	bl	8001352 <DSHOT_packet_to_PWM>
 80015b8:	2311      	movs	r3, #17
 80015ba:	462a      	mov	r2, r5
 80015bc:	2100      	movs	r1, #0
 80015be:	4813      	ldr	r0, [pc, #76]	; (800160c <send_dshot_arming_sequence+0x7c>)
 80015c0:	f005 f954 	bl	800686c <HAL_TIM_PWM_Start_DMA>
 80015c4:	2801      	cmp	r0, #1
 80015c6:	d0e6      	beq.n	8001596 <send_dshot_arming_sequence+0x6>
 80015c8:	2311      	movs	r3, #17
 80015ca:	462a      	mov	r2, r5
 80015cc:	2104      	movs	r1, #4
 80015ce:	480f      	ldr	r0, [pc, #60]	; (800160c <send_dshot_arming_sequence+0x7c>)
 80015d0:	f005 f94c 	bl	800686c <HAL_TIM_PWM_Start_DMA>
 80015d4:	2801      	cmp	r0, #1
 80015d6:	d0de      	beq.n	8001596 <send_dshot_arming_sequence+0x6>
 80015d8:	2311      	movs	r3, #17
 80015da:	462a      	mov	r2, r5
 80015dc:	2108      	movs	r1, #8
 80015de:	480c      	ldr	r0, [pc, #48]	; (8001610 <send_dshot_arming_sequence+0x80>)
 80015e0:	f005 f944 	bl	800686c <HAL_TIM_PWM_Start_DMA>
 80015e4:	2801      	cmp	r0, #1
 80015e6:	d0d6      	beq.n	8001596 <send_dshot_arming_sequence+0x6>
 80015e8:	2311      	movs	r3, #17
 80015ea:	462a      	mov	r2, r5
 80015ec:	210c      	movs	r1, #12
 80015ee:	4808      	ldr	r0, [pc, #32]	; (8001610 <send_dshot_arming_sequence+0x80>)
 80015f0:	f005 f93c 	bl	800686c <HAL_TIM_PWM_Start_DMA>
 80015f4:	2801      	cmp	r0, #1
 80015f6:	d0ce      	beq.n	8001596 <send_dshot_arming_sequence+0x6>
 80015f8:	4b02      	ldr	r3, [pc, #8]	; (8001604 <send_dshot_arming_sequence+0x74>)
 80015fa:	2201      	movs	r2, #1
 80015fc:	701a      	strb	r2, [r3, #0]
 80015fe:	e7cd      	b.n	800159c <send_dshot_arming_sequence+0xc>
 8001600:	bd38      	pop	{r3, r4, r5, pc}
 8001602:	bf00      	nop
 8001604:	20000748 	.word	0x20000748
 8001608:	20000638 	.word	0x20000638
 800160c:	200004b4 	.word	0x200004b4
 8001610:	2000058c 	.word	0x2000058c

08001614 <SEND_MOTOR_OUTPUT>:
 8001614:	b510      	push	{r4, lr}
 8001616:	b084      	sub	sp, #16
 8001618:	2300      	movs	r3, #0
 800161a:	2b03      	cmp	r3, #3
 800161c:	dc17      	bgt.n	800164e <SEND_MOTOR_OUTPUT+0x3a>
 800161e:	4a36      	ldr	r2, [pc, #216]	; (80016f8 <SEND_MOTOR_OUTPUT+0xe4>)
 8001620:	eb02 0283 	add.w	r2, r2, r3, lsl #2
 8001624:	edd2 7a00 	vldr	s15, [r2]
 8001628:	eef5 7ac0 	vcmpe.f32	s15, #0.0
 800162c:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 8001630:	d443      	bmi.n	80016ba <SEND_MOTOR_OUTPUT+0xa6>
 8001632:	ed9f 7a32 	vldr	s14, [pc, #200]	; 80016fc <SEND_MOTOR_OUTPUT+0xe8>
 8001636:	eef4 7ac7 	vcmpe.f32	s15, s14
 800163a:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 800163e:	dc3c      	bgt.n	80016ba <SEND_MOTOR_OUTPUT+0xa6>
 8001640:	aa04      	add	r2, sp, #16
 8001642:	eb02 0283 	add.w	r2, r2, r3, lsl #2
 8001646:	ed42 7a04 	vstr	s15, [r2, #-16]
 800164a:	3301      	adds	r3, #1
 800164c:	e7e5      	b.n	800161a <SEND_MOTOR_OUTPUT+0x6>
 800164e:	2400      	movs	r4, #0
 8001650:	e004      	b.n	800165c <SEND_MOTOR_OUTPUT+0x48>
 8001652:	492b      	ldr	r1, [pc, #172]	; (8001700 <SEND_MOTOR_OUTPUT+0xec>)
 8001654:	f7ff fe7d 	bl	8001352 <DSHOT_packet_to_PWM>
 8001658:	3401      	adds	r4, #1
 800165a:	b2e4      	uxtb	r4, r4
 800165c:	2c03      	cmp	r4, #3
 800165e:	d821      	bhi.n	80016a4 <SEND_MOTOR_OUTPUT+0x90>
 8001660:	ab04      	add	r3, sp, #16
 8001662:	eb03 0384 	add.w	r3, r3, r4, lsl #2
 8001666:	ed13 0a04 	vldr	s0, [r3, #-16]
 800166a:	f7ff fe85 	bl	8001378 <Motor_Value_to_DShot_Value>
 800166e:	f7ff fe63 	bl	8001338 <DSHOT_prepare_packet>
 8001672:	2c03      	cmp	r4, #3
 8001674:	d8f0      	bhi.n	8001658 <SEND_MOTOR_OUTPUT+0x44>
 8001676:	a301      	add	r3, pc, #4	; (adr r3, 800167c <SEND_MOTOR_OUTPUT+0x68>)
 8001678:	f853 f024 	ldr.w	pc, [r3, r4, lsl #2]
 800167c:	08001653 	.word	0x08001653
 8001680:	0800168d 	.word	0x0800168d
 8001684:	08001695 	.word	0x08001695
 8001688:	0800169d 	.word	0x0800169d
 800168c:	491d      	ldr	r1, [pc, #116]	; (8001704 <SEND_MOTOR_OUTPUT+0xf0>)
 800168e:	f7ff fe60 	bl	8001352 <DSHOT_packet_to_PWM>
 8001692:	e7e1      	b.n	8001658 <SEND_MOTOR_OUTPUT+0x44>
 8001694:	491c      	ldr	r1, [pc, #112]	; (8001708 <SEND_MOTOR_OUTPUT+0xf4>)
 8001696:	f7ff fe5c 	bl	8001352 <DSHOT_packet_to_PWM>
 800169a:	e7dd      	b.n	8001658 <SEND_MOTOR_OUTPUT+0x44>
 800169c:	491b      	ldr	r1, [pc, #108]	; (800170c <SEND_MOTOR_OUTPUT+0xf8>)
 800169e:	f7ff fe58 	bl	8001352 <DSHOT_packet_to_PWM>
 80016a2:	e7d9      	b.n	8001658 <SEND_MOTOR_OUTPUT+0x44>
 80016a4:	2311      	movs	r3, #17
 80016a6:	4a16      	ldr	r2, [pc, #88]	; (8001700 <SEND_MOTOR_OUTPUT+0xec>)
 80016a8:	2100      	movs	r1, #0
 80016aa:	4819      	ldr	r0, [pc, #100]	; (8001710 <SEND_MOTOR_OUTPUT+0xfc>)
 80016ac:	f005 f8de 	bl	800686c <HAL_TIM_PWM_Start_DMA>
 80016b0:	2801      	cmp	r0, #1
 80016b2:	d104      	bne.n	80016be <SEND_MOTOR_OUTPUT+0xaa>
 80016b4:	4b17      	ldr	r3, [pc, #92]	; (8001714 <SEND_MOTOR_OUTPUT+0x100>)
 80016b6:	2200      	movs	r2, #0
 80016b8:	701a      	strb	r2, [r3, #0]
 80016ba:	b004      	add	sp, #16
 80016bc:	bd10      	pop	{r4, pc}
 80016be:	2311      	movs	r3, #17
 80016c0:	4a10      	ldr	r2, [pc, #64]	; (8001704 <SEND_MOTOR_OUTPUT+0xf0>)
 80016c2:	2104      	movs	r1, #4
 80016c4:	4812      	ldr	r0, [pc, #72]	; (8001710 <SEND_MOTOR_OUTPUT+0xfc>)
 80016c6:	f005 f8d1 	bl	800686c <HAL_TIM_PWM_Start_DMA>
 80016ca:	2801      	cmp	r0, #1
 80016cc:	d0f2      	beq.n	80016b4 <SEND_MOTOR_OUTPUT+0xa0>
 80016ce:	2311      	movs	r3, #17
 80016d0:	4a0d      	ldr	r2, [pc, #52]	; (8001708 <SEND_MOTOR_OUTPUT+0xf4>)
 80016d2:	2108      	movs	r1, #8
 80016d4:	4810      	ldr	r0, [pc, #64]	; (8001718 <SEND_MOTOR_OUTPUT+0x104>)
 80016d6:	f005 f8c9 	bl	800686c <HAL_TIM_PWM_Start_DMA>
 80016da:	2801      	cmp	r0, #1
 80016dc:	d0ea      	beq.n	80016b4 <SEND_MOTOR_OUTPUT+0xa0>
 80016de:	2311      	movs	r3, #17
 80016e0:	4a0a      	ldr	r2, [pc, #40]	; (800170c <SEND_MOTOR_OUTPUT+0xf8>)
 80016e2:	210c      	movs	r1, #12
 80016e4:	480c      	ldr	r0, [pc, #48]	; (8001718 <SEND_MOTOR_OUTPUT+0x104>)
 80016e6:	f005 f8c1 	bl	800686c <HAL_TIM_PWM_Start_DMA>
 80016ea:	2801      	cmp	r0, #1
 80016ec:	d0e2      	beq.n	80016b4 <SEND_MOTOR_OUTPUT+0xa0>
 80016ee:	4b09      	ldr	r3, [pc, #36]	; (8001714 <SEND_MOTOR_OUTPUT+0x100>)
 80016f0:	2201      	movs	r2, #1
 80016f2:	701a      	strb	r2, [r3, #0]
 80016f4:	e7e1      	b.n	80016ba <SEND_MOTOR_OUTPUT+0xa6>
 80016f6:	bf00      	nop
 80016f8:	2000061c 	.word	0x2000061c
 80016fc:	44fa0000 	.word	0x44fa0000
 8001700:	20000638 	.word	0x20000638
 8001704:	2000067c 	.word	0x2000067c
 8001708:	200006c0 	.word	0x200006c0
 800170c:	20000704 	.word	0x20000704
 8001710:	200004b4 	.word	0x200004b4
 8001714:	20000748 	.word	0x20000748
 8001718:	2000058c 	.word	0x2000058c

0800171c <HAL_TIM_PeriodElapsedCallback>:
 800171c:	b508      	push	{r3, lr}
 800171e:	6802      	ldr	r2, [r0, #0]
 8001720:	4b03      	ldr	r3, [pc, #12]	; (8001730 <HAL_TIM_PeriodElapsedCallback+0x14>)
 8001722:	429a      	cmp	r2, r3
 8001724:	d000      	beq.n	8001728 <HAL_TIM_PeriodElapsedCallback+0xc>
 8001726:	bd08      	pop	{r3, pc}
 8001728:	f7ff ff74 	bl	8001614 <SEND_MOTOR_OUTPUT>
 800172c:	e7fb      	b.n	8001726 <HAL_TIM_PeriodElapsedCallback+0xa>
 800172e:	bf00      	nop
 8001730:	40000800 	.word	0x40000800

08001734 <send_arming_command>:
 8001734:	b510      	push	{r4, lr}
 8001736:	4b0b      	ldr	r3, [pc, #44]	; (8001764 <send_arming_command+0x30>)
 8001738:	781c      	ldrb	r4, [r3, #0]
 800173a:	b184      	cbz	r4, 800175e <send_arming_command+0x2a>
 800173c:	4b0a      	ldr	r3, [pc, #40]	; (8001768 <send_arming_command+0x34>)
 800173e:	781b      	ldrb	r3, [r3, #0]
 8001740:	b963      	cbnz	r3, 800175c <send_arming_command+0x28>
 8001742:	4a0a      	ldr	r2, [pc, #40]	; (800176c <send_arming_command+0x38>)
 8001744:	7812      	ldrb	r2, [r2, #0]
 8001746:	b10a      	cbz	r2, 800174c <send_arming_command+0x18>
 8001748:	461c      	mov	r4, r3
 800174a:	e008      	b.n	800175e <send_arming_command+0x2a>
 800174c:	f005 fb3a 	bl	8006dc4 <HAL_GetTick>
 8001750:	4b07      	ldr	r3, [pc, #28]	; (8001770 <send_arming_command+0x3c>)
 8001752:	6018      	str	r0, [r3, #0]
 8001754:	4b05      	ldr	r3, [pc, #20]	; (800176c <send_arming_command+0x38>)
 8001756:	2201      	movs	r2, #1
 8001758:	701a      	strb	r2, [r3, #0]
 800175a:	e000      	b.n	800175e <send_arming_command+0x2a>
 800175c:	2400      	movs	r4, #0
 800175e:	4620      	mov	r0, r4
 8001760:	bd10      	pop	{r4, pc}
 8001762:	bf00      	nop
 8001764:	20000779 	.word	0x20000779
 8001768:	20000635 	.word	0x20000635
 800176c:	20000634 	.word	0x20000634
 8001770:	20000630 	.word	0x20000630

08001774 <send_disarming_command>:
 8001774:	4b09      	ldr	r3, [pc, #36]	; (800179c <send_disarming_command+0x28>)
 8001776:	781b      	ldrb	r3, [r3, #0]
 8001778:	b96b      	cbnz	r3, 8001796 <send_disarming_command+0x22>
 800177a:	4b09      	ldr	r3, [pc, #36]	; (80017a0 <send_disarming_command+0x2c>)
 800177c:	7818      	ldrb	r0, [r3, #0]
 800177e:	b158      	cbz	r0, 8001798 <send_disarming_command+0x24>
 8001780:	4a08      	ldr	r2, [pc, #32]	; (80017a4 <send_disarming_command+0x30>)
 8001782:	2300      	movs	r3, #0
 8001784:	6013      	str	r3, [r2, #0]
 8001786:	6053      	str	r3, [r2, #4]
 8001788:	6093      	str	r3, [r2, #8]
 800178a:	60d3      	str	r3, [r2, #12]
 800178c:	4a06      	ldr	r2, [pc, #24]	; (80017a8 <send_disarming_command+0x34>)
 800178e:	7013      	strb	r3, [r2, #0]
 8001790:	4a03      	ldr	r2, [pc, #12]	; (80017a0 <send_disarming_command+0x2c>)
 8001792:	7013      	strb	r3, [r2, #0]
 8001794:	4770      	bx	lr
 8001796:	2000      	movs	r0, #0
 8001798:	4770      	bx	lr
 800179a:	bf00      	nop
 800179c:	20000779 	.word	0x20000779
 80017a0:	20000635 	.word	0x20000635
 80017a4:	2000061c 	.word	0x2000061c
 80017a8:	20000781 	.word	0x20000781

080017ac <INPUT_INIT>:
 80017ac:	b500      	push	{lr}
 80017ae:	b087      	sub	sp, #28
 80017b0:	4a2e      	ldr	r2, [pc, #184]	; (800186c <INPUT_INIT+0xc0>)
 80017b2:	2300      	movs	r3, #0
 80017b4:	6013      	str	r3, [r2, #0]
 80017b6:	6053      	str	r3, [r2, #4]
 80017b8:	6093      	str	r3, [r2, #8]
 80017ba:	60d3      	str	r3, [r2, #12]
 80017bc:	4a2c      	ldr	r2, [pc, #176]	; (8001870 <INPUT_INIT+0xc4>)
 80017be:	6013      	str	r3, [r2, #0]
 80017c0:	6053      	str	r3, [r2, #4]
 80017c2:	6093      	str	r3, [r2, #8]
 80017c4:	60d3      	str	r3, [r2, #12]
 80017c6:	4a2b      	ldr	r2, [pc, #172]	; (8001874 <INPUT_INIT+0xc8>)
 80017c8:	6013      	str	r3, [r2, #0]
 80017ca:	6053      	str	r3, [r2, #4]
 80017cc:	6093      	str	r3, [r2, #8]
 80017ce:	4a2a      	ldr	r2, [pc, #168]	; (8001878 <INPUT_INIT+0xcc>)
 80017d0:	7013      	strb	r3, [r2, #0]
 80017d2:	4a2a      	ldr	r2, [pc, #168]	; (800187c <INPUT_INIT+0xd0>)
 80017d4:	8013      	strh	r3, [r2, #0]
 80017d6:	4b2a      	ldr	r3, [pc, #168]	; (8001880 <INPUT_INIT+0xd4>)
 80017d8:	781b      	ldrb	r3, [r3, #0]
 80017da:	2b01      	cmp	r3, #1
 80017dc:	d009      	beq.n	80017f2 <INPUT_INIT+0x46>
 80017de:	2100      	movs	r1, #0
 80017e0:	4828      	ldr	r0, [pc, #160]	; (8001884 <INPUT_INIT+0xd8>)
 80017e2:	f005 f971 	bl	8006ac8 <HAL_TIM_IC_Start_IT>
 80017e6:	4b28      	ldr	r3, [pc, #160]	; (8001888 <INPUT_INIT+0xdc>)
 80017e8:	2200      	movs	r2, #0
 80017ea:	701a      	strb	r2, [r3, #0]
 80017ec:	b007      	add	sp, #28
 80017ee:	f85d fb04 	ldr.w	pc, [sp], #4
 80017f2:	2300      	movs	r3, #0
 80017f4:	9300      	str	r3, [sp, #0]
 80017f6:	4a25      	ldr	r2, [pc, #148]	; (800188c <INPUT_INIT+0xe0>)
 80017f8:	6c11      	ldr	r1, [r2, #64]	; 0x40
 80017fa:	f041 0102 	orr.w	r1, r1, #2
 80017fe:	6411      	str	r1, [r2, #64]	; 0x40
 8001800:	6c11      	ldr	r1, [r2, #64]	; 0x40
 8001802:	f001 0102 	and.w	r1, r1, #2
 8001806:	9100      	str	r1, [sp, #0]
 8001808:	9900      	ldr	r1, [sp, #0]
 800180a:	9301      	str	r3, [sp, #4]
 800180c:	6b11      	ldr	r1, [r2, #48]	; 0x30
 800180e:	f041 0101 	orr.w	r1, r1, #1
 8001812:	6311      	str	r1, [r2, #48]	; 0x30
 8001814:	6b12      	ldr	r2, [r2, #48]	; 0x30
 8001816:	f002 0201 	and.w	r2, r2, #1
 800181a:	9201      	str	r2, [sp, #4]
 800181c:	9a01      	ldr	r2, [sp, #4]
 800181e:	4819      	ldr	r0, [pc, #100]	; (8001884 <INPUT_INIT+0xd8>)
 8001820:	4a1b      	ldr	r2, [pc, #108]	; (8001890 <INPUT_INIT+0xe4>)
 8001822:	6002      	str	r2, [r0, #0]
 8001824:	6183      	str	r3, [r0, #24]
 8001826:	6103      	str	r3, [r0, #16]
 8001828:	6083      	str	r3, [r0, #8]
 800182a:	f64f 72ff 	movw	r2, #65535	; 0xffff
 800182e:	60c2      	str	r2, [r0, #12]
 8001830:	2213      	movs	r2, #19
 8001832:	6042      	str	r2, [r0, #4]
 8001834:	6143      	str	r3, [r0, #20]
 8001836:	9302      	str	r3, [sp, #8]
 8001838:	9303      	str	r3, [sp, #12]
 800183a:	9304      	str	r3, [sp, #16]
 800183c:	9305      	str	r3, [sp, #20]
 800183e:	2305      	movs	r3, #5
 8001840:	9305      	str	r3, [sp, #20]
 8001842:	2302      	movs	r3, #2
 8001844:	9302      	str	r3, [sp, #8]
 8001846:	2301      	movs	r3, #1
 8001848:	9303      	str	r3, [sp, #12]
 800184a:	f004 fe9d 	bl	8006588 <HAL_TIM_IC_Init>
 800184e:	b948      	cbnz	r0, 8001864 <INPUT_INIT+0xb8>
 8001850:	2200      	movs	r2, #0
 8001852:	a902      	add	r1, sp, #8
 8001854:	480b      	ldr	r0, [pc, #44]	; (8001884 <INPUT_INIT+0xd8>)
 8001856:	f004 ff97 	bl	8006788 <HAL_TIM_IC_ConfigChannel>
 800185a:	2800      	cmp	r0, #0
 800185c:	d0bf      	beq.n	80017de <INPUT_INIT+0x32>
 800185e:	f7ff fba8 	bl	8000fb2 <Error_Handler>
 8001862:	e7bc      	b.n	80017de <INPUT_INIT+0x32>
 8001864:	f7ff fba5 	bl	8000fb2 <Error_Handler>
 8001868:	e7f2      	b.n	8001850 <INPUT_INIT+0xa4>
 800186a:	bf00      	nop
 800186c:	20000758 	.word	0x20000758
 8001870:	20000768 	.word	0x20000768
 8001874:	2000074c 	.word	0x2000074c
 8001878:	20000749 	.word	0x20000749
 800187c:	20000782 	.word	0x20000782
 8001880:	20000778 	.word	0x20000778
 8001884:	200004fc 	.word	0x200004fc
 8001888:	20000779 	.word	0x20000779
 800188c:	40023800 	.word	0x40023800
 8001890:	40000400 	.word	0x40000400

08001894 <RC_INPUT_IT_ENABLE>:
 8001894:	b508      	push	{r3, lr}
 8001896:	201d      	movs	r0, #29
 8001898:	f005 fa14 	bl	8006cc4 <HAL_NVIC_EnableIRQ>
 800189c:	bd08      	pop	{r3, pc}
	...

080018a0 <input_to_desired_angle_yaw_rate>:
 80018a0:	b538      	push	{r3, r4, r5, lr}
 80018a2:	ed2d 8b04 	vpush	{d8-d9}
 80018a6:	4d20      	ldr	r5, [pc, #128]	; (8001928 <input_to_desired_angle_yaw_rate+0x88>)
 80018a8:	882b      	ldrh	r3, [r5, #0]
 80018aa:	ee00 3a10 	vmov	s0, r3
 80018ae:	eddf 9a1f 	vldr	s19, [pc, #124]	; 800192c <input_to_desired_angle_yaw_rate+0x8c>
 80018b2:	ed9f 9a1f 	vldr	s18, [pc, #124]	; 8001930 <input_to_desired_angle_yaw_rate+0x90>
 80018b6:	eddf 8a1f 	vldr	s17, [pc, #124]	; 8001934 <input_to_desired_angle_yaw_rate+0x94>
 80018ba:	ed9f 8a1f 	vldr	s16, [pc, #124]	; 8001938 <input_to_desired_angle_yaw_rate+0x98>
 80018be:	eeb0 2a69 	vmov.f32	s4, s19
 80018c2:	eef0 1a49 	vmov.f32	s3, s18
 80018c6:	eeb0 1a68 	vmov.f32	s2, s17
 80018ca:	eef0 0a48 	vmov.f32	s1, s16
 80018ce:	eeb8 0a40 	vcvt.f32.u32	s0, s0
 80018d2:	f7ff fb51 	bl	8000f78 <map>
 80018d6:	4c19      	ldr	r4, [pc, #100]	; (800193c <input_to_desired_angle_yaw_rate+0x9c>)
 80018d8:	ed84 0a00 	vstr	s0, [r4]
 80018dc:	886b      	ldrh	r3, [r5, #2]
 80018de:	ee00 3a10 	vmov	s0, r3
 80018e2:	eeb0 2a69 	vmov.f32	s4, s19
 80018e6:	eef0 1a49 	vmov.f32	s3, s18
 80018ea:	eeb0 1a68 	vmov.f32	s2, s17
 80018ee:	eef0 0a48 	vmov.f32	s1, s16
 80018f2:	eeb8 0a40 	vcvt.f32.u32	s0, s0
 80018f6:	f7ff fb3f 	bl	8000f78 <map>
 80018fa:	ed84 0a01 	vstr	s0, [r4, #4]
 80018fe:	88eb      	ldrh	r3, [r5, #6]
 8001900:	ee00 3a10 	vmov	s0, r3
 8001904:	ed9f 2a0e 	vldr	s4, [pc, #56]	; 8001940 <input_to_desired_angle_yaw_rate+0xa0>
 8001908:	eddf 1a0e 	vldr	s3, [pc, #56]	; 8001944 <input_to_desired_angle_yaw_rate+0xa4>
 800190c:	eeb0 1a68 	vmov.f32	s2, s17
 8001910:	eef0 0a48 	vmov.f32	s1, s16
 8001914:	eeb8 0a40 	vcvt.f32.u32	s0, s0
 8001918:	f7ff fb2e 	bl	8000f78 <map>
 800191c:	ed84 0a02 	vstr	s0, [r4, #8]
 8001920:	ecbd 8b04 	vpop	{d8-d9}
 8001924:	bd38      	pop	{r3, r4, r5, pc}
 8001926:	bf00      	nop
 8001928:	20000758 	.word	0x20000758
 800192c:	42200000 	.word	0x42200000
 8001930:	c2200000 	.word	0xc2200000
 8001934:	461c4000 	.word	0x461c4000
 8001938:	459c4000 	.word	0x459c4000
 800193c:	2000074c 	.word	0x2000074c
 8001940:	42c80000 	.word	0x42c80000
 8001944:	c2c80000 	.word	0xc2c80000

08001948 <HAL_TIM_IC_CaptureCallback>:
 8001948:	b538      	push	{r3, r4, r5, lr}
 800194a:	6801      	ldr	r1, [r0, #0]
 800194c:	6b4a      	ldr	r2, [r1, #52]	; 0x34
 800194e:	b292      	uxth	r2, r2
 8001950:	4c1f      	ldr	r4, [pc, #124]	; (80019d0 <HAL_TIM_IC_CaptureCallback+0x88>)
 8001952:	8823      	ldrh	r3, [r4, #0]
 8001954:	1ad3      	subs	r3, r2, r3
 8001956:	8022      	strh	r2, [r4, #0]
 8001958:	4a1e      	ldr	r2, [pc, #120]	; (80019d4 <HAL_TIM_IC_CaptureCallback+0x8c>)
 800195a:	4291      	cmp	r1, r2
 800195c:	d000      	beq.n	8001960 <HAL_TIM_IC_CaptureCallback+0x18>
 800195e:	bd38      	pop	{r3, r4, r5, pc}
 8001960:	b29b      	uxth	r3, r3
 8001962:	7f02      	ldrb	r2, [r0, #28]
 8001964:	2a01      	cmp	r2, #1
 8001966:	d1fa      	bne.n	800195e <HAL_TIM_IC_CaptureCallback+0x16>
 8001968:	f642 22f8 	movw	r2, #11000	; 0x2af8
 800196c:	4293      	cmp	r3, r2
 800196e:	d91c      	bls.n	80019aa <HAL_TIM_IC_CaptureCallback+0x62>
 8001970:	4b19      	ldr	r3, [pc, #100]	; (80019d8 <HAL_TIM_IC_CaptureCallback+0x90>)
 8001972:	781b      	ldrb	r3, [r3, #0]
 8001974:	2b08      	cmp	r3, #8
 8001976:	d008      	beq.n	800198a <HAL_TIM_IC_CaptureCallback+0x42>
 8001978:	2300      	movs	r3, #0
 800197a:	4a17      	ldr	r2, [pc, #92]	; (80019d8 <HAL_TIM_IC_CaptureCallback+0x90>)
 800197c:	7013      	strb	r3, [r2, #0]
 800197e:	4a17      	ldr	r2, [pc, #92]	; (80019dc <HAL_TIM_IC_CaptureCallback+0x94>)
 8001980:	6013      	str	r3, [r2, #0]
 8001982:	6053      	str	r3, [r2, #4]
 8001984:	6093      	str	r3, [r2, #8]
 8001986:	60d3      	str	r3, [r2, #12]
 8001988:	e7e9      	b.n	800195e <HAL_TIM_IC_CaptureCallback+0x16>
 800198a:	4d15      	ldr	r5, [pc, #84]	; (80019e0 <HAL_TIM_IC_CaptureCallback+0x98>)
 800198c:	4c13      	ldr	r4, [pc, #76]	; (80019dc <HAL_TIM_IC_CaptureCallback+0x94>)
 800198e:	e894 000f 	ldmia.w	r4, {r0, r1, r2, r3}
 8001992:	e885 000f 	stmia.w	r5, {r0, r1, r2, r3}
 8001996:	f7ff ff83 	bl	80018a0 <input_to_desired_angle_yaw_rate>
 800199a:	2300      	movs	r3, #0
 800199c:	6023      	str	r3, [r4, #0]
 800199e:	6063      	str	r3, [r4, #4]
 80019a0:	60a3      	str	r3, [r4, #8]
 80019a2:	60e3      	str	r3, [r4, #12]
 80019a4:	4a0c      	ldr	r2, [pc, #48]	; (80019d8 <HAL_TIM_IC_CaptureCallback+0x90>)
 80019a6:	7013      	strb	r3, [r2, #0]
 80019a8:	e7d9      	b.n	800195e <HAL_TIM_IC_CaptureCallback+0x16>
 80019aa:	f5a3 5299 	sub.w	r2, r3, #4896	; 0x1320
 80019ae:	3a04      	subs	r2, #4
 80019b0:	b292      	uxth	r2, r2
 80019b2:	f241 71d4 	movw	r1, #6100	; 0x17d4
 80019b6:	428a      	cmp	r2, r1
 80019b8:	d8d1      	bhi.n	800195e <HAL_TIM_IC_CaptureCallback+0x16>
 80019ba:	4a07      	ldr	r2, [pc, #28]	; (80019d8 <HAL_TIM_IC_CaptureCallback+0x90>)
 80019bc:	7812      	ldrb	r2, [r2, #0]
 80019be:	2a07      	cmp	r2, #7
 80019c0:	d8cd      	bhi.n	800195e <HAL_TIM_IC_CaptureCallback+0x16>
 80019c2:	4906      	ldr	r1, [pc, #24]	; (80019dc <HAL_TIM_IC_CaptureCallback+0x94>)
 80019c4:	f821 3012 	strh.w	r3, [r1, r2, lsl #1]
 80019c8:	3201      	adds	r2, #1
 80019ca:	4b03      	ldr	r3, [pc, #12]	; (80019d8 <HAL_TIM_IC_CaptureCallback+0x90>)
 80019cc:	701a      	strb	r2, [r3, #0]
 80019ce:	e7c6      	b.n	800195e <HAL_TIM_IC_CaptureCallback+0x16>
 80019d0:	20000782 	.word	0x20000782
 80019d4:	40000400 	.word	0x40000400
 80019d8:	20000749 	.word	0x20000749
 80019dc:	20000768 	.word	0x20000768
 80019e0:	20000758 	.word	0x20000758

080019e4 <arming_condition_loop>:
 80019e4:	b508      	push	{r3, lr}
 80019e6:	4b19      	ldr	r3, [pc, #100]	; (8001a4c <arming_condition_loop+0x68>)
 80019e8:	781b      	ldrb	r3, [r3, #0]
 80019ea:	bb0b      	cbnz	r3, 8001a30 <arming_condition_loop+0x4c>
 80019ec:	4b18      	ldr	r3, [pc, #96]	; (8001a50 <arming_condition_loop+0x6c>)
 80019ee:	889a      	ldrh	r2, [r3, #4]
 80019f0:	f241 33ba 	movw	r3, #5050	; 0x13ba
 80019f4:	429a      	cmp	r2, r3
 80019f6:	d81b      	bhi.n	8001a30 <arming_condition_loop+0x4c>
 80019f8:	4b15      	ldr	r3, [pc, #84]	; (8001a50 <arming_condition_loop+0x6c>)
 80019fa:	88da      	ldrh	r2, [r3, #6]
 80019fc:	f242 730f 	movw	r3, #9999	; 0x270f
 8001a00:	429a      	cmp	r2, r3
 8001a02:	d915      	bls.n	8001a30 <arming_condition_loop+0x4c>
 8001a04:	4b13      	ldr	r3, [pc, #76]	; (8001a54 <arming_condition_loop+0x70>)
 8001a06:	781b      	ldrb	r3, [r3, #0]
 8001a08:	b1c3      	cbz	r3, 8001a3c <arming_condition_loop+0x58>
 8001a0a:	f005 f9db 	bl	8006dc4 <HAL_GetTick>
 8001a0e:	4b12      	ldr	r3, [pc, #72]	; (8001a58 <arming_condition_loop+0x74>)
 8001a10:	681b      	ldr	r3, [r3, #0]
 8001a12:	1ac0      	subs	r0, r0, r3
 8001a14:	f640 33b8 	movw	r3, #3000	; 0xbb8
 8001a18:	4298      	cmp	r0, r3
 8001a1a:	d90e      	bls.n	8001a3a <arming_condition_loop+0x56>
 8001a1c:	4b0b      	ldr	r3, [pc, #44]	; (8001a4c <arming_condition_loop+0x68>)
 8001a1e:	781b      	ldrb	r3, [r3, #0]
 8001a20:	b95b      	cbnz	r3, 8001a3a <arming_condition_loop+0x56>
 8001a22:	4b0e      	ldr	r3, [pc, #56]	; (8001a5c <arming_condition_loop+0x78>)
 8001a24:	781b      	ldrb	r3, [r3, #0]
 8001a26:	b943      	cbnz	r3, 8001a3a <arming_condition_loop+0x56>
 8001a28:	4b0c      	ldr	r3, [pc, #48]	; (8001a5c <arming_condition_loop+0x78>)
 8001a2a:	2201      	movs	r2, #1
 8001a2c:	701a      	strb	r2, [r3, #0]
 8001a2e:	e004      	b.n	8001a3a <arming_condition_loop+0x56>
 8001a30:	2300      	movs	r3, #0
 8001a32:	4a09      	ldr	r2, [pc, #36]	; (8001a58 <arming_condition_loop+0x74>)
 8001a34:	6013      	str	r3, [r2, #0]
 8001a36:	4a07      	ldr	r2, [pc, #28]	; (8001a54 <arming_condition_loop+0x70>)
 8001a38:	7013      	strb	r3, [r2, #0]
 8001a3a:	bd08      	pop	{r3, pc}
 8001a3c:	f005 f9c2 	bl	8006dc4 <HAL_GetTick>
 8001a40:	4b05      	ldr	r3, [pc, #20]	; (8001a58 <arming_condition_loop+0x74>)
 8001a42:	6018      	str	r0, [r3, #0]
 8001a44:	4b03      	ldr	r3, [pc, #12]	; (8001a54 <arming_condition_loop+0x70>)
 8001a46:	2201      	movs	r2, #1
 8001a48:	701a      	strb	r2, [r3, #0]
 8001a4a:	e7f6      	b.n	8001a3a <arming_condition_loop+0x56>
 8001a4c:	20000635 	.word	0x20000635
 8001a50:	20000758 	.word	0x20000758
 8001a54:	20000780 	.word	0x20000780
 8001a58:	2000077c 	.word	0x2000077c
 8001a5c:	20000779 	.word	0x20000779

08001a60 <disarming_condition_loop>:
 8001a60:	b508      	push	{r3, lr}
 8001a62:	4b16      	ldr	r3, [pc, #88]	; (8001abc <disarming_condition_loop+0x5c>)
 8001a64:	781b      	ldrb	r3, [r3, #0]
 8001a66:	b1db      	cbz	r3, 8001aa0 <disarming_condition_loop+0x40>
 8001a68:	4b15      	ldr	r3, [pc, #84]	; (8001ac0 <disarming_condition_loop+0x60>)
 8001a6a:	889a      	ldrh	r2, [r3, #4]
 8001a6c:	f241 33ba 	movw	r3, #5050	; 0x13ba
 8001a70:	429a      	cmp	r2, r3
 8001a72:	d815      	bhi.n	8001aa0 <disarming_condition_loop+0x40>
 8001a74:	4b13      	ldr	r3, [pc, #76]	; (8001ac4 <disarming_condition_loop+0x64>)
 8001a76:	781b      	ldrb	r3, [r3, #0]
 8001a78:	b1c3      	cbz	r3, 8001aac <disarming_condition_loop+0x4c>
 8001a7a:	f005 f9a3 	bl	8006dc4 <HAL_GetTick>
 8001a7e:	4b12      	ldr	r3, [pc, #72]	; (8001ac8 <disarming_condition_loop+0x68>)
 8001a80:	681b      	ldr	r3, [r3, #0]
 8001a82:	1ac0      	subs	r0, r0, r3
 8001a84:	f242 7310 	movw	r3, #10000	; 0x2710
 8001a88:	4298      	cmp	r0, r3
 8001a8a:	d90e      	bls.n	8001aaa <disarming_condition_loop+0x4a>
 8001a8c:	4b0b      	ldr	r3, [pc, #44]	; (8001abc <disarming_condition_loop+0x5c>)
 8001a8e:	781b      	ldrb	r3, [r3, #0]
 8001a90:	b15b      	cbz	r3, 8001aaa <disarming_condition_loop+0x4a>
 8001a92:	4b0e      	ldr	r3, [pc, #56]	; (8001acc <disarming_condition_loop+0x6c>)
 8001a94:	781b      	ldrb	r3, [r3, #0]
 8001a96:	b143      	cbz	r3, 8001aaa <disarming_condition_loop+0x4a>
 8001a98:	4b0c      	ldr	r3, [pc, #48]	; (8001acc <disarming_condition_loop+0x6c>)
 8001a9a:	2200      	movs	r2, #0
 8001a9c:	701a      	strb	r2, [r3, #0]
 8001a9e:	e004      	b.n	8001aaa <disarming_condition_loop+0x4a>
 8001aa0:	2300      	movs	r3, #0
 8001aa2:	4a09      	ldr	r2, [pc, #36]	; (8001ac8 <disarming_condition_loop+0x68>)
 8001aa4:	6013      	str	r3, [r2, #0]
 8001aa6:	4a07      	ldr	r2, [pc, #28]	; (8001ac4 <disarming_condition_loop+0x64>)
 8001aa8:	7013      	strb	r3, [r2, #0]
 8001aaa:	bd08      	pop	{r3, pc}
 8001aac:	f005 f98a 	bl	8006dc4 <HAL_GetTick>
 8001ab0:	4b05      	ldr	r3, [pc, #20]	; (8001ac8 <disarming_condition_loop+0x68>)
 8001ab2:	6018      	str	r0, [r3, #0]
 8001ab4:	4b03      	ldr	r3, [pc, #12]	; (8001ac4 <disarming_condition_loop+0x64>)
 8001ab6:	2201      	movs	r2, #1
 8001ab8:	701a      	strb	r2, [r3, #0]
 8001aba:	e7f6      	b.n	8001aaa <disarming_condition_loop+0x4a>
 8001abc:	20000635 	.word	0x20000635
 8001ac0:	20000758 	.word	0x20000758
 8001ac4:	20000781 	.word	0x20000781
 8001ac8:	2000077c 	.word	0x2000077c
 8001acc:	20000779 	.word	0x20000779

08001ad0 <uart1_send>:
 8001ad0:	b510      	push	{r4, lr}
 8001ad2:	4604      	mov	r4, r0
 8001ad4:	f7fe fb84 	bl	80001e0 <strlen>
 8001ad8:	f04f 33ff 	mov.w	r3, #4294967295
 8001adc:	b282      	uxth	r2, r0
 8001ade:	4621      	mov	r1, r4
 8001ae0:	4801      	ldr	r0, [pc, #4]	; (8001ae8 <uart1_send+0x18>)
 8001ae2:	f004 f9f4 	bl	8005ece <HAL_UART_Transmit>
 8001ae6:	bd10      	pop	{r4, pc}
 8001ae8:	200005d4 	.word	0x200005d4

08001aec <MPU6050_Writebyte>:
 8001aec:	b500      	push	{lr}
 8001aee:	b087      	sub	sp, #28
 8001af0:	4602      	mov	r2, r0
 8001af2:	f88d 1017 	strb.w	r1, [sp, #23]
 8001af6:	2301      	movs	r3, #1
 8001af8:	9302      	str	r3, [sp, #8]
 8001afa:	9301      	str	r3, [sp, #4]
 8001afc:	f10d 0117 	add.w	r1, sp, #23
 8001b00:	9100      	str	r1, [sp, #0]
 8001b02:	21d0      	movs	r1, #208	; 0xd0
 8001b04:	4807      	ldr	r0, [pc, #28]	; (8001b24 <MPU6050_Writebyte+0x38>)
 8001b06:	f002 fe75 	bl	80047f4 <HAL_I2C_Mem_Write>
 8001b0a:	2801      	cmp	r0, #1
 8001b0c:	d005      	beq.n	8001b1a <MPU6050_Writebyte+0x2e>
 8001b0e:	4b06      	ldr	r3, [pc, #24]	; (8001b28 <MPU6050_Writebyte+0x3c>)
 8001b10:	2201      	movs	r2, #1
 8001b12:	701a      	strb	r2, [r3, #0]
 8001b14:	b007      	add	sp, #28
 8001b16:	f85d fb04 	ldr.w	pc, [sp], #4
 8001b1a:	4b03      	ldr	r3, [pc, #12]	; (8001b28 <MPU6050_Writebyte+0x3c>)
 8001b1c:	2200      	movs	r2, #0
 8001b1e:	701a      	strb	r2, [r3, #0]
 8001b20:	e7f8      	b.n	8001b14 <MPU6050_Writebyte+0x28>
 8001b22:	bf00      	nop
 8001b24:	20000460 	.word	0x20000460
 8001b28:	200007f5 	.word	0x200007f5

08001b2c <MPU6050_Readbyte>:
 8001b2c:	b500      	push	{lr}
 8001b2e:	b085      	sub	sp, #20
 8001b30:	4602      	mov	r2, r0
 8001b32:	2301      	movs	r3, #1
 8001b34:	9302      	str	r3, [sp, #8]
 8001b36:	9301      	str	r3, [sp, #4]
 8001b38:	9100      	str	r1, [sp, #0]
 8001b3a:	21d0      	movs	r1, #208	; 0xd0
 8001b3c:	4807      	ldr	r0, [pc, #28]	; (8001b5c <MPU6050_Readbyte+0x30>)
 8001b3e:	f002 ff0b 	bl	8004958 <HAL_I2C_Mem_Read>
 8001b42:	2801      	cmp	r0, #1
 8001b44:	d005      	beq.n	8001b52 <MPU6050_Readbyte+0x26>
 8001b46:	4b06      	ldr	r3, [pc, #24]	; (8001b60 <MPU6050_Readbyte+0x34>)
 8001b48:	2201      	movs	r2, #1
 8001b4a:	701a      	strb	r2, [r3, #0]
 8001b4c:	b005      	add	sp, #20
 8001b4e:	f85d fb04 	ldr.w	pc, [sp], #4
 8001b52:	4b03      	ldr	r3, [pc, #12]	; (8001b60 <MPU6050_Readbyte+0x34>)
 8001b54:	2200      	movs	r2, #0
 8001b56:	701a      	strb	r2, [r3, #0]
 8001b58:	e7f8      	b.n	8001b4c <MPU6050_Readbyte+0x20>
 8001b5a:	bf00      	nop
 8001b5c:	20000460 	.word	0x20000460
 8001b60:	200007f5 	.word	0x200007f5

08001b64 <MPU6050_Readbytes>:
 8001b64:	b500      	push	{lr}
 8001b66:	b083      	sub	sp, #12
 8001b68:	9101      	str	r1, [sp, #4]
 8001b6a:	9200      	str	r2, [sp, #0]
 8001b6c:	2301      	movs	r3, #1
 8001b6e:	4602      	mov	r2, r0
 8001b70:	21d0      	movs	r1, #208	; 0xd0
 8001b72:	4807      	ldr	r0, [pc, #28]	; (8001b90 <MPU6050_Readbytes+0x2c>)
 8001b74:	f003 f86c 	bl	8004c50 <HAL_I2C_Mem_Read_IT>
 8001b78:	2801      	cmp	r0, #1
 8001b7a:	d005      	beq.n	8001b88 <MPU6050_Readbytes+0x24>
 8001b7c:	4b05      	ldr	r3, [pc, #20]	; (8001b94 <MPU6050_Readbytes+0x30>)
 8001b7e:	2201      	movs	r2, #1
 8001b80:	701a      	strb	r2, [r3, #0]
 8001b82:	b003      	add	sp, #12
 8001b84:	f85d fb04 	ldr.w	pc, [sp], #4
 8001b88:	4b02      	ldr	r3, [pc, #8]	; (8001b94 <MPU6050_Readbytes+0x30>)
 8001b8a:	2200      	movs	r2, #0
 8001b8c:	701a      	strb	r2, [r3, #0]
 8001b8e:	e7f8      	b.n	8001b82 <MPU6050_Readbytes+0x1e>
 8001b90:	20000460 	.word	0x20000460
 8001b94:	200007f5 	.word	0x200007f5

08001b98 <MPU6050_DataReadyISR>:
 8001b98:	b508      	push	{r3, lr}
 8001b9a:	4a03      	ldr	r2, [pc, #12]	; (8001ba8 <MPU6050_DataReadyISR+0x10>)
 8001b9c:	210e      	movs	r1, #14
 8001b9e:	203b      	movs	r0, #59	; 0x3b
 8001ba0:	f7ff ffe0 	bl	8001b64 <MPU6050_Readbytes>
 8001ba4:	bd08      	pop	{r3, pc}
 8001ba6:	bf00      	nop
 8001ba8:	20000808 	.word	0x20000808

08001bac <HAL_I2C_MemRxCpltCallback>:
 8001bac:	b410      	push	{r4}
 8001bae:	4b05      	ldr	r3, [pc, #20]	; (8001bc4 <HAL_I2C_MemRxCpltCallback+0x18>)
 8001bb0:	4c05      	ldr	r4, [pc, #20]	; (8001bc8 <HAL_I2C_MemRxCpltCallback+0x1c>)
 8001bb2:	cb0f      	ldmia	r3, {r0, r1, r2, r3}
 8001bb4:	c407      	stmia	r4!, {r0, r1, r2}
 8001bb6:	8023      	strh	r3, [r4, #0]
 8001bb8:	4b04      	ldr	r3, [pc, #16]	; (8001bcc <HAL_I2C_MemRxCpltCallback+0x20>)
 8001bba:	2201      	movs	r2, #1
 8001bbc:	701a      	strb	r2, [r3, #0]
 8001bbe:	f85d 4b04 	ldr.w	r4, [sp], #4
 8001bc2:	4770      	bx	lr
 8001bc4:	20000808 	.word	0x20000808
 8001bc8:	200007f8 	.word	0x200007f8
 8001bcc:	200007f4 	.word	0x200007f4

08001bd0 <MPU6050_I2C_Initialization>:
 8001bd0:	b570      	push	{r4, r5, r6, lr}
 8001bd2:	b088      	sub	sp, #32
 8001bd4:	2400      	movs	r4, #0
 8001bd6:	9400      	str	r4, [sp, #0]
 8001bd8:	4b37      	ldr	r3, [pc, #220]	; (8001cb8 <MPU6050_I2C_Initialization+0xe8>)
 8001bda:	6b1a      	ldr	r2, [r3, #48]	; 0x30
 8001bdc:	f042 0202 	orr.w	r2, r2, #2
 8001be0:	631a      	str	r2, [r3, #48]	; 0x30
 8001be2:	6b1a      	ldr	r2, [r3, #48]	; 0x30
 8001be4:	f002 0202 	and.w	r2, r2, #2
 8001be8:	9200      	str	r2, [sp, #0]
 8001bea:	9a00      	ldr	r2, [sp, #0]
 8001bec:	9401      	str	r4, [sp, #4]
 8001bee:	6b1a      	ldr	r2, [r3, #48]	; 0x30
 8001bf0:	f042 0204 	orr.w	r2, r2, #4
 8001bf4:	631a      	str	r2, [r3, #48]	; 0x30
 8001bf6:	6b1a      	ldr	r2, [r3, #48]	; 0x30
 8001bf8:	f002 0204 	and.w	r2, r2, #4
 8001bfc:	9201      	str	r2, [sp, #4]
 8001bfe:	9a01      	ldr	r2, [sp, #4]
 8001c00:	9402      	str	r4, [sp, #8]
 8001c02:	6c1a      	ldr	r2, [r3, #64]	; 0x40
 8001c04:	f442 1200 	orr.w	r2, r2, #2097152	; 0x200000
 8001c08:	641a      	str	r2, [r3, #64]	; 0x40
 8001c0a:	6c1a      	ldr	r2, [r3, #64]	; 0x40
 8001c0c:	f402 1200 	and.w	r2, r2, #2097152	; 0x200000
 8001c10:	9202      	str	r2, [sp, #8]
 8001c12:	9a02      	ldr	r2, [sp, #8]
 8001c14:	9403      	str	r4, [sp, #12]
 8001c16:	6c5a      	ldr	r2, [r3, #68]	; 0x44
 8001c18:	f442 4280 	orr.w	r2, r2, #16384	; 0x4000
 8001c1c:	645a      	str	r2, [r3, #68]	; 0x44
 8001c1e:	6c5b      	ldr	r3, [r3, #68]	; 0x44
 8001c20:	f403 4380 	and.w	r3, r3, #16384	; 0x4000
 8001c24:	9303      	str	r3, [sp, #12]
 8001c26:	9b03      	ldr	r3, [sp, #12]
 8001c28:	4d24      	ldr	r5, [pc, #144]	; (8001cbc <MPU6050_I2C_Initialization+0xec>)
 8001c2a:	4b25      	ldr	r3, [pc, #148]	; (8001cc0 <MPU6050_I2C_Initialization+0xf0>)
 8001c2c:	602b      	str	r3, [r5, #0]
 8001c2e:	4e25      	ldr	r6, [pc, #148]	; (8001cc4 <MPU6050_I2C_Initialization+0xf4>)
 8001c30:	606e      	str	r6, [r5, #4]
 8001c32:	9404      	str	r4, [sp, #16]
 8001c34:	9405      	str	r4, [sp, #20]
 8001c36:	9406      	str	r4, [sp, #24]
 8001c38:	9407      	str	r4, [sp, #28]
 8001c3a:	9304      	str	r3, [sp, #16]
 8001c3c:	2301      	movs	r3, #1
 8001c3e:	9307      	str	r3, [sp, #28]
 8001c40:	9305      	str	r3, [sp, #20]
 8001c42:	9306      	str	r3, [sp, #24]
 8001c44:	a904      	add	r1, sp, #16
 8001c46:	4628      	mov	r0, r5
 8001c48:	f005 f8d6 	bl	8006df8 <HAL_EXTI_SetConfigLine>
 8001c4c:	4632      	mov	r2, r6
 8001c4e:	4621      	mov	r1, r4
 8001c50:	4628      	mov	r0, r5
 8001c52:	f005 f981 	bl	8006f58 <HAL_EXTI_RegisterCallback>
 8001c56:	481c      	ldr	r0, [pc, #112]	; (8001cc8 <MPU6050_I2C_Initialization+0xf8>)
 8001c58:	4b1c      	ldr	r3, [pc, #112]	; (8001ccc <MPU6050_I2C_Initialization+0xfc>)
 8001c5a:	6003      	str	r3, [r0, #0]
 8001c5c:	4b1c      	ldr	r3, [pc, #112]	; (8001cd0 <MPU6050_I2C_Initialization+0x100>)
 8001c5e:	6043      	str	r3, [r0, #4]
 8001c60:	6084      	str	r4, [r0, #8]
 8001c62:	60c4      	str	r4, [r0, #12]
 8001c64:	f44f 4380 	mov.w	r3, #16384	; 0x4000
 8001c68:	6103      	str	r3, [r0, #16]
 8001c6a:	6144      	str	r4, [r0, #20]
 8001c6c:	6184      	str	r4, [r0, #24]
 8001c6e:	61c4      	str	r4, [r0, #28]
 8001c70:	6204      	str	r4, [r0, #32]
 8001c72:	f002 fcc7 	bl	8004604 <HAL_I2C_Init>
 8001c76:	b9d8      	cbnz	r0, 8001cb0 <MPU6050_I2C_Initialization+0xe0>
 8001c78:	2300      	movs	r3, #0
 8001c7a:	4a16      	ldr	r2, [pc, #88]	; (8001cd4 <MPU6050_I2C_Initialization+0x104>)
 8001c7c:	7013      	strb	r3, [r2, #0]
 8001c7e:	4a16      	ldr	r2, [pc, #88]	; (8001cd8 <MPU6050_I2C_Initialization+0x108>)
 8001c80:	7013      	strb	r3, [r2, #0]
 8001c82:	4a16      	ldr	r2, [pc, #88]	; (8001cdc <MPU6050_I2C_Initialization+0x10c>)
 8001c84:	6013      	str	r3, [r2, #0]
 8001c86:	6053      	str	r3, [r2, #4]
 8001c88:	6093      	str	r3, [r2, #8]
 8001c8a:	8193      	strh	r3, [r2, #12]
 8001c8c:	4a14      	ldr	r2, [pc, #80]	; (8001ce0 <MPU6050_I2C_Initialization+0x110>)
 8001c8e:	6013      	str	r3, [r2, #0]
 8001c90:	6053      	str	r3, [r2, #4]
 8001c92:	6093      	str	r3, [r2, #8]
 8001c94:	8193      	strh	r3, [r2, #12]
 8001c96:	4b13      	ldr	r3, [pc, #76]	; (8001ce4 <MPU6050_I2C_Initialization+0x114>)
 8001c98:	2200      	movs	r2, #0
 8001c9a:	621a      	str	r2, [r3, #32]
 8001c9c:	615a      	str	r2, [r3, #20]
 8001c9e:	609a      	str	r2, [r3, #8]
 8001ca0:	619a      	str	r2, [r3, #24]
 8001ca2:	60da      	str	r2, [r3, #12]
 8001ca4:	601a      	str	r2, [r3, #0]
 8001ca6:	61da      	str	r2, [r3, #28]
 8001ca8:	611a      	str	r2, [r3, #16]
 8001caa:	605a      	str	r2, [r3, #4]
 8001cac:	b008      	add	sp, #32
 8001cae:	bd70      	pop	{r4, r5, r6, pc}
 8001cb0:	f7ff f97f 	bl	8000fb2 <Error_Handler>
 8001cb4:	e7e0      	b.n	8001c78 <MPU6050_I2C_Initialization+0xa8>
 8001cb6:	bf00      	nop
 8001cb8:	40023800 	.word	0x40023800
 8001cbc:	20000458 	.word	0x20000458
 8001cc0:	06000003 	.word	0x06000003
 8001cc4:	08001b99 	.word	0x08001b99
 8001cc8:	20000460 	.word	0x20000460
 8001ccc:	40005400 	.word	0x40005400
 8001cd0:	00061a80 	.word	0x00061a80
 8001cd4:	200007f5 	.word	0x200007f5
 8001cd8:	200007f4 	.word	0x200007f4
 8001cdc:	200007f8 	.word	0x200007f8
 8001ce0:	20000808 	.word	0x20000808
 8001ce4:	20000784 	.word	0x20000784

08001ce8 <MPU6050_I2C_IT_ENABLE>:
 8001ce8:	b508      	push	{r3, lr}
 8001cea:	4b05      	ldr	r3, [pc, #20]	; (8001d00 <MPU6050_I2C_IT_ENABLE+0x18>)
 8001cec:	681a      	ldr	r2, [r3, #0]
 8001cee:	6853      	ldr	r3, [r2, #4]
 8001cf0:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 8001cf4:	6053      	str	r3, [r2, #4]
 8001cf6:	201f      	movs	r0, #31
 8001cf8:	f004 ffe4 	bl	8006cc4 <HAL_NVIC_EnableIRQ>
 8001cfc:	bd08      	pop	{r3, pc}
 8001cfe:	bf00      	nop
 8001d00:	20000460 	.word	0x20000460

08001d04 <MPU6050_EXTI_IT_ENABLE>:
 8001d04:	b508      	push	{r3, lr}
 8001d06:	2009      	movs	r0, #9
 8001d08:	f004 ffdc 	bl	8006cc4 <HAL_NVIC_EnableIRQ>
 8001d0c:	bd08      	pop	{r3, pc}
	...

08001d10 <MPU6050_whoami_check>:
 8001d10:	b510      	push	{r4, lr}
 8001d12:	b082      	sub	sp, #8
 8001d14:	2032      	movs	r0, #50	; 0x32
 8001d16:	f005 f85b 	bl	8006dd0 <HAL_Delay>
 8001d1a:	2400      	movs	r4, #0
 8001d1c:	f88d 4007 	strb.w	r4, [sp, #7]
 8001d20:	2c13      	cmp	r4, #19
 8001d22:	dc13      	bgt.n	8001d4c <MPU6050_whoami_check+0x3c>
 8001d24:	200a      	movs	r0, #10
 8001d26:	f005 f853 	bl	8006dd0 <HAL_Delay>
 8001d2a:	f10d 0107 	add.w	r1, sp, #7
 8001d2e:	2075      	movs	r0, #117	; 0x75
 8001d30:	f7ff fefc 	bl	8001b2c <MPU6050_Readbyte>
 8001d34:	f89d 3007 	ldrb.w	r3, [sp, #7]
 8001d38:	2b68      	cmp	r3, #104	; 0x68
 8001d3a:	d004      	beq.n	8001d46 <MPU6050_whoami_check+0x36>
 8001d3c:	4b04      	ldr	r3, [pc, #16]	; (8001d50 <MPU6050_whoami_check+0x40>)
 8001d3e:	2200      	movs	r2, #0
 8001d40:	701a      	strb	r2, [r3, #0]
 8001d42:	3401      	adds	r4, #1
 8001d44:	e7ec      	b.n	8001d20 <MPU6050_whoami_check+0x10>
 8001d46:	4b02      	ldr	r3, [pc, #8]	; (8001d50 <MPU6050_whoami_check+0x40>)
 8001d48:	2201      	movs	r2, #1
 8001d4a:	701a      	strb	r2, [r3, #0]
 8001d4c:	b002      	add	sp, #8
 8001d4e:	bd10      	pop	{r4, pc}
 8001d50:	200007f5 	.word	0x200007f5

08001d54 <MPU6050_Get6AxisRawData>:
 8001d54:	4b12      	ldr	r3, [pc, #72]	; (8001da0 <MPU6050_Get6AxisRawData+0x4c>)
 8001d56:	7819      	ldrb	r1, [r3, #0]
 8001d58:	785a      	ldrb	r2, [r3, #1]
 8001d5a:	ea42 2201 	orr.w	r2, r2, r1, lsl #8
 8001d5e:	8002      	strh	r2, [r0, #0]
 8001d60:	7899      	ldrb	r1, [r3, #2]
 8001d62:	78da      	ldrb	r2, [r3, #3]
 8001d64:	ea42 2201 	orr.w	r2, r2, r1, lsl #8
 8001d68:	8042      	strh	r2, [r0, #2]
 8001d6a:	7919      	ldrb	r1, [r3, #4]
 8001d6c:	795a      	ldrb	r2, [r3, #5]
 8001d6e:	ea42 2201 	orr.w	r2, r2, r1, lsl #8
 8001d72:	8082      	strh	r2, [r0, #4]
 8001d74:	7999      	ldrb	r1, [r3, #6]
 8001d76:	79da      	ldrb	r2, [r3, #7]
 8001d78:	ea42 2201 	orr.w	r2, r2, r1, lsl #8
 8001d7c:	80c2      	strh	r2, [r0, #6]
 8001d7e:	7a19      	ldrb	r1, [r3, #8]
 8001d80:	7a5a      	ldrb	r2, [r3, #9]
 8001d82:	ea42 2201 	orr.w	r2, r2, r1, lsl #8
 8001d86:	8102      	strh	r2, [r0, #8]
 8001d88:	7a99      	ldrb	r1, [r3, #10]
 8001d8a:	7ada      	ldrb	r2, [r3, #11]
 8001d8c:	ea42 2201 	orr.w	r2, r2, r1, lsl #8
 8001d90:	8142      	strh	r2, [r0, #10]
 8001d92:	7b1a      	ldrb	r2, [r3, #12]
 8001d94:	7b5b      	ldrb	r3, [r3, #13]
 8001d96:	ea43 2302 	orr.w	r3, r3, r2, lsl #8
 8001d9a:	8183      	strh	r3, [r0, #12]
 8001d9c:	4770      	bx	lr
 8001d9e:	bf00      	nop
 8001da0:	200007f8 	.word	0x200007f8

08001da4 <MPU6050_Get_LSB_Sensitivity>:
 8001da4:	2803      	cmp	r0, #3
 8001da6:	d806      	bhi.n	8001db6 <MPU6050_Get_LSB_Sensitivity+0x12>
 8001da8:	e8df f000 	tbb	[pc, r0]
 8001dac:	130f0b02 	.word	0x130f0b02
 8001db0:	4b14      	ldr	r3, [pc, #80]	; (8001e04 <MPU6050_Get_LSB_Sensitivity+0x60>)
 8001db2:	4a15      	ldr	r2, [pc, #84]	; (8001e08 <MPU6050_Get_LSB_Sensitivity+0x64>)
 8001db4:	601a      	str	r2, [r3, #0]
 8001db6:	2903      	cmp	r1, #3
 8001db8:	d822      	bhi.n	8001e00 <MPU6050_Get_LSB_Sensitivity+0x5c>
 8001dba:	e8df f001 	tbb	[pc, r1]
 8001dbe:	130e      	.short	0x130e
 8001dc0:	1d18      	.short	0x1d18
 8001dc2:	4b10      	ldr	r3, [pc, #64]	; (8001e04 <MPU6050_Get_LSB_Sensitivity+0x60>)
 8001dc4:	4a11      	ldr	r2, [pc, #68]	; (8001e0c <MPU6050_Get_LSB_Sensitivity+0x68>)
 8001dc6:	601a      	str	r2, [r3, #0]
 8001dc8:	e7f5      	b.n	8001db6 <MPU6050_Get_LSB_Sensitivity+0x12>
 8001dca:	4b0e      	ldr	r3, [pc, #56]	; (8001e04 <MPU6050_Get_LSB_Sensitivity+0x60>)
 8001dcc:	4a10      	ldr	r2, [pc, #64]	; (8001e10 <MPU6050_Get_LSB_Sensitivity+0x6c>)
 8001dce:	601a      	str	r2, [r3, #0]
 8001dd0:	e7f1      	b.n	8001db6 <MPU6050_Get_LSB_Sensitivity+0x12>
 8001dd2:	4b0c      	ldr	r3, [pc, #48]	; (8001e04 <MPU6050_Get_LSB_Sensitivity+0x60>)
 8001dd4:	4a0f      	ldr	r2, [pc, #60]	; (8001e14 <MPU6050_Get_LSB_Sensitivity+0x70>)
 8001dd6:	601a      	str	r2, [r3, #0]
 8001dd8:	e7ed      	b.n	8001db6 <MPU6050_Get_LSB_Sensitivity+0x12>
 8001dda:	4b0f      	ldr	r3, [pc, #60]	; (8001e18 <MPU6050_Get_LSB_Sensitivity+0x74>)
 8001ddc:	f04f 428d 	mov.w	r2, #1182793728	; 0x46800000
 8001de0:	601a      	str	r2, [r3, #0]
 8001de2:	4770      	bx	lr
 8001de4:	4b0c      	ldr	r3, [pc, #48]	; (8001e18 <MPU6050_Get_LSB_Sensitivity+0x74>)
 8001de6:	f04f 428c 	mov.w	r2, #1174405120	; 0x46000000
 8001dea:	601a      	str	r2, [r3, #0]
 8001dec:	4770      	bx	lr
 8001dee:	4b0a      	ldr	r3, [pc, #40]	; (8001e18 <MPU6050_Get_LSB_Sensitivity+0x74>)
 8001df0:	f04f 428b 	mov.w	r2, #1166016512	; 0x45800000
 8001df4:	601a      	str	r2, [r3, #0]
 8001df6:	4770      	bx	lr
 8001df8:	4b07      	ldr	r3, [pc, #28]	; (8001e18 <MPU6050_Get_LSB_Sensitivity+0x74>)
 8001dfa:	f04f 428a 	mov.w	r2, #1157627904	; 0x45000000
 8001dfe:	601a      	str	r2, [r3, #0]
 8001e00:	4770      	bx	lr
 8001e02:	bf00      	nop
 8001e04:	200007ac 	.word	0x200007ac
 8001e08:	43030000 	.word	0x43030000
 8001e0c:	42830000 	.word	0x42830000
 8001e10:	42033333 	.word	0x42033333
 8001e14:	41833333 	.word	0x41833333
 8001e18:	200007a8 	.word	0x200007a8

08001e1c <MPU6050_Initialization>:
 8001e1c:	b510      	push	{r4, lr}
 8001e1e:	b082      	sub	sp, #8
 8001e20:	2032      	movs	r0, #50	; 0x32
 8001e22:	f004 ffd5 	bl	8006dd0 <HAL_Delay>
 8001e26:	2400      	movs	r4, #0
 8001e28:	f88d 4007 	strb.w	r4, [sp, #7]
 8001e2c:	4834      	ldr	r0, [pc, #208]	; (8001f00 <MPU6050_Initialization+0xe4>)
 8001e2e:	f7ff fe4f 	bl	8001ad0 <uart1_send>
 8001e32:	e04a      	b.n	8001eca <MPU6050_Initialization+0xae>
 8001e34:	4833      	ldr	r0, [pc, #204]	; (8001f04 <MPU6050_Initialization+0xe8>)
 8001e36:	f7ff fe4b 	bl	8001ad0 <uart1_send>
 8001e3a:	4b33      	ldr	r3, [pc, #204]	; (8001f08 <MPU6050_Initialization+0xec>)
 8001e3c:	2201      	movs	r2, #1
 8001e3e:	701a      	strb	r2, [r3, #0]
 8001e40:	2180      	movs	r1, #128	; 0x80
 8001e42:	206b      	movs	r0, #107	; 0x6b
 8001e44:	f7ff fe52 	bl	8001aec <MPU6050_Writebyte>
 8001e48:	2064      	movs	r0, #100	; 0x64
 8001e4a:	f004 ffc1 	bl	8006dd0 <HAL_Delay>
 8001e4e:	2100      	movs	r1, #0
 8001e50:	206b      	movs	r0, #107	; 0x6b
 8001e52:	f7ff fe4b 	bl	8001aec <MPU6050_Writebyte>
 8001e56:	2032      	movs	r0, #50	; 0x32
 8001e58:	f004 ffba 	bl	8006dd0 <HAL_Delay>
 8001e5c:	2100      	movs	r1, #0
 8001e5e:	2019      	movs	r0, #25
 8001e60:	f7ff fe44 	bl	8001aec <MPU6050_Writebyte>
 8001e64:	2032      	movs	r0, #50	; 0x32
 8001e66:	f004 ffb3 	bl	8006dd0 <HAL_Delay>
 8001e6a:	2105      	movs	r1, #5
 8001e6c:	201a      	movs	r0, #26
 8001e6e:	f7ff fe3d 	bl	8001aec <MPU6050_Writebyte>
 8001e72:	2032      	movs	r0, #50	; 0x32
 8001e74:	f004 ffac 	bl	8006dd0 <HAL_Delay>
 8001e78:	2108      	movs	r1, #8
 8001e7a:	201b      	movs	r0, #27
 8001e7c:	f7ff fe36 	bl	8001aec <MPU6050_Writebyte>
 8001e80:	2032      	movs	r0, #50	; 0x32
 8001e82:	f004 ffa5 	bl	8006dd0 <HAL_Delay>
 8001e86:	2110      	movs	r1, #16
 8001e88:	201c      	movs	r0, #28
 8001e8a:	f7ff fe2f 	bl	8001aec <MPU6050_Writebyte>
 8001e8e:	2032      	movs	r0, #50	; 0x32
 8001e90:	f004 ff9e 	bl	8006dd0 <HAL_Delay>
 8001e94:	2102      	movs	r1, #2
 8001e96:	2001      	movs	r0, #1
 8001e98:	f7ff ff84 	bl	8001da4 <MPU6050_Get_LSB_Sensitivity>
 8001e9c:	481b      	ldr	r0, [pc, #108]	; (8001f0c <MPU6050_Initialization+0xf0>)
 8001e9e:	f7ff fe17 	bl	8001ad0 <uart1_send>
 8001ea2:	2110      	movs	r1, #16
 8001ea4:	2037      	movs	r0, #55	; 0x37
 8001ea6:	f7ff fe21 	bl	8001aec <MPU6050_Writebyte>
 8001eaa:	2032      	movs	r0, #50	; 0x32
 8001eac:	f004 ff90 	bl	8006dd0 <HAL_Delay>
 8001eb0:	2101      	movs	r1, #1
 8001eb2:	2038      	movs	r0, #56	; 0x38
 8001eb4:	f7ff fe1a 	bl	8001aec <MPU6050_Writebyte>
 8001eb8:	2032      	movs	r0, #50	; 0x32
 8001eba:	f004 ff89 	bl	8006dd0 <HAL_Delay>
 8001ebe:	4814      	ldr	r0, [pc, #80]	; (8001f10 <MPU6050_Initialization+0xf4>)
 8001ec0:	f7ff fe06 	bl	8001ad0 <uart1_send>
 8001ec4:	b002      	add	sp, #8
 8001ec6:	bd10      	pop	{r4, pc}
 8001ec8:	3401      	adds	r4, #1
 8001eca:	2c13      	cmp	r4, #19
 8001ecc:	dcb8      	bgt.n	8001e40 <MPU6050_Initialization+0x24>
 8001ece:	200a      	movs	r0, #10
 8001ed0:	f004 ff7e 	bl	8006dd0 <HAL_Delay>
 8001ed4:	f10d 0107 	add.w	r1, sp, #7
 8001ed8:	2075      	movs	r0, #117	; 0x75
 8001eda:	f7ff fe27 	bl	8001b2c <MPU6050_Readbyte>
 8001ede:	f89d 3007 	ldrb.w	r3, [sp, #7]
 8001ee2:	2b68      	cmp	r3, #104	; 0x68
 8001ee4:	d0a6      	beq.n	8001e34 <MPU6050_Initialization+0x18>
 8001ee6:	480b      	ldr	r0, [pc, #44]	; (8001f14 <MPU6050_Initialization+0xf8>)
 8001ee8:	f7ff fdf2 	bl	8001ad0 <uart1_send>
 8001eec:	4b06      	ldr	r3, [pc, #24]	; (8001f08 <MPU6050_Initialization+0xec>)
 8001eee:	2200      	movs	r2, #0
 8001ef0:	701a      	strb	r2, [r3, #0]
 8001ef2:	2c13      	cmp	r4, #19
 8001ef4:	d1e8      	bne.n	8001ec8 <MPU6050_Initialization+0xac>
 8001ef6:	4808      	ldr	r0, [pc, #32]	; (8001f18 <MPU6050_Initialization+0xfc>)
 8001ef8:	f7ff fdea 	bl	8001ad0 <uart1_send>
 8001efc:	e7e2      	b.n	8001ec4 <MPU6050_Initialization+0xa8>
 8001efe:	bf00      	nop
 8001f00:	0800a778 	.word	0x0800a778
 8001f04:	0800a790 	.word	0x0800a790
 8001f08:	200007f5 	.word	0x200007f5
 8001f0c:	0800a810 	.word	0x0800a810
 8001f10:	0800a840 	.word	0x0800a840
 8001f14:	0800a7c4 	.word	0x0800a7c4
 8001f18:	0800a7fc 	.word	0x0800a7fc
 8001f1c:	00000000 	.word	0x00000000

08001f20 <MPU6050_DataConvert>:
 8001f20:	b538      	push	{r3, r4, r5, lr}
 8001f22:	4604      	mov	r4, r0
 8001f24:	f9b0 3000 	ldrsh.w	r3, [r0]
 8001f28:	ee07 3a90 	vmov	s15, r3
 8001f2c:	4d38      	ldr	r5, [pc, #224]	; (8002010 <MPU6050_DataConvert+0xf0>)
 8001f2e:	ed95 7a00 	vldr	s14, [r5]
 8001f32:	eef8 7ae7 	vcvt.f32.s32	s15, s15
 8001f36:	ee77 7ac7 	vsub.f32	s15, s15, s14
 8001f3a:	4b36      	ldr	r3, [pc, #216]	; (8002014 <MPU6050_DataConvert+0xf4>)
 8001f3c:	ed93 7a00 	vldr	s14, [r3]
 8001f40:	eec7 6a87 	vdiv.f32	s13, s15, s14
 8001f44:	edc0 6a04 	vstr	s13, [r0, #16]
 8001f48:	f9b0 3002 	ldrsh.w	r3, [r0, #2]
 8001f4c:	ee07 3a90 	vmov	s15, r3
 8001f50:	edd5 6a01 	vldr	s13, [r5, #4]
 8001f54:	eef8 7ae7 	vcvt.f32.s32	s15, s15
 8001f58:	ee77 7ae6 	vsub.f32	s15, s15, s13
 8001f5c:	eec7 6a87 	vdiv.f32	s13, s15, s14
 8001f60:	edc0 6a05 	vstr	s13, [r0, #20]
 8001f64:	f9b0 3004 	ldrsh.w	r3, [r0, #4]
 8001f68:	ee07 3a90 	vmov	s15, r3
 8001f6c:	edd5 6a02 	vldr	s13, [r5, #8]
 8001f70:	eef8 7ae7 	vcvt.f32.s32	s15, s15
 8001f74:	ee77 7ae6 	vsub.f32	s15, s15, s13
 8001f78:	eec7 6a87 	vdiv.f32	s13, s15, s14
 8001f7c:	edc0 6a06 	vstr	s13, [r0, #24]
 8001f80:	f9b0 3006 	ldrsh.w	r3, [r0, #6]
 8001f84:	ee07 3a90 	vmov	s15, r3
 8001f88:	eef8 7ae7 	vcvt.f32.s32	s15, s15
 8001f8c:	ed9f 7a22 	vldr	s14, [pc, #136]	; 8002018 <MPU6050_DataConvert+0xf8>
 8001f90:	eec7 7a87 	vdiv.f32	s15, s15, s14
 8001f94:	ee17 0a90 	vmov	r0, s15
 8001f98:	f7fe fade 	bl	8000558 <__aeabi_f2d>
 8001f9c:	a31a      	add	r3, pc, #104	; (adr r3, 8002008 <MPU6050_DataConvert+0xe8>)
 8001f9e:	e9d3 2300 	ldrd	r2, r3, [r3]
 8001fa2:	f7fe f97b 	bl	800029c <__adddf3>
 8001fa6:	f7fe fe07 	bl	8000bb8 <__aeabi_d2f>
 8001faa:	61e0      	str	r0, [r4, #28]
 8001fac:	f9b4 3008 	ldrsh.w	r3, [r4, #8]
 8001fb0:	ee07 3a90 	vmov	s15, r3
 8001fb4:	ed95 7a03 	vldr	s14, [r5, #12]
 8001fb8:	eef8 7ae7 	vcvt.f32.s32	s15, s15
 8001fbc:	ee77 7ac7 	vsub.f32	s15, s15, s14
 8001fc0:	4b16      	ldr	r3, [pc, #88]	; (800201c <MPU6050_DataConvert+0xfc>)
 8001fc2:	ed93 7a00 	vldr	s14, [r3]
 8001fc6:	eec7 6a87 	vdiv.f32	s13, s15, s14
 8001fca:	edc4 6a08 	vstr	s13, [r4, #32]
 8001fce:	f9b4 300a 	ldrsh.w	r3, [r4, #10]
 8001fd2:	ee07 3a90 	vmov	s15, r3
 8001fd6:	edd5 6a04 	vldr	s13, [r5, #16]
 8001fda:	eef8 7ae7 	vcvt.f32.s32	s15, s15
 8001fde:	ee77 7ae6 	vsub.f32	s15, s15, s13
 8001fe2:	eec7 6a87 	vdiv.f32	s13, s15, s14
 8001fe6:	edc4 6a09 	vstr	s13, [r4, #36]	; 0x24
 8001fea:	f9b4 300c 	ldrsh.w	r3, [r4, #12]
 8001fee:	ee07 3a90 	vmov	s15, r3
 8001ff2:	edd5 6a05 	vldr	s13, [r5, #20]
 8001ff6:	eef8 7ae7 	vcvt.f32.s32	s15, s15
 8001ffa:	ee77 7ae6 	vsub.f32	s15, s15, s13
 8001ffe:	eec7 6a87 	vdiv.f32	s13, s15, s14
 8002002:	edc4 6a0a 	vstr	s13, [r4, #40]	; 0x28
 8002006:	bd38      	pop	{r3, r4, r5, pc}
 8002008:	0a3d70a4 	.word	0x0a3d70a4
 800200c:	404243d7 	.word	0x404243d7
 8002010:	200007dc 	.word	0x200007dc
 8002014:	200007a8 	.word	0x200007a8
 8002018:	43aa0000 	.word	0x43aa0000
 800201c:	200007ac 	.word	0x200007ac

08002020 <MPU6050_Calibration>:
 8002020:	4b95      	ldr	r3, [pc, #596]	; (8002278 <MPU6050_Calibration+0x258>)
 8002022:	781b      	ldrb	r3, [r3, #0]
 8002024:	2b00      	cmp	r3, #0
 8002026:	f040 8125 	bne.w	8002274 <MPU6050_Calibration+0x254>
 800202a:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
 800202e:	b0a9      	sub	sp, #164	; 0xa4
 8002030:	4604      	mov	r4, r0
 8002032:	4b92      	ldr	r3, [pc, #584]	; (800227c <MPU6050_Calibration+0x25c>)
 8002034:	781b      	ldrb	r3, [r3, #0]
 8002036:	b913      	cbnz	r3, 800203e <MPU6050_Calibration+0x1e>
 8002038:	b029      	add	sp, #164	; 0xa4
 800203a:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
 800203e:	4b8e      	ldr	r3, [pc, #568]	; (8002278 <MPU6050_Calibration+0x258>)
 8002040:	2201      	movs	r2, #1
 8002042:	701a      	strb	r2, [r3, #0]
 8002044:	2200      	movs	r2, #0
 8002046:	f44f 5100 	mov.w	r1, #8192	; 0x2000
 800204a:	488d      	ldr	r0, [pc, #564]	; (8002280 <MPU6050_Calibration+0x260>)
 800204c:	f001 fe82 	bl	8003d54 <HAL_GPIO_WritePin>
 8002050:	ad08      	add	r5, sp, #32
 8002052:	4e8c      	ldr	r6, [pc, #560]	; (8002284 <MPU6050_Calibration+0x264>)
 8002054:	ce0f      	ldmia	r6!, {r0, r1, r2, r3}
 8002056:	c50f      	stmia	r5!, {r0, r1, r2, r3}
 8002058:	e896 0003 	ldmia.w	r6, {r0, r1}
 800205c:	f845 0b04 	str.w	r0, [r5], #4
 8002060:	8029      	strh	r1, [r5, #0]
 8002062:	a808      	add	r0, sp, #32
 8002064:	f7fe f8bc 	bl	80001e0 <strlen>
 8002068:	f04f 33ff 	mov.w	r3, #4294967295
 800206c:	b282      	uxth	r2, r0
 800206e:	a908      	add	r1, sp, #32
 8002070:	4885      	ldr	r0, [pc, #532]	; (8002288 <MPU6050_Calibration+0x268>)
 8002072:	f003 ff2c 	bl	8005ece <HAL_UART_Transmit>
 8002076:	2500      	movs	r5, #0
 8002078:	9507      	str	r5, [sp, #28]
 800207a:	462e      	mov	r6, r5
 800207c:	462f      	mov	r7, r5
 800207e:	46a8      	mov	r8, r5
 8002080:	46a9      	mov	r9, r5
 8002082:	46aa      	mov	sl, r5
 8002084:	e047      	b.n	8002116 <MPU6050_Calibration+0xf6>
 8002086:	2201      	movs	r2, #1
 8002088:	f44f 5100 	mov.w	r1, #8192	; 0x2000
 800208c:	487c      	ldr	r0, [pc, #496]	; (8002280 <MPU6050_Calibration+0x260>)
 800208e:	f001 fe61 	bl	8003d54 <HAL_GPIO_WritePin>
 8002092:	e7d1      	b.n	8002038 <MPU6050_Calibration+0x18>
 8002094:	4b7d      	ldr	r3, [pc, #500]	; (800228c <MPU6050_Calibration+0x26c>)
 8002096:	781a      	ldrb	r2, [r3, #0]
 8002098:	7858      	ldrb	r0, [r3, #1]
 800209a:	ea40 2002 	orr.w	r0, r0, r2, lsl #8
 800209e:	b200      	sxth	r0, r0
 80020a0:	8020      	strh	r0, [r4, #0]
 80020a2:	789a      	ldrb	r2, [r3, #2]
 80020a4:	78d9      	ldrb	r1, [r3, #3]
 80020a6:	ea41 2102 	orr.w	r1, r1, r2, lsl #8
 80020aa:	b209      	sxth	r1, r1
 80020ac:	8061      	strh	r1, [r4, #2]
 80020ae:	f893 c004 	ldrb.w	ip, [r3, #4]
 80020b2:	795a      	ldrb	r2, [r3, #5]
 80020b4:	ea42 220c 	orr.w	r2, r2, ip, lsl #8
 80020b8:	b212      	sxth	r2, r2
 80020ba:	80a2      	strh	r2, [r4, #4]
 80020bc:	f893 e006 	ldrb.w	lr, [r3, #6]
 80020c0:	f893 c007 	ldrb.w	ip, [r3, #7]
 80020c4:	ea4c 2c0e 	orr.w	ip, ip, lr, lsl #8
 80020c8:	f8a4 c006 	strh.w	ip, [r4, #6]
 80020cc:	f893 c008 	ldrb.w	ip, [r3, #8]
 80020d0:	f893 e009 	ldrb.w	lr, [r3, #9]
 80020d4:	ea4e 2e0c 	orr.w	lr, lr, ip, lsl #8
 80020d8:	fa0f fe8e 	sxth.w	lr, lr
 80020dc:	f8a4 e008 	strh.w	lr, [r4, #8]
 80020e0:	f893 b00a 	ldrb.w	fp, [r3, #10]
 80020e4:	f893 c00b 	ldrb.w	ip, [r3, #11]
 80020e8:	ea4c 2c0b 	orr.w	ip, ip, fp, lsl #8
 80020ec:	fa0f fc8c 	sxth.w	ip, ip
 80020f0:	f8a4 c00a 	strh.w	ip, [r4, #10]
 80020f4:	f893 b00c 	ldrb.w	fp, [r3, #12]
 80020f8:	7b5b      	ldrb	r3, [r3, #13]
 80020fa:	ea43 230b 	orr.w	r3, r3, fp, lsl #8
 80020fe:	b21b      	sxth	r3, r3
 8002100:	81a3      	strh	r3, [r4, #12]
 8002102:	44f2      	add	sl, lr
 8002104:	44e1      	add	r9, ip
 8002106:	4498      	add	r8, r3
 8002108:	4407      	add	r7, r0
 800210a:	440e      	add	r6, r1
 800210c:	9b07      	ldr	r3, [sp, #28]
 800210e:	4413      	add	r3, r2
 8002110:	9307      	str	r3, [sp, #28]
 8002112:	3501      	adds	r5, #1
 8002114:	b2ad      	uxth	r5, r5
 8002116:	f241 3387 	movw	r3, #4999	; 0x1387
 800211a:	429d      	cmp	r5, r3
 800211c:	d814      	bhi.n	8002148 <MPU6050_Calibration+0x128>
 800211e:	4b57      	ldr	r3, [pc, #348]	; (800227c <MPU6050_Calibration+0x25c>)
 8002120:	781b      	ldrb	r3, [r3, #0]
 8002122:	2b00      	cmp	r3, #0
 8002124:	d0af      	beq.n	8002086 <MPU6050_Calibration+0x66>
 8002126:	2301      	movs	r3, #1
 8002128:	9302      	str	r3, [sp, #8]
 800212a:	220e      	movs	r2, #14
 800212c:	9201      	str	r2, [sp, #4]
 800212e:	4a57      	ldr	r2, [pc, #348]	; (800228c <MPU6050_Calibration+0x26c>)
 8002130:	9200      	str	r2, [sp, #0]
 8002132:	223b      	movs	r2, #59	; 0x3b
 8002134:	21d0      	movs	r1, #208	; 0xd0
 8002136:	4856      	ldr	r0, [pc, #344]	; (8002290 <MPU6050_Calibration+0x270>)
 8002138:	f002 fc0e 	bl	8004958 <HAL_I2C_Mem_Read>
 800213c:	2800      	cmp	r0, #0
 800213e:	d0a9      	beq.n	8002094 <MPU6050_Calibration+0x74>
 8002140:	4b4e      	ldr	r3, [pc, #312]	; (800227c <MPU6050_Calibration+0x25c>)
 8002142:	2200      	movs	r2, #0
 8002144:	701a      	strb	r2, [r3, #0]
 8002146:	e7a5      	b.n	8002094 <MPU6050_Calibration+0x74>
 8002148:	ee07 aa90 	vmov	s15, sl
 800214c:	eef8 7ae7 	vcvt.f32.s32	s15, s15
 8002150:	ed9f 7a50 	vldr	s14, [pc, #320]	; 8002294 <MPU6050_Calibration+0x274>
 8002154:	eec7 6a87 	vdiv.f32	s13, s15, s14
 8002158:	4c4f      	ldr	r4, [pc, #316]	; (8002298 <MPU6050_Calibration+0x278>)
 800215a:	edc4 6a03 	vstr	s13, [r4, #12]
 800215e:	ee07 9a90 	vmov	s15, r9
 8002162:	eef8 7ae7 	vcvt.f32.s32	s15, s15
 8002166:	eec7 6a87 	vdiv.f32	s13, s15, s14
 800216a:	edc4 6a04 	vstr	s13, [r4, #16]
 800216e:	ee07 8a90 	vmov	s15, r8
 8002172:	eef8 7ae7 	vcvt.f32.s32	s15, s15
 8002176:	eec7 6a87 	vdiv.f32	s13, s15, s14
 800217a:	edc4 6a05 	vstr	s13, [r4, #20]
 800217e:	ee07 7a90 	vmov	s15, r7
 8002182:	eef8 7ae7 	vcvt.f32.s32	s15, s15
 8002186:	eec7 6a87 	vdiv.f32	s13, s15, s14
 800218a:	edc4 6a00 	vstr	s13, [r4]
 800218e:	ee07 6a90 	vmov	s15, r6
 8002192:	eef8 7ae7 	vcvt.f32.s32	s15, s15
 8002196:	eec7 6a87 	vdiv.f32	s13, s15, s14
 800219a:	edc4 6a01 	vstr	s13, [r4, #4]
 800219e:	eddd 7a07 	vldr	s15, [sp, #28]
 80021a2:	eef8 7ae7 	vcvt.f32.s32	s15, s15
 80021a6:	eec7 6a87 	vdiv.f32	s13, s15, s14
 80021aa:	4b3c      	ldr	r3, [pc, #240]	; (800229c <MPU6050_Calibration+0x27c>)
 80021ac:	edd3 7a00 	vldr	s15, [r3]
 80021b0:	ee76 7ae7 	vsub.f32	s15, s13, s15
 80021b4:	edc4 7a02 	vstr	s15, [r4, #8]
 80021b8:	ad08      	add	r5, sp, #32
 80021ba:	4e39      	ldr	r6, [pc, #228]	; (80022a0 <MPU6050_Calibration+0x280>)
 80021bc:	ce0f      	ldmia	r6!, {r0, r1, r2, r3}
 80021be:	c50f      	stmia	r5!, {r0, r1, r2, r3}
 80021c0:	6833      	ldr	r3, [r6, #0]
 80021c2:	f825 3b02 	strh.w	r3, [r5], #2
 80021c6:	0c1b      	lsrs	r3, r3, #16
 80021c8:	702b      	strb	r3, [r5, #0]
 80021ca:	a808      	add	r0, sp, #32
 80021cc:	f7fe f808 	bl	80001e0 <strlen>
 80021d0:	4d2d      	ldr	r5, [pc, #180]	; (8002288 <MPU6050_Calibration+0x268>)
 80021d2:	f04f 33ff 	mov.w	r3, #4294967295
 80021d6:	b282      	uxth	r2, r0
 80021d8:	a908      	add	r1, sp, #32
 80021da:	4628      	mov	r0, r5
 80021dc:	f003 fe77 	bl	8005ece <HAL_UART_Transmit>
 80021e0:	68e6      	ldr	r6, [r4, #12]
 80021e2:	6927      	ldr	r7, [r4, #16]
 80021e4:	6960      	ldr	r0, [r4, #20]
 80021e6:	f7fe f9b7 	bl	8000558 <__aeabi_f2d>
 80021ea:	e9cd 0104 	strd	r0, r1, [sp, #16]
 80021ee:	4638      	mov	r0, r7
 80021f0:	f7fe f9b2 	bl	8000558 <__aeabi_f2d>
 80021f4:	e9cd 0102 	strd	r0, r1, [sp, #8]
 80021f8:	4630      	mov	r0, r6
 80021fa:	f7fe f9ad 	bl	8000558 <__aeabi_f2d>
 80021fe:	e9cd 0100 	strd	r0, r1, [sp]
 8002202:	4a28      	ldr	r2, [pc, #160]	; (80022a4 <MPU6050_Calibration+0x284>)
 8002204:	2180      	movs	r1, #128	; 0x80
 8002206:	a808      	add	r0, sp, #32
 8002208:	f005 fb98 	bl	800793c <sniprintf>
 800220c:	a808      	add	r0, sp, #32
 800220e:	f7fd ffe7 	bl	80001e0 <strlen>
 8002212:	f04f 33ff 	mov.w	r3, #4294967295
 8002216:	b282      	uxth	r2, r0
 8002218:	a908      	add	r1, sp, #32
 800221a:	4628      	mov	r0, r5
 800221c:	f003 fe57 	bl	8005ece <HAL_UART_Transmit>
 8002220:	6826      	ldr	r6, [r4, #0]
 8002222:	6867      	ldr	r7, [r4, #4]
 8002224:	68a0      	ldr	r0, [r4, #8]
 8002226:	f7fe f997 	bl	8000558 <__aeabi_f2d>
 800222a:	e9cd 0104 	strd	r0, r1, [sp, #16]
 800222e:	4638      	mov	r0, r7
 8002230:	f7fe f992 	bl	8000558 <__aeabi_f2d>
 8002234:	e9cd 0102 	strd	r0, r1, [sp, #8]
 8002238:	4630      	mov	r0, r6
 800223a:	f7fe f98d 	bl	8000558 <__aeabi_f2d>
 800223e:	e9cd 0100 	strd	r0, r1, [sp]
 8002242:	4a19      	ldr	r2, [pc, #100]	; (80022a8 <MPU6050_Calibration+0x288>)
 8002244:	2180      	movs	r1, #128	; 0x80
 8002246:	a808      	add	r0, sp, #32
 8002248:	f005 fb78 	bl	800793c <sniprintf>
 800224c:	a808      	add	r0, sp, #32
 800224e:	f7fd ffc7 	bl	80001e0 <strlen>
 8002252:	f04f 33ff 	mov.w	r3, #4294967295
 8002256:	b282      	uxth	r2, r0
 8002258:	a908      	add	r1, sp, #32
 800225a:	4628      	mov	r0, r5
 800225c:	f003 fe37 	bl	8005ece <HAL_UART_Transmit>
 8002260:	4b05      	ldr	r3, [pc, #20]	; (8002278 <MPU6050_Calibration+0x258>)
 8002262:	2200      	movs	r2, #0
 8002264:	701a      	strb	r2, [r3, #0]
 8002266:	2201      	movs	r2, #1
 8002268:	f44f 5100 	mov.w	r1, #8192	; 0x2000
 800226c:	4804      	ldr	r0, [pc, #16]	; (8002280 <MPU6050_Calibration+0x260>)
 800226e:	f001 fd71 	bl	8003d54 <HAL_GPIO_WritePin>
 8002272:	e6e1      	b.n	8002038 <MPU6050_Calibration+0x18>
 8002274:	4770      	bx	lr
 8002276:	bf00      	nop
 8002278:	200007f6 	.word	0x200007f6
 800227c:	200007f5 	.word	0x200007f5
 8002280:	40020800 	.word	0x40020800
 8002284:	0800a860 	.word	0x0800a860
 8002288:	200005d4 	.word	0x200005d4
 800228c:	200007f8 	.word	0x200007f8
 8002290:	20000460 	.word	0x20000460
 8002294:	459c4000 	.word	0x459c4000
 8002298:	200007dc 	.word	0x200007dc
 800229c:	200007a8 	.word	0x200007a8
 80022a0:	0800a878 	.word	0x0800a878
 80022a4:	0800a88c 	.word	0x0800a88c
 80022a8:	0800a8d4 	.word	0x0800a8d4
 80022ac:	00000000 	.word	0x00000000

080022b0 <MPU6050_GetData>:
 80022b0:	b570      	push	{r4, r5, r6, lr}
 80022b2:	ed2d 8b02 	vpush	{d8}
 80022b6:	4c38      	ldr	r4, [pc, #224]	; (8002398 <MPU6050_GetData+0xe8>)
 80022b8:	4620      	mov	r0, r4
 80022ba:	f7ff fd4b 	bl	8001d54 <MPU6050_Get6AxisRawData>
 80022be:	4620      	mov	r0, r4
 80022c0:	f7ff fe2e 	bl	8001f20 <MPU6050_DataConvert>
 80022c4:	6965      	ldr	r5, [r4, #20]
 80022c6:	edd4 7a04 	vldr	s15, [r4, #16]
 80022ca:	ee27 7aa7 	vmul.f32	s14, s15, s15
 80022ce:	edd4 7a06 	vldr	s15, [r4, #24]
 80022d2:	ee67 7aa7 	vmul.f32	s15, s15, s15
 80022d6:	ee77 7a27 	vadd.f32	s15, s14, s15
 80022da:	ee17 0a90 	vmov	r0, s15
 80022de:	f7fe f93b 	bl	8000558 <__aeabi_f2d>
 80022e2:	ec41 0b10 	vmov	d0, r0, r1
 80022e6:	f007 fdcb 	bl	8009e80 <sqrt>
 80022ea:	eeb0 8a40 	vmov.f32	s16, s0
 80022ee:	eef0 8a60 	vmov.f32	s17, s1
 80022f2:	4628      	mov	r0, r5
 80022f4:	f7fe f930 	bl	8000558 <__aeabi_f2d>
 80022f8:	eeb0 1a48 	vmov.f32	s2, s16
 80022fc:	eef0 1a68 	vmov.f32	s3, s17
 8002300:	ec41 0b10 	vmov	d0, r0, r1
 8002304:	f007 fdba 	bl	8009e7c <atan2>
 8002308:	ec51 0b10 	vmov	r0, r1, d0
 800230c:	a320      	add	r3, pc, #128	; (adr r3, 8002390 <MPU6050_GetData+0xe0>)
 800230e:	e9d3 2300 	ldrd	r2, r3, [r3]
 8002312:	f7fe f979 	bl	8000608 <__aeabi_dmul>
 8002316:	f7fe fc4f 	bl	8000bb8 <__aeabi_d2f>
 800231a:	4d20      	ldr	r5, [pc, #128]	; (800239c <MPU6050_GetData+0xec>)
 800231c:	60e8      	str	r0, [r5, #12]
 800231e:	6926      	ldr	r6, [r4, #16]
 8002320:	edd4 7a05 	vldr	s15, [r4, #20]
 8002324:	ee27 7aa7 	vmul.f32	s14, s15, s15
 8002328:	edd4 7a06 	vldr	s15, [r4, #24]
 800232c:	ee67 7aa7 	vmul.f32	s15, s15, s15
 8002330:	ee77 7a27 	vadd.f32	s15, s14, s15
 8002334:	ee17 0a90 	vmov	r0, s15
 8002338:	f7fe f90e 	bl	8000558 <__aeabi_f2d>
 800233c:	ec41 0b10 	vmov	d0, r0, r1
 8002340:	f007 fd9e 	bl	8009e80 <sqrt>
 8002344:	eeb0 8a40 	vmov.f32	s16, s0
 8002348:	eef0 8a60 	vmov.f32	s17, s1
 800234c:	4630      	mov	r0, r6
 800234e:	f7fe f903 	bl	8000558 <__aeabi_f2d>
 8002352:	eeb0 1a48 	vmov.f32	s2, s16
 8002356:	eef0 1a68 	vmov.f32	s3, s17
 800235a:	ec41 0b10 	vmov	d0, r0, r1
 800235e:	f007 fd8d 	bl	8009e7c <atan2>
 8002362:	ec51 0b10 	vmov	r0, r1, d0
 8002366:	a30a      	add	r3, pc, #40	; (adr r3, 8002390 <MPU6050_GetData+0xe0>)
 8002368:	e9d3 2300 	ldrd	r2, r3, [r3]
 800236c:	f7fe f94c 	bl	8000608 <__aeabi_dmul>
 8002370:	f7fe fc22 	bl	8000bb8 <__aeabi_d2f>
 8002374:	6128      	str	r0, [r5, #16]
 8002376:	6a23      	ldr	r3, [r4, #32]
 8002378:	61ab      	str	r3, [r5, #24]
 800237a:	edd4 7a09 	vldr	s15, [r4, #36]	; 0x24
 800237e:	eef1 7a67 	vneg.f32	s15, s15
 8002382:	edc5 7a07 	vstr	s15, [r5, #28]
 8002386:	ecbd 8b02 	vpop	{d8}
 800238a:	bd70      	pop	{r4, r5, r6, pc}
 800238c:	f3af 8000 	nop.w
 8002390:	1a63c1f8 	.word	0x1a63c1f8
 8002394:	404ca5dc 	.word	0x404ca5dc
 8002398:	200007b0 	.word	0x200007b0
 800239c:	20000784 	.word	0x20000784

080023a0 <GP_PID_with_clamps>:
 80023a0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 80023a2:	ed2d 8b06 	vpush	{d8-d10}
 80023a6:	eef0 9a62 	vmov.f32	s19, s5
 80023aa:	4604      	mov	r4, r0
 80023ac:	460d      	mov	r5, r1
 80023ae:	eeb0 3ac3 	vabs.f32	s6, s6
 80023b2:	eef0 3ae3 	vabs.f32	s7, s7
 80023b6:	eeb0 9ac4 	vabs.f32	s18, s8
 80023ba:	ee70 8a60 	vsub.f32	s17, s0, s1
 80023be:	ee28 aaa1 	vmul.f32	s20, s17, s3
 80023c2:	ed91 8a00 	vldr	s16, [r1]
 80023c6:	eef0 7ae8 	vabs.f32	s15, s17
 80023ca:	eef4 7ac3 	vcmpe.f32	s15, s6
 80023ce:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 80023d2:	d805      	bhi.n	80023e0 <GP_PID_with_clamps+0x40>
 80023d4:	ee68 7a81 	vmul.f32	s15, s17, s2
 80023d8:	ee27 2a82 	vmul.f32	s4, s15, s4
 80023dc:	ee38 8a02 	vadd.f32	s16, s16, s4
 80023e0:	eef0 7ac8 	vabs.f32	s15, s16
 80023e4:	eef4 7ae3 	vcmpe.f32	s15, s7
 80023e8:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 80023ec:	dd06      	ble.n	80023fc <GP_PID_with_clamps+0x5c>
 80023ee:	eeb5 8ac0 	vcmpe.f32	s16, #0.0
 80023f2:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 80023f6:	dd27      	ble.n	8002448 <GP_PID_with_clamps+0xa8>
 80023f8:	eeb0 8a63 	vmov.f32	s16, s7
 80023fc:	edd4 7a00 	vldr	s15, [r4]
 8002400:	ee78 7ae7 	vsub.f32	s15, s17, s15
 8002404:	ee87 0a81 	vdiv.f32	s0, s15, s2
 8002408:	ee20 0a29 	vmul.f32	s0, s0, s19
 800240c:	eeb4 0a40 	vcmp.f32	s0, s0
 8002410:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 8002414:	d61b      	bvs.n	800244e <GP_PID_with_clamps+0xae>
 8002416:	ed85 8a00 	vstr	s16, [r5]
 800241a:	edc4 8a00 	vstr	s17, [r4]
 800241e:	ee38 8a0a 	vadd.f32	s16, s16, s20
 8002422:	ee38 0a00 	vadd.f32	s0, s16, s0
 8002426:	eef0 7ac0 	vabs.f32	s15, s0
 800242a:	eef4 7ac9 	vcmpe.f32	s15, s18
 800242e:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 8002432:	dd06      	ble.n	8002442 <GP_PID_with_clamps+0xa2>
 8002434:	eeb5 0ac0 	vcmpe.f32	s0, #0.0
 8002438:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 800243c:	dd1f      	ble.n	800247e <GP_PID_with_clamps+0xde>
 800243e:	eeb0 0a49 	vmov.f32	s0, s18
 8002442:	ecbd 8b06 	vpop	{d8-d10}
 8002446:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 8002448:	eeb1 8a63 	vneg.f32	s16, s7
 800244c:	e7d6      	b.n	80023fc <GP_PID_with_clamps+0x5c>
 800244e:	ee17 0a90 	vmov	r0, s15
 8002452:	f7fe f881 	bl	8000558 <__aeabi_f2d>
 8002456:	a30c      	add	r3, pc, #48	; (adr r3, 8002488 <GP_PID_with_clamps+0xe8>)
 8002458:	e9d3 2300 	ldrd	r2, r3, [r3]
 800245c:	f7fe f9fe 	bl	800085c <__aeabi_ddiv>
 8002460:	4606      	mov	r6, r0
 8002462:	460f      	mov	r7, r1
 8002464:	ee19 0a90 	vmov	r0, s19
 8002468:	f7fe f876 	bl	8000558 <__aeabi_f2d>
 800246c:	4632      	mov	r2, r6
 800246e:	463b      	mov	r3, r7
 8002470:	f7fe f8ca 	bl	8000608 <__aeabi_dmul>
 8002474:	f7fe fba0 	bl	8000bb8 <__aeabi_d2f>
 8002478:	ee00 0a10 	vmov	s0, r0
 800247c:	e7cb      	b.n	8002416 <GP_PID_with_clamps+0x76>
 800247e:	eeb1 9a49 	vneg.f32	s18, s18
 8002482:	e7dc      	b.n	800243e <GP_PID_with_clamps+0x9e>
 8002484:	f3af 8000 	nop.w
 8002488:	d2f1a9fc 	.word	0xd2f1a9fc
 800248c:	3f50624d 	.word	0x3f50624d

08002490 <P_controller>:
 8002490:	eef0 1ae1 	vabs.f32	s3, s3
 8002494:	ee30 0a60 	vsub.f32	s0, s0, s1
 8002498:	ee20 0a01 	vmul.f32	s0, s0, s2
 800249c:	eef0 7ac0 	vabs.f32	s15, s0
 80024a0:	eef4 7ae1 	vcmpe.f32	s15, s3
 80024a4:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 80024a8:	dd06      	ble.n	80024b8 <P_controller+0x28>
 80024aa:	eeb5 0ac0 	vcmpe.f32	s0, #0.0
 80024ae:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 80024b2:	dd02      	ble.n	80024ba <P_controller+0x2a>
 80024b4:	eeb0 0a61 	vmov.f32	s0, s3
 80024b8:	4770      	bx	lr
 80024ba:	eef1 1a61 	vneg.f32	s3, s3
 80024be:	e7f9      	b.n	80024b4 <P_controller+0x24>

080024c0 <Pitch_PID_init>:
 80024c0:	4b08      	ldr	r3, [pc, #32]	; (80024e4 <Pitch_PID_init+0x24>)
 80024c2:	4a09      	ldr	r2, [pc, #36]	; (80024e8 <Pitch_PID_init+0x28>)
 80024c4:	601a      	str	r2, [r3, #0]
 80024c6:	4a09      	ldr	r2, [pc, #36]	; (80024ec <Pitch_PID_init+0x2c>)
 80024c8:	605a      	str	r2, [r3, #4]
 80024ca:	4a09      	ldr	r2, [pc, #36]	; (80024f0 <Pitch_PID_init+0x30>)
 80024cc:	609a      	str	r2, [r3, #8]
 80024ce:	2200      	movs	r2, #0
 80024d0:	611a      	str	r2, [r3, #16]
 80024d2:	60da      	str	r2, [r3, #12]
 80024d4:	4b07      	ldr	r3, [pc, #28]	; (80024f4 <Pitch_PID_init+0x34>)
 80024d6:	601a      	str	r2, [r3, #0]
 80024d8:	4b07      	ldr	r3, [pc, #28]	; (80024f8 <Pitch_PID_init+0x38>)
 80024da:	2200      	movs	r2, #0
 80024dc:	601a      	str	r2, [r3, #0]
 80024de:	605a      	str	r2, [r3, #4]
 80024e0:	609a      	str	r2, [r3, #8]
 80024e2:	4770      	bx	lr
 80024e4:	20000824 	.word	0x20000824
 80024e8:	3bc49ba6 	.word	0x3bc49ba6
 80024ec:	3cf5c28f 	.word	0x3cf5c28f
 80024f0:	38d1b717 	.word	0x38d1b717
 80024f4:	20000838 	.word	0x20000838
 80024f8:	20000818 	.word	0x20000818

080024fc <Pitch_PID_loop>:
 80024fc:	b508      	push	{r3, lr}
 80024fe:	eddf 1a12 	vldr	s3, [pc, #72]	; 8002548 <Pitch_PID_loop+0x4c>
 8002502:	eeb7 1a08 	vmov.f32	s2, #120	; 0x3fc00000  1.5
 8002506:	f7ff ffc3 	bl	8002490 <P_controller>
 800250a:	4b10      	ldr	r3, [pc, #64]	; (800254c <Pitch_PID_loop+0x50>)
 800250c:	edd3 0a07 	vldr	s1, [r3, #28]
 8002510:	4b0f      	ldr	r3, [pc, #60]	; (8002550 <Pitch_PID_loop+0x54>)
 8002512:	edc3 0a00 	vstr	s1, [r3]
 8002516:	480f      	ldr	r0, [pc, #60]	; (8002554 <Pitch_PID_loop+0x58>)
 8002518:	eeb7 4a08 	vmov.f32	s8, #120	; 0x3fc00000  1.5
 800251c:	eef5 3a00 	vmov.f32	s7, #80	; 0x3e800000  0.250
 8002520:	eeb1 3a04 	vmov.f32	s6, #20	; 0x40a00000  5.0
 8002524:	f100 0110 	add.w	r1, r0, #16
 8002528:	300c      	adds	r0, #12
 800252a:	eddf 2a0b 	vldr	s5, [pc, #44]	; 8002558 <Pitch_PID_loop+0x5c>
 800252e:	ed9f 2a0b 	vldr	s4, [pc, #44]	; 800255c <Pitch_PID_loop+0x60>
 8002532:	eddf 1a0b 	vldr	s3, [pc, #44]	; 8002560 <Pitch_PID_loop+0x64>
 8002536:	4b0b      	ldr	r3, [pc, #44]	; (8002564 <Pitch_PID_loop+0x68>)
 8002538:	ed93 1a00 	vldr	s2, [r3]
 800253c:	f7ff ff30 	bl	80023a0 <GP_PID_with_clamps>
 8002540:	4b09      	ldr	r3, [pc, #36]	; (8002568 <Pitch_PID_loop+0x6c>)
 8002542:	ed83 0a01 	vstr	s0, [r3, #4]
 8002546:	bd08      	pop	{r3, pc}
 8002548:	43160000 	.word	0x43160000
 800254c:	20000784 	.word	0x20000784
 8002550:	20000838 	.word	0x20000838
 8002554:	20000824 	.word	0x20000824
 8002558:	38d1b717 	.word	0x38d1b717
 800255c:	3cf5c28f 	.word	0x3cf5c28f
 8002560:	3bc49ba6 	.word	0x3bc49ba6
 8002564:	20000000 	.word	0x20000000
 8002568:	20000818 	.word	0x20000818

0800256c <set_motor_mixing_stabilized_mode>:
 800256c:	b508      	push	{r3, lr}
 800256e:	4b4f      	ldr	r3, [pc, #316]	; (80026ac <set_motor_mixing_stabilized_mode+0x140>)
 8002570:	889b      	ldrh	r3, [r3, #4]
 8002572:	ee00 3a10 	vmov	s0, r3
 8002576:	ed9f 2a4e 	vldr	s4, [pc, #312]	; 80026b0 <set_motor_mixing_stabilized_mode+0x144>
 800257a:	eddf 1a4e 	vldr	s3, [pc, #312]	; 80026b4 <set_motor_mixing_stabilized_mode+0x148>
 800257e:	ed9f 1a4e 	vldr	s2, [pc, #312]	; 80026b8 <set_motor_mixing_stabilized_mode+0x14c>
 8002582:	eddf 0a4e 	vldr	s1, [pc, #312]	; 80026bc <set_motor_mixing_stabilized_mode+0x150>
 8002586:	eeb8 0a40 	vcvt.f32.u32	s0, s0
 800258a:	f7fe fcf5 	bl	8000f78 <map>
 800258e:	eddf 7a4c 	vldr	s15, [pc, #304]	; 80026c0 <set_motor_mixing_stabilized_mode+0x154>
 8002592:	eeb4 0ae7 	vcmpe.f32	s0, s15
 8002596:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 800259a:	d501      	bpl.n	80025a0 <set_motor_mixing_stabilized_mode+0x34>
 800259c:	eeb0 0a67 	vmov.f32	s0, s15
 80025a0:	4b48      	ldr	r3, [pc, #288]	; (80026c4 <set_motor_mixing_stabilized_mode+0x158>)
 80025a2:	edd3 7a01 	vldr	s15, [r3, #4]
 80025a6:	ed9f 7a48 	vldr	s14, [pc, #288]	; 80026c8 <set_motor_mixing_stabilized_mode+0x15c>
 80025aa:	ee67 7a87 	vmul.f32	s15, s15, s14
 80025ae:	eeb5 7a00 	vmov.f32	s14, #80	; 0x3e800000  0.250
 80025b2:	ee67 7a87 	vmul.f32	s15, s15, s14
 80025b6:	ee70 6a27 	vadd.f32	s13, s0, s15
 80025ba:	4b44      	ldr	r3, [pc, #272]	; (80026cc <set_motor_mixing_stabilized_mode+0x160>)
 80025bc:	edc3 6a00 	vstr	s13, [r3]
 80025c0:	edc3 6a01 	vstr	s13, [r3, #4]
 80025c4:	ee30 0a67 	vsub.f32	s0, s0, s15
 80025c8:	ed83 0a02 	vstr	s0, [r3, #8]
 80025cc:	ed83 0a03 	vstr	s0, [r3, #12]
 80025d0:	eeb0 7a66 	vmov.f32	s14, s13
 80025d4:	2301      	movs	r3, #1
 80025d6:	e000      	b.n	80025da <set_motor_mixing_stabilized_mode+0x6e>
 80025d8:	3301      	adds	r3, #1
 80025da:	2b03      	cmp	r3, #3
 80025dc:	dc13      	bgt.n	8002606 <set_motor_mixing_stabilized_mode+0x9a>
 80025de:	4a3b      	ldr	r2, [pc, #236]	; (80026cc <set_motor_mixing_stabilized_mode+0x160>)
 80025e0:	eb02 0283 	add.w	r2, r2, r3, lsl #2
 80025e4:	edd2 7a00 	vldr	s15, [r2]
 80025e8:	eef4 7ae6 	vcmpe.f32	s15, s13
 80025ec:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 80025f0:	d501      	bpl.n	80025f6 <set_motor_mixing_stabilized_mode+0x8a>
 80025f2:	eef0 6a67 	vmov.f32	s13, s15
 80025f6:	eef4 7ac7 	vcmpe.f32	s15, s14
 80025fa:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 80025fe:	ddeb      	ble.n	80025d8 <set_motor_mixing_stabilized_mode+0x6c>
 8002600:	eeb0 7a67 	vmov.f32	s14, s15
 8002604:	e7e8      	b.n	80025d8 <set_motor_mixing_stabilized_mode+0x6c>
 8002606:	eddf 7a2e 	vldr	s15, [pc, #184]	; 80026c0 <set_motor_mixing_stabilized_mode+0x154>
 800260a:	eef4 6ae7 	vcmpe.f32	s13, s15
 800260e:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 8002612:	d406      	bmi.n	8002622 <set_motor_mixing_stabilized_mode+0xb6>
 8002614:	eddf 7a2c 	vldr	s15, [pc, #176]	; 80026c8 <set_motor_mixing_stabilized_mode+0x15c>
 8002618:	eeb4 7ae7 	vcmpe.f32	s14, s15
 800261c:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 8002620:	dd1f      	ble.n	8002662 <set_motor_mixing_stabilized_mode+0xf6>
 8002622:	ee37 7a66 	vsub.f32	s14, s14, s13
 8002626:	eddf 7a2a 	vldr	s15, [pc, #168]	; 80026d0 <set_motor_mixing_stabilized_mode+0x164>
 800262a:	eec7 5a87 	vdiv.f32	s11, s15, s14
 800262e:	2200      	movs	r2, #0
 8002630:	e015      	b.n	800265e <set_motor_mixing_stabilized_mode+0xf2>
 8002632:	4b26      	ldr	r3, [pc, #152]	; (80026cc <set_motor_mixing_stabilized_mode+0x160>)
 8002634:	eb03 0382 	add.w	r3, r3, r2, lsl #2
 8002638:	ed93 7a00 	vldr	s14, [r3]
 800263c:	ee77 7a66 	vsub.f32	s15, s14, s13
 8002640:	ee67 7aa5 	vmul.f32	s15, s15, s11
 8002644:	ed9f 6a1e 	vldr	s12, [pc, #120]	; 80026c0 <set_motor_mixing_stabilized_mode+0x154>
 8002648:	ee77 7a86 	vadd.f32	s15, s15, s12
 800264c:	ed9f 6a19 	vldr	s12, [pc, #100]	; 80026b4 <set_motor_mixing_stabilized_mode+0x148>
 8002650:	ee67 7a86 	vmul.f32	s15, s15, s12
 8002654:	ee77 7a27 	vadd.f32	s15, s14, s15
 8002658:	edc3 7a00 	vstr	s15, [r3]
 800265c:	3201      	adds	r2, #1
 800265e:	2a03      	cmp	r2, #3
 8002660:	dde7      	ble.n	8002632 <set_motor_mixing_stabilized_mode+0xc6>
 8002662:	2300      	movs	r3, #0
 8002664:	e00c      	b.n	8002680 <set_motor_mixing_stabilized_mode+0x114>
 8002666:	ed9f 7a18 	vldr	s14, [pc, #96]	; 80026c8 <set_motor_mixing_stabilized_mode+0x15c>
 800266a:	eef4 7ac7 	vcmpe.f32	s15, s14
 800266e:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 8002672:	dd04      	ble.n	800267e <set_motor_mixing_stabilized_mode+0x112>
 8002674:	4a15      	ldr	r2, [pc, #84]	; (80026cc <set_motor_mixing_stabilized_mode+0x160>)
 8002676:	eb02 0283 	add.w	r2, r2, r3, lsl #2
 800267a:	ed82 7a00 	vstr	s14, [r2]
 800267e:	3301      	adds	r3, #1
 8002680:	2b03      	cmp	r3, #3
 8002682:	dc11      	bgt.n	80026a8 <set_motor_mixing_stabilized_mode+0x13c>
 8002684:	4a11      	ldr	r2, [pc, #68]	; (80026cc <set_motor_mixing_stabilized_mode+0x160>)
 8002686:	eb02 0283 	add.w	r2, r2, r3, lsl #2
 800268a:	edd2 7a00 	vldr	s15, [r2]
 800268e:	ed9f 7a0c 	vldr	s14, [pc, #48]	; 80026c0 <set_motor_mixing_stabilized_mode+0x154>
 8002692:	eef4 7ac7 	vcmpe.f32	s15, s14
 8002696:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 800269a:	d5e4      	bpl.n	8002666 <set_motor_mixing_stabilized_mode+0xfa>
 800269c:	4a0b      	ldr	r2, [pc, #44]	; (80026cc <set_motor_mixing_stabilized_mode+0x160>)
 800269e:	eb02 0283 	add.w	r2, r2, r3, lsl #2
 80026a2:	ed82 7a00 	vstr	s14, [r2]
 80026a6:	e7ea      	b.n	800267e <set_motor_mixing_stabilized_mode+0x112>
 80026a8:	bd08      	pop	{r3, pc}
 80026aa:	bf00      	nop
 80026ac:	20000758 	.word	0x20000758
 80026b0:	44bb6800 	.word	0x44bb6800
 80026b4:	00000000 	.word	0x00000000
 80026b8:	461c4000 	.word	0x461c4000
 80026bc:	459c4000 	.word	0x459c4000
 80026c0:	42480000 	.word	0x42480000
 80026c4:	20000818 	.word	0x20000818
 80026c8:	44f9e000 	.word	0x44f9e000
 80026cc:	2000061c 	.word	0x2000061c
 80026d0:	44f3a000 	.word	0x44f3a000

080026d4 <_mulmat>:
 80026d4:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 80026d8:	4605      	mov	r5, r0
 80026da:	460e      	mov	r6, r1
 80026dc:	4617      	mov	r7, r2
 80026de:	4698      	mov	r8, r3
 80026e0:	9806      	ldr	r0, [sp, #24]
 80026e2:	f8dd e01c 	ldr.w	lr, [sp, #28]
 80026e6:	2400      	movs	r4, #0
 80026e8:	e023      	b.n	8002732 <_mulmat+0x5e>
 80026ea:	fb00 3204 	mla	r2, r0, r4, r3
 80026ee:	eb05 0282 	add.w	r2, r5, r2, lsl #2
 80026f2:	edd2 7a00 	vldr	s15, [r2]
 80026f6:	fb0e c203 	mla	r2, lr, r3, ip
 80026fa:	eb06 0282 	add.w	r2, r6, r2, lsl #2
 80026fe:	ed92 7a00 	vldr	s14, [r2]
 8002702:	ee27 7a87 	vmul.f32	s14, s15, s14
 8002706:	edd1 7a00 	vldr	s15, [r1]
 800270a:	ee77 7a87 	vadd.f32	s15, s15, s14
 800270e:	edc1 7a00 	vstr	s15, [r1]
 8002712:	3301      	adds	r3, #1
 8002714:	4283      	cmp	r3, r0
 8002716:	dbe8      	blt.n	80026ea <_mulmat+0x16>
 8002718:	f10c 0c01 	add.w	ip, ip, #1
 800271c:	45f4      	cmp	ip, lr
 800271e:	da07      	bge.n	8002730 <_mulmat+0x5c>
 8002720:	fb0e c104 	mla	r1, lr, r4, ip
 8002724:	eb07 0181 	add.w	r1, r7, r1, lsl #2
 8002728:	2300      	movs	r3, #0
 800272a:	600b      	str	r3, [r1, #0]
 800272c:	2300      	movs	r3, #0
 800272e:	e7f1      	b.n	8002714 <_mulmat+0x40>
 8002730:	3401      	adds	r4, #1
 8002732:	4544      	cmp	r4, r8
 8002734:	da02      	bge.n	800273c <_mulmat+0x68>
 8002736:	f04f 0c00 	mov.w	ip, #0
 800273a:	e7ef      	b.n	800271c <_mulmat+0x48>
 800273c:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

08002740 <_mulvec>:
 8002740:	b570      	push	{r4, r5, r6, lr}
 8002742:	4604      	mov	r4, r0
 8002744:	4608      	mov	r0, r1
 8002746:	4616      	mov	r6, r2
 8002748:	461d      	mov	r5, r3
 800274a:	9a04      	ldr	r2, [sp, #16]
 800274c:	2100      	movs	r1, #0
 800274e:	e016      	b.n	800277e <_mulvec+0x3e>
 8002750:	eb00 0e8c 	add.w	lr, r0, ip, lsl #2
 8002754:	edde 7a00 	vldr	s15, [lr]
 8002758:	fb02 ce01 	mla	lr, r2, r1, ip
 800275c:	eb04 0e8e 	add.w	lr, r4, lr, lsl #2
 8002760:	ed9e 7a00 	vldr	s14, [lr]
 8002764:	ee27 7a87 	vmul.f32	s14, s15, s14
 8002768:	edd3 7a00 	vldr	s15, [r3]
 800276c:	ee77 7a87 	vadd.f32	s15, s15, s14
 8002770:	edc3 7a00 	vstr	s15, [r3]
 8002774:	f10c 0c01 	add.w	ip, ip, #1
 8002778:	4594      	cmp	ip, r2
 800277a:	dbe9      	blt.n	8002750 <_mulvec+0x10>
 800277c:	3101      	adds	r1, #1
 800277e:	42a9      	cmp	r1, r5
 8002780:	da08      	bge.n	8002794 <_mulvec+0x54>
 8002782:	eb06 0381 	add.w	r3, r6, r1, lsl #2
 8002786:	f04f 0c00 	mov.w	ip, #0
 800278a:	f8c3 c000 	str.w	ip, [r3]
 800278e:	f04f 0c00 	mov.w	ip, #0
 8002792:	e7f1      	b.n	8002778 <_mulvec+0x38>
 8002794:	bd70      	pop	{r4, r5, r6, pc}

08002796 <_transpose>:
 8002796:	b530      	push	{r4, r5, lr}
 8002798:	4604      	mov	r4, r0
 800279a:	460d      	mov	r5, r1
 800279c:	4610      	mov	r0, r2
 800279e:	4619      	mov	r1, r3
 80027a0:	2200      	movs	r2, #0
 80027a2:	e00f      	b.n	80027c4 <_transpose+0x2e>
 80027a4:	fb01 c302 	mla	r3, r1, r2, ip
 80027a8:	fb00 2e0c 	mla	lr, r0, ip, r2
 80027ac:	eb05 0e8e 	add.w	lr, r5, lr, lsl #2
 80027b0:	eb04 0383 	add.w	r3, r4, r3, lsl #2
 80027b4:	681b      	ldr	r3, [r3, #0]
 80027b6:	f8ce 3000 	str.w	r3, [lr]
 80027ba:	f10c 0c01 	add.w	ip, ip, #1
 80027be:	458c      	cmp	ip, r1
 80027c0:	dbf0      	blt.n	80027a4 <_transpose+0xe>
 80027c2:	3201      	adds	r2, #1
 80027c4:	4282      	cmp	r2, r0
 80027c6:	da02      	bge.n	80027ce <_transpose+0x38>
 80027c8:	f04f 0c00 	mov.w	ip, #0
 80027cc:	e7f7      	b.n	80027be <_transpose+0x28>
 80027ce:	bd30      	pop	{r4, r5, pc}

080027d0 <_addmat>:
 80027d0:	b570      	push	{r4, r5, r6, lr}
 80027d2:	4605      	mov	r5, r0
 80027d4:	460c      	mov	r4, r1
 80027d6:	4610      	mov	r0, r2
 80027d8:	461e      	mov	r6, r3
 80027da:	9b04      	ldr	r3, [sp, #16]
 80027dc:	2100      	movs	r1, #0
 80027de:	e014      	b.n	800280a <_addmat+0x3a>
 80027e0:	fb03 ec01 	mla	ip, r3, r1, lr
 80027e4:	eb05 028c 	add.w	r2, r5, ip, lsl #2
 80027e8:	edd2 7a00 	vldr	s15, [r2]
 80027ec:	eb04 028c 	add.w	r2, r4, ip, lsl #2
 80027f0:	ed92 7a00 	vldr	s14, [r2]
 80027f4:	eb00 0c8c 	add.w	ip, r0, ip, lsl #2
 80027f8:	ee77 7a87 	vadd.f32	s15, s15, s14
 80027fc:	edcc 7a00 	vstr	s15, [ip]
 8002800:	f10e 0e01 	add.w	lr, lr, #1
 8002804:	459e      	cmp	lr, r3
 8002806:	dbeb      	blt.n	80027e0 <_addmat+0x10>
 8002808:	3101      	adds	r1, #1
 800280a:	42b1      	cmp	r1, r6
 800280c:	da02      	bge.n	8002814 <_addmat+0x44>
 800280e:	f04f 0e00 	mov.w	lr, #0
 8002812:	e7f7      	b.n	8002804 <_addmat+0x34>
 8002814:	bd70      	pop	{r4, r5, r6, pc}

08002816 <_negate>:
 8002816:	b500      	push	{lr}
 8002818:	f04f 0e00 	mov.w	lr, #0
 800281c:	e00f      	b.n	800283e <_negate+0x28>
 800281e:	fb02 c30e 	mla	r3, r2, lr, ip
 8002822:	eb00 0383 	add.w	r3, r0, r3, lsl #2
 8002826:	edd3 7a00 	vldr	s15, [r3]
 800282a:	eef1 7a67 	vneg.f32	s15, s15
 800282e:	edc3 7a00 	vstr	s15, [r3]
 8002832:	f10c 0c01 	add.w	ip, ip, #1
 8002836:	4594      	cmp	ip, r2
 8002838:	dbf1      	blt.n	800281e <_negate+0x8>
 800283a:	f10e 0e01 	add.w	lr, lr, #1
 800283e:	458e      	cmp	lr, r1
 8002840:	da02      	bge.n	8002848 <_negate+0x32>
 8002842:	f04f 0c00 	mov.w	ip, #0
 8002846:	e7f6      	b.n	8002836 <_negate+0x20>
 8002848:	f85d fb04 	ldr.w	pc, [sp], #4

0800284c <_addeye>:
 800284c:	2300      	movs	r3, #0
 800284e:	e00c      	b.n	800286a <_addeye+0x1e>
 8002850:	fb01 3203 	mla	r2, r1, r3, r3
 8002854:	eb00 0282 	add.w	r2, r0, r2, lsl #2
 8002858:	edd2 7a00 	vldr	s15, [r2]
 800285c:	eeb7 7a00 	vmov.f32	s14, #112	; 0x3f800000  1.0
 8002860:	ee77 7a87 	vadd.f32	s15, s15, s14
 8002864:	edc2 7a00 	vstr	s15, [r2]
 8002868:	3301      	adds	r3, #1
 800286a:	428b      	cmp	r3, r1
 800286c:	dbf0      	blt.n	8002850 <_addeye+0x4>
 800286e:	4770      	bx	lr

08002870 <_addvec>:
 8002870:	f04f 0c00 	mov.w	ip, #0
 8002874:	459c      	cmp	ip, r3
 8002876:	da14      	bge.n	80028a2 <_addvec+0x32>
 8002878:	b500      	push	{lr}
 800287a:	eb00 0e8c 	add.w	lr, r0, ip, lsl #2
 800287e:	edde 7a00 	vldr	s15, [lr]
 8002882:	eb01 0e8c 	add.w	lr, r1, ip, lsl #2
 8002886:	ed9e 7a00 	vldr	s14, [lr]
 800288a:	eb02 0e8c 	add.w	lr, r2, ip, lsl #2
 800288e:	ee77 7a87 	vadd.f32	s15, s15, s14
 8002892:	edce 7a00 	vstr	s15, [lr]
 8002896:	f10c 0c01 	add.w	ip, ip, #1
 800289a:	459c      	cmp	ip, r3
 800289c:	dbed      	blt.n	800287a <_addvec+0xa>
 800289e:	f85d fb04 	ldr.w	pc, [sp], #4
 80028a2:	4770      	bx	lr

080028a4 <_sub>:
 80028a4:	f04f 0c00 	mov.w	ip, #0
 80028a8:	459c      	cmp	ip, r3
 80028aa:	da14      	bge.n	80028d6 <_sub+0x32>
 80028ac:	b500      	push	{lr}
 80028ae:	eb00 0e8c 	add.w	lr, r0, ip, lsl #2
 80028b2:	edde 7a00 	vldr	s15, [lr]
 80028b6:	eb01 0e8c 	add.w	lr, r1, ip, lsl #2
 80028ba:	ed9e 7a00 	vldr	s14, [lr]
 80028be:	eb02 0e8c 	add.w	lr, r2, ip, lsl #2
 80028c2:	ee77 7ac7 	vsub.f32	s15, s15, s14
 80028c6:	edce 7a00 	vstr	s15, [lr]
 80028ca:	f10c 0c01 	add.w	ip, ip, #1
 80028ce:	459c      	cmp	ip, r3
 80028d0:	dbed      	blt.n	80028ae <_sub+0xa>
 80028d2:	f85d fb04 	ldr.w	pc, [sp], #4
 80028d6:	4770      	bx	lr

080028d8 <ekf_struct_check>:
 80028d8:	b148      	cbz	r0, 80028ee <ekf_struct_check+0x16>
 80028da:	6882      	ldr	r2, [r0, #8]
 80028dc:	b14a      	cbz	r2, 80028f2 <ekf_struct_check+0x1a>
 80028de:	68c2      	ldr	r2, [r0, #12]
 80028e0:	b14a      	cbz	r2, 80028f6 <ekf_struct_check+0x1e>
 80028e2:	6842      	ldr	r2, [r0, #4]
 80028e4:	b14a      	cbz	r2, 80028fa <ekf_struct_check+0x22>
 80028e6:	6803      	ldr	r3, [r0, #0]
 80028e8:	b14b      	cbz	r3, 80028fe <ekf_struct_check+0x26>
 80028ea:	2001      	movs	r0, #1
 80028ec:	4770      	bx	lr
 80028ee:	2000      	movs	r0, #0
 80028f0:	4770      	bx	lr
 80028f2:	2000      	movs	r0, #0
 80028f4:	4770      	bx	lr
 80028f6:	2000      	movs	r0, #0
 80028f8:	4770      	bx	lr
 80028fa:	2000      	movs	r0, #0
 80028fc:	4770      	bx	lr
 80028fe:	2000      	movs	r0, #0
 8002900:	4770      	bx	lr

08002902 <_choldc1>:
 8002902:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
 8002906:	4604      	mov	r4, r0
 8002908:	4688      	mov	r8, r1
 800290a:	4616      	mov	r6, r2
 800290c:	2700      	movs	r7, #0
 800290e:	e038      	b.n	8002982 <_choldc1+0x80>
 8002910:	18ca      	adds	r2, r1, r3
 8002912:	eb04 0282 	add.w	r2, r4, r2, lsl #2
 8002916:	edd2 7a00 	vldr	s15, [r2]
 800291a:	fb06 3205 	mla	r2, r6, r5, r3
 800291e:	eb04 0282 	add.w	r2, r4, r2, lsl #2
 8002922:	ed92 7a00 	vldr	s14, [r2]
 8002926:	ee67 7a87 	vmul.f32	s15, s15, s14
 800292a:	ee30 0a67 	vsub.f32	s0, s0, s15
 800292e:	3b01      	subs	r3, #1
 8002930:	2b00      	cmp	r3, #0
 8002932:	daed      	bge.n	8002910 <_choldc1+0xe>
 8002934:	42af      	cmp	r7, r5
 8002936:	d017      	beq.n	8002968 <_choldc1+0x66>
 8002938:	eb08 0387 	add.w	r3, r8, r7, lsl #2
 800293c:	ed93 7a00 	vldr	s14, [r3]
 8002940:	fb06 7305 	mla	r3, r6, r5, r7
 8002944:	eb04 0383 	add.w	r3, r4, r3, lsl #2
 8002948:	eec0 7a07 	vdiv.f32	s15, s0, s14
 800294c:	edc3 7a00 	vstr	s15, [r3]
 8002950:	3501      	adds	r5, #1
 8002952:	42b5      	cmp	r5, r6
 8002954:	da14      	bge.n	8002980 <_choldc1+0x7e>
 8002956:	fb06 f107 	mul.w	r1, r6, r7
 800295a:	194b      	adds	r3, r1, r5
 800295c:	eb04 0383 	add.w	r3, r4, r3, lsl #2
 8002960:	ed93 0a00 	vldr	s0, [r3]
 8002964:	1e7b      	subs	r3, r7, #1
 8002966:	e7e3      	b.n	8002930 <_choldc1+0x2e>
 8002968:	eeb5 0ac0 	vcmpe.f32	s0, #0.0
 800296c:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 8002970:	d90d      	bls.n	800298e <_choldc1+0x8c>
 8002972:	eb08 0987 	add.w	r9, r8, r7, lsl #2
 8002976:	f007 fab7 	bl	8009ee8 <sqrtf>
 800297a:	ed89 0a00 	vstr	s0, [r9]
 800297e:	e7e7      	b.n	8002950 <_choldc1+0x4e>
 8002980:	3701      	adds	r7, #1
 8002982:	42b7      	cmp	r7, r6
 8002984:	da01      	bge.n	800298a <_choldc1+0x88>
 8002986:	463d      	mov	r5, r7
 8002988:	e7e3      	b.n	8002952 <_choldc1+0x50>
 800298a:	2000      	movs	r0, #0
 800298c:	e000      	b.n	8002990 <_choldc1+0x8e>
 800298e:	2001      	movs	r0, #1
 8002990:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}

08002994 <_choldcsl>:
 8002994:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8002996:	460d      	mov	r5, r1
 8002998:	4616      	mov	r6, r2
 800299a:	461c      	mov	r4, r3
 800299c:	f04f 0c00 	mov.w	ip, #0
 80029a0:	e00c      	b.n	80029bc <_choldcsl+0x28>
 80029a2:	fb04 230c 	mla	r3, r4, ip, r2
 80029a6:	eb05 0183 	add.w	r1, r5, r3, lsl #2
 80029aa:	eb00 0383 	add.w	r3, r0, r3, lsl #2
 80029ae:	681b      	ldr	r3, [r3, #0]
 80029b0:	600b      	str	r3, [r1, #0]
 80029b2:	3201      	adds	r2, #1
 80029b4:	42a2      	cmp	r2, r4
 80029b6:	dbf4      	blt.n	80029a2 <_choldcsl+0xe>
 80029b8:	f10c 0c01 	add.w	ip, ip, #1
 80029bc:	45a4      	cmp	ip, r4
 80029be:	da01      	bge.n	80029c4 <_choldcsl+0x30>
 80029c0:	2200      	movs	r2, #0
 80029c2:	e7f7      	b.n	80029b4 <_choldcsl+0x20>
 80029c4:	4622      	mov	r2, r4
 80029c6:	4631      	mov	r1, r6
 80029c8:	4628      	mov	r0, r5
 80029ca:	f7ff ff9a 	bl	8002902 <_choldc1>
 80029ce:	4607      	mov	r7, r0
 80029d0:	bbe0      	cbnz	r0, 8002a4c <_choldcsl+0xb8>
 80029d2:	4602      	mov	r2, r0
 80029d4:	e027      	b.n	8002a26 <_choldcsl+0x92>
 80029d6:	fb04 ce03 	mla	lr, r4, r3, ip
 80029da:	eb05 0e8e 	add.w	lr, r5, lr, lsl #2
 80029de:	edde 7a00 	vldr	s15, [lr]
 80029e2:	fb04 2e0c 	mla	lr, r4, ip, r2
 80029e6:	eb05 0e8e 	add.w	lr, r5, lr, lsl #2
 80029ea:	edde 6a00 	vldr	s13, [lr]
 80029ee:	ee67 7aa6 	vmul.f32	s15, s15, s13
 80029f2:	ee37 7a67 	vsub.f32	s14, s14, s15
 80029f6:	f10c 0c01 	add.w	ip, ip, #1
 80029fa:	4563      	cmp	r3, ip
 80029fc:	dceb      	bgt.n	80029d6 <_choldcsl+0x42>
 80029fe:	eb06 0183 	add.w	r1, r6, r3, lsl #2
 8002a02:	edd1 6a00 	vldr	s13, [r1]
 8002a06:	fb04 2103 	mla	r1, r4, r3, r2
 8002a0a:	eb05 0181 	add.w	r1, r5, r1, lsl #2
 8002a0e:	eec7 7a26 	vdiv.f32	s15, s14, s13
 8002a12:	edc1 7a00 	vstr	s15, [r1]
 8002a16:	3301      	adds	r3, #1
 8002a18:	42a3      	cmp	r3, r4
 8002a1a:	da03      	bge.n	8002a24 <_choldcsl+0x90>
 8002a1c:	4694      	mov	ip, r2
 8002a1e:	ed9f 7a0d 	vldr	s14, [pc, #52]	; 8002a54 <_choldcsl+0xc0>
 8002a22:	e7ea      	b.n	80029fa <_choldcsl+0x66>
 8002a24:	4602      	mov	r2, r0
 8002a26:	42a2      	cmp	r2, r4
 8002a28:	da11      	bge.n	8002a4e <_choldcsl+0xba>
 8002a2a:	eb06 0382 	add.w	r3, r6, r2, lsl #2
 8002a2e:	ed93 7a00 	vldr	s14, [r3]
 8002a32:	fb04 2302 	mla	r3, r4, r2, r2
 8002a36:	eb05 0383 	add.w	r3, r5, r3, lsl #2
 8002a3a:	eef7 6a00 	vmov.f32	s13, #112	; 0x3f800000  1.0
 8002a3e:	eec6 7a87 	vdiv.f32	s15, s13, s14
 8002a42:	edc3 7a00 	vstr	s15, [r3]
 8002a46:	1c50      	adds	r0, r2, #1
 8002a48:	4603      	mov	r3, r0
 8002a4a:	e7e5      	b.n	8002a18 <_choldcsl+0x84>
 8002a4c:	2701      	movs	r7, #1
 8002a4e:	4638      	mov	r0, r7
 8002a50:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 8002a52:	bf00      	nop
 8002a54:	00000000 	.word	0x00000000

08002a58 <_cholsl>:
 8002a58:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 8002a5c:	460c      	mov	r4, r1
 8002a5e:	461d      	mov	r5, r3
 8002a60:	f7ff ff98 	bl	8002994 <_choldcsl>
 8002a64:	2800      	cmp	r0, #0
 8002a66:	d16c      	bne.n	8002b42 <_cholsl+0xea>
 8002a68:	4680      	mov	r8, r0
 8002a6a:	e009      	b.n	8002a80 <_cholsl+0x28>
 8002a6c:	fb05 3200 	mla	r2, r5, r0, r3
 8002a70:	eb04 0282 	add.w	r2, r4, r2, lsl #2
 8002a74:	2100      	movs	r1, #0
 8002a76:	6011      	str	r1, [r2, #0]
 8002a78:	3301      	adds	r3, #1
 8002a7a:	42ab      	cmp	r3, r5
 8002a7c:	dbf6      	blt.n	8002a6c <_cholsl+0x14>
 8002a7e:	4630      	mov	r0, r6
 8002a80:	42a8      	cmp	r0, r5
 8002a82:	da02      	bge.n	8002a8a <_cholsl+0x32>
 8002a84:	1c46      	adds	r6, r0, #1
 8002a86:	4633      	mov	r3, r6
 8002a88:	e7f7      	b.n	8002a7a <_cholsl+0x22>
 8002a8a:	4640      	mov	r0, r8
 8002a8c:	e035      	b.n	8002afa <_cholsl+0xa2>
 8002a8e:	fb05 0203 	mla	r2, r5, r3, r0
 8002a92:	eb04 0282 	add.w	r2, r4, r2, lsl #2
 8002a96:	edd2 7a00 	vldr	s15, [r2]
 8002a9a:	ee67 7aa7 	vmul.f32	s15, s15, s15
 8002a9e:	ed91 7a00 	vldr	s14, [r1]
 8002aa2:	ee77 7a27 	vadd.f32	s15, s14, s15
 8002aa6:	edc1 7a00 	vstr	s15, [r1]
 8002aaa:	3301      	adds	r3, #1
 8002aac:	42ab      	cmp	r3, r5
 8002aae:	dbee      	blt.n	8002a8e <_cholsl+0x36>
 8002ab0:	46be      	mov	lr, r7
 8002ab2:	e01d      	b.n	8002af0 <_cholsl+0x98>
 8002ab4:	eb06 020e 	add.w	r2, r6, lr
 8002ab8:	eb04 0282 	add.w	r2, r4, r2, lsl #2
 8002abc:	fb05 f301 	mul.w	r3, r5, r1
 8002ac0:	eb03 0c00 	add.w	ip, r3, r0
 8002ac4:	eb04 0c8c 	add.w	ip, r4, ip, lsl #2
 8002ac8:	eddc 7a00 	vldr	s15, [ip]
 8002acc:	4473      	add	r3, lr
 8002ace:	eb04 0383 	add.w	r3, r4, r3, lsl #2
 8002ad2:	ed93 7a00 	vldr	s14, [r3]
 8002ad6:	ee27 7a87 	vmul.f32	s14, s15, s14
 8002ada:	edd2 7a00 	vldr	s15, [r2]
 8002ade:	ee77 7a87 	vadd.f32	s15, s15, s14
 8002ae2:	edc2 7a00 	vstr	s15, [r2]
 8002ae6:	3101      	adds	r1, #1
 8002ae8:	42a9      	cmp	r1, r5
 8002aea:	dbe3      	blt.n	8002ab4 <_cholsl+0x5c>
 8002aec:	f10e 0e01 	add.w	lr, lr, #1
 8002af0:	45ae      	cmp	lr, r5
 8002af2:	da01      	bge.n	8002af8 <_cholsl+0xa0>
 8002af4:	4671      	mov	r1, lr
 8002af6:	e7f7      	b.n	8002ae8 <_cholsl+0x90>
 8002af8:	4638      	mov	r0, r7
 8002afa:	42a8      	cmp	r0, r5
 8002afc:	da0d      	bge.n	8002b1a <_cholsl+0xc2>
 8002afe:	fb05 f600 	mul.w	r6, r5, r0
 8002b02:	1831      	adds	r1, r6, r0
 8002b04:	eb04 0181 	add.w	r1, r4, r1, lsl #2
 8002b08:	edd1 7a00 	vldr	s15, [r1]
 8002b0c:	ee67 7aa7 	vmul.f32	s15, s15, s15
 8002b10:	edc1 7a00 	vstr	s15, [r1]
 8002b14:	1c47      	adds	r7, r0, #1
 8002b16:	463b      	mov	r3, r7
 8002b18:	e7c8      	b.n	8002aac <_cholsl+0x54>
 8002b1a:	4640      	mov	r0, r8
 8002b1c:	e00d      	b.n	8002b3a <_cholsl+0xe2>
 8002b1e:	fb05 0103 	mla	r1, r5, r3, r0
 8002b22:	fb05 3200 	mla	r2, r5, r0, r3
 8002b26:	eb04 0282 	add.w	r2, r4, r2, lsl #2
 8002b2a:	eb04 0181 	add.w	r1, r4, r1, lsl #2
 8002b2e:	6809      	ldr	r1, [r1, #0]
 8002b30:	6011      	str	r1, [r2, #0]
 8002b32:	3301      	adds	r3, #1
 8002b34:	4298      	cmp	r0, r3
 8002b36:	dcf2      	bgt.n	8002b1e <_cholsl+0xc6>
 8002b38:	3001      	adds	r0, #1
 8002b3a:	42a8      	cmp	r0, r5
 8002b3c:	da03      	bge.n	8002b46 <_cholsl+0xee>
 8002b3e:	4643      	mov	r3, r8
 8002b40:	e7f8      	b.n	8002b34 <_cholsl+0xdc>
 8002b42:	f04f 0801 	mov.w	r8, #1
 8002b46:	4640      	mov	r0, r8
 8002b48:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

08002b4c <invert>:
 8002b4c:	b580      	push	{r7, lr}
 8002b4e:	af00      	add	r7, sp, #0
 8002b50:	4613      	mov	r3, r2
 8002b52:	ea4f 0c82 	mov.w	ip, r2, lsl #2
 8002b56:	f10c 0c07 	add.w	ip, ip, #7
 8002b5a:	f02c 0c07 	bic.w	ip, ip, #7
 8002b5e:	ebad 0d0c 	sub.w	sp, sp, ip
 8002b62:	466a      	mov	r2, sp
 8002b64:	f7ff ff78 	bl	8002a58 <_cholsl>
 8002b68:	fab0 f080 	clz	r0, r0
 8002b6c:	0940      	lsrs	r0, r0, #5
 8002b6e:	46bd      	mov	sp, r7
 8002b70:	bd80      	pop	{r7, pc}

08002b72 <ekf_initialize>:
 8002b72:	b538      	push	{r3, r4, r5, lr}
 8002b74:	4604      	mov	r4, r0
 8002b76:	460d      	mov	r5, r1
 8002b78:	f7ff feae 	bl	80028d8 <ekf_struct_check>
 8002b7c:	b1f8      	cbz	r0, 8002bbe <ekf_initialize+0x4c>
 8002b7e:	f04f 0c00 	mov.w	ip, #0
 8002b82:	e017      	b.n	8002bb4 <ekf_initialize+0x42>
 8002b84:	eb05 018c 	add.w	r1, r5, ip, lsl #2
 8002b88:	6809      	ldr	r1, [r1, #0]
 8002b8a:	fb0c 3202 	mla	r2, ip, r2, r3
 8002b8e:	68e0      	ldr	r0, [r4, #12]
 8002b90:	eb00 0282 	add.w	r2, r0, r2, lsl #2
 8002b94:	6011      	str	r1, [r2, #0]
 8002b96:	3301      	adds	r3, #1
 8002b98:	6862      	ldr	r2, [r4, #4]
 8002b9a:	429a      	cmp	r2, r3
 8002b9c:	dd03      	ble.n	8002ba6 <ekf_initialize+0x34>
 8002b9e:	459c      	cmp	ip, r3
 8002ba0:	d0f0      	beq.n	8002b84 <ekf_initialize+0x12>
 8002ba2:	2100      	movs	r1, #0
 8002ba4:	e7f1      	b.n	8002b8a <ekf_initialize+0x18>
 8002ba6:	68a3      	ldr	r3, [r4, #8]
 8002ba8:	eb03 038c 	add.w	r3, r3, ip, lsl #2
 8002bac:	2200      	movs	r2, #0
 8002bae:	601a      	str	r2, [r3, #0]
 8002bb0:	f10c 0c01 	add.w	ip, ip, #1
 8002bb4:	6863      	ldr	r3, [r4, #4]
 8002bb6:	4563      	cmp	r3, ip
 8002bb8:	dd01      	ble.n	8002bbe <ekf_initialize+0x4c>
 8002bba:	2300      	movs	r3, #0
 8002bbc:	e7ec      	b.n	8002b98 <ekf_initialize+0x26>
 8002bbe:	bd38      	pop	{r3, r4, r5, pc}

08002bc0 <ekf_predict>:
 8002bc0:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
 8002bc4:	b082      	sub	sp, #8
 8002bc6:	af02      	add	r7, sp, #8
 8002bc8:	4604      	mov	r4, r0
 8002bca:	4689      	mov	r9, r1
 8002bcc:	4615      	mov	r5, r2
 8002bce:	461e      	mov	r6, r3
 8002bd0:	46e8      	mov	r8, sp
 8002bd2:	f7ff fe81 	bl	80028d8 <ekf_struct_check>
 8002bd6:	b918      	cbnz	r0, 8002be0 <ekf_predict+0x20>
 8002bd8:	46c5      	mov	sp, r8
 8002bda:	46bd      	mov	sp, r7
 8002bdc:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
 8002be0:	6862      	ldr	r2, [r4, #4]
 8002be2:	0092      	lsls	r2, r2, #2
 8002be4:	4649      	mov	r1, r9
 8002be6:	68a0      	ldr	r0, [r4, #8]
 8002be8:	f004 fa28 	bl	800703c <memcpy>
 8002bec:	6862      	ldr	r2, [r4, #4]
 8002bee:	fb02 f202 	mul.w	r2, r2, r2
 8002bf2:	0092      	lsls	r2, r2, #2
 8002bf4:	1dd3      	adds	r3, r2, #7
 8002bf6:	f023 0307 	bic.w	r3, r3, #7
 8002bfa:	ebad 0d03 	sub.w	sp, sp, r3
 8002bfe:	f10d 0908 	add.w	r9, sp, #8
 8002c02:	2100      	movs	r1, #0
 8002c04:	4648      	mov	r0, r9
 8002c06:	f004 fa27 	bl	8007058 <memset>
 8002c0a:	68e1      	ldr	r1, [r4, #12]
 8002c0c:	6863      	ldr	r3, [r4, #4]
 8002c0e:	9301      	str	r3, [sp, #4]
 8002c10:	9300      	str	r3, [sp, #0]
 8002c12:	464a      	mov	r2, r9
 8002c14:	4628      	mov	r0, r5
 8002c16:	f7ff fd5d 	bl	80026d4 <_mulmat>
 8002c1a:	6862      	ldr	r2, [r4, #4]
 8002c1c:	fb02 f202 	mul.w	r2, r2, r2
 8002c20:	0092      	lsls	r2, r2, #2
 8002c22:	1dd3      	adds	r3, r2, #7
 8002c24:	f023 0307 	bic.w	r3, r3, #7
 8002c28:	ebad 0d03 	sub.w	sp, sp, r3
 8002c2c:	f10d 0a08 	add.w	sl, sp, #8
 8002c30:	2100      	movs	r1, #0
 8002c32:	4650      	mov	r0, sl
 8002c34:	f004 fa10 	bl	8007058 <memset>
 8002c38:	6862      	ldr	r2, [r4, #4]
 8002c3a:	4613      	mov	r3, r2
 8002c3c:	4651      	mov	r1, sl
 8002c3e:	4628      	mov	r0, r5
 8002c40:	f7ff fda9 	bl	8002796 <_transpose>
 8002c44:	6862      	ldr	r2, [r4, #4]
 8002c46:	fb02 f202 	mul.w	r2, r2, r2
 8002c4a:	0092      	lsls	r2, r2, #2
 8002c4c:	1dd3      	adds	r3, r2, #7
 8002c4e:	f023 0307 	bic.w	r3, r3, #7
 8002c52:	ebad 0d03 	sub.w	sp, sp, r3
 8002c56:	ad02      	add	r5, sp, #8
 8002c58:	2100      	movs	r1, #0
 8002c5a:	4628      	mov	r0, r5
 8002c5c:	f004 f9fc 	bl	8007058 <memset>
 8002c60:	6863      	ldr	r3, [r4, #4]
 8002c62:	9301      	str	r3, [sp, #4]
 8002c64:	9300      	str	r3, [sp, #0]
 8002c66:	462a      	mov	r2, r5
 8002c68:	4651      	mov	r1, sl
 8002c6a:	4648      	mov	r0, r9
 8002c6c:	f7ff fd32 	bl	80026d4 <_mulmat>
 8002c70:	6863      	ldr	r3, [r4, #4]
 8002c72:	68e2      	ldr	r2, [r4, #12]
 8002c74:	9300      	str	r3, [sp, #0]
 8002c76:	4631      	mov	r1, r6
 8002c78:	4628      	mov	r0, r5
 8002c7a:	f7ff fda9 	bl	80027d0 <_addmat>
 8002c7e:	46c5      	mov	sp, r8
 8002c80:	e7ab      	b.n	8002bda <ekf_predict+0x1a>

08002c82 <ekf_update_step3>:
 8002c82:	b5f0      	push	{r4, r5, r6, r7, lr}
 8002c84:	b083      	sub	sp, #12
 8002c86:	af02      	add	r7, sp, #8
 8002c88:	4604      	mov	r4, r0
 8002c8a:	460d      	mov	r5, r1
 8002c8c:	6841      	ldr	r1, [r0, #4]
 8002c8e:	460a      	mov	r2, r1
 8002c90:	4628      	mov	r0, r5
 8002c92:	f7ff fdc0 	bl	8002816 <_negate>
 8002c96:	6861      	ldr	r1, [r4, #4]
 8002c98:	4628      	mov	r0, r5
 8002c9a:	f7ff fdd7 	bl	800284c <_addeye>
 8002c9e:	6862      	ldr	r2, [r4, #4]
 8002ca0:	fb02 f202 	mul.w	r2, r2, r2
 8002ca4:	0092      	lsls	r2, r2, #2
 8002ca6:	1dd3      	adds	r3, r2, #7
 8002ca8:	f023 0307 	bic.w	r3, r3, #7
 8002cac:	ebad 0d03 	sub.w	sp, sp, r3
 8002cb0:	ae02      	add	r6, sp, #8
 8002cb2:	2100      	movs	r1, #0
 8002cb4:	4630      	mov	r0, r6
 8002cb6:	f004 f9cf 	bl	8007058 <memset>
 8002cba:	6863      	ldr	r3, [r4, #4]
 8002cbc:	9301      	str	r3, [sp, #4]
 8002cbe:	9300      	str	r3, [sp, #0]
 8002cc0:	4632      	mov	r2, r6
 8002cc2:	68e1      	ldr	r1, [r4, #12]
 8002cc4:	4628      	mov	r0, r5
 8002cc6:	f7ff fd05 	bl	80026d4 <_mulmat>
 8002cca:	6862      	ldr	r2, [r4, #4]
 8002ccc:	fb02 f202 	mul.w	r2, r2, r2
 8002cd0:	0092      	lsls	r2, r2, #2
 8002cd2:	4631      	mov	r1, r6
 8002cd4:	68e0      	ldr	r0, [r4, #12]
 8002cd6:	f004 f9b1 	bl	800703c <memcpy>
 8002cda:	3704      	adds	r7, #4
 8002cdc:	46bd      	mov	sp, r7
 8002cde:	bdf0      	pop	{r4, r5, r6, r7, pc}

08002ce0 <ekf_update>:
 8002ce0:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
 8002ce4:	b085      	sub	sp, #20
 8002ce6:	af02      	add	r7, sp, #8
 8002ce8:	4604      	mov	r4, r0
 8002cea:	6079      	str	r1, [r7, #4]
 8002cec:	603a      	str	r2, [r7, #0]
 8002cee:	461d      	mov	r5, r3
 8002cf0:	f7ff fdf2 	bl	80028d8 <ekf_struct_check>
 8002cf4:	4606      	mov	r6, r0
 8002cf6:	b920      	cbnz	r0, 8002d02 <ekf_update+0x22>
 8002cf8:	4630      	mov	r0, r6
 8002cfa:	370c      	adds	r7, #12
 8002cfc:	46bd      	mov	sp, r7
 8002cfe:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
 8002d02:	6862      	ldr	r2, [r4, #4]
 8002d04:	6823      	ldr	r3, [r4, #0]
 8002d06:	fb03 f202 	mul.w	r2, r3, r2
 8002d0a:	0092      	lsls	r2, r2, #2
 8002d0c:	1dd3      	adds	r3, r2, #7
 8002d0e:	f023 0307 	bic.w	r3, r3, #7
 8002d12:	ebad 0d03 	sub.w	sp, sp, r3
 8002d16:	f10d 0b08 	add.w	fp, sp, #8
 8002d1a:	2100      	movs	r1, #0
 8002d1c:	4658      	mov	r0, fp
 8002d1e:	f004 f99b 	bl	8007058 <memset>
 8002d22:	6862      	ldr	r2, [r4, #4]
 8002d24:	6823      	ldr	r3, [r4, #0]
 8002d26:	fb03 f202 	mul.w	r2, r3, r2
 8002d2a:	0092      	lsls	r2, r2, #2
 8002d2c:	1dd3      	adds	r3, r2, #7
 8002d2e:	f023 0307 	bic.w	r3, r3, #7
 8002d32:	ebad 0d03 	sub.w	sp, sp, r3
 8002d36:	ae02      	add	r6, sp, #8
 8002d38:	2100      	movs	r1, #0
 8002d3a:	4630      	mov	r0, r6
 8002d3c:	f004 f98c 	bl	8007058 <memset>
 8002d40:	6863      	ldr	r3, [r4, #4]
 8002d42:	6822      	ldr	r2, [r4, #0]
 8002d44:	4631      	mov	r1, r6
 8002d46:	4628      	mov	r0, r5
 8002d48:	f7ff fd25 	bl	8002796 <_transpose>
 8002d4c:	6862      	ldr	r2, [r4, #4]
 8002d4e:	6823      	ldr	r3, [r4, #0]
 8002d50:	fb03 f202 	mul.w	r2, r3, r2
 8002d54:	0092      	lsls	r2, r2, #2
 8002d56:	1dd3      	adds	r3, r2, #7
 8002d58:	f023 0307 	bic.w	r3, r3, #7
 8002d5c:	ebad 0d03 	sub.w	sp, sp, r3
 8002d60:	f10d 0a08 	add.w	sl, sp, #8
 8002d64:	2100      	movs	r1, #0
 8002d66:	4650      	mov	r0, sl
 8002d68:	f004 f976 	bl	8007058 <memset>
 8002d6c:	6863      	ldr	r3, [r4, #4]
 8002d6e:	6822      	ldr	r2, [r4, #0]
 8002d70:	9201      	str	r2, [sp, #4]
 8002d72:	9300      	str	r3, [sp, #0]
 8002d74:	4652      	mov	r2, sl
 8002d76:	4631      	mov	r1, r6
 8002d78:	68e0      	ldr	r0, [r4, #12]
 8002d7a:	f7ff fcab 	bl	80026d4 <_mulmat>
 8002d7e:	6822      	ldr	r2, [r4, #0]
 8002d80:	6863      	ldr	r3, [r4, #4]
 8002d82:	fb03 f202 	mul.w	r2, r3, r2
 8002d86:	0092      	lsls	r2, r2, #2
 8002d88:	1dd3      	adds	r3, r2, #7
 8002d8a:	f023 0307 	bic.w	r3, r3, #7
 8002d8e:	ebad 0d03 	sub.w	sp, sp, r3
 8002d92:	f10d 0908 	add.w	r9, sp, #8
 8002d96:	2100      	movs	r1, #0
 8002d98:	4648      	mov	r0, r9
 8002d9a:	f004 f95d 	bl	8007058 <memset>
 8002d9e:	6863      	ldr	r3, [r4, #4]
 8002da0:	9301      	str	r3, [sp, #4]
 8002da2:	9300      	str	r3, [sp, #0]
 8002da4:	6823      	ldr	r3, [r4, #0]
 8002da6:	464a      	mov	r2, r9
 8002da8:	68e1      	ldr	r1, [r4, #12]
 8002daa:	4628      	mov	r0, r5
 8002dac:	f7ff fc92 	bl	80026d4 <_mulmat>
 8002db0:	6822      	ldr	r2, [r4, #0]
 8002db2:	fb02 f202 	mul.w	r2, r2, r2
 8002db6:	0092      	lsls	r2, r2, #2
 8002db8:	1dd3      	adds	r3, r2, #7
 8002dba:	f023 0307 	bic.w	r3, r3, #7
 8002dbe:	ebad 0d03 	sub.w	sp, sp, r3
 8002dc2:	f10d 0808 	add.w	r8, sp, #8
 8002dc6:	2100      	movs	r1, #0
 8002dc8:	4640      	mov	r0, r8
 8002dca:	f004 f945 	bl	8007058 <memset>
 8002dce:	6823      	ldr	r3, [r4, #0]
 8002dd0:	9301      	str	r3, [sp, #4]
 8002dd2:	6862      	ldr	r2, [r4, #4]
 8002dd4:	9200      	str	r2, [sp, #0]
 8002dd6:	4642      	mov	r2, r8
 8002dd8:	4631      	mov	r1, r6
 8002dda:	4648      	mov	r0, r9
 8002ddc:	f7ff fc7a 	bl	80026d4 <_mulmat>
 8002de0:	6822      	ldr	r2, [r4, #0]
 8002de2:	fb02 f202 	mul.w	r2, r2, r2
 8002de6:	0092      	lsls	r2, r2, #2
 8002de8:	1dd3      	adds	r3, r2, #7
 8002dea:	f023 0307 	bic.w	r3, r3, #7
 8002dee:	ebad 0d03 	sub.w	sp, sp, r3
 8002df2:	ae02      	add	r6, sp, #8
 8002df4:	2100      	movs	r1, #0
 8002df6:	4630      	mov	r0, r6
 8002df8:	f004 f92e 	bl	8007058 <memset>
 8002dfc:	6823      	ldr	r3, [r4, #0]
 8002dfe:	9300      	str	r3, [sp, #0]
 8002e00:	4632      	mov	r2, r6
 8002e02:	6b39      	ldr	r1, [r7, #48]	; 0x30
 8002e04:	4640      	mov	r0, r8
 8002e06:	f7ff fce3 	bl	80027d0 <_addmat>
 8002e0a:	6822      	ldr	r2, [r4, #0]
 8002e0c:	fb02 f202 	mul.w	r2, r2, r2
 8002e10:	0092      	lsls	r2, r2, #2
 8002e12:	1dd3      	adds	r3, r2, #7
 8002e14:	f023 0307 	bic.w	r3, r3, #7
 8002e18:	ebad 0d03 	sub.w	sp, sp, r3
 8002e1c:	f10d 0808 	add.w	r8, sp, #8
 8002e20:	2100      	movs	r1, #0
 8002e22:	4640      	mov	r0, r8
 8002e24:	f004 f918 	bl	8007058 <memset>
 8002e28:	6822      	ldr	r2, [r4, #0]
 8002e2a:	4641      	mov	r1, r8
 8002e2c:	4630      	mov	r0, r6
 8002e2e:	f7ff fe8d 	bl	8002b4c <invert>
 8002e32:	4606      	mov	r6, r0
 8002e34:	2800      	cmp	r0, #0
 8002e36:	f43f af5f 	beq.w	8002cf8 <ekf_update+0x18>
 8002e3a:	6823      	ldr	r3, [r4, #0]
 8002e3c:	9301      	str	r3, [sp, #4]
 8002e3e:	9300      	str	r3, [sp, #0]
 8002e40:	6863      	ldr	r3, [r4, #4]
 8002e42:	465a      	mov	r2, fp
 8002e44:	4641      	mov	r1, r8
 8002e46:	4650      	mov	r0, sl
 8002e48:	f7ff fc44 	bl	80026d4 <_mulmat>
 8002e4c:	6822      	ldr	r2, [r4, #0]
 8002e4e:	0092      	lsls	r2, r2, #2
 8002e50:	1dd3      	adds	r3, r2, #7
 8002e52:	f023 0307 	bic.w	r3, r3, #7
 8002e56:	ebad 0d03 	sub.w	sp, sp, r3
 8002e5a:	f10d 0808 	add.w	r8, sp, #8
 8002e5e:	2100      	movs	r1, #0
 8002e60:	4640      	mov	r0, r8
 8002e62:	f004 f8f9 	bl	8007058 <memset>
 8002e66:	6823      	ldr	r3, [r4, #0]
 8002e68:	4642      	mov	r2, r8
 8002e6a:	6839      	ldr	r1, [r7, #0]
 8002e6c:	6878      	ldr	r0, [r7, #4]
 8002e6e:	f7ff fd19 	bl	80028a4 <_sub>
 8002e72:	6862      	ldr	r2, [r4, #4]
 8002e74:	0092      	lsls	r2, r2, #2
 8002e76:	1dd3      	adds	r3, r2, #7
 8002e78:	f023 0307 	bic.w	r3, r3, #7
 8002e7c:	ebad 0d03 	sub.w	sp, sp, r3
 8002e80:	f10d 0908 	add.w	r9, sp, #8
 8002e84:	2100      	movs	r1, #0
 8002e86:	4648      	mov	r0, r9
 8002e88:	f004 f8e6 	bl	8007058 <memset>
 8002e8c:	6823      	ldr	r3, [r4, #0]
 8002e8e:	9300      	str	r3, [sp, #0]
 8002e90:	6863      	ldr	r3, [r4, #4]
 8002e92:	464a      	mov	r2, r9
 8002e94:	4641      	mov	r1, r8
 8002e96:	4658      	mov	r0, fp
 8002e98:	f7ff fc52 	bl	8002740 <_mulvec>
 8002e9c:	68a0      	ldr	r0, [r4, #8]
 8002e9e:	6863      	ldr	r3, [r4, #4]
 8002ea0:	4602      	mov	r2, r0
 8002ea2:	4649      	mov	r1, r9
 8002ea4:	f7ff fce4 	bl	8002870 <_addvec>
 8002ea8:	6863      	ldr	r3, [r4, #4]
 8002eaa:	fb03 f203 	mul.w	r2, r3, r3
 8002eae:	0092      	lsls	r2, r2, #2
 8002eb0:	3207      	adds	r2, #7
 8002eb2:	f022 0207 	bic.w	r2, r2, #7
 8002eb6:	ebad 0d02 	sub.w	sp, sp, r2
 8002eba:	f10d 0808 	add.w	r8, sp, #8
 8002ebe:	9301      	str	r3, [sp, #4]
 8002ec0:	6822      	ldr	r2, [r4, #0]
 8002ec2:	9200      	str	r2, [sp, #0]
 8002ec4:	4642      	mov	r2, r8
 8002ec6:	4629      	mov	r1, r5
 8002ec8:	4658      	mov	r0, fp
 8002eca:	f7ff fc03 	bl	80026d4 <_mulmat>
 8002ece:	4641      	mov	r1, r8
 8002ed0:	4620      	mov	r0, r4
 8002ed2:	f7ff fed6 	bl	8002c82 <ekf_update_step3>
 8002ed6:	e70f      	b.n	8002cf8 <ekf_update+0x18>

08002ed8 <ekf_mpu6050_create>:
 8002ed8:	b510      	push	{r4, lr}
 8002eda:	b084      	sub	sp, #16
 8002edc:	4b0f      	ldr	r3, [pc, #60]	; (8002f1c <ekf_mpu6050_create+0x44>)
 8002ede:	46ec      	mov	ip, sp
 8002ee0:	cb0f      	ldmia	r3, {r0, r1, r2, r3}
 8002ee2:	e88c 000f 	stmia.w	ip, {r0, r1, r2, r3}
 8002ee6:	4c0e      	ldr	r4, [pc, #56]	; (8002f20 <ekf_mpu6050_create+0x48>)
 8002ee8:	2304      	movs	r3, #4
 8002eea:	6063      	str	r3, [r4, #4]
 8002eec:	2302      	movs	r3, #2
 8002eee:	6023      	str	r3, [r4, #0]
 8002ef0:	4b0c      	ldr	r3, [pc, #48]	; (8002f24 <ekf_mpu6050_create+0x4c>)
 8002ef2:	60a3      	str	r3, [r4, #8]
 8002ef4:	4b0c      	ldr	r3, [pc, #48]	; (8002f28 <ekf_mpu6050_create+0x50>)
 8002ef6:	60e3      	str	r3, [r4, #12]
 8002ef8:	4661      	mov	r1, ip
 8002efa:	4620      	mov	r0, r4
 8002efc:	f7ff fe39 	bl	8002b72 <ekf_initialize>
 8002f00:	68a2      	ldr	r2, [r4, #8]
 8002f02:	4b0a      	ldr	r3, [pc, #40]	; (8002f2c <ekf_mpu6050_create+0x54>)
 8002f04:	68d9      	ldr	r1, [r3, #12]
 8002f06:	6011      	str	r1, [r2, #0]
 8002f08:	68a2      	ldr	r2, [r4, #8]
 8002f0a:	691b      	ldr	r3, [r3, #16]
 8002f0c:	6053      	str	r3, [r2, #4]
 8002f0e:	68a2      	ldr	r2, [r4, #8]
 8002f10:	2300      	movs	r3, #0
 8002f12:	6093      	str	r3, [r2, #8]
 8002f14:	68a2      	ldr	r2, [r4, #8]
 8002f16:	60d3      	str	r3, [r2, #12]
 8002f18:	b004      	add	sp, #16
 8002f1a:	bd10      	pop	{r4, pc}
 8002f1c:	0800a698 	.word	0x0800a698
 8002f20:	2000087c 	.word	0x2000087c
 8002f24:	2000088c 	.word	0x2000088c
 8002f28:	2000083c 	.word	0x2000083c
 8002f2c:	20000784 	.word	0x20000784

08002f30 <ekf_mpu6050_loop>:
 8002f30:	b530      	push	{r4, r5, lr}
 8002f32:	b09b      	sub	sp, #108	; 0x6c
 8002f34:	4b2d      	ldr	r3, [pc, #180]	; (8002fec <ekf_mpu6050_loop+0xbc>)
 8002f36:	ed93 7a00 	vldr	s14, [r3]
 8002f3a:	eef1 7a47 	vneg.f32	s15, s14
 8002f3e:	4b2c      	ldr	r3, [pc, #176]	; (8002ff0 <ekf_mpu6050_loop+0xc0>)
 8002f40:	edc3 7a02 	vstr	s15, [r3, #8]
 8002f44:	edc3 7a07 	vstr	s15, [r3, #28]
 8002f48:	2300      	movs	r3, #0
 8002f4a:	e00c      	b.n	8002f66 <ekf_mpu6050_loop+0x36>
 8002f4c:	4a29      	ldr	r2, [pc, #164]	; (8002ff4 <ekf_mpu6050_loop+0xc4>)
 8002f4e:	eb02 0283 	add.w	r2, r2, r3, lsl #2
 8002f52:	edd2 7a00 	vldr	s15, [r2]
 8002f56:	ee67 7a27 	vmul.f32	s15, s14, s15
 8002f5a:	aa1a      	add	r2, sp, #104	; 0x68
 8002f5c:	eb02 0283 	add.w	r2, r2, r3, lsl #2
 8002f60:	ed42 7a10 	vstr	s15, [r2, #-64]	; 0xffffffc0
 8002f64:	3301      	adds	r3, #1
 8002f66:	2b0f      	cmp	r3, #15
 8002f68:	ddf0      	ble.n	8002f4c <ekf_mpu6050_loop+0x1c>
 8002f6a:	4d23      	ldr	r5, [pc, #140]	; (8002ff8 <ekf_mpu6050_loop+0xc8>)
 8002f6c:	68ab      	ldr	r3, [r5, #8]
 8002f6e:	edd3 6a00 	vldr	s13, [r3]
 8002f72:	4c22      	ldr	r4, [pc, #136]	; (8002ffc <ekf_mpu6050_loop+0xcc>)
 8002f74:	edd4 7a06 	vldr	s15, [r4, #24]
 8002f78:	edd3 5a02 	vldr	s11, [r3, #8]
 8002f7c:	ee77 7ae5 	vsub.f32	s15, s15, s11
 8002f80:	ee67 7a27 	vmul.f32	s15, s14, s15
 8002f84:	ee76 7aa7 	vadd.f32	s15, s13, s15
 8002f88:	edcd 7a06 	vstr	s15, [sp, #24]
 8002f8c:	edd3 7a01 	vldr	s15, [r3, #4]
 8002f90:	edd4 6a07 	vldr	s13, [r4, #28]
 8002f94:	ed93 6a03 	vldr	s12, [r3, #12]
 8002f98:	ee76 6ac6 	vsub.f32	s13, s13, s12
 8002f9c:	ee27 7a26 	vmul.f32	s14, s14, s13
 8002fa0:	ee37 7a87 	vadd.f32	s14, s15, s14
 8002fa4:	ed8d 7a07 	vstr	s14, [sp, #28]
 8002fa8:	edcd 5a08 	vstr	s11, [sp, #32]
 8002fac:	ed8d 6a09 	vstr	s12, [sp, #36]	; 0x24
 8002fb0:	ab0a      	add	r3, sp, #40	; 0x28
 8002fb2:	4a0f      	ldr	r2, [pc, #60]	; (8002ff0 <ekf_mpu6050_loop+0xc0>)
 8002fb4:	a906      	add	r1, sp, #24
 8002fb6:	4628      	mov	r0, r5
 8002fb8:	f7ff fe02 	bl	8002bc0 <ekf_predict>
 8002fbc:	68e3      	ldr	r3, [r4, #12]
 8002fbe:	9304      	str	r3, [sp, #16]
 8002fc0:	6923      	ldr	r3, [r4, #16]
 8002fc2:	9305      	str	r3, [sp, #20]
 8002fc4:	68ab      	ldr	r3, [r5, #8]
 8002fc6:	681a      	ldr	r2, [r3, #0]
 8002fc8:	9202      	str	r2, [sp, #8]
 8002fca:	685b      	ldr	r3, [r3, #4]
 8002fcc:	9303      	str	r3, [sp, #12]
 8002fce:	4b0c      	ldr	r3, [pc, #48]	; (8003000 <ekf_mpu6050_loop+0xd0>)
 8002fd0:	9300      	str	r3, [sp, #0]
 8002fd2:	4b0c      	ldr	r3, [pc, #48]	; (8003004 <ekf_mpu6050_loop+0xd4>)
 8002fd4:	aa02      	add	r2, sp, #8
 8002fd6:	a904      	add	r1, sp, #16
 8002fd8:	4628      	mov	r0, r5
 8002fda:	f7ff fe81 	bl	8002ce0 <ekf_update>
 8002fde:	68ab      	ldr	r3, [r5, #8]
 8002fe0:	681a      	ldr	r2, [r3, #0]
 8002fe2:	6022      	str	r2, [r4, #0]
 8002fe4:	685b      	ldr	r3, [r3, #4]
 8002fe6:	6063      	str	r3, [r4, #4]
 8002fe8:	b01b      	add	sp, #108	; 0x6c
 8002fea:	bd30      	pop	{r4, r5, pc}
 8002fec:	20000000 	.word	0x20000000
 8002ff0:	20000004 	.word	0x20000004
 8002ff4:	0800a938 	.word	0x0800a938
 8002ff8:	2000087c 	.word	0x2000087c
 8002ffc:	20000784 	.word	0x20000784
 8003000:	0800a978 	.word	0x0800a978
 8003004:	0800a918 	.word	0x0800a918

08003008 <NMI_Handler>:
 8003008:	e7fe      	b.n	8003008 <NMI_Handler>

0800300a <HardFault_Handler>:
 800300a:	e7fe      	b.n	800300a <HardFault_Handler>

0800300c <MemManage_Handler>:
 800300c:	e7fe      	b.n	800300c <MemManage_Handler>

0800300e <BusFault_Handler>:
 800300e:	e7fe      	b.n	800300e <BusFault_Handler>

08003010 <UsageFault_Handler>:
 8003010:	e7fe      	b.n	8003010 <UsageFault_Handler>

08003012 <SVC_Handler>:
 8003012:	4770      	bx	lr

08003014 <DebugMon_Handler>:
 8003014:	4770      	bx	lr

08003016 <PendSV_Handler>:
 8003016:	4770      	bx	lr

08003018 <SysTick_Handler>:
 8003018:	b508      	push	{r3, lr}
 800301a:	f003 fec7 	bl	8006dac <HAL_IncTick>
 800301e:	bd08      	pop	{r3, pc}

08003020 <I2C1_EV_IRQHandler>:
 8003020:	b508      	push	{r3, lr}
 8003022:	4802      	ldr	r0, [pc, #8]	; (800302c <I2C1_EV_IRQHandler+0xc>)
 8003024:	f002 fb38 	bl	8005698 <HAL_I2C_EV_IRQHandler>
 8003028:	bd08      	pop	{r3, pc}
 800302a:	bf00      	nop
 800302c:	20000460 	.word	0x20000460

08003030 <DMA1_Stream5_IRQHandler>:
 8003030:	b508      	push	{r3, lr}
 8003032:	4802      	ldr	r0, [pc, #8]	; (800303c <DMA1_Stream5_IRQHandler+0xc>)
 8003034:	f002 fd2e 	bl	8005a94 <HAL_DMA_IRQHandler>
 8003038:	bd08      	pop	{r3, pc}
 800303a:	bf00      	nop
 800303c:	200002d8 	.word	0x200002d8

08003040 <DMA1_Stream6_IRQHandler>:
 8003040:	b508      	push	{r3, lr}
 8003042:	4802      	ldr	r0, [pc, #8]	; (800304c <DMA1_Stream6_IRQHandler+0xc>)
 8003044:	f002 fd26 	bl	8005a94 <HAL_DMA_IRQHandler>
 8003048:	bd08      	pop	{r3, pc}
 800304a:	bf00      	nop
 800304c:	20000338 	.word	0x20000338

08003050 <DMA1_Stream0_IRQHandler>:
 8003050:	b508      	push	{r3, lr}
 8003052:	4802      	ldr	r0, [pc, #8]	; (800305c <DMA1_Stream0_IRQHandler+0xc>)
 8003054:	f002 fd1e 	bl	8005a94 <HAL_DMA_IRQHandler>
 8003058:	bd08      	pop	{r3, pc}
 800305a:	bf00      	nop
 800305c:	20000398 	.word	0x20000398

08003060 <DMA1_Stream1_IRQHandler>:
 8003060:	b508      	push	{r3, lr}
 8003062:	4802      	ldr	r0, [pc, #8]	; (800306c <DMA1_Stream1_IRQHandler+0xc>)
 8003064:	f002 fd16 	bl	8005a94 <HAL_DMA_IRQHandler>
 8003068:	bd08      	pop	{r3, pc}
 800306a:	bf00      	nop
 800306c:	200003f8 	.word	0x200003f8

08003070 <TIM3_IRQHandler>:
 8003070:	b508      	push	{r3, lr}
 8003072:	4802      	ldr	r0, [pc, #8]	; (800307c <TIM3_IRQHandler+0xc>)
 8003074:	f003 f8ff 	bl	8006276 <HAL_TIM_IRQHandler>
 8003078:	bd08      	pop	{r3, pc}
 800307a:	bf00      	nop
 800307c:	200004fc 	.word	0x200004fc

08003080 <EXTI3_IRQHandler>:
 8003080:	b508      	push	{r3, lr}
 8003082:	4802      	ldr	r0, [pc, #8]	; (800308c <EXTI3_IRQHandler+0xc>)
 8003084:	f003 ff70 	bl	8006f68 <HAL_EXTI_IRQHandler>
 8003088:	bd08      	pop	{r3, pc}
 800308a:	bf00      	nop
 800308c:	20000458 	.word	0x20000458

08003090 <TIM4_IRQHandler>:
 8003090:	b508      	push	{r3, lr}
 8003092:	4802      	ldr	r0, [pc, #8]	; (800309c <TIM4_IRQHandler+0xc>)
 8003094:	f003 f8ef 	bl	8006276 <HAL_TIM_IRQHandler>
 8003098:	bd08      	pop	{r3, pc}
 800309a:	bf00      	nop
 800309c:	20000544 	.word	0x20000544

080030a0 <HAL_MspInit>:
 80030a0:	b500      	push	{lr}
 80030a2:	b083      	sub	sp, #12
 80030a4:	2100      	movs	r1, #0
 80030a6:	9100      	str	r1, [sp, #0]
 80030a8:	4b0c      	ldr	r3, [pc, #48]	; (80030dc <HAL_MspInit+0x3c>)
 80030aa:	6c5a      	ldr	r2, [r3, #68]	; 0x44
 80030ac:	f442 4280 	orr.w	r2, r2, #16384	; 0x4000
 80030b0:	645a      	str	r2, [r3, #68]	; 0x44
 80030b2:	6c5a      	ldr	r2, [r3, #68]	; 0x44
 80030b4:	f402 4280 	and.w	r2, r2, #16384	; 0x4000
 80030b8:	9200      	str	r2, [sp, #0]
 80030ba:	9a00      	ldr	r2, [sp, #0]
 80030bc:	9101      	str	r1, [sp, #4]
 80030be:	6c1a      	ldr	r2, [r3, #64]	; 0x40
 80030c0:	f042 5280 	orr.w	r2, r2, #268435456	; 0x10000000
 80030c4:	641a      	str	r2, [r3, #64]	; 0x40
 80030c6:	6c1b      	ldr	r3, [r3, #64]	; 0x40
 80030c8:	f003 5380 	and.w	r3, r3, #268435456	; 0x10000000
 80030cc:	9301      	str	r3, [sp, #4]
 80030ce:	9b01      	ldr	r3, [sp, #4]
 80030d0:	2005      	movs	r0, #5
 80030d2:	f003 fdad 	bl	8006c30 <HAL_NVIC_SetPriorityGrouping>
 80030d6:	b003      	add	sp, #12
 80030d8:	f85d fb04 	ldr.w	pc, [sp], #4
 80030dc:	40023800 	.word	0x40023800

080030e0 <HAL_I2C_MspInit>:
 80030e0:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 80030e4:	b08a      	sub	sp, #40	; 0x28
 80030e6:	2300      	movs	r3, #0
 80030e8:	9305      	str	r3, [sp, #20]
 80030ea:	9306      	str	r3, [sp, #24]
 80030ec:	9307      	str	r3, [sp, #28]
 80030ee:	9308      	str	r3, [sp, #32]
 80030f0:	9309      	str	r3, [sp, #36]	; 0x24
 80030f2:	6802      	ldr	r2, [r0, #0]
 80030f4:	4b1f      	ldr	r3, [pc, #124]	; (8003174 <HAL_I2C_MspInit+0x94>)
 80030f6:	429a      	cmp	r2, r3
 80030f8:	d002      	beq.n	8003100 <HAL_I2C_MspInit+0x20>
 80030fa:	b00a      	add	sp, #40	; 0x28
 80030fc:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
 8003100:	f44f 5800 	mov.w	r8, #8192	; 0x2000
 8003104:	f8cd 8000 	str.w	r8, [sp]
 8003108:	2400      	movs	r4, #0
 800310a:	9402      	str	r4, [sp, #8]
 800310c:	2501      	movs	r5, #1
 800310e:	9501      	str	r5, [sp, #4]
 8003110:	2702      	movs	r7, #2
 8003112:	9703      	str	r7, [sp, #12]
 8003114:	9404      	str	r4, [sp, #16]
 8003116:	4e18      	ldr	r6, [pc, #96]	; (8003178 <HAL_I2C_MspInit+0x98>)
 8003118:	4669      	mov	r1, sp
 800311a:	4630      	mov	r0, r6
 800311c:	f000 fcb2 	bl	8003a84 <HAL_GPIO_Init>
 8003120:	462a      	mov	r2, r5
 8003122:	4641      	mov	r1, r8
 8003124:	4630      	mov	r0, r6
 8003126:	f000 fe15 	bl	8003d54 <HAL_GPIO_WritePin>
 800312a:	23c0      	movs	r3, #192	; 0xc0
 800312c:	9305      	str	r3, [sp, #20]
 800312e:	2312      	movs	r3, #18
 8003130:	9306      	str	r3, [sp, #24]
 8003132:	9507      	str	r5, [sp, #28]
 8003134:	2503      	movs	r5, #3
 8003136:	9508      	str	r5, [sp, #32]
 8003138:	2304      	movs	r3, #4
 800313a:	9309      	str	r3, [sp, #36]	; 0x24
 800313c:	f5a6 6680 	sub.w	r6, r6, #1024	; 0x400
 8003140:	a905      	add	r1, sp, #20
 8003142:	4630      	mov	r0, r6
 8003144:	f000 fc9e 	bl	8003a84 <HAL_GPIO_Init>
 8003148:	2308      	movs	r3, #8
 800314a:	9305      	str	r3, [sp, #20]
 800314c:	9707      	str	r7, [sp, #28]
 800314e:	f44f 1388 	mov.w	r3, #1114112	; 0x110000
 8003152:	9306      	str	r3, [sp, #24]
 8003154:	a905      	add	r1, sp, #20
 8003156:	4630      	mov	r0, r6
 8003158:	f000 fc94 	bl	8003a84 <HAL_GPIO_Init>
 800315c:	462a      	mov	r2, r5
 800315e:	4621      	mov	r1, r4
 8003160:	2009      	movs	r0, #9
 8003162:	f003 fd77 	bl	8006c54 <HAL_NVIC_SetPriority>
 8003166:	462a      	mov	r2, r5
 8003168:	4621      	mov	r1, r4
 800316a:	201f      	movs	r0, #31
 800316c:	f003 fd72 	bl	8006c54 <HAL_NVIC_SetPriority>
 8003170:	e7c3      	b.n	80030fa <HAL_I2C_MspInit+0x1a>
 8003172:	bf00      	nop
 8003174:	40005400 	.word	0x40005400
 8003178:	40020800 	.word	0x40020800

0800317c <HAL_I2C_MspDeInit>:
 800317c:	b508      	push	{r3, lr}
 800317e:	6802      	ldr	r2, [r0, #0]
 8003180:	4b0b      	ldr	r3, [pc, #44]	; (80031b0 <HAL_I2C_MspDeInit+0x34>)
 8003182:	429a      	cmp	r2, r3
 8003184:	d000      	beq.n	8003188 <HAL_I2C_MspDeInit+0xc>
 8003186:	bd08      	pop	{r3, pc}
 8003188:	21c8      	movs	r1, #200	; 0xc8
 800318a:	480a      	ldr	r0, [pc, #40]	; (80031b4 <HAL_I2C_MspDeInit+0x38>)
 800318c:	f000 fd5a 	bl	8003c44 <HAL_GPIO_DeInit>
 8003190:	201f      	movs	r0, #31
 8003192:	f003 fda5 	bl	8006ce0 <HAL_NVIC_DisableIRQ>
 8003196:	2009      	movs	r0, #9
 8003198:	f003 fda2 	bl	8006ce0 <HAL_NVIC_DisableIRQ>
 800319c:	4806      	ldr	r0, [pc, #24]	; (80031b8 <HAL_I2C_MspDeInit+0x3c>)
 800319e:	f003 fe97 	bl	8006ed0 <HAL_EXTI_ClearConfigLine>
 80031a2:	4a06      	ldr	r2, [pc, #24]	; (80031bc <HAL_I2C_MspDeInit+0x40>)
 80031a4:	6c13      	ldr	r3, [r2, #64]	; 0x40
 80031a6:	f423 1300 	bic.w	r3, r3, #2097152	; 0x200000
 80031aa:	6413      	str	r3, [r2, #64]	; 0x40
 80031ac:	e7eb      	b.n	8003186 <HAL_I2C_MspDeInit+0xa>
 80031ae:	bf00      	nop
 80031b0:	40005400 	.word	0x40005400
 80031b4:	40020400 	.word	0x40020400
 80031b8:	20000458 	.word	0x20000458
 80031bc:	40023800 	.word	0x40023800

080031c0 <HAL_TIM_PWM_MspInit>:
 80031c0:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
 80031c4:	b087      	sub	sp, #28
 80031c6:	4604      	mov	r4, r0
 80031c8:	2300      	movs	r3, #0
 80031ca:	9301      	str	r3, [sp, #4]
 80031cc:	9302      	str	r3, [sp, #8]
 80031ce:	9303      	str	r3, [sp, #12]
 80031d0:	9304      	str	r3, [sp, #16]
 80031d2:	9305      	str	r3, [sp, #20]
 80031d4:	6803      	ldr	r3, [r0, #0]
 80031d6:	f1b3 4f80 	cmp.w	r3, #1073741824	; 0x40000000
 80031da:	d006      	beq.n	80031ea <HAL_TIM_PWM_MspInit+0x2a>
 80031dc:	6822      	ldr	r2, [r4, #0]
 80031de:	4b61      	ldr	r3, [pc, #388]	; (8003364 <HAL_TIM_PWM_MspInit+0x1a4>)
 80031e0:	429a      	cmp	r2, r3
 80031e2:	d060      	beq.n	80032a6 <HAL_TIM_PWM_MspInit+0xe6>
 80031e4:	b007      	add	sp, #28
 80031e6:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
 80031ea:	f04f 0801 	mov.w	r8, #1
 80031ee:	f8cd 8014 	str.w	r8, [sp, #20]
 80031f2:	2302      	movs	r3, #2
 80031f4:	9302      	str	r3, [sp, #8]
 80031f6:	2703      	movs	r7, #3
 80031f8:	9701      	str	r7, [sp, #4]
 80031fa:	9704      	str	r7, [sp, #16]
 80031fc:	9303      	str	r3, [sp, #12]
 80031fe:	a901      	add	r1, sp, #4
 8003200:	4859      	ldr	r0, [pc, #356]	; (8003368 <HAL_TIM_PWM_MspInit+0x1a8>)
 8003202:	f000 fc3f 	bl	8003a84 <HAL_GPIO_Init>
 8003206:	4d59      	ldr	r5, [pc, #356]	; (800336c <HAL_TIM_PWM_MspInit+0x1ac>)
 8003208:	4b59      	ldr	r3, [pc, #356]	; (8003370 <HAL_TIM_PWM_MspInit+0x1b0>)
 800320a:	602b      	str	r3, [r5, #0]
 800320c:	f04f 6bc0 	mov.w	fp, #100663296	; 0x6000000
 8003210:	f8c5 b004 	str.w	fp, [r5, #4]
 8003214:	f04f 0a40 	mov.w	sl, #64	; 0x40
 8003218:	f8c5 a008 	str.w	sl, [r5, #8]
 800321c:	f04f 0904 	mov.w	r9, #4
 8003220:	f8c5 9024 	str.w	r9, [r5, #36]	; 0x24
 8003224:	62af      	str	r7, [r5, #40]	; 0x28
 8003226:	2600      	movs	r6, #0
 8003228:	62ee      	str	r6, [r5, #44]	; 0x2c
 800322a:	f44f 4380 	mov.w	r3, #16384	; 0x4000
 800322e:	61ab      	str	r3, [r5, #24]
 8003230:	f44f 6380 	mov.w	r3, #1024	; 0x400
 8003234:	612b      	str	r3, [r5, #16]
 8003236:	61ee      	str	r6, [r5, #28]
 8003238:	632e      	str	r6, [r5, #48]	; 0x30
 800323a:	f44f 5380 	mov.w	r3, #4096	; 0x1000
 800323e:	616b      	str	r3, [r5, #20]
 8003240:	60ee      	str	r6, [r5, #12]
 8003242:	f44f 3300 	mov.w	r3, #131072	; 0x20000
 8003246:	622b      	str	r3, [r5, #32]
 8003248:	4628      	mov	r0, r5
 800324a:	f002 fb75 	bl	8005938 <HAL_DMA_Init>
 800324e:	4642      	mov	r2, r8
 8003250:	4631      	mov	r1, r6
 8003252:	2010      	movs	r0, #16
 8003254:	f003 fcfe 	bl	8006c54 <HAL_NVIC_SetPriority>
 8003258:	6265      	str	r5, [r4, #36]	; 0x24
 800325a:	63ac      	str	r4, [r5, #56]	; 0x38
 800325c:	4d45      	ldr	r5, [pc, #276]	; (8003374 <HAL_TIM_PWM_MspInit+0x1b4>)
 800325e:	4b46      	ldr	r3, [pc, #280]	; (8003378 <HAL_TIM_PWM_MspInit+0x1b8>)
 8003260:	602b      	str	r3, [r5, #0]
 8003262:	f8c5 b004 	str.w	fp, [r5, #4]
 8003266:	f8c5 a008 	str.w	sl, [r5, #8]
 800326a:	f8c5 9024 	str.w	r9, [r5, #36]	; 0x24
 800326e:	62af      	str	r7, [r5, #40]	; 0x28
 8003270:	62ee      	str	r6, [r5, #44]	; 0x2c
 8003272:	f44f 4380 	mov.w	r3, #16384	; 0x4000
 8003276:	61ab      	str	r3, [r5, #24]
 8003278:	f44f 6380 	mov.w	r3, #1024	; 0x400
 800327c:	612b      	str	r3, [r5, #16]
 800327e:	61ee      	str	r6, [r5, #28]
 8003280:	632e      	str	r6, [r5, #48]	; 0x30
 8003282:	f44f 5380 	mov.w	r3, #4096	; 0x1000
 8003286:	616b      	str	r3, [r5, #20]
 8003288:	60ee      	str	r6, [r5, #12]
 800328a:	f44f 3300 	mov.w	r3, #131072	; 0x20000
 800328e:	622b      	str	r3, [r5, #32]
 8003290:	4628      	mov	r0, r5
 8003292:	f002 fb51 	bl	8005938 <HAL_DMA_Init>
 8003296:	4642      	mov	r2, r8
 8003298:	4631      	mov	r1, r6
 800329a:	2011      	movs	r0, #17
 800329c:	f003 fcda 	bl	8006c54 <HAL_NVIC_SetPriority>
 80032a0:	62a5      	str	r5, [r4, #40]	; 0x28
 80032a2:	63ac      	str	r4, [r5, #56]	; 0x38
 80032a4:	e79a      	b.n	80031dc <HAL_TIM_PWM_MspInit+0x1c>
 80032a6:	2302      	movs	r3, #2
 80032a8:	9305      	str	r3, [sp, #20]
 80032aa:	9302      	str	r3, [sp, #8]
 80032ac:	f04f 080c 	mov.w	r8, #12
 80032b0:	f8cd 8004 	str.w	r8, [sp, #4]
 80032b4:	2703      	movs	r7, #3
 80032b6:	9704      	str	r7, [sp, #16]
 80032b8:	9303      	str	r3, [sp, #12]
 80032ba:	a901      	add	r1, sp, #4
 80032bc:	482a      	ldr	r0, [pc, #168]	; (8003368 <HAL_TIM_PWM_MspInit+0x1a8>)
 80032be:	f000 fbe1 	bl	8003a84 <HAL_GPIO_Init>
 80032c2:	4d2e      	ldr	r5, [pc, #184]	; (800337c <HAL_TIM_PWM_MspInit+0x1bc>)
 80032c4:	4b2e      	ldr	r3, [pc, #184]	; (8003380 <HAL_TIM_PWM_MspInit+0x1c0>)
 80032c6:	602b      	str	r3, [r5, #0]
 80032c8:	f04f 6b40 	mov.w	fp, #201326592	; 0xc000000
 80032cc:	f8c5 b004 	str.w	fp, [r5, #4]
 80032d0:	f04f 0a40 	mov.w	sl, #64	; 0x40
 80032d4:	f8c5 a008 	str.w	sl, [r5, #8]
 80032d8:	f04f 0904 	mov.w	r9, #4
 80032dc:	f8c5 9024 	str.w	r9, [r5, #36]	; 0x24
 80032e0:	62af      	str	r7, [r5, #40]	; 0x28
 80032e2:	2600      	movs	r6, #0
 80032e4:	62ee      	str	r6, [r5, #44]	; 0x2c
 80032e6:	f44f 4380 	mov.w	r3, #16384	; 0x4000
 80032ea:	61ab      	str	r3, [r5, #24]
 80032ec:	f44f 6380 	mov.w	r3, #1024	; 0x400
 80032f0:	612b      	str	r3, [r5, #16]
 80032f2:	61ee      	str	r6, [r5, #28]
 80032f4:	632e      	str	r6, [r5, #48]	; 0x30
 80032f6:	f44f 5380 	mov.w	r3, #4096	; 0x1000
 80032fa:	616b      	str	r3, [r5, #20]
 80032fc:	60ee      	str	r6, [r5, #12]
 80032fe:	f44f 3300 	mov.w	r3, #131072	; 0x20000
 8003302:	622b      	str	r3, [r5, #32]
 8003304:	4628      	mov	r0, r5
 8003306:	f002 fb17 	bl	8005938 <HAL_DMA_Init>
 800330a:	2201      	movs	r2, #1
 800330c:	4631      	mov	r1, r6
 800330e:	200b      	movs	r0, #11
 8003310:	f003 fca0 	bl	8006c54 <HAL_NVIC_SetPriority>
 8003314:	62e5      	str	r5, [r4, #44]	; 0x2c
 8003316:	63ac      	str	r4, [r5, #56]	; 0x38
 8003318:	4d1a      	ldr	r5, [pc, #104]	; (8003384 <HAL_TIM_PWM_MspInit+0x1c4>)
 800331a:	4b1b      	ldr	r3, [pc, #108]	; (8003388 <HAL_TIM_PWM_MspInit+0x1c8>)
 800331c:	602b      	str	r3, [r5, #0]
 800331e:	f8c5 b004 	str.w	fp, [r5, #4]
 8003322:	f8c5 a008 	str.w	sl, [r5, #8]
 8003326:	f8c5 9024 	str.w	r9, [r5, #36]	; 0x24
 800332a:	62af      	str	r7, [r5, #40]	; 0x28
 800332c:	62ee      	str	r6, [r5, #44]	; 0x2c
 800332e:	f44f 4380 	mov.w	r3, #16384	; 0x4000
 8003332:	61ab      	str	r3, [r5, #24]
 8003334:	f44f 6380 	mov.w	r3, #1024	; 0x400
 8003338:	612b      	str	r3, [r5, #16]
 800333a:	61ee      	str	r6, [r5, #28]
 800333c:	632e      	str	r6, [r5, #48]	; 0x30
 800333e:	f44f 5380 	mov.w	r3, #4096	; 0x1000
 8003342:	616b      	str	r3, [r5, #20]
 8003344:	60ee      	str	r6, [r5, #12]
 8003346:	f44f 3300 	mov.w	r3, #131072	; 0x20000
 800334a:	622b      	str	r3, [r5, #32]
 800334c:	4628      	mov	r0, r5
 800334e:	f002 faf3 	bl	8005938 <HAL_DMA_Init>
 8003352:	2201      	movs	r2, #1
 8003354:	4631      	mov	r1, r6
 8003356:	4640      	mov	r0, r8
 8003358:	f003 fc7c 	bl	8006c54 <HAL_NVIC_SetPriority>
 800335c:	6325      	str	r5, [r4, #48]	; 0x30
 800335e:	63ac      	str	r4, [r5, #56]	; 0x38
 8003360:	e740      	b.n	80031e4 <HAL_TIM_PWM_MspInit+0x24>
 8003362:	bf00      	nop
 8003364:	40000c00 	.word	0x40000c00
 8003368:	40020000 	.word	0x40020000
 800336c:	200002d8 	.word	0x200002d8
 8003370:	40026088 	.word	0x40026088
 8003374:	20000338 	.word	0x20000338
 8003378:	400260a0 	.word	0x400260a0
 800337c:	20000398 	.word	0x20000398
 8003380:	40026010 	.word	0x40026010
 8003384:	200003f8 	.word	0x200003f8
 8003388:	40026028 	.word	0x40026028

0800338c <HAL_TIM_Base_MspInit>:
 800338c:	b508      	push	{r3, lr}
 800338e:	6802      	ldr	r2, [r0, #0]
 8003390:	4b04      	ldr	r3, [pc, #16]	; (80033a4 <HAL_TIM_Base_MspInit+0x18>)
 8003392:	429a      	cmp	r2, r3
 8003394:	d000      	beq.n	8003398 <HAL_TIM_Base_MspInit+0xc>
 8003396:	bd08      	pop	{r3, pc}
 8003398:	2201      	movs	r2, #1
 800339a:	2100      	movs	r1, #0
 800339c:	201e      	movs	r0, #30
 800339e:	f003 fc59 	bl	8006c54 <HAL_NVIC_SetPriority>
 80033a2:	e7f8      	b.n	8003396 <HAL_TIM_Base_MspInit+0xa>
 80033a4:	40000800 	.word	0x40000800

080033a8 <HAL_TIM_IC_MspInit>:
 80033a8:	b500      	push	{lr}
 80033aa:	b087      	sub	sp, #28
 80033ac:	2300      	movs	r3, #0
 80033ae:	9301      	str	r3, [sp, #4]
 80033b0:	9302      	str	r3, [sp, #8]
 80033b2:	9303      	str	r3, [sp, #12]
 80033b4:	9304      	str	r3, [sp, #16]
 80033b6:	9305      	str	r3, [sp, #20]
 80033b8:	6802      	ldr	r2, [r0, #0]
 80033ba:	4b0c      	ldr	r3, [pc, #48]	; (80033ec <HAL_TIM_IC_MspInit+0x44>)
 80033bc:	429a      	cmp	r2, r3
 80033be:	d002      	beq.n	80033c6 <HAL_TIM_IC_MspInit+0x1e>
 80033c0:	b007      	add	sp, #28
 80033c2:	f85d fb04 	ldr.w	pc, [sp], #4
 80033c6:	2302      	movs	r3, #2
 80033c8:	9305      	str	r3, [sp, #20]
 80033ca:	9302      	str	r3, [sp, #8]
 80033cc:	2340      	movs	r3, #64	; 0x40
 80033ce:	9301      	str	r3, [sp, #4]
 80033d0:	2301      	movs	r3, #1
 80033d2:	9303      	str	r3, [sp, #12]
 80033d4:	2303      	movs	r3, #3
 80033d6:	9304      	str	r3, [sp, #16]
 80033d8:	a901      	add	r1, sp, #4
 80033da:	4805      	ldr	r0, [pc, #20]	; (80033f0 <HAL_TIM_IC_MspInit+0x48>)
 80033dc:	f000 fb52 	bl	8003a84 <HAL_GPIO_Init>
 80033e0:	2200      	movs	r2, #0
 80033e2:	4611      	mov	r1, r2
 80033e4:	201d      	movs	r0, #29
 80033e6:	f003 fc35 	bl	8006c54 <HAL_NVIC_SetPriority>
 80033ea:	e7e9      	b.n	80033c0 <HAL_TIM_IC_MspInit+0x18>
 80033ec:	40000400 	.word	0x40000400
 80033f0:	40020000 	.word	0x40020000

080033f4 <HAL_UART_MspInit>:
 80033f4:	b500      	push	{lr}
 80033f6:	b087      	sub	sp, #28
 80033f8:	2300      	movs	r3, #0
 80033fa:	9301      	str	r3, [sp, #4]
 80033fc:	9302      	str	r3, [sp, #8]
 80033fe:	9303      	str	r3, [sp, #12]
 8003400:	9304      	str	r3, [sp, #16]
 8003402:	9305      	str	r3, [sp, #20]
 8003404:	6802      	ldr	r2, [r0, #0]
 8003406:	f103 4380 	add.w	r3, r3, #1073741824	; 0x40000000
 800340a:	f503 3388 	add.w	r3, r3, #69632	; 0x11000
 800340e:	429a      	cmp	r2, r3
 8003410:	d002      	beq.n	8003418 <HAL_UART_MspInit+0x24>
 8003412:	b007      	add	sp, #28
 8003414:	f85d fb04 	ldr.w	pc, [sp], #4
 8003418:	2307      	movs	r3, #7
 800341a:	9305      	str	r3, [sp, #20]
 800341c:	2302      	movs	r3, #2
 800341e:	9302      	str	r3, [sp, #8]
 8003420:	f44f 63c0 	mov.w	r3, #1536	; 0x600
 8003424:	9301      	str	r3, [sp, #4]
 8003426:	2303      	movs	r3, #3
 8003428:	9304      	str	r3, [sp, #16]
 800342a:	2301      	movs	r3, #1
 800342c:	9303      	str	r3, [sp, #12]
 800342e:	a901      	add	r1, sp, #4
 8003430:	4801      	ldr	r0, [pc, #4]	; (8003438 <HAL_UART_MspInit+0x44>)
 8003432:	f000 fb27 	bl	8003a84 <HAL_GPIO_Init>
 8003436:	e7ec      	b.n	8003412 <HAL_UART_MspInit+0x1e>
 8003438:	40020000 	.word	0x40020000

0800343c <HAL_RCC_OscConfig>:
 800343c:	2800      	cmp	r0, #0
 800343e:	f000 81e0 	beq.w	8003802 <HAL_RCC_OscConfig+0x3c6>
 8003442:	b570      	push	{r4, r5, r6, lr}
 8003444:	b082      	sub	sp, #8
 8003446:	4604      	mov	r4, r0
 8003448:	6803      	ldr	r3, [r0, #0]
 800344a:	f013 0f01 	tst.w	r3, #1
 800344e:	d03b      	beq.n	80034c8 <HAL_RCC_OscConfig+0x8c>
 8003450:	4b9f      	ldr	r3, [pc, #636]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 8003452:	689b      	ldr	r3, [r3, #8]
 8003454:	f003 030c 	and.w	r3, r3, #12
 8003458:	2b04      	cmp	r3, #4
 800345a:	d02c      	beq.n	80034b6 <HAL_RCC_OscConfig+0x7a>
 800345c:	4b9c      	ldr	r3, [pc, #624]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 800345e:	689b      	ldr	r3, [r3, #8]
 8003460:	f003 030c 	and.w	r3, r3, #12
 8003464:	2b08      	cmp	r3, #8
 8003466:	d021      	beq.n	80034ac <HAL_RCC_OscConfig+0x70>
 8003468:	6863      	ldr	r3, [r4, #4]
 800346a:	f5b3 3f80 	cmp.w	r3, #65536	; 0x10000
 800346e:	d04f      	beq.n	8003510 <HAL_RCC_OscConfig+0xd4>
 8003470:	f5b3 2fa0 	cmp.w	r3, #327680	; 0x50000
 8003474:	d052      	beq.n	800351c <HAL_RCC_OscConfig+0xe0>
 8003476:	4b96      	ldr	r3, [pc, #600]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 8003478:	681a      	ldr	r2, [r3, #0]
 800347a:	f422 3280 	bic.w	r2, r2, #65536	; 0x10000
 800347e:	601a      	str	r2, [r3, #0]
 8003480:	681a      	ldr	r2, [r3, #0]
 8003482:	f422 2280 	bic.w	r2, r2, #262144	; 0x40000
 8003486:	601a      	str	r2, [r3, #0]
 8003488:	6863      	ldr	r3, [r4, #4]
 800348a:	2b00      	cmp	r3, #0
 800348c:	d050      	beq.n	8003530 <HAL_RCC_OscConfig+0xf4>
 800348e:	f003 fc99 	bl	8006dc4 <HAL_GetTick>
 8003492:	4605      	mov	r5, r0
 8003494:	4b8e      	ldr	r3, [pc, #568]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 8003496:	681b      	ldr	r3, [r3, #0]
 8003498:	f413 3f00 	tst.w	r3, #131072	; 0x20000
 800349c:	d114      	bne.n	80034c8 <HAL_RCC_OscConfig+0x8c>
 800349e:	f003 fc91 	bl	8006dc4 <HAL_GetTick>
 80034a2:	1b40      	subs	r0, r0, r5
 80034a4:	2864      	cmp	r0, #100	; 0x64
 80034a6:	d9f5      	bls.n	8003494 <HAL_RCC_OscConfig+0x58>
 80034a8:	2003      	movs	r0, #3
 80034aa:	e1b1      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 80034ac:	4b88      	ldr	r3, [pc, #544]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 80034ae:	685b      	ldr	r3, [r3, #4]
 80034b0:	f413 0f80 	tst.w	r3, #4194304	; 0x400000
 80034b4:	d0d8      	beq.n	8003468 <HAL_RCC_OscConfig+0x2c>
 80034b6:	4b86      	ldr	r3, [pc, #536]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 80034b8:	681b      	ldr	r3, [r3, #0]
 80034ba:	f413 3f00 	tst.w	r3, #131072	; 0x20000
 80034be:	d003      	beq.n	80034c8 <HAL_RCC_OscConfig+0x8c>
 80034c0:	6863      	ldr	r3, [r4, #4]
 80034c2:	2b00      	cmp	r3, #0
 80034c4:	f000 819f 	beq.w	8003806 <HAL_RCC_OscConfig+0x3ca>
 80034c8:	6823      	ldr	r3, [r4, #0]
 80034ca:	f013 0f02 	tst.w	r3, #2
 80034ce:	d054      	beq.n	800357a <HAL_RCC_OscConfig+0x13e>
 80034d0:	4b7f      	ldr	r3, [pc, #508]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 80034d2:	689b      	ldr	r3, [r3, #8]
 80034d4:	f013 0f0c 	tst.w	r3, #12
 80034d8:	d03e      	beq.n	8003558 <HAL_RCC_OscConfig+0x11c>
 80034da:	4b7d      	ldr	r3, [pc, #500]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 80034dc:	689b      	ldr	r3, [r3, #8]
 80034de:	f003 030c 	and.w	r3, r3, #12
 80034e2:	2b08      	cmp	r3, #8
 80034e4:	d033      	beq.n	800354e <HAL_RCC_OscConfig+0x112>
 80034e6:	68e3      	ldr	r3, [r4, #12]
 80034e8:	2b00      	cmp	r3, #0
 80034ea:	d068      	beq.n	80035be <HAL_RCC_OscConfig+0x182>
 80034ec:	4b79      	ldr	r3, [pc, #484]	; (80036d4 <HAL_RCC_OscConfig+0x298>)
 80034ee:	2201      	movs	r2, #1
 80034f0:	601a      	str	r2, [r3, #0]
 80034f2:	f003 fc67 	bl	8006dc4 <HAL_GetTick>
 80034f6:	4605      	mov	r5, r0
 80034f8:	4b75      	ldr	r3, [pc, #468]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 80034fa:	681b      	ldr	r3, [r3, #0]
 80034fc:	f013 0f02 	tst.w	r3, #2
 8003500:	d154      	bne.n	80035ac <HAL_RCC_OscConfig+0x170>
 8003502:	f003 fc5f 	bl	8006dc4 <HAL_GetTick>
 8003506:	1b40      	subs	r0, r0, r5
 8003508:	2802      	cmp	r0, #2
 800350a:	d9f5      	bls.n	80034f8 <HAL_RCC_OscConfig+0xbc>
 800350c:	2003      	movs	r0, #3
 800350e:	e17f      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 8003510:	4a6f      	ldr	r2, [pc, #444]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 8003512:	6813      	ldr	r3, [r2, #0]
 8003514:	f443 3380 	orr.w	r3, r3, #65536	; 0x10000
 8003518:	6013      	str	r3, [r2, #0]
 800351a:	e7b5      	b.n	8003488 <HAL_RCC_OscConfig+0x4c>
 800351c:	4b6c      	ldr	r3, [pc, #432]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 800351e:	681a      	ldr	r2, [r3, #0]
 8003520:	f442 2280 	orr.w	r2, r2, #262144	; 0x40000
 8003524:	601a      	str	r2, [r3, #0]
 8003526:	681a      	ldr	r2, [r3, #0]
 8003528:	f442 3280 	orr.w	r2, r2, #65536	; 0x10000
 800352c:	601a      	str	r2, [r3, #0]
 800352e:	e7ab      	b.n	8003488 <HAL_RCC_OscConfig+0x4c>
 8003530:	f003 fc48 	bl	8006dc4 <HAL_GetTick>
 8003534:	4605      	mov	r5, r0
 8003536:	4b66      	ldr	r3, [pc, #408]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 8003538:	681b      	ldr	r3, [r3, #0]
 800353a:	f413 3f00 	tst.w	r3, #131072	; 0x20000
 800353e:	d0c3      	beq.n	80034c8 <HAL_RCC_OscConfig+0x8c>
 8003540:	f003 fc40 	bl	8006dc4 <HAL_GetTick>
 8003544:	1b40      	subs	r0, r0, r5
 8003546:	2864      	cmp	r0, #100	; 0x64
 8003548:	d9f5      	bls.n	8003536 <HAL_RCC_OscConfig+0xfa>
 800354a:	2003      	movs	r0, #3
 800354c:	e160      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 800354e:	4b60      	ldr	r3, [pc, #384]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 8003550:	685b      	ldr	r3, [r3, #4]
 8003552:	f413 0f80 	tst.w	r3, #4194304	; 0x400000
 8003556:	d1c6      	bne.n	80034e6 <HAL_RCC_OscConfig+0xaa>
 8003558:	4b5d      	ldr	r3, [pc, #372]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 800355a:	681b      	ldr	r3, [r3, #0]
 800355c:	f013 0f02 	tst.w	r3, #2
 8003560:	d003      	beq.n	800356a <HAL_RCC_OscConfig+0x12e>
 8003562:	68e3      	ldr	r3, [r4, #12]
 8003564:	2b01      	cmp	r3, #1
 8003566:	f040 8150 	bne.w	800380a <HAL_RCC_OscConfig+0x3ce>
 800356a:	4a59      	ldr	r2, [pc, #356]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 800356c:	6813      	ldr	r3, [r2, #0]
 800356e:	f023 03f8 	bic.w	r3, r3, #248	; 0xf8
 8003572:	6921      	ldr	r1, [r4, #16]
 8003574:	ea43 03c1 	orr.w	r3, r3, r1, lsl #3
 8003578:	6013      	str	r3, [r2, #0]
 800357a:	6823      	ldr	r3, [r4, #0]
 800357c:	f013 0f08 	tst.w	r3, #8
 8003580:	d042      	beq.n	8003608 <HAL_RCC_OscConfig+0x1cc>
 8003582:	6963      	ldr	r3, [r4, #20]
 8003584:	b36b      	cbz	r3, 80035e2 <HAL_RCC_OscConfig+0x1a6>
 8003586:	4b53      	ldr	r3, [pc, #332]	; (80036d4 <HAL_RCC_OscConfig+0x298>)
 8003588:	2201      	movs	r2, #1
 800358a:	f8c3 2e80 	str.w	r2, [r3, #3712]	; 0xe80
 800358e:	f003 fc19 	bl	8006dc4 <HAL_GetTick>
 8003592:	4605      	mov	r5, r0
 8003594:	4b4e      	ldr	r3, [pc, #312]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 8003596:	6f5b      	ldr	r3, [r3, #116]	; 0x74
 8003598:	f013 0f02 	tst.w	r3, #2
 800359c:	d134      	bne.n	8003608 <HAL_RCC_OscConfig+0x1cc>
 800359e:	f003 fc11 	bl	8006dc4 <HAL_GetTick>
 80035a2:	1b40      	subs	r0, r0, r5
 80035a4:	2802      	cmp	r0, #2
 80035a6:	d9f5      	bls.n	8003594 <HAL_RCC_OscConfig+0x158>
 80035a8:	2003      	movs	r0, #3
 80035aa:	e131      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 80035ac:	4a48      	ldr	r2, [pc, #288]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 80035ae:	6813      	ldr	r3, [r2, #0]
 80035b0:	f023 03f8 	bic.w	r3, r3, #248	; 0xf8
 80035b4:	6921      	ldr	r1, [r4, #16]
 80035b6:	ea43 03c1 	orr.w	r3, r3, r1, lsl #3
 80035ba:	6013      	str	r3, [r2, #0]
 80035bc:	e7dd      	b.n	800357a <HAL_RCC_OscConfig+0x13e>
 80035be:	4b45      	ldr	r3, [pc, #276]	; (80036d4 <HAL_RCC_OscConfig+0x298>)
 80035c0:	2200      	movs	r2, #0
 80035c2:	601a      	str	r2, [r3, #0]
 80035c4:	f003 fbfe 	bl	8006dc4 <HAL_GetTick>
 80035c8:	4605      	mov	r5, r0
 80035ca:	4b41      	ldr	r3, [pc, #260]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 80035cc:	681b      	ldr	r3, [r3, #0]
 80035ce:	f013 0f02 	tst.w	r3, #2
 80035d2:	d0d2      	beq.n	800357a <HAL_RCC_OscConfig+0x13e>
 80035d4:	f003 fbf6 	bl	8006dc4 <HAL_GetTick>
 80035d8:	1b40      	subs	r0, r0, r5
 80035da:	2802      	cmp	r0, #2
 80035dc:	d9f5      	bls.n	80035ca <HAL_RCC_OscConfig+0x18e>
 80035de:	2003      	movs	r0, #3
 80035e0:	e116      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 80035e2:	4b3c      	ldr	r3, [pc, #240]	; (80036d4 <HAL_RCC_OscConfig+0x298>)
 80035e4:	2200      	movs	r2, #0
 80035e6:	f8c3 2e80 	str.w	r2, [r3, #3712]	; 0xe80
 80035ea:	f003 fbeb 	bl	8006dc4 <HAL_GetTick>
 80035ee:	4605      	mov	r5, r0
 80035f0:	4b37      	ldr	r3, [pc, #220]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 80035f2:	6f5b      	ldr	r3, [r3, #116]	; 0x74
 80035f4:	f013 0f02 	tst.w	r3, #2
 80035f8:	d006      	beq.n	8003608 <HAL_RCC_OscConfig+0x1cc>
 80035fa:	f003 fbe3 	bl	8006dc4 <HAL_GetTick>
 80035fe:	1b40      	subs	r0, r0, r5
 8003600:	2802      	cmp	r0, #2
 8003602:	d9f5      	bls.n	80035f0 <HAL_RCC_OscConfig+0x1b4>
 8003604:	2003      	movs	r0, #3
 8003606:	e103      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 8003608:	6823      	ldr	r3, [r4, #0]
 800360a:	f013 0f04 	tst.w	r3, #4
 800360e:	d077      	beq.n	8003700 <HAL_RCC_OscConfig+0x2c4>
 8003610:	4b2f      	ldr	r3, [pc, #188]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 8003612:	6c1b      	ldr	r3, [r3, #64]	; 0x40
 8003614:	f013 5f80 	tst.w	r3, #268435456	; 0x10000000
 8003618:	d133      	bne.n	8003682 <HAL_RCC_OscConfig+0x246>
 800361a:	2300      	movs	r3, #0
 800361c:	9301      	str	r3, [sp, #4]
 800361e:	4b2c      	ldr	r3, [pc, #176]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 8003620:	6c1a      	ldr	r2, [r3, #64]	; 0x40
 8003622:	f042 5280 	orr.w	r2, r2, #268435456	; 0x10000000
 8003626:	641a      	str	r2, [r3, #64]	; 0x40
 8003628:	6c1b      	ldr	r3, [r3, #64]	; 0x40
 800362a:	f003 5380 	and.w	r3, r3, #268435456	; 0x10000000
 800362e:	9301      	str	r3, [sp, #4]
 8003630:	9b01      	ldr	r3, [sp, #4]
 8003632:	2501      	movs	r5, #1
 8003634:	4b28      	ldr	r3, [pc, #160]	; (80036d8 <HAL_RCC_OscConfig+0x29c>)
 8003636:	681b      	ldr	r3, [r3, #0]
 8003638:	f413 7f80 	tst.w	r3, #256	; 0x100
 800363c:	d023      	beq.n	8003686 <HAL_RCC_OscConfig+0x24a>
 800363e:	68a3      	ldr	r3, [r4, #8]
 8003640:	2b01      	cmp	r3, #1
 8003642:	d034      	beq.n	80036ae <HAL_RCC_OscConfig+0x272>
 8003644:	2b05      	cmp	r3, #5
 8003646:	d038      	beq.n	80036ba <HAL_RCC_OscConfig+0x27e>
 8003648:	4b21      	ldr	r3, [pc, #132]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 800364a:	6f1a      	ldr	r2, [r3, #112]	; 0x70
 800364c:	f022 0201 	bic.w	r2, r2, #1
 8003650:	671a      	str	r2, [r3, #112]	; 0x70
 8003652:	6f1a      	ldr	r2, [r3, #112]	; 0x70
 8003654:	f022 0204 	bic.w	r2, r2, #4
 8003658:	671a      	str	r2, [r3, #112]	; 0x70
 800365a:	68a3      	ldr	r3, [r4, #8]
 800365c:	2b00      	cmp	r3, #0
 800365e:	d03d      	beq.n	80036dc <HAL_RCC_OscConfig+0x2a0>
 8003660:	f003 fbb0 	bl	8006dc4 <HAL_GetTick>
 8003664:	4606      	mov	r6, r0
 8003666:	4b1a      	ldr	r3, [pc, #104]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 8003668:	6f1b      	ldr	r3, [r3, #112]	; 0x70
 800366a:	f013 0f02 	tst.w	r3, #2
 800366e:	d146      	bne.n	80036fe <HAL_RCC_OscConfig+0x2c2>
 8003670:	f003 fba8 	bl	8006dc4 <HAL_GetTick>
 8003674:	1b80      	subs	r0, r0, r6
 8003676:	f241 3388 	movw	r3, #5000	; 0x1388
 800367a:	4298      	cmp	r0, r3
 800367c:	d9f3      	bls.n	8003666 <HAL_RCC_OscConfig+0x22a>
 800367e:	2003      	movs	r0, #3
 8003680:	e0c6      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 8003682:	2500      	movs	r5, #0
 8003684:	e7d6      	b.n	8003634 <HAL_RCC_OscConfig+0x1f8>
 8003686:	4a14      	ldr	r2, [pc, #80]	; (80036d8 <HAL_RCC_OscConfig+0x29c>)
 8003688:	6813      	ldr	r3, [r2, #0]
 800368a:	f443 7380 	orr.w	r3, r3, #256	; 0x100
 800368e:	6013      	str	r3, [r2, #0]
 8003690:	f003 fb98 	bl	8006dc4 <HAL_GetTick>
 8003694:	4606      	mov	r6, r0
 8003696:	4b10      	ldr	r3, [pc, #64]	; (80036d8 <HAL_RCC_OscConfig+0x29c>)
 8003698:	681b      	ldr	r3, [r3, #0]
 800369a:	f413 7f80 	tst.w	r3, #256	; 0x100
 800369e:	d1ce      	bne.n	800363e <HAL_RCC_OscConfig+0x202>
 80036a0:	f003 fb90 	bl	8006dc4 <HAL_GetTick>
 80036a4:	1b80      	subs	r0, r0, r6
 80036a6:	2802      	cmp	r0, #2
 80036a8:	d9f5      	bls.n	8003696 <HAL_RCC_OscConfig+0x25a>
 80036aa:	2003      	movs	r0, #3
 80036ac:	e0b0      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 80036ae:	4a08      	ldr	r2, [pc, #32]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 80036b0:	6f13      	ldr	r3, [r2, #112]	; 0x70
 80036b2:	f043 0301 	orr.w	r3, r3, #1
 80036b6:	6713      	str	r3, [r2, #112]	; 0x70
 80036b8:	e7cf      	b.n	800365a <HAL_RCC_OscConfig+0x21e>
 80036ba:	4b05      	ldr	r3, [pc, #20]	; (80036d0 <HAL_RCC_OscConfig+0x294>)
 80036bc:	6f1a      	ldr	r2, [r3, #112]	; 0x70
 80036be:	f042 0204 	orr.w	r2, r2, #4
 80036c2:	671a      	str	r2, [r3, #112]	; 0x70
 80036c4:	6f1a      	ldr	r2, [r3, #112]	; 0x70
 80036c6:	f042 0201 	orr.w	r2, r2, #1
 80036ca:	671a      	str	r2, [r3, #112]	; 0x70
 80036cc:	e7c5      	b.n	800365a <HAL_RCC_OscConfig+0x21e>
 80036ce:	bf00      	nop
 80036d0:	40023800 	.word	0x40023800
 80036d4:	42470000 	.word	0x42470000
 80036d8:	40007000 	.word	0x40007000
 80036dc:	f003 fb72 	bl	8006dc4 <HAL_GetTick>
 80036e0:	4606      	mov	r6, r0
 80036e2:	4b52      	ldr	r3, [pc, #328]	; (800382c <HAL_RCC_OscConfig+0x3f0>)
 80036e4:	6f1b      	ldr	r3, [r3, #112]	; 0x70
 80036e6:	f013 0f02 	tst.w	r3, #2
 80036ea:	d008      	beq.n	80036fe <HAL_RCC_OscConfig+0x2c2>
 80036ec:	f003 fb6a 	bl	8006dc4 <HAL_GetTick>
 80036f0:	1b80      	subs	r0, r0, r6
 80036f2:	f241 3388 	movw	r3, #5000	; 0x1388
 80036f6:	4298      	cmp	r0, r3
 80036f8:	d9f3      	bls.n	80036e2 <HAL_RCC_OscConfig+0x2a6>
 80036fa:	2003      	movs	r0, #3
 80036fc:	e088      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 80036fe:	b9ed      	cbnz	r5, 800373c <HAL_RCC_OscConfig+0x300>
 8003700:	69a3      	ldr	r3, [r4, #24]
 8003702:	2b00      	cmp	r3, #0
 8003704:	f000 8083 	beq.w	800380e <HAL_RCC_OscConfig+0x3d2>
 8003708:	4a48      	ldr	r2, [pc, #288]	; (800382c <HAL_RCC_OscConfig+0x3f0>)
 800370a:	6892      	ldr	r2, [r2, #8]
 800370c:	f002 020c 	and.w	r2, r2, #12
 8003710:	2a08      	cmp	r2, #8
 8003712:	d051      	beq.n	80037b8 <HAL_RCC_OscConfig+0x37c>
 8003714:	2b02      	cmp	r3, #2
 8003716:	d017      	beq.n	8003748 <HAL_RCC_OscConfig+0x30c>
 8003718:	4b45      	ldr	r3, [pc, #276]	; (8003830 <HAL_RCC_OscConfig+0x3f4>)
 800371a:	2200      	movs	r2, #0
 800371c:	661a      	str	r2, [r3, #96]	; 0x60
 800371e:	f003 fb51 	bl	8006dc4 <HAL_GetTick>
 8003722:	4604      	mov	r4, r0
 8003724:	4b41      	ldr	r3, [pc, #260]	; (800382c <HAL_RCC_OscConfig+0x3f0>)
 8003726:	681b      	ldr	r3, [r3, #0]
 8003728:	f013 7f00 	tst.w	r3, #33554432	; 0x2000000
 800372c:	d042      	beq.n	80037b4 <HAL_RCC_OscConfig+0x378>
 800372e:	f003 fb49 	bl	8006dc4 <HAL_GetTick>
 8003732:	1b00      	subs	r0, r0, r4
 8003734:	2802      	cmp	r0, #2
 8003736:	d9f5      	bls.n	8003724 <HAL_RCC_OscConfig+0x2e8>
 8003738:	2003      	movs	r0, #3
 800373a:	e069      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 800373c:	4a3b      	ldr	r2, [pc, #236]	; (800382c <HAL_RCC_OscConfig+0x3f0>)
 800373e:	6c13      	ldr	r3, [r2, #64]	; 0x40
 8003740:	f023 5380 	bic.w	r3, r3, #268435456	; 0x10000000
 8003744:	6413      	str	r3, [r2, #64]	; 0x40
 8003746:	e7db      	b.n	8003700 <HAL_RCC_OscConfig+0x2c4>
 8003748:	4b39      	ldr	r3, [pc, #228]	; (8003830 <HAL_RCC_OscConfig+0x3f4>)
 800374a:	2200      	movs	r2, #0
 800374c:	661a      	str	r2, [r3, #96]	; 0x60
 800374e:	f003 fb39 	bl	8006dc4 <HAL_GetTick>
 8003752:	4605      	mov	r5, r0
 8003754:	4b35      	ldr	r3, [pc, #212]	; (800382c <HAL_RCC_OscConfig+0x3f0>)
 8003756:	681b      	ldr	r3, [r3, #0]
 8003758:	f013 7f00 	tst.w	r3, #33554432	; 0x2000000
 800375c:	d006      	beq.n	800376c <HAL_RCC_OscConfig+0x330>
 800375e:	f003 fb31 	bl	8006dc4 <HAL_GetTick>
 8003762:	1b40      	subs	r0, r0, r5
 8003764:	2802      	cmp	r0, #2
 8003766:	d9f5      	bls.n	8003754 <HAL_RCC_OscConfig+0x318>
 8003768:	2003      	movs	r0, #3
 800376a:	e051      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 800376c:	69e3      	ldr	r3, [r4, #28]
 800376e:	6a22      	ldr	r2, [r4, #32]
 8003770:	4313      	orrs	r3, r2
 8003772:	6a62      	ldr	r2, [r4, #36]	; 0x24
 8003774:	ea43 1382 	orr.w	r3, r3, r2, lsl #6
 8003778:	6aa2      	ldr	r2, [r4, #40]	; 0x28
 800377a:	0852      	lsrs	r2, r2, #1
 800377c:	3a01      	subs	r2, #1
 800377e:	ea43 4302 	orr.w	r3, r3, r2, lsl #16
 8003782:	6ae2      	ldr	r2, [r4, #44]	; 0x2c
 8003784:	ea43 6302 	orr.w	r3, r3, r2, lsl #24
 8003788:	4a28      	ldr	r2, [pc, #160]	; (800382c <HAL_RCC_OscConfig+0x3f0>)
 800378a:	6053      	str	r3, [r2, #4]
 800378c:	4b28      	ldr	r3, [pc, #160]	; (8003830 <HAL_RCC_OscConfig+0x3f4>)
 800378e:	2201      	movs	r2, #1
 8003790:	661a      	str	r2, [r3, #96]	; 0x60
 8003792:	f003 fb17 	bl	8006dc4 <HAL_GetTick>
 8003796:	4604      	mov	r4, r0
 8003798:	4b24      	ldr	r3, [pc, #144]	; (800382c <HAL_RCC_OscConfig+0x3f0>)
 800379a:	681b      	ldr	r3, [r3, #0]
 800379c:	f013 7f00 	tst.w	r3, #33554432	; 0x2000000
 80037a0:	d106      	bne.n	80037b0 <HAL_RCC_OscConfig+0x374>
 80037a2:	f003 fb0f 	bl	8006dc4 <HAL_GetTick>
 80037a6:	1b00      	subs	r0, r0, r4
 80037a8:	2802      	cmp	r0, #2
 80037aa:	d9f5      	bls.n	8003798 <HAL_RCC_OscConfig+0x35c>
 80037ac:	2003      	movs	r0, #3
 80037ae:	e02f      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 80037b0:	2000      	movs	r0, #0
 80037b2:	e02d      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 80037b4:	2000      	movs	r0, #0
 80037b6:	e02b      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 80037b8:	2b01      	cmp	r3, #1
 80037ba:	d02b      	beq.n	8003814 <HAL_RCC_OscConfig+0x3d8>
 80037bc:	4b1b      	ldr	r3, [pc, #108]	; (800382c <HAL_RCC_OscConfig+0x3f0>)
 80037be:	685b      	ldr	r3, [r3, #4]
 80037c0:	f403 0180 	and.w	r1, r3, #4194304	; 0x400000
 80037c4:	69e2      	ldr	r2, [r4, #28]
 80037c6:	4291      	cmp	r1, r2
 80037c8:	d126      	bne.n	8003818 <HAL_RCC_OscConfig+0x3dc>
 80037ca:	f003 023f 	and.w	r2, r3, #63	; 0x3f
 80037ce:	6a21      	ldr	r1, [r4, #32]
 80037d0:	428a      	cmp	r2, r1
 80037d2:	d123      	bne.n	800381c <HAL_RCC_OscConfig+0x3e0>
 80037d4:	6a61      	ldr	r1, [r4, #36]	; 0x24
 80037d6:	f647 72c0 	movw	r2, #32704	; 0x7fc0
 80037da:	401a      	ands	r2, r3
 80037dc:	ebb2 1f81 	cmp.w	r2, r1, lsl #6
 80037e0:	d11e      	bne.n	8003820 <HAL_RCC_OscConfig+0x3e4>
 80037e2:	f403 3140 	and.w	r1, r3, #196608	; 0x30000
 80037e6:	6aa2      	ldr	r2, [r4, #40]	; 0x28
 80037e8:	0852      	lsrs	r2, r2, #1
 80037ea:	3a01      	subs	r2, #1
 80037ec:	ebb1 4f02 	cmp.w	r1, r2, lsl #16
 80037f0:	d118      	bne.n	8003824 <HAL_RCC_OscConfig+0x3e8>
 80037f2:	f003 6370 	and.w	r3, r3, #251658240	; 0xf000000
 80037f6:	6ae2      	ldr	r2, [r4, #44]	; 0x2c
 80037f8:	ebb3 6f02 	cmp.w	r3, r2, lsl #24
 80037fc:	d114      	bne.n	8003828 <HAL_RCC_OscConfig+0x3ec>
 80037fe:	2000      	movs	r0, #0
 8003800:	e006      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 8003802:	2001      	movs	r0, #1
 8003804:	4770      	bx	lr
 8003806:	2001      	movs	r0, #1
 8003808:	e002      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 800380a:	2001      	movs	r0, #1
 800380c:	e000      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 800380e:	2000      	movs	r0, #0
 8003810:	b002      	add	sp, #8
 8003812:	bd70      	pop	{r4, r5, r6, pc}
 8003814:	2001      	movs	r0, #1
 8003816:	e7fb      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 8003818:	2001      	movs	r0, #1
 800381a:	e7f9      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 800381c:	2001      	movs	r0, #1
 800381e:	e7f7      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 8003820:	2001      	movs	r0, #1
 8003822:	e7f5      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 8003824:	2001      	movs	r0, #1
 8003826:	e7f3      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 8003828:	2001      	movs	r0, #1
 800382a:	e7f1      	b.n	8003810 <HAL_RCC_OscConfig+0x3d4>
 800382c:	40023800 	.word	0x40023800
 8003830:	42470000 	.word	0x42470000

08003834 <HAL_RCC_GetSysClockFreq>:
 8003834:	b508      	push	{r3, lr}
 8003836:	4b25      	ldr	r3, [pc, #148]	; (80038cc <HAL_RCC_GetSysClockFreq+0x98>)
 8003838:	689b      	ldr	r3, [r3, #8]
 800383a:	f003 030c 	and.w	r3, r3, #12
 800383e:	2b04      	cmp	r3, #4
 8003840:	d03f      	beq.n	80038c2 <HAL_RCC_GetSysClockFreq+0x8e>
 8003842:	2b08      	cmp	r3, #8
 8003844:	d13f      	bne.n	80038c6 <HAL_RCC_GetSysClockFreq+0x92>
 8003846:	4b21      	ldr	r3, [pc, #132]	; (80038cc <HAL_RCC_GetSysClockFreq+0x98>)
 8003848:	685a      	ldr	r2, [r3, #4]
 800384a:	f002 023f 	and.w	r2, r2, #63	; 0x3f
 800384e:	685b      	ldr	r3, [r3, #4]
 8003850:	f413 0f80 	tst.w	r3, #4194304	; 0x400000
 8003854:	d012      	beq.n	800387c <HAL_RCC_GetSysClockFreq+0x48>
 8003856:	4b1d      	ldr	r3, [pc, #116]	; (80038cc <HAL_RCC_GetSysClockFreq+0x98>)
 8003858:	6859      	ldr	r1, [r3, #4]
 800385a:	f3c1 1188 	ubfx	r1, r1, #6, #9
 800385e:	481c      	ldr	r0, [pc, #112]	; (80038d0 <HAL_RCC_GetSysClockFreq+0x9c>)
 8003860:	2300      	movs	r3, #0
 8003862:	fba1 0100 	umull	r0, r1, r1, r0
 8003866:	f7fd f9f7 	bl	8000c58 <__aeabi_uldivmod>
 800386a:	4b18      	ldr	r3, [pc, #96]	; (80038cc <HAL_RCC_GetSysClockFreq+0x98>)
 800386c:	685b      	ldr	r3, [r3, #4]
 800386e:	f3c3 4301 	ubfx	r3, r3, #16, #2
 8003872:	3301      	adds	r3, #1
 8003874:	005b      	lsls	r3, r3, #1
 8003876:	fbb0 f0f3 	udiv	r0, r0, r3
 800387a:	e025      	b.n	80038c8 <HAL_RCC_GetSysClockFreq+0x94>
 800387c:	4b13      	ldr	r3, [pc, #76]	; (80038cc <HAL_RCC_GetSysClockFreq+0x98>)
 800387e:	6859      	ldr	r1, [r3, #4]
 8003880:	f3c1 1c88 	ubfx	ip, r1, #6, #9
 8003884:	ea4f 114c 	mov.w	r1, ip, lsl #5
 8003888:	ebb1 000c 	subs.w	r0, r1, ip
 800388c:	eb6e 0e0e 	sbc.w	lr, lr, lr
 8003890:	ea4f 138e 	mov.w	r3, lr, lsl #6
 8003894:	ea43 6390 	orr.w	r3, r3, r0, lsr #26
 8003898:	0181      	lsls	r1, r0, #6
 800389a:	1a09      	subs	r1, r1, r0
 800389c:	eb63 030e 	sbc.w	r3, r3, lr
 80038a0:	00db      	lsls	r3, r3, #3
 80038a2:	ea43 7351 	orr.w	r3, r3, r1, lsr #29
 80038a6:	00c9      	lsls	r1, r1, #3
 80038a8:	eb11 0c0c 	adds.w	ip, r1, ip
 80038ac:	f143 0300 	adc.w	r3, r3, #0
 80038b0:	0299      	lsls	r1, r3, #10
 80038b2:	2300      	movs	r3, #0
 80038b4:	ea4f 208c 	mov.w	r0, ip, lsl #10
 80038b8:	ea41 519c 	orr.w	r1, r1, ip, lsr #22
 80038bc:	f7fd f9cc 	bl	8000c58 <__aeabi_uldivmod>
 80038c0:	e7d3      	b.n	800386a <HAL_RCC_GetSysClockFreq+0x36>
 80038c2:	4803      	ldr	r0, [pc, #12]	; (80038d0 <HAL_RCC_GetSysClockFreq+0x9c>)
 80038c4:	e000      	b.n	80038c8 <HAL_RCC_GetSysClockFreq+0x94>
 80038c6:	4803      	ldr	r0, [pc, #12]	; (80038d4 <HAL_RCC_GetSysClockFreq+0xa0>)
 80038c8:	bd08      	pop	{r3, pc}
 80038ca:	bf00      	nop
 80038cc:	40023800 	.word	0x40023800
 80038d0:	017d7840 	.word	0x017d7840
 80038d4:	00f42400 	.word	0x00f42400

080038d8 <HAL_RCC_ClockConfig>:
 80038d8:	2800      	cmp	r0, #0
 80038da:	f000 809b 	beq.w	8003a14 <HAL_RCC_ClockConfig+0x13c>
 80038de:	b570      	push	{r4, r5, r6, lr}
 80038e0:	460d      	mov	r5, r1
 80038e2:	4604      	mov	r4, r0
 80038e4:	4b4f      	ldr	r3, [pc, #316]	; (8003a24 <HAL_RCC_ClockConfig+0x14c>)
 80038e6:	681b      	ldr	r3, [r3, #0]
 80038e8:	f003 0307 	and.w	r3, r3, #7
 80038ec:	428b      	cmp	r3, r1
 80038ee:	d208      	bcs.n	8003902 <HAL_RCC_ClockConfig+0x2a>
 80038f0:	b2cb      	uxtb	r3, r1
 80038f2:	4a4c      	ldr	r2, [pc, #304]	; (8003a24 <HAL_RCC_ClockConfig+0x14c>)
 80038f4:	7013      	strb	r3, [r2, #0]
 80038f6:	6813      	ldr	r3, [r2, #0]
 80038f8:	f003 0307 	and.w	r3, r3, #7
 80038fc:	428b      	cmp	r3, r1
 80038fe:	f040 808b 	bne.w	8003a18 <HAL_RCC_ClockConfig+0x140>
 8003902:	6823      	ldr	r3, [r4, #0]
 8003904:	f013 0f02 	tst.w	r3, #2
 8003908:	d017      	beq.n	800393a <HAL_RCC_ClockConfig+0x62>
 800390a:	f013 0f04 	tst.w	r3, #4
 800390e:	d004      	beq.n	800391a <HAL_RCC_ClockConfig+0x42>
 8003910:	4a45      	ldr	r2, [pc, #276]	; (8003a28 <HAL_RCC_ClockConfig+0x150>)
 8003912:	6893      	ldr	r3, [r2, #8]
 8003914:	f443 53e0 	orr.w	r3, r3, #7168	; 0x1c00
 8003918:	6093      	str	r3, [r2, #8]
 800391a:	6823      	ldr	r3, [r4, #0]
 800391c:	f013 0f08 	tst.w	r3, #8
 8003920:	d004      	beq.n	800392c <HAL_RCC_ClockConfig+0x54>
 8003922:	4a41      	ldr	r2, [pc, #260]	; (8003a28 <HAL_RCC_ClockConfig+0x150>)
 8003924:	6893      	ldr	r3, [r2, #8]
 8003926:	f443 4360 	orr.w	r3, r3, #57344	; 0xe000
 800392a:	6093      	str	r3, [r2, #8]
 800392c:	4a3e      	ldr	r2, [pc, #248]	; (8003a28 <HAL_RCC_ClockConfig+0x150>)
 800392e:	6893      	ldr	r3, [r2, #8]
 8003930:	f023 03f0 	bic.w	r3, r3, #240	; 0xf0
 8003934:	68a1      	ldr	r1, [r4, #8]
 8003936:	430b      	orrs	r3, r1
 8003938:	6093      	str	r3, [r2, #8]
 800393a:	6823      	ldr	r3, [r4, #0]
 800393c:	f013 0f01 	tst.w	r3, #1
 8003940:	d032      	beq.n	80039a8 <HAL_RCC_ClockConfig+0xd0>
 8003942:	6863      	ldr	r3, [r4, #4]
 8003944:	2b01      	cmp	r3, #1
 8003946:	d021      	beq.n	800398c <HAL_RCC_ClockConfig+0xb4>
 8003948:	1e9a      	subs	r2, r3, #2
 800394a:	2a01      	cmp	r2, #1
 800394c:	d925      	bls.n	800399a <HAL_RCC_ClockConfig+0xc2>
 800394e:	4a36      	ldr	r2, [pc, #216]	; (8003a28 <HAL_RCC_ClockConfig+0x150>)
 8003950:	6812      	ldr	r2, [r2, #0]
 8003952:	f012 0f02 	tst.w	r2, #2
 8003956:	d061      	beq.n	8003a1c <HAL_RCC_ClockConfig+0x144>
 8003958:	4933      	ldr	r1, [pc, #204]	; (8003a28 <HAL_RCC_ClockConfig+0x150>)
 800395a:	688a      	ldr	r2, [r1, #8]
 800395c:	f022 0203 	bic.w	r2, r2, #3
 8003960:	4313      	orrs	r3, r2
 8003962:	608b      	str	r3, [r1, #8]
 8003964:	f003 fa2e 	bl	8006dc4 <HAL_GetTick>
 8003968:	4606      	mov	r6, r0
 800396a:	4b2f      	ldr	r3, [pc, #188]	; (8003a28 <HAL_RCC_ClockConfig+0x150>)
 800396c:	689b      	ldr	r3, [r3, #8]
 800396e:	f003 030c 	and.w	r3, r3, #12
 8003972:	6862      	ldr	r2, [r4, #4]
 8003974:	ebb3 0f82 	cmp.w	r3, r2, lsl #2
 8003978:	d016      	beq.n	80039a8 <HAL_RCC_ClockConfig+0xd0>
 800397a:	f003 fa23 	bl	8006dc4 <HAL_GetTick>
 800397e:	1b80      	subs	r0, r0, r6
 8003980:	f241 3388 	movw	r3, #5000	; 0x1388
 8003984:	4298      	cmp	r0, r3
 8003986:	d9f0      	bls.n	800396a <HAL_RCC_ClockConfig+0x92>
 8003988:	2003      	movs	r0, #3
 800398a:	e042      	b.n	8003a12 <HAL_RCC_ClockConfig+0x13a>
 800398c:	4a26      	ldr	r2, [pc, #152]	; (8003a28 <HAL_RCC_ClockConfig+0x150>)
 800398e:	6812      	ldr	r2, [r2, #0]
 8003990:	f412 3f00 	tst.w	r2, #131072	; 0x20000
 8003994:	d1e0      	bne.n	8003958 <HAL_RCC_ClockConfig+0x80>
 8003996:	2001      	movs	r0, #1
 8003998:	e03b      	b.n	8003a12 <HAL_RCC_ClockConfig+0x13a>
 800399a:	4a23      	ldr	r2, [pc, #140]	; (8003a28 <HAL_RCC_ClockConfig+0x150>)
 800399c:	6812      	ldr	r2, [r2, #0]
 800399e:	f012 7f00 	tst.w	r2, #33554432	; 0x2000000
 80039a2:	d1d9      	bne.n	8003958 <HAL_RCC_ClockConfig+0x80>
 80039a4:	2001      	movs	r0, #1
 80039a6:	e034      	b.n	8003a12 <HAL_RCC_ClockConfig+0x13a>
 80039a8:	4b1e      	ldr	r3, [pc, #120]	; (8003a24 <HAL_RCC_ClockConfig+0x14c>)
 80039aa:	681b      	ldr	r3, [r3, #0]
 80039ac:	f003 0307 	and.w	r3, r3, #7
 80039b0:	42ab      	cmp	r3, r5
 80039b2:	d907      	bls.n	80039c4 <HAL_RCC_ClockConfig+0xec>
 80039b4:	b2ea      	uxtb	r2, r5
 80039b6:	4b1b      	ldr	r3, [pc, #108]	; (8003a24 <HAL_RCC_ClockConfig+0x14c>)
 80039b8:	701a      	strb	r2, [r3, #0]
 80039ba:	681b      	ldr	r3, [r3, #0]
 80039bc:	f003 0307 	and.w	r3, r3, #7
 80039c0:	42ab      	cmp	r3, r5
 80039c2:	d12d      	bne.n	8003a20 <HAL_RCC_ClockConfig+0x148>
 80039c4:	6823      	ldr	r3, [r4, #0]
 80039c6:	f013 0f04 	tst.w	r3, #4
 80039ca:	d006      	beq.n	80039da <HAL_RCC_ClockConfig+0x102>
 80039cc:	4a16      	ldr	r2, [pc, #88]	; (8003a28 <HAL_RCC_ClockConfig+0x150>)
 80039ce:	6893      	ldr	r3, [r2, #8]
 80039d0:	f423 53e0 	bic.w	r3, r3, #7168	; 0x1c00
 80039d4:	68e1      	ldr	r1, [r4, #12]
 80039d6:	430b      	orrs	r3, r1
 80039d8:	6093      	str	r3, [r2, #8]
 80039da:	6823      	ldr	r3, [r4, #0]
 80039dc:	f013 0f08 	tst.w	r3, #8
 80039e0:	d007      	beq.n	80039f2 <HAL_RCC_ClockConfig+0x11a>
 80039e2:	4a11      	ldr	r2, [pc, #68]	; (8003a28 <HAL_RCC_ClockConfig+0x150>)
 80039e4:	6893      	ldr	r3, [r2, #8]
 80039e6:	f423 4360 	bic.w	r3, r3, #57344	; 0xe000
 80039ea:	6921      	ldr	r1, [r4, #16]
 80039ec:	ea43 03c1 	orr.w	r3, r3, r1, lsl #3
 80039f0:	6093      	str	r3, [r2, #8]
 80039f2:	f7ff ff1f 	bl	8003834 <HAL_RCC_GetSysClockFreq>
 80039f6:	4b0c      	ldr	r3, [pc, #48]	; (8003a28 <HAL_RCC_ClockConfig+0x150>)
 80039f8:	689b      	ldr	r3, [r3, #8]
 80039fa:	f3c3 1303 	ubfx	r3, r3, #4, #4
 80039fe:	4a0b      	ldr	r2, [pc, #44]	; (8003a2c <HAL_RCC_ClockConfig+0x154>)
 8003a00:	5cd3      	ldrb	r3, [r2, r3]
 8003a02:	40d8      	lsrs	r0, r3
 8003a04:	4b0a      	ldr	r3, [pc, #40]	; (8003a30 <HAL_RCC_ClockConfig+0x158>)
 8003a06:	6018      	str	r0, [r3, #0]
 8003a08:	4b0a      	ldr	r3, [pc, #40]	; (8003a34 <HAL_RCC_ClockConfig+0x15c>)
 8003a0a:	6818      	ldr	r0, [r3, #0]
 8003a0c:	f003 f98e 	bl	8006d2c <HAL_InitTick>
 8003a10:	2000      	movs	r0, #0
 8003a12:	bd70      	pop	{r4, r5, r6, pc}
 8003a14:	2001      	movs	r0, #1
 8003a16:	4770      	bx	lr
 8003a18:	2001      	movs	r0, #1
 8003a1a:	e7fa      	b.n	8003a12 <HAL_RCC_ClockConfig+0x13a>
 8003a1c:	2001      	movs	r0, #1
 8003a1e:	e7f8      	b.n	8003a12 <HAL_RCC_ClockConfig+0x13a>
 8003a20:	2001      	movs	r0, #1
 8003a22:	e7f6      	b.n	8003a12 <HAL_RCC_ClockConfig+0x13a>
 8003a24:	40023c00 	.word	0x40023c00
 8003a28:	40023800 	.word	0x40023800
 8003a2c:	0800a990 	.word	0x0800a990
 8003a30:	2000004c 	.word	0x2000004c
 8003a34:	20000048 	.word	0x20000048

08003a38 <HAL_RCC_GetHCLKFreq>:
 8003a38:	4b01      	ldr	r3, [pc, #4]	; (8003a40 <HAL_RCC_GetHCLKFreq+0x8>)
 8003a3a:	6818      	ldr	r0, [r3, #0]
 8003a3c:	4770      	bx	lr
 8003a3e:	bf00      	nop
 8003a40:	2000004c 	.word	0x2000004c

08003a44 <HAL_RCC_GetPCLK1Freq>:
 8003a44:	b508      	push	{r3, lr}
 8003a46:	f7ff fff7 	bl	8003a38 <HAL_RCC_GetHCLKFreq>
 8003a4a:	4b04      	ldr	r3, [pc, #16]	; (8003a5c <HAL_RCC_GetPCLK1Freq+0x18>)
 8003a4c:	689b      	ldr	r3, [r3, #8]
 8003a4e:	f3c3 2382 	ubfx	r3, r3, #10, #3
 8003a52:	4a03      	ldr	r2, [pc, #12]	; (8003a60 <HAL_RCC_GetPCLK1Freq+0x1c>)
 8003a54:	5cd3      	ldrb	r3, [r2, r3]
 8003a56:	40d8      	lsrs	r0, r3
 8003a58:	bd08      	pop	{r3, pc}
 8003a5a:	bf00      	nop
 8003a5c:	40023800 	.word	0x40023800
 8003a60:	0800a9a0 	.word	0x0800a9a0

08003a64 <HAL_RCC_GetPCLK2Freq>:
 8003a64:	b508      	push	{r3, lr}
 8003a66:	f7ff ffe7 	bl	8003a38 <HAL_RCC_GetHCLKFreq>
 8003a6a:	4b04      	ldr	r3, [pc, #16]	; (8003a7c <HAL_RCC_GetPCLK2Freq+0x18>)
 8003a6c:	689b      	ldr	r3, [r3, #8]
 8003a6e:	f3c3 3342 	ubfx	r3, r3, #13, #3
 8003a72:	4a03      	ldr	r2, [pc, #12]	; (8003a80 <HAL_RCC_GetPCLK2Freq+0x1c>)
 8003a74:	5cd3      	ldrb	r3, [r2, r3]
 8003a76:	40d8      	lsrs	r0, r3
 8003a78:	bd08      	pop	{r3, pc}
 8003a7a:	bf00      	nop
 8003a7c:	40023800 	.word	0x40023800
 8003a80:	0800a9a0 	.word	0x0800a9a0

08003a84 <HAL_GPIO_Init>:
 8003a84:	2300      	movs	r3, #0
 8003a86:	2b0f      	cmp	r3, #15
 8003a88:	f200 80d2 	bhi.w	8003c30 <HAL_GPIO_Init+0x1ac>
 8003a8c:	b570      	push	{r4, r5, r6, lr}
 8003a8e:	b082      	sub	sp, #8
 8003a90:	e060      	b.n	8003b54 <HAL_GPIO_Init+0xd0>
 8003a92:	6885      	ldr	r5, [r0, #8]
 8003a94:	005e      	lsls	r6, r3, #1
 8003a96:	2403      	movs	r4, #3
 8003a98:	40b4      	lsls	r4, r6
 8003a9a:	ea25 0504 	bic.w	r5, r5, r4
 8003a9e:	68cc      	ldr	r4, [r1, #12]
 8003aa0:	40b4      	lsls	r4, r6
 8003aa2:	432c      	orrs	r4, r5
 8003aa4:	6084      	str	r4, [r0, #8]
 8003aa6:	6845      	ldr	r5, [r0, #4]
 8003aa8:	ea25 0502 	bic.w	r5, r5, r2
 8003aac:	684c      	ldr	r4, [r1, #4]
 8003aae:	f3c4 1200 	ubfx	r2, r4, #4, #1
 8003ab2:	409a      	lsls	r2, r3
 8003ab4:	432a      	orrs	r2, r5
 8003ab6:	6042      	str	r2, [r0, #4]
 8003ab8:	e05a      	b.n	8003b70 <HAL_GPIO_Init+0xec>
 8003aba:	08dc      	lsrs	r4, r3, #3
 8003abc:	3408      	adds	r4, #8
 8003abe:	f850 6024 	ldr.w	r6, [r0, r4, lsl #2]
 8003ac2:	f003 0207 	and.w	r2, r3, #7
 8003ac6:	0095      	lsls	r5, r2, #2
 8003ac8:	220f      	movs	r2, #15
 8003aca:	40aa      	lsls	r2, r5
 8003acc:	ea26 0e02 	bic.w	lr, r6, r2
 8003ad0:	690a      	ldr	r2, [r1, #16]
 8003ad2:	40aa      	lsls	r2, r5
 8003ad4:	ea42 020e 	orr.w	r2, r2, lr
 8003ad8:	f840 2024 	str.w	r2, [r0, r4, lsl #2]
 8003adc:	e05c      	b.n	8003b98 <HAL_GPIO_Init+0x114>
 8003ade:	2204      	movs	r2, #4
 8003ae0:	e000      	b.n	8003ae4 <HAL_GPIO_Init+0x60>
 8003ae2:	2200      	movs	r2, #0
 8003ae4:	fa02 f20e 	lsl.w	r2, r2, lr
 8003ae8:	432a      	orrs	r2, r5
 8003aea:	3402      	adds	r4, #2
 8003aec:	4d51      	ldr	r5, [pc, #324]	; (8003c34 <HAL_GPIO_Init+0x1b0>)
 8003aee:	f845 2024 	str.w	r2, [r5, r4, lsl #2]
 8003af2:	4a51      	ldr	r2, [pc, #324]	; (8003c38 <HAL_GPIO_Init+0x1b4>)
 8003af4:	6894      	ldr	r4, [r2, #8]
 8003af6:	ea6f 020c 	mvn.w	r2, ip
 8003afa:	ea24 050c 	bic.w	r5, r4, ip
 8003afe:	684e      	ldr	r6, [r1, #4]
 8003b00:	f416 1f80 	tst.w	r6, #1048576	; 0x100000
 8003b04:	d001      	beq.n	8003b0a <HAL_GPIO_Init+0x86>
 8003b06:	ea4c 0504 	orr.w	r5, ip, r4
 8003b0a:	4c4b      	ldr	r4, [pc, #300]	; (8003c38 <HAL_GPIO_Init+0x1b4>)
 8003b0c:	60a5      	str	r5, [r4, #8]
 8003b0e:	68e4      	ldr	r4, [r4, #12]
 8003b10:	ea02 0504 	and.w	r5, r2, r4
 8003b14:	684e      	ldr	r6, [r1, #4]
 8003b16:	f416 1f00 	tst.w	r6, #2097152	; 0x200000
 8003b1a:	d001      	beq.n	8003b20 <HAL_GPIO_Init+0x9c>
 8003b1c:	ea4c 0504 	orr.w	r5, ip, r4
 8003b20:	4c45      	ldr	r4, [pc, #276]	; (8003c38 <HAL_GPIO_Init+0x1b4>)
 8003b22:	60e5      	str	r5, [r4, #12]
 8003b24:	6864      	ldr	r4, [r4, #4]
 8003b26:	ea02 0504 	and.w	r5, r2, r4
 8003b2a:	684e      	ldr	r6, [r1, #4]
 8003b2c:	f416 3f00 	tst.w	r6, #131072	; 0x20000
 8003b30:	d001      	beq.n	8003b36 <HAL_GPIO_Init+0xb2>
 8003b32:	ea4c 0504 	orr.w	r5, ip, r4
 8003b36:	4c40      	ldr	r4, [pc, #256]	; (8003c38 <HAL_GPIO_Init+0x1b4>)
 8003b38:	6065      	str	r5, [r4, #4]
 8003b3a:	6824      	ldr	r4, [r4, #0]
 8003b3c:	4022      	ands	r2, r4
 8003b3e:	684d      	ldr	r5, [r1, #4]
 8003b40:	f415 3f80 	tst.w	r5, #65536	; 0x10000
 8003b44:	d001      	beq.n	8003b4a <HAL_GPIO_Init+0xc6>
 8003b46:	ea4c 0204 	orr.w	r2, ip, r4
 8003b4a:	4c3b      	ldr	r4, [pc, #236]	; (8003c38 <HAL_GPIO_Init+0x1b4>)
 8003b4c:	6022      	str	r2, [r4, #0]
 8003b4e:	3301      	adds	r3, #1
 8003b50:	2b0f      	cmp	r3, #15
 8003b52:	d86b      	bhi.n	8003c2c <HAL_GPIO_Init+0x1a8>
 8003b54:	2201      	movs	r2, #1
 8003b56:	409a      	lsls	r2, r3
 8003b58:	680c      	ldr	r4, [r1, #0]
 8003b5a:	ea04 0c02 	and.w	ip, r4, r2
 8003b5e:	ea32 0404 	bics.w	r4, r2, r4
 8003b62:	d1f4      	bne.n	8003b4e <HAL_GPIO_Init+0xca>
 8003b64:	684c      	ldr	r4, [r1, #4]
 8003b66:	f004 0403 	and.w	r4, r4, #3
 8003b6a:	3c01      	subs	r4, #1
 8003b6c:	2c01      	cmp	r4, #1
 8003b6e:	d990      	bls.n	8003a92 <HAL_GPIO_Init+0xe>
 8003b70:	684a      	ldr	r2, [r1, #4]
 8003b72:	f002 0203 	and.w	r2, r2, #3
 8003b76:	2a03      	cmp	r2, #3
 8003b78:	d009      	beq.n	8003b8e <HAL_GPIO_Init+0x10a>
 8003b7a:	68c4      	ldr	r4, [r0, #12]
 8003b7c:	005d      	lsls	r5, r3, #1
 8003b7e:	2203      	movs	r2, #3
 8003b80:	40aa      	lsls	r2, r5
 8003b82:	ea24 0402 	bic.w	r4, r4, r2
 8003b86:	688a      	ldr	r2, [r1, #8]
 8003b88:	40aa      	lsls	r2, r5
 8003b8a:	4322      	orrs	r2, r4
 8003b8c:	60c2      	str	r2, [r0, #12]
 8003b8e:	684a      	ldr	r2, [r1, #4]
 8003b90:	f002 0203 	and.w	r2, r2, #3
 8003b94:	2a02      	cmp	r2, #2
 8003b96:	d090      	beq.n	8003aba <HAL_GPIO_Init+0x36>
 8003b98:	6804      	ldr	r4, [r0, #0]
 8003b9a:	ea4f 0e43 	mov.w	lr, r3, lsl #1
 8003b9e:	2203      	movs	r2, #3
 8003ba0:	fa02 f20e 	lsl.w	r2, r2, lr
 8003ba4:	ea24 0402 	bic.w	r4, r4, r2
 8003ba8:	684a      	ldr	r2, [r1, #4]
 8003baa:	f002 0203 	and.w	r2, r2, #3
 8003bae:	fa02 f20e 	lsl.w	r2, r2, lr
 8003bb2:	4322      	orrs	r2, r4
 8003bb4:	6002      	str	r2, [r0, #0]
 8003bb6:	684a      	ldr	r2, [r1, #4]
 8003bb8:	f412 3f40 	tst.w	r2, #196608	; 0x30000
 8003bbc:	d0c7      	beq.n	8003b4e <HAL_GPIO_Init+0xca>
 8003bbe:	2200      	movs	r2, #0
 8003bc0:	9201      	str	r2, [sp, #4]
 8003bc2:	4a1e      	ldr	r2, [pc, #120]	; (8003c3c <HAL_GPIO_Init+0x1b8>)
 8003bc4:	6c54      	ldr	r4, [r2, #68]	; 0x44
 8003bc6:	f444 4480 	orr.w	r4, r4, #16384	; 0x4000
 8003bca:	6454      	str	r4, [r2, #68]	; 0x44
 8003bcc:	6c52      	ldr	r2, [r2, #68]	; 0x44
 8003bce:	f402 4280 	and.w	r2, r2, #16384	; 0x4000
 8003bd2:	9201      	str	r2, [sp, #4]
 8003bd4:	9a01      	ldr	r2, [sp, #4]
 8003bd6:	089c      	lsrs	r4, r3, #2
 8003bd8:	1ca5      	adds	r5, r4, #2
 8003bda:	4a16      	ldr	r2, [pc, #88]	; (8003c34 <HAL_GPIO_Init+0x1b0>)
 8003bdc:	f852 5025 	ldr.w	r5, [r2, r5, lsl #2]
 8003be0:	f003 0203 	and.w	r2, r3, #3
 8003be4:	ea4f 0e82 	mov.w	lr, r2, lsl #2
 8003be8:	220f      	movs	r2, #15
 8003bea:	fa02 f20e 	lsl.w	r2, r2, lr
 8003bee:	ea25 0502 	bic.w	r5, r5, r2
 8003bf2:	4a13      	ldr	r2, [pc, #76]	; (8003c40 <HAL_GPIO_Init+0x1bc>)
 8003bf4:	4290      	cmp	r0, r2
 8003bf6:	f43f af74 	beq.w	8003ae2 <HAL_GPIO_Init+0x5e>
 8003bfa:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 8003bfe:	4290      	cmp	r0, r2
 8003c00:	d00e      	beq.n	8003c20 <HAL_GPIO_Init+0x19c>
 8003c02:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 8003c06:	4290      	cmp	r0, r2
 8003c08:	d00c      	beq.n	8003c24 <HAL_GPIO_Init+0x1a0>
 8003c0a:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 8003c0e:	4290      	cmp	r0, r2
 8003c10:	d00a      	beq.n	8003c28 <HAL_GPIO_Init+0x1a4>
 8003c12:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 8003c16:	4290      	cmp	r0, r2
 8003c18:	f43f af61 	beq.w	8003ade <HAL_GPIO_Init+0x5a>
 8003c1c:	2207      	movs	r2, #7
 8003c1e:	e761      	b.n	8003ae4 <HAL_GPIO_Init+0x60>
 8003c20:	2201      	movs	r2, #1
 8003c22:	e75f      	b.n	8003ae4 <HAL_GPIO_Init+0x60>
 8003c24:	2202      	movs	r2, #2
 8003c26:	e75d      	b.n	8003ae4 <HAL_GPIO_Init+0x60>
 8003c28:	2203      	movs	r2, #3
 8003c2a:	e75b      	b.n	8003ae4 <HAL_GPIO_Init+0x60>
 8003c2c:	b002      	add	sp, #8
 8003c2e:	bd70      	pop	{r4, r5, r6, pc}
 8003c30:	4770      	bx	lr
 8003c32:	bf00      	nop
 8003c34:	40013800 	.word	0x40013800
 8003c38:	40013c00 	.word	0x40013c00
 8003c3c:	40023800 	.word	0x40023800
 8003c40:	40020000 	.word	0x40020000

08003c44 <HAL_GPIO_DeInit>:
 8003c44:	2300      	movs	r3, #0
 8003c46:	2b0f      	cmp	r3, #15
 8003c48:	d87c      	bhi.n	8003d44 <HAL_GPIO_DeInit+0x100>
 8003c4a:	b5f0      	push	{r4, r5, r6, r7, lr}
 8003c4c:	e02d      	b.n	8003caa <HAL_GPIO_DeInit+0x66>
 8003c4e:	2504      	movs	r5, #4
 8003c50:	e000      	b.n	8003c54 <HAL_GPIO_DeInit+0x10>
 8003c52:	2500      	movs	r5, #0
 8003c54:	fa05 fc0c 	lsl.w	ip, r5, ip
 8003c58:	45a4      	cmp	ip, r4
 8003c5a:	d057      	beq.n	8003d0c <HAL_GPIO_DeInit+0xc8>
 8003c5c:	6804      	ldr	r4, [r0, #0]
 8003c5e:	005d      	lsls	r5, r3, #1
 8003c60:	f04f 0c03 	mov.w	ip, #3
 8003c64:	fa0c fc05 	lsl.w	ip, ip, r5
 8003c68:	ea24 040c 	bic.w	r4, r4, ip
 8003c6c:	6004      	str	r4, [r0, #0]
 8003c6e:	ea4f 0ed3 	mov.w	lr, r3, lsr #3
 8003c72:	f10e 0e08 	add.w	lr, lr, #8
 8003c76:	f850 402e 	ldr.w	r4, [r0, lr, lsl #2]
 8003c7a:	f003 0507 	and.w	r5, r3, #7
 8003c7e:	00ae      	lsls	r6, r5, #2
 8003c80:	250f      	movs	r5, #15
 8003c82:	40b5      	lsls	r5, r6
 8003c84:	ea24 0405 	bic.w	r4, r4, r5
 8003c88:	f840 402e 	str.w	r4, [r0, lr, lsl #2]
 8003c8c:	68c4      	ldr	r4, [r0, #12]
 8003c8e:	ea24 040c 	bic.w	r4, r4, ip
 8003c92:	60c4      	str	r4, [r0, #12]
 8003c94:	6844      	ldr	r4, [r0, #4]
 8003c96:	ea24 0202 	bic.w	r2, r4, r2
 8003c9a:	6042      	str	r2, [r0, #4]
 8003c9c:	6882      	ldr	r2, [r0, #8]
 8003c9e:	ea22 020c 	bic.w	r2, r2, ip
 8003ca2:	6082      	str	r2, [r0, #8]
 8003ca4:	3301      	adds	r3, #1
 8003ca6:	2b0f      	cmp	r3, #15
 8003ca8:	d84b      	bhi.n	8003d42 <HAL_GPIO_DeInit+0xfe>
 8003caa:	2201      	movs	r2, #1
 8003cac:	409a      	lsls	r2, r3
 8003cae:	ea02 0601 	and.w	r6, r2, r1
 8003cb2:	ea32 0401 	bics.w	r4, r2, r1
 8003cb6:	d1f5      	bne.n	8003ca4 <HAL_GPIO_DeInit+0x60>
 8003cb8:	ea4f 0e93 	mov.w	lr, r3, lsr #2
 8003cbc:	f10e 0502 	add.w	r5, lr, #2
 8003cc0:	4c21      	ldr	r4, [pc, #132]	; (8003d48 <HAL_GPIO_DeInit+0x104>)
 8003cc2:	f854 4025 	ldr.w	r4, [r4, r5, lsl #2]
 8003cc6:	f003 0c03 	and.w	ip, r3, #3
 8003cca:	ea4f 0c8c 	mov.w	ip, ip, lsl #2
 8003cce:	250f      	movs	r5, #15
 8003cd0:	fa05 f70c 	lsl.w	r7, r5, ip
 8003cd4:	403c      	ands	r4, r7
 8003cd6:	4d1d      	ldr	r5, [pc, #116]	; (8003d4c <HAL_GPIO_DeInit+0x108>)
 8003cd8:	42a8      	cmp	r0, r5
 8003cda:	d0ba      	beq.n	8003c52 <HAL_GPIO_DeInit+0xe>
 8003cdc:	f505 6580 	add.w	r5, r5, #1024	; 0x400
 8003ce0:	42a8      	cmp	r0, r5
 8003ce2:	d00d      	beq.n	8003d00 <HAL_GPIO_DeInit+0xbc>
 8003ce4:	f505 6580 	add.w	r5, r5, #1024	; 0x400
 8003ce8:	42a8      	cmp	r0, r5
 8003cea:	d00b      	beq.n	8003d04 <HAL_GPIO_DeInit+0xc0>
 8003cec:	f505 6580 	add.w	r5, r5, #1024	; 0x400
 8003cf0:	42a8      	cmp	r0, r5
 8003cf2:	d009      	beq.n	8003d08 <HAL_GPIO_DeInit+0xc4>
 8003cf4:	f505 6580 	add.w	r5, r5, #1024	; 0x400
 8003cf8:	42a8      	cmp	r0, r5
 8003cfa:	d0a8      	beq.n	8003c4e <HAL_GPIO_DeInit+0xa>
 8003cfc:	2507      	movs	r5, #7
 8003cfe:	e7a9      	b.n	8003c54 <HAL_GPIO_DeInit+0x10>
 8003d00:	2501      	movs	r5, #1
 8003d02:	e7a7      	b.n	8003c54 <HAL_GPIO_DeInit+0x10>
 8003d04:	2502      	movs	r5, #2
 8003d06:	e7a5      	b.n	8003c54 <HAL_GPIO_DeInit+0x10>
 8003d08:	2503      	movs	r5, #3
 8003d0a:	e7a3      	b.n	8003c54 <HAL_GPIO_DeInit+0x10>
 8003d0c:	4c10      	ldr	r4, [pc, #64]	; (8003d50 <HAL_GPIO_DeInit+0x10c>)
 8003d0e:	6825      	ldr	r5, [r4, #0]
 8003d10:	ea25 0506 	bic.w	r5, r5, r6
 8003d14:	6025      	str	r5, [r4, #0]
 8003d16:	6865      	ldr	r5, [r4, #4]
 8003d18:	ea25 0506 	bic.w	r5, r5, r6
 8003d1c:	6065      	str	r5, [r4, #4]
 8003d1e:	68e5      	ldr	r5, [r4, #12]
 8003d20:	ea25 0506 	bic.w	r5, r5, r6
 8003d24:	60e5      	str	r5, [r4, #12]
 8003d26:	68a5      	ldr	r5, [r4, #8]
 8003d28:	ea25 0606 	bic.w	r6, r5, r6
 8003d2c:	60a6      	str	r6, [r4, #8]
 8003d2e:	4e06      	ldr	r6, [pc, #24]	; (8003d48 <HAL_GPIO_DeInit+0x104>)
 8003d30:	f10e 0402 	add.w	r4, lr, #2
 8003d34:	f856 5024 	ldr.w	r5, [r6, r4, lsl #2]
 8003d38:	ea25 0507 	bic.w	r5, r5, r7
 8003d3c:	f846 5024 	str.w	r5, [r6, r4, lsl #2]
 8003d40:	e78c      	b.n	8003c5c <HAL_GPIO_DeInit+0x18>
 8003d42:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8003d44:	4770      	bx	lr
 8003d46:	bf00      	nop
 8003d48:	40013800 	.word	0x40013800
 8003d4c:	40020000 	.word	0x40020000
 8003d50:	40013c00 	.word	0x40013c00

08003d54 <HAL_GPIO_WritePin>:
 8003d54:	b10a      	cbz	r2, 8003d5a <HAL_GPIO_WritePin+0x6>
 8003d56:	6181      	str	r1, [r0, #24]
 8003d58:	4770      	bx	lr
 8003d5a:	0409      	lsls	r1, r1, #16
 8003d5c:	6181      	str	r1, [r0, #24]
 8003d5e:	4770      	bx	lr

08003d60 <I2C_Flush_DR>:
 8003d60:	6803      	ldr	r3, [r0, #0]
 8003d62:	695a      	ldr	r2, [r3, #20]
 8003d64:	f012 0f80 	tst.w	r2, #128	; 0x80
 8003d68:	d001      	beq.n	8003d6e <I2C_Flush_DR+0xe>
 8003d6a:	2200      	movs	r2, #0
 8003d6c:	611a      	str	r2, [r3, #16]
 8003d6e:	4770      	bx	lr

08003d70 <I2C_Master_SB>:
 8003d70:	f890 303e 	ldrb.w	r3, [r0, #62]	; 0x3e
 8003d74:	b2db      	uxtb	r3, r3
 8003d76:	2b40      	cmp	r3, #64	; 0x40
 8003d78:	d010      	beq.n	8003d9c <I2C_Master_SB+0x2c>
 8003d7a:	6903      	ldr	r3, [r0, #16]
 8003d7c:	f5b3 4f80 	cmp.w	r3, #16384	; 0x4000
 8003d80:	d01b      	beq.n	8003dba <I2C_Master_SB+0x4a>
 8003d82:	6d03      	ldr	r3, [r0, #80]	; 0x50
 8003d84:	2b00      	cmp	r3, #0
 8003d86:	d139      	bne.n	8003dfc <I2C_Master_SB+0x8c>
 8003d88:	6c43      	ldr	r3, [r0, #68]	; 0x44
 8003d8a:	f3c3 13c8 	ubfx	r3, r3, #7, #9
 8003d8e:	6802      	ldr	r2, [r0, #0]
 8003d90:	f003 0306 	and.w	r3, r3, #6
 8003d94:	f043 03f0 	orr.w	r3, r3, #240	; 0xf0
 8003d98:	6113      	str	r3, [r2, #16]
 8003d9a:	4770      	bx	lr
 8003d9c:	6d03      	ldr	r3, [r0, #80]	; 0x50
 8003d9e:	b92b      	cbnz	r3, 8003dac <I2C_Master_SB+0x3c>
 8003da0:	6c43      	ldr	r3, [r0, #68]	; 0x44
 8003da2:	6802      	ldr	r2, [r0, #0]
 8003da4:	f003 03fe 	and.w	r3, r3, #254	; 0xfe
 8003da8:	6113      	str	r3, [r2, #16]
 8003daa:	4770      	bx	lr
 8003dac:	6c43      	ldr	r3, [r0, #68]	; 0x44
 8003dae:	6802      	ldr	r2, [r0, #0]
 8003db0:	f043 0301 	orr.w	r3, r3, #1
 8003db4:	b2db      	uxtb	r3, r3
 8003db6:	6113      	str	r3, [r2, #16]
 8003db8:	4770      	bx	lr
 8003dba:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 8003dbe:	b2db      	uxtb	r3, r3
 8003dc0:	2b21      	cmp	r3, #33	; 0x21
 8003dc2:	d00f      	beq.n	8003de4 <I2C_Master_SB+0x74>
 8003dc4:	6c43      	ldr	r3, [r0, #68]	; 0x44
 8003dc6:	6802      	ldr	r2, [r0, #0]
 8003dc8:	f043 0301 	orr.w	r3, r3, #1
 8003dcc:	b2db      	uxtb	r3, r3
 8003dce:	6113      	str	r3, [r2, #16]
 8003dd0:	6b43      	ldr	r3, [r0, #52]	; 0x34
 8003dd2:	b16b      	cbz	r3, 8003df0 <I2C_Master_SB+0x80>
 8003dd4:	6bdb      	ldr	r3, [r3, #60]	; 0x3c
 8003dd6:	b15b      	cbz	r3, 8003df0 <I2C_Master_SB+0x80>
 8003dd8:	6802      	ldr	r2, [r0, #0]
 8003dda:	6853      	ldr	r3, [r2, #4]
 8003ddc:	f443 6300 	orr.w	r3, r3, #2048	; 0x800
 8003de0:	6053      	str	r3, [r2, #4]
 8003de2:	4770      	bx	lr
 8003de4:	6c43      	ldr	r3, [r0, #68]	; 0x44
 8003de6:	6802      	ldr	r2, [r0, #0]
 8003de8:	f003 03fe 	and.w	r3, r3, #254	; 0xfe
 8003dec:	6113      	str	r3, [r2, #16]
 8003dee:	e7ef      	b.n	8003dd0 <I2C_Master_SB+0x60>
 8003df0:	6b83      	ldr	r3, [r0, #56]	; 0x38
 8003df2:	b133      	cbz	r3, 8003e02 <I2C_Master_SB+0x92>
 8003df4:	6bdb      	ldr	r3, [r3, #60]	; 0x3c
 8003df6:	2b00      	cmp	r3, #0
 8003df8:	d1ee      	bne.n	8003dd8 <I2C_Master_SB+0x68>
 8003dfa:	e002      	b.n	8003e02 <I2C_Master_SB+0x92>
 8003dfc:	6d03      	ldr	r3, [r0, #80]	; 0x50
 8003dfe:	2b01      	cmp	r3, #1
 8003e00:	d000      	beq.n	8003e04 <I2C_Master_SB+0x94>
 8003e02:	4770      	bx	lr
 8003e04:	6c43      	ldr	r3, [r0, #68]	; 0x44
 8003e06:	f3c3 13c8 	ubfx	r3, r3, #7, #9
 8003e0a:	6802      	ldr	r2, [r0, #0]
 8003e0c:	f003 0306 	and.w	r3, r3, #6
 8003e10:	f043 03f1 	orr.w	r3, r3, #241	; 0xf1
 8003e14:	6113      	str	r3, [r2, #16]
 8003e16:	e7f4      	b.n	8003e02 <I2C_Master_SB+0x92>

08003e18 <I2C_Master_ADD10>:
 8003e18:	6c43      	ldr	r3, [r0, #68]	; 0x44
 8003e1a:	6802      	ldr	r2, [r0, #0]
 8003e1c:	b2db      	uxtb	r3, r3
 8003e1e:	6113      	str	r3, [r2, #16]
 8003e20:	6b43      	ldr	r3, [r0, #52]	; 0x34
 8003e22:	b13b      	cbz	r3, 8003e34 <I2C_Master_ADD10+0x1c>
 8003e24:	6bdb      	ldr	r3, [r3, #60]	; 0x3c
 8003e26:	b12b      	cbz	r3, 8003e34 <I2C_Master_ADD10+0x1c>
 8003e28:	6802      	ldr	r2, [r0, #0]
 8003e2a:	6853      	ldr	r3, [r2, #4]
 8003e2c:	f443 6300 	orr.w	r3, r3, #2048	; 0x800
 8003e30:	6053      	str	r3, [r2, #4]
 8003e32:	4770      	bx	lr
 8003e34:	6b83      	ldr	r3, [r0, #56]	; 0x38
 8003e36:	2b00      	cmp	r3, #0
 8003e38:	d0fb      	beq.n	8003e32 <I2C_Master_ADD10+0x1a>
 8003e3a:	6bdb      	ldr	r3, [r3, #60]	; 0x3c
 8003e3c:	2b00      	cmp	r3, #0
 8003e3e:	d1f3      	bne.n	8003e28 <I2C_Master_ADD10+0x10>
 8003e40:	e7f7      	b.n	8003e32 <I2C_Master_ADD10+0x1a>

08003e42 <I2C_Master_ADDR>:
 8003e42:	b410      	push	{r4}
 8003e44:	b08b      	sub	sp, #44	; 0x2c
 8003e46:	f890 303e 	ldrb.w	r3, [r0, #62]	; 0x3e
 8003e4a:	b2da      	uxtb	r2, r3
 8003e4c:	6ac1      	ldr	r1, [r0, #44]	; 0x2c
 8003e4e:	6b04      	ldr	r4, [r0, #48]	; 0x30
 8003e50:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 8003e54:	b2db      	uxtb	r3, r3
 8003e56:	2b22      	cmp	r3, #34	; 0x22
 8003e58:	d00b      	beq.n	8003e72 <I2C_Master_ADDR+0x30>
 8003e5a:	2300      	movs	r3, #0
 8003e5c:	9309      	str	r3, [sp, #36]	; 0x24
 8003e5e:	6803      	ldr	r3, [r0, #0]
 8003e60:	695a      	ldr	r2, [r3, #20]
 8003e62:	9209      	str	r2, [sp, #36]	; 0x24
 8003e64:	699b      	ldr	r3, [r3, #24]
 8003e66:	9309      	str	r3, [sp, #36]	; 0x24
 8003e68:	9b09      	ldr	r3, [sp, #36]	; 0x24
 8003e6a:	b00b      	add	sp, #44	; 0x2c
 8003e6c:	f85d 4b04 	ldr.w	r4, [sp], #4
 8003e70:	4770      	bx	lr
 8003e72:	6d03      	ldr	r3, [r0, #80]	; 0x50
 8003e74:	b90b      	cbnz	r3, 8003e7a <I2C_Master_ADDR+0x38>
 8003e76:	2a40      	cmp	r2, #64	; 0x40
 8003e78:	d017      	beq.n	8003eaa <I2C_Master_ADDR+0x68>
 8003e7a:	6d03      	ldr	r3, [r0, #80]	; 0x50
 8003e7c:	b91b      	cbnz	r3, 8003e86 <I2C_Master_ADDR+0x44>
 8003e7e:	6903      	ldr	r3, [r0, #16]
 8003e80:	f5b3 4f40 	cmp.w	r3, #49152	; 0xc000
 8003e84:	d019      	beq.n	8003eba <I2C_Master_ADDR+0x78>
 8003e86:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8003e88:	b29b      	uxth	r3, r3
 8003e8a:	2b00      	cmp	r3, #0
 8003e8c:	d125      	bne.n	8003eda <I2C_Master_ADDR+0x98>
 8003e8e:	9302      	str	r3, [sp, #8]
 8003e90:	6803      	ldr	r3, [r0, #0]
 8003e92:	695a      	ldr	r2, [r3, #20]
 8003e94:	9202      	str	r2, [sp, #8]
 8003e96:	699a      	ldr	r2, [r3, #24]
 8003e98:	9202      	str	r2, [sp, #8]
 8003e9a:	9a02      	ldr	r2, [sp, #8]
 8003e9c:	681a      	ldr	r2, [r3, #0]
 8003e9e:	f442 7200 	orr.w	r2, r2, #512	; 0x200
 8003ea2:	601a      	str	r2, [r3, #0]
 8003ea4:	2300      	movs	r3, #0
 8003ea6:	6503      	str	r3, [r0, #80]	; 0x50
 8003ea8:	e7df      	b.n	8003e6a <I2C_Master_ADDR+0x28>
 8003eaa:	9300      	str	r3, [sp, #0]
 8003eac:	6803      	ldr	r3, [r0, #0]
 8003eae:	695a      	ldr	r2, [r3, #20]
 8003eb0:	9200      	str	r2, [sp, #0]
 8003eb2:	699b      	ldr	r3, [r3, #24]
 8003eb4:	9300      	str	r3, [sp, #0]
 8003eb6:	9b00      	ldr	r3, [sp, #0]
 8003eb8:	e7d7      	b.n	8003e6a <I2C_Master_ADDR+0x28>
 8003eba:	2300      	movs	r3, #0
 8003ebc:	9301      	str	r3, [sp, #4]
 8003ebe:	6803      	ldr	r3, [r0, #0]
 8003ec0:	695a      	ldr	r2, [r3, #20]
 8003ec2:	9201      	str	r2, [sp, #4]
 8003ec4:	699a      	ldr	r2, [r3, #24]
 8003ec6:	9201      	str	r2, [sp, #4]
 8003ec8:	9a01      	ldr	r2, [sp, #4]
 8003eca:	681a      	ldr	r2, [r3, #0]
 8003ecc:	f442 7280 	orr.w	r2, r2, #256	; 0x100
 8003ed0:	601a      	str	r2, [r3, #0]
 8003ed2:	6d03      	ldr	r3, [r0, #80]	; 0x50
 8003ed4:	3301      	adds	r3, #1
 8003ed6:	6503      	str	r3, [r0, #80]	; 0x50
 8003ed8:	e7c7      	b.n	8003e6a <I2C_Master_ADDR+0x28>
 8003eda:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8003edc:	b29b      	uxth	r3, r3
 8003ede:	2b01      	cmp	r3, #1
 8003ee0:	d025      	beq.n	8003f2e <I2C_Master_ADDR+0xec>
 8003ee2:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8003ee4:	b29b      	uxth	r3, r3
 8003ee6:	2b02      	cmp	r3, #2
 8003ee8:	d07b      	beq.n	8003fe2 <I2C_Master_ADDR+0x1a0>
 8003eea:	6802      	ldr	r2, [r0, #0]
 8003eec:	6813      	ldr	r3, [r2, #0]
 8003eee:	f443 6380 	orr.w	r3, r3, #1024	; 0x400
 8003ef2:	6013      	str	r3, [r2, #0]
 8003ef4:	6803      	ldr	r3, [r0, #0]
 8003ef6:	685a      	ldr	r2, [r3, #4]
 8003ef8:	f412 6f00 	tst.w	r2, #2048	; 0x800
 8003efc:	d00e      	beq.n	8003f1c <I2C_Master_ADDR+0xda>
 8003efe:	f511 3f80 	cmn.w	r1, #65536	; 0x10000
 8003f02:	d007      	beq.n	8003f14 <I2C_Master_ADDR+0xd2>
 8003f04:	2901      	cmp	r1, #1
 8003f06:	d005      	beq.n	8003f14 <I2C_Master_ADDR+0xd2>
 8003f08:	2908      	cmp	r1, #8
 8003f0a:	d003      	beq.n	8003f14 <I2C_Master_ADDR+0xd2>
 8003f0c:	2910      	cmp	r1, #16
 8003f0e:	d001      	beq.n	8003f14 <I2C_Master_ADDR+0xd2>
 8003f10:	2920      	cmp	r1, #32
 8003f12:	d103      	bne.n	8003f1c <I2C_Master_ADDR+0xda>
 8003f14:	685a      	ldr	r2, [r3, #4]
 8003f16:	f442 5280 	orr.w	r2, r2, #4096	; 0x1000
 8003f1a:	605a      	str	r2, [r3, #4]
 8003f1c:	2300      	movs	r3, #0
 8003f1e:	9308      	str	r3, [sp, #32]
 8003f20:	6803      	ldr	r3, [r0, #0]
 8003f22:	695a      	ldr	r2, [r3, #20]
 8003f24:	9208      	str	r2, [sp, #32]
 8003f26:	699b      	ldr	r3, [r3, #24]
 8003f28:	9308      	str	r3, [sp, #32]
 8003f2a:	9b08      	ldr	r3, [sp, #32]
 8003f2c:	e7ba      	b.n	8003ea4 <I2C_Master_ADDR+0x62>
 8003f2e:	f511 3f80 	cmn.w	r1, #65536	; 0x10000
 8003f32:	d011      	beq.n	8003f58 <I2C_Master_ADDR+0x116>
 8003f34:	2908      	cmp	r1, #8
 8003f36:	d034      	beq.n	8003fa2 <I2C_Master_ADDR+0x160>
 8003f38:	2920      	cmp	r1, #32
 8003f3a:	d032      	beq.n	8003fa2 <I2C_Master_ADDR+0x160>
 8003f3c:	2c12      	cmp	r4, #18
 8003f3e:	d02e      	beq.n	8003f9e <I2C_Master_ADDR+0x15c>
 8003f40:	2904      	cmp	r1, #4
 8003f42:	d040      	beq.n	8003fc6 <I2C_Master_ADDR+0x184>
 8003f44:	2902      	cmp	r1, #2
 8003f46:	d03e      	beq.n	8003fc6 <I2C_Master_ADDR+0x184>
 8003f48:	2910      	cmp	r1, #16
 8003f4a:	d03c      	beq.n	8003fc6 <I2C_Master_ADDR+0x184>
 8003f4c:	6802      	ldr	r2, [r0, #0]
 8003f4e:	6813      	ldr	r3, [r2, #0]
 8003f50:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8003f54:	6013      	str	r3, [r2, #0]
 8003f56:	e03b      	b.n	8003fd0 <I2C_Master_ADDR+0x18e>
 8003f58:	6802      	ldr	r2, [r0, #0]
 8003f5a:	6813      	ldr	r3, [r2, #0]
 8003f5c:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8003f60:	6013      	str	r3, [r2, #0]
 8003f62:	6803      	ldr	r3, [r0, #0]
 8003f64:	685a      	ldr	r2, [r3, #4]
 8003f66:	f412 6f00 	tst.w	r2, #2048	; 0x800
 8003f6a:	d00c      	beq.n	8003f86 <I2C_Master_ADDR+0x144>
 8003f6c:	681a      	ldr	r2, [r3, #0]
 8003f6e:	f422 6280 	bic.w	r2, r2, #1024	; 0x400
 8003f72:	601a      	str	r2, [r3, #0]
 8003f74:	2300      	movs	r3, #0
 8003f76:	9303      	str	r3, [sp, #12]
 8003f78:	6803      	ldr	r3, [r0, #0]
 8003f7a:	695a      	ldr	r2, [r3, #20]
 8003f7c:	9203      	str	r2, [sp, #12]
 8003f7e:	699b      	ldr	r3, [r3, #24]
 8003f80:	9303      	str	r3, [sp, #12]
 8003f82:	9b03      	ldr	r3, [sp, #12]
 8003f84:	e78e      	b.n	8003ea4 <I2C_Master_ADDR+0x62>
 8003f86:	2200      	movs	r2, #0
 8003f88:	9204      	str	r2, [sp, #16]
 8003f8a:	695a      	ldr	r2, [r3, #20]
 8003f8c:	9204      	str	r2, [sp, #16]
 8003f8e:	699a      	ldr	r2, [r3, #24]
 8003f90:	9204      	str	r2, [sp, #16]
 8003f92:	9a04      	ldr	r2, [sp, #16]
 8003f94:	681a      	ldr	r2, [r3, #0]
 8003f96:	f442 7200 	orr.w	r2, r2, #512	; 0x200
 8003f9a:	601a      	str	r2, [r3, #0]
 8003f9c:	e782      	b.n	8003ea4 <I2C_Master_ADDR+0x62>
 8003f9e:	2901      	cmp	r1, #1
 8003fa0:	d0ce      	beq.n	8003f40 <I2C_Master_ADDR+0xfe>
 8003fa2:	6802      	ldr	r2, [r0, #0]
 8003fa4:	6813      	ldr	r3, [r2, #0]
 8003fa6:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8003faa:	6013      	str	r3, [r2, #0]
 8003fac:	2300      	movs	r3, #0
 8003fae:	9306      	str	r3, [sp, #24]
 8003fb0:	6803      	ldr	r3, [r0, #0]
 8003fb2:	695a      	ldr	r2, [r3, #20]
 8003fb4:	9206      	str	r2, [sp, #24]
 8003fb6:	699a      	ldr	r2, [r3, #24]
 8003fb8:	9206      	str	r2, [sp, #24]
 8003fba:	9a06      	ldr	r2, [sp, #24]
 8003fbc:	681a      	ldr	r2, [r3, #0]
 8003fbe:	f442 7200 	orr.w	r2, r2, #512	; 0x200
 8003fc2:	601a      	str	r2, [r3, #0]
 8003fc4:	e76e      	b.n	8003ea4 <I2C_Master_ADDR+0x62>
 8003fc6:	6802      	ldr	r2, [r0, #0]
 8003fc8:	6813      	ldr	r3, [r2, #0]
 8003fca:	f443 6380 	orr.w	r3, r3, #1024	; 0x400
 8003fce:	6013      	str	r3, [r2, #0]
 8003fd0:	2300      	movs	r3, #0
 8003fd2:	9305      	str	r3, [sp, #20]
 8003fd4:	6803      	ldr	r3, [r0, #0]
 8003fd6:	695a      	ldr	r2, [r3, #20]
 8003fd8:	9205      	str	r2, [sp, #20]
 8003fda:	699b      	ldr	r3, [r3, #24]
 8003fdc:	9305      	str	r3, [sp, #20]
 8003fde:	9b05      	ldr	r3, [sp, #20]
 8003fe0:	e760      	b.n	8003ea4 <I2C_Master_ADDR+0x62>
 8003fe2:	2904      	cmp	r1, #4
 8003fe4:	d00e      	beq.n	8004004 <I2C_Master_ADDR+0x1c2>
 8003fe6:	2902      	cmp	r1, #2
 8003fe8:	d00c      	beq.n	8004004 <I2C_Master_ADDR+0x1c2>
 8003fea:	2910      	cmp	r1, #16
 8003fec:	d00a      	beq.n	8004004 <I2C_Master_ADDR+0x1c2>
 8003fee:	6802      	ldr	r2, [r0, #0]
 8003ff0:	6813      	ldr	r3, [r2, #0]
 8003ff2:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8003ff6:	6013      	str	r3, [r2, #0]
 8003ff8:	6802      	ldr	r2, [r0, #0]
 8003ffa:	6813      	ldr	r3, [r2, #0]
 8003ffc:	f443 6300 	orr.w	r3, r3, #2048	; 0x800
 8004000:	6013      	str	r3, [r2, #0]
 8004002:	e004      	b.n	800400e <I2C_Master_ADDR+0x1cc>
 8004004:	6802      	ldr	r2, [r0, #0]
 8004006:	6813      	ldr	r3, [r2, #0]
 8004008:	f443 6380 	orr.w	r3, r3, #1024	; 0x400
 800400c:	6013      	str	r3, [r2, #0]
 800400e:	6803      	ldr	r3, [r0, #0]
 8004010:	685a      	ldr	r2, [r3, #4]
 8004012:	f412 6f00 	tst.w	r2, #2048	; 0x800
 8004016:	d00e      	beq.n	8004036 <I2C_Master_ADDR+0x1f4>
 8004018:	f511 3f80 	cmn.w	r1, #65536	; 0x10000
 800401c:	d007      	beq.n	800402e <I2C_Master_ADDR+0x1ec>
 800401e:	2901      	cmp	r1, #1
 8004020:	d005      	beq.n	800402e <I2C_Master_ADDR+0x1ec>
 8004022:	2908      	cmp	r1, #8
 8004024:	d003      	beq.n	800402e <I2C_Master_ADDR+0x1ec>
 8004026:	2910      	cmp	r1, #16
 8004028:	d001      	beq.n	800402e <I2C_Master_ADDR+0x1ec>
 800402a:	2920      	cmp	r1, #32
 800402c:	d103      	bne.n	8004036 <I2C_Master_ADDR+0x1f4>
 800402e:	685a      	ldr	r2, [r3, #4]
 8004030:	f442 5280 	orr.w	r2, r2, #4096	; 0x1000
 8004034:	605a      	str	r2, [r3, #4]
 8004036:	2300      	movs	r3, #0
 8004038:	9307      	str	r3, [sp, #28]
 800403a:	6803      	ldr	r3, [r0, #0]
 800403c:	695a      	ldr	r2, [r3, #20]
 800403e:	9207      	str	r2, [sp, #28]
 8004040:	699b      	ldr	r3, [r3, #24]
 8004042:	9307      	str	r3, [sp, #28]
 8004044:	9b07      	ldr	r3, [sp, #28]
 8004046:	e72d      	b.n	8003ea4 <I2C_Master_ADDR+0x62>

08004048 <I2C_SlaveTransmit_BTF>:
 8004048:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 800404a:	b29b      	uxth	r3, r3
 800404c:	b15b      	cbz	r3, 8004066 <I2C_SlaveTransmit_BTF+0x1e>
 800404e:	6a42      	ldr	r2, [r0, #36]	; 0x24
 8004050:	6803      	ldr	r3, [r0, #0]
 8004052:	7812      	ldrb	r2, [r2, #0]
 8004054:	611a      	str	r2, [r3, #16]
 8004056:	6a43      	ldr	r3, [r0, #36]	; 0x24
 8004058:	3301      	adds	r3, #1
 800405a:	6243      	str	r3, [r0, #36]	; 0x24
 800405c:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 800405e:	b29b      	uxth	r3, r3
 8004060:	3b01      	subs	r3, #1
 8004062:	b29b      	uxth	r3, r3
 8004064:	8543      	strh	r3, [r0, #42]	; 0x2a
 8004066:	4770      	bx	lr

08004068 <I2C_SlaveReceive_BTF>:
 8004068:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 800406a:	b29b      	uxth	r3, r3
 800406c:	b15b      	cbz	r3, 8004086 <I2C_SlaveReceive_BTF+0x1e>
 800406e:	6803      	ldr	r3, [r0, #0]
 8004070:	691a      	ldr	r2, [r3, #16]
 8004072:	6a43      	ldr	r3, [r0, #36]	; 0x24
 8004074:	701a      	strb	r2, [r3, #0]
 8004076:	6a43      	ldr	r3, [r0, #36]	; 0x24
 8004078:	3301      	adds	r3, #1
 800407a:	6243      	str	r3, [r0, #36]	; 0x24
 800407c:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 800407e:	b29b      	uxth	r3, r3
 8004080:	3b01      	subs	r3, #1
 8004082:	b29b      	uxth	r3, r3
 8004084:	8543      	strh	r3, [r0, #42]	; 0x2a
 8004086:	4770      	bx	lr

08004088 <I2C_WaitOnSTOPRequestThroughIT>:
 8004088:	b082      	sub	sp, #8
 800408a:	2300      	movs	r3, #0
 800408c:	9301      	str	r3, [sp, #4]
 800408e:	4b0e      	ldr	r3, [pc, #56]	; (80040c8 <I2C_WaitOnSTOPRequestThroughIT+0x40>)
 8004090:	681b      	ldr	r3, [r3, #0]
 8004092:	08db      	lsrs	r3, r3, #3
 8004094:	4a0d      	ldr	r2, [pc, #52]	; (80040cc <I2C_WaitOnSTOPRequestThroughIT+0x44>)
 8004096:	fba2 2303 	umull	r2, r3, r2, r3
 800409a:	0a1b      	lsrs	r3, r3, #8
 800409c:	eb03 0383 	add.w	r3, r3, r3, lsl #2
 80040a0:	9301      	str	r3, [sp, #4]
 80040a2:	9b01      	ldr	r3, [sp, #4]
 80040a4:	3b01      	subs	r3, #1
 80040a6:	9301      	str	r3, [sp, #4]
 80040a8:	9b01      	ldr	r3, [sp, #4]
 80040aa:	b133      	cbz	r3, 80040ba <I2C_WaitOnSTOPRequestThroughIT+0x32>
 80040ac:	6803      	ldr	r3, [r0, #0]
 80040ae:	681b      	ldr	r3, [r3, #0]
 80040b0:	f413 7f00 	tst.w	r3, #512	; 0x200
 80040b4:	d1f5      	bne.n	80040a2 <I2C_WaitOnSTOPRequestThroughIT+0x1a>
 80040b6:	2000      	movs	r0, #0
 80040b8:	e004      	b.n	80040c4 <I2C_WaitOnSTOPRequestThroughIT+0x3c>
 80040ba:	6c03      	ldr	r3, [r0, #64]	; 0x40
 80040bc:	f043 0320 	orr.w	r3, r3, #32
 80040c0:	6403      	str	r3, [r0, #64]	; 0x40
 80040c2:	2001      	movs	r0, #1
 80040c4:	b002      	add	sp, #8
 80040c6:	4770      	bx	lr
 80040c8:	2000004c 	.word	0x2000004c
 80040cc:	14f8b589 	.word	0x14f8b589

080040d0 <I2C_IsAcknowledgeFailed>:
 80040d0:	6803      	ldr	r3, [r0, #0]
 80040d2:	695a      	ldr	r2, [r3, #20]
 80040d4:	f412 6f80 	tst.w	r2, #1024	; 0x400
 80040d8:	d101      	bne.n	80040de <I2C_IsAcknowledgeFailed+0xe>
 80040da:	2000      	movs	r0, #0
 80040dc:	4770      	bx	lr
 80040de:	f46f 6280 	mvn.w	r2, #1024	; 0x400
 80040e2:	615a      	str	r2, [r3, #20]
 80040e4:	2300      	movs	r3, #0
 80040e6:	6303      	str	r3, [r0, #48]	; 0x30
 80040e8:	2220      	movs	r2, #32
 80040ea:	f880 203d 	strb.w	r2, [r0, #61]	; 0x3d
 80040ee:	f880 303e 	strb.w	r3, [r0, #62]	; 0x3e
 80040f2:	6c02      	ldr	r2, [r0, #64]	; 0x40
 80040f4:	f042 0204 	orr.w	r2, r2, #4
 80040f8:	6402      	str	r2, [r0, #64]	; 0x40
 80040fa:	f880 303c 	strb.w	r3, [r0, #60]	; 0x3c
 80040fe:	2001      	movs	r0, #1
 8004100:	4770      	bx	lr

08004102 <I2C_ConvertOtherXferOptions>:
 8004102:	6ac3      	ldr	r3, [r0, #44]	; 0x2c
 8004104:	f5b3 0f2a 	cmp.w	r3, #11141120	; 0xaa0000
 8004108:	d004      	beq.n	8004114 <I2C_ConvertOtherXferOptions+0x12>
 800410a:	6ac3      	ldr	r3, [r0, #44]	; 0x2c
 800410c:	f1b3 4f2a 	cmp.w	r3, #2852126720	; 0xaa000000
 8004110:	d003      	beq.n	800411a <I2C_ConvertOtherXferOptions+0x18>
 8004112:	4770      	bx	lr
 8004114:	2301      	movs	r3, #1
 8004116:	62c3      	str	r3, [r0, #44]	; 0x2c
 8004118:	4770      	bx	lr
 800411a:	2308      	movs	r3, #8
 800411c:	62c3      	str	r3, [r0, #44]	; 0x2c
 800411e:	e7f8      	b.n	8004112 <I2C_ConvertOtherXferOptions+0x10>

08004120 <I2C_WaitOnFlagUntilTimeout>:
 8004120:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 8004124:	4606      	mov	r6, r0
 8004126:	460c      	mov	r4, r1
 8004128:	4617      	mov	r7, r2
 800412a:	4698      	mov	r8, r3
 800412c:	e03b      	b.n	80041a6 <I2C_WaitOnFlagUntilTimeout+0x86>
 800412e:	f002 fe49 	bl	8006dc4 <HAL_GetTick>
 8004132:	9b06      	ldr	r3, [sp, #24]
 8004134:	1ac0      	subs	r0, r0, r3
 8004136:	4540      	cmp	r0, r8
 8004138:	d802      	bhi.n	8004140 <I2C_WaitOnFlagUntilTimeout+0x20>
 800413a:	f1b8 0f00 	cmp.w	r8, #0
 800413e:	d132      	bne.n	80041a6 <I2C_WaitOnFlagUntilTimeout+0x86>
 8004140:	2d01      	cmp	r5, #1
 8004142:	d018      	beq.n	8004176 <I2C_WaitOnFlagUntilTimeout+0x56>
 8004144:	6833      	ldr	r3, [r6, #0]
 8004146:	699b      	ldr	r3, [r3, #24]
 8004148:	ea24 0303 	bic.w	r3, r4, r3
 800414c:	b29b      	uxth	r3, r3
 800414e:	fab3 f383 	clz	r3, r3
 8004152:	095b      	lsrs	r3, r3, #5
 8004154:	429f      	cmp	r7, r3
 8004156:	d126      	bne.n	80041a6 <I2C_WaitOnFlagUntilTimeout+0x86>
 8004158:	2300      	movs	r3, #0
 800415a:	6333      	str	r3, [r6, #48]	; 0x30
 800415c:	2220      	movs	r2, #32
 800415e:	f886 203d 	strb.w	r2, [r6, #61]	; 0x3d
 8004162:	f886 303e 	strb.w	r3, [r6, #62]	; 0x3e
 8004166:	6c32      	ldr	r2, [r6, #64]	; 0x40
 8004168:	f042 0220 	orr.w	r2, r2, #32
 800416c:	6432      	str	r2, [r6, #64]	; 0x40
 800416e:	f886 303c 	strb.w	r3, [r6, #60]	; 0x3c
 8004172:	2001      	movs	r0, #1
 8004174:	e027      	b.n	80041c6 <I2C_WaitOnFlagUntilTimeout+0xa6>
 8004176:	6833      	ldr	r3, [r6, #0]
 8004178:	695b      	ldr	r3, [r3, #20]
 800417a:	ea24 0303 	bic.w	r3, r4, r3
 800417e:	b29b      	uxth	r3, r3
 8004180:	fab3 f383 	clz	r3, r3
 8004184:	095b      	lsrs	r3, r3, #5
 8004186:	e7e5      	b.n	8004154 <I2C_WaitOnFlagUntilTimeout+0x34>
 8004188:	6833      	ldr	r3, [r6, #0]
 800418a:	695b      	ldr	r3, [r3, #20]
 800418c:	ea24 0c03 	bic.w	ip, r4, r3
 8004190:	fa1f fc8c 	uxth.w	ip, ip
 8004194:	fabc fc8c 	clz	ip, ip
 8004198:	ea4f 1c5c 	mov.w	ip, ip, lsr #5
 800419c:	4567      	cmp	r7, ip
 800419e:	d111      	bne.n	80041c4 <I2C_WaitOnFlagUntilTimeout+0xa4>
 80041a0:	f1b8 3fff 	cmp.w	r8, #4294967295
 80041a4:	d1c3      	bne.n	800412e <I2C_WaitOnFlagUntilTimeout+0xe>
 80041a6:	f3c4 4507 	ubfx	r5, r4, #16, #8
 80041aa:	2d01      	cmp	r5, #1
 80041ac:	d0ec      	beq.n	8004188 <I2C_WaitOnFlagUntilTimeout+0x68>
 80041ae:	6833      	ldr	r3, [r6, #0]
 80041b0:	699b      	ldr	r3, [r3, #24]
 80041b2:	ea24 0c03 	bic.w	ip, r4, r3
 80041b6:	fa1f fc8c 	uxth.w	ip, ip
 80041ba:	fabc fc8c 	clz	ip, ip
 80041be:	ea4f 1c5c 	mov.w	ip, ip, lsr #5
 80041c2:	e7eb      	b.n	800419c <I2C_WaitOnFlagUntilTimeout+0x7c>
 80041c4:	2000      	movs	r0, #0
 80041c6:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

080041ca <I2C_WaitOnMasterAddressFlagUntilTimeout>:
 80041ca:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
 80041ce:	4605      	mov	r5, r0
 80041d0:	460e      	mov	r6, r1
 80041d2:	4690      	mov	r8, r2
 80041d4:	4699      	mov	r9, r3
 80041d6:	e053      	b.n	8004280 <I2C_WaitOnMasterAddressFlagUntilTimeout+0xb6>
 80041d8:	681a      	ldr	r2, [r3, #0]
 80041da:	f442 7200 	orr.w	r2, r2, #512	; 0x200
 80041de:	601a      	str	r2, [r3, #0]
 80041e0:	682b      	ldr	r3, [r5, #0]
 80041e2:	f46f 6280 	mvn.w	r2, #1024	; 0x400
 80041e6:	615a      	str	r2, [r3, #20]
 80041e8:	2300      	movs	r3, #0
 80041ea:	632b      	str	r3, [r5, #48]	; 0x30
 80041ec:	2220      	movs	r2, #32
 80041ee:	f885 203d 	strb.w	r2, [r5, #61]	; 0x3d
 80041f2:	f885 303e 	strb.w	r3, [r5, #62]	; 0x3e
 80041f6:	6c2a      	ldr	r2, [r5, #64]	; 0x40
 80041f8:	f042 0204 	orr.w	r2, r2, #4
 80041fc:	642a      	str	r2, [r5, #64]	; 0x40
 80041fe:	f885 303c 	strb.w	r3, [r5, #60]	; 0x3c
 8004202:	2001      	movs	r0, #1
 8004204:	e04a      	b.n	800429c <I2C_WaitOnMasterAddressFlagUntilTimeout+0xd2>
 8004206:	f002 fddd 	bl	8006dc4 <HAL_GetTick>
 800420a:	eba0 0009 	sub.w	r0, r0, r9
 800420e:	4540      	cmp	r0, r8
 8004210:	d802      	bhi.n	8004218 <I2C_WaitOnMasterAddressFlagUntilTimeout+0x4e>
 8004212:	f1b8 0f00 	cmp.w	r8, #0
 8004216:	d133      	bne.n	8004280 <I2C_WaitOnMasterAddressFlagUntilTimeout+0xb6>
 8004218:	2f01      	cmp	r7, #1
 800421a:	d017      	beq.n	800424c <I2C_WaitOnMasterAddressFlagUntilTimeout+0x82>
 800421c:	682b      	ldr	r3, [r5, #0]
 800421e:	699b      	ldr	r3, [r3, #24]
 8004220:	ea26 0303 	bic.w	r3, r6, r3
 8004224:	b29b      	uxth	r3, r3
 8004226:	3b00      	subs	r3, #0
 8004228:	bf18      	it	ne
 800422a:	2301      	movne	r3, #1
 800422c:	b343      	cbz	r3, 8004280 <I2C_WaitOnMasterAddressFlagUntilTimeout+0xb6>
 800422e:	2300      	movs	r3, #0
 8004230:	632b      	str	r3, [r5, #48]	; 0x30
 8004232:	2220      	movs	r2, #32
 8004234:	f885 203d 	strb.w	r2, [r5, #61]	; 0x3d
 8004238:	f885 303e 	strb.w	r3, [r5, #62]	; 0x3e
 800423c:	6c2a      	ldr	r2, [r5, #64]	; 0x40
 800423e:	f042 0220 	orr.w	r2, r2, #32
 8004242:	642a      	str	r2, [r5, #64]	; 0x40
 8004244:	f885 303c 	strb.w	r3, [r5, #60]	; 0x3c
 8004248:	2001      	movs	r0, #1
 800424a:	e027      	b.n	800429c <I2C_WaitOnMasterAddressFlagUntilTimeout+0xd2>
 800424c:	682b      	ldr	r3, [r5, #0]
 800424e:	695b      	ldr	r3, [r3, #20]
 8004250:	ea26 0303 	bic.w	r3, r6, r3
 8004254:	b29b      	uxth	r3, r3
 8004256:	3b00      	subs	r3, #0
 8004258:	bf18      	it	ne
 800425a:	2301      	movne	r3, #1
 800425c:	e7e6      	b.n	800422c <I2C_WaitOnMasterAddressFlagUntilTimeout+0x62>
 800425e:	682b      	ldr	r3, [r5, #0]
 8004260:	699c      	ldr	r4, [r3, #24]
 8004262:	ea26 0404 	bic.w	r4, r6, r4
 8004266:	b2a4      	uxth	r4, r4
 8004268:	3c00      	subs	r4, #0
 800426a:	bf18      	it	ne
 800426c:	2401      	movne	r4, #1
 800426e:	b1a4      	cbz	r4, 800429a <I2C_WaitOnMasterAddressFlagUntilTimeout+0xd0>
 8004270:	682b      	ldr	r3, [r5, #0]
 8004272:	695a      	ldr	r2, [r3, #20]
 8004274:	f412 6f80 	tst.w	r2, #1024	; 0x400
 8004278:	d1ae      	bne.n	80041d8 <I2C_WaitOnMasterAddressFlagUntilTimeout+0xe>
 800427a:	f1b8 3fff 	cmp.w	r8, #4294967295
 800427e:	d1c2      	bne.n	8004206 <I2C_WaitOnMasterAddressFlagUntilTimeout+0x3c>
 8004280:	f3c6 4707 	ubfx	r7, r6, #16, #8
 8004284:	2f01      	cmp	r7, #1
 8004286:	d1ea      	bne.n	800425e <I2C_WaitOnMasterAddressFlagUntilTimeout+0x94>
 8004288:	682b      	ldr	r3, [r5, #0]
 800428a:	695c      	ldr	r4, [r3, #20]
 800428c:	ea26 0404 	bic.w	r4, r6, r4
 8004290:	b2a4      	uxth	r4, r4
 8004292:	3c00      	subs	r4, #0
 8004294:	bf18      	it	ne
 8004296:	2401      	movne	r4, #1
 8004298:	e7e9      	b.n	800426e <I2C_WaitOnMasterAddressFlagUntilTimeout+0xa4>
 800429a:	2000      	movs	r0, #0
 800429c:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}

080042a0 <I2C_WaitOnTXEFlagUntilTimeout>:
 80042a0:	b570      	push	{r4, r5, r6, lr}
 80042a2:	4604      	mov	r4, r0
 80042a4:	460d      	mov	r5, r1
 80042a6:	4616      	mov	r6, r2
 80042a8:	6823      	ldr	r3, [r4, #0]
 80042aa:	695b      	ldr	r3, [r3, #20]
 80042ac:	f013 0f80 	tst.w	r3, #128	; 0x80
 80042b0:	d121      	bne.n	80042f6 <I2C_WaitOnTXEFlagUntilTimeout+0x56>
 80042b2:	4620      	mov	r0, r4
 80042b4:	f7ff ff0c 	bl	80040d0 <I2C_IsAcknowledgeFailed>
 80042b8:	b9f8      	cbnz	r0, 80042fa <I2C_WaitOnTXEFlagUntilTimeout+0x5a>
 80042ba:	f1b5 3fff 	cmp.w	r5, #4294967295
 80042be:	d0f3      	beq.n	80042a8 <I2C_WaitOnTXEFlagUntilTimeout+0x8>
 80042c0:	f002 fd80 	bl	8006dc4 <HAL_GetTick>
 80042c4:	1b80      	subs	r0, r0, r6
 80042c6:	42a8      	cmp	r0, r5
 80042c8:	d801      	bhi.n	80042ce <I2C_WaitOnTXEFlagUntilTimeout+0x2e>
 80042ca:	2d00      	cmp	r5, #0
 80042cc:	d1ec      	bne.n	80042a8 <I2C_WaitOnTXEFlagUntilTimeout+0x8>
 80042ce:	6823      	ldr	r3, [r4, #0]
 80042d0:	695b      	ldr	r3, [r3, #20]
 80042d2:	f013 0f80 	tst.w	r3, #128	; 0x80
 80042d6:	d1e7      	bne.n	80042a8 <I2C_WaitOnTXEFlagUntilTimeout+0x8>
 80042d8:	2300      	movs	r3, #0
 80042da:	6323      	str	r3, [r4, #48]	; 0x30
 80042dc:	2220      	movs	r2, #32
 80042de:	f884 203d 	strb.w	r2, [r4, #61]	; 0x3d
 80042e2:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 80042e6:	6c22      	ldr	r2, [r4, #64]	; 0x40
 80042e8:	f042 0220 	orr.w	r2, r2, #32
 80042ec:	6422      	str	r2, [r4, #64]	; 0x40
 80042ee:	f884 303c 	strb.w	r3, [r4, #60]	; 0x3c
 80042f2:	2001      	movs	r0, #1
 80042f4:	e000      	b.n	80042f8 <I2C_WaitOnTXEFlagUntilTimeout+0x58>
 80042f6:	2000      	movs	r0, #0
 80042f8:	bd70      	pop	{r4, r5, r6, pc}
 80042fa:	2001      	movs	r0, #1
 80042fc:	e7fc      	b.n	80042f8 <I2C_WaitOnTXEFlagUntilTimeout+0x58>
	...

08004300 <I2C_RequestMemoryWrite>:
 8004300:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
 8004304:	b085      	sub	sp, #20
 8004306:	4604      	mov	r4, r0
 8004308:	460d      	mov	r5, r1
 800430a:	4691      	mov	r9, r2
 800430c:	461f      	mov	r7, r3
 800430e:	f8dd 8030 	ldr.w	r8, [sp, #48]	; 0x30
 8004312:	9e0d      	ldr	r6, [sp, #52]	; 0x34
 8004314:	6803      	ldr	r3, [r0, #0]
 8004316:	6819      	ldr	r1, [r3, #0]
 8004318:	f441 7180 	orr.w	r1, r1, #256	; 0x100
 800431c:	6019      	str	r1, [r3, #0]
 800431e:	9600      	str	r6, [sp, #0]
 8004320:	4643      	mov	r3, r8
 8004322:	2200      	movs	r2, #0
 8004324:	f04f 1101 	mov.w	r1, #65537	; 0x10001
 8004328:	f7ff fefa 	bl	8004120 <I2C_WaitOnFlagUntilTimeout>
 800432c:	b960      	cbnz	r0, 8004348 <I2C_RequestMemoryWrite+0x48>
 800432e:	6823      	ldr	r3, [r4, #0]
 8004330:	f005 05fe 	and.w	r5, r5, #254	; 0xfe
 8004334:	611d      	str	r5, [r3, #16]
 8004336:	4633      	mov	r3, r6
 8004338:	4642      	mov	r2, r8
 800433a:	4926      	ldr	r1, [pc, #152]	; (80043d4 <I2C_RequestMemoryWrite+0xd4>)
 800433c:	4620      	mov	r0, r4
 800433e:	f7ff ff44 	bl	80041ca <I2C_WaitOnMasterAddressFlagUntilTimeout>
 8004342:	b168      	cbz	r0, 8004360 <I2C_RequestMemoryWrite+0x60>
 8004344:	2001      	movs	r0, #1
 8004346:	e008      	b.n	800435a <I2C_RequestMemoryWrite+0x5a>
 8004348:	6823      	ldr	r3, [r4, #0]
 800434a:	681b      	ldr	r3, [r3, #0]
 800434c:	f413 7f80 	tst.w	r3, #256	; 0x100
 8004350:	d002      	beq.n	8004358 <I2C_RequestMemoryWrite+0x58>
 8004352:	f44f 7300 	mov.w	r3, #512	; 0x200
 8004356:	6423      	str	r3, [r4, #64]	; 0x40
 8004358:	2003      	movs	r0, #3
 800435a:	b005      	add	sp, #20
 800435c:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
 8004360:	2300      	movs	r3, #0
 8004362:	9303      	str	r3, [sp, #12]
 8004364:	6823      	ldr	r3, [r4, #0]
 8004366:	695a      	ldr	r2, [r3, #20]
 8004368:	9203      	str	r2, [sp, #12]
 800436a:	699b      	ldr	r3, [r3, #24]
 800436c:	9303      	str	r3, [sp, #12]
 800436e:	9b03      	ldr	r3, [sp, #12]
 8004370:	4632      	mov	r2, r6
 8004372:	4641      	mov	r1, r8
 8004374:	4620      	mov	r0, r4
 8004376:	f7ff ff93 	bl	80042a0 <I2C_WaitOnTXEFlagUntilTimeout>
 800437a:	b930      	cbnz	r0, 800438a <I2C_RequestMemoryWrite+0x8a>
 800437c:	2f01      	cmp	r7, #1
 800437e:	d10f      	bne.n	80043a0 <I2C_RequestMemoryWrite+0xa0>
 8004380:	6823      	ldr	r3, [r4, #0]
 8004382:	fa5f f689 	uxtb.w	r6, r9
 8004386:	611e      	str	r6, [r3, #16]
 8004388:	e7e7      	b.n	800435a <I2C_RequestMemoryWrite+0x5a>
 800438a:	6c23      	ldr	r3, [r4, #64]	; 0x40
 800438c:	2b04      	cmp	r3, #4
 800438e:	d001      	beq.n	8004394 <I2C_RequestMemoryWrite+0x94>
 8004390:	2001      	movs	r0, #1
 8004392:	e7e2      	b.n	800435a <I2C_RequestMemoryWrite+0x5a>
 8004394:	6822      	ldr	r2, [r4, #0]
 8004396:	6813      	ldr	r3, [r2, #0]
 8004398:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 800439c:	6013      	str	r3, [r2, #0]
 800439e:	e7f7      	b.n	8004390 <I2C_RequestMemoryWrite+0x90>
 80043a0:	6823      	ldr	r3, [r4, #0]
 80043a2:	ea4f 2219 	mov.w	r2, r9, lsr #8
 80043a6:	611a      	str	r2, [r3, #16]
 80043a8:	4632      	mov	r2, r6
 80043aa:	4641      	mov	r1, r8
 80043ac:	4620      	mov	r0, r4
 80043ae:	f7ff ff77 	bl	80042a0 <I2C_WaitOnTXEFlagUntilTimeout>
 80043b2:	b920      	cbnz	r0, 80043be <I2C_RequestMemoryWrite+0xbe>
 80043b4:	6823      	ldr	r3, [r4, #0]
 80043b6:	fa5f f689 	uxtb.w	r6, r9
 80043ba:	611e      	str	r6, [r3, #16]
 80043bc:	e7cd      	b.n	800435a <I2C_RequestMemoryWrite+0x5a>
 80043be:	6c23      	ldr	r3, [r4, #64]	; 0x40
 80043c0:	2b04      	cmp	r3, #4
 80043c2:	d001      	beq.n	80043c8 <I2C_RequestMemoryWrite+0xc8>
 80043c4:	2001      	movs	r0, #1
 80043c6:	e7c8      	b.n	800435a <I2C_RequestMemoryWrite+0x5a>
 80043c8:	6822      	ldr	r2, [r4, #0]
 80043ca:	6813      	ldr	r3, [r2, #0]
 80043cc:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 80043d0:	6013      	str	r3, [r2, #0]
 80043d2:	e7f7      	b.n	80043c4 <I2C_RequestMemoryWrite+0xc4>
 80043d4:	00010002 	.word	0x00010002

080043d8 <I2C_RequestMemoryRead>:
 80043d8:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
 80043dc:	b084      	sub	sp, #16
 80043de:	4604      	mov	r4, r0
 80043e0:	460d      	mov	r5, r1
 80043e2:	4616      	mov	r6, r2
 80043e4:	4699      	mov	r9, r3
 80043e6:	9f0c      	ldr	r7, [sp, #48]	; 0x30
 80043e8:	f8dd 8034 	ldr.w	r8, [sp, #52]	; 0x34
 80043ec:	6802      	ldr	r2, [r0, #0]
 80043ee:	6813      	ldr	r3, [r2, #0]
 80043f0:	f443 6380 	orr.w	r3, r3, #1024	; 0x400
 80043f4:	6013      	str	r3, [r2, #0]
 80043f6:	6803      	ldr	r3, [r0, #0]
 80043f8:	6819      	ldr	r1, [r3, #0]
 80043fa:	f441 7180 	orr.w	r1, r1, #256	; 0x100
 80043fe:	6019      	str	r1, [r3, #0]
 8004400:	f8cd 8000 	str.w	r8, [sp]
 8004404:	463b      	mov	r3, r7
 8004406:	2200      	movs	r2, #0
 8004408:	f04f 1101 	mov.w	r1, #65537	; 0x10001
 800440c:	f7ff fe88 	bl	8004120 <I2C_WaitOnFlagUntilTimeout>
 8004410:	b970      	cbnz	r0, 8004430 <I2C_RequestMemoryRead+0x58>
 8004412:	fa5f fa85 	uxtb.w	sl, r5
 8004416:	6823      	ldr	r3, [r4, #0]
 8004418:	f005 05fe 	and.w	r5, r5, #254	; 0xfe
 800441c:	611d      	str	r5, [r3, #16]
 800441e:	4643      	mov	r3, r8
 8004420:	463a      	mov	r2, r7
 8004422:	4941      	ldr	r1, [pc, #260]	; (8004528 <I2C_RequestMemoryRead+0x150>)
 8004424:	4620      	mov	r0, r4
 8004426:	f7ff fed0 	bl	80041ca <I2C_WaitOnMasterAddressFlagUntilTimeout>
 800442a:	b168      	cbz	r0, 8004448 <I2C_RequestMemoryRead+0x70>
 800442c:	2001      	movs	r0, #1
 800442e:	e008      	b.n	8004442 <I2C_RequestMemoryRead+0x6a>
 8004430:	6823      	ldr	r3, [r4, #0]
 8004432:	681b      	ldr	r3, [r3, #0]
 8004434:	f413 7f80 	tst.w	r3, #256	; 0x100
 8004438:	d002      	beq.n	8004440 <I2C_RequestMemoryRead+0x68>
 800443a:	f44f 7300 	mov.w	r3, #512	; 0x200
 800443e:	6423      	str	r3, [r4, #64]	; 0x40
 8004440:	2003      	movs	r0, #3
 8004442:	b004      	add	sp, #16
 8004444:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
 8004448:	2300      	movs	r3, #0
 800444a:	9303      	str	r3, [sp, #12]
 800444c:	6823      	ldr	r3, [r4, #0]
 800444e:	695a      	ldr	r2, [r3, #20]
 8004450:	9203      	str	r2, [sp, #12]
 8004452:	699b      	ldr	r3, [r3, #24]
 8004454:	9303      	str	r3, [sp, #12]
 8004456:	9b03      	ldr	r3, [sp, #12]
 8004458:	4642      	mov	r2, r8
 800445a:	4639      	mov	r1, r7
 800445c:	4620      	mov	r0, r4
 800445e:	f7ff ff1f 	bl	80042a0 <I2C_WaitOnTXEFlagUntilTimeout>
 8004462:	b980      	cbnz	r0, 8004486 <I2C_RequestMemoryRead+0xae>
 8004464:	f1b9 0f01 	cmp.w	r9, #1
 8004468:	d118      	bne.n	800449c <I2C_RequestMemoryRead+0xc4>
 800446a:	6823      	ldr	r3, [r4, #0]
 800446c:	b2f6      	uxtb	r6, r6
 800446e:	611e      	str	r6, [r3, #16]
 8004470:	4642      	mov	r2, r8
 8004472:	4639      	mov	r1, r7
 8004474:	4620      	mov	r0, r4
 8004476:	f7ff ff13 	bl	80042a0 <I2C_WaitOnTXEFlagUntilTimeout>
 800447a:	b368      	cbz	r0, 80044d8 <I2C_RequestMemoryRead+0x100>
 800447c:	6c23      	ldr	r3, [r4, #64]	; 0x40
 800447e:	2b04      	cmp	r3, #4
 8004480:	d024      	beq.n	80044cc <I2C_RequestMemoryRead+0xf4>
 8004482:	2001      	movs	r0, #1
 8004484:	e7dd      	b.n	8004442 <I2C_RequestMemoryRead+0x6a>
 8004486:	6c23      	ldr	r3, [r4, #64]	; 0x40
 8004488:	2b04      	cmp	r3, #4
 800448a:	d001      	beq.n	8004490 <I2C_RequestMemoryRead+0xb8>
 800448c:	2001      	movs	r0, #1
 800448e:	e7d8      	b.n	8004442 <I2C_RequestMemoryRead+0x6a>
 8004490:	6822      	ldr	r2, [r4, #0]
 8004492:	6813      	ldr	r3, [r2, #0]
 8004494:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 8004498:	6013      	str	r3, [r2, #0]
 800449a:	e7f7      	b.n	800448c <I2C_RequestMemoryRead+0xb4>
 800449c:	6823      	ldr	r3, [r4, #0]
 800449e:	0a32      	lsrs	r2, r6, #8
 80044a0:	611a      	str	r2, [r3, #16]
 80044a2:	4642      	mov	r2, r8
 80044a4:	4639      	mov	r1, r7
 80044a6:	4620      	mov	r0, r4
 80044a8:	f7ff fefa 	bl	80042a0 <I2C_WaitOnTXEFlagUntilTimeout>
 80044ac:	b918      	cbnz	r0, 80044b6 <I2C_RequestMemoryRead+0xde>
 80044ae:	6823      	ldr	r3, [r4, #0]
 80044b0:	b2f6      	uxtb	r6, r6
 80044b2:	611e      	str	r6, [r3, #16]
 80044b4:	e7dc      	b.n	8004470 <I2C_RequestMemoryRead+0x98>
 80044b6:	6c23      	ldr	r3, [r4, #64]	; 0x40
 80044b8:	2b04      	cmp	r3, #4
 80044ba:	d001      	beq.n	80044c0 <I2C_RequestMemoryRead+0xe8>
 80044bc:	2001      	movs	r0, #1
 80044be:	e7c0      	b.n	8004442 <I2C_RequestMemoryRead+0x6a>
 80044c0:	6822      	ldr	r2, [r4, #0]
 80044c2:	6813      	ldr	r3, [r2, #0]
 80044c4:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 80044c8:	6013      	str	r3, [r2, #0]
 80044ca:	e7f7      	b.n	80044bc <I2C_RequestMemoryRead+0xe4>
 80044cc:	6822      	ldr	r2, [r4, #0]
 80044ce:	6813      	ldr	r3, [r2, #0]
 80044d0:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 80044d4:	6013      	str	r3, [r2, #0]
 80044d6:	e7d4      	b.n	8004482 <I2C_RequestMemoryRead+0xaa>
 80044d8:	6822      	ldr	r2, [r4, #0]
 80044da:	6813      	ldr	r3, [r2, #0]
 80044dc:	f443 7380 	orr.w	r3, r3, #256	; 0x100
 80044e0:	6013      	str	r3, [r2, #0]
 80044e2:	f8cd 8000 	str.w	r8, [sp]
 80044e6:	463b      	mov	r3, r7
 80044e8:	2200      	movs	r2, #0
 80044ea:	f04f 1101 	mov.w	r1, #65537	; 0x10001
 80044ee:	4620      	mov	r0, r4
 80044f0:	f7ff fe16 	bl	8004120 <I2C_WaitOnFlagUntilTimeout>
 80044f4:	b968      	cbnz	r0, 8004512 <I2C_RequestMemoryRead+0x13a>
 80044f6:	6822      	ldr	r2, [r4, #0]
 80044f8:	f04a 0301 	orr.w	r3, sl, #1
 80044fc:	6113      	str	r3, [r2, #16]
 80044fe:	4643      	mov	r3, r8
 8004500:	463a      	mov	r2, r7
 8004502:	4909      	ldr	r1, [pc, #36]	; (8004528 <I2C_RequestMemoryRead+0x150>)
 8004504:	4620      	mov	r0, r4
 8004506:	f7ff fe60 	bl	80041ca <I2C_WaitOnMasterAddressFlagUntilTimeout>
 800450a:	2800      	cmp	r0, #0
 800450c:	d099      	beq.n	8004442 <I2C_RequestMemoryRead+0x6a>
 800450e:	2001      	movs	r0, #1
 8004510:	e797      	b.n	8004442 <I2C_RequestMemoryRead+0x6a>
 8004512:	6823      	ldr	r3, [r4, #0]
 8004514:	681b      	ldr	r3, [r3, #0]
 8004516:	f413 7f80 	tst.w	r3, #256	; 0x100
 800451a:	d002      	beq.n	8004522 <I2C_RequestMemoryRead+0x14a>
 800451c:	f44f 7300 	mov.w	r3, #512	; 0x200
 8004520:	6423      	str	r3, [r4, #64]	; 0x40
 8004522:	2003      	movs	r0, #3
 8004524:	e78d      	b.n	8004442 <I2C_RequestMemoryRead+0x6a>
 8004526:	bf00      	nop
 8004528:	00010002 	.word	0x00010002

0800452c <I2C_WaitOnBTFFlagUntilTimeout>:
 800452c:	b570      	push	{r4, r5, r6, lr}
 800452e:	4604      	mov	r4, r0
 8004530:	460d      	mov	r5, r1
 8004532:	4616      	mov	r6, r2
 8004534:	6823      	ldr	r3, [r4, #0]
 8004536:	695b      	ldr	r3, [r3, #20]
 8004538:	f013 0f04 	tst.w	r3, #4
 800453c:	d121      	bne.n	8004582 <I2C_WaitOnBTFFlagUntilTimeout+0x56>
 800453e:	4620      	mov	r0, r4
 8004540:	f7ff fdc6 	bl	80040d0 <I2C_IsAcknowledgeFailed>
 8004544:	b9f8      	cbnz	r0, 8004586 <I2C_WaitOnBTFFlagUntilTimeout+0x5a>
 8004546:	f1b5 3fff 	cmp.w	r5, #4294967295
 800454a:	d0f3      	beq.n	8004534 <I2C_WaitOnBTFFlagUntilTimeout+0x8>
 800454c:	f002 fc3a 	bl	8006dc4 <HAL_GetTick>
 8004550:	1b80      	subs	r0, r0, r6
 8004552:	42a8      	cmp	r0, r5
 8004554:	d801      	bhi.n	800455a <I2C_WaitOnBTFFlagUntilTimeout+0x2e>
 8004556:	2d00      	cmp	r5, #0
 8004558:	d1ec      	bne.n	8004534 <I2C_WaitOnBTFFlagUntilTimeout+0x8>
 800455a:	6823      	ldr	r3, [r4, #0]
 800455c:	695b      	ldr	r3, [r3, #20]
 800455e:	f013 0f04 	tst.w	r3, #4
 8004562:	d1e7      	bne.n	8004534 <I2C_WaitOnBTFFlagUntilTimeout+0x8>
 8004564:	2300      	movs	r3, #0
 8004566:	6323      	str	r3, [r4, #48]	; 0x30
 8004568:	2220      	movs	r2, #32
 800456a:	f884 203d 	strb.w	r2, [r4, #61]	; 0x3d
 800456e:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 8004572:	6c22      	ldr	r2, [r4, #64]	; 0x40
 8004574:	f042 0220 	orr.w	r2, r2, #32
 8004578:	6422      	str	r2, [r4, #64]	; 0x40
 800457a:	f884 303c 	strb.w	r3, [r4, #60]	; 0x3c
 800457e:	2001      	movs	r0, #1
 8004580:	e000      	b.n	8004584 <I2C_WaitOnBTFFlagUntilTimeout+0x58>
 8004582:	2000      	movs	r0, #0
 8004584:	bd70      	pop	{r4, r5, r6, pc}
 8004586:	2001      	movs	r0, #1
 8004588:	e7fc      	b.n	8004584 <I2C_WaitOnBTFFlagUntilTimeout+0x58>

0800458a <I2C_WaitOnRXNEFlagUntilTimeout>:
 800458a:	b570      	push	{r4, r5, r6, lr}
 800458c:	4604      	mov	r4, r0
 800458e:	460d      	mov	r5, r1
 8004590:	4616      	mov	r6, r2
 8004592:	e014      	b.n	80045be <I2C_WaitOnRXNEFlagUntilTimeout+0x34>
 8004594:	f06f 0210 	mvn.w	r2, #16
 8004598:	615a      	str	r2, [r3, #20]
 800459a:	2300      	movs	r3, #0
 800459c:	6323      	str	r3, [r4, #48]	; 0x30
 800459e:	2220      	movs	r2, #32
 80045a0:	f884 203d 	strb.w	r2, [r4, #61]	; 0x3d
 80045a4:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 80045a8:	6c22      	ldr	r2, [r4, #64]	; 0x40
 80045aa:	6422      	str	r2, [r4, #64]	; 0x40
 80045ac:	f884 303c 	strb.w	r3, [r4, #60]	; 0x3c
 80045b0:	2001      	movs	r0, #1
 80045b2:	e025      	b.n	8004600 <I2C_WaitOnRXNEFlagUntilTimeout+0x76>
 80045b4:	6823      	ldr	r3, [r4, #0]
 80045b6:	695b      	ldr	r3, [r3, #20]
 80045b8:	f013 0f40 	tst.w	r3, #64	; 0x40
 80045bc:	d010      	beq.n	80045e0 <I2C_WaitOnRXNEFlagUntilTimeout+0x56>
 80045be:	6823      	ldr	r3, [r4, #0]
 80045c0:	6958      	ldr	r0, [r3, #20]
 80045c2:	f010 0f40 	tst.w	r0, #64	; 0x40
 80045c6:	d11a      	bne.n	80045fe <I2C_WaitOnRXNEFlagUntilTimeout+0x74>
 80045c8:	6958      	ldr	r0, [r3, #20]
 80045ca:	f010 0f10 	tst.w	r0, #16
 80045ce:	d1e1      	bne.n	8004594 <I2C_WaitOnRXNEFlagUntilTimeout+0xa>
 80045d0:	f002 fbf8 	bl	8006dc4 <HAL_GetTick>
 80045d4:	1b80      	subs	r0, r0, r6
 80045d6:	42a8      	cmp	r0, r5
 80045d8:	d8ec      	bhi.n	80045b4 <I2C_WaitOnRXNEFlagUntilTimeout+0x2a>
 80045da:	2d00      	cmp	r5, #0
 80045dc:	d1ef      	bne.n	80045be <I2C_WaitOnRXNEFlagUntilTimeout+0x34>
 80045de:	e7e9      	b.n	80045b4 <I2C_WaitOnRXNEFlagUntilTimeout+0x2a>
 80045e0:	2300      	movs	r3, #0
 80045e2:	6323      	str	r3, [r4, #48]	; 0x30
 80045e4:	2220      	movs	r2, #32
 80045e6:	f884 203d 	strb.w	r2, [r4, #61]	; 0x3d
 80045ea:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 80045ee:	6c22      	ldr	r2, [r4, #64]	; 0x40
 80045f0:	f042 0220 	orr.w	r2, r2, #32
 80045f4:	6422      	str	r2, [r4, #64]	; 0x40
 80045f6:	f884 303c 	strb.w	r3, [r4, #60]	; 0x3c
 80045fa:	2001      	movs	r0, #1
 80045fc:	e000      	b.n	8004600 <I2C_WaitOnRXNEFlagUntilTimeout+0x76>
 80045fe:	2000      	movs	r0, #0
 8004600:	bd70      	pop	{r4, r5, r6, pc}
	...

08004604 <HAL_I2C_Init>:
 8004604:	2800      	cmp	r0, #0
 8004606:	f000 80cc 	beq.w	80047a2 <HAL_I2C_Init+0x19e>
 800460a:	b570      	push	{r4, r5, r6, lr}
 800460c:	4604      	mov	r4, r0
 800460e:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 8004612:	2b00      	cmp	r3, #0
 8004614:	d077      	beq.n	8004706 <HAL_I2C_Init+0x102>
 8004616:	2324      	movs	r3, #36	; 0x24
 8004618:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 800461c:	6822      	ldr	r2, [r4, #0]
 800461e:	6813      	ldr	r3, [r2, #0]
 8004620:	f023 0301 	bic.w	r3, r3, #1
 8004624:	6013      	str	r3, [r2, #0]
 8004626:	6822      	ldr	r2, [r4, #0]
 8004628:	6813      	ldr	r3, [r2, #0]
 800462a:	f443 4300 	orr.w	r3, r3, #32768	; 0x8000
 800462e:	6013      	str	r3, [r2, #0]
 8004630:	6822      	ldr	r2, [r4, #0]
 8004632:	6813      	ldr	r3, [r2, #0]
 8004634:	f423 4300 	bic.w	r3, r3, #32768	; 0x8000
 8004638:	6013      	str	r3, [r2, #0]
 800463a:	f7ff fa03 	bl	8003a44 <HAL_RCC_GetPCLK1Freq>
 800463e:	6862      	ldr	r2, [r4, #4]
 8004640:	4b5a      	ldr	r3, [pc, #360]	; (80047ac <HAL_I2C_Init+0x1a8>)
 8004642:	429a      	cmp	r2, r3
 8004644:	d864      	bhi.n	8004710 <HAL_I2C_Init+0x10c>
 8004646:	4b5a      	ldr	r3, [pc, #360]	; (80047b0 <HAL_I2C_Init+0x1ac>)
 8004648:	4298      	cmp	r0, r3
 800464a:	bf8c      	ite	hi
 800464c:	2300      	movhi	r3, #0
 800464e:	2301      	movls	r3, #1
 8004650:	2b00      	cmp	r3, #0
 8004652:	f040 80a8 	bne.w	80047a6 <HAL_I2C_Init+0x1a2>
 8004656:	4957      	ldr	r1, [pc, #348]	; (80047b4 <HAL_I2C_Init+0x1b0>)
 8004658:	fba1 3100 	umull	r3, r1, r1, r0
 800465c:	0c8b      	lsrs	r3, r1, #18
 800465e:	6825      	ldr	r5, [r4, #0]
 8004660:	686a      	ldr	r2, [r5, #4]
 8004662:	f022 023f 	bic.w	r2, r2, #63	; 0x3f
 8004666:	ea42 4291 	orr.w	r2, r2, r1, lsr #18
 800466a:	606a      	str	r2, [r5, #4]
 800466c:	6821      	ldr	r1, [r4, #0]
 800466e:	6a0a      	ldr	r2, [r1, #32]
 8004670:	f022 023f 	bic.w	r2, r2, #63	; 0x3f
 8004674:	6866      	ldr	r6, [r4, #4]
 8004676:	4d4d      	ldr	r5, [pc, #308]	; (80047ac <HAL_I2C_Init+0x1a8>)
 8004678:	42ae      	cmp	r6, r5
 800467a:	d84f      	bhi.n	800471c <HAL_I2C_Init+0x118>
 800467c:	3301      	adds	r3, #1
 800467e:	4313      	orrs	r3, r2
 8004680:	620b      	str	r3, [r1, #32]
 8004682:	6821      	ldr	r1, [r4, #0]
 8004684:	69ca      	ldr	r2, [r1, #28]
 8004686:	f422 424f 	bic.w	r2, r2, #52992	; 0xcf00
 800468a:	f022 02ff 	bic.w	r2, r2, #255	; 0xff
 800468e:	6866      	ldr	r6, [r4, #4]
 8004690:	4b46      	ldr	r3, [pc, #280]	; (80047ac <HAL_I2C_Init+0x1a8>)
 8004692:	429e      	cmp	r6, r3
 8004694:	d84c      	bhi.n	8004730 <HAL_I2C_Init+0x12c>
 8004696:	1e43      	subs	r3, r0, #1
 8004698:	0076      	lsls	r6, r6, #1
 800469a:	fbb3 f3f6 	udiv	r3, r3, r6
 800469e:	3301      	adds	r3, #1
 80046a0:	f640 70fc 	movw	r0, #4092	; 0xffc
 80046a4:	4203      	tst	r3, r0
 80046a6:	d078      	beq.n	800479a <HAL_I2C_Init+0x196>
 80046a8:	f3c3 030b 	ubfx	r3, r3, #0, #12
 80046ac:	4313      	orrs	r3, r2
 80046ae:	61cb      	str	r3, [r1, #28]
 80046b0:	6821      	ldr	r1, [r4, #0]
 80046b2:	680b      	ldr	r3, [r1, #0]
 80046b4:	f023 03c0 	bic.w	r3, r3, #192	; 0xc0
 80046b8:	69e2      	ldr	r2, [r4, #28]
 80046ba:	6a20      	ldr	r0, [r4, #32]
 80046bc:	4302      	orrs	r2, r0
 80046be:	4313      	orrs	r3, r2
 80046c0:	600b      	str	r3, [r1, #0]
 80046c2:	6821      	ldr	r1, [r4, #0]
 80046c4:	688b      	ldr	r3, [r1, #8]
 80046c6:	f423 4303 	bic.w	r3, r3, #33536	; 0x8300
 80046ca:	f023 03ff 	bic.w	r3, r3, #255	; 0xff
 80046ce:	6922      	ldr	r2, [r4, #16]
 80046d0:	68e0      	ldr	r0, [r4, #12]
 80046d2:	4302      	orrs	r2, r0
 80046d4:	4313      	orrs	r3, r2
 80046d6:	608b      	str	r3, [r1, #8]
 80046d8:	6821      	ldr	r1, [r4, #0]
 80046da:	68cb      	ldr	r3, [r1, #12]
 80046dc:	f023 03ff 	bic.w	r3, r3, #255	; 0xff
 80046e0:	6962      	ldr	r2, [r4, #20]
 80046e2:	69a0      	ldr	r0, [r4, #24]
 80046e4:	4302      	orrs	r2, r0
 80046e6:	4313      	orrs	r3, r2
 80046e8:	60cb      	str	r3, [r1, #12]
 80046ea:	6822      	ldr	r2, [r4, #0]
 80046ec:	6813      	ldr	r3, [r2, #0]
 80046ee:	f043 0301 	orr.w	r3, r3, #1
 80046f2:	6013      	str	r3, [r2, #0]
 80046f4:	2000      	movs	r0, #0
 80046f6:	6420      	str	r0, [r4, #64]	; 0x40
 80046f8:	2320      	movs	r3, #32
 80046fa:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 80046fe:	6320      	str	r0, [r4, #48]	; 0x30
 8004700:	f884 003e 	strb.w	r0, [r4, #62]	; 0x3e
 8004704:	bd70      	pop	{r4, r5, r6, pc}
 8004706:	f880 303c 	strb.w	r3, [r0, #60]	; 0x3c
 800470a:	f7fe fce9 	bl	80030e0 <HAL_I2C_MspInit>
 800470e:	e782      	b.n	8004616 <HAL_I2C_Init+0x12>
 8004710:	4b29      	ldr	r3, [pc, #164]	; (80047b8 <HAL_I2C_Init+0x1b4>)
 8004712:	4298      	cmp	r0, r3
 8004714:	bf8c      	ite	hi
 8004716:	2300      	movhi	r3, #0
 8004718:	2301      	movls	r3, #1
 800471a:	e799      	b.n	8004650 <HAL_I2C_Init+0x4c>
 800471c:	f44f 7596 	mov.w	r5, #300	; 0x12c
 8004720:	fb05 f303 	mul.w	r3, r5, r3
 8004724:	4d25      	ldr	r5, [pc, #148]	; (80047bc <HAL_I2C_Init+0x1b8>)
 8004726:	fba5 5303 	umull	r5, r3, r5, r3
 800472a:	099b      	lsrs	r3, r3, #6
 800472c:	3301      	adds	r3, #1
 800472e:	e7a6      	b.n	800467e <HAL_I2C_Init+0x7a>
 8004730:	68a3      	ldr	r3, [r4, #8]
 8004732:	b9bb      	cbnz	r3, 8004764 <HAL_I2C_Init+0x160>
 8004734:	1e45      	subs	r5, r0, #1
 8004736:	eb06 0c46 	add.w	ip, r6, r6, lsl #1
 800473a:	fbb5 f5fc 	udiv	r5, r5, ip
 800473e:	3501      	adds	r5, #1
 8004740:	f3c5 050b 	ubfx	r5, r5, #0, #12
 8004744:	fab5 f585 	clz	r5, r5
 8004748:	096d      	lsrs	r5, r5, #5
 800474a:	bb45      	cbnz	r5, 800479e <HAL_I2C_Init+0x19a>
 800474c:	b9c3      	cbnz	r3, 8004780 <HAL_I2C_Init+0x17c>
 800474e:	3801      	subs	r0, #1
 8004750:	eb06 0346 	add.w	r3, r6, r6, lsl #1
 8004754:	fbb0 f3f3 	udiv	r3, r0, r3
 8004758:	3301      	adds	r3, #1
 800475a:	f3c3 030b 	ubfx	r3, r3, #0, #12
 800475e:	f443 4300 	orr.w	r3, r3, #32768	; 0x8000
 8004762:	e7a3      	b.n	80046ac <HAL_I2C_Init+0xa8>
 8004764:	1e45      	subs	r5, r0, #1
 8004766:	eb06 0c86 	add.w	ip, r6, r6, lsl #2
 800476a:	eb0c 0c8c 	add.w	ip, ip, ip, lsl #2
 800476e:	fbb5 f5fc 	udiv	r5, r5, ip
 8004772:	3501      	adds	r5, #1
 8004774:	f3c5 050b 	ubfx	r5, r5, #0, #12
 8004778:	fab5 f585 	clz	r5, r5
 800477c:	096d      	lsrs	r5, r5, #5
 800477e:	e7e4      	b.n	800474a <HAL_I2C_Init+0x146>
 8004780:	3801      	subs	r0, #1
 8004782:	eb06 0386 	add.w	r3, r6, r6, lsl #2
 8004786:	eb03 0383 	add.w	r3, r3, r3, lsl #2
 800478a:	fbb0 f3f3 	udiv	r3, r0, r3
 800478e:	3301      	adds	r3, #1
 8004790:	f3c3 030b 	ubfx	r3, r3, #0, #12
 8004794:	f443 4340 	orr.w	r3, r3, #49152	; 0xc000
 8004798:	e788      	b.n	80046ac <HAL_I2C_Init+0xa8>
 800479a:	2304      	movs	r3, #4
 800479c:	e786      	b.n	80046ac <HAL_I2C_Init+0xa8>
 800479e:	2301      	movs	r3, #1
 80047a0:	e784      	b.n	80046ac <HAL_I2C_Init+0xa8>
 80047a2:	2001      	movs	r0, #1
 80047a4:	4770      	bx	lr
 80047a6:	2001      	movs	r0, #1
 80047a8:	e7ac      	b.n	8004704 <HAL_I2C_Init+0x100>
 80047aa:	bf00      	nop
 80047ac:	000186a0 	.word	0x000186a0
 80047b0:	001e847f 	.word	0x001e847f
 80047b4:	431bde83 	.word	0x431bde83
 80047b8:	003d08ff 	.word	0x003d08ff
 80047bc:	10624dd3 	.word	0x10624dd3

080047c0 <HAL_I2C_DeInit>:
 80047c0:	b1a8      	cbz	r0, 80047ee <HAL_I2C_DeInit+0x2e>
 80047c2:	b510      	push	{r4, lr}
 80047c4:	4604      	mov	r4, r0
 80047c6:	2324      	movs	r3, #36	; 0x24
 80047c8:	f880 303d 	strb.w	r3, [r0, #61]	; 0x3d
 80047cc:	6802      	ldr	r2, [r0, #0]
 80047ce:	6813      	ldr	r3, [r2, #0]
 80047d0:	f023 0301 	bic.w	r3, r3, #1
 80047d4:	6013      	str	r3, [r2, #0]
 80047d6:	f7fe fcd1 	bl	800317c <HAL_I2C_MspDeInit>
 80047da:	2000      	movs	r0, #0
 80047dc:	6420      	str	r0, [r4, #64]	; 0x40
 80047de:	f884 003d 	strb.w	r0, [r4, #61]	; 0x3d
 80047e2:	6320      	str	r0, [r4, #48]	; 0x30
 80047e4:	f884 003e 	strb.w	r0, [r4, #62]	; 0x3e
 80047e8:	f884 003c 	strb.w	r0, [r4, #60]	; 0x3c
 80047ec:	bd10      	pop	{r4, pc}
 80047ee:	2001      	movs	r0, #1
 80047f0:	4770      	bx	lr
	...

080047f4 <HAL_I2C_Mem_Write>:
 80047f4:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
 80047f8:	b083      	sub	sp, #12
 80047fa:	4604      	mov	r4, r0
 80047fc:	460f      	mov	r7, r1
 80047fe:	4690      	mov	r8, r2
 8004800:	4699      	mov	r9, r3
 8004802:	9e0c      	ldr	r6, [sp, #48]	; 0x30
 8004804:	f002 fade 	bl	8006dc4 <HAL_GetTick>
 8004808:	4605      	mov	r5, r0
 800480a:	f894 003d 	ldrb.w	r0, [r4, #61]	; 0x3d
 800480e:	b2c0      	uxtb	r0, r0
 8004810:	2820      	cmp	r0, #32
 8004812:	d003      	beq.n	800481c <HAL_I2C_Mem_Write+0x28>
 8004814:	2002      	movs	r0, #2
 8004816:	b003      	add	sp, #12
 8004818:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
 800481c:	9500      	str	r5, [sp, #0]
 800481e:	2319      	movs	r3, #25
 8004820:	2201      	movs	r2, #1
 8004822:	494b      	ldr	r1, [pc, #300]	; (8004950 <HAL_I2C_Mem_Write+0x15c>)
 8004824:	4620      	mov	r0, r4
 8004826:	f7ff fc7b 	bl	8004120 <I2C_WaitOnFlagUntilTimeout>
 800482a:	2800      	cmp	r0, #0
 800482c:	f040 8089 	bne.w	8004942 <HAL_I2C_Mem_Write+0x14e>
 8004830:	f894 303c 	ldrb.w	r3, [r4, #60]	; 0x3c
 8004834:	2b01      	cmp	r3, #1
 8004836:	f000 8086 	beq.w	8004946 <HAL_I2C_Mem_Write+0x152>
 800483a:	2301      	movs	r3, #1
 800483c:	f884 303c 	strb.w	r3, [r4, #60]	; 0x3c
 8004840:	6823      	ldr	r3, [r4, #0]
 8004842:	681a      	ldr	r2, [r3, #0]
 8004844:	f012 0f01 	tst.w	r2, #1
 8004848:	d103      	bne.n	8004852 <HAL_I2C_Mem_Write+0x5e>
 800484a:	681a      	ldr	r2, [r3, #0]
 800484c:	f042 0201 	orr.w	r2, r2, #1
 8004850:	601a      	str	r2, [r3, #0]
 8004852:	6822      	ldr	r2, [r4, #0]
 8004854:	6813      	ldr	r3, [r2, #0]
 8004856:	f423 6300 	bic.w	r3, r3, #2048	; 0x800
 800485a:	6013      	str	r3, [r2, #0]
 800485c:	2321      	movs	r3, #33	; 0x21
 800485e:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 8004862:	2340      	movs	r3, #64	; 0x40
 8004864:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 8004868:	2300      	movs	r3, #0
 800486a:	6423      	str	r3, [r4, #64]	; 0x40
 800486c:	9b0a      	ldr	r3, [sp, #40]	; 0x28
 800486e:	6263      	str	r3, [r4, #36]	; 0x24
 8004870:	f8bd 302c 	ldrh.w	r3, [sp, #44]	; 0x2c
 8004874:	8563      	strh	r3, [r4, #42]	; 0x2a
 8004876:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 8004878:	8523      	strh	r3, [r4, #40]	; 0x28
 800487a:	4b36      	ldr	r3, [pc, #216]	; (8004954 <HAL_I2C_Mem_Write+0x160>)
 800487c:	62e3      	str	r3, [r4, #44]	; 0x2c
 800487e:	9501      	str	r5, [sp, #4]
 8004880:	9600      	str	r6, [sp, #0]
 8004882:	464b      	mov	r3, r9
 8004884:	4642      	mov	r2, r8
 8004886:	4639      	mov	r1, r7
 8004888:	4620      	mov	r0, r4
 800488a:	f7ff fd39 	bl	8004300 <I2C_RequestMemoryWrite>
 800488e:	2800      	cmp	r0, #0
 8004890:	d15b      	bne.n	800494a <HAL_I2C_Mem_Write+0x156>
 8004892:	8d23      	ldrh	r3, [r4, #40]	; 0x28
 8004894:	2b00      	cmp	r3, #0
 8004896:	d035      	beq.n	8004904 <HAL_I2C_Mem_Write+0x110>
 8004898:	462a      	mov	r2, r5
 800489a:	4631      	mov	r1, r6
 800489c:	4620      	mov	r0, r4
 800489e:	f7ff fcff 	bl	80042a0 <I2C_WaitOnTXEFlagUntilTimeout>
 80048a2:	bb20      	cbnz	r0, 80048ee <HAL_I2C_Mem_Write+0xfa>
 80048a4:	6a62      	ldr	r2, [r4, #36]	; 0x24
 80048a6:	6823      	ldr	r3, [r4, #0]
 80048a8:	7812      	ldrb	r2, [r2, #0]
 80048aa:	611a      	str	r2, [r3, #16]
 80048ac:	6a62      	ldr	r2, [r4, #36]	; 0x24
 80048ae:	1c53      	adds	r3, r2, #1
 80048b0:	6263      	str	r3, [r4, #36]	; 0x24
 80048b2:	8d21      	ldrh	r1, [r4, #40]	; 0x28
 80048b4:	3901      	subs	r1, #1
 80048b6:	b289      	uxth	r1, r1
 80048b8:	8521      	strh	r1, [r4, #40]	; 0x28
 80048ba:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 80048bc:	b29b      	uxth	r3, r3
 80048be:	3b01      	subs	r3, #1
 80048c0:	b29b      	uxth	r3, r3
 80048c2:	8563      	strh	r3, [r4, #42]	; 0x2a
 80048c4:	6823      	ldr	r3, [r4, #0]
 80048c6:	6958      	ldr	r0, [r3, #20]
 80048c8:	f010 0f04 	tst.w	r0, #4
 80048cc:	d0e1      	beq.n	8004892 <HAL_I2C_Mem_Write+0x9e>
 80048ce:	2900      	cmp	r1, #0
 80048d0:	d0df      	beq.n	8004892 <HAL_I2C_Mem_Write+0x9e>
 80048d2:	7852      	ldrb	r2, [r2, #1]
 80048d4:	611a      	str	r2, [r3, #16]
 80048d6:	6a63      	ldr	r3, [r4, #36]	; 0x24
 80048d8:	3301      	adds	r3, #1
 80048da:	6263      	str	r3, [r4, #36]	; 0x24
 80048dc:	8d23      	ldrh	r3, [r4, #40]	; 0x28
 80048de:	3b01      	subs	r3, #1
 80048e0:	8523      	strh	r3, [r4, #40]	; 0x28
 80048e2:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 80048e4:	b29b      	uxth	r3, r3
 80048e6:	3b01      	subs	r3, #1
 80048e8:	b29b      	uxth	r3, r3
 80048ea:	8563      	strh	r3, [r4, #42]	; 0x2a
 80048ec:	e7d1      	b.n	8004892 <HAL_I2C_Mem_Write+0x9e>
 80048ee:	6c23      	ldr	r3, [r4, #64]	; 0x40
 80048f0:	2b04      	cmp	r3, #4
 80048f2:	d001      	beq.n	80048f8 <HAL_I2C_Mem_Write+0x104>
 80048f4:	2001      	movs	r0, #1
 80048f6:	e78e      	b.n	8004816 <HAL_I2C_Mem_Write+0x22>
 80048f8:	6822      	ldr	r2, [r4, #0]
 80048fa:	6813      	ldr	r3, [r2, #0]
 80048fc:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 8004900:	6013      	str	r3, [r2, #0]
 8004902:	e7f7      	b.n	80048f4 <HAL_I2C_Mem_Write+0x100>
 8004904:	462a      	mov	r2, r5
 8004906:	4631      	mov	r1, r6
 8004908:	4620      	mov	r0, r4
 800490a:	f7ff fe0f 	bl	800452c <I2C_WaitOnBTFFlagUntilTimeout>
 800490e:	b150      	cbz	r0, 8004926 <HAL_I2C_Mem_Write+0x132>
 8004910:	6c23      	ldr	r3, [r4, #64]	; 0x40
 8004912:	2b04      	cmp	r3, #4
 8004914:	d001      	beq.n	800491a <HAL_I2C_Mem_Write+0x126>
 8004916:	2001      	movs	r0, #1
 8004918:	e77d      	b.n	8004816 <HAL_I2C_Mem_Write+0x22>
 800491a:	6822      	ldr	r2, [r4, #0]
 800491c:	6813      	ldr	r3, [r2, #0]
 800491e:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 8004922:	6013      	str	r3, [r2, #0]
 8004924:	e7f7      	b.n	8004916 <HAL_I2C_Mem_Write+0x122>
 8004926:	6822      	ldr	r2, [r4, #0]
 8004928:	6813      	ldr	r3, [r2, #0]
 800492a:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 800492e:	6013      	str	r3, [r2, #0]
 8004930:	2320      	movs	r3, #32
 8004932:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 8004936:	2300      	movs	r3, #0
 8004938:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 800493c:	f884 303c 	strb.w	r3, [r4, #60]	; 0x3c
 8004940:	e769      	b.n	8004816 <HAL_I2C_Mem_Write+0x22>
 8004942:	2002      	movs	r0, #2
 8004944:	e767      	b.n	8004816 <HAL_I2C_Mem_Write+0x22>
 8004946:	2002      	movs	r0, #2
 8004948:	e765      	b.n	8004816 <HAL_I2C_Mem_Write+0x22>
 800494a:	2001      	movs	r0, #1
 800494c:	e763      	b.n	8004816 <HAL_I2C_Mem_Write+0x22>
 800494e:	bf00      	nop
 8004950:	00100002 	.word	0x00100002
 8004954:	ffff0000 	.word	0xffff0000

08004958 <HAL_I2C_Mem_Read>:
 8004958:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
 800495c:	b087      	sub	sp, #28
 800495e:	4604      	mov	r4, r0
 8004960:	460f      	mov	r7, r1
 8004962:	4690      	mov	r8, r2
 8004964:	4699      	mov	r9, r3
 8004966:	9e10      	ldr	r6, [sp, #64]	; 0x40
 8004968:	f002 fa2c 	bl	8006dc4 <HAL_GetTick>
 800496c:	4605      	mov	r5, r0
 800496e:	f894 003d 	ldrb.w	r0, [r4, #61]	; 0x3d
 8004972:	b2c0      	uxtb	r0, r0
 8004974:	2820      	cmp	r0, #32
 8004976:	d004      	beq.n	8004982 <HAL_I2C_Mem_Read+0x2a>
 8004978:	2702      	movs	r7, #2
 800497a:	4638      	mov	r0, r7
 800497c:	b007      	add	sp, #28
 800497e:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
 8004982:	9500      	str	r5, [sp, #0]
 8004984:	2319      	movs	r3, #25
 8004986:	2201      	movs	r2, #1
 8004988:	4988      	ldr	r1, [pc, #544]	; (8004bac <HAL_I2C_Mem_Read+0x254>)
 800498a:	4620      	mov	r0, r4
 800498c:	f7ff fbc8 	bl	8004120 <I2C_WaitOnFlagUntilTimeout>
 8004990:	2800      	cmp	r0, #0
 8004992:	f040 814d 	bne.w	8004c30 <HAL_I2C_Mem_Read+0x2d8>
 8004996:	f894 303c 	ldrb.w	r3, [r4, #60]	; 0x3c
 800499a:	2b01      	cmp	r3, #1
 800499c:	f000 814a 	beq.w	8004c34 <HAL_I2C_Mem_Read+0x2dc>
 80049a0:	2301      	movs	r3, #1
 80049a2:	f884 303c 	strb.w	r3, [r4, #60]	; 0x3c
 80049a6:	6823      	ldr	r3, [r4, #0]
 80049a8:	681a      	ldr	r2, [r3, #0]
 80049aa:	f012 0f01 	tst.w	r2, #1
 80049ae:	d103      	bne.n	80049b8 <HAL_I2C_Mem_Read+0x60>
 80049b0:	681a      	ldr	r2, [r3, #0]
 80049b2:	f042 0201 	orr.w	r2, r2, #1
 80049b6:	601a      	str	r2, [r3, #0]
 80049b8:	6822      	ldr	r2, [r4, #0]
 80049ba:	6813      	ldr	r3, [r2, #0]
 80049bc:	f423 6300 	bic.w	r3, r3, #2048	; 0x800
 80049c0:	6013      	str	r3, [r2, #0]
 80049c2:	2322      	movs	r3, #34	; 0x22
 80049c4:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 80049c8:	2340      	movs	r3, #64	; 0x40
 80049ca:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 80049ce:	2300      	movs	r3, #0
 80049d0:	6423      	str	r3, [r4, #64]	; 0x40
 80049d2:	9b0e      	ldr	r3, [sp, #56]	; 0x38
 80049d4:	6263      	str	r3, [r4, #36]	; 0x24
 80049d6:	f8bd 303c 	ldrh.w	r3, [sp, #60]	; 0x3c
 80049da:	8563      	strh	r3, [r4, #42]	; 0x2a
 80049dc:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 80049de:	8523      	strh	r3, [r4, #40]	; 0x28
 80049e0:	4b73      	ldr	r3, [pc, #460]	; (8004bb0 <HAL_I2C_Mem_Read+0x258>)
 80049e2:	62e3      	str	r3, [r4, #44]	; 0x2c
 80049e4:	9501      	str	r5, [sp, #4]
 80049e6:	9600      	str	r6, [sp, #0]
 80049e8:	464b      	mov	r3, r9
 80049ea:	4642      	mov	r2, r8
 80049ec:	4639      	mov	r1, r7
 80049ee:	4620      	mov	r0, r4
 80049f0:	f7ff fcf2 	bl	80043d8 <I2C_RequestMemoryRead>
 80049f4:	4607      	mov	r7, r0
 80049f6:	2800      	cmp	r0, #0
 80049f8:	f040 811e 	bne.w	8004c38 <HAL_I2C_Mem_Read+0x2e0>
 80049fc:	8d23      	ldrh	r3, [r4, #40]	; 0x28
 80049fe:	b95b      	cbnz	r3, 8004a18 <HAL_I2C_Mem_Read+0xc0>
 8004a00:	9302      	str	r3, [sp, #8]
 8004a02:	6823      	ldr	r3, [r4, #0]
 8004a04:	695a      	ldr	r2, [r3, #20]
 8004a06:	9202      	str	r2, [sp, #8]
 8004a08:	699a      	ldr	r2, [r3, #24]
 8004a0a:	9202      	str	r2, [sp, #8]
 8004a0c:	9a02      	ldr	r2, [sp, #8]
 8004a0e:	681a      	ldr	r2, [r3, #0]
 8004a10:	f442 7200 	orr.w	r2, r2, #512	; 0x200
 8004a14:	601a      	str	r2, [r3, #0]
 8004a16:	e075      	b.n	8004b04 <HAL_I2C_Mem_Read+0x1ac>
 8004a18:	2b01      	cmp	r3, #1
 8004a1a:	d00a      	beq.n	8004a32 <HAL_I2C_Mem_Read+0xda>
 8004a1c:	2b02      	cmp	r3, #2
 8004a1e:	d01a      	beq.n	8004a56 <HAL_I2C_Mem_Read+0xfe>
 8004a20:	2300      	movs	r3, #0
 8004a22:	9305      	str	r3, [sp, #20]
 8004a24:	6823      	ldr	r3, [r4, #0]
 8004a26:	695a      	ldr	r2, [r3, #20]
 8004a28:	9205      	str	r2, [sp, #20]
 8004a2a:	699b      	ldr	r3, [r3, #24]
 8004a2c:	9305      	str	r3, [sp, #20]
 8004a2e:	9b05      	ldr	r3, [sp, #20]
 8004a30:	e068      	b.n	8004b04 <HAL_I2C_Mem_Read+0x1ac>
 8004a32:	6822      	ldr	r2, [r4, #0]
 8004a34:	6813      	ldr	r3, [r2, #0]
 8004a36:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8004a3a:	6013      	str	r3, [r2, #0]
 8004a3c:	2300      	movs	r3, #0
 8004a3e:	9303      	str	r3, [sp, #12]
 8004a40:	6823      	ldr	r3, [r4, #0]
 8004a42:	695a      	ldr	r2, [r3, #20]
 8004a44:	9203      	str	r2, [sp, #12]
 8004a46:	699a      	ldr	r2, [r3, #24]
 8004a48:	9203      	str	r2, [sp, #12]
 8004a4a:	9a03      	ldr	r2, [sp, #12]
 8004a4c:	681a      	ldr	r2, [r3, #0]
 8004a4e:	f442 7200 	orr.w	r2, r2, #512	; 0x200
 8004a52:	601a      	str	r2, [r3, #0]
 8004a54:	e056      	b.n	8004b04 <HAL_I2C_Mem_Read+0x1ac>
 8004a56:	6822      	ldr	r2, [r4, #0]
 8004a58:	6813      	ldr	r3, [r2, #0]
 8004a5a:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8004a5e:	6013      	str	r3, [r2, #0]
 8004a60:	6822      	ldr	r2, [r4, #0]
 8004a62:	6813      	ldr	r3, [r2, #0]
 8004a64:	f443 6300 	orr.w	r3, r3, #2048	; 0x800
 8004a68:	6013      	str	r3, [r2, #0]
 8004a6a:	2300      	movs	r3, #0
 8004a6c:	9304      	str	r3, [sp, #16]
 8004a6e:	6823      	ldr	r3, [r4, #0]
 8004a70:	695a      	ldr	r2, [r3, #20]
 8004a72:	9204      	str	r2, [sp, #16]
 8004a74:	699b      	ldr	r3, [r3, #24]
 8004a76:	9304      	str	r3, [sp, #16]
 8004a78:	9b04      	ldr	r3, [sp, #16]
 8004a7a:	e043      	b.n	8004b04 <HAL_I2C_Mem_Read+0x1ac>
 8004a7c:	462a      	mov	r2, r5
 8004a7e:	4631      	mov	r1, r6
 8004a80:	4620      	mov	r0, r4
 8004a82:	f7ff fd82 	bl	800458a <I2C_WaitOnRXNEFlagUntilTimeout>
 8004a86:	2800      	cmp	r0, #0
 8004a88:	f040 80d8 	bne.w	8004c3c <HAL_I2C_Mem_Read+0x2e4>
 8004a8c:	6823      	ldr	r3, [r4, #0]
 8004a8e:	691a      	ldr	r2, [r3, #16]
 8004a90:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8004a92:	701a      	strb	r2, [r3, #0]
 8004a94:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8004a96:	3301      	adds	r3, #1
 8004a98:	6263      	str	r3, [r4, #36]	; 0x24
 8004a9a:	8d23      	ldrh	r3, [r4, #40]	; 0x28
 8004a9c:	3b01      	subs	r3, #1
 8004a9e:	8523      	strh	r3, [r4, #40]	; 0x28
 8004aa0:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 8004aa2:	b29b      	uxth	r3, r3
 8004aa4:	3b01      	subs	r3, #1
 8004aa6:	b29b      	uxth	r3, r3
 8004aa8:	8563      	strh	r3, [r4, #42]	; 0x2a
 8004aaa:	e02b      	b.n	8004b04 <HAL_I2C_Mem_Read+0x1ac>
 8004aac:	9500      	str	r5, [sp, #0]
 8004aae:	4633      	mov	r3, r6
 8004ab0:	2200      	movs	r2, #0
 8004ab2:	4940      	ldr	r1, [pc, #256]	; (8004bb4 <HAL_I2C_Mem_Read+0x25c>)
 8004ab4:	4620      	mov	r0, r4
 8004ab6:	f7ff fb33 	bl	8004120 <I2C_WaitOnFlagUntilTimeout>
 8004aba:	2800      	cmp	r0, #0
 8004abc:	f040 80c0 	bne.w	8004c40 <HAL_I2C_Mem_Read+0x2e8>
 8004ac0:	6822      	ldr	r2, [r4, #0]
 8004ac2:	6813      	ldr	r3, [r2, #0]
 8004ac4:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 8004ac8:	6013      	str	r3, [r2, #0]
 8004aca:	6823      	ldr	r3, [r4, #0]
 8004acc:	691a      	ldr	r2, [r3, #16]
 8004ace:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8004ad0:	701a      	strb	r2, [r3, #0]
 8004ad2:	6a62      	ldr	r2, [r4, #36]	; 0x24
 8004ad4:	1c53      	adds	r3, r2, #1
 8004ad6:	6263      	str	r3, [r4, #36]	; 0x24
 8004ad8:	8d23      	ldrh	r3, [r4, #40]	; 0x28
 8004ada:	3b01      	subs	r3, #1
 8004adc:	8523      	strh	r3, [r4, #40]	; 0x28
 8004ade:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 8004ae0:	b29b      	uxth	r3, r3
 8004ae2:	3b01      	subs	r3, #1
 8004ae4:	b29b      	uxth	r3, r3
 8004ae6:	8563      	strh	r3, [r4, #42]	; 0x2a
 8004ae8:	6823      	ldr	r3, [r4, #0]
 8004aea:	691b      	ldr	r3, [r3, #16]
 8004aec:	7053      	strb	r3, [r2, #1]
 8004aee:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8004af0:	3301      	adds	r3, #1
 8004af2:	6263      	str	r3, [r4, #36]	; 0x24
 8004af4:	8d23      	ldrh	r3, [r4, #40]	; 0x28
 8004af6:	3b01      	subs	r3, #1
 8004af8:	8523      	strh	r3, [r4, #40]	; 0x28
 8004afa:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 8004afc:	b29b      	uxth	r3, r3
 8004afe:	3b01      	subs	r3, #1
 8004b00:	b29b      	uxth	r3, r3
 8004b02:	8563      	strh	r3, [r4, #42]	; 0x2a
 8004b04:	8d23      	ldrh	r3, [r4, #40]	; 0x28
 8004b06:	2b00      	cmp	r3, #0
 8004b08:	f000 8089 	beq.w	8004c1e <HAL_I2C_Mem_Read+0x2c6>
 8004b0c:	2b03      	cmp	r3, #3
 8004b0e:	d853      	bhi.n	8004bb8 <HAL_I2C_Mem_Read+0x260>
 8004b10:	2b01      	cmp	r3, #1
 8004b12:	d0b3      	beq.n	8004a7c <HAL_I2C_Mem_Read+0x124>
 8004b14:	2b02      	cmp	r3, #2
 8004b16:	d0c9      	beq.n	8004aac <HAL_I2C_Mem_Read+0x154>
 8004b18:	9500      	str	r5, [sp, #0]
 8004b1a:	4633      	mov	r3, r6
 8004b1c:	2200      	movs	r2, #0
 8004b1e:	4925      	ldr	r1, [pc, #148]	; (8004bb4 <HAL_I2C_Mem_Read+0x25c>)
 8004b20:	4620      	mov	r0, r4
 8004b22:	f7ff fafd 	bl	8004120 <I2C_WaitOnFlagUntilTimeout>
 8004b26:	2800      	cmp	r0, #0
 8004b28:	f040 808c 	bne.w	8004c44 <HAL_I2C_Mem_Read+0x2ec>
 8004b2c:	6822      	ldr	r2, [r4, #0]
 8004b2e:	6813      	ldr	r3, [r2, #0]
 8004b30:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8004b34:	6013      	str	r3, [r2, #0]
 8004b36:	6823      	ldr	r3, [r4, #0]
 8004b38:	691a      	ldr	r2, [r3, #16]
 8004b3a:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8004b3c:	701a      	strb	r2, [r3, #0]
 8004b3e:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8004b40:	3301      	adds	r3, #1
 8004b42:	6263      	str	r3, [r4, #36]	; 0x24
 8004b44:	8d23      	ldrh	r3, [r4, #40]	; 0x28
 8004b46:	3b01      	subs	r3, #1
 8004b48:	8523      	strh	r3, [r4, #40]	; 0x28
 8004b4a:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 8004b4c:	b29b      	uxth	r3, r3
 8004b4e:	3b01      	subs	r3, #1
 8004b50:	b29b      	uxth	r3, r3
 8004b52:	8563      	strh	r3, [r4, #42]	; 0x2a
 8004b54:	9500      	str	r5, [sp, #0]
 8004b56:	4633      	mov	r3, r6
 8004b58:	2200      	movs	r2, #0
 8004b5a:	4916      	ldr	r1, [pc, #88]	; (8004bb4 <HAL_I2C_Mem_Read+0x25c>)
 8004b5c:	4620      	mov	r0, r4
 8004b5e:	f7ff fadf 	bl	8004120 <I2C_WaitOnFlagUntilTimeout>
 8004b62:	2800      	cmp	r0, #0
 8004b64:	d170      	bne.n	8004c48 <HAL_I2C_Mem_Read+0x2f0>
 8004b66:	6822      	ldr	r2, [r4, #0]
 8004b68:	6813      	ldr	r3, [r2, #0]
 8004b6a:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 8004b6e:	6013      	str	r3, [r2, #0]
 8004b70:	6823      	ldr	r3, [r4, #0]
 8004b72:	691a      	ldr	r2, [r3, #16]
 8004b74:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8004b76:	701a      	strb	r2, [r3, #0]
 8004b78:	6a62      	ldr	r2, [r4, #36]	; 0x24
 8004b7a:	1c53      	adds	r3, r2, #1
 8004b7c:	6263      	str	r3, [r4, #36]	; 0x24
 8004b7e:	8d23      	ldrh	r3, [r4, #40]	; 0x28
 8004b80:	3b01      	subs	r3, #1
 8004b82:	8523      	strh	r3, [r4, #40]	; 0x28
 8004b84:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 8004b86:	b29b      	uxth	r3, r3
 8004b88:	3b01      	subs	r3, #1
 8004b8a:	b29b      	uxth	r3, r3
 8004b8c:	8563      	strh	r3, [r4, #42]	; 0x2a
 8004b8e:	6823      	ldr	r3, [r4, #0]
 8004b90:	691b      	ldr	r3, [r3, #16]
 8004b92:	7053      	strb	r3, [r2, #1]
 8004b94:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8004b96:	3301      	adds	r3, #1
 8004b98:	6263      	str	r3, [r4, #36]	; 0x24
 8004b9a:	8d23      	ldrh	r3, [r4, #40]	; 0x28
 8004b9c:	3b01      	subs	r3, #1
 8004b9e:	8523      	strh	r3, [r4, #40]	; 0x28
 8004ba0:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 8004ba2:	b29b      	uxth	r3, r3
 8004ba4:	3b01      	subs	r3, #1
 8004ba6:	b29b      	uxth	r3, r3
 8004ba8:	8563      	strh	r3, [r4, #42]	; 0x2a
 8004baa:	e7ab      	b.n	8004b04 <HAL_I2C_Mem_Read+0x1ac>
 8004bac:	00100002 	.word	0x00100002
 8004bb0:	ffff0000 	.word	0xffff0000
 8004bb4:	00010004 	.word	0x00010004
 8004bb8:	462a      	mov	r2, r5
 8004bba:	4631      	mov	r1, r6
 8004bbc:	4620      	mov	r0, r4
 8004bbe:	f7ff fce4 	bl	800458a <I2C_WaitOnRXNEFlagUntilTimeout>
 8004bc2:	2800      	cmp	r0, #0
 8004bc4:	d142      	bne.n	8004c4c <HAL_I2C_Mem_Read+0x2f4>
 8004bc6:	6823      	ldr	r3, [r4, #0]
 8004bc8:	691a      	ldr	r2, [r3, #16]
 8004bca:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8004bcc:	701a      	strb	r2, [r3, #0]
 8004bce:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8004bd0:	3301      	adds	r3, #1
 8004bd2:	6263      	str	r3, [r4, #36]	; 0x24
 8004bd4:	8d22      	ldrh	r2, [r4, #40]	; 0x28
 8004bd6:	3a01      	subs	r2, #1
 8004bd8:	b292      	uxth	r2, r2
 8004bda:	8522      	strh	r2, [r4, #40]	; 0x28
 8004bdc:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 8004bde:	b29b      	uxth	r3, r3
 8004be0:	3b01      	subs	r3, #1
 8004be2:	b29b      	uxth	r3, r3
 8004be4:	8563      	strh	r3, [r4, #42]	; 0x2a
 8004be6:	6823      	ldr	r3, [r4, #0]
 8004be8:	6959      	ldr	r1, [r3, #20]
 8004bea:	f011 0f04 	tst.w	r1, #4
 8004bee:	d089      	beq.n	8004b04 <HAL_I2C_Mem_Read+0x1ac>
 8004bf0:	2a03      	cmp	r2, #3
 8004bf2:	d00f      	beq.n	8004c14 <HAL_I2C_Mem_Read+0x2bc>
 8004bf4:	6823      	ldr	r3, [r4, #0]
 8004bf6:	691a      	ldr	r2, [r3, #16]
 8004bf8:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8004bfa:	701a      	strb	r2, [r3, #0]
 8004bfc:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8004bfe:	3301      	adds	r3, #1
 8004c00:	6263      	str	r3, [r4, #36]	; 0x24
 8004c02:	8d23      	ldrh	r3, [r4, #40]	; 0x28
 8004c04:	3b01      	subs	r3, #1
 8004c06:	8523      	strh	r3, [r4, #40]	; 0x28
 8004c08:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 8004c0a:	b29b      	uxth	r3, r3
 8004c0c:	3b01      	subs	r3, #1
 8004c0e:	b29b      	uxth	r3, r3
 8004c10:	8563      	strh	r3, [r4, #42]	; 0x2a
 8004c12:	e777      	b.n	8004b04 <HAL_I2C_Mem_Read+0x1ac>
 8004c14:	681a      	ldr	r2, [r3, #0]
 8004c16:	f422 6280 	bic.w	r2, r2, #1024	; 0x400
 8004c1a:	601a      	str	r2, [r3, #0]
 8004c1c:	e7ea      	b.n	8004bf4 <HAL_I2C_Mem_Read+0x29c>
 8004c1e:	2320      	movs	r3, #32
 8004c20:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 8004c24:	2300      	movs	r3, #0
 8004c26:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 8004c2a:	f884 303c 	strb.w	r3, [r4, #60]	; 0x3c
 8004c2e:	e6a4      	b.n	800497a <HAL_I2C_Mem_Read+0x22>
 8004c30:	2702      	movs	r7, #2
 8004c32:	e6a2      	b.n	800497a <HAL_I2C_Mem_Read+0x22>
 8004c34:	2702      	movs	r7, #2
 8004c36:	e6a0      	b.n	800497a <HAL_I2C_Mem_Read+0x22>
 8004c38:	2701      	movs	r7, #1
 8004c3a:	e69e      	b.n	800497a <HAL_I2C_Mem_Read+0x22>
 8004c3c:	2701      	movs	r7, #1
 8004c3e:	e69c      	b.n	800497a <HAL_I2C_Mem_Read+0x22>
 8004c40:	2701      	movs	r7, #1
 8004c42:	e69a      	b.n	800497a <HAL_I2C_Mem_Read+0x22>
 8004c44:	2701      	movs	r7, #1
 8004c46:	e698      	b.n	800497a <HAL_I2C_Mem_Read+0x22>
 8004c48:	2701      	movs	r7, #1
 8004c4a:	e696      	b.n	800497a <HAL_I2C_Mem_Read+0x22>
 8004c4c:	2701      	movs	r7, #1
 8004c4e:	e694      	b.n	800497a <HAL_I2C_Mem_Read+0x22>

08004c50 <HAL_I2C_Mem_Read_IT>:
 8004c50:	b430      	push	{r4, r5}
 8004c52:	b082      	sub	sp, #8
 8004c54:	2400      	movs	r4, #0
 8004c56:	9401      	str	r4, [sp, #4]
 8004c58:	f890 403d 	ldrb.w	r4, [r0, #61]	; 0x3d
 8004c5c:	b2e4      	uxtb	r4, r4
 8004c5e:	2c20      	cmp	r4, #32
 8004c60:	d160      	bne.n	8004d24 <HAL_I2C_Mem_Read_IT+0xd4>
 8004c62:	4c33      	ldr	r4, [pc, #204]	; (8004d30 <HAL_I2C_Mem_Read_IT+0xe0>)
 8004c64:	6824      	ldr	r4, [r4, #0]
 8004c66:	08e4      	lsrs	r4, r4, #3
 8004c68:	4d32      	ldr	r5, [pc, #200]	; (8004d34 <HAL_I2C_Mem_Read_IT+0xe4>)
 8004c6a:	fba5 5404 	umull	r5, r4, r5, r4
 8004c6e:	0a24      	lsrs	r4, r4, #8
 8004c70:	eb04 0484 	add.w	r4, r4, r4, lsl #2
 8004c74:	eb04 0484 	add.w	r4, r4, r4, lsl #2
 8004c78:	9401      	str	r4, [sp, #4]
 8004c7a:	9c01      	ldr	r4, [sp, #4]
 8004c7c:	3c01      	subs	r4, #1
 8004c7e:	9401      	str	r4, [sp, #4]
 8004c80:	9c01      	ldr	r4, [sp, #4]
 8004c82:	2c00      	cmp	r4, #0
 8004c84:	d042      	beq.n	8004d0c <HAL_I2C_Mem_Read_IT+0xbc>
 8004c86:	6804      	ldr	r4, [r0, #0]
 8004c88:	69a5      	ldr	r5, [r4, #24]
 8004c8a:	f015 0f02 	tst.w	r5, #2
 8004c8e:	d1f4      	bne.n	8004c7a <HAL_I2C_Mem_Read_IT+0x2a>
 8004c90:	f890 503c 	ldrb.w	r5, [r0, #60]	; 0x3c
 8004c94:	2d01      	cmp	r5, #1
 8004c96:	d049      	beq.n	8004d2c <HAL_I2C_Mem_Read_IT+0xdc>
 8004c98:	2501      	movs	r5, #1
 8004c9a:	f880 503c 	strb.w	r5, [r0, #60]	; 0x3c
 8004c9e:	6825      	ldr	r5, [r4, #0]
 8004ca0:	f015 0f01 	tst.w	r5, #1
 8004ca4:	d103      	bne.n	8004cae <HAL_I2C_Mem_Read_IT+0x5e>
 8004ca6:	6825      	ldr	r5, [r4, #0]
 8004ca8:	f045 0501 	orr.w	r5, r5, #1
 8004cac:	6025      	str	r5, [r4, #0]
 8004cae:	6805      	ldr	r5, [r0, #0]
 8004cb0:	682c      	ldr	r4, [r5, #0]
 8004cb2:	f424 6400 	bic.w	r4, r4, #2048	; 0x800
 8004cb6:	602c      	str	r4, [r5, #0]
 8004cb8:	2422      	movs	r4, #34	; 0x22
 8004cba:	f880 403d 	strb.w	r4, [r0, #61]	; 0x3d
 8004cbe:	2440      	movs	r4, #64	; 0x40
 8004cc0:	f880 403e 	strb.w	r4, [r0, #62]	; 0x3e
 8004cc4:	2400      	movs	r4, #0
 8004cc6:	6404      	str	r4, [r0, #64]	; 0x40
 8004cc8:	9d04      	ldr	r5, [sp, #16]
 8004cca:	6245      	str	r5, [r0, #36]	; 0x24
 8004ccc:	f8bd 5014 	ldrh.w	r5, [sp, #20]
 8004cd0:	8545      	strh	r5, [r0, #42]	; 0x2a
 8004cd2:	8d45      	ldrh	r5, [r0, #42]	; 0x2a
 8004cd4:	8505      	strh	r5, [r0, #40]	; 0x28
 8004cd6:	4d18      	ldr	r5, [pc, #96]	; (8004d38 <HAL_I2C_Mem_Read_IT+0xe8>)
 8004cd8:	62c5      	str	r5, [r0, #44]	; 0x2c
 8004cda:	6441      	str	r1, [r0, #68]	; 0x44
 8004cdc:	6482      	str	r2, [r0, #72]	; 0x48
 8004cde:	64c3      	str	r3, [r0, #76]	; 0x4c
 8004ce0:	6504      	str	r4, [r0, #80]	; 0x50
 8004ce2:	6802      	ldr	r2, [r0, #0]
 8004ce4:	6813      	ldr	r3, [r2, #0]
 8004ce6:	f443 6380 	orr.w	r3, r3, #1024	; 0x400
 8004cea:	6013      	str	r3, [r2, #0]
 8004cec:	6802      	ldr	r2, [r0, #0]
 8004cee:	6813      	ldr	r3, [r2, #0]
 8004cf0:	f443 7380 	orr.w	r3, r3, #256	; 0x100
 8004cf4:	6013      	str	r3, [r2, #0]
 8004cf6:	f880 403c 	strb.w	r4, [r0, #60]	; 0x3c
 8004cfa:	8d03      	ldrh	r3, [r0, #40]	; 0x28
 8004cfc:	b123      	cbz	r3, 8004d08 <HAL_I2C_Mem_Read_IT+0xb8>
 8004cfe:	6802      	ldr	r2, [r0, #0]
 8004d00:	6853      	ldr	r3, [r2, #4]
 8004d02:	f443 63e0 	orr.w	r3, r3, #1792	; 0x700
 8004d06:	6053      	str	r3, [r2, #4]
 8004d08:	2000      	movs	r0, #0
 8004d0a:	e00c      	b.n	8004d26 <HAL_I2C_Mem_Read_IT+0xd6>
 8004d0c:	2300      	movs	r3, #0
 8004d0e:	6303      	str	r3, [r0, #48]	; 0x30
 8004d10:	2220      	movs	r2, #32
 8004d12:	f880 203d 	strb.w	r2, [r0, #61]	; 0x3d
 8004d16:	f880 303e 	strb.w	r3, [r0, #62]	; 0x3e
 8004d1a:	6c03      	ldr	r3, [r0, #64]	; 0x40
 8004d1c:	4313      	orrs	r3, r2
 8004d1e:	6403      	str	r3, [r0, #64]	; 0x40
 8004d20:	2002      	movs	r0, #2
 8004d22:	e000      	b.n	8004d26 <HAL_I2C_Mem_Read_IT+0xd6>
 8004d24:	2002      	movs	r0, #2
 8004d26:	b002      	add	sp, #8
 8004d28:	bc30      	pop	{r4, r5}
 8004d2a:	4770      	bx	lr
 8004d2c:	2002      	movs	r0, #2
 8004d2e:	e7fa      	b.n	8004d26 <HAL_I2C_Mem_Read_IT+0xd6>
 8004d30:	2000004c 	.word	0x2000004c
 8004d34:	14f8b589 	.word	0x14f8b589
 8004d38:	ffff0000 	.word	0xffff0000

08004d3c <HAL_I2C_MasterTxCpltCallback>:
 8004d3c:	4770      	bx	lr

08004d3e <HAL_I2C_MasterRxCpltCallback>:
 8004d3e:	4770      	bx	lr

08004d40 <HAL_I2C_SlaveTxCpltCallback>:
 8004d40:	4770      	bx	lr

08004d42 <I2C_SlaveTransmit_TXE>:
 8004d42:	b508      	push	{r3, lr}
 8004d44:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 8004d48:	b2da      	uxtb	r2, r3
 8004d4a:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8004d4c:	b29b      	uxth	r3, r3
 8004d4e:	b183      	cbz	r3, 8004d72 <I2C_SlaveTransmit_TXE+0x30>
 8004d50:	6a41      	ldr	r1, [r0, #36]	; 0x24
 8004d52:	6803      	ldr	r3, [r0, #0]
 8004d54:	7809      	ldrb	r1, [r1, #0]
 8004d56:	6119      	str	r1, [r3, #16]
 8004d58:	6a43      	ldr	r3, [r0, #36]	; 0x24
 8004d5a:	3301      	adds	r3, #1
 8004d5c:	6243      	str	r3, [r0, #36]	; 0x24
 8004d5e:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8004d60:	b29b      	uxth	r3, r3
 8004d62:	3b01      	subs	r3, #1
 8004d64:	b29b      	uxth	r3, r3
 8004d66:	8543      	strh	r3, [r0, #42]	; 0x2a
 8004d68:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8004d6a:	b29b      	uxth	r3, r3
 8004d6c:	b90b      	cbnz	r3, 8004d72 <I2C_SlaveTransmit_TXE+0x30>
 8004d6e:	2a29      	cmp	r2, #41	; 0x29
 8004d70:	d000      	beq.n	8004d74 <I2C_SlaveTransmit_TXE+0x32>
 8004d72:	bd08      	pop	{r3, pc}
 8004d74:	6802      	ldr	r2, [r0, #0]
 8004d76:	6853      	ldr	r3, [r2, #4]
 8004d78:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8004d7c:	6053      	str	r3, [r2, #4]
 8004d7e:	2321      	movs	r3, #33	; 0x21
 8004d80:	6303      	str	r3, [r0, #48]	; 0x30
 8004d82:	2328      	movs	r3, #40	; 0x28
 8004d84:	f880 303d 	strb.w	r3, [r0, #61]	; 0x3d
 8004d88:	f7ff ffda 	bl	8004d40 <HAL_I2C_SlaveTxCpltCallback>
 8004d8c:	e7f1      	b.n	8004d72 <I2C_SlaveTransmit_TXE+0x30>

08004d8e <HAL_I2C_SlaveRxCpltCallback>:
 8004d8e:	4770      	bx	lr

08004d90 <I2C_SlaveReceive_RXNE>:
 8004d90:	b508      	push	{r3, lr}
 8004d92:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 8004d96:	b2da      	uxtb	r2, r3
 8004d98:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8004d9a:	b29b      	uxth	r3, r3
 8004d9c:	b183      	cbz	r3, 8004dc0 <I2C_SlaveReceive_RXNE+0x30>
 8004d9e:	6803      	ldr	r3, [r0, #0]
 8004da0:	6919      	ldr	r1, [r3, #16]
 8004da2:	6a43      	ldr	r3, [r0, #36]	; 0x24
 8004da4:	7019      	strb	r1, [r3, #0]
 8004da6:	6a43      	ldr	r3, [r0, #36]	; 0x24
 8004da8:	3301      	adds	r3, #1
 8004daa:	6243      	str	r3, [r0, #36]	; 0x24
 8004dac:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8004dae:	b29b      	uxth	r3, r3
 8004db0:	3b01      	subs	r3, #1
 8004db2:	b29b      	uxth	r3, r3
 8004db4:	8543      	strh	r3, [r0, #42]	; 0x2a
 8004db6:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8004db8:	b29b      	uxth	r3, r3
 8004dba:	b90b      	cbnz	r3, 8004dc0 <I2C_SlaveReceive_RXNE+0x30>
 8004dbc:	2a2a      	cmp	r2, #42	; 0x2a
 8004dbe:	d000      	beq.n	8004dc2 <I2C_SlaveReceive_RXNE+0x32>
 8004dc0:	bd08      	pop	{r3, pc}
 8004dc2:	6802      	ldr	r2, [r0, #0]
 8004dc4:	6853      	ldr	r3, [r2, #4]
 8004dc6:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8004dca:	6053      	str	r3, [r2, #4]
 8004dcc:	2322      	movs	r3, #34	; 0x22
 8004dce:	6303      	str	r3, [r0, #48]	; 0x30
 8004dd0:	2328      	movs	r3, #40	; 0x28
 8004dd2:	f880 303d 	strb.w	r3, [r0, #61]	; 0x3d
 8004dd6:	f7ff ffda 	bl	8004d8e <HAL_I2C_SlaveRxCpltCallback>
 8004dda:	e7f1      	b.n	8004dc0 <I2C_SlaveReceive_RXNE+0x30>

08004ddc <HAL_I2C_AddrCallback>:
 8004ddc:	4770      	bx	lr

08004dde <I2C_Slave_ADDR>:
 8004dde:	b500      	push	{lr}
 8004de0:	b083      	sub	sp, #12
 8004de2:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 8004de6:	f003 0328 	and.w	r3, r3, #40	; 0x28
 8004dea:	2b28      	cmp	r3, #40	; 0x28
 8004dec:	d00c      	beq.n	8004e08 <I2C_Slave_ADDR+0x2a>
 8004dee:	2300      	movs	r3, #0
 8004df0:	9301      	str	r3, [sp, #4]
 8004df2:	6802      	ldr	r2, [r0, #0]
 8004df4:	6951      	ldr	r1, [r2, #20]
 8004df6:	9101      	str	r1, [sp, #4]
 8004df8:	6992      	ldr	r2, [r2, #24]
 8004dfa:	9201      	str	r2, [sp, #4]
 8004dfc:	9a01      	ldr	r2, [sp, #4]
 8004dfe:	f880 303c 	strb.w	r3, [r0, #60]	; 0x3c
 8004e02:	b003      	add	sp, #12
 8004e04:	f85d fb04 	ldr.w	pc, [sp], #4
 8004e08:	6802      	ldr	r2, [r0, #0]
 8004e0a:	6853      	ldr	r3, [r2, #4]
 8004e0c:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8004e10:	6053      	str	r3, [r2, #4]
 8004e12:	f011 0f04 	tst.w	r1, #4
 8004e16:	d00b      	beq.n	8004e30 <I2C_Slave_ADDR+0x52>
 8004e18:	2300      	movs	r3, #0
 8004e1a:	f011 0f80 	tst.w	r1, #128	; 0x80
 8004e1e:	d109      	bne.n	8004e34 <I2C_Slave_ADDR+0x56>
 8004e20:	8982      	ldrh	r2, [r0, #12]
 8004e22:	2100      	movs	r1, #0
 8004e24:	f880 103c 	strb.w	r1, [r0, #60]	; 0x3c
 8004e28:	4619      	mov	r1, r3
 8004e2a:	f7ff ffd7 	bl	8004ddc <HAL_I2C_AddrCallback>
 8004e2e:	e7e8      	b.n	8004e02 <I2C_Slave_ADDR+0x24>
 8004e30:	2301      	movs	r3, #1
 8004e32:	e7f2      	b.n	8004e1a <I2C_Slave_ADDR+0x3c>
 8004e34:	8b02      	ldrh	r2, [r0, #24]
 8004e36:	e7f4      	b.n	8004e22 <I2C_Slave_ADDR+0x44>

08004e38 <HAL_I2C_ListenCpltCallback>:
 8004e38:	4770      	bx	lr

08004e3a <HAL_I2C_MemTxCpltCallback>:
 8004e3a:	4770      	bx	lr

08004e3c <I2C_MasterTransmit_BTF>:
 8004e3c:	b508      	push	{r3, lr}
 8004e3e:	6ac2      	ldr	r2, [r0, #44]	; 0x2c
 8004e40:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 8004e44:	b2db      	uxtb	r3, r3
 8004e46:	2b21      	cmp	r3, #33	; 0x21
 8004e48:	d000      	beq.n	8004e4c <I2C_MasterTransmit_BTF+0x10>
 8004e4a:	bd08      	pop	{r3, pc}
 8004e4c:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8004e4e:	b29b      	uxth	r3, r3
 8004e50:	b163      	cbz	r3, 8004e6c <I2C_MasterTransmit_BTF+0x30>
 8004e52:	6a42      	ldr	r2, [r0, #36]	; 0x24
 8004e54:	6803      	ldr	r3, [r0, #0]
 8004e56:	7812      	ldrb	r2, [r2, #0]
 8004e58:	611a      	str	r2, [r3, #16]
 8004e5a:	6a43      	ldr	r3, [r0, #36]	; 0x24
 8004e5c:	3301      	adds	r3, #1
 8004e5e:	6243      	str	r3, [r0, #36]	; 0x24
 8004e60:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8004e62:	b29b      	uxth	r3, r3
 8004e64:	3b01      	subs	r3, #1
 8004e66:	b29b      	uxth	r3, r3
 8004e68:	8543      	strh	r3, [r0, #42]	; 0x2a
 8004e6a:	e7ee      	b.n	8004e4a <I2C_MasterTransmit_BTF+0xe>
 8004e6c:	2a08      	cmp	r2, #8
 8004e6e:	d004      	beq.n	8004e7a <I2C_MasterTransmit_BTF+0x3e>
 8004e70:	2a20      	cmp	r2, #32
 8004e72:	d002      	beq.n	8004e7a <I2C_MasterTransmit_BTF+0x3e>
 8004e74:	f512 3f80 	cmn.w	r2, #65536	; 0x10000
 8004e78:	d119      	bne.n	8004eae <I2C_MasterTransmit_BTF+0x72>
 8004e7a:	6802      	ldr	r2, [r0, #0]
 8004e7c:	6853      	ldr	r3, [r2, #4]
 8004e7e:	f423 63e0 	bic.w	r3, r3, #1792	; 0x700
 8004e82:	6053      	str	r3, [r2, #4]
 8004e84:	6802      	ldr	r2, [r0, #0]
 8004e86:	6813      	ldr	r3, [r2, #0]
 8004e88:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 8004e8c:	6013      	str	r3, [r2, #0]
 8004e8e:	2300      	movs	r3, #0
 8004e90:	6303      	str	r3, [r0, #48]	; 0x30
 8004e92:	2320      	movs	r3, #32
 8004e94:	f880 303d 	strb.w	r3, [r0, #61]	; 0x3d
 8004e98:	f890 303e 	ldrb.w	r3, [r0, #62]	; 0x3e
 8004e9c:	b2db      	uxtb	r3, r3
 8004e9e:	2b40      	cmp	r3, #64	; 0x40
 8004ea0:	d015      	beq.n	8004ece <I2C_MasterTransmit_BTF+0x92>
 8004ea2:	2300      	movs	r3, #0
 8004ea4:	f880 303e 	strb.w	r3, [r0, #62]	; 0x3e
 8004ea8:	f7ff ff48 	bl	8004d3c <HAL_I2C_MasterTxCpltCallback>
 8004eac:	e7cd      	b.n	8004e4a <I2C_MasterTransmit_BTF+0xe>
 8004eae:	6802      	ldr	r2, [r0, #0]
 8004eb0:	6853      	ldr	r3, [r2, #4]
 8004eb2:	f423 63e0 	bic.w	r3, r3, #1792	; 0x700
 8004eb6:	6053      	str	r3, [r2, #4]
 8004eb8:	2311      	movs	r3, #17
 8004eba:	6303      	str	r3, [r0, #48]	; 0x30
 8004ebc:	2300      	movs	r3, #0
 8004ebe:	f880 303e 	strb.w	r3, [r0, #62]	; 0x3e
 8004ec2:	2320      	movs	r3, #32
 8004ec4:	f880 303d 	strb.w	r3, [r0, #61]	; 0x3d
 8004ec8:	f7ff ff38 	bl	8004d3c <HAL_I2C_MasterTxCpltCallback>
 8004ecc:	e7bd      	b.n	8004e4a <I2C_MasterTransmit_BTF+0xe>
 8004ece:	2300      	movs	r3, #0
 8004ed0:	f880 303e 	strb.w	r3, [r0, #62]	; 0x3e
 8004ed4:	f7ff ffb1 	bl	8004e3a <HAL_I2C_MemTxCpltCallback>
 8004ed8:	e7b7      	b.n	8004e4a <I2C_MasterTransmit_BTF+0xe>

08004eda <I2C_MemoryTransmit_TXE_BTF>:
 8004eda:	b508      	push	{r3, lr}
 8004edc:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 8004ee0:	6d02      	ldr	r2, [r0, #80]	; 0x50
 8004ee2:	b99a      	cbnz	r2, 8004f0c <I2C_MemoryTransmit_TXE_BTF+0x32>
 8004ee4:	6cc3      	ldr	r3, [r0, #76]	; 0x4c
 8004ee6:	2b01      	cmp	r3, #1
 8004ee8:	d008      	beq.n	8004efc <I2C_MemoryTransmit_TXE_BTF+0x22>
 8004eea:	6c83      	ldr	r3, [r0, #72]	; 0x48
 8004eec:	f3c3 2307 	ubfx	r3, r3, #8, #8
 8004ef0:	6802      	ldr	r2, [r0, #0]
 8004ef2:	6113      	str	r3, [r2, #16]
 8004ef4:	6d03      	ldr	r3, [r0, #80]	; 0x50
 8004ef6:	3301      	adds	r3, #1
 8004ef8:	6503      	str	r3, [r0, #80]	; 0x50
 8004efa:	bd08      	pop	{r3, pc}
 8004efc:	6c83      	ldr	r3, [r0, #72]	; 0x48
 8004efe:	6802      	ldr	r2, [r0, #0]
 8004f00:	b2db      	uxtb	r3, r3
 8004f02:	6113      	str	r3, [r2, #16]
 8004f04:	6d03      	ldr	r3, [r0, #80]	; 0x50
 8004f06:	3302      	adds	r3, #2
 8004f08:	6503      	str	r3, [r0, #80]	; 0x50
 8004f0a:	e7f6      	b.n	8004efa <I2C_MemoryTransmit_TXE_BTF+0x20>
 8004f0c:	b2db      	uxtb	r3, r3
 8004f0e:	6d02      	ldr	r2, [r0, #80]	; 0x50
 8004f10:	2a01      	cmp	r2, #1
 8004f12:	d023      	beq.n	8004f5c <I2C_MemoryTransmit_TXE_BTF+0x82>
 8004f14:	6d02      	ldr	r2, [r0, #80]	; 0x50
 8004f16:	2a02      	cmp	r2, #2
 8004f18:	d13e      	bne.n	8004f98 <I2C_MemoryTransmit_TXE_BTF+0xbe>
 8004f1a:	2b22      	cmp	r3, #34	; 0x22
 8004f1c:	d026      	beq.n	8004f6c <I2C_MemoryTransmit_TXE_BTF+0x92>
 8004f1e:	8d42      	ldrh	r2, [r0, #42]	; 0x2a
 8004f20:	b292      	uxth	r2, r2
 8004f22:	b10a      	cbz	r2, 8004f28 <I2C_MemoryTransmit_TXE_BTF+0x4e>
 8004f24:	2b21      	cmp	r3, #33	; 0x21
 8004f26:	d02a      	beq.n	8004f7e <I2C_MemoryTransmit_TXE_BTF+0xa4>
 8004f28:	8d42      	ldrh	r2, [r0, #42]	; 0x2a
 8004f2a:	b292      	uxth	r2, r2
 8004f2c:	2a00      	cmp	r2, #0
 8004f2e:	d1e4      	bne.n	8004efa <I2C_MemoryTransmit_TXE_BTF+0x20>
 8004f30:	2b21      	cmp	r3, #33	; 0x21
 8004f32:	d1e2      	bne.n	8004efa <I2C_MemoryTransmit_TXE_BTF+0x20>
 8004f34:	6802      	ldr	r2, [r0, #0]
 8004f36:	6853      	ldr	r3, [r2, #4]
 8004f38:	f423 63e0 	bic.w	r3, r3, #1792	; 0x700
 8004f3c:	6053      	str	r3, [r2, #4]
 8004f3e:	6802      	ldr	r2, [r0, #0]
 8004f40:	6813      	ldr	r3, [r2, #0]
 8004f42:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 8004f46:	6013      	str	r3, [r2, #0]
 8004f48:	2300      	movs	r3, #0
 8004f4a:	6303      	str	r3, [r0, #48]	; 0x30
 8004f4c:	2220      	movs	r2, #32
 8004f4e:	f880 203d 	strb.w	r2, [r0, #61]	; 0x3d
 8004f52:	f880 303e 	strb.w	r3, [r0, #62]	; 0x3e
 8004f56:	f7ff ff70 	bl	8004e3a <HAL_I2C_MemTxCpltCallback>
 8004f5a:	e7ce      	b.n	8004efa <I2C_MemoryTransmit_TXE_BTF+0x20>
 8004f5c:	6c83      	ldr	r3, [r0, #72]	; 0x48
 8004f5e:	6802      	ldr	r2, [r0, #0]
 8004f60:	b2db      	uxtb	r3, r3
 8004f62:	6113      	str	r3, [r2, #16]
 8004f64:	6d03      	ldr	r3, [r0, #80]	; 0x50
 8004f66:	3301      	adds	r3, #1
 8004f68:	6503      	str	r3, [r0, #80]	; 0x50
 8004f6a:	e7c6      	b.n	8004efa <I2C_MemoryTransmit_TXE_BTF+0x20>
 8004f6c:	6802      	ldr	r2, [r0, #0]
 8004f6e:	6813      	ldr	r3, [r2, #0]
 8004f70:	f443 7380 	orr.w	r3, r3, #256	; 0x100
 8004f74:	6013      	str	r3, [r2, #0]
 8004f76:	6d03      	ldr	r3, [r0, #80]	; 0x50
 8004f78:	3301      	adds	r3, #1
 8004f7a:	6503      	str	r3, [r0, #80]	; 0x50
 8004f7c:	e7bd      	b.n	8004efa <I2C_MemoryTransmit_TXE_BTF+0x20>
 8004f7e:	6a42      	ldr	r2, [r0, #36]	; 0x24
 8004f80:	6803      	ldr	r3, [r0, #0]
 8004f82:	7812      	ldrb	r2, [r2, #0]
 8004f84:	611a      	str	r2, [r3, #16]
 8004f86:	6a43      	ldr	r3, [r0, #36]	; 0x24
 8004f88:	3301      	adds	r3, #1
 8004f8a:	6243      	str	r3, [r0, #36]	; 0x24
 8004f8c:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8004f8e:	b29b      	uxth	r3, r3
 8004f90:	3b01      	subs	r3, #1
 8004f92:	b29b      	uxth	r3, r3
 8004f94:	8543      	strh	r3, [r0, #42]	; 0x2a
 8004f96:	e7b0      	b.n	8004efa <I2C_MemoryTransmit_TXE_BTF+0x20>
 8004f98:	f7fe fee2 	bl	8003d60 <I2C_Flush_DR>
 8004f9c:	e7ad      	b.n	8004efa <I2C_MemoryTransmit_TXE_BTF+0x20>

08004f9e <I2C_MasterTransmit_TXE>:
 8004f9e:	b510      	push	{r4, lr}
 8004fa0:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 8004fa4:	b2db      	uxtb	r3, r3
 8004fa6:	f890 203e 	ldrb.w	r2, [r0, #62]	; 0x3e
 8004faa:	b2d2      	uxtb	r2, r2
 8004fac:	6ac4      	ldr	r4, [r0, #44]	; 0x2c
 8004fae:	8d01      	ldrh	r1, [r0, #40]	; 0x28
 8004fb0:	b909      	cbnz	r1, 8004fb6 <I2C_MasterTransmit_TXE+0x18>
 8004fb2:	2b21      	cmp	r3, #33	; 0x21
 8004fb4:	d004      	beq.n	8004fc0 <I2C_MasterTransmit_TXE+0x22>
 8004fb6:	2b21      	cmp	r3, #33	; 0x21
 8004fb8:	d03b      	beq.n	8005032 <I2C_MasterTransmit_TXE+0x94>
 8004fba:	2a40      	cmp	r2, #64	; 0x40
 8004fbc:	d037      	beq.n	800502e <I2C_MasterTransmit_TXE+0x90>
 8004fbe:	bd10      	pop	{r4, pc}
 8004fc0:	2c08      	cmp	r4, #8
 8004fc2:	d004      	beq.n	8004fce <I2C_MasterTransmit_TXE+0x30>
 8004fc4:	2c20      	cmp	r4, #32
 8004fc6:	d002      	beq.n	8004fce <I2C_MasterTransmit_TXE+0x30>
 8004fc8:	f514 3f80 	cmn.w	r4, #65536	; 0x10000
 8004fcc:	d119      	bne.n	8005002 <I2C_MasterTransmit_TXE+0x64>
 8004fce:	6802      	ldr	r2, [r0, #0]
 8004fd0:	6853      	ldr	r3, [r2, #4]
 8004fd2:	f423 63e0 	bic.w	r3, r3, #1792	; 0x700
 8004fd6:	6053      	str	r3, [r2, #4]
 8004fd8:	6802      	ldr	r2, [r0, #0]
 8004fda:	6813      	ldr	r3, [r2, #0]
 8004fdc:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 8004fe0:	6013      	str	r3, [r2, #0]
 8004fe2:	2300      	movs	r3, #0
 8004fe4:	6303      	str	r3, [r0, #48]	; 0x30
 8004fe6:	2320      	movs	r3, #32
 8004fe8:	f880 303d 	strb.w	r3, [r0, #61]	; 0x3d
 8004fec:	f890 303e 	ldrb.w	r3, [r0, #62]	; 0x3e
 8004ff0:	b2db      	uxtb	r3, r3
 8004ff2:	2b40      	cmp	r3, #64	; 0x40
 8004ff4:	d015      	beq.n	8005022 <I2C_MasterTransmit_TXE+0x84>
 8004ff6:	2300      	movs	r3, #0
 8004ff8:	f880 303e 	strb.w	r3, [r0, #62]	; 0x3e
 8004ffc:	f7ff fe9e 	bl	8004d3c <HAL_I2C_MasterTxCpltCallback>
 8005000:	e7dd      	b.n	8004fbe <I2C_MasterTransmit_TXE+0x20>
 8005002:	6802      	ldr	r2, [r0, #0]
 8005004:	6853      	ldr	r3, [r2, #4]
 8005006:	f423 63e0 	bic.w	r3, r3, #1792	; 0x700
 800500a:	6053      	str	r3, [r2, #4]
 800500c:	2311      	movs	r3, #17
 800500e:	6303      	str	r3, [r0, #48]	; 0x30
 8005010:	2300      	movs	r3, #0
 8005012:	f880 303e 	strb.w	r3, [r0, #62]	; 0x3e
 8005016:	2320      	movs	r3, #32
 8005018:	f880 303d 	strb.w	r3, [r0, #61]	; 0x3d
 800501c:	f7ff fe8e 	bl	8004d3c <HAL_I2C_MasterTxCpltCallback>
 8005020:	e7cd      	b.n	8004fbe <I2C_MasterTransmit_TXE+0x20>
 8005022:	2300      	movs	r3, #0
 8005024:	f880 303e 	strb.w	r3, [r0, #62]	; 0x3e
 8005028:	f7ff ff07 	bl	8004e3a <HAL_I2C_MemTxCpltCallback>
 800502c:	e7c7      	b.n	8004fbe <I2C_MasterTransmit_TXE+0x20>
 800502e:	2b22      	cmp	r3, #34	; 0x22
 8005030:	d1c5      	bne.n	8004fbe <I2C_MasterTransmit_TXE+0x20>
 8005032:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8005034:	b29b      	uxth	r3, r3
 8005036:	b92b      	cbnz	r3, 8005044 <I2C_MasterTransmit_TXE+0xa6>
 8005038:	6802      	ldr	r2, [r0, #0]
 800503a:	6853      	ldr	r3, [r2, #4]
 800503c:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8005040:	6053      	str	r3, [r2, #4]
 8005042:	e7bc      	b.n	8004fbe <I2C_MasterTransmit_TXE+0x20>
 8005044:	f890 303e 	ldrb.w	r3, [r0, #62]	; 0x3e
 8005048:	b2db      	uxtb	r3, r3
 800504a:	2b40      	cmp	r3, #64	; 0x40
 800504c:	d00c      	beq.n	8005068 <I2C_MasterTransmit_TXE+0xca>
 800504e:	6a42      	ldr	r2, [r0, #36]	; 0x24
 8005050:	6803      	ldr	r3, [r0, #0]
 8005052:	7812      	ldrb	r2, [r2, #0]
 8005054:	611a      	str	r2, [r3, #16]
 8005056:	6a43      	ldr	r3, [r0, #36]	; 0x24
 8005058:	3301      	adds	r3, #1
 800505a:	6243      	str	r3, [r0, #36]	; 0x24
 800505c:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 800505e:	b29b      	uxth	r3, r3
 8005060:	3b01      	subs	r3, #1
 8005062:	b29b      	uxth	r3, r3
 8005064:	8543      	strh	r3, [r0, #42]	; 0x2a
 8005066:	e7aa      	b.n	8004fbe <I2C_MasterTransmit_TXE+0x20>
 8005068:	f7ff ff37 	bl	8004eda <I2C_MemoryTransmit_TXE_BTF>
 800506c:	e7a7      	b.n	8004fbe <I2C_MasterTransmit_TXE+0x20>

0800506e <I2C_MasterReceive_BTF>:
 800506e:	b508      	push	{r3, lr}
 8005070:	6ac2      	ldr	r2, [r0, #44]	; 0x2c
 8005072:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8005074:	b29b      	uxth	r3, r3
 8005076:	2b04      	cmp	r3, #4
 8005078:	d014      	beq.n	80050a4 <I2C_MasterReceive_BTF+0x36>
 800507a:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 800507c:	b29b      	uxth	r3, r3
 800507e:	2b03      	cmp	r3, #3
 8005080:	d022      	beq.n	80050c8 <I2C_MasterReceive_BTF+0x5a>
 8005082:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8005084:	b29b      	uxth	r3, r3
 8005086:	2b02      	cmp	r3, #2
 8005088:	d039      	beq.n	80050fe <I2C_MasterReceive_BTF+0x90>
 800508a:	6803      	ldr	r3, [r0, #0]
 800508c:	691a      	ldr	r2, [r3, #16]
 800508e:	6a43      	ldr	r3, [r0, #36]	; 0x24
 8005090:	701a      	strb	r2, [r3, #0]
 8005092:	6a43      	ldr	r3, [r0, #36]	; 0x24
 8005094:	3301      	adds	r3, #1
 8005096:	6243      	str	r3, [r0, #36]	; 0x24
 8005098:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 800509a:	b29b      	uxth	r3, r3
 800509c:	3b01      	subs	r3, #1
 800509e:	b29b      	uxth	r3, r3
 80050a0:	8543      	strh	r3, [r0, #42]	; 0x2a
 80050a2:	e010      	b.n	80050c6 <I2C_MasterReceive_BTF+0x58>
 80050a4:	6802      	ldr	r2, [r0, #0]
 80050a6:	6853      	ldr	r3, [r2, #4]
 80050a8:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 80050ac:	6053      	str	r3, [r2, #4]
 80050ae:	6803      	ldr	r3, [r0, #0]
 80050b0:	691a      	ldr	r2, [r3, #16]
 80050b2:	6a43      	ldr	r3, [r0, #36]	; 0x24
 80050b4:	701a      	strb	r2, [r3, #0]
 80050b6:	6a43      	ldr	r3, [r0, #36]	; 0x24
 80050b8:	3301      	adds	r3, #1
 80050ba:	6243      	str	r3, [r0, #36]	; 0x24
 80050bc:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 80050be:	b29b      	uxth	r3, r3
 80050c0:	3b01      	subs	r3, #1
 80050c2:	b29b      	uxth	r3, r3
 80050c4:	8543      	strh	r3, [r0, #42]	; 0x2a
 80050c6:	bd08      	pop	{r3, pc}
 80050c8:	6801      	ldr	r1, [r0, #0]
 80050ca:	684b      	ldr	r3, [r1, #4]
 80050cc:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 80050d0:	604b      	str	r3, [r1, #4]
 80050d2:	2a04      	cmp	r2, #4
 80050d4:	d006      	beq.n	80050e4 <I2C_MasterReceive_BTF+0x76>
 80050d6:	2a02      	cmp	r2, #2
 80050d8:	d004      	beq.n	80050e4 <I2C_MasterReceive_BTF+0x76>
 80050da:	6802      	ldr	r2, [r0, #0]
 80050dc:	6813      	ldr	r3, [r2, #0]
 80050de:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 80050e2:	6013      	str	r3, [r2, #0]
 80050e4:	6803      	ldr	r3, [r0, #0]
 80050e6:	691a      	ldr	r2, [r3, #16]
 80050e8:	6a43      	ldr	r3, [r0, #36]	; 0x24
 80050ea:	701a      	strb	r2, [r3, #0]
 80050ec:	6a43      	ldr	r3, [r0, #36]	; 0x24
 80050ee:	3301      	adds	r3, #1
 80050f0:	6243      	str	r3, [r0, #36]	; 0x24
 80050f2:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 80050f4:	b29b      	uxth	r3, r3
 80050f6:	3b01      	subs	r3, #1
 80050f8:	b29b      	uxth	r3, r3
 80050fa:	8543      	strh	r3, [r0, #42]	; 0x2a
 80050fc:	e7e3      	b.n	80050c6 <I2C_MasterReceive_BTF+0x58>
 80050fe:	2a01      	cmp	r2, #1
 8005100:	d00b      	beq.n	800511a <I2C_MasterReceive_BTF+0xac>
 8005102:	2a10      	cmp	r2, #16
 8005104:	d009      	beq.n	800511a <I2C_MasterReceive_BTF+0xac>
 8005106:	2a04      	cmp	r2, #4
 8005108:	d03a      	beq.n	8005180 <I2C_MasterReceive_BTF+0x112>
 800510a:	2a02      	cmp	r2, #2
 800510c:	d038      	beq.n	8005180 <I2C_MasterReceive_BTF+0x112>
 800510e:	6801      	ldr	r1, [r0, #0]
 8005110:	680b      	ldr	r3, [r1, #0]
 8005112:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 8005116:	600b      	str	r3, [r1, #0]
 8005118:	e004      	b.n	8005124 <I2C_MasterReceive_BTF+0xb6>
 800511a:	6801      	ldr	r1, [r0, #0]
 800511c:	680b      	ldr	r3, [r1, #0]
 800511e:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8005122:	600b      	str	r3, [r1, #0]
 8005124:	6803      	ldr	r3, [r0, #0]
 8005126:	6919      	ldr	r1, [r3, #16]
 8005128:	6a43      	ldr	r3, [r0, #36]	; 0x24
 800512a:	7019      	strb	r1, [r3, #0]
 800512c:	6a41      	ldr	r1, [r0, #36]	; 0x24
 800512e:	1c4b      	adds	r3, r1, #1
 8005130:	6243      	str	r3, [r0, #36]	; 0x24
 8005132:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 8005134:	b29b      	uxth	r3, r3
 8005136:	3b01      	subs	r3, #1
 8005138:	b29b      	uxth	r3, r3
 800513a:	8543      	strh	r3, [r0, #42]	; 0x2a
 800513c:	6803      	ldr	r3, [r0, #0]
 800513e:	691b      	ldr	r3, [r3, #16]
 8005140:	704b      	strb	r3, [r1, #1]
 8005142:	6a43      	ldr	r3, [r0, #36]	; 0x24
 8005144:	3301      	adds	r3, #1
 8005146:	6243      	str	r3, [r0, #36]	; 0x24
 8005148:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 800514a:	b29b      	uxth	r3, r3
 800514c:	3b01      	subs	r3, #1
 800514e:	b29b      	uxth	r3, r3
 8005150:	8543      	strh	r3, [r0, #42]	; 0x2a
 8005152:	6801      	ldr	r1, [r0, #0]
 8005154:	684b      	ldr	r3, [r1, #4]
 8005156:	f423 7340 	bic.w	r3, r3, #768	; 0x300
 800515a:	604b      	str	r3, [r1, #4]
 800515c:	2320      	movs	r3, #32
 800515e:	f880 303d 	strb.w	r3, [r0, #61]	; 0x3d
 8005162:	f890 303e 	ldrb.w	r3, [r0, #62]	; 0x3e
 8005166:	b2db      	uxtb	r3, r3
 8005168:	2b40      	cmp	r3, #64	; 0x40
 800516a:	d00f      	beq.n	800518c <I2C_MasterReceive_BTF+0x11e>
 800516c:	2300      	movs	r3, #0
 800516e:	f880 303e 	strb.w	r3, [r0, #62]	; 0x3e
 8005172:	2a08      	cmp	r2, #8
 8005174:	d011      	beq.n	800519a <I2C_MasterReceive_BTF+0x12c>
 8005176:	2a20      	cmp	r2, #32
 8005178:	d00f      	beq.n	800519a <I2C_MasterReceive_BTF+0x12c>
 800517a:	2312      	movs	r3, #18
 800517c:	6303      	str	r3, [r0, #48]	; 0x30
 800517e:	e00e      	b.n	800519e <I2C_MasterReceive_BTF+0x130>
 8005180:	6801      	ldr	r1, [r0, #0]
 8005182:	680b      	ldr	r3, [r1, #0]
 8005184:	f443 6380 	orr.w	r3, r3, #1024	; 0x400
 8005188:	600b      	str	r3, [r1, #0]
 800518a:	e7cb      	b.n	8005124 <I2C_MasterReceive_BTF+0xb6>
 800518c:	2300      	movs	r3, #0
 800518e:	f880 303e 	strb.w	r3, [r0, #62]	; 0x3e
 8005192:	6303      	str	r3, [r0, #48]	; 0x30
 8005194:	f7fc fd0a 	bl	8001bac <HAL_I2C_MemRxCpltCallback>
 8005198:	e795      	b.n	80050c6 <I2C_MasterReceive_BTF+0x58>
 800519a:	2300      	movs	r3, #0
 800519c:	6303      	str	r3, [r0, #48]	; 0x30
 800519e:	f7ff fdce 	bl	8004d3e <HAL_I2C_MasterRxCpltCallback>
 80051a2:	e790      	b.n	80050c6 <I2C_MasterReceive_BTF+0x58>

080051a4 <HAL_I2C_ErrorCallback>:
 80051a4:	4770      	bx	lr

080051a6 <I2C_MasterReceive_RXNE>:
 80051a6:	b538      	push	{r3, r4, r5, lr}
 80051a8:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 80051ac:	b2db      	uxtb	r3, r3
 80051ae:	2b22      	cmp	r3, #34	; 0x22
 80051b0:	d000      	beq.n	80051b4 <I2C_MasterReceive_RXNE+0xe>
 80051b2:	bd38      	pop	{r3, r4, r5, pc}
 80051b4:	4604      	mov	r4, r0
 80051b6:	6ac5      	ldr	r5, [r0, #44]	; 0x2c
 80051b8:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 80051ba:	b29b      	uxth	r3, r3
 80051bc:	2b03      	cmp	r3, #3
 80051be:	d915      	bls.n	80051ec <I2C_MasterReceive_RXNE+0x46>
 80051c0:	6803      	ldr	r3, [r0, #0]
 80051c2:	691a      	ldr	r2, [r3, #16]
 80051c4:	6a43      	ldr	r3, [r0, #36]	; 0x24
 80051c6:	701a      	strb	r2, [r3, #0]
 80051c8:	6a43      	ldr	r3, [r0, #36]	; 0x24
 80051ca:	3301      	adds	r3, #1
 80051cc:	6243      	str	r3, [r0, #36]	; 0x24
 80051ce:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 80051d0:	b29b      	uxth	r3, r3
 80051d2:	3b01      	subs	r3, #1
 80051d4:	b29b      	uxth	r3, r3
 80051d6:	8543      	strh	r3, [r0, #42]	; 0x2a
 80051d8:	8d43      	ldrh	r3, [r0, #42]	; 0x2a
 80051da:	b29b      	uxth	r3, r3
 80051dc:	2b03      	cmp	r3, #3
 80051de:	d1e8      	bne.n	80051b2 <I2C_MasterReceive_RXNE+0xc>
 80051e0:	6802      	ldr	r2, [r0, #0]
 80051e2:	6853      	ldr	r3, [r2, #4]
 80051e4:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 80051e8:	6053      	str	r3, [r2, #4]
 80051ea:	e7e2      	b.n	80051b2 <I2C_MasterReceive_RXNE+0xc>
 80051ec:	6ac2      	ldr	r2, [r0, #44]	; 0x2c
 80051ee:	2a02      	cmp	r2, #2
 80051f0:	d001      	beq.n	80051f6 <I2C_MasterReceive_RXNE+0x50>
 80051f2:	2b01      	cmp	r3, #1
 80051f4:	d905      	bls.n	8005202 <I2C_MasterReceive_RXNE+0x5c>
 80051f6:	6822      	ldr	r2, [r4, #0]
 80051f8:	6853      	ldr	r3, [r2, #4]
 80051fa:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 80051fe:	6053      	str	r3, [r2, #4]
 8005200:	e7d7      	b.n	80051b2 <I2C_MasterReceive_RXNE+0xc>
 8005202:	f7fe ff41 	bl	8004088 <I2C_WaitOnSTOPRequestThroughIT>
 8005206:	2800      	cmp	r0, #0
 8005208:	d135      	bne.n	8005276 <I2C_MasterReceive_RXNE+0xd0>
 800520a:	6822      	ldr	r2, [r4, #0]
 800520c:	6813      	ldr	r3, [r2, #0]
 800520e:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8005212:	6013      	str	r3, [r2, #0]
 8005214:	6822      	ldr	r2, [r4, #0]
 8005216:	6853      	ldr	r3, [r2, #4]
 8005218:	f423 63e0 	bic.w	r3, r3, #1792	; 0x700
 800521c:	6053      	str	r3, [r2, #4]
 800521e:	6823      	ldr	r3, [r4, #0]
 8005220:	691a      	ldr	r2, [r3, #16]
 8005222:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8005224:	701a      	strb	r2, [r3, #0]
 8005226:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8005228:	3301      	adds	r3, #1
 800522a:	6263      	str	r3, [r4, #36]	; 0x24
 800522c:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 800522e:	b29b      	uxth	r3, r3
 8005230:	3b01      	subs	r3, #1
 8005232:	b29b      	uxth	r3, r3
 8005234:	8563      	strh	r3, [r4, #42]	; 0x2a
 8005236:	2320      	movs	r3, #32
 8005238:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 800523c:	f894 303e 	ldrb.w	r3, [r4, #62]	; 0x3e
 8005240:	b2db      	uxtb	r3, r3
 8005242:	2b40      	cmp	r3, #64	; 0x40
 8005244:	d009      	beq.n	800525a <I2C_MasterReceive_RXNE+0xb4>
 8005246:	2300      	movs	r3, #0
 8005248:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 800524c:	2d08      	cmp	r5, #8
 800524e:	d00c      	beq.n	800526a <I2C_MasterReceive_RXNE+0xc4>
 8005250:	2d20      	cmp	r5, #32
 8005252:	d00a      	beq.n	800526a <I2C_MasterReceive_RXNE+0xc4>
 8005254:	2312      	movs	r3, #18
 8005256:	6323      	str	r3, [r4, #48]	; 0x30
 8005258:	e009      	b.n	800526e <I2C_MasterReceive_RXNE+0xc8>
 800525a:	2300      	movs	r3, #0
 800525c:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 8005260:	6323      	str	r3, [r4, #48]	; 0x30
 8005262:	4620      	mov	r0, r4
 8005264:	f7fc fca2 	bl	8001bac <HAL_I2C_MemRxCpltCallback>
 8005268:	e7a3      	b.n	80051b2 <I2C_MasterReceive_RXNE+0xc>
 800526a:	2300      	movs	r3, #0
 800526c:	6323      	str	r3, [r4, #48]	; 0x30
 800526e:	4620      	mov	r0, r4
 8005270:	f7ff fd65 	bl	8004d3e <HAL_I2C_MasterRxCpltCallback>
 8005274:	e79d      	b.n	80051b2 <I2C_MasterReceive_RXNE+0xc>
 8005276:	6822      	ldr	r2, [r4, #0]
 8005278:	6853      	ldr	r3, [r2, #4]
 800527a:	f423 63e0 	bic.w	r3, r3, #1792	; 0x700
 800527e:	6053      	str	r3, [r2, #4]
 8005280:	6823      	ldr	r3, [r4, #0]
 8005282:	691a      	ldr	r2, [r3, #16]
 8005284:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8005286:	701a      	strb	r2, [r3, #0]
 8005288:	6a63      	ldr	r3, [r4, #36]	; 0x24
 800528a:	3301      	adds	r3, #1
 800528c:	6263      	str	r3, [r4, #36]	; 0x24
 800528e:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 8005290:	b29b      	uxth	r3, r3
 8005292:	3b01      	subs	r3, #1
 8005294:	b29b      	uxth	r3, r3
 8005296:	8563      	strh	r3, [r4, #42]	; 0x2a
 8005298:	2320      	movs	r3, #32
 800529a:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 800529e:	2300      	movs	r3, #0
 80052a0:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 80052a4:	4620      	mov	r0, r4
 80052a6:	f7ff ff7d 	bl	80051a4 <HAL_I2C_ErrorCallback>
 80052aa:	e782      	b.n	80051b2 <I2C_MasterReceive_RXNE+0xc>

080052ac <HAL_I2C_AbortCpltCallback>:
 80052ac:	4770      	bx	lr
	...

080052b0 <I2C_DMAAbort>:
 80052b0:	b500      	push	{lr}
 80052b2:	b083      	sub	sp, #12
 80052b4:	2300      	movs	r3, #0
 80052b6:	9301      	str	r3, [sp, #4]
 80052b8:	6b80      	ldr	r0, [r0, #56]	; 0x38
 80052ba:	f890 203d 	ldrb.w	r2, [r0, #61]	; 0x3d
 80052be:	b2d2      	uxtb	r2, r2
 80052c0:	4b32      	ldr	r3, [pc, #200]	; (800538c <I2C_DMAAbort+0xdc>)
 80052c2:	681b      	ldr	r3, [r3, #0]
 80052c4:	08db      	lsrs	r3, r3, #3
 80052c6:	4932      	ldr	r1, [pc, #200]	; (8005390 <I2C_DMAAbort+0xe0>)
 80052c8:	fba1 1303 	umull	r1, r3, r1, r3
 80052cc:	0a1b      	lsrs	r3, r3, #8
 80052ce:	eb03 0383 	add.w	r3, r3, r3, lsl #2
 80052d2:	ebc3 03c3 	rsb	r3, r3, r3, lsl #3
 80052d6:	9301      	str	r3, [sp, #4]
 80052d8:	9b01      	ldr	r3, [sp, #4]
 80052da:	b143      	cbz	r3, 80052ee <I2C_DMAAbort+0x3e>
 80052dc:	9b01      	ldr	r3, [sp, #4]
 80052de:	3b01      	subs	r3, #1
 80052e0:	9301      	str	r3, [sp, #4]
 80052e2:	6803      	ldr	r3, [r0, #0]
 80052e4:	681b      	ldr	r3, [r3, #0]
 80052e6:	f413 7f00 	tst.w	r3, #512	; 0x200
 80052ea:	d1f5      	bne.n	80052d8 <I2C_DMAAbort+0x28>
 80052ec:	e003      	b.n	80052f6 <I2C_DMAAbort+0x46>
 80052ee:	6c03      	ldr	r3, [r0, #64]	; 0x40
 80052f0:	f043 0320 	orr.w	r3, r3, #32
 80052f4:	6403      	str	r3, [r0, #64]	; 0x40
 80052f6:	6b43      	ldr	r3, [r0, #52]	; 0x34
 80052f8:	b10b      	cbz	r3, 80052fe <I2C_DMAAbort+0x4e>
 80052fa:	2100      	movs	r1, #0
 80052fc:	63d9      	str	r1, [r3, #60]	; 0x3c
 80052fe:	6b83      	ldr	r3, [r0, #56]	; 0x38
 8005300:	b10b      	cbz	r3, 8005306 <I2C_DMAAbort+0x56>
 8005302:	2100      	movs	r1, #0
 8005304:	63d9      	str	r1, [r3, #60]	; 0x3c
 8005306:	6801      	ldr	r1, [r0, #0]
 8005308:	680b      	ldr	r3, [r1, #0]
 800530a:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 800530e:	600b      	str	r3, [r1, #0]
 8005310:	2300      	movs	r3, #0
 8005312:	8543      	strh	r3, [r0, #42]	; 0x2a
 8005314:	6b43      	ldr	r3, [r0, #52]	; 0x34
 8005316:	b10b      	cbz	r3, 800531c <I2C_DMAAbort+0x6c>
 8005318:	2100      	movs	r1, #0
 800531a:	6519      	str	r1, [r3, #80]	; 0x50
 800531c:	6b83      	ldr	r3, [r0, #56]	; 0x38
 800531e:	b10b      	cbz	r3, 8005324 <I2C_DMAAbort+0x74>
 8005320:	2100      	movs	r1, #0
 8005322:	6519      	str	r1, [r3, #80]	; 0x50
 8005324:	6801      	ldr	r1, [r0, #0]
 8005326:	680b      	ldr	r3, [r1, #0]
 8005328:	f023 0301 	bic.w	r3, r3, #1
 800532c:	600b      	str	r3, [r1, #0]
 800532e:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 8005332:	b2db      	uxtb	r3, r3
 8005334:	2b60      	cmp	r3, #96	; 0x60
 8005336:	d00e      	beq.n	8005356 <I2C_DMAAbort+0xa6>
 8005338:	f002 0228 	and.w	r2, r2, #40	; 0x28
 800533c:	2a28      	cmp	r2, #40	; 0x28
 800533e:	d014      	beq.n	800536a <I2C_DMAAbort+0xba>
 8005340:	2320      	movs	r3, #32
 8005342:	f880 303d 	strb.w	r3, [r0, #61]	; 0x3d
 8005346:	2300      	movs	r3, #0
 8005348:	f880 303e 	strb.w	r3, [r0, #62]	; 0x3e
 800534c:	f7ff ff2a 	bl	80051a4 <HAL_I2C_ErrorCallback>
 8005350:	b003      	add	sp, #12
 8005352:	f85d fb04 	ldr.w	pc, [sp], #4
 8005356:	2320      	movs	r3, #32
 8005358:	f880 303d 	strb.w	r3, [r0, #61]	; 0x3d
 800535c:	2300      	movs	r3, #0
 800535e:	f880 303e 	strb.w	r3, [r0, #62]	; 0x3e
 8005362:	6403      	str	r3, [r0, #64]	; 0x40
 8005364:	f7ff ffa2 	bl	80052ac <HAL_I2C_AbortCpltCallback>
 8005368:	e7f2      	b.n	8005350 <I2C_DMAAbort+0xa0>
 800536a:	6802      	ldr	r2, [r0, #0]
 800536c:	6813      	ldr	r3, [r2, #0]
 800536e:	f043 0301 	orr.w	r3, r3, #1
 8005372:	6013      	str	r3, [r2, #0]
 8005374:	6802      	ldr	r2, [r0, #0]
 8005376:	6813      	ldr	r3, [r2, #0]
 8005378:	f443 6380 	orr.w	r3, r3, #1024	; 0x400
 800537c:	6013      	str	r3, [r2, #0]
 800537e:	2300      	movs	r3, #0
 8005380:	6303      	str	r3, [r0, #48]	; 0x30
 8005382:	2328      	movs	r3, #40	; 0x28
 8005384:	f880 303d 	strb.w	r3, [r0, #61]	; 0x3d
 8005388:	e7e0      	b.n	800534c <I2C_DMAAbort+0x9c>
 800538a:	bf00      	nop
 800538c:	2000004c 	.word	0x2000004c
 8005390:	14f8b589 	.word	0x14f8b589

08005394 <I2C_ITError>:
 8005394:	b510      	push	{r4, lr}
 8005396:	4604      	mov	r4, r0
 8005398:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 800539c:	b2db      	uxtb	r3, r3
 800539e:	f890 203e 	ldrb.w	r2, [r0, #62]	; 0x3e
 80053a2:	b2d2      	uxtb	r2, r2
 80053a4:	2a10      	cmp	r2, #16
 80053a6:	d036      	beq.n	8005416 <I2C_ITError+0x82>
 80053a8:	2a40      	cmp	r2, #64	; 0x40
 80053aa:	d034      	beq.n	8005416 <I2C_ITError+0x82>
 80053ac:	f003 0228 	and.w	r2, r3, #40	; 0x28
 80053b0:	2a28      	cmp	r2, #40	; 0x28
 80053b2:	d038      	beq.n	8005426 <I2C_ITError+0x92>
 80053b4:	6822      	ldr	r2, [r4, #0]
 80053b6:	6852      	ldr	r2, [r2, #4]
 80053b8:	f412 6f00 	tst.w	r2, #2048	; 0x800
 80053bc:	d107      	bne.n	80053ce <I2C_ITError+0x3a>
 80053be:	2b60      	cmp	r3, #96	; 0x60
 80053c0:	d005      	beq.n	80053ce <I2C_ITError+0x3a>
 80053c2:	2320      	movs	r3, #32
 80053c4:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 80053c8:	2300      	movs	r3, #0
 80053ca:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 80053ce:	2300      	movs	r3, #0
 80053d0:	6323      	str	r3, [r4, #48]	; 0x30
 80053d2:	6823      	ldr	r3, [r4, #0]
 80053d4:	685a      	ldr	r2, [r3, #4]
 80053d6:	f412 6f00 	tst.w	r2, #2048	; 0x800
 80053da:	d048      	beq.n	800546e <I2C_ITError+0xda>
 80053dc:	685a      	ldr	r2, [r3, #4]
 80053de:	f422 6200 	bic.w	r2, r2, #2048	; 0x800
 80053e2:	605a      	str	r2, [r3, #4]
 80053e4:	6b62      	ldr	r2, [r4, #52]	; 0x34
 80053e6:	f892 3035 	ldrb.w	r3, [r2, #53]	; 0x35
 80053ea:	b2db      	uxtb	r3, r3
 80053ec:	2b01      	cmp	r3, #1
 80053ee:	d020      	beq.n	8005432 <I2C_ITError+0x9e>
 80053f0:	4b44      	ldr	r3, [pc, #272]	; (8005504 <I2C_ITError+0x170>)
 80053f2:	6513      	str	r3, [r2, #80]	; 0x50
 80053f4:	6b60      	ldr	r0, [r4, #52]	; 0x34
 80053f6:	f000 fb3a 	bl	8005a6e <HAL_DMA_Abort_IT>
 80053fa:	2800      	cmp	r0, #0
 80053fc:	d049      	beq.n	8005492 <I2C_ITError+0xfe>
 80053fe:	6822      	ldr	r2, [r4, #0]
 8005400:	6813      	ldr	r3, [r2, #0]
 8005402:	f023 0301 	bic.w	r3, r3, #1
 8005406:	6013      	str	r3, [r2, #0]
 8005408:	2320      	movs	r3, #32
 800540a:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 800540e:	6b60      	ldr	r0, [r4, #52]	; 0x34
 8005410:	6d03      	ldr	r3, [r0, #80]	; 0x50
 8005412:	4798      	blx	r3
 8005414:	e03d      	b.n	8005492 <I2C_ITError+0xfe>
 8005416:	2b22      	cmp	r3, #34	; 0x22
 8005418:	d1c8      	bne.n	80053ac <I2C_ITError+0x18>
 800541a:	6821      	ldr	r1, [r4, #0]
 800541c:	680a      	ldr	r2, [r1, #0]
 800541e:	f422 6200 	bic.w	r2, r2, #2048	; 0x800
 8005422:	600a      	str	r2, [r1, #0]
 8005424:	e7c2      	b.n	80053ac <I2C_ITError+0x18>
 8005426:	2300      	movs	r3, #0
 8005428:	6323      	str	r3, [r4, #48]	; 0x30
 800542a:	2328      	movs	r3, #40	; 0x28
 800542c:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 8005430:	e7cf      	b.n	80053d2 <I2C_ITError+0x3e>
 8005432:	6ba3      	ldr	r3, [r4, #56]	; 0x38
 8005434:	4a33      	ldr	r2, [pc, #204]	; (8005504 <I2C_ITError+0x170>)
 8005436:	651a      	str	r2, [r3, #80]	; 0x50
 8005438:	6ba0      	ldr	r0, [r4, #56]	; 0x38
 800543a:	f000 fb18 	bl	8005a6e <HAL_DMA_Abort_IT>
 800543e:	b340      	cbz	r0, 8005492 <I2C_ITError+0xfe>
 8005440:	6823      	ldr	r3, [r4, #0]
 8005442:	695a      	ldr	r2, [r3, #20]
 8005444:	f012 0f40 	tst.w	r2, #64	; 0x40
 8005448:	d005      	beq.n	8005456 <I2C_ITError+0xc2>
 800544a:	691a      	ldr	r2, [r3, #16]
 800544c:	6a63      	ldr	r3, [r4, #36]	; 0x24
 800544e:	701a      	strb	r2, [r3, #0]
 8005450:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8005452:	3301      	adds	r3, #1
 8005454:	6263      	str	r3, [r4, #36]	; 0x24
 8005456:	6822      	ldr	r2, [r4, #0]
 8005458:	6813      	ldr	r3, [r2, #0]
 800545a:	f023 0301 	bic.w	r3, r3, #1
 800545e:	6013      	str	r3, [r2, #0]
 8005460:	2320      	movs	r3, #32
 8005462:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 8005466:	6ba0      	ldr	r0, [r4, #56]	; 0x38
 8005468:	6d03      	ldr	r3, [r0, #80]	; 0x50
 800546a:	4798      	blx	r3
 800546c:	e011      	b.n	8005492 <I2C_ITError+0xfe>
 800546e:	f894 203d 	ldrb.w	r2, [r4, #61]	; 0x3d
 8005472:	b2d2      	uxtb	r2, r2
 8005474:	2a60      	cmp	r2, #96	; 0x60
 8005476:	d01f      	beq.n	80054b8 <I2C_ITError+0x124>
 8005478:	695a      	ldr	r2, [r3, #20]
 800547a:	f012 0f40 	tst.w	r2, #64	; 0x40
 800547e:	d005      	beq.n	800548c <I2C_ITError+0xf8>
 8005480:	691a      	ldr	r2, [r3, #16]
 8005482:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8005484:	701a      	strb	r2, [r3, #0]
 8005486:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8005488:	3301      	adds	r3, #1
 800548a:	6263      	str	r3, [r4, #36]	; 0x24
 800548c:	4620      	mov	r0, r4
 800548e:	f7ff fe89 	bl	80051a4 <HAL_I2C_ErrorCallback>
 8005492:	6c23      	ldr	r3, [r4, #64]	; 0x40
 8005494:	f013 0f0f 	tst.w	r3, #15
 8005498:	d004      	beq.n	80054a4 <I2C_ITError+0x110>
 800549a:	6822      	ldr	r2, [r4, #0]
 800549c:	6853      	ldr	r3, [r2, #4]
 800549e:	f423 63e0 	bic.w	r3, r3, #1792	; 0x700
 80054a2:	6053      	str	r3, [r2, #4]
 80054a4:	f894 303d 	ldrb.w	r3, [r4, #61]	; 0x3d
 80054a8:	b2db      	uxtb	r3, r3
 80054aa:	6c22      	ldr	r2, [r4, #64]	; 0x40
 80054ac:	f012 0f04 	tst.w	r2, #4
 80054b0:	d001      	beq.n	80054b6 <I2C_ITError+0x122>
 80054b2:	2b28      	cmp	r3, #40	; 0x28
 80054b4:	d018      	beq.n	80054e8 <I2C_ITError+0x154>
 80054b6:	bd10      	pop	{r4, pc}
 80054b8:	2220      	movs	r2, #32
 80054ba:	f884 203d 	strb.w	r2, [r4, #61]	; 0x3d
 80054be:	2200      	movs	r2, #0
 80054c0:	6422      	str	r2, [r4, #64]	; 0x40
 80054c2:	695a      	ldr	r2, [r3, #20]
 80054c4:	f012 0f40 	tst.w	r2, #64	; 0x40
 80054c8:	d005      	beq.n	80054d6 <I2C_ITError+0x142>
 80054ca:	691a      	ldr	r2, [r3, #16]
 80054cc:	6a63      	ldr	r3, [r4, #36]	; 0x24
 80054ce:	701a      	strb	r2, [r3, #0]
 80054d0:	6a63      	ldr	r3, [r4, #36]	; 0x24
 80054d2:	3301      	adds	r3, #1
 80054d4:	6263      	str	r3, [r4, #36]	; 0x24
 80054d6:	6822      	ldr	r2, [r4, #0]
 80054d8:	6813      	ldr	r3, [r2, #0]
 80054da:	f023 0301 	bic.w	r3, r3, #1
 80054de:	6013      	str	r3, [r2, #0]
 80054e0:	4620      	mov	r0, r4
 80054e2:	f7ff fee3 	bl	80052ac <HAL_I2C_AbortCpltCallback>
 80054e6:	e7d4      	b.n	8005492 <I2C_ITError+0xfe>
 80054e8:	4b07      	ldr	r3, [pc, #28]	; (8005508 <I2C_ITError+0x174>)
 80054ea:	62e3      	str	r3, [r4, #44]	; 0x2c
 80054ec:	2300      	movs	r3, #0
 80054ee:	6323      	str	r3, [r4, #48]	; 0x30
 80054f0:	2220      	movs	r2, #32
 80054f2:	f884 203d 	strb.w	r2, [r4, #61]	; 0x3d
 80054f6:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 80054fa:	4620      	mov	r0, r4
 80054fc:	f7ff fc9c 	bl	8004e38 <HAL_I2C_ListenCpltCallback>
 8005500:	e7d9      	b.n	80054b6 <I2C_ITError+0x122>
 8005502:	bf00      	nop
 8005504:	080052b1 	.word	0x080052b1
 8005508:	ffff0000 	.word	0xffff0000

0800550c <I2C_Slave_STOPF>:
 800550c:	b530      	push	{r4, r5, lr}
 800550e:	b083      	sub	sp, #12
 8005510:	4604      	mov	r4, r0
 8005512:	f890 503d 	ldrb.w	r5, [r0, #61]	; 0x3d
 8005516:	b2ed      	uxtb	r5, r5
 8005518:	6802      	ldr	r2, [r0, #0]
 800551a:	6853      	ldr	r3, [r2, #4]
 800551c:	f423 63e0 	bic.w	r3, r3, #1792	; 0x700
 8005520:	6053      	str	r3, [r2, #4]
 8005522:	2300      	movs	r3, #0
 8005524:	9301      	str	r3, [sp, #4]
 8005526:	6803      	ldr	r3, [r0, #0]
 8005528:	695a      	ldr	r2, [r3, #20]
 800552a:	9201      	str	r2, [sp, #4]
 800552c:	681a      	ldr	r2, [r3, #0]
 800552e:	f042 0201 	orr.w	r2, r2, #1
 8005532:	601a      	str	r2, [r3, #0]
 8005534:	9b01      	ldr	r3, [sp, #4]
 8005536:	6802      	ldr	r2, [r0, #0]
 8005538:	6813      	ldr	r3, [r2, #0]
 800553a:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 800553e:	6013      	str	r3, [r2, #0]
 8005540:	6803      	ldr	r3, [r0, #0]
 8005542:	685a      	ldr	r2, [r3, #4]
 8005544:	f412 6f00 	tst.w	r2, #2048	; 0x800
 8005548:	d038      	beq.n	80055bc <I2C_Slave_STOPF+0xb0>
 800554a:	2d22      	cmp	r5, #34	; 0x22
 800554c:	d021      	beq.n	8005592 <I2C_Slave_STOPF+0x86>
 800554e:	2d2a      	cmp	r5, #42	; 0x2a
 8005550:	d01f      	beq.n	8005592 <I2C_Slave_STOPF+0x86>
 8005552:	6b42      	ldr	r2, [r0, #52]	; 0x34
 8005554:	6812      	ldr	r2, [r2, #0]
 8005556:	6852      	ldr	r2, [r2, #4]
 8005558:	b292      	uxth	r2, r2
 800555a:	8542      	strh	r2, [r0, #42]	; 0x2a
 800555c:	8d42      	ldrh	r2, [r0, #42]	; 0x2a
 800555e:	b292      	uxth	r2, r2
 8005560:	b11a      	cbz	r2, 800556a <I2C_Slave_STOPF+0x5e>
 8005562:	6c02      	ldr	r2, [r0, #64]	; 0x40
 8005564:	f042 0204 	orr.w	r2, r2, #4
 8005568:	6402      	str	r2, [r0, #64]	; 0x40
 800556a:	685a      	ldr	r2, [r3, #4]
 800556c:	f422 6200 	bic.w	r2, r2, #2048	; 0x800
 8005570:	605a      	str	r2, [r3, #4]
 8005572:	6b60      	ldr	r0, [r4, #52]	; 0x34
 8005574:	f000 fb7c 	bl	8005c70 <HAL_DMA_GetState>
 8005578:	2801      	cmp	r0, #1
 800557a:	d01f      	beq.n	80055bc <I2C_Slave_STOPF+0xb0>
 800557c:	6b63      	ldr	r3, [r4, #52]	; 0x34
 800557e:	4a44      	ldr	r2, [pc, #272]	; (8005690 <I2C_Slave_STOPF+0x184>)
 8005580:	651a      	str	r2, [r3, #80]	; 0x50
 8005582:	6b60      	ldr	r0, [r4, #52]	; 0x34
 8005584:	f000 fa73 	bl	8005a6e <HAL_DMA_Abort_IT>
 8005588:	b1c0      	cbz	r0, 80055bc <I2C_Slave_STOPF+0xb0>
 800558a:	6b60      	ldr	r0, [r4, #52]	; 0x34
 800558c:	6d03      	ldr	r3, [r0, #80]	; 0x50
 800558e:	4798      	blx	r3
 8005590:	e014      	b.n	80055bc <I2C_Slave_STOPF+0xb0>
 8005592:	6ba2      	ldr	r2, [r4, #56]	; 0x38
 8005594:	6812      	ldr	r2, [r2, #0]
 8005596:	6852      	ldr	r2, [r2, #4]
 8005598:	b292      	uxth	r2, r2
 800559a:	8562      	strh	r2, [r4, #42]	; 0x2a
 800559c:	8d62      	ldrh	r2, [r4, #42]	; 0x2a
 800559e:	b292      	uxth	r2, r2
 80055a0:	b11a      	cbz	r2, 80055aa <I2C_Slave_STOPF+0x9e>
 80055a2:	6c22      	ldr	r2, [r4, #64]	; 0x40
 80055a4:	f042 0204 	orr.w	r2, r2, #4
 80055a8:	6422      	str	r2, [r4, #64]	; 0x40
 80055aa:	685a      	ldr	r2, [r3, #4]
 80055ac:	f422 6200 	bic.w	r2, r2, #2048	; 0x800
 80055b0:	605a      	str	r2, [r3, #4]
 80055b2:	6ba0      	ldr	r0, [r4, #56]	; 0x38
 80055b4:	f000 fb5c 	bl	8005c70 <HAL_DMA_GetState>
 80055b8:	2801      	cmp	r0, #1
 80055ba:	d142      	bne.n	8005642 <I2C_Slave_STOPF+0x136>
 80055bc:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 80055be:	b29b      	uxth	r3, r3
 80055c0:	b333      	cbz	r3, 8005610 <I2C_Slave_STOPF+0x104>
 80055c2:	6823      	ldr	r3, [r4, #0]
 80055c4:	695a      	ldr	r2, [r3, #20]
 80055c6:	f012 0f04 	tst.w	r2, #4
 80055ca:	d00a      	beq.n	80055e2 <I2C_Slave_STOPF+0xd6>
 80055cc:	691a      	ldr	r2, [r3, #16]
 80055ce:	6a63      	ldr	r3, [r4, #36]	; 0x24
 80055d0:	701a      	strb	r2, [r3, #0]
 80055d2:	6a63      	ldr	r3, [r4, #36]	; 0x24
 80055d4:	3301      	adds	r3, #1
 80055d6:	6263      	str	r3, [r4, #36]	; 0x24
 80055d8:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 80055da:	b29b      	uxth	r3, r3
 80055dc:	3b01      	subs	r3, #1
 80055de:	b29b      	uxth	r3, r3
 80055e0:	8563      	strh	r3, [r4, #42]	; 0x2a
 80055e2:	6823      	ldr	r3, [r4, #0]
 80055e4:	695a      	ldr	r2, [r3, #20]
 80055e6:	f012 0f40 	tst.w	r2, #64	; 0x40
 80055ea:	d00a      	beq.n	8005602 <I2C_Slave_STOPF+0xf6>
 80055ec:	691a      	ldr	r2, [r3, #16]
 80055ee:	6a63      	ldr	r3, [r4, #36]	; 0x24
 80055f0:	701a      	strb	r2, [r3, #0]
 80055f2:	6a63      	ldr	r3, [r4, #36]	; 0x24
 80055f4:	3301      	adds	r3, #1
 80055f6:	6263      	str	r3, [r4, #36]	; 0x24
 80055f8:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 80055fa:	b29b      	uxth	r3, r3
 80055fc:	3b01      	subs	r3, #1
 80055fe:	b29b      	uxth	r3, r3
 8005600:	8563      	strh	r3, [r4, #42]	; 0x2a
 8005602:	8d63      	ldrh	r3, [r4, #42]	; 0x2a
 8005604:	b29b      	uxth	r3, r3
 8005606:	b11b      	cbz	r3, 8005610 <I2C_Slave_STOPF+0x104>
 8005608:	6c23      	ldr	r3, [r4, #64]	; 0x40
 800560a:	f043 0304 	orr.w	r3, r3, #4
 800560e:	6423      	str	r3, [r4, #64]	; 0x40
 8005610:	6c23      	ldr	r3, [r4, #64]	; 0x40
 8005612:	bb13      	cbnz	r3, 800565a <I2C_Slave_STOPF+0x14e>
 8005614:	2d2a      	cmp	r5, #42	; 0x2a
 8005616:	d025      	beq.n	8005664 <I2C_Slave_STOPF+0x158>
 8005618:	f894 303d 	ldrb.w	r3, [r4, #61]	; 0x3d
 800561c:	b2db      	uxtb	r3, r3
 800561e:	2b28      	cmp	r3, #40	; 0x28
 8005620:	d029      	beq.n	8005676 <I2C_Slave_STOPF+0x16a>
 8005622:	6b23      	ldr	r3, [r4, #48]	; 0x30
 8005624:	2b22      	cmp	r3, #34	; 0x22
 8005626:	d001      	beq.n	800562c <I2C_Slave_STOPF+0x120>
 8005628:	2d22      	cmp	r5, #34	; 0x22
 800562a:	d119      	bne.n	8005660 <I2C_Slave_STOPF+0x154>
 800562c:	2300      	movs	r3, #0
 800562e:	6323      	str	r3, [r4, #48]	; 0x30
 8005630:	2220      	movs	r2, #32
 8005632:	f884 203d 	strb.w	r2, [r4, #61]	; 0x3d
 8005636:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 800563a:	4620      	mov	r0, r4
 800563c:	f7ff fba7 	bl	8004d8e <HAL_I2C_SlaveRxCpltCallback>
 8005640:	e00e      	b.n	8005660 <I2C_Slave_STOPF+0x154>
 8005642:	6ba3      	ldr	r3, [r4, #56]	; 0x38
 8005644:	4a12      	ldr	r2, [pc, #72]	; (8005690 <I2C_Slave_STOPF+0x184>)
 8005646:	651a      	str	r2, [r3, #80]	; 0x50
 8005648:	6ba0      	ldr	r0, [r4, #56]	; 0x38
 800564a:	f000 fa10 	bl	8005a6e <HAL_DMA_Abort_IT>
 800564e:	2800      	cmp	r0, #0
 8005650:	d0b4      	beq.n	80055bc <I2C_Slave_STOPF+0xb0>
 8005652:	6ba0      	ldr	r0, [r4, #56]	; 0x38
 8005654:	6d03      	ldr	r3, [r0, #80]	; 0x50
 8005656:	4798      	blx	r3
 8005658:	e7b0      	b.n	80055bc <I2C_Slave_STOPF+0xb0>
 800565a:	4620      	mov	r0, r4
 800565c:	f7ff fe9a 	bl	8005394 <I2C_ITError>
 8005660:	b003      	add	sp, #12
 8005662:	bd30      	pop	{r4, r5, pc}
 8005664:	2300      	movs	r3, #0
 8005666:	6323      	str	r3, [r4, #48]	; 0x30
 8005668:	2328      	movs	r3, #40	; 0x28
 800566a:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 800566e:	4620      	mov	r0, r4
 8005670:	f7ff fb8d 	bl	8004d8e <HAL_I2C_SlaveRxCpltCallback>
 8005674:	e7d0      	b.n	8005618 <I2C_Slave_STOPF+0x10c>
 8005676:	4b07      	ldr	r3, [pc, #28]	; (8005694 <I2C_Slave_STOPF+0x188>)
 8005678:	62e3      	str	r3, [r4, #44]	; 0x2c
 800567a:	2300      	movs	r3, #0
 800567c:	6323      	str	r3, [r4, #48]	; 0x30
 800567e:	2220      	movs	r2, #32
 8005680:	f884 203d 	strb.w	r2, [r4, #61]	; 0x3d
 8005684:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 8005688:	4620      	mov	r0, r4
 800568a:	f7ff fbd5 	bl	8004e38 <HAL_I2C_ListenCpltCallback>
 800568e:	e7e7      	b.n	8005660 <I2C_Slave_STOPF+0x154>
 8005690:	080052b1 	.word	0x080052b1
 8005694:	ffff0000 	.word	0xffff0000

08005698 <HAL_I2C_EV_IRQHandler>:
 8005698:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 800569a:	4604      	mov	r4, r0
 800569c:	6802      	ldr	r2, [r0, #0]
 800569e:	6855      	ldr	r5, [r2, #4]
 80056a0:	6ac6      	ldr	r6, [r0, #44]	; 0x2c
 80056a2:	f890 303e 	ldrb.w	r3, [r0, #62]	; 0x3e
 80056a6:	b2db      	uxtb	r3, r3
 80056a8:	f890 103d 	ldrb.w	r1, [r0, #61]	; 0x3d
 80056ac:	b2c8      	uxtb	r0, r1
 80056ae:	2b10      	cmp	r3, #16
 80056b0:	d013      	beq.n	80056da <HAL_I2C_EV_IRQHandler+0x42>
 80056b2:	2b40      	cmp	r3, #64	; 0x40
 80056b4:	d011      	beq.n	80056da <HAL_I2C_EV_IRQHandler+0x42>
 80056b6:	6c23      	ldr	r3, [r4, #64]	; 0x40
 80056b8:	2b00      	cmp	r3, #0
 80056ba:	d07a      	beq.n	80057b2 <HAL_I2C_EV_IRQHandler+0x11a>
 80056bc:	6953      	ldr	r3, [r2, #20]
 80056be:	2100      	movs	r1, #0
 80056c0:	f013 0f02 	tst.w	r3, #2
 80056c4:	d078      	beq.n	80057b8 <HAL_I2C_EV_IRQHandler+0x120>
 80056c6:	f415 7f00 	tst.w	r5, #512	; 0x200
 80056ca:	d075      	beq.n	80057b8 <HAL_I2C_EV_IRQHandler+0x120>
 80056cc:	6c23      	ldr	r3, [r4, #64]	; 0x40
 80056ce:	b103      	cbz	r3, 80056d2 <HAL_I2C_EV_IRQHandler+0x3a>
 80056d0:	6991      	ldr	r1, [r2, #24]
 80056d2:	4620      	mov	r0, r4
 80056d4:	f7ff fb83 	bl	8004dde <I2C_Slave_ADDR>
 80056d8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 80056da:	f8d2 c018 	ldr.w	ip, [r2, #24]
 80056de:	6951      	ldr	r1, [r2, #20]
 80056e0:	f011 0701 	ands.w	r7, r1, #1
 80056e4:	d105      	bne.n	80056f2 <HAL_I2C_EV_IRQHandler+0x5a>
 80056e6:	f5b6 0f2a 	cmp.w	r6, #11141120	; 0xaa0000
 80056ea:	d0f5      	beq.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 80056ec:	f1b6 4f2a 	cmp.w	r6, #2852126720	; 0xaa000000
 80056f0:	d0f2      	beq.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 80056f2:	b117      	cbz	r7, 80056fa <HAL_I2C_EV_IRQHandler+0x62>
 80056f4:	f415 7f00 	tst.w	r5, #512	; 0x200
 80056f8:	d129      	bne.n	800574e <HAL_I2C_EV_IRQHandler+0xb6>
 80056fa:	f011 0f08 	tst.w	r1, #8
 80056fe:	d002      	beq.n	8005706 <HAL_I2C_EV_IRQHandler+0x6e>
 8005700:	f415 7f00 	tst.w	r5, #512	; 0x200
 8005704:	d12a      	bne.n	800575c <HAL_I2C_EV_IRQHandler+0xc4>
 8005706:	f011 0f02 	tst.w	r1, #2
 800570a:	d002      	beq.n	8005712 <HAL_I2C_EV_IRQHandler+0x7a>
 800570c:	f415 7f00 	tst.w	r5, #512	; 0x200
 8005710:	d128      	bne.n	8005764 <HAL_I2C_EV_IRQHandler+0xcc>
 8005712:	f01c 0f04 	tst.w	ip, #4
 8005716:	d031      	beq.n	800577c <HAL_I2C_EV_IRQHandler+0xe4>
 8005718:	6852      	ldr	r2, [r2, #4]
 800571a:	f412 6f00 	tst.w	r2, #2048	; 0x800
 800571e:	d1db      	bne.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 8005720:	f011 0f80 	tst.w	r1, #128	; 0x80
 8005724:	d005      	beq.n	8005732 <HAL_I2C_EV_IRQHandler+0x9a>
 8005726:	f415 6f80 	tst.w	r5, #1024	; 0x400
 800572a:	d002      	beq.n	8005732 <HAL_I2C_EV_IRQHandler+0x9a>
 800572c:	f011 0f04 	tst.w	r1, #4
 8005730:	d01c      	beq.n	800576c <HAL_I2C_EV_IRQHandler+0xd4>
 8005732:	f011 0f04 	tst.w	r1, #4
 8005736:	d0cf      	beq.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 8005738:	f415 7f00 	tst.w	r5, #512	; 0x200
 800573c:	d0cc      	beq.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 800573e:	2821      	cmp	r0, #33	; 0x21
 8005740:	d018      	beq.n	8005774 <HAL_I2C_EV_IRQHandler+0xdc>
 8005742:	2b40      	cmp	r3, #64	; 0x40
 8005744:	d1c8      	bne.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 8005746:	4620      	mov	r0, r4
 8005748:	f7ff fbc7 	bl	8004eda <I2C_MemoryTransmit_TXE_BTF>
 800574c:	e7c4      	b.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 800574e:	4620      	mov	r0, r4
 8005750:	f7fe fcd7 	bl	8004102 <I2C_ConvertOtherXferOptions>
 8005754:	4620      	mov	r0, r4
 8005756:	f7fe fb0b 	bl	8003d70 <I2C_Master_SB>
 800575a:	e7bd      	b.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 800575c:	4620      	mov	r0, r4
 800575e:	f7fe fb5b 	bl	8003e18 <I2C_Master_ADD10>
 8005762:	e7b9      	b.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 8005764:	4620      	mov	r0, r4
 8005766:	f7fe fb6c 	bl	8003e42 <I2C_Master_ADDR>
 800576a:	e7b5      	b.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 800576c:	4620      	mov	r0, r4
 800576e:	f7ff fc16 	bl	8004f9e <I2C_MasterTransmit_TXE>
 8005772:	e7b1      	b.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 8005774:	4620      	mov	r0, r4
 8005776:	f7ff fb61 	bl	8004e3c <I2C_MasterTransmit_BTF>
 800577a:	e7ad      	b.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 800577c:	6853      	ldr	r3, [r2, #4]
 800577e:	f413 6f00 	tst.w	r3, #2048	; 0x800
 8005782:	d1a9      	bne.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 8005784:	f011 0f40 	tst.w	r1, #64	; 0x40
 8005788:	d005      	beq.n	8005796 <HAL_I2C_EV_IRQHandler+0xfe>
 800578a:	f415 6f80 	tst.w	r5, #1024	; 0x400
 800578e:	d002      	beq.n	8005796 <HAL_I2C_EV_IRQHandler+0xfe>
 8005790:	f011 0f04 	tst.w	r1, #4
 8005794:	d009      	beq.n	80057aa <HAL_I2C_EV_IRQHandler+0x112>
 8005796:	f011 0f04 	tst.w	r1, #4
 800579a:	d09d      	beq.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 800579c:	f415 7f00 	tst.w	r5, #512	; 0x200
 80057a0:	d09a      	beq.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 80057a2:	4620      	mov	r0, r4
 80057a4:	f7ff fc63 	bl	800506e <I2C_MasterReceive_BTF>
 80057a8:	e796      	b.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 80057aa:	4620      	mov	r0, r4
 80057ac:	f7ff fcfb 	bl	80051a6 <I2C_MasterReceive_RXNE>
 80057b0:	e792      	b.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 80057b2:	6991      	ldr	r1, [r2, #24]
 80057b4:	6953      	ldr	r3, [r2, #20]
 80057b6:	e783      	b.n	80056c0 <HAL_I2C_EV_IRQHandler+0x28>
 80057b8:	f013 0f10 	tst.w	r3, #16
 80057bc:	d002      	beq.n	80057c4 <HAL_I2C_EV_IRQHandler+0x12c>
 80057be:	f415 7f00 	tst.w	r5, #512	; 0x200
 80057c2:	d118      	bne.n	80057f6 <HAL_I2C_EV_IRQHandler+0x15e>
 80057c4:	2821      	cmp	r0, #33	; 0x21
 80057c6:	d01a      	beq.n	80057fe <HAL_I2C_EV_IRQHandler+0x166>
 80057c8:	2829      	cmp	r0, #41	; 0x29
 80057ca:	d018      	beq.n	80057fe <HAL_I2C_EV_IRQHandler+0x166>
 80057cc:	f013 0f40 	tst.w	r3, #64	; 0x40
 80057d0:	d005      	beq.n	80057de <HAL_I2C_EV_IRQHandler+0x146>
 80057d2:	f415 6f80 	tst.w	r5, #1024	; 0x400
 80057d6:	d002      	beq.n	80057de <HAL_I2C_EV_IRQHandler+0x146>
 80057d8:	f013 0f04 	tst.w	r3, #4
 80057dc:	d028      	beq.n	8005830 <HAL_I2C_EV_IRQHandler+0x198>
 80057de:	f013 0f04 	tst.w	r3, #4
 80057e2:	f43f af79 	beq.w	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 80057e6:	f415 7f00 	tst.w	r5, #512	; 0x200
 80057ea:	f43f af75 	beq.w	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 80057ee:	4620      	mov	r0, r4
 80057f0:	f7fe fc3a 	bl	8004068 <I2C_SlaveReceive_BTF>
 80057f4:	e770      	b.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 80057f6:	4620      	mov	r0, r4
 80057f8:	f7ff fe88 	bl	800550c <I2C_Slave_STOPF>
 80057fc:	e76c      	b.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 80057fe:	f013 0f80 	tst.w	r3, #128	; 0x80
 8005802:	d005      	beq.n	8005810 <HAL_I2C_EV_IRQHandler+0x178>
 8005804:	f415 6f80 	tst.w	r5, #1024	; 0x400
 8005808:	d002      	beq.n	8005810 <HAL_I2C_EV_IRQHandler+0x178>
 800580a:	f013 0f04 	tst.w	r3, #4
 800580e:	d00b      	beq.n	8005828 <HAL_I2C_EV_IRQHandler+0x190>
 8005810:	f013 0f04 	tst.w	r3, #4
 8005814:	f43f af60 	beq.w	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 8005818:	f415 7f00 	tst.w	r5, #512	; 0x200
 800581c:	f43f af5c 	beq.w	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 8005820:	4620      	mov	r0, r4
 8005822:	f7fe fc11 	bl	8004048 <I2C_SlaveTransmit_BTF>
 8005826:	e757      	b.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 8005828:	4620      	mov	r0, r4
 800582a:	f7ff fa8a 	bl	8004d42 <I2C_SlaveTransmit_TXE>
 800582e:	e753      	b.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>
 8005830:	4620      	mov	r0, r4
 8005832:	f7ff faad 	bl	8004d90 <I2C_SlaveReceive_RXNE>
 8005836:	e74f      	b.n	80056d8 <HAL_I2C_EV_IRQHandler+0x40>

08005838 <DMA_SetConfig>:
 8005838:	b430      	push	{r4, r5}
 800583a:	6805      	ldr	r5, [r0, #0]
 800583c:	682c      	ldr	r4, [r5, #0]
 800583e:	f424 2480 	bic.w	r4, r4, #262144	; 0x40000
 8005842:	602c      	str	r4, [r5, #0]
 8005844:	6804      	ldr	r4, [r0, #0]
 8005846:	6063      	str	r3, [r4, #4]
 8005848:	6883      	ldr	r3, [r0, #8]
 800584a:	2b40      	cmp	r3, #64	; 0x40
 800584c:	d005      	beq.n	800585a <DMA_SetConfig+0x22>
 800584e:	6803      	ldr	r3, [r0, #0]
 8005850:	6099      	str	r1, [r3, #8]
 8005852:	6803      	ldr	r3, [r0, #0]
 8005854:	60da      	str	r2, [r3, #12]
 8005856:	bc30      	pop	{r4, r5}
 8005858:	4770      	bx	lr
 800585a:	6803      	ldr	r3, [r0, #0]
 800585c:	609a      	str	r2, [r3, #8]
 800585e:	6803      	ldr	r3, [r0, #0]
 8005860:	60d9      	str	r1, [r3, #12]
 8005862:	e7f8      	b.n	8005856 <DMA_SetConfig+0x1e>

08005864 <DMA_CalcBaseAndBitshift>:
 8005864:	b410      	push	{r4}
 8005866:	6803      	ldr	r3, [r0, #0]
 8005868:	b2d9      	uxtb	r1, r3
 800586a:	3910      	subs	r1, #16
 800586c:	4a0c      	ldr	r2, [pc, #48]	; (80058a0 <DMA_CalcBaseAndBitshift+0x3c>)
 800586e:	fba2 4201 	umull	r4, r2, r2, r1
 8005872:	0912      	lsrs	r2, r2, #4
 8005874:	4c0b      	ldr	r4, [pc, #44]	; (80058a4 <DMA_CalcBaseAndBitshift+0x40>)
 8005876:	5ca2      	ldrb	r2, [r4, r2]
 8005878:	65c2      	str	r2, [r0, #92]	; 0x5c
 800587a:	295f      	cmp	r1, #95	; 0x5f
 800587c:	d909      	bls.n	8005892 <DMA_CalcBaseAndBitshift+0x2e>
 800587e:	f423 737f 	bic.w	r3, r3, #1020	; 0x3fc
 8005882:	f023 0303 	bic.w	r3, r3, #3
 8005886:	3304      	adds	r3, #4
 8005888:	6583      	str	r3, [r0, #88]	; 0x58
 800588a:	6d80      	ldr	r0, [r0, #88]	; 0x58
 800588c:	f85d 4b04 	ldr.w	r4, [sp], #4
 8005890:	4770      	bx	lr
 8005892:	f423 737f 	bic.w	r3, r3, #1020	; 0x3fc
 8005896:	f023 0303 	bic.w	r3, r3, #3
 800589a:	6583      	str	r3, [r0, #88]	; 0x58
 800589c:	e7f5      	b.n	800588a <DMA_CalcBaseAndBitshift+0x26>
 800589e:	bf00      	nop
 80058a0:	aaaaaaab 	.word	0xaaaaaaab
 80058a4:	0800a988 	.word	0x0800a988

080058a8 <DMA_CheckFifoParam>:
 80058a8:	6a83      	ldr	r3, [r0, #40]	; 0x28
 80058aa:	6982      	ldr	r2, [r0, #24]
 80058ac:	b992      	cbnz	r2, 80058d4 <DMA_CheckFifoParam+0x2c>
 80058ae:	2b01      	cmp	r3, #1
 80058b0:	d00a      	beq.n	80058c8 <DMA_CheckFifoParam+0x20>
 80058b2:	2b02      	cmp	r3, #2
 80058b4:	d002      	beq.n	80058bc <DMA_CheckFifoParam+0x14>
 80058b6:	b10b      	cbz	r3, 80058bc <DMA_CheckFifoParam+0x14>
 80058b8:	2000      	movs	r0, #0
 80058ba:	4770      	bx	lr
 80058bc:	6ac3      	ldr	r3, [r0, #44]	; 0x2c
 80058be:	f013 7f80 	tst.w	r3, #16777216	; 0x1000000
 80058c2:	d128      	bne.n	8005916 <DMA_CheckFifoParam+0x6e>
 80058c4:	2000      	movs	r0, #0
 80058c6:	4770      	bx	lr
 80058c8:	6ac3      	ldr	r3, [r0, #44]	; 0x2c
 80058ca:	f1b3 7fc0 	cmp.w	r3, #25165824	; 0x1800000
 80058ce:	d024      	beq.n	800591a <DMA_CheckFifoParam+0x72>
 80058d0:	2000      	movs	r0, #0
 80058d2:	4770      	bx	lr
 80058d4:	f5b2 5f00 	cmp.w	r2, #8192	; 0x2000
 80058d8:	d009      	beq.n	80058ee <DMA_CheckFifoParam+0x46>
 80058da:	2b02      	cmp	r3, #2
 80058dc:	d925      	bls.n	800592a <DMA_CheckFifoParam+0x82>
 80058de:	2b03      	cmp	r3, #3
 80058e0:	d125      	bne.n	800592e <DMA_CheckFifoParam+0x86>
 80058e2:	6ac3      	ldr	r3, [r0, #44]	; 0x2c
 80058e4:	f013 7f80 	tst.w	r3, #16777216	; 0x1000000
 80058e8:	d123      	bne.n	8005932 <DMA_CheckFifoParam+0x8a>
 80058ea:	2000      	movs	r0, #0
 80058ec:	4770      	bx	lr
 80058ee:	2b03      	cmp	r3, #3
 80058f0:	d803      	bhi.n	80058fa <DMA_CheckFifoParam+0x52>
 80058f2:	e8df f003 	tbb	[pc, r3]
 80058f6:	0414      	.short	0x0414
 80058f8:	0a14      	.short	0x0a14
 80058fa:	2000      	movs	r0, #0
 80058fc:	4770      	bx	lr
 80058fe:	6ac3      	ldr	r3, [r0, #44]	; 0x2c
 8005900:	f013 7f80 	tst.w	r3, #16777216	; 0x1000000
 8005904:	d10d      	bne.n	8005922 <DMA_CheckFifoParam+0x7a>
 8005906:	2000      	movs	r0, #0
 8005908:	4770      	bx	lr
 800590a:	6ac3      	ldr	r3, [r0, #44]	; 0x2c
 800590c:	f1b3 7fc0 	cmp.w	r3, #25165824	; 0x1800000
 8005910:	d009      	beq.n	8005926 <DMA_CheckFifoParam+0x7e>
 8005912:	2000      	movs	r0, #0
 8005914:	4770      	bx	lr
 8005916:	2001      	movs	r0, #1
 8005918:	4770      	bx	lr
 800591a:	2001      	movs	r0, #1
 800591c:	4770      	bx	lr
 800591e:	2001      	movs	r0, #1
 8005920:	4770      	bx	lr
 8005922:	2001      	movs	r0, #1
 8005924:	4770      	bx	lr
 8005926:	2001      	movs	r0, #1
 8005928:	4770      	bx	lr
 800592a:	2001      	movs	r0, #1
 800592c:	4770      	bx	lr
 800592e:	2000      	movs	r0, #0
 8005930:	4770      	bx	lr
 8005932:	2001      	movs	r0, #1
 8005934:	4770      	bx	lr
	...

08005938 <HAL_DMA_Init>:
 8005938:	b570      	push	{r4, r5, r6, lr}
 800593a:	4604      	mov	r4, r0
 800593c:	f001 fa42 	bl	8006dc4 <HAL_GetTick>
 8005940:	2c00      	cmp	r4, #0
 8005942:	d05b      	beq.n	80059fc <HAL_DMA_Init+0xc4>
 8005944:	4605      	mov	r5, r0
 8005946:	2302      	movs	r3, #2
 8005948:	f884 3035 	strb.w	r3, [r4, #53]	; 0x35
 800594c:	2300      	movs	r3, #0
 800594e:	f884 3034 	strb.w	r3, [r4, #52]	; 0x34
 8005952:	6822      	ldr	r2, [r4, #0]
 8005954:	6813      	ldr	r3, [r2, #0]
 8005956:	f023 0301 	bic.w	r3, r3, #1
 800595a:	6013      	str	r3, [r2, #0]
 800595c:	6823      	ldr	r3, [r4, #0]
 800595e:	681a      	ldr	r2, [r3, #0]
 8005960:	f012 0f01 	tst.w	r2, #1
 8005964:	d00a      	beq.n	800597c <HAL_DMA_Init+0x44>
 8005966:	f001 fa2d 	bl	8006dc4 <HAL_GetTick>
 800596a:	1b43      	subs	r3, r0, r5
 800596c:	2b05      	cmp	r3, #5
 800596e:	d9f5      	bls.n	800595c <HAL_DMA_Init+0x24>
 8005970:	2320      	movs	r3, #32
 8005972:	6563      	str	r3, [r4, #84]	; 0x54
 8005974:	2003      	movs	r0, #3
 8005976:	f884 0035 	strb.w	r0, [r4, #53]	; 0x35
 800597a:	bd70      	pop	{r4, r5, r6, pc}
 800597c:	681a      	ldr	r2, [r3, #0]
 800597e:	4820      	ldr	r0, [pc, #128]	; (8005a00 <HAL_DMA_Init+0xc8>)
 8005980:	4010      	ands	r0, r2
 8005982:	6861      	ldr	r1, [r4, #4]
 8005984:	68a2      	ldr	r2, [r4, #8]
 8005986:	430a      	orrs	r2, r1
 8005988:	68e1      	ldr	r1, [r4, #12]
 800598a:	430a      	orrs	r2, r1
 800598c:	6921      	ldr	r1, [r4, #16]
 800598e:	430a      	orrs	r2, r1
 8005990:	6961      	ldr	r1, [r4, #20]
 8005992:	430a      	orrs	r2, r1
 8005994:	69a1      	ldr	r1, [r4, #24]
 8005996:	430a      	orrs	r2, r1
 8005998:	69e1      	ldr	r1, [r4, #28]
 800599a:	430a      	orrs	r2, r1
 800599c:	6a21      	ldr	r1, [r4, #32]
 800599e:	430a      	orrs	r2, r1
 80059a0:	4302      	orrs	r2, r0
 80059a2:	6a61      	ldr	r1, [r4, #36]	; 0x24
 80059a4:	2904      	cmp	r1, #4
 80059a6:	d01e      	beq.n	80059e6 <HAL_DMA_Init+0xae>
 80059a8:	601a      	str	r2, [r3, #0]
 80059aa:	6826      	ldr	r6, [r4, #0]
 80059ac:	6975      	ldr	r5, [r6, #20]
 80059ae:	f025 0507 	bic.w	r5, r5, #7
 80059b2:	6a63      	ldr	r3, [r4, #36]	; 0x24
 80059b4:	431d      	orrs	r5, r3
 80059b6:	2b04      	cmp	r3, #4
 80059b8:	d107      	bne.n	80059ca <HAL_DMA_Init+0x92>
 80059ba:	6aa3      	ldr	r3, [r4, #40]	; 0x28
 80059bc:	431d      	orrs	r5, r3
 80059be:	6ae3      	ldr	r3, [r4, #44]	; 0x2c
 80059c0:	b11b      	cbz	r3, 80059ca <HAL_DMA_Init+0x92>
 80059c2:	4620      	mov	r0, r4
 80059c4:	f7ff ff70 	bl	80058a8 <DMA_CheckFifoParam>
 80059c8:	b990      	cbnz	r0, 80059f0 <HAL_DMA_Init+0xb8>
 80059ca:	6175      	str	r5, [r6, #20]
 80059cc:	4620      	mov	r0, r4
 80059ce:	f7ff ff49 	bl	8005864 <DMA_CalcBaseAndBitshift>
 80059d2:	6de2      	ldr	r2, [r4, #92]	; 0x5c
 80059d4:	233f      	movs	r3, #63	; 0x3f
 80059d6:	4093      	lsls	r3, r2
 80059d8:	6083      	str	r3, [r0, #8]
 80059da:	2000      	movs	r0, #0
 80059dc:	6560      	str	r0, [r4, #84]	; 0x54
 80059de:	2301      	movs	r3, #1
 80059e0:	f884 3035 	strb.w	r3, [r4, #53]	; 0x35
 80059e4:	e7c9      	b.n	800597a <HAL_DMA_Init+0x42>
 80059e6:	6ae1      	ldr	r1, [r4, #44]	; 0x2c
 80059e8:	6b20      	ldr	r0, [r4, #48]	; 0x30
 80059ea:	4301      	orrs	r1, r0
 80059ec:	430a      	orrs	r2, r1
 80059ee:	e7db      	b.n	80059a8 <HAL_DMA_Init+0x70>
 80059f0:	2340      	movs	r3, #64	; 0x40
 80059f2:	6563      	str	r3, [r4, #84]	; 0x54
 80059f4:	2001      	movs	r0, #1
 80059f6:	f884 0035 	strb.w	r0, [r4, #53]	; 0x35
 80059fa:	e7be      	b.n	800597a <HAL_DMA_Init+0x42>
 80059fc:	2001      	movs	r0, #1
 80059fe:	e7bc      	b.n	800597a <HAL_DMA_Init+0x42>
 8005a00:	f010803f 	.word	0xf010803f

08005a04 <HAL_DMA_Start_IT>:
 8005a04:	b538      	push	{r3, r4, r5, lr}
 8005a06:	4604      	mov	r4, r0
 8005a08:	6d85      	ldr	r5, [r0, #88]	; 0x58
 8005a0a:	f890 0034 	ldrb.w	r0, [r0, #52]	; 0x34
 8005a0e:	2801      	cmp	r0, #1
 8005a10:	d02b      	beq.n	8005a6a <HAL_DMA_Start_IT+0x66>
 8005a12:	2001      	movs	r0, #1
 8005a14:	f884 0034 	strb.w	r0, [r4, #52]	; 0x34
 8005a18:	f894 0035 	ldrb.w	r0, [r4, #53]	; 0x35
 8005a1c:	b2c0      	uxtb	r0, r0
 8005a1e:	2801      	cmp	r0, #1
 8005a20:	d004      	beq.n	8005a2c <HAL_DMA_Start_IT+0x28>
 8005a22:	2300      	movs	r3, #0
 8005a24:	f884 3034 	strb.w	r3, [r4, #52]	; 0x34
 8005a28:	2002      	movs	r0, #2
 8005a2a:	bd38      	pop	{r3, r4, r5, pc}
 8005a2c:	2002      	movs	r0, #2
 8005a2e:	f884 0035 	strb.w	r0, [r4, #53]	; 0x35
 8005a32:	2000      	movs	r0, #0
 8005a34:	6560      	str	r0, [r4, #84]	; 0x54
 8005a36:	4620      	mov	r0, r4
 8005a38:	f7ff fefe 	bl	8005838 <DMA_SetConfig>
 8005a3c:	6de2      	ldr	r2, [r4, #92]	; 0x5c
 8005a3e:	233f      	movs	r3, #63	; 0x3f
 8005a40:	4093      	lsls	r3, r2
 8005a42:	60ab      	str	r3, [r5, #8]
 8005a44:	6822      	ldr	r2, [r4, #0]
 8005a46:	6813      	ldr	r3, [r2, #0]
 8005a48:	f043 0316 	orr.w	r3, r3, #22
 8005a4c:	6013      	str	r3, [r2, #0]
 8005a4e:	6c23      	ldr	r3, [r4, #64]	; 0x40
 8005a50:	b123      	cbz	r3, 8005a5c <HAL_DMA_Start_IT+0x58>
 8005a52:	6822      	ldr	r2, [r4, #0]
 8005a54:	6813      	ldr	r3, [r2, #0]
 8005a56:	f043 0308 	orr.w	r3, r3, #8
 8005a5a:	6013      	str	r3, [r2, #0]
 8005a5c:	6822      	ldr	r2, [r4, #0]
 8005a5e:	6813      	ldr	r3, [r2, #0]
 8005a60:	f043 0301 	orr.w	r3, r3, #1
 8005a64:	6013      	str	r3, [r2, #0]
 8005a66:	2000      	movs	r0, #0
 8005a68:	e7df      	b.n	8005a2a <HAL_DMA_Start_IT+0x26>
 8005a6a:	2002      	movs	r0, #2
 8005a6c:	e7dd      	b.n	8005a2a <HAL_DMA_Start_IT+0x26>

08005a6e <HAL_DMA_Abort_IT>:
 8005a6e:	f890 3035 	ldrb.w	r3, [r0, #53]	; 0x35
 8005a72:	b2db      	uxtb	r3, r3
 8005a74:	2b02      	cmp	r3, #2
 8005a76:	d003      	beq.n	8005a80 <HAL_DMA_Abort_IT+0x12>
 8005a78:	2380      	movs	r3, #128	; 0x80
 8005a7a:	6543      	str	r3, [r0, #84]	; 0x54
 8005a7c:	2001      	movs	r0, #1
 8005a7e:	4770      	bx	lr
 8005a80:	2305      	movs	r3, #5
 8005a82:	f880 3035 	strb.w	r3, [r0, #53]	; 0x35
 8005a86:	6802      	ldr	r2, [r0, #0]
 8005a88:	6813      	ldr	r3, [r2, #0]
 8005a8a:	f023 0301 	bic.w	r3, r3, #1
 8005a8e:	6013      	str	r3, [r2, #0]
 8005a90:	2000      	movs	r0, #0
 8005a92:	4770      	bx	lr

08005a94 <HAL_DMA_IRQHandler>:
 8005a94:	b5f0      	push	{r4, r5, r6, r7, lr}
 8005a96:	b083      	sub	sp, #12
 8005a98:	4604      	mov	r4, r0
 8005a9a:	2300      	movs	r3, #0
 8005a9c:	9301      	str	r3, [sp, #4]
 8005a9e:	4b72      	ldr	r3, [pc, #456]	; (8005c68 <HAL_DMA_IRQHandler+0x1d4>)
 8005aa0:	681d      	ldr	r5, [r3, #0]
 8005aa2:	4b72      	ldr	r3, [pc, #456]	; (8005c6c <HAL_DMA_IRQHandler+0x1d8>)
 8005aa4:	fba3 3505 	umull	r3, r5, r3, r5
 8005aa8:	0aad      	lsrs	r5, r5, #10
 8005aaa:	6d87      	ldr	r7, [r0, #88]	; 0x58
 8005aac:	683e      	ldr	r6, [r7, #0]
 8005aae:	6dc2      	ldr	r2, [r0, #92]	; 0x5c
 8005ab0:	2308      	movs	r3, #8
 8005ab2:	4093      	lsls	r3, r2
 8005ab4:	4233      	tst	r3, r6
 8005ab6:	d010      	beq.n	8005ada <HAL_DMA_IRQHandler+0x46>
 8005ab8:	6803      	ldr	r3, [r0, #0]
 8005aba:	681a      	ldr	r2, [r3, #0]
 8005abc:	f012 0f04 	tst.w	r2, #4
 8005ac0:	d00b      	beq.n	8005ada <HAL_DMA_IRQHandler+0x46>
 8005ac2:	681a      	ldr	r2, [r3, #0]
 8005ac4:	f022 0204 	bic.w	r2, r2, #4
 8005ac8:	601a      	str	r2, [r3, #0]
 8005aca:	6dc2      	ldr	r2, [r0, #92]	; 0x5c
 8005acc:	2308      	movs	r3, #8
 8005ace:	4093      	lsls	r3, r2
 8005ad0:	60bb      	str	r3, [r7, #8]
 8005ad2:	6d43      	ldr	r3, [r0, #84]	; 0x54
 8005ad4:	f043 0301 	orr.w	r3, r3, #1
 8005ad8:	6543      	str	r3, [r0, #84]	; 0x54
 8005ada:	6de2      	ldr	r2, [r4, #92]	; 0x5c
 8005adc:	2301      	movs	r3, #1
 8005ade:	4093      	lsls	r3, r2
 8005ae0:	4233      	tst	r3, r6
 8005ae2:	d009      	beq.n	8005af8 <HAL_DMA_IRQHandler+0x64>
 8005ae4:	6822      	ldr	r2, [r4, #0]
 8005ae6:	6952      	ldr	r2, [r2, #20]
 8005ae8:	f012 0f80 	tst.w	r2, #128	; 0x80
 8005aec:	d004      	beq.n	8005af8 <HAL_DMA_IRQHandler+0x64>
 8005aee:	60bb      	str	r3, [r7, #8]
 8005af0:	6d63      	ldr	r3, [r4, #84]	; 0x54
 8005af2:	f043 0302 	orr.w	r3, r3, #2
 8005af6:	6563      	str	r3, [r4, #84]	; 0x54
 8005af8:	6de2      	ldr	r2, [r4, #92]	; 0x5c
 8005afa:	2304      	movs	r3, #4
 8005afc:	4093      	lsls	r3, r2
 8005afe:	4233      	tst	r3, r6
 8005b00:	d009      	beq.n	8005b16 <HAL_DMA_IRQHandler+0x82>
 8005b02:	6822      	ldr	r2, [r4, #0]
 8005b04:	6812      	ldr	r2, [r2, #0]
 8005b06:	f012 0f02 	tst.w	r2, #2
 8005b0a:	d004      	beq.n	8005b16 <HAL_DMA_IRQHandler+0x82>
 8005b0c:	60bb      	str	r3, [r7, #8]
 8005b0e:	6d63      	ldr	r3, [r4, #84]	; 0x54
 8005b10:	f043 0304 	orr.w	r3, r3, #4
 8005b14:	6563      	str	r3, [r4, #84]	; 0x54
 8005b16:	6de2      	ldr	r2, [r4, #92]	; 0x5c
 8005b18:	2310      	movs	r3, #16
 8005b1a:	4093      	lsls	r3, r2
 8005b1c:	4233      	tst	r3, r6
 8005b1e:	d024      	beq.n	8005b6a <HAL_DMA_IRQHandler+0xd6>
 8005b20:	6822      	ldr	r2, [r4, #0]
 8005b22:	6812      	ldr	r2, [r2, #0]
 8005b24:	f012 0f08 	tst.w	r2, #8
 8005b28:	d01f      	beq.n	8005b6a <HAL_DMA_IRQHandler+0xd6>
 8005b2a:	60bb      	str	r3, [r7, #8]
 8005b2c:	6823      	ldr	r3, [r4, #0]
 8005b2e:	681a      	ldr	r2, [r3, #0]
 8005b30:	f412 2f80 	tst.w	r2, #262144	; 0x40000
 8005b34:	d00d      	beq.n	8005b52 <HAL_DMA_IRQHandler+0xbe>
 8005b36:	681b      	ldr	r3, [r3, #0]
 8005b38:	f413 2f00 	tst.w	r3, #524288	; 0x80000
 8005b3c:	d104      	bne.n	8005b48 <HAL_DMA_IRQHandler+0xb4>
 8005b3e:	6c23      	ldr	r3, [r4, #64]	; 0x40
 8005b40:	b19b      	cbz	r3, 8005b6a <HAL_DMA_IRQHandler+0xd6>
 8005b42:	4620      	mov	r0, r4
 8005b44:	4798      	blx	r3
 8005b46:	e010      	b.n	8005b6a <HAL_DMA_IRQHandler+0xd6>
 8005b48:	6ca3      	ldr	r3, [r4, #72]	; 0x48
 8005b4a:	b173      	cbz	r3, 8005b6a <HAL_DMA_IRQHandler+0xd6>
 8005b4c:	4620      	mov	r0, r4
 8005b4e:	4798      	blx	r3
 8005b50:	e00b      	b.n	8005b6a <HAL_DMA_IRQHandler+0xd6>
 8005b52:	681a      	ldr	r2, [r3, #0]
 8005b54:	f412 7f80 	tst.w	r2, #256	; 0x100
 8005b58:	d103      	bne.n	8005b62 <HAL_DMA_IRQHandler+0xce>
 8005b5a:	681a      	ldr	r2, [r3, #0]
 8005b5c:	f022 0208 	bic.w	r2, r2, #8
 8005b60:	601a      	str	r2, [r3, #0]
 8005b62:	6c23      	ldr	r3, [r4, #64]	; 0x40
 8005b64:	b10b      	cbz	r3, 8005b6a <HAL_DMA_IRQHandler+0xd6>
 8005b66:	4620      	mov	r0, r4
 8005b68:	4798      	blx	r3
 8005b6a:	6de2      	ldr	r2, [r4, #92]	; 0x5c
 8005b6c:	2320      	movs	r3, #32
 8005b6e:	4093      	lsls	r3, r2
 8005b70:	4233      	tst	r3, r6
 8005b72:	d055      	beq.n	8005c20 <HAL_DMA_IRQHandler+0x18c>
 8005b74:	6822      	ldr	r2, [r4, #0]
 8005b76:	6812      	ldr	r2, [r2, #0]
 8005b78:	f012 0f10 	tst.w	r2, #16
 8005b7c:	d050      	beq.n	8005c20 <HAL_DMA_IRQHandler+0x18c>
 8005b7e:	60bb      	str	r3, [r7, #8]
 8005b80:	f894 3035 	ldrb.w	r3, [r4, #53]	; 0x35
 8005b84:	b2db      	uxtb	r3, r3
 8005b86:	2b05      	cmp	r3, #5
 8005b88:	d00e      	beq.n	8005ba8 <HAL_DMA_IRQHandler+0x114>
 8005b8a:	6823      	ldr	r3, [r4, #0]
 8005b8c:	681a      	ldr	r2, [r3, #0]
 8005b8e:	f412 2f80 	tst.w	r2, #262144	; 0x40000
 8005b92:	d033      	beq.n	8005bfc <HAL_DMA_IRQHandler+0x168>
 8005b94:	681b      	ldr	r3, [r3, #0]
 8005b96:	f413 2f00 	tst.w	r3, #524288	; 0x80000
 8005b9a:	d12a      	bne.n	8005bf2 <HAL_DMA_IRQHandler+0x15e>
 8005b9c:	6c63      	ldr	r3, [r4, #68]	; 0x44
 8005b9e:	2b00      	cmp	r3, #0
 8005ba0:	d03e      	beq.n	8005c20 <HAL_DMA_IRQHandler+0x18c>
 8005ba2:	4620      	mov	r0, r4
 8005ba4:	4798      	blx	r3
 8005ba6:	e03b      	b.n	8005c20 <HAL_DMA_IRQHandler+0x18c>
 8005ba8:	6822      	ldr	r2, [r4, #0]
 8005baa:	6813      	ldr	r3, [r2, #0]
 8005bac:	f023 0316 	bic.w	r3, r3, #22
 8005bb0:	6013      	str	r3, [r2, #0]
 8005bb2:	6822      	ldr	r2, [r4, #0]
 8005bb4:	6953      	ldr	r3, [r2, #20]
 8005bb6:	f023 0380 	bic.w	r3, r3, #128	; 0x80
 8005bba:	6153      	str	r3, [r2, #20]
 8005bbc:	6c23      	ldr	r3, [r4, #64]	; 0x40
 8005bbe:	b1a3      	cbz	r3, 8005bea <HAL_DMA_IRQHandler+0x156>
 8005bc0:	6822      	ldr	r2, [r4, #0]
 8005bc2:	6813      	ldr	r3, [r2, #0]
 8005bc4:	f023 0308 	bic.w	r3, r3, #8
 8005bc8:	6013      	str	r3, [r2, #0]
 8005bca:	6de2      	ldr	r2, [r4, #92]	; 0x5c
 8005bcc:	233f      	movs	r3, #63	; 0x3f
 8005bce:	4093      	lsls	r3, r2
 8005bd0:	60bb      	str	r3, [r7, #8]
 8005bd2:	2301      	movs	r3, #1
 8005bd4:	f884 3035 	strb.w	r3, [r4, #53]	; 0x35
 8005bd8:	2300      	movs	r3, #0
 8005bda:	f884 3034 	strb.w	r3, [r4, #52]	; 0x34
 8005bde:	6d23      	ldr	r3, [r4, #80]	; 0x50
 8005be0:	2b00      	cmp	r3, #0
 8005be2:	d03f      	beq.n	8005c64 <HAL_DMA_IRQHandler+0x1d0>
 8005be4:	4620      	mov	r0, r4
 8005be6:	4798      	blx	r3
 8005be8:	e03c      	b.n	8005c64 <HAL_DMA_IRQHandler+0x1d0>
 8005bea:	6ca3      	ldr	r3, [r4, #72]	; 0x48
 8005bec:	2b00      	cmp	r3, #0
 8005bee:	d1e7      	bne.n	8005bc0 <HAL_DMA_IRQHandler+0x12c>
 8005bf0:	e7eb      	b.n	8005bca <HAL_DMA_IRQHandler+0x136>
 8005bf2:	6be3      	ldr	r3, [r4, #60]	; 0x3c
 8005bf4:	b1a3      	cbz	r3, 8005c20 <HAL_DMA_IRQHandler+0x18c>
 8005bf6:	4620      	mov	r0, r4
 8005bf8:	4798      	blx	r3
 8005bfa:	e011      	b.n	8005c20 <HAL_DMA_IRQHandler+0x18c>
 8005bfc:	681a      	ldr	r2, [r3, #0]
 8005bfe:	f412 7f80 	tst.w	r2, #256	; 0x100
 8005c02:	d109      	bne.n	8005c18 <HAL_DMA_IRQHandler+0x184>
 8005c04:	681a      	ldr	r2, [r3, #0]
 8005c06:	f022 0210 	bic.w	r2, r2, #16
 8005c0a:	601a      	str	r2, [r3, #0]
 8005c0c:	2301      	movs	r3, #1
 8005c0e:	f884 3035 	strb.w	r3, [r4, #53]	; 0x35
 8005c12:	2300      	movs	r3, #0
 8005c14:	f884 3034 	strb.w	r3, [r4, #52]	; 0x34
 8005c18:	6be3      	ldr	r3, [r4, #60]	; 0x3c
 8005c1a:	b10b      	cbz	r3, 8005c20 <HAL_DMA_IRQHandler+0x18c>
 8005c1c:	4620      	mov	r0, r4
 8005c1e:	4798      	blx	r3
 8005c20:	6d63      	ldr	r3, [r4, #84]	; 0x54
 8005c22:	b1fb      	cbz	r3, 8005c64 <HAL_DMA_IRQHandler+0x1d0>
 8005c24:	6d63      	ldr	r3, [r4, #84]	; 0x54
 8005c26:	f013 0f01 	tst.w	r3, #1
 8005c2a:	d017      	beq.n	8005c5c <HAL_DMA_IRQHandler+0x1c8>
 8005c2c:	2305      	movs	r3, #5
 8005c2e:	f884 3035 	strb.w	r3, [r4, #53]	; 0x35
 8005c32:	6822      	ldr	r2, [r4, #0]
 8005c34:	6813      	ldr	r3, [r2, #0]
 8005c36:	f023 0301 	bic.w	r3, r3, #1
 8005c3a:	6013      	str	r3, [r2, #0]
 8005c3c:	9b01      	ldr	r3, [sp, #4]
 8005c3e:	3301      	adds	r3, #1
 8005c40:	9301      	str	r3, [sp, #4]
 8005c42:	42ab      	cmp	r3, r5
 8005c44:	d804      	bhi.n	8005c50 <HAL_DMA_IRQHandler+0x1bc>
 8005c46:	6823      	ldr	r3, [r4, #0]
 8005c48:	681b      	ldr	r3, [r3, #0]
 8005c4a:	f013 0f01 	tst.w	r3, #1
 8005c4e:	d1f5      	bne.n	8005c3c <HAL_DMA_IRQHandler+0x1a8>
 8005c50:	2301      	movs	r3, #1
 8005c52:	f884 3035 	strb.w	r3, [r4, #53]	; 0x35
 8005c56:	2300      	movs	r3, #0
 8005c58:	f884 3034 	strb.w	r3, [r4, #52]	; 0x34
 8005c5c:	6ce3      	ldr	r3, [r4, #76]	; 0x4c
 8005c5e:	b10b      	cbz	r3, 8005c64 <HAL_DMA_IRQHandler+0x1d0>
 8005c60:	4620      	mov	r0, r4
 8005c62:	4798      	blx	r3
 8005c64:	b003      	add	sp, #12
 8005c66:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8005c68:	2000004c 	.word	0x2000004c
 8005c6c:	1b4e81b5 	.word	0x1b4e81b5

08005c70 <HAL_DMA_GetState>:
 8005c70:	f890 0035 	ldrb.w	r0, [r0, #53]	; 0x35
 8005c74:	4770      	bx	lr

08005c76 <UART_EndRxTransfer>:
 8005c76:	6802      	ldr	r2, [r0, #0]
 8005c78:	f102 030c 	add.w	r3, r2, #12
 8005c7c:	e853 3f00 	ldrex	r3, [r3]
 8005c80:	f423 7390 	bic.w	r3, r3, #288	; 0x120
 8005c84:	320c      	adds	r2, #12
 8005c86:	e842 3100 	strex	r1, r3, [r2]
 8005c8a:	2900      	cmp	r1, #0
 8005c8c:	d1f3      	bne.n	8005c76 <UART_EndRxTransfer>
 8005c8e:	6802      	ldr	r2, [r0, #0]
 8005c90:	f102 0314 	add.w	r3, r2, #20
 8005c94:	e853 3f00 	ldrex	r3, [r3]
 8005c98:	f023 0301 	bic.w	r3, r3, #1
 8005c9c:	3214      	adds	r2, #20
 8005c9e:	e842 3100 	strex	r1, r3, [r2]
 8005ca2:	2900      	cmp	r1, #0
 8005ca4:	d1f3      	bne.n	8005c8e <UART_EndRxTransfer+0x18>
 8005ca6:	6b03      	ldr	r3, [r0, #48]	; 0x30
 8005ca8:	2b01      	cmp	r3, #1
 8005caa:	d005      	beq.n	8005cb8 <UART_EndRxTransfer+0x42>
 8005cac:	2320      	movs	r3, #32
 8005cae:	f880 3042 	strb.w	r3, [r0, #66]	; 0x42
 8005cb2:	2300      	movs	r3, #0
 8005cb4:	6303      	str	r3, [r0, #48]	; 0x30
 8005cb6:	4770      	bx	lr
 8005cb8:	6802      	ldr	r2, [r0, #0]
 8005cba:	f102 030c 	add.w	r3, r2, #12
 8005cbe:	e853 3f00 	ldrex	r3, [r3]
 8005cc2:	f023 0310 	bic.w	r3, r3, #16
 8005cc6:	320c      	adds	r2, #12
 8005cc8:	e842 3100 	strex	r1, r3, [r2]
 8005ccc:	2900      	cmp	r1, #0
 8005cce:	d1f3      	bne.n	8005cb8 <UART_EndRxTransfer+0x42>
 8005cd0:	e7ec      	b.n	8005cac <UART_EndRxTransfer+0x36>
	...

08005cd4 <UART_SetConfig>:
 8005cd4:	b538      	push	{r3, r4, r5, lr}
 8005cd6:	4604      	mov	r4, r0
 8005cd8:	6802      	ldr	r2, [r0, #0]
 8005cda:	6913      	ldr	r3, [r2, #16]
 8005cdc:	f423 5340 	bic.w	r3, r3, #12288	; 0x3000
 8005ce0:	68c1      	ldr	r1, [r0, #12]
 8005ce2:	430b      	orrs	r3, r1
 8005ce4:	6113      	str	r3, [r2, #16]
 8005ce6:	6883      	ldr	r3, [r0, #8]
 8005ce8:	6902      	ldr	r2, [r0, #16]
 8005cea:	4313      	orrs	r3, r2
 8005cec:	6942      	ldr	r2, [r0, #20]
 8005cee:	4313      	orrs	r3, r2
 8005cf0:	69c2      	ldr	r2, [r0, #28]
 8005cf2:	431a      	orrs	r2, r3
 8005cf4:	6801      	ldr	r1, [r0, #0]
 8005cf6:	68cb      	ldr	r3, [r1, #12]
 8005cf8:	f423 4316 	bic.w	r3, r3, #38400	; 0x9600
 8005cfc:	f023 030c 	bic.w	r3, r3, #12
 8005d00:	4313      	orrs	r3, r2
 8005d02:	60cb      	str	r3, [r1, #12]
 8005d04:	6802      	ldr	r2, [r0, #0]
 8005d06:	6953      	ldr	r3, [r2, #20]
 8005d08:	f423 7340 	bic.w	r3, r3, #768	; 0x300
 8005d0c:	6981      	ldr	r1, [r0, #24]
 8005d0e:	430b      	orrs	r3, r1
 8005d10:	6153      	str	r3, [r2, #20]
 8005d12:	6803      	ldr	r3, [r0, #0]
 8005d14:	4a31      	ldr	r2, [pc, #196]	; (8005ddc <UART_SetConfig+0x108>)
 8005d16:	4293      	cmp	r3, r2
 8005d18:	d006      	beq.n	8005d28 <UART_SetConfig+0x54>
 8005d1a:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 8005d1e:	4293      	cmp	r3, r2
 8005d20:	d002      	beq.n	8005d28 <UART_SetConfig+0x54>
 8005d22:	f7fd fe8f 	bl	8003a44 <HAL_RCC_GetPCLK1Freq>
 8005d26:	e001      	b.n	8005d2c <UART_SetConfig+0x58>
 8005d28:	f7fd fe9c 	bl	8003a64 <HAL_RCC_GetPCLK2Freq>
 8005d2c:	69e3      	ldr	r3, [r4, #28]
 8005d2e:	f5b3 4f00 	cmp.w	r3, #32768	; 0x8000
 8005d32:	d029      	beq.n	8005d88 <UART_SetConfig+0xb4>
 8005d34:	2100      	movs	r1, #0
 8005d36:	1803      	adds	r3, r0, r0
 8005d38:	4149      	adcs	r1, r1
 8005d3a:	181b      	adds	r3, r3, r0
 8005d3c:	f141 0100 	adc.w	r1, r1, #0
 8005d40:	00c9      	lsls	r1, r1, #3
 8005d42:	ea41 7153 	orr.w	r1, r1, r3, lsr #29
 8005d46:	00db      	lsls	r3, r3, #3
 8005d48:	1818      	adds	r0, r3, r0
 8005d4a:	6863      	ldr	r3, [r4, #4]
 8005d4c:	ea4f 0283 	mov.w	r2, r3, lsl #2
 8005d50:	ea4f 7393 	mov.w	r3, r3, lsr #30
 8005d54:	f141 0100 	adc.w	r1, r1, #0
 8005d58:	f7fa ff7e 	bl	8000c58 <__aeabi_uldivmod>
 8005d5c:	4d20      	ldr	r5, [pc, #128]	; (8005de0 <UART_SetConfig+0x10c>)
 8005d5e:	fba5 3200 	umull	r3, r2, r5, r0
 8005d62:	0951      	lsrs	r1, r2, #5
 8005d64:	2364      	movs	r3, #100	; 0x64
 8005d66:	fb03 0311 	mls	r3, r3, r1, r0
 8005d6a:	011b      	lsls	r3, r3, #4
 8005d6c:	3332      	adds	r3, #50	; 0x32
 8005d6e:	fba5 2303 	umull	r2, r3, r5, r3
 8005d72:	095b      	lsrs	r3, r3, #5
 8005d74:	f003 02f0 	and.w	r2, r3, #240	; 0xf0
 8005d78:	eb02 1201 	add.w	r2, r2, r1, lsl #4
 8005d7c:	f003 030f 	and.w	r3, r3, #15
 8005d80:	6821      	ldr	r1, [r4, #0]
 8005d82:	4413      	add	r3, r2
 8005d84:	608b      	str	r3, [r1, #8]
 8005d86:	bd38      	pop	{r3, r4, r5, pc}
 8005d88:	2300      	movs	r3, #0
 8005d8a:	1802      	adds	r2, r0, r0
 8005d8c:	eb43 0103 	adc.w	r1, r3, r3
 8005d90:	1812      	adds	r2, r2, r0
 8005d92:	f141 0100 	adc.w	r1, r1, #0
 8005d96:	00c9      	lsls	r1, r1, #3
 8005d98:	ea41 7152 	orr.w	r1, r1, r2, lsr #29
 8005d9c:	00d2      	lsls	r2, r2, #3
 8005d9e:	1810      	adds	r0, r2, r0
 8005da0:	f141 0100 	adc.w	r1, r1, #0
 8005da4:	6862      	ldr	r2, [r4, #4]
 8005da6:	1892      	adds	r2, r2, r2
 8005da8:	415b      	adcs	r3, r3
 8005daa:	f7fa ff55 	bl	8000c58 <__aeabi_uldivmod>
 8005dae:	4d0c      	ldr	r5, [pc, #48]	; (8005de0 <UART_SetConfig+0x10c>)
 8005db0:	fba5 3200 	umull	r3, r2, r5, r0
 8005db4:	0951      	lsrs	r1, r2, #5
 8005db6:	2364      	movs	r3, #100	; 0x64
 8005db8:	fb03 0311 	mls	r3, r3, r1, r0
 8005dbc:	00db      	lsls	r3, r3, #3
 8005dbe:	3332      	adds	r3, #50	; 0x32
 8005dc0:	fba5 2303 	umull	r2, r3, r5, r3
 8005dc4:	095b      	lsrs	r3, r3, #5
 8005dc6:	005a      	lsls	r2, r3, #1
 8005dc8:	f402 72f8 	and.w	r2, r2, #496	; 0x1f0
 8005dcc:	eb02 1201 	add.w	r2, r2, r1, lsl #4
 8005dd0:	f003 0307 	and.w	r3, r3, #7
 8005dd4:	6821      	ldr	r1, [r4, #0]
 8005dd6:	4413      	add	r3, r2
 8005dd8:	608b      	str	r3, [r1, #8]
 8005dda:	e7d4      	b.n	8005d86 <UART_SetConfig+0xb2>
 8005ddc:	40011000 	.word	0x40011000
 8005de0:	51eb851f 	.word	0x51eb851f

08005de4 <UART_WaitOnFlagUntilTimeout>:
 8005de4:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
 8005de8:	b083      	sub	sp, #12
 8005dea:	4605      	mov	r5, r0
 8005dec:	460e      	mov	r6, r1
 8005dee:	4617      	mov	r7, r2
 8005df0:	4699      	mov	r9, r3
 8005df2:	f8dd 8028 	ldr.w	r8, [sp, #40]	; 0x28
 8005df6:	682c      	ldr	r4, [r5, #0]
 8005df8:	6824      	ldr	r4, [r4, #0]
 8005dfa:	ea36 0304 	bics.w	r3, r6, r4
 8005dfe:	bf0c      	ite	eq
 8005e00:	f04f 0c01 	moveq.w	ip, #1
 8005e04:	f04f 0c00 	movne.w	ip, #0
 8005e08:	45bc      	cmp	ip, r7
 8005e0a:	d128      	bne.n	8005e5e <UART_WaitOnFlagUntilTimeout+0x7a>
 8005e0c:	f1b8 3fff 	cmp.w	r8, #4294967295
 8005e10:	d0f1      	beq.n	8005df6 <UART_WaitOnFlagUntilTimeout+0x12>
 8005e12:	f000 ffd7 	bl	8006dc4 <HAL_GetTick>
 8005e16:	eba0 0009 	sub.w	r0, r0, r9
 8005e1a:	4540      	cmp	r0, r8
 8005e1c:	d823      	bhi.n	8005e66 <UART_WaitOnFlagUntilTimeout+0x82>
 8005e1e:	f1b8 0f00 	cmp.w	r8, #0
 8005e22:	d022      	beq.n	8005e6a <UART_WaitOnFlagUntilTimeout+0x86>
 8005e24:	682b      	ldr	r3, [r5, #0]
 8005e26:	68da      	ldr	r2, [r3, #12]
 8005e28:	f012 0f04 	tst.w	r2, #4
 8005e2c:	d0e3      	beq.n	8005df6 <UART_WaitOnFlagUntilTimeout+0x12>
 8005e2e:	2e80      	cmp	r6, #128	; 0x80
 8005e30:	d0e1      	beq.n	8005df6 <UART_WaitOnFlagUntilTimeout+0x12>
 8005e32:	2e40      	cmp	r6, #64	; 0x40
 8005e34:	d0df      	beq.n	8005df6 <UART_WaitOnFlagUntilTimeout+0x12>
 8005e36:	681a      	ldr	r2, [r3, #0]
 8005e38:	f012 0f08 	tst.w	r2, #8
 8005e3c:	d0db      	beq.n	8005df6 <UART_WaitOnFlagUntilTimeout+0x12>
 8005e3e:	2400      	movs	r4, #0
 8005e40:	9401      	str	r4, [sp, #4]
 8005e42:	681a      	ldr	r2, [r3, #0]
 8005e44:	9201      	str	r2, [sp, #4]
 8005e46:	685b      	ldr	r3, [r3, #4]
 8005e48:	9301      	str	r3, [sp, #4]
 8005e4a:	9b01      	ldr	r3, [sp, #4]
 8005e4c:	4628      	mov	r0, r5
 8005e4e:	f7ff ff12 	bl	8005c76 <UART_EndRxTransfer>
 8005e52:	2308      	movs	r3, #8
 8005e54:	646b      	str	r3, [r5, #68]	; 0x44
 8005e56:	f885 4040 	strb.w	r4, [r5, #64]	; 0x40
 8005e5a:	2001      	movs	r0, #1
 8005e5c:	e000      	b.n	8005e60 <UART_WaitOnFlagUntilTimeout+0x7c>
 8005e5e:	2000      	movs	r0, #0
 8005e60:	b003      	add	sp, #12
 8005e62:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
 8005e66:	2003      	movs	r0, #3
 8005e68:	e7fa      	b.n	8005e60 <UART_WaitOnFlagUntilTimeout+0x7c>
 8005e6a:	2003      	movs	r0, #3
 8005e6c:	e7f8      	b.n	8005e60 <UART_WaitOnFlagUntilTimeout+0x7c>

08005e6e <HAL_UART_Init>:
 8005e6e:	b360      	cbz	r0, 8005eca <HAL_UART_Init+0x5c>
 8005e70:	b510      	push	{r4, lr}
 8005e72:	4604      	mov	r4, r0
 8005e74:	f890 3041 	ldrb.w	r3, [r0, #65]	; 0x41
 8005e78:	b313      	cbz	r3, 8005ec0 <HAL_UART_Init+0x52>
 8005e7a:	2324      	movs	r3, #36	; 0x24
 8005e7c:	f884 3041 	strb.w	r3, [r4, #65]	; 0x41
 8005e80:	6822      	ldr	r2, [r4, #0]
 8005e82:	68d3      	ldr	r3, [r2, #12]
 8005e84:	f423 5300 	bic.w	r3, r3, #8192	; 0x2000
 8005e88:	60d3      	str	r3, [r2, #12]
 8005e8a:	4620      	mov	r0, r4
 8005e8c:	f7ff ff22 	bl	8005cd4 <UART_SetConfig>
 8005e90:	6822      	ldr	r2, [r4, #0]
 8005e92:	6913      	ldr	r3, [r2, #16]
 8005e94:	f423 4390 	bic.w	r3, r3, #18432	; 0x4800
 8005e98:	6113      	str	r3, [r2, #16]
 8005e9a:	6822      	ldr	r2, [r4, #0]
 8005e9c:	6953      	ldr	r3, [r2, #20]
 8005e9e:	f023 032a 	bic.w	r3, r3, #42	; 0x2a
 8005ea2:	6153      	str	r3, [r2, #20]
 8005ea4:	6822      	ldr	r2, [r4, #0]
 8005ea6:	68d3      	ldr	r3, [r2, #12]
 8005ea8:	f443 5300 	orr.w	r3, r3, #8192	; 0x2000
 8005eac:	60d3      	str	r3, [r2, #12]
 8005eae:	2000      	movs	r0, #0
 8005eb0:	6460      	str	r0, [r4, #68]	; 0x44
 8005eb2:	2320      	movs	r3, #32
 8005eb4:	f884 3041 	strb.w	r3, [r4, #65]	; 0x41
 8005eb8:	f884 3042 	strb.w	r3, [r4, #66]	; 0x42
 8005ebc:	6360      	str	r0, [r4, #52]	; 0x34
 8005ebe:	bd10      	pop	{r4, pc}
 8005ec0:	f880 3040 	strb.w	r3, [r0, #64]	; 0x40
 8005ec4:	f7fd fa96 	bl	80033f4 <HAL_UART_MspInit>
 8005ec8:	e7d7      	b.n	8005e7a <HAL_UART_Init+0xc>
 8005eca:	2001      	movs	r0, #1
 8005ecc:	4770      	bx	lr

08005ece <HAL_UART_Transmit>:
 8005ece:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 8005ed2:	b082      	sub	sp, #8
 8005ed4:	461e      	mov	r6, r3
 8005ed6:	f890 3041 	ldrb.w	r3, [r0, #65]	; 0x41
 8005eda:	b2db      	uxtb	r3, r3
 8005edc:	2b20      	cmp	r3, #32
 8005ede:	d156      	bne.n	8005f8e <HAL_UART_Transmit+0xc0>
 8005ee0:	4604      	mov	r4, r0
 8005ee2:	460d      	mov	r5, r1
 8005ee4:	4690      	mov	r8, r2
 8005ee6:	2900      	cmp	r1, #0
 8005ee8:	d055      	beq.n	8005f96 <HAL_UART_Transmit+0xc8>
 8005eea:	b90a      	cbnz	r2, 8005ef0 <HAL_UART_Transmit+0x22>
 8005eec:	2001      	movs	r0, #1
 8005eee:	e04f      	b.n	8005f90 <HAL_UART_Transmit+0xc2>
 8005ef0:	2300      	movs	r3, #0
 8005ef2:	6443      	str	r3, [r0, #68]	; 0x44
 8005ef4:	2321      	movs	r3, #33	; 0x21
 8005ef6:	f880 3041 	strb.w	r3, [r0, #65]	; 0x41
 8005efa:	f000 ff63 	bl	8006dc4 <HAL_GetTick>
 8005efe:	4607      	mov	r7, r0
 8005f00:	f8a4 8024 	strh.w	r8, [r4, #36]	; 0x24
 8005f04:	f8a4 8026 	strh.w	r8, [r4, #38]	; 0x26
 8005f08:	68a3      	ldr	r3, [r4, #8]
 8005f0a:	f5b3 5f80 	cmp.w	r3, #4096	; 0x1000
 8005f0e:	d002      	beq.n	8005f16 <HAL_UART_Transmit+0x48>
 8005f10:	f04f 0800 	mov.w	r8, #0
 8005f14:	e014      	b.n	8005f40 <HAL_UART_Transmit+0x72>
 8005f16:	6923      	ldr	r3, [r4, #16]
 8005f18:	b32b      	cbz	r3, 8005f66 <HAL_UART_Transmit+0x98>
 8005f1a:	f04f 0800 	mov.w	r8, #0
 8005f1e:	e00f      	b.n	8005f40 <HAL_UART_Transmit+0x72>
 8005f20:	2320      	movs	r3, #32
 8005f22:	f884 3041 	strb.w	r3, [r4, #65]	; 0x41
 8005f26:	2003      	movs	r0, #3
 8005f28:	e032      	b.n	8005f90 <HAL_UART_Transmit+0xc2>
 8005f2a:	f838 3b02 	ldrh.w	r3, [r8], #2
 8005f2e:	6822      	ldr	r2, [r4, #0]
 8005f30:	f3c3 0308 	ubfx	r3, r3, #0, #9
 8005f34:	6053      	str	r3, [r2, #4]
 8005f36:	8ce2      	ldrh	r2, [r4, #38]	; 0x26
 8005f38:	b292      	uxth	r2, r2
 8005f3a:	3a01      	subs	r2, #1
 8005f3c:	b292      	uxth	r2, r2
 8005f3e:	84e2      	strh	r2, [r4, #38]	; 0x26
 8005f40:	8ce3      	ldrh	r3, [r4, #38]	; 0x26
 8005f42:	b29b      	uxth	r3, r3
 8005f44:	b193      	cbz	r3, 8005f6c <HAL_UART_Transmit+0x9e>
 8005f46:	9600      	str	r6, [sp, #0]
 8005f48:	463b      	mov	r3, r7
 8005f4a:	2200      	movs	r2, #0
 8005f4c:	2180      	movs	r1, #128	; 0x80
 8005f4e:	4620      	mov	r0, r4
 8005f50:	f7ff ff48 	bl	8005de4 <UART_WaitOnFlagUntilTimeout>
 8005f54:	2800      	cmp	r0, #0
 8005f56:	d1e3      	bne.n	8005f20 <HAL_UART_Transmit+0x52>
 8005f58:	2d00      	cmp	r5, #0
 8005f5a:	d0e6      	beq.n	8005f2a <HAL_UART_Transmit+0x5c>
 8005f5c:	f815 2b01 	ldrb.w	r2, [r5], #1
 8005f60:	6823      	ldr	r3, [r4, #0]
 8005f62:	605a      	str	r2, [r3, #4]
 8005f64:	e7e7      	b.n	8005f36 <HAL_UART_Transmit+0x68>
 8005f66:	46a8      	mov	r8, r5
 8005f68:	2500      	movs	r5, #0
 8005f6a:	e7e9      	b.n	8005f40 <HAL_UART_Transmit+0x72>
 8005f6c:	9600      	str	r6, [sp, #0]
 8005f6e:	463b      	mov	r3, r7
 8005f70:	2200      	movs	r2, #0
 8005f72:	2140      	movs	r1, #64	; 0x40
 8005f74:	4620      	mov	r0, r4
 8005f76:	f7ff ff35 	bl	8005de4 <UART_WaitOnFlagUntilTimeout>
 8005f7a:	b918      	cbnz	r0, 8005f84 <HAL_UART_Transmit+0xb6>
 8005f7c:	2320      	movs	r3, #32
 8005f7e:	f884 3041 	strb.w	r3, [r4, #65]	; 0x41
 8005f82:	e005      	b.n	8005f90 <HAL_UART_Transmit+0xc2>
 8005f84:	2320      	movs	r3, #32
 8005f86:	f884 3041 	strb.w	r3, [r4, #65]	; 0x41
 8005f8a:	2003      	movs	r0, #3
 8005f8c:	e000      	b.n	8005f90 <HAL_UART_Transmit+0xc2>
 8005f8e:	2002      	movs	r0, #2
 8005f90:	b002      	add	sp, #8
 8005f92:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
 8005f96:	2001      	movs	r0, #1
 8005f98:	e7fa      	b.n	8005f90 <HAL_UART_Transmit+0xc2>
	...

08005f9c <TIM_OC1_SetConfig>:
 8005f9c:	b470      	push	{r4, r5, r6}
 8005f9e:	6a03      	ldr	r3, [r0, #32]
 8005fa0:	6a02      	ldr	r2, [r0, #32]
 8005fa2:	f022 0201 	bic.w	r2, r2, #1
 8005fa6:	6202      	str	r2, [r0, #32]
 8005fa8:	6846      	ldr	r6, [r0, #4]
 8005faa:	6982      	ldr	r2, [r0, #24]
 8005fac:	f022 0273 	bic.w	r2, r2, #115	; 0x73
 8005fb0:	680c      	ldr	r4, [r1, #0]
 8005fb2:	ea44 0502 	orr.w	r5, r4, r2
 8005fb6:	f023 0202 	bic.w	r2, r3, #2
 8005fba:	688b      	ldr	r3, [r1, #8]
 8005fbc:	4313      	orrs	r3, r2
 8005fbe:	4c0d      	ldr	r4, [pc, #52]	; (8005ff4 <TIM_OC1_SetConfig+0x58>)
 8005fc0:	42a0      	cmp	r0, r4
 8005fc2:	d009      	beq.n	8005fd8 <TIM_OC1_SetConfig+0x3c>
 8005fc4:	4c0b      	ldr	r4, [pc, #44]	; (8005ff4 <TIM_OC1_SetConfig+0x58>)
 8005fc6:	42a0      	cmp	r0, r4
 8005fc8:	d00d      	beq.n	8005fe6 <TIM_OC1_SetConfig+0x4a>
 8005fca:	6046      	str	r6, [r0, #4]
 8005fcc:	6185      	str	r5, [r0, #24]
 8005fce:	684a      	ldr	r2, [r1, #4]
 8005fd0:	6342      	str	r2, [r0, #52]	; 0x34
 8005fd2:	6203      	str	r3, [r0, #32]
 8005fd4:	bc70      	pop	{r4, r5, r6}
 8005fd6:	4770      	bx	lr
 8005fd8:	f023 0308 	bic.w	r3, r3, #8
 8005fdc:	68ca      	ldr	r2, [r1, #12]
 8005fde:	4313      	orrs	r3, r2
 8005fe0:	f023 0304 	bic.w	r3, r3, #4
 8005fe4:	e7ee      	b.n	8005fc4 <TIM_OC1_SetConfig+0x28>
 8005fe6:	f426 7640 	bic.w	r6, r6, #768	; 0x300
 8005fea:	694a      	ldr	r2, [r1, #20]
 8005fec:	4332      	orrs	r2, r6
 8005fee:	698e      	ldr	r6, [r1, #24]
 8005ff0:	4316      	orrs	r6, r2
 8005ff2:	e7ea      	b.n	8005fca <TIM_OC1_SetConfig+0x2e>
 8005ff4:	40010000 	.word	0x40010000

08005ff8 <TIM_OC3_SetConfig>:
 8005ff8:	b430      	push	{r4, r5}
 8005ffa:	6a03      	ldr	r3, [r0, #32]
 8005ffc:	6a02      	ldr	r2, [r0, #32]
 8005ffe:	f422 7280 	bic.w	r2, r2, #256	; 0x100
 8006002:	6202      	str	r2, [r0, #32]
 8006004:	6845      	ldr	r5, [r0, #4]
 8006006:	69c2      	ldr	r2, [r0, #28]
 8006008:	f022 0273 	bic.w	r2, r2, #115	; 0x73
 800600c:	680c      	ldr	r4, [r1, #0]
 800600e:	4322      	orrs	r2, r4
 8006010:	f423 7300 	bic.w	r3, r3, #512	; 0x200
 8006014:	688c      	ldr	r4, [r1, #8]
 8006016:	ea43 2304 	orr.w	r3, r3, r4, lsl #8
 800601a:	4c0f      	ldr	r4, [pc, #60]	; (8006058 <TIM_OC3_SetConfig+0x60>)
 800601c:	42a0      	cmp	r0, r4
 800601e:	d009      	beq.n	8006034 <TIM_OC3_SetConfig+0x3c>
 8006020:	4c0d      	ldr	r4, [pc, #52]	; (8006058 <TIM_OC3_SetConfig+0x60>)
 8006022:	42a0      	cmp	r0, r4
 8006024:	d00e      	beq.n	8006044 <TIM_OC3_SetConfig+0x4c>
 8006026:	6045      	str	r5, [r0, #4]
 8006028:	61c2      	str	r2, [r0, #28]
 800602a:	684a      	ldr	r2, [r1, #4]
 800602c:	63c2      	str	r2, [r0, #60]	; 0x3c
 800602e:	6203      	str	r3, [r0, #32]
 8006030:	bc30      	pop	{r4, r5}
 8006032:	4770      	bx	lr
 8006034:	f423 6300 	bic.w	r3, r3, #2048	; 0x800
 8006038:	68cc      	ldr	r4, [r1, #12]
 800603a:	ea43 2304 	orr.w	r3, r3, r4, lsl #8
 800603e:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8006042:	e7ed      	b.n	8006020 <TIM_OC3_SetConfig+0x28>
 8006044:	f425 5540 	bic.w	r5, r5, #12288	; 0x3000
 8006048:	694c      	ldr	r4, [r1, #20]
 800604a:	ea45 1504 	orr.w	r5, r5, r4, lsl #4
 800604e:	698c      	ldr	r4, [r1, #24]
 8006050:	ea45 1504 	orr.w	r5, r5, r4, lsl #4
 8006054:	e7e7      	b.n	8006026 <TIM_OC3_SetConfig+0x2e>
 8006056:	bf00      	nop
 8006058:	40010000 	.word	0x40010000

0800605c <TIM_OC4_SetConfig>:
 800605c:	b430      	push	{r4, r5}
 800605e:	6a03      	ldr	r3, [r0, #32]
 8006060:	6a02      	ldr	r2, [r0, #32]
 8006062:	f422 5280 	bic.w	r2, r2, #4096	; 0x1000
 8006066:	6202      	str	r2, [r0, #32]
 8006068:	6844      	ldr	r4, [r0, #4]
 800606a:	69c2      	ldr	r2, [r0, #28]
 800606c:	f422 42e6 	bic.w	r2, r2, #29440	; 0x7300
 8006070:	680d      	ldr	r5, [r1, #0]
 8006072:	ea42 2205 	orr.w	r2, r2, r5, lsl #8
 8006076:	f423 5300 	bic.w	r3, r3, #8192	; 0x2000
 800607a:	688d      	ldr	r5, [r1, #8]
 800607c:	ea43 3305 	orr.w	r3, r3, r5, lsl #12
 8006080:	4d07      	ldr	r5, [pc, #28]	; (80060a0 <TIM_OC4_SetConfig+0x44>)
 8006082:	42a8      	cmp	r0, r5
 8006084:	d006      	beq.n	8006094 <TIM_OC4_SetConfig+0x38>
 8006086:	6044      	str	r4, [r0, #4]
 8006088:	61c2      	str	r2, [r0, #28]
 800608a:	684a      	ldr	r2, [r1, #4]
 800608c:	6402      	str	r2, [r0, #64]	; 0x40
 800608e:	6203      	str	r3, [r0, #32]
 8006090:	bc30      	pop	{r4, r5}
 8006092:	4770      	bx	lr
 8006094:	f424 4480 	bic.w	r4, r4, #16384	; 0x4000
 8006098:	694d      	ldr	r5, [r1, #20]
 800609a:	ea44 1485 	orr.w	r4, r4, r5, lsl #6
 800609e:	e7f2      	b.n	8006086 <TIM_OC4_SetConfig+0x2a>
 80060a0:	40010000 	.word	0x40010000

080060a4 <TIM_TI2_SetConfig>:
 80060a4:	b430      	push	{r4, r5}
 80060a6:	6a05      	ldr	r5, [r0, #32]
 80060a8:	6a04      	ldr	r4, [r0, #32]
 80060aa:	f024 0410 	bic.w	r4, r4, #16
 80060ae:	6204      	str	r4, [r0, #32]
 80060b0:	6984      	ldr	r4, [r0, #24]
 80060b2:	f424 7c40 	bic.w	ip, r4, #768	; 0x300
 80060b6:	ea4c 2c02 	orr.w	ip, ip, r2, lsl #8
 80060ba:	f42c 4c70 	bic.w	ip, ip, #61440	; 0xf000
 80060be:	031b      	lsls	r3, r3, #12
 80060c0:	b29b      	uxth	r3, r3
 80060c2:	ea43 030c 	orr.w	r3, r3, ip
 80060c6:	f025 05a0 	bic.w	r5, r5, #160	; 0xa0
 80060ca:	0109      	lsls	r1, r1, #4
 80060cc:	f001 01a0 	and.w	r1, r1, #160	; 0xa0
 80060d0:	4329      	orrs	r1, r5
 80060d2:	6183      	str	r3, [r0, #24]
 80060d4:	6201      	str	r1, [r0, #32]
 80060d6:	bc30      	pop	{r4, r5}
 80060d8:	4770      	bx	lr

080060da <TIM_TI3_SetConfig>:
 80060da:	b430      	push	{r4, r5}
 80060dc:	6a05      	ldr	r5, [r0, #32]
 80060de:	6a04      	ldr	r4, [r0, #32]
 80060e0:	f424 7480 	bic.w	r4, r4, #256	; 0x100
 80060e4:	6204      	str	r4, [r0, #32]
 80060e6:	69c4      	ldr	r4, [r0, #28]
 80060e8:	f024 0c03 	bic.w	ip, r4, #3
 80060ec:	ea4c 0c02 	orr.w	ip, ip, r2
 80060f0:	f02c 0cf0 	bic.w	ip, ip, #240	; 0xf0
 80060f4:	011b      	lsls	r3, r3, #4
 80060f6:	b2db      	uxtb	r3, r3
 80060f8:	ea43 030c 	orr.w	r3, r3, ip
 80060fc:	f425 6520 	bic.w	r5, r5, #2560	; 0xa00
 8006100:	0209      	lsls	r1, r1, #8
 8006102:	f401 6120 	and.w	r1, r1, #2560	; 0xa00
 8006106:	4329      	orrs	r1, r5
 8006108:	61c3      	str	r3, [r0, #28]
 800610a:	6201      	str	r1, [r0, #32]
 800610c:	bc30      	pop	{r4, r5}
 800610e:	4770      	bx	lr

08006110 <TIM_TI4_SetConfig>:
 8006110:	b430      	push	{r4, r5}
 8006112:	6a05      	ldr	r5, [r0, #32]
 8006114:	6a04      	ldr	r4, [r0, #32]
 8006116:	f424 5480 	bic.w	r4, r4, #4096	; 0x1000
 800611a:	6204      	str	r4, [r0, #32]
 800611c:	69c4      	ldr	r4, [r0, #28]
 800611e:	f424 7c40 	bic.w	ip, r4, #768	; 0x300
 8006122:	ea4c 2c02 	orr.w	ip, ip, r2, lsl #8
 8006126:	f42c 4c70 	bic.w	ip, ip, #61440	; 0xf000
 800612a:	031b      	lsls	r3, r3, #12
 800612c:	b29b      	uxth	r3, r3
 800612e:	ea43 030c 	orr.w	r3, r3, ip
 8006132:	f425 4520 	bic.w	r5, r5, #40960	; 0xa000
 8006136:	0309      	lsls	r1, r1, #12
 8006138:	f401 4120 	and.w	r1, r1, #40960	; 0xa000
 800613c:	4329      	orrs	r1, r5
 800613e:	61c3      	str	r3, [r0, #28]
 8006140:	6201      	str	r1, [r0, #32]
 8006142:	bc30      	pop	{r4, r5}
 8006144:	4770      	bx	lr
	...

08006148 <HAL_TIM_Base_Start_IT>:
 8006148:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 800614c:	b2db      	uxtb	r3, r3
 800614e:	2b01      	cmp	r3, #1
 8006150:	d12f      	bne.n	80061b2 <HAL_TIM_Base_Start_IT+0x6a>
 8006152:	2302      	movs	r3, #2
 8006154:	f880 303d 	strb.w	r3, [r0, #61]	; 0x3d
 8006158:	6802      	ldr	r2, [r0, #0]
 800615a:	68d3      	ldr	r3, [r2, #12]
 800615c:	f043 0301 	orr.w	r3, r3, #1
 8006160:	60d3      	str	r3, [r2, #12]
 8006162:	6803      	ldr	r3, [r0, #0]
 8006164:	4a15      	ldr	r2, [pc, #84]	; (80061bc <HAL_TIM_Base_Start_IT+0x74>)
 8006166:	4293      	cmp	r3, r2
 8006168:	d018      	beq.n	800619c <HAL_TIM_Base_Start_IT+0x54>
 800616a:	f1b3 4f80 	cmp.w	r3, #1073741824	; 0x40000000
 800616e:	d015      	beq.n	800619c <HAL_TIM_Base_Start_IT+0x54>
 8006170:	f5a2 427c 	sub.w	r2, r2, #64512	; 0xfc00
 8006174:	4293      	cmp	r3, r2
 8006176:	d011      	beq.n	800619c <HAL_TIM_Base_Start_IT+0x54>
 8006178:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 800617c:	4293      	cmp	r3, r2
 800617e:	d00d      	beq.n	800619c <HAL_TIM_Base_Start_IT+0x54>
 8006180:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 8006184:	4293      	cmp	r3, r2
 8006186:	d009      	beq.n	800619c <HAL_TIM_Base_Start_IT+0x54>
 8006188:	f502 329a 	add.w	r2, r2, #78848	; 0x13400
 800618c:	4293      	cmp	r3, r2
 800618e:	d005      	beq.n	800619c <HAL_TIM_Base_Start_IT+0x54>
 8006190:	681a      	ldr	r2, [r3, #0]
 8006192:	f042 0201 	orr.w	r2, r2, #1
 8006196:	601a      	str	r2, [r3, #0]
 8006198:	2000      	movs	r0, #0
 800619a:	4770      	bx	lr
 800619c:	689a      	ldr	r2, [r3, #8]
 800619e:	f002 0207 	and.w	r2, r2, #7
 80061a2:	2a06      	cmp	r2, #6
 80061a4:	d007      	beq.n	80061b6 <HAL_TIM_Base_Start_IT+0x6e>
 80061a6:	681a      	ldr	r2, [r3, #0]
 80061a8:	f042 0201 	orr.w	r2, r2, #1
 80061ac:	601a      	str	r2, [r3, #0]
 80061ae:	2000      	movs	r0, #0
 80061b0:	4770      	bx	lr
 80061b2:	2001      	movs	r0, #1
 80061b4:	4770      	bx	lr
 80061b6:	2000      	movs	r0, #0
 80061b8:	4770      	bx	lr
 80061ba:	bf00      	nop
 80061bc:	40010000 	.word	0x40010000

080061c0 <HAL_TIM_OC_DelayElapsedCallback>:
 80061c0:	4770      	bx	lr

080061c2 <HAL_TIM_PWM_PulseFinishedCallback>:
 80061c2:	4770      	bx	lr

080061c4 <TIM_DMADelayPulseCplt>:
 80061c4:	b510      	push	{r4, lr}
 80061c6:	6b84      	ldr	r4, [r0, #56]	; 0x38
 80061c8:	6a63      	ldr	r3, [r4, #36]	; 0x24
 80061ca:	4283      	cmp	r3, r0
 80061cc:	d00e      	beq.n	80061ec <TIM_DMADelayPulseCplt+0x28>
 80061ce:	6aa3      	ldr	r3, [r4, #40]	; 0x28
 80061d0:	4283      	cmp	r3, r0
 80061d2:	d014      	beq.n	80061fe <TIM_DMADelayPulseCplt+0x3a>
 80061d4:	6ae3      	ldr	r3, [r4, #44]	; 0x2c
 80061d6:	4283      	cmp	r3, r0
 80061d8:	d01a      	beq.n	8006210 <TIM_DMADelayPulseCplt+0x4c>
 80061da:	6b23      	ldr	r3, [r4, #48]	; 0x30
 80061dc:	4283      	cmp	r3, r0
 80061de:	d020      	beq.n	8006222 <TIM_DMADelayPulseCplt+0x5e>
 80061e0:	4620      	mov	r0, r4
 80061e2:	f7ff ffee 	bl	80061c2 <HAL_TIM_PWM_PulseFinishedCallback>
 80061e6:	2300      	movs	r3, #0
 80061e8:	7723      	strb	r3, [r4, #28]
 80061ea:	bd10      	pop	{r4, pc}
 80061ec:	2301      	movs	r3, #1
 80061ee:	7723      	strb	r3, [r4, #28]
 80061f0:	69c3      	ldr	r3, [r0, #28]
 80061f2:	2b00      	cmp	r3, #0
 80061f4:	d1f4      	bne.n	80061e0 <TIM_DMADelayPulseCplt+0x1c>
 80061f6:	2301      	movs	r3, #1
 80061f8:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 80061fc:	e7f0      	b.n	80061e0 <TIM_DMADelayPulseCplt+0x1c>
 80061fe:	2302      	movs	r3, #2
 8006200:	7723      	strb	r3, [r4, #28]
 8006202:	69c3      	ldr	r3, [r0, #28]
 8006204:	2b00      	cmp	r3, #0
 8006206:	d1eb      	bne.n	80061e0 <TIM_DMADelayPulseCplt+0x1c>
 8006208:	2301      	movs	r3, #1
 800620a:	f884 303f 	strb.w	r3, [r4, #63]	; 0x3f
 800620e:	e7e7      	b.n	80061e0 <TIM_DMADelayPulseCplt+0x1c>
 8006210:	2304      	movs	r3, #4
 8006212:	7723      	strb	r3, [r4, #28]
 8006214:	69c3      	ldr	r3, [r0, #28]
 8006216:	2b00      	cmp	r3, #0
 8006218:	d1e2      	bne.n	80061e0 <TIM_DMADelayPulseCplt+0x1c>
 800621a:	2301      	movs	r3, #1
 800621c:	f884 3040 	strb.w	r3, [r4, #64]	; 0x40
 8006220:	e7de      	b.n	80061e0 <TIM_DMADelayPulseCplt+0x1c>
 8006222:	2308      	movs	r3, #8
 8006224:	7723      	strb	r3, [r4, #28]
 8006226:	69c3      	ldr	r3, [r0, #28]
 8006228:	2b00      	cmp	r3, #0
 800622a:	d1d9      	bne.n	80061e0 <TIM_DMADelayPulseCplt+0x1c>
 800622c:	2301      	movs	r3, #1
 800622e:	f884 3041 	strb.w	r3, [r4, #65]	; 0x41
 8006232:	e7d5      	b.n	80061e0 <TIM_DMADelayPulseCplt+0x1c>

08006234 <HAL_TIM_PWM_PulseFinishedHalfCpltCallback>:
 8006234:	4770      	bx	lr

08006236 <TIM_DMADelayPulseHalfCplt>:
 8006236:	b510      	push	{r4, lr}
 8006238:	6b84      	ldr	r4, [r0, #56]	; 0x38
 800623a:	6a63      	ldr	r3, [r4, #36]	; 0x24
 800623c:	4283      	cmp	r3, r0
 800623e:	d00b      	beq.n	8006258 <TIM_DMADelayPulseHalfCplt+0x22>
 8006240:	6aa3      	ldr	r3, [r4, #40]	; 0x28
 8006242:	4283      	cmp	r3, r0
 8006244:	d010      	beq.n	8006268 <TIM_DMADelayPulseHalfCplt+0x32>
 8006246:	6ae3      	ldr	r3, [r4, #44]	; 0x2c
 8006248:	4283      	cmp	r3, r0
 800624a:	d010      	beq.n	800626e <TIM_DMADelayPulseHalfCplt+0x38>
 800624c:	6b23      	ldr	r3, [r4, #48]	; 0x30
 800624e:	4283      	cmp	r3, r0
 8006250:	d104      	bne.n	800625c <TIM_DMADelayPulseHalfCplt+0x26>
 8006252:	2308      	movs	r3, #8
 8006254:	7723      	strb	r3, [r4, #28]
 8006256:	e001      	b.n	800625c <TIM_DMADelayPulseHalfCplt+0x26>
 8006258:	2301      	movs	r3, #1
 800625a:	7723      	strb	r3, [r4, #28]
 800625c:	4620      	mov	r0, r4
 800625e:	f7ff ffe9 	bl	8006234 <HAL_TIM_PWM_PulseFinishedHalfCpltCallback>
 8006262:	2300      	movs	r3, #0
 8006264:	7723      	strb	r3, [r4, #28]
 8006266:	bd10      	pop	{r4, pc}
 8006268:	2302      	movs	r3, #2
 800626a:	7723      	strb	r3, [r4, #28]
 800626c:	e7f6      	b.n	800625c <TIM_DMADelayPulseHalfCplt+0x26>
 800626e:	2304      	movs	r3, #4
 8006270:	7723      	strb	r3, [r4, #28]
 8006272:	e7f3      	b.n	800625c <TIM_DMADelayPulseHalfCplt+0x26>

08006274 <HAL_TIM_TriggerCallback>:
 8006274:	4770      	bx	lr

08006276 <HAL_TIM_IRQHandler>:
 8006276:	b570      	push	{r4, r5, r6, lr}
 8006278:	4604      	mov	r4, r0
 800627a:	6803      	ldr	r3, [r0, #0]
 800627c:	68de      	ldr	r6, [r3, #12]
 800627e:	691d      	ldr	r5, [r3, #16]
 8006280:	f015 0f02 	tst.w	r5, #2
 8006284:	d010      	beq.n	80062a8 <HAL_TIM_IRQHandler+0x32>
 8006286:	f016 0f02 	tst.w	r6, #2
 800628a:	d00d      	beq.n	80062a8 <HAL_TIM_IRQHandler+0x32>
 800628c:	f06f 0202 	mvn.w	r2, #2
 8006290:	611a      	str	r2, [r3, #16]
 8006292:	2301      	movs	r3, #1
 8006294:	7703      	strb	r3, [r0, #28]
 8006296:	6803      	ldr	r3, [r0, #0]
 8006298:	699b      	ldr	r3, [r3, #24]
 800629a:	f013 0f03 	tst.w	r3, #3
 800629e:	d05e      	beq.n	800635e <HAL_TIM_IRQHandler+0xe8>
 80062a0:	f7fb fb52 	bl	8001948 <HAL_TIM_IC_CaptureCallback>
 80062a4:	2300      	movs	r3, #0
 80062a6:	7723      	strb	r3, [r4, #28]
 80062a8:	f015 0f04 	tst.w	r5, #4
 80062ac:	d012      	beq.n	80062d4 <HAL_TIM_IRQHandler+0x5e>
 80062ae:	f016 0f04 	tst.w	r6, #4
 80062b2:	d00f      	beq.n	80062d4 <HAL_TIM_IRQHandler+0x5e>
 80062b4:	6823      	ldr	r3, [r4, #0]
 80062b6:	f06f 0204 	mvn.w	r2, #4
 80062ba:	611a      	str	r2, [r3, #16]
 80062bc:	2302      	movs	r3, #2
 80062be:	7723      	strb	r3, [r4, #28]
 80062c0:	6823      	ldr	r3, [r4, #0]
 80062c2:	699b      	ldr	r3, [r3, #24]
 80062c4:	f413 7f40 	tst.w	r3, #768	; 0x300
 80062c8:	d04f      	beq.n	800636a <HAL_TIM_IRQHandler+0xf4>
 80062ca:	4620      	mov	r0, r4
 80062cc:	f7fb fb3c 	bl	8001948 <HAL_TIM_IC_CaptureCallback>
 80062d0:	2300      	movs	r3, #0
 80062d2:	7723      	strb	r3, [r4, #28]
 80062d4:	f015 0f08 	tst.w	r5, #8
 80062d8:	d012      	beq.n	8006300 <HAL_TIM_IRQHandler+0x8a>
 80062da:	f016 0f08 	tst.w	r6, #8
 80062de:	d00f      	beq.n	8006300 <HAL_TIM_IRQHandler+0x8a>
 80062e0:	6823      	ldr	r3, [r4, #0]
 80062e2:	f06f 0208 	mvn.w	r2, #8
 80062e6:	611a      	str	r2, [r3, #16]
 80062e8:	2304      	movs	r3, #4
 80062ea:	7723      	strb	r3, [r4, #28]
 80062ec:	6823      	ldr	r3, [r4, #0]
 80062ee:	69db      	ldr	r3, [r3, #28]
 80062f0:	f013 0f03 	tst.w	r3, #3
 80062f4:	d040      	beq.n	8006378 <HAL_TIM_IRQHandler+0x102>
 80062f6:	4620      	mov	r0, r4
 80062f8:	f7fb fb26 	bl	8001948 <HAL_TIM_IC_CaptureCallback>
 80062fc:	2300      	movs	r3, #0
 80062fe:	7723      	strb	r3, [r4, #28]
 8006300:	f015 0f10 	tst.w	r5, #16
 8006304:	d012      	beq.n	800632c <HAL_TIM_IRQHandler+0xb6>
 8006306:	f016 0f10 	tst.w	r6, #16
 800630a:	d00f      	beq.n	800632c <HAL_TIM_IRQHandler+0xb6>
 800630c:	6823      	ldr	r3, [r4, #0]
 800630e:	f06f 0210 	mvn.w	r2, #16
 8006312:	611a      	str	r2, [r3, #16]
 8006314:	2308      	movs	r3, #8
 8006316:	7723      	strb	r3, [r4, #28]
 8006318:	6823      	ldr	r3, [r4, #0]
 800631a:	69db      	ldr	r3, [r3, #28]
 800631c:	f413 7f40 	tst.w	r3, #768	; 0x300
 8006320:	d031      	beq.n	8006386 <HAL_TIM_IRQHandler+0x110>
 8006322:	4620      	mov	r0, r4
 8006324:	f7fb fb10 	bl	8001948 <HAL_TIM_IC_CaptureCallback>
 8006328:	2300      	movs	r3, #0
 800632a:	7723      	strb	r3, [r4, #28]
 800632c:	f015 0f01 	tst.w	r5, #1
 8006330:	d002      	beq.n	8006338 <HAL_TIM_IRQHandler+0xc2>
 8006332:	f016 0f01 	tst.w	r6, #1
 8006336:	d12d      	bne.n	8006394 <HAL_TIM_IRQHandler+0x11e>
 8006338:	f015 0f80 	tst.w	r5, #128	; 0x80
 800633c:	d002      	beq.n	8006344 <HAL_TIM_IRQHandler+0xce>
 800633e:	f016 0f80 	tst.w	r6, #128	; 0x80
 8006342:	d12f      	bne.n	80063a4 <HAL_TIM_IRQHandler+0x12e>
 8006344:	f015 0f40 	tst.w	r5, #64	; 0x40
 8006348:	d002      	beq.n	8006350 <HAL_TIM_IRQHandler+0xda>
 800634a:	f016 0f40 	tst.w	r6, #64	; 0x40
 800634e:	d131      	bne.n	80063b4 <HAL_TIM_IRQHandler+0x13e>
 8006350:	f015 0f20 	tst.w	r5, #32
 8006354:	d002      	beq.n	800635c <HAL_TIM_IRQHandler+0xe6>
 8006356:	f016 0f20 	tst.w	r6, #32
 800635a:	d133      	bne.n	80063c4 <HAL_TIM_IRQHandler+0x14e>
 800635c:	bd70      	pop	{r4, r5, r6, pc}
 800635e:	f7ff ff2f 	bl	80061c0 <HAL_TIM_OC_DelayElapsedCallback>
 8006362:	4620      	mov	r0, r4
 8006364:	f7ff ff2d 	bl	80061c2 <HAL_TIM_PWM_PulseFinishedCallback>
 8006368:	e79c      	b.n	80062a4 <HAL_TIM_IRQHandler+0x2e>
 800636a:	4620      	mov	r0, r4
 800636c:	f7ff ff28 	bl	80061c0 <HAL_TIM_OC_DelayElapsedCallback>
 8006370:	4620      	mov	r0, r4
 8006372:	f7ff ff26 	bl	80061c2 <HAL_TIM_PWM_PulseFinishedCallback>
 8006376:	e7ab      	b.n	80062d0 <HAL_TIM_IRQHandler+0x5a>
 8006378:	4620      	mov	r0, r4
 800637a:	f7ff ff21 	bl	80061c0 <HAL_TIM_OC_DelayElapsedCallback>
 800637e:	4620      	mov	r0, r4
 8006380:	f7ff ff1f 	bl	80061c2 <HAL_TIM_PWM_PulseFinishedCallback>
 8006384:	e7ba      	b.n	80062fc <HAL_TIM_IRQHandler+0x86>
 8006386:	4620      	mov	r0, r4
 8006388:	f7ff ff1a 	bl	80061c0 <HAL_TIM_OC_DelayElapsedCallback>
 800638c:	4620      	mov	r0, r4
 800638e:	f7ff ff18 	bl	80061c2 <HAL_TIM_PWM_PulseFinishedCallback>
 8006392:	e7c9      	b.n	8006328 <HAL_TIM_IRQHandler+0xb2>
 8006394:	6823      	ldr	r3, [r4, #0]
 8006396:	f06f 0201 	mvn.w	r2, #1
 800639a:	611a      	str	r2, [r3, #16]
 800639c:	4620      	mov	r0, r4
 800639e:	f7fb f9bd 	bl	800171c <HAL_TIM_PeriodElapsedCallback>
 80063a2:	e7c9      	b.n	8006338 <HAL_TIM_IRQHandler+0xc2>
 80063a4:	6823      	ldr	r3, [r4, #0]
 80063a6:	f06f 0280 	mvn.w	r2, #128	; 0x80
 80063aa:	611a      	str	r2, [r3, #16]
 80063ac:	4620      	mov	r0, r4
 80063ae:	f000 fc3e 	bl	8006c2e <HAL_TIMEx_BreakCallback>
 80063b2:	e7c7      	b.n	8006344 <HAL_TIM_IRQHandler+0xce>
 80063b4:	6823      	ldr	r3, [r4, #0]
 80063b6:	f06f 0240 	mvn.w	r2, #64	; 0x40
 80063ba:	611a      	str	r2, [r3, #16]
 80063bc:	4620      	mov	r0, r4
 80063be:	f7ff ff59 	bl	8006274 <HAL_TIM_TriggerCallback>
 80063c2:	e7c5      	b.n	8006350 <HAL_TIM_IRQHandler+0xda>
 80063c4:	6823      	ldr	r3, [r4, #0]
 80063c6:	f06f 0220 	mvn.w	r2, #32
 80063ca:	611a      	str	r2, [r3, #16]
 80063cc:	4620      	mov	r0, r4
 80063ce:	f000 fc2d 	bl	8006c2c <HAL_TIMEx_CommutCallback>
 80063d2:	e7c3      	b.n	800635c <HAL_TIM_IRQHandler+0xe6>

080063d4 <HAL_TIM_ErrorCallback>:
 80063d4:	4770      	bx	lr

080063d6 <TIM_DMAError>:
 80063d6:	b510      	push	{r4, lr}
 80063d8:	6b84      	ldr	r4, [r0, #56]	; 0x38
 80063da:	6a63      	ldr	r3, [r4, #36]	; 0x24
 80063dc:	4283      	cmp	r3, r0
 80063de:	d00c      	beq.n	80063fa <TIM_DMAError+0x24>
 80063e0:	6aa3      	ldr	r3, [r4, #40]	; 0x28
 80063e2:	4283      	cmp	r3, r0
 80063e4:	d013      	beq.n	800640e <TIM_DMAError+0x38>
 80063e6:	6ae3      	ldr	r3, [r4, #44]	; 0x2c
 80063e8:	4283      	cmp	r3, r0
 80063ea:	d016      	beq.n	800641a <TIM_DMAError+0x44>
 80063ec:	6b23      	ldr	r3, [r4, #48]	; 0x30
 80063ee:	4283      	cmp	r3, r0
 80063f0:	d019      	beq.n	8006426 <TIM_DMAError+0x50>
 80063f2:	2301      	movs	r3, #1
 80063f4:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 80063f8:	e003      	b.n	8006402 <TIM_DMAError+0x2c>
 80063fa:	2301      	movs	r3, #1
 80063fc:	7723      	strb	r3, [r4, #28]
 80063fe:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 8006402:	4620      	mov	r0, r4
 8006404:	f7ff ffe6 	bl	80063d4 <HAL_TIM_ErrorCallback>
 8006408:	2300      	movs	r3, #0
 800640a:	7723      	strb	r3, [r4, #28]
 800640c:	bd10      	pop	{r4, pc}
 800640e:	2302      	movs	r3, #2
 8006410:	7723      	strb	r3, [r4, #28]
 8006412:	2301      	movs	r3, #1
 8006414:	f884 303f 	strb.w	r3, [r4, #63]	; 0x3f
 8006418:	e7f3      	b.n	8006402 <TIM_DMAError+0x2c>
 800641a:	2304      	movs	r3, #4
 800641c:	7723      	strb	r3, [r4, #28]
 800641e:	2301      	movs	r3, #1
 8006420:	f884 3040 	strb.w	r3, [r4, #64]	; 0x40
 8006424:	e7ed      	b.n	8006402 <TIM_DMAError+0x2c>
 8006426:	2308      	movs	r3, #8
 8006428:	7723      	strb	r3, [r4, #28]
 800642a:	2301      	movs	r3, #1
 800642c:	f884 3041 	strb.w	r3, [r4, #65]	; 0x41
 8006430:	e7e7      	b.n	8006402 <TIM_DMAError+0x2c>
	...

08006434 <TIM_Base_SetConfig>:
 8006434:	6803      	ldr	r3, [r0, #0]
 8006436:	4a27      	ldr	r2, [pc, #156]	; (80064d4 <TIM_Base_SetConfig+0xa0>)
 8006438:	4290      	cmp	r0, r2
 800643a:	d00e      	beq.n	800645a <TIM_Base_SetConfig+0x26>
 800643c:	f1b0 4f80 	cmp.w	r0, #1073741824	; 0x40000000
 8006440:	d00b      	beq.n	800645a <TIM_Base_SetConfig+0x26>
 8006442:	f5a2 427c 	sub.w	r2, r2, #64512	; 0xfc00
 8006446:	4290      	cmp	r0, r2
 8006448:	d007      	beq.n	800645a <TIM_Base_SetConfig+0x26>
 800644a:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 800644e:	4290      	cmp	r0, r2
 8006450:	d003      	beq.n	800645a <TIM_Base_SetConfig+0x26>
 8006452:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 8006456:	4290      	cmp	r0, r2
 8006458:	d103      	bne.n	8006462 <TIM_Base_SetConfig+0x2e>
 800645a:	f023 0370 	bic.w	r3, r3, #112	; 0x70
 800645e:	684a      	ldr	r2, [r1, #4]
 8006460:	4313      	orrs	r3, r2
 8006462:	4a1c      	ldr	r2, [pc, #112]	; (80064d4 <TIM_Base_SetConfig+0xa0>)
 8006464:	4290      	cmp	r0, r2
 8006466:	d01a      	beq.n	800649e <TIM_Base_SetConfig+0x6a>
 8006468:	f1b0 4f80 	cmp.w	r0, #1073741824	; 0x40000000
 800646c:	d017      	beq.n	800649e <TIM_Base_SetConfig+0x6a>
 800646e:	f5a2 427c 	sub.w	r2, r2, #64512	; 0xfc00
 8006472:	4290      	cmp	r0, r2
 8006474:	d013      	beq.n	800649e <TIM_Base_SetConfig+0x6a>
 8006476:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 800647a:	4290      	cmp	r0, r2
 800647c:	d00f      	beq.n	800649e <TIM_Base_SetConfig+0x6a>
 800647e:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 8006482:	4290      	cmp	r0, r2
 8006484:	d00b      	beq.n	800649e <TIM_Base_SetConfig+0x6a>
 8006486:	f502 329a 	add.w	r2, r2, #78848	; 0x13400
 800648a:	4290      	cmp	r0, r2
 800648c:	d007      	beq.n	800649e <TIM_Base_SetConfig+0x6a>
 800648e:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 8006492:	4290      	cmp	r0, r2
 8006494:	d003      	beq.n	800649e <TIM_Base_SetConfig+0x6a>
 8006496:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 800649a:	4290      	cmp	r0, r2
 800649c:	d103      	bne.n	80064a6 <TIM_Base_SetConfig+0x72>
 800649e:	f423 7340 	bic.w	r3, r3, #768	; 0x300
 80064a2:	68ca      	ldr	r2, [r1, #12]
 80064a4:	4313      	orrs	r3, r2
 80064a6:	f023 0380 	bic.w	r3, r3, #128	; 0x80
 80064aa:	694a      	ldr	r2, [r1, #20]
 80064ac:	4313      	orrs	r3, r2
 80064ae:	688a      	ldr	r2, [r1, #8]
 80064b0:	62c2      	str	r2, [r0, #44]	; 0x2c
 80064b2:	680a      	ldr	r2, [r1, #0]
 80064b4:	6282      	str	r2, [r0, #40]	; 0x28
 80064b6:	4a07      	ldr	r2, [pc, #28]	; (80064d4 <TIM_Base_SetConfig+0xa0>)
 80064b8:	4290      	cmp	r0, r2
 80064ba:	d007      	beq.n	80064cc <TIM_Base_SetConfig+0x98>
 80064bc:	6802      	ldr	r2, [r0, #0]
 80064be:	f042 0204 	orr.w	r2, r2, #4
 80064c2:	6002      	str	r2, [r0, #0]
 80064c4:	2201      	movs	r2, #1
 80064c6:	6142      	str	r2, [r0, #20]
 80064c8:	6003      	str	r3, [r0, #0]
 80064ca:	4770      	bx	lr
 80064cc:	690a      	ldr	r2, [r1, #16]
 80064ce:	6302      	str	r2, [r0, #48]	; 0x30
 80064d0:	e7f4      	b.n	80064bc <TIM_Base_SetConfig+0x88>
 80064d2:	bf00      	nop
 80064d4:	40010000 	.word	0x40010000

080064d8 <HAL_TIM_Base_Init>:
 80064d8:	b340      	cbz	r0, 800652c <HAL_TIM_Base_Init+0x54>
 80064da:	b510      	push	{r4, lr}
 80064dc:	4604      	mov	r4, r0
 80064de:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 80064e2:	b1f3      	cbz	r3, 8006522 <HAL_TIM_Base_Init+0x4a>
 80064e4:	2302      	movs	r3, #2
 80064e6:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 80064ea:	4621      	mov	r1, r4
 80064ec:	f851 0b04 	ldr.w	r0, [r1], #4
 80064f0:	f7ff ffa0 	bl	8006434 <TIM_Base_SetConfig>
 80064f4:	2301      	movs	r3, #1
 80064f6:	f884 3046 	strb.w	r3, [r4, #70]	; 0x46
 80064fa:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 80064fe:	f884 303f 	strb.w	r3, [r4, #63]	; 0x3f
 8006502:	f884 3040 	strb.w	r3, [r4, #64]	; 0x40
 8006506:	f884 3041 	strb.w	r3, [r4, #65]	; 0x41
 800650a:	f884 3042 	strb.w	r3, [r4, #66]	; 0x42
 800650e:	f884 3043 	strb.w	r3, [r4, #67]	; 0x43
 8006512:	f884 3044 	strb.w	r3, [r4, #68]	; 0x44
 8006516:	f884 3045 	strb.w	r3, [r4, #69]	; 0x45
 800651a:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 800651e:	2000      	movs	r0, #0
 8006520:	bd10      	pop	{r4, pc}
 8006522:	f880 303c 	strb.w	r3, [r0, #60]	; 0x3c
 8006526:	f7fc ff31 	bl	800338c <HAL_TIM_Base_MspInit>
 800652a:	e7db      	b.n	80064e4 <HAL_TIM_Base_Init+0xc>
 800652c:	2001      	movs	r0, #1
 800652e:	4770      	bx	lr

08006530 <HAL_TIM_PWM_Init>:
 8006530:	b340      	cbz	r0, 8006584 <HAL_TIM_PWM_Init+0x54>
 8006532:	b510      	push	{r4, lr}
 8006534:	4604      	mov	r4, r0
 8006536:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 800653a:	b1f3      	cbz	r3, 800657a <HAL_TIM_PWM_Init+0x4a>
 800653c:	2302      	movs	r3, #2
 800653e:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 8006542:	4621      	mov	r1, r4
 8006544:	f851 0b04 	ldr.w	r0, [r1], #4
 8006548:	f7ff ff74 	bl	8006434 <TIM_Base_SetConfig>
 800654c:	2301      	movs	r3, #1
 800654e:	f884 3046 	strb.w	r3, [r4, #70]	; 0x46
 8006552:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 8006556:	f884 303f 	strb.w	r3, [r4, #63]	; 0x3f
 800655a:	f884 3040 	strb.w	r3, [r4, #64]	; 0x40
 800655e:	f884 3041 	strb.w	r3, [r4, #65]	; 0x41
 8006562:	f884 3042 	strb.w	r3, [r4, #66]	; 0x42
 8006566:	f884 3043 	strb.w	r3, [r4, #67]	; 0x43
 800656a:	f884 3044 	strb.w	r3, [r4, #68]	; 0x44
 800656e:	f884 3045 	strb.w	r3, [r4, #69]	; 0x45
 8006572:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 8006576:	2000      	movs	r0, #0
 8006578:	bd10      	pop	{r4, pc}
 800657a:	f880 303c 	strb.w	r3, [r0, #60]	; 0x3c
 800657e:	f7fc fe1f 	bl	80031c0 <HAL_TIM_PWM_MspInit>
 8006582:	e7db      	b.n	800653c <HAL_TIM_PWM_Init+0xc>
 8006584:	2001      	movs	r0, #1
 8006586:	4770      	bx	lr

08006588 <HAL_TIM_IC_Init>:
 8006588:	b340      	cbz	r0, 80065dc <HAL_TIM_IC_Init+0x54>
 800658a:	b510      	push	{r4, lr}
 800658c:	4604      	mov	r4, r0
 800658e:	f890 303d 	ldrb.w	r3, [r0, #61]	; 0x3d
 8006592:	b1f3      	cbz	r3, 80065d2 <HAL_TIM_IC_Init+0x4a>
 8006594:	2302      	movs	r3, #2
 8006596:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 800659a:	4621      	mov	r1, r4
 800659c:	f851 0b04 	ldr.w	r0, [r1], #4
 80065a0:	f7ff ff48 	bl	8006434 <TIM_Base_SetConfig>
 80065a4:	2301      	movs	r3, #1
 80065a6:	f884 3046 	strb.w	r3, [r4, #70]	; 0x46
 80065aa:	f884 303e 	strb.w	r3, [r4, #62]	; 0x3e
 80065ae:	f884 303f 	strb.w	r3, [r4, #63]	; 0x3f
 80065b2:	f884 3040 	strb.w	r3, [r4, #64]	; 0x40
 80065b6:	f884 3041 	strb.w	r3, [r4, #65]	; 0x41
 80065ba:	f884 3042 	strb.w	r3, [r4, #66]	; 0x42
 80065be:	f884 3043 	strb.w	r3, [r4, #67]	; 0x43
 80065c2:	f884 3044 	strb.w	r3, [r4, #68]	; 0x44
 80065c6:	f884 3045 	strb.w	r3, [r4, #69]	; 0x45
 80065ca:	f884 303d 	strb.w	r3, [r4, #61]	; 0x3d
 80065ce:	2000      	movs	r0, #0
 80065d0:	bd10      	pop	{r4, pc}
 80065d2:	f880 303c 	strb.w	r3, [r0, #60]	; 0x3c
 80065d6:	f7fc fee7 	bl	80033a8 <HAL_TIM_IC_MspInit>
 80065da:	e7db      	b.n	8006594 <HAL_TIM_IC_Init+0xc>
 80065dc:	2001      	movs	r0, #1
 80065de:	4770      	bx	lr

080065e0 <TIM_OC2_SetConfig>:
 80065e0:	b430      	push	{r4, r5}
 80065e2:	6a03      	ldr	r3, [r0, #32]
 80065e4:	6a02      	ldr	r2, [r0, #32]
 80065e6:	f022 0210 	bic.w	r2, r2, #16
 80065ea:	6202      	str	r2, [r0, #32]
 80065ec:	6844      	ldr	r4, [r0, #4]
 80065ee:	6982      	ldr	r2, [r0, #24]
 80065f0:	f422 42e6 	bic.w	r2, r2, #29440	; 0x7300
 80065f4:	680d      	ldr	r5, [r1, #0]
 80065f6:	ea42 2205 	orr.w	r2, r2, r5, lsl #8
 80065fa:	f023 0320 	bic.w	r3, r3, #32
 80065fe:	688d      	ldr	r5, [r1, #8]
 8006600:	ea43 1305 	orr.w	r3, r3, r5, lsl #4
 8006604:	4d0e      	ldr	r5, [pc, #56]	; (8006640 <TIM_OC2_SetConfig+0x60>)
 8006606:	42a8      	cmp	r0, r5
 8006608:	d009      	beq.n	800661e <TIM_OC2_SetConfig+0x3e>
 800660a:	4d0d      	ldr	r5, [pc, #52]	; (8006640 <TIM_OC2_SetConfig+0x60>)
 800660c:	42a8      	cmp	r0, r5
 800660e:	d00e      	beq.n	800662e <TIM_OC2_SetConfig+0x4e>
 8006610:	6044      	str	r4, [r0, #4]
 8006612:	6182      	str	r2, [r0, #24]
 8006614:	684a      	ldr	r2, [r1, #4]
 8006616:	6382      	str	r2, [r0, #56]	; 0x38
 8006618:	6203      	str	r3, [r0, #32]
 800661a:	bc30      	pop	{r4, r5}
 800661c:	4770      	bx	lr
 800661e:	f023 0380 	bic.w	r3, r3, #128	; 0x80
 8006622:	68cd      	ldr	r5, [r1, #12]
 8006624:	ea43 1305 	orr.w	r3, r3, r5, lsl #4
 8006628:	f023 0340 	bic.w	r3, r3, #64	; 0x40
 800662c:	e7ed      	b.n	800660a <TIM_OC2_SetConfig+0x2a>
 800662e:	f424 6440 	bic.w	r4, r4, #3072	; 0xc00
 8006632:	694d      	ldr	r5, [r1, #20]
 8006634:	ea44 0485 	orr.w	r4, r4, r5, lsl #2
 8006638:	698d      	ldr	r5, [r1, #24]
 800663a:	ea44 0485 	orr.w	r4, r4, r5, lsl #2
 800663e:	e7e7      	b.n	8006610 <TIM_OC2_SetConfig+0x30>
 8006640:	40010000 	.word	0x40010000

08006644 <HAL_TIM_PWM_ConfigChannel>:
 8006644:	b538      	push	{r3, r4, r5, lr}
 8006646:	f890 303c 	ldrb.w	r3, [r0, #60]	; 0x3c
 800664a:	2b01      	cmp	r3, #1
 800664c:	d066      	beq.n	800671c <HAL_TIM_PWM_ConfigChannel+0xd8>
 800664e:	4604      	mov	r4, r0
 8006650:	460d      	mov	r5, r1
 8006652:	2301      	movs	r3, #1
 8006654:	f880 303c 	strb.w	r3, [r0, #60]	; 0x3c
 8006658:	2a0c      	cmp	r2, #12
 800665a:	d85a      	bhi.n	8006712 <HAL_TIM_PWM_ConfigChannel+0xce>
 800665c:	e8df f002 	tbb	[pc, r2]
 8006660:	59595907 	.word	0x59595907
 8006664:	5959591b 	.word	0x5959591b
 8006668:	59595930 	.word	0x59595930
 800666c:	44          	.byte	0x44
 800666d:	00          	.byte	0x00
 800666e:	6800      	ldr	r0, [r0, #0]
 8006670:	f7ff fc94 	bl	8005f9c <TIM_OC1_SetConfig>
 8006674:	6822      	ldr	r2, [r4, #0]
 8006676:	6993      	ldr	r3, [r2, #24]
 8006678:	f043 0308 	orr.w	r3, r3, #8
 800667c:	6193      	str	r3, [r2, #24]
 800667e:	6822      	ldr	r2, [r4, #0]
 8006680:	6993      	ldr	r3, [r2, #24]
 8006682:	f023 0304 	bic.w	r3, r3, #4
 8006686:	6193      	str	r3, [r2, #24]
 8006688:	6822      	ldr	r2, [r4, #0]
 800668a:	6993      	ldr	r3, [r2, #24]
 800668c:	6929      	ldr	r1, [r5, #16]
 800668e:	430b      	orrs	r3, r1
 8006690:	6193      	str	r3, [r2, #24]
 8006692:	2000      	movs	r0, #0
 8006694:	e03e      	b.n	8006714 <HAL_TIM_PWM_ConfigChannel+0xd0>
 8006696:	6800      	ldr	r0, [r0, #0]
 8006698:	f7ff ffa2 	bl	80065e0 <TIM_OC2_SetConfig>
 800669c:	6822      	ldr	r2, [r4, #0]
 800669e:	6993      	ldr	r3, [r2, #24]
 80066a0:	f443 6300 	orr.w	r3, r3, #2048	; 0x800
 80066a4:	6193      	str	r3, [r2, #24]
 80066a6:	6822      	ldr	r2, [r4, #0]
 80066a8:	6993      	ldr	r3, [r2, #24]
 80066aa:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 80066ae:	6193      	str	r3, [r2, #24]
 80066b0:	6822      	ldr	r2, [r4, #0]
 80066b2:	6993      	ldr	r3, [r2, #24]
 80066b4:	6929      	ldr	r1, [r5, #16]
 80066b6:	ea43 2301 	orr.w	r3, r3, r1, lsl #8
 80066ba:	6193      	str	r3, [r2, #24]
 80066bc:	2000      	movs	r0, #0
 80066be:	e029      	b.n	8006714 <HAL_TIM_PWM_ConfigChannel+0xd0>
 80066c0:	6800      	ldr	r0, [r0, #0]
 80066c2:	f7ff fc99 	bl	8005ff8 <TIM_OC3_SetConfig>
 80066c6:	6822      	ldr	r2, [r4, #0]
 80066c8:	69d3      	ldr	r3, [r2, #28]
 80066ca:	f043 0308 	orr.w	r3, r3, #8
 80066ce:	61d3      	str	r3, [r2, #28]
 80066d0:	6822      	ldr	r2, [r4, #0]
 80066d2:	69d3      	ldr	r3, [r2, #28]
 80066d4:	f023 0304 	bic.w	r3, r3, #4
 80066d8:	61d3      	str	r3, [r2, #28]
 80066da:	6822      	ldr	r2, [r4, #0]
 80066dc:	69d3      	ldr	r3, [r2, #28]
 80066de:	6929      	ldr	r1, [r5, #16]
 80066e0:	430b      	orrs	r3, r1
 80066e2:	61d3      	str	r3, [r2, #28]
 80066e4:	2000      	movs	r0, #0
 80066e6:	e015      	b.n	8006714 <HAL_TIM_PWM_ConfigChannel+0xd0>
 80066e8:	6800      	ldr	r0, [r0, #0]
 80066ea:	f7ff fcb7 	bl	800605c <TIM_OC4_SetConfig>
 80066ee:	6822      	ldr	r2, [r4, #0]
 80066f0:	69d3      	ldr	r3, [r2, #28]
 80066f2:	f443 6300 	orr.w	r3, r3, #2048	; 0x800
 80066f6:	61d3      	str	r3, [r2, #28]
 80066f8:	6822      	ldr	r2, [r4, #0]
 80066fa:	69d3      	ldr	r3, [r2, #28]
 80066fc:	f423 6380 	bic.w	r3, r3, #1024	; 0x400
 8006700:	61d3      	str	r3, [r2, #28]
 8006702:	6822      	ldr	r2, [r4, #0]
 8006704:	69d3      	ldr	r3, [r2, #28]
 8006706:	6929      	ldr	r1, [r5, #16]
 8006708:	ea43 2301 	orr.w	r3, r3, r1, lsl #8
 800670c:	61d3      	str	r3, [r2, #28]
 800670e:	2000      	movs	r0, #0
 8006710:	e000      	b.n	8006714 <HAL_TIM_PWM_ConfigChannel+0xd0>
 8006712:	2001      	movs	r0, #1
 8006714:	2300      	movs	r3, #0
 8006716:	f884 303c 	strb.w	r3, [r4, #60]	; 0x3c
 800671a:	bd38      	pop	{r3, r4, r5, pc}
 800671c:	2002      	movs	r0, #2
 800671e:	e7fc      	b.n	800671a <HAL_TIM_PWM_ConfigChannel+0xd6>

08006720 <TIM_TI1_SetConfig>:
 8006720:	b470      	push	{r4, r5, r6}
 8006722:	6a06      	ldr	r6, [r0, #32]
 8006724:	6a04      	ldr	r4, [r0, #32]
 8006726:	f024 0401 	bic.w	r4, r4, #1
 800672a:	6204      	str	r4, [r0, #32]
 800672c:	6984      	ldr	r4, [r0, #24]
 800672e:	4d15      	ldr	r5, [pc, #84]	; (8006784 <TIM_TI1_SetConfig+0x64>)
 8006730:	42a8      	cmp	r0, r5
 8006732:	d015      	beq.n	8006760 <TIM_TI1_SetConfig+0x40>
 8006734:	f1b0 4f80 	cmp.w	r0, #1073741824	; 0x40000000
 8006738:	d012      	beq.n	8006760 <TIM_TI1_SetConfig+0x40>
 800673a:	f5a5 457c 	sub.w	r5, r5, #64512	; 0xfc00
 800673e:	42a8      	cmp	r0, r5
 8006740:	d00e      	beq.n	8006760 <TIM_TI1_SetConfig+0x40>
 8006742:	f505 6580 	add.w	r5, r5, #1024	; 0x400
 8006746:	42a8      	cmp	r0, r5
 8006748:	d00a      	beq.n	8006760 <TIM_TI1_SetConfig+0x40>
 800674a:	f505 6580 	add.w	r5, r5, #1024	; 0x400
 800674e:	42a8      	cmp	r0, r5
 8006750:	d006      	beq.n	8006760 <TIM_TI1_SetConfig+0x40>
 8006752:	f505 359a 	add.w	r5, r5, #78848	; 0x13400
 8006756:	42a8      	cmp	r0, r5
 8006758:	d002      	beq.n	8006760 <TIM_TI1_SetConfig+0x40>
 800675a:	f044 0201 	orr.w	r2, r4, #1
 800675e:	e002      	b.n	8006766 <TIM_TI1_SetConfig+0x46>
 8006760:	f024 0403 	bic.w	r4, r4, #3
 8006764:	4322      	orrs	r2, r4
 8006766:	f022 02f0 	bic.w	r2, r2, #240	; 0xf0
 800676a:	011b      	lsls	r3, r3, #4
 800676c:	b2db      	uxtb	r3, r3
 800676e:	4313      	orrs	r3, r2
 8006770:	f026 020a 	bic.w	r2, r6, #10
 8006774:	f001 010a 	and.w	r1, r1, #10
 8006778:	4311      	orrs	r1, r2
 800677a:	6183      	str	r3, [r0, #24]
 800677c:	6201      	str	r1, [r0, #32]
 800677e:	bc70      	pop	{r4, r5, r6}
 8006780:	4770      	bx	lr
 8006782:	bf00      	nop
 8006784:	40010000 	.word	0x40010000

08006788 <HAL_TIM_IC_ConfigChannel>:
 8006788:	b538      	push	{r3, r4, r5, lr}
 800678a:	f890 303c 	ldrb.w	r3, [r0, #60]	; 0x3c
 800678e:	2b01      	cmp	r3, #1
 8006790:	d05a      	beq.n	8006848 <HAL_TIM_IC_ConfigChannel+0xc0>
 8006792:	4604      	mov	r4, r0
 8006794:	460d      	mov	r5, r1
 8006796:	2301      	movs	r3, #1
 8006798:	f880 303c 	strb.w	r3, [r0, #60]	; 0x3c
 800679c:	b152      	cbz	r2, 80067b4 <HAL_TIM_IC_ConfigChannel+0x2c>
 800679e:	2a04      	cmp	r2, #4
 80067a0:	d01a      	beq.n	80067d8 <HAL_TIM_IC_ConfigChannel+0x50>
 80067a2:	2a08      	cmp	r2, #8
 80067a4:	d02b      	beq.n	80067fe <HAL_TIM_IC_ConfigChannel+0x76>
 80067a6:	2a0c      	cmp	r2, #12
 80067a8:	d03b      	beq.n	8006822 <HAL_TIM_IC_ConfigChannel+0x9a>
 80067aa:	2001      	movs	r0, #1
 80067ac:	2300      	movs	r3, #0
 80067ae:	f884 303c 	strb.w	r3, [r4, #60]	; 0x3c
 80067b2:	bd38      	pop	{r3, r4, r5, pc}
 80067b4:	68cb      	ldr	r3, [r1, #12]
 80067b6:	684a      	ldr	r2, [r1, #4]
 80067b8:	6809      	ldr	r1, [r1, #0]
 80067ba:	6800      	ldr	r0, [r0, #0]
 80067bc:	f7ff ffb0 	bl	8006720 <TIM_TI1_SetConfig>
 80067c0:	6822      	ldr	r2, [r4, #0]
 80067c2:	6993      	ldr	r3, [r2, #24]
 80067c4:	f023 030c 	bic.w	r3, r3, #12
 80067c8:	6193      	str	r3, [r2, #24]
 80067ca:	6822      	ldr	r2, [r4, #0]
 80067cc:	6993      	ldr	r3, [r2, #24]
 80067ce:	68a9      	ldr	r1, [r5, #8]
 80067d0:	430b      	orrs	r3, r1
 80067d2:	6193      	str	r3, [r2, #24]
 80067d4:	2000      	movs	r0, #0
 80067d6:	e7e9      	b.n	80067ac <HAL_TIM_IC_ConfigChannel+0x24>
 80067d8:	68cb      	ldr	r3, [r1, #12]
 80067da:	684a      	ldr	r2, [r1, #4]
 80067dc:	6809      	ldr	r1, [r1, #0]
 80067de:	6800      	ldr	r0, [r0, #0]
 80067e0:	f7ff fc60 	bl	80060a4 <TIM_TI2_SetConfig>
 80067e4:	6822      	ldr	r2, [r4, #0]
 80067e6:	6993      	ldr	r3, [r2, #24]
 80067e8:	f423 6340 	bic.w	r3, r3, #3072	; 0xc00
 80067ec:	6193      	str	r3, [r2, #24]
 80067ee:	6822      	ldr	r2, [r4, #0]
 80067f0:	6993      	ldr	r3, [r2, #24]
 80067f2:	68a9      	ldr	r1, [r5, #8]
 80067f4:	ea43 2301 	orr.w	r3, r3, r1, lsl #8
 80067f8:	6193      	str	r3, [r2, #24]
 80067fa:	2000      	movs	r0, #0
 80067fc:	e7d6      	b.n	80067ac <HAL_TIM_IC_ConfigChannel+0x24>
 80067fe:	68cb      	ldr	r3, [r1, #12]
 8006800:	684a      	ldr	r2, [r1, #4]
 8006802:	6809      	ldr	r1, [r1, #0]
 8006804:	6800      	ldr	r0, [r0, #0]
 8006806:	f7ff fc68 	bl	80060da <TIM_TI3_SetConfig>
 800680a:	6822      	ldr	r2, [r4, #0]
 800680c:	69d3      	ldr	r3, [r2, #28]
 800680e:	f023 030c 	bic.w	r3, r3, #12
 8006812:	61d3      	str	r3, [r2, #28]
 8006814:	6822      	ldr	r2, [r4, #0]
 8006816:	69d3      	ldr	r3, [r2, #28]
 8006818:	68a9      	ldr	r1, [r5, #8]
 800681a:	430b      	orrs	r3, r1
 800681c:	61d3      	str	r3, [r2, #28]
 800681e:	2000      	movs	r0, #0
 8006820:	e7c4      	b.n	80067ac <HAL_TIM_IC_ConfigChannel+0x24>
 8006822:	68cb      	ldr	r3, [r1, #12]
 8006824:	684a      	ldr	r2, [r1, #4]
 8006826:	6809      	ldr	r1, [r1, #0]
 8006828:	6800      	ldr	r0, [r0, #0]
 800682a:	f7ff fc71 	bl	8006110 <TIM_TI4_SetConfig>
 800682e:	6822      	ldr	r2, [r4, #0]
 8006830:	69d3      	ldr	r3, [r2, #28]
 8006832:	f423 6340 	bic.w	r3, r3, #3072	; 0xc00
 8006836:	61d3      	str	r3, [r2, #28]
 8006838:	6822      	ldr	r2, [r4, #0]
 800683a:	69d3      	ldr	r3, [r2, #28]
 800683c:	68a9      	ldr	r1, [r5, #8]
 800683e:	ea43 2301 	orr.w	r3, r3, r1, lsl #8
 8006842:	61d3      	str	r3, [r2, #28]
 8006844:	2000      	movs	r0, #0
 8006846:	e7b1      	b.n	80067ac <HAL_TIM_IC_ConfigChannel+0x24>
 8006848:	2002      	movs	r0, #2
 800684a:	e7b2      	b.n	80067b2 <HAL_TIM_IC_ConfigChannel+0x2a>

0800684c <TIM_CCxChannelCmd>:
 800684c:	f001 011f 	and.w	r1, r1, #31
 8006850:	2301      	movs	r3, #1
 8006852:	fa03 fc01 	lsl.w	ip, r3, r1
 8006856:	6a03      	ldr	r3, [r0, #32]
 8006858:	ea23 030c 	bic.w	r3, r3, ip
 800685c:	6203      	str	r3, [r0, #32]
 800685e:	6a03      	ldr	r3, [r0, #32]
 8006860:	fa02 f101 	lsl.w	r1, r2, r1
 8006864:	430b      	orrs	r3, r1
 8006866:	6203      	str	r3, [r0, #32]
 8006868:	4770      	bx	lr
	...

0800686c <HAL_TIM_PWM_Start_DMA>:
 800686c:	b570      	push	{r4, r5, r6, lr}
 800686e:	4604      	mov	r4, r0
 8006870:	4616      	mov	r6, r2
 8006872:	460d      	mov	r5, r1
 8006874:	2900      	cmp	r1, #0
 8006876:	d132      	bne.n	80068de <HAL_TIM_PWM_Start_DMA+0x72>
 8006878:	f890 003e 	ldrb.w	r0, [r0, #62]	; 0x3e
 800687c:	b2c0      	uxtb	r0, r0
 800687e:	2802      	cmp	r0, #2
 8006880:	bf14      	ite	ne
 8006882:	2000      	movne	r0, #0
 8006884:	2001      	moveq	r0, #1
 8006886:	2800      	cmp	r0, #0
 8006888:	f040 8102 	bne.w	8006a90 <HAL_TIM_PWM_Start_DMA+0x224>
 800688c:	2d00      	cmp	r5, #0
 800688e:	d142      	bne.n	8006916 <HAL_TIM_PWM_Start_DMA+0xaa>
 8006890:	f894 203e 	ldrb.w	r2, [r4, #62]	; 0x3e
 8006894:	b2d2      	uxtb	r2, r2
 8006896:	2a01      	cmp	r2, #1
 8006898:	bf14      	ite	ne
 800689a:	2200      	movne	r2, #0
 800689c:	2201      	moveq	r2, #1
 800689e:	2a00      	cmp	r2, #0
 80068a0:	f000 80f8 	beq.w	8006a94 <HAL_TIM_PWM_Start_DMA+0x228>
 80068a4:	2e00      	cmp	r6, #0
 80068a6:	f000 80f7 	beq.w	8006a98 <HAL_TIM_PWM_Start_DMA+0x22c>
 80068aa:	2b00      	cmp	r3, #0
 80068ac:	f000 80f6 	beq.w	8006a9c <HAL_TIM_PWM_Start_DMA+0x230>
 80068b0:	2d00      	cmp	r5, #0
 80068b2:	d14c      	bne.n	800694e <HAL_TIM_PWM_Start_DMA+0xe2>
 80068b4:	2202      	movs	r2, #2
 80068b6:	f884 203e 	strb.w	r2, [r4, #62]	; 0x3e
 80068ba:	2d0c      	cmp	r5, #12
 80068bc:	f200 80f0 	bhi.w	8006aa0 <HAL_TIM_PWM_Start_DMA+0x234>
 80068c0:	e8df f015 	tbh	[pc, r5, lsl #1]
 80068c4:	00ee0055 	.word	0x00ee0055
 80068c8:	00ee00ee 	.word	0x00ee00ee
 80068cc:	00ee0092 	.word	0x00ee0092
 80068d0:	00ee00ee 	.word	0x00ee00ee
 80068d4:	00ee00a9 	.word	0x00ee00a9
 80068d8:	00ee00ee 	.word	0x00ee00ee
 80068dc:	00c0      	.short	0x00c0
 80068de:	2904      	cmp	r1, #4
 80068e0:	d009      	beq.n	80068f6 <HAL_TIM_PWM_Start_DMA+0x8a>
 80068e2:	2908      	cmp	r1, #8
 80068e4:	d00f      	beq.n	8006906 <HAL_TIM_PWM_Start_DMA+0x9a>
 80068e6:	f890 0041 	ldrb.w	r0, [r0, #65]	; 0x41
 80068ea:	b2c0      	uxtb	r0, r0
 80068ec:	2802      	cmp	r0, #2
 80068ee:	bf14      	ite	ne
 80068f0:	2000      	movne	r0, #0
 80068f2:	2001      	moveq	r0, #1
 80068f4:	e7c7      	b.n	8006886 <HAL_TIM_PWM_Start_DMA+0x1a>
 80068f6:	f890 003f 	ldrb.w	r0, [r0, #63]	; 0x3f
 80068fa:	b2c0      	uxtb	r0, r0
 80068fc:	2802      	cmp	r0, #2
 80068fe:	bf14      	ite	ne
 8006900:	2000      	movne	r0, #0
 8006902:	2001      	moveq	r0, #1
 8006904:	e7bf      	b.n	8006886 <HAL_TIM_PWM_Start_DMA+0x1a>
 8006906:	f890 0040 	ldrb.w	r0, [r0, #64]	; 0x40
 800690a:	b2c0      	uxtb	r0, r0
 800690c:	2802      	cmp	r0, #2
 800690e:	bf14      	ite	ne
 8006910:	2000      	movne	r0, #0
 8006912:	2001      	moveq	r0, #1
 8006914:	e7b7      	b.n	8006886 <HAL_TIM_PWM_Start_DMA+0x1a>
 8006916:	2d04      	cmp	r5, #4
 8006918:	d009      	beq.n	800692e <HAL_TIM_PWM_Start_DMA+0xc2>
 800691a:	2d08      	cmp	r5, #8
 800691c:	d00f      	beq.n	800693e <HAL_TIM_PWM_Start_DMA+0xd2>
 800691e:	f894 2041 	ldrb.w	r2, [r4, #65]	; 0x41
 8006922:	b2d2      	uxtb	r2, r2
 8006924:	2a01      	cmp	r2, #1
 8006926:	bf14      	ite	ne
 8006928:	2200      	movne	r2, #0
 800692a:	2201      	moveq	r2, #1
 800692c:	e7b7      	b.n	800689e <HAL_TIM_PWM_Start_DMA+0x32>
 800692e:	f894 203f 	ldrb.w	r2, [r4, #63]	; 0x3f
 8006932:	b2d2      	uxtb	r2, r2
 8006934:	2a01      	cmp	r2, #1
 8006936:	bf14      	ite	ne
 8006938:	2200      	movne	r2, #0
 800693a:	2201      	moveq	r2, #1
 800693c:	e7af      	b.n	800689e <HAL_TIM_PWM_Start_DMA+0x32>
 800693e:	f894 2040 	ldrb.w	r2, [r4, #64]	; 0x40
 8006942:	b2d2      	uxtb	r2, r2
 8006944:	2a01      	cmp	r2, #1
 8006946:	bf14      	ite	ne
 8006948:	2200      	movne	r2, #0
 800694a:	2201      	moveq	r2, #1
 800694c:	e7a7      	b.n	800689e <HAL_TIM_PWM_Start_DMA+0x32>
 800694e:	2d04      	cmp	r5, #4
 8006950:	d005      	beq.n	800695e <HAL_TIM_PWM_Start_DMA+0xf2>
 8006952:	2d08      	cmp	r5, #8
 8006954:	d007      	beq.n	8006966 <HAL_TIM_PWM_Start_DMA+0xfa>
 8006956:	2202      	movs	r2, #2
 8006958:	f884 2041 	strb.w	r2, [r4, #65]	; 0x41
 800695c:	e7ad      	b.n	80068ba <HAL_TIM_PWM_Start_DMA+0x4e>
 800695e:	2202      	movs	r2, #2
 8006960:	f884 203f 	strb.w	r2, [r4, #63]	; 0x3f
 8006964:	e7a9      	b.n	80068ba <HAL_TIM_PWM_Start_DMA+0x4e>
 8006966:	2202      	movs	r2, #2
 8006968:	f884 2040 	strb.w	r2, [r4, #64]	; 0x40
 800696c:	e7a5      	b.n	80068ba <HAL_TIM_PWM_Start_DMA+0x4e>
 800696e:	6a62      	ldr	r2, [r4, #36]	; 0x24
 8006970:	4951      	ldr	r1, [pc, #324]	; (8006ab8 <HAL_TIM_PWM_Start_DMA+0x24c>)
 8006972:	63d1      	str	r1, [r2, #60]	; 0x3c
 8006974:	6a62      	ldr	r2, [r4, #36]	; 0x24
 8006976:	4951      	ldr	r1, [pc, #324]	; (8006abc <HAL_TIM_PWM_Start_DMA+0x250>)
 8006978:	6411      	str	r1, [r2, #64]	; 0x40
 800697a:	6a62      	ldr	r2, [r4, #36]	; 0x24
 800697c:	4950      	ldr	r1, [pc, #320]	; (8006ac0 <HAL_TIM_PWM_Start_DMA+0x254>)
 800697e:	64d1      	str	r1, [r2, #76]	; 0x4c
 8006980:	6822      	ldr	r2, [r4, #0]
 8006982:	3234      	adds	r2, #52	; 0x34
 8006984:	4631      	mov	r1, r6
 8006986:	6a60      	ldr	r0, [r4, #36]	; 0x24
 8006988:	f7ff f83c 	bl	8005a04 <HAL_DMA_Start_IT>
 800698c:	2800      	cmp	r0, #0
 800698e:	f040 8089 	bne.w	8006aa4 <HAL_TIM_PWM_Start_DMA+0x238>
 8006992:	6822      	ldr	r2, [r4, #0]
 8006994:	68d3      	ldr	r3, [r2, #12]
 8006996:	f443 7300 	orr.w	r3, r3, #512	; 0x200
 800699a:	60d3      	str	r3, [r2, #12]
 800699c:	2201      	movs	r2, #1
 800699e:	4629      	mov	r1, r5
 80069a0:	6820      	ldr	r0, [r4, #0]
 80069a2:	f7ff ff53 	bl	800684c <TIM_CCxChannelCmd>
 80069a6:	6823      	ldr	r3, [r4, #0]
 80069a8:	4a46      	ldr	r2, [pc, #280]	; (8006ac4 <HAL_TIM_PWM_Start_DMA+0x258>)
 80069aa:	4293      	cmp	r3, r2
 80069ac:	d060      	beq.n	8006a70 <HAL_TIM_PWM_Start_DMA+0x204>
 80069ae:	6823      	ldr	r3, [r4, #0]
 80069b0:	4a44      	ldr	r2, [pc, #272]	; (8006ac4 <HAL_TIM_PWM_Start_DMA+0x258>)
 80069b2:	4293      	cmp	r3, r2
 80069b4:	d061      	beq.n	8006a7a <HAL_TIM_PWM_Start_DMA+0x20e>
 80069b6:	f1b3 4f80 	cmp.w	r3, #1073741824	; 0x40000000
 80069ba:	d05e      	beq.n	8006a7a <HAL_TIM_PWM_Start_DMA+0x20e>
 80069bc:	f5a2 427c 	sub.w	r2, r2, #64512	; 0xfc00
 80069c0:	4293      	cmp	r3, r2
 80069c2:	d05a      	beq.n	8006a7a <HAL_TIM_PWM_Start_DMA+0x20e>
 80069c4:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 80069c8:	4293      	cmp	r3, r2
 80069ca:	d056      	beq.n	8006a7a <HAL_TIM_PWM_Start_DMA+0x20e>
 80069cc:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 80069d0:	4293      	cmp	r3, r2
 80069d2:	d052      	beq.n	8006a7a <HAL_TIM_PWM_Start_DMA+0x20e>
 80069d4:	f502 329a 	add.w	r2, r2, #78848	; 0x13400
 80069d8:	4293      	cmp	r3, r2
 80069da:	d04e      	beq.n	8006a7a <HAL_TIM_PWM_Start_DMA+0x20e>
 80069dc:	681a      	ldr	r2, [r3, #0]
 80069de:	f042 0201 	orr.w	r2, r2, #1
 80069e2:	601a      	str	r2, [r3, #0]
 80069e4:	2000      	movs	r0, #0
 80069e6:	e056      	b.n	8006a96 <HAL_TIM_PWM_Start_DMA+0x22a>
 80069e8:	6aa2      	ldr	r2, [r4, #40]	; 0x28
 80069ea:	4933      	ldr	r1, [pc, #204]	; (8006ab8 <HAL_TIM_PWM_Start_DMA+0x24c>)
 80069ec:	63d1      	str	r1, [r2, #60]	; 0x3c
 80069ee:	6aa2      	ldr	r2, [r4, #40]	; 0x28
 80069f0:	4932      	ldr	r1, [pc, #200]	; (8006abc <HAL_TIM_PWM_Start_DMA+0x250>)
 80069f2:	6411      	str	r1, [r2, #64]	; 0x40
 80069f4:	6aa2      	ldr	r2, [r4, #40]	; 0x28
 80069f6:	4932      	ldr	r1, [pc, #200]	; (8006ac0 <HAL_TIM_PWM_Start_DMA+0x254>)
 80069f8:	64d1      	str	r1, [r2, #76]	; 0x4c
 80069fa:	6822      	ldr	r2, [r4, #0]
 80069fc:	3238      	adds	r2, #56	; 0x38
 80069fe:	4631      	mov	r1, r6
 8006a00:	6aa0      	ldr	r0, [r4, #40]	; 0x28
 8006a02:	f7fe ffff 	bl	8005a04 <HAL_DMA_Start_IT>
 8006a06:	2800      	cmp	r0, #0
 8006a08:	d14e      	bne.n	8006aa8 <HAL_TIM_PWM_Start_DMA+0x23c>
 8006a0a:	6822      	ldr	r2, [r4, #0]
 8006a0c:	68d3      	ldr	r3, [r2, #12]
 8006a0e:	f443 6380 	orr.w	r3, r3, #1024	; 0x400
 8006a12:	60d3      	str	r3, [r2, #12]
 8006a14:	e7c2      	b.n	800699c <HAL_TIM_PWM_Start_DMA+0x130>
 8006a16:	6ae2      	ldr	r2, [r4, #44]	; 0x2c
 8006a18:	4927      	ldr	r1, [pc, #156]	; (8006ab8 <HAL_TIM_PWM_Start_DMA+0x24c>)
 8006a1a:	63d1      	str	r1, [r2, #60]	; 0x3c
 8006a1c:	6ae2      	ldr	r2, [r4, #44]	; 0x2c
 8006a1e:	4927      	ldr	r1, [pc, #156]	; (8006abc <HAL_TIM_PWM_Start_DMA+0x250>)
 8006a20:	6411      	str	r1, [r2, #64]	; 0x40
 8006a22:	6ae2      	ldr	r2, [r4, #44]	; 0x2c
 8006a24:	4926      	ldr	r1, [pc, #152]	; (8006ac0 <HAL_TIM_PWM_Start_DMA+0x254>)
 8006a26:	64d1      	str	r1, [r2, #76]	; 0x4c
 8006a28:	6822      	ldr	r2, [r4, #0]
 8006a2a:	323c      	adds	r2, #60	; 0x3c
 8006a2c:	4631      	mov	r1, r6
 8006a2e:	6ae0      	ldr	r0, [r4, #44]	; 0x2c
 8006a30:	f7fe ffe8 	bl	8005a04 <HAL_DMA_Start_IT>
 8006a34:	2800      	cmp	r0, #0
 8006a36:	d139      	bne.n	8006aac <HAL_TIM_PWM_Start_DMA+0x240>
 8006a38:	6822      	ldr	r2, [r4, #0]
 8006a3a:	68d3      	ldr	r3, [r2, #12]
 8006a3c:	f443 6300 	orr.w	r3, r3, #2048	; 0x800
 8006a40:	60d3      	str	r3, [r2, #12]
 8006a42:	e7ab      	b.n	800699c <HAL_TIM_PWM_Start_DMA+0x130>
 8006a44:	6b22      	ldr	r2, [r4, #48]	; 0x30
 8006a46:	491c      	ldr	r1, [pc, #112]	; (8006ab8 <HAL_TIM_PWM_Start_DMA+0x24c>)
 8006a48:	63d1      	str	r1, [r2, #60]	; 0x3c
 8006a4a:	6b22      	ldr	r2, [r4, #48]	; 0x30
 8006a4c:	491b      	ldr	r1, [pc, #108]	; (8006abc <HAL_TIM_PWM_Start_DMA+0x250>)
 8006a4e:	6411      	str	r1, [r2, #64]	; 0x40
 8006a50:	6b22      	ldr	r2, [r4, #48]	; 0x30
 8006a52:	491b      	ldr	r1, [pc, #108]	; (8006ac0 <HAL_TIM_PWM_Start_DMA+0x254>)
 8006a54:	64d1      	str	r1, [r2, #76]	; 0x4c
 8006a56:	6822      	ldr	r2, [r4, #0]
 8006a58:	3240      	adds	r2, #64	; 0x40
 8006a5a:	4631      	mov	r1, r6
 8006a5c:	6b20      	ldr	r0, [r4, #48]	; 0x30
 8006a5e:	f7fe ffd1 	bl	8005a04 <HAL_DMA_Start_IT>
 8006a62:	bb28      	cbnz	r0, 8006ab0 <HAL_TIM_PWM_Start_DMA+0x244>
 8006a64:	6822      	ldr	r2, [r4, #0]
 8006a66:	68d3      	ldr	r3, [r2, #12]
 8006a68:	f443 5380 	orr.w	r3, r3, #4096	; 0x1000
 8006a6c:	60d3      	str	r3, [r2, #12]
 8006a6e:	e795      	b.n	800699c <HAL_TIM_PWM_Start_DMA+0x130>
 8006a70:	6c5a      	ldr	r2, [r3, #68]	; 0x44
 8006a72:	f442 4200 	orr.w	r2, r2, #32768	; 0x8000
 8006a76:	645a      	str	r2, [r3, #68]	; 0x44
 8006a78:	e799      	b.n	80069ae <HAL_TIM_PWM_Start_DMA+0x142>
 8006a7a:	689a      	ldr	r2, [r3, #8]
 8006a7c:	f002 0207 	and.w	r2, r2, #7
 8006a80:	2a06      	cmp	r2, #6
 8006a82:	d017      	beq.n	8006ab4 <HAL_TIM_PWM_Start_DMA+0x248>
 8006a84:	681a      	ldr	r2, [r3, #0]
 8006a86:	f042 0201 	orr.w	r2, r2, #1
 8006a8a:	601a      	str	r2, [r3, #0]
 8006a8c:	2000      	movs	r0, #0
 8006a8e:	e002      	b.n	8006a96 <HAL_TIM_PWM_Start_DMA+0x22a>
 8006a90:	2002      	movs	r0, #2
 8006a92:	e000      	b.n	8006a96 <HAL_TIM_PWM_Start_DMA+0x22a>
 8006a94:	2001      	movs	r0, #1
 8006a96:	bd70      	pop	{r4, r5, r6, pc}
 8006a98:	2001      	movs	r0, #1
 8006a9a:	e7fc      	b.n	8006a96 <HAL_TIM_PWM_Start_DMA+0x22a>
 8006a9c:	2001      	movs	r0, #1
 8006a9e:	e7fa      	b.n	8006a96 <HAL_TIM_PWM_Start_DMA+0x22a>
 8006aa0:	2001      	movs	r0, #1
 8006aa2:	e7f8      	b.n	8006a96 <HAL_TIM_PWM_Start_DMA+0x22a>
 8006aa4:	2001      	movs	r0, #1
 8006aa6:	e7f6      	b.n	8006a96 <HAL_TIM_PWM_Start_DMA+0x22a>
 8006aa8:	2001      	movs	r0, #1
 8006aaa:	e7f4      	b.n	8006a96 <HAL_TIM_PWM_Start_DMA+0x22a>
 8006aac:	2001      	movs	r0, #1
 8006aae:	e7f2      	b.n	8006a96 <HAL_TIM_PWM_Start_DMA+0x22a>
 8006ab0:	2001      	movs	r0, #1
 8006ab2:	e7f0      	b.n	8006a96 <HAL_TIM_PWM_Start_DMA+0x22a>
 8006ab4:	2000      	movs	r0, #0
 8006ab6:	e7ee      	b.n	8006a96 <HAL_TIM_PWM_Start_DMA+0x22a>
 8006ab8:	080061c5 	.word	0x080061c5
 8006abc:	08006237 	.word	0x08006237
 8006ac0:	080063d7 	.word	0x080063d7
 8006ac4:	40010000 	.word	0x40010000

08006ac8 <HAL_TIM_IC_Start_IT>:
 8006ac8:	b510      	push	{r4, lr}
 8006aca:	4604      	mov	r4, r0
 8006acc:	460b      	mov	r3, r1
 8006ace:	bb09      	cbnz	r1, 8006b14 <HAL_TIM_IC_Start_IT+0x4c>
 8006ad0:	f890 003e 	ldrb.w	r0, [r0, #62]	; 0x3e
 8006ad4:	b2c0      	uxtb	r0, r0
 8006ad6:	bb6b      	cbnz	r3, 8006b34 <HAL_TIM_IC_Start_IT+0x6c>
 8006ad8:	f894 2042 	ldrb.w	r2, [r4, #66]	; 0x42
 8006adc:	b2d2      	uxtb	r2, r2
 8006ade:	2801      	cmp	r0, #1
 8006ae0:	f040 809c 	bne.w	8006c1c <HAL_TIM_IC_Start_IT+0x154>
 8006ae4:	2a01      	cmp	r2, #1
 8006ae6:	f040 809a 	bne.w	8006c1e <HAL_TIM_IC_Start_IT+0x156>
 8006aea:	bb9b      	cbnz	r3, 8006b54 <HAL_TIM_IC_Start_IT+0x8c>
 8006aec:	2102      	movs	r1, #2
 8006aee:	f884 103e 	strb.w	r1, [r4, #62]	; 0x3e
 8006af2:	2b00      	cmp	r3, #0
 8006af4:	d13e      	bne.n	8006b74 <HAL_TIM_IC_Start_IT+0xac>
 8006af6:	2102      	movs	r1, #2
 8006af8:	f884 1042 	strb.w	r1, [r4, #66]	; 0x42
 8006afc:	2b0c      	cmp	r3, #12
 8006afe:	f200 808f 	bhi.w	8006c20 <HAL_TIM_IC_Start_IT+0x158>
 8006b02:	e8df f003 	tbb	[pc, r3]
 8006b06:	8d47      	.short	0x8d47
 8006b08:	8d6e8d8d 	.word	0x8d6e8d8d
 8006b0c:	8d748d8d 	.word	0x8d748d8d
 8006b10:	8d8d      	.short	0x8d8d
 8006b12:	7a          	.byte	0x7a
 8006b13:	00          	.byte	0x00
 8006b14:	2904      	cmp	r1, #4
 8006b16:	d005      	beq.n	8006b24 <HAL_TIM_IC_Start_IT+0x5c>
 8006b18:	2908      	cmp	r1, #8
 8006b1a:	d007      	beq.n	8006b2c <HAL_TIM_IC_Start_IT+0x64>
 8006b1c:	f890 0041 	ldrb.w	r0, [r0, #65]	; 0x41
 8006b20:	b2c0      	uxtb	r0, r0
 8006b22:	e7d8      	b.n	8006ad6 <HAL_TIM_IC_Start_IT+0xe>
 8006b24:	f890 003f 	ldrb.w	r0, [r0, #63]	; 0x3f
 8006b28:	b2c0      	uxtb	r0, r0
 8006b2a:	e7d4      	b.n	8006ad6 <HAL_TIM_IC_Start_IT+0xe>
 8006b2c:	f890 0040 	ldrb.w	r0, [r0, #64]	; 0x40
 8006b30:	b2c0      	uxtb	r0, r0
 8006b32:	e7d0      	b.n	8006ad6 <HAL_TIM_IC_Start_IT+0xe>
 8006b34:	2b04      	cmp	r3, #4
 8006b36:	d005      	beq.n	8006b44 <HAL_TIM_IC_Start_IT+0x7c>
 8006b38:	2b08      	cmp	r3, #8
 8006b3a:	d007      	beq.n	8006b4c <HAL_TIM_IC_Start_IT+0x84>
 8006b3c:	f894 2045 	ldrb.w	r2, [r4, #69]	; 0x45
 8006b40:	b2d2      	uxtb	r2, r2
 8006b42:	e7cc      	b.n	8006ade <HAL_TIM_IC_Start_IT+0x16>
 8006b44:	f894 2043 	ldrb.w	r2, [r4, #67]	; 0x43
 8006b48:	b2d2      	uxtb	r2, r2
 8006b4a:	e7c8      	b.n	8006ade <HAL_TIM_IC_Start_IT+0x16>
 8006b4c:	f894 2044 	ldrb.w	r2, [r4, #68]	; 0x44
 8006b50:	b2d2      	uxtb	r2, r2
 8006b52:	e7c4      	b.n	8006ade <HAL_TIM_IC_Start_IT+0x16>
 8006b54:	2b04      	cmp	r3, #4
 8006b56:	d005      	beq.n	8006b64 <HAL_TIM_IC_Start_IT+0x9c>
 8006b58:	2b08      	cmp	r3, #8
 8006b5a:	d007      	beq.n	8006b6c <HAL_TIM_IC_Start_IT+0xa4>
 8006b5c:	2102      	movs	r1, #2
 8006b5e:	f884 1041 	strb.w	r1, [r4, #65]	; 0x41
 8006b62:	e7c6      	b.n	8006af2 <HAL_TIM_IC_Start_IT+0x2a>
 8006b64:	2102      	movs	r1, #2
 8006b66:	f884 103f 	strb.w	r1, [r4, #63]	; 0x3f
 8006b6a:	e7c2      	b.n	8006af2 <HAL_TIM_IC_Start_IT+0x2a>
 8006b6c:	2102      	movs	r1, #2
 8006b6e:	f884 1040 	strb.w	r1, [r4, #64]	; 0x40
 8006b72:	e7be      	b.n	8006af2 <HAL_TIM_IC_Start_IT+0x2a>
 8006b74:	2b04      	cmp	r3, #4
 8006b76:	d005      	beq.n	8006b84 <HAL_TIM_IC_Start_IT+0xbc>
 8006b78:	2b08      	cmp	r3, #8
 8006b7a:	d007      	beq.n	8006b8c <HAL_TIM_IC_Start_IT+0xc4>
 8006b7c:	2102      	movs	r1, #2
 8006b7e:	f884 1045 	strb.w	r1, [r4, #69]	; 0x45
 8006b82:	e7bb      	b.n	8006afc <HAL_TIM_IC_Start_IT+0x34>
 8006b84:	2102      	movs	r1, #2
 8006b86:	f884 1043 	strb.w	r1, [r4, #67]	; 0x43
 8006b8a:	e7b7      	b.n	8006afc <HAL_TIM_IC_Start_IT+0x34>
 8006b8c:	2102      	movs	r1, #2
 8006b8e:	f884 1044 	strb.w	r1, [r4, #68]	; 0x44
 8006b92:	e7b3      	b.n	8006afc <HAL_TIM_IC_Start_IT+0x34>
 8006b94:	6821      	ldr	r1, [r4, #0]
 8006b96:	68ca      	ldr	r2, [r1, #12]
 8006b98:	f042 0202 	orr.w	r2, r2, #2
 8006b9c:	60ca      	str	r2, [r1, #12]
 8006b9e:	2201      	movs	r2, #1
 8006ba0:	4619      	mov	r1, r3
 8006ba2:	6820      	ldr	r0, [r4, #0]
 8006ba4:	f7ff fe52 	bl	800684c <TIM_CCxChannelCmd>
 8006ba8:	6823      	ldr	r3, [r4, #0]
 8006baa:	4a1f      	ldr	r2, [pc, #124]	; (8006c28 <HAL_TIM_IC_Start_IT+0x160>)
 8006bac:	4293      	cmp	r3, r2
 8006bae:	d02a      	beq.n	8006c06 <HAL_TIM_IC_Start_IT+0x13e>
 8006bb0:	f1b3 4f80 	cmp.w	r3, #1073741824	; 0x40000000
 8006bb4:	d027      	beq.n	8006c06 <HAL_TIM_IC_Start_IT+0x13e>
 8006bb6:	f5a2 427c 	sub.w	r2, r2, #64512	; 0xfc00
 8006bba:	4293      	cmp	r3, r2
 8006bbc:	d023      	beq.n	8006c06 <HAL_TIM_IC_Start_IT+0x13e>
 8006bbe:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 8006bc2:	4293      	cmp	r3, r2
 8006bc4:	d01f      	beq.n	8006c06 <HAL_TIM_IC_Start_IT+0x13e>
 8006bc6:	f502 6280 	add.w	r2, r2, #1024	; 0x400
 8006bca:	4293      	cmp	r3, r2
 8006bcc:	d01b      	beq.n	8006c06 <HAL_TIM_IC_Start_IT+0x13e>
 8006bce:	f502 329a 	add.w	r2, r2, #78848	; 0x13400
 8006bd2:	4293      	cmp	r3, r2
 8006bd4:	d017      	beq.n	8006c06 <HAL_TIM_IC_Start_IT+0x13e>
 8006bd6:	681a      	ldr	r2, [r3, #0]
 8006bd8:	f042 0201 	orr.w	r2, r2, #1
 8006bdc:	601a      	str	r2, [r3, #0]
 8006bde:	2000      	movs	r0, #0
 8006be0:	e01d      	b.n	8006c1e <HAL_TIM_IC_Start_IT+0x156>
 8006be2:	6821      	ldr	r1, [r4, #0]
 8006be4:	68ca      	ldr	r2, [r1, #12]
 8006be6:	f042 0204 	orr.w	r2, r2, #4
 8006bea:	60ca      	str	r2, [r1, #12]
 8006bec:	e7d7      	b.n	8006b9e <HAL_TIM_IC_Start_IT+0xd6>
 8006bee:	6821      	ldr	r1, [r4, #0]
 8006bf0:	68ca      	ldr	r2, [r1, #12]
 8006bf2:	f042 0208 	orr.w	r2, r2, #8
 8006bf6:	60ca      	str	r2, [r1, #12]
 8006bf8:	e7d1      	b.n	8006b9e <HAL_TIM_IC_Start_IT+0xd6>
 8006bfa:	6821      	ldr	r1, [r4, #0]
 8006bfc:	68ca      	ldr	r2, [r1, #12]
 8006bfe:	f042 0210 	orr.w	r2, r2, #16
 8006c02:	60ca      	str	r2, [r1, #12]
 8006c04:	e7cb      	b.n	8006b9e <HAL_TIM_IC_Start_IT+0xd6>
 8006c06:	689a      	ldr	r2, [r3, #8]
 8006c08:	f002 0207 	and.w	r2, r2, #7
 8006c0c:	2a06      	cmp	r2, #6
 8006c0e:	d009      	beq.n	8006c24 <HAL_TIM_IC_Start_IT+0x15c>
 8006c10:	681a      	ldr	r2, [r3, #0]
 8006c12:	f042 0201 	orr.w	r2, r2, #1
 8006c16:	601a      	str	r2, [r3, #0]
 8006c18:	2000      	movs	r0, #0
 8006c1a:	e000      	b.n	8006c1e <HAL_TIM_IC_Start_IT+0x156>
 8006c1c:	2001      	movs	r0, #1
 8006c1e:	bd10      	pop	{r4, pc}
 8006c20:	4610      	mov	r0, r2
 8006c22:	e7fc      	b.n	8006c1e <HAL_TIM_IC_Start_IT+0x156>
 8006c24:	2000      	movs	r0, #0
 8006c26:	e7fa      	b.n	8006c1e <HAL_TIM_IC_Start_IT+0x156>
 8006c28:	40010000 	.word	0x40010000

08006c2c <HAL_TIMEx_CommutCallback>:
 8006c2c:	4770      	bx	lr

08006c2e <HAL_TIMEx_BreakCallback>:
 8006c2e:	4770      	bx	lr

08006c30 <HAL_NVIC_SetPriorityGrouping>:
 8006c30:	4a07      	ldr	r2, [pc, #28]	; (8006c50 <HAL_NVIC_SetPriorityGrouping+0x20>)
 8006c32:	68d3      	ldr	r3, [r2, #12]
 8006c34:	f423 63e0 	bic.w	r3, r3, #1792	; 0x700
 8006c38:	041b      	lsls	r3, r3, #16
 8006c3a:	0c1b      	lsrs	r3, r3, #16
 8006c3c:	0200      	lsls	r0, r0, #8
 8006c3e:	f400 60e0 	and.w	r0, r0, #1792	; 0x700
 8006c42:	4303      	orrs	r3, r0
 8006c44:	f043 63bf 	orr.w	r3, r3, #100139008	; 0x5f80000
 8006c48:	f443 3300 	orr.w	r3, r3, #131072	; 0x20000
 8006c4c:	60d3      	str	r3, [r2, #12]
 8006c4e:	4770      	bx	lr
 8006c50:	e000ed00 	.word	0xe000ed00

08006c54 <HAL_NVIC_SetPriority>:
 8006c54:	b500      	push	{lr}
 8006c56:	4b19      	ldr	r3, [pc, #100]	; (8006cbc <HAL_NVIC_SetPriority+0x68>)
 8006c58:	68db      	ldr	r3, [r3, #12]
 8006c5a:	f3c3 2302 	ubfx	r3, r3, #8, #3
 8006c5e:	f1c3 0c07 	rsb	ip, r3, #7
 8006c62:	f1bc 0f04 	cmp.w	ip, #4
 8006c66:	bf28      	it	cs
 8006c68:	f04f 0c04 	movcs.w	ip, #4
 8006c6c:	f103 0e04 	add.w	lr, r3, #4
 8006c70:	f1be 0f06 	cmp.w	lr, #6
 8006c74:	d918      	bls.n	8006ca8 <HAL_NVIC_SetPriority+0x54>
 8006c76:	3b03      	subs	r3, #3
 8006c78:	f04f 3eff 	mov.w	lr, #4294967295
 8006c7c:	fa0e fc0c 	lsl.w	ip, lr, ip
 8006c80:	ea21 010c 	bic.w	r1, r1, ip
 8006c84:	4099      	lsls	r1, r3
 8006c86:	fa0e f303 	lsl.w	r3, lr, r3
 8006c8a:	ea22 0303 	bic.w	r3, r2, r3
 8006c8e:	4319      	orrs	r1, r3
 8006c90:	2800      	cmp	r0, #0
 8006c92:	db0b      	blt.n	8006cac <HAL_NVIC_SetPriority+0x58>
 8006c94:	0109      	lsls	r1, r1, #4
 8006c96:	b2c9      	uxtb	r1, r1
 8006c98:	f100 4060 	add.w	r0, r0, #3758096384	; 0xe0000000
 8006c9c:	f500 4061 	add.w	r0, r0, #57600	; 0xe100
 8006ca0:	f880 1300 	strb.w	r1, [r0, #768]	; 0x300
 8006ca4:	f85d fb04 	ldr.w	pc, [sp], #4
 8006ca8:	2300      	movs	r3, #0
 8006caa:	e7e5      	b.n	8006c78 <HAL_NVIC_SetPriority+0x24>
 8006cac:	f000 000f 	and.w	r0, r0, #15
 8006cb0:	0109      	lsls	r1, r1, #4
 8006cb2:	b2c9      	uxtb	r1, r1
 8006cb4:	4b02      	ldr	r3, [pc, #8]	; (8006cc0 <HAL_NVIC_SetPriority+0x6c>)
 8006cb6:	5419      	strb	r1, [r3, r0]
 8006cb8:	e7f4      	b.n	8006ca4 <HAL_NVIC_SetPriority+0x50>
 8006cba:	bf00      	nop
 8006cbc:	e000ed00 	.word	0xe000ed00
 8006cc0:	e000ed14 	.word	0xe000ed14

08006cc4 <HAL_NVIC_EnableIRQ>:
 8006cc4:	2800      	cmp	r0, #0
 8006cc6:	db07      	blt.n	8006cd8 <HAL_NVIC_EnableIRQ+0x14>
 8006cc8:	f000 021f 	and.w	r2, r0, #31
 8006ccc:	0940      	lsrs	r0, r0, #5
 8006cce:	2301      	movs	r3, #1
 8006cd0:	4093      	lsls	r3, r2
 8006cd2:	4a02      	ldr	r2, [pc, #8]	; (8006cdc <HAL_NVIC_EnableIRQ+0x18>)
 8006cd4:	f842 3020 	str.w	r3, [r2, r0, lsl #2]
 8006cd8:	4770      	bx	lr
 8006cda:	bf00      	nop
 8006cdc:	e000e100 	.word	0xe000e100

08006ce0 <HAL_NVIC_DisableIRQ>:
 8006ce0:	2800      	cmp	r0, #0
 8006ce2:	db0c      	blt.n	8006cfe <HAL_NVIC_DisableIRQ+0x1e>
 8006ce4:	f000 021f 	and.w	r2, r0, #31
 8006ce8:	0940      	lsrs	r0, r0, #5
 8006cea:	2301      	movs	r3, #1
 8006cec:	4093      	lsls	r3, r2
 8006cee:	3020      	adds	r0, #32
 8006cf0:	4a03      	ldr	r2, [pc, #12]	; (8006d00 <HAL_NVIC_DisableIRQ+0x20>)
 8006cf2:	f842 3020 	str.w	r3, [r2, r0, lsl #2]
 8006cf6:	f3bf 8f4f 	dsb	sy
 8006cfa:	f3bf 8f6f 	isb	sy
 8006cfe:	4770      	bx	lr
 8006d00:	e000e100 	.word	0xe000e100

08006d04 <HAL_SYSTICK_Config>:
 8006d04:	3801      	subs	r0, #1
 8006d06:	f1b0 7f80 	cmp.w	r0, #16777216	; 0x1000000
 8006d0a:	d20b      	bcs.n	8006d24 <HAL_SYSTICK_Config+0x20>
 8006d0c:	f04f 23e0 	mov.w	r3, #3758153728	; 0xe000e000
 8006d10:	6158      	str	r0, [r3, #20]
 8006d12:	4a05      	ldr	r2, [pc, #20]	; (8006d28 <HAL_SYSTICK_Config+0x24>)
 8006d14:	21f0      	movs	r1, #240	; 0xf0
 8006d16:	f882 1023 	strb.w	r1, [r2, #35]	; 0x23
 8006d1a:	2000      	movs	r0, #0
 8006d1c:	6198      	str	r0, [r3, #24]
 8006d1e:	2207      	movs	r2, #7
 8006d20:	611a      	str	r2, [r3, #16]
 8006d22:	4770      	bx	lr
 8006d24:	2001      	movs	r0, #1
 8006d26:	4770      	bx	lr
 8006d28:	e000ed00 	.word	0xe000ed00

08006d2c <HAL_InitTick>:
 8006d2c:	b510      	push	{r4, lr}
 8006d2e:	4604      	mov	r4, r0
 8006d30:	4b0e      	ldr	r3, [pc, #56]	; (8006d6c <HAL_InitTick+0x40>)
 8006d32:	7818      	ldrb	r0, [r3, #0]
 8006d34:	f44f 737a 	mov.w	r3, #1000	; 0x3e8
 8006d38:	fbb3 f3f0 	udiv	r3, r3, r0
 8006d3c:	4a0c      	ldr	r2, [pc, #48]	; (8006d70 <HAL_InitTick+0x44>)
 8006d3e:	6810      	ldr	r0, [r2, #0]
 8006d40:	fbb0 f0f3 	udiv	r0, r0, r3
 8006d44:	f7ff ffde 	bl	8006d04 <HAL_SYSTICK_Config>
 8006d48:	b968      	cbnz	r0, 8006d66 <HAL_InitTick+0x3a>
 8006d4a:	2c0f      	cmp	r4, #15
 8006d4c:	d901      	bls.n	8006d52 <HAL_InitTick+0x26>
 8006d4e:	2001      	movs	r0, #1
 8006d50:	e00a      	b.n	8006d68 <HAL_InitTick+0x3c>
 8006d52:	2200      	movs	r2, #0
 8006d54:	4621      	mov	r1, r4
 8006d56:	f04f 30ff 	mov.w	r0, #4294967295
 8006d5a:	f7ff ff7b 	bl	8006c54 <HAL_NVIC_SetPriority>
 8006d5e:	4b05      	ldr	r3, [pc, #20]	; (8006d74 <HAL_InitTick+0x48>)
 8006d60:	601c      	str	r4, [r3, #0]
 8006d62:	2000      	movs	r0, #0
 8006d64:	e000      	b.n	8006d68 <HAL_InitTick+0x3c>
 8006d66:	2001      	movs	r0, #1
 8006d68:	bd10      	pop	{r4, pc}
 8006d6a:	bf00      	nop
 8006d6c:	20000044 	.word	0x20000044
 8006d70:	2000004c 	.word	0x2000004c
 8006d74:	20000048 	.word	0x20000048

08006d78 <HAL_Init>:
 8006d78:	b508      	push	{r3, lr}
 8006d7a:	4b0b      	ldr	r3, [pc, #44]	; (8006da8 <HAL_Init+0x30>)
 8006d7c:	681a      	ldr	r2, [r3, #0]
 8006d7e:	f442 7200 	orr.w	r2, r2, #512	; 0x200
 8006d82:	601a      	str	r2, [r3, #0]
 8006d84:	681a      	ldr	r2, [r3, #0]
 8006d86:	f442 6280 	orr.w	r2, r2, #1024	; 0x400
 8006d8a:	601a      	str	r2, [r3, #0]
 8006d8c:	681a      	ldr	r2, [r3, #0]
 8006d8e:	f442 7280 	orr.w	r2, r2, #256	; 0x100
 8006d92:	601a      	str	r2, [r3, #0]
 8006d94:	2003      	movs	r0, #3
 8006d96:	f7ff ff4b 	bl	8006c30 <HAL_NVIC_SetPriorityGrouping>
 8006d9a:	2003      	movs	r0, #3
 8006d9c:	f7ff ffc6 	bl	8006d2c <HAL_InitTick>
 8006da0:	f7fc f97e 	bl	80030a0 <HAL_MspInit>
 8006da4:	2000      	movs	r0, #0
 8006da6:	bd08      	pop	{r3, pc}
 8006da8:	40023c00 	.word	0x40023c00

08006dac <HAL_IncTick>:
 8006dac:	4a03      	ldr	r2, [pc, #12]	; (8006dbc <HAL_IncTick+0x10>)
 8006dae:	6811      	ldr	r1, [r2, #0]
 8006db0:	4b03      	ldr	r3, [pc, #12]	; (8006dc0 <HAL_IncTick+0x14>)
 8006db2:	781b      	ldrb	r3, [r3, #0]
 8006db4:	440b      	add	r3, r1
 8006db6:	6013      	str	r3, [r2, #0]
 8006db8:	4770      	bx	lr
 8006dba:	bf00      	nop
 8006dbc:	2000089c 	.word	0x2000089c
 8006dc0:	20000044 	.word	0x20000044

08006dc4 <HAL_GetTick>:
 8006dc4:	4b01      	ldr	r3, [pc, #4]	; (8006dcc <HAL_GetTick+0x8>)
 8006dc6:	6818      	ldr	r0, [r3, #0]
 8006dc8:	4770      	bx	lr
 8006dca:	bf00      	nop
 8006dcc:	2000089c 	.word	0x2000089c

08006dd0 <HAL_Delay>:
 8006dd0:	b538      	push	{r3, r4, r5, lr}
 8006dd2:	4604      	mov	r4, r0
 8006dd4:	f7ff fff6 	bl	8006dc4 <HAL_GetTick>
 8006dd8:	4605      	mov	r5, r0
 8006dda:	f1b4 3fff 	cmp.w	r4, #4294967295
 8006dde:	d002      	beq.n	8006de6 <HAL_Delay+0x16>
 8006de0:	4b04      	ldr	r3, [pc, #16]	; (8006df4 <HAL_Delay+0x24>)
 8006de2:	781b      	ldrb	r3, [r3, #0]
 8006de4:	441c      	add	r4, r3
 8006de6:	f7ff ffed 	bl	8006dc4 <HAL_GetTick>
 8006dea:	1b40      	subs	r0, r0, r5
 8006dec:	42a0      	cmp	r0, r4
 8006dee:	d3fa      	bcc.n	8006de6 <HAL_Delay+0x16>
 8006df0:	bd38      	pop	{r3, r4, r5, pc}
 8006df2:	bf00      	nop
 8006df4:	20000044 	.word	0x20000044

08006df8 <HAL_EXTI_SetConfigLine>:
 8006df8:	2800      	cmp	r0, #0
 8006dfa:	d060      	beq.n	8006ebe <HAL_EXTI_SetConfigLine+0xc6>
 8006dfc:	2900      	cmp	r1, #0
 8006dfe:	d060      	beq.n	8006ec2 <HAL_EXTI_SetConfigLine+0xca>
 8006e00:	b470      	push	{r4, r5, r6}
 8006e02:	680b      	ldr	r3, [r1, #0]
 8006e04:	6003      	str	r3, [r0, #0]
 8006e06:	f003 021f 	and.w	r2, r3, #31
 8006e0a:	2001      	movs	r0, #1
 8006e0c:	4090      	lsls	r0, r2
 8006e0e:	f013 7f00 	tst.w	r3, #33554432	; 0x2000000
 8006e12:	d015      	beq.n	8006e40 <HAL_EXTI_SetConfigLine+0x48>
 8006e14:	688c      	ldr	r4, [r1, #8]
 8006e16:	f014 0f01 	tst.w	r4, #1
 8006e1a:	d024      	beq.n	8006e66 <HAL_EXTI_SetConfigLine+0x6e>
 8006e1c:	4d2a      	ldr	r5, [pc, #168]	; (8006ec8 <HAL_EXTI_SetConfigLine+0xd0>)
 8006e1e:	68ac      	ldr	r4, [r5, #8]
 8006e20:	4304      	orrs	r4, r0
 8006e22:	60ac      	str	r4, [r5, #8]
 8006e24:	688c      	ldr	r4, [r1, #8]
 8006e26:	f014 0f02 	tst.w	r4, #2
 8006e2a:	d022      	beq.n	8006e72 <HAL_EXTI_SetConfigLine+0x7a>
 8006e2c:	4d26      	ldr	r5, [pc, #152]	; (8006ec8 <HAL_EXTI_SetConfigLine+0xd0>)
 8006e2e:	68ec      	ldr	r4, [r5, #12]
 8006e30:	4304      	orrs	r4, r0
 8006e32:	60ec      	str	r4, [r5, #12]
 8006e34:	680c      	ldr	r4, [r1, #0]
 8006e36:	f004 6cc0 	and.w	ip, r4, #100663296	; 0x6000000
 8006e3a:	f1bc 6fc0 	cmp.w	ip, #100663296	; 0x6000000
 8006e3e:	d01e      	beq.n	8006e7e <HAL_EXTI_SetConfigLine+0x86>
 8006e40:	684b      	ldr	r3, [r1, #4]
 8006e42:	f013 0f01 	tst.w	r3, #1
 8006e46:	d02d      	beq.n	8006ea4 <HAL_EXTI_SetConfigLine+0xac>
 8006e48:	4a1f      	ldr	r2, [pc, #124]	; (8006ec8 <HAL_EXTI_SetConfigLine+0xd0>)
 8006e4a:	6813      	ldr	r3, [r2, #0]
 8006e4c:	4303      	orrs	r3, r0
 8006e4e:	6013      	str	r3, [r2, #0]
 8006e50:	684b      	ldr	r3, [r1, #4]
 8006e52:	f013 0f02 	tst.w	r3, #2
 8006e56:	d02b      	beq.n	8006eb0 <HAL_EXTI_SetConfigLine+0xb8>
 8006e58:	4a1b      	ldr	r2, [pc, #108]	; (8006ec8 <HAL_EXTI_SetConfigLine+0xd0>)
 8006e5a:	6853      	ldr	r3, [r2, #4]
 8006e5c:	4318      	orrs	r0, r3
 8006e5e:	6050      	str	r0, [r2, #4]
 8006e60:	2000      	movs	r0, #0
 8006e62:	bc70      	pop	{r4, r5, r6}
 8006e64:	4770      	bx	lr
 8006e66:	4d18      	ldr	r5, [pc, #96]	; (8006ec8 <HAL_EXTI_SetConfigLine+0xd0>)
 8006e68:	68ac      	ldr	r4, [r5, #8]
 8006e6a:	ea24 0400 	bic.w	r4, r4, r0
 8006e6e:	60ac      	str	r4, [r5, #8]
 8006e70:	e7d8      	b.n	8006e24 <HAL_EXTI_SetConfigLine+0x2c>
 8006e72:	4d15      	ldr	r5, [pc, #84]	; (8006ec8 <HAL_EXTI_SetConfigLine+0xd0>)
 8006e74:	68ec      	ldr	r4, [r5, #12]
 8006e76:	ea24 0400 	bic.w	r4, r4, r0
 8006e7a:	60ec      	str	r4, [r5, #12]
 8006e7c:	e7da      	b.n	8006e34 <HAL_EXTI_SetConfigLine+0x3c>
 8006e7e:	0892      	lsrs	r2, r2, #2
 8006e80:	4e12      	ldr	r6, [pc, #72]	; (8006ecc <HAL_EXTI_SetConfigLine+0xd4>)
 8006e82:	3202      	adds	r2, #2
 8006e84:	f856 4022 	ldr.w	r4, [r6, r2, lsl #2]
 8006e88:	f003 0303 	and.w	r3, r3, #3
 8006e8c:	009b      	lsls	r3, r3, #2
 8006e8e:	250f      	movs	r5, #15
 8006e90:	409d      	lsls	r5, r3
 8006e92:	ea24 0405 	bic.w	r4, r4, r5
 8006e96:	68cd      	ldr	r5, [r1, #12]
 8006e98:	fa05 f303 	lsl.w	r3, r5, r3
 8006e9c:	4323      	orrs	r3, r4
 8006e9e:	f846 3022 	str.w	r3, [r6, r2, lsl #2]
 8006ea2:	e7cd      	b.n	8006e40 <HAL_EXTI_SetConfigLine+0x48>
 8006ea4:	4a08      	ldr	r2, [pc, #32]	; (8006ec8 <HAL_EXTI_SetConfigLine+0xd0>)
 8006ea6:	6813      	ldr	r3, [r2, #0]
 8006ea8:	ea23 0300 	bic.w	r3, r3, r0
 8006eac:	6013      	str	r3, [r2, #0]
 8006eae:	e7cf      	b.n	8006e50 <HAL_EXTI_SetConfigLine+0x58>
 8006eb0:	4a05      	ldr	r2, [pc, #20]	; (8006ec8 <HAL_EXTI_SetConfigLine+0xd0>)
 8006eb2:	6853      	ldr	r3, [r2, #4]
 8006eb4:	ea23 0000 	bic.w	r0, r3, r0
 8006eb8:	6050      	str	r0, [r2, #4]
 8006eba:	2000      	movs	r0, #0
 8006ebc:	e7d1      	b.n	8006e62 <HAL_EXTI_SetConfigLine+0x6a>
 8006ebe:	2001      	movs	r0, #1
 8006ec0:	4770      	bx	lr
 8006ec2:	2001      	movs	r0, #1
 8006ec4:	4770      	bx	lr
 8006ec6:	bf00      	nop
 8006ec8:	40013c00 	.word	0x40013c00
 8006ecc:	40013800 	.word	0x40013800

08006ed0 <HAL_EXTI_ClearConfigLine>:
 8006ed0:	2800      	cmp	r0, #0
 8006ed2:	d038      	beq.n	8006f46 <HAL_EXTI_ClearConfigLine+0x76>
 8006ed4:	b510      	push	{r4, lr}
 8006ed6:	4684      	mov	ip, r0
 8006ed8:	6804      	ldr	r4, [r0, #0]
 8006eda:	f004 001f 	and.w	r0, r4, #31
 8006ede:	2301      	movs	r3, #1
 8006ee0:	4083      	lsls	r3, r0
 8006ee2:	4a1b      	ldr	r2, [pc, #108]	; (8006f50 <HAL_EXTI_ClearConfigLine+0x80>)
 8006ee4:	6811      	ldr	r1, [r2, #0]
 8006ee6:	ea6f 0e03 	mvn.w	lr, r3
 8006eea:	ea21 0103 	bic.w	r1, r1, r3
 8006eee:	6011      	str	r1, [r2, #0]
 8006ef0:	6851      	ldr	r1, [r2, #4]
 8006ef2:	ea21 0303 	bic.w	r3, r1, r3
 8006ef6:	6053      	str	r3, [r2, #4]
 8006ef8:	f8dc 3000 	ldr.w	r3, [ip]
 8006efc:	f013 7f00 	tst.w	r3, #33554432	; 0x2000000
 8006f00:	d023      	beq.n	8006f4a <HAL_EXTI_ClearConfigLine+0x7a>
 8006f02:	6893      	ldr	r3, [r2, #8]
 8006f04:	ea0e 0303 	and.w	r3, lr, r3
 8006f08:	6093      	str	r3, [r2, #8]
 8006f0a:	68d3      	ldr	r3, [r2, #12]
 8006f0c:	ea0e 0303 	and.w	r3, lr, r3
 8006f10:	60d3      	str	r3, [r2, #12]
 8006f12:	f8dc 3000 	ldr.w	r3, [ip]
 8006f16:	f003 63c0 	and.w	r3, r3, #100663296	; 0x6000000
 8006f1a:	f1b3 6fc0 	cmp.w	r3, #100663296	; 0x6000000
 8006f1e:	d001      	beq.n	8006f24 <HAL_EXTI_ClearConfigLine+0x54>
 8006f20:	2000      	movs	r0, #0
 8006f22:	e013      	b.n	8006f4c <HAL_EXTI_ClearConfigLine+0x7c>
 8006f24:	0880      	lsrs	r0, r0, #2
 8006f26:	490b      	ldr	r1, [pc, #44]	; (8006f54 <HAL_EXTI_ClearConfigLine+0x84>)
 8006f28:	3002      	adds	r0, #2
 8006f2a:	f851 3020 	ldr.w	r3, [r1, r0, lsl #2]
 8006f2e:	f004 0403 	and.w	r4, r4, #3
 8006f32:	00a4      	lsls	r4, r4, #2
 8006f34:	220f      	movs	r2, #15
 8006f36:	fa02 f404 	lsl.w	r4, r2, r4
 8006f3a:	ea23 0404 	bic.w	r4, r3, r4
 8006f3e:	f841 4020 	str.w	r4, [r1, r0, lsl #2]
 8006f42:	2000      	movs	r0, #0
 8006f44:	e002      	b.n	8006f4c <HAL_EXTI_ClearConfigLine+0x7c>
 8006f46:	2001      	movs	r0, #1
 8006f48:	4770      	bx	lr
 8006f4a:	2000      	movs	r0, #0
 8006f4c:	bd10      	pop	{r4, pc}
 8006f4e:	bf00      	nop
 8006f50:	40013c00 	.word	0x40013c00
 8006f54:	40013800 	.word	0x40013800

08006f58 <HAL_EXTI_RegisterCallback>:
 8006f58:	4603      	mov	r3, r0
 8006f5a:	4608      	mov	r0, r1
 8006f5c:	b909      	cbnz	r1, 8006f62 <HAL_EXTI_RegisterCallback+0xa>
 8006f5e:	605a      	str	r2, [r3, #4]
 8006f60:	4770      	bx	lr
 8006f62:	2001      	movs	r0, #1
 8006f64:	4770      	bx	lr
	...

08006f68 <HAL_EXTI_IRQHandler>:
 8006f68:	b508      	push	{r3, lr}
 8006f6a:	6803      	ldr	r3, [r0, #0]
 8006f6c:	f003 021f 	and.w	r2, r3, #31
 8006f70:	2301      	movs	r3, #1
 8006f72:	4093      	lsls	r3, r2
 8006f74:	4a04      	ldr	r2, [pc, #16]	; (8006f88 <HAL_EXTI_IRQHandler+0x20>)
 8006f76:	6952      	ldr	r2, [r2, #20]
 8006f78:	421a      	tst	r2, r3
 8006f7a:	d004      	beq.n	8006f86 <HAL_EXTI_IRQHandler+0x1e>
 8006f7c:	4a02      	ldr	r2, [pc, #8]	; (8006f88 <HAL_EXTI_IRQHandler+0x20>)
 8006f7e:	6153      	str	r3, [r2, #20]
 8006f80:	6843      	ldr	r3, [r0, #4]
 8006f82:	b103      	cbz	r3, 8006f86 <HAL_EXTI_IRQHandler+0x1e>
 8006f84:	4798      	blx	r3
 8006f86:	bd08      	pop	{r3, pc}
 8006f88:	40013c00 	.word	0x40013c00

08006f8c <SystemInit>:
 8006f8c:	4a03      	ldr	r2, [pc, #12]	; (8006f9c <SystemInit+0x10>)
 8006f8e:	f8d2 3088 	ldr.w	r3, [r2, #136]	; 0x88
 8006f92:	f443 0370 	orr.w	r3, r3, #15728640	; 0xf00000
 8006f96:	f8c2 3088 	str.w	r3, [r2, #136]	; 0x88
 8006f9a:	4770      	bx	lr
 8006f9c:	e000ed00 	.word	0xe000ed00

08006fa0 <Reset_Handler>:
 8006fa0:	f8df d034 	ldr.w	sp, [pc, #52]	; 8006fd8 <LoopFillZerobss+0xe>
 8006fa4:	f7ff fff2 	bl	8006f8c <SystemInit>
 8006fa8:	480c      	ldr	r0, [pc, #48]	; (8006fdc <LoopFillZerobss+0x12>)
 8006faa:	490d      	ldr	r1, [pc, #52]	; (8006fe0 <LoopFillZerobss+0x16>)
 8006fac:	4a0d      	ldr	r2, [pc, #52]	; (8006fe4 <LoopFillZerobss+0x1a>)
 8006fae:	2300      	movs	r3, #0
 8006fb0:	e002      	b.n	8006fb8 <LoopCopyDataInit>

08006fb2 <CopyDataInit>:
 8006fb2:	58d4      	ldr	r4, [r2, r3]
 8006fb4:	50c4      	str	r4, [r0, r3]
 8006fb6:	3304      	adds	r3, #4

08006fb8 <LoopCopyDataInit>:
 8006fb8:	18c4      	adds	r4, r0, r3
 8006fba:	428c      	cmp	r4, r1
 8006fbc:	d3f9      	bcc.n	8006fb2 <CopyDataInit>
 8006fbe:	4a0a      	ldr	r2, [pc, #40]	; (8006fe8 <LoopFillZerobss+0x1e>)
 8006fc0:	4c0a      	ldr	r4, [pc, #40]	; (8006fec <LoopFillZerobss+0x22>)
 8006fc2:	2300      	movs	r3, #0
 8006fc4:	e001      	b.n	8006fca <LoopFillZerobss>

08006fc6 <FillZerobss>:
 8006fc6:	6013      	str	r3, [r2, #0]
 8006fc8:	3204      	adds	r2, #4

08006fca <LoopFillZerobss>:
 8006fca:	42a2      	cmp	r2, r4
 8006fcc:	d3fb      	bcc.n	8006fc6 <FillZerobss>
 8006fce:	f000 f811 	bl	8006ff4 <__libc_init_array>
 8006fd2:	f7fa f875 	bl	80010c0 <main>
 8006fd6:	4770      	bx	lr
 8006fd8:	20020000 	.word	0x20020000
 8006fdc:	20000000 	.word	0x20000000
 8006fe0:	20000220 	.word	0x20000220
 8006fe4:	0800ae50 	.word	0x0800ae50
 8006fe8:	20000220 	.word	0x20000220
 8006fec:	200008b4 	.word	0x200008b4

08006ff0 <ADC_IRQHandler>:
 8006ff0:	e7fe      	b.n	8006ff0 <ADC_IRQHandler>
	...

08006ff4 <__libc_init_array>:
 8006ff4:	b570      	push	{r4, r5, r6, lr}
 8006ff6:	4d0d      	ldr	r5, [pc, #52]	; (800702c <__libc_init_array+0x38>)
 8006ff8:	4c0d      	ldr	r4, [pc, #52]	; (8007030 <__libc_init_array+0x3c>)
 8006ffa:	1b64      	subs	r4, r4, r5
 8006ffc:	10a4      	asrs	r4, r4, #2
 8006ffe:	2600      	movs	r6, #0
 8007000:	42a6      	cmp	r6, r4
 8007002:	d109      	bne.n	8007018 <__libc_init_array+0x24>
 8007004:	4d0b      	ldr	r5, [pc, #44]	; (8007034 <__libc_init_array+0x40>)
 8007006:	4c0c      	ldr	r4, [pc, #48]	; (8007038 <__libc_init_array+0x44>)
 8007008:	f003 fb3a 	bl	800a680 <_init>
 800700c:	1b64      	subs	r4, r4, r5
 800700e:	10a4      	asrs	r4, r4, #2
 8007010:	2600      	movs	r6, #0
 8007012:	42a6      	cmp	r6, r4
 8007014:	d105      	bne.n	8007022 <__libc_init_array+0x2e>
 8007016:	bd70      	pop	{r4, r5, r6, pc}
 8007018:	f855 3b04 	ldr.w	r3, [r5], #4
 800701c:	4798      	blx	r3
 800701e:	3601      	adds	r6, #1
 8007020:	e7ee      	b.n	8007000 <__libc_init_array+0xc>
 8007022:	f855 3b04 	ldr.w	r3, [r5], #4
 8007026:	4798      	blx	r3
 8007028:	3601      	adds	r6, #1
 800702a:	e7f2      	b.n	8007012 <__libc_init_array+0x1e>
 800702c:	0800ae48 	.word	0x0800ae48
 8007030:	0800ae48 	.word	0x0800ae48
 8007034:	0800ae48 	.word	0x0800ae48
 8007038:	0800ae4c 	.word	0x0800ae4c

0800703c <memcpy>:
 800703c:	440a      	add	r2, r1
 800703e:	4291      	cmp	r1, r2
 8007040:	f100 33ff 	add.w	r3, r0, #4294967295
 8007044:	d100      	bne.n	8007048 <memcpy+0xc>
 8007046:	4770      	bx	lr
 8007048:	b510      	push	{r4, lr}
 800704a:	f811 4b01 	ldrb.w	r4, [r1], #1
 800704e:	f803 4f01 	strb.w	r4, [r3, #1]!
 8007052:	4291      	cmp	r1, r2
 8007054:	d1f9      	bne.n	800704a <memcpy+0xe>
 8007056:	bd10      	pop	{r4, pc}

08007058 <memset>:
 8007058:	4402      	add	r2, r0
 800705a:	4603      	mov	r3, r0
 800705c:	4293      	cmp	r3, r2
 800705e:	d100      	bne.n	8007062 <memset+0xa>
 8007060:	4770      	bx	lr
 8007062:	f803 1b01 	strb.w	r1, [r3], #1
 8007066:	e7f9      	b.n	800705c <memset+0x4>

08007068 <__cvt>:
 8007068:	e92d 47ff 	stmdb	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, lr}
 800706c:	ec55 4b10 	vmov	r4, r5, d0
 8007070:	2d00      	cmp	r5, #0
 8007072:	460e      	mov	r6, r1
 8007074:	4619      	mov	r1, r3
 8007076:	462b      	mov	r3, r5
 8007078:	bfbb      	ittet	lt
 800707a:	f105 4300 	addlt.w	r3, r5, #2147483648	; 0x80000000
 800707e:	461d      	movlt	r5, r3
 8007080:	2300      	movge	r3, #0
 8007082:	232d      	movlt	r3, #45	; 0x2d
 8007084:	700b      	strb	r3, [r1, #0]
 8007086:	9b0d      	ldr	r3, [sp, #52]	; 0x34
 8007088:	f8dd a030 	ldr.w	sl, [sp, #48]	; 0x30
 800708c:	4691      	mov	r9, r2
 800708e:	f023 0820 	bic.w	r8, r3, #32
 8007092:	bfbc      	itt	lt
 8007094:	4622      	movlt	r2, r4
 8007096:	4614      	movlt	r4, r2
 8007098:	f1b8 0f46 	cmp.w	r8, #70	; 0x46
 800709c:	d005      	beq.n	80070aa <__cvt+0x42>
 800709e:	f1b8 0f45 	cmp.w	r8, #69	; 0x45
 80070a2:	d100      	bne.n	80070a6 <__cvt+0x3e>
 80070a4:	3601      	adds	r6, #1
 80070a6:	2102      	movs	r1, #2
 80070a8:	e000      	b.n	80070ac <__cvt+0x44>
 80070aa:	2103      	movs	r1, #3
 80070ac:	ab03      	add	r3, sp, #12
 80070ae:	9301      	str	r3, [sp, #4]
 80070b0:	ab02      	add	r3, sp, #8
 80070b2:	9300      	str	r3, [sp, #0]
 80070b4:	ec45 4b10 	vmov	d0, r4, r5
 80070b8:	4653      	mov	r3, sl
 80070ba:	4632      	mov	r2, r6
 80070bc:	f000 fd20 	bl	8007b00 <_dtoa_r>
 80070c0:	f1b8 0f47 	cmp.w	r8, #71	; 0x47
 80070c4:	4607      	mov	r7, r0
 80070c6:	d102      	bne.n	80070ce <__cvt+0x66>
 80070c8:	f019 0f01 	tst.w	r9, #1
 80070cc:	d022      	beq.n	8007114 <__cvt+0xac>
 80070ce:	f1b8 0f46 	cmp.w	r8, #70	; 0x46
 80070d2:	eb07 0906 	add.w	r9, r7, r6
 80070d6:	d110      	bne.n	80070fa <__cvt+0x92>
 80070d8:	783b      	ldrb	r3, [r7, #0]
 80070da:	2b30      	cmp	r3, #48	; 0x30
 80070dc:	d10a      	bne.n	80070f4 <__cvt+0x8c>
 80070de:	2200      	movs	r2, #0
 80070e0:	2300      	movs	r3, #0
 80070e2:	4620      	mov	r0, r4
 80070e4:	4629      	mov	r1, r5
 80070e6:	f7f9 fcf7 	bl	8000ad8 <__aeabi_dcmpeq>
 80070ea:	b918      	cbnz	r0, 80070f4 <__cvt+0x8c>
 80070ec:	f1c6 0601 	rsb	r6, r6, #1
 80070f0:	f8ca 6000 	str.w	r6, [sl]
 80070f4:	f8da 3000 	ldr.w	r3, [sl]
 80070f8:	4499      	add	r9, r3
 80070fa:	2200      	movs	r2, #0
 80070fc:	2300      	movs	r3, #0
 80070fe:	4620      	mov	r0, r4
 8007100:	4629      	mov	r1, r5
 8007102:	f7f9 fce9 	bl	8000ad8 <__aeabi_dcmpeq>
 8007106:	b108      	cbz	r0, 800710c <__cvt+0xa4>
 8007108:	f8cd 900c 	str.w	r9, [sp, #12]
 800710c:	2230      	movs	r2, #48	; 0x30
 800710e:	9b03      	ldr	r3, [sp, #12]
 8007110:	454b      	cmp	r3, r9
 8007112:	d307      	bcc.n	8007124 <__cvt+0xbc>
 8007114:	9b03      	ldr	r3, [sp, #12]
 8007116:	9a0e      	ldr	r2, [sp, #56]	; 0x38
 8007118:	1bdb      	subs	r3, r3, r7
 800711a:	4638      	mov	r0, r7
 800711c:	6013      	str	r3, [r2, #0]
 800711e:	b004      	add	sp, #16
 8007120:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
 8007124:	1c59      	adds	r1, r3, #1
 8007126:	9103      	str	r1, [sp, #12]
 8007128:	701a      	strb	r2, [r3, #0]
 800712a:	e7f0      	b.n	800710e <__cvt+0xa6>

0800712c <__exponent>:
 800712c:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 800712e:	4603      	mov	r3, r0
 8007130:	2900      	cmp	r1, #0
 8007132:	bfb8      	it	lt
 8007134:	4249      	neglt	r1, r1
 8007136:	f803 2b02 	strb.w	r2, [r3], #2
 800713a:	bfb4      	ite	lt
 800713c:	222d      	movlt	r2, #45	; 0x2d
 800713e:	222b      	movge	r2, #43	; 0x2b
 8007140:	2909      	cmp	r1, #9
 8007142:	7042      	strb	r2, [r0, #1]
 8007144:	dd2a      	ble.n	800719c <__exponent+0x70>
 8007146:	f10d 0407 	add.w	r4, sp, #7
 800714a:	46a4      	mov	ip, r4
 800714c:	270a      	movs	r7, #10
 800714e:	46a6      	mov	lr, r4
 8007150:	460a      	mov	r2, r1
 8007152:	fb91 f6f7 	sdiv	r6, r1, r7
 8007156:	fb07 1516 	mls	r5, r7, r6, r1
 800715a:	3530      	adds	r5, #48	; 0x30
 800715c:	2a63      	cmp	r2, #99	; 0x63
 800715e:	f104 34ff 	add.w	r4, r4, #4294967295
 8007162:	f80e 5c01 	strb.w	r5, [lr, #-1]
 8007166:	4631      	mov	r1, r6
 8007168:	dcf1      	bgt.n	800714e <__exponent+0x22>
 800716a:	3130      	adds	r1, #48	; 0x30
 800716c:	f1ae 0502 	sub.w	r5, lr, #2
 8007170:	f804 1c01 	strb.w	r1, [r4, #-1]
 8007174:	1c44      	adds	r4, r0, #1
 8007176:	4629      	mov	r1, r5
 8007178:	4561      	cmp	r1, ip
 800717a:	d30a      	bcc.n	8007192 <__exponent+0x66>
 800717c:	f10d 0209 	add.w	r2, sp, #9
 8007180:	eba2 020e 	sub.w	r2, r2, lr
 8007184:	4565      	cmp	r5, ip
 8007186:	bf88      	it	hi
 8007188:	2200      	movhi	r2, #0
 800718a:	4413      	add	r3, r2
 800718c:	1a18      	subs	r0, r3, r0
 800718e:	b003      	add	sp, #12
 8007190:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8007192:	f811 2b01 	ldrb.w	r2, [r1], #1
 8007196:	f804 2f01 	strb.w	r2, [r4, #1]!
 800719a:	e7ed      	b.n	8007178 <__exponent+0x4c>
 800719c:	2330      	movs	r3, #48	; 0x30
 800719e:	3130      	adds	r1, #48	; 0x30
 80071a0:	7083      	strb	r3, [r0, #2]
 80071a2:	70c1      	strb	r1, [r0, #3]
 80071a4:	1d03      	adds	r3, r0, #4
 80071a6:	e7f1      	b.n	800718c <__exponent+0x60>

080071a8 <_printf_float>:
 80071a8:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
 80071ac:	ed2d 8b02 	vpush	{d8}
 80071b0:	b08d      	sub	sp, #52	; 0x34
 80071b2:	460c      	mov	r4, r1
 80071b4:	f8dd 8060 	ldr.w	r8, [sp, #96]	; 0x60
 80071b8:	4616      	mov	r6, r2
 80071ba:	461f      	mov	r7, r3
 80071bc:	4605      	mov	r5, r0
 80071be:	f001 fa8d 	bl	80086dc <_localeconv_r>
 80071c2:	f8d0 a000 	ldr.w	sl, [r0]
 80071c6:	4650      	mov	r0, sl
 80071c8:	f7f9 f80a 	bl	80001e0 <strlen>
 80071cc:	2300      	movs	r3, #0
 80071ce:	930a      	str	r3, [sp, #40]	; 0x28
 80071d0:	6823      	ldr	r3, [r4, #0]
 80071d2:	9305      	str	r3, [sp, #20]
 80071d4:	f8d8 3000 	ldr.w	r3, [r8]
 80071d8:	f894 b018 	ldrb.w	fp, [r4, #24]
 80071dc:	3307      	adds	r3, #7
 80071de:	f023 0307 	bic.w	r3, r3, #7
 80071e2:	f103 0208 	add.w	r2, r3, #8
 80071e6:	f8c8 2000 	str.w	r2, [r8]
 80071ea:	e9d3 2300 	ldrd	r2, r3, [r3]
 80071ee:	e9c4 2312 	strd	r2, r3, [r4, #72]	; 0x48
 80071f2:	e9d4 8912 	ldrd	r8, r9, [r4, #72]	; 0x48
 80071f6:	f029 4300 	bic.w	r3, r9, #2147483648	; 0x80000000
 80071fa:	9307      	str	r3, [sp, #28]
 80071fc:	f8cd 8018 	str.w	r8, [sp, #24]
 8007200:	ee08 0a10 	vmov	s16, r0
 8007204:	4b9f      	ldr	r3, [pc, #636]	; (8007484 <_printf_float+0x2dc>)
 8007206:	e9dd 0106 	ldrd	r0, r1, [sp, #24]
 800720a:	f04f 32ff 	mov.w	r2, #4294967295
 800720e:	f7f9 fc95 	bl	8000b3c <__aeabi_dcmpun>
 8007212:	bb88      	cbnz	r0, 8007278 <_printf_float+0xd0>
 8007214:	e9dd 0106 	ldrd	r0, r1, [sp, #24]
 8007218:	4b9a      	ldr	r3, [pc, #616]	; (8007484 <_printf_float+0x2dc>)
 800721a:	f04f 32ff 	mov.w	r2, #4294967295
 800721e:	f7f9 fc6f 	bl	8000b00 <__aeabi_dcmple>
 8007222:	bb48      	cbnz	r0, 8007278 <_printf_float+0xd0>
 8007224:	2200      	movs	r2, #0
 8007226:	2300      	movs	r3, #0
 8007228:	4640      	mov	r0, r8
 800722a:	4649      	mov	r1, r9
 800722c:	f7f9 fc5e 	bl	8000aec <__aeabi_dcmplt>
 8007230:	b110      	cbz	r0, 8007238 <_printf_float+0x90>
 8007232:	232d      	movs	r3, #45	; 0x2d
 8007234:	f884 3043 	strb.w	r3, [r4, #67]	; 0x43
 8007238:	4b93      	ldr	r3, [pc, #588]	; (8007488 <_printf_float+0x2e0>)
 800723a:	4894      	ldr	r0, [pc, #592]	; (800748c <_printf_float+0x2e4>)
 800723c:	f1bb 0f47 	cmp.w	fp, #71	; 0x47
 8007240:	bf94      	ite	ls
 8007242:	4698      	movls	r8, r3
 8007244:	4680      	movhi	r8, r0
 8007246:	2303      	movs	r3, #3
 8007248:	6123      	str	r3, [r4, #16]
 800724a:	9b05      	ldr	r3, [sp, #20]
 800724c:	f023 0204 	bic.w	r2, r3, #4
 8007250:	6022      	str	r2, [r4, #0]
 8007252:	f04f 0900 	mov.w	r9, #0
 8007256:	9700      	str	r7, [sp, #0]
 8007258:	4633      	mov	r3, r6
 800725a:	aa0b      	add	r2, sp, #44	; 0x2c
 800725c:	4621      	mov	r1, r4
 800725e:	4628      	mov	r0, r5
 8007260:	f000 f9d8 	bl	8007614 <_printf_common>
 8007264:	3001      	adds	r0, #1
 8007266:	f040 8090 	bne.w	800738a <_printf_float+0x1e2>
 800726a:	f04f 30ff 	mov.w	r0, #4294967295
 800726e:	b00d      	add	sp, #52	; 0x34
 8007270:	ecbd 8b02 	vpop	{d8}
 8007274:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
 8007278:	4642      	mov	r2, r8
 800727a:	464b      	mov	r3, r9
 800727c:	4640      	mov	r0, r8
 800727e:	4649      	mov	r1, r9
 8007280:	f7f9 fc5c 	bl	8000b3c <__aeabi_dcmpun>
 8007284:	b140      	cbz	r0, 8007298 <_printf_float+0xf0>
 8007286:	464b      	mov	r3, r9
 8007288:	2b00      	cmp	r3, #0
 800728a:	bfbc      	itt	lt
 800728c:	232d      	movlt	r3, #45	; 0x2d
 800728e:	f884 3043 	strblt.w	r3, [r4, #67]	; 0x43
 8007292:	487f      	ldr	r0, [pc, #508]	; (8007490 <_printf_float+0x2e8>)
 8007294:	4b7f      	ldr	r3, [pc, #508]	; (8007494 <_printf_float+0x2ec>)
 8007296:	e7d1      	b.n	800723c <_printf_float+0x94>
 8007298:	6863      	ldr	r3, [r4, #4]
 800729a:	f00b 02df 	and.w	r2, fp, #223	; 0xdf
 800729e:	9206      	str	r2, [sp, #24]
 80072a0:	1c5a      	adds	r2, r3, #1
 80072a2:	d13f      	bne.n	8007324 <_printf_float+0x17c>
 80072a4:	2306      	movs	r3, #6
 80072a6:	6063      	str	r3, [r4, #4]
 80072a8:	9b05      	ldr	r3, [sp, #20]
 80072aa:	6861      	ldr	r1, [r4, #4]
 80072ac:	f443 6280 	orr.w	r2, r3, #1024	; 0x400
 80072b0:	2300      	movs	r3, #0
 80072b2:	9303      	str	r3, [sp, #12]
 80072b4:	ab0a      	add	r3, sp, #40	; 0x28
 80072b6:	e9cd b301 	strd	fp, r3, [sp, #4]
 80072ba:	ab09      	add	r3, sp, #36	; 0x24
 80072bc:	ec49 8b10 	vmov	d0, r8, r9
 80072c0:	9300      	str	r3, [sp, #0]
 80072c2:	6022      	str	r2, [r4, #0]
 80072c4:	f10d 0323 	add.w	r3, sp, #35	; 0x23
 80072c8:	4628      	mov	r0, r5
 80072ca:	f7ff fecd 	bl	8007068 <__cvt>
 80072ce:	9b06      	ldr	r3, [sp, #24]
 80072d0:	9909      	ldr	r1, [sp, #36]	; 0x24
 80072d2:	2b47      	cmp	r3, #71	; 0x47
 80072d4:	4680      	mov	r8, r0
 80072d6:	d108      	bne.n	80072ea <_printf_float+0x142>
 80072d8:	1cc8      	adds	r0, r1, #3
 80072da:	db02      	blt.n	80072e2 <_printf_float+0x13a>
 80072dc:	6863      	ldr	r3, [r4, #4]
 80072de:	4299      	cmp	r1, r3
 80072e0:	dd41      	ble.n	8007366 <_printf_float+0x1be>
 80072e2:	f1ab 0b02 	sub.w	fp, fp, #2
 80072e6:	fa5f fb8b 	uxtb.w	fp, fp
 80072ea:	f1bb 0f65 	cmp.w	fp, #101	; 0x65
 80072ee:	d820      	bhi.n	8007332 <_printf_float+0x18a>
 80072f0:	3901      	subs	r1, #1
 80072f2:	465a      	mov	r2, fp
 80072f4:	f104 0050 	add.w	r0, r4, #80	; 0x50
 80072f8:	9109      	str	r1, [sp, #36]	; 0x24
 80072fa:	f7ff ff17 	bl	800712c <__exponent>
 80072fe:	9a0a      	ldr	r2, [sp, #40]	; 0x28
 8007300:	1813      	adds	r3, r2, r0
 8007302:	2a01      	cmp	r2, #1
 8007304:	4681      	mov	r9, r0
 8007306:	6123      	str	r3, [r4, #16]
 8007308:	dc02      	bgt.n	8007310 <_printf_float+0x168>
 800730a:	6822      	ldr	r2, [r4, #0]
 800730c:	07d2      	lsls	r2, r2, #31
 800730e:	d501      	bpl.n	8007314 <_printf_float+0x16c>
 8007310:	3301      	adds	r3, #1
 8007312:	6123      	str	r3, [r4, #16]
 8007314:	f89d 3023 	ldrb.w	r3, [sp, #35]	; 0x23
 8007318:	2b00      	cmp	r3, #0
 800731a:	d09c      	beq.n	8007256 <_printf_float+0xae>
 800731c:	232d      	movs	r3, #45	; 0x2d
 800731e:	f884 3043 	strb.w	r3, [r4, #67]	; 0x43
 8007322:	e798      	b.n	8007256 <_printf_float+0xae>
 8007324:	9a06      	ldr	r2, [sp, #24]
 8007326:	2a47      	cmp	r2, #71	; 0x47
 8007328:	d1be      	bne.n	80072a8 <_printf_float+0x100>
 800732a:	2b00      	cmp	r3, #0
 800732c:	d1bc      	bne.n	80072a8 <_printf_float+0x100>
 800732e:	2301      	movs	r3, #1
 8007330:	e7b9      	b.n	80072a6 <_printf_float+0xfe>
 8007332:	f1bb 0f66 	cmp.w	fp, #102	; 0x66
 8007336:	d118      	bne.n	800736a <_printf_float+0x1c2>
 8007338:	2900      	cmp	r1, #0
 800733a:	6863      	ldr	r3, [r4, #4]
 800733c:	dd0b      	ble.n	8007356 <_printf_float+0x1ae>
 800733e:	6121      	str	r1, [r4, #16]
 8007340:	b913      	cbnz	r3, 8007348 <_printf_float+0x1a0>
 8007342:	6822      	ldr	r2, [r4, #0]
 8007344:	07d0      	lsls	r0, r2, #31
 8007346:	d502      	bpl.n	800734e <_printf_float+0x1a6>
 8007348:	3301      	adds	r3, #1
 800734a:	440b      	add	r3, r1
 800734c:	6123      	str	r3, [r4, #16]
 800734e:	65a1      	str	r1, [r4, #88]	; 0x58
 8007350:	f04f 0900 	mov.w	r9, #0
 8007354:	e7de      	b.n	8007314 <_printf_float+0x16c>
 8007356:	b913      	cbnz	r3, 800735e <_printf_float+0x1b6>
 8007358:	6822      	ldr	r2, [r4, #0]
 800735a:	07d2      	lsls	r2, r2, #31
 800735c:	d501      	bpl.n	8007362 <_printf_float+0x1ba>
 800735e:	3302      	adds	r3, #2
 8007360:	e7f4      	b.n	800734c <_printf_float+0x1a4>
 8007362:	2301      	movs	r3, #1
 8007364:	e7f2      	b.n	800734c <_printf_float+0x1a4>
 8007366:	f04f 0b67 	mov.w	fp, #103	; 0x67
 800736a:	9b0a      	ldr	r3, [sp, #40]	; 0x28
 800736c:	4299      	cmp	r1, r3
 800736e:	db05      	blt.n	800737c <_printf_float+0x1d4>
 8007370:	6823      	ldr	r3, [r4, #0]
 8007372:	6121      	str	r1, [r4, #16]
 8007374:	07d8      	lsls	r0, r3, #31
 8007376:	d5ea      	bpl.n	800734e <_printf_float+0x1a6>
 8007378:	1c4b      	adds	r3, r1, #1
 800737a:	e7e7      	b.n	800734c <_printf_float+0x1a4>
 800737c:	2900      	cmp	r1, #0
 800737e:	bfd4      	ite	le
 8007380:	f1c1 0202 	rsble	r2, r1, #2
 8007384:	2201      	movgt	r2, #1
 8007386:	4413      	add	r3, r2
 8007388:	e7e0      	b.n	800734c <_printf_float+0x1a4>
 800738a:	6823      	ldr	r3, [r4, #0]
 800738c:	055a      	lsls	r2, r3, #21
 800738e:	d407      	bmi.n	80073a0 <_printf_float+0x1f8>
 8007390:	6923      	ldr	r3, [r4, #16]
 8007392:	4642      	mov	r2, r8
 8007394:	4631      	mov	r1, r6
 8007396:	4628      	mov	r0, r5
 8007398:	47b8      	blx	r7
 800739a:	3001      	adds	r0, #1
 800739c:	d12c      	bne.n	80073f8 <_printf_float+0x250>
 800739e:	e764      	b.n	800726a <_printf_float+0xc2>
 80073a0:	f1bb 0f65 	cmp.w	fp, #101	; 0x65
 80073a4:	f240 80e0 	bls.w	8007568 <_printf_float+0x3c0>
 80073a8:	e9d4 0112 	ldrd	r0, r1, [r4, #72]	; 0x48
 80073ac:	2200      	movs	r2, #0
 80073ae:	2300      	movs	r3, #0
 80073b0:	f7f9 fb92 	bl	8000ad8 <__aeabi_dcmpeq>
 80073b4:	2800      	cmp	r0, #0
 80073b6:	d034      	beq.n	8007422 <_printf_float+0x27a>
 80073b8:	4a37      	ldr	r2, [pc, #220]	; (8007498 <_printf_float+0x2f0>)
 80073ba:	2301      	movs	r3, #1
 80073bc:	4631      	mov	r1, r6
 80073be:	4628      	mov	r0, r5
 80073c0:	47b8      	blx	r7
 80073c2:	3001      	adds	r0, #1
 80073c4:	f43f af51 	beq.w	800726a <_printf_float+0xc2>
 80073c8:	e9dd 2309 	ldrd	r2, r3, [sp, #36]	; 0x24
 80073cc:	429a      	cmp	r2, r3
 80073ce:	db02      	blt.n	80073d6 <_printf_float+0x22e>
 80073d0:	6823      	ldr	r3, [r4, #0]
 80073d2:	07d8      	lsls	r0, r3, #31
 80073d4:	d510      	bpl.n	80073f8 <_printf_float+0x250>
 80073d6:	ee18 3a10 	vmov	r3, s16
 80073da:	4652      	mov	r2, sl
 80073dc:	4631      	mov	r1, r6
 80073de:	4628      	mov	r0, r5
 80073e0:	47b8      	blx	r7
 80073e2:	3001      	adds	r0, #1
 80073e4:	f43f af41 	beq.w	800726a <_printf_float+0xc2>
 80073e8:	f04f 0800 	mov.w	r8, #0
 80073ec:	f104 091a 	add.w	r9, r4, #26
 80073f0:	9b0a      	ldr	r3, [sp, #40]	; 0x28
 80073f2:	3b01      	subs	r3, #1
 80073f4:	4543      	cmp	r3, r8
 80073f6:	dc09      	bgt.n	800740c <_printf_float+0x264>
 80073f8:	6823      	ldr	r3, [r4, #0]
 80073fa:	079b      	lsls	r3, r3, #30
 80073fc:	f100 8105 	bmi.w	800760a <_printf_float+0x462>
 8007400:	68e0      	ldr	r0, [r4, #12]
 8007402:	9b0b      	ldr	r3, [sp, #44]	; 0x2c
 8007404:	4298      	cmp	r0, r3
 8007406:	bfb8      	it	lt
 8007408:	4618      	movlt	r0, r3
 800740a:	e730      	b.n	800726e <_printf_float+0xc6>
 800740c:	2301      	movs	r3, #1
 800740e:	464a      	mov	r2, r9
 8007410:	4631      	mov	r1, r6
 8007412:	4628      	mov	r0, r5
 8007414:	47b8      	blx	r7
 8007416:	3001      	adds	r0, #1
 8007418:	f43f af27 	beq.w	800726a <_printf_float+0xc2>
 800741c:	f108 0801 	add.w	r8, r8, #1
 8007420:	e7e6      	b.n	80073f0 <_printf_float+0x248>
 8007422:	9b09      	ldr	r3, [sp, #36]	; 0x24
 8007424:	2b00      	cmp	r3, #0
 8007426:	dc39      	bgt.n	800749c <_printf_float+0x2f4>
 8007428:	4a1b      	ldr	r2, [pc, #108]	; (8007498 <_printf_float+0x2f0>)
 800742a:	2301      	movs	r3, #1
 800742c:	4631      	mov	r1, r6
 800742e:	4628      	mov	r0, r5
 8007430:	47b8      	blx	r7
 8007432:	3001      	adds	r0, #1
 8007434:	f43f af19 	beq.w	800726a <_printf_float+0xc2>
 8007438:	e9dd 2309 	ldrd	r2, r3, [sp, #36]	; 0x24
 800743c:	4313      	orrs	r3, r2
 800743e:	d102      	bne.n	8007446 <_printf_float+0x29e>
 8007440:	6823      	ldr	r3, [r4, #0]
 8007442:	07d9      	lsls	r1, r3, #31
 8007444:	d5d8      	bpl.n	80073f8 <_printf_float+0x250>
 8007446:	ee18 3a10 	vmov	r3, s16
 800744a:	4652      	mov	r2, sl
 800744c:	4631      	mov	r1, r6
 800744e:	4628      	mov	r0, r5
 8007450:	47b8      	blx	r7
 8007452:	3001      	adds	r0, #1
 8007454:	f43f af09 	beq.w	800726a <_printf_float+0xc2>
 8007458:	f04f 0900 	mov.w	r9, #0
 800745c:	f104 0a1a 	add.w	sl, r4, #26
 8007460:	9b09      	ldr	r3, [sp, #36]	; 0x24
 8007462:	425b      	negs	r3, r3
 8007464:	454b      	cmp	r3, r9
 8007466:	dc01      	bgt.n	800746c <_printf_float+0x2c4>
 8007468:	9b0a      	ldr	r3, [sp, #40]	; 0x28
 800746a:	e792      	b.n	8007392 <_printf_float+0x1ea>
 800746c:	2301      	movs	r3, #1
 800746e:	4652      	mov	r2, sl
 8007470:	4631      	mov	r1, r6
 8007472:	4628      	mov	r0, r5
 8007474:	47b8      	blx	r7
 8007476:	3001      	adds	r0, #1
 8007478:	f43f aef7 	beq.w	800726a <_printf_float+0xc2>
 800747c:	f109 0901 	add.w	r9, r9, #1
 8007480:	e7ee      	b.n	8007460 <_printf_float+0x2b8>
 8007482:	bf00      	nop
 8007484:	7fefffff 	.word	0x7fefffff
 8007488:	0800a9ac 	.word	0x0800a9ac
 800748c:	0800a9b0 	.word	0x0800a9b0
 8007490:	0800a9b8 	.word	0x0800a9b8
 8007494:	0800a9b4 	.word	0x0800a9b4
 8007498:	0800a9bc 	.word	0x0800a9bc
 800749c:	9a0a      	ldr	r2, [sp, #40]	; 0x28
 800749e:	6da3      	ldr	r3, [r4, #88]	; 0x58
 80074a0:	429a      	cmp	r2, r3
 80074a2:	bfa8      	it	ge
 80074a4:	461a      	movge	r2, r3
 80074a6:	2a00      	cmp	r2, #0
 80074a8:	4691      	mov	r9, r2
 80074aa:	dc37      	bgt.n	800751c <_printf_float+0x374>
 80074ac:	f04f 0b00 	mov.w	fp, #0
 80074b0:	ea29 79e9 	bic.w	r9, r9, r9, asr #31
 80074b4:	f104 021a 	add.w	r2, r4, #26
 80074b8:	6da3      	ldr	r3, [r4, #88]	; 0x58
 80074ba:	9305      	str	r3, [sp, #20]
 80074bc:	eba3 0309 	sub.w	r3, r3, r9
 80074c0:	455b      	cmp	r3, fp
 80074c2:	dc33      	bgt.n	800752c <_printf_float+0x384>
 80074c4:	e9dd 2309 	ldrd	r2, r3, [sp, #36]	; 0x24
 80074c8:	429a      	cmp	r2, r3
 80074ca:	db3b      	blt.n	8007544 <_printf_float+0x39c>
 80074cc:	6823      	ldr	r3, [r4, #0]
 80074ce:	07da      	lsls	r2, r3, #31
 80074d0:	d438      	bmi.n	8007544 <_printf_float+0x39c>
 80074d2:	9b0a      	ldr	r3, [sp, #40]	; 0x28
 80074d4:	9a05      	ldr	r2, [sp, #20]
 80074d6:	9909      	ldr	r1, [sp, #36]	; 0x24
 80074d8:	1a9a      	subs	r2, r3, r2
 80074da:	eba3 0901 	sub.w	r9, r3, r1
 80074de:	4591      	cmp	r9, r2
 80074e0:	bfa8      	it	ge
 80074e2:	4691      	movge	r9, r2
 80074e4:	f1b9 0f00 	cmp.w	r9, #0
 80074e8:	dc35      	bgt.n	8007556 <_printf_float+0x3ae>
 80074ea:	f04f 0800 	mov.w	r8, #0
 80074ee:	ea29 79e9 	bic.w	r9, r9, r9, asr #31
 80074f2:	f104 0a1a 	add.w	sl, r4, #26
 80074f6:	e9dd 2309 	ldrd	r2, r3, [sp, #36]	; 0x24
 80074fa:	1a9b      	subs	r3, r3, r2
 80074fc:	eba3 0309 	sub.w	r3, r3, r9
 8007500:	4543      	cmp	r3, r8
 8007502:	f77f af79 	ble.w	80073f8 <_printf_float+0x250>
 8007506:	2301      	movs	r3, #1
 8007508:	4652      	mov	r2, sl
 800750a:	4631      	mov	r1, r6
 800750c:	4628      	mov	r0, r5
 800750e:	47b8      	blx	r7
 8007510:	3001      	adds	r0, #1
 8007512:	f43f aeaa 	beq.w	800726a <_printf_float+0xc2>
 8007516:	f108 0801 	add.w	r8, r8, #1
 800751a:	e7ec      	b.n	80074f6 <_printf_float+0x34e>
 800751c:	4613      	mov	r3, r2
 800751e:	4631      	mov	r1, r6
 8007520:	4642      	mov	r2, r8
 8007522:	4628      	mov	r0, r5
 8007524:	47b8      	blx	r7
 8007526:	3001      	adds	r0, #1
 8007528:	d1c0      	bne.n	80074ac <_printf_float+0x304>
 800752a:	e69e      	b.n	800726a <_printf_float+0xc2>
 800752c:	2301      	movs	r3, #1
 800752e:	4631      	mov	r1, r6
 8007530:	4628      	mov	r0, r5
 8007532:	9205      	str	r2, [sp, #20]
 8007534:	47b8      	blx	r7
 8007536:	3001      	adds	r0, #1
 8007538:	f43f ae97 	beq.w	800726a <_printf_float+0xc2>
 800753c:	9a05      	ldr	r2, [sp, #20]
 800753e:	f10b 0b01 	add.w	fp, fp, #1
 8007542:	e7b9      	b.n	80074b8 <_printf_float+0x310>
 8007544:	ee18 3a10 	vmov	r3, s16
 8007548:	4652      	mov	r2, sl
 800754a:	4631      	mov	r1, r6
 800754c:	4628      	mov	r0, r5
 800754e:	47b8      	blx	r7
 8007550:	3001      	adds	r0, #1
 8007552:	d1be      	bne.n	80074d2 <_printf_float+0x32a>
 8007554:	e689      	b.n	800726a <_printf_float+0xc2>
 8007556:	9a05      	ldr	r2, [sp, #20]
 8007558:	464b      	mov	r3, r9
 800755a:	4442      	add	r2, r8
 800755c:	4631      	mov	r1, r6
 800755e:	4628      	mov	r0, r5
 8007560:	47b8      	blx	r7
 8007562:	3001      	adds	r0, #1
 8007564:	d1c1      	bne.n	80074ea <_printf_float+0x342>
 8007566:	e680      	b.n	800726a <_printf_float+0xc2>
 8007568:	9a0a      	ldr	r2, [sp, #40]	; 0x28
 800756a:	2a01      	cmp	r2, #1
 800756c:	dc01      	bgt.n	8007572 <_printf_float+0x3ca>
 800756e:	07db      	lsls	r3, r3, #31
 8007570:	d538      	bpl.n	80075e4 <_printf_float+0x43c>
 8007572:	2301      	movs	r3, #1
 8007574:	4642      	mov	r2, r8
 8007576:	4631      	mov	r1, r6
 8007578:	4628      	mov	r0, r5
 800757a:	47b8      	blx	r7
 800757c:	3001      	adds	r0, #1
 800757e:	f43f ae74 	beq.w	800726a <_printf_float+0xc2>
 8007582:	ee18 3a10 	vmov	r3, s16
 8007586:	4652      	mov	r2, sl
 8007588:	4631      	mov	r1, r6
 800758a:	4628      	mov	r0, r5
 800758c:	47b8      	blx	r7
 800758e:	3001      	adds	r0, #1
 8007590:	f43f ae6b 	beq.w	800726a <_printf_float+0xc2>
 8007594:	e9d4 0112 	ldrd	r0, r1, [r4, #72]	; 0x48
 8007598:	2200      	movs	r2, #0
 800759a:	2300      	movs	r3, #0
 800759c:	f7f9 fa9c 	bl	8000ad8 <__aeabi_dcmpeq>
 80075a0:	b9d8      	cbnz	r0, 80075da <_printf_float+0x432>
 80075a2:	9b0a      	ldr	r3, [sp, #40]	; 0x28
 80075a4:	f108 0201 	add.w	r2, r8, #1
 80075a8:	3b01      	subs	r3, #1
 80075aa:	4631      	mov	r1, r6
 80075ac:	4628      	mov	r0, r5
 80075ae:	47b8      	blx	r7
 80075b0:	3001      	adds	r0, #1
 80075b2:	d10e      	bne.n	80075d2 <_printf_float+0x42a>
 80075b4:	e659      	b.n	800726a <_printf_float+0xc2>
 80075b6:	2301      	movs	r3, #1
 80075b8:	4652      	mov	r2, sl
 80075ba:	4631      	mov	r1, r6
 80075bc:	4628      	mov	r0, r5
 80075be:	47b8      	blx	r7
 80075c0:	3001      	adds	r0, #1
 80075c2:	f43f ae52 	beq.w	800726a <_printf_float+0xc2>
 80075c6:	f108 0801 	add.w	r8, r8, #1
 80075ca:	9b0a      	ldr	r3, [sp, #40]	; 0x28
 80075cc:	3b01      	subs	r3, #1
 80075ce:	4543      	cmp	r3, r8
 80075d0:	dcf1      	bgt.n	80075b6 <_printf_float+0x40e>
 80075d2:	464b      	mov	r3, r9
 80075d4:	f104 0250 	add.w	r2, r4, #80	; 0x50
 80075d8:	e6dc      	b.n	8007394 <_printf_float+0x1ec>
 80075da:	f04f 0800 	mov.w	r8, #0
 80075de:	f104 0a1a 	add.w	sl, r4, #26
 80075e2:	e7f2      	b.n	80075ca <_printf_float+0x422>
 80075e4:	2301      	movs	r3, #1
 80075e6:	4642      	mov	r2, r8
 80075e8:	e7df      	b.n	80075aa <_printf_float+0x402>
 80075ea:	2301      	movs	r3, #1
 80075ec:	464a      	mov	r2, r9
 80075ee:	4631      	mov	r1, r6
 80075f0:	4628      	mov	r0, r5
 80075f2:	47b8      	blx	r7
 80075f4:	3001      	adds	r0, #1
 80075f6:	f43f ae38 	beq.w	800726a <_printf_float+0xc2>
 80075fa:	f108 0801 	add.w	r8, r8, #1
 80075fe:	68e3      	ldr	r3, [r4, #12]
 8007600:	990b      	ldr	r1, [sp, #44]	; 0x2c
 8007602:	1a5b      	subs	r3, r3, r1
 8007604:	4543      	cmp	r3, r8
 8007606:	dcf0      	bgt.n	80075ea <_printf_float+0x442>
 8007608:	e6fa      	b.n	8007400 <_printf_float+0x258>
 800760a:	f04f 0800 	mov.w	r8, #0
 800760e:	f104 0919 	add.w	r9, r4, #25
 8007612:	e7f4      	b.n	80075fe <_printf_float+0x456>

08007614 <_printf_common>:
 8007614:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
 8007618:	4616      	mov	r6, r2
 800761a:	4699      	mov	r9, r3
 800761c:	688a      	ldr	r2, [r1, #8]
 800761e:	690b      	ldr	r3, [r1, #16]
 8007620:	f8dd 8020 	ldr.w	r8, [sp, #32]
 8007624:	4293      	cmp	r3, r2
 8007626:	bfb8      	it	lt
 8007628:	4613      	movlt	r3, r2
 800762a:	6033      	str	r3, [r6, #0]
 800762c:	f891 2043 	ldrb.w	r2, [r1, #67]	; 0x43
 8007630:	4607      	mov	r7, r0
 8007632:	460c      	mov	r4, r1
 8007634:	b10a      	cbz	r2, 800763a <_printf_common+0x26>
 8007636:	3301      	adds	r3, #1
 8007638:	6033      	str	r3, [r6, #0]
 800763a:	6823      	ldr	r3, [r4, #0]
 800763c:	0699      	lsls	r1, r3, #26
 800763e:	bf42      	ittt	mi
 8007640:	6833      	ldrmi	r3, [r6, #0]
 8007642:	3302      	addmi	r3, #2
 8007644:	6033      	strmi	r3, [r6, #0]
 8007646:	6825      	ldr	r5, [r4, #0]
 8007648:	f015 0506 	ands.w	r5, r5, #6
 800764c:	d106      	bne.n	800765c <_printf_common+0x48>
 800764e:	f104 0a19 	add.w	sl, r4, #25
 8007652:	68e3      	ldr	r3, [r4, #12]
 8007654:	6832      	ldr	r2, [r6, #0]
 8007656:	1a9b      	subs	r3, r3, r2
 8007658:	42ab      	cmp	r3, r5
 800765a:	dc26      	bgt.n	80076aa <_printf_common+0x96>
 800765c:	f894 2043 	ldrb.w	r2, [r4, #67]	; 0x43
 8007660:	1e13      	subs	r3, r2, #0
 8007662:	6822      	ldr	r2, [r4, #0]
 8007664:	bf18      	it	ne
 8007666:	2301      	movne	r3, #1
 8007668:	0692      	lsls	r2, r2, #26
 800766a:	d42b      	bmi.n	80076c4 <_printf_common+0xb0>
 800766c:	f104 0243 	add.w	r2, r4, #67	; 0x43
 8007670:	4649      	mov	r1, r9
 8007672:	4638      	mov	r0, r7
 8007674:	47c0      	blx	r8
 8007676:	3001      	adds	r0, #1
 8007678:	d01e      	beq.n	80076b8 <_printf_common+0xa4>
 800767a:	6823      	ldr	r3, [r4, #0]
 800767c:	68e5      	ldr	r5, [r4, #12]
 800767e:	6832      	ldr	r2, [r6, #0]
 8007680:	f003 0306 	and.w	r3, r3, #6
 8007684:	2b04      	cmp	r3, #4
 8007686:	bf08      	it	eq
 8007688:	1aad      	subeq	r5, r5, r2
 800768a:	68a3      	ldr	r3, [r4, #8]
 800768c:	6922      	ldr	r2, [r4, #16]
 800768e:	bf0c      	ite	eq
 8007690:	ea25 75e5 	biceq.w	r5, r5, r5, asr #31
 8007694:	2500      	movne	r5, #0
 8007696:	4293      	cmp	r3, r2
 8007698:	bfc4      	itt	gt
 800769a:	1a9b      	subgt	r3, r3, r2
 800769c:	18ed      	addgt	r5, r5, r3
 800769e:	2600      	movs	r6, #0
 80076a0:	341a      	adds	r4, #26
 80076a2:	42b5      	cmp	r5, r6
 80076a4:	d11a      	bne.n	80076dc <_printf_common+0xc8>
 80076a6:	2000      	movs	r0, #0
 80076a8:	e008      	b.n	80076bc <_printf_common+0xa8>
 80076aa:	2301      	movs	r3, #1
 80076ac:	4652      	mov	r2, sl
 80076ae:	4649      	mov	r1, r9
 80076b0:	4638      	mov	r0, r7
 80076b2:	47c0      	blx	r8
 80076b4:	3001      	adds	r0, #1
 80076b6:	d103      	bne.n	80076c0 <_printf_common+0xac>
 80076b8:	f04f 30ff 	mov.w	r0, #4294967295
 80076bc:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
 80076c0:	3501      	adds	r5, #1
 80076c2:	e7c6      	b.n	8007652 <_printf_common+0x3e>
 80076c4:	18e1      	adds	r1, r4, r3
 80076c6:	1c5a      	adds	r2, r3, #1
 80076c8:	2030      	movs	r0, #48	; 0x30
 80076ca:	f881 0043 	strb.w	r0, [r1, #67]	; 0x43
 80076ce:	4422      	add	r2, r4
 80076d0:	f894 1045 	ldrb.w	r1, [r4, #69]	; 0x45
 80076d4:	f882 1043 	strb.w	r1, [r2, #67]	; 0x43
 80076d8:	3302      	adds	r3, #2
 80076da:	e7c7      	b.n	800766c <_printf_common+0x58>
 80076dc:	2301      	movs	r3, #1
 80076de:	4622      	mov	r2, r4
 80076e0:	4649      	mov	r1, r9
 80076e2:	4638      	mov	r0, r7
 80076e4:	47c0      	blx	r8
 80076e6:	3001      	adds	r0, #1
 80076e8:	d0e6      	beq.n	80076b8 <_printf_common+0xa4>
 80076ea:	3601      	adds	r6, #1
 80076ec:	e7d9      	b.n	80076a2 <_printf_common+0x8e>
	...

080076f0 <_printf_i>:
 80076f0:	e92d 47ff 	stmdb	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, lr}
 80076f4:	7e0f      	ldrb	r7, [r1, #24]
 80076f6:	9d0c      	ldr	r5, [sp, #48]	; 0x30
 80076f8:	2f78      	cmp	r7, #120	; 0x78
 80076fa:	4691      	mov	r9, r2
 80076fc:	4680      	mov	r8, r0
 80076fe:	460c      	mov	r4, r1
 8007700:	469a      	mov	sl, r3
 8007702:	f101 0243 	add.w	r2, r1, #67	; 0x43
 8007706:	d807      	bhi.n	8007718 <_printf_i+0x28>
 8007708:	2f62      	cmp	r7, #98	; 0x62
 800770a:	d80a      	bhi.n	8007722 <_printf_i+0x32>
 800770c:	2f00      	cmp	r7, #0
 800770e:	f000 80d8 	beq.w	80078c2 <_printf_i+0x1d2>
 8007712:	2f58      	cmp	r7, #88	; 0x58
 8007714:	f000 80a3 	beq.w	800785e <_printf_i+0x16e>
 8007718:	f104 0542 	add.w	r5, r4, #66	; 0x42
 800771c:	f884 7042 	strb.w	r7, [r4, #66]	; 0x42
 8007720:	e03a      	b.n	8007798 <_printf_i+0xa8>
 8007722:	f1a7 0363 	sub.w	r3, r7, #99	; 0x63
 8007726:	2b15      	cmp	r3, #21
 8007728:	d8f6      	bhi.n	8007718 <_printf_i+0x28>
 800772a:	a101      	add	r1, pc, #4	; (adr r1, 8007730 <_printf_i+0x40>)
 800772c:	f851 f023 	ldr.w	pc, [r1, r3, lsl #2]
 8007730:	08007789 	.word	0x08007789
 8007734:	0800779d 	.word	0x0800779d
 8007738:	08007719 	.word	0x08007719
 800773c:	08007719 	.word	0x08007719
 8007740:	08007719 	.word	0x08007719
 8007744:	08007719 	.word	0x08007719
 8007748:	0800779d 	.word	0x0800779d
 800774c:	08007719 	.word	0x08007719
 8007750:	08007719 	.word	0x08007719
 8007754:	08007719 	.word	0x08007719
 8007758:	08007719 	.word	0x08007719
 800775c:	080078a9 	.word	0x080078a9
 8007760:	080077cd 	.word	0x080077cd
 8007764:	0800788b 	.word	0x0800788b
 8007768:	08007719 	.word	0x08007719
 800776c:	08007719 	.word	0x08007719
 8007770:	080078cb 	.word	0x080078cb
 8007774:	08007719 	.word	0x08007719
 8007778:	080077cd 	.word	0x080077cd
 800777c:	08007719 	.word	0x08007719
 8007780:	08007719 	.word	0x08007719
 8007784:	08007893 	.word	0x08007893
 8007788:	682b      	ldr	r3, [r5, #0]
 800778a:	1d1a      	adds	r2, r3, #4
 800778c:	681b      	ldr	r3, [r3, #0]
 800778e:	602a      	str	r2, [r5, #0]
 8007790:	f104 0542 	add.w	r5, r4, #66	; 0x42
 8007794:	f884 3042 	strb.w	r3, [r4, #66]	; 0x42
 8007798:	2301      	movs	r3, #1
 800779a:	e0a3      	b.n	80078e4 <_printf_i+0x1f4>
 800779c:	6820      	ldr	r0, [r4, #0]
 800779e:	6829      	ldr	r1, [r5, #0]
 80077a0:	0606      	lsls	r6, r0, #24
 80077a2:	f101 0304 	add.w	r3, r1, #4
 80077a6:	d50a      	bpl.n	80077be <_printf_i+0xce>
 80077a8:	680e      	ldr	r6, [r1, #0]
 80077aa:	602b      	str	r3, [r5, #0]
 80077ac:	2e00      	cmp	r6, #0
 80077ae:	da03      	bge.n	80077b8 <_printf_i+0xc8>
 80077b0:	232d      	movs	r3, #45	; 0x2d
 80077b2:	4276      	negs	r6, r6
 80077b4:	f884 3043 	strb.w	r3, [r4, #67]	; 0x43
 80077b8:	485e      	ldr	r0, [pc, #376]	; (8007934 <_printf_i+0x244>)
 80077ba:	230a      	movs	r3, #10
 80077bc:	e019      	b.n	80077f2 <_printf_i+0x102>
 80077be:	680e      	ldr	r6, [r1, #0]
 80077c0:	602b      	str	r3, [r5, #0]
 80077c2:	f010 0f40 	tst.w	r0, #64	; 0x40
 80077c6:	bf18      	it	ne
 80077c8:	b236      	sxthne	r6, r6
 80077ca:	e7ef      	b.n	80077ac <_printf_i+0xbc>
 80077cc:	682b      	ldr	r3, [r5, #0]
 80077ce:	6820      	ldr	r0, [r4, #0]
 80077d0:	1d19      	adds	r1, r3, #4
 80077d2:	6029      	str	r1, [r5, #0]
 80077d4:	0601      	lsls	r1, r0, #24
 80077d6:	d501      	bpl.n	80077dc <_printf_i+0xec>
 80077d8:	681e      	ldr	r6, [r3, #0]
 80077da:	e002      	b.n	80077e2 <_printf_i+0xf2>
 80077dc:	0646      	lsls	r6, r0, #25
 80077de:	d5fb      	bpl.n	80077d8 <_printf_i+0xe8>
 80077e0:	881e      	ldrh	r6, [r3, #0]
 80077e2:	4854      	ldr	r0, [pc, #336]	; (8007934 <_printf_i+0x244>)
 80077e4:	2f6f      	cmp	r7, #111	; 0x6f
 80077e6:	bf0c      	ite	eq
 80077e8:	2308      	moveq	r3, #8
 80077ea:	230a      	movne	r3, #10
 80077ec:	2100      	movs	r1, #0
 80077ee:	f884 1043 	strb.w	r1, [r4, #67]	; 0x43
 80077f2:	6865      	ldr	r5, [r4, #4]
 80077f4:	60a5      	str	r5, [r4, #8]
 80077f6:	2d00      	cmp	r5, #0
 80077f8:	bfa2      	ittt	ge
 80077fa:	6821      	ldrge	r1, [r4, #0]
 80077fc:	f021 0104 	bicge.w	r1, r1, #4
 8007800:	6021      	strge	r1, [r4, #0]
 8007802:	b90e      	cbnz	r6, 8007808 <_printf_i+0x118>
 8007804:	2d00      	cmp	r5, #0
 8007806:	d04d      	beq.n	80078a4 <_printf_i+0x1b4>
 8007808:	4615      	mov	r5, r2
 800780a:	fbb6 f1f3 	udiv	r1, r6, r3
 800780e:	fb03 6711 	mls	r7, r3, r1, r6
 8007812:	5dc7      	ldrb	r7, [r0, r7]
 8007814:	f805 7d01 	strb.w	r7, [r5, #-1]!
 8007818:	4637      	mov	r7, r6
 800781a:	42bb      	cmp	r3, r7
 800781c:	460e      	mov	r6, r1
 800781e:	d9f4      	bls.n	800780a <_printf_i+0x11a>
 8007820:	2b08      	cmp	r3, #8
 8007822:	d10b      	bne.n	800783c <_printf_i+0x14c>
 8007824:	6823      	ldr	r3, [r4, #0]
 8007826:	07de      	lsls	r6, r3, #31
 8007828:	d508      	bpl.n	800783c <_printf_i+0x14c>
 800782a:	6923      	ldr	r3, [r4, #16]
 800782c:	6861      	ldr	r1, [r4, #4]
 800782e:	4299      	cmp	r1, r3
 8007830:	bfde      	ittt	le
 8007832:	2330      	movle	r3, #48	; 0x30
 8007834:	f805 3c01 	strble.w	r3, [r5, #-1]
 8007838:	f105 35ff 	addle.w	r5, r5, #4294967295
 800783c:	1b52      	subs	r2, r2, r5
 800783e:	6122      	str	r2, [r4, #16]
 8007840:	f8cd a000 	str.w	sl, [sp]
 8007844:	464b      	mov	r3, r9
 8007846:	aa03      	add	r2, sp, #12
 8007848:	4621      	mov	r1, r4
 800784a:	4640      	mov	r0, r8
 800784c:	f7ff fee2 	bl	8007614 <_printf_common>
 8007850:	3001      	adds	r0, #1
 8007852:	d14c      	bne.n	80078ee <_printf_i+0x1fe>
 8007854:	f04f 30ff 	mov.w	r0, #4294967295
 8007858:	b004      	add	sp, #16
 800785a:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
 800785e:	4835      	ldr	r0, [pc, #212]	; (8007934 <_printf_i+0x244>)
 8007860:	f881 7045 	strb.w	r7, [r1, #69]	; 0x45
 8007864:	6829      	ldr	r1, [r5, #0]
 8007866:	6823      	ldr	r3, [r4, #0]
 8007868:	f851 6b04 	ldr.w	r6, [r1], #4
 800786c:	6029      	str	r1, [r5, #0]
 800786e:	061d      	lsls	r5, r3, #24
 8007870:	d514      	bpl.n	800789c <_printf_i+0x1ac>
 8007872:	07df      	lsls	r7, r3, #31
 8007874:	bf44      	itt	mi
 8007876:	f043 0320 	orrmi.w	r3, r3, #32
 800787a:	6023      	strmi	r3, [r4, #0]
 800787c:	b91e      	cbnz	r6, 8007886 <_printf_i+0x196>
 800787e:	6823      	ldr	r3, [r4, #0]
 8007880:	f023 0320 	bic.w	r3, r3, #32
 8007884:	6023      	str	r3, [r4, #0]
 8007886:	2310      	movs	r3, #16
 8007888:	e7b0      	b.n	80077ec <_printf_i+0xfc>
 800788a:	6823      	ldr	r3, [r4, #0]
 800788c:	f043 0320 	orr.w	r3, r3, #32
 8007890:	6023      	str	r3, [r4, #0]
 8007892:	2378      	movs	r3, #120	; 0x78
 8007894:	4828      	ldr	r0, [pc, #160]	; (8007938 <_printf_i+0x248>)
 8007896:	f884 3045 	strb.w	r3, [r4, #69]	; 0x45
 800789a:	e7e3      	b.n	8007864 <_printf_i+0x174>
 800789c:	0659      	lsls	r1, r3, #25
 800789e:	bf48      	it	mi
 80078a0:	b2b6      	uxthmi	r6, r6
 80078a2:	e7e6      	b.n	8007872 <_printf_i+0x182>
 80078a4:	4615      	mov	r5, r2
 80078a6:	e7bb      	b.n	8007820 <_printf_i+0x130>
 80078a8:	682b      	ldr	r3, [r5, #0]
 80078aa:	6826      	ldr	r6, [r4, #0]
 80078ac:	6961      	ldr	r1, [r4, #20]
 80078ae:	1d18      	adds	r0, r3, #4
 80078b0:	6028      	str	r0, [r5, #0]
 80078b2:	0635      	lsls	r5, r6, #24
 80078b4:	681b      	ldr	r3, [r3, #0]
 80078b6:	d501      	bpl.n	80078bc <_printf_i+0x1cc>
 80078b8:	6019      	str	r1, [r3, #0]
 80078ba:	e002      	b.n	80078c2 <_printf_i+0x1d2>
 80078bc:	0670      	lsls	r0, r6, #25
 80078be:	d5fb      	bpl.n	80078b8 <_printf_i+0x1c8>
 80078c0:	8019      	strh	r1, [r3, #0]
 80078c2:	2300      	movs	r3, #0
 80078c4:	6123      	str	r3, [r4, #16]
 80078c6:	4615      	mov	r5, r2
 80078c8:	e7ba      	b.n	8007840 <_printf_i+0x150>
 80078ca:	682b      	ldr	r3, [r5, #0]
 80078cc:	1d1a      	adds	r2, r3, #4
 80078ce:	602a      	str	r2, [r5, #0]
 80078d0:	681d      	ldr	r5, [r3, #0]
 80078d2:	6862      	ldr	r2, [r4, #4]
 80078d4:	2100      	movs	r1, #0
 80078d6:	4628      	mov	r0, r5
 80078d8:	f7f8 fc8a 	bl	80001f0 <memchr>
 80078dc:	b108      	cbz	r0, 80078e2 <_printf_i+0x1f2>
 80078de:	1b40      	subs	r0, r0, r5
 80078e0:	6060      	str	r0, [r4, #4]
 80078e2:	6863      	ldr	r3, [r4, #4]
 80078e4:	6123      	str	r3, [r4, #16]
 80078e6:	2300      	movs	r3, #0
 80078e8:	f884 3043 	strb.w	r3, [r4, #67]	; 0x43
 80078ec:	e7a8      	b.n	8007840 <_printf_i+0x150>
 80078ee:	6923      	ldr	r3, [r4, #16]
 80078f0:	462a      	mov	r2, r5
 80078f2:	4649      	mov	r1, r9
 80078f4:	4640      	mov	r0, r8
 80078f6:	47d0      	blx	sl
 80078f8:	3001      	adds	r0, #1
 80078fa:	d0ab      	beq.n	8007854 <_printf_i+0x164>
 80078fc:	6823      	ldr	r3, [r4, #0]
 80078fe:	079b      	lsls	r3, r3, #30
 8007900:	d413      	bmi.n	800792a <_printf_i+0x23a>
 8007902:	68e0      	ldr	r0, [r4, #12]
 8007904:	9b03      	ldr	r3, [sp, #12]
 8007906:	4298      	cmp	r0, r3
 8007908:	bfb8      	it	lt
 800790a:	4618      	movlt	r0, r3
 800790c:	e7a4      	b.n	8007858 <_printf_i+0x168>
 800790e:	2301      	movs	r3, #1
 8007910:	4632      	mov	r2, r6
 8007912:	4649      	mov	r1, r9
 8007914:	4640      	mov	r0, r8
 8007916:	47d0      	blx	sl
 8007918:	3001      	adds	r0, #1
 800791a:	d09b      	beq.n	8007854 <_printf_i+0x164>
 800791c:	3501      	adds	r5, #1
 800791e:	68e3      	ldr	r3, [r4, #12]
 8007920:	9903      	ldr	r1, [sp, #12]
 8007922:	1a5b      	subs	r3, r3, r1
 8007924:	42ab      	cmp	r3, r5
 8007926:	dcf2      	bgt.n	800790e <_printf_i+0x21e>
 8007928:	e7eb      	b.n	8007902 <_printf_i+0x212>
 800792a:	2500      	movs	r5, #0
 800792c:	f104 0619 	add.w	r6, r4, #25
 8007930:	e7f5      	b.n	800791e <_printf_i+0x22e>
 8007932:	bf00      	nop
 8007934:	0800a9be 	.word	0x0800a9be
 8007938:	0800a9cf 	.word	0x0800a9cf

0800793c <sniprintf>:
 800793c:	b40c      	push	{r2, r3}
 800793e:	b530      	push	{r4, r5, lr}
 8007940:	4b17      	ldr	r3, [pc, #92]	; (80079a0 <sniprintf+0x64>)
 8007942:	1e0c      	subs	r4, r1, #0
 8007944:	681d      	ldr	r5, [r3, #0]
 8007946:	b09d      	sub	sp, #116	; 0x74
 8007948:	da08      	bge.n	800795c <sniprintf+0x20>
 800794a:	238b      	movs	r3, #139	; 0x8b
 800794c:	602b      	str	r3, [r5, #0]
 800794e:	f04f 30ff 	mov.w	r0, #4294967295
 8007952:	b01d      	add	sp, #116	; 0x74
 8007954:	e8bd 4030 	ldmia.w	sp!, {r4, r5, lr}
 8007958:	b002      	add	sp, #8
 800795a:	4770      	bx	lr
 800795c:	f44f 7302 	mov.w	r3, #520	; 0x208
 8007960:	f8ad 3014 	strh.w	r3, [sp, #20]
 8007964:	bf14      	ite	ne
 8007966:	f104 33ff 	addne.w	r3, r4, #4294967295
 800796a:	4623      	moveq	r3, r4
 800796c:	9304      	str	r3, [sp, #16]
 800796e:	9307      	str	r3, [sp, #28]
 8007970:	f64f 73ff 	movw	r3, #65535	; 0xffff
 8007974:	9002      	str	r0, [sp, #8]
 8007976:	9006      	str	r0, [sp, #24]
 8007978:	f8ad 3016 	strh.w	r3, [sp, #22]
 800797c:	9a20      	ldr	r2, [sp, #128]	; 0x80
 800797e:	ab21      	add	r3, sp, #132	; 0x84
 8007980:	a902      	add	r1, sp, #8
 8007982:	4628      	mov	r0, r5
 8007984:	9301      	str	r3, [sp, #4]
 8007986:	f001 fb8b 	bl	80090a0 <_svfiprintf_r>
 800798a:	1c43      	adds	r3, r0, #1
 800798c:	bfbc      	itt	lt
 800798e:	238b      	movlt	r3, #139	; 0x8b
 8007990:	602b      	strlt	r3, [r5, #0]
 8007992:	2c00      	cmp	r4, #0
 8007994:	d0dd      	beq.n	8007952 <sniprintf+0x16>
 8007996:	9b02      	ldr	r3, [sp, #8]
 8007998:	2200      	movs	r2, #0
 800799a:	701a      	strb	r2, [r3, #0]
 800799c:	e7d9      	b.n	8007952 <sniprintf+0x16>
 800799e:	bf00      	nop
 80079a0:	20000050 	.word	0x20000050

080079a4 <siprintf>:
 80079a4:	b40e      	push	{r1, r2, r3}
 80079a6:	b500      	push	{lr}
 80079a8:	b09c      	sub	sp, #112	; 0x70
 80079aa:	ab1d      	add	r3, sp, #116	; 0x74
 80079ac:	9002      	str	r0, [sp, #8]
 80079ae:	9006      	str	r0, [sp, #24]
 80079b0:	f06f 4100 	mvn.w	r1, #2147483648	; 0x80000000
 80079b4:	4809      	ldr	r0, [pc, #36]	; (80079dc <siprintf+0x38>)
 80079b6:	9107      	str	r1, [sp, #28]
 80079b8:	9104      	str	r1, [sp, #16]
 80079ba:	4909      	ldr	r1, [pc, #36]	; (80079e0 <siprintf+0x3c>)
 80079bc:	f853 2b04 	ldr.w	r2, [r3], #4
 80079c0:	9105      	str	r1, [sp, #20]
 80079c2:	6800      	ldr	r0, [r0, #0]
 80079c4:	9301      	str	r3, [sp, #4]
 80079c6:	a902      	add	r1, sp, #8
 80079c8:	f001 fb6a 	bl	80090a0 <_svfiprintf_r>
 80079cc:	9b02      	ldr	r3, [sp, #8]
 80079ce:	2200      	movs	r2, #0
 80079d0:	701a      	strb	r2, [r3, #0]
 80079d2:	b01c      	add	sp, #112	; 0x70
 80079d4:	f85d eb04 	ldr.w	lr, [sp], #4
 80079d8:	b003      	add	sp, #12
 80079da:	4770      	bx	lr
 80079dc:	20000050 	.word	0x20000050
 80079e0:	ffff0208 	.word	0xffff0208

080079e4 <quorem>:
 80079e4:	e92d 4ff7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
 80079e8:	6903      	ldr	r3, [r0, #16]
 80079ea:	690c      	ldr	r4, [r1, #16]
 80079ec:	42a3      	cmp	r3, r4
 80079ee:	4607      	mov	r7, r0
 80079f0:	f2c0 8081 	blt.w	8007af6 <quorem+0x112>
 80079f4:	3c01      	subs	r4, #1
 80079f6:	f101 0814 	add.w	r8, r1, #20
 80079fa:	f100 0514 	add.w	r5, r0, #20
 80079fe:	eb05 0384 	add.w	r3, r5, r4, lsl #2
 8007a02:	9301      	str	r3, [sp, #4]
 8007a04:	f858 3024 	ldr.w	r3, [r8, r4, lsl #2]
 8007a08:	f855 2024 	ldr.w	r2, [r5, r4, lsl #2]
 8007a0c:	3301      	adds	r3, #1
 8007a0e:	429a      	cmp	r2, r3
 8007a10:	ea4f 0b84 	mov.w	fp, r4, lsl #2
 8007a14:	eb08 0984 	add.w	r9, r8, r4, lsl #2
 8007a18:	fbb2 f6f3 	udiv	r6, r2, r3
 8007a1c:	d331      	bcc.n	8007a82 <quorem+0x9e>
 8007a1e:	f04f 0e00 	mov.w	lr, #0
 8007a22:	4640      	mov	r0, r8
 8007a24:	46ac      	mov	ip, r5
 8007a26:	46f2      	mov	sl, lr
 8007a28:	f850 2b04 	ldr.w	r2, [r0], #4
 8007a2c:	b293      	uxth	r3, r2
 8007a2e:	fb06 e303 	mla	r3, r6, r3, lr
 8007a32:	ea4f 4e13 	mov.w	lr, r3, lsr #16
 8007a36:	b29b      	uxth	r3, r3
 8007a38:	ebaa 0303 	sub.w	r3, sl, r3
 8007a3c:	f8dc a000 	ldr.w	sl, [ip]
 8007a40:	0c12      	lsrs	r2, r2, #16
 8007a42:	fa13 f38a 	uxtah	r3, r3, sl
 8007a46:	fb06 e202 	mla	r2, r6, r2, lr
 8007a4a:	9300      	str	r3, [sp, #0]
 8007a4c:	9b00      	ldr	r3, [sp, #0]
 8007a4e:	ea4f 4e12 	mov.w	lr, r2, lsr #16
 8007a52:	b292      	uxth	r2, r2
 8007a54:	ebc2 421a 	rsb	r2, r2, sl, lsr #16
 8007a58:	eb02 4223 	add.w	r2, r2, r3, asr #16
 8007a5c:	f8bd 3000 	ldrh.w	r3, [sp]
 8007a60:	4581      	cmp	r9, r0
 8007a62:	ea43 4302 	orr.w	r3, r3, r2, lsl #16
 8007a66:	f84c 3b04 	str.w	r3, [ip], #4
 8007a6a:	ea4f 4a22 	mov.w	sl, r2, asr #16
 8007a6e:	d2db      	bcs.n	8007a28 <quorem+0x44>
 8007a70:	f855 300b 	ldr.w	r3, [r5, fp]
 8007a74:	b92b      	cbnz	r3, 8007a82 <quorem+0x9e>
 8007a76:	9b01      	ldr	r3, [sp, #4]
 8007a78:	3b04      	subs	r3, #4
 8007a7a:	429d      	cmp	r5, r3
 8007a7c:	461a      	mov	r2, r3
 8007a7e:	d32e      	bcc.n	8007ade <quorem+0xfa>
 8007a80:	613c      	str	r4, [r7, #16]
 8007a82:	4638      	mov	r0, r7
 8007a84:	f001 f8b8 	bl	8008bf8 <__mcmp>
 8007a88:	2800      	cmp	r0, #0
 8007a8a:	db24      	blt.n	8007ad6 <quorem+0xf2>
 8007a8c:	3601      	adds	r6, #1
 8007a8e:	4628      	mov	r0, r5
 8007a90:	f04f 0c00 	mov.w	ip, #0
 8007a94:	f858 2b04 	ldr.w	r2, [r8], #4
 8007a98:	f8d0 e000 	ldr.w	lr, [r0]
 8007a9c:	b293      	uxth	r3, r2
 8007a9e:	ebac 0303 	sub.w	r3, ip, r3
 8007aa2:	0c12      	lsrs	r2, r2, #16
 8007aa4:	fa13 f38e 	uxtah	r3, r3, lr
 8007aa8:	ebc2 421e 	rsb	r2, r2, lr, lsr #16
 8007aac:	eb02 4223 	add.w	r2, r2, r3, asr #16
 8007ab0:	b29b      	uxth	r3, r3
 8007ab2:	ea43 4302 	orr.w	r3, r3, r2, lsl #16
 8007ab6:	45c1      	cmp	r9, r8
 8007ab8:	f840 3b04 	str.w	r3, [r0], #4
 8007abc:	ea4f 4c22 	mov.w	ip, r2, asr #16
 8007ac0:	d2e8      	bcs.n	8007a94 <quorem+0xb0>
 8007ac2:	f855 2024 	ldr.w	r2, [r5, r4, lsl #2]
 8007ac6:	eb05 0384 	add.w	r3, r5, r4, lsl #2
 8007aca:	b922      	cbnz	r2, 8007ad6 <quorem+0xf2>
 8007acc:	3b04      	subs	r3, #4
 8007ace:	429d      	cmp	r5, r3
 8007ad0:	461a      	mov	r2, r3
 8007ad2:	d30a      	bcc.n	8007aea <quorem+0x106>
 8007ad4:	613c      	str	r4, [r7, #16]
 8007ad6:	4630      	mov	r0, r6
 8007ad8:	b003      	add	sp, #12
 8007ada:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
 8007ade:	6812      	ldr	r2, [r2, #0]
 8007ae0:	3b04      	subs	r3, #4
 8007ae2:	2a00      	cmp	r2, #0
 8007ae4:	d1cc      	bne.n	8007a80 <quorem+0x9c>
 8007ae6:	3c01      	subs	r4, #1
 8007ae8:	e7c7      	b.n	8007a7a <quorem+0x96>
 8007aea:	6812      	ldr	r2, [r2, #0]
 8007aec:	3b04      	subs	r3, #4
 8007aee:	2a00      	cmp	r2, #0
 8007af0:	d1f0      	bne.n	8007ad4 <quorem+0xf0>
 8007af2:	3c01      	subs	r4, #1
 8007af4:	e7eb      	b.n	8007ace <quorem+0xea>
 8007af6:	2000      	movs	r0, #0
 8007af8:	e7ee      	b.n	8007ad8 <quorem+0xf4>
 8007afa:	0000      	movs	r0, r0
 8007afc:	0000      	movs	r0, r0
	...

08007b00 <_dtoa_r>:
 8007b00:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
 8007b04:	ed2d 8b04 	vpush	{d8-d9}
 8007b08:	ec57 6b10 	vmov	r6, r7, d0
 8007b0c:	b093      	sub	sp, #76	; 0x4c
 8007b0e:	6a45      	ldr	r5, [r0, #36]	; 0x24
 8007b10:	f8dd 8080 	ldr.w	r8, [sp, #128]	; 0x80
 8007b14:	9106      	str	r1, [sp, #24]
 8007b16:	ee10 aa10 	vmov	sl, s0
 8007b1a:	4604      	mov	r4, r0
 8007b1c:	9209      	str	r2, [sp, #36]	; 0x24
 8007b1e:	930c      	str	r3, [sp, #48]	; 0x30
 8007b20:	46bb      	mov	fp, r7
 8007b22:	b975      	cbnz	r5, 8007b42 <_dtoa_r+0x42>
 8007b24:	2010      	movs	r0, #16
 8007b26:	f000 fddd 	bl	80086e4 <malloc>
 8007b2a:	4602      	mov	r2, r0
 8007b2c:	6260      	str	r0, [r4, #36]	; 0x24
 8007b2e:	b920      	cbnz	r0, 8007b3a <_dtoa_r+0x3a>
 8007b30:	4ba7      	ldr	r3, [pc, #668]	; (8007dd0 <_dtoa_r+0x2d0>)
 8007b32:	21ea      	movs	r1, #234	; 0xea
 8007b34:	48a7      	ldr	r0, [pc, #668]	; (8007dd4 <_dtoa_r+0x2d4>)
 8007b36:	f001 fbc3 	bl	80092c0 <__assert_func>
 8007b3a:	e9c0 5501 	strd	r5, r5, [r0, #4]
 8007b3e:	6005      	str	r5, [r0, #0]
 8007b40:	60c5      	str	r5, [r0, #12]
 8007b42:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8007b44:	6819      	ldr	r1, [r3, #0]
 8007b46:	b151      	cbz	r1, 8007b5e <_dtoa_r+0x5e>
 8007b48:	685a      	ldr	r2, [r3, #4]
 8007b4a:	604a      	str	r2, [r1, #4]
 8007b4c:	2301      	movs	r3, #1
 8007b4e:	4093      	lsls	r3, r2
 8007b50:	608b      	str	r3, [r1, #8]
 8007b52:	4620      	mov	r0, r4
 8007b54:	f000 fe0e 	bl	8008774 <_Bfree>
 8007b58:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8007b5a:	2200      	movs	r2, #0
 8007b5c:	601a      	str	r2, [r3, #0]
 8007b5e:	1e3b      	subs	r3, r7, #0
 8007b60:	bfaa      	itet	ge
 8007b62:	2300      	movge	r3, #0
 8007b64:	f023 4b00 	biclt.w	fp, r3, #2147483648	; 0x80000000
 8007b68:	f8c8 3000 	strge.w	r3, [r8]
 8007b6c:	4b9a      	ldr	r3, [pc, #616]	; (8007dd8 <_dtoa_r+0x2d8>)
 8007b6e:	bfbc      	itt	lt
 8007b70:	2201      	movlt	r2, #1
 8007b72:	f8c8 2000 	strlt.w	r2, [r8]
 8007b76:	ea33 030b 	bics.w	r3, r3, fp
 8007b7a:	d11b      	bne.n	8007bb4 <_dtoa_r+0xb4>
 8007b7c:	9a0c      	ldr	r2, [sp, #48]	; 0x30
 8007b7e:	f242 730f 	movw	r3, #9999	; 0x270f
 8007b82:	6013      	str	r3, [r2, #0]
 8007b84:	f3cb 0313 	ubfx	r3, fp, #0, #20
 8007b88:	4333      	orrs	r3, r6
 8007b8a:	f000 8592 	beq.w	80086b2 <_dtoa_r+0xbb2>
 8007b8e:	9b21      	ldr	r3, [sp, #132]	; 0x84
 8007b90:	b963      	cbnz	r3, 8007bac <_dtoa_r+0xac>
 8007b92:	4b92      	ldr	r3, [pc, #584]	; (8007ddc <_dtoa_r+0x2dc>)
 8007b94:	e022      	b.n	8007bdc <_dtoa_r+0xdc>
 8007b96:	4b92      	ldr	r3, [pc, #584]	; (8007de0 <_dtoa_r+0x2e0>)
 8007b98:	9301      	str	r3, [sp, #4]
 8007b9a:	3308      	adds	r3, #8
 8007b9c:	9a21      	ldr	r2, [sp, #132]	; 0x84
 8007b9e:	6013      	str	r3, [r2, #0]
 8007ba0:	9801      	ldr	r0, [sp, #4]
 8007ba2:	b013      	add	sp, #76	; 0x4c
 8007ba4:	ecbd 8b04 	vpop	{d8-d9}
 8007ba8:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
 8007bac:	4b8b      	ldr	r3, [pc, #556]	; (8007ddc <_dtoa_r+0x2dc>)
 8007bae:	9301      	str	r3, [sp, #4]
 8007bb0:	3303      	adds	r3, #3
 8007bb2:	e7f3      	b.n	8007b9c <_dtoa_r+0x9c>
 8007bb4:	2200      	movs	r2, #0
 8007bb6:	2300      	movs	r3, #0
 8007bb8:	4650      	mov	r0, sl
 8007bba:	4659      	mov	r1, fp
 8007bbc:	f7f8 ff8c 	bl	8000ad8 <__aeabi_dcmpeq>
 8007bc0:	ec4b ab19 	vmov	d9, sl, fp
 8007bc4:	4680      	mov	r8, r0
 8007bc6:	b158      	cbz	r0, 8007be0 <_dtoa_r+0xe0>
 8007bc8:	9a0c      	ldr	r2, [sp, #48]	; 0x30
 8007bca:	2301      	movs	r3, #1
 8007bcc:	6013      	str	r3, [r2, #0]
 8007bce:	9b21      	ldr	r3, [sp, #132]	; 0x84
 8007bd0:	2b00      	cmp	r3, #0
 8007bd2:	f000 856b 	beq.w	80086ac <_dtoa_r+0xbac>
 8007bd6:	4883      	ldr	r0, [pc, #524]	; (8007de4 <_dtoa_r+0x2e4>)
 8007bd8:	6018      	str	r0, [r3, #0]
 8007bda:	1e43      	subs	r3, r0, #1
 8007bdc:	9301      	str	r3, [sp, #4]
 8007bde:	e7df      	b.n	8007ba0 <_dtoa_r+0xa0>
 8007be0:	ec4b ab10 	vmov	d0, sl, fp
 8007be4:	aa10      	add	r2, sp, #64	; 0x40
 8007be6:	a911      	add	r1, sp, #68	; 0x44
 8007be8:	4620      	mov	r0, r4
 8007bea:	f001 f8ab 	bl	8008d44 <__d2b>
 8007bee:	f3cb 550a 	ubfx	r5, fp, #20, #11
 8007bf2:	ee08 0a10 	vmov	s16, r0
 8007bf6:	2d00      	cmp	r5, #0
 8007bf8:	f000 8084 	beq.w	8007d04 <_dtoa_r+0x204>
 8007bfc:	ee19 3a90 	vmov	r3, s19
 8007c00:	f3c3 0313 	ubfx	r3, r3, #0, #20
 8007c04:	f043 577f 	orr.w	r7, r3, #1069547520	; 0x3fc00000
 8007c08:	4656      	mov	r6, sl
 8007c0a:	f447 1740 	orr.w	r7, r7, #3145728	; 0x300000
 8007c0e:	f2a5 35ff 	subw	r5, r5, #1023	; 0x3ff
 8007c12:	f8cd 8038 	str.w	r8, [sp, #56]	; 0x38
 8007c16:	4b74      	ldr	r3, [pc, #464]	; (8007de8 <_dtoa_r+0x2e8>)
 8007c18:	2200      	movs	r2, #0
 8007c1a:	4630      	mov	r0, r6
 8007c1c:	4639      	mov	r1, r7
 8007c1e:	f7f8 fb3b 	bl	8000298 <__aeabi_dsub>
 8007c22:	a365      	add	r3, pc, #404	; (adr r3, 8007db8 <_dtoa_r+0x2b8>)
 8007c24:	e9d3 2300 	ldrd	r2, r3, [r3]
 8007c28:	f7f8 fcee 	bl	8000608 <__aeabi_dmul>
 8007c2c:	a364      	add	r3, pc, #400	; (adr r3, 8007dc0 <_dtoa_r+0x2c0>)
 8007c2e:	e9d3 2300 	ldrd	r2, r3, [r3]
 8007c32:	f7f8 fb33 	bl	800029c <__adddf3>
 8007c36:	4606      	mov	r6, r0
 8007c38:	4628      	mov	r0, r5
 8007c3a:	460f      	mov	r7, r1
 8007c3c:	f7f8 fc7a 	bl	8000534 <__aeabi_i2d>
 8007c40:	a361      	add	r3, pc, #388	; (adr r3, 8007dc8 <_dtoa_r+0x2c8>)
 8007c42:	e9d3 2300 	ldrd	r2, r3, [r3]
 8007c46:	f7f8 fcdf 	bl	8000608 <__aeabi_dmul>
 8007c4a:	4602      	mov	r2, r0
 8007c4c:	460b      	mov	r3, r1
 8007c4e:	4630      	mov	r0, r6
 8007c50:	4639      	mov	r1, r7
 8007c52:	f7f8 fb23 	bl	800029c <__adddf3>
 8007c56:	4606      	mov	r6, r0
 8007c58:	460f      	mov	r7, r1
 8007c5a:	f7f8 ff85 	bl	8000b68 <__aeabi_d2iz>
 8007c5e:	2200      	movs	r2, #0
 8007c60:	9000      	str	r0, [sp, #0]
 8007c62:	2300      	movs	r3, #0
 8007c64:	4630      	mov	r0, r6
 8007c66:	4639      	mov	r1, r7
 8007c68:	f7f8 ff40 	bl	8000aec <__aeabi_dcmplt>
 8007c6c:	b150      	cbz	r0, 8007c84 <_dtoa_r+0x184>
 8007c6e:	9800      	ldr	r0, [sp, #0]
 8007c70:	f7f8 fc60 	bl	8000534 <__aeabi_i2d>
 8007c74:	4632      	mov	r2, r6
 8007c76:	463b      	mov	r3, r7
 8007c78:	f7f8 ff2e 	bl	8000ad8 <__aeabi_dcmpeq>
 8007c7c:	b910      	cbnz	r0, 8007c84 <_dtoa_r+0x184>
 8007c7e:	9b00      	ldr	r3, [sp, #0]
 8007c80:	3b01      	subs	r3, #1
 8007c82:	9300      	str	r3, [sp, #0]
 8007c84:	9b00      	ldr	r3, [sp, #0]
 8007c86:	2b16      	cmp	r3, #22
 8007c88:	d85a      	bhi.n	8007d40 <_dtoa_r+0x240>
 8007c8a:	9a00      	ldr	r2, [sp, #0]
 8007c8c:	4b57      	ldr	r3, [pc, #348]	; (8007dec <_dtoa_r+0x2ec>)
 8007c8e:	eb03 03c2 	add.w	r3, r3, r2, lsl #3
 8007c92:	e9d3 2300 	ldrd	r2, r3, [r3]
 8007c96:	ec51 0b19 	vmov	r0, r1, d9
 8007c9a:	f7f8 ff27 	bl	8000aec <__aeabi_dcmplt>
 8007c9e:	2800      	cmp	r0, #0
 8007ca0:	d050      	beq.n	8007d44 <_dtoa_r+0x244>
 8007ca2:	9b00      	ldr	r3, [sp, #0]
 8007ca4:	3b01      	subs	r3, #1
 8007ca6:	9300      	str	r3, [sp, #0]
 8007ca8:	2300      	movs	r3, #0
 8007caa:	930b      	str	r3, [sp, #44]	; 0x2c
 8007cac:	9b10      	ldr	r3, [sp, #64]	; 0x40
 8007cae:	1b5d      	subs	r5, r3, r5
 8007cb0:	1e6b      	subs	r3, r5, #1
 8007cb2:	9305      	str	r3, [sp, #20]
 8007cb4:	bf45      	ittet	mi
 8007cb6:	f1c5 0301 	rsbmi	r3, r5, #1
 8007cba:	9304      	strmi	r3, [sp, #16]
 8007cbc:	2300      	movpl	r3, #0
 8007cbe:	2300      	movmi	r3, #0
 8007cc0:	bf4c      	ite	mi
 8007cc2:	9305      	strmi	r3, [sp, #20]
 8007cc4:	9304      	strpl	r3, [sp, #16]
 8007cc6:	9b00      	ldr	r3, [sp, #0]
 8007cc8:	2b00      	cmp	r3, #0
 8007cca:	db3d      	blt.n	8007d48 <_dtoa_r+0x248>
 8007ccc:	9b05      	ldr	r3, [sp, #20]
 8007cce:	9a00      	ldr	r2, [sp, #0]
 8007cd0:	920a      	str	r2, [sp, #40]	; 0x28
 8007cd2:	4413      	add	r3, r2
 8007cd4:	9305      	str	r3, [sp, #20]
 8007cd6:	2300      	movs	r3, #0
 8007cd8:	9307      	str	r3, [sp, #28]
 8007cda:	9b06      	ldr	r3, [sp, #24]
 8007cdc:	2b09      	cmp	r3, #9
 8007cde:	f200 8089 	bhi.w	8007df4 <_dtoa_r+0x2f4>
 8007ce2:	2b05      	cmp	r3, #5
 8007ce4:	bfc4      	itt	gt
 8007ce6:	3b04      	subgt	r3, #4
 8007ce8:	9306      	strgt	r3, [sp, #24]
 8007cea:	9b06      	ldr	r3, [sp, #24]
 8007cec:	f1a3 0302 	sub.w	r3, r3, #2
 8007cf0:	bfcc      	ite	gt
 8007cf2:	2500      	movgt	r5, #0
 8007cf4:	2501      	movle	r5, #1
 8007cf6:	2b03      	cmp	r3, #3
 8007cf8:	f200 8087 	bhi.w	8007e0a <_dtoa_r+0x30a>
 8007cfc:	e8df f003 	tbb	[pc, r3]
 8007d00:	59383a2d 	.word	0x59383a2d
 8007d04:	e9dd 5310 	ldrd	r5, r3, [sp, #64]	; 0x40
 8007d08:	441d      	add	r5, r3
 8007d0a:	f205 4332 	addw	r3, r5, #1074	; 0x432
 8007d0e:	2b20      	cmp	r3, #32
 8007d10:	bfc1      	itttt	gt
 8007d12:	f1c3 0340 	rsbgt	r3, r3, #64	; 0x40
 8007d16:	f205 4012 	addwgt	r0, r5, #1042	; 0x412
 8007d1a:	fa0b f303 	lslgt.w	r3, fp, r3
 8007d1e:	fa26 f000 	lsrgt.w	r0, r6, r0
 8007d22:	bfda      	itte	le
 8007d24:	f1c3 0320 	rsble	r3, r3, #32
 8007d28:	fa06 f003 	lslle.w	r0, r6, r3
 8007d2c:	4318      	orrgt	r0, r3
 8007d2e:	f7f8 fbf1 	bl	8000514 <__aeabi_ui2d>
 8007d32:	2301      	movs	r3, #1
 8007d34:	4606      	mov	r6, r0
 8007d36:	f1a1 77f8 	sub.w	r7, r1, #32505856	; 0x1f00000
 8007d3a:	3d01      	subs	r5, #1
 8007d3c:	930e      	str	r3, [sp, #56]	; 0x38
 8007d3e:	e76a      	b.n	8007c16 <_dtoa_r+0x116>
 8007d40:	2301      	movs	r3, #1
 8007d42:	e7b2      	b.n	8007caa <_dtoa_r+0x1aa>
 8007d44:	900b      	str	r0, [sp, #44]	; 0x2c
 8007d46:	e7b1      	b.n	8007cac <_dtoa_r+0x1ac>
 8007d48:	9b04      	ldr	r3, [sp, #16]
 8007d4a:	9a00      	ldr	r2, [sp, #0]
 8007d4c:	1a9b      	subs	r3, r3, r2
 8007d4e:	9304      	str	r3, [sp, #16]
 8007d50:	4253      	negs	r3, r2
 8007d52:	9307      	str	r3, [sp, #28]
 8007d54:	2300      	movs	r3, #0
 8007d56:	930a      	str	r3, [sp, #40]	; 0x28
 8007d58:	e7bf      	b.n	8007cda <_dtoa_r+0x1da>
 8007d5a:	2300      	movs	r3, #0
 8007d5c:	9308      	str	r3, [sp, #32]
 8007d5e:	9b09      	ldr	r3, [sp, #36]	; 0x24
 8007d60:	2b00      	cmp	r3, #0
 8007d62:	dc55      	bgt.n	8007e10 <_dtoa_r+0x310>
 8007d64:	2301      	movs	r3, #1
 8007d66:	e9cd 3302 	strd	r3, r3, [sp, #8]
 8007d6a:	461a      	mov	r2, r3
 8007d6c:	9209      	str	r2, [sp, #36]	; 0x24
 8007d6e:	e00c      	b.n	8007d8a <_dtoa_r+0x28a>
 8007d70:	2301      	movs	r3, #1
 8007d72:	e7f3      	b.n	8007d5c <_dtoa_r+0x25c>
 8007d74:	2300      	movs	r3, #0
 8007d76:	9a09      	ldr	r2, [sp, #36]	; 0x24
 8007d78:	9308      	str	r3, [sp, #32]
 8007d7a:	9b00      	ldr	r3, [sp, #0]
 8007d7c:	4413      	add	r3, r2
 8007d7e:	9302      	str	r3, [sp, #8]
 8007d80:	3301      	adds	r3, #1
 8007d82:	2b01      	cmp	r3, #1
 8007d84:	9303      	str	r3, [sp, #12]
 8007d86:	bfb8      	it	lt
 8007d88:	2301      	movlt	r3, #1
 8007d8a:	6a60      	ldr	r0, [r4, #36]	; 0x24
 8007d8c:	2200      	movs	r2, #0
 8007d8e:	6042      	str	r2, [r0, #4]
 8007d90:	2204      	movs	r2, #4
 8007d92:	f102 0614 	add.w	r6, r2, #20
 8007d96:	429e      	cmp	r6, r3
 8007d98:	6841      	ldr	r1, [r0, #4]
 8007d9a:	d93d      	bls.n	8007e18 <_dtoa_r+0x318>
 8007d9c:	4620      	mov	r0, r4
 8007d9e:	f000 fca9 	bl	80086f4 <_Balloc>
 8007da2:	9001      	str	r0, [sp, #4]
 8007da4:	2800      	cmp	r0, #0
 8007da6:	d13b      	bne.n	8007e20 <_dtoa_r+0x320>
 8007da8:	4b11      	ldr	r3, [pc, #68]	; (8007df0 <_dtoa_r+0x2f0>)
 8007daa:	4602      	mov	r2, r0
 8007dac:	f44f 71d5 	mov.w	r1, #426	; 0x1aa
 8007db0:	e6c0      	b.n	8007b34 <_dtoa_r+0x34>
 8007db2:	2301      	movs	r3, #1
 8007db4:	e7df      	b.n	8007d76 <_dtoa_r+0x276>
 8007db6:	bf00      	nop
 8007db8:	636f4361 	.word	0x636f4361
 8007dbc:	3fd287a7 	.word	0x3fd287a7
 8007dc0:	8b60c8b3 	.word	0x8b60c8b3
 8007dc4:	3fc68a28 	.word	0x3fc68a28
 8007dc8:	509f79fb 	.word	0x509f79fb
 8007dcc:	3fd34413 	.word	0x3fd34413
 8007dd0:	0800a9ed 	.word	0x0800a9ed
 8007dd4:	0800aa04 	.word	0x0800aa04
 8007dd8:	7ff00000 	.word	0x7ff00000
 8007ddc:	0800a9e9 	.word	0x0800a9e9
 8007de0:	0800a9e0 	.word	0x0800a9e0
 8007de4:	0800a9bd 	.word	0x0800a9bd
 8007de8:	3ff80000 	.word	0x3ff80000
 8007dec:	0800ab40 	.word	0x0800ab40
 8007df0:	0800aa82 	.word	0x0800aa82
 8007df4:	2501      	movs	r5, #1
 8007df6:	2300      	movs	r3, #0
 8007df8:	9306      	str	r3, [sp, #24]
 8007dfa:	9508      	str	r5, [sp, #32]
 8007dfc:	f04f 33ff 	mov.w	r3, #4294967295
 8007e00:	e9cd 3302 	strd	r3, r3, [sp, #8]
 8007e04:	2200      	movs	r2, #0
 8007e06:	2312      	movs	r3, #18
 8007e08:	e7b0      	b.n	8007d6c <_dtoa_r+0x26c>
 8007e0a:	2301      	movs	r3, #1
 8007e0c:	9308      	str	r3, [sp, #32]
 8007e0e:	e7f5      	b.n	8007dfc <_dtoa_r+0x2fc>
 8007e10:	9b09      	ldr	r3, [sp, #36]	; 0x24
 8007e12:	e9cd 3302 	strd	r3, r3, [sp, #8]
 8007e16:	e7b8      	b.n	8007d8a <_dtoa_r+0x28a>
 8007e18:	3101      	adds	r1, #1
 8007e1a:	6041      	str	r1, [r0, #4]
 8007e1c:	0052      	lsls	r2, r2, #1
 8007e1e:	e7b8      	b.n	8007d92 <_dtoa_r+0x292>
 8007e20:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8007e22:	9a01      	ldr	r2, [sp, #4]
 8007e24:	601a      	str	r2, [r3, #0]
 8007e26:	9b03      	ldr	r3, [sp, #12]
 8007e28:	2b0e      	cmp	r3, #14
 8007e2a:	f200 809d 	bhi.w	8007f68 <_dtoa_r+0x468>
 8007e2e:	2d00      	cmp	r5, #0
 8007e30:	f000 809a 	beq.w	8007f68 <_dtoa_r+0x468>
 8007e34:	9b00      	ldr	r3, [sp, #0]
 8007e36:	2b00      	cmp	r3, #0
 8007e38:	dd32      	ble.n	8007ea0 <_dtoa_r+0x3a0>
 8007e3a:	4ab7      	ldr	r2, [pc, #732]	; (8008118 <_dtoa_r+0x618>)
 8007e3c:	f003 030f 	and.w	r3, r3, #15
 8007e40:	eb02 03c3 	add.w	r3, r2, r3, lsl #3
 8007e44:	e9d3 8900 	ldrd	r8, r9, [r3]
 8007e48:	9b00      	ldr	r3, [sp, #0]
 8007e4a:	05d8      	lsls	r0, r3, #23
 8007e4c:	ea4f 1723 	mov.w	r7, r3, asr #4
 8007e50:	d516      	bpl.n	8007e80 <_dtoa_r+0x380>
 8007e52:	4bb2      	ldr	r3, [pc, #712]	; (800811c <_dtoa_r+0x61c>)
 8007e54:	ec51 0b19 	vmov	r0, r1, d9
 8007e58:	e9d3 2308 	ldrd	r2, r3, [r3, #32]
 8007e5c:	f7f8 fcfe 	bl	800085c <__aeabi_ddiv>
 8007e60:	f007 070f 	and.w	r7, r7, #15
 8007e64:	4682      	mov	sl, r0
 8007e66:	468b      	mov	fp, r1
 8007e68:	2503      	movs	r5, #3
 8007e6a:	4eac      	ldr	r6, [pc, #688]	; (800811c <_dtoa_r+0x61c>)
 8007e6c:	b957      	cbnz	r7, 8007e84 <_dtoa_r+0x384>
 8007e6e:	4642      	mov	r2, r8
 8007e70:	464b      	mov	r3, r9
 8007e72:	4650      	mov	r0, sl
 8007e74:	4659      	mov	r1, fp
 8007e76:	f7f8 fcf1 	bl	800085c <__aeabi_ddiv>
 8007e7a:	4682      	mov	sl, r0
 8007e7c:	468b      	mov	fp, r1
 8007e7e:	e028      	b.n	8007ed2 <_dtoa_r+0x3d2>
 8007e80:	2502      	movs	r5, #2
 8007e82:	e7f2      	b.n	8007e6a <_dtoa_r+0x36a>
 8007e84:	07f9      	lsls	r1, r7, #31
 8007e86:	d508      	bpl.n	8007e9a <_dtoa_r+0x39a>
 8007e88:	4640      	mov	r0, r8
 8007e8a:	4649      	mov	r1, r9
 8007e8c:	e9d6 2300 	ldrd	r2, r3, [r6]
 8007e90:	f7f8 fbba 	bl	8000608 <__aeabi_dmul>
 8007e94:	3501      	adds	r5, #1
 8007e96:	4680      	mov	r8, r0
 8007e98:	4689      	mov	r9, r1
 8007e9a:	107f      	asrs	r7, r7, #1
 8007e9c:	3608      	adds	r6, #8
 8007e9e:	e7e5      	b.n	8007e6c <_dtoa_r+0x36c>
 8007ea0:	f000 809b 	beq.w	8007fda <_dtoa_r+0x4da>
 8007ea4:	9b00      	ldr	r3, [sp, #0]
 8007ea6:	4f9d      	ldr	r7, [pc, #628]	; (800811c <_dtoa_r+0x61c>)
 8007ea8:	425e      	negs	r6, r3
 8007eaa:	4b9b      	ldr	r3, [pc, #620]	; (8008118 <_dtoa_r+0x618>)
 8007eac:	f006 020f 	and.w	r2, r6, #15
 8007eb0:	eb03 03c2 	add.w	r3, r3, r2, lsl #3
 8007eb4:	e9d3 2300 	ldrd	r2, r3, [r3]
 8007eb8:	ec51 0b19 	vmov	r0, r1, d9
 8007ebc:	f7f8 fba4 	bl	8000608 <__aeabi_dmul>
 8007ec0:	1136      	asrs	r6, r6, #4
 8007ec2:	4682      	mov	sl, r0
 8007ec4:	468b      	mov	fp, r1
 8007ec6:	2300      	movs	r3, #0
 8007ec8:	2502      	movs	r5, #2
 8007eca:	2e00      	cmp	r6, #0
 8007ecc:	d17a      	bne.n	8007fc4 <_dtoa_r+0x4c4>
 8007ece:	2b00      	cmp	r3, #0
 8007ed0:	d1d3      	bne.n	8007e7a <_dtoa_r+0x37a>
 8007ed2:	9b0b      	ldr	r3, [sp, #44]	; 0x2c
 8007ed4:	2b00      	cmp	r3, #0
 8007ed6:	f000 8082 	beq.w	8007fde <_dtoa_r+0x4de>
 8007eda:	4b91      	ldr	r3, [pc, #580]	; (8008120 <_dtoa_r+0x620>)
 8007edc:	2200      	movs	r2, #0
 8007ede:	4650      	mov	r0, sl
 8007ee0:	4659      	mov	r1, fp
 8007ee2:	f7f8 fe03 	bl	8000aec <__aeabi_dcmplt>
 8007ee6:	2800      	cmp	r0, #0
 8007ee8:	d079      	beq.n	8007fde <_dtoa_r+0x4de>
 8007eea:	9b03      	ldr	r3, [sp, #12]
 8007eec:	2b00      	cmp	r3, #0
 8007eee:	d076      	beq.n	8007fde <_dtoa_r+0x4de>
 8007ef0:	9b02      	ldr	r3, [sp, #8]
 8007ef2:	2b00      	cmp	r3, #0
 8007ef4:	dd36      	ble.n	8007f64 <_dtoa_r+0x464>
 8007ef6:	9b00      	ldr	r3, [sp, #0]
 8007ef8:	4650      	mov	r0, sl
 8007efa:	4659      	mov	r1, fp
 8007efc:	1e5f      	subs	r7, r3, #1
 8007efe:	2200      	movs	r2, #0
 8007f00:	4b88      	ldr	r3, [pc, #544]	; (8008124 <_dtoa_r+0x624>)
 8007f02:	f7f8 fb81 	bl	8000608 <__aeabi_dmul>
 8007f06:	9e02      	ldr	r6, [sp, #8]
 8007f08:	4682      	mov	sl, r0
 8007f0a:	468b      	mov	fp, r1
 8007f0c:	3501      	adds	r5, #1
 8007f0e:	4628      	mov	r0, r5
 8007f10:	f7f8 fb10 	bl	8000534 <__aeabi_i2d>
 8007f14:	4652      	mov	r2, sl
 8007f16:	465b      	mov	r3, fp
 8007f18:	f7f8 fb76 	bl	8000608 <__aeabi_dmul>
 8007f1c:	4b82      	ldr	r3, [pc, #520]	; (8008128 <_dtoa_r+0x628>)
 8007f1e:	2200      	movs	r2, #0
 8007f20:	f7f8 f9bc 	bl	800029c <__adddf3>
 8007f24:	46d0      	mov	r8, sl
 8007f26:	46d9      	mov	r9, fp
 8007f28:	4682      	mov	sl, r0
 8007f2a:	f1a1 7b50 	sub.w	fp, r1, #54525952	; 0x3400000
 8007f2e:	2e00      	cmp	r6, #0
 8007f30:	d158      	bne.n	8007fe4 <_dtoa_r+0x4e4>
 8007f32:	4b7e      	ldr	r3, [pc, #504]	; (800812c <_dtoa_r+0x62c>)
 8007f34:	2200      	movs	r2, #0
 8007f36:	4640      	mov	r0, r8
 8007f38:	4649      	mov	r1, r9
 8007f3a:	f7f8 f9ad 	bl	8000298 <__aeabi_dsub>
 8007f3e:	4652      	mov	r2, sl
 8007f40:	465b      	mov	r3, fp
 8007f42:	4680      	mov	r8, r0
 8007f44:	4689      	mov	r9, r1
 8007f46:	f7f8 fdef 	bl	8000b28 <__aeabi_dcmpgt>
 8007f4a:	2800      	cmp	r0, #0
 8007f4c:	f040 8295 	bne.w	800847a <_dtoa_r+0x97a>
 8007f50:	4652      	mov	r2, sl
 8007f52:	f10b 4300 	add.w	r3, fp, #2147483648	; 0x80000000
 8007f56:	4640      	mov	r0, r8
 8007f58:	4649      	mov	r1, r9
 8007f5a:	f7f8 fdc7 	bl	8000aec <__aeabi_dcmplt>
 8007f5e:	2800      	cmp	r0, #0
 8007f60:	f040 8289 	bne.w	8008476 <_dtoa_r+0x976>
 8007f64:	ec5b ab19 	vmov	sl, fp, d9
 8007f68:	9b11      	ldr	r3, [sp, #68]	; 0x44
 8007f6a:	2b00      	cmp	r3, #0
 8007f6c:	f2c0 8148 	blt.w	8008200 <_dtoa_r+0x700>
 8007f70:	9a00      	ldr	r2, [sp, #0]
 8007f72:	2a0e      	cmp	r2, #14
 8007f74:	f300 8144 	bgt.w	8008200 <_dtoa_r+0x700>
 8007f78:	4b67      	ldr	r3, [pc, #412]	; (8008118 <_dtoa_r+0x618>)
 8007f7a:	eb03 03c2 	add.w	r3, r3, r2, lsl #3
 8007f7e:	e9d3 8900 	ldrd	r8, r9, [r3]
 8007f82:	9b09      	ldr	r3, [sp, #36]	; 0x24
 8007f84:	2b00      	cmp	r3, #0
 8007f86:	f280 80d5 	bge.w	8008134 <_dtoa_r+0x634>
 8007f8a:	9b03      	ldr	r3, [sp, #12]
 8007f8c:	2b00      	cmp	r3, #0
 8007f8e:	f300 80d1 	bgt.w	8008134 <_dtoa_r+0x634>
 8007f92:	f040 826f 	bne.w	8008474 <_dtoa_r+0x974>
 8007f96:	4b65      	ldr	r3, [pc, #404]	; (800812c <_dtoa_r+0x62c>)
 8007f98:	2200      	movs	r2, #0
 8007f9a:	4640      	mov	r0, r8
 8007f9c:	4649      	mov	r1, r9
 8007f9e:	f7f8 fb33 	bl	8000608 <__aeabi_dmul>
 8007fa2:	4652      	mov	r2, sl
 8007fa4:	465b      	mov	r3, fp
 8007fa6:	f7f8 fdb5 	bl	8000b14 <__aeabi_dcmpge>
 8007faa:	9e03      	ldr	r6, [sp, #12]
 8007fac:	4637      	mov	r7, r6
 8007fae:	2800      	cmp	r0, #0
 8007fb0:	f040 8245 	bne.w	800843e <_dtoa_r+0x93e>
 8007fb4:	9d01      	ldr	r5, [sp, #4]
 8007fb6:	2331      	movs	r3, #49	; 0x31
 8007fb8:	f805 3b01 	strb.w	r3, [r5], #1
 8007fbc:	9b00      	ldr	r3, [sp, #0]
 8007fbe:	3301      	adds	r3, #1
 8007fc0:	9300      	str	r3, [sp, #0]
 8007fc2:	e240      	b.n	8008446 <_dtoa_r+0x946>
 8007fc4:	07f2      	lsls	r2, r6, #31
 8007fc6:	d505      	bpl.n	8007fd4 <_dtoa_r+0x4d4>
 8007fc8:	e9d7 2300 	ldrd	r2, r3, [r7]
 8007fcc:	f7f8 fb1c 	bl	8000608 <__aeabi_dmul>
 8007fd0:	3501      	adds	r5, #1
 8007fd2:	2301      	movs	r3, #1
 8007fd4:	1076      	asrs	r6, r6, #1
 8007fd6:	3708      	adds	r7, #8
 8007fd8:	e777      	b.n	8007eca <_dtoa_r+0x3ca>
 8007fda:	2502      	movs	r5, #2
 8007fdc:	e779      	b.n	8007ed2 <_dtoa_r+0x3d2>
 8007fde:	9f00      	ldr	r7, [sp, #0]
 8007fe0:	9e03      	ldr	r6, [sp, #12]
 8007fe2:	e794      	b.n	8007f0e <_dtoa_r+0x40e>
 8007fe4:	9901      	ldr	r1, [sp, #4]
 8007fe6:	4b4c      	ldr	r3, [pc, #304]	; (8008118 <_dtoa_r+0x618>)
 8007fe8:	4431      	add	r1, r6
 8007fea:	910d      	str	r1, [sp, #52]	; 0x34
 8007fec:	9908      	ldr	r1, [sp, #32]
 8007fee:	eb03 03c6 	add.w	r3, r3, r6, lsl #3
 8007ff2:	e953 2302 	ldrd	r2, r3, [r3, #-8]
 8007ff6:	2900      	cmp	r1, #0
 8007ff8:	d043      	beq.n	8008082 <_dtoa_r+0x582>
 8007ffa:	494d      	ldr	r1, [pc, #308]	; (8008130 <_dtoa_r+0x630>)
 8007ffc:	2000      	movs	r0, #0
 8007ffe:	f7f8 fc2d 	bl	800085c <__aeabi_ddiv>
 8008002:	4652      	mov	r2, sl
 8008004:	465b      	mov	r3, fp
 8008006:	f7f8 f947 	bl	8000298 <__aeabi_dsub>
 800800a:	9d01      	ldr	r5, [sp, #4]
 800800c:	4682      	mov	sl, r0
 800800e:	468b      	mov	fp, r1
 8008010:	4649      	mov	r1, r9
 8008012:	4640      	mov	r0, r8
 8008014:	f7f8 fda8 	bl	8000b68 <__aeabi_d2iz>
 8008018:	4606      	mov	r6, r0
 800801a:	f7f8 fa8b 	bl	8000534 <__aeabi_i2d>
 800801e:	4602      	mov	r2, r0
 8008020:	460b      	mov	r3, r1
 8008022:	4640      	mov	r0, r8
 8008024:	4649      	mov	r1, r9
 8008026:	f7f8 f937 	bl	8000298 <__aeabi_dsub>
 800802a:	3630      	adds	r6, #48	; 0x30
 800802c:	f805 6b01 	strb.w	r6, [r5], #1
 8008030:	4652      	mov	r2, sl
 8008032:	465b      	mov	r3, fp
 8008034:	4680      	mov	r8, r0
 8008036:	4689      	mov	r9, r1
 8008038:	f7f8 fd58 	bl	8000aec <__aeabi_dcmplt>
 800803c:	2800      	cmp	r0, #0
 800803e:	d163      	bne.n	8008108 <_dtoa_r+0x608>
 8008040:	4642      	mov	r2, r8
 8008042:	464b      	mov	r3, r9
 8008044:	4936      	ldr	r1, [pc, #216]	; (8008120 <_dtoa_r+0x620>)
 8008046:	2000      	movs	r0, #0
 8008048:	f7f8 f926 	bl	8000298 <__aeabi_dsub>
 800804c:	4652      	mov	r2, sl
 800804e:	465b      	mov	r3, fp
 8008050:	f7f8 fd4c 	bl	8000aec <__aeabi_dcmplt>
 8008054:	2800      	cmp	r0, #0
 8008056:	f040 80b5 	bne.w	80081c4 <_dtoa_r+0x6c4>
 800805a:	9b0d      	ldr	r3, [sp, #52]	; 0x34
 800805c:	429d      	cmp	r5, r3
 800805e:	d081      	beq.n	8007f64 <_dtoa_r+0x464>
 8008060:	4b30      	ldr	r3, [pc, #192]	; (8008124 <_dtoa_r+0x624>)
 8008062:	2200      	movs	r2, #0
 8008064:	4650      	mov	r0, sl
 8008066:	4659      	mov	r1, fp
 8008068:	f7f8 face 	bl	8000608 <__aeabi_dmul>
 800806c:	4b2d      	ldr	r3, [pc, #180]	; (8008124 <_dtoa_r+0x624>)
 800806e:	4682      	mov	sl, r0
 8008070:	468b      	mov	fp, r1
 8008072:	4640      	mov	r0, r8
 8008074:	4649      	mov	r1, r9
 8008076:	2200      	movs	r2, #0
 8008078:	f7f8 fac6 	bl	8000608 <__aeabi_dmul>
 800807c:	4680      	mov	r8, r0
 800807e:	4689      	mov	r9, r1
 8008080:	e7c6      	b.n	8008010 <_dtoa_r+0x510>
 8008082:	4650      	mov	r0, sl
 8008084:	4659      	mov	r1, fp
 8008086:	f7f8 fabf 	bl	8000608 <__aeabi_dmul>
 800808a:	9b0d      	ldr	r3, [sp, #52]	; 0x34
 800808c:	9d01      	ldr	r5, [sp, #4]
 800808e:	930f      	str	r3, [sp, #60]	; 0x3c
 8008090:	4682      	mov	sl, r0
 8008092:	468b      	mov	fp, r1
 8008094:	4649      	mov	r1, r9
 8008096:	4640      	mov	r0, r8
 8008098:	f7f8 fd66 	bl	8000b68 <__aeabi_d2iz>
 800809c:	4606      	mov	r6, r0
 800809e:	f7f8 fa49 	bl	8000534 <__aeabi_i2d>
 80080a2:	3630      	adds	r6, #48	; 0x30
 80080a4:	4602      	mov	r2, r0
 80080a6:	460b      	mov	r3, r1
 80080a8:	4640      	mov	r0, r8
 80080aa:	4649      	mov	r1, r9
 80080ac:	f7f8 f8f4 	bl	8000298 <__aeabi_dsub>
 80080b0:	f805 6b01 	strb.w	r6, [r5], #1
 80080b4:	9b0d      	ldr	r3, [sp, #52]	; 0x34
 80080b6:	429d      	cmp	r5, r3
 80080b8:	4680      	mov	r8, r0
 80080ba:	4689      	mov	r9, r1
 80080bc:	f04f 0200 	mov.w	r2, #0
 80080c0:	d124      	bne.n	800810c <_dtoa_r+0x60c>
 80080c2:	4b1b      	ldr	r3, [pc, #108]	; (8008130 <_dtoa_r+0x630>)
 80080c4:	4650      	mov	r0, sl
 80080c6:	4659      	mov	r1, fp
 80080c8:	f7f8 f8e8 	bl	800029c <__adddf3>
 80080cc:	4602      	mov	r2, r0
 80080ce:	460b      	mov	r3, r1
 80080d0:	4640      	mov	r0, r8
 80080d2:	4649      	mov	r1, r9
 80080d4:	f7f8 fd28 	bl	8000b28 <__aeabi_dcmpgt>
 80080d8:	2800      	cmp	r0, #0
 80080da:	d173      	bne.n	80081c4 <_dtoa_r+0x6c4>
 80080dc:	4652      	mov	r2, sl
 80080de:	465b      	mov	r3, fp
 80080e0:	4913      	ldr	r1, [pc, #76]	; (8008130 <_dtoa_r+0x630>)
 80080e2:	2000      	movs	r0, #0
 80080e4:	f7f8 f8d8 	bl	8000298 <__aeabi_dsub>
 80080e8:	4602      	mov	r2, r0
 80080ea:	460b      	mov	r3, r1
 80080ec:	4640      	mov	r0, r8
 80080ee:	4649      	mov	r1, r9
 80080f0:	f7f8 fcfc 	bl	8000aec <__aeabi_dcmplt>
 80080f4:	2800      	cmp	r0, #0
 80080f6:	f43f af35 	beq.w	8007f64 <_dtoa_r+0x464>
 80080fa:	9d0f      	ldr	r5, [sp, #60]	; 0x3c
 80080fc:	1e6b      	subs	r3, r5, #1
 80080fe:	930f      	str	r3, [sp, #60]	; 0x3c
 8008100:	f815 3c01 	ldrb.w	r3, [r5, #-1]
 8008104:	2b30      	cmp	r3, #48	; 0x30
 8008106:	d0f8      	beq.n	80080fa <_dtoa_r+0x5fa>
 8008108:	9700      	str	r7, [sp, #0]
 800810a:	e049      	b.n	80081a0 <_dtoa_r+0x6a0>
 800810c:	4b05      	ldr	r3, [pc, #20]	; (8008124 <_dtoa_r+0x624>)
 800810e:	f7f8 fa7b 	bl	8000608 <__aeabi_dmul>
 8008112:	4680      	mov	r8, r0
 8008114:	4689      	mov	r9, r1
 8008116:	e7bd      	b.n	8008094 <_dtoa_r+0x594>
 8008118:	0800ab40 	.word	0x0800ab40
 800811c:	0800ab18 	.word	0x0800ab18
 8008120:	3ff00000 	.word	0x3ff00000
 8008124:	40240000 	.word	0x40240000
 8008128:	401c0000 	.word	0x401c0000
 800812c:	40140000 	.word	0x40140000
 8008130:	3fe00000 	.word	0x3fe00000
 8008134:	9d01      	ldr	r5, [sp, #4]
 8008136:	4656      	mov	r6, sl
 8008138:	465f      	mov	r7, fp
 800813a:	4642      	mov	r2, r8
 800813c:	464b      	mov	r3, r9
 800813e:	4630      	mov	r0, r6
 8008140:	4639      	mov	r1, r7
 8008142:	f7f8 fb8b 	bl	800085c <__aeabi_ddiv>
 8008146:	f7f8 fd0f 	bl	8000b68 <__aeabi_d2iz>
 800814a:	4682      	mov	sl, r0
 800814c:	f7f8 f9f2 	bl	8000534 <__aeabi_i2d>
 8008150:	4642      	mov	r2, r8
 8008152:	464b      	mov	r3, r9
 8008154:	f7f8 fa58 	bl	8000608 <__aeabi_dmul>
 8008158:	4602      	mov	r2, r0
 800815a:	460b      	mov	r3, r1
 800815c:	4630      	mov	r0, r6
 800815e:	4639      	mov	r1, r7
 8008160:	f10a 0630 	add.w	r6, sl, #48	; 0x30
 8008164:	f7f8 f898 	bl	8000298 <__aeabi_dsub>
 8008168:	f805 6b01 	strb.w	r6, [r5], #1
 800816c:	9e01      	ldr	r6, [sp, #4]
 800816e:	9f03      	ldr	r7, [sp, #12]
 8008170:	1bae      	subs	r6, r5, r6
 8008172:	42b7      	cmp	r7, r6
 8008174:	4602      	mov	r2, r0
 8008176:	460b      	mov	r3, r1
 8008178:	d135      	bne.n	80081e6 <_dtoa_r+0x6e6>
 800817a:	f7f8 f88f 	bl	800029c <__adddf3>
 800817e:	4642      	mov	r2, r8
 8008180:	464b      	mov	r3, r9
 8008182:	4606      	mov	r6, r0
 8008184:	460f      	mov	r7, r1
 8008186:	f7f8 fccf 	bl	8000b28 <__aeabi_dcmpgt>
 800818a:	b9d0      	cbnz	r0, 80081c2 <_dtoa_r+0x6c2>
 800818c:	4642      	mov	r2, r8
 800818e:	464b      	mov	r3, r9
 8008190:	4630      	mov	r0, r6
 8008192:	4639      	mov	r1, r7
 8008194:	f7f8 fca0 	bl	8000ad8 <__aeabi_dcmpeq>
 8008198:	b110      	cbz	r0, 80081a0 <_dtoa_r+0x6a0>
 800819a:	f01a 0f01 	tst.w	sl, #1
 800819e:	d110      	bne.n	80081c2 <_dtoa_r+0x6c2>
 80081a0:	4620      	mov	r0, r4
 80081a2:	ee18 1a10 	vmov	r1, s16
 80081a6:	f000 fae5 	bl	8008774 <_Bfree>
 80081aa:	2300      	movs	r3, #0
 80081ac:	9800      	ldr	r0, [sp, #0]
 80081ae:	702b      	strb	r3, [r5, #0]
 80081b0:	9b0c      	ldr	r3, [sp, #48]	; 0x30
 80081b2:	3001      	adds	r0, #1
 80081b4:	6018      	str	r0, [r3, #0]
 80081b6:	9b21      	ldr	r3, [sp, #132]	; 0x84
 80081b8:	2b00      	cmp	r3, #0
 80081ba:	f43f acf1 	beq.w	8007ba0 <_dtoa_r+0xa0>
 80081be:	601d      	str	r5, [r3, #0]
 80081c0:	e4ee      	b.n	8007ba0 <_dtoa_r+0xa0>
 80081c2:	9f00      	ldr	r7, [sp, #0]
 80081c4:	462b      	mov	r3, r5
 80081c6:	461d      	mov	r5, r3
 80081c8:	f813 2d01 	ldrb.w	r2, [r3, #-1]!
 80081cc:	2a39      	cmp	r2, #57	; 0x39
 80081ce:	d106      	bne.n	80081de <_dtoa_r+0x6de>
 80081d0:	9a01      	ldr	r2, [sp, #4]
 80081d2:	429a      	cmp	r2, r3
 80081d4:	d1f7      	bne.n	80081c6 <_dtoa_r+0x6c6>
 80081d6:	9901      	ldr	r1, [sp, #4]
 80081d8:	2230      	movs	r2, #48	; 0x30
 80081da:	3701      	adds	r7, #1
 80081dc:	700a      	strb	r2, [r1, #0]
 80081de:	781a      	ldrb	r2, [r3, #0]
 80081e0:	3201      	adds	r2, #1
 80081e2:	701a      	strb	r2, [r3, #0]
 80081e4:	e790      	b.n	8008108 <_dtoa_r+0x608>
 80081e6:	4ba6      	ldr	r3, [pc, #664]	; (8008480 <_dtoa_r+0x980>)
 80081e8:	2200      	movs	r2, #0
 80081ea:	f7f8 fa0d 	bl	8000608 <__aeabi_dmul>
 80081ee:	2200      	movs	r2, #0
 80081f0:	2300      	movs	r3, #0
 80081f2:	4606      	mov	r6, r0
 80081f4:	460f      	mov	r7, r1
 80081f6:	f7f8 fc6f 	bl	8000ad8 <__aeabi_dcmpeq>
 80081fa:	2800      	cmp	r0, #0
 80081fc:	d09d      	beq.n	800813a <_dtoa_r+0x63a>
 80081fe:	e7cf      	b.n	80081a0 <_dtoa_r+0x6a0>
 8008200:	9a08      	ldr	r2, [sp, #32]
 8008202:	2a00      	cmp	r2, #0
 8008204:	f000 80d7 	beq.w	80083b6 <_dtoa_r+0x8b6>
 8008208:	9a06      	ldr	r2, [sp, #24]
 800820a:	2a01      	cmp	r2, #1
 800820c:	f300 80ba 	bgt.w	8008384 <_dtoa_r+0x884>
 8008210:	9a0e      	ldr	r2, [sp, #56]	; 0x38
 8008212:	2a00      	cmp	r2, #0
 8008214:	f000 80b2 	beq.w	800837c <_dtoa_r+0x87c>
 8008218:	f203 4333 	addw	r3, r3, #1075	; 0x433
 800821c:	9e07      	ldr	r6, [sp, #28]
 800821e:	9d04      	ldr	r5, [sp, #16]
 8008220:	9a04      	ldr	r2, [sp, #16]
 8008222:	441a      	add	r2, r3
 8008224:	9204      	str	r2, [sp, #16]
 8008226:	9a05      	ldr	r2, [sp, #20]
 8008228:	2101      	movs	r1, #1
 800822a:	441a      	add	r2, r3
 800822c:	4620      	mov	r0, r4
 800822e:	9205      	str	r2, [sp, #20]
 8008230:	f000 fb58 	bl	80088e4 <__i2b>
 8008234:	4607      	mov	r7, r0
 8008236:	2d00      	cmp	r5, #0
 8008238:	dd0c      	ble.n	8008254 <_dtoa_r+0x754>
 800823a:	9b05      	ldr	r3, [sp, #20]
 800823c:	2b00      	cmp	r3, #0
 800823e:	dd09      	ble.n	8008254 <_dtoa_r+0x754>
 8008240:	42ab      	cmp	r3, r5
 8008242:	9a04      	ldr	r2, [sp, #16]
 8008244:	bfa8      	it	ge
 8008246:	462b      	movge	r3, r5
 8008248:	1ad2      	subs	r2, r2, r3
 800824a:	9204      	str	r2, [sp, #16]
 800824c:	9a05      	ldr	r2, [sp, #20]
 800824e:	1aed      	subs	r5, r5, r3
 8008250:	1ad3      	subs	r3, r2, r3
 8008252:	9305      	str	r3, [sp, #20]
 8008254:	9b07      	ldr	r3, [sp, #28]
 8008256:	b31b      	cbz	r3, 80082a0 <_dtoa_r+0x7a0>
 8008258:	9b08      	ldr	r3, [sp, #32]
 800825a:	2b00      	cmp	r3, #0
 800825c:	f000 80af 	beq.w	80083be <_dtoa_r+0x8be>
 8008260:	2e00      	cmp	r6, #0
 8008262:	dd13      	ble.n	800828c <_dtoa_r+0x78c>
 8008264:	4639      	mov	r1, r7
 8008266:	4632      	mov	r2, r6
 8008268:	4620      	mov	r0, r4
 800826a:	f000 fbfb 	bl	8008a64 <__pow5mult>
 800826e:	ee18 2a10 	vmov	r2, s16
 8008272:	4601      	mov	r1, r0
 8008274:	4607      	mov	r7, r0
 8008276:	4620      	mov	r0, r4
 8008278:	f000 fb4a 	bl	8008910 <__multiply>
 800827c:	ee18 1a10 	vmov	r1, s16
 8008280:	4680      	mov	r8, r0
 8008282:	4620      	mov	r0, r4
 8008284:	f000 fa76 	bl	8008774 <_Bfree>
 8008288:	ee08 8a10 	vmov	s16, r8
 800828c:	9b07      	ldr	r3, [sp, #28]
 800828e:	1b9a      	subs	r2, r3, r6
 8008290:	d006      	beq.n	80082a0 <_dtoa_r+0x7a0>
 8008292:	ee18 1a10 	vmov	r1, s16
 8008296:	4620      	mov	r0, r4
 8008298:	f000 fbe4 	bl	8008a64 <__pow5mult>
 800829c:	ee08 0a10 	vmov	s16, r0
 80082a0:	2101      	movs	r1, #1
 80082a2:	4620      	mov	r0, r4
 80082a4:	f000 fb1e 	bl	80088e4 <__i2b>
 80082a8:	9b0a      	ldr	r3, [sp, #40]	; 0x28
 80082aa:	2b00      	cmp	r3, #0
 80082ac:	4606      	mov	r6, r0
 80082ae:	f340 8088 	ble.w	80083c2 <_dtoa_r+0x8c2>
 80082b2:	461a      	mov	r2, r3
 80082b4:	4601      	mov	r1, r0
 80082b6:	4620      	mov	r0, r4
 80082b8:	f000 fbd4 	bl	8008a64 <__pow5mult>
 80082bc:	9b06      	ldr	r3, [sp, #24]
 80082be:	2b01      	cmp	r3, #1
 80082c0:	4606      	mov	r6, r0
 80082c2:	f340 8081 	ble.w	80083c8 <_dtoa_r+0x8c8>
 80082c6:	f04f 0800 	mov.w	r8, #0
 80082ca:	6933      	ldr	r3, [r6, #16]
 80082cc:	eb06 0383 	add.w	r3, r6, r3, lsl #2
 80082d0:	6918      	ldr	r0, [r3, #16]
 80082d2:	f000 fab7 	bl	8008844 <__hi0bits>
 80082d6:	f1c0 0020 	rsb	r0, r0, #32
 80082da:	9b05      	ldr	r3, [sp, #20]
 80082dc:	4418      	add	r0, r3
 80082de:	f010 001f 	ands.w	r0, r0, #31
 80082e2:	f000 8092 	beq.w	800840a <_dtoa_r+0x90a>
 80082e6:	f1c0 0320 	rsb	r3, r0, #32
 80082ea:	2b04      	cmp	r3, #4
 80082ec:	f340 808a 	ble.w	8008404 <_dtoa_r+0x904>
 80082f0:	f1c0 001c 	rsb	r0, r0, #28
 80082f4:	9b04      	ldr	r3, [sp, #16]
 80082f6:	4403      	add	r3, r0
 80082f8:	9304      	str	r3, [sp, #16]
 80082fa:	9b05      	ldr	r3, [sp, #20]
 80082fc:	4403      	add	r3, r0
 80082fe:	4405      	add	r5, r0
 8008300:	9305      	str	r3, [sp, #20]
 8008302:	9b04      	ldr	r3, [sp, #16]
 8008304:	2b00      	cmp	r3, #0
 8008306:	dd07      	ble.n	8008318 <_dtoa_r+0x818>
 8008308:	ee18 1a10 	vmov	r1, s16
 800830c:	461a      	mov	r2, r3
 800830e:	4620      	mov	r0, r4
 8008310:	f000 fc02 	bl	8008b18 <__lshift>
 8008314:	ee08 0a10 	vmov	s16, r0
 8008318:	9b05      	ldr	r3, [sp, #20]
 800831a:	2b00      	cmp	r3, #0
 800831c:	dd05      	ble.n	800832a <_dtoa_r+0x82a>
 800831e:	4631      	mov	r1, r6
 8008320:	461a      	mov	r2, r3
 8008322:	4620      	mov	r0, r4
 8008324:	f000 fbf8 	bl	8008b18 <__lshift>
 8008328:	4606      	mov	r6, r0
 800832a:	9b0b      	ldr	r3, [sp, #44]	; 0x2c
 800832c:	2b00      	cmp	r3, #0
 800832e:	d06e      	beq.n	800840e <_dtoa_r+0x90e>
 8008330:	ee18 0a10 	vmov	r0, s16
 8008334:	4631      	mov	r1, r6
 8008336:	f000 fc5f 	bl	8008bf8 <__mcmp>
 800833a:	2800      	cmp	r0, #0
 800833c:	da67      	bge.n	800840e <_dtoa_r+0x90e>
 800833e:	9b00      	ldr	r3, [sp, #0]
 8008340:	3b01      	subs	r3, #1
 8008342:	ee18 1a10 	vmov	r1, s16
 8008346:	9300      	str	r3, [sp, #0]
 8008348:	220a      	movs	r2, #10
 800834a:	2300      	movs	r3, #0
 800834c:	4620      	mov	r0, r4
 800834e:	f000 fa33 	bl	80087b8 <__multadd>
 8008352:	9b08      	ldr	r3, [sp, #32]
 8008354:	ee08 0a10 	vmov	s16, r0
 8008358:	2b00      	cmp	r3, #0
 800835a:	f000 81b1 	beq.w	80086c0 <_dtoa_r+0xbc0>
 800835e:	2300      	movs	r3, #0
 8008360:	4639      	mov	r1, r7
 8008362:	220a      	movs	r2, #10
 8008364:	4620      	mov	r0, r4
 8008366:	f000 fa27 	bl	80087b8 <__multadd>
 800836a:	9b02      	ldr	r3, [sp, #8]
 800836c:	2b00      	cmp	r3, #0
 800836e:	4607      	mov	r7, r0
 8008370:	f300 808e 	bgt.w	8008490 <_dtoa_r+0x990>
 8008374:	9b06      	ldr	r3, [sp, #24]
 8008376:	2b02      	cmp	r3, #2
 8008378:	dc51      	bgt.n	800841e <_dtoa_r+0x91e>
 800837a:	e089      	b.n	8008490 <_dtoa_r+0x990>
 800837c:	9b10      	ldr	r3, [sp, #64]	; 0x40
 800837e:	f1c3 0336 	rsb	r3, r3, #54	; 0x36
 8008382:	e74b      	b.n	800821c <_dtoa_r+0x71c>
 8008384:	9b03      	ldr	r3, [sp, #12]
 8008386:	1e5e      	subs	r6, r3, #1
 8008388:	9b07      	ldr	r3, [sp, #28]
 800838a:	42b3      	cmp	r3, r6
 800838c:	bfbf      	itttt	lt
 800838e:	9b07      	ldrlt	r3, [sp, #28]
 8008390:	9607      	strlt	r6, [sp, #28]
 8008392:	1af2      	sublt	r2, r6, r3
 8008394:	9b0a      	ldrlt	r3, [sp, #40]	; 0x28
 8008396:	bfb6      	itet	lt
 8008398:	189b      	addlt	r3, r3, r2
 800839a:	1b9e      	subge	r6, r3, r6
 800839c:	930a      	strlt	r3, [sp, #40]	; 0x28
 800839e:	9b03      	ldr	r3, [sp, #12]
 80083a0:	bfb8      	it	lt
 80083a2:	2600      	movlt	r6, #0
 80083a4:	2b00      	cmp	r3, #0
 80083a6:	bfb7      	itett	lt
 80083a8:	e9dd 2303 	ldrdlt	r2, r3, [sp, #12]
 80083ac:	e9dd 3503 	ldrdge	r3, r5, [sp, #12]
 80083b0:	1a9d      	sublt	r5, r3, r2
 80083b2:	2300      	movlt	r3, #0
 80083b4:	e734      	b.n	8008220 <_dtoa_r+0x720>
 80083b6:	9e07      	ldr	r6, [sp, #28]
 80083b8:	9d04      	ldr	r5, [sp, #16]
 80083ba:	9f08      	ldr	r7, [sp, #32]
 80083bc:	e73b      	b.n	8008236 <_dtoa_r+0x736>
 80083be:	9a07      	ldr	r2, [sp, #28]
 80083c0:	e767      	b.n	8008292 <_dtoa_r+0x792>
 80083c2:	9b06      	ldr	r3, [sp, #24]
 80083c4:	2b01      	cmp	r3, #1
 80083c6:	dc18      	bgt.n	80083fa <_dtoa_r+0x8fa>
 80083c8:	f1ba 0f00 	cmp.w	sl, #0
 80083cc:	d115      	bne.n	80083fa <_dtoa_r+0x8fa>
 80083ce:	f3cb 0313 	ubfx	r3, fp, #0, #20
 80083d2:	b993      	cbnz	r3, 80083fa <_dtoa_r+0x8fa>
 80083d4:	f02b 4300 	bic.w	r3, fp, #2147483648	; 0x80000000
 80083d8:	0d1b      	lsrs	r3, r3, #20
 80083da:	051b      	lsls	r3, r3, #20
 80083dc:	b183      	cbz	r3, 8008400 <_dtoa_r+0x900>
 80083de:	9b04      	ldr	r3, [sp, #16]
 80083e0:	3301      	adds	r3, #1
 80083e2:	9304      	str	r3, [sp, #16]
 80083e4:	9b05      	ldr	r3, [sp, #20]
 80083e6:	3301      	adds	r3, #1
 80083e8:	9305      	str	r3, [sp, #20]
 80083ea:	f04f 0801 	mov.w	r8, #1
 80083ee:	9b0a      	ldr	r3, [sp, #40]	; 0x28
 80083f0:	2b00      	cmp	r3, #0
 80083f2:	f47f af6a 	bne.w	80082ca <_dtoa_r+0x7ca>
 80083f6:	2001      	movs	r0, #1
 80083f8:	e76f      	b.n	80082da <_dtoa_r+0x7da>
 80083fa:	f04f 0800 	mov.w	r8, #0
 80083fe:	e7f6      	b.n	80083ee <_dtoa_r+0x8ee>
 8008400:	4698      	mov	r8, r3
 8008402:	e7f4      	b.n	80083ee <_dtoa_r+0x8ee>
 8008404:	f43f af7d 	beq.w	8008302 <_dtoa_r+0x802>
 8008408:	4618      	mov	r0, r3
 800840a:	301c      	adds	r0, #28
 800840c:	e772      	b.n	80082f4 <_dtoa_r+0x7f4>
 800840e:	9b03      	ldr	r3, [sp, #12]
 8008410:	2b00      	cmp	r3, #0
 8008412:	dc37      	bgt.n	8008484 <_dtoa_r+0x984>
 8008414:	9b06      	ldr	r3, [sp, #24]
 8008416:	2b02      	cmp	r3, #2
 8008418:	dd34      	ble.n	8008484 <_dtoa_r+0x984>
 800841a:	9b03      	ldr	r3, [sp, #12]
 800841c:	9302      	str	r3, [sp, #8]
 800841e:	9b02      	ldr	r3, [sp, #8]
 8008420:	b96b      	cbnz	r3, 800843e <_dtoa_r+0x93e>
 8008422:	4631      	mov	r1, r6
 8008424:	2205      	movs	r2, #5
 8008426:	4620      	mov	r0, r4
 8008428:	f000 f9c6 	bl	80087b8 <__multadd>
 800842c:	4601      	mov	r1, r0
 800842e:	4606      	mov	r6, r0
 8008430:	ee18 0a10 	vmov	r0, s16
 8008434:	f000 fbe0 	bl	8008bf8 <__mcmp>
 8008438:	2800      	cmp	r0, #0
 800843a:	f73f adbb 	bgt.w	8007fb4 <_dtoa_r+0x4b4>
 800843e:	9b09      	ldr	r3, [sp, #36]	; 0x24
 8008440:	9d01      	ldr	r5, [sp, #4]
 8008442:	43db      	mvns	r3, r3
 8008444:	9300      	str	r3, [sp, #0]
 8008446:	f04f 0800 	mov.w	r8, #0
 800844a:	4631      	mov	r1, r6
 800844c:	4620      	mov	r0, r4
 800844e:	f000 f991 	bl	8008774 <_Bfree>
 8008452:	2f00      	cmp	r7, #0
 8008454:	f43f aea4 	beq.w	80081a0 <_dtoa_r+0x6a0>
 8008458:	f1b8 0f00 	cmp.w	r8, #0
 800845c:	d005      	beq.n	800846a <_dtoa_r+0x96a>
 800845e:	45b8      	cmp	r8, r7
 8008460:	d003      	beq.n	800846a <_dtoa_r+0x96a>
 8008462:	4641      	mov	r1, r8
 8008464:	4620      	mov	r0, r4
 8008466:	f000 f985 	bl	8008774 <_Bfree>
 800846a:	4639      	mov	r1, r7
 800846c:	4620      	mov	r0, r4
 800846e:	f000 f981 	bl	8008774 <_Bfree>
 8008472:	e695      	b.n	80081a0 <_dtoa_r+0x6a0>
 8008474:	2600      	movs	r6, #0
 8008476:	4637      	mov	r7, r6
 8008478:	e7e1      	b.n	800843e <_dtoa_r+0x93e>
 800847a:	9700      	str	r7, [sp, #0]
 800847c:	4637      	mov	r7, r6
 800847e:	e599      	b.n	8007fb4 <_dtoa_r+0x4b4>
 8008480:	40240000 	.word	0x40240000
 8008484:	9b08      	ldr	r3, [sp, #32]
 8008486:	2b00      	cmp	r3, #0
 8008488:	f000 80ca 	beq.w	8008620 <_dtoa_r+0xb20>
 800848c:	9b03      	ldr	r3, [sp, #12]
 800848e:	9302      	str	r3, [sp, #8]
 8008490:	2d00      	cmp	r5, #0
 8008492:	dd05      	ble.n	80084a0 <_dtoa_r+0x9a0>
 8008494:	4639      	mov	r1, r7
 8008496:	462a      	mov	r2, r5
 8008498:	4620      	mov	r0, r4
 800849a:	f000 fb3d 	bl	8008b18 <__lshift>
 800849e:	4607      	mov	r7, r0
 80084a0:	f1b8 0f00 	cmp.w	r8, #0
 80084a4:	d05b      	beq.n	800855e <_dtoa_r+0xa5e>
 80084a6:	6879      	ldr	r1, [r7, #4]
 80084a8:	4620      	mov	r0, r4
 80084aa:	f000 f923 	bl	80086f4 <_Balloc>
 80084ae:	4605      	mov	r5, r0
 80084b0:	b928      	cbnz	r0, 80084be <_dtoa_r+0x9be>
 80084b2:	4b87      	ldr	r3, [pc, #540]	; (80086d0 <_dtoa_r+0xbd0>)
 80084b4:	4602      	mov	r2, r0
 80084b6:	f240 21ea 	movw	r1, #746	; 0x2ea
 80084ba:	f7ff bb3b 	b.w	8007b34 <_dtoa_r+0x34>
 80084be:	693a      	ldr	r2, [r7, #16]
 80084c0:	3202      	adds	r2, #2
 80084c2:	0092      	lsls	r2, r2, #2
 80084c4:	f107 010c 	add.w	r1, r7, #12
 80084c8:	300c      	adds	r0, #12
 80084ca:	f7fe fdb7 	bl	800703c <memcpy>
 80084ce:	2201      	movs	r2, #1
 80084d0:	4629      	mov	r1, r5
 80084d2:	4620      	mov	r0, r4
 80084d4:	f000 fb20 	bl	8008b18 <__lshift>
 80084d8:	9b01      	ldr	r3, [sp, #4]
 80084da:	f103 0901 	add.w	r9, r3, #1
 80084de:	e9dd 2301 	ldrd	r2, r3, [sp, #4]
 80084e2:	4413      	add	r3, r2
 80084e4:	9305      	str	r3, [sp, #20]
 80084e6:	f00a 0301 	and.w	r3, sl, #1
 80084ea:	46b8      	mov	r8, r7
 80084ec:	9304      	str	r3, [sp, #16]
 80084ee:	4607      	mov	r7, r0
 80084f0:	4631      	mov	r1, r6
 80084f2:	ee18 0a10 	vmov	r0, s16
 80084f6:	f7ff fa75 	bl	80079e4 <quorem>
 80084fa:	4641      	mov	r1, r8
 80084fc:	9002      	str	r0, [sp, #8]
 80084fe:	f100 0a30 	add.w	sl, r0, #48	; 0x30
 8008502:	ee18 0a10 	vmov	r0, s16
 8008506:	f000 fb77 	bl	8008bf8 <__mcmp>
 800850a:	463a      	mov	r2, r7
 800850c:	9003      	str	r0, [sp, #12]
 800850e:	4631      	mov	r1, r6
 8008510:	4620      	mov	r0, r4
 8008512:	f000 fb8d 	bl	8008c30 <__mdiff>
 8008516:	68c2      	ldr	r2, [r0, #12]
 8008518:	f109 3bff 	add.w	fp, r9, #4294967295
 800851c:	4605      	mov	r5, r0
 800851e:	bb02      	cbnz	r2, 8008562 <_dtoa_r+0xa62>
 8008520:	4601      	mov	r1, r0
 8008522:	ee18 0a10 	vmov	r0, s16
 8008526:	f000 fb67 	bl	8008bf8 <__mcmp>
 800852a:	4602      	mov	r2, r0
 800852c:	4629      	mov	r1, r5
 800852e:	4620      	mov	r0, r4
 8008530:	9207      	str	r2, [sp, #28]
 8008532:	f000 f91f 	bl	8008774 <_Bfree>
 8008536:	e9dd 3206 	ldrd	r3, r2, [sp, #24]
 800853a:	ea43 0102 	orr.w	r1, r3, r2
 800853e:	9b04      	ldr	r3, [sp, #16]
 8008540:	430b      	orrs	r3, r1
 8008542:	464d      	mov	r5, r9
 8008544:	d10f      	bne.n	8008566 <_dtoa_r+0xa66>
 8008546:	f1ba 0f39 	cmp.w	sl, #57	; 0x39
 800854a:	d02a      	beq.n	80085a2 <_dtoa_r+0xaa2>
 800854c:	9b03      	ldr	r3, [sp, #12]
 800854e:	2b00      	cmp	r3, #0
 8008550:	dd02      	ble.n	8008558 <_dtoa_r+0xa58>
 8008552:	9b02      	ldr	r3, [sp, #8]
 8008554:	f103 0a31 	add.w	sl, r3, #49	; 0x31
 8008558:	f88b a000 	strb.w	sl, [fp]
 800855c:	e775      	b.n	800844a <_dtoa_r+0x94a>
 800855e:	4638      	mov	r0, r7
 8008560:	e7ba      	b.n	80084d8 <_dtoa_r+0x9d8>
 8008562:	2201      	movs	r2, #1
 8008564:	e7e2      	b.n	800852c <_dtoa_r+0xa2c>
 8008566:	9b03      	ldr	r3, [sp, #12]
 8008568:	2b00      	cmp	r3, #0
 800856a:	db04      	blt.n	8008576 <_dtoa_r+0xa76>
 800856c:	9906      	ldr	r1, [sp, #24]
 800856e:	430b      	orrs	r3, r1
 8008570:	9904      	ldr	r1, [sp, #16]
 8008572:	430b      	orrs	r3, r1
 8008574:	d122      	bne.n	80085bc <_dtoa_r+0xabc>
 8008576:	2a00      	cmp	r2, #0
 8008578:	ddee      	ble.n	8008558 <_dtoa_r+0xa58>
 800857a:	ee18 1a10 	vmov	r1, s16
 800857e:	2201      	movs	r2, #1
 8008580:	4620      	mov	r0, r4
 8008582:	f000 fac9 	bl	8008b18 <__lshift>
 8008586:	4631      	mov	r1, r6
 8008588:	ee08 0a10 	vmov	s16, r0
 800858c:	f000 fb34 	bl	8008bf8 <__mcmp>
 8008590:	2800      	cmp	r0, #0
 8008592:	dc03      	bgt.n	800859c <_dtoa_r+0xa9c>
 8008594:	d1e0      	bne.n	8008558 <_dtoa_r+0xa58>
 8008596:	f01a 0f01 	tst.w	sl, #1
 800859a:	d0dd      	beq.n	8008558 <_dtoa_r+0xa58>
 800859c:	f1ba 0f39 	cmp.w	sl, #57	; 0x39
 80085a0:	d1d7      	bne.n	8008552 <_dtoa_r+0xa52>
 80085a2:	2339      	movs	r3, #57	; 0x39
 80085a4:	f88b 3000 	strb.w	r3, [fp]
 80085a8:	462b      	mov	r3, r5
 80085aa:	461d      	mov	r5, r3
 80085ac:	3b01      	subs	r3, #1
 80085ae:	f815 2c01 	ldrb.w	r2, [r5, #-1]
 80085b2:	2a39      	cmp	r2, #57	; 0x39
 80085b4:	d071      	beq.n	800869a <_dtoa_r+0xb9a>
 80085b6:	3201      	adds	r2, #1
 80085b8:	701a      	strb	r2, [r3, #0]
 80085ba:	e746      	b.n	800844a <_dtoa_r+0x94a>
 80085bc:	2a00      	cmp	r2, #0
 80085be:	dd07      	ble.n	80085d0 <_dtoa_r+0xad0>
 80085c0:	f1ba 0f39 	cmp.w	sl, #57	; 0x39
 80085c4:	d0ed      	beq.n	80085a2 <_dtoa_r+0xaa2>
 80085c6:	f10a 0301 	add.w	r3, sl, #1
 80085ca:	f88b 3000 	strb.w	r3, [fp]
 80085ce:	e73c      	b.n	800844a <_dtoa_r+0x94a>
 80085d0:	9b05      	ldr	r3, [sp, #20]
 80085d2:	f809 ac01 	strb.w	sl, [r9, #-1]
 80085d6:	4599      	cmp	r9, r3
 80085d8:	d047      	beq.n	800866a <_dtoa_r+0xb6a>
 80085da:	ee18 1a10 	vmov	r1, s16
 80085de:	2300      	movs	r3, #0
 80085e0:	220a      	movs	r2, #10
 80085e2:	4620      	mov	r0, r4
 80085e4:	f000 f8e8 	bl	80087b8 <__multadd>
 80085e8:	45b8      	cmp	r8, r7
 80085ea:	ee08 0a10 	vmov	s16, r0
 80085ee:	f04f 0300 	mov.w	r3, #0
 80085f2:	f04f 020a 	mov.w	r2, #10
 80085f6:	4641      	mov	r1, r8
 80085f8:	4620      	mov	r0, r4
 80085fa:	d106      	bne.n	800860a <_dtoa_r+0xb0a>
 80085fc:	f000 f8dc 	bl	80087b8 <__multadd>
 8008600:	4680      	mov	r8, r0
 8008602:	4607      	mov	r7, r0
 8008604:	f109 0901 	add.w	r9, r9, #1
 8008608:	e772      	b.n	80084f0 <_dtoa_r+0x9f0>
 800860a:	f000 f8d5 	bl	80087b8 <__multadd>
 800860e:	4639      	mov	r1, r7
 8008610:	4680      	mov	r8, r0
 8008612:	2300      	movs	r3, #0
 8008614:	220a      	movs	r2, #10
 8008616:	4620      	mov	r0, r4
 8008618:	f000 f8ce 	bl	80087b8 <__multadd>
 800861c:	4607      	mov	r7, r0
 800861e:	e7f1      	b.n	8008604 <_dtoa_r+0xb04>
 8008620:	9b03      	ldr	r3, [sp, #12]
 8008622:	9302      	str	r3, [sp, #8]
 8008624:	9d01      	ldr	r5, [sp, #4]
 8008626:	ee18 0a10 	vmov	r0, s16
 800862a:	4631      	mov	r1, r6
 800862c:	f7ff f9da 	bl	80079e4 <quorem>
 8008630:	f100 0a30 	add.w	sl, r0, #48	; 0x30
 8008634:	9b01      	ldr	r3, [sp, #4]
 8008636:	f805 ab01 	strb.w	sl, [r5], #1
 800863a:	1aea      	subs	r2, r5, r3
 800863c:	9b02      	ldr	r3, [sp, #8]
 800863e:	4293      	cmp	r3, r2
 8008640:	dd09      	ble.n	8008656 <_dtoa_r+0xb56>
 8008642:	ee18 1a10 	vmov	r1, s16
 8008646:	2300      	movs	r3, #0
 8008648:	220a      	movs	r2, #10
 800864a:	4620      	mov	r0, r4
 800864c:	f000 f8b4 	bl	80087b8 <__multadd>
 8008650:	ee08 0a10 	vmov	s16, r0
 8008654:	e7e7      	b.n	8008626 <_dtoa_r+0xb26>
 8008656:	9b02      	ldr	r3, [sp, #8]
 8008658:	2b00      	cmp	r3, #0
 800865a:	bfc8      	it	gt
 800865c:	461d      	movgt	r5, r3
 800865e:	9b01      	ldr	r3, [sp, #4]
 8008660:	bfd8      	it	le
 8008662:	2501      	movle	r5, #1
 8008664:	441d      	add	r5, r3
 8008666:	f04f 0800 	mov.w	r8, #0
 800866a:	ee18 1a10 	vmov	r1, s16
 800866e:	2201      	movs	r2, #1
 8008670:	4620      	mov	r0, r4
 8008672:	f000 fa51 	bl	8008b18 <__lshift>
 8008676:	4631      	mov	r1, r6
 8008678:	ee08 0a10 	vmov	s16, r0
 800867c:	f000 fabc 	bl	8008bf8 <__mcmp>
 8008680:	2800      	cmp	r0, #0
 8008682:	dc91      	bgt.n	80085a8 <_dtoa_r+0xaa8>
 8008684:	d102      	bne.n	800868c <_dtoa_r+0xb8c>
 8008686:	f01a 0f01 	tst.w	sl, #1
 800868a:	d18d      	bne.n	80085a8 <_dtoa_r+0xaa8>
 800868c:	462b      	mov	r3, r5
 800868e:	461d      	mov	r5, r3
 8008690:	f813 2d01 	ldrb.w	r2, [r3, #-1]!
 8008694:	2a30      	cmp	r2, #48	; 0x30
 8008696:	d0fa      	beq.n	800868e <_dtoa_r+0xb8e>
 8008698:	e6d7      	b.n	800844a <_dtoa_r+0x94a>
 800869a:	9a01      	ldr	r2, [sp, #4]
 800869c:	429a      	cmp	r2, r3
 800869e:	d184      	bne.n	80085aa <_dtoa_r+0xaaa>
 80086a0:	9b00      	ldr	r3, [sp, #0]
 80086a2:	3301      	adds	r3, #1
 80086a4:	9300      	str	r3, [sp, #0]
 80086a6:	2331      	movs	r3, #49	; 0x31
 80086a8:	7013      	strb	r3, [r2, #0]
 80086aa:	e6ce      	b.n	800844a <_dtoa_r+0x94a>
 80086ac:	4b09      	ldr	r3, [pc, #36]	; (80086d4 <_dtoa_r+0xbd4>)
 80086ae:	f7ff ba95 	b.w	8007bdc <_dtoa_r+0xdc>
 80086b2:	9b21      	ldr	r3, [sp, #132]	; 0x84
 80086b4:	2b00      	cmp	r3, #0
 80086b6:	f47f aa6e 	bne.w	8007b96 <_dtoa_r+0x96>
 80086ba:	4b07      	ldr	r3, [pc, #28]	; (80086d8 <_dtoa_r+0xbd8>)
 80086bc:	f7ff ba8e 	b.w	8007bdc <_dtoa_r+0xdc>
 80086c0:	9b02      	ldr	r3, [sp, #8]
 80086c2:	2b00      	cmp	r3, #0
 80086c4:	dcae      	bgt.n	8008624 <_dtoa_r+0xb24>
 80086c6:	9b06      	ldr	r3, [sp, #24]
 80086c8:	2b02      	cmp	r3, #2
 80086ca:	f73f aea8 	bgt.w	800841e <_dtoa_r+0x91e>
 80086ce:	e7a9      	b.n	8008624 <_dtoa_r+0xb24>
 80086d0:	0800aa82 	.word	0x0800aa82
 80086d4:	0800a9bc 	.word	0x0800a9bc
 80086d8:	0800a9e0 	.word	0x0800a9e0

080086dc <_localeconv_r>:
 80086dc:	4800      	ldr	r0, [pc, #0]	; (80086e0 <_localeconv_r+0x4>)
 80086de:	4770      	bx	lr
 80086e0:	200001a4 	.word	0x200001a4

080086e4 <malloc>:
 80086e4:	4b02      	ldr	r3, [pc, #8]	; (80086f0 <malloc+0xc>)
 80086e6:	4601      	mov	r1, r0
 80086e8:	6818      	ldr	r0, [r3, #0]
 80086ea:	f000 bc09 	b.w	8008f00 <_malloc_r>
 80086ee:	bf00      	nop
 80086f0:	20000050 	.word	0x20000050

080086f4 <_Balloc>:
 80086f4:	b570      	push	{r4, r5, r6, lr}
 80086f6:	6a46      	ldr	r6, [r0, #36]	; 0x24
 80086f8:	4604      	mov	r4, r0
 80086fa:	460d      	mov	r5, r1
 80086fc:	b976      	cbnz	r6, 800871c <_Balloc+0x28>
 80086fe:	2010      	movs	r0, #16
 8008700:	f7ff fff0 	bl	80086e4 <malloc>
 8008704:	4602      	mov	r2, r0
 8008706:	6260      	str	r0, [r4, #36]	; 0x24
 8008708:	b920      	cbnz	r0, 8008714 <_Balloc+0x20>
 800870a:	4b18      	ldr	r3, [pc, #96]	; (800876c <_Balloc+0x78>)
 800870c:	4818      	ldr	r0, [pc, #96]	; (8008770 <_Balloc+0x7c>)
 800870e:	2166      	movs	r1, #102	; 0x66
 8008710:	f000 fdd6 	bl	80092c0 <__assert_func>
 8008714:	e9c0 6601 	strd	r6, r6, [r0, #4]
 8008718:	6006      	str	r6, [r0, #0]
 800871a:	60c6      	str	r6, [r0, #12]
 800871c:	6a66      	ldr	r6, [r4, #36]	; 0x24
 800871e:	68f3      	ldr	r3, [r6, #12]
 8008720:	b183      	cbz	r3, 8008744 <_Balloc+0x50>
 8008722:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8008724:	68db      	ldr	r3, [r3, #12]
 8008726:	f853 0025 	ldr.w	r0, [r3, r5, lsl #2]
 800872a:	b9b8      	cbnz	r0, 800875c <_Balloc+0x68>
 800872c:	2101      	movs	r1, #1
 800872e:	fa01 f605 	lsl.w	r6, r1, r5
 8008732:	1d72      	adds	r2, r6, #5
 8008734:	0092      	lsls	r2, r2, #2
 8008736:	4620      	mov	r0, r4
 8008738:	f000 fb60 	bl	8008dfc <_calloc_r>
 800873c:	b160      	cbz	r0, 8008758 <_Balloc+0x64>
 800873e:	e9c0 5601 	strd	r5, r6, [r0, #4]
 8008742:	e00e      	b.n	8008762 <_Balloc+0x6e>
 8008744:	2221      	movs	r2, #33	; 0x21
 8008746:	2104      	movs	r1, #4
 8008748:	4620      	mov	r0, r4
 800874a:	f000 fb57 	bl	8008dfc <_calloc_r>
 800874e:	6a63      	ldr	r3, [r4, #36]	; 0x24
 8008750:	60f0      	str	r0, [r6, #12]
 8008752:	68db      	ldr	r3, [r3, #12]
 8008754:	2b00      	cmp	r3, #0
 8008756:	d1e4      	bne.n	8008722 <_Balloc+0x2e>
 8008758:	2000      	movs	r0, #0
 800875a:	bd70      	pop	{r4, r5, r6, pc}
 800875c:	6802      	ldr	r2, [r0, #0]
 800875e:	f843 2025 	str.w	r2, [r3, r5, lsl #2]
 8008762:	2300      	movs	r3, #0
 8008764:	e9c0 3303 	strd	r3, r3, [r0, #12]
 8008768:	e7f7      	b.n	800875a <_Balloc+0x66>
 800876a:	bf00      	nop
 800876c:	0800a9ed 	.word	0x0800a9ed
 8008770:	0800aa93 	.word	0x0800aa93

08008774 <_Bfree>:
 8008774:	b570      	push	{r4, r5, r6, lr}
 8008776:	6a46      	ldr	r6, [r0, #36]	; 0x24
 8008778:	4605      	mov	r5, r0
 800877a:	460c      	mov	r4, r1
 800877c:	b976      	cbnz	r6, 800879c <_Bfree+0x28>
 800877e:	2010      	movs	r0, #16
 8008780:	f7ff ffb0 	bl	80086e4 <malloc>
 8008784:	4602      	mov	r2, r0
 8008786:	6268      	str	r0, [r5, #36]	; 0x24
 8008788:	b920      	cbnz	r0, 8008794 <_Bfree+0x20>
 800878a:	4b09      	ldr	r3, [pc, #36]	; (80087b0 <_Bfree+0x3c>)
 800878c:	4809      	ldr	r0, [pc, #36]	; (80087b4 <_Bfree+0x40>)
 800878e:	218a      	movs	r1, #138	; 0x8a
 8008790:	f000 fd96 	bl	80092c0 <__assert_func>
 8008794:	e9c0 6601 	strd	r6, r6, [r0, #4]
 8008798:	6006      	str	r6, [r0, #0]
 800879a:	60c6      	str	r6, [r0, #12]
 800879c:	b13c      	cbz	r4, 80087ae <_Bfree+0x3a>
 800879e:	6a6b      	ldr	r3, [r5, #36]	; 0x24
 80087a0:	6862      	ldr	r2, [r4, #4]
 80087a2:	68db      	ldr	r3, [r3, #12]
 80087a4:	f853 1022 	ldr.w	r1, [r3, r2, lsl #2]
 80087a8:	6021      	str	r1, [r4, #0]
 80087aa:	f843 4022 	str.w	r4, [r3, r2, lsl #2]
 80087ae:	bd70      	pop	{r4, r5, r6, pc}
 80087b0:	0800a9ed 	.word	0x0800a9ed
 80087b4:	0800aa93 	.word	0x0800aa93

080087b8 <__multadd>:
 80087b8:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 80087bc:	690d      	ldr	r5, [r1, #16]
 80087be:	4607      	mov	r7, r0
 80087c0:	460c      	mov	r4, r1
 80087c2:	461e      	mov	r6, r3
 80087c4:	f101 0c14 	add.w	ip, r1, #20
 80087c8:	2000      	movs	r0, #0
 80087ca:	f8dc 3000 	ldr.w	r3, [ip]
 80087ce:	b299      	uxth	r1, r3
 80087d0:	fb02 6101 	mla	r1, r2, r1, r6
 80087d4:	0c1e      	lsrs	r6, r3, #16
 80087d6:	0c0b      	lsrs	r3, r1, #16
 80087d8:	fb02 3306 	mla	r3, r2, r6, r3
 80087dc:	b289      	uxth	r1, r1
 80087de:	3001      	adds	r0, #1
 80087e0:	eb01 4103 	add.w	r1, r1, r3, lsl #16
 80087e4:	4285      	cmp	r5, r0
 80087e6:	f84c 1b04 	str.w	r1, [ip], #4
 80087ea:	ea4f 4613 	mov.w	r6, r3, lsr #16
 80087ee:	dcec      	bgt.n	80087ca <__multadd+0x12>
 80087f0:	b30e      	cbz	r6, 8008836 <__multadd+0x7e>
 80087f2:	68a3      	ldr	r3, [r4, #8]
 80087f4:	42ab      	cmp	r3, r5
 80087f6:	dc19      	bgt.n	800882c <__multadd+0x74>
 80087f8:	6861      	ldr	r1, [r4, #4]
 80087fa:	4638      	mov	r0, r7
 80087fc:	3101      	adds	r1, #1
 80087fe:	f7ff ff79 	bl	80086f4 <_Balloc>
 8008802:	4680      	mov	r8, r0
 8008804:	b928      	cbnz	r0, 8008812 <__multadd+0x5a>
 8008806:	4602      	mov	r2, r0
 8008808:	4b0c      	ldr	r3, [pc, #48]	; (800883c <__multadd+0x84>)
 800880a:	480d      	ldr	r0, [pc, #52]	; (8008840 <__multadd+0x88>)
 800880c:	21b5      	movs	r1, #181	; 0xb5
 800880e:	f000 fd57 	bl	80092c0 <__assert_func>
 8008812:	6922      	ldr	r2, [r4, #16]
 8008814:	3202      	adds	r2, #2
 8008816:	f104 010c 	add.w	r1, r4, #12
 800881a:	0092      	lsls	r2, r2, #2
 800881c:	300c      	adds	r0, #12
 800881e:	f7fe fc0d 	bl	800703c <memcpy>
 8008822:	4621      	mov	r1, r4
 8008824:	4638      	mov	r0, r7
 8008826:	f7ff ffa5 	bl	8008774 <_Bfree>
 800882a:	4644      	mov	r4, r8
 800882c:	eb04 0385 	add.w	r3, r4, r5, lsl #2
 8008830:	3501      	adds	r5, #1
 8008832:	615e      	str	r6, [r3, #20]
 8008834:	6125      	str	r5, [r4, #16]
 8008836:	4620      	mov	r0, r4
 8008838:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
 800883c:	0800aa82 	.word	0x0800aa82
 8008840:	0800aa93 	.word	0x0800aa93

08008844 <__hi0bits>:
 8008844:	0c03      	lsrs	r3, r0, #16
 8008846:	041b      	lsls	r3, r3, #16
 8008848:	b9d3      	cbnz	r3, 8008880 <__hi0bits+0x3c>
 800884a:	0400      	lsls	r0, r0, #16
 800884c:	2310      	movs	r3, #16
 800884e:	f010 4f7f 	tst.w	r0, #4278190080	; 0xff000000
 8008852:	bf04      	itt	eq
 8008854:	0200      	lsleq	r0, r0, #8
 8008856:	3308      	addeq	r3, #8
 8008858:	f010 4f70 	tst.w	r0, #4026531840	; 0xf0000000
 800885c:	bf04      	itt	eq
 800885e:	0100      	lsleq	r0, r0, #4
 8008860:	3304      	addeq	r3, #4
 8008862:	f010 4f40 	tst.w	r0, #3221225472	; 0xc0000000
 8008866:	bf04      	itt	eq
 8008868:	0080      	lsleq	r0, r0, #2
 800886a:	3302      	addeq	r3, #2
 800886c:	2800      	cmp	r0, #0
 800886e:	db05      	blt.n	800887c <__hi0bits+0x38>
 8008870:	f010 4f80 	tst.w	r0, #1073741824	; 0x40000000
 8008874:	f103 0301 	add.w	r3, r3, #1
 8008878:	bf08      	it	eq
 800887a:	2320      	moveq	r3, #32
 800887c:	4618      	mov	r0, r3
 800887e:	4770      	bx	lr
 8008880:	2300      	movs	r3, #0
 8008882:	e7e4      	b.n	800884e <__hi0bits+0xa>

08008884 <__lo0bits>:
 8008884:	6803      	ldr	r3, [r0, #0]
 8008886:	f013 0207 	ands.w	r2, r3, #7
 800888a:	4601      	mov	r1, r0
 800888c:	d00b      	beq.n	80088a6 <__lo0bits+0x22>
 800888e:	07da      	lsls	r2, r3, #31
 8008890:	d423      	bmi.n	80088da <__lo0bits+0x56>
 8008892:	0798      	lsls	r0, r3, #30
 8008894:	bf49      	itett	mi
 8008896:	085b      	lsrmi	r3, r3, #1
 8008898:	089b      	lsrpl	r3, r3, #2
 800889a:	2001      	movmi	r0, #1
 800889c:	600b      	strmi	r3, [r1, #0]
 800889e:	bf5c      	itt	pl
 80088a0:	600b      	strpl	r3, [r1, #0]
 80088a2:	2002      	movpl	r0, #2
 80088a4:	4770      	bx	lr
 80088a6:	b298      	uxth	r0, r3
 80088a8:	b9a8      	cbnz	r0, 80088d6 <__lo0bits+0x52>
 80088aa:	0c1b      	lsrs	r3, r3, #16
 80088ac:	2010      	movs	r0, #16
 80088ae:	b2da      	uxtb	r2, r3
 80088b0:	b90a      	cbnz	r2, 80088b6 <__lo0bits+0x32>
 80088b2:	3008      	adds	r0, #8
 80088b4:	0a1b      	lsrs	r3, r3, #8
 80088b6:	071a      	lsls	r2, r3, #28
 80088b8:	bf04      	itt	eq
 80088ba:	091b      	lsreq	r3, r3, #4
 80088bc:	3004      	addeq	r0, #4
 80088be:	079a      	lsls	r2, r3, #30
 80088c0:	bf04      	itt	eq
 80088c2:	089b      	lsreq	r3, r3, #2
 80088c4:	3002      	addeq	r0, #2
 80088c6:	07da      	lsls	r2, r3, #31
 80088c8:	d403      	bmi.n	80088d2 <__lo0bits+0x4e>
 80088ca:	085b      	lsrs	r3, r3, #1
 80088cc:	f100 0001 	add.w	r0, r0, #1
 80088d0:	d005      	beq.n	80088de <__lo0bits+0x5a>
 80088d2:	600b      	str	r3, [r1, #0]
 80088d4:	4770      	bx	lr
 80088d6:	4610      	mov	r0, r2
 80088d8:	e7e9      	b.n	80088ae <__lo0bits+0x2a>
 80088da:	2000      	movs	r0, #0
 80088dc:	4770      	bx	lr
 80088de:	2020      	movs	r0, #32
 80088e0:	4770      	bx	lr
	...

080088e4 <__i2b>:
 80088e4:	b510      	push	{r4, lr}
 80088e6:	460c      	mov	r4, r1
 80088e8:	2101      	movs	r1, #1
 80088ea:	f7ff ff03 	bl	80086f4 <_Balloc>
 80088ee:	4602      	mov	r2, r0
 80088f0:	b928      	cbnz	r0, 80088fe <__i2b+0x1a>
 80088f2:	4b05      	ldr	r3, [pc, #20]	; (8008908 <__i2b+0x24>)
 80088f4:	4805      	ldr	r0, [pc, #20]	; (800890c <__i2b+0x28>)
 80088f6:	f44f 71a0 	mov.w	r1, #320	; 0x140
 80088fa:	f000 fce1 	bl	80092c0 <__assert_func>
 80088fe:	2301      	movs	r3, #1
 8008900:	6144      	str	r4, [r0, #20]
 8008902:	6103      	str	r3, [r0, #16]
 8008904:	bd10      	pop	{r4, pc}
 8008906:	bf00      	nop
 8008908:	0800aa82 	.word	0x0800aa82
 800890c:	0800aa93 	.word	0x0800aa93

08008910 <__multiply>:
 8008910:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
 8008914:	4691      	mov	r9, r2
 8008916:	690a      	ldr	r2, [r1, #16]
 8008918:	f8d9 3010 	ldr.w	r3, [r9, #16]
 800891c:	429a      	cmp	r2, r3
 800891e:	bfb8      	it	lt
 8008920:	460b      	movlt	r3, r1
 8008922:	460c      	mov	r4, r1
 8008924:	bfbc      	itt	lt
 8008926:	464c      	movlt	r4, r9
 8008928:	4699      	movlt	r9, r3
 800892a:	6927      	ldr	r7, [r4, #16]
 800892c:	f8d9 a010 	ldr.w	sl, [r9, #16]
 8008930:	68a3      	ldr	r3, [r4, #8]
 8008932:	6861      	ldr	r1, [r4, #4]
 8008934:	eb07 060a 	add.w	r6, r7, sl
 8008938:	42b3      	cmp	r3, r6
 800893a:	b085      	sub	sp, #20
 800893c:	bfb8      	it	lt
 800893e:	3101      	addlt	r1, #1
 8008940:	f7ff fed8 	bl	80086f4 <_Balloc>
 8008944:	b930      	cbnz	r0, 8008954 <__multiply+0x44>
 8008946:	4602      	mov	r2, r0
 8008948:	4b44      	ldr	r3, [pc, #272]	; (8008a5c <__multiply+0x14c>)
 800894a:	4845      	ldr	r0, [pc, #276]	; (8008a60 <__multiply+0x150>)
 800894c:	f240 115d 	movw	r1, #349	; 0x15d
 8008950:	f000 fcb6 	bl	80092c0 <__assert_func>
 8008954:	f100 0514 	add.w	r5, r0, #20
 8008958:	eb05 0886 	add.w	r8, r5, r6, lsl #2
 800895c:	462b      	mov	r3, r5
 800895e:	2200      	movs	r2, #0
 8008960:	4543      	cmp	r3, r8
 8008962:	d321      	bcc.n	80089a8 <__multiply+0x98>
 8008964:	f104 0314 	add.w	r3, r4, #20
 8008968:	eb03 0787 	add.w	r7, r3, r7, lsl #2
 800896c:	f109 0314 	add.w	r3, r9, #20
 8008970:	eb03 028a 	add.w	r2, r3, sl, lsl #2
 8008974:	9202      	str	r2, [sp, #8]
 8008976:	1b3a      	subs	r2, r7, r4
 8008978:	3a15      	subs	r2, #21
 800897a:	f022 0203 	bic.w	r2, r2, #3
 800897e:	3204      	adds	r2, #4
 8008980:	f104 0115 	add.w	r1, r4, #21
 8008984:	428f      	cmp	r7, r1
 8008986:	bf38      	it	cc
 8008988:	2204      	movcc	r2, #4
 800898a:	9201      	str	r2, [sp, #4]
 800898c:	9a02      	ldr	r2, [sp, #8]
 800898e:	9303      	str	r3, [sp, #12]
 8008990:	429a      	cmp	r2, r3
 8008992:	d80c      	bhi.n	80089ae <__multiply+0x9e>
 8008994:	2e00      	cmp	r6, #0
 8008996:	dd03      	ble.n	80089a0 <__multiply+0x90>
 8008998:	f858 3d04 	ldr.w	r3, [r8, #-4]!
 800899c:	2b00      	cmp	r3, #0
 800899e:	d05a      	beq.n	8008a56 <__multiply+0x146>
 80089a0:	6106      	str	r6, [r0, #16]
 80089a2:	b005      	add	sp, #20
 80089a4:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
 80089a8:	f843 2b04 	str.w	r2, [r3], #4
 80089ac:	e7d8      	b.n	8008960 <__multiply+0x50>
 80089ae:	f8b3 a000 	ldrh.w	sl, [r3]
 80089b2:	f1ba 0f00 	cmp.w	sl, #0
 80089b6:	d024      	beq.n	8008a02 <__multiply+0xf2>
 80089b8:	f104 0e14 	add.w	lr, r4, #20
 80089bc:	46a9      	mov	r9, r5
 80089be:	f04f 0c00 	mov.w	ip, #0
 80089c2:	f85e 2b04 	ldr.w	r2, [lr], #4
 80089c6:	f8d9 1000 	ldr.w	r1, [r9]
 80089ca:	fa1f fb82 	uxth.w	fp, r2
 80089ce:	b289      	uxth	r1, r1
 80089d0:	fb0a 110b 	mla	r1, sl, fp, r1
 80089d4:	ea4f 4b12 	mov.w	fp, r2, lsr #16
 80089d8:	f8d9 2000 	ldr.w	r2, [r9]
 80089dc:	4461      	add	r1, ip
 80089de:	ea4f 4c12 	mov.w	ip, r2, lsr #16
 80089e2:	fb0a c20b 	mla	r2, sl, fp, ip
 80089e6:	eb02 4211 	add.w	r2, r2, r1, lsr #16
 80089ea:	b289      	uxth	r1, r1
 80089ec:	ea41 4102 	orr.w	r1, r1, r2, lsl #16
 80089f0:	4577      	cmp	r7, lr
 80089f2:	f849 1b04 	str.w	r1, [r9], #4
 80089f6:	ea4f 4c12 	mov.w	ip, r2, lsr #16
 80089fa:	d8e2      	bhi.n	80089c2 <__multiply+0xb2>
 80089fc:	9a01      	ldr	r2, [sp, #4]
 80089fe:	f845 c002 	str.w	ip, [r5, r2]
 8008a02:	9a03      	ldr	r2, [sp, #12]
 8008a04:	f8b2 9002 	ldrh.w	r9, [r2, #2]
 8008a08:	3304      	adds	r3, #4
 8008a0a:	f1b9 0f00 	cmp.w	r9, #0
 8008a0e:	d020      	beq.n	8008a52 <__multiply+0x142>
 8008a10:	6829      	ldr	r1, [r5, #0]
 8008a12:	f104 0c14 	add.w	ip, r4, #20
 8008a16:	46ae      	mov	lr, r5
 8008a18:	f04f 0a00 	mov.w	sl, #0
 8008a1c:	f8bc b000 	ldrh.w	fp, [ip]
 8008a20:	f8be 2002 	ldrh.w	r2, [lr, #2]
 8008a24:	fb09 220b 	mla	r2, r9, fp, r2
 8008a28:	4492      	add	sl, r2
 8008a2a:	b289      	uxth	r1, r1
 8008a2c:	ea41 410a 	orr.w	r1, r1, sl, lsl #16
 8008a30:	f84e 1b04 	str.w	r1, [lr], #4
 8008a34:	f85c 2b04 	ldr.w	r2, [ip], #4
 8008a38:	f8be 1000 	ldrh.w	r1, [lr]
 8008a3c:	0c12      	lsrs	r2, r2, #16
 8008a3e:	fb09 1102 	mla	r1, r9, r2, r1
 8008a42:	eb01 411a 	add.w	r1, r1, sl, lsr #16
 8008a46:	4567      	cmp	r7, ip
 8008a48:	ea4f 4a11 	mov.w	sl, r1, lsr #16
 8008a4c:	d8e6      	bhi.n	8008a1c <__multiply+0x10c>
 8008a4e:	9a01      	ldr	r2, [sp, #4]
 8008a50:	50a9      	str	r1, [r5, r2]
 8008a52:	3504      	adds	r5, #4
 8008a54:	e79a      	b.n	800898c <__multiply+0x7c>
 8008a56:	3e01      	subs	r6, #1
 8008a58:	e79c      	b.n	8008994 <__multiply+0x84>
 8008a5a:	bf00      	nop
 8008a5c:	0800aa82 	.word	0x0800aa82
 8008a60:	0800aa93 	.word	0x0800aa93

08008a64 <__pow5mult>:
 8008a64:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
 8008a68:	4615      	mov	r5, r2
 8008a6a:	f012 0203 	ands.w	r2, r2, #3
 8008a6e:	4606      	mov	r6, r0
 8008a70:	460f      	mov	r7, r1
 8008a72:	d007      	beq.n	8008a84 <__pow5mult+0x20>
 8008a74:	4c25      	ldr	r4, [pc, #148]	; (8008b0c <__pow5mult+0xa8>)
 8008a76:	3a01      	subs	r2, #1
 8008a78:	2300      	movs	r3, #0
 8008a7a:	f854 2022 	ldr.w	r2, [r4, r2, lsl #2]
 8008a7e:	f7ff fe9b 	bl	80087b8 <__multadd>
 8008a82:	4607      	mov	r7, r0
 8008a84:	10ad      	asrs	r5, r5, #2
 8008a86:	d03d      	beq.n	8008b04 <__pow5mult+0xa0>
 8008a88:	6a74      	ldr	r4, [r6, #36]	; 0x24
 8008a8a:	b97c      	cbnz	r4, 8008aac <__pow5mult+0x48>
 8008a8c:	2010      	movs	r0, #16
 8008a8e:	f7ff fe29 	bl	80086e4 <malloc>
 8008a92:	4602      	mov	r2, r0
 8008a94:	6270      	str	r0, [r6, #36]	; 0x24
 8008a96:	b928      	cbnz	r0, 8008aa4 <__pow5mult+0x40>
 8008a98:	4b1d      	ldr	r3, [pc, #116]	; (8008b10 <__pow5mult+0xac>)
 8008a9a:	481e      	ldr	r0, [pc, #120]	; (8008b14 <__pow5mult+0xb0>)
 8008a9c:	f44f 71d7 	mov.w	r1, #430	; 0x1ae
 8008aa0:	f000 fc0e 	bl	80092c0 <__assert_func>
 8008aa4:	e9c0 4401 	strd	r4, r4, [r0, #4]
 8008aa8:	6004      	str	r4, [r0, #0]
 8008aaa:	60c4      	str	r4, [r0, #12]
 8008aac:	f8d6 8024 	ldr.w	r8, [r6, #36]	; 0x24
 8008ab0:	f8d8 4008 	ldr.w	r4, [r8, #8]
 8008ab4:	b94c      	cbnz	r4, 8008aca <__pow5mult+0x66>
 8008ab6:	f240 2171 	movw	r1, #625	; 0x271
 8008aba:	4630      	mov	r0, r6
 8008abc:	f7ff ff12 	bl	80088e4 <__i2b>
 8008ac0:	2300      	movs	r3, #0
 8008ac2:	f8c8 0008 	str.w	r0, [r8, #8]
 8008ac6:	4604      	mov	r4, r0
 8008ac8:	6003      	str	r3, [r0, #0]
 8008aca:	f04f 0900 	mov.w	r9, #0
 8008ace:	07eb      	lsls	r3, r5, #31
 8008ad0:	d50a      	bpl.n	8008ae8 <__pow5mult+0x84>
 8008ad2:	4639      	mov	r1, r7
 8008ad4:	4622      	mov	r2, r4
 8008ad6:	4630      	mov	r0, r6
 8008ad8:	f7ff ff1a 	bl	8008910 <__multiply>
 8008adc:	4639      	mov	r1, r7
 8008ade:	4680      	mov	r8, r0
 8008ae0:	4630      	mov	r0, r6
 8008ae2:	f7ff fe47 	bl	8008774 <_Bfree>
 8008ae6:	4647      	mov	r7, r8
 8008ae8:	106d      	asrs	r5, r5, #1
 8008aea:	d00b      	beq.n	8008b04 <__pow5mult+0xa0>
 8008aec:	6820      	ldr	r0, [r4, #0]
 8008aee:	b938      	cbnz	r0, 8008b00 <__pow5mult+0x9c>
 8008af0:	4622      	mov	r2, r4
 8008af2:	4621      	mov	r1, r4
 8008af4:	4630      	mov	r0, r6
 8008af6:	f7ff ff0b 	bl	8008910 <__multiply>
 8008afa:	6020      	str	r0, [r4, #0]
 8008afc:	f8c0 9000 	str.w	r9, [r0]
 8008b00:	4604      	mov	r4, r0
 8008b02:	e7e4      	b.n	8008ace <__pow5mult+0x6a>
 8008b04:	4638      	mov	r0, r7
 8008b06:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
 8008b0a:	bf00      	nop
 8008b0c:	0800ac08 	.word	0x0800ac08
 8008b10:	0800a9ed 	.word	0x0800a9ed
 8008b14:	0800aa93 	.word	0x0800aa93

08008b18 <__lshift>:
 8008b18:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
 8008b1c:	460c      	mov	r4, r1
 8008b1e:	6849      	ldr	r1, [r1, #4]
 8008b20:	6923      	ldr	r3, [r4, #16]
 8008b22:	eb03 1862 	add.w	r8, r3, r2, asr #5
 8008b26:	68a3      	ldr	r3, [r4, #8]
 8008b28:	4607      	mov	r7, r0
 8008b2a:	4691      	mov	r9, r2
 8008b2c:	ea4f 1a62 	mov.w	sl, r2, asr #5
 8008b30:	f108 0601 	add.w	r6, r8, #1
 8008b34:	42b3      	cmp	r3, r6
 8008b36:	db0b      	blt.n	8008b50 <__lshift+0x38>
 8008b38:	4638      	mov	r0, r7
 8008b3a:	f7ff fddb 	bl	80086f4 <_Balloc>
 8008b3e:	4605      	mov	r5, r0
 8008b40:	b948      	cbnz	r0, 8008b56 <__lshift+0x3e>
 8008b42:	4602      	mov	r2, r0
 8008b44:	4b2a      	ldr	r3, [pc, #168]	; (8008bf0 <__lshift+0xd8>)
 8008b46:	482b      	ldr	r0, [pc, #172]	; (8008bf4 <__lshift+0xdc>)
 8008b48:	f240 11d9 	movw	r1, #473	; 0x1d9
 8008b4c:	f000 fbb8 	bl	80092c0 <__assert_func>
 8008b50:	3101      	adds	r1, #1
 8008b52:	005b      	lsls	r3, r3, #1
 8008b54:	e7ee      	b.n	8008b34 <__lshift+0x1c>
 8008b56:	2300      	movs	r3, #0
 8008b58:	f100 0114 	add.w	r1, r0, #20
 8008b5c:	f100 0210 	add.w	r2, r0, #16
 8008b60:	4618      	mov	r0, r3
 8008b62:	4553      	cmp	r3, sl
 8008b64:	db37      	blt.n	8008bd6 <__lshift+0xbe>
 8008b66:	6920      	ldr	r0, [r4, #16]
 8008b68:	ea2a 7aea 	bic.w	sl, sl, sl, asr #31
 8008b6c:	f104 0314 	add.w	r3, r4, #20
 8008b70:	f019 091f 	ands.w	r9, r9, #31
 8008b74:	eb01 018a 	add.w	r1, r1, sl, lsl #2
 8008b78:	eb03 0080 	add.w	r0, r3, r0, lsl #2
 8008b7c:	d02f      	beq.n	8008bde <__lshift+0xc6>
 8008b7e:	f1c9 0e20 	rsb	lr, r9, #32
 8008b82:	468a      	mov	sl, r1
 8008b84:	f04f 0c00 	mov.w	ip, #0
 8008b88:	681a      	ldr	r2, [r3, #0]
 8008b8a:	fa02 f209 	lsl.w	r2, r2, r9
 8008b8e:	ea42 020c 	orr.w	r2, r2, ip
 8008b92:	f84a 2b04 	str.w	r2, [sl], #4
 8008b96:	f853 2b04 	ldr.w	r2, [r3], #4
 8008b9a:	4298      	cmp	r0, r3
 8008b9c:	fa22 fc0e 	lsr.w	ip, r2, lr
 8008ba0:	d8f2      	bhi.n	8008b88 <__lshift+0x70>
 8008ba2:	1b03      	subs	r3, r0, r4
 8008ba4:	3b15      	subs	r3, #21
 8008ba6:	f023 0303 	bic.w	r3, r3, #3
 8008baa:	3304      	adds	r3, #4
 8008bac:	f104 0215 	add.w	r2, r4, #21
 8008bb0:	4290      	cmp	r0, r2
 8008bb2:	bf38      	it	cc
 8008bb4:	2304      	movcc	r3, #4
 8008bb6:	f841 c003 	str.w	ip, [r1, r3]
 8008bba:	f1bc 0f00 	cmp.w	ip, #0
 8008bbe:	d001      	beq.n	8008bc4 <__lshift+0xac>
 8008bc0:	f108 0602 	add.w	r6, r8, #2
 8008bc4:	3e01      	subs	r6, #1
 8008bc6:	4638      	mov	r0, r7
 8008bc8:	612e      	str	r6, [r5, #16]
 8008bca:	4621      	mov	r1, r4
 8008bcc:	f7ff fdd2 	bl	8008774 <_Bfree>
 8008bd0:	4628      	mov	r0, r5
 8008bd2:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
 8008bd6:	f842 0f04 	str.w	r0, [r2, #4]!
 8008bda:	3301      	adds	r3, #1
 8008bdc:	e7c1      	b.n	8008b62 <__lshift+0x4a>
 8008bde:	3904      	subs	r1, #4
 8008be0:	f853 2b04 	ldr.w	r2, [r3], #4
 8008be4:	f841 2f04 	str.w	r2, [r1, #4]!
 8008be8:	4298      	cmp	r0, r3
 8008bea:	d8f9      	bhi.n	8008be0 <__lshift+0xc8>
 8008bec:	e7ea      	b.n	8008bc4 <__lshift+0xac>
 8008bee:	bf00      	nop
 8008bf0:	0800aa82 	.word	0x0800aa82
 8008bf4:	0800aa93 	.word	0x0800aa93

08008bf8 <__mcmp>:
 8008bf8:	b530      	push	{r4, r5, lr}
 8008bfa:	6902      	ldr	r2, [r0, #16]
 8008bfc:	690c      	ldr	r4, [r1, #16]
 8008bfe:	1b12      	subs	r2, r2, r4
 8008c00:	d10e      	bne.n	8008c20 <__mcmp+0x28>
 8008c02:	f100 0314 	add.w	r3, r0, #20
 8008c06:	3114      	adds	r1, #20
 8008c08:	eb03 0084 	add.w	r0, r3, r4, lsl #2
 8008c0c:	eb01 0184 	add.w	r1, r1, r4, lsl #2
 8008c10:	f850 5d04 	ldr.w	r5, [r0, #-4]!
 8008c14:	f851 4d04 	ldr.w	r4, [r1, #-4]!
 8008c18:	42a5      	cmp	r5, r4
 8008c1a:	d003      	beq.n	8008c24 <__mcmp+0x2c>
 8008c1c:	d305      	bcc.n	8008c2a <__mcmp+0x32>
 8008c1e:	2201      	movs	r2, #1
 8008c20:	4610      	mov	r0, r2
 8008c22:	bd30      	pop	{r4, r5, pc}
 8008c24:	4283      	cmp	r3, r0
 8008c26:	d3f3      	bcc.n	8008c10 <__mcmp+0x18>
 8008c28:	e7fa      	b.n	8008c20 <__mcmp+0x28>
 8008c2a:	f04f 32ff 	mov.w	r2, #4294967295
 8008c2e:	e7f7      	b.n	8008c20 <__mcmp+0x28>

08008c30 <__mdiff>:
 8008c30:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
 8008c34:	460c      	mov	r4, r1
 8008c36:	4606      	mov	r6, r0
 8008c38:	4611      	mov	r1, r2
 8008c3a:	4620      	mov	r0, r4
 8008c3c:	4690      	mov	r8, r2
 8008c3e:	f7ff ffdb 	bl	8008bf8 <__mcmp>
 8008c42:	1e05      	subs	r5, r0, #0
 8008c44:	d110      	bne.n	8008c68 <__mdiff+0x38>
 8008c46:	4629      	mov	r1, r5
 8008c48:	4630      	mov	r0, r6
 8008c4a:	f7ff fd53 	bl	80086f4 <_Balloc>
 8008c4e:	b930      	cbnz	r0, 8008c5e <__mdiff+0x2e>
 8008c50:	4b3a      	ldr	r3, [pc, #232]	; (8008d3c <__mdiff+0x10c>)
 8008c52:	4602      	mov	r2, r0
 8008c54:	f240 2132 	movw	r1, #562	; 0x232
 8008c58:	4839      	ldr	r0, [pc, #228]	; (8008d40 <__mdiff+0x110>)
 8008c5a:	f000 fb31 	bl	80092c0 <__assert_func>
 8008c5e:	2301      	movs	r3, #1
 8008c60:	e9c0 3504 	strd	r3, r5, [r0, #16]
 8008c64:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
 8008c68:	bfa4      	itt	ge
 8008c6a:	4643      	movge	r3, r8
 8008c6c:	46a0      	movge	r8, r4
 8008c6e:	4630      	mov	r0, r6
 8008c70:	f8d8 1004 	ldr.w	r1, [r8, #4]
 8008c74:	bfa6      	itte	ge
 8008c76:	461c      	movge	r4, r3
 8008c78:	2500      	movge	r5, #0
 8008c7a:	2501      	movlt	r5, #1
 8008c7c:	f7ff fd3a 	bl	80086f4 <_Balloc>
 8008c80:	b920      	cbnz	r0, 8008c8c <__mdiff+0x5c>
 8008c82:	4b2e      	ldr	r3, [pc, #184]	; (8008d3c <__mdiff+0x10c>)
 8008c84:	4602      	mov	r2, r0
 8008c86:	f44f 7110 	mov.w	r1, #576	; 0x240
 8008c8a:	e7e5      	b.n	8008c58 <__mdiff+0x28>
 8008c8c:	f8d8 7010 	ldr.w	r7, [r8, #16]
 8008c90:	6926      	ldr	r6, [r4, #16]
 8008c92:	60c5      	str	r5, [r0, #12]
 8008c94:	f104 0914 	add.w	r9, r4, #20
 8008c98:	f108 0514 	add.w	r5, r8, #20
 8008c9c:	f100 0e14 	add.w	lr, r0, #20
 8008ca0:	eb05 0c87 	add.w	ip, r5, r7, lsl #2
 8008ca4:	eb09 0686 	add.w	r6, r9, r6, lsl #2
 8008ca8:	f108 0210 	add.w	r2, r8, #16
 8008cac:	46f2      	mov	sl, lr
 8008cae:	2100      	movs	r1, #0
 8008cb0:	f859 3b04 	ldr.w	r3, [r9], #4
 8008cb4:	f852 bf04 	ldr.w	fp, [r2, #4]!
 8008cb8:	fa1f f883 	uxth.w	r8, r3
 8008cbc:	fa11 f18b 	uxtah	r1, r1, fp
 8008cc0:	0c1b      	lsrs	r3, r3, #16
 8008cc2:	eba1 0808 	sub.w	r8, r1, r8
 8008cc6:	ebc3 431b 	rsb	r3, r3, fp, lsr #16
 8008cca:	eb03 4328 	add.w	r3, r3, r8, asr #16
 8008cce:	fa1f f888 	uxth.w	r8, r8
 8008cd2:	1419      	asrs	r1, r3, #16
 8008cd4:	454e      	cmp	r6, r9
 8008cd6:	ea48 4303 	orr.w	r3, r8, r3, lsl #16
 8008cda:	f84a 3b04 	str.w	r3, [sl], #4
 8008cde:	d8e7      	bhi.n	8008cb0 <__mdiff+0x80>
 8008ce0:	1b33      	subs	r3, r6, r4
 8008ce2:	3b15      	subs	r3, #21
 8008ce4:	f023 0303 	bic.w	r3, r3, #3
 8008ce8:	3304      	adds	r3, #4
 8008cea:	3415      	adds	r4, #21
 8008cec:	42a6      	cmp	r6, r4
 8008cee:	bf38      	it	cc
 8008cf0:	2304      	movcc	r3, #4
 8008cf2:	441d      	add	r5, r3
 8008cf4:	4473      	add	r3, lr
 8008cf6:	469e      	mov	lr, r3
 8008cf8:	462e      	mov	r6, r5
 8008cfa:	4566      	cmp	r6, ip
 8008cfc:	d30e      	bcc.n	8008d1c <__mdiff+0xec>
 8008cfe:	f10c 0203 	add.w	r2, ip, #3
 8008d02:	1b52      	subs	r2, r2, r5
 8008d04:	f022 0203 	bic.w	r2, r2, #3
 8008d08:	3d03      	subs	r5, #3
 8008d0a:	45ac      	cmp	ip, r5
 8008d0c:	bf38      	it	cc
 8008d0e:	2200      	movcc	r2, #0
 8008d10:	441a      	add	r2, r3
 8008d12:	f852 3d04 	ldr.w	r3, [r2, #-4]!
 8008d16:	b17b      	cbz	r3, 8008d38 <__mdiff+0x108>
 8008d18:	6107      	str	r7, [r0, #16]
 8008d1a:	e7a3      	b.n	8008c64 <__mdiff+0x34>
 8008d1c:	f856 8b04 	ldr.w	r8, [r6], #4
 8008d20:	fa11 f288 	uxtah	r2, r1, r8
 8008d24:	1414      	asrs	r4, r2, #16
 8008d26:	eb04 4418 	add.w	r4, r4, r8, lsr #16
 8008d2a:	b292      	uxth	r2, r2
 8008d2c:	ea42 4204 	orr.w	r2, r2, r4, lsl #16
 8008d30:	f84e 2b04 	str.w	r2, [lr], #4
 8008d34:	1421      	asrs	r1, r4, #16
 8008d36:	e7e0      	b.n	8008cfa <__mdiff+0xca>
 8008d38:	3f01      	subs	r7, #1
 8008d3a:	e7ea      	b.n	8008d12 <__mdiff+0xe2>
 8008d3c:	0800aa82 	.word	0x0800aa82
 8008d40:	0800aa93 	.word	0x0800aa93

08008d44 <__d2b>:
 8008d44:	e92d 43f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
 8008d48:	4689      	mov	r9, r1
 8008d4a:	2101      	movs	r1, #1
 8008d4c:	ec57 6b10 	vmov	r6, r7, d0
 8008d50:	4690      	mov	r8, r2
 8008d52:	f7ff fccf 	bl	80086f4 <_Balloc>
 8008d56:	4604      	mov	r4, r0
 8008d58:	b930      	cbnz	r0, 8008d68 <__d2b+0x24>
 8008d5a:	4602      	mov	r2, r0
 8008d5c:	4b25      	ldr	r3, [pc, #148]	; (8008df4 <__d2b+0xb0>)
 8008d5e:	4826      	ldr	r0, [pc, #152]	; (8008df8 <__d2b+0xb4>)
 8008d60:	f240 310a 	movw	r1, #778	; 0x30a
 8008d64:	f000 faac 	bl	80092c0 <__assert_func>
 8008d68:	f3c7 550a 	ubfx	r5, r7, #20, #11
 8008d6c:	f3c7 0313 	ubfx	r3, r7, #0, #20
 8008d70:	bb35      	cbnz	r5, 8008dc0 <__d2b+0x7c>
 8008d72:	2e00      	cmp	r6, #0
 8008d74:	9301      	str	r3, [sp, #4]
 8008d76:	d028      	beq.n	8008dca <__d2b+0x86>
 8008d78:	4668      	mov	r0, sp
 8008d7a:	9600      	str	r6, [sp, #0]
 8008d7c:	f7ff fd82 	bl	8008884 <__lo0bits>
 8008d80:	9900      	ldr	r1, [sp, #0]
 8008d82:	b300      	cbz	r0, 8008dc6 <__d2b+0x82>
 8008d84:	9a01      	ldr	r2, [sp, #4]
 8008d86:	f1c0 0320 	rsb	r3, r0, #32
 8008d8a:	fa02 f303 	lsl.w	r3, r2, r3
 8008d8e:	430b      	orrs	r3, r1
 8008d90:	40c2      	lsrs	r2, r0
 8008d92:	6163      	str	r3, [r4, #20]
 8008d94:	9201      	str	r2, [sp, #4]
 8008d96:	9b01      	ldr	r3, [sp, #4]
 8008d98:	61a3      	str	r3, [r4, #24]
 8008d9a:	2b00      	cmp	r3, #0
 8008d9c:	bf14      	ite	ne
 8008d9e:	2202      	movne	r2, #2
 8008da0:	2201      	moveq	r2, #1
 8008da2:	6122      	str	r2, [r4, #16]
 8008da4:	b1d5      	cbz	r5, 8008ddc <__d2b+0x98>
 8008da6:	f2a5 4533 	subw	r5, r5, #1075	; 0x433
 8008daa:	4405      	add	r5, r0
 8008dac:	f8c9 5000 	str.w	r5, [r9]
 8008db0:	f1c0 0035 	rsb	r0, r0, #53	; 0x35
 8008db4:	f8c8 0000 	str.w	r0, [r8]
 8008db8:	4620      	mov	r0, r4
 8008dba:	b003      	add	sp, #12
 8008dbc:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
 8008dc0:	f443 1380 	orr.w	r3, r3, #1048576	; 0x100000
 8008dc4:	e7d5      	b.n	8008d72 <__d2b+0x2e>
 8008dc6:	6161      	str	r1, [r4, #20]
 8008dc8:	e7e5      	b.n	8008d96 <__d2b+0x52>
 8008dca:	a801      	add	r0, sp, #4
 8008dcc:	f7ff fd5a 	bl	8008884 <__lo0bits>
 8008dd0:	9b01      	ldr	r3, [sp, #4]
 8008dd2:	6163      	str	r3, [r4, #20]
 8008dd4:	2201      	movs	r2, #1
 8008dd6:	6122      	str	r2, [r4, #16]
 8008dd8:	3020      	adds	r0, #32
 8008dda:	e7e3      	b.n	8008da4 <__d2b+0x60>
 8008ddc:	eb04 0382 	add.w	r3, r4, r2, lsl #2
 8008de0:	f2a0 4032 	subw	r0, r0, #1074	; 0x432
 8008de4:	f8c9 0000 	str.w	r0, [r9]
 8008de8:	6918      	ldr	r0, [r3, #16]
 8008dea:	f7ff fd2b 	bl	8008844 <__hi0bits>
 8008dee:	ebc0 1042 	rsb	r0, r0, r2, lsl #5
 8008df2:	e7df      	b.n	8008db4 <__d2b+0x70>
 8008df4:	0800aa82 	.word	0x0800aa82
 8008df8:	0800aa93 	.word	0x0800aa93

08008dfc <_calloc_r>:
 8008dfc:	b537      	push	{r0, r1, r2, r4, r5, lr}
 8008dfe:	fba1 2402 	umull	r2, r4, r1, r2
 8008e02:	b94c      	cbnz	r4, 8008e18 <_calloc_r+0x1c>
 8008e04:	4611      	mov	r1, r2
 8008e06:	9201      	str	r2, [sp, #4]
 8008e08:	f000 f87a 	bl	8008f00 <_malloc_r>
 8008e0c:	9a01      	ldr	r2, [sp, #4]
 8008e0e:	4605      	mov	r5, r0
 8008e10:	b930      	cbnz	r0, 8008e20 <_calloc_r+0x24>
 8008e12:	4628      	mov	r0, r5
 8008e14:	b003      	add	sp, #12
 8008e16:	bd30      	pop	{r4, r5, pc}
 8008e18:	220c      	movs	r2, #12
 8008e1a:	6002      	str	r2, [r0, #0]
 8008e1c:	2500      	movs	r5, #0
 8008e1e:	e7f8      	b.n	8008e12 <_calloc_r+0x16>
 8008e20:	4621      	mov	r1, r4
 8008e22:	f7fe f919 	bl	8007058 <memset>
 8008e26:	e7f4      	b.n	8008e12 <_calloc_r+0x16>

08008e28 <_free_r>:
 8008e28:	b537      	push	{r0, r1, r2, r4, r5, lr}
 8008e2a:	2900      	cmp	r1, #0
 8008e2c:	d044      	beq.n	8008eb8 <_free_r+0x90>
 8008e2e:	f851 3c04 	ldr.w	r3, [r1, #-4]
 8008e32:	9001      	str	r0, [sp, #4]
 8008e34:	2b00      	cmp	r3, #0
 8008e36:	f1a1 0404 	sub.w	r4, r1, #4
 8008e3a:	bfb8      	it	lt
 8008e3c:	18e4      	addlt	r4, r4, r3
 8008e3e:	f000 fa9b 	bl	8009378 <__malloc_lock>
 8008e42:	4a1e      	ldr	r2, [pc, #120]	; (8008ebc <_free_r+0x94>)
 8008e44:	9801      	ldr	r0, [sp, #4]
 8008e46:	6813      	ldr	r3, [r2, #0]
 8008e48:	b933      	cbnz	r3, 8008e58 <_free_r+0x30>
 8008e4a:	6063      	str	r3, [r4, #4]
 8008e4c:	6014      	str	r4, [r2, #0]
 8008e4e:	b003      	add	sp, #12
 8008e50:	e8bd 4030 	ldmia.w	sp!, {r4, r5, lr}
 8008e54:	f000 ba96 	b.w	8009384 <__malloc_unlock>
 8008e58:	42a3      	cmp	r3, r4
 8008e5a:	d908      	bls.n	8008e6e <_free_r+0x46>
 8008e5c:	6825      	ldr	r5, [r4, #0]
 8008e5e:	1961      	adds	r1, r4, r5
 8008e60:	428b      	cmp	r3, r1
 8008e62:	bf01      	itttt	eq
 8008e64:	6819      	ldreq	r1, [r3, #0]
 8008e66:	685b      	ldreq	r3, [r3, #4]
 8008e68:	1949      	addeq	r1, r1, r5
 8008e6a:	6021      	streq	r1, [r4, #0]
 8008e6c:	e7ed      	b.n	8008e4a <_free_r+0x22>
 8008e6e:	461a      	mov	r2, r3
 8008e70:	685b      	ldr	r3, [r3, #4]
 8008e72:	b10b      	cbz	r3, 8008e78 <_free_r+0x50>
 8008e74:	42a3      	cmp	r3, r4
 8008e76:	d9fa      	bls.n	8008e6e <_free_r+0x46>
 8008e78:	6811      	ldr	r1, [r2, #0]
 8008e7a:	1855      	adds	r5, r2, r1
 8008e7c:	42a5      	cmp	r5, r4
 8008e7e:	d10b      	bne.n	8008e98 <_free_r+0x70>
 8008e80:	6824      	ldr	r4, [r4, #0]
 8008e82:	4421      	add	r1, r4
 8008e84:	1854      	adds	r4, r2, r1
 8008e86:	42a3      	cmp	r3, r4
 8008e88:	6011      	str	r1, [r2, #0]
 8008e8a:	d1e0      	bne.n	8008e4e <_free_r+0x26>
 8008e8c:	681c      	ldr	r4, [r3, #0]
 8008e8e:	685b      	ldr	r3, [r3, #4]
 8008e90:	6053      	str	r3, [r2, #4]
 8008e92:	4421      	add	r1, r4
 8008e94:	6011      	str	r1, [r2, #0]
 8008e96:	e7da      	b.n	8008e4e <_free_r+0x26>
 8008e98:	d902      	bls.n	8008ea0 <_free_r+0x78>
 8008e9a:	230c      	movs	r3, #12
 8008e9c:	6003      	str	r3, [r0, #0]
 8008e9e:	e7d6      	b.n	8008e4e <_free_r+0x26>
 8008ea0:	6825      	ldr	r5, [r4, #0]
 8008ea2:	1961      	adds	r1, r4, r5
 8008ea4:	428b      	cmp	r3, r1
 8008ea6:	bf04      	itt	eq
 8008ea8:	6819      	ldreq	r1, [r3, #0]
 8008eaa:	685b      	ldreq	r3, [r3, #4]
 8008eac:	6063      	str	r3, [r4, #4]
 8008eae:	bf04      	itt	eq
 8008eb0:	1949      	addeq	r1, r1, r5
 8008eb2:	6021      	streq	r1, [r4, #0]
 8008eb4:	6054      	str	r4, [r2, #4]
 8008eb6:	e7ca      	b.n	8008e4e <_free_r+0x26>
 8008eb8:	b003      	add	sp, #12
 8008eba:	bd30      	pop	{r4, r5, pc}
 8008ebc:	200008a0 	.word	0x200008a0

08008ec0 <sbrk_aligned>:
 8008ec0:	b570      	push	{r4, r5, r6, lr}
 8008ec2:	4e0e      	ldr	r6, [pc, #56]	; (8008efc <sbrk_aligned+0x3c>)
 8008ec4:	460c      	mov	r4, r1
 8008ec6:	6831      	ldr	r1, [r6, #0]
 8008ec8:	4605      	mov	r5, r0
 8008eca:	b911      	cbnz	r1, 8008ed2 <sbrk_aligned+0x12>
 8008ecc:	f000 f9e8 	bl	80092a0 <_sbrk_r>
 8008ed0:	6030      	str	r0, [r6, #0]
 8008ed2:	4621      	mov	r1, r4
 8008ed4:	4628      	mov	r0, r5
 8008ed6:	f000 f9e3 	bl	80092a0 <_sbrk_r>
 8008eda:	1c43      	adds	r3, r0, #1
 8008edc:	d00a      	beq.n	8008ef4 <sbrk_aligned+0x34>
 8008ede:	1cc4      	adds	r4, r0, #3
 8008ee0:	f024 0403 	bic.w	r4, r4, #3
 8008ee4:	42a0      	cmp	r0, r4
 8008ee6:	d007      	beq.n	8008ef8 <sbrk_aligned+0x38>
 8008ee8:	1a21      	subs	r1, r4, r0
 8008eea:	4628      	mov	r0, r5
 8008eec:	f000 f9d8 	bl	80092a0 <_sbrk_r>
 8008ef0:	3001      	adds	r0, #1
 8008ef2:	d101      	bne.n	8008ef8 <sbrk_aligned+0x38>
 8008ef4:	f04f 34ff 	mov.w	r4, #4294967295
 8008ef8:	4620      	mov	r0, r4
 8008efa:	bd70      	pop	{r4, r5, r6, pc}
 8008efc:	200008a4 	.word	0x200008a4

08008f00 <_malloc_r>:
 8008f00:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 8008f04:	1ccd      	adds	r5, r1, #3
 8008f06:	f025 0503 	bic.w	r5, r5, #3
 8008f0a:	3508      	adds	r5, #8
 8008f0c:	2d0c      	cmp	r5, #12
 8008f0e:	bf38      	it	cc
 8008f10:	250c      	movcc	r5, #12
 8008f12:	2d00      	cmp	r5, #0
 8008f14:	4607      	mov	r7, r0
 8008f16:	db01      	blt.n	8008f1c <_malloc_r+0x1c>
 8008f18:	42a9      	cmp	r1, r5
 8008f1a:	d905      	bls.n	8008f28 <_malloc_r+0x28>
 8008f1c:	230c      	movs	r3, #12
 8008f1e:	603b      	str	r3, [r7, #0]
 8008f20:	2600      	movs	r6, #0
 8008f22:	4630      	mov	r0, r6
 8008f24:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
 8008f28:	4e2e      	ldr	r6, [pc, #184]	; (8008fe4 <_malloc_r+0xe4>)
 8008f2a:	f000 fa25 	bl	8009378 <__malloc_lock>
 8008f2e:	6833      	ldr	r3, [r6, #0]
 8008f30:	461c      	mov	r4, r3
 8008f32:	bb34      	cbnz	r4, 8008f82 <_malloc_r+0x82>
 8008f34:	4629      	mov	r1, r5
 8008f36:	4638      	mov	r0, r7
 8008f38:	f7ff ffc2 	bl	8008ec0 <sbrk_aligned>
 8008f3c:	1c43      	adds	r3, r0, #1
 8008f3e:	4604      	mov	r4, r0
 8008f40:	d14d      	bne.n	8008fde <_malloc_r+0xde>
 8008f42:	6834      	ldr	r4, [r6, #0]
 8008f44:	4626      	mov	r6, r4
 8008f46:	2e00      	cmp	r6, #0
 8008f48:	d140      	bne.n	8008fcc <_malloc_r+0xcc>
 8008f4a:	6823      	ldr	r3, [r4, #0]
 8008f4c:	4631      	mov	r1, r6
 8008f4e:	4638      	mov	r0, r7
 8008f50:	eb04 0803 	add.w	r8, r4, r3
 8008f54:	f000 f9a4 	bl	80092a0 <_sbrk_r>
 8008f58:	4580      	cmp	r8, r0
 8008f5a:	d13a      	bne.n	8008fd2 <_malloc_r+0xd2>
 8008f5c:	6821      	ldr	r1, [r4, #0]
 8008f5e:	3503      	adds	r5, #3
 8008f60:	1a6d      	subs	r5, r5, r1
 8008f62:	f025 0503 	bic.w	r5, r5, #3
 8008f66:	3508      	adds	r5, #8
 8008f68:	2d0c      	cmp	r5, #12
 8008f6a:	bf38      	it	cc
 8008f6c:	250c      	movcc	r5, #12
 8008f6e:	4629      	mov	r1, r5
 8008f70:	4638      	mov	r0, r7
 8008f72:	f7ff ffa5 	bl	8008ec0 <sbrk_aligned>
 8008f76:	3001      	adds	r0, #1
 8008f78:	d02b      	beq.n	8008fd2 <_malloc_r+0xd2>
 8008f7a:	6823      	ldr	r3, [r4, #0]
 8008f7c:	442b      	add	r3, r5
 8008f7e:	6023      	str	r3, [r4, #0]
 8008f80:	e00e      	b.n	8008fa0 <_malloc_r+0xa0>
 8008f82:	6822      	ldr	r2, [r4, #0]
 8008f84:	1b52      	subs	r2, r2, r5
 8008f86:	d41e      	bmi.n	8008fc6 <_malloc_r+0xc6>
 8008f88:	2a0b      	cmp	r2, #11
 8008f8a:	d916      	bls.n	8008fba <_malloc_r+0xba>
 8008f8c:	1961      	adds	r1, r4, r5
 8008f8e:	42a3      	cmp	r3, r4
 8008f90:	6025      	str	r5, [r4, #0]
 8008f92:	bf18      	it	ne
 8008f94:	6059      	strne	r1, [r3, #4]
 8008f96:	6863      	ldr	r3, [r4, #4]
 8008f98:	bf08      	it	eq
 8008f9a:	6031      	streq	r1, [r6, #0]
 8008f9c:	5162      	str	r2, [r4, r5]
 8008f9e:	604b      	str	r3, [r1, #4]
 8008fa0:	4638      	mov	r0, r7
 8008fa2:	f104 060b 	add.w	r6, r4, #11
 8008fa6:	f000 f9ed 	bl	8009384 <__malloc_unlock>
 8008faa:	f026 0607 	bic.w	r6, r6, #7
 8008fae:	1d23      	adds	r3, r4, #4
 8008fb0:	1af2      	subs	r2, r6, r3
 8008fb2:	d0b6      	beq.n	8008f22 <_malloc_r+0x22>
 8008fb4:	1b9b      	subs	r3, r3, r6
 8008fb6:	50a3      	str	r3, [r4, r2]
 8008fb8:	e7b3      	b.n	8008f22 <_malloc_r+0x22>
 8008fba:	6862      	ldr	r2, [r4, #4]
 8008fbc:	42a3      	cmp	r3, r4
 8008fbe:	bf0c      	ite	eq
 8008fc0:	6032      	streq	r2, [r6, #0]
 8008fc2:	605a      	strne	r2, [r3, #4]
 8008fc4:	e7ec      	b.n	8008fa0 <_malloc_r+0xa0>
 8008fc6:	4623      	mov	r3, r4
 8008fc8:	6864      	ldr	r4, [r4, #4]
 8008fca:	e7b2      	b.n	8008f32 <_malloc_r+0x32>
 8008fcc:	4634      	mov	r4, r6
 8008fce:	6876      	ldr	r6, [r6, #4]
 8008fd0:	e7b9      	b.n	8008f46 <_malloc_r+0x46>
 8008fd2:	230c      	movs	r3, #12
 8008fd4:	603b      	str	r3, [r7, #0]
 8008fd6:	4638      	mov	r0, r7
 8008fd8:	f000 f9d4 	bl	8009384 <__malloc_unlock>
 8008fdc:	e7a1      	b.n	8008f22 <_malloc_r+0x22>
 8008fde:	6025      	str	r5, [r4, #0]
 8008fe0:	e7de      	b.n	8008fa0 <_malloc_r+0xa0>
 8008fe2:	bf00      	nop
 8008fe4:	200008a0 	.word	0x200008a0

08008fe8 <__ssputs_r>:
 8008fe8:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
 8008fec:	688e      	ldr	r6, [r1, #8]
 8008fee:	429e      	cmp	r6, r3
 8008ff0:	4682      	mov	sl, r0
 8008ff2:	460c      	mov	r4, r1
 8008ff4:	4690      	mov	r8, r2
 8008ff6:	461f      	mov	r7, r3
 8008ff8:	d838      	bhi.n	800906c <__ssputs_r+0x84>
 8008ffa:	898a      	ldrh	r2, [r1, #12]
 8008ffc:	f412 6f90 	tst.w	r2, #1152	; 0x480
 8009000:	d032      	beq.n	8009068 <__ssputs_r+0x80>
 8009002:	6825      	ldr	r5, [r4, #0]
 8009004:	6909      	ldr	r1, [r1, #16]
 8009006:	eba5 0901 	sub.w	r9, r5, r1
 800900a:	6965      	ldr	r5, [r4, #20]
 800900c:	eb05 0545 	add.w	r5, r5, r5, lsl #1
 8009010:	eb05 75d5 	add.w	r5, r5, r5, lsr #31
 8009014:	3301      	adds	r3, #1
 8009016:	444b      	add	r3, r9
 8009018:	106d      	asrs	r5, r5, #1
 800901a:	429d      	cmp	r5, r3
 800901c:	bf38      	it	cc
 800901e:	461d      	movcc	r5, r3
 8009020:	0553      	lsls	r3, r2, #21
 8009022:	d531      	bpl.n	8009088 <__ssputs_r+0xa0>
 8009024:	4629      	mov	r1, r5
 8009026:	f7ff ff6b 	bl	8008f00 <_malloc_r>
 800902a:	4606      	mov	r6, r0
 800902c:	b950      	cbnz	r0, 8009044 <__ssputs_r+0x5c>
 800902e:	230c      	movs	r3, #12
 8009030:	f8ca 3000 	str.w	r3, [sl]
 8009034:	89a3      	ldrh	r3, [r4, #12]
 8009036:	f043 0340 	orr.w	r3, r3, #64	; 0x40
 800903a:	81a3      	strh	r3, [r4, #12]
 800903c:	f04f 30ff 	mov.w	r0, #4294967295
 8009040:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
 8009044:	6921      	ldr	r1, [r4, #16]
 8009046:	464a      	mov	r2, r9
 8009048:	f7fd fff8 	bl	800703c <memcpy>
 800904c:	89a3      	ldrh	r3, [r4, #12]
 800904e:	f423 6390 	bic.w	r3, r3, #1152	; 0x480
 8009052:	f043 0380 	orr.w	r3, r3, #128	; 0x80
 8009056:	81a3      	strh	r3, [r4, #12]
 8009058:	6126      	str	r6, [r4, #16]
 800905a:	6165      	str	r5, [r4, #20]
 800905c:	444e      	add	r6, r9
 800905e:	eba5 0509 	sub.w	r5, r5, r9
 8009062:	6026      	str	r6, [r4, #0]
 8009064:	60a5      	str	r5, [r4, #8]
 8009066:	463e      	mov	r6, r7
 8009068:	42be      	cmp	r6, r7
 800906a:	d900      	bls.n	800906e <__ssputs_r+0x86>
 800906c:	463e      	mov	r6, r7
 800906e:	6820      	ldr	r0, [r4, #0]
 8009070:	4632      	mov	r2, r6
 8009072:	4641      	mov	r1, r8
 8009074:	f000 f966 	bl	8009344 <memmove>
 8009078:	68a3      	ldr	r3, [r4, #8]
 800907a:	1b9b      	subs	r3, r3, r6
 800907c:	60a3      	str	r3, [r4, #8]
 800907e:	6823      	ldr	r3, [r4, #0]
 8009080:	4433      	add	r3, r6
 8009082:	6023      	str	r3, [r4, #0]
 8009084:	2000      	movs	r0, #0
 8009086:	e7db      	b.n	8009040 <__ssputs_r+0x58>
 8009088:	462a      	mov	r2, r5
 800908a:	f000 f981 	bl	8009390 <_realloc_r>
 800908e:	4606      	mov	r6, r0
 8009090:	2800      	cmp	r0, #0
 8009092:	d1e1      	bne.n	8009058 <__ssputs_r+0x70>
 8009094:	6921      	ldr	r1, [r4, #16]
 8009096:	4650      	mov	r0, sl
 8009098:	f7ff fec6 	bl	8008e28 <_free_r>
 800909c:	e7c7      	b.n	800902e <__ssputs_r+0x46>
	...

080090a0 <_svfiprintf_r>:
 80090a0:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
 80090a4:	4698      	mov	r8, r3
 80090a6:	898b      	ldrh	r3, [r1, #12]
 80090a8:	061b      	lsls	r3, r3, #24
 80090aa:	b09d      	sub	sp, #116	; 0x74
 80090ac:	4607      	mov	r7, r0
 80090ae:	460d      	mov	r5, r1
 80090b0:	4614      	mov	r4, r2
 80090b2:	d50e      	bpl.n	80090d2 <_svfiprintf_r+0x32>
 80090b4:	690b      	ldr	r3, [r1, #16]
 80090b6:	b963      	cbnz	r3, 80090d2 <_svfiprintf_r+0x32>
 80090b8:	2140      	movs	r1, #64	; 0x40
 80090ba:	f7ff ff21 	bl	8008f00 <_malloc_r>
 80090be:	6028      	str	r0, [r5, #0]
 80090c0:	6128      	str	r0, [r5, #16]
 80090c2:	b920      	cbnz	r0, 80090ce <_svfiprintf_r+0x2e>
 80090c4:	230c      	movs	r3, #12
 80090c6:	603b      	str	r3, [r7, #0]
 80090c8:	f04f 30ff 	mov.w	r0, #4294967295
 80090cc:	e0d1      	b.n	8009272 <_svfiprintf_r+0x1d2>
 80090ce:	2340      	movs	r3, #64	; 0x40
 80090d0:	616b      	str	r3, [r5, #20]
 80090d2:	2300      	movs	r3, #0
 80090d4:	9309      	str	r3, [sp, #36]	; 0x24
 80090d6:	2320      	movs	r3, #32
 80090d8:	f88d 3029 	strb.w	r3, [sp, #41]	; 0x29
 80090dc:	f8cd 800c 	str.w	r8, [sp, #12]
 80090e0:	2330      	movs	r3, #48	; 0x30
 80090e2:	f8df 81a8 	ldr.w	r8, [pc, #424]	; 800928c <_svfiprintf_r+0x1ec>
 80090e6:	f88d 302a 	strb.w	r3, [sp, #42]	; 0x2a
 80090ea:	f04f 0901 	mov.w	r9, #1
 80090ee:	4623      	mov	r3, r4
 80090f0:	469a      	mov	sl, r3
 80090f2:	f813 2b01 	ldrb.w	r2, [r3], #1
 80090f6:	b10a      	cbz	r2, 80090fc <_svfiprintf_r+0x5c>
 80090f8:	2a25      	cmp	r2, #37	; 0x25
 80090fa:	d1f9      	bne.n	80090f0 <_svfiprintf_r+0x50>
 80090fc:	ebba 0b04 	subs.w	fp, sl, r4
 8009100:	d00b      	beq.n	800911a <_svfiprintf_r+0x7a>
 8009102:	465b      	mov	r3, fp
 8009104:	4622      	mov	r2, r4
 8009106:	4629      	mov	r1, r5
 8009108:	4638      	mov	r0, r7
 800910a:	f7ff ff6d 	bl	8008fe8 <__ssputs_r>
 800910e:	3001      	adds	r0, #1
 8009110:	f000 80aa 	beq.w	8009268 <_svfiprintf_r+0x1c8>
 8009114:	9a09      	ldr	r2, [sp, #36]	; 0x24
 8009116:	445a      	add	r2, fp
 8009118:	9209      	str	r2, [sp, #36]	; 0x24
 800911a:	f89a 3000 	ldrb.w	r3, [sl]
 800911e:	2b00      	cmp	r3, #0
 8009120:	f000 80a2 	beq.w	8009268 <_svfiprintf_r+0x1c8>
 8009124:	2300      	movs	r3, #0
 8009126:	f04f 32ff 	mov.w	r2, #4294967295
 800912a:	e9cd 2305 	strd	r2, r3, [sp, #20]
 800912e:	f10a 0a01 	add.w	sl, sl, #1
 8009132:	9304      	str	r3, [sp, #16]
 8009134:	9307      	str	r3, [sp, #28]
 8009136:	f88d 3053 	strb.w	r3, [sp, #83]	; 0x53
 800913a:	931a      	str	r3, [sp, #104]	; 0x68
 800913c:	4654      	mov	r4, sl
 800913e:	2205      	movs	r2, #5
 8009140:	f814 1b01 	ldrb.w	r1, [r4], #1
 8009144:	4851      	ldr	r0, [pc, #324]	; (800928c <_svfiprintf_r+0x1ec>)
 8009146:	f7f7 f853 	bl	80001f0 <memchr>
 800914a:	9a04      	ldr	r2, [sp, #16]
 800914c:	b9d8      	cbnz	r0, 8009186 <_svfiprintf_r+0xe6>
 800914e:	06d0      	lsls	r0, r2, #27
 8009150:	bf44      	itt	mi
 8009152:	2320      	movmi	r3, #32
 8009154:	f88d 3053 	strbmi.w	r3, [sp, #83]	; 0x53
 8009158:	0711      	lsls	r1, r2, #28
 800915a:	bf44      	itt	mi
 800915c:	232b      	movmi	r3, #43	; 0x2b
 800915e:	f88d 3053 	strbmi.w	r3, [sp, #83]	; 0x53
 8009162:	f89a 3000 	ldrb.w	r3, [sl]
 8009166:	2b2a      	cmp	r3, #42	; 0x2a
 8009168:	d015      	beq.n	8009196 <_svfiprintf_r+0xf6>
 800916a:	9a07      	ldr	r2, [sp, #28]
 800916c:	4654      	mov	r4, sl
 800916e:	2000      	movs	r0, #0
 8009170:	f04f 0c0a 	mov.w	ip, #10
 8009174:	4621      	mov	r1, r4
 8009176:	f811 3b01 	ldrb.w	r3, [r1], #1
 800917a:	3b30      	subs	r3, #48	; 0x30
 800917c:	2b09      	cmp	r3, #9
 800917e:	d94e      	bls.n	800921e <_svfiprintf_r+0x17e>
 8009180:	b1b0      	cbz	r0, 80091b0 <_svfiprintf_r+0x110>
 8009182:	9207      	str	r2, [sp, #28]
 8009184:	e014      	b.n	80091b0 <_svfiprintf_r+0x110>
 8009186:	eba0 0308 	sub.w	r3, r0, r8
 800918a:	fa09 f303 	lsl.w	r3, r9, r3
 800918e:	4313      	orrs	r3, r2
 8009190:	9304      	str	r3, [sp, #16]
 8009192:	46a2      	mov	sl, r4
 8009194:	e7d2      	b.n	800913c <_svfiprintf_r+0x9c>
 8009196:	9b03      	ldr	r3, [sp, #12]
 8009198:	1d19      	adds	r1, r3, #4
 800919a:	681b      	ldr	r3, [r3, #0]
 800919c:	9103      	str	r1, [sp, #12]
 800919e:	2b00      	cmp	r3, #0
 80091a0:	bfbb      	ittet	lt
 80091a2:	425b      	neglt	r3, r3
 80091a4:	f042 0202 	orrlt.w	r2, r2, #2
 80091a8:	9307      	strge	r3, [sp, #28]
 80091aa:	9307      	strlt	r3, [sp, #28]
 80091ac:	bfb8      	it	lt
 80091ae:	9204      	strlt	r2, [sp, #16]
 80091b0:	7823      	ldrb	r3, [r4, #0]
 80091b2:	2b2e      	cmp	r3, #46	; 0x2e
 80091b4:	d10c      	bne.n	80091d0 <_svfiprintf_r+0x130>
 80091b6:	7863      	ldrb	r3, [r4, #1]
 80091b8:	2b2a      	cmp	r3, #42	; 0x2a
 80091ba:	d135      	bne.n	8009228 <_svfiprintf_r+0x188>
 80091bc:	9b03      	ldr	r3, [sp, #12]
 80091be:	1d1a      	adds	r2, r3, #4
 80091c0:	681b      	ldr	r3, [r3, #0]
 80091c2:	9203      	str	r2, [sp, #12]
 80091c4:	2b00      	cmp	r3, #0
 80091c6:	bfb8      	it	lt
 80091c8:	f04f 33ff 	movlt.w	r3, #4294967295
 80091cc:	3402      	adds	r4, #2
 80091ce:	9305      	str	r3, [sp, #20]
 80091d0:	f8df a0c8 	ldr.w	sl, [pc, #200]	; 800929c <_svfiprintf_r+0x1fc>
 80091d4:	7821      	ldrb	r1, [r4, #0]
 80091d6:	2203      	movs	r2, #3
 80091d8:	4650      	mov	r0, sl
 80091da:	f7f7 f809 	bl	80001f0 <memchr>
 80091de:	b140      	cbz	r0, 80091f2 <_svfiprintf_r+0x152>
 80091e0:	2340      	movs	r3, #64	; 0x40
 80091e2:	eba0 000a 	sub.w	r0, r0, sl
 80091e6:	fa03 f000 	lsl.w	r0, r3, r0
 80091ea:	9b04      	ldr	r3, [sp, #16]
 80091ec:	4303      	orrs	r3, r0
 80091ee:	3401      	adds	r4, #1
 80091f0:	9304      	str	r3, [sp, #16]
 80091f2:	f814 1b01 	ldrb.w	r1, [r4], #1
 80091f6:	4826      	ldr	r0, [pc, #152]	; (8009290 <_svfiprintf_r+0x1f0>)
 80091f8:	f88d 1028 	strb.w	r1, [sp, #40]	; 0x28
 80091fc:	2206      	movs	r2, #6
 80091fe:	f7f6 fff7 	bl	80001f0 <memchr>
 8009202:	2800      	cmp	r0, #0
 8009204:	d038      	beq.n	8009278 <_svfiprintf_r+0x1d8>
 8009206:	4b23      	ldr	r3, [pc, #140]	; (8009294 <_svfiprintf_r+0x1f4>)
 8009208:	bb1b      	cbnz	r3, 8009252 <_svfiprintf_r+0x1b2>
 800920a:	9b03      	ldr	r3, [sp, #12]
 800920c:	3307      	adds	r3, #7
 800920e:	f023 0307 	bic.w	r3, r3, #7
 8009212:	3308      	adds	r3, #8
 8009214:	9303      	str	r3, [sp, #12]
 8009216:	9b09      	ldr	r3, [sp, #36]	; 0x24
 8009218:	4433      	add	r3, r6
 800921a:	9309      	str	r3, [sp, #36]	; 0x24
 800921c:	e767      	b.n	80090ee <_svfiprintf_r+0x4e>
 800921e:	fb0c 3202 	mla	r2, ip, r2, r3
 8009222:	460c      	mov	r4, r1
 8009224:	2001      	movs	r0, #1
 8009226:	e7a5      	b.n	8009174 <_svfiprintf_r+0xd4>
 8009228:	2300      	movs	r3, #0
 800922a:	3401      	adds	r4, #1
 800922c:	9305      	str	r3, [sp, #20]
 800922e:	4619      	mov	r1, r3
 8009230:	f04f 0c0a 	mov.w	ip, #10
 8009234:	4620      	mov	r0, r4
 8009236:	f810 2b01 	ldrb.w	r2, [r0], #1
 800923a:	3a30      	subs	r2, #48	; 0x30
 800923c:	2a09      	cmp	r2, #9
 800923e:	d903      	bls.n	8009248 <_svfiprintf_r+0x1a8>
 8009240:	2b00      	cmp	r3, #0
 8009242:	d0c5      	beq.n	80091d0 <_svfiprintf_r+0x130>
 8009244:	9105      	str	r1, [sp, #20]
 8009246:	e7c3      	b.n	80091d0 <_svfiprintf_r+0x130>
 8009248:	fb0c 2101 	mla	r1, ip, r1, r2
 800924c:	4604      	mov	r4, r0
 800924e:	2301      	movs	r3, #1
 8009250:	e7f0      	b.n	8009234 <_svfiprintf_r+0x194>
 8009252:	ab03      	add	r3, sp, #12
 8009254:	9300      	str	r3, [sp, #0]
 8009256:	462a      	mov	r2, r5
 8009258:	4b0f      	ldr	r3, [pc, #60]	; (8009298 <_svfiprintf_r+0x1f8>)
 800925a:	a904      	add	r1, sp, #16
 800925c:	4638      	mov	r0, r7
 800925e:	f7fd ffa3 	bl	80071a8 <_printf_float>
 8009262:	1c42      	adds	r2, r0, #1
 8009264:	4606      	mov	r6, r0
 8009266:	d1d6      	bne.n	8009216 <_svfiprintf_r+0x176>
 8009268:	89ab      	ldrh	r3, [r5, #12]
 800926a:	065b      	lsls	r3, r3, #25
 800926c:	f53f af2c 	bmi.w	80090c8 <_svfiprintf_r+0x28>
 8009270:	9809      	ldr	r0, [sp, #36]	; 0x24
 8009272:	b01d      	add	sp, #116	; 0x74
 8009274:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
 8009278:	ab03      	add	r3, sp, #12
 800927a:	9300      	str	r3, [sp, #0]
 800927c:	462a      	mov	r2, r5
 800927e:	4b06      	ldr	r3, [pc, #24]	; (8009298 <_svfiprintf_r+0x1f8>)
 8009280:	a904      	add	r1, sp, #16
 8009282:	4638      	mov	r0, r7
 8009284:	f7fe fa34 	bl	80076f0 <_printf_i>
 8009288:	e7eb      	b.n	8009262 <_svfiprintf_r+0x1c2>
 800928a:	bf00      	nop
 800928c:	0800ac14 	.word	0x0800ac14
 8009290:	0800ac1e 	.word	0x0800ac1e
 8009294:	080071a9 	.word	0x080071a9
 8009298:	08008fe9 	.word	0x08008fe9
 800929c:	0800ac1a 	.word	0x0800ac1a

080092a0 <_sbrk_r>:
 80092a0:	b538      	push	{r3, r4, r5, lr}
 80092a2:	4d06      	ldr	r5, [pc, #24]	; (80092bc <_sbrk_r+0x1c>)
 80092a4:	2300      	movs	r3, #0
 80092a6:	4604      	mov	r4, r0
 80092a8:	4608      	mov	r0, r1
 80092aa:	602b      	str	r3, [r5, #0]
 80092ac:	f001 f9ca 	bl	800a644 <_sbrk>
 80092b0:	1c43      	adds	r3, r0, #1
 80092b2:	d102      	bne.n	80092ba <_sbrk_r+0x1a>
 80092b4:	682b      	ldr	r3, [r5, #0]
 80092b6:	b103      	cbz	r3, 80092ba <_sbrk_r+0x1a>
 80092b8:	6023      	str	r3, [r4, #0]
 80092ba:	bd38      	pop	{r3, r4, r5, pc}
 80092bc:	200008a8 	.word	0x200008a8

080092c0 <__assert_func>:
 80092c0:	b51f      	push	{r0, r1, r2, r3, r4, lr}
 80092c2:	4614      	mov	r4, r2
 80092c4:	461a      	mov	r2, r3
 80092c6:	4b09      	ldr	r3, [pc, #36]	; (80092ec <__assert_func+0x2c>)
 80092c8:	681b      	ldr	r3, [r3, #0]
 80092ca:	4605      	mov	r5, r0
 80092cc:	68d8      	ldr	r0, [r3, #12]
 80092ce:	b14c      	cbz	r4, 80092e4 <__assert_func+0x24>
 80092d0:	4b07      	ldr	r3, [pc, #28]	; (80092f0 <__assert_func+0x30>)
 80092d2:	9100      	str	r1, [sp, #0]
 80092d4:	e9cd 3401 	strd	r3, r4, [sp, #4]
 80092d8:	4906      	ldr	r1, [pc, #24]	; (80092f4 <__assert_func+0x34>)
 80092da:	462b      	mov	r3, r5
 80092dc:	f000 f80e 	bl	80092fc <fiprintf>
 80092e0:	f000 faac 	bl	800983c <abort>
 80092e4:	4b04      	ldr	r3, [pc, #16]	; (80092f8 <__assert_func+0x38>)
 80092e6:	461c      	mov	r4, r3
 80092e8:	e7f3      	b.n	80092d2 <__assert_func+0x12>
 80092ea:	bf00      	nop
 80092ec:	20000050 	.word	0x20000050
 80092f0:	0800ac25 	.word	0x0800ac25
 80092f4:	0800ac32 	.word	0x0800ac32
 80092f8:	0800ac60 	.word	0x0800ac60

080092fc <fiprintf>:
 80092fc:	b40e      	push	{r1, r2, r3}
 80092fe:	b503      	push	{r0, r1, lr}
 8009300:	4601      	mov	r1, r0
 8009302:	ab03      	add	r3, sp, #12
 8009304:	4805      	ldr	r0, [pc, #20]	; (800931c <fiprintf+0x20>)
 8009306:	f853 2b04 	ldr.w	r2, [r3], #4
 800930a:	6800      	ldr	r0, [r0, #0]
 800930c:	9301      	str	r3, [sp, #4]
 800930e:	f000 f897 	bl	8009440 <_vfiprintf_r>
 8009312:	b002      	add	sp, #8
 8009314:	f85d eb04 	ldr.w	lr, [sp], #4
 8009318:	b003      	add	sp, #12
 800931a:	4770      	bx	lr
 800931c:	20000050 	.word	0x20000050

08009320 <__ascii_mbtowc>:
 8009320:	b082      	sub	sp, #8
 8009322:	b901      	cbnz	r1, 8009326 <__ascii_mbtowc+0x6>
 8009324:	a901      	add	r1, sp, #4
 8009326:	b142      	cbz	r2, 800933a <__ascii_mbtowc+0x1a>
 8009328:	b14b      	cbz	r3, 800933e <__ascii_mbtowc+0x1e>
 800932a:	7813      	ldrb	r3, [r2, #0]
 800932c:	600b      	str	r3, [r1, #0]
 800932e:	7812      	ldrb	r2, [r2, #0]
 8009330:	1e10      	subs	r0, r2, #0
 8009332:	bf18      	it	ne
 8009334:	2001      	movne	r0, #1
 8009336:	b002      	add	sp, #8
 8009338:	4770      	bx	lr
 800933a:	4610      	mov	r0, r2
 800933c:	e7fb      	b.n	8009336 <__ascii_mbtowc+0x16>
 800933e:	f06f 0001 	mvn.w	r0, #1
 8009342:	e7f8      	b.n	8009336 <__ascii_mbtowc+0x16>

08009344 <memmove>:
 8009344:	4288      	cmp	r0, r1
 8009346:	b510      	push	{r4, lr}
 8009348:	eb01 0402 	add.w	r4, r1, r2
 800934c:	d902      	bls.n	8009354 <memmove+0x10>
 800934e:	4284      	cmp	r4, r0
 8009350:	4623      	mov	r3, r4
 8009352:	d807      	bhi.n	8009364 <memmove+0x20>
 8009354:	1e43      	subs	r3, r0, #1
 8009356:	42a1      	cmp	r1, r4
 8009358:	d008      	beq.n	800936c <memmove+0x28>
 800935a:	f811 2b01 	ldrb.w	r2, [r1], #1
 800935e:	f803 2f01 	strb.w	r2, [r3, #1]!
 8009362:	e7f8      	b.n	8009356 <memmove+0x12>
 8009364:	4402      	add	r2, r0
 8009366:	4601      	mov	r1, r0
 8009368:	428a      	cmp	r2, r1
 800936a:	d100      	bne.n	800936e <memmove+0x2a>
 800936c:	bd10      	pop	{r4, pc}
 800936e:	f813 4d01 	ldrb.w	r4, [r3, #-1]!
 8009372:	f802 4d01 	strb.w	r4, [r2, #-1]!
 8009376:	e7f7      	b.n	8009368 <memmove+0x24>

08009378 <__malloc_lock>:
 8009378:	4801      	ldr	r0, [pc, #4]	; (8009380 <__malloc_lock+0x8>)
 800937a:	f000 bc1f 	b.w	8009bbc <__retarget_lock_acquire_recursive>
 800937e:	bf00      	nop
 8009380:	200008ac 	.word	0x200008ac

08009384 <__malloc_unlock>:
 8009384:	4801      	ldr	r0, [pc, #4]	; (800938c <__malloc_unlock+0x8>)
 8009386:	f000 bc1a 	b.w	8009bbe <__retarget_lock_release_recursive>
 800938a:	bf00      	nop
 800938c:	200008ac 	.word	0x200008ac

08009390 <_realloc_r>:
 8009390:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 8009394:	4680      	mov	r8, r0
 8009396:	4614      	mov	r4, r2
 8009398:	460e      	mov	r6, r1
 800939a:	b921      	cbnz	r1, 80093a6 <_realloc_r+0x16>
 800939c:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
 80093a0:	4611      	mov	r1, r2
 80093a2:	f7ff bdad 	b.w	8008f00 <_malloc_r>
 80093a6:	b92a      	cbnz	r2, 80093b4 <_realloc_r+0x24>
 80093a8:	f7ff fd3e 	bl	8008e28 <_free_r>
 80093ac:	4625      	mov	r5, r4
 80093ae:	4628      	mov	r0, r5
 80093b0:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
 80093b4:	f000 fc6a 	bl	8009c8c <_malloc_usable_size_r>
 80093b8:	4284      	cmp	r4, r0
 80093ba:	4607      	mov	r7, r0
 80093bc:	d802      	bhi.n	80093c4 <_realloc_r+0x34>
 80093be:	ebb4 0f50 	cmp.w	r4, r0, lsr #1
 80093c2:	d812      	bhi.n	80093ea <_realloc_r+0x5a>
 80093c4:	4621      	mov	r1, r4
 80093c6:	4640      	mov	r0, r8
 80093c8:	f7ff fd9a 	bl	8008f00 <_malloc_r>
 80093cc:	4605      	mov	r5, r0
 80093ce:	2800      	cmp	r0, #0
 80093d0:	d0ed      	beq.n	80093ae <_realloc_r+0x1e>
 80093d2:	42bc      	cmp	r4, r7
 80093d4:	4622      	mov	r2, r4
 80093d6:	4631      	mov	r1, r6
 80093d8:	bf28      	it	cs
 80093da:	463a      	movcs	r2, r7
 80093dc:	f7fd fe2e 	bl	800703c <memcpy>
 80093e0:	4631      	mov	r1, r6
 80093e2:	4640      	mov	r0, r8
 80093e4:	f7ff fd20 	bl	8008e28 <_free_r>
 80093e8:	e7e1      	b.n	80093ae <_realloc_r+0x1e>
 80093ea:	4635      	mov	r5, r6
 80093ec:	e7df      	b.n	80093ae <_realloc_r+0x1e>

080093ee <__sfputc_r>:
 80093ee:	6893      	ldr	r3, [r2, #8]
 80093f0:	3b01      	subs	r3, #1
 80093f2:	2b00      	cmp	r3, #0
 80093f4:	b410      	push	{r4}
 80093f6:	6093      	str	r3, [r2, #8]
 80093f8:	da08      	bge.n	800940c <__sfputc_r+0x1e>
 80093fa:	6994      	ldr	r4, [r2, #24]
 80093fc:	42a3      	cmp	r3, r4
 80093fe:	db01      	blt.n	8009404 <__sfputc_r+0x16>
 8009400:	290a      	cmp	r1, #10
 8009402:	d103      	bne.n	800940c <__sfputc_r+0x1e>
 8009404:	f85d 4b04 	ldr.w	r4, [sp], #4
 8009408:	f000 b94a 	b.w	80096a0 <__swbuf_r>
 800940c:	6813      	ldr	r3, [r2, #0]
 800940e:	1c58      	adds	r0, r3, #1
 8009410:	6010      	str	r0, [r2, #0]
 8009412:	7019      	strb	r1, [r3, #0]
 8009414:	4608      	mov	r0, r1
 8009416:	f85d 4b04 	ldr.w	r4, [sp], #4
 800941a:	4770      	bx	lr

0800941c <__sfputs_r>:
 800941c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 800941e:	4606      	mov	r6, r0
 8009420:	460f      	mov	r7, r1
 8009422:	4614      	mov	r4, r2
 8009424:	18d5      	adds	r5, r2, r3
 8009426:	42ac      	cmp	r4, r5
 8009428:	d101      	bne.n	800942e <__sfputs_r+0x12>
 800942a:	2000      	movs	r0, #0
 800942c:	e007      	b.n	800943e <__sfputs_r+0x22>
 800942e:	f814 1b01 	ldrb.w	r1, [r4], #1
 8009432:	463a      	mov	r2, r7
 8009434:	4630      	mov	r0, r6
 8009436:	f7ff ffda 	bl	80093ee <__sfputc_r>
 800943a:	1c43      	adds	r3, r0, #1
 800943c:	d1f3      	bne.n	8009426 <__sfputs_r+0xa>
 800943e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}

08009440 <_vfiprintf_r>:
 8009440:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
 8009444:	460d      	mov	r5, r1
 8009446:	b09d      	sub	sp, #116	; 0x74
 8009448:	4614      	mov	r4, r2
 800944a:	4698      	mov	r8, r3
 800944c:	4606      	mov	r6, r0
 800944e:	b118      	cbz	r0, 8009458 <_vfiprintf_r+0x18>
 8009450:	6983      	ldr	r3, [r0, #24]
 8009452:	b90b      	cbnz	r3, 8009458 <_vfiprintf_r+0x18>
 8009454:	f000 fb14 	bl	8009a80 <__sinit>
 8009458:	4b89      	ldr	r3, [pc, #548]	; (8009680 <_vfiprintf_r+0x240>)
 800945a:	429d      	cmp	r5, r3
 800945c:	d11b      	bne.n	8009496 <_vfiprintf_r+0x56>
 800945e:	6875      	ldr	r5, [r6, #4]
 8009460:	6e6b      	ldr	r3, [r5, #100]	; 0x64
 8009462:	07d9      	lsls	r1, r3, #31
 8009464:	d405      	bmi.n	8009472 <_vfiprintf_r+0x32>
 8009466:	89ab      	ldrh	r3, [r5, #12]
 8009468:	059a      	lsls	r2, r3, #22
 800946a:	d402      	bmi.n	8009472 <_vfiprintf_r+0x32>
 800946c:	6da8      	ldr	r0, [r5, #88]	; 0x58
 800946e:	f000 fba5 	bl	8009bbc <__retarget_lock_acquire_recursive>
 8009472:	89ab      	ldrh	r3, [r5, #12]
 8009474:	071b      	lsls	r3, r3, #28
 8009476:	d501      	bpl.n	800947c <_vfiprintf_r+0x3c>
 8009478:	692b      	ldr	r3, [r5, #16]
 800947a:	b9eb      	cbnz	r3, 80094b8 <_vfiprintf_r+0x78>
 800947c:	4629      	mov	r1, r5
 800947e:	4630      	mov	r0, r6
 8009480:	f000 f96e 	bl	8009760 <__swsetup_r>
 8009484:	b1c0      	cbz	r0, 80094b8 <_vfiprintf_r+0x78>
 8009486:	6e6b      	ldr	r3, [r5, #100]	; 0x64
 8009488:	07dc      	lsls	r4, r3, #31
 800948a:	d50e      	bpl.n	80094aa <_vfiprintf_r+0x6a>
 800948c:	f04f 30ff 	mov.w	r0, #4294967295
 8009490:	b01d      	add	sp, #116	; 0x74
 8009492:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
 8009496:	4b7b      	ldr	r3, [pc, #492]	; (8009684 <_vfiprintf_r+0x244>)
 8009498:	429d      	cmp	r5, r3
 800949a:	d101      	bne.n	80094a0 <_vfiprintf_r+0x60>
 800949c:	68b5      	ldr	r5, [r6, #8]
 800949e:	e7df      	b.n	8009460 <_vfiprintf_r+0x20>
 80094a0:	4b79      	ldr	r3, [pc, #484]	; (8009688 <_vfiprintf_r+0x248>)
 80094a2:	429d      	cmp	r5, r3
 80094a4:	bf08      	it	eq
 80094a6:	68f5      	ldreq	r5, [r6, #12]
 80094a8:	e7da      	b.n	8009460 <_vfiprintf_r+0x20>
 80094aa:	89ab      	ldrh	r3, [r5, #12]
 80094ac:	0598      	lsls	r0, r3, #22
 80094ae:	d4ed      	bmi.n	800948c <_vfiprintf_r+0x4c>
 80094b0:	6da8      	ldr	r0, [r5, #88]	; 0x58
 80094b2:	f000 fb84 	bl	8009bbe <__retarget_lock_release_recursive>
 80094b6:	e7e9      	b.n	800948c <_vfiprintf_r+0x4c>
 80094b8:	2300      	movs	r3, #0
 80094ba:	9309      	str	r3, [sp, #36]	; 0x24
 80094bc:	2320      	movs	r3, #32
 80094be:	f88d 3029 	strb.w	r3, [sp, #41]	; 0x29
 80094c2:	f8cd 800c 	str.w	r8, [sp, #12]
 80094c6:	2330      	movs	r3, #48	; 0x30
 80094c8:	f8df 81c0 	ldr.w	r8, [pc, #448]	; 800968c <_vfiprintf_r+0x24c>
 80094cc:	f88d 302a 	strb.w	r3, [sp, #42]	; 0x2a
 80094d0:	f04f 0901 	mov.w	r9, #1
 80094d4:	4623      	mov	r3, r4
 80094d6:	469a      	mov	sl, r3
 80094d8:	f813 2b01 	ldrb.w	r2, [r3], #1
 80094dc:	b10a      	cbz	r2, 80094e2 <_vfiprintf_r+0xa2>
 80094de:	2a25      	cmp	r2, #37	; 0x25
 80094e0:	d1f9      	bne.n	80094d6 <_vfiprintf_r+0x96>
 80094e2:	ebba 0b04 	subs.w	fp, sl, r4
 80094e6:	d00b      	beq.n	8009500 <_vfiprintf_r+0xc0>
 80094e8:	465b      	mov	r3, fp
 80094ea:	4622      	mov	r2, r4
 80094ec:	4629      	mov	r1, r5
 80094ee:	4630      	mov	r0, r6
 80094f0:	f7ff ff94 	bl	800941c <__sfputs_r>
 80094f4:	3001      	adds	r0, #1
 80094f6:	f000 80aa 	beq.w	800964e <_vfiprintf_r+0x20e>
 80094fa:	9a09      	ldr	r2, [sp, #36]	; 0x24
 80094fc:	445a      	add	r2, fp
 80094fe:	9209      	str	r2, [sp, #36]	; 0x24
 8009500:	f89a 3000 	ldrb.w	r3, [sl]
 8009504:	2b00      	cmp	r3, #0
 8009506:	f000 80a2 	beq.w	800964e <_vfiprintf_r+0x20e>
 800950a:	2300      	movs	r3, #0
 800950c:	f04f 32ff 	mov.w	r2, #4294967295
 8009510:	e9cd 2305 	strd	r2, r3, [sp, #20]
 8009514:	f10a 0a01 	add.w	sl, sl, #1
 8009518:	9304      	str	r3, [sp, #16]
 800951a:	9307      	str	r3, [sp, #28]
 800951c:	f88d 3053 	strb.w	r3, [sp, #83]	; 0x53
 8009520:	931a      	str	r3, [sp, #104]	; 0x68
 8009522:	4654      	mov	r4, sl
 8009524:	2205      	movs	r2, #5
 8009526:	f814 1b01 	ldrb.w	r1, [r4], #1
 800952a:	4858      	ldr	r0, [pc, #352]	; (800968c <_vfiprintf_r+0x24c>)
 800952c:	f7f6 fe60 	bl	80001f0 <memchr>
 8009530:	9a04      	ldr	r2, [sp, #16]
 8009532:	b9d8      	cbnz	r0, 800956c <_vfiprintf_r+0x12c>
 8009534:	06d1      	lsls	r1, r2, #27
 8009536:	bf44      	itt	mi
 8009538:	2320      	movmi	r3, #32
 800953a:	f88d 3053 	strbmi.w	r3, [sp, #83]	; 0x53
 800953e:	0713      	lsls	r3, r2, #28
 8009540:	bf44      	itt	mi
 8009542:	232b      	movmi	r3, #43	; 0x2b
 8009544:	f88d 3053 	strbmi.w	r3, [sp, #83]	; 0x53
 8009548:	f89a 3000 	ldrb.w	r3, [sl]
 800954c:	2b2a      	cmp	r3, #42	; 0x2a
 800954e:	d015      	beq.n	800957c <_vfiprintf_r+0x13c>
 8009550:	9a07      	ldr	r2, [sp, #28]
 8009552:	4654      	mov	r4, sl
 8009554:	2000      	movs	r0, #0
 8009556:	f04f 0c0a 	mov.w	ip, #10
 800955a:	4621      	mov	r1, r4
 800955c:	f811 3b01 	ldrb.w	r3, [r1], #1
 8009560:	3b30      	subs	r3, #48	; 0x30
 8009562:	2b09      	cmp	r3, #9
 8009564:	d94e      	bls.n	8009604 <_vfiprintf_r+0x1c4>
 8009566:	b1b0      	cbz	r0, 8009596 <_vfiprintf_r+0x156>
 8009568:	9207      	str	r2, [sp, #28]
 800956a:	e014      	b.n	8009596 <_vfiprintf_r+0x156>
 800956c:	eba0 0308 	sub.w	r3, r0, r8
 8009570:	fa09 f303 	lsl.w	r3, r9, r3
 8009574:	4313      	orrs	r3, r2
 8009576:	9304      	str	r3, [sp, #16]
 8009578:	46a2      	mov	sl, r4
 800957a:	e7d2      	b.n	8009522 <_vfiprintf_r+0xe2>
 800957c:	9b03      	ldr	r3, [sp, #12]
 800957e:	1d19      	adds	r1, r3, #4
 8009580:	681b      	ldr	r3, [r3, #0]
 8009582:	9103      	str	r1, [sp, #12]
 8009584:	2b00      	cmp	r3, #0
 8009586:	bfbb      	ittet	lt
 8009588:	425b      	neglt	r3, r3
 800958a:	f042 0202 	orrlt.w	r2, r2, #2
 800958e:	9307      	strge	r3, [sp, #28]
 8009590:	9307      	strlt	r3, [sp, #28]
 8009592:	bfb8      	it	lt
 8009594:	9204      	strlt	r2, [sp, #16]
 8009596:	7823      	ldrb	r3, [r4, #0]
 8009598:	2b2e      	cmp	r3, #46	; 0x2e
 800959a:	d10c      	bne.n	80095b6 <_vfiprintf_r+0x176>
 800959c:	7863      	ldrb	r3, [r4, #1]
 800959e:	2b2a      	cmp	r3, #42	; 0x2a
 80095a0:	d135      	bne.n	800960e <_vfiprintf_r+0x1ce>
 80095a2:	9b03      	ldr	r3, [sp, #12]
 80095a4:	1d1a      	adds	r2, r3, #4
 80095a6:	681b      	ldr	r3, [r3, #0]
 80095a8:	9203      	str	r2, [sp, #12]
 80095aa:	2b00      	cmp	r3, #0
 80095ac:	bfb8      	it	lt
 80095ae:	f04f 33ff 	movlt.w	r3, #4294967295
 80095b2:	3402      	adds	r4, #2
 80095b4:	9305      	str	r3, [sp, #20]
 80095b6:	f8df a0e4 	ldr.w	sl, [pc, #228]	; 800969c <_vfiprintf_r+0x25c>
 80095ba:	7821      	ldrb	r1, [r4, #0]
 80095bc:	2203      	movs	r2, #3
 80095be:	4650      	mov	r0, sl
 80095c0:	f7f6 fe16 	bl	80001f0 <memchr>
 80095c4:	b140      	cbz	r0, 80095d8 <_vfiprintf_r+0x198>
 80095c6:	2340      	movs	r3, #64	; 0x40
 80095c8:	eba0 000a 	sub.w	r0, r0, sl
 80095cc:	fa03 f000 	lsl.w	r0, r3, r0
 80095d0:	9b04      	ldr	r3, [sp, #16]
 80095d2:	4303      	orrs	r3, r0
 80095d4:	3401      	adds	r4, #1
 80095d6:	9304      	str	r3, [sp, #16]
 80095d8:	f814 1b01 	ldrb.w	r1, [r4], #1
 80095dc:	482c      	ldr	r0, [pc, #176]	; (8009690 <_vfiprintf_r+0x250>)
 80095de:	f88d 1028 	strb.w	r1, [sp, #40]	; 0x28
 80095e2:	2206      	movs	r2, #6
 80095e4:	f7f6 fe04 	bl	80001f0 <memchr>
 80095e8:	2800      	cmp	r0, #0
 80095ea:	d03f      	beq.n	800966c <_vfiprintf_r+0x22c>
 80095ec:	4b29      	ldr	r3, [pc, #164]	; (8009694 <_vfiprintf_r+0x254>)
 80095ee:	bb1b      	cbnz	r3, 8009638 <_vfiprintf_r+0x1f8>
 80095f0:	9b03      	ldr	r3, [sp, #12]
 80095f2:	3307      	adds	r3, #7
 80095f4:	f023 0307 	bic.w	r3, r3, #7
 80095f8:	3308      	adds	r3, #8
 80095fa:	9303      	str	r3, [sp, #12]
 80095fc:	9b09      	ldr	r3, [sp, #36]	; 0x24
 80095fe:	443b      	add	r3, r7
 8009600:	9309      	str	r3, [sp, #36]	; 0x24
 8009602:	e767      	b.n	80094d4 <_vfiprintf_r+0x94>
 8009604:	fb0c 3202 	mla	r2, ip, r2, r3
 8009608:	460c      	mov	r4, r1
 800960a:	2001      	movs	r0, #1
 800960c:	e7a5      	b.n	800955a <_vfiprintf_r+0x11a>
 800960e:	2300      	movs	r3, #0
 8009610:	3401      	adds	r4, #1
 8009612:	9305      	str	r3, [sp, #20]
 8009614:	4619      	mov	r1, r3
 8009616:	f04f 0c0a 	mov.w	ip, #10
 800961a:	4620      	mov	r0, r4
 800961c:	f810 2b01 	ldrb.w	r2, [r0], #1
 8009620:	3a30      	subs	r2, #48	; 0x30
 8009622:	2a09      	cmp	r2, #9
 8009624:	d903      	bls.n	800962e <_vfiprintf_r+0x1ee>
 8009626:	2b00      	cmp	r3, #0
 8009628:	d0c5      	beq.n	80095b6 <_vfiprintf_r+0x176>
 800962a:	9105      	str	r1, [sp, #20]
 800962c:	e7c3      	b.n	80095b6 <_vfiprintf_r+0x176>
 800962e:	fb0c 2101 	mla	r1, ip, r1, r2
 8009632:	4604      	mov	r4, r0
 8009634:	2301      	movs	r3, #1
 8009636:	e7f0      	b.n	800961a <_vfiprintf_r+0x1da>
 8009638:	ab03      	add	r3, sp, #12
 800963a:	9300      	str	r3, [sp, #0]
 800963c:	462a      	mov	r2, r5
 800963e:	4b16      	ldr	r3, [pc, #88]	; (8009698 <_vfiprintf_r+0x258>)
 8009640:	a904      	add	r1, sp, #16
 8009642:	4630      	mov	r0, r6
 8009644:	f7fd fdb0 	bl	80071a8 <_printf_float>
 8009648:	4607      	mov	r7, r0
 800964a:	1c78      	adds	r0, r7, #1
 800964c:	d1d6      	bne.n	80095fc <_vfiprintf_r+0x1bc>
 800964e:	6e6b      	ldr	r3, [r5, #100]	; 0x64
 8009650:	07d9      	lsls	r1, r3, #31
 8009652:	d405      	bmi.n	8009660 <_vfiprintf_r+0x220>
 8009654:	89ab      	ldrh	r3, [r5, #12]
 8009656:	059a      	lsls	r2, r3, #22
 8009658:	d402      	bmi.n	8009660 <_vfiprintf_r+0x220>
 800965a:	6da8      	ldr	r0, [r5, #88]	; 0x58
 800965c:	f000 faaf 	bl	8009bbe <__retarget_lock_release_recursive>
 8009660:	89ab      	ldrh	r3, [r5, #12]
 8009662:	065b      	lsls	r3, r3, #25
 8009664:	f53f af12 	bmi.w	800948c <_vfiprintf_r+0x4c>
 8009668:	9809      	ldr	r0, [sp, #36]	; 0x24
 800966a:	e711      	b.n	8009490 <_vfiprintf_r+0x50>
 800966c:	ab03      	add	r3, sp, #12
 800966e:	9300      	str	r3, [sp, #0]
 8009670:	462a      	mov	r2, r5
 8009672:	4b09      	ldr	r3, [pc, #36]	; (8009698 <_vfiprintf_r+0x258>)
 8009674:	a904      	add	r1, sp, #16
 8009676:	4630      	mov	r0, r6
 8009678:	f7fe f83a 	bl	80076f0 <_printf_i>
 800967c:	e7e4      	b.n	8009648 <_vfiprintf_r+0x208>
 800967e:	bf00      	nop
 8009680:	0800ad8c 	.word	0x0800ad8c
 8009684:	0800adac 	.word	0x0800adac
 8009688:	0800ad6c 	.word	0x0800ad6c
 800968c:	0800ac14 	.word	0x0800ac14
 8009690:	0800ac1e 	.word	0x0800ac1e
 8009694:	080071a9 	.word	0x080071a9
 8009698:	0800941d 	.word	0x0800941d
 800969c:	0800ac1a 	.word	0x0800ac1a

080096a0 <__swbuf_r>:
 80096a0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 80096a2:	460e      	mov	r6, r1
 80096a4:	4614      	mov	r4, r2
 80096a6:	4605      	mov	r5, r0
 80096a8:	b118      	cbz	r0, 80096b2 <__swbuf_r+0x12>
 80096aa:	6983      	ldr	r3, [r0, #24]
 80096ac:	b90b      	cbnz	r3, 80096b2 <__swbuf_r+0x12>
 80096ae:	f000 f9e7 	bl	8009a80 <__sinit>
 80096b2:	4b21      	ldr	r3, [pc, #132]	; (8009738 <__swbuf_r+0x98>)
 80096b4:	429c      	cmp	r4, r3
 80096b6:	d12b      	bne.n	8009710 <__swbuf_r+0x70>
 80096b8:	686c      	ldr	r4, [r5, #4]
 80096ba:	69a3      	ldr	r3, [r4, #24]
 80096bc:	60a3      	str	r3, [r4, #8]
 80096be:	89a3      	ldrh	r3, [r4, #12]
 80096c0:	071a      	lsls	r2, r3, #28
 80096c2:	d52f      	bpl.n	8009724 <__swbuf_r+0x84>
 80096c4:	6923      	ldr	r3, [r4, #16]
 80096c6:	b36b      	cbz	r3, 8009724 <__swbuf_r+0x84>
 80096c8:	6923      	ldr	r3, [r4, #16]
 80096ca:	6820      	ldr	r0, [r4, #0]
 80096cc:	1ac0      	subs	r0, r0, r3
 80096ce:	6963      	ldr	r3, [r4, #20]
 80096d0:	b2f6      	uxtb	r6, r6
 80096d2:	4283      	cmp	r3, r0
 80096d4:	4637      	mov	r7, r6
 80096d6:	dc04      	bgt.n	80096e2 <__swbuf_r+0x42>
 80096d8:	4621      	mov	r1, r4
 80096da:	4628      	mov	r0, r5
 80096dc:	f000 f93c 	bl	8009958 <_fflush_r>
 80096e0:	bb30      	cbnz	r0, 8009730 <__swbuf_r+0x90>
 80096e2:	68a3      	ldr	r3, [r4, #8]
 80096e4:	3b01      	subs	r3, #1
 80096e6:	60a3      	str	r3, [r4, #8]
 80096e8:	6823      	ldr	r3, [r4, #0]
 80096ea:	1c5a      	adds	r2, r3, #1
 80096ec:	6022      	str	r2, [r4, #0]
 80096ee:	701e      	strb	r6, [r3, #0]
 80096f0:	6963      	ldr	r3, [r4, #20]
 80096f2:	3001      	adds	r0, #1
 80096f4:	4283      	cmp	r3, r0
 80096f6:	d004      	beq.n	8009702 <__swbuf_r+0x62>
 80096f8:	89a3      	ldrh	r3, [r4, #12]
 80096fa:	07db      	lsls	r3, r3, #31
 80096fc:	d506      	bpl.n	800970c <__swbuf_r+0x6c>
 80096fe:	2e0a      	cmp	r6, #10
 8009700:	d104      	bne.n	800970c <__swbuf_r+0x6c>
 8009702:	4621      	mov	r1, r4
 8009704:	4628      	mov	r0, r5
 8009706:	f000 f927 	bl	8009958 <_fflush_r>
 800970a:	b988      	cbnz	r0, 8009730 <__swbuf_r+0x90>
 800970c:	4638      	mov	r0, r7
 800970e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 8009710:	4b0a      	ldr	r3, [pc, #40]	; (800973c <__swbuf_r+0x9c>)
 8009712:	429c      	cmp	r4, r3
 8009714:	d101      	bne.n	800971a <__swbuf_r+0x7a>
 8009716:	68ac      	ldr	r4, [r5, #8]
 8009718:	e7cf      	b.n	80096ba <__swbuf_r+0x1a>
 800971a:	4b09      	ldr	r3, [pc, #36]	; (8009740 <__swbuf_r+0xa0>)
 800971c:	429c      	cmp	r4, r3
 800971e:	bf08      	it	eq
 8009720:	68ec      	ldreq	r4, [r5, #12]
 8009722:	e7ca      	b.n	80096ba <__swbuf_r+0x1a>
 8009724:	4621      	mov	r1, r4
 8009726:	4628      	mov	r0, r5
 8009728:	f000 f81a 	bl	8009760 <__swsetup_r>
 800972c:	2800      	cmp	r0, #0
 800972e:	d0cb      	beq.n	80096c8 <__swbuf_r+0x28>
 8009730:	f04f 37ff 	mov.w	r7, #4294967295
 8009734:	e7ea      	b.n	800970c <__swbuf_r+0x6c>
 8009736:	bf00      	nop
 8009738:	0800ad8c 	.word	0x0800ad8c
 800973c:	0800adac 	.word	0x0800adac
 8009740:	0800ad6c 	.word	0x0800ad6c

08009744 <__ascii_wctomb>:
 8009744:	b149      	cbz	r1, 800975a <__ascii_wctomb+0x16>
 8009746:	2aff      	cmp	r2, #255	; 0xff
 8009748:	bf85      	ittet	hi
 800974a:	238a      	movhi	r3, #138	; 0x8a
 800974c:	6003      	strhi	r3, [r0, #0]
 800974e:	700a      	strbls	r2, [r1, #0]
 8009750:	f04f 30ff 	movhi.w	r0, #4294967295
 8009754:	bf98      	it	ls
 8009756:	2001      	movls	r0, #1
 8009758:	4770      	bx	lr
 800975a:	4608      	mov	r0, r1
 800975c:	4770      	bx	lr
	...

08009760 <__swsetup_r>:
 8009760:	4b32      	ldr	r3, [pc, #200]	; (800982c <__swsetup_r+0xcc>)
 8009762:	b570      	push	{r4, r5, r6, lr}
 8009764:	681d      	ldr	r5, [r3, #0]
 8009766:	4606      	mov	r6, r0
 8009768:	460c      	mov	r4, r1
 800976a:	b125      	cbz	r5, 8009776 <__swsetup_r+0x16>
 800976c:	69ab      	ldr	r3, [r5, #24]
 800976e:	b913      	cbnz	r3, 8009776 <__swsetup_r+0x16>
 8009770:	4628      	mov	r0, r5
 8009772:	f000 f985 	bl	8009a80 <__sinit>
 8009776:	4b2e      	ldr	r3, [pc, #184]	; (8009830 <__swsetup_r+0xd0>)
 8009778:	429c      	cmp	r4, r3
 800977a:	d10f      	bne.n	800979c <__swsetup_r+0x3c>
 800977c:	686c      	ldr	r4, [r5, #4]
 800977e:	89a3      	ldrh	r3, [r4, #12]
 8009780:	f9b4 200c 	ldrsh.w	r2, [r4, #12]
 8009784:	0719      	lsls	r1, r3, #28
 8009786:	d42c      	bmi.n	80097e2 <__swsetup_r+0x82>
 8009788:	06dd      	lsls	r5, r3, #27
 800978a:	d411      	bmi.n	80097b0 <__swsetup_r+0x50>
 800978c:	2309      	movs	r3, #9
 800978e:	6033      	str	r3, [r6, #0]
 8009790:	f042 0340 	orr.w	r3, r2, #64	; 0x40
 8009794:	81a3      	strh	r3, [r4, #12]
 8009796:	f04f 30ff 	mov.w	r0, #4294967295
 800979a:	e03e      	b.n	800981a <__swsetup_r+0xba>
 800979c:	4b25      	ldr	r3, [pc, #148]	; (8009834 <__swsetup_r+0xd4>)
 800979e:	429c      	cmp	r4, r3
 80097a0:	d101      	bne.n	80097a6 <__swsetup_r+0x46>
 80097a2:	68ac      	ldr	r4, [r5, #8]
 80097a4:	e7eb      	b.n	800977e <__swsetup_r+0x1e>
 80097a6:	4b24      	ldr	r3, [pc, #144]	; (8009838 <__swsetup_r+0xd8>)
 80097a8:	429c      	cmp	r4, r3
 80097aa:	bf08      	it	eq
 80097ac:	68ec      	ldreq	r4, [r5, #12]
 80097ae:	e7e6      	b.n	800977e <__swsetup_r+0x1e>
 80097b0:	0758      	lsls	r0, r3, #29
 80097b2:	d512      	bpl.n	80097da <__swsetup_r+0x7a>
 80097b4:	6b61      	ldr	r1, [r4, #52]	; 0x34
 80097b6:	b141      	cbz	r1, 80097ca <__swsetup_r+0x6a>
 80097b8:	f104 0344 	add.w	r3, r4, #68	; 0x44
 80097bc:	4299      	cmp	r1, r3
 80097be:	d002      	beq.n	80097c6 <__swsetup_r+0x66>
 80097c0:	4630      	mov	r0, r6
 80097c2:	f7ff fb31 	bl	8008e28 <_free_r>
 80097c6:	2300      	movs	r3, #0
 80097c8:	6363      	str	r3, [r4, #52]	; 0x34
 80097ca:	89a3      	ldrh	r3, [r4, #12]
 80097cc:	f023 0324 	bic.w	r3, r3, #36	; 0x24
 80097d0:	81a3      	strh	r3, [r4, #12]
 80097d2:	2300      	movs	r3, #0
 80097d4:	6063      	str	r3, [r4, #4]
 80097d6:	6923      	ldr	r3, [r4, #16]
 80097d8:	6023      	str	r3, [r4, #0]
 80097da:	89a3      	ldrh	r3, [r4, #12]
 80097dc:	f043 0308 	orr.w	r3, r3, #8
 80097e0:	81a3      	strh	r3, [r4, #12]
 80097e2:	6923      	ldr	r3, [r4, #16]
 80097e4:	b94b      	cbnz	r3, 80097fa <__swsetup_r+0x9a>
 80097e6:	89a3      	ldrh	r3, [r4, #12]
 80097e8:	f403 7320 	and.w	r3, r3, #640	; 0x280
 80097ec:	f5b3 7f00 	cmp.w	r3, #512	; 0x200
 80097f0:	d003      	beq.n	80097fa <__swsetup_r+0x9a>
 80097f2:	4621      	mov	r1, r4
 80097f4:	4630      	mov	r0, r6
 80097f6:	f000 fa09 	bl	8009c0c <__smakebuf_r>
 80097fa:	89a0      	ldrh	r0, [r4, #12]
 80097fc:	f9b4 200c 	ldrsh.w	r2, [r4, #12]
 8009800:	f010 0301 	ands.w	r3, r0, #1
 8009804:	d00a      	beq.n	800981c <__swsetup_r+0xbc>
 8009806:	2300      	movs	r3, #0
 8009808:	60a3      	str	r3, [r4, #8]
 800980a:	6963      	ldr	r3, [r4, #20]
 800980c:	425b      	negs	r3, r3
 800980e:	61a3      	str	r3, [r4, #24]
 8009810:	6923      	ldr	r3, [r4, #16]
 8009812:	b943      	cbnz	r3, 8009826 <__swsetup_r+0xc6>
 8009814:	f010 0080 	ands.w	r0, r0, #128	; 0x80
 8009818:	d1ba      	bne.n	8009790 <__swsetup_r+0x30>
 800981a:	bd70      	pop	{r4, r5, r6, pc}
 800981c:	0781      	lsls	r1, r0, #30
 800981e:	bf58      	it	pl
 8009820:	6963      	ldrpl	r3, [r4, #20]
 8009822:	60a3      	str	r3, [r4, #8]
 8009824:	e7f4      	b.n	8009810 <__swsetup_r+0xb0>
 8009826:	2000      	movs	r0, #0
 8009828:	e7f7      	b.n	800981a <__swsetup_r+0xba>
 800982a:	bf00      	nop
 800982c:	20000050 	.word	0x20000050
 8009830:	0800ad8c 	.word	0x0800ad8c
 8009834:	0800adac 	.word	0x0800adac
 8009838:	0800ad6c 	.word	0x0800ad6c

0800983c <abort>:
 800983c:	b508      	push	{r3, lr}
 800983e:	2006      	movs	r0, #6
 8009840:	f000 fa54 	bl	8009cec <raise>
 8009844:	2001      	movs	r0, #1
 8009846:	f000 ff13 	bl	800a670 <_exit>
	...

0800984c <__sflush_r>:
 800984c:	898a      	ldrh	r2, [r1, #12]
 800984e:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 8009852:	4605      	mov	r5, r0
 8009854:	0710      	lsls	r0, r2, #28
 8009856:	460c      	mov	r4, r1
 8009858:	d458      	bmi.n	800990c <__sflush_r+0xc0>
 800985a:	684b      	ldr	r3, [r1, #4]
 800985c:	2b00      	cmp	r3, #0
 800985e:	dc05      	bgt.n	800986c <__sflush_r+0x20>
 8009860:	6c0b      	ldr	r3, [r1, #64]	; 0x40
 8009862:	2b00      	cmp	r3, #0
 8009864:	dc02      	bgt.n	800986c <__sflush_r+0x20>
 8009866:	2000      	movs	r0, #0
 8009868:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
 800986c:	6ae6      	ldr	r6, [r4, #44]	; 0x2c
 800986e:	2e00      	cmp	r6, #0
 8009870:	d0f9      	beq.n	8009866 <__sflush_r+0x1a>
 8009872:	2300      	movs	r3, #0
 8009874:	f412 5280 	ands.w	r2, r2, #4096	; 0x1000
 8009878:	682f      	ldr	r7, [r5, #0]
 800987a:	602b      	str	r3, [r5, #0]
 800987c:	d032      	beq.n	80098e4 <__sflush_r+0x98>
 800987e:	6d60      	ldr	r0, [r4, #84]	; 0x54
 8009880:	89a3      	ldrh	r3, [r4, #12]
 8009882:	075a      	lsls	r2, r3, #29
 8009884:	d505      	bpl.n	8009892 <__sflush_r+0x46>
 8009886:	6863      	ldr	r3, [r4, #4]
 8009888:	1ac0      	subs	r0, r0, r3
 800988a:	6b63      	ldr	r3, [r4, #52]	; 0x34
 800988c:	b10b      	cbz	r3, 8009892 <__sflush_r+0x46>
 800988e:	6c23      	ldr	r3, [r4, #64]	; 0x40
 8009890:	1ac0      	subs	r0, r0, r3
 8009892:	2300      	movs	r3, #0
 8009894:	4602      	mov	r2, r0
 8009896:	6ae6      	ldr	r6, [r4, #44]	; 0x2c
 8009898:	6a21      	ldr	r1, [r4, #32]
 800989a:	4628      	mov	r0, r5
 800989c:	47b0      	blx	r6
 800989e:	1c43      	adds	r3, r0, #1
 80098a0:	89a3      	ldrh	r3, [r4, #12]
 80098a2:	d106      	bne.n	80098b2 <__sflush_r+0x66>
 80098a4:	6829      	ldr	r1, [r5, #0]
 80098a6:	291d      	cmp	r1, #29
 80098a8:	d82c      	bhi.n	8009904 <__sflush_r+0xb8>
 80098aa:	4a2a      	ldr	r2, [pc, #168]	; (8009954 <__sflush_r+0x108>)
 80098ac:	40ca      	lsrs	r2, r1
 80098ae:	07d6      	lsls	r6, r2, #31
 80098b0:	d528      	bpl.n	8009904 <__sflush_r+0xb8>
 80098b2:	2200      	movs	r2, #0
 80098b4:	6062      	str	r2, [r4, #4]
 80098b6:	04d9      	lsls	r1, r3, #19
 80098b8:	6922      	ldr	r2, [r4, #16]
 80098ba:	6022      	str	r2, [r4, #0]
 80098bc:	d504      	bpl.n	80098c8 <__sflush_r+0x7c>
 80098be:	1c42      	adds	r2, r0, #1
 80098c0:	d101      	bne.n	80098c6 <__sflush_r+0x7a>
 80098c2:	682b      	ldr	r3, [r5, #0]
 80098c4:	b903      	cbnz	r3, 80098c8 <__sflush_r+0x7c>
 80098c6:	6560      	str	r0, [r4, #84]	; 0x54
 80098c8:	6b61      	ldr	r1, [r4, #52]	; 0x34
 80098ca:	602f      	str	r7, [r5, #0]
 80098cc:	2900      	cmp	r1, #0
 80098ce:	d0ca      	beq.n	8009866 <__sflush_r+0x1a>
 80098d0:	f104 0344 	add.w	r3, r4, #68	; 0x44
 80098d4:	4299      	cmp	r1, r3
 80098d6:	d002      	beq.n	80098de <__sflush_r+0x92>
 80098d8:	4628      	mov	r0, r5
 80098da:	f7ff faa5 	bl	8008e28 <_free_r>
 80098de:	2000      	movs	r0, #0
 80098e0:	6360      	str	r0, [r4, #52]	; 0x34
 80098e2:	e7c1      	b.n	8009868 <__sflush_r+0x1c>
 80098e4:	6a21      	ldr	r1, [r4, #32]
 80098e6:	2301      	movs	r3, #1
 80098e8:	4628      	mov	r0, r5
 80098ea:	47b0      	blx	r6
 80098ec:	1c41      	adds	r1, r0, #1
 80098ee:	d1c7      	bne.n	8009880 <__sflush_r+0x34>
 80098f0:	682b      	ldr	r3, [r5, #0]
 80098f2:	2b00      	cmp	r3, #0
 80098f4:	d0c4      	beq.n	8009880 <__sflush_r+0x34>
 80098f6:	2b1d      	cmp	r3, #29
 80098f8:	d001      	beq.n	80098fe <__sflush_r+0xb2>
 80098fa:	2b16      	cmp	r3, #22
 80098fc:	d101      	bne.n	8009902 <__sflush_r+0xb6>
 80098fe:	602f      	str	r7, [r5, #0]
 8009900:	e7b1      	b.n	8009866 <__sflush_r+0x1a>
 8009902:	89a3      	ldrh	r3, [r4, #12]
 8009904:	f043 0340 	orr.w	r3, r3, #64	; 0x40
 8009908:	81a3      	strh	r3, [r4, #12]
 800990a:	e7ad      	b.n	8009868 <__sflush_r+0x1c>
 800990c:	690f      	ldr	r7, [r1, #16]
 800990e:	2f00      	cmp	r7, #0
 8009910:	d0a9      	beq.n	8009866 <__sflush_r+0x1a>
 8009912:	0793      	lsls	r3, r2, #30
 8009914:	680e      	ldr	r6, [r1, #0]
 8009916:	bf08      	it	eq
 8009918:	694b      	ldreq	r3, [r1, #20]
 800991a:	600f      	str	r7, [r1, #0]
 800991c:	bf18      	it	ne
 800991e:	2300      	movne	r3, #0
 8009920:	eba6 0807 	sub.w	r8, r6, r7
 8009924:	608b      	str	r3, [r1, #8]
 8009926:	f1b8 0f00 	cmp.w	r8, #0
 800992a:	dd9c      	ble.n	8009866 <__sflush_r+0x1a>
 800992c:	6a21      	ldr	r1, [r4, #32]
 800992e:	6aa6      	ldr	r6, [r4, #40]	; 0x28
 8009930:	4643      	mov	r3, r8
 8009932:	463a      	mov	r2, r7
 8009934:	4628      	mov	r0, r5
 8009936:	47b0      	blx	r6
 8009938:	2800      	cmp	r0, #0
 800993a:	dc06      	bgt.n	800994a <__sflush_r+0xfe>
 800993c:	89a3      	ldrh	r3, [r4, #12]
 800993e:	f043 0340 	orr.w	r3, r3, #64	; 0x40
 8009942:	81a3      	strh	r3, [r4, #12]
 8009944:	f04f 30ff 	mov.w	r0, #4294967295
 8009948:	e78e      	b.n	8009868 <__sflush_r+0x1c>
 800994a:	4407      	add	r7, r0
 800994c:	eba8 0800 	sub.w	r8, r8, r0
 8009950:	e7e9      	b.n	8009926 <__sflush_r+0xda>
 8009952:	bf00      	nop
 8009954:	20400001 	.word	0x20400001

08009958 <_fflush_r>:
 8009958:	b538      	push	{r3, r4, r5, lr}
 800995a:	690b      	ldr	r3, [r1, #16]
 800995c:	4605      	mov	r5, r0
 800995e:	460c      	mov	r4, r1
 8009960:	b913      	cbnz	r3, 8009968 <_fflush_r+0x10>
 8009962:	2500      	movs	r5, #0
 8009964:	4628      	mov	r0, r5
 8009966:	bd38      	pop	{r3, r4, r5, pc}
 8009968:	b118      	cbz	r0, 8009972 <_fflush_r+0x1a>
 800996a:	6983      	ldr	r3, [r0, #24]
 800996c:	b90b      	cbnz	r3, 8009972 <_fflush_r+0x1a>
 800996e:	f000 f887 	bl	8009a80 <__sinit>
 8009972:	4b14      	ldr	r3, [pc, #80]	; (80099c4 <_fflush_r+0x6c>)
 8009974:	429c      	cmp	r4, r3
 8009976:	d11b      	bne.n	80099b0 <_fflush_r+0x58>
 8009978:	686c      	ldr	r4, [r5, #4]
 800997a:	f9b4 300c 	ldrsh.w	r3, [r4, #12]
 800997e:	2b00      	cmp	r3, #0
 8009980:	d0ef      	beq.n	8009962 <_fflush_r+0xa>
 8009982:	6e62      	ldr	r2, [r4, #100]	; 0x64
 8009984:	07d0      	lsls	r0, r2, #31
 8009986:	d404      	bmi.n	8009992 <_fflush_r+0x3a>
 8009988:	0599      	lsls	r1, r3, #22
 800998a:	d402      	bmi.n	8009992 <_fflush_r+0x3a>
 800998c:	6da0      	ldr	r0, [r4, #88]	; 0x58
 800998e:	f000 f915 	bl	8009bbc <__retarget_lock_acquire_recursive>
 8009992:	4628      	mov	r0, r5
 8009994:	4621      	mov	r1, r4
 8009996:	f7ff ff59 	bl	800984c <__sflush_r>
 800999a:	6e63      	ldr	r3, [r4, #100]	; 0x64
 800999c:	07da      	lsls	r2, r3, #31
 800999e:	4605      	mov	r5, r0
 80099a0:	d4e0      	bmi.n	8009964 <_fflush_r+0xc>
 80099a2:	89a3      	ldrh	r3, [r4, #12]
 80099a4:	059b      	lsls	r3, r3, #22
 80099a6:	d4dd      	bmi.n	8009964 <_fflush_r+0xc>
 80099a8:	6da0      	ldr	r0, [r4, #88]	; 0x58
 80099aa:	f000 f908 	bl	8009bbe <__retarget_lock_release_recursive>
 80099ae:	e7d9      	b.n	8009964 <_fflush_r+0xc>
 80099b0:	4b05      	ldr	r3, [pc, #20]	; (80099c8 <_fflush_r+0x70>)
 80099b2:	429c      	cmp	r4, r3
 80099b4:	d101      	bne.n	80099ba <_fflush_r+0x62>
 80099b6:	68ac      	ldr	r4, [r5, #8]
 80099b8:	e7df      	b.n	800997a <_fflush_r+0x22>
 80099ba:	4b04      	ldr	r3, [pc, #16]	; (80099cc <_fflush_r+0x74>)
 80099bc:	429c      	cmp	r4, r3
 80099be:	bf08      	it	eq
 80099c0:	68ec      	ldreq	r4, [r5, #12]
 80099c2:	e7da      	b.n	800997a <_fflush_r+0x22>
 80099c4:	0800ad8c 	.word	0x0800ad8c
 80099c8:	0800adac 	.word	0x0800adac
 80099cc:	0800ad6c 	.word	0x0800ad6c

080099d0 <std>:
 80099d0:	2300      	movs	r3, #0
 80099d2:	b510      	push	{r4, lr}
 80099d4:	4604      	mov	r4, r0
 80099d6:	e9c0 3300 	strd	r3, r3, [r0]
 80099da:	e9c0 3304 	strd	r3, r3, [r0, #16]
 80099de:	6083      	str	r3, [r0, #8]
 80099e0:	8181      	strh	r1, [r0, #12]
 80099e2:	6643      	str	r3, [r0, #100]	; 0x64
 80099e4:	81c2      	strh	r2, [r0, #14]
 80099e6:	6183      	str	r3, [r0, #24]
 80099e8:	4619      	mov	r1, r3
 80099ea:	2208      	movs	r2, #8
 80099ec:	305c      	adds	r0, #92	; 0x5c
 80099ee:	f7fd fb33 	bl	8007058 <memset>
 80099f2:	4b05      	ldr	r3, [pc, #20]	; (8009a08 <std+0x38>)
 80099f4:	6263      	str	r3, [r4, #36]	; 0x24
 80099f6:	4b05      	ldr	r3, [pc, #20]	; (8009a0c <std+0x3c>)
 80099f8:	62a3      	str	r3, [r4, #40]	; 0x28
 80099fa:	4b05      	ldr	r3, [pc, #20]	; (8009a10 <std+0x40>)
 80099fc:	62e3      	str	r3, [r4, #44]	; 0x2c
 80099fe:	4b05      	ldr	r3, [pc, #20]	; (8009a14 <std+0x44>)
 8009a00:	6224      	str	r4, [r4, #32]
 8009a02:	6323      	str	r3, [r4, #48]	; 0x30
 8009a04:	bd10      	pop	{r4, pc}
 8009a06:	bf00      	nop
 8009a08:	08009d25 	.word	0x08009d25
 8009a0c:	08009d47 	.word	0x08009d47
 8009a10:	08009d7f 	.word	0x08009d7f
 8009a14:	08009da3 	.word	0x08009da3

08009a18 <_cleanup_r>:
 8009a18:	4901      	ldr	r1, [pc, #4]	; (8009a20 <_cleanup_r+0x8>)
 8009a1a:	f000 b8af 	b.w	8009b7c <_fwalk_reent>
 8009a1e:	bf00      	nop
 8009a20:	08009959 	.word	0x08009959

08009a24 <__sfmoreglue>:
 8009a24:	b570      	push	{r4, r5, r6, lr}
 8009a26:	2268      	movs	r2, #104	; 0x68
 8009a28:	1e4d      	subs	r5, r1, #1
 8009a2a:	4355      	muls	r5, r2
 8009a2c:	460e      	mov	r6, r1
 8009a2e:	f105 0174 	add.w	r1, r5, #116	; 0x74
 8009a32:	f7ff fa65 	bl	8008f00 <_malloc_r>
 8009a36:	4604      	mov	r4, r0
 8009a38:	b140      	cbz	r0, 8009a4c <__sfmoreglue+0x28>
 8009a3a:	2100      	movs	r1, #0
 8009a3c:	e9c0 1600 	strd	r1, r6, [r0]
 8009a40:	300c      	adds	r0, #12
 8009a42:	60a0      	str	r0, [r4, #8]
 8009a44:	f105 0268 	add.w	r2, r5, #104	; 0x68
 8009a48:	f7fd fb06 	bl	8007058 <memset>
 8009a4c:	4620      	mov	r0, r4
 8009a4e:	bd70      	pop	{r4, r5, r6, pc}

08009a50 <__sfp_lock_acquire>:
 8009a50:	4801      	ldr	r0, [pc, #4]	; (8009a58 <__sfp_lock_acquire+0x8>)
 8009a52:	f000 b8b3 	b.w	8009bbc <__retarget_lock_acquire_recursive>
 8009a56:	bf00      	nop
 8009a58:	200008ad 	.word	0x200008ad

08009a5c <__sfp_lock_release>:
 8009a5c:	4801      	ldr	r0, [pc, #4]	; (8009a64 <__sfp_lock_release+0x8>)
 8009a5e:	f000 b8ae 	b.w	8009bbe <__retarget_lock_release_recursive>
 8009a62:	bf00      	nop
 8009a64:	200008ad 	.word	0x200008ad

08009a68 <__sinit_lock_acquire>:
 8009a68:	4801      	ldr	r0, [pc, #4]	; (8009a70 <__sinit_lock_acquire+0x8>)
 8009a6a:	f000 b8a7 	b.w	8009bbc <__retarget_lock_acquire_recursive>
 8009a6e:	bf00      	nop
 8009a70:	200008ae 	.word	0x200008ae

08009a74 <__sinit_lock_release>:
 8009a74:	4801      	ldr	r0, [pc, #4]	; (8009a7c <__sinit_lock_release+0x8>)
 8009a76:	f000 b8a2 	b.w	8009bbe <__retarget_lock_release_recursive>
 8009a7a:	bf00      	nop
 8009a7c:	200008ae 	.word	0x200008ae

08009a80 <__sinit>:
 8009a80:	b510      	push	{r4, lr}
 8009a82:	4604      	mov	r4, r0
 8009a84:	f7ff fff0 	bl	8009a68 <__sinit_lock_acquire>
 8009a88:	69a3      	ldr	r3, [r4, #24]
 8009a8a:	b11b      	cbz	r3, 8009a94 <__sinit+0x14>
 8009a8c:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
 8009a90:	f7ff bff0 	b.w	8009a74 <__sinit_lock_release>
 8009a94:	e9c4 3312 	strd	r3, r3, [r4, #72]	; 0x48
 8009a98:	6523      	str	r3, [r4, #80]	; 0x50
 8009a9a:	4b13      	ldr	r3, [pc, #76]	; (8009ae8 <__sinit+0x68>)
 8009a9c:	4a13      	ldr	r2, [pc, #76]	; (8009aec <__sinit+0x6c>)
 8009a9e:	681b      	ldr	r3, [r3, #0]
 8009aa0:	62a2      	str	r2, [r4, #40]	; 0x28
 8009aa2:	42a3      	cmp	r3, r4
 8009aa4:	bf04      	itt	eq
 8009aa6:	2301      	moveq	r3, #1
 8009aa8:	61a3      	streq	r3, [r4, #24]
 8009aaa:	4620      	mov	r0, r4
 8009aac:	f000 f820 	bl	8009af0 <__sfp>
 8009ab0:	6060      	str	r0, [r4, #4]
 8009ab2:	4620      	mov	r0, r4
 8009ab4:	f000 f81c 	bl	8009af0 <__sfp>
 8009ab8:	60a0      	str	r0, [r4, #8]
 8009aba:	4620      	mov	r0, r4
 8009abc:	f000 f818 	bl	8009af0 <__sfp>
 8009ac0:	2200      	movs	r2, #0
 8009ac2:	60e0      	str	r0, [r4, #12]
 8009ac4:	2104      	movs	r1, #4
 8009ac6:	6860      	ldr	r0, [r4, #4]
 8009ac8:	f7ff ff82 	bl	80099d0 <std>
 8009acc:	68a0      	ldr	r0, [r4, #8]
 8009ace:	2201      	movs	r2, #1
 8009ad0:	2109      	movs	r1, #9
 8009ad2:	f7ff ff7d 	bl	80099d0 <std>
 8009ad6:	68e0      	ldr	r0, [r4, #12]
 8009ad8:	2202      	movs	r2, #2
 8009ada:	2112      	movs	r1, #18
 8009adc:	f7ff ff78 	bl	80099d0 <std>
 8009ae0:	2301      	movs	r3, #1
 8009ae2:	61a3      	str	r3, [r4, #24]
 8009ae4:	e7d2      	b.n	8009a8c <__sinit+0xc>
 8009ae6:	bf00      	nop
 8009ae8:	0800a9a8 	.word	0x0800a9a8
 8009aec:	08009a19 	.word	0x08009a19

08009af0 <__sfp>:
 8009af0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8009af2:	4607      	mov	r7, r0
 8009af4:	f7ff ffac 	bl	8009a50 <__sfp_lock_acquire>
 8009af8:	4b1e      	ldr	r3, [pc, #120]	; (8009b74 <__sfp+0x84>)
 8009afa:	681e      	ldr	r6, [r3, #0]
 8009afc:	69b3      	ldr	r3, [r6, #24]
 8009afe:	b913      	cbnz	r3, 8009b06 <__sfp+0x16>
 8009b00:	4630      	mov	r0, r6
 8009b02:	f7ff ffbd 	bl	8009a80 <__sinit>
 8009b06:	3648      	adds	r6, #72	; 0x48
 8009b08:	e9d6 3401 	ldrd	r3, r4, [r6, #4]
 8009b0c:	3b01      	subs	r3, #1
 8009b0e:	d503      	bpl.n	8009b18 <__sfp+0x28>
 8009b10:	6833      	ldr	r3, [r6, #0]
 8009b12:	b30b      	cbz	r3, 8009b58 <__sfp+0x68>
 8009b14:	6836      	ldr	r6, [r6, #0]
 8009b16:	e7f7      	b.n	8009b08 <__sfp+0x18>
 8009b18:	f9b4 500c 	ldrsh.w	r5, [r4, #12]
 8009b1c:	b9d5      	cbnz	r5, 8009b54 <__sfp+0x64>
 8009b1e:	4b16      	ldr	r3, [pc, #88]	; (8009b78 <__sfp+0x88>)
 8009b20:	60e3      	str	r3, [r4, #12]
 8009b22:	f104 0058 	add.w	r0, r4, #88	; 0x58
 8009b26:	6665      	str	r5, [r4, #100]	; 0x64
 8009b28:	f000 f847 	bl	8009bba <__retarget_lock_init_recursive>
 8009b2c:	f7ff ff96 	bl	8009a5c <__sfp_lock_release>
 8009b30:	e9c4 5501 	strd	r5, r5, [r4, #4]
 8009b34:	e9c4 5504 	strd	r5, r5, [r4, #16]
 8009b38:	6025      	str	r5, [r4, #0]
 8009b3a:	61a5      	str	r5, [r4, #24]
 8009b3c:	2208      	movs	r2, #8
 8009b3e:	4629      	mov	r1, r5
 8009b40:	f104 005c 	add.w	r0, r4, #92	; 0x5c
 8009b44:	f7fd fa88 	bl	8007058 <memset>
 8009b48:	e9c4 550d 	strd	r5, r5, [r4, #52]	; 0x34
 8009b4c:	e9c4 5512 	strd	r5, r5, [r4, #72]	; 0x48
 8009b50:	4620      	mov	r0, r4
 8009b52:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 8009b54:	3468      	adds	r4, #104	; 0x68
 8009b56:	e7d9      	b.n	8009b0c <__sfp+0x1c>
 8009b58:	2104      	movs	r1, #4
 8009b5a:	4638      	mov	r0, r7
 8009b5c:	f7ff ff62 	bl	8009a24 <__sfmoreglue>
 8009b60:	4604      	mov	r4, r0
 8009b62:	6030      	str	r0, [r6, #0]
 8009b64:	2800      	cmp	r0, #0
 8009b66:	d1d5      	bne.n	8009b14 <__sfp+0x24>
 8009b68:	f7ff ff78 	bl	8009a5c <__sfp_lock_release>
 8009b6c:	230c      	movs	r3, #12
 8009b6e:	603b      	str	r3, [r7, #0]
 8009b70:	e7ee      	b.n	8009b50 <__sfp+0x60>
 8009b72:	bf00      	nop
 8009b74:	0800a9a8 	.word	0x0800a9a8
 8009b78:	ffff0001 	.word	0xffff0001

08009b7c <_fwalk_reent>:
 8009b7c:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
 8009b80:	4606      	mov	r6, r0
 8009b82:	4688      	mov	r8, r1
 8009b84:	f100 0448 	add.w	r4, r0, #72	; 0x48
 8009b88:	2700      	movs	r7, #0
 8009b8a:	e9d4 9501 	ldrd	r9, r5, [r4, #4]
 8009b8e:	f1b9 0901 	subs.w	r9, r9, #1
 8009b92:	d505      	bpl.n	8009ba0 <_fwalk_reent+0x24>
 8009b94:	6824      	ldr	r4, [r4, #0]
 8009b96:	2c00      	cmp	r4, #0
 8009b98:	d1f7      	bne.n	8009b8a <_fwalk_reent+0xe>
 8009b9a:	4638      	mov	r0, r7
 8009b9c:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
 8009ba0:	89ab      	ldrh	r3, [r5, #12]
 8009ba2:	2b01      	cmp	r3, #1
 8009ba4:	d907      	bls.n	8009bb6 <_fwalk_reent+0x3a>
 8009ba6:	f9b5 300e 	ldrsh.w	r3, [r5, #14]
 8009baa:	3301      	adds	r3, #1
 8009bac:	d003      	beq.n	8009bb6 <_fwalk_reent+0x3a>
 8009bae:	4629      	mov	r1, r5
 8009bb0:	4630      	mov	r0, r6
 8009bb2:	47c0      	blx	r8
 8009bb4:	4307      	orrs	r7, r0
 8009bb6:	3568      	adds	r5, #104	; 0x68
 8009bb8:	e7e9      	b.n	8009b8e <_fwalk_reent+0x12>

08009bba <__retarget_lock_init_recursive>:
 8009bba:	4770      	bx	lr

08009bbc <__retarget_lock_acquire_recursive>:
 8009bbc:	4770      	bx	lr

08009bbe <__retarget_lock_release_recursive>:
 8009bbe:	4770      	bx	lr

08009bc0 <__swhatbuf_r>:
 8009bc0:	b570      	push	{r4, r5, r6, lr}
 8009bc2:	460e      	mov	r6, r1
 8009bc4:	f9b1 100e 	ldrsh.w	r1, [r1, #14]
 8009bc8:	2900      	cmp	r1, #0
 8009bca:	b096      	sub	sp, #88	; 0x58
 8009bcc:	4614      	mov	r4, r2
 8009bce:	461d      	mov	r5, r3
 8009bd0:	da08      	bge.n	8009be4 <__swhatbuf_r+0x24>
 8009bd2:	f9b6 300c 	ldrsh.w	r3, [r6, #12]
 8009bd6:	2200      	movs	r2, #0
 8009bd8:	602a      	str	r2, [r5, #0]
 8009bda:	061a      	lsls	r2, r3, #24
 8009bdc:	d410      	bmi.n	8009c00 <__swhatbuf_r+0x40>
 8009bde:	f44f 6380 	mov.w	r3, #1024	; 0x400
 8009be2:	e00e      	b.n	8009c02 <__swhatbuf_r+0x42>
 8009be4:	466a      	mov	r2, sp
 8009be6:	f000 f903 	bl	8009df0 <_fstat_r>
 8009bea:	2800      	cmp	r0, #0
 8009bec:	dbf1      	blt.n	8009bd2 <__swhatbuf_r+0x12>
 8009bee:	9a01      	ldr	r2, [sp, #4]
 8009bf0:	f402 4270 	and.w	r2, r2, #61440	; 0xf000
 8009bf4:	f5a2 5300 	sub.w	r3, r2, #8192	; 0x2000
 8009bf8:	425a      	negs	r2, r3
 8009bfa:	415a      	adcs	r2, r3
 8009bfc:	602a      	str	r2, [r5, #0]
 8009bfe:	e7ee      	b.n	8009bde <__swhatbuf_r+0x1e>
 8009c00:	2340      	movs	r3, #64	; 0x40
 8009c02:	2000      	movs	r0, #0
 8009c04:	6023      	str	r3, [r4, #0]
 8009c06:	b016      	add	sp, #88	; 0x58
 8009c08:	bd70      	pop	{r4, r5, r6, pc}
	...

08009c0c <__smakebuf_r>:
 8009c0c:	898b      	ldrh	r3, [r1, #12]
 8009c0e:	b573      	push	{r0, r1, r4, r5, r6, lr}
 8009c10:	079d      	lsls	r5, r3, #30
 8009c12:	4606      	mov	r6, r0
 8009c14:	460c      	mov	r4, r1
 8009c16:	d507      	bpl.n	8009c28 <__smakebuf_r+0x1c>
 8009c18:	f104 0347 	add.w	r3, r4, #71	; 0x47
 8009c1c:	6023      	str	r3, [r4, #0]
 8009c1e:	6123      	str	r3, [r4, #16]
 8009c20:	2301      	movs	r3, #1
 8009c22:	6163      	str	r3, [r4, #20]
 8009c24:	b002      	add	sp, #8
 8009c26:	bd70      	pop	{r4, r5, r6, pc}
 8009c28:	ab01      	add	r3, sp, #4
 8009c2a:	466a      	mov	r2, sp
 8009c2c:	f7ff ffc8 	bl	8009bc0 <__swhatbuf_r>
 8009c30:	9900      	ldr	r1, [sp, #0]
 8009c32:	4605      	mov	r5, r0
 8009c34:	4630      	mov	r0, r6
 8009c36:	f7ff f963 	bl	8008f00 <_malloc_r>
 8009c3a:	b948      	cbnz	r0, 8009c50 <__smakebuf_r+0x44>
 8009c3c:	f9b4 300c 	ldrsh.w	r3, [r4, #12]
 8009c40:	059a      	lsls	r2, r3, #22
 8009c42:	d4ef      	bmi.n	8009c24 <__smakebuf_r+0x18>
 8009c44:	f023 0303 	bic.w	r3, r3, #3
 8009c48:	f043 0302 	orr.w	r3, r3, #2
 8009c4c:	81a3      	strh	r3, [r4, #12]
 8009c4e:	e7e3      	b.n	8009c18 <__smakebuf_r+0xc>
 8009c50:	4b0d      	ldr	r3, [pc, #52]	; (8009c88 <__smakebuf_r+0x7c>)
 8009c52:	62b3      	str	r3, [r6, #40]	; 0x28
 8009c54:	89a3      	ldrh	r3, [r4, #12]
 8009c56:	6020      	str	r0, [r4, #0]
 8009c58:	f043 0380 	orr.w	r3, r3, #128	; 0x80
 8009c5c:	81a3      	strh	r3, [r4, #12]
 8009c5e:	9b00      	ldr	r3, [sp, #0]
 8009c60:	6163      	str	r3, [r4, #20]
 8009c62:	9b01      	ldr	r3, [sp, #4]
 8009c64:	6120      	str	r0, [r4, #16]
 8009c66:	b15b      	cbz	r3, 8009c80 <__smakebuf_r+0x74>
 8009c68:	f9b4 100e 	ldrsh.w	r1, [r4, #14]
 8009c6c:	4630      	mov	r0, r6
 8009c6e:	f000 f8d1 	bl	8009e14 <_isatty_r>
 8009c72:	b128      	cbz	r0, 8009c80 <__smakebuf_r+0x74>
 8009c74:	89a3      	ldrh	r3, [r4, #12]
 8009c76:	f023 0303 	bic.w	r3, r3, #3
 8009c7a:	f043 0301 	orr.w	r3, r3, #1
 8009c7e:	81a3      	strh	r3, [r4, #12]
 8009c80:	89a0      	ldrh	r0, [r4, #12]
 8009c82:	4305      	orrs	r5, r0
 8009c84:	81a5      	strh	r5, [r4, #12]
 8009c86:	e7cd      	b.n	8009c24 <__smakebuf_r+0x18>
 8009c88:	08009a19 	.word	0x08009a19

08009c8c <_malloc_usable_size_r>:
 8009c8c:	f851 3c04 	ldr.w	r3, [r1, #-4]
 8009c90:	1f18      	subs	r0, r3, #4
 8009c92:	2b00      	cmp	r3, #0
 8009c94:	bfbc      	itt	lt
 8009c96:	580b      	ldrlt	r3, [r1, r0]
 8009c98:	18c0      	addlt	r0, r0, r3
 8009c9a:	4770      	bx	lr

08009c9c <_raise_r>:
 8009c9c:	291f      	cmp	r1, #31
 8009c9e:	b538      	push	{r3, r4, r5, lr}
 8009ca0:	4604      	mov	r4, r0
 8009ca2:	460d      	mov	r5, r1
 8009ca4:	d904      	bls.n	8009cb0 <_raise_r+0x14>
 8009ca6:	2316      	movs	r3, #22
 8009ca8:	6003      	str	r3, [r0, #0]
 8009caa:	f04f 30ff 	mov.w	r0, #4294967295
 8009cae:	bd38      	pop	{r3, r4, r5, pc}
 8009cb0:	6c42      	ldr	r2, [r0, #68]	; 0x44
 8009cb2:	b112      	cbz	r2, 8009cba <_raise_r+0x1e>
 8009cb4:	f852 3021 	ldr.w	r3, [r2, r1, lsl #2]
 8009cb8:	b94b      	cbnz	r3, 8009cce <_raise_r+0x32>
 8009cba:	4620      	mov	r0, r4
 8009cbc:	f000 f830 	bl	8009d20 <_getpid_r>
 8009cc0:	462a      	mov	r2, r5
 8009cc2:	4601      	mov	r1, r0
 8009cc4:	4620      	mov	r0, r4
 8009cc6:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
 8009cca:	f000 b817 	b.w	8009cfc <_kill_r>
 8009cce:	2b01      	cmp	r3, #1
 8009cd0:	d00a      	beq.n	8009ce8 <_raise_r+0x4c>
 8009cd2:	1c59      	adds	r1, r3, #1
 8009cd4:	d103      	bne.n	8009cde <_raise_r+0x42>
 8009cd6:	2316      	movs	r3, #22
 8009cd8:	6003      	str	r3, [r0, #0]
 8009cda:	2001      	movs	r0, #1
 8009cdc:	e7e7      	b.n	8009cae <_raise_r+0x12>
 8009cde:	2400      	movs	r4, #0
 8009ce0:	f842 4025 	str.w	r4, [r2, r5, lsl #2]
 8009ce4:	4628      	mov	r0, r5
 8009ce6:	4798      	blx	r3
 8009ce8:	2000      	movs	r0, #0
 8009cea:	e7e0      	b.n	8009cae <_raise_r+0x12>

08009cec <raise>:
 8009cec:	4b02      	ldr	r3, [pc, #8]	; (8009cf8 <raise+0xc>)
 8009cee:	4601      	mov	r1, r0
 8009cf0:	6818      	ldr	r0, [r3, #0]
 8009cf2:	f7ff bfd3 	b.w	8009c9c <_raise_r>
 8009cf6:	bf00      	nop
 8009cf8:	20000050 	.word	0x20000050

08009cfc <_kill_r>:
 8009cfc:	b538      	push	{r3, r4, r5, lr}
 8009cfe:	4d07      	ldr	r5, [pc, #28]	; (8009d1c <_kill_r+0x20>)
 8009d00:	2300      	movs	r3, #0
 8009d02:	4604      	mov	r4, r0
 8009d04:	4608      	mov	r0, r1
 8009d06:	4611      	mov	r1, r2
 8009d08:	602b      	str	r3, [r5, #0]
 8009d0a:	f000 fc83 	bl	800a614 <_kill>
 8009d0e:	1c43      	adds	r3, r0, #1
 8009d10:	d102      	bne.n	8009d18 <_kill_r+0x1c>
 8009d12:	682b      	ldr	r3, [r5, #0]
 8009d14:	b103      	cbz	r3, 8009d18 <_kill_r+0x1c>
 8009d16:	6023      	str	r3, [r4, #0]
 8009d18:	bd38      	pop	{r3, r4, r5, pc}
 8009d1a:	bf00      	nop
 8009d1c:	200008a8 	.word	0x200008a8

08009d20 <_getpid_r>:
 8009d20:	f000 bc68 	b.w	800a5f4 <_getpid>

08009d24 <__sread>:
 8009d24:	b510      	push	{r4, lr}
 8009d26:	460c      	mov	r4, r1
 8009d28:	f9b1 100e 	ldrsh.w	r1, [r1, #14]
 8009d2c:	f000 f894 	bl	8009e58 <_read_r>
 8009d30:	2800      	cmp	r0, #0
 8009d32:	bfab      	itete	ge
 8009d34:	6d63      	ldrge	r3, [r4, #84]	; 0x54
 8009d36:	89a3      	ldrhlt	r3, [r4, #12]
 8009d38:	181b      	addge	r3, r3, r0
 8009d3a:	f423 5380 	biclt.w	r3, r3, #4096	; 0x1000
 8009d3e:	bfac      	ite	ge
 8009d40:	6563      	strge	r3, [r4, #84]	; 0x54
 8009d42:	81a3      	strhlt	r3, [r4, #12]
 8009d44:	bd10      	pop	{r4, pc}

08009d46 <__swrite>:
 8009d46:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 8009d4a:	461f      	mov	r7, r3
 8009d4c:	898b      	ldrh	r3, [r1, #12]
 8009d4e:	05db      	lsls	r3, r3, #23
 8009d50:	4605      	mov	r5, r0
 8009d52:	460c      	mov	r4, r1
 8009d54:	4616      	mov	r6, r2
 8009d56:	d505      	bpl.n	8009d64 <__swrite+0x1e>
 8009d58:	f9b1 100e 	ldrsh.w	r1, [r1, #14]
 8009d5c:	2302      	movs	r3, #2
 8009d5e:	2200      	movs	r2, #0
 8009d60:	f000 f868 	bl	8009e34 <_lseek_r>
 8009d64:	89a3      	ldrh	r3, [r4, #12]
 8009d66:	f9b4 100e 	ldrsh.w	r1, [r4, #14]
 8009d6a:	f423 5380 	bic.w	r3, r3, #4096	; 0x1000
 8009d6e:	81a3      	strh	r3, [r4, #12]
 8009d70:	4632      	mov	r2, r6
 8009d72:	463b      	mov	r3, r7
 8009d74:	4628      	mov	r0, r5
 8009d76:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
 8009d7a:	f000 b817 	b.w	8009dac <_write_r>

08009d7e <__sseek>:
 8009d7e:	b510      	push	{r4, lr}
 8009d80:	460c      	mov	r4, r1
 8009d82:	f9b1 100e 	ldrsh.w	r1, [r1, #14]
 8009d86:	f000 f855 	bl	8009e34 <_lseek_r>
 8009d8a:	1c43      	adds	r3, r0, #1
 8009d8c:	89a3      	ldrh	r3, [r4, #12]
 8009d8e:	bf15      	itete	ne
 8009d90:	6560      	strne	r0, [r4, #84]	; 0x54
 8009d92:	f423 5380 	biceq.w	r3, r3, #4096	; 0x1000
 8009d96:	f443 5380 	orrne.w	r3, r3, #4096	; 0x1000
 8009d9a:	81a3      	strheq	r3, [r4, #12]
 8009d9c:	bf18      	it	ne
 8009d9e:	81a3      	strhne	r3, [r4, #12]
 8009da0:	bd10      	pop	{r4, pc}

08009da2 <__sclose>:
 8009da2:	f9b1 100e 	ldrsh.w	r1, [r1, #14]
 8009da6:	f000 b813 	b.w	8009dd0 <_close_r>
	...

08009dac <_write_r>:
 8009dac:	b538      	push	{r3, r4, r5, lr}
 8009dae:	4d07      	ldr	r5, [pc, #28]	; (8009dcc <_write_r+0x20>)
 8009db0:	4604      	mov	r4, r0
 8009db2:	4608      	mov	r0, r1
 8009db4:	4611      	mov	r1, r2
 8009db6:	2200      	movs	r2, #0
 8009db8:	602a      	str	r2, [r5, #0]
 8009dba:	461a      	mov	r2, r3
 8009dbc:	f000 fc50 	bl	800a660 <_write>
 8009dc0:	1c43      	adds	r3, r0, #1
 8009dc2:	d102      	bne.n	8009dca <_write_r+0x1e>
 8009dc4:	682b      	ldr	r3, [r5, #0]
 8009dc6:	b103      	cbz	r3, 8009dca <_write_r+0x1e>
 8009dc8:	6023      	str	r3, [r4, #0]
 8009dca:	bd38      	pop	{r3, r4, r5, pc}
 8009dcc:	200008a8 	.word	0x200008a8

08009dd0 <_close_r>:
 8009dd0:	b538      	push	{r3, r4, r5, lr}
 8009dd2:	4d06      	ldr	r5, [pc, #24]	; (8009dec <_close_r+0x1c>)
 8009dd4:	2300      	movs	r3, #0
 8009dd6:	4604      	mov	r4, r0
 8009dd8:	4608      	mov	r0, r1
 8009dda:	602b      	str	r3, [r5, #0]
 8009ddc:	f000 fbfa 	bl	800a5d4 <_close>
 8009de0:	1c43      	adds	r3, r0, #1
 8009de2:	d102      	bne.n	8009dea <_close_r+0x1a>
 8009de4:	682b      	ldr	r3, [r5, #0]
 8009de6:	b103      	cbz	r3, 8009dea <_close_r+0x1a>
 8009de8:	6023      	str	r3, [r4, #0]
 8009dea:	bd38      	pop	{r3, r4, r5, pc}
 8009dec:	200008a8 	.word	0x200008a8

08009df0 <_fstat_r>:
 8009df0:	b538      	push	{r3, r4, r5, lr}
 8009df2:	4d07      	ldr	r5, [pc, #28]	; (8009e10 <_fstat_r+0x20>)
 8009df4:	2300      	movs	r3, #0
 8009df6:	4604      	mov	r4, r0
 8009df8:	4608      	mov	r0, r1
 8009dfa:	4611      	mov	r1, r2
 8009dfc:	602b      	str	r3, [r5, #0]
 8009dfe:	f000 fbf1 	bl	800a5e4 <_fstat>
 8009e02:	1c43      	adds	r3, r0, #1
 8009e04:	d102      	bne.n	8009e0c <_fstat_r+0x1c>
 8009e06:	682b      	ldr	r3, [r5, #0]
 8009e08:	b103      	cbz	r3, 8009e0c <_fstat_r+0x1c>
 8009e0a:	6023      	str	r3, [r4, #0]
 8009e0c:	bd38      	pop	{r3, r4, r5, pc}
 8009e0e:	bf00      	nop
 8009e10:	200008a8 	.word	0x200008a8

08009e14 <_isatty_r>:
 8009e14:	b538      	push	{r3, r4, r5, lr}
 8009e16:	4d06      	ldr	r5, [pc, #24]	; (8009e30 <_isatty_r+0x1c>)
 8009e18:	2300      	movs	r3, #0
 8009e1a:	4604      	mov	r4, r0
 8009e1c:	4608      	mov	r0, r1
 8009e1e:	602b      	str	r3, [r5, #0]
 8009e20:	f000 fbf0 	bl	800a604 <_isatty>
 8009e24:	1c43      	adds	r3, r0, #1
 8009e26:	d102      	bne.n	8009e2e <_isatty_r+0x1a>
 8009e28:	682b      	ldr	r3, [r5, #0]
 8009e2a:	b103      	cbz	r3, 8009e2e <_isatty_r+0x1a>
 8009e2c:	6023      	str	r3, [r4, #0]
 8009e2e:	bd38      	pop	{r3, r4, r5, pc}
 8009e30:	200008a8 	.word	0x200008a8

08009e34 <_lseek_r>:
 8009e34:	b538      	push	{r3, r4, r5, lr}
 8009e36:	4d07      	ldr	r5, [pc, #28]	; (8009e54 <_lseek_r+0x20>)
 8009e38:	4604      	mov	r4, r0
 8009e3a:	4608      	mov	r0, r1
 8009e3c:	4611      	mov	r1, r2
 8009e3e:	2200      	movs	r2, #0
 8009e40:	602a      	str	r2, [r5, #0]
 8009e42:	461a      	mov	r2, r3
 8009e44:	f000 fbee 	bl	800a624 <_lseek>
 8009e48:	1c43      	adds	r3, r0, #1
 8009e4a:	d102      	bne.n	8009e52 <_lseek_r+0x1e>
 8009e4c:	682b      	ldr	r3, [r5, #0]
 8009e4e:	b103      	cbz	r3, 8009e52 <_lseek_r+0x1e>
 8009e50:	6023      	str	r3, [r4, #0]
 8009e52:	bd38      	pop	{r3, r4, r5, pc}
 8009e54:	200008a8 	.word	0x200008a8

08009e58 <_read_r>:
 8009e58:	b538      	push	{r3, r4, r5, lr}
 8009e5a:	4d07      	ldr	r5, [pc, #28]	; (8009e78 <_read_r+0x20>)
 8009e5c:	4604      	mov	r4, r0
 8009e5e:	4608      	mov	r0, r1
 8009e60:	4611      	mov	r1, r2
 8009e62:	2200      	movs	r2, #0
 8009e64:	602a      	str	r2, [r5, #0]
 8009e66:	461a      	mov	r2, r3
 8009e68:	f000 fbe4 	bl	800a634 <_read>
 8009e6c:	1c43      	adds	r3, r0, #1
 8009e6e:	d102      	bne.n	8009e76 <_read_r+0x1e>
 8009e70:	682b      	ldr	r3, [r5, #0]
 8009e72:	b103      	cbz	r3, 8009e76 <_read_r+0x1e>
 8009e74:	6023      	str	r3, [r4, #0]
 8009e76:	bd38      	pop	{r3, r4, r5, pc}
 8009e78:	200008a8 	.word	0x200008a8

08009e7c <atan2>:
 8009e7c:	f000 b858 	b.w	8009f30 <__ieee754_atan2>

08009e80 <sqrt>:
 8009e80:	b538      	push	{r3, r4, r5, lr}
 8009e82:	ed2d 8b02 	vpush	{d8}
 8009e86:	ec55 4b10 	vmov	r4, r5, d0
 8009e8a:	f000 f927 	bl	800a0dc <__ieee754_sqrt>
 8009e8e:	4622      	mov	r2, r4
 8009e90:	462b      	mov	r3, r5
 8009e92:	4620      	mov	r0, r4
 8009e94:	4629      	mov	r1, r5
 8009e96:	eeb0 8a40 	vmov.f32	s16, s0
 8009e9a:	eef0 8a60 	vmov.f32	s17, s1
 8009e9e:	f7f6 fe4d 	bl	8000b3c <__aeabi_dcmpun>
 8009ea2:	b930      	cbnz	r0, 8009eb2 <sqrt+0x32>
 8009ea4:	2200      	movs	r2, #0
 8009ea6:	2300      	movs	r3, #0
 8009ea8:	4620      	mov	r0, r4
 8009eaa:	4629      	mov	r1, r5
 8009eac:	f7f6 fe1e 	bl	8000aec <__aeabi_dcmplt>
 8009eb0:	b930      	cbnz	r0, 8009ec0 <sqrt+0x40>
 8009eb2:	eeb0 0a48 	vmov.f32	s0, s16
 8009eb6:	eef0 0a68 	vmov.f32	s1, s17
 8009eba:	ecbd 8b02 	vpop	{d8}
 8009ebe:	bd38      	pop	{r3, r4, r5, pc}
 8009ec0:	f000 fbd8 	bl	800a674 <__errno>
 8009ec4:	2200      	movs	r2, #0
 8009ec6:	2300      	movs	r3, #0
 8009ec8:	2121      	movs	r1, #33	; 0x21
 8009eca:	6001      	str	r1, [r0, #0]
 8009ecc:	4610      	mov	r0, r2
 8009ece:	4619      	mov	r1, r3
 8009ed0:	f7f6 fcc4 	bl	800085c <__aeabi_ddiv>
 8009ed4:	ec41 0b18 	vmov	d8, r0, r1
 8009ed8:	eeb0 0a48 	vmov.f32	s0, s16
 8009edc:	eef0 0a68 	vmov.f32	s1, s17
 8009ee0:	ecbd 8b02 	vpop	{d8}
 8009ee4:	bd38      	pop	{r3, r4, r5, pc}
 8009ee6:	bf00      	nop

08009ee8 <sqrtf>:
 8009ee8:	b508      	push	{r3, lr}
 8009eea:	ed2d 8b02 	vpush	{d8}
 8009eee:	eeb0 8a40 	vmov.f32	s16, s0
 8009ef2:	f000 f9bf 	bl	800a274 <__ieee754_sqrtf>
 8009ef6:	eeb4 8a48 	vcmp.f32	s16, s16
 8009efa:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 8009efe:	d606      	bvs.n	8009f0e <sqrtf+0x26>
 8009f00:	eddf 8a09 	vldr	s17, [pc, #36]	; 8009f28 <sqrtf+0x40>
 8009f04:	eeb4 8ae8 	vcmpe.f32	s16, s17
 8009f08:	eef1 fa10 	vmrs	APSR_nzcv, fpscr
 8009f0c:	d402      	bmi.n	8009f14 <sqrtf+0x2c>
 8009f0e:	ecbd 8b02 	vpop	{d8}
 8009f12:	bd08      	pop	{r3, pc}
 8009f14:	f000 fbae 	bl	800a674 <__errno>
 8009f18:	ee88 0aa8 	vdiv.f32	s0, s17, s17
 8009f1c:	ecbd 8b02 	vpop	{d8}
 8009f20:	2321      	movs	r3, #33	; 0x21
 8009f22:	6003      	str	r3, [r0, #0]
 8009f24:	bd08      	pop	{r3, pc}
 8009f26:	bf00      	nop
	...

08009f30 <__ieee754_atan2>:
 8009f30:	ec51 0b11 	vmov	r0, r1, d1
 8009f34:	4243      	negs	r3, r0
 8009f36:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
 8009f3a:	4303      	orrs	r3, r0
 8009f3c:	4e64      	ldr	r6, [pc, #400]	; (800a0d0 <__ieee754_atan2+0x1a0>)
 8009f3e:	f021 4e00 	bic.w	lr, r1, #2147483648	; 0x80000000
 8009f42:	ea4e 73d3 	orr.w	r3, lr, r3, lsr #31
 8009f46:	42b3      	cmp	r3, r6
 8009f48:	ec55 4b10 	vmov	r4, r5, d0
 8009f4c:	d83e      	bhi.n	8009fcc <__ieee754_atan2+0x9c>
 8009f4e:	4263      	negs	r3, r4
 8009f50:	4323      	orrs	r3, r4
 8009f52:	f025 4a00 	bic.w	sl, r5, #2147483648	; 0x80000000
 8009f56:	ea4a 73d3 	orr.w	r3, sl, r3, lsr #31
 8009f5a:	42b3      	cmp	r3, r6
 8009f5c:	46a9      	mov	r9, r5
 8009f5e:	d835      	bhi.n	8009fcc <__ieee754_atan2+0x9c>
 8009f60:	f101 4340 	add.w	r3, r1, #3221225472	; 0xc0000000
 8009f64:	f503 1380 	add.w	r3, r3, #1048576	; 0x100000
 8009f68:	4303      	orrs	r3, r0
 8009f6a:	d03e      	beq.n	8009fea <__ieee754_atan2+0xba>
 8009f6c:	178f      	asrs	r7, r1, #30
 8009f6e:	f007 0702 	and.w	r7, r7, #2
 8009f72:	ea5a 0304 	orrs.w	r3, sl, r4
 8009f76:	ea47 77d5 	orr.w	r7, r7, r5, lsr #31
 8009f7a:	d02f      	beq.n	8009fdc <__ieee754_atan2+0xac>
 8009f7c:	ea5e 0300 	orrs.w	r3, lr, r0
 8009f80:	d037      	beq.n	8009ff2 <__ieee754_atan2+0xc2>
 8009f82:	45b6      	cmp	lr, r6
 8009f84:	d044      	beq.n	800a010 <__ieee754_atan2+0xe0>
 8009f86:	45b2      	cmp	sl, r6
 8009f88:	d033      	beq.n	8009ff2 <__ieee754_atan2+0xc2>
 8009f8a:	ebaa 0e0e 	sub.w	lr, sl, lr
 8009f8e:	f1be 7f74 	cmp.w	lr, #63963136	; 0x3d00000
 8009f92:	ea4f 532e 	mov.w	r3, lr, asr #20
 8009f96:	da38      	bge.n	800a00a <__ieee754_atan2+0xda>
 8009f98:	2900      	cmp	r1, #0
 8009f9a:	da45      	bge.n	800a028 <__ieee754_atan2+0xf8>
 8009f9c:	333c      	adds	r3, #60	; 0x3c
 8009f9e:	da43      	bge.n	800a028 <__ieee754_atan2+0xf8>
 8009fa0:	ed9f 0b3d 	vldr	d0, [pc, #244]	; 800a098 <__ieee754_atan2+0x168>
 8009fa4:	2f01      	cmp	r7, #1
 8009fa6:	d05d      	beq.n	800a064 <__ieee754_atan2+0x134>
 8009fa8:	2f02      	cmp	r7, #2
 8009faa:	d04a      	beq.n	800a042 <__ieee754_atan2+0x112>
 8009fac:	b1a7      	cbz	r7, 8009fd8 <__ieee754_atan2+0xa8>
 8009fae:	ec51 0b10 	vmov	r0, r1, d0
 8009fb2:	a33b      	add	r3, pc, #236	; (adr r3, 800a0a0 <__ieee754_atan2+0x170>)
 8009fb4:	e9d3 2300 	ldrd	r2, r3, [r3]
 8009fb8:	f7f6 f96e 	bl	8000298 <__aeabi_dsub>
 8009fbc:	a33a      	add	r3, pc, #232	; (adr r3, 800a0a8 <__ieee754_atan2+0x178>)
 8009fbe:	e9d3 2300 	ldrd	r2, r3, [r3]
 8009fc2:	f7f6 f969 	bl	8000298 <__aeabi_dsub>
 8009fc6:	ec41 0b10 	vmov	d0, r0, r1
 8009fca:	e005      	b.n	8009fd8 <__ieee754_atan2+0xa8>
 8009fcc:	4622      	mov	r2, r4
 8009fce:	462b      	mov	r3, r5
 8009fd0:	f7f6 f964 	bl	800029c <__adddf3>
 8009fd4:	ec41 0b10 	vmov	d0, r0, r1
 8009fd8:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
 8009fdc:	2f02      	cmp	r7, #2
 8009fde:	d00e      	beq.n	8009ffe <__ieee754_atan2+0xce>
 8009fe0:	2f03      	cmp	r7, #3
 8009fe2:	d1f9      	bne.n	8009fd8 <__ieee754_atan2+0xa8>
 8009fe4:	ed9f 0b32 	vldr	d0, [pc, #200]	; 800a0b0 <__ieee754_atan2+0x180>
 8009fe8:	e7f6      	b.n	8009fd8 <__ieee754_atan2+0xa8>
 8009fea:	e8bd 47f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
 8009fee:	f000 b947 	b.w	800a280 <atan>
 8009ff2:	f1b9 0f00 	cmp.w	r9, #0
 8009ff6:	db05      	blt.n	800a004 <__ieee754_atan2+0xd4>
 8009ff8:	ed9f 0b2f 	vldr	d0, [pc, #188]	; 800a0b8 <__ieee754_atan2+0x188>
 8009ffc:	e7ec      	b.n	8009fd8 <__ieee754_atan2+0xa8>
 8009ffe:	ed9f 0b2a 	vldr	d0, [pc, #168]	; 800a0a8 <__ieee754_atan2+0x178>
 800a002:	e7e9      	b.n	8009fd8 <__ieee754_atan2+0xa8>
 800a004:	ed9f 0b2e 	vldr	d0, [pc, #184]	; 800a0c0 <__ieee754_atan2+0x190>
 800a008:	e7e6      	b.n	8009fd8 <__ieee754_atan2+0xa8>
 800a00a:	ed9f 0b2b 	vldr	d0, [pc, #172]	; 800a0b8 <__ieee754_atan2+0x188>
 800a00e:	e7c9      	b.n	8009fa4 <__ieee754_atan2+0x74>
 800a010:	45f2      	cmp	sl, lr
 800a012:	f107 37ff 	add.w	r7, r7, #4294967295
 800a016:	d02e      	beq.n	800a076 <__ieee754_atan2+0x146>
 800a018:	2f02      	cmp	r7, #2
 800a01a:	d834      	bhi.n	800a086 <__ieee754_atan2+0x156>
 800a01c:	4b2d      	ldr	r3, [pc, #180]	; (800a0d4 <__ieee754_atan2+0x1a4>)
 800a01e:	eb03 07c7 	add.w	r7, r3, r7, lsl #3
 800a022:	ed97 0b00 	vldr	d0, [r7]
 800a026:	e7d7      	b.n	8009fd8 <__ieee754_atan2+0xa8>
 800a028:	4602      	mov	r2, r0
 800a02a:	460b      	mov	r3, r1
 800a02c:	4620      	mov	r0, r4
 800a02e:	4629      	mov	r1, r5
 800a030:	f7f6 fc14 	bl	800085c <__aeabi_ddiv>
 800a034:	ec41 0b10 	vmov	d0, r0, r1
 800a038:	f000 fac2 	bl	800a5c0 <fabs>
 800a03c:	f000 f920 	bl	800a280 <atan>
 800a040:	e7b0      	b.n	8009fa4 <__ieee754_atan2+0x74>
 800a042:	a317      	add	r3, pc, #92	; (adr r3, 800a0a0 <__ieee754_atan2+0x170>)
 800a044:	e9d3 2300 	ldrd	r2, r3, [r3]
 800a048:	ec51 0b10 	vmov	r0, r1, d0
 800a04c:	f7f6 f924 	bl	8000298 <__aeabi_dsub>
 800a050:	4602      	mov	r2, r0
 800a052:	460b      	mov	r3, r1
 800a054:	a114      	add	r1, pc, #80	; (adr r1, 800a0a8 <__ieee754_atan2+0x178>)
 800a056:	e9d1 0100 	ldrd	r0, r1, [r1]
 800a05a:	f7f6 f91d 	bl	8000298 <__aeabi_dsub>
 800a05e:	ec41 0b10 	vmov	d0, r0, r1
 800a062:	e7b9      	b.n	8009fd8 <__ieee754_atan2+0xa8>
 800a064:	ee10 1a90 	vmov	r1, s1
 800a068:	ec53 2b10 	vmov	r2, r3, d0
 800a06c:	f101 4300 	add.w	r3, r1, #2147483648	; 0x80000000
 800a070:	ec43 2b10 	vmov	d0, r2, r3
 800a074:	e7b0      	b.n	8009fd8 <__ieee754_atan2+0xa8>
 800a076:	2f02      	cmp	r7, #2
 800a078:	d808      	bhi.n	800a08c <__ieee754_atan2+0x15c>
 800a07a:	4b17      	ldr	r3, [pc, #92]	; (800a0d8 <__ieee754_atan2+0x1a8>)
 800a07c:	eb03 07c7 	add.w	r7, r3, r7, lsl #3
 800a080:	ed97 0b00 	vldr	d0, [r7]
 800a084:	e7a8      	b.n	8009fd8 <__ieee754_atan2+0xa8>
 800a086:	ed9f 0b04 	vldr	d0, [pc, #16]	; 800a098 <__ieee754_atan2+0x168>
 800a08a:	e7a5      	b.n	8009fd8 <__ieee754_atan2+0xa8>
 800a08c:	ed9f 0b0e 	vldr	d0, [pc, #56]	; 800a0c8 <__ieee754_atan2+0x198>
 800a090:	e7a2      	b.n	8009fd8 <__ieee754_atan2+0xa8>
 800a092:	bf00      	nop
 800a094:	f3af 8000 	nop.w
	...
 800a0a0:	33145c07 	.word	0x33145c07
 800a0a4:	3ca1a626 	.word	0x3ca1a626
 800a0a8:	54442d18 	.word	0x54442d18
 800a0ac:	400921fb 	.word	0x400921fb
 800a0b0:	54442d18 	.word	0x54442d18
 800a0b4:	c00921fb 	.word	0xc00921fb
 800a0b8:	54442d18 	.word	0x54442d18
 800a0bc:	3ff921fb 	.word	0x3ff921fb
 800a0c0:	54442d18 	.word	0x54442d18
 800a0c4:	bff921fb 	.word	0xbff921fb
 800a0c8:	54442d18 	.word	0x54442d18
 800a0cc:	3fe921fb 	.word	0x3fe921fb
 800a0d0:	7ff00000 	.word	0x7ff00000
 800a0d4:	0800ade8 	.word	0x0800ade8
 800a0d8:	0800add0 	.word	0x0800add0

0800a0dc <__ieee754_sqrt>:
 800a0dc:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
 800a0e0:	4a63      	ldr	r2, [pc, #396]	; (800a270 <__ieee754_sqrt+0x194>)
 800a0e2:	ec55 4b10 	vmov	r4, r5, d0
 800a0e6:	43aa      	bics	r2, r5
 800a0e8:	f000 809f 	beq.w	800a22a <__ieee754_sqrt+0x14e>
 800a0ec:	2d00      	cmp	r5, #0
 800a0ee:	ee10 ca10 	vmov	ip, s0
 800a0f2:	462b      	mov	r3, r5
 800a0f4:	dd54      	ble.n	800a1a0 <__ieee754_sqrt+0xc4>
 800a0f6:	1529      	asrs	r1, r5, #20
 800a0f8:	d063      	beq.n	800a1c2 <__ieee754_sqrt+0xe6>
 800a0fa:	f3c3 0313 	ubfx	r3, r3, #0, #20
 800a0fe:	f2a1 37ff 	subw	r7, r1, #1023	; 0x3ff
 800a102:	07c9      	lsls	r1, r1, #31
 800a104:	f443 1380 	orr.w	r3, r3, #1048576	; 0x100000
 800a108:	d404      	bmi.n	800a114 <__ieee754_sqrt+0x38>
 800a10a:	005b      	lsls	r3, r3, #1
 800a10c:	eb03 73dc 	add.w	r3, r3, ip, lsr #31
 800a110:	ea4f 0c4c 	mov.w	ip, ip, lsl #1
 800a114:	ea4f 72dc 	mov.w	r2, ip, lsr #31
 800a118:	2600      	movs	r6, #0
 800a11a:	eb02 0343 	add.w	r3, r2, r3, lsl #1
 800a11e:	107f      	asrs	r7, r7, #1
 800a120:	ea4f 0c4c 	mov.w	ip, ip, lsl #1
 800a124:	f04f 0e16 	mov.w	lr, #22
 800a128:	4634      	mov	r4, r6
 800a12a:	f44f 1200 	mov.w	r2, #2097152	; 0x200000
 800a12e:	18a1      	adds	r1, r4, r2
 800a130:	4299      	cmp	r1, r3
 800a132:	dc02      	bgt.n	800a13a <__ieee754_sqrt+0x5e>
 800a134:	1a5b      	subs	r3, r3, r1
 800a136:	188c      	adds	r4, r1, r2
 800a138:	4416      	add	r6, r2
 800a13a:	005b      	lsls	r3, r3, #1
 800a13c:	f1be 0e01 	subs.w	lr, lr, #1
 800a140:	eb03 73dc 	add.w	r3, r3, ip, lsr #31
 800a144:	ea4f 0252 	mov.w	r2, r2, lsr #1
 800a148:	ea4f 0c4c 	mov.w	ip, ip, lsl #1
 800a14c:	d1ef      	bne.n	800a12e <__ieee754_sqrt+0x52>
 800a14e:	4675      	mov	r5, lr
 800a150:	2020      	movs	r0, #32
 800a152:	f04f 4200 	mov.w	r2, #2147483648	; 0x80000000
 800a156:	e00a      	b.n	800a16e <__ieee754_sqrt+0x92>
 800a158:	d044      	beq.n	800a1e4 <__ieee754_sqrt+0x108>
 800a15a:	ea4f 71dc 	mov.w	r1, ip, lsr #31
 800a15e:	3801      	subs	r0, #1
 800a160:	eb01 0343 	add.w	r3, r1, r3, lsl #1
 800a164:	ea4f 0c4c 	mov.w	ip, ip, lsl #1
 800a168:	ea4f 0252 	mov.w	r2, r2, lsr #1
 800a16c:	d043      	beq.n	800a1f6 <__ieee754_sqrt+0x11a>
 800a16e:	42a3      	cmp	r3, r4
 800a170:	eb02 010e 	add.w	r1, r2, lr
 800a174:	ddf0      	ble.n	800a158 <__ieee754_sqrt+0x7c>
 800a176:	2900      	cmp	r1, #0
 800a178:	eb01 0e02 	add.w	lr, r1, r2
 800a17c:	db0a      	blt.n	800a194 <__ieee754_sqrt+0xb8>
 800a17e:	46a0      	mov	r8, r4
 800a180:	1b1b      	subs	r3, r3, r4
 800a182:	4561      	cmp	r1, ip
 800a184:	bf88      	it	hi
 800a186:	f103 33ff 	addhi.w	r3, r3, #4294967295
 800a18a:	ebac 0c01 	sub.w	ip, ip, r1
 800a18e:	4415      	add	r5, r2
 800a190:	4644      	mov	r4, r8
 800a192:	e7e2      	b.n	800a15a <__ieee754_sqrt+0x7e>
 800a194:	f1be 0f00 	cmp.w	lr, #0
 800a198:	dbf1      	blt.n	800a17e <__ieee754_sqrt+0xa2>
 800a19a:	f104 0801 	add.w	r8, r4, #1
 800a19e:	e7ef      	b.n	800a180 <__ieee754_sqrt+0xa4>
 800a1a0:	f025 4200 	bic.w	r2, r5, #2147483648	; 0x80000000
 800a1a4:	4322      	orrs	r2, r4
 800a1a6:	d038      	beq.n	800a21a <__ieee754_sqrt+0x13e>
 800a1a8:	2d00      	cmp	r5, #0
 800a1aa:	d14e      	bne.n	800a24a <__ieee754_sqrt+0x16e>
 800a1ac:	4629      	mov	r1, r5
 800a1ae:	ea4f 22dc 	mov.w	r2, ip, lsr #11
 800a1b2:	3915      	subs	r1, #21
 800a1b4:	4613      	mov	r3, r2
 800a1b6:	ea4f 5c4c 	mov.w	ip, ip, lsl #21
 800a1ba:	2a00      	cmp	r2, #0
 800a1bc:	d0f7      	beq.n	800a1ae <__ieee754_sqrt+0xd2>
 800a1be:	02d6      	lsls	r6, r2, #11
 800a1c0:	d450      	bmi.n	800a264 <__ieee754_sqrt+0x188>
 800a1c2:	2000      	movs	r0, #0
 800a1c4:	005b      	lsls	r3, r3, #1
 800a1c6:	02dd      	lsls	r5, r3, #11
 800a1c8:	4604      	mov	r4, r0
 800a1ca:	f100 0001 	add.w	r0, r0, #1
 800a1ce:	d5f9      	bpl.n	800a1c4 <__ieee754_sqrt+0xe8>
 800a1d0:	461a      	mov	r2, r3
 800a1d2:	4663      	mov	r3, ip
 800a1d4:	fa0c fc00 	lsl.w	ip, ip, r0
 800a1d8:	f1c0 0020 	rsb	r0, r0, #32
 800a1dc:	40c3      	lsrs	r3, r0
 800a1de:	1b09      	subs	r1, r1, r4
 800a1e0:	4313      	orrs	r3, r2
 800a1e2:	e78a      	b.n	800a0fa <__ieee754_sqrt+0x1e>
 800a1e4:	4561      	cmp	r1, ip
 800a1e6:	d8b8      	bhi.n	800a15a <__ieee754_sqrt+0x7e>
 800a1e8:	2900      	cmp	r1, #0
 800a1ea:	eb01 0e02 	add.w	lr, r1, r2
 800a1ee:	dbd1      	blt.n	800a194 <__ieee754_sqrt+0xb8>
 800a1f0:	4698      	mov	r8, r3
 800a1f2:	2300      	movs	r3, #0
 800a1f4:	e7c9      	b.n	800a18a <__ieee754_sqrt+0xae>
 800a1f6:	ea53 030c 	orrs.w	r3, r3, ip
 800a1fa:	d110      	bne.n	800a21e <__ieee754_sqrt+0x142>
 800a1fc:	0868      	lsrs	r0, r5, #1
 800a1fe:	1071      	asrs	r1, r6, #1
 800a200:	07f3      	lsls	r3, r6, #31
 800a202:	f101 517f 	add.w	r1, r1, #1069547520	; 0x3fc00000
 800a206:	f501 1100 	add.w	r1, r1, #2097152	; 0x200000
 800a20a:	bf48      	it	mi
 800a20c:	f040 4000 	orrmi.w	r0, r0, #2147483648	; 0x80000000
 800a210:	eb01 5307 	add.w	r3, r1, r7, lsl #20
 800a214:	4602      	mov	r2, r0
 800a216:	ec43 2b10 	vmov	d0, r2, r3
 800a21a:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
 800a21e:	1c6a      	adds	r2, r5, #1
 800a220:	bf16      	itet	ne
 800a222:	1c68      	addne	r0, r5, #1
 800a224:	3601      	addeq	r6, #1
 800a226:	0840      	lsrne	r0, r0, #1
 800a228:	e7e9      	b.n	800a1fe <__ieee754_sqrt+0x122>
 800a22a:	ee10 2a10 	vmov	r2, s0
 800a22e:	ee10 0a10 	vmov	r0, s0
 800a232:	462b      	mov	r3, r5
 800a234:	4629      	mov	r1, r5
 800a236:	f7f6 f9e7 	bl	8000608 <__aeabi_dmul>
 800a23a:	4622      	mov	r2, r4
 800a23c:	462b      	mov	r3, r5
 800a23e:	f7f6 f82d 	bl	800029c <__adddf3>
 800a242:	ec41 0b10 	vmov	d0, r0, r1
 800a246:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
 800a24a:	ee10 2a10 	vmov	r2, s0
 800a24e:	4620      	mov	r0, r4
 800a250:	4629      	mov	r1, r5
 800a252:	f7f6 f821 	bl	8000298 <__aeabi_dsub>
 800a256:	4602      	mov	r2, r0
 800a258:	460b      	mov	r3, r1
 800a25a:	f7f6 faff 	bl	800085c <__aeabi_ddiv>
 800a25e:	ec41 0b10 	vmov	d0, r0, r1
 800a262:	e7da      	b.n	800a21a <__ieee754_sqrt+0x13e>
 800a264:	4663      	mov	r3, ip
 800a266:	2020      	movs	r0, #32
 800a268:	f04f 34ff 	mov.w	r4, #4294967295
 800a26c:	e7b6      	b.n	800a1dc <__ieee754_sqrt+0x100>
 800a26e:	bf00      	nop
 800a270:	7ff00000 	.word	0x7ff00000

0800a274 <__ieee754_sqrtf>:
 800a274:	eeb1 0ac0 	vsqrt.f32	s0, s0
 800a278:	4770      	bx	lr
 800a27a:	bf00      	nop
 800a27c:	0000      	movs	r0, r0
	...

0800a280 <atan>:
 800a280:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
 800a284:	ec55 4b10 	vmov	r4, r5, d0
 800a288:	4bc3      	ldr	r3, [pc, #780]	; (800a598 <atan+0x318>)
 800a28a:	f025 4600 	bic.w	r6, r5, #2147483648	; 0x80000000
 800a28e:	429e      	cmp	r6, r3
 800a290:	46aa      	mov	sl, r5
 800a292:	dd17      	ble.n	800a2c4 <atan+0x44>
 800a294:	4bc1      	ldr	r3, [pc, #772]	; (800a59c <atan+0x31c>)
 800a296:	429e      	cmp	r6, r3
 800a298:	dc0a      	bgt.n	800a2b0 <atan+0x30>
 800a29a:	d007      	beq.n	800a2ac <atan+0x2c>
 800a29c:	f1ba 0f00 	cmp.w	sl, #0
 800a2a0:	f340 80cb 	ble.w	800a43a <atan+0x1ba>
 800a2a4:	ed9f 0ba0 	vldr	d0, [pc, #640]	; 800a528 <atan+0x2a8>
 800a2a8:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
 800a2ac:	2c00      	cmp	r4, #0
 800a2ae:	d0f5      	beq.n	800a29c <atan+0x1c>
 800a2b0:	4622      	mov	r2, r4
 800a2b2:	462b      	mov	r3, r5
 800a2b4:	4620      	mov	r0, r4
 800a2b6:	4629      	mov	r1, r5
 800a2b8:	f7f5 fff0 	bl	800029c <__adddf3>
 800a2bc:	ec41 0b10 	vmov	d0, r0, r1
 800a2c0:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
 800a2c4:	4bb6      	ldr	r3, [pc, #728]	; (800a5a0 <atan+0x320>)
 800a2c6:	429e      	cmp	r6, r3
 800a2c8:	f300 80bb 	bgt.w	800a442 <atan+0x1c2>
 800a2cc:	f1a3 73de 	sub.w	r3, r3, #29097984	; 0x1bc0000
 800a2d0:	429e      	cmp	r6, r3
 800a2d2:	f340 80a0 	ble.w	800a416 <atan+0x196>
 800a2d6:	f04f 3bff 	mov.w	fp, #4294967295
 800a2da:	4622      	mov	r2, r4
 800a2dc:	462b      	mov	r3, r5
 800a2de:	4620      	mov	r0, r4
 800a2e0:	4629      	mov	r1, r5
 800a2e2:	f7f6 f991 	bl	8000608 <__aeabi_dmul>
 800a2e6:	4602      	mov	r2, r0
 800a2e8:	460b      	mov	r3, r1
 800a2ea:	4680      	mov	r8, r0
 800a2ec:	4689      	mov	r9, r1
 800a2ee:	f7f6 f98b 	bl	8000608 <__aeabi_dmul>
 800a2f2:	a38f      	add	r3, pc, #572	; (adr r3, 800a530 <atan+0x2b0>)
 800a2f4:	e9d3 2300 	ldrd	r2, r3, [r3]
 800a2f8:	4606      	mov	r6, r0
 800a2fa:	460f      	mov	r7, r1
 800a2fc:	f7f6 f984 	bl	8000608 <__aeabi_dmul>
 800a300:	a38d      	add	r3, pc, #564	; (adr r3, 800a538 <atan+0x2b8>)
 800a302:	e9d3 2300 	ldrd	r2, r3, [r3]
 800a306:	f7f5 ffc9 	bl	800029c <__adddf3>
 800a30a:	4632      	mov	r2, r6
 800a30c:	463b      	mov	r3, r7
 800a30e:	f7f6 f97b 	bl	8000608 <__aeabi_dmul>
 800a312:	a38b      	add	r3, pc, #556	; (adr r3, 800a540 <atan+0x2c0>)
 800a314:	e9d3 2300 	ldrd	r2, r3, [r3]
 800a318:	f7f5 ffc0 	bl	800029c <__adddf3>
 800a31c:	4632      	mov	r2, r6
 800a31e:	463b      	mov	r3, r7
 800a320:	f7f6 f972 	bl	8000608 <__aeabi_dmul>
 800a324:	a388      	add	r3, pc, #544	; (adr r3, 800a548 <atan+0x2c8>)
 800a326:	e9d3 2300 	ldrd	r2, r3, [r3]
 800a32a:	f7f5 ffb7 	bl	800029c <__adddf3>
 800a32e:	4632      	mov	r2, r6
 800a330:	463b      	mov	r3, r7
 800a332:	f7f6 f969 	bl	8000608 <__aeabi_dmul>
 800a336:	a386      	add	r3, pc, #536	; (adr r3, 800a550 <atan+0x2d0>)
 800a338:	e9d3 2300 	ldrd	r2, r3, [r3]
 800a33c:	f7f5 ffae 	bl	800029c <__adddf3>
 800a340:	4632      	mov	r2, r6
 800a342:	463b      	mov	r3, r7
 800a344:	f7f6 f960 	bl	8000608 <__aeabi_dmul>
 800a348:	a383      	add	r3, pc, #524	; (adr r3, 800a558 <atan+0x2d8>)
 800a34a:	e9d3 2300 	ldrd	r2, r3, [r3]
 800a34e:	f7f5 ffa5 	bl	800029c <__adddf3>
 800a352:	4642      	mov	r2, r8
 800a354:	464b      	mov	r3, r9
 800a356:	f7f6 f957 	bl	8000608 <__aeabi_dmul>
 800a35a:	a381      	add	r3, pc, #516	; (adr r3, 800a560 <atan+0x2e0>)
 800a35c:	e9d3 2300 	ldrd	r2, r3, [r3]
 800a360:	4680      	mov	r8, r0
 800a362:	4689      	mov	r9, r1
 800a364:	4630      	mov	r0, r6
 800a366:	4639      	mov	r1, r7
 800a368:	f7f6 f94e 	bl	8000608 <__aeabi_dmul>
 800a36c:	a37e      	add	r3, pc, #504	; (adr r3, 800a568 <atan+0x2e8>)
 800a36e:	e9d3 2300 	ldrd	r2, r3, [r3]
 800a372:	f7f5 ff91 	bl	8000298 <__aeabi_dsub>
 800a376:	4632      	mov	r2, r6
 800a378:	463b      	mov	r3, r7
 800a37a:	f7f6 f945 	bl	8000608 <__aeabi_dmul>
 800a37e:	a37c      	add	r3, pc, #496	; (adr r3, 800a570 <atan+0x2f0>)
 800a380:	e9d3 2300 	ldrd	r2, r3, [r3]
 800a384:	f7f5 ff88 	bl	8000298 <__aeabi_dsub>
 800a388:	4632      	mov	r2, r6
 800a38a:	463b      	mov	r3, r7
 800a38c:	f7f6 f93c 	bl	8000608 <__aeabi_dmul>
 800a390:	a379      	add	r3, pc, #484	; (adr r3, 800a578 <atan+0x2f8>)
 800a392:	e9d3 2300 	ldrd	r2, r3, [r3]
 800a396:	f7f5 ff7f 	bl	8000298 <__aeabi_dsub>
 800a39a:	4632      	mov	r2, r6
 800a39c:	463b      	mov	r3, r7
 800a39e:	f7f6 f933 	bl	8000608 <__aeabi_dmul>
 800a3a2:	a377      	add	r3, pc, #476	; (adr r3, 800a580 <atan+0x300>)
 800a3a4:	e9d3 2300 	ldrd	r2, r3, [r3]
 800a3a8:	f7f5 ff76 	bl	8000298 <__aeabi_dsub>
 800a3ac:	4632      	mov	r2, r6
 800a3ae:	463b      	mov	r3, r7
 800a3b0:	f7f6 f92a 	bl	8000608 <__aeabi_dmul>
 800a3b4:	f1bb 3fff 	cmp.w	fp, #4294967295
 800a3b8:	4602      	mov	r2, r0
 800a3ba:	460b      	mov	r3, r1
 800a3bc:	4640      	mov	r0, r8
 800a3be:	4649      	mov	r1, r9
 800a3c0:	d062      	beq.n	800a488 <atan+0x208>
 800a3c2:	f7f5 ff6b 	bl	800029c <__adddf3>
 800a3c6:	4e77      	ldr	r6, [pc, #476]	; (800a5a4 <atan+0x324>)
 800a3c8:	4622      	mov	r2, r4
 800a3ca:	462b      	mov	r3, r5
 800a3cc:	f7f6 f91c 	bl	8000608 <__aeabi_dmul>
 800a3d0:	4b75      	ldr	r3, [pc, #468]	; (800a5a8 <atan+0x328>)
 800a3d2:	eb06 06cb 	add.w	r6, r6, fp, lsl #3
 800a3d6:	ea4f 0bcb 	mov.w	fp, fp, lsl #3
 800a3da:	449b      	add	fp, r3
 800a3dc:	e9db 2300 	ldrd	r2, r3, [fp]
 800a3e0:	f7f5 ff5a 	bl	8000298 <__aeabi_dsub>
 800a3e4:	4622      	mov	r2, r4
 800a3e6:	462b      	mov	r3, r5
 800a3e8:	f7f5 ff56 	bl	8000298 <__aeabi_dsub>
 800a3ec:	4602      	mov	r2, r0
 800a3ee:	460b      	mov	r3, r1
 800a3f0:	e9d6 0100 	ldrd	r0, r1, [r6]
 800a3f4:	f7f5 ff50 	bl	8000298 <__aeabi_dsub>
 800a3f8:	f1ba 0f00 	cmp.w	sl, #0
 800a3fc:	ec41 0b10 	vmov	d0, r0, r1
 800a400:	f6bf af5e 	bge.w	800a2c0 <atan+0x40>
 800a404:	ee10 1a90 	vmov	r1, s1
 800a408:	4602      	mov	r2, r0
 800a40a:	f101 4300 	add.w	r3, r1, #2147483648	; 0x80000000
 800a40e:	ec43 2b10 	vmov	d0, r2, r3
 800a412:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
 800a416:	a35c      	add	r3, pc, #368	; (adr r3, 800a588 <atan+0x308>)
 800a418:	e9d3 2300 	ldrd	r2, r3, [r3]
 800a41c:	ee10 0a10 	vmov	r0, s0
 800a420:	4629      	mov	r1, r5
 800a422:	f7f5 ff3b 	bl	800029c <__adddf3>
 800a426:	4b61      	ldr	r3, [pc, #388]	; (800a5ac <atan+0x32c>)
 800a428:	2200      	movs	r2, #0
 800a42a:	f7f6 fb7d 	bl	8000b28 <__aeabi_dcmpgt>
 800a42e:	2800      	cmp	r0, #0
 800a430:	f43f af51 	beq.w	800a2d6 <atan+0x56>
 800a434:	ec45 4b10 	vmov	d0, r4, r5
 800a438:	e742      	b.n	800a2c0 <atan+0x40>
 800a43a:	ed9f 0b55 	vldr	d0, [pc, #340]	; 800a590 <atan+0x310>
 800a43e:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
 800a442:	f000 f8bd 	bl	800a5c0 <fabs>
 800a446:	4b5a      	ldr	r3, [pc, #360]	; (800a5b0 <atan+0x330>)
 800a448:	429e      	cmp	r6, r3
 800a44a:	ec55 4b10 	vmov	r4, r5, d0
 800a44e:	dc2b      	bgt.n	800a4a8 <atan+0x228>
 800a450:	f5a3 2350 	sub.w	r3, r3, #851968	; 0xd0000
 800a454:	429e      	cmp	r6, r3
 800a456:	dc56      	bgt.n	800a506 <atan+0x286>
 800a458:	ee10 2a10 	vmov	r2, s0
 800a45c:	462b      	mov	r3, r5
 800a45e:	ee10 0a10 	vmov	r0, s0
 800a462:	4629      	mov	r1, r5
 800a464:	f7f5 ff1a 	bl	800029c <__adddf3>
 800a468:	4b50      	ldr	r3, [pc, #320]	; (800a5ac <atan+0x32c>)
 800a46a:	2200      	movs	r2, #0
 800a46c:	f7f5 ff14 	bl	8000298 <__aeabi_dsub>
 800a470:	4602      	mov	r2, r0
 800a472:	460b      	mov	r3, r1
 800a474:	4620      	mov	r0, r4
 800a476:	4629      	mov	r1, r5
 800a478:	4614      	mov	r4, r2
 800a47a:	461d      	mov	r5, r3
 800a47c:	f04f 0b00 	mov.w	fp, #0
 800a480:	2200      	movs	r2, #0
 800a482:	f04f 4380 	mov.w	r3, #1073741824	; 0x40000000
 800a486:	e027      	b.n	800a4d8 <atan+0x258>
 800a488:	f7f5 ff08 	bl	800029c <__adddf3>
 800a48c:	4622      	mov	r2, r4
 800a48e:	462b      	mov	r3, r5
 800a490:	f7f6 f8ba 	bl	8000608 <__aeabi_dmul>
 800a494:	4602      	mov	r2, r0
 800a496:	460b      	mov	r3, r1
 800a498:	4620      	mov	r0, r4
 800a49a:	4629      	mov	r1, r5
 800a49c:	f7f5 fefc 	bl	8000298 <__aeabi_dsub>
 800a4a0:	ec41 0b10 	vmov	d0, r0, r1
 800a4a4:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
 800a4a8:	4b42      	ldr	r3, [pc, #264]	; (800a5b4 <atan+0x334>)
 800a4aa:	429e      	cmp	r6, r3
 800a4ac:	da1f      	bge.n	800a4ee <atan+0x26e>
 800a4ae:	4b42      	ldr	r3, [pc, #264]	; (800a5b8 <atan+0x338>)
 800a4b0:	2200      	movs	r2, #0
 800a4b2:	4629      	mov	r1, r5
 800a4b4:	ee10 0a10 	vmov	r0, s0
 800a4b8:	f7f5 feee 	bl	8000298 <__aeabi_dsub>
 800a4bc:	4602      	mov	r2, r0
 800a4be:	460b      	mov	r3, r1
 800a4c0:	4620      	mov	r0, r4
 800a4c2:	4629      	mov	r1, r5
 800a4c4:	4614      	mov	r4, r2
 800a4c6:	461d      	mov	r5, r3
 800a4c8:	2200      	movs	r2, #0
 800a4ca:	4b3b      	ldr	r3, [pc, #236]	; (800a5b8 <atan+0x338>)
 800a4cc:	f04f 0b02 	mov.w	fp, #2
 800a4d0:	f7f6 f89a 	bl	8000608 <__aeabi_dmul>
 800a4d4:	4b35      	ldr	r3, [pc, #212]	; (800a5ac <atan+0x32c>)
 800a4d6:	2200      	movs	r2, #0
 800a4d8:	f7f5 fee0 	bl	800029c <__adddf3>
 800a4dc:	4602      	mov	r2, r0
 800a4de:	460b      	mov	r3, r1
 800a4e0:	4620      	mov	r0, r4
 800a4e2:	4629      	mov	r1, r5
 800a4e4:	f7f6 f9ba 	bl	800085c <__aeabi_ddiv>
 800a4e8:	4604      	mov	r4, r0
 800a4ea:	460d      	mov	r5, r1
 800a4ec:	e6f5      	b.n	800a2da <atan+0x5a>
 800a4ee:	462b      	mov	r3, r5
 800a4f0:	4932      	ldr	r1, [pc, #200]	; (800a5bc <atan+0x33c>)
 800a4f2:	ee10 2a10 	vmov	r2, s0
 800a4f6:	2000      	movs	r0, #0
 800a4f8:	f7f6 f9b0 	bl	800085c <__aeabi_ddiv>
 800a4fc:	f04f 0b03 	mov.w	fp, #3
 800a500:	4604      	mov	r4, r0
 800a502:	460d      	mov	r5, r1
 800a504:	e6e9      	b.n	800a2da <atan+0x5a>
 800a506:	4b29      	ldr	r3, [pc, #164]	; (800a5ac <atan+0x32c>)
 800a508:	2200      	movs	r2, #0
 800a50a:	4629      	mov	r1, r5
 800a50c:	ee10 0a10 	vmov	r0, s0
 800a510:	f7f5 fec2 	bl	8000298 <__aeabi_dsub>
 800a514:	4602      	mov	r2, r0
 800a516:	460b      	mov	r3, r1
 800a518:	4620      	mov	r0, r4
 800a51a:	4629      	mov	r1, r5
 800a51c:	f04f 0b01 	mov.w	fp, #1
 800a520:	4614      	mov	r4, r2
 800a522:	461d      	mov	r5, r3
 800a524:	e7d6      	b.n	800a4d4 <atan+0x254>
 800a526:	bf00      	nop
 800a528:	54442d18 	.word	0x54442d18
 800a52c:	3ff921fb 	.word	0x3ff921fb
 800a530:	e322da11 	.word	0xe322da11
 800a534:	3f90ad3a 	.word	0x3f90ad3a
 800a538:	24760deb 	.word	0x24760deb
 800a53c:	3fa97b4b 	.word	0x3fa97b4b
 800a540:	a0d03d51 	.word	0xa0d03d51
 800a544:	3fb10d66 	.word	0x3fb10d66
 800a548:	c54c206e 	.word	0xc54c206e
 800a54c:	3fb745cd 	.word	0x3fb745cd
 800a550:	920083ff 	.word	0x920083ff
 800a554:	3fc24924 	.word	0x3fc24924
 800a558:	5555550d 	.word	0x5555550d
 800a55c:	3fd55555 	.word	0x3fd55555
 800a560:	2c6a6c2f 	.word	0x2c6a6c2f
 800a564:	bfa2b444 	.word	0xbfa2b444
 800a568:	52defd9a 	.word	0x52defd9a
 800a56c:	3fadde2d 	.word	0x3fadde2d
 800a570:	af749a6d 	.word	0xaf749a6d
 800a574:	3fb3b0f2 	.word	0x3fb3b0f2
 800a578:	fe231671 	.word	0xfe231671
 800a57c:	3fbc71c6 	.word	0x3fbc71c6
 800a580:	9998ebc4 	.word	0x9998ebc4
 800a584:	3fc99999 	.word	0x3fc99999
 800a588:	8800759c 	.word	0x8800759c
 800a58c:	7e37e43c 	.word	0x7e37e43c
 800a590:	54442d18 	.word	0x54442d18
 800a594:	bff921fb 	.word	0xbff921fb
 800a598:	440fffff 	.word	0x440fffff
 800a59c:	7ff00000 	.word	0x7ff00000
 800a5a0:	3fdbffff 	.word	0x3fdbffff
 800a5a4:	0800ae00 	.word	0x0800ae00
 800a5a8:	0800ae20 	.word	0x0800ae20
 800a5ac:	3ff00000 	.word	0x3ff00000
 800a5b0:	3ff2ffff 	.word	0x3ff2ffff
 800a5b4:	40038000 	.word	0x40038000
 800a5b8:	3ff80000 	.word	0x3ff80000
 800a5bc:	bff00000 	.word	0xbff00000

0800a5c0 <fabs>:
 800a5c0:	ec51 0b10 	vmov	r0, r1, d0
 800a5c4:	ee10 2a10 	vmov	r2, s0
 800a5c8:	f021 4300 	bic.w	r3, r1, #2147483648	; 0x80000000
 800a5cc:	ec43 2b10 	vmov	d0, r2, r3
 800a5d0:	4770      	bx	lr
 800a5d2:	bf00      	nop

0800a5d4 <_close>:
 800a5d4:	4b02      	ldr	r3, [pc, #8]	; (800a5e0 <_close+0xc>)
 800a5d6:	2258      	movs	r2, #88	; 0x58
 800a5d8:	601a      	str	r2, [r3, #0]
 800a5da:	f04f 30ff 	mov.w	r0, #4294967295
 800a5de:	4770      	bx	lr
 800a5e0:	200008a8 	.word	0x200008a8

0800a5e4 <_fstat>:
 800a5e4:	4b02      	ldr	r3, [pc, #8]	; (800a5f0 <_fstat+0xc>)
 800a5e6:	2258      	movs	r2, #88	; 0x58
 800a5e8:	601a      	str	r2, [r3, #0]
 800a5ea:	f04f 30ff 	mov.w	r0, #4294967295
 800a5ee:	4770      	bx	lr
 800a5f0:	200008a8 	.word	0x200008a8

0800a5f4 <_getpid>:
 800a5f4:	4b02      	ldr	r3, [pc, #8]	; (800a600 <_getpid+0xc>)
 800a5f6:	2258      	movs	r2, #88	; 0x58
 800a5f8:	601a      	str	r2, [r3, #0]
 800a5fa:	f04f 30ff 	mov.w	r0, #4294967295
 800a5fe:	4770      	bx	lr
 800a600:	200008a8 	.word	0x200008a8

0800a604 <_isatty>:
 800a604:	4b02      	ldr	r3, [pc, #8]	; (800a610 <_isatty+0xc>)
 800a606:	2258      	movs	r2, #88	; 0x58
 800a608:	601a      	str	r2, [r3, #0]
 800a60a:	2000      	movs	r0, #0
 800a60c:	4770      	bx	lr
 800a60e:	bf00      	nop
 800a610:	200008a8 	.word	0x200008a8

0800a614 <_kill>:
 800a614:	4b02      	ldr	r3, [pc, #8]	; (800a620 <_kill+0xc>)
 800a616:	2258      	movs	r2, #88	; 0x58
 800a618:	601a      	str	r2, [r3, #0]
 800a61a:	f04f 30ff 	mov.w	r0, #4294967295
 800a61e:	4770      	bx	lr
 800a620:	200008a8 	.word	0x200008a8

0800a624 <_lseek>:
 800a624:	4b02      	ldr	r3, [pc, #8]	; (800a630 <_lseek+0xc>)
 800a626:	2258      	movs	r2, #88	; 0x58
 800a628:	601a      	str	r2, [r3, #0]
 800a62a:	f04f 30ff 	mov.w	r0, #4294967295
 800a62e:	4770      	bx	lr
 800a630:	200008a8 	.word	0x200008a8

0800a634 <_read>:
 800a634:	4b02      	ldr	r3, [pc, #8]	; (800a640 <_read+0xc>)
 800a636:	2258      	movs	r2, #88	; 0x58
 800a638:	601a      	str	r2, [r3, #0]
 800a63a:	f04f 30ff 	mov.w	r0, #4294967295
 800a63e:	4770      	bx	lr
 800a640:	200008a8 	.word	0x200008a8

0800a644 <_sbrk>:
 800a644:	4a04      	ldr	r2, [pc, #16]	; (800a658 <_sbrk+0x14>)
 800a646:	4905      	ldr	r1, [pc, #20]	; (800a65c <_sbrk+0x18>)
 800a648:	6813      	ldr	r3, [r2, #0]
 800a64a:	2b00      	cmp	r3, #0
 800a64c:	bf08      	it	eq
 800a64e:	460b      	moveq	r3, r1
 800a650:	4418      	add	r0, r3
 800a652:	6010      	str	r0, [r2, #0]
 800a654:	4618      	mov	r0, r3
 800a656:	4770      	bx	lr
 800a658:	200008b0 	.word	0x200008b0
 800a65c:	200008b8 	.word	0x200008b8

0800a660 <_write>:
 800a660:	4b02      	ldr	r3, [pc, #8]	; (800a66c <_write+0xc>)
 800a662:	2258      	movs	r2, #88	; 0x58
 800a664:	601a      	str	r2, [r3, #0]
 800a666:	f04f 30ff 	mov.w	r0, #4294967295
 800a66a:	4770      	bx	lr
 800a66c:	200008a8 	.word	0x200008a8

0800a670 <_exit>:
 800a670:	e7fe      	b.n	800a670 <_exit>
 800a672:	bf00      	nop

0800a674 <__errno>:
 800a674:	4b01      	ldr	r3, [pc, #4]	; (800a67c <__errno+0x8>)
 800a676:	6818      	ldr	r0, [r3, #0]
 800a678:	4770      	bx	lr
 800a67a:	bf00      	nop
 800a67c:	20000050 	.word	0x20000050

0800a680 <_init>:
 800a680:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 800a682:	bf00      	nop
 800a684:	bcf8      	pop	{r3, r4, r5, r6, r7}
 800a686:	bc08      	pop	{r3}
 800a688:	469e      	mov	lr, r3
 800a68a:	4770      	bx	lr

0800a68c <_fini>:
 800a68c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 800a68e:	bf00      	nop
 800a690:	bcf8      	pop	{r3, r4, r5, r6, r7}
 800a692:	bc08      	pop	{r3}
 800a694:	469e      	mov	lr, r3
 800a696:	4770      	bx	lr
