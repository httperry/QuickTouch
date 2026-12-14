
/home/httperry/QuickTouch/kdk_extracted/AppleA7IOP_arm64e:	file format mach-o arm64

Disassembly of section __TEXT_EXEC,__text:

0000000000004000 <__ZN10AppleA7IOP9MetaClassC1Ev>:
    4000:      	bti	c
    4004:      	pacibsp
    4008:      	stp	x29, x30, [sp, #-0x10]!
    400c:      	mov	x29, sp
    4010:      	adrp	x1, 0x0 <_vsnprintf>
    4014:      	add	x1, x1, #0x5d8
    4018:      	adrp	x2, 0xc000 <_kmod_info>
    401c:      	add	x2, x2, #0x150
    4020:      	mov	w3, #0x188              ; =392
    4024:      	bl	0xaa3c <_vsnprintf+0xaa3c>
    4028:      	adrp	x16, 0x10000 <_vsnprintf+0x10000>
    402c:      	add	x16, x16, #0xad0
    4030:      	add	x16, x16, #0x10
    4034:      	mov	x17, x0
    4038:      	movk	x17, #0xcda1, lsl #48
    403c:      	pacda	x16, x17
    4040:      	str	x16, [x0]
    4044:      	ldp	x29, x30, [sp], #0x10
    4048:      	retab

000000000000404c <__ZN10AppleA7IOP9MetaClassD1Ev>:
    404c:      	bti	c
    4050:      	b	0xaa4c <_vsnprintf+0xaa4c>

0000000000004054 <__ZN10AppleA7IOPC2EPK11OSMetaClass>:
    4054:      	bti	c
    4058:      	pacibsp
    405c:      	stp	x29, x30, [sp, #-0x10]!
    4060:      	mov	x29, sp
    4064:      	bl	0x8f34 <__ZN8AppleIOPC2EPK11OSMetaClass>
    4068:      	adrp	x16, 0x10000 <_vsnprintf+0x10000>
    406c:      	add	x16, x16, #0x50
    4070:      	add	x16, x16, #0x10
    4074:      	mov	x17, x0
    4078:      	movk	x17, #0xcda1, lsl #48
    407c:      	pacda	x16, x17
    4080:      	str	x16, [x0]
    4084:      	mov	w8, #0x1                ; =1
    4088:      	strb	w8, [x0, #0x109]
    408c:      	strb	wzr, [x0, #0x134]
    4090:      	str	xzr, [x0, #0x160]
    4094:      	str	wzr, [x0, #0x168]
    4098:      	ldp	x29, x30, [sp], #0x10
    409c:      	retab

00000000000040a0 <__ZN10AppleA7IOPD2Ev>:
    40a0:      	bti	c
    40a4:      	b	0x8f74 <__ZN8AppleIOPD2Ev>

00000000000040a8 <__ZNK10AppleA7IOP12getMetaClassEv>:
    40a8:      	bti	c
    40ac:      	adrp	x0, 0xc000 <_kmod_info>
    40b0:      	add	x0, x0, #0xd8
    40b4:      	ret

00000000000040b8 <__ZN10AppleA7IOP9MetaClassC2Ev>:
    40b8:      	bti	c
    40bc:      	pacibsp
    40c0:      	stp	x29, x30, [sp, #-0x10]!
    40c4:      	mov	x29, sp
    40c8:      	adrp	x1, 0x0 <_vsnprintf>
    40cc:      	add	x1, x1, #0x5d8
    40d0:      	adrp	x2, 0xc000 <_kmod_info>
    40d4:      	add	x2, x2, #0x150
    40d8:      	mov	w3, #0x188              ; =392
    40dc:      	bl	0xaa3c <_vsnprintf+0xaa3c>
    40e0:      	adrp	x16, 0x10000 <_vsnprintf+0x10000>
    40e4:      	add	x16, x16, #0xad0
    40e8:      	add	x16, x16, #0x10
    40ec:      	mov	x17, x0
    40f0:      	movk	x17, #0xcda1, lsl #48
    40f4:      	pacda	x16, x17
    40f8:      	str	x16, [x0]
    40fc:      	ldp	x29, x30, [sp], #0x10
    4100:      	retab

0000000000004104 <__ZNK10AppleA7IOP9MetaClass5allocEv>:
    4104:      	bti	c
    4108:      	mov	x0, #0x0                ; =0
    410c:      	ret

0000000000004110 <__ZN10AppleA7IOPnwEm>:
    4110:      	bti	c
    4114:      	mov	x1, x0
    4118:      	adrp	x0, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    411c:      	add	x0, x0, #0xba0
    4120:      	b	0xa9cc <_vsnprintf+0xa9cc>

0000000000004124 <__ZN10AppleA7IOPdlEPvm>:
    4124:      	bti	c
    4128:      	mov	x2, x1
    412c:      	mov	x1, x0
    4130:      	adrp	x0, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    4134:      	add	x0, x0, #0xba0
    4138:      	b	0xa9bc <_vsnprintf+0xa9bc>

000000000000413c <__ZN10AppleA7IOP5startEP9IOService>:
    413c:      	bti	c
    4140:      	pacibsp
    4144:      	sub	sp, sp, #0x50
    4148:      	stp	x24, x23, [sp, #0x10]
    414c:      	stp	x22, x21, [sp, #0x20]
    4150:      	stp	x20, x19, [sp, #0x30]
    4154:      	stp	x29, x30, [sp, #0x40]
    4158:      	add	x29, sp, #0x40
    415c:      	mov	x19, x1
    4160:      	mov	x20, x0
    4164:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    4168:      	add	x8, x8, #0x110
    416c:      	add	x9, x8, #0x600
    4170:      	ldr	x8, [x8, #0x600]
    4174:      	mov	x17, x9
    4178:      	movk	x17, #0x3c68, lsl #48
    417c:      	blraa	x8, x17
    4180:      	mov	x21, x0
    4184:      	cbz	w0, 0x4b08 <__ZN10AppleA7IOP5startEP9IOService+0x9cc>
    4188:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    418c:      	ldr	x8, [x8, #0xe40]
    4190:      	ldr	x1, [x8]
    4194:      	mov	x0, x19
    4198:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    419c:      	str	x0, [x20, #0xf8]
    41a0:      	cbz	x0, 0x4b28 <__ZN10AppleA7IOP5startEP9IOService+0x9ec>
    41a4:      	ldr	x16, [x0]
    41a8:      	mov	x17, x0
    41ac:      	movk	x17, #0xcda1, lsl #48
    41b0:      	autda	x16, x17
    41b4:      	mov	x17, #0x2d8             ; =728
    41b8:      	add	x16, x16, x17
    41bc:      	ldr	x8, [x16]
    41c0:      	adrp	x1, 0x0 <_vsnprintf>
    41c4:      	add	x1, x1, #0x742
    41c8:      	movk	x16, #0x37a5, lsl #48
    41cc:      	blraa	x8, x16
    41d0:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    41d4:      	ldr	x8, [x8, #0xe48]
    41d8:      	ldr	x22, [x8]
    41dc:      	mov	x1, x22
    41e0:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    41e4:      	cbz	x0, 0x4248 <__ZN10AppleA7IOP5startEP9IOService+0x10c>
    41e8:      	mov	x23, x0
    41ec:      	ldr	x16, [x0]
    41f0:      	mov	x17, x0
    41f4:      	movk	x17, #0xcda1, lsl #48
    41f8:      	autda	x16, x17
    41fc:      	mov	x17, #0x160             ; =352
    4200:      	add	x16, x16, x17
    4204:      	ldr	x8, [x16]
    4208:      	movk	x16, #0xbb9b, lsl #48
    420c:      	blraa	x8, x16
    4210:      	cmp	w0, #0x3
    4214:      	b.ls	0x4b38 <__ZN10AppleA7IOP5startEP9IOService+0x9fc>
    4218:      	mov	x8, x23
    421c:      	movk	x8, #0xcda1, lsl #48
    4220:      	ldr	x16, [x23]
    4224:      	autda	x16, x8
    4228:      	mov	x17, #0x198             ; =408
    422c:      	add	x16, x16, x17
    4230:      	ldr	x8, [x16]
    4234:      	mov	x0, x23
    4238:      	movk	x16, #0xd240, lsl #48
    423c:      	blraa	x8, x16
    4240:      	mov	x2, x0
    4244:      	b	0x4250 <__ZN10AppleA7IOP5startEP9IOService+0x114>
    4248:      	adrp	x2, 0x0 <_vsnprintf>
    424c:      	add	x2, x2, #0x762
    4250:      	str	x2, [x20, #0xb0]
    4254:      	ldr	x16, [x20]
    4258:      	mov	x17, x20
    425c:      	movk	x17, #0xcda1, lsl #48
    4260:      	autda	x16, x17
    4264:      	mov	x17, #0x290             ; =656
    4268:      	add	x16, x16, x17
    426c:      	ldr	x8, [x16]
    4270:      	adrp	x1, 0x0 <_vsnprintf>
    4274:      	add	x1, x1, #0x742
    4278:      	mov	x0, x20
    427c:      	movk	x16, #0x1814, lsl #48
    4280:      	blraa	x8, x16
    4284:      	adrp	x1, 0x0 <_vsnprintf>
    4288:      	add	x1, x1, #0x76a
    428c:      	mov	x0, x20
    4290:      	mov	x2, #0x0                ; =0
    4294:      	bl	0x4b4c <__ZN10AppleA7IOP20publishNumberToIORegEPKcy>
    4298:      	mov	x17, x20
    429c:      	ldr	x16, [x20]
    42a0:      	movk	x17, #0xcda1, lsl #48
    42a4:      	autda	x16, x17
    42a8:      	mov	x17, x16
    42ac:      	xpacd	x17
    42b0:      	cmp	x16, x17
    42b4:      	b.eq	0x42bc <__ZN10AppleA7IOP5startEP9IOService+0x180>
    42b8:      	brk	#0xc472
    42bc:      	add	x8, x16, #0x920
    42c0:      	ldr	x9, [x16, #0x920]
    42c4:      	mov	x0, x20
    42c8:      	mov	x17, x8
    42cc:      	movk	x17, #0x5ff7, lsl #48
    42d0:      	blraa	x9, x17
    42d4:      	bl	0xa90c <_vsnprintf+0xa90c>
    42d8:      	str	x0, [x20, #0x140]
    42dc:      	bl	0xa96c <_vsnprintf+0xa96c>
    42e0:      	str	x0, [x20, #0xd0]
    42e4:      	bl	0xa96c <_vsnprintf+0xa96c>
    42e8:      	str	x0, [x20, #0xe0]
    42ec:      	ldr	x8, [x20, #0x140]
    42f0:      	cbz	x8, 0x4b24 <__ZN10AppleA7IOP5startEP9IOService+0x9e8>
    42f4:      	ldr	x8, [x20, #0xd0]
    42f8:      	cbz	x8, 0x4b24 <__ZN10AppleA7IOP5startEP9IOService+0x9e8>
    42fc:      	cbz	x0, 0x4b24 <__ZN10AppleA7IOP5startEP9IOService+0x9e8>
    4300:      	mov	x24, x20
    4304:      	movk	x24, #0xcda1, lsl #48
    4308:      	ldr	x16, [x20]
    430c:      	autda	x16, x24
    4310:      	mov	x17, #0x928             ; =2344
    4314:      	add	x16, x16, x17
    4318:      	ldr	x8, [x16]
    431c:      	mov	x0, x20
    4320:      	movk	x16, #0xc746, lsl #48
    4324:      	blraa	x8, x16
    4328:      	mov	x1, x0
    432c:      	ldr	x2, [x20, #0xb0]
    4330:      	add	x0, x20, #0x90
    4334:      	mov	w3, #0x80               ; =128
    4338:      	bl	0x921c <__ZN18AppleIOPMailboxLog4initEjPKcj>
    433c:      	ldr	x0, [x20, #0xf8]
    4340:      	mov	x17, x0
    4344:      	ldr	x16, [x0]
    4348:      	movk	x17, #0xcda1, lsl #48
    434c:      	autda	x16, x17
    4350:      	mov	x17, x16
    4354:      	xpacd	x17
    4358:      	cmp	x16, x17
    435c:      	b.eq	0x4364 <__ZN10AppleA7IOP5startEP9IOService+0x228>
    4360:      	brk	#0xc472
    4364:      	add	x8, x16, #0x710
    4368:      	ldr	x9, [x16, #0x710]
    436c:      	mov	w1, #0x0                ; =0
    4370:      	mov	w2, #0x0                ; =0
    4374:      	mov	x17, x8
    4378:      	movk	x17, #0xd52d, lsl #48
    437c:      	blraa	x9, x17
    4380:      	str	x0, [x20, #0x170]
    4384:      	cbz	x0, 0x4b2c <__ZN10AppleA7IOP5startEP9IOService+0x9f0>
    4388:      	ldr	x16, [x0]
    438c:      	mov	x17, x0
    4390:      	movk	x17, #0xcda1, lsl #48
    4394:      	autda	x16, x17
    4398:      	mov	x17, #0x138             ; =312
    439c:      	add	x16, x16, x17
    43a0:      	ldr	x8, [x16]
    43a4:      	movk	x16, #0x34f6, lsl #48
    43a8:      	blraa	x8, x16
    43ac:      	str	x0, [x20, #0x100]
    43b0:      	cbz	x0, 0x4b30 <__ZN10AppleA7IOP5startEP9IOService+0x9f4>
    43b4:      	ldr	x0, [x20, #0xf8]
    43b8:      	adrp	x1, 0x0 <_vsnprintf>
    43bc:      	add	x1, x1, #0x7fe
    43c0:      	bl	0xaa9c <_vsnprintf+0xaa9c>
    43c4:      	str	x0, [x20, #0x110]
    43c8:      	strb	wzr, [x20, #0x120]
    43cc:      	ldr	x0, [x20, #0xf8]
    43d0:      	ldr	x16, [x0]
    43d4:      	mov	x17, x0
    43d8:      	movk	x17, #0xcda1, lsl #48
    43dc:      	autda	x16, x17
    43e0:      	mov	x17, x16
    43e4:      	xpacd	x17
    43e8:      	cmp	x16, x17
    43ec:      	b.eq	0x43f4 <__ZN10AppleA7IOP5startEP9IOService+0x2b8>
    43f0:      	brk	#0xc472
    43f4:      	add	x8, x16, #0x2d8
    43f8:      	ldr	x9, [x16, #0x2d8]
    43fc:      	adrp	x1, 0x0 <_vsnprintf>
    4400:      	add	x1, x1, #0x814
    4404:      	mov	x17, x8
    4408:      	movk	x17, #0x37a5, lsl #48
    440c:      	blraa	x9, x17
    4410:      	cbz	x0, 0x4480 <__ZN10AppleA7IOP5startEP9IOService+0x344>
    4414:      	mov	w8, #0x1                ; =1
    4418:      	strb	w8, [x20, #0x120]
    441c:      	ldr	x0, [x20, #0xf8]
    4420:      	ldr	x16, [x0]
    4424:      	mov	x17, x0
    4428:      	movk	x17, #0xcda1, lsl #48
    442c:      	autda	x16, x17
    4430:      	mov	x17, #0x710             ; =1808
    4434:      	add	x16, x16, x17
    4438:      	ldr	x8, [x16]
    443c:      	mov	w1, #0x2                ; =2
    4440:      	mov	w2, #0x0                ; =0
    4444:      	movk	x16, #0xd52d, lsl #48
    4448:      	blraa	x8, x16
    444c:      	str	x0, [x20, #0x178]
    4450:      	cbz	x0, 0x4b3c <__ZN10AppleA7IOP5startEP9IOService+0xa00>
    4454:      	ldr	x16, [x0]
    4458:      	mov	x17, x0
    445c:      	movk	x17, #0xcda1, lsl #48
    4460:      	autda	x16, x17
    4464:      	mov	x17, #0x138             ; =312
    4468:      	add	x16, x16, x17
    446c:      	ldr	x8, [x16]
    4470:      	movk	x16, #0x34f6, lsl #48
    4474:      	blraa	x8, x16
    4478:      	str	x0, [x20, #0x118]
    447c:      	cbz	x0, 0x4b40 <__ZN10AppleA7IOP5startEP9IOService+0xa04>
    4480:      	ldr	x0, [x20, #0xf8]
    4484:      	ldr	x16, [x0]
    4488:      	mov	x17, x0
    448c:      	movk	x17, #0xcda1, lsl #48
    4490:      	autda	x16, x17
    4494:      	mov	x17, #0x2d8             ; =728
    4498:      	add	x16, x16, x17
    449c:      	ldr	x8, [x16]
    44a0:      	adrp	x1, 0x0 <_vsnprintf>
    44a4:      	add	x1, x1, #0x857
    44a8:      	movk	x16, #0x37a5, lsl #48
    44ac:      	blraa	x8, x16
    44b0:      	mov	x1, x22
    44b4:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    44b8:      	str	x0, [x20, #0x128]
    44bc:      	strb	wzr, [x20, #0x130]
    44c0:      	strb	wzr, [x20, #0x121]
    44c4:      	ldr	x0, [x20, #0xf8]
    44c8:      	ldr	x16, [x0]
    44cc:      	mov	x17, x0
    44d0:      	movk	x17, #0xcda1, lsl #48
    44d4:      	autda	x16, x17
    44d8:      	mov	x17, x16
    44dc:      	xpacd	x17
    44e0:      	cmp	x16, x17
    44e4:      	b.eq	0x44ec <__ZN10AppleA7IOP5startEP9IOService+0x3b0>
    44e8:      	brk	#0xc472
    44ec:      	add	x8, x16, #0x2d8
    44f0:      	ldr	x9, [x16, #0x2d8]
    44f4:      	adrp	x1, 0x0 <_vsnprintf>
    44f8:      	add	x1, x1, #0x866
    44fc:      	mov	x17, x8
    4500:      	movk	x17, #0x37a5, lsl #48
    4504:      	blraa	x9, x17
    4508:      	cbz	x0, 0x4518 <__ZN10AppleA7IOP5startEP9IOService+0x3dc>
    450c:      	mov	w8, #0x1                ; =1
    4510:      	strb	w8, [x20, #0x121]
    4514:      	b	0x479c <__ZN10AppleA7IOP5startEP9IOService+0x660>
    4518:      	ldrb	w8, [x20, #0x121]
    451c:      	tbnz	w8, #0x0, 0x479c <__ZN10AppleA7IOP5startEP9IOService+0x660>
    4520:      	ldr	x16, [x20]
    4524:      	autda	x16, x24
    4528:      	mov	x17, #0x9b8             ; =2488
    452c:      	add	x16, x16, x17
    4530:      	ldr	x8, [x16]
    4534:      	mov	x17, x16
    4538:      	mov	x16, x8
    453c:      	movk	x17, #0x6754, lsl #48
    4540:      	autia	x16, x17
    4544:      	mov	x17, x16
    4548:      	xpaci	x17
    454c:      	cmp	x16, x17
    4550:      	b.eq	0x4558 <__ZN10AppleA7IOP5startEP9IOService+0x41c>
    4554:      	brk	#0xc470
    4558:      	mov	x17, #0xe4fe            ; =58622
    455c:      	pacia	x16, x17
    4560:      	mov	x23, x16
    4564:      	cbnz	x16, 0x45c0 <__ZN10AppleA7IOP5startEP9IOService+0x484>
    4568:      	adrp	x16, 0x4000 <__ZN10AppleA7IOP9MetaClassC1Ev>
    456c:      	add	x16, x16, #0xc18
    4570:      	mov	x17, #0xa83d            ; =43069
    4574:      	pacia	x16, x17
    4578:      	mov	x1, x16
    457c:      	mov	x0, x20
    4580:      	mov	x2, #0x0                ; =0
    4584:      	bl	0xaa8c <_vsnprintf+0xaa8c>
    4588:      	cbz	x0, 0x45bc <__ZN10AppleA7IOP5startEP9IOService+0x480>
    458c:      	mov	x16, x0
    4590:      	mov	x17, #0x4a27            ; =18983
    4594:      	autia	x16, x17
    4598:      	mov	x17, x16
    459c:      	xpaci	x17
    45a0:      	cmp	x16, x17
    45a4:      	b.eq	0x45ac <__ZN10AppleA7IOP5startEP9IOService+0x470>
    45a8:      	brk	#0xc470
    45ac:      	mov	x17, #0xe4fe            ; =58622
    45b0:      	pacia	x16, x17
    45b4:      	mov	x23, x16
    45b8:      	b	0x45c0 <__ZN10AppleA7IOP5startEP9IOService+0x484>
    45bc:      	mov	x23, #0x0               ; =0
    45c0:      	ldr	x16, [x20]
    45c4:      	autda	x16, x24
    45c8:      	mov	x17, #0xa50             ; =2640
    45cc:      	add	x16, x16, x17
    45d0:      	ldr	x8, [x16]
    45d4:      	mov	x0, x20
    45d8:      	movk	x16, #0xb065, lsl #48
    45dc:      	blraa	x8, x16
    45e0:      	mov	x4, x0
    45e4:      	mov	x0, x20
    45e8:      	mov	x1, #0x0                ; =0
    45ec:      	mov	x2, x23
    45f0:      	mov	x3, x19
    45f4:      	bl	0xaaac <_vsnprintf+0xaaac>
    45f8:      	str	x0, [x20, #0x180]
    45fc:      	cbz	x0, 0x4b44 <__ZN10AppleA7IOP5startEP9IOService+0xa08>
    4600:      	ldr	x16, [x20]
    4604:      	autda	x16, x24
    4608:      	mov	x17, #0x9b0             ; =2480
    460c:      	add	x16, x16, x17
    4610:      	ldr	x8, [x16]
    4614:      	mov	x17, x16
    4618:      	mov	x16, x8
    461c:      	movk	x17, #0x1ebf, lsl #48
    4620:      	autia	x16, x17
    4624:      	mov	x17, x16
    4628:      	xpaci	x17
    462c:      	cmp	x16, x17
    4630:      	b.eq	0x4638 <__ZN10AppleA7IOP5startEP9IOService+0x4fc>
    4634:      	brk	#0xc470
    4638:      	mov	x17, #0xe4fe            ; =58622
    463c:      	pacia	x16, x17
    4640:      	mov	x23, x16
    4644:      	cbnz	x16, 0x46a0 <__ZN10AppleA7IOP5startEP9IOService+0x564>
    4648:      	adrp	x16, 0x4000 <__ZN10AppleA7IOP9MetaClassC1Ev>
    464c:      	add	x16, x16, #0xc4c
    4650:      	mov	x17, #0xa83d            ; =43069
    4654:      	pacia	x16, x17
    4658:      	mov	x1, x16
    465c:      	mov	x0, x20
    4660:      	mov	x2, #0x0                ; =0
    4664:      	bl	0xaa8c <_vsnprintf+0xaa8c>
    4668:      	cbz	x0, 0x469c <__ZN10AppleA7IOP5startEP9IOService+0x560>
    466c:      	mov	x16, x0
    4670:      	mov	x17, #0x4a27            ; =18983
    4674:      	autia	x16, x17
    4678:      	mov	x17, x16
    467c:      	xpaci	x17
    4680:      	cmp	x16, x17
    4684:      	b.eq	0x468c <__ZN10AppleA7IOP5startEP9IOService+0x550>
    4688:      	brk	#0xc470
    468c:      	mov	x17, #0xe4fe            ; =58622
    4690:      	pacia	x16, x17
    4694:      	mov	x23, x16
    4698:      	b	0x46a0 <__ZN10AppleA7IOP5startEP9IOService+0x564>
    469c:      	mov	x23, #0x0               ; =0
    46a0:      	ldr	x16, [x20]
    46a4:      	autda	x16, x24
    46a8:      	mov	x17, #0xa48             ; =2632
    46ac:      	add	x16, x16, x17
    46b0:      	ldr	x8, [x16]
    46b4:      	mov	x0, x20
    46b8:      	movk	x16, #0x544, lsl #48
    46bc:      	blraa	x8, x16
    46c0:      	mov	x4, x0
    46c4:      	mov	x0, x20
    46c8:      	mov	x1, #0x0                ; =0
    46cc:      	mov	x2, x23
    46d0:      	mov	x3, x19
    46d4:      	bl	0xaaac <_vsnprintf+0xaaac>
    46d8:      	str	x0, [x20, #0xf0]
    46dc:      	cbz	x0, 0x4b48 <__ZN10AppleA7IOP5startEP9IOService+0xa0c>
    46e0:      	ldr	x16, [x20]
    46e4:      	autda	x16, x24
    46e8:      	mov	x17, #0x6b8             ; =1720
    46ec:      	add	x16, x16, x17
    46f0:      	ldr	x8, [x16]
    46f4:      	mov	x0, x20
    46f8:      	movk	x16, #0x638e, lsl #48
    46fc:      	blraa	x8, x16
    4700:      	ldr	x1, [x20, #0x180]
    4704:      	ldr	x16, [x0]
    4708:      	mov	x17, x0
    470c:      	movk	x17, #0xcda1, lsl #48
    4710:      	autda	x16, x17
    4714:      	mov	x17, #0x160             ; =352
    4718:      	add	x16, x16, x17
    471c:      	ldr	x8, [x16]
    4720:      	movk	x16, #0x11e8, lsl #48
    4724:      	blraa	x8, x16
    4728:      	mov	x17, x24
    472c:      	ldr	x16, [x20]
    4730:      	autda	x16, x17
    4734:      	mov	x17, x16
    4738:      	xpacd	x17
    473c:      	cmp	x16, x17
    4740:      	b.eq	0x4748 <__ZN10AppleA7IOP5startEP9IOService+0x60c>
    4744:      	brk	#0xc472
    4748:      	add	x8, x16, #0x6b8
    474c:      	ldr	x9, [x16, #0x6b8]
    4750:      	mov	x0, x20
    4754:      	mov	x17, x8
    4758:      	movk	x17, #0x638e, lsl #48
    475c:      	blraa	x9, x17
    4760:      	mov	x17, x0
    4764:      	ldr	x1, [x20, #0xf0]
    4768:      	ldr	x16, [x0]
    476c:      	movk	x17, #0xcda1, lsl #48
    4770:      	autda	x16, x17
    4774:      	mov	x17, x16
    4778:      	xpacd	x17
    477c:      	cmp	x16, x17
    4780:      	b.eq	0x4788 <__ZN10AppleA7IOP5startEP9IOService+0x64c>
    4784:      	brk	#0xc472
    4788:      	add	x8, x16, #0x160
    478c:      	ldr	x9, [x16, #0x160]
    4790:      	mov	x17, x8
    4794:      	movk	x17, #0x11e8, lsl #48
    4798:      	blraa	x9, x17
    479c:      	ldr	x0, [x20, #0xf8]
    47a0:      	ldr	x16, [x0]
    47a4:      	mov	x17, x0
    47a8:      	movk	x17, #0xcda1, lsl #48
    47ac:      	autda	x16, x17
    47b0:      	mov	x17, #0x2d8             ; =728
    47b4:      	add	x16, x16, x17
    47b8:      	ldr	x8, [x16]
    47bc:      	adrp	x1, 0x0 <_vsnprintf>
    47c0:      	add	x1, x1, #0x8a8
    47c4:      	movk	x16, #0x37a5, lsl #48
    47c8:      	blraa	x8, x16
    47cc:      	mov	x1, x22
    47d0:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    47d4:      	cbz	x0, 0x4804 <__ZN10AppleA7IOP5startEP9IOService+0x6c8>
    47d8:      	ldr	x16, [x0]
    47dc:      	mov	x17, x0
    47e0:      	movk	x17, #0xcda1, lsl #48
    47e4:      	autda	x16, x17
    47e8:      	mov	x17, #0x198             ; =408
    47ec:      	add	x16, x16, x17
    47f0:      	ldr	x8, [x16]
    47f4:      	movk	x16, #0xd240, lsl #48
    47f8:      	blraa	x8, x16
    47fc:      	ldr	w8, [x0]
    4800:      	b	0x4808 <__ZN10AppleA7IOP5startEP9IOService+0x6cc>
    4804:      	mov	w8, #0xa                ; =10
    4808:      	str	w8, [x20, #0x150]
    480c:      	add	x23, x20, #0x14c
    4810:      	adrp	x0, 0x0 <_vsnprintf>
    4814:      	add	x0, x0, #0x8b8
    4818:      	mov	x1, x23
    481c:      	mov	w2, #0x4                ; =4
    4820:      	bl	0xa9dc <_vsnprintf+0xa9dc>
    4824:      	cbz	w0, 0x4848 <__ZN10AppleA7IOP5startEP9IOService+0x70c>
    4828:      	ldr	x8, [x20, #0xb0]
    482c:      	ldr	w9, [x20, #0x14c]
    4830:      	stp	x8, x9, [sp]
    4834:      	adrp	x0, 0x0 <_vsnprintf>
    4838:      	add	x0, x0, #0x8cd
    483c:      	bl	0xab7c <_vsnprintf+0xab7c>
    4840:      	ldr	w8, [x20, #0x14c]
    4844:      	b	0x4850 <__ZN10AppleA7IOP5startEP9IOService+0x714>
    4848:      	mov	w8, #0xa                ; =10
    484c:      	str	w8, [x23]
    4850:      	ldr	w9, [x20, #0x150]
    4854:      	mov	w10, #0xca00            ; =51712
    4858:      	movk	w10, #0x3b9a, lsl #16
    485c:      	udiv	w10, w10, w9
    4860:      	str	w10, [x20, #0x154]
    4864:      	mul	w8, w8, w9
    4868:      	cmp	w8, #0x1
    486c:      	csinc	w8, w8, wzr, hi
    4870:      	str	w8, [x20, #0x158]
    4874:      	strb	wzr, [x20, #0x16c]
    4878:      	ldr	x0, [x20, #0xf8]
    487c:      	ldr	x16, [x0]
    4880:      	mov	x17, x0
    4884:      	movk	x17, #0xcda1, lsl #48
    4888:      	autda	x16, x17
    488c:      	mov	x17, x16
    4890:      	xpacd	x17
    4894:      	cmp	x16, x17
    4898:      	b.eq	0x48a0 <__ZN10AppleA7IOP5startEP9IOService+0x764>
    489c:      	brk	#0xc472
    48a0:      	add	x8, x16, #0x2d8
    48a4:      	ldr	x9, [x16, #0x2d8]
    48a8:      	adrp	x1, 0x0 <_vsnprintf>
    48ac:      	add	x1, x1, #0x8fe
    48b0:      	mov	x17, x8
    48b4:      	movk	x17, #0x37a5, lsl #48
    48b8:      	blraa	x9, x17
    48bc:      	cbz	x0, 0x48c8 <__ZN10AppleA7IOP5startEP9IOService+0x78c>
    48c0:      	mov	w8, #0x1                ; =1
    48c4:      	strb	w8, [x20, #0x16c]
    48c8:      	ldr	x0, [x20, #0xf8]
    48cc:      	ldr	x16, [x0]
    48d0:      	mov	x17, x0
    48d4:      	movk	x17, #0xcda1, lsl #48
    48d8:      	autda	x16, x17
    48dc:      	mov	x17, #0x2d8             ; =728
    48e0:      	add	x16, x16, x17
    48e4:      	ldr	x8, [x16]
    48e8:      	adrp	x1, 0x0 <_vsnprintf>
    48ec:      	add	x1, x1, #0x90c
    48f0:      	movk	x16, #0x37a5, lsl #48
    48f4:      	blraa	x8, x16
    48f8:      	mov	x1, x22
    48fc:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    4900:      	cbz	x0, 0x4978 <__ZN10AppleA7IOP5startEP9IOService+0x83c>
    4904:      	ldr	x16, [x0]
    4908:      	mov	x17, x0
    490c:      	movk	x17, #0xcda1, lsl #48
    4910:      	autda	x16, x17
    4914:      	mov	x17, #0x198             ; =408
    4918:      	add	x16, x16, x17
    491c:      	ldr	x8, [x16]
    4920:      	movk	x16, #0xd240, lsl #48
    4924:      	blraa	x8, x16
    4928:      	mov	x17, x24
    492c:      	ldr	w8, [x0]
    4930:      	cmp	w8, #0x0
    4934:      	cset	w2, ne
    4938:      	str	w8, [x20, #0x168]
    493c:      	ldr	x16, [x20]
    4940:      	autda	x16, x17
    4944:      	mov	x17, x16
    4948:      	xpacd	x17
    494c:      	cmp	x16, x17
    4950:      	b.eq	0x4958 <__ZN10AppleA7IOP5startEP9IOService+0x81c>
    4954:      	brk	#0xc472
    4958:      	add	x8, x16, #0x298
    495c:      	ldr	x9, [x16, #0x298]
    4960:      	adrp	x1, 0x0 <_vsnprintf>
    4964:      	add	x1, x1, #0x917
    4968:      	mov	x0, x20
    496c:      	mov	x17, x8
    4970:      	movk	x17, #0x122e, lsl #48
    4974:      	blraa	x9, x17
    4978:      	strb	wzr, [x20, #0x16d]
    497c:      	ldr	x0, [x20, #0xf8]
    4980:      	ldr	x16, [x0]
    4984:      	mov	x17, x0
    4988:      	movk	x17, #0xcda1, lsl #48
    498c:      	autda	x16, x17
    4990:      	mov	x17, #0x2d8             ; =728
    4994:      	add	x16, x16, x17
    4998:      	ldr	x8, [x16]
    499c:      	adrp	x1, 0x0 <_vsnprintf>
    49a0:      	add	x1, x1, #0x92b
    49a4:      	movk	x16, #0x37a5, lsl #48
    49a8:      	blraa	x8, x16
    49ac:      	cbz	x0, 0x49b8 <__ZN10AppleA7IOP5startEP9IOService+0x87c>
    49b0:      	mov	w8, #0x1                ; =1
    49b4:      	strb	w8, [x20, #0x16d]
    49b8:      	mov	w8, #0x1                ; =1
    49bc:      	strb	w8, [x20, #0x132]
    49c0:      	ldr	x0, [x20, #0xf8]
    49c4:      	ldr	x16, [x0]
    49c8:      	mov	x17, x0
    49cc:      	movk	x17, #0xcda1, lsl #48
    49d0:      	autda	x16, x17
    49d4:      	mov	x17, #0x2d8             ; =728
    49d8:      	add	x16, x16, x17
    49dc:      	ldr	x8, [x16]
    49e0:      	adrp	x1, 0x0 <_vsnprintf>
    49e4:      	add	x1, x1, #0x93f
    49e8:      	movk	x16, #0x37a5, lsl #48
    49ec:      	blraa	x8, x16
    49f0:      	cbz	x0, 0x49f8 <__ZN10AppleA7IOP5startEP9IOService+0x8bc>
    49f4:      	strb	wzr, [x20, #0x132]
    49f8:      	ldr	x0, [x20, #0xf8]
    49fc:      	ldr	x16, [x0]
    4a00:      	mov	x17, x0
    4a04:      	movk	x17, #0xcda1, lsl #48
    4a08:      	autda	x16, x17
    4a0c:      	mov	x17, #0x2d8             ; =728
    4a10:      	add	x16, x16, x17
    4a14:      	ldr	x8, [x16]
    4a18:      	adrp	x1, 0x0 <_vsnprintf>
    4a1c:      	add	x1, x1, #0x951
    4a20:      	movk	x16, #0x37a5, lsl #48
    4a24:      	blraa	x8, x16
    4a28:      	cmp	x0, #0x0
    4a2c:      	cset	w8, ne
    4a30:      	strb	w8, [x20, #0x131]
    4a34:      	cbz	x0, 0x4a4c <__ZN10AppleA7IOP5startEP9IOService+0x910>
    4a38:      	ldr	x8, [x20, #0xb0]
    4a3c:      	str	x8, [sp]
    4a40:      	adrp	x0, 0x0 <_vsnprintf>
    4a44:      	add	x0, x0, #0x96e
    4a48:      	bl	0xab7c <_vsnprintf+0xab7c>
    4a4c:      	ldr	x0, [x20, #0xf8]
    4a50:      	adrp	x1, 0x0 <_vsnprintf>
    4a54:      	add	x1, x1, #0x9e4
    4a58:      	bl	0xaa6c <_vsnprintf+0xaa6c>
    4a5c:      	eor	w8, w0, #0x1
    4a60:      	strb	w8, [x20, #0x133]
    4a64:      	ldr	x0, [x20, #0xf8]
    4a68:      	ldr	x16, [x0]
    4a6c:      	mov	x17, x0
    4a70:      	movk	x17, #0xcda1, lsl #48
    4a74:      	autda	x16, x17
    4a78:      	mov	x17, x16
    4a7c:      	xpacd	x17
    4a80:      	cmp	x16, x17
    4a84:      	b.eq	0x4a8c <__ZN10AppleA7IOP5startEP9IOService+0x950>
    4a88:      	brk	#0xc472
    4a8c:      	add	x8, x16, #0x2d8
    4a90:      	ldr	x9, [x16, #0x2d8]
    4a94:      	adrp	x1, 0x0 <_vsnprintf>
    4a98:      	add	x1, x1, #0x9f7
    4a9c:      	mov	x17, x8
    4aa0:      	movk	x17, #0x37a5, lsl #48
    4aa4:      	blraa	x9, x17
    4aa8:      	cmp	x0, #0x0
    4aac:      	cset	w8, ne
    4ab0:      	strb	w8, [x20, #0x16e]
    4ab4:      	ldr	x0, [x20, #0xf8]
    4ab8:      	bl	0xaabc <_vsnprintf+0xaabc>
    4abc:      	mov	x17, x24
    4ac0:      	str	x0, [x20, #0x138]
    4ac4:      	ldr	x16, [x20]
    4ac8:      	autda	x16, x17
    4acc:      	mov	x17, x16
    4ad0:      	xpacd	x17
    4ad4:      	cmp	x16, x17
    4ad8:      	b.eq	0x4ae0 <__ZN10AppleA7IOP5startEP9IOService+0x9a4>
    4adc:      	brk	#0xc472
    4ae0:      	add	x8, x16, #0x970
    4ae4:      	ldr	x9, [x16, #0x970]
    4ae8:      	mov	x0, x20
    4aec:      	mov	x17, x8
    4af0:      	movk	x17, #0x4a10, lsl #48
    4af4:      	blraa	x9, x17
    4af8:      	tbz	w0, #0x0, 0x4b34 <__ZN10AppleA7IOP5startEP9IOService+0x9f8>
    4afc:      	mov	x0, x20
    4b00:      	mov	x1, x19
    4b04:      	bl	0x4c80 <__ZN10AppleA7IOP13_publishBelowEP15IORegistryEntry>
    4b08:      	mov	x0, x21
    4b0c:      	ldp	x29, x30, [sp, #0x40]
    4b10:      	ldp	x20, x19, [sp, #0x30]
    4b14:      	ldp	x22, x21, [sp, #0x20]
    4b18:      	ldp	x24, x23, [sp, #0x10]
    4b1c:      	add	sp, sp, #0x50
    4b20:      	retab
    4b24:      	bl	0x9f34 <__ZN10AppleA7IOP5startEP9IOService.cold.9>
    4b28:      	bl	0x9f64 <__ZN10AppleA7IOP5startEP9IOService.cold.10>
    4b2c:      	bl	0x9f04 <__ZN10AppleA7IOP5startEP9IOService.cold.8>
    4b30:      	bl	0x9ed4 <__ZN10AppleA7IOP5startEP9IOService.cold.7>
    4b34:      	bl	0x9ea4 <__ZN10AppleA7IOP5startEP9IOService.cold.6>
    4b38:      	bl	0x9db4 <__ZN10AppleA7IOP5startEP9IOService.cold.1>
    4b3c:      	bl	0x9e14 <__ZN10AppleA7IOP5startEP9IOService.cold.3>
    4b40:      	bl	0x9de4 <__ZN10AppleA7IOP5startEP9IOService.cold.2>
    4b44:      	bl	0x9e74 <__ZN10AppleA7IOP5startEP9IOService.cold.5>
    4b48:      	bl	0x9e44 <__ZN10AppleA7IOP5startEP9IOService.cold.4>

0000000000004b4c <__ZN10AppleA7IOP20publishNumberToIORegEPKcy>:
    4b4c:      	bti	c
    4b50:      	pacibsp
    4b54:      	stp	x22, x21, [sp, #-0x30]!
    4b58:      	stp	x20, x19, [sp, #0x10]
    4b5c:      	stp	x29, x30, [sp, #0x20]
    4b60:      	add	x29, sp, #0x20
    4b64:      	mov	x20, x1
    4b68:      	mov	x21, x0
    4b6c:      	mov	x0, x2
    4b70:      	mov	w1, #0x40               ; =64
    4b74:      	bl	0xaacc <_vsnprintf+0xaacc>
    4b78:      	cbz	x0, 0x4bf8 <__ZN10AppleA7IOP20publishNumberToIORegEPKcy+0xac>
    4b7c:      	mov	x19, x0
    4b80:      	ldr	x0, [x21, #0xf8]
    4b84:      	ldr	x16, [x0]
    4b88:      	mov	x17, x0
    4b8c:      	movk	x17, #0xcda1, lsl #48
    4b90:      	autda	x16, x17
    4b94:      	mov	x17, #0x288             ; =648
    4b98:      	add	x16, x16, x17
    4b9c:      	ldr	x8, [x16]
    4ba0:      	mov	x1, x20
    4ba4:      	mov	x2, x19
    4ba8:      	movk	x16, #0xff53, lsl #48
    4bac:      	blraa	x8, x16
    4bb0:      	ldr	x16, [x19]
    4bb4:      	mov	x17, x19
    4bb8:      	movk	x17, #0xcda1, lsl #48
    4bbc:      	autda	x16, x17
    4bc0:      	ldr	x8, [x16, #0x28]!
    4bc4:      	mov	x1, x16
    4bc8:      	mov	x16, x8
    4bcc:      	mov	x0, x19
    4bd0:      	ldp	x29, x30, [sp, #0x20]
    4bd4:      	ldp	x20, x19, [sp, #0x10]
    4bd8:      	ldp	x22, x21, [sp], #0x30
    4bdc:      	autibsp
    4be0:      	eor	x17, x30, x30, lsl #1
    4be4:      	tbz	x17, #0x3e, 0x4bec <__ZN10AppleA7IOP20publishNumberToIORegEPKcy+0xa0>
    4be8:      	brk	#0xc471
    4bec:      	mov	x17, x1
    4bf0:      	movk	x17, #0x3a87, lsl #48
    4bf4:      	braa	x16, x17
    4bf8:      	ldp	x29, x30, [sp, #0x20]
    4bfc:      	ldp	x20, x19, [sp, #0x10]
    4c00:      	ldp	x22, x21, [sp], #0x30
    4c04:      	retab

0000000000004c08 <__ZNK10AppleA7IOP16_ignoreMailboxesEv>:
    4c08:      	bti	c
    4c0c:      	ldrb	w8, [x0, #0x121]
    4c10:      	and	w0, w8, #0x1
    4c14:      	ret

0000000000004c18 <__ZN10AppleA7IOP14_outboxHandlerEP22IOInterruptEventSource_vfpthunk_>:
    4c18:      	bti	c
    4c1c:      	ldr	x16, [x0]
    4c20:      	mov	x17, x0
    4c24:      	movk	x17, #0xcda1, lsl #48
    4c28:      	autda	x16, x17
    4c2c:      	mov	x17, #0x9b8             ; =2488
    4c30:      	add	x16, x16, x17
    4c34:      	ldr	x8, [x16]
    4c38:      	mov	x2, x16
    4c3c:      	mov	x16, x8
    4c40:      	mov	x17, x2
    4c44:      	movk	x17, #0x6754, lsl #48
    4c48:      	braa	x16, x17

0000000000004c4c <__ZN10AppleA7IOP13_inboxHandlerEP22IOInterruptEventSource_vfpthunk_>:
    4c4c:      	bti	c
    4c50:      	ldr	x16, [x0]
    4c54:      	mov	x17, x0
    4c58:      	movk	x17, #0xcda1, lsl #48
    4c5c:      	autda	x16, x17
    4c60:      	mov	x17, #0x9b0             ; =2480
    4c64:      	add	x16, x16, x17
    4c68:      	ldr	x8, [x16]
    4c6c:      	mov	x2, x16
    4c70:      	mov	x16, x8
    4c74:      	mov	x17, x2
    4c78:      	movk	x17, #0x1ebf, lsl #48
    4c7c:      	braa	x16, x17

0000000000004c80 <__ZN10AppleA7IOP13_publishBelowEP15IORegistryEntry>:
    4c80:      	bti	c
    4c84:      	pacibsp
    4c88:      	stp	x24, x23, [sp, #-0x40]!
    4c8c:      	stp	x22, x21, [sp, #0x10]
    4c90:      	stp	x20, x19, [sp, #0x20]
    4c94:      	stp	x29, x30, [sp, #0x30]
    4c98:      	add	x29, sp, #0x30
    4c9c:      	mov	x19, x0
    4ca0:      	mov	x0, x1
    4ca4:      	mov	w1, #0x2                ; =2
    4ca8:      	mov	x2, #0x0                ; =0
    4cac:      	bl	0xa9fc <_vsnprintf+0xa9fc>
    4cb0:      	cbz	x0, 0x4dfc <__ZN10AppleA7IOP13_publishBelowEP15IORegistryEntry+0x17c>
    4cb4:      	mov	x20, x0
    4cb8:      	mov	x23, x0
    4cbc:      	movk	x23, #0xcda1, lsl #48
    4cc0:      	ldr	x16, [x0]
    4cc4:      	mov	x17, x0
    4cc8:      	movk	x17, #0xcda1, lsl #48
    4ccc:      	autda	x16, x17
    4cd0:      	mov	x17, #0x148             ; =328
    4cd4:      	add	x16, x16, x17
    4cd8:      	ldr	x8, [x16]
    4cdc:      	movk	x16, #0x1ac8, lsl #48
    4ce0:      	blraa	x8, x16
    4ce4:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    4ce8:      	ldr	x8, [x8, #0xe38]
    4cec:      	ldr	x21, [x8]
    4cf0:      	mov	x1, x21
    4cf4:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    4cf8:      	cbz	x0, 0x4db8 <__ZN10AppleA7IOP13_publishBelowEP15IORegistryEntry+0x138>
    4cfc:      	mov	x1, x19
    4d00:      	bl	0x7044 <__ZN13AppleA7IOPNub17withRegistryEntryEP15IORegistryEntryP9IOService>
    4d04:      	cbz	x0, 0x4d94 <__ZN10AppleA7IOP13_publishBelowEP15IORegistryEntry+0x114>
    4d08:      	mov	x22, x0
    4d0c:      	ldr	x16, [x0]
    4d10:      	mov	x17, x0
    4d14:      	movk	x17, #0xcda1, lsl #48
    4d18:      	autda	x16, x17
    4d1c:      	mov	x17, #0x6a0             ; =1696
    4d20:      	add	x16, x16, x17
    4d24:      	ldr	x8, [x16]
    4d28:      	mov	x1, x19
    4d2c:      	movk	x16, #0x9be9, lsl #48
    4d30:      	blraa	x8, x16
    4d34:      	mov	x17, x22
    4d38:      	ldr	x16, [x22]
    4d3c:      	movk	x17, #0xcda1, lsl #48
    4d40:      	autda	x16, x17
    4d44:      	mov	x17, x16
    4d48:      	xpacd	x17
    4d4c:      	cmp	x16, x17
    4d50:      	b.eq	0x4d58 <__ZN10AppleA7IOP13_publishBelowEP15IORegistryEntry+0xd8>
    4d54:      	brk	#0xc472
    4d58:      	add	x8, x16, #0x5e0
    4d5c:      	ldr	x9, [x16, #0x5e0]
    4d60:      	mov	x0, x22
    4d64:      	mov	w1, #0x0                ; =0
    4d68:      	mov	x17, x8
    4d6c:      	movk	x17, #0x7d59, lsl #48
    4d70:      	blraa	x9, x17
    4d74:      	ldr	x16, [x22]
    4d78:      	mov	x17, x22
    4d7c:      	movk	x17, #0xcda1, lsl #48
    4d80:      	autda	x16, x17
    4d84:      	ldr	x8, [x16, #0x28]!
    4d88:      	mov	x0, x22
    4d8c:      	movk	x16, #0x3a87, lsl #48
    4d90:      	blraa	x8, x16
    4d94:      	ldr	x16, [x20]
    4d98:      	autda	x16, x23
    4d9c:      	mov	x17, #0x148             ; =328
    4da0:      	add	x16, x16, x17
    4da4:      	ldr	x8, [x16]
    4da8:      	mov	x0, x20
    4dac:      	movk	x16, #0x1ac8, lsl #48
    4db0:      	blraa	x8, x16
    4db4:      	b	0x4cf0 <__ZN10AppleA7IOP13_publishBelowEP15IORegistryEntry+0x70>
    4db8:      	ldr	x16, [x20]
    4dbc:      	autda	x16, x23
    4dc0:      	ldr	x8, [x16, #0x28]!
    4dc4:      	mov	x1, x16
    4dc8:      	mov	x16, x8
    4dcc:      	mov	x0, x20
    4dd0:      	ldp	x29, x30, [sp, #0x30]
    4dd4:      	ldp	x20, x19, [sp, #0x20]
    4dd8:      	ldp	x22, x21, [sp, #0x10]
    4ddc:      	ldp	x24, x23, [sp], #0x40
    4de0:      	autibsp
    4de4:      	eor	x17, x30, x30, lsl #1
    4de8:      	tbz	x17, #0x3e, 0x4df0 <__ZN10AppleA7IOP13_publishBelowEP15IORegistryEntry+0x170>
    4dec:      	brk	#0xc471
    4df0:      	mov	x17, x1
    4df4:      	movk	x17, #0x3a87, lsl #48
    4df8:      	braa	x16, x17
    4dfc:      	ldp	x29, x30, [sp, #0x30]
    4e00:      	ldp	x20, x19, [sp, #0x20]
    4e04:      	ldp	x22, x21, [sp, #0x10]
    4e08:      	ldp	x24, x23, [sp], #0x40
    4e0c:      	retab

0000000000004e10 <__ZN10AppleA7IOP10initializeEv>:
    4e10:      	bti	c
    4e14:      	mov	w0, #0x1                ; =1
    4e18:      	ret

0000000000004e1c <__ZN10AppleA7IOP11enablePowerEv>:
    4e1c:      	bti	c
    4e20:      	ldrb	w8, [x0, #0x16c]
    4e24:      	tbnz	w8, #0x0, 0x4e68 <__ZN10AppleA7IOP11enablePowerEv+0x4c>
    4e28:      	pacibsp
    4e2c:      	stp	x29, x30, [sp, #-0x10]!
    4e30:      	mov	x29, sp
    4e34:      	ldr	x16, [x0]
    4e38:      	mov	x17, x0
    4e3c:      	movk	x17, #0xcda1, lsl #48
    4e40:      	autda	x16, x17
    4e44:      	mov	x17, #0x9c8             ; =2504
    4e48:      	add	x16, x16, x17
    4e4c:      	ldr	x8, [x16]
    4e50:      	mov	w1, #0x1                ; =1
    4e54:      	mov	w2, #0x0                ; =0
    4e58:      	movk	x16, #0x8cfe, lsl #48
    4e5c:      	blraa	x8, x16
    4e60:      	ldp	x29, x30, [sp], #0x10
    4e64:      	autibsp
    4e68:      	mov	w0, #0x0                ; =0
    4e6c:      	ret

0000000000004e70 <__ZN10AppleA7IOP12_enablePowerEbj>:
    4e70:      	bti	c
    4e74:      	pacibsp
    4e78:      	stp	x22, x21, [sp, #-0x30]!
    4e7c:      	stp	x20, x19, [sp, #0x10]
    4e80:      	stp	x29, x30, [sp, #0x20]
    4e84:      	add	x29, sp, #0x20
    4e88:      	mov	x19, x2
    4e8c:      	mov	x20, x1
    4e90:      	mov	x21, x0
    4e94:      	ldr	x0, [x0, #0xf8]
    4e98:      	ldr	x16, [x0]
    4e9c:      	mov	x17, x0
    4ea0:      	movk	x17, #0xcda1, lsl #48
    4ea4:      	autda	x16, x17
    4ea8:      	mov	x17, #0x8a8             ; =2216
    4eac:      	add	x16, x16, x17
    4eb0:      	ldr	x8, [x16]
    4eb4:      	movk	x16, #0xd07d, lsl #48
    4eb8:      	blraa	x8, x16
    4ebc:      	ldr	x0, [x21, #0xf8]
    4ec0:      	mov	x17, x0
    4ec4:      	ldr	x16, [x0]
    4ec8:      	movk	x17, #0xcda1, lsl #48
    4ecc:      	autda	x16, x17
    4ed0:      	mov	x17, x16
    4ed4:      	xpacd	x17
    4ed8:      	cmp	x16, x17
    4edc:      	b.eq	0x4ee4 <__ZN10AppleA7IOP12_enablePowerEbj+0x74>
    4ee0:      	brk	#0xc472
    4ee4:      	add	x8, x16, #0x8b0
    4ee8:      	ldr	x9, [x16, #0x8b0]
    4eec:      	mov	x1, x20
    4ef0:      	mov	x2, #0x0                ; =0
    4ef4:      	mov	x3, x19
    4ef8:      	mov	x17, x8
    4efc:      	movk	x17, #0xa515, lsl #48
    4f00:      	blraa	x9, x17
    4f04:      	mov	w0, #0x0                ; =0
    4f08:      	ldp	x29, x30, [sp, #0x20]
    4f0c:      	ldp	x20, x19, [sp, #0x10]
    4f10:      	ldp	x22, x21, [sp], #0x30
    4f14:      	retab

0000000000004f18 <__ZN10AppleA7IOP10enableSRAMEb>:
    4f18:      	bti	c
    4f1c:      	ldr	w2, [x0, #0x168]
    4f20:      	cbz	w2, 0x4f64 <__ZN10AppleA7IOP10enableSRAMEb+0x4c>
    4f24:      	pacibsp
    4f28:      	stp	x29, x30, [sp, #-0x10]!
    4f2c:      	mov	x29, sp
    4f30:      	ldr	x16, [x0]
    4f34:      	mov	x17, x0
    4f38:      	movk	x17, #0xcda1, lsl #48
    4f3c:      	autda	x16, x17
    4f40:      	mov	x17, #0x9c8             ; =2504
    4f44:      	add	x16, x16, x17
    4f48:      	ldr	x8, [x16]
    4f4c:      	movk	x16, #0x8cfe, lsl #48
    4f50:      	blraa	x8, x16
    4f54:      	mov	w0, #0x0                ; =0
    4f58:      	ldp	x29, x30, [sp], #0x10
    4f5c:      	autibsp
    4f60:      	ret
    4f64:      	mov	w0, #0x2e2              ; =738
    4f68:      	movk	w0, #0xe000, lsl #16
    4f6c:      	ret

0000000000004f70 <__ZN10AppleA7IOP16_enablePowerLateEv>:
    4f70:      	bti	c
    4f74:      	ldr	x16, [x0]
    4f78:      	mov	x17, x0
    4f7c:      	movk	x17, #0xcda1, lsl #48
    4f80:      	autda	x16, x17
    4f84:      	mov	x17, #0x900             ; =2304
    4f88:      	add	x16, x16, x17
    4f8c:      	ldr	x8, [x16]
    4f90:      	mov	x1, x16
    4f94:      	mov	x16, x8
    4f98:      	mov	x17, x1
    4f9c:      	movk	x17, #0x62b6, lsl #48
    4fa0:      	braa	x16, x17

0000000000004fa4 <__ZN10AppleA7IOP13_disablePowerEv>:
    4fa4:      	bti	c
    4fa8:      	ldrb	w8, [x0, #0x16c]
    4fac:      	tbnz	w8, #0x0, 0x4ff0 <__ZN10AppleA7IOP13_disablePowerEv+0x4c>
    4fb0:      	pacibsp
    4fb4:      	stp	x29, x30, [sp, #-0x10]!
    4fb8:      	mov	x29, sp
    4fbc:      	ldr	x16, [x0]
    4fc0:      	mov	x17, x0
    4fc4:      	movk	x17, #0xcda1, lsl #48
    4fc8:      	autda	x16, x17
    4fcc:      	mov	x17, #0x9c8             ; =2504
    4fd0:      	add	x16, x16, x17
    4fd4:      	ldr	x8, [x16]
    4fd8:      	mov	w1, #0x0                ; =0
    4fdc:      	mov	w2, #0x0                ; =0
    4fe0:      	movk	x16, #0x8cfe, lsl #48
    4fe4:      	blraa	x8, x16
    4fe8:      	ldp	x29, x30, [sp], #0x10
    4fec:      	autibsp
    4ff0:      	mov	w0, #0x0                ; =0
    4ff4:      	ret

0000000000004ff8 <__ZN10AppleA7IOP14_turnOffDomainEb>:
    4ff8:      	bti	c
    4ffc:      	ldr	x16, [x0]
    5000:      	mov	x17, x0
    5004:      	movk	x17, #0xcda1, lsl #48
    5008:      	autda	x16, x17
    500c:      	mov	x17, #0xa58             ; =2648
    5010:      	add	x16, x16, x17
    5014:      	ldr	x8, [x16]
    5018:      	mov	x1, x16
    501c:      	mov	x16, x8
    5020:      	mov	x17, x1
    5024:      	movk	x17, #0x6ccb, lsl #48
    5028:      	braa	x16, x17

000000000000502c <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej>:
    502c:      	bti	c
    5030:      	pacibsp
    5034:      	sub	sp, sp, #0x50
    5038:      	stp	x24, x23, [sp, #0x10]
    503c:      	stp	x22, x21, [sp, #0x20]
    5040:      	stp	x20, x19, [sp, #0x30]
    5044:      	stp	x29, x30, [sp, #0x40]
    5048:      	add	x29, sp, #0x40
    504c:      	ldr	x8, [x0, #0xb8]
    5050:      	cbz	x8, 0x5378 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x34c>
    5054:      	mov	x21, x2
    5058:      	mov	x22, x1
    505c:      	mov	x19, x0
    5060:      	bl	0xabcc <_vsnprintf+0xabcc>
    5064:      	mov	x20, x0
    5068:      	cbz	w0, 0x5074 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x48>
    506c:      	ldr	x0, [x19, #0x140]
    5070:      	bl	0xa91c <_vsnprintf+0xa91c>
    5074:      	ldrb	w8, [x19, #0x108]
    5078:      	tbz	w8, #0x0, 0x50c0 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x94>
    507c:      	ldr	x8, [x19, #0xb0]
    5080:      	str	x8, [sp]
    5084:      	adrp	x0, 0x0 <_vsnprintf>
    5088:      	add	x0, x0, #0xa7a
    508c:      	bl	0xab7c <_vsnprintf+0xab7c>
    5090:      	mov	w21, #0x2d5             ; =725
    5094:      	movk	w21, #0xe000, lsl #16
    5098:      	cbz	w20, 0x50a4 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x78>
    509c:      	ldr	x0, [x19, #0x140]
    50a0:      	bl	0xa92c <_vsnprintf+0xa92c>
    50a4:      	mov	x0, x21
    50a8:      	ldp	x29, x30, [sp, #0x40]
    50ac:      	ldp	x20, x19, [sp, #0x30]
    50b0:      	ldp	x22, x21, [sp, #0x20]
    50b4:      	ldp	x24, x23, [sp, #0x10]
    50b8:      	add	sp, sp, #0x50
    50bc:      	retab
    50c0:      	tbnz	w21, #0x0, 0x50f0 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0xc4>
    50c4:      	ldr	x16, [x19]
    50c8:      	mov	x17, x19
    50cc:      	movk	x17, #0xcda1, lsl #48
    50d0:      	autda	x16, x17
    50d4:      	mov	x17, #0x988             ; =2440
    50d8:      	add	x16, x16, x17
    50dc:      	ldr	x8, [x16]
    50e0:      	mov	x0, x19
    50e4:      	movk	x16, #0xa79e, lsl #48
    50e8:      	blraa	x8, x16
    50ec:      	cbnz	w0, 0x537c <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x350>
    50f0:      	ldrb	w8, [x19, #0x133]
    50f4:      	tbz	w8, #0x0, 0x5124 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0xf8>
    50f8:      	ldr	x16, [x19]
    50fc:      	mov	x17, x19
    5100:      	movk	x17, #0xcda1, lsl #48
    5104:      	autda	x16, x17
    5108:      	mov	x17, #0xa40             ; =2624
    510c:      	add	x16, x16, x17
    5110:      	ldr	x8, [x16]
    5114:      	mov	x0, x19
    5118:      	mov	w1, #0x1                ; =1
    511c:      	movk	x16, #0xd067, lsl #48
    5120:      	blraa	x8, x16
    5124:      	cbz	x22, 0x5188 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x15c>
    5128:      	tbnz	w21, #0x0, 0x5188 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x15c>
    512c:      	ldr	x16, [x22]
    5130:      	mov	x17, x22
    5134:      	movk	x17, #0xcda1, lsl #48
    5138:      	autda	x16, x17
    513c:      	mov	x17, #0x880             ; =2176
    5140:      	add	x16, x16, x17
    5144:      	ldr	x8, [x16]
    5148:      	mov	x0, x22
    514c:      	movk	x16, #0xa2cb, lsl #48
    5150:      	blraa	x8, x16
    5154:      	mov	x2, x0
    5158:      	ldr	x16, [x19]
    515c:      	mov	x17, x19
    5160:      	movk	x17, #0xcda1, lsl #48
    5164:      	autda	x16, x17
    5168:      	mov	x17, #0xa18             ; =2584
    516c:      	add	x16, x16, x17
    5170:      	ldr	x8, [x16]
    5174:      	mov	x0, x19
    5178:      	mov	x1, #0x0                ; =0
    517c:      	mov	x3, x21
    5180:      	movk	x16, #0x5159, lsl #48
    5184:      	blraa	x8, x16
    5188:      	mov	w8, #0x1                ; =1
    518c:      	strb	w8, [x19, #0x108]
    5190:      	ldrb	w8, [x19, #0x121]
    5194:      	tbnz	w8, #0x0, 0x52dc <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x2b0>
    5198:      	ldr	x16, [x19]
    519c:      	mov	x23, x19
    51a0:      	movk	x23, #0xcda1, lsl #48
    51a4:      	mov	x17, x19
    51a8:      	movk	x17, #0xcda1, lsl #48
    51ac:      	autda	x16, x17
    51b0:      	mov	x17, #0x9c0             ; =2496
    51b4:      	add	x16, x16, x17
    51b8:      	ldr	x8, [x16]
    51bc:      	mov	x0, x19
    51c0:      	movk	x16, #0xcf8a, lsl #48
    51c4:      	blraa	x8, x16
    51c8:      	mov	x22, x0
    51cc:      	cbz	w0, 0x5250 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x224>
    51d0:      	ldr	x16, [x19]
    51d4:      	autda	x16, x23
    51d8:      	mov	x17, #0x9d8             ; =2520
    51dc:      	add	x16, x16, x17
    51e0:      	ldr	x8, [x16]
    51e4:      	mov	x0, x19
    51e8:      	movk	x16, #0xe3c5, lsl #48
    51ec:      	blraa	x8, x16
    51f0:      	ldr	x16, [x19]
    51f4:      	autda	x16, x23
    51f8:      	mov	x17, #0xa10             ; =2576
    51fc:      	add	x16, x16, x17
    5200:      	ldr	x8, [x16]
    5204:      	mov	x0, x19
    5208:      	mov	w1, #0x1                ; =1
    520c:      	movk	x16, #0xc91c, lsl #48
    5210:      	blraa	x8, x16
    5214:      	mov	x17, x23
    5218:      	ldr	x16, [x19]
    521c:      	autda	x16, x17
    5220:      	mov	x17, x16
    5224:      	xpacd	x17
    5228:      	cmp	x16, x17
    522c:      	b.eq	0x5234 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x208>
    5230:      	brk	#0xc472
    5234:      	add	x8, x16, #0x9e8
    5238:      	ldr	x9, [x16, #0x9e8]
    523c:      	mov	x0, x19
    5240:      	mov	w1, #0x1                ; =1
    5244:      	mov	x17, x8
    5248:      	movk	x17, #0x8ac2, lsl #48
    524c:      	blraa	x9, x17
    5250:      	ldr	x0, [x19, #0x180]
    5254:      	ldr	x16, [x0]
    5258:      	mov	x17, x0
    525c:      	movk	x17, #0xcda1, lsl #48
    5260:      	autda	x16, x17
    5264:      	mov	x17, #0x170             ; =368
    5268:      	add	x16, x16, x17
    526c:      	ldr	x8, [x16]
    5270:      	movk	x16, #0x9b16, lsl #48
    5274:      	blraa	x8, x16
    5278:      	ldr	x0, [x19, #0xf0]
    527c:      	mov	x17, x0
    5280:      	ldr	x16, [x0]
    5284:      	movk	x17, #0xcda1, lsl #48
    5288:      	autda	x16, x17
    528c:      	mov	x17, x16
    5290:      	xpacd	x17
    5294:      	cmp	x16, x17
    5298:      	b.eq	0x52a0 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x274>
    529c:      	brk	#0xc472
    52a0:      	add	x8, x16, #0x178
    52a4:      	ldr	x9, [x16, #0x178]
    52a8:      	mov	x17, x8
    52ac:      	movk	x17, #0x9a99, lsl #48
    52b0:      	blraa	x9, x17
    52b4:      	cbz	w22, 0x52dc <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x2b0>
    52b8:      	ldr	x16, [x19]
    52bc:      	autda	x16, x23
    52c0:      	mov	x17, #0x9f0             ; =2544
    52c4:      	add	x16, x16, x17
    52c8:      	ldr	x8, [x16]
    52cc:      	mov	x0, x19
    52d0:      	mov	w1, #0x1                ; =1
    52d4:      	movk	x16, #0xe962, lsl #48
    52d8:      	blraa	x8, x16
    52dc:      	ldrb	w8, [x19, #0x16d]
    52e0:      	tbz	w8, #0x0, 0x530c <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x2e0>
    52e4:      	ldr	x16, [x19]
    52e8:      	mov	x17, x19
    52ec:      	movk	x17, #0xcda1, lsl #48
    52f0:      	autda	x16, x17
    52f4:      	mov	x17, #0xa38             ; =2616
    52f8:      	add	x16, x16, x17
    52fc:      	ldr	x8, [x16]
    5300:      	mov	x0, x19
    5304:      	movk	x16, #0x6661, lsl #48
    5308:      	blraa	x8, x16
    530c:      	tbnz	w21, #0x0, 0x536c <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x340>
    5310:      	bl	0xab8c <_vsnprintf+0xab8c>
    5314:      	mov	x2, x0
    5318:      	str	x0, [x19, #0x160]
    531c:      	adrp	x1, 0x0 <_vsnprintf>
    5320:      	add	x1, x1, #0x76a
    5324:      	mov	x0, x19
    5328:      	bl	0x4b4c <__ZN10AppleA7IOP20publishNumberToIORegEPKcy>
    532c:      	mov	x17, x19
    5330:      	ldr	x16, [x19]
    5334:      	movk	x17, #0xcda1, lsl #48
    5338:      	autda	x16, x17
    533c:      	mov	x17, x16
    5340:      	xpacd	x17
    5344:      	cmp	x16, x17
    5348:      	b.eq	0x5350 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x324>
    534c:      	brk	#0xc472
    5350:      	add	x8, x16, #0xa28
    5354:      	ldr	x9, [x16, #0xa28]
    5358:      	mov	x0, x19
    535c:      	mov	w1, #0x1                ; =1
    5360:      	mov	x17, x8
    5364:      	movk	x17, #0xf388, lsl #48
    5368:      	blraa	x9, x17
    536c:      	mov	w21, #0x0               ; =0
    5370:      	cbnz	w20, 0x509c <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x70>
    5374:      	b	0x50a4 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej+0x78>
    5378:      	bl	0x9fd0 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej.cold.2>
    537c:      	bl	0x9f94 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej.cold.1>

0000000000005380 <__ZNK10AppleA7IOP8_runningEv>:
    5380:      	bti	c
    5384:      	ldrb	w8, [x0, #0x108]
    5388:      	and	w0, w8, #0x1
    538c:      	ret

0000000000005390 <__ZN10AppleA7IOP7stopCPUEbb>:
    5390:      	bti	c
    5394:      	pacibsp
    5398:      	sub	sp, sp, #0x70
    539c:      	stp	x24, x23, [sp, #0x30]
    53a0:      	stp	x22, x21, [sp, #0x40]
    53a4:      	stp	x20, x19, [sp, #0x50]
    53a8:      	stp	x29, x30, [sp, #0x60]
    53ac:      	add	x29, sp, #0x60
    53b0:      	mov	x22, x2
    53b4:      	mov	x21, x1
    53b8:      	mov	x19, x0
    53bc:      	cbz	w1, 0x53c4 <__ZN10AppleA7IOP7stopCPUEbb+0x34>
    53c0:      	cbnz	w22, 0x55e4 <__ZN10AppleA7IOP7stopCPUEbb+0x254>
    53c4:      	bl	0xabcc <_vsnprintf+0xabcc>
    53c8:      	mov	x20, x0
    53cc:      	cbz	w0, 0x53d8 <__ZN10AppleA7IOP7stopCPUEbb+0x48>
    53d0:      	ldr	x0, [x19, #0x140]
    53d4:      	bl	0xa91c <_vsnprintf+0xa91c>
    53d8:      	ldrb	w8, [x19, #0x108]
    53dc:      	tbz	w8, #0x0, 0x5500 <__ZN10AppleA7IOP7stopCPUEbb+0x170>
    53e0:      	ldrb	w8, [x19, #0x121]
    53e4:      	tbnz	w8, #0x0, 0x5440 <__ZN10AppleA7IOP7stopCPUEbb+0xb0>
    53e8:      	ldr	x16, [x19]
    53ec:      	mov	x17, x19
    53f0:      	movk	x17, #0xcda1, lsl #48
    53f4:      	autda	x16, x17
    53f8:      	mov	x17, #0x9f0             ; =2544
    53fc:      	add	x16, x16, x17
    5400:      	ldr	x8, [x16]
    5404:      	mov	x0, x19
    5408:      	mov	w1, #0x0                ; =0
    540c:      	movk	x16, #0xe962, lsl #48
    5410:      	blraa	x8, x16
    5414:      	ldr	x16, [x19]
    5418:      	mov	x17, x19
    541c:      	movk	x17, #0xcda1, lsl #48
    5420:      	autda	x16, x17
    5424:      	mov	x17, #0x8d0             ; =2256
    5428:      	add	x16, x16, x17
    542c:      	ldr	x8, [x16]
    5430:      	mov	x0, x19
    5434:      	mov	w1, #0x0                ; =0
    5438:      	movk	x16, #0x392e, lsl #48
    543c:      	blraa	x8, x16
    5440:      	ldrb	w8, [x19, #0x132]
    5444:      	tbz	w8, #0x0, 0x552c <__ZN10AppleA7IOP7stopCPUEbb+0x19c>
    5448:      	str	wzr, [sp, #0x2c]
    544c:      	ldr	x16, [x19]
    5450:      	mov	x23, x19
    5454:      	movk	x23, #0xcda1, lsl #48
    5458:      	mov	x17, x19
    545c:      	movk	x17, #0xcda1, lsl #48
    5460:      	autda	x16, x17
    5464:      	mov	x17, #0xa60             ; =2656
    5468:      	add	x16, x16, x17
    546c:      	ldr	x8, [x16]
    5470:      	add	x1, sp, #0x2c
    5474:      	mov	x0, x19
    5478:      	movk	x16, #0xcea5, lsl #48
    547c:      	blraa	x8, x16
    5480:      	tbnz	w0, #0x0, 0x5534 <__ZN10AppleA7IOP7stopCPUEbb+0x1a4>
    5484:      	mov	w24, #0x0               ; =0
    5488:      	mov	w0, #0x1                ; =1
    548c:      	bl	0xa99c <_vsnprintf+0xa99c>
    5490:      	ldr	x16, [x19]
    5494:      	autda	x16, x23
    5498:      	mov	x17, #0xa60             ; =2656
    549c:      	add	x16, x16, x17
    54a0:      	ldr	x8, [x16]
    54a4:      	add	x1, sp, #0x2c
    54a8:      	mov	x0, x19
    54ac:      	movk	x16, #0xcea5, lsl #48
    54b0:      	blraa	x8, x16
    54b4:      	tbnz	w0, #0x0, 0x54c4 <__ZN10AppleA7IOP7stopCPUEbb+0x134>
    54b8:      	cmp	w24, #0x8
    54bc:      	add	w24, w24, #0x1
    54c0:      	b.ls	0x5488 <__ZN10AppleA7IOP7stopCPUEbb+0xf8>
    54c4:      	ldrb	w8, [x19, #0x109]
    54c8:      	orn	w8, w0, w8
    54cc:      	tbnz	w8, #0x0, 0x5534 <__ZN10AppleA7IOP7stopCPUEbb+0x1a4>
    54d0:      	ldr	x8, [x19, #0xb0]
    54d4:      	ldr	w9, [sp, #0x2c]
    54d8:      	mov	w10, #0x187             ; =391
    54dc:      	str	x10, [sp, #0x20]
    54e0:      	adrp	x10, 0x0 <_vsnprintf>
    54e4:      	add	x10, x10, #0x733
    54e8:      	mov	w11, #0xa               ; =10
    54ec:      	stp	x11, x10, [sp, #0x10]
    54f0:      	stp	x8, x9, [sp]
    54f4:      	adrp	x0, 0x0 <_vsnprintf>
    54f8:      	add	x0, x0, #0xafd
    54fc:      	bl	0xabbc <_vsnprintf+0xabbc>
    5500:      	mov	w21, #0x0               ; =0
    5504:      	cbz	w20, 0x5510 <__ZN10AppleA7IOP7stopCPUEbb+0x180>
    5508:      	ldr	x0, [x19, #0x140]
    550c:      	bl	0xa92c <_vsnprintf+0xa92c>
    5510:      	mov	x0, x21
    5514:      	ldp	x29, x30, [sp, #0x60]
    5518:      	ldp	x20, x19, [sp, #0x50]
    551c:      	ldp	x22, x21, [sp, #0x40]
    5520:      	ldp	x24, x23, [sp, #0x30]
    5524:      	add	sp, sp, #0x70
    5528:      	retab
    552c:      	mov	x23, x19
    5530:      	movk	x23, #0xcda1, lsl #48
    5534:      	ldr	x16, [x19]
    5538:      	autda	x16, x23
    553c:      	mov	x17, #0xa28             ; =2600
    5540:      	add	x16, x16, x17
    5544:      	ldr	x8, [x16]
    5548:      	mov	x0, x19
    554c:      	mov	w1, #0x0                ; =0
    5550:      	movk	x16, #0xf388, lsl #48
    5554:      	blraa	x8, x16
    5558:      	ldr	x16, [x19]
    555c:      	autda	x16, x23
    5560:      	mov	x17, #0xa20             ; =2592
    5564:      	add	x16, x16, x17
    5568:      	ldr	x8, [x16]
    556c:      	mov	x0, x19
    5570:      	movk	x16, #0xcd67, lsl #48
    5574:      	blraa	x8, x16
    5578:      	ldrb	w8, [x19, #0x133]
    557c:      	tbz	w8, #0x0, 0x55a4 <__ZN10AppleA7IOP7stopCPUEbb+0x214>
    5580:      	ldr	x16, [x19]
    5584:      	autda	x16, x23
    5588:      	mov	x17, #0xa40             ; =2624
    558c:      	add	x16, x16, x17
    5590:      	ldr	x8, [x16]
    5594:      	mov	x0, x19
    5598:      	mov	w1, #0x0                ; =0
    559c:      	movk	x16, #0xd067, lsl #48
    55a0:      	blraa	x8, x16
    55a4:      	tbz	w22, #0x0, 0x55b0 <__ZN10AppleA7IOP7stopCPUEbb+0x220>
    55a8:      	mov	w21, #0x0               ; =0
    55ac:      	b	0x55d8 <__ZN10AppleA7IOP7stopCPUEbb+0x248>
    55b0:      	ldr	x16, [x19]
    55b4:      	autda	x16, x23
    55b8:      	mov	x17, #0x9d0             ; =2512
    55bc:      	add	x16, x16, x17
    55c0:      	ldr	x8, [x16]
    55c4:      	mov	x0, x19
    55c8:      	mov	x1, x21
    55cc:      	movk	x16, #0xaca7, lsl #48
    55d0:      	blraa	x8, x16
    55d4:      	mov	x21, x0
    55d8:      	strb	wzr, [x19, #0x108]
    55dc:      	cbnz	w20, 0x5508 <__ZN10AppleA7IOP7stopCPUEbb+0x178>
    55e0:      	b	0x5510 <__ZN10AppleA7IOP7stopCPUEbb+0x180>
    55e4:      	mov	x0, x19
    55e8:      	bl	0xa00c <__ZN10AppleA7IOP7stopCPUEbb.cold.1>

00000000000055ec <__ZN10AppleA7IOP16disablePowerLateEv>:
    55ec:      	bti	c
    55f0:      	pacibsp
    55f4:      	stp	x22, x21, [sp, #-0x30]!
    55f8:      	stp	x20, x19, [sp, #0x10]
    55fc:      	stp	x29, x30, [sp, #0x20]
    5600:      	add	x29, sp, #0x20
    5604:      	mov	x19, x0
    5608:      	bl	0xabcc <_vsnprintf+0xabcc>
    560c:      	mov	x20, x0
    5610:      	cbz	w0, 0x561c <__ZN10AppleA7IOP16disablePowerLateEv+0x30>
    5614:      	ldr	x0, [x19, #0x140]
    5618:      	bl	0xa91c <_vsnprintf+0xa91c>
    561c:      	ldrb	w8, [x19, #0x108]
    5620:      	tbnz	w8, #0x0, 0x5670 <__ZN10AppleA7IOP16disablePowerLateEv+0x84>
    5624:      	ldr	x16, [x19]
    5628:      	mov	x17, x19
    562c:      	movk	x17, #0xcda1, lsl #48
    5630:      	autda	x16, x17
    5634:      	mov	x17, #0xa58             ; =2648
    5638:      	add	x16, x16, x17
    563c:      	ldr	x8, [x16]
    5640:      	mov	x0, x19
    5644:      	movk	x16, #0x6ccb, lsl #48
    5648:      	blraa	x8, x16
    564c:      	mov	x21, x0
    5650:      	cbz	w20, 0x565c <__ZN10AppleA7IOP16disablePowerLateEv+0x70>
    5654:      	ldr	x0, [x19, #0x140]
    5658:      	bl	0xa92c <_vsnprintf+0xa92c>
    565c:      	mov	x0, x21
    5660:      	ldp	x29, x30, [sp, #0x20]
    5664:      	ldp	x20, x19, [sp, #0x10]
    5668:      	ldp	x22, x21, [sp], #0x30
    566c:      	retab
    5670:      	bl	0xa04c <__ZN10AppleA7IOP16disablePowerLateEv.cold.1>

0000000000005674 <__ZN10AppleA7IOP21supportReleaseOnEntryEv>:
    5674:      	bti	c
    5678:      	mov	w0, #0x0                ; =0
    567c:      	ret

0000000000005680 <__ZN10AppleA7IOP17_hasiBootFirmwareEv>:
    5680:      	bti	c
    5684:      	ldr	x8, [x0, #0x128]
    5688:      	cmp	x8, #0x0
    568c:      	cset	w0, ne
    5690:      	ret

0000000000005694 <__ZN10AppleA7IOP12_restrictDVAEy>:
    5694:      	bti	c
    5698:      	mov	w8, w1
    569c:      	ldrb	w9, [x0, #0x16e]
    56a0:      	tst	w9, #0x1
    56a4:      	csel	x0, x8, x1, ne
    56a8:      	ret

00000000000056ac <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper>:
    56ac:      	bti	c
    56b0:      	pacibsp
    56b4:      	sub	sp, sp, #0xa0
    56b8:      	stp	x28, x27, [sp, #0x40]
    56bc:      	stp	x26, x25, [sp, #0x50]
    56c0:      	stp	x24, x23, [sp, #0x60]
    56c4:      	stp	x22, x21, [sp, #0x70]
    56c8:      	stp	x20, x19, [sp, #0x80]
    56cc:      	stp	x29, x30, [sp, #0x90]
    56d0:      	add	x29, sp, #0x90
    56d4:      	ldrb	w8, [x0, #0x130]
    56d8:      	tbnz	w8, #0x0, 0x5ab0 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x404>
    56dc:      	mov	x20, x1
    56e0:      	cbz	x1, 0x5ab0 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x404>
    56e4:      	mov	x19, x0
    56e8:      	ldr	x8, [x0, #0x128]
    56ec:      	cbz	x8, 0x5ab0 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x404>
    56f0:      	adrp	x1, 0x0 <_vsnprintf>
    56f4:      	add	x1, x1, #0xf80
    56f8:      	mov	x0, x20
    56fc:      	bl	0xab1c <_vsnprintf+0xab1c>
    5700:      	cbz	x0, 0x5ab0 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x404>
    5704:      	ldr	x16, [x20]
    5708:      	mov	x17, x20
    570c:      	movk	x17, #0xcda1, lsl #48
    5710:      	autda	x16, x17
    5714:      	mov	x17, #0x888             ; =2184
    5718:      	add	x16, x16, x17
    571c:      	ldr	x8, [x16]
    5720:      	mov	x0, x20
    5724:      	movk	x16, #0x8d5e, lsl #48
    5728:      	blraa	x8, x16
    572c:      	mov	x22, x0
    5730:      	mov	x17, x20
    5734:      	stp	xzr, xzr, [sp, #0x30]
    5738:      	ldr	x16, [x20]
    573c:      	movk	x17, #0xcda1, lsl #48
    5740:      	autda	x16, x17
    5744:      	mov	x17, x16
    5748:      	xpacd	x17
    574c:      	cmp	x16, x17
    5750:      	b.eq	0x5758 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0xac>
    5754:      	brk	#0xc472
    5758:      	add	x8, x16, #0x6f0
    575c:      	ldr	x9, [x16, #0x6f0]
    5760:      	adrp	x1, 0x0 <_vsnprintf>
    5764:      	add	x1, x1, #0xb73
    5768:      	add	x3, sp, #0x38
    576c:      	add	x4, sp, #0x30
    5770:      	mov	x0, x20
    5774:      	mov	w2, #0x0                ; =0
    5778:      	mov	x5, #0x0                ; =0
    577c:      	mov	x6, #0x0                ; =0
    5780:      	mov	x17, x8
    5784:      	movk	x17, #0x5393, lsl #48
    5788:      	blraa	x9, x17
    578c:      	cbnz	w0, 0x5af0 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x444>
    5790:      	ldr	x8, [sp, #0x38]
    5794:      	mul	x9, x8, x22
    5798:      	ldr	x8, [sp, #0x30]
    579c:      	mul	x8, x8, x22
    57a0:      	stp	x8, x9, [sp, #0x30]
    57a4:      	ldr	x0, [x19, #0x128]
    57a8:      	ldr	x16, [x0]
    57ac:      	mov	x17, x0
    57b0:      	movk	x17, #0xcda1, lsl #48
    57b4:      	autda	x16, x17
    57b8:      	mov	x17, #0x198             ; =408
    57bc:      	add	x16, x16, x17
    57c0:      	ldr	x8, [x16]
    57c4:      	movk	x16, #0xd240, lsl #48
    57c8:      	blraa	x8, x16
    57cc:      	mov	x21, x0
    57d0:      	ldr	x0, [x19, #0x128]
    57d4:      	mov	x17, x0
    57d8:      	ldr	x16, [x0]
    57dc:      	movk	x17, #0xcda1, lsl #48
    57e0:      	autda	x16, x17
    57e4:      	mov	x17, x16
    57e8:      	xpacd	x17
    57ec:      	cmp	x16, x17
    57f0:      	b.eq	0x57f8 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x14c>
    57f4:      	brk	#0xc472
    57f8:      	add	x8, x16, #0x160
    57fc:      	ldr	x9, [x16, #0x160]
    5800:      	mov	x17, x8
    5804:      	movk	x17, #0xbb9b, lsl #48
    5808:      	blraa	x9, x17
    580c:      	stp	xzr, xzr, [sp, #0x20]
    5810:      	cmp	w0, #0x20
    5814:      	b.lo	0x5aa8 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x3fc>
    5818:      	lsr	w23, w0, #5
    581c:      	add	x8, x21, x23, lsl #5
    5820:      	subs	x24, x8, x21
    5824:      	b.lo	0x5ae8 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x43c>
    5828:      	lsr	x8, x24, #32
    582c:      	cbnz	x8, 0x5ae8 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x43c>
    5830:      	mov	x9, #0x0                ; =0
    5834:      	mov	x10, x20
    5838:      	movk	x10, #0xcda1, lsl #48
    583c:      	str	x10, [sp, #0x18]
    5840:      	sub	x26, x22, #0x1
    5844:      	neg	x22, x22
    5848:      	ldr	x11, [sp, #0x38]
    584c:      	mov	x10, #-0x1              ; =-1
    5850:      	mov	x12, #-0x20             ; =-32
    5854:      	movk	x12, #0x7fff, lsl #16
    5858:      	mov	x13, #0x2000000000      ; =137438953472
    585c:      	mov	x14, #-0x100000000      ; =-4294967296
    5860:      	mov	x15, x23
    5864:      	add	x12, x12, #0x20
    5868:      	cmp	x12, x14
    586c:      	b.lo	0x5ad0 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x424>
    5870:      	tbnz	x9, #0x3f, 0x5ad4 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x428>
    5874:      	lsr	x16, x9, #32
    5878:      	add	w17, w16, #0x20
    587c:      	cmp	w17, w24
    5880:      	b.hi	0x5ad4 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x428>
    5884:      	adds	x16, x21, x16
    5888:      	cset	w0, hs
    588c:      	sbfx	x17, x0, #0, #1
    5890:      	eor	x0, x17, x0
    5894:      	cbnz	x0, 0x5ad8 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x42c>
    5898:      	tbnz	x17, #0x3f, 0x5ad8 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x42c>
    589c:      	ldrb	w17, [x16, #0x1c]
    58a0:      	tbnz	w17, #0x1, 0x58d4 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x228>
    58a4:      	ldr	x17, [x16, #0x10]
    58a8:      	ldr	w16, [x16, #0x18]
    58ac:      	add	x0, x26, x17
    58b0:      	add	x16, x0, x16
    58b4:      	and	x16, x16, x22
    58b8:      	cmp	x8, x16
    58bc:      	csel	x0, x8, x16, hi
    58c0:      	cmp	x10, x17
    58c4:      	csel	x17, x10, x17, lo
    58c8:      	cmp	x16, x11
    58cc:      	csel	x10, x10, x17, ls
    58d0:      	csel	x8, x8, x0, ls
    58d4:      	add	x9, x9, x13
    58d8:      	sub	w15, w15, #0x1
    58dc:      	cbnz	w15, 0x5864 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x1b8>
    58e0:      	cmp	x8, x10
    58e4:      	b.ls	0x5aa8 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x3fc>
    58e8:      	ldrb	w9, [x19, #0x16e]
    58ec:      	mov	w11, w10
    58f0:      	tst	w9, #0x1
    58f4:      	csel	x27, x11, x10, ne
    58f8:      	mov	w9, w8
    58fc:      	csel	x25, x9, x8, ne
    5900:      	ldr	x8, [sp, #0x38]
    5904:      	cmp	x27, x8
    5908:      	b.lo	0x5af4 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x448>
    590c:      	ldr	x9, [sp, #0x30]
    5910:      	add	x9, x9, x8
    5914:      	cmp	x25, x9
    5918:      	b.hi	0x5af8 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x44c>
    591c:      	sub	x3, x25, x8
    5920:      	ldr	x16, [x20]
    5924:      	ldr	x8, [sp, #0x18]
    5928:      	autda	x16, x8
    592c:      	mov	x17, #0x890             ; =2192
    5930:      	add	x16, x16, x17
    5934:      	ldr	x8, [x16]
    5938:      	add	x9, sp, #0x20
    593c:      	add	x10, sp, #0x28
    5940:      	stp	x10, x9, [sp]
    5944:      	mov	x0, x20
    5948:      	mov	x1, #0x0                ; =0
    594c:      	mov	x2, #0x0                ; =0
    5950:      	mov	w4, #0x0                ; =0
    5954:      	mov	x5, #0x0                ; =0
    5958:      	mov	x6, #0x0                ; =0
    595c:      	mov	x7, #0x0                ; =0
    5960:      	movk	x16, #0x2b52, lsl #48
    5964:      	blraa	x8, x16
    5968:      	cbnz	w0, 0x5afc <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x450>
    596c:      	ldr	x8, [sp, #0x28]
    5970:      	cmp	x8, x27
    5974:      	b.hi	0x5b00 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x454>
    5978:      	ldr	x9, [sp, #0x20]
    597c:      	add	x8, x9, x8
    5980:      	cmp	x8, x25
    5984:      	b.lo	0x5b04 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x458>
    5988:      	mov	x27, #0x0               ; =0
    598c:      	mov	x28, #0x0               ; =0
    5990:      	mov	w15, w22
    5994:      	mov	x25, #-0x80000000       ; =-2147483648
    5998:      	mov	x16, #-0x100000001      ; =-4294967297
    599c:      	mov	x17, #0x2000000000      ; =137438953472
    59a0:      	str	x24, [sp, #0x10]
    59a4:      	cmp	x25, x16
    59a8:      	b.ls	0x5adc <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x430>
    59ac:      	tbnz	x28, #0x3f, 0x5ae0 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x434>
    59b0:      	add	w8, w27, #0x20
    59b4:      	cmp	w8, w24
    59b8:      	b.hi	0x5ae0 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x434>
    59bc:      	adds	x8, x21, x27
    59c0:      	cset	w10, hs
    59c4:      	sbfx	x9, x10, #0, #1
    59c8:      	eor	x10, x9, x10
    59cc:      	cbnz	x10, 0x5ae4 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x438>
    59d0:      	tbnz	x9, #0x3f, 0x5ae4 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x438>
    59d4:      	ldr	w10, [x8, #0x1c]
    59d8:      	tbnz	w10, #0x1, 0x5a94 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x3e8>
    59dc:      	ldr	x9, [x8, #0x10]
    59e0:      	ldr	w11, [x8, #0x18]
    59e4:      	add	x12, x26, x9
    59e8:      	add	x13, x12, x11
    59ec:      	ldrb	w12, [x19, #0x16e]
    59f0:      	tst	w12, #0x1
    59f4:      	csel	x14, x15, x22, ne
    59f8:      	and	x13, x13, x14
    59fc:      	ldr	x14, [sp, #0x38]
    5a00:      	cmp	x13, x14
    5a04:      	b.ls	0x5a94 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x3e8>
    5a08:      	tst	w10, #0x1
    5a0c:      	mov	w10, #0x3               ; =3
    5a10:      	csinc	w1, w10, wzr, eq
    5a14:      	add	x10, x26, x11
    5a18:      	mov	w11, w9
    5a1c:      	tst	w12, #0x1
    5a20:      	csel	x2, x11, x9, ne
    5a24:      	ldr	x4, [x8]
    5a28:      	ldr	x16, [x20]
    5a2c:      	ldr	x8, [sp, #0x18]
    5a30:      	autda	x16, x8
    5a34:      	mov	x17, #0x8a0             ; =2208
    5a38:      	add	x16, x16, x17
    5a3c:      	ldr	x8, [x16]
    5a40:      	and	x5, x10, x22
    5a44:      	mov	x0, x20
    5a48:      	mov	x3, #0x0                ; =0
    5a4c:      	mov	x24, x21
    5a50:      	mov	x21, x19
    5a54:      	mov	x19, x20
    5a58:      	mov	x20, x22
    5a5c:      	mov	x22, x26
    5a60:      	mov	x26, x15
    5a64:      	movk	x16, #0x9276, lsl #48
    5a68:      	blraa	x8, x16
    5a6c:      	mov	x17, #0x2000000000      ; =137438953472
    5a70:      	mov	x16, #-0x100000001      ; =-4294967297
    5a74:      	mov	x15, x26
    5a78:      	mov	x26, x22
    5a7c:      	mov	x22, x20
    5a80:      	mov	x20, x19
    5a84:      	mov	x19, x21
    5a88:      	mov	x21, x24
    5a8c:      	ldr	x24, [sp, #0x10]
    5a90:      	cbnz	w0, 0x5aec <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x440>
    5a94:      	add	x25, x25, #0x20
    5a98:      	add	x28, x28, x17
    5a9c:      	add	x27, x27, #0x20
    5aa0:      	subs	w23, w23, #0x1
    5aa4:      	b.ne	0x59a4 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper+0x2f8>
    5aa8:      	mov	w8, #0x1                ; =1
    5aac:      	strb	w8, [x19, #0x130]
    5ab0:      	ldp	x29, x30, [sp, #0x90]
    5ab4:      	ldp	x20, x19, [sp, #0x80]
    5ab8:      	ldp	x22, x21, [sp, #0x70]
    5abc:      	ldp	x24, x23, [sp, #0x60]
    5ac0:      	ldp	x26, x25, [sp, #0x50]
    5ac4:      	ldp	x28, x27, [sp, #0x40]
    5ac8:      	add	sp, sp, #0xa0
    5acc:      	retab
    5ad0:      	bl	0xa144 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.7>
    5ad4:      	bl	0xa0ac <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.4>
    5ad8:      	bl	0xa128 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.6>
    5adc:      	bl	0xa144 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.7>
    5ae0:      	bl	0xa0ac <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.4>
    5ae4:      	bl	0xa128 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.6>
    5ae8:      	bl	0xa220 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.14>
    5aec:      	bl	0xa0f8 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.5>
    5af0:      	bl	0xa07c <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.1>
    5af4:      	bl	0xa1f0 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.11>
    5af8:      	bl	0xa1c0 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.10>
    5afc:      	bl	0xa0c8 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.3>
    5b00:      	bl	0xa190 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.9>
    5b04:      	bl	0xa160 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.8>

0000000000005b08 <__ZN10AppleA7IOP24_dartMapMemoryDescriptorEP8IOMapperP18IOMemoryDescriptorPy>:
    5b08:      	bti	c
    5b0c:      	pacibsp
    5b10:      	sub	sp, sp, #0x60
    5b14:      	stp	x22, x21, [sp, #0x30]
    5b18:      	stp	x20, x19, [sp, #0x40]
    5b1c:      	stp	x29, x30, [sp, #0x50]
    5b20:      	add	x29, sp, #0x50
    5b24:      	mov	x19, x3
    5b28:      	mov	x21, x2
    5b2c:      	mov	x6, x1
    5b30:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    5b34:      	ldr	x8, [x8, #0xe60]
    5b38:      	ldr	x8, [x8]
    5b3c:      	str	x8, [sp, #0x28]
    5b40:      	adrp	x16, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    5b44:      	ldr	x16, [x16, #0xe30]
    5b48:      	mov	x17, #0xb692            ; =46738
    5b4c:      	pacia	x16, x17
    5b50:      	mov	x0, x16
    5b54:      	mov	w1, #0x40               ; =64
    5b58:      	mov	x2, #0x0                ; =0
    5b5c:      	mov	w3, #0x0                ; =0
    5b60:      	mov	x4, #0x0                ; =0
    5b64:      	mov	w5, #0x4000             ; =16384
    5b68:      	mov	x7, #0x0                ; =0
    5b6c:      	bl	0xaa5c <_vsnprintf+0xaa5c>
    5b70:      	cbz	x0, 0x5c38 <__ZN10AppleA7IOP24_dartMapMemoryDescriptorEP8IOMapperP18IOMemoryDescriptorPy+0x130>
    5b74:      	mov	x20, x0
    5b78:      	ldr	x16, [x0]
    5b7c:      	mov	x17, x0
    5b80:      	movk	x17, #0xcda1, lsl #48
    5b84:      	autda	x16, x17
    5b88:      	mov	x17, #0x148             ; =328
    5b8c:      	add	x16, x16, x17
    5b90:      	ldr	x8, [x16]
    5b94:      	mov	w22, #0x1               ; =1
    5b98:      	mov	x1, x21
    5b9c:      	mov	w2, #0x1                ; =1
    5ba0:      	movk	x16, #0xb91, lsl #48
    5ba4:      	blraa	x8, x16
    5ba8:      	mov	x17, x20
    5bac:      	stp	xzr, xzr, [sp, #0x10]
    5bb0:      	str	w22, [sp, #0xc]
    5bb4:      	str	xzr, [sp, #0x20]
    5bb8:      	ldr	x16, [x20]
    5bbc:      	movk	x17, #0xcda1, lsl #48
    5bc0:      	autda	x16, x17
    5bc4:      	mov	x17, x16
    5bc8:      	xpacd	x17
    5bcc:      	cmp	x16, x17
    5bd0:      	b.eq	0x5bd8 <__ZN10AppleA7IOP24_dartMapMemoryDescriptorEP8IOMapperP18IOMemoryDescriptorPy+0xd0>
    5bd4:      	brk	#0xc472
    5bd8:      	add	x8, x16, #0x178
    5bdc:      	ldr	x9, [x16, #0x178]
    5be0:      	add	x1, sp, #0x10
    5be4:      	add	x2, sp, #0x18
    5be8:      	add	x3, sp, #0xc
    5bec:      	mov	x0, x20
    5bf0:      	mov	x17, x8
    5bf4:      	movk	x17, #0x3968, lsl #48
    5bf8:      	blraa	x9, x17
    5bfc:      	cbnz	w0, 0x5c3c <__ZN10AppleA7IOP24_dartMapMemoryDescriptorEP8IOMapperP18IOMemoryDescriptorPy+0x134>
    5c00:      	ldr	x8, [sp, #0x18]
    5c04:      	str	x8, [x19]
    5c08:      	ldr	x8, [sp, #0x28]
    5c0c:      	adrp	x9, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    5c10:      	ldr	x9, [x9, #0xe60]
    5c14:      	ldr	x9, [x9]
    5c18:      	cmp	x9, x8
    5c1c:      	b.ne	0x5c40 <__ZN10AppleA7IOP24_dartMapMemoryDescriptorEP8IOMapperP18IOMemoryDescriptorPy+0x138>
    5c20:      	mov	x0, x20
    5c24:      	ldp	x29, x30, [sp, #0x50]
    5c28:      	ldp	x20, x19, [sp, #0x40]
    5c2c:      	ldp	x22, x21, [sp, #0x30]
    5c30:      	add	sp, sp, #0x60
    5c34:      	retab
    5c38:      	bl	0xa278 <__ZN10AppleA7IOP24_dartMapMemoryDescriptorEP8IOMapperP18IOMemoryDescriptorPy.cold.2>
    5c3c:      	bl	0xa23c <__ZN10AppleA7IOP24_dartMapMemoryDescriptorEP8IOMapperP18IOMemoryDescriptorPy.cold.1>
    5c40:      	bl	0xab2c <_vsnprintf+0xab2c>

0000000000005c44 <__ZN10AppleA7IOP7_isIdleEPj>:
    5c44:      	bti	c
    5c48:      	cbz	x1, 0x5c54 <__ZN10AppleA7IOP7_isIdleEPj+0x10>
    5c4c:      	mov	w8, #-0x1               ; =-1
    5c50:      	str	w8, [x1]
    5c54:      	mov	w0, #0x1                ; =1
    5c58:      	ret

0000000000005c5c <__ZN10AppleA7IOP14_isSingleRangeEP18IOMemoryDescriptor>:
    5c5c:      	bti	c
    5c60:      	pacibsp
    5c64:      	sub	sp, sp, #0x30
    5c68:      	stp	x20, x19, [sp, #0x10]
    5c6c:      	stp	x29, x30, [sp, #0x20]
    5c70:      	add	x29, sp, #0x20
    5c74:      	mov	x19, x1
    5c78:      	str	xzr, [sp, #0x8]
    5c7c:      	ldr	x16, [x1]
    5c80:      	mov	x17, x1
    5c84:      	movk	x17, #0xcda1, lsl #48
    5c88:      	autda	x16, x17
    5c8c:      	mov	x17, #0x158             ; =344
    5c90:      	add	x16, x16, x17
    5c94:      	ldr	x8, [x16]
    5c98:      	add	x2, sp, #0x8
    5c9c:      	mov	x0, x1
    5ca0:      	mov	x1, #0x0                ; =0
    5ca4:      	mov	w3, #0x0                ; =0
    5ca8:      	movk	x16, #0x649a, lsl #48
    5cac:      	blraa	x8, x16
    5cb0:      	mov	x17, x19
    5cb4:      	ldr	x20, [sp, #0x8]
    5cb8:      	ldr	x16, [x19]
    5cbc:      	movk	x17, #0xcda1, lsl #48
    5cc0:      	autda	x16, x17
    5cc4:      	mov	x17, x16
    5cc8:      	xpacd	x17
    5ccc:      	cmp	x16, x17
    5cd0:      	b.eq	0x5cd8 <__ZN10AppleA7IOP14_isSingleRangeEP18IOMemoryDescriptor+0x7c>
    5cd4:      	brk	#0xc472
    5cd8:      	add	x8, x16, #0x1f0
    5cdc:      	ldr	x9, [x16, #0x1f0]
    5ce0:      	mov	x0, x19
    5ce4:      	mov	x17, x8
    5ce8:      	movk	x17, #0xb392, lsl #48
    5cec:      	blraa	x9, x17
    5cf0:      	cmp	x20, x0
    5cf4:      	cset	w0, eq
    5cf8:      	ldp	x29, x30, [sp, #0x20]
    5cfc:      	ldp	x20, x19, [sp, #0x10]
    5d00:      	add	sp, sp, #0x30
    5d04:      	retab

0000000000005d08 <__ZN10AppleA7IOP16_setMapperActiveEb>:
    5d08:      	bti	c
    5d0c:      	ldr	x0, [x0, #0x138]
    5d10:      	cbz	x0, 0x5d60 <__ZN10AppleA7IOP16_setMapperActiveEb+0x58>
    5d14:      	mov	w3, w1
    5d18:      	ldr	x16, [x0]
    5d1c:      	adrp	x1, 0x0 <_vsnprintf>
    5d20:      	add	x1, x1, #0xcec
    5d24:      	mov	x17, x0
    5d28:      	movk	x17, #0xcda1, lsl #48
    5d2c:      	autda	x16, x17
    5d30:      	mov	x17, #0x6f0             ; =1776
    5d34:      	add	x16, x16, x17
    5d38:      	ldr	x8, [x16]
    5d3c:      	mov	x7, x16
    5d40:      	mov	x16, x8
    5d44:      	mov	w2, #0x0                ; =0
    5d48:      	mov	x4, #0x0                ; =0
    5d4c:      	mov	x5, #0x0                ; =0
    5d50:      	mov	x6, #0x0                ; =0
    5d54:      	mov	x17, x7
    5d58:      	movk	x17, #0x5393, lsl #48
    5d5c:      	braa	x16, x17
    5d60:      	ret

0000000000005d64 <__ZN10AppleA7IOP8startCPUEP15IOSlaveFirmware>:
    5d64:      	bti	c
    5d68:      	ldr	x16, [x0]
    5d6c:      	mov	x17, x0
    5d70:      	movk	x17, #0xcda1, lsl #48
    5d74:      	autda	x16, x17
    5d78:      	mov	x17, #0x888             ; =2184
    5d7c:      	add	x16, x16, x17
    5d80:      	ldr	x8, [x16]
    5d84:      	mov	x3, x16
    5d88:      	mov	x16, x8
    5d8c:      	mov	w2, #0x0                ; =0
    5d90:      	mov	x17, x3
    5d94:      	movk	x17, #0x3fb2, lsl #48
    5d98:      	braa	x16, x17

0000000000005d9c <__ZN10AppleA7IOP12ringDoorbellEj>:
    5d9c:      	bti	c
    5da0:      	pacibsp
    5da4:      	sub	sp, sp, #0x30
    5da8:      	stp	x20, x19, [sp, #0x10]
    5dac:      	stp	x29, x30, [sp, #0x20]
    5db0:      	add	x29, sp, #0x20
    5db4:      	mov	w19, #0x2c7             ; =711
    5db8:      	movk	w19, #0xe000, lsl #16
    5dbc:      	ldrb	w8, [x0, #0x108]
    5dc0:      	tbz	w8, #0x0, 0x5df8 <__ZN10AppleA7IOP12ringDoorbellEj+0x5c>
    5dc4:      	cmp	w1, #0x1
    5dc8:      	b.ne	0x5e00 <__ZN10AppleA7IOP12ringDoorbellEj+0x64>
    5dcc:      	ldr	x16, [x0]
    5dd0:      	mov	x17, x0
    5dd4:      	movk	x17, #0xcda1, lsl #48
    5dd8:      	autda	x16, x17
    5ddc:      	mov	x17, #0xa30             ; =2608
    5de0:      	add	x16, x16, x17
    5de4:      	ldr	x8, [x16]
    5de8:      	movk	x16, #0x1f06, lsl #48
    5dec:      	blraa	x8, x16
    5df0:      	mov	w19, #0x0               ; =0
    5df4:      	b	0x5e14 <__ZN10AppleA7IOP12ringDoorbellEj+0x78>
    5df8:      	orr	w19, w19, #0x10
    5dfc:      	b	0x5e14 <__ZN10AppleA7IOP12ringDoorbellEj+0x78>
    5e00:      	ldr	x8, [x0, #0xb0]
    5e04:      	str	x8, [sp]
    5e08:      	adrp	x0, 0x0 <_vsnprintf>
    5e0c:      	add	x0, x0, #0xcf6
    5e10:      	bl	0xab7c <_vsnprintf+0xab7c>
    5e14:      	mov	x0, x19
    5e18:      	ldp	x29, x30, [sp, #0x20]
    5e1c:      	ldp	x20, x19, [sp, #0x10]
    5e20:      	add	sp, sp, #0x30
    5e24:      	retab

0000000000005e28 <__ZN10AppleA7IOP17setDoorbellActionEPFvP8OSObjectPvjES1_S2_j>:
    5e28:      	bti	c
    5e2c:      	pacibsp
    5e30:      	stp	x24, x23, [sp, #-0x40]!
    5e34:      	stp	x22, x21, [sp, #0x10]
    5e38:      	stp	x20, x19, [sp, #0x20]
    5e3c:      	stp	x29, x30, [sp, #0x30]
    5e40:      	add	x29, sp, #0x30
    5e44:      	cbnz	w4, 0x5ed4 <__ZN10AppleA7IOP17setDoorbellActionEPFvP8OSObjectPvjES1_S2_j+0xac>
    5e48:      	mov	x22, x3
    5e4c:      	mov	x21, x2
    5e50:      	mov	x20, x1
    5e54:      	mov	x19, x0
    5e58:      	ldr	x16, [x0]
    5e5c:      	mov	x23, x0
    5e60:      	movk	x23, #0xcda1, lsl #48
    5e64:      	mov	x17, x0
    5e68:      	movk	x17, #0xcda1, lsl #48
    5e6c:      	autda	x16, x17
    5e70:      	mov	x17, #0x960             ; =2400
    5e74:      	add	x16, x16, x17
    5e78:      	ldr	x8, [x16]
    5e7c:      	movk	x16, #0x603f, lsl #48
    5e80:      	blraa	x8, x16
    5e84:      	ldr	x8, [x19, #0xb8]
    5e88:      	cbnz	x8, 0x5e94 <__ZN10AppleA7IOP17setDoorbellActionEPFvP8OSObjectPvjES1_S2_j+0x6c>
    5e8c:      	stp	x21, x22, [x19, #0xc0]
    5e90:      	str	x20, [x19, #0xb8]
    5e94:      	cmp	x8, #0x0
    5e98:      	cset	w20, eq
    5e9c:      	ldr	x16, [x19]
    5ea0:      	autda	x16, x23
    5ea4:      	mov	x17, #0x968             ; =2408
    5ea8:      	add	x16, x16, x17
    5eac:      	ldr	x8, [x16]
    5eb0:      	mov	x0, x19
    5eb4:      	movk	x16, #0x17ae, lsl #48
    5eb8:      	blraa	x8, x16
    5ebc:      	mov	x0, x20
    5ec0:      	ldp	x29, x30, [sp, #0x30]
    5ec4:      	ldp	x20, x19, [sp, #0x20]
    5ec8:      	ldp	x22, x21, [sp, #0x10]
    5ecc:      	ldp	x24, x23, [sp], #0x40
    5ed0:      	retab
    5ed4:      	bl	0xa2b4 <__ZN10AppleA7IOP17setDoorbellActionEPFvP8OSObjectPvjES1_S2_j.cold.1>

0000000000005ed8 <__ZN10AppleA7IOP11physToSlaveEy>:
    5ed8:      	bti	c
    5edc:      	mov	x0, x1
    5ee0:      	ret

0000000000005ee4 <__ZN10AppleA7IOP18slaveMemoryOptionsEv>:
    5ee4:      	bti	c
    5ee8:      	mov	w0, #0x0                ; =0
    5eec:      	ret

0000000000005ef0 <__ZN10AppleA7IOP20slaveMemoryAlignmentEv>:
    5ef0:      	bti	c
    5ef4:      	mov	w0, #0x40               ; =64
    5ef8:      	ret

0000000000005efc <__ZN10AppleA7IOP23enableMailboxInterruptsEb>:
    5efc:      	bti	c
    5f00:      	pacibsp
    5f04:      	stp	x20, x19, [sp, #-0x20]!
    5f08:      	stp	x29, x30, [sp, #0x10]
    5f0c:      	add	x29, sp, #0x10
    5f10:      	ldrb	w8, [x0, #0x121]
    5f14:      	tbz	w8, #0x0, 0x5f24 <__ZN10AppleA7IOP23enableMailboxInterruptsEb+0x28>
    5f18:      	ldp	x29, x30, [sp, #0x10]
    5f1c:      	ldp	x20, x19, [sp], #0x20
    5f20:      	retab
    5f24:      	mov	x19, x0
    5f28:      	ldr	x0, [x0, #0x180]
    5f2c:      	mov	x17, x0
    5f30:      	ldr	x16, [x0]
    5f34:      	movk	x17, #0xcda1, lsl #48
    5f38:      	autda	x16, x17
    5f3c:      	mov	x17, x16
    5f40:      	xpacd	x17
    5f44:      	cmp	x16, x17
    5f48:      	b.eq	0x5f50 <__ZN10AppleA7IOP23enableMailboxInterruptsEb+0x54>
    5f4c:      	brk	#0xc472
    5f50:      	cbz	w1, 0x5fb4 <__ZN10AppleA7IOP23enableMailboxInterruptsEb+0xb8>
    5f54:      	add	x8, x16, #0x170
    5f58:      	ldr	x9, [x16, #0x170]
    5f5c:      	mov	x17, x8
    5f60:      	movk	x17, #0x9b16, lsl #48
    5f64:      	blraa	x9, x17
    5f68:      	ldr	x0, [x19, #0xf0]
    5f6c:      	ldr	x16, [x0]
    5f70:      	mov	x17, x0
    5f74:      	movk	x17, #0xcda1, lsl #48
    5f78:      	autda	x16, x17
    5f7c:      	mov	x17, #0x170             ; =368
    5f80:      	add	x16, x16, x17
    5f84:      	ldr	x8, [x16]
    5f88:      	mov	x1, x16
    5f8c:      	mov	x16, x8
    5f90:      	ldp	x29, x30, [sp, #0x10]
    5f94:      	ldp	x20, x19, [sp], #0x20
    5f98:      	autibsp
    5f9c:      	eor	x17, x30, x30, lsl #1
    5fa0:      	tbz	x17, #0x3e, 0x5fa8 <__ZN10AppleA7IOP23enableMailboxInterruptsEb+0xac>
    5fa4:      	brk	#0xc471
    5fa8:      	mov	x17, x1
    5fac:      	movk	x17, #0x9b16, lsl #48
    5fb0:      	braa	x16, x17
    5fb4:      	add	x8, x16, #0x178
    5fb8:      	ldr	x9, [x16, #0x178]
    5fbc:      	mov	x17, x8
    5fc0:      	movk	x17, #0x9a99, lsl #48
    5fc4:      	blraa	x9, x17
    5fc8:      	ldr	x0, [x19, #0xf0]
    5fcc:      	ldr	x16, [x0]
    5fd0:      	mov	x17, x0
    5fd4:      	movk	x17, #0xcda1, lsl #48
    5fd8:      	autda	x16, x17
    5fdc:      	mov	x17, #0x178             ; =376
    5fe0:      	add	x16, x16, x17
    5fe4:      	ldr	x8, [x16]
    5fe8:      	mov	x1, x16
    5fec:      	mov	x16, x8
    5ff0:      	ldp	x29, x30, [sp, #0x10]
    5ff4:      	ldp	x20, x19, [sp], #0x20
    5ff8:      	autibsp
    5ffc:      	eor	x17, x30, x30, lsl #1
    6000:      	tbz	x17, #0x3e, 0x6008 <__ZN10AppleA7IOP23enableMailboxInterruptsEb+0x10c>
    6004:      	brk	#0xc471
    6008:      	mov	x17, x1
    600c:      	movk	x17, #0x9a99, lsl #48
    6010:      	braa	x16, x17

0000000000006014 <__ZN10AppleA7IOP14_outboxHandlerEP22IOInterruptEventSource>:
    6014:      	bti	c
    6018:      	pacibsp
    601c:      	stp	x20, x19, [sp, #-0x20]!
    6020:      	stp	x29, x30, [sp, #0x10]
    6024:      	add	x29, sp, #0x10
    6028:      	ldr	x8, [x0, #0xb8]
    602c:      	cbz	x8, 0x6060 <__ZN10AppleA7IOP14_outboxHandlerEP22IOInterruptEventSource+0x4c>
    6030:      	mov	x19, x0
    6034:      	add	x0, x0, #0x90
    6038:      	bl	0x96e8 <__ZN18AppleIOPMailboxLog19logReceiveInterruptEv>
    603c:      	ldp	x8, x0, [x19, #0xb8]
    6040:      	ldr	x1, [x19, #0xc8]
    6044:      	mov	w2, #0x0                ; =0
    6048:      	mov	x17, #0x12f7            ; =4855
    604c:      	blraa	x8, x17
    6050:      	mov	w0, #0x0                ; =0
    6054:      	ldp	x29, x30, [sp, #0x10]
    6058:      	ldp	x20, x19, [sp], #0x20
    605c:      	retab
    6060:      	bl	0xa2f0 <__ZN10AppleA7IOP14_outboxHandlerEP22IOInterruptEventSource.cold.1>

0000000000006064 <__ZN10AppleA7IOP14waitForMailboxEj>:
    6064:      	bti	c
    6068:      	pacibsp
    606c:      	sub	sp, sp, #0x50
    6070:      	stp	x24, x23, [sp, #0x10]
    6074:      	stp	x22, x21, [sp, #0x20]
    6078:      	stp	x20, x19, [sp, #0x30]
    607c:      	stp	x29, x30, [sp, #0x40]
    6080:      	add	x29, sp, #0x40
    6084:      	mov	x19, x0
    6088:      	mov	x21, x0
    608c:      	movk	x21, #0xcda1, lsl #48
    6090:      	str	xzr, [sp, #0x8]
    6094:      	ldr	x16, [x0]
    6098:      	mov	x17, x0
    609c:      	movk	x17, #0xcda1, lsl #48
    60a0:      	autda	x16, x17
    60a4:      	mov	x17, #0x9c8             ; =2504
    60a8:      	add	x16, x16, x17
    60ac:      	ldr	x8, [x16]
    60b0:      	mov	w1, #0x1                ; =1
    60b4:      	mov	w2, #0x0                ; =0
    60b8:      	movk	x16, #0x8cfe, lsl #48
    60bc:      	blraa	x8, x16
    60c0:      	ldr	w0, [x19, #0x14c]
    60c4:      	add	x2, sp, #0x8
    60c8:      	mov	w1, #0xca00             ; =51712
    60cc:      	movk	w1, #0x3b9a, lsl #16
    60d0:      	bl	0xab5c <_vsnprintf+0xab5c>
    60d4:      	bl	0xab8c <_vsnprintf+0xab8c>
    60d8:      	mov	x20, x0
    60dc:      	bl	0xab8c <_vsnprintf+0xab8c>
    60e0:      	sub	x22, x0, x20
    60e4:      	ldr	x23, [sp, #0x8]
    60e8:      	ldr	x16, [x19]
    60ec:      	autda	x16, x21
    60f0:      	mov	x17, #0x9f8             ; =2552
    60f4:      	add	x16, x16, x17
    60f8:      	ldr	x8, [x16]
    60fc:      	mov	x0, x19
    6100:      	movk	x16, #0x50f0, lsl #48
    6104:      	blraa	x8, x16
    6108:      	cmp	x22, x23
    610c:      	b.hs	0x611c <__ZN10AppleA7IOP14waitForMailboxEj+0xb8>
    6110:      	tbz	w0, #0x0, 0x60dc <__ZN10AppleA7IOP14waitForMailboxEj+0x78>
    6114:      	mov	w0, #0x0                ; =0
    6118:      	b	0x612c <__ZN10AppleA7IOP14waitForMailboxEj+0xc8>
    611c:      	mov	w8, #0x2d6              ; =726
    6120:      	movk	w8, #0xe000, lsl #16
    6124:      	cmp	w0, #0x0
    6128:      	csel	w0, wzr, w8, ne
    612c:      	ldp	x29, x30, [sp, #0x40]
    6130:      	ldp	x20, x19, [sp, #0x30]
    6134:      	ldp	x22, x21, [sp, #0x20]
    6138:      	ldp	x24, x23, [sp, #0x10]
    613c:      	add	sp, sp, #0x50
    6140:      	retab

0000000000006144 <__ZN10AppleA7IOP10getMailboxEjPvb>:
    6144:      	bti	c
    6148:      	pacibsp
    614c:      	stp	x22, x21, [sp, #-0x30]!
    6150:      	stp	x20, x19, [sp, #0x10]
    6154:      	stp	x29, x30, [sp, #0x20]
    6158:      	add	x29, sp, #0x20
    615c:      	mov	w20, #0x2d7             ; =727
    6160:      	movk	w20, #0xe000, lsl #16
    6164:      	ldrb	w8, [x0, #0x121]
    6168:      	tbz	w8, #0x0, 0x6174 <__ZN10AppleA7IOP10getMailboxEjPvb+0x30>
    616c:      	sub	w20, w20, #0x10
    6170:      	b	0x6268 <__ZN10AppleA7IOP10getMailboxEjPvb+0x124>
    6174:      	mov	x19, x0
    6178:      	ldrb	w8, [x0, #0x108]
    617c:      	tbz	w8, #0x0, 0x6268 <__ZN10AppleA7IOP10getMailboxEjPvb+0x124>
    6180:      	ldrb	w8, [x19, #0x134]
    6184:      	tbnz	w8, #0x0, 0x6268 <__ZN10AppleA7IOP10getMailboxEjPvb+0x124>
    6188:      	mov	x21, x2
    618c:      	ldr	x16, [x19]
    6190:      	mov	x22, x19
    6194:      	movk	x22, #0xcda1, lsl #48
    6198:      	mov	x17, x19
    619c:      	movk	x17, #0xcda1, lsl #48
    61a0:      	autda	x16, x17
    61a4:      	mov	x17, #0x960             ; =2400
    61a8:      	add	x16, x16, x17
    61ac:      	ldr	x8, [x16]
    61b0:      	mov	x0, x19
    61b4:      	movk	x16, #0x603f, lsl #48
    61b8:      	blraa	x8, x16
    61bc:      	ldr	x16, [x19]
    61c0:      	mov	x17, x19
    61c4:      	movk	x17, #0xcda1, lsl #48
    61c8:      	autda	x16, x17
    61cc:      	mov	x17, #0x9e0             ; =2528
    61d0:      	add	x16, x16, x17
    61d4:      	ldr	x8, [x16]
    61d8:      	mov	x0, x19
    61dc:      	movk	x16, #0xdca0, lsl #48
    61e0:      	blraa	x8, x16
    61e4:      	tbz	w0, #0x0, 0x61f0 <__ZN10AppleA7IOP10getMailboxEjPvb+0xac>
    61e8:      	add	w20, w20, #0x1
    61ec:      	b	0x6228 <__ZN10AppleA7IOP10getMailboxEjPvb+0xe4>
    61f0:      	mov	x20, x19
    61f4:      	ldr	x16, [x20], #0x90
    61f8:      	autda	x16, x22
    61fc:      	mov	x17, #0x998             ; =2456
    6200:      	add	x16, x16, x17
    6204:      	ldr	x8, [x16]
    6208:      	mov	x0, x19
    620c:      	mov	x1, x21
    6210:      	movk	x16, #0xa58e, lsl #48
    6214:      	blraa	x8, x16
    6218:      	mov	x0, x20
    621c:      	mov	x1, x21
    6220:      	bl	0x96b8 <__ZN18AppleIOPMailboxLog18logMessageReceivedEPv>
    6224:      	mov	w20, #0x0               ; =0
    6228:      	ldr	x16, [x19]
    622c:      	autda	x16, x22
    6230:      	mov	x17, #0x9e0             ; =2528
    6234:      	add	x16, x16, x17
    6238:      	ldr	x8, [x16]
    623c:      	mov	x0, x19
    6240:      	movk	x16, #0xdca0, lsl #48
    6244:      	blraa	x8, x16
    6248:      	ldr	x16, [x19]
    624c:      	autda	x16, x22
    6250:      	mov	x17, #0x968             ; =2408
    6254:      	add	x16, x16, x17
    6258:      	ldr	x8, [x16]
    625c:      	mov	x0, x19
    6260:      	movk	x16, #0x17ae, lsl #48
    6264:      	blraa	x8, x16
    6268:      	mov	x0, x20
    626c:      	ldp	x29, x30, [sp, #0x20]
    6270:      	ldp	x20, x19, [sp, #0x10]
    6274:      	ldp	x22, x21, [sp], #0x30
    6278:      	retab

000000000000627c <__ZNK10AppleA7IOP19_mailboxesAvailableEv>:
    627c:      	bti	c
    6280:      	mov	x8, x0
    6284:      	mov	w0, #0x2d7              ; =727
    6288:      	movk	w0, #0xe000, lsl #16
    628c:      	ldrb	w9, [x8, #0x121]
    6290:      	tbz	w9, #0x0, 0x629c <__ZNK10AppleA7IOP19_mailboxesAvailableEv+0x20>
    6294:      	sub	w0, w0, #0x10
    6298:      	ret
    629c:      	ldrb	w9, [x8, #0x108]
    62a0:      	tbz	w9, #0x0, 0x62b0 <__ZNK10AppleA7IOP19_mailboxesAvailableEv+0x34>
    62a4:      	ldrb	w8, [x8, #0x134]
    62a8:      	tst	w8, #0x1
    62ac:      	csel	w0, w0, wzr, ne
    62b0:      	ret

00000000000062b4 <__ZN10AppleA7IOP14getMailboxBulkEPvPj>:
    62b4:      	bti	c
    62b8:      	pacibsp
    62bc:      	stp	x24, x23, [sp, #-0x40]!
    62c0:      	stp	x22, x21, [sp, #0x10]
    62c4:      	stp	x20, x19, [sp, #0x20]
    62c8:      	stp	x29, x30, [sp, #0x30]
    62cc:      	add	x29, sp, #0x30
    62d0:      	cbz	x1, 0x6370 <__ZN10AppleA7IOP14getMailboxBulkEPvPj+0xbc>
    62d4:      	mov	x19, x2
    62d8:      	cbz	x2, 0x6374 <__ZN10AppleA7IOP14getMailboxBulkEPvPj+0xc0>
    62dc:      	ldr	w23, [x19]
    62e0:      	cbz	w23, 0x6358 <__ZN10AppleA7IOP14getMailboxBulkEPvPj+0xa4>
    62e4:      	mov	x20, x1
    62e8:      	mov	x21, x0
    62ec:      	mov	x22, #0x0               ; =0
    62f0:      	mov	x24, x0
    62f4:      	movk	x24, #0xcda1, lsl #48
    62f8:      	add	x2, x20, x22, lsl #3
    62fc:      	eor	x16, x20, x2
    6300:      	tst	x16, #0xffc0000000000000
    6304:      	b.eq	0x630c <__ZN10AppleA7IOP14getMailboxBulkEPvPj+0x58>
    6308:      	movk	x2, #0xc8a2, lsl #48
    630c:      	ldr	x16, [x21]
    6310:      	autda	x16, x24
    6314:      	mov	x17, #0x8e8             ; =2280
    6318:      	add	x16, x16, x17
    631c:      	ldr	x8, [x16]
    6320:      	mov	x0, x21
    6324:      	mov	w1, #0x0                ; =0
    6328:      	mov	w3, #0x0                ; =0
    632c:      	movk	x16, #0xd1cf, lsl #48
    6330:      	blraa	x8, x16
    6334:      	cbnz	w0, 0x6348 <__ZN10AppleA7IOP14getMailboxBulkEPvPj+0x94>
    6338:      	add	x22, x22, #0x1
    633c:      	cmp	x23, x22
    6340:      	b.ne	0x62f8 <__ZN10AppleA7IOP14getMailboxBulkEPvPj+0x44>
    6344:      	mov	x22, x23
    6348:      	str	w22, [x19]
    634c:      	cmp	w22, #0x0
    6350:      	csel	w0, w0, wzr, eq
    6354:      	b	0x635c <__ZN10AppleA7IOP14getMailboxBulkEPvPj+0xa8>
    6358:      	mov	w0, #0x0                ; =0
    635c:      	ldp	x29, x30, [sp, #0x30]
    6360:      	ldp	x20, x19, [sp, #0x20]
    6364:      	ldp	x22, x21, [sp, #0x10]
    6368:      	ldp	x24, x23, [sp], #0x40
    636c:      	retab
    6370:      	bl	0xa368 <__ZN10AppleA7IOP14getMailboxBulkEPvPj.cold.2>
    6374:      	bl	0xa32c <__ZN10AppleA7IOP14getMailboxBulkEPvPj.cold.1>

0000000000006378 <__ZN10AppleA7IOP18_enableInboxFilterEv>:
    6378:      	bti	c
    637c:      	ldr	x0, [x0, #0xf0]
    6380:      	ldr	x16, [x0]
    6384:      	mov	x17, x0
    6388:      	movk	x17, #0xcda1, lsl #48
    638c:      	autda	x16, x17
    6390:      	mov	x17, #0x170             ; =368
    6394:      	add	x16, x16, x17
    6398:      	ldr	x8, [x16]
    639c:      	mov	x1, x16
    63a0:      	mov	x16, x8
    63a4:      	mov	x17, x1
    63a8:      	movk	x17, #0x9b16, lsl #48
    63ac:      	braa	x16, x17

00000000000063b0 <__ZN10AppleA7IOP13_inboxHandlerEP22IOInterruptEventSource>:
    63b0:      	bti	c
    63b4:      	pacibsp
    63b8:      	stp	x20, x19, [sp, #-0x20]!
    63bc:      	stp	x29, x30, [sp, #0x10]
    63c0:      	add	x29, sp, #0x10
    63c4:      	mov	x19, x0
    63c8:      	ldr	x16, [x0]
    63cc:      	mov	x17, x0
    63d0:      	movk	x17, #0xcda1, lsl #48
    63d4:      	autda	x16, x17
    63d8:      	mov	x17, #0x950             ; =2384
    63dc:      	add	x16, x16, x17
    63e0:      	ldr	x8, [x16]
    63e4:      	movk	x16, #0xb86a, lsl #48
    63e8:      	blraa	x8, x16
    63ec:      	add	x0, x19, #0x90
    63f0:      	bl	0x9700 <__ZN18AppleIOPMailboxLog20logTransmitInterruptEv>
    63f4:      	add	x0, x19, #0x148
    63f8:      	mov	w1, #0x0                ; =0
    63fc:      	mov	w2, #0x0                ; =0
    6400:      	bl	0xabec <_vsnprintf+0xabec>
    6404:      	ldr	x0, [x19, #0xf0]
    6408:      	mov	x17, x0
    640c:      	ldr	x16, [x0]
    6410:      	movk	x17, #0xcda1, lsl #48
    6414:      	autda	x16, x17
    6418:      	mov	x17, x16
    641c:      	xpacd	x17
    6420:      	cmp	x16, x17
    6424:      	b.eq	0x642c <__ZN10AppleA7IOP13_inboxHandlerEP22IOInterruptEventSource+0x7c>
    6428:      	brk	#0xc472
    642c:      	add	x8, x16, #0x178
    6430:      	ldr	x9, [x16, #0x178]
    6434:      	mov	x17, x8
    6438:      	movk	x17, #0x9a99, lsl #48
    643c:      	blraa	x9, x17
    6440:      	mov	x17, x19
    6444:      	ldr	x16, [x19]
    6448:      	movk	x17, #0xcda1, lsl #48
    644c:      	autda	x16, x17
    6450:      	mov	x17, x16
    6454:      	xpacd	x17
    6458:      	cmp	x16, x17
    645c:      	b.eq	0x6464 <__ZN10AppleA7IOP13_inboxHandlerEP22IOInterruptEventSource+0xb4>
    6460:      	brk	#0xc472
    6464:      	add	x8, x16, #0x958
    6468:      	ldr	x9, [x16, #0x958]
    646c:      	mov	x0, x19
    6470:      	mov	x17, x8
    6474:      	movk	x17, #0xf698, lsl #48
    6478:      	blraa	x9, x17
    647c:      	mov	w0, #0x0                ; =0
    6480:      	ldp	x29, x30, [sp, #0x10]
    6484:      	ldp	x20, x19, [sp], #0x20
    6488:      	retab

000000000000648c <__ZN10AppleA7IOP11postMailboxEjPvjb>:
    648c:      	bti	c
    6490:      	pacibsp
    6494:      	stp	x24, x23, [sp, #-0x40]!
    6498:      	stp	x22, x21, [sp, #0x10]
    649c:      	stp	x20, x19, [sp, #0x20]
    64a0:      	stp	x29, x30, [sp, #0x30]
    64a4:      	add	x29, sp, #0x30
    64a8:      	mov	w21, #0x2d7             ; =727
    64ac:      	movk	w21, #0xe000, lsl #16
    64b0:      	ldrb	w8, [x0, #0x121]
    64b4:      	tbz	w8, #0x0, 0x64c0 <__ZN10AppleA7IOP11postMailboxEjPvjb+0x34>
    64b8:      	sub	w21, w21, #0x10
    64bc:      	b	0x66e4 <__ZN10AppleA7IOP11postMailboxEjPvjb+0x258>
    64c0:      	mov	x19, x0
    64c4:      	ldrb	w8, [x0, #0x108]
    64c8:      	tbz	w8, #0x0, 0x66e4 <__ZN10AppleA7IOP11postMailboxEjPvjb+0x258>
    64cc:      	ldr	w24, [x19, #0x158]
    64d0:      	ldrb	w8, [x19, #0x134]
    64d4:      	tbnz	w8, #0x0, 0x66e4 <__ZN10AppleA7IOP11postMailboxEjPvjb+0x258>
    64d8:      	mov	x22, x4
    64dc:      	mov	x20, x2
    64e0:      	mov	x23, x19
    64e4:      	movk	x23, #0xcda1, lsl #48
    64e8:      	ldr	x16, [x19]
    64ec:      	mov	x17, x19
    64f0:      	movk	x17, #0xcda1, lsl #48
    64f4:      	autda	x16, x17
    64f8:      	mov	x17, #0x950             ; =2384
    64fc:      	add	x16, x16, x17
    6500:      	ldr	x8, [x16]
    6504:      	mov	x0, x19
    6508:      	movk	x16, #0xb86a, lsl #48
    650c:      	blraa	x8, x16
    6510:      	ldr	w8, [x19, #0x148]
    6514:      	cbnz	w8, 0x6638 <__ZN10AppleA7IOP11postMailboxEjPvjb+0x1ac>
    6518:      	ldr	x16, [x19]
    651c:      	autda	x16, x23
    6520:      	mov	x17, #0xa00             ; =2560
    6524:      	add	x16, x16, x17
    6528:      	ldr	x8, [x16]
    652c:      	mov	x0, x19
    6530:      	movk	x16, #0x7a3a, lsl #48
    6534:      	blraa	x8, x16
    6538:      	tbnz	w0, #0x0, 0x6634 <__ZN10AppleA7IOP11postMailboxEjPvjb+0x1a8>
    653c:      	cbz	w22, 0x66fc <__ZN10AppleA7IOP11postMailboxEjPvjb+0x270>
    6540:      	cbz	w24, 0x66fc <__ZN10AppleA7IOP11postMailboxEjPvjb+0x270>
    6544:      	ldrb	w8, [x19, #0x108]
    6548:      	tbz	w8, #0x0, 0x6730 <__ZN10AppleA7IOP11postMailboxEjPvjb+0x2a4>
    654c:      	ldr	w8, [x19, #0x14c]
    6550:      	cbz	w8, 0x656c <__ZN10AppleA7IOP11postMailboxEjPvjb+0xe0>
    6554:      	ldr	w3, [x19, #0x154]
    6558:      	add	x0, x19, #0x148
    655c:      	mov	w1, #0x0                ; =0
    6560:      	mov	w2, #0x1                ; =1
    6564:      	bl	0xab4c <_vsnprintf+0xab4c>
    6568:      	b	0x6578 <__ZN10AppleA7IOP11postMailboxEjPvjb+0xec>
    656c:      	add	x0, x19, #0x148
    6570:      	mov	w1, #0x0                ; =0
    6574:      	bl	0xab3c <_vsnprintf+0xab3c>
    6578:      	ldr	x0, [x19, #0xf0]
    657c:      	ldr	x16, [x0]
    6580:      	mov	x17, x0
    6584:      	movk	x17, #0xcda1, lsl #48
    6588:      	autda	x16, x17
    658c:      	mov	x17, #0x180             ; =384
    6590:      	add	x16, x16, x17
    6594:      	ldr	x8, [x16]
    6598:      	movk	x16, #0x53c8, lsl #48
    659c:      	blraa	x8, x16
    65a0:      	tbnz	w0, #0x0, 0x65c4 <__ZN10AppleA7IOP11postMailboxEjPvjb+0x138>
    65a4:      	ldr	x16, [x19]
    65a8:      	autda	x16, x23
    65ac:      	mov	x17, #0x980             ; =2432
    65b0:      	add	x16, x16, x17
    65b4:      	ldr	x8, [x16]
    65b8:      	mov	x0, x19
    65bc:      	movk	x16, #0xc6dd, lsl #48
    65c0:      	blraa	x8, x16
    65c4:      	ldr	x16, [x19]
    65c8:      	autda	x16, x23
    65cc:      	mov	x17, #0x958             ; =2392
    65d0:      	add	x16, x16, x17
    65d4:      	ldr	x8, [x16]
    65d8:      	mov	x0, x19
    65dc:      	movk	x16, #0xf698, lsl #48
    65e0:      	blraa	x8, x16
    65e4:      	mov	x0, #0x0                ; =0
    65e8:      	bl	0xabdc <_vsnprintf+0xabdc>
    65ec:      	mov	x17, x23
    65f0:      	cmp	w0, #0x1
    65f4:      	cset	w8, eq
    65f8:      	sub	w24, w24, w8
    65fc:      	ldr	x16, [x19]
    6600:      	autda	x16, x17
    6604:      	mov	x17, x16
    6608:      	xpacd	x17
    660c:      	cmp	x16, x17
    6610:      	b.eq	0x6618 <__ZN10AppleA7IOP11postMailboxEjPvjb+0x18c>
    6614:      	brk	#0xc472
    6618:      	add	x8, x16, #0x950
    661c:      	ldr	x9, [x16, #0x950]
    6620:      	mov	x0, x19
    6624:      	mov	x17, x8
    6628:      	movk	x17, #0xb86a, lsl #48
    662c:      	blraa	x9, x17
    6630:      	b	0x6510 <__ZN10AppleA7IOP11postMailboxEjPvjb+0x84>
    6634:      	mov	w8, #0x8                ; =8
    6638:      	sub	w8, w8, #0x1
    663c:      	str	w8, [x19, #0x148]
    6640:      	ldr	x16, [x19]
    6644:      	autda	x16, x23
    6648:      	mov	x17, #0x9a0             ; =2464
    664c:      	add	x16, x16, x17
    6650:      	ldr	x8, [x16]
    6654:      	mov	x0, x19
    6658:      	mov	x1, x20
    665c:      	movk	x16, #0xa50b, lsl #48
    6660:      	blraa	x8, x16
    6664:      	add	x0, x19, #0x90
    6668:      	mov	x1, x20
    666c:      	bl	0x96d0 <__ZN18AppleIOPMailboxLog14logMessageSentEPv>
    6670:      	mov	x17, x23
    6674:      	ldr	x16, [x19]
    6678:      	autda	x16, x17
    667c:      	mov	x17, x16
    6680:      	xpacd	x17
    6684:      	cmp	x16, x17
    6688:      	b.eq	0x6690 <__ZN10AppleA7IOP11postMailboxEjPvjb+0x204>
    668c:      	brk	#0xc472
    6690:      	add	x8, x16, #0x958
    6694:      	ldr	x9, [x16, #0x958]
    6698:      	mov	x0, x19
    669c:      	mov	x17, x8
    66a0:      	movk	x17, #0xf698, lsl #48
    66a4:      	blraa	x9, x17
    66a8:      	mov	x17, x23
    66ac:      	ldr	x16, [x19]
    66b0:      	autda	x16, x17
    66b4:      	mov	x17, x16
    66b8:      	xpacd	x17
    66bc:      	cmp	x16, x17
    66c0:      	b.eq	0x66c8 <__ZN10AppleA7IOP11postMailboxEjPvjb+0x23c>
    66c4:      	brk	#0xc472
    66c8:      	add	x8, x16, #0xa00
    66cc:      	ldr	x9, [x16, #0xa00]
    66d0:      	mov	x0, x19
    66d4:      	mov	x17, x8
    66d8:      	movk	x17, #0x7a3a, lsl #48
    66dc:      	blraa	x9, x17
    66e0:      	mov	w21, #0x0               ; =0
    66e4:      	mov	x0, x21
    66e8:      	ldp	x29, x30, [sp, #0x30]
    66ec:      	ldp	x20, x19, [sp, #0x20]
    66f0:      	ldp	x22, x21, [sp, #0x10]
    66f4:      	ldp	x24, x23, [sp], #0x40
    66f8:      	retab
    66fc:      	ldr	x16, [x19]
    6700:      	autda	x16, x23
    6704:      	mov	x17, #0x958             ; =2392
    6708:      	add	x16, x16, x17
    670c:      	ldr	x8, [x16]
    6710:      	mov	x0, x19
    6714:      	movk	x16, #0xf698, lsl #48
    6718:      	blraa	x8, x16
    671c:      	sub	w8, w21, #0x1
    6720:      	add	w9, w21, #0x4
    6724:      	cmp	w24, #0x0
    6728:      	csel	w21, w8, w9, eq
    672c:      	b	0x66e4 <__ZN10AppleA7IOP11postMailboxEjPvjb+0x258>
    6730:      	bl	0xa3a4 <__ZN10AppleA7IOP11postMailboxEjPvjb.cold.1>

0000000000006734 <__ZN10AppleA7IOP25getWrapperPhysicalAddressEv>:
    6734:      	bti	c
    6738:      	pacibsp
    673c:      	stp	x29, x30, [sp, #-0x10]!
    6740:      	mov	x29, sp
    6744:      	ldr	x0, [x0, #0x170]
    6748:      	cbz	x0, 0x675c <__ZN10AppleA7IOP25getWrapperPhysicalAddressEv+0x28>
    674c:      	bl	0xaa2c <_vsnprintf+0xaa2c>
    6750:      	cbz	x0, 0x6760 <__ZN10AppleA7IOP25getWrapperPhysicalAddressEv+0x2c>
    6754:      	ldp	x29, x30, [sp], #0x10
    6758:      	retab
    675c:      	bl	0xa41c <__ZN10AppleA7IOP25getWrapperPhysicalAddressEv.cold.2>
    6760:      	bl	0xa3e0 <__ZN10AppleA7IOP25getWrapperPhysicalAddressEv.cold.1>

0000000000006764 <__ZNK10AppleA7IOP15mailboxItemSizeEv>:
    6764:      	bti	c
    6768:      	mov	w0, #0x8                ; =8
    676c:      	ret

0000000000006770 <__ZN10AppleA7IOP22getMailboxDebugEntriesEv>:
    6770:      	bti	c
    6774:      	mov	x0, #0x0                ; =0
    6778:      	ret

000000000000677c <__ZN10AppleA7IOP10resetStateEv>:
    677c:      	bti	c
    6780:      	mov	w8, #0x8                ; =8
    6784:      	str	w8, [x0, #0x148]
    6788:      	strb	wzr, [x0, #0x108]
    678c:      	str	xzr, [x0, #0x160]
    6790:      	mov	w0, #0x0                ; =0
    6794:      	ret

0000000000006798 <__ZN10AppleA7IOP21getMailboxDebugStatusEv>:
    6798:      	bti	c
    679c:      	pacibsp
    67a0:      	stp	x24, x23, [sp, #-0x40]!
    67a4:      	stp	x22, x21, [sp, #0x10]
    67a8:      	stp	x20, x19, [sp, #0x20]
    67ac:      	stp	x29, x30, [sp, #0x30]
    67b0:      	add	x29, sp, #0x30
    67b4:      	mov	x20, x0
    67b8:      	mov	x19, #0x0               ; =0
    67bc:      	mov	x21, #0x0               ; =0
    67c0:      	mov	x22, x0
    67c4:      	movk	x22, #0xcda1, lsl #48
    67c8:      	mov	w23, #0x1               ; =1
    67cc:      	ldr	x16, [x20]
    67d0:      	autda	x16, x22
    67d4:      	mov	x17, #0x8f0             ; =2288
    67d8:      	add	x16, x16, x17
    67dc:      	ldr	x8, [x16]
    67e0:      	mov	x0, x20
    67e4:      	mov	x1, x21
    67e8:      	mov	x2, x19
    67ec:      	movk	x16, #0x8eaf, lsl #48
    67f0:      	blraa	x8, x16
    67f4:      	tbnz	w0, #0x1f, 0x6814 <__ZN10AppleA7IOP21getMailboxDebugStatusEv+0x7c>
    67f8:      	tbz	w23, #0x0, 0x681c <__ZN10AppleA7IOP21getMailboxDebugStatusEv+0x84>
    67fc:      	add	w19, w0, #0x1
    6800:      	mov	x0, x19
    6804:      	bl	0xa94c <_vsnprintf+0xa94c>
    6808:      	mov	x21, x0
    680c:      	mov	w23, #0x0               ; =0
    6810:      	cbnz	x0, 0x67cc <__ZN10AppleA7IOP21getMailboxDebugStatusEv+0x34>
    6814:      	mov	x0, #0x0                ; =0
    6818:      	b	0x6838 <__ZN10AppleA7IOP21getMailboxDebugStatusEv+0xa0>
    681c:      	mov	x0, x21
    6820:      	bl	0xaadc <_vsnprintf+0xaadc>
    6824:      	mov	x20, x0
    6828:      	mov	x0, x21
    682c:      	mov	x1, x19
    6830:      	bl	0xa8fc <_vsnprintf+0xa8fc>
    6834:      	mov	x0, x20
    6838:      	ldp	x29, x30, [sp, #0x30]
    683c:      	ldp	x20, x19, [sp, #0x20]
    6840:      	ldp	x22, x21, [sp, #0x10]
    6844:      	ldp	x24, x23, [sp], #0x40
    6848:      	retab

000000000000684c <__ZN10AppleA7IOP16getStructuredLogEv>:
    684c:      	bti	c
    6850:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    6854:      	add	x8, x8, #0x110
    6858:      	add	x1, x8, #0x908
    685c:      	ldr	x16, [x8, #0x908]
    6860:      	mov	x17, x1
    6864:      	movk	x17, #0x300b, lsl #48
    6868:      	braa	x16, x17

000000000000686c <__ZNK10AppleA7IOP23_apInitializesMailboxesEv>:
    686c:      	bti	c
    6870:      	mov	w0, #0x1                ; =1
    6874:      	ret

0000000000006878 <__ZN10AppleA7IOP15_underflowCheckEjjPKc>:
    6878:      	bti	c
    687c:      	tst	w2, w1
    6880:      	b.ne	0x6888 <__ZN10AppleA7IOP15_underflowCheckEjjPKc+0x10>
    6884:      	ret
    6888:      	pacibsp
    688c:      	sub	sp, sp, #0x30
    6890:      	stp	x29, x30, [sp, #0x20]
    6894:      	add	x29, sp, #0x20
    6898:      	mov	w8, #0x1                ; =1
    689c:      	strb	w8, [x0, #0x134]
    68a0:      	mov	w8, #0x410              ; =1040
    68a4:      	adrp	x9, 0x0 <_vsnprintf>
    68a8:      	add	x9, x9, #0x733
    68ac:      	stp	x9, x8, [sp, #0x10]
    68b0:      	stp	x3, x1, [sp]
    68b4:      	adrp	x0, 0x0 <_vsnprintf>
    68b8:      	add	x0, x0, #0xf20
    68bc:      	bl	0xabbc <_vsnprintf+0xabbc>

00000000000068c0 <__ZN10AppleA7IOP21_outboxUnderflowCheckEjj>:
    68c0:      	bti	c
    68c4:      	tst	w2, w1
    68c8:      	b.ne	0x68d0 <__ZN10AppleA7IOP21_outboxUnderflowCheckEjj+0x10>
    68cc:      	ret
    68d0:      	pacibsp
    68d4:      	sub	sp, sp, #0x30
    68d8:      	stp	x29, x30, [sp, #0x20]
    68dc:      	add	x29, sp, #0x20
    68e0:      	mov	w8, #0x1                ; =1
    68e4:      	strb	w8, [x0, #0x134]
    68e8:      	mov	w8, #0x410              ; =1040
    68ec:      	adrp	x9, 0x0 <_vsnprintf>
    68f0:      	add	x9, x9, #0x733
    68f4:      	stp	x9, x8, [sp, #0x10]
    68f8:      	adrp	x8, 0x0 <_vsnprintf>
    68fc:      	add	x8, x8, #0xf45
    6900:      	stp	x8, x1, [sp]
    6904:      	adrp	x0, 0x0 <_vsnprintf>
    6908:      	add	x0, x0, #0xf20
    690c:      	bl	0xabbc <_vsnprintf+0xabbc>

0000000000006910 <__ZN10AppleA7IOP20_inboxUnderflowCheckEjj>:
    6910:      	bti	c
    6914:      	tst	w2, w1
    6918:      	b.ne	0x6920 <__ZN10AppleA7IOP20_inboxUnderflowCheckEjj+0x10>
    691c:      	ret
    6920:      	pacibsp
    6924:      	sub	sp, sp, #0x30
    6928:      	stp	x29, x30, [sp, #0x20]
    692c:      	add	x29, sp, #0x20
    6930:      	mov	w8, #0x1                ; =1
    6934:      	strb	w8, [x0, #0x134]
    6938:      	mov	w8, #0x410              ; =1040
    693c:      	adrp	x9, 0x0 <_vsnprintf>
    6940:      	add	x9, x9, #0x733
    6944:      	stp	x9, x8, [sp, #0x10]
    6948:      	adrp	x8, 0x0 <_vsnprintf>
    694c:      	add	x8, x8, #0xf4c
    6950:      	stp	x8, x1, [sp]
    6954:      	adrp	x0, 0x0 <_vsnprintf>
    6958:      	add	x0, x0, #0xf20
    695c:      	bl	0xabbc <_vsnprintf+0xabbc>

0000000000006960 <__ZNK10AppleA7IOP25_inboxEmptyInterruptIndexEv>:
    6960:      	bti	c
    6964:      	mov	w0, #0x1                ; =1
    6968:      	ret

000000000000696c <__ZNK10AppleA7IOP29_outboxNotEmptyInterruptIndexEv>:
    696c:      	bti	c
    6970:      	mov	w0, #0x2                ; =2
    6974:      	ret

0000000000006978 <__ZN10AppleA7IOP21_get_integer_propertyEP15IORegistryEntryPKcPj>:
    6978:      	bti	c
    697c:      	pacibsp
    6980:      	stp	x22, x21, [sp, #-0x30]!
    6984:      	stp	x20, x19, [sp, #0x10]
    6988:      	stp	x29, x30, [sp, #0x20]
    698c:      	add	x29, sp, #0x20
    6990:      	mov	x19, x2
    6994:      	ldr	x16, [x0]
    6998:      	mov	x17, x0
    699c:      	movk	x17, #0xcda1, lsl #48
    69a0:      	autda	x16, x17
    69a4:      	mov	x17, #0x2d8             ; =728
    69a8:      	add	x16, x16, x17
    69ac:      	ldr	x8, [x16]
    69b0:      	movk	x16, #0x37a5, lsl #48
    69b4:      	blraa	x8, x16
    69b8:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    69bc:      	ldr	x8, [x8, #0xe48]
    69c0:      	ldr	x1, [x8]
    69c4:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    69c8:      	cbz	x0, 0x6a64 <__ZN10AppleA7IOP21_get_integer_propertyEP15IORegistryEntryPKcPj+0xec>
    69cc:      	mov	x20, x0
    69d0:      	ldr	x16, [x0]
    69d4:      	mov	x17, x0
    69d8:      	movk	x17, #0xcda1, lsl #48
    69dc:      	autda	x16, x17
    69e0:      	mov	x17, #0x160             ; =352
    69e4:      	add	x16, x16, x17
    69e8:      	ldr	x8, [x16]
    69ec:      	movk	x16, #0xbb9b, lsl #48
    69f0:      	blraa	x8, x16
    69f4:      	cmp	w0, #0x4
    69f8:      	b.hs	0x6a04 <__ZN10AppleA7IOP21_get_integer_propertyEP15IORegistryEntryPKcPj+0x8c>
    69fc:      	mov	w0, #0x0                ; =0
    6a00:      	b	0x6a64 <__ZN10AppleA7IOP21_get_integer_propertyEP15IORegistryEntryPKcPj+0xec>
    6a04:      	mov	x22, x20
    6a08:      	movk	x22, #0xcda1, lsl #48
    6a0c:      	ldr	x16, [x20]
    6a10:      	autda	x16, x22
    6a14:      	mov	x17, #0x198             ; =408
    6a18:      	add	x16, x16, x17
    6a1c:      	ldr	x8, [x16]
    6a20:      	mov	x0, x20
    6a24:      	movk	x16, #0xd240, lsl #48
    6a28:      	blraa	x8, x16
    6a2c:      	mov	x21, x0
    6a30:      	ldr	x16, [x20]
    6a34:      	autda	x16, x22
    6a38:      	mov	x17, #0x160             ; =352
    6a3c:      	add	x16, x16, x17
    6a40:      	ldr	x8, [x16]
    6a44:      	mov	x0, x20
    6a48:      	movk	x16, #0xbb9b, lsl #48
    6a4c:      	blraa	x8, x16
    6a50:      	cmp	w0, #0x3
    6a54:      	b.ls	0x6a74 <__ZN10AppleA7IOP21_get_integer_propertyEP15IORegistryEntryPKcPj+0xfc>
    6a58:      	ldr	w8, [x21]
    6a5c:      	str	w8, [x19]
    6a60:      	mov	w0, #0x1                ; =1
    6a64:      	ldp	x29, x30, [sp, #0x20]
    6a68:      	ldp	x20, x19, [sp, #0x10]
    6a6c:      	ldp	x22, x21, [sp], #0x30
    6a70:      	retab
    6a74:      	brk	#0x800

0000000000006a78 <__ZN10AppleA7IOP29_get_integer_property_defaultEP15IORegistryEntryPKcj>:
    6a78:      	bti	c
    6a7c:      	pacibsp
    6a80:      	sub	sp, sp, #0x30
    6a84:      	stp	x20, x19, [sp, #0x10]
    6a88:      	stp	x29, x30, [sp, #0x20]
    6a8c:      	add	x29, sp, #0x20
    6a90:      	mov	x19, x2
    6a94:      	str	wzr, [sp, #0xc]
    6a98:      	add	x2, sp, #0xc
    6a9c:      	bl	0x6978 <__ZN10AppleA7IOP21_get_integer_propertyEP15IORegistryEntryPKcPj>
    6aa0:      	ldr	w8, [sp, #0xc]
    6aa4:      	cmp	w0, #0x0
    6aa8:      	csel	w0, w8, w19, ne
    6aac:      	ldp	x29, x30, [sp, #0x20]
    6ab0:      	ldp	x20, x19, [sp, #0x10]
    6ab4:      	add	sp, sp, #0x30
    6ab8:      	retab

0000000000006abc <__ZN10AppleA7IOP7stopCPUEv>:
    6abc:      	bti	c
    6ac0:      	ldr	x16, [x0]
    6ac4:      	mov	x17, x0
    6ac8:      	movk	x17, #0xcda1, lsl #48
    6acc:      	autda	x16, x17
    6ad0:      	mov	x17, #0x8c8             ; =2248
    6ad4:      	add	x16, x16, x17
    6ad8:      	ldr	x8, [x16]
    6adc:      	mov	x3, x16
    6ae0:      	mov	x16, x8
    6ae4:      	mov	w1, #0x0                ; =0
    6ae8:      	mov	w2, #0x0                ; =0
    6aec:      	mov	x17, x3
    6af0:      	movk	x17, #0xcbe4, lsl #48
    6af4:      	braa	x16, x17

0000000000006af8 <__ZN10AppleA7IOP7stopCPUEb>:
    6af8:      	bti	c
    6afc:      	ldr	x16, [x0]
    6b00:      	mov	x17, x0
    6b04:      	movk	x17, #0xcda1, lsl #48
    6b08:      	autda	x16, x17
    6b0c:      	mov	x17, #0x8c8             ; =2248
    6b10:      	add	x16, x16, x17
    6b14:      	ldr	x8, [x16]
    6b18:      	mov	x3, x16
    6b1c:      	mov	x16, x8
    6b20:      	mov	w2, #0x0                ; =0
    6b24:      	mov	x17, x3
    6b28:      	movk	x17, #0xcbe4, lsl #48
    6b2c:      	braa	x16, x17

0000000000006b30 <__ZN8AppleIOP10logTimeoutEj>:
    6b30:      	bti	c
    6b34:      	mov	w1, w1
    6b38:      	add	x0, x0, #0x90
    6b3c:      	b	0x9718 <__ZN18AppleIOPMailboxLog10logTimeoutEy>

0000000000006b40 <__ZN8AppleIOP10_lockInboxEv>:
    6b40:      	bti	c
    6b44:      	pacibsp
    6b48:      	stp	x22, x21, [sp, #-0x30]!
    6b4c:      	stp	x20, x19, [sp, #0x10]
    6b50:      	stp	x29, x30, [sp, #0x20]
    6b54:      	add	x29, sp, #0x20
    6b58:      	mov	x19, x0
    6b5c:      	ldr	x20, [x0, #0xd0]
    6b60:      	mov	w0, #0x0                ; =0
    6b64:      	bl	0xabac <_vsnprintf+0xabac>
    6b68:      	mov	x21, x0
    6b6c:      	mov	x0, x20
    6b70:      	bl	0xa97c <_vsnprintf+0xa97c>
    6b74:      	str	w21, [x19, #0xd8]
    6b78:      	ldp	x29, x30, [sp, #0x20]
    6b7c:      	ldp	x20, x19, [sp, #0x10]
    6b80:      	ldp	x22, x21, [sp], #0x30
    6b84:      	retab

0000000000006b88 <__ZN8AppleIOP12_unlockInboxEv>:
    6b88:      	bti	c
    6b8c:      	pacibsp
    6b90:      	stp	x20, x19, [sp, #-0x20]!
    6b94:      	stp	x29, x30, [sp, #0x10]
    6b98:      	add	x29, sp, #0x10
    6b9c:      	ldr	x8, [x0, #0xd0]
    6ba0:      	ldr	w19, [x0, #0xd8]
    6ba4:      	mov	x0, x8
    6ba8:      	bl	0xa98c <_vsnprintf+0xa98c>
    6bac:      	mov	x0, x19
    6bb0:      	ldp	x29, x30, [sp, #0x10]
    6bb4:      	ldp	x20, x19, [sp], #0x20
    6bb8:      	autibsp
    6bbc:      	eor	x16, x30, x30, lsl #1
    6bc0:      	tbz	x16, #0x3e, 0x6bc8 <__ZN8AppleIOP12_unlockInboxEv+0x40>
    6bc4:      	brk	#0xc471
    6bc8:      	b	0xabac <_vsnprintf+0xabac>

0000000000006bcc <__ZN8AppleIOP11_lockOutboxEv>:
    6bcc:      	bti	c
    6bd0:      	pacibsp
    6bd4:      	stp	x22, x21, [sp, #-0x30]!
    6bd8:      	stp	x20, x19, [sp, #0x10]
    6bdc:      	stp	x29, x30, [sp, #0x20]
    6be0:      	add	x29, sp, #0x20
    6be4:      	mov	x19, x0
    6be8:      	ldr	x20, [x0, #0xe0]
    6bec:      	mov	w0, #0x0                ; =0
    6bf0:      	bl	0xabac <_vsnprintf+0xabac>
    6bf4:      	mov	x21, x0
    6bf8:      	mov	x0, x20
    6bfc:      	bl	0xa97c <_vsnprintf+0xa97c>
    6c00:      	str	w21, [x19, #0xe8]
    6c04:      	ldp	x29, x30, [sp, #0x20]
    6c08:      	ldp	x20, x19, [sp, #0x10]
    6c0c:      	ldp	x22, x21, [sp], #0x30
    6c10:      	retab

0000000000006c14 <__ZN8AppleIOP13_unlockOutboxEv>:
    6c14:      	bti	c
    6c18:      	pacibsp
    6c1c:      	stp	x20, x19, [sp, #-0x20]!
    6c20:      	stp	x29, x30, [sp, #0x10]
    6c24:      	add	x29, sp, #0x10
    6c28:      	ldr	x8, [x0, #0xe0]
    6c2c:      	ldr	w19, [x0, #0xe8]
    6c30:      	mov	x0, x8
    6c34:      	bl	0xa98c <_vsnprintf+0xa98c>
    6c38:      	mov	x0, x19
    6c3c:      	ldp	x29, x30, [sp, #0x10]
    6c40:      	ldp	x20, x19, [sp], #0x20
    6c44:      	autibsp
    6c48:      	eor	x16, x30, x30, lsl #1
    6c4c:      	tbz	x16, #0x3e, 0x6c54 <__ZN8AppleIOP13_unlockOutboxEv+0x40>
    6c50:      	brk	#0xc471
    6c54:      	b	0xabac <_vsnprintf+0xabac>

0000000000006c58 <__ZN10AppleA7IOP4_regEj>:
    6c58:      	bti	c
    6c5c:      	ldr	x8, [x0, #0x100]
    6c60:      	ldr	w0, [x8, w1, uxtw]
    6c64:      	ret

0000000000006c68 <__ZN10AppleA7IOP9MetaClassD0Ev>:
    6c68:      	bti	c
    6c6c:      	b	0xaa4c <_vsnprintf+0xaa4c>

0000000000006c70 <__GLOBAL__sub_I_AppleA7IOP.cpp>:
    6c70:      	bti	c
    6c74:      	pacibsp
    6c78:      	stp	x29, x30, [sp, #-0x10]!
    6c7c:      	mov	x29, sp
    6c80:      	adrp	x0, 0xc000 <_kmod_info>
    6c84:      	add	x0, x0, #0xd8
    6c88:      	adrp	x1, 0x0 <_vsnprintf>
    6c8c:      	add	x1, x1, #0x5d8
    6c90:      	adrp	x2, 0xc000 <_kmod_info>
    6c94:      	add	x2, x2, #0x150
    6c98:      	mov	w3, #0x188              ; =392
    6c9c:      	bl	0xaa3c <_vsnprintf+0xaa3c>
    6ca0:      	adrp	x16, 0x10000 <_vsnprintf+0x10000>
    6ca4:      	add	x16, x16, #0xad0
    6ca8:      	add	x16, x16, #0x10
    6cac:      	mov	x17, x0
    6cb0:      	movk	x17, #0xcda1, lsl #48
    6cb4:      	pacda	x16, x17
    6cb8:      	str	x16, [x0]
    6cbc:      	ldp	x29, x30, [sp], #0x10
    6cc0:      	retab

0000000000006cc4 <__GLOBAL__D_a>:
    6cc4:      	bti	c
    6cc8:      	adrp	x0, 0xc000 <_kmod_info>
    6ccc:      	add	x0, x0, #0xd8
    6cd0:      	b	0xaa4c <_vsnprintf+0xaa4c>

0000000000006cd4 <_OUTLINED_FUNCTION_0>:
    6cd4:      	stp	x8, x9, [sp, #0x10]
    6cd8:      	adrp	x8, 0x0 <_vsnprintf>
    6cdc:      	add	x8, x8, #0x6ef
    6ce0:      	adrp	x9, 0x0 <_vsnprintf>
    6ce4:      	add	x9, x9, #0x64a
    6ce8:      	stp	x9, x8, [sp]
    6cec:      	adrp	x0, 0x0 <_vsnprintf>
    6cf0:      	add	x0, x0, #0x625
    6cf4:      	eor	x16, x30, x30, lsl #1
    6cf8:      	tbz	x16, #0x3e, 0x6d00 <_OUTLINED_FUNCTION_0+0x2c>
    6cfc:      	brk	#0xc471
    6d00:      	b	0xabbc <_vsnprintf+0xabbc>

0000000000006d04 <_OUTLINED_FUNCTION_1>:
    6d04:      	stp	x8, x9, [sp, #0x10]
    6d08:      	adrp	x8, 0x0 <_vsnprintf>
    6d0c:      	add	x8, x8, #0xb84
    6d10:      	adrp	x9, 0x0 <_vsnprintf>
    6d14:      	add	x9, x9, #0x64a
    6d18:      	stp	x9, x8, [sp]
    6d1c:      	adrp	x0, 0x0 <_vsnprintf>
    6d20:      	add	x0, x0, #0x625
    6d24:      	eor	x16, x30, x30, lsl #1
    6d28:      	tbz	x16, #0x3e, 0x6d30 <_OUTLINED_FUNCTION_1+0x2c>
    6d2c:      	brk	#0xc471
    6d30:      	b	0xabbc <_vsnprintf+0xabbc>

0000000000006d34 <_OUTLINED_FUNCTION_2>:
    6d34:      	adrp	x9, 0x0 <_vsnprintf>
    6d38:      	add	x9, x9, #0x64a
    6d3c:      	stp	x9, x8, [sp]
    6d40:      	adrp	x0, 0x0 <_vsnprintf>
    6d44:      	add	x0, x0, #0x625
    6d48:      	eor	x16, x30, x30, lsl #1
    6d4c:      	tbz	x16, #0x3e, 0x6d54 <_OUTLINED_FUNCTION_2+0x20>
    6d50:      	brk	#0xc471
    6d54:      	b	0xabbc <_vsnprintf+0xabbc>

0000000000006d58 <_OUTLINED_FUNCTION_3>:
    6d58:      	adrp	x9, 0x0 <_vsnprintf>
    6d5c:      	add	x9, x9, #0x733
    6d60:      	stp	x9, x8, [sp]
    6d64:      	adrp	x0, 0x0 <_vsnprintf>
    6d68:      	add	x0, x0, #0xf52
    6d6c:      	eor	x16, x30, x30, lsl #1
    6d70:      	tbz	x16, #0x3e, 0x6d78 <_OUTLINED_FUNCTION_3+0x20>
    6d74:      	brk	#0xc471
    6d78:      	b	0xabbc <_vsnprintf+0xabbc>

0000000000006d7c <__ZN13AppleA7IOPNub9MetaClassC1Ev>:
    6d7c:      	bti	c
    6d80:      	pacibsp
    6d84:      	stp	x29, x30, [sp, #-0x10]!
    6d88:      	mov	x29, sp
    6d8c:      	adrp	x1, 0x1000 <_vsnprintf+0x1000>
    6d90:      	add	x1, x1, #0x16c
    6d94:      	adrp	x2, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    6d98:      	ldr	x2, [x2, #0xe50]
    6d9c:      	mov	w3, #0x98               ; =152
    6da0:      	bl	0xaa3c <_vsnprintf+0xaa3c>
    6da4:      	adrp	x16, 0x11000 <__ZTV13AppleA7IOPNub+0x418>
    6da8:      	add	x16, x16, #0x480
    6dac:      	add	x16, x16, #0x10
    6db0:      	mov	x17, x0
    6db4:      	movk	x17, #0xcda1, lsl #48
    6db8:      	pacda	x16, x17
    6dbc:      	str	x16, [x0]
    6dc0:      	ldp	x29, x30, [sp], #0x10
    6dc4:      	retab

0000000000006dc8 <__ZN13AppleA7IOPNub9MetaClassD1Ev>:
    6dc8:      	bti	c
    6dcc:      	b	0xaa4c <_vsnprintf+0xaa4c>

0000000000006dd0 <__ZN13AppleA7IOPNubC2EPK11OSMetaClass>:
    6dd0:      	bti	c
    6dd4:      	pacibsp
    6dd8:      	stp	x29, x30, [sp, #-0x10]!
    6ddc:      	mov	x29, sp
    6de0:      	bl	0xaaec <_vsnprintf+0xaaec>
    6de4:      	adrp	x16, 0x10000 <_vsnprintf+0x10000>
    6de8:      	add	x16, x16, #0xbe8
    6dec:      	add	x16, x16, #0x10
    6df0:      	mov	x17, x0
    6df4:      	movk	x17, #0xcda1, lsl #48
    6df8:      	pacda	x16, x17
    6dfc:      	str	x16, [x0]
    6e00:      	ldp	x29, x30, [sp], #0x10
    6e04:      	retab

0000000000006e08 <__ZN13AppleA7IOPNubC1EPK11OSMetaClass>:
    6e08:      	bti	c
    6e0c:      	pacibsp
    6e10:      	stp	x29, x30, [sp, #-0x10]!
    6e14:      	mov	x29, sp
    6e18:      	bl	0xaaec <_vsnprintf+0xaaec>
    6e1c:      	adrp	x16, 0x10000 <_vsnprintf+0x10000>
    6e20:      	add	x16, x16, #0xbe8
    6e24:      	add	x16, x16, #0x10
    6e28:      	mov	x17, x0
    6e2c:      	movk	x17, #0xcda1, lsl #48
    6e30:      	pacda	x16, x17
    6e34:      	str	x16, [x0]
    6e38:      	ldp	x29, x30, [sp], #0x10
    6e3c:      	retab

0000000000006e40 <__ZN13AppleA7IOPNubD2Ev>:
    6e40:      	bti	c
    6e44:      	b	0xaafc <_vsnprintf+0xaafc>

0000000000006e48 <__ZN13AppleA7IOPNubD1Ev>:
    6e48:      	bti	c
    6e4c:      	b	0xaafc <_vsnprintf+0xaafc>

0000000000006e50 <__ZN13AppleA7IOPNubD0Ev>:
    6e50:      	bti	c
    6e54:      	pacibsp
    6e58:      	stp	x20, x19, [sp, #-0x20]!
    6e5c:      	stp	x29, x30, [sp, #0x10]
    6e60:      	add	x29, sp, #0x10
    6e64:      	mov	x19, x0
    6e68:      	bl	0xaafc <_vsnprintf+0xaafc>
    6e6c:      	adrp	x0, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    6e70:      	add	x0, x0, #0xbe0
    6e74:      	mov	x1, x19
    6e78:      	mov	w2, #0x98               ; =152
    6e7c:      	ldp	x29, x30, [sp, #0x10]
    6e80:      	ldp	x20, x19, [sp], #0x20
    6e84:      	autibsp
    6e88:      	eor	x16, x30, x30, lsl #1
    6e8c:      	tbz	x16, #0x3e, 0x6e94 <__ZN13AppleA7IOPNubD0Ev+0x44>
    6e90:      	brk	#0xc471
    6e94:      	b	0xa9bc <_vsnprintf+0xa9bc>

0000000000006e98 <__ZN13AppleA7IOPNubdlEPvm>:
    6e98:      	bti	c
    6e9c:      	mov	x2, x1
    6ea0:      	mov	x1, x0
    6ea4:      	adrp	x0, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    6ea8:      	add	x0, x0, #0xbe0
    6eac:      	b	0xa9bc <_vsnprintf+0xa9bc>

0000000000006eb0 <__ZNK13AppleA7IOPNub12getMetaClassEv>:
    6eb0:      	bti	c
    6eb4:      	adrp	x0, 0xc000 <_kmod_info>
    6eb8:      	add	x0, x0, #0x100
    6ebc:      	ret

0000000000006ec0 <__ZN13AppleA7IOPNub9MetaClassC2Ev>:
    6ec0:      	bti	c
    6ec4:      	pacibsp
    6ec8:      	stp	x29, x30, [sp, #-0x10]!
    6ecc:      	mov	x29, sp
    6ed0:      	adrp	x1, 0x1000 <_vsnprintf+0x1000>
    6ed4:      	add	x1, x1, #0x16c
    6ed8:      	adrp	x2, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    6edc:      	ldr	x2, [x2, #0xe50]
    6ee0:      	mov	w3, #0x98               ; =152
    6ee4:      	bl	0xaa3c <_vsnprintf+0xaa3c>
    6ee8:      	adrp	x16, 0x11000 <__ZTV13AppleA7IOPNub+0x418>
    6eec:      	add	x16, x16, #0x480
    6ef0:      	add	x16, x16, #0x10
    6ef4:      	mov	x17, x0
    6ef8:      	movk	x17, #0xcda1, lsl #48
    6efc:      	pacda	x16, x17
    6f00:      	str	x16, [x0]
    6f04:      	ldp	x29, x30, [sp], #0x10
    6f08:      	retab

0000000000006f0c <__ZNK13AppleA7IOPNub9MetaClass5allocEv>:
    6f0c:      	bti	c
    6f10:      	pacibsp
    6f14:      	stp	x20, x19, [sp, #-0x20]!
    6f18:      	stp	x29, x30, [sp, #0x10]
    6f1c:      	add	x29, sp, #0x10
    6f20:      	adrp	x0, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    6f24:      	add	x0, x0, #0xbe0
    6f28:      	mov	w1, #0x98               ; =152
    6f2c:      	bl	0xa9cc <_vsnprintf+0xa9cc>
    6f30:      	mov	x19, x0
    6f34:      	adrp	x20, 0xc000 <_kmod_info>
    6f38:      	add	x20, x20, #0x100
    6f3c:      	mov	x1, x20
    6f40:      	bl	0xaaec <_vsnprintf+0xaaec>
    6f44:      	adrp	x16, 0x10000 <_vsnprintf+0x10000>
    6f48:      	add	x16, x16, #0xbe8
    6f4c:      	add	x16, x16, #0x10
    6f50:      	mov	x17, x0
    6f54:      	movk	x17, #0xcda1, lsl #48
    6f58:      	pacda	x16, x17
    6f5c:      	str	x16, [x0]
    6f60:      	mov	x0, x20
    6f64:      	bl	0xab0c <_vsnprintf+0xab0c>
    6f68:      	mov	x0, x19
    6f6c:      	ldp	x29, x30, [sp, #0x10]
    6f70:      	ldp	x20, x19, [sp], #0x20
    6f74:      	retab

0000000000006f78 <__ZN13AppleA7IOPNubnwEm>:
    6f78:      	bti	c
    6f7c:      	mov	x1, x0
    6f80:      	adrp	x0, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    6f84:      	add	x0, x0, #0xbe0
    6f88:      	b	0xa9cc <_vsnprintf+0xa9cc>

0000000000006f8c <__ZN13AppleA7IOPNubC1Ev>:
    6f8c:      	bti	c
    6f90:      	pacibsp
    6f94:      	stp	x20, x19, [sp, #-0x20]!
    6f98:      	stp	x29, x30, [sp, #0x10]
    6f9c:      	add	x29, sp, #0x10
    6fa0:      	mov	x19, x0
    6fa4:      	adrp	x20, 0xc000 <_kmod_info>
    6fa8:      	add	x20, x20, #0x100
    6fac:      	mov	x1, x20
    6fb0:      	bl	0xaaec <_vsnprintf+0xaaec>
    6fb4:      	adrp	x16, 0x10000 <_vsnprintf+0x10000>
    6fb8:      	add	x16, x16, #0xbe8
    6fbc:      	add	x16, x16, #0x10
    6fc0:      	mov	x17, x0
    6fc4:      	movk	x17, #0xcda1, lsl #48
    6fc8:      	pacda	x16, x17
    6fcc:      	str	x16, [x0]
    6fd0:      	mov	x0, x20
    6fd4:      	bl	0xab0c <_vsnprintf+0xab0c>
    6fd8:      	mov	x0, x19
    6fdc:      	ldp	x29, x30, [sp, #0x10]
    6fe0:      	ldp	x20, x19, [sp], #0x20
    6fe4:      	retab

0000000000006fe8 <__ZN13AppleA7IOPNubC2Ev>:
    6fe8:      	bti	c
    6fec:      	pacibsp
    6ff0:      	stp	x20, x19, [sp, #-0x20]!
    6ff4:      	stp	x29, x30, [sp, #0x10]
    6ff8:      	add	x29, sp, #0x10
    6ffc:      	mov	x19, x0
    7000:      	adrp	x20, 0xc000 <_kmod_info>
    7004:      	add	x20, x20, #0x100
    7008:      	mov	x1, x20
    700c:      	bl	0xaaec <_vsnprintf+0xaaec>
    7010:      	adrp	x16, 0x10000 <_vsnprintf+0x10000>
    7014:      	add	x16, x16, #0xbe8
    7018:      	add	x16, x16, #0x10
    701c:      	mov	x17, x0
    7020:      	movk	x17, #0xcda1, lsl #48
    7024:      	pacda	x16, x17
    7028:      	str	x16, [x0]
    702c:      	mov	x0, x20
    7030:      	bl	0xab0c <_vsnprintf+0xab0c>
    7034:      	mov	x0, x19
    7038:      	ldp	x29, x30, [sp, #0x10]
    703c:      	ldp	x20, x19, [sp], #0x20
    7040:      	retab

0000000000007044 <__ZN13AppleA7IOPNub17withRegistryEntryEP15IORegistryEntryP9IOService>:
    7044:      	bti	c
    7048:      	pacibsp
    704c:      	sub	sp, sp, #0x50
    7050:      	stp	x22, x21, [sp, #0x20]
    7054:      	stp	x20, x19, [sp, #0x30]
    7058:      	stp	x29, x30, [sp, #0x40]
    705c:      	add	x29, sp, #0x40
    7060:      	mov	x20, x1
    7064:      	mov	x21, x0
    7068:      	adrp	x0, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    706c:      	add	x0, x0, #0xbe0
    7070:      	mov	w1, #0x98               ; =152
    7074:      	bl	0xa9cc <_vsnprintf+0xa9cc>
    7078:      	mov	x19, x0
    707c:      	adrp	x22, 0xc000 <_kmod_info>
    7080:      	add	x22, x22, #0x100
    7084:      	mov	x1, x22
    7088:      	bl	0xaaec <_vsnprintf+0xaaec>
    708c:      	adrp	x16, 0x10000 <_vsnprintf+0x10000>
    7090:      	add	x16, x16, #0xbe8
    7094:      	add	x16, x16, #0x10
    7098:      	mov	x17, x0
    709c:      	movk	x17, #0xcda1, lsl #48
    70a0:      	pacda	x16, x17
    70a4:      	str	x16, [x0]
    70a8:      	mov	x0, x22
    70ac:      	bl	0xab0c <_vsnprintf+0xab0c>
    70b0:      	mov	x17, x19
    70b4:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    70b8:      	ldr	x8, [x8, #0xe68]
    70bc:      	ldr	x2, [x8]
    70c0:      	ldr	x16, [x19]
    70c4:      	movk	x17, #0xcda1, lsl #48
    70c8:      	autda	x16, x17
    70cc:      	mov	x17, x16
    70d0:      	xpacd	x17
    70d4:      	cmp	x16, x17
    70d8:      	b.eq	0x70e0 <__ZN13AppleA7IOPNub17withRegistryEntryEP15IORegistryEntryP9IOService+0x9c>
    70dc:      	brk	#0xc472
    70e0:      	add	x8, x16, #0x410
    70e4:      	ldr	x9, [x16, #0x410]
    70e8:      	mov	x0, x19
    70ec:      	mov	x1, x21
    70f0:      	mov	x17, x8
    70f4:      	movk	x17, #0x550c, lsl #48
    70f8:      	blraa	x9, x17
    70fc:      	tbz	w0, #0x0, 0x7180 <__ZN13AppleA7IOPNub17withRegistryEntryEP15IORegistryEntryP9IOService+0x13c>
    7100:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    7104:      	add	x8, x8, #0x100
    7108:      	ldr	x1, [x8]
    710c:      	mov	x0, x20
    7110:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    7114:      	str	x0, [x19, #0x88]
    7118:      	cbz	x0, 0x719c <__ZN13AppleA7IOPNub17withRegistryEntryEP15IORegistryEntryP9IOService+0x158>
    711c:      	ldr	x16, [x20]
    7120:      	mov	x17, x20
    7124:      	movk	x17, #0xcda1, lsl #48
    7128:      	autda	x16, x17
    712c:      	mov	x17, #0x6b0             ; =1712
    7130:      	add	x16, x16, x17
    7134:      	ldr	x8, [x16]
    7138:      	mov	x0, x20
    713c:      	movk	x16, #0x93b7, lsl #48
    7140:      	blraa	x8, x16
    7144:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    7148:      	ldr	x8, [x8, #0xe40]
    714c:      	ldr	x1, [x8]
    7150:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    7154:      	str	x0, [x19, #0x90]
    7158:      	cbz	x0, 0x71a4 <__ZN13AppleA7IOPNub17withRegistryEntryEP15IORegistryEntryP9IOService+0x160>
    715c:      	mov	w8, #0x2f               ; =47
    7160:      	adrp	x9, 0x1000 <_vsnprintf+0x1000>
    7164:      	add	x9, x9, #0x1a1
    7168:      	stp	x8, x19, [sp, #0x8]
    716c:      	str	x9, [sp]
    7170:      	adrp	x0, 0x1000 <_vsnprintf+0x1000>
    7174:      	add	x0, x0, #0x214
    7178:      	bl	0xa93c <_vsnprintf+0xa93c>
    717c:      	b	0x71e4 <__ZN13AppleA7IOPNub17withRegistryEntryEP15IORegistryEntryP9IOService+0x1a0>
    7180:      	mov	w8, #0x21               ; =33
    7184:      	adrp	x9, 0x1000 <_vsnprintf+0x1000>
    7188:      	add	x9, x9, #0x1a1
    718c:      	stp	x9, x8, [sp]
    7190:      	adrp	x0, 0x1000 <_vsnprintf+0x1000>
    7194:      	add	x0, x0, #0x1b3
    7198:      	b	0x71bc <__ZN13AppleA7IOPNub17withRegistryEntryEP15IORegistryEntryP9IOService+0x178>
    719c:      	mov	w8, #0x27               ; =39
    71a0:      	b	0x71a8 <__ZN13AppleA7IOPNub17withRegistryEntryEP15IORegistryEntryP9IOService+0x164>
    71a4:      	mov	w8, #0x2b               ; =43
    71a8:      	adrp	x9, 0x1000 <_vsnprintf+0x1000>
    71ac:      	add	x9, x9, #0x1a1
    71b0:      	stp	x9, x8, [sp]
    71b4:      	adrp	x0, 0x1000 <_vsnprintf+0x1000>
    71b8:      	add	x0, x0, #0x1df
    71bc:      	bl	0xa93c <_vsnprintf+0xa93c>
    71c0:      	mov	x8, x19
    71c4:      	movk	x8, #0xcda1, lsl #48
    71c8:      	ldr	x16, [x19]
    71cc:      	autda	x16, x8
    71d0:      	ldr	x8, [x16, #0x28]!
    71d4:      	mov	x0, x19
    71d8:      	movk	x16, #0x3a87, lsl #48
    71dc:      	blraa	x8, x16
    71e0:      	mov	x19, #0x0               ; =0
    71e4:      	mov	x0, x19
    71e8:      	ldp	x29, x30, [sp, #0x40]
    71ec:      	ldp	x20, x19, [sp, #0x30]
    71f0:      	ldp	x22, x21, [sp, #0x20]
    71f4:      	add	sp, sp, #0x50
    71f8:      	retab

00000000000071fc <__ZNK13AppleA7IOPNub11compareNameEP8OSStringPS1_>:
    71fc:      	bti	c
    7200:      	pacibsp
    7204:      	stp	x22, x21, [sp, #-0x30]!
    7208:      	stp	x20, x19, [sp, #0x10]
    720c:      	stp	x29, x30, [sp, #0x20]
    7210:      	add	x29, sp, #0x20
    7214:      	mov	x19, x2
    7218:      	mov	x20, x1
    721c:      	mov	x21, x0
    7220:      	bl	0xa9ec <_vsnprintf+0xa9ec>
    7224:      	tbz	w0, #0x0, 0x723c <__ZNK13AppleA7IOPNub11compareNameEP8OSStringPS1_+0x40>
    7228:      	mov	w0, #0x1                ; =1
    722c:      	ldp	x29, x30, [sp, #0x20]
    7230:      	ldp	x20, x19, [sp, #0x10]
    7234:      	ldp	x22, x21, [sp], #0x30
    7238:      	retab
    723c:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    7240:      	ldr	x8, [x8, #0xe58]
    7244:      	add	x3, x8, #0x3d0
    7248:      	ldr	x16, [x8, #0x3d0]
    724c:      	mov	x0, x21
    7250:      	mov	x1, x20
    7254:      	mov	x2, x19
    7258:      	ldp	x29, x30, [sp, #0x20]
    725c:      	ldp	x20, x19, [sp, #0x10]
    7260:      	ldp	x22, x21, [sp], #0x30
    7264:      	autibsp
    7268:      	eor	x17, x30, x30, lsl #1
    726c:      	tbz	x17, #0x3e, 0x7274 <__ZNK13AppleA7IOPNub11compareNameEP8OSStringPS1_+0x78>
    7270:      	brk	#0xc471
    7274:      	mov	x17, x3
    7278:      	movk	x17, #0x617d, lsl #48
    727c:      	braa	x16, x17

0000000000007280 <__ZN13AppleA7IOPNub13matchLocationEP9IOService>:
    7280:      	bti	c
    7284:      	ret

0000000000007288 <__ZN13AppleA7IOPNub9MetaClassD0Ev>:
    7288:      	bti	c
    728c:      	b	0xaa4c <_vsnprintf+0xaa4c>

0000000000007290 <__GLOBAL__sub_I_AppleA7IOPNub.cpp>:
    7290:      	bti	c
    7294:      	pacibsp
    7298:      	stp	x29, x30, [sp, #-0x10]!
    729c:      	mov	x29, sp
    72a0:      	adrp	x0, 0xc000 <_kmod_info>
    72a4:      	add	x0, x0, #0x100
    72a8:      	adrp	x1, 0x1000 <_vsnprintf+0x1000>
    72ac:      	add	x1, x1, #0x16c
    72b0:      	adrp	x2, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    72b4:      	ldr	x2, [x2, #0xe50]
    72b8:      	mov	w3, #0x98               ; =152
    72bc:      	bl	0xaa3c <_vsnprintf+0xaa3c>
    72c0:      	adrp	x16, 0x11000 <__ZTV13AppleA7IOPNub+0x418>
    72c4:      	add	x16, x16, #0x480
    72c8:      	add	x16, x16, #0x10
    72cc:      	mov	x17, x0
    72d0:      	movk	x17, #0xcda1, lsl #48
    72d4:      	pacda	x16, x17
    72d8:      	str	x16, [x0]
    72dc:      	ldp	x29, x30, [sp], #0x10
    72e0:      	retab

00000000000072e4 <__GLOBAL__D_a>:
    72e4:      	bti	c
    72e8:      	adrp	x0, 0xc000 <_kmod_info>
    72ec:      	add	x0, x0, #0x100
    72f0:      	b	0xaa4c <_vsnprintf+0xaa4c>

00000000000072f4 <__ZN20AppleIOPBufferWriterC2EPcm>:
    72f4:      	bti	c
    72f8:      	stp	x1, x2, [x0]
    72fc:      	str	xzr, [x0, #0x10]
    7300:      	ret

0000000000007304 <__ZN20AppleIOPBufferWriterC1EPcm>:
    7304:      	bti	c
    7308:      	stp	x1, x2, [x0]
    730c:      	str	xzr, [x0, #0x10]
    7310:      	ret

0000000000007314 <__ZNK20AppleIOPBufferWriter9remainingEv>:
    7314:      	bti	c
    7318:      	ldp	x8, x9, [x0, #0x8]
    731c:      	sub	x0, x8, x9
    7320:      	ret

0000000000007324 <__ZNK20AppleIOPBufferWriter4usedEv>:
    7324:      	bti	c
    7328:      	ldr	x0, [x0, #0x10]
    732c:      	ret

0000000000007330 <__ZN20AppleIOPBufferWriter7consumeEm>:
    7330:      	bti	c
    7334:      	ldp	x8, x9, [x0, #0x8]
    7338:      	sub	x8, x8, x9
    733c:      	cmp	x8, x1
    7340:      	csel	x8, x8, x1, lo
    7344:      	add	x8, x8, x9
    7348:      	str	x8, [x0, #0x10]
    734c:      	ret

0000000000007350 <__ZNK20AppleIOPBufferWriter7currentEv>:
    7350:      	bti	c
    7354:      	ldp	x9, x8, [x0, #0x8]
    7358:      	cmp	x8, x9
    735c:      	b.hi	0x737c <__ZNK20AppleIOPBufferWriter7currentEv+0x2c>
    7360:      	ldr	x9, [x0]
    7364:      	cmp	x8, w8, sxtw
    7368:      	add	x0, x9, w8, sxtw
    736c:      	add	x16, x9, x8
    7370:      	movk	x16, #0x2bad, lsl #48
    7374:      	csel	x0, x0, x16, eq
    7378:      	ret
    737c:      	brk	#0x800

0000000000007380 <__ZN20AppleIOPBufferWriter5writeEPKcz>:
    7380:      	bti	c
    7384:      	pacibsp
    7388:      	sub	sp, sp, #0x30
    738c:      	stp	x20, x19, [sp, #0x10]
    7390:      	stp	x29, x30, [sp, #0x20]
    7394:      	add	x29, sp, #0x20
    7398:      	ldp	x8, x9, [x0, #0x8]
    739c:      	cmp	x8, x9
    73a0:      	b.lo	0x7410 <__ZN20AppleIOPBufferWriter5writeEPKcz+0x90>
    73a4:      	mov	x2, x1
    73a8:      	mov	x19, x0
    73ac:      	add	x8, x29, #0x10
    73b0:      	str	x8, [sp, #0x8]
    73b4:      	ldp	x9, x8, [x0, #0x8]
    73b8:      	subs	x1, x9, x8
    73bc:      	b.lo	0x740c <__ZN20AppleIOPBufferWriter5writeEPKcz+0x8c>
    73c0:      	ldr	x9, [x19]
    73c4:      	cmp	x8, w8, sxtw
    73c8:      	add	x0, x9, w8, sxtw
    73cc:      	add	x16, x9, x8
    73d0:      	movk	x16, #0x2bad, lsl #48
    73d4:      	csel	x0, x0, x16, eq
    73d8:      	ldr	x3, [sp, #0x8]
    73dc:      	bl	0xabfc <_vsnprintf+0xabfc>
    73e0:      	bic	w8, w0, w0, asr #31
    73e4:      	ldp	x9, x10, [x19, #0x8]
    73e8:      	sub	x9, x9, x10
    73ec:      	cmp	x9, x8
    73f0:      	csel	x8, x9, x8, lo
    73f4:      	add	x8, x8, x10
    73f8:      	str	x8, [x19, #0x10]
    73fc:      	ldp	x29, x30, [sp, #0x20]
    7400:      	ldp	x20, x19, [sp, #0x10]
    7404:      	add	sp, sp, #0x30
    7408:      	retab
    740c:      	brk	#0x800
    7410:      	bl	0xa458 <__ZN20AppleIOPBufferWriter5writeEPKcz.cold.1>

0000000000007414 <__ZN19AppleWrapperMailbox9MetaClassC1Ev>:
    7414:      	bti	c
    7418:      	pacibsp
    741c:      	stp	x29, x30, [sp, #-0x10]!
    7420:      	mov	x29, sp
    7424:      	adrp	x1, 0x1000 <_vsnprintf+0x1000>
    7428:      	add	x1, x1, #0x348
    742c:      	adrp	x2, 0xc000 <_kmod_info>
    7430:      	add	x2, x2, #0x150
    7434:      	mov	w3, #0x160              ; =352
    7438:      	bl	0xaa3c <_vsnprintf+0xaa3c>
    743c:      	adrp	x16, 0x11000 <__ZTV13AppleA7IOPNub+0x418>
    7440:      	add	x16, x16, #0xff8
    7444:      	add	x16, x16, #0x10
    7448:      	mov	x17, x0
    744c:      	movk	x17, #0xcda1, lsl #48
    7450:      	pacda	x16, x17
    7454:      	str	x16, [x0]
    7458:      	ldp	x29, x30, [sp], #0x10
    745c:      	retab

0000000000007460 <__ZN19AppleWrapperMailbox9MetaClassD1Ev>:
    7460:      	bti	c
    7464:      	b	0xaa4c <_vsnprintf+0xaa4c>

0000000000007468 <__ZN19AppleWrapperMailboxC2EPK11OSMetaClass>:
    7468:      	bti	c
    746c:      	pacibsp
    7470:      	stp	x29, x30, [sp, #-0x10]!
    7474:      	mov	x29, sp
    7478:      	bl	0x8f34 <__ZN8AppleIOPC2EPK11OSMetaClass>
    747c:      	adrp	x16, 0x11000 <__ZTV13AppleA7IOPNub+0x418>
    7480:      	add	x16, x16, #0x598
    7484:      	add	x16, x16, #0x10
    7488:      	mov	x17, x0
    748c:      	movk	x17, #0xcda1, lsl #48
    7490:      	pacda	x16, x17
    7494:      	str	x16, [x0]
    7498:      	strb	wzr, [x0, #0x108]
    749c:      	str	xzr, [x0, #0x138]
    74a0:      	str	wzr, [x0, #0x140]
    74a4:      	ldp	x29, x30, [sp], #0x10
    74a8:      	retab

00000000000074ac <__ZN19AppleWrapperMailboxD2Ev>:
    74ac:      	bti	c
    74b0:      	b	0x8f74 <__ZN8AppleIOPD2Ev>

00000000000074b4 <__ZNK19AppleWrapperMailbox12getMetaClassEv>:
    74b4:      	bti	c
    74b8:      	adrp	x0, 0xc000 <_kmod_info>
    74bc:      	add	x0, x0, #0x128
    74c0:      	ret

00000000000074c4 <__ZN19AppleWrapperMailbox9MetaClassC2Ev>:
    74c4:      	bti	c
    74c8:      	pacibsp
    74cc:      	stp	x29, x30, [sp, #-0x10]!
    74d0:      	mov	x29, sp
    74d4:      	adrp	x1, 0x1000 <_vsnprintf+0x1000>
    74d8:      	add	x1, x1, #0x348
    74dc:      	adrp	x2, 0xc000 <_kmod_info>
    74e0:      	add	x2, x2, #0x150
    74e4:      	mov	w3, #0x160              ; =352
    74e8:      	bl	0xaa3c <_vsnprintf+0xaa3c>
    74ec:      	adrp	x16, 0x11000 <__ZTV13AppleA7IOPNub+0x418>
    74f0:      	add	x16, x16, #0xff8
    74f4:      	add	x16, x16, #0x10
    74f8:      	mov	x17, x0
    74fc:      	movk	x17, #0xcda1, lsl #48
    7500:      	pacda	x16, x17
    7504:      	str	x16, [x0]
    7508:      	ldp	x29, x30, [sp], #0x10
    750c:      	retab

0000000000007510 <__ZNK19AppleWrapperMailbox9MetaClass5allocEv>:
    7510:      	bti	c
    7514:      	mov	x0, #0x0                ; =0
    7518:      	ret

000000000000751c <__ZN19AppleWrapperMailboxnwEm>:
    751c:      	bti	c
    7520:      	mov	x1, x0
    7524:      	adrp	x0, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    7528:      	add	x0, x0, #0xc20
    752c:      	b	0xa9cc <_vsnprintf+0xa9cc>

0000000000007530 <__ZN19AppleWrapperMailboxdlEPvm>:
    7530:      	bti	c
    7534:      	mov	x2, x1
    7538:      	mov	x1, x0
    753c:      	adrp	x0, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    7540:      	add	x0, x0, #0xc20
    7544:      	b	0xa9bc <_vsnprintf+0xa9bc>

0000000000007548 <__ZN19AppleWrapperMailbox5startEP9IOService>:
    7548:      	bti	c
    754c:      	pacibsp
    7550:      	sub	sp, sp, #0x50
    7554:      	stp	x24, x23, [sp, #0x10]
    7558:      	stp	x22, x21, [sp, #0x20]
    755c:      	stp	x20, x19, [sp, #0x30]
    7560:      	stp	x29, x30, [sp, #0x40]
    7564:      	add	x29, sp, #0x40
    7568:      	mov	x19, x1
    756c:      	mov	x20, x0
    7570:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    7574:      	add	x8, x8, #0x110
    7578:      	add	x9, x8, #0x600
    757c:      	ldr	x8, [x8, #0x600]
    7580:      	mov	x17, x9
    7584:      	movk	x17, #0x3c68, lsl #48
    7588:      	blraa	x8, x17
    758c:      	mov	x21, x0
    7590:      	cbz	w0, 0x7b58 <__ZN19AppleWrapperMailbox5startEP9IOService+0x610>
    7594:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    7598:      	ldr	x8, [x8, #0xe40]
    759c:      	ldr	x1, [x8]
    75a0:      	mov	x0, x19
    75a4:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    75a8:      	str	x0, [x20, #0xf8]
    75ac:      	cbz	x0, 0x7b78 <__ZN19AppleWrapperMailbox5startEP9IOService+0x630>
    75b0:      	ldr	x16, [x0]
    75b4:      	mov	x17, x0
    75b8:      	movk	x17, #0xcda1, lsl #48
    75bc:      	autda	x16, x17
    75c0:      	mov	x17, #0x2d8             ; =728
    75c4:      	add	x16, x16, x17
    75c8:      	ldr	x8, [x16]
    75cc:      	adrp	x1, 0x0 <_vsnprintf>
    75d0:      	add	x1, x1, #0x742
    75d4:      	movk	x16, #0x37a5, lsl #48
    75d8:      	blraa	x8, x16
    75dc:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    75e0:      	ldr	x8, [x8, #0xe48]
    75e4:      	ldr	x22, [x8]
    75e8:      	mov	x1, x22
    75ec:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    75f0:      	cbz	x0, 0x7654 <__ZN19AppleWrapperMailbox5startEP9IOService+0x10c>
    75f4:      	mov	x23, x0
    75f8:      	ldr	x16, [x0]
    75fc:      	mov	x17, x0
    7600:      	movk	x17, #0xcda1, lsl #48
    7604:      	autda	x16, x17
    7608:      	mov	x17, #0x160             ; =352
    760c:      	add	x16, x16, x17
    7610:      	ldr	x8, [x16]
    7614:      	movk	x16, #0xbb9b, lsl #48
    7618:      	blraa	x8, x16
    761c:      	cmp	w0, #0x3
    7620:      	b.ls	0x7b90 <__ZN19AppleWrapperMailbox5startEP9IOService+0x648>
    7624:      	mov	x8, x23
    7628:      	movk	x8, #0xcda1, lsl #48
    762c:      	ldr	x16, [x23]
    7630:      	autda	x16, x8
    7634:      	mov	x17, #0x198             ; =408
    7638:      	add	x16, x16, x17
    763c:      	ldr	x8, [x16]
    7640:      	mov	x0, x23
    7644:      	movk	x16, #0xd240, lsl #48
    7648:      	blraa	x8, x16
    764c:      	mov	x2, x0
    7650:      	b	0x765c <__ZN19AppleWrapperMailbox5startEP9IOService+0x114>
    7654:      	adrp	x2, 0x0 <_vsnprintf>
    7658:      	add	x2, x2, #0x762
    765c:      	str	x2, [x20, #0xb0]
    7660:      	ldr	x16, [x20]
    7664:      	mov	x17, x20
    7668:      	movk	x17, #0xcda1, lsl #48
    766c:      	autda	x16, x17
    7670:      	mov	x17, #0x290             ; =656
    7674:      	add	x16, x16, x17
    7678:      	ldr	x8, [x16]
    767c:      	adrp	x1, 0x0 <_vsnprintf>
    7680:      	add	x1, x1, #0x742
    7684:      	mov	x0, x20
    7688:      	movk	x16, #0x1814, lsl #48
    768c:      	blraa	x8, x16
    7690:      	adrp	x1, 0x0 <_vsnprintf>
    7694:      	add	x1, x1, #0x76a
    7698:      	mov	x0, x20
    769c:      	mov	x2, #0x0                ; =0
    76a0:      	bl	0x7b94 <__ZN19AppleWrapperMailbox20publishNumberToIORegEPKcy>
    76a4:      	mov	x17, x20
    76a8:      	ldr	x16, [x20]
    76ac:      	movk	x17, #0xcda1, lsl #48
    76b0:      	autda	x16, x17
    76b4:      	mov	x17, x16
    76b8:      	xpacd	x17
    76bc:      	cmp	x16, x17
    76c0:      	b.eq	0x76c8 <__ZN19AppleWrapperMailbox5startEP9IOService+0x180>
    76c4:      	brk	#0xc472
    76c8:      	add	x8, x16, #0x920
    76cc:      	ldr	x9, [x16, #0x920]
    76d0:      	mov	x0, x20
    76d4:      	mov	x17, x8
    76d8:      	movk	x17, #0x5ff7, lsl #48
    76dc:      	blraa	x9, x17
    76e0:      	bl	0xa90c <_vsnprintf+0xa90c>
    76e4:      	str	x0, [x20, #0x118]
    76e8:      	bl	0xa96c <_vsnprintf+0xa96c>
    76ec:      	str	x0, [x20, #0xd0]
    76f0:      	bl	0xa96c <_vsnprintf+0xa96c>
    76f4:      	str	x0, [x20, #0xe0]
    76f8:      	ldr	x8, [x20, #0x118]
    76fc:      	cbz	x8, 0x7b74 <__ZN19AppleWrapperMailbox5startEP9IOService+0x62c>
    7700:      	ldr	x8, [x20, #0xd0]
    7704:      	cbz	x8, 0x7b74 <__ZN19AppleWrapperMailbox5startEP9IOService+0x62c>
    7708:      	cbz	x0, 0x7b74 <__ZN19AppleWrapperMailbox5startEP9IOService+0x62c>
    770c:      	mov	x24, x20
    7710:      	movk	x24, #0xcda1, lsl #48
    7714:      	ldr	x16, [x20]
    7718:      	autda	x16, x24
    771c:      	mov	x17, #0x928             ; =2344
    7720:      	add	x16, x16, x17
    7724:      	ldr	x8, [x16]
    7728:      	mov	x0, x20
    772c:      	movk	x16, #0xc746, lsl #48
    7730:      	blraa	x8, x16
    7734:      	mov	x1, x0
    7738:      	ldr	x2, [x20, #0xb0]
    773c:      	add	x0, x20, #0x90
    7740:      	mov	w3, #0x80               ; =128
    7744:      	bl	0x921c <__ZN18AppleIOPMailboxLog4initEjPKcj>
    7748:      	ldr	x0, [x20, #0xf8]
    774c:      	mov	x17, x0
    7750:      	ldr	x16, [x0]
    7754:      	movk	x17, #0xcda1, lsl #48
    7758:      	autda	x16, x17
    775c:      	mov	x17, x16
    7760:      	xpacd	x17
    7764:      	cmp	x16, x17
    7768:      	b.eq	0x7770 <__ZN19AppleWrapperMailbox5startEP9IOService+0x228>
    776c:      	brk	#0xc472
    7770:      	add	x8, x16, #0x710
    7774:      	ldr	x9, [x16, #0x710]
    7778:      	mov	w1, #0x0                ; =0
    777c:      	mov	w2, #0x0                ; =0
    7780:      	mov	x17, x8
    7784:      	movk	x17, #0xd52d, lsl #48
    7788:      	blraa	x9, x17
    778c:      	str	x0, [x20, #0x148]
    7790:      	cbz	x0, 0x7b7c <__ZN19AppleWrapperMailbox5startEP9IOService+0x634>
    7794:      	ldr	x16, [x0]
    7798:      	mov	x17, x0
    779c:      	movk	x17, #0xcda1, lsl #48
    77a0:      	autda	x16, x17
    77a4:      	mov	x17, #0x138             ; =312
    77a8:      	add	x16, x16, x17
    77ac:      	ldr	x8, [x16]
    77b0:      	movk	x16, #0x34f6, lsl #48
    77b4:      	blraa	x8, x16
    77b8:      	str	x0, [x20, #0x100]
    77bc:      	cbz	x0, 0x7b80 <__ZN19AppleWrapperMailbox5startEP9IOService+0x638>
    77c0:      	ldr	x16, [x20]
    77c4:      	autda	x16, x24
    77c8:      	mov	x17, #0x9b0             ; =2480
    77cc:      	add	x16, x16, x17
    77d0:      	ldr	x8, [x16]
    77d4:      	mov	x17, x16
    77d8:      	mov	x16, x8
    77dc:      	movk	x17, #0x5eb5, lsl #48
    77e0:      	autia	x16, x17
    77e4:      	mov	x17, x16
    77e8:      	xpaci	x17
    77ec:      	cmp	x16, x17
    77f0:      	b.eq	0x77f8 <__ZN19AppleWrapperMailbox5startEP9IOService+0x2b0>
    77f4:      	brk	#0xc470
    77f8:      	mov	x17, #0xe4fe            ; =58622
    77fc:      	pacia	x16, x17
    7800:      	mov	x23, x16
    7804:      	cbnz	x16, 0x7860 <__ZN19AppleWrapperMailbox5startEP9IOService+0x318>
    7808:      	adrp	x16, 0x7000 <__ZN13AppleA7IOPNubC2Ev+0x18>
    780c:      	add	x16, x16, #0xc5c
    7810:      	mov	x17, #0xa83d            ; =43069
    7814:      	pacia	x16, x17
    7818:      	mov	x1, x16
    781c:      	mov	x0, x20
    7820:      	mov	x2, #0x0                ; =0
    7824:      	bl	0xaa8c <_vsnprintf+0xaa8c>
    7828:      	cbz	x0, 0x785c <__ZN19AppleWrapperMailbox5startEP9IOService+0x314>
    782c:      	mov	x16, x0
    7830:      	mov	x17, #0x4a27            ; =18983
    7834:      	autia	x16, x17
    7838:      	mov	x17, x16
    783c:      	xpaci	x17
    7840:      	cmp	x16, x17
    7844:      	b.eq	0x784c <__ZN19AppleWrapperMailbox5startEP9IOService+0x304>
    7848:      	brk	#0xc470
    784c:      	mov	x17, #0xe4fe            ; =58622
    7850:      	pacia	x16, x17
    7854:      	mov	x23, x16
    7858:      	b	0x7860 <__ZN19AppleWrapperMailbox5startEP9IOService+0x318>
    785c:      	mov	x23, #0x0               ; =0
    7860:      	ldr	x16, [x20]
    7864:      	autda	x16, x24
    7868:      	mov	x17, #0xa40             ; =2624
    786c:      	add	x16, x16, x17
    7870:      	ldr	x8, [x16]
    7874:      	mov	x0, x20
    7878:      	movk	x16, #0x9e42, lsl #48
    787c:      	blraa	x8, x16
    7880:      	mov	x4, x0
    7884:      	mov	x0, x20
    7888:      	mov	x1, #0x0                ; =0
    788c:      	mov	x2, x23
    7890:      	mov	x3, x19
    7894:      	bl	0xaaac <_vsnprintf+0xaaac>
    7898:      	str	x0, [x20, #0x158]
    789c:      	cbz	x0, 0x7b84 <__ZN19AppleWrapperMailbox5startEP9IOService+0x63c>
    78a0:      	ldr	x16, [x20]
    78a4:      	autda	x16, x24
    78a8:      	mov	x17, #0x9a8             ; =2472
    78ac:      	add	x16, x16, x17
    78b0:      	ldr	x8, [x16]
    78b4:      	mov	x17, x16
    78b8:      	mov	x16, x8
    78bc:      	movk	x17, #0x49eb, lsl #48
    78c0:      	autia	x16, x17
    78c4:      	mov	x17, x16
    78c8:      	xpaci	x17
    78cc:      	cmp	x16, x17
    78d0:      	b.eq	0x78d8 <__ZN19AppleWrapperMailbox5startEP9IOService+0x390>
    78d4:      	brk	#0xc470
    78d8:      	mov	x17, #0xe4fe            ; =58622
    78dc:      	pacia	x16, x17
    78e0:      	mov	x23, x16
    78e4:      	cbnz	x16, 0x7940 <__ZN19AppleWrapperMailbox5startEP9IOService+0x3f8>
    78e8:      	adrp	x16, 0x7000 <__ZN13AppleA7IOPNubC2Ev+0x18>
    78ec:      	add	x16, x16, #0xc90
    78f0:      	mov	x17, #0xa83d            ; =43069
    78f4:      	pacia	x16, x17
    78f8:      	mov	x1, x16
    78fc:      	mov	x0, x20
    7900:      	mov	x2, #0x0                ; =0
    7904:      	bl	0xaa8c <_vsnprintf+0xaa8c>
    7908:      	cbz	x0, 0x793c <__ZN19AppleWrapperMailbox5startEP9IOService+0x3f4>
    790c:      	mov	x16, x0
    7910:      	mov	x17, #0x4a27            ; =18983
    7914:      	autia	x16, x17
    7918:      	mov	x17, x16
    791c:      	xpaci	x17
    7920:      	cmp	x16, x17
    7924:      	b.eq	0x792c <__ZN19AppleWrapperMailbox5startEP9IOService+0x3e4>
    7928:      	brk	#0xc470
    792c:      	mov	x17, #0xe4fe            ; =58622
    7930:      	pacia	x16, x17
    7934:      	mov	x23, x16
    7938:      	b	0x7940 <__ZN19AppleWrapperMailbox5startEP9IOService+0x3f8>
    793c:      	mov	x23, #0x0               ; =0
    7940:      	ldr	x16, [x20]
    7944:      	autda	x16, x24
    7948:      	mov	x17, #0xa38             ; =2616
    794c:      	add	x16, x16, x17
    7950:      	ldr	x8, [x16]
    7954:      	mov	x0, x20
    7958:      	movk	x16, #0x2bb8, lsl #48
    795c:      	blraa	x8, x16
    7960:      	mov	x4, x0
    7964:      	mov	x0, x20
    7968:      	mov	x1, #0x0                ; =0
    796c:      	mov	x2, x23
    7970:      	mov	x3, x19
    7974:      	bl	0xaaac <_vsnprintf+0xaaac>
    7978:      	str	x0, [x20, #0xf0]
    797c:      	cbz	x0, 0x7b88 <__ZN19AppleWrapperMailbox5startEP9IOService+0x640>
    7980:      	ldr	x16, [x20]
    7984:      	autda	x16, x24
    7988:      	mov	x17, #0x6b8             ; =1720
    798c:      	add	x16, x16, x17
    7990:      	ldr	x8, [x16]
    7994:      	mov	x0, x20
    7998:      	movk	x16, #0x638e, lsl #48
    799c:      	blraa	x8, x16
    79a0:      	ldr	x1, [x20, #0x158]
    79a4:      	ldr	x16, [x0]
    79a8:      	mov	x17, x0
    79ac:      	movk	x17, #0xcda1, lsl #48
    79b0:      	autda	x16, x17
    79b4:      	mov	x17, #0x160             ; =352
    79b8:      	add	x16, x16, x17
    79bc:      	ldr	x8, [x16]
    79c0:      	movk	x16, #0x11e8, lsl #48
    79c4:      	blraa	x8, x16
    79c8:      	mov	x17, x24
    79cc:      	ldr	x16, [x20]
    79d0:      	autda	x16, x17
    79d4:      	mov	x17, x16
    79d8:      	xpacd	x17
    79dc:      	cmp	x16, x17
    79e0:      	b.eq	0x79e8 <__ZN19AppleWrapperMailbox5startEP9IOService+0x4a0>
    79e4:      	brk	#0xc472
    79e8:      	add	x8, x16, #0x6b8
    79ec:      	ldr	x9, [x16, #0x6b8]
    79f0:      	mov	x0, x20
    79f4:      	mov	x17, x8
    79f8:      	movk	x17, #0x638e, lsl #48
    79fc:      	blraa	x9, x17
    7a00:      	mov	x17, x0
    7a04:      	ldr	x1, [x20, #0xf0]
    7a08:      	ldr	x16, [x0]
    7a0c:      	movk	x17, #0xcda1, lsl #48
    7a10:      	autda	x16, x17
    7a14:      	mov	x17, x16
    7a18:      	xpacd	x17
    7a1c:      	cmp	x16, x17
    7a20:      	b.eq	0x7a28 <__ZN19AppleWrapperMailbox5startEP9IOService+0x4e0>
    7a24:      	brk	#0xc472
    7a28:      	add	x8, x16, #0x160
    7a2c:      	ldr	x9, [x16, #0x160]
    7a30:      	mov	x17, x8
    7a34:      	movk	x17, #0x11e8, lsl #48
    7a38:      	blraa	x9, x17
    7a3c:      	ldr	x0, [x20, #0xf8]
    7a40:      	mov	x17, x0
    7a44:      	ldr	x16, [x0]
    7a48:      	movk	x17, #0xcda1, lsl #48
    7a4c:      	autda	x16, x17
    7a50:      	mov	x17, x16
    7a54:      	xpacd	x17
    7a58:      	cmp	x16, x17
    7a5c:      	b.eq	0x7a64 <__ZN19AppleWrapperMailbox5startEP9IOService+0x51c>
    7a60:      	brk	#0xc472
    7a64:      	add	x8, x16, #0x2d8
    7a68:      	ldr	x9, [x16, #0x2d8]
    7a6c:      	adrp	x1, 0x0 <_vsnprintf>
    7a70:      	add	x1, x1, #0x8a8
    7a74:      	mov	x17, x8
    7a78:      	movk	x17, #0x37a5, lsl #48
    7a7c:      	blraa	x9, x17
    7a80:      	mov	x1, x22
    7a84:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    7a88:      	cbz	x0, 0x7ab8 <__ZN19AppleWrapperMailbox5startEP9IOService+0x570>
    7a8c:      	ldr	x16, [x0]
    7a90:      	mov	x17, x0
    7a94:      	movk	x17, #0xcda1, lsl #48
    7a98:      	autda	x16, x17
    7a9c:      	mov	x17, #0x198             ; =408
    7aa0:      	add	x16, x16, x17
    7aa4:      	ldr	x8, [x16]
    7aa8:      	movk	x16, #0xd240, lsl #48
    7aac:      	blraa	x8, x16
    7ab0:      	ldr	w8, [x0]
    7ab4:      	b	0x7abc <__ZN19AppleWrapperMailbox5startEP9IOService+0x574>
    7ab8:      	mov	w8, #0xa                ; =10
    7abc:      	str	w8, [x20, #0x128]
    7ac0:      	add	x22, x20, #0x124
    7ac4:      	adrp	x0, 0x0 <_vsnprintf>
    7ac8:      	add	x0, x0, #0x8b8
    7acc:      	mov	x1, x22
    7ad0:      	mov	w2, #0x4                ; =4
    7ad4:      	bl	0xa9dc <_vsnprintf+0xa9dc>
    7ad8:      	cbz	w0, 0x7afc <__ZN19AppleWrapperMailbox5startEP9IOService+0x5b4>
    7adc:      	ldr	x8, [x20, #0xb0]
    7ae0:      	ldr	w9, [x20, #0x124]
    7ae4:      	stp	x8, x9, [sp]
    7ae8:      	adrp	x0, 0x0 <_vsnprintf>
    7aec:      	add	x0, x0, #0x8cd
    7af0:      	bl	0xab7c <_vsnprintf+0xab7c>
    7af4:      	ldr	w8, [x20, #0x124]
    7af8:      	b	0x7b04 <__ZN19AppleWrapperMailbox5startEP9IOService+0x5bc>
    7afc:      	mov	w8, #0xa                ; =10
    7b00:      	str	w8, [x22]
    7b04:      	ldr	w9, [x20, #0x128]
    7b08:      	mov	w10, #0xca00            ; =51712
    7b0c:      	movk	w10, #0x3b9a, lsl #16
    7b10:      	udiv	w10, w10, w9
    7b14:      	str	w10, [x20, #0x12c]
    7b18:      	mul	w8, w8, w9
    7b1c:      	cmp	w8, #0x1
    7b20:      	csinc	w8, w8, wzr, hi
    7b24:      	str	w8, [x20, #0x130]
    7b28:      	ldr	x16, [x20]
    7b2c:      	autda	x16, x24
    7b30:      	mov	x17, #0x970             ; =2416
    7b34:      	add	x16, x16, x17
    7b38:      	ldr	x8, [x16]
    7b3c:      	mov	x0, x20
    7b40:      	movk	x16, #0xf17d, lsl #48
    7b44:      	blraa	x8, x16
    7b48:      	tbz	w0, #0x0, 0x7b8c <__ZN19AppleWrapperMailbox5startEP9IOService+0x644>
    7b4c:      	mov	x0, x20
    7b50:      	mov	x1, x19
    7b54:      	bl	0x7cc4 <__ZN19AppleWrapperMailbox13_publishBelowEP15IORegistryEntry>
    7b58:      	mov	x0, x21
    7b5c:      	ldp	x29, x30, [sp, #0x40]
    7b60:      	ldp	x20, x19, [sp, #0x30]
    7b64:      	ldp	x22, x21, [sp, #0x20]
    7b68:      	ldp	x24, x23, [sp, #0x10]
    7b6c:      	add	sp, sp, #0x50
    7b70:      	retab
    7b74:      	bl	0xa6d4 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.7>
    7b78:      	bl	0xa704 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.8>
    7b7c:      	bl	0xa6a4 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.6>
    7b80:      	bl	0xa674 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.5>
    7b84:      	bl	0xa644 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.4>
    7b88:      	bl	0xa614 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.3>
    7b8c:      	bl	0xa5e4 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.2>
    7b90:      	bl	0xa5b4 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.1>

0000000000007b94 <__ZN19AppleWrapperMailbox20publishNumberToIORegEPKcy>:
    7b94:      	bti	c
    7b98:      	pacibsp
    7b9c:      	stp	x22, x21, [sp, #-0x30]!
    7ba0:      	stp	x20, x19, [sp, #0x10]
    7ba4:      	stp	x29, x30, [sp, #0x20]
    7ba8:      	add	x29, sp, #0x20
    7bac:      	mov	x20, x1
    7bb0:      	mov	x21, x0
    7bb4:      	mov	x0, x2
    7bb8:      	mov	w1, #0x40               ; =64
    7bbc:      	bl	0xaacc <_vsnprintf+0xaacc>
    7bc0:      	cbz	x0, 0x7c40 <__ZN19AppleWrapperMailbox20publishNumberToIORegEPKcy+0xac>
    7bc4:      	mov	x19, x0
    7bc8:      	ldr	x0, [x21, #0xf8]
    7bcc:      	ldr	x16, [x0]
    7bd0:      	mov	x17, x0
    7bd4:      	movk	x17, #0xcda1, lsl #48
    7bd8:      	autda	x16, x17
    7bdc:      	mov	x17, #0x288             ; =648
    7be0:      	add	x16, x16, x17
    7be4:      	ldr	x8, [x16]
    7be8:      	mov	x1, x20
    7bec:      	mov	x2, x19
    7bf0:      	movk	x16, #0xff53, lsl #48
    7bf4:      	blraa	x8, x16
    7bf8:      	ldr	x16, [x19]
    7bfc:      	mov	x17, x19
    7c00:      	movk	x17, #0xcda1, lsl #48
    7c04:      	autda	x16, x17
    7c08:      	ldr	x8, [x16, #0x28]!
    7c0c:      	mov	x1, x16
    7c10:      	mov	x16, x8
    7c14:      	mov	x0, x19
    7c18:      	ldp	x29, x30, [sp, #0x20]
    7c1c:      	ldp	x20, x19, [sp, #0x10]
    7c20:      	ldp	x22, x21, [sp], #0x30
    7c24:      	autibsp
    7c28:      	eor	x17, x30, x30, lsl #1
    7c2c:      	tbz	x17, #0x3e, 0x7c34 <__ZN19AppleWrapperMailbox20publishNumberToIORegEPKcy+0xa0>
    7c30:      	brk	#0xc471
    7c34:      	mov	x17, x1
    7c38:      	movk	x17, #0x3a87, lsl #48
    7c3c:      	braa	x16, x17
    7c40:      	ldp	x29, x30, [sp, #0x20]
    7c44:      	ldp	x20, x19, [sp, #0x10]
    7c48:      	ldp	x22, x21, [sp], #0x30
    7c4c:      	retab

0000000000007c50 <__ZNK19AppleWrapperMailbox16_ignoreMailboxesEv>:
    7c50:      	bti	c
    7c54:      	mov	w0, #0x0                ; =0
    7c58:      	ret

0000000000007c5c <__ZN19AppleWrapperMailbox14_outboxHandlerEP22IOInterruptEventSource_vfpthunk_>:
    7c5c:      	bti	c
    7c60:      	ldr	x16, [x0]
    7c64:      	mov	x17, x0
    7c68:      	movk	x17, #0xcda1, lsl #48
    7c6c:      	autda	x16, x17
    7c70:      	mov	x17, #0x9b0             ; =2480
    7c74:      	add	x16, x16, x17
    7c78:      	ldr	x8, [x16]
    7c7c:      	mov	x2, x16
    7c80:      	mov	x16, x8
    7c84:      	mov	x17, x2
    7c88:      	movk	x17, #0x5eb5, lsl #48
    7c8c:      	braa	x16, x17

0000000000007c90 <__ZN19AppleWrapperMailbox13_inboxHandlerEP22IOInterruptEventSource_vfpthunk_>:
    7c90:      	bti	c
    7c94:      	ldr	x16, [x0]
    7c98:      	mov	x17, x0
    7c9c:      	movk	x17, #0xcda1, lsl #48
    7ca0:      	autda	x16, x17
    7ca4:      	mov	x17, #0x9a8             ; =2472
    7ca8:      	add	x16, x16, x17
    7cac:      	ldr	x8, [x16]
    7cb0:      	mov	x2, x16
    7cb4:      	mov	x16, x8
    7cb8:      	mov	x17, x2
    7cbc:      	movk	x17, #0x49eb, lsl #48
    7cc0:      	braa	x16, x17

0000000000007cc4 <__ZN19AppleWrapperMailbox13_publishBelowEP15IORegistryEntry>:
    7cc4:      	bti	c
    7cc8:      	pacibsp
    7ccc:      	stp	x24, x23, [sp, #-0x40]!
    7cd0:      	stp	x22, x21, [sp, #0x10]
    7cd4:      	stp	x20, x19, [sp, #0x20]
    7cd8:      	stp	x29, x30, [sp, #0x30]
    7cdc:      	add	x29, sp, #0x30
    7ce0:      	mov	x19, x0
    7ce4:      	mov	x0, x1
    7ce8:      	mov	w1, #0x2                ; =2
    7cec:      	mov	x2, #0x0                ; =0
    7cf0:      	bl	0xa9fc <_vsnprintf+0xa9fc>
    7cf4:      	cbz	x0, 0x7e40 <__ZN19AppleWrapperMailbox13_publishBelowEP15IORegistryEntry+0x17c>
    7cf8:      	mov	x20, x0
    7cfc:      	mov	x23, x0
    7d00:      	movk	x23, #0xcda1, lsl #48
    7d04:      	ldr	x16, [x0]
    7d08:      	mov	x17, x0
    7d0c:      	movk	x17, #0xcda1, lsl #48
    7d10:      	autda	x16, x17
    7d14:      	mov	x17, #0x148             ; =328
    7d18:      	add	x16, x16, x17
    7d1c:      	ldr	x8, [x16]
    7d20:      	movk	x16, #0x1ac8, lsl #48
    7d24:      	blraa	x8, x16
    7d28:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    7d2c:      	ldr	x8, [x8, #0xe38]
    7d30:      	ldr	x21, [x8]
    7d34:      	mov	x1, x21
    7d38:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    7d3c:      	cbz	x0, 0x7dfc <__ZN19AppleWrapperMailbox13_publishBelowEP15IORegistryEntry+0x138>
    7d40:      	mov	x1, x19
    7d44:      	bl	0x7044 <__ZN13AppleA7IOPNub17withRegistryEntryEP15IORegistryEntryP9IOService>
    7d48:      	cbz	x0, 0x7dd8 <__ZN19AppleWrapperMailbox13_publishBelowEP15IORegistryEntry+0x114>
    7d4c:      	mov	x22, x0
    7d50:      	ldr	x16, [x0]
    7d54:      	mov	x17, x0
    7d58:      	movk	x17, #0xcda1, lsl #48
    7d5c:      	autda	x16, x17
    7d60:      	mov	x17, #0x6a0             ; =1696
    7d64:      	add	x16, x16, x17
    7d68:      	ldr	x8, [x16]
    7d6c:      	mov	x1, x19
    7d70:      	movk	x16, #0x9be9, lsl #48
    7d74:      	blraa	x8, x16
    7d78:      	mov	x17, x22
    7d7c:      	ldr	x16, [x22]
    7d80:      	movk	x17, #0xcda1, lsl #48
    7d84:      	autda	x16, x17
    7d88:      	mov	x17, x16
    7d8c:      	xpacd	x17
    7d90:      	cmp	x16, x17
    7d94:      	b.eq	0x7d9c <__ZN19AppleWrapperMailbox13_publishBelowEP15IORegistryEntry+0xd8>
    7d98:      	brk	#0xc472
    7d9c:      	add	x8, x16, #0x5e0
    7da0:      	ldr	x9, [x16, #0x5e0]
    7da4:      	mov	x0, x22
    7da8:      	mov	w1, #0x0                ; =0
    7dac:      	mov	x17, x8
    7db0:      	movk	x17, #0x7d59, lsl #48
    7db4:      	blraa	x9, x17
    7db8:      	ldr	x16, [x22]
    7dbc:      	mov	x17, x22
    7dc0:      	movk	x17, #0xcda1, lsl #48
    7dc4:      	autda	x16, x17
    7dc8:      	ldr	x8, [x16, #0x28]!
    7dcc:      	mov	x0, x22
    7dd0:      	movk	x16, #0x3a87, lsl #48
    7dd4:      	blraa	x8, x16
    7dd8:      	ldr	x16, [x20]
    7ddc:      	autda	x16, x23
    7de0:      	mov	x17, #0x148             ; =328
    7de4:      	add	x16, x16, x17
    7de8:      	ldr	x8, [x16]
    7dec:      	mov	x0, x20
    7df0:      	movk	x16, #0x1ac8, lsl #48
    7df4:      	blraa	x8, x16
    7df8:      	b	0x7d34 <__ZN19AppleWrapperMailbox13_publishBelowEP15IORegistryEntry+0x70>
    7dfc:      	ldr	x16, [x20]
    7e00:      	autda	x16, x23
    7e04:      	ldr	x8, [x16, #0x28]!
    7e08:      	mov	x1, x16
    7e0c:      	mov	x16, x8
    7e10:      	mov	x0, x20
    7e14:      	ldp	x29, x30, [sp, #0x30]
    7e18:      	ldp	x20, x19, [sp, #0x20]
    7e1c:      	ldp	x22, x21, [sp, #0x10]
    7e20:      	ldp	x24, x23, [sp], #0x40
    7e24:      	autibsp
    7e28:      	eor	x17, x30, x30, lsl #1
    7e2c:      	tbz	x17, #0x3e, 0x7e34 <__ZN19AppleWrapperMailbox13_publishBelowEP15IORegistryEntry+0x170>
    7e30:      	brk	#0xc471
    7e34:      	mov	x17, x1
    7e38:      	movk	x17, #0x3a87, lsl #48
    7e3c:      	braa	x16, x17
    7e40:      	ldp	x29, x30, [sp, #0x30]
    7e44:      	ldp	x20, x19, [sp, #0x20]
    7e48:      	ldp	x22, x21, [sp, #0x10]
    7e4c:      	ldp	x24, x23, [sp], #0x40
    7e50:      	retab

0000000000007e54 <__ZN19AppleWrapperMailbox10initializeEv>:
    7e54:      	bti	c
    7e58:      	mov	w0, #0x1                ; =1
    7e5c:      	ret

0000000000007e60 <__ZN19AppleWrapperMailbox11enablePowerEv>:
    7e60:      	bti	c
    7e64:      	mov	w0, #0x0                ; =0
    7e68:      	ret

0000000000007e6c <__ZN19AppleWrapperMailbox12_enablePowerEbj>:
    7e6c:      	bti	c
    7e70:      	pacibsp
    7e74:      	stp	x22, x21, [sp, #-0x30]!
    7e78:      	stp	x20, x19, [sp, #0x10]
    7e7c:      	stp	x29, x30, [sp, #0x20]
    7e80:      	add	x29, sp, #0x20
    7e84:      	mov	x19, x2
    7e88:      	mov	x20, x1
    7e8c:      	mov	x21, x0
    7e90:      	ldr	x0, [x0, #0xf8]
    7e94:      	ldr	x16, [x0]
    7e98:      	mov	x17, x0
    7e9c:      	movk	x17, #0xcda1, lsl #48
    7ea0:      	autda	x16, x17
    7ea4:      	mov	x17, #0x8a8             ; =2216
    7ea8:      	add	x16, x16, x17
    7eac:      	ldr	x8, [x16]
    7eb0:      	movk	x16, #0xd07d, lsl #48
    7eb4:      	blraa	x8, x16
    7eb8:      	ldr	x0, [x21, #0xf8]
    7ebc:      	mov	x17, x0
    7ec0:      	ldr	x16, [x0]
    7ec4:      	movk	x17, #0xcda1, lsl #48
    7ec8:      	autda	x16, x17
    7ecc:      	mov	x17, x16
    7ed0:      	xpacd	x17
    7ed4:      	cmp	x16, x17
    7ed8:      	b.eq	0x7ee0 <__ZN19AppleWrapperMailbox12_enablePowerEbj+0x74>
    7edc:      	brk	#0xc472
    7ee0:      	add	x8, x16, #0x8b0
    7ee4:      	ldr	x9, [x16, #0x8b0]
    7ee8:      	mov	x1, x20
    7eec:      	mov	x2, #0x0                ; =0
    7ef0:      	mov	x3, x19
    7ef4:      	mov	x17, x8
    7ef8:      	movk	x17, #0xa515, lsl #48
    7efc:      	blraa	x9, x17
    7f00:      	mov	w0, #0x0                ; =0
    7f04:      	ldp	x29, x30, [sp, #0x20]
    7f08:      	ldp	x20, x19, [sp, #0x10]
    7f0c:      	ldp	x22, x21, [sp], #0x30
    7f10:      	retab

0000000000007f14 <__ZN19AppleWrapperMailbox10enableSRAMEb>:
    7f14:      	bti	c
    7f18:      	ldr	w2, [x0, #0x140]
    7f1c:      	cbz	w2, 0x7f60 <__ZN19AppleWrapperMailbox10enableSRAMEb+0x4c>
    7f20:      	pacibsp
    7f24:      	stp	x29, x30, [sp, #-0x10]!
    7f28:      	mov	x29, sp
    7f2c:      	ldr	x16, [x0]
    7f30:      	mov	x17, x0
    7f34:      	movk	x17, #0xcda1, lsl #48
    7f38:      	autda	x16, x17
    7f3c:      	mov	x17, #0x9c0             ; =2496
    7f40:      	add	x16, x16, x17
    7f44:      	ldr	x8, [x16]
    7f48:      	movk	x16, #0x41a7, lsl #48
    7f4c:      	blraa	x8, x16
    7f50:      	mov	w0, #0x0                ; =0
    7f54:      	ldp	x29, x30, [sp], #0x10
    7f58:      	autibsp
    7f5c:      	ret
    7f60:      	mov	w0, #0x2e2              ; =738
    7f64:      	movk	w0, #0xe000, lsl #16
    7f68:      	ret

0000000000007f6c <__ZN19AppleWrapperMailbox16_setMapperActiveEb>:
    7f6c:      	bti	c
    7f70:      	ldr	x0, [x0, #0x110]
    7f74:      	cbz	x0, 0x7fc4 <__ZN19AppleWrapperMailbox16_setMapperActiveEb+0x58>
    7f78:      	mov	w3, w1
    7f7c:      	ldr	x16, [x0]
    7f80:      	adrp	x1, 0x0 <_vsnprintf>
    7f84:      	add	x1, x1, #0xcec
    7f88:      	mov	x17, x0
    7f8c:      	movk	x17, #0xcda1, lsl #48
    7f90:      	autda	x16, x17
    7f94:      	mov	x17, #0x6f0             ; =1776
    7f98:      	add	x16, x16, x17
    7f9c:      	ldr	x8, [x16]
    7fa0:      	mov	x7, x16
    7fa4:      	mov	x16, x8
    7fa8:      	mov	w2, #0x0                ; =0
    7fac:      	mov	x4, #0x0                ; =0
    7fb0:      	mov	x5, #0x0                ; =0
    7fb4:      	mov	x6, #0x0                ; =0
    7fb8:      	mov	x17, x7
    7fbc:      	movk	x17, #0x5393, lsl #48
    7fc0:      	braa	x16, x17
    7fc4:      	ret

0000000000007fc8 <__ZN19AppleWrapperMailbox8startCPUEP15IOSlaveFirmware>:
    7fc8:      	bti	c
    7fcc:      	ldr	x16, [x0]
    7fd0:      	mov	x17, x0
    7fd4:      	movk	x17, #0xcda1, lsl #48
    7fd8:      	autda	x16, x17
    7fdc:      	mov	x17, #0x888             ; =2184
    7fe0:      	add	x16, x16, x17
    7fe4:      	ldr	x8, [x16]
    7fe8:      	mov	x3, x16
    7fec:      	mov	x16, x8
    7ff0:      	mov	w2, #0x0                ; =0
    7ff4:      	mov	x17, x3
    7ff8:      	movk	x17, #0x3fb2, lsl #48
    7ffc:      	braa	x16, x17

0000000000008000 <__ZN19AppleWrapperMailbox12ringDoorbellEj>:
    8000:      	bti	c
    8004:      	pacibsp
    8008:      	sub	sp, sp, #0x20
    800c:      	stp	x29, x30, [sp, #0x10]
    8010:      	add	x29, sp, #0x10
    8014:      	cmp	w1, #0x1
    8018:      	b.ne	0x8048 <__ZN19AppleWrapperMailbox12ringDoorbellEj+0x48>
    801c:      	ldr	x16, [x0]
    8020:      	mov	x17, x0
    8024:      	movk	x17, #0xcda1, lsl #48
    8028:      	autda	x16, x17
    802c:      	mov	x17, #0xa20             ; =2592
    8030:      	add	x16, x16, x17
    8034:      	ldr	x8, [x16]
    8038:      	movk	x16, #0xf591, lsl #48
    803c:      	blraa	x8, x16
    8040:      	mov	w0, #0x0                ; =0
    8044:      	b	0x8064 <__ZN19AppleWrapperMailbox12ringDoorbellEj+0x64>
    8048:      	ldr	x8, [x0, #0xb0]
    804c:      	str	x8, [sp]
    8050:      	adrp	x0, 0x0 <_vsnprintf>
    8054:      	add	x0, x0, #0xcf6
    8058:      	bl	0xab7c <_vsnprintf+0xab7c>
    805c:      	mov	w0, #0x2c7              ; =711
    8060:      	movk	w0, #0xe000, lsl #16
    8064:      	ldp	x29, x30, [sp, #0x10]
    8068:      	add	sp, sp, #0x20
    806c:      	retab

0000000000008070 <__ZNK19AppleWrapperMailbox8_runningEv>:
    8070:      	bti	c
    8074:      	mov	w0, #0x1                ; =1
    8078:      	ret

000000000000807c <__ZN19AppleWrapperMailbox17setDoorbellActionEPFvP8OSObjectPvjES1_S2_j>:
    807c:      	bti	c
    8080:      	pacibsp
    8084:      	stp	x24, x23, [sp, #-0x40]!
    8088:      	stp	x22, x21, [sp, #0x10]
    808c:      	stp	x20, x19, [sp, #0x20]
    8090:      	stp	x29, x30, [sp, #0x30]
    8094:      	add	x29, sp, #0x30
    8098:      	cbnz	w4, 0x8128 <__ZN19AppleWrapperMailbox17setDoorbellActionEPFvP8OSObjectPvjES1_S2_j+0xac>
    809c:      	mov	x22, x3
    80a0:      	mov	x21, x2
    80a4:      	mov	x20, x1
    80a8:      	mov	x19, x0
    80ac:      	ldr	x16, [x0]
    80b0:      	mov	x23, x0
    80b4:      	movk	x23, #0xcda1, lsl #48
    80b8:      	mov	x17, x0
    80bc:      	movk	x17, #0xcda1, lsl #48
    80c0:      	autda	x16, x17
    80c4:      	mov	x17, #0x960             ; =2400
    80c8:      	add	x16, x16, x17
    80cc:      	ldr	x8, [x16]
    80d0:      	movk	x16, #0x603f, lsl #48
    80d4:      	blraa	x8, x16
    80d8:      	ldr	x8, [x19, #0xb8]
    80dc:      	cbnz	x8, 0x80e8 <__ZN19AppleWrapperMailbox17setDoorbellActionEPFvP8OSObjectPvjES1_S2_j+0x6c>
    80e0:      	stp	x21, x22, [x19, #0xc0]
    80e4:      	str	x20, [x19, #0xb8]
    80e8:      	cmp	x8, #0x0
    80ec:      	cset	w20, eq
    80f0:      	ldr	x16, [x19]
    80f4:      	autda	x16, x23
    80f8:      	mov	x17, #0x968             ; =2408
    80fc:      	add	x16, x16, x17
    8100:      	ldr	x8, [x16]
    8104:      	mov	x0, x19
    8108:      	movk	x16, #0x17ae, lsl #48
    810c:      	blraa	x8, x16
    8110:      	mov	x0, x20
    8114:      	ldp	x29, x30, [sp, #0x30]
    8118:      	ldp	x20, x19, [sp, #0x20]
    811c:      	ldp	x22, x21, [sp, #0x10]
    8120:      	ldp	x24, x23, [sp], #0x40
    8124:      	retab
    8128:      	bl	0xa734 <__ZN19AppleWrapperMailbox17setDoorbellActionEPFvP8OSObjectPvjES1_S2_j.cold.1>

000000000000812c <__ZN19AppleWrapperMailbox11physToSlaveEy>:
    812c:      	bti	c
    8130:      	mov	x0, x1
    8134:      	ret

0000000000008138 <__ZN19AppleWrapperMailbox18slaveMemoryOptionsEv>:
    8138:      	bti	c
    813c:      	mov	w0, #0x0                ; =0
    8140:      	ret

0000000000008144 <__ZN19AppleWrapperMailbox20slaveMemoryAlignmentEv>:
    8144:      	bti	c
    8148:      	mov	w0, #0x40               ; =64
    814c:      	ret

0000000000008150 <__ZN19AppleWrapperMailbox23enableMailboxInterruptsEb>:
    8150:      	bti	c
    8154:      	pacibsp
    8158:      	stp	x20, x19, [sp, #-0x20]!
    815c:      	stp	x29, x30, [sp, #0x10]
    8160:      	add	x29, sp, #0x10
    8164:      	mov	x19, x0
    8168:      	ldr	x0, [x0, #0x158]
    816c:      	mov	x17, x0
    8170:      	ldr	x16, [x0]
    8174:      	movk	x17, #0xcda1, lsl #48
    8178:      	autda	x16, x17
    817c:      	mov	x17, x16
    8180:      	xpacd	x17
    8184:      	cmp	x16, x17
    8188:      	b.eq	0x8190 <__ZN19AppleWrapperMailbox23enableMailboxInterruptsEb+0x40>
    818c:      	brk	#0xc472
    8190:      	cbz	w1, 0x81f4 <__ZN19AppleWrapperMailbox23enableMailboxInterruptsEb+0xa4>
    8194:      	add	x8, x16, #0x170
    8198:      	ldr	x9, [x16, #0x170]
    819c:      	mov	x17, x8
    81a0:      	movk	x17, #0x9b16, lsl #48
    81a4:      	blraa	x9, x17
    81a8:      	ldr	x0, [x19, #0xf0]
    81ac:      	ldr	x16, [x0]
    81b0:      	mov	x17, x0
    81b4:      	movk	x17, #0xcda1, lsl #48
    81b8:      	autda	x16, x17
    81bc:      	mov	x17, #0x170             ; =368
    81c0:      	add	x16, x16, x17
    81c4:      	ldr	x8, [x16]
    81c8:      	mov	x1, x16
    81cc:      	mov	x16, x8
    81d0:      	ldp	x29, x30, [sp, #0x10]
    81d4:      	ldp	x20, x19, [sp], #0x20
    81d8:      	autibsp
    81dc:      	eor	x17, x30, x30, lsl #1
    81e0:      	tbz	x17, #0x3e, 0x81e8 <__ZN19AppleWrapperMailbox23enableMailboxInterruptsEb+0x98>
    81e4:      	brk	#0xc471
    81e8:      	mov	x17, x1
    81ec:      	movk	x17, #0x9b16, lsl #48
    81f0:      	braa	x16, x17
    81f4:      	add	x8, x16, #0x178
    81f8:      	ldr	x9, [x16, #0x178]
    81fc:      	mov	x17, x8
    8200:      	movk	x17, #0x9a99, lsl #48
    8204:      	blraa	x9, x17
    8208:      	ldr	x0, [x19, #0xf0]
    820c:      	ldr	x16, [x0]
    8210:      	mov	x17, x0
    8214:      	movk	x17, #0xcda1, lsl #48
    8218:      	autda	x16, x17
    821c:      	mov	x17, #0x178             ; =376
    8220:      	add	x16, x16, x17
    8224:      	ldr	x8, [x16]
    8228:      	mov	x1, x16
    822c:      	mov	x16, x8
    8230:      	ldp	x29, x30, [sp, #0x10]
    8234:      	ldp	x20, x19, [sp], #0x20
    8238:      	autibsp
    823c:      	eor	x17, x30, x30, lsl #1
    8240:      	tbz	x17, #0x3e, 0x8248 <__ZN19AppleWrapperMailbox23enableMailboxInterruptsEb+0xf8>
    8244:      	brk	#0xc471
    8248:      	mov	x17, x1
    824c:      	movk	x17, #0x9a99, lsl #48
    8250:      	braa	x16, x17

0000000000008254 <__ZN19AppleWrapperMailbox14_outboxHandlerEP22IOInterruptEventSource>:
    8254:      	bti	c
    8258:      	pacibsp
    825c:      	stp	x20, x19, [sp, #-0x20]!
    8260:      	stp	x29, x30, [sp, #0x10]
    8264:      	add	x29, sp, #0x10
    8268:      	ldr	x8, [x0, #0xb8]
    826c:      	cbz	x8, 0x82a0 <__ZN19AppleWrapperMailbox14_outboxHandlerEP22IOInterruptEventSource+0x4c>
    8270:      	mov	x19, x0
    8274:      	add	x0, x0, #0x90
    8278:      	bl	0x96e8 <__ZN18AppleIOPMailboxLog19logReceiveInterruptEv>
    827c:      	ldp	x8, x0, [x19, #0xb8]
    8280:      	ldr	x1, [x19, #0xc8]
    8284:      	mov	w2, #0x0                ; =0
    8288:      	mov	x17, #0x12f7            ; =4855
    828c:      	blraa	x8, x17
    8290:      	mov	w0, #0x0                ; =0
    8294:      	ldp	x29, x30, [sp, #0x10]
    8298:      	ldp	x20, x19, [sp], #0x20
    829c:      	retab
    82a0:      	bl	0xa770 <__ZN19AppleWrapperMailbox14_outboxHandlerEP22IOInterruptEventSource.cold.1>

00000000000082a4 <__ZN19AppleWrapperMailbox14waitForMailboxEj>:
    82a4:      	bti	c
    82a8:      	pacibsp
    82ac:      	sub	sp, sp, #0x50
    82b0:      	stp	x24, x23, [sp, #0x10]
    82b4:      	stp	x22, x21, [sp, #0x20]
    82b8:      	stp	x20, x19, [sp, #0x30]
    82bc:      	stp	x29, x30, [sp, #0x40]
    82c0:      	add	x29, sp, #0x40
    82c4:      	mov	x19, x0
    82c8:      	mov	x21, x0
    82cc:      	movk	x21, #0xcda1, lsl #48
    82d0:      	str	xzr, [sp, #0x8]
    82d4:      	ldr	x16, [x0]
    82d8:      	mov	x17, x0
    82dc:      	movk	x17, #0xcda1, lsl #48
    82e0:      	autda	x16, x17
    82e4:      	mov	x17, #0x9c0             ; =2496
    82e8:      	add	x16, x16, x17
    82ec:      	ldr	x8, [x16]
    82f0:      	mov	w1, #0x1                ; =1
    82f4:      	mov	w2, #0x0                ; =0
    82f8:      	movk	x16, #0x41a7, lsl #48
    82fc:      	blraa	x8, x16
    8300:      	ldr	w0, [x19, #0x124]
    8304:      	add	x2, sp, #0x8
    8308:      	mov	w1, #0xca00             ; =51712
    830c:      	movk	w1, #0x3b9a, lsl #16
    8310:      	bl	0xab5c <_vsnprintf+0xab5c>
    8314:      	bl	0xab8c <_vsnprintf+0xab8c>
    8318:      	mov	x20, x0
    831c:      	bl	0xab8c <_vsnprintf+0xab8c>
    8320:      	sub	x22, x0, x20
    8324:      	ldr	x23, [sp, #0x8]
    8328:      	ldr	x16, [x19]
    832c:      	autda	x16, x21
    8330:      	mov	x17, #0x9e8             ; =2536
    8334:      	add	x16, x16, x17
    8338:      	ldr	x8, [x16]
    833c:      	mov	x0, x19
    8340:      	movk	x16, #0x6295, lsl #48
    8344:      	blraa	x8, x16
    8348:      	cmp	x22, x23
    834c:      	b.hs	0x835c <__ZN19AppleWrapperMailbox14waitForMailboxEj+0xb8>
    8350:      	tbz	w0, #0x0, 0x831c <__ZN19AppleWrapperMailbox14waitForMailboxEj+0x78>
    8354:      	mov	w0, #0x0                ; =0
    8358:      	b	0x836c <__ZN19AppleWrapperMailbox14waitForMailboxEj+0xc8>
    835c:      	mov	w8, #0x2d6              ; =726
    8360:      	movk	w8, #0xe000, lsl #16
    8364:      	cmp	w0, #0x0
    8368:      	csel	w0, wzr, w8, ne
    836c:      	ldp	x29, x30, [sp, #0x40]
    8370:      	ldp	x20, x19, [sp, #0x30]
    8374:      	ldp	x22, x21, [sp, #0x20]
    8378:      	ldp	x24, x23, [sp, #0x10]
    837c:      	add	sp, sp, #0x50
    8380:      	retab

0000000000008384 <__ZN19AppleWrapperMailbox10getMailboxEjPvb>:
    8384:      	bti	c
    8388:      	pacibsp
    838c:      	stp	x22, x21, [sp, #-0x30]!
    8390:      	stp	x20, x19, [sp, #0x10]
    8394:      	stp	x29, x30, [sp, #0x20]
    8398:      	add	x29, sp, #0x20
    839c:      	mov	w20, #0x2d7             ; =727
    83a0:      	movk	w20, #0xe000, lsl #16
    83a4:      	ldrb	w8, [x0, #0x108]
    83a8:      	tbnz	w8, #0x0, 0x848c <__ZN19AppleWrapperMailbox10getMailboxEjPvb+0x108>
    83ac:      	mov	x21, x2
    83b0:      	mov	x19, x0
    83b4:      	ldr	x16, [x0]
    83b8:      	mov	x22, x0
    83bc:      	movk	x22, #0xcda1, lsl #48
    83c0:      	mov	x17, x0
    83c4:      	movk	x17, #0xcda1, lsl #48
    83c8:      	autda	x16, x17
    83cc:      	mov	x17, #0x960             ; =2400
    83d0:      	add	x16, x16, x17
    83d4:      	ldr	x8, [x16]
    83d8:      	movk	x16, #0x603f, lsl #48
    83dc:      	blraa	x8, x16
    83e0:      	ldr	x16, [x19]
    83e4:      	mov	x17, x19
    83e8:      	movk	x17, #0xcda1, lsl #48
    83ec:      	autda	x16, x17
    83f0:      	mov	x17, #0x9d0             ; =2512
    83f4:      	add	x16, x16, x17
    83f8:      	ldr	x8, [x16]
    83fc:      	mov	x0, x19
    8400:      	movk	x16, #0xf263, lsl #48
    8404:      	blraa	x8, x16
    8408:      	tbz	w0, #0x0, 0x8414 <__ZN19AppleWrapperMailbox10getMailboxEjPvb+0x90>
    840c:      	add	w20, w20, #0x1
    8410:      	b	0x844c <__ZN19AppleWrapperMailbox10getMailboxEjPvb+0xc8>
    8414:      	mov	x20, x19
    8418:      	ldr	x16, [x20], #0x90
    841c:      	autda	x16, x22
    8420:      	mov	x17, #0x990             ; =2448
    8424:      	add	x16, x16, x17
    8428:      	ldr	x8, [x16]
    842c:      	mov	x0, x19
    8430:      	mov	x1, x21
    8434:      	movk	x16, #0x6181, lsl #48
    8438:      	blraa	x8, x16
    843c:      	mov	x0, x20
    8440:      	mov	x1, x21
    8444:      	bl	0x96b8 <__ZN18AppleIOPMailboxLog18logMessageReceivedEPv>
    8448:      	mov	w20, #0x0               ; =0
    844c:      	ldr	x16, [x19]
    8450:      	autda	x16, x22
    8454:      	mov	x17, #0x9d0             ; =2512
    8458:      	add	x16, x16, x17
    845c:      	ldr	x8, [x16]
    8460:      	mov	x0, x19
    8464:      	movk	x16, #0xf263, lsl #48
    8468:      	blraa	x8, x16
    846c:      	ldr	x16, [x19]
    8470:      	autda	x16, x22
    8474:      	mov	x17, #0x968             ; =2408
    8478:      	add	x16, x16, x17
    847c:      	ldr	x8, [x16]
    8480:      	mov	x0, x19
    8484:      	movk	x16, #0x17ae, lsl #48
    8488:      	blraa	x8, x16
    848c:      	mov	x0, x20
    8490:      	ldp	x29, x30, [sp, #0x20]
    8494:      	ldp	x20, x19, [sp, #0x10]
    8498:      	ldp	x22, x21, [sp], #0x30
    849c:      	retab

00000000000084a0 <__ZNK19AppleWrapperMailbox19_mailboxesAvailableEv>:
    84a0:      	bti	c
    84a4:      	mov	w8, #0x2d7              ; =727
    84a8:      	movk	w8, #0xe000, lsl #16
    84ac:      	ldrb	w9, [x0, #0x108]
    84b0:      	tst	w9, #0x1
    84b4:      	csel	w0, w8, wzr, ne
    84b8:      	ret

00000000000084bc <__ZN19AppleWrapperMailbox14getMailboxBulkEPvPj>:
    84bc:      	bti	c
    84c0:      	pacibsp
    84c4:      	stp	x24, x23, [sp, #-0x40]!
    84c8:      	stp	x22, x21, [sp, #0x10]
    84cc:      	stp	x20, x19, [sp, #0x20]
    84d0:      	stp	x29, x30, [sp, #0x30]
    84d4:      	add	x29, sp, #0x30
    84d8:      	cbz	x1, 0x8578 <__ZN19AppleWrapperMailbox14getMailboxBulkEPvPj+0xbc>
    84dc:      	mov	x19, x2
    84e0:      	cbz	x2, 0x857c <__ZN19AppleWrapperMailbox14getMailboxBulkEPvPj+0xc0>
    84e4:      	ldr	w23, [x19]
    84e8:      	cbz	w23, 0x8560 <__ZN19AppleWrapperMailbox14getMailboxBulkEPvPj+0xa4>
    84ec:      	mov	x20, x1
    84f0:      	mov	x21, x0
    84f4:      	mov	x22, #0x0               ; =0
    84f8:      	mov	x24, x0
    84fc:      	movk	x24, #0xcda1, lsl #48
    8500:      	add	x2, x20, x22, lsl #3
    8504:      	eor	x16, x20, x2
    8508:      	tst	x16, #0xffc0000000000000
    850c:      	b.eq	0x8514 <__ZN19AppleWrapperMailbox14getMailboxBulkEPvPj+0x58>
    8510:      	movk	x2, #0xc8a2, lsl #48
    8514:      	ldr	x16, [x21]
    8518:      	autda	x16, x24
    851c:      	mov	x17, #0x8e8             ; =2280
    8520:      	add	x16, x16, x17
    8524:      	ldr	x8, [x16]
    8528:      	mov	x0, x21
    852c:      	mov	w1, #0x0                ; =0
    8530:      	mov	w3, #0x0                ; =0
    8534:      	movk	x16, #0xd1cf, lsl #48
    8538:      	blraa	x8, x16
    853c:      	cbnz	w0, 0x8550 <__ZN19AppleWrapperMailbox14getMailboxBulkEPvPj+0x94>
    8540:      	add	x22, x22, #0x1
    8544:      	cmp	x23, x22
    8548:      	b.ne	0x8500 <__ZN19AppleWrapperMailbox14getMailboxBulkEPvPj+0x44>
    854c:      	mov	x22, x23
    8550:      	str	w22, [x19]
    8554:      	cmp	w22, #0x0
    8558:      	csel	w0, w0, wzr, eq
    855c:      	b	0x8564 <__ZN19AppleWrapperMailbox14getMailboxBulkEPvPj+0xa8>
    8560:      	mov	w0, #0x0                ; =0
    8564:      	ldp	x29, x30, [sp, #0x30]
    8568:      	ldp	x20, x19, [sp, #0x20]
    856c:      	ldp	x22, x21, [sp, #0x10]
    8570:      	ldp	x24, x23, [sp], #0x40
    8574:      	retab
    8578:      	bl	0xa7e8 <__ZN19AppleWrapperMailbox14getMailboxBulkEPvPj.cold.2>
    857c:      	bl	0xa7ac <__ZN19AppleWrapperMailbox14getMailboxBulkEPvPj.cold.1>

0000000000008580 <__ZN19AppleWrapperMailbox18_enableInboxFilterEv>:
    8580:      	bti	c
    8584:      	ldr	x0, [x0, #0xf0]
    8588:      	ldr	x16, [x0]
    858c:      	mov	x17, x0
    8590:      	movk	x17, #0xcda1, lsl #48
    8594:      	autda	x16, x17
    8598:      	mov	x17, #0x170             ; =368
    859c:      	add	x16, x16, x17
    85a0:      	ldr	x8, [x16]
    85a4:      	mov	x1, x16
    85a8:      	mov	x16, x8
    85ac:      	mov	x17, x1
    85b0:      	movk	x17, #0x9b16, lsl #48
    85b4:      	braa	x16, x17

00000000000085b8 <__ZN19AppleWrapperMailbox13_inboxHandlerEP22IOInterruptEventSource>:
    85b8:      	bti	c
    85bc:      	pacibsp
    85c0:      	stp	x20, x19, [sp, #-0x20]!
    85c4:      	stp	x29, x30, [sp, #0x10]
    85c8:      	add	x29, sp, #0x10
    85cc:      	mov	x19, x0
    85d0:      	ldr	x16, [x0]
    85d4:      	mov	x17, x0
    85d8:      	movk	x17, #0xcda1, lsl #48
    85dc:      	autda	x16, x17
    85e0:      	mov	x17, #0x950             ; =2384
    85e4:      	add	x16, x16, x17
    85e8:      	ldr	x8, [x16]
    85ec:      	movk	x16, #0xb86a, lsl #48
    85f0:      	blraa	x8, x16
    85f4:      	add	x0, x19, #0x90
    85f8:      	bl	0x9700 <__ZN18AppleIOPMailboxLog20logTransmitInterruptEv>
    85fc:      	add	x0, x19, #0x120
    8600:      	mov	w1, #0x0                ; =0
    8604:      	mov	w2, #0x0                ; =0
    8608:      	bl	0xabec <_vsnprintf+0xabec>
    860c:      	ldr	x0, [x19, #0xf0]
    8610:      	mov	x17, x0
    8614:      	ldr	x16, [x0]
    8618:      	movk	x17, #0xcda1, lsl #48
    861c:      	autda	x16, x17
    8620:      	mov	x17, x16
    8624:      	xpacd	x17
    8628:      	cmp	x16, x17
    862c:      	b.eq	0x8634 <__ZN19AppleWrapperMailbox13_inboxHandlerEP22IOInterruptEventSource+0x7c>
    8630:      	brk	#0xc472
    8634:      	add	x8, x16, #0x178
    8638:      	ldr	x9, [x16, #0x178]
    863c:      	mov	x17, x8
    8640:      	movk	x17, #0x9a99, lsl #48
    8644:      	blraa	x9, x17
    8648:      	mov	x17, x19
    864c:      	ldr	x16, [x19]
    8650:      	movk	x17, #0xcda1, lsl #48
    8654:      	autda	x16, x17
    8658:      	mov	x17, x16
    865c:      	xpacd	x17
    8660:      	cmp	x16, x17
    8664:      	b.eq	0x866c <__ZN19AppleWrapperMailbox13_inboxHandlerEP22IOInterruptEventSource+0xb4>
    8668:      	brk	#0xc472
    866c:      	add	x8, x16, #0x958
    8670:      	ldr	x9, [x16, #0x958]
    8674:      	mov	x0, x19
    8678:      	mov	x17, x8
    867c:      	movk	x17, #0xf698, lsl #48
    8680:      	blraa	x9, x17
    8684:      	mov	w0, #0x0                ; =0
    8688:      	ldp	x29, x30, [sp, #0x10]
    868c:      	ldp	x20, x19, [sp], #0x20
    8690:      	retab

0000000000008694 <__ZN19AppleWrapperMailbox11postMailboxEjPvjb>:
    8694:      	bti	c
    8698:      	pacibsp
    869c:      	stp	x24, x23, [sp, #-0x40]!
    86a0:      	stp	x22, x21, [sp, #0x10]
    86a4:      	stp	x20, x19, [sp, #0x20]
    86a8:      	stp	x29, x30, [sp, #0x30]
    86ac:      	add	x29, sp, #0x30
    86b0:      	mov	w23, #0x2d6             ; =726
    86b4:      	movk	w23, #0xe000, lsl #16
    86b8:      	ldr	w24, [x0, #0x130]
    86bc:      	ldrb	w8, [x0, #0x108]
    86c0:      	tbz	w8, #0x0, 0x86cc <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0x38>
    86c4:      	orr	w0, w23, #0x1
    86c8:      	b	0x88d0 <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0x23c>
    86cc:      	mov	x21, x4
    86d0:      	mov	x20, x2
    86d4:      	mov	x19, x0
    86d8:      	mov	x22, x0
    86dc:      	movk	x22, #0xcda1, lsl #48
    86e0:      	ldr	x16, [x0]
    86e4:      	mov	x17, x0
    86e8:      	movk	x17, #0xcda1, lsl #48
    86ec:      	autda	x16, x17
    86f0:      	mov	x17, #0x950             ; =2384
    86f4:      	add	x16, x16, x17
    86f8:      	ldr	x8, [x16]
    86fc:      	movk	x16, #0xb86a, lsl #48
    8700:      	blraa	x8, x16
    8704:      	ldr	w8, [x19, #0x120]
    8708:      	cbnz	w8, 0x8824 <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0x190>
    870c:      	ldr	x16, [x19]
    8710:      	autda	x16, x22
    8714:      	mov	x17, #0x9f0             ; =2544
    8718:      	add	x16, x16, x17
    871c:      	ldr	x8, [x16]
    8720:      	mov	x0, x19
    8724:      	movk	x16, #0xbce9, lsl #48
    8728:      	blraa	x8, x16
    872c:      	tbnz	w0, #0x0, 0x8820 <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0x18c>
    8730:      	cbz	w21, 0x88e4 <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0x250>
    8734:      	cbz	w24, 0x88e4 <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0x250>
    8738:      	ldr	w8, [x19, #0x124]
    873c:      	cbz	w8, 0x8758 <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0xc4>
    8740:      	ldr	w3, [x19, #0x12c]
    8744:      	add	x0, x19, #0x120
    8748:      	mov	w1, #0x0                ; =0
    874c:      	mov	w2, #0x1                ; =1
    8750:      	bl	0xab4c <_vsnprintf+0xab4c>
    8754:      	b	0x8764 <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0xd0>
    8758:      	add	x0, x19, #0x120
    875c:      	mov	w1, #0x0                ; =0
    8760:      	bl	0xab3c <_vsnprintf+0xab3c>
    8764:      	ldr	x0, [x19, #0xf0]
    8768:      	ldr	x16, [x0]
    876c:      	mov	x17, x0
    8770:      	movk	x17, #0xcda1, lsl #48
    8774:      	autda	x16, x17
    8778:      	mov	x17, #0x180             ; =384
    877c:      	add	x16, x16, x17
    8780:      	ldr	x8, [x16]
    8784:      	movk	x16, #0x53c8, lsl #48
    8788:      	blraa	x8, x16
    878c:      	tbnz	w0, #0x0, 0x87b0 <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0x11c>
    8790:      	ldr	x16, [x19]
    8794:      	autda	x16, x22
    8798:      	mov	x17, #0x980             ; =2432
    879c:      	add	x16, x16, x17
    87a0:      	ldr	x8, [x16]
    87a4:      	mov	x0, x19
    87a8:      	movk	x16, #0xbe8b, lsl #48
    87ac:      	blraa	x8, x16
    87b0:      	ldr	x16, [x19]
    87b4:      	autda	x16, x22
    87b8:      	mov	x17, #0x958             ; =2392
    87bc:      	add	x16, x16, x17
    87c0:      	ldr	x8, [x16]
    87c4:      	mov	x0, x19
    87c8:      	movk	x16, #0xf698, lsl #48
    87cc:      	blraa	x8, x16
    87d0:      	mov	x0, #0x0                ; =0
    87d4:      	bl	0xabdc <_vsnprintf+0xabdc>
    87d8:      	mov	x17, x22
    87dc:      	cmp	w0, #0x1
    87e0:      	cset	w8, eq
    87e4:      	sub	w24, w24, w8
    87e8:      	ldr	x16, [x19]
    87ec:      	autda	x16, x17
    87f0:      	mov	x17, x16
    87f4:      	xpacd	x17
    87f8:      	cmp	x16, x17
    87fc:      	b.eq	0x8804 <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0x170>
    8800:      	brk	#0xc472
    8804:      	add	x8, x16, #0x950
    8808:      	ldr	x9, [x16, #0x950]
    880c:      	mov	x0, x19
    8810:      	mov	x17, x8
    8814:      	movk	x17, #0xb86a, lsl #48
    8818:      	blraa	x9, x17
    881c:      	b	0x8704 <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0x70>
    8820:      	mov	w8, #0x8                ; =8
    8824:      	sub	w8, w8, #0x1
    8828:      	str	w8, [x19, #0x120]
    882c:      	ldr	x16, [x19]
    8830:      	autda	x16, x22
    8834:      	mov	x17, #0x998             ; =2456
    8838:      	add	x16, x16, x17
    883c:      	ldr	x8, [x16]
    8840:      	mov	x0, x19
    8844:      	mov	x1, x20
    8848:      	movk	x16, #0xd71d, lsl #48
    884c:      	blraa	x8, x16
    8850:      	add	x0, x19, #0x90
    8854:      	mov	x1, x20
    8858:      	bl	0x96d0 <__ZN18AppleIOPMailboxLog14logMessageSentEPv>
    885c:      	mov	x17, x22
    8860:      	ldr	x16, [x19]
    8864:      	autda	x16, x17
    8868:      	mov	x17, x16
    886c:      	xpacd	x17
    8870:      	cmp	x16, x17
    8874:      	b.eq	0x887c <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0x1e8>
    8878:      	brk	#0xc472
    887c:      	add	x8, x16, #0x958
    8880:      	ldr	x9, [x16, #0x958]
    8884:      	mov	x0, x19
    8888:      	mov	x17, x8
    888c:      	movk	x17, #0xf698, lsl #48
    8890:      	blraa	x9, x17
    8894:      	mov	x17, x22
    8898:      	ldr	x16, [x19]
    889c:      	autda	x16, x17
    88a0:      	mov	x17, x16
    88a4:      	xpacd	x17
    88a8:      	cmp	x16, x17
    88ac:      	b.eq	0x88b4 <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0x220>
    88b0:      	brk	#0xc472
    88b4:      	add	x8, x16, #0x9f0
    88b8:      	ldr	x9, [x16, #0x9f0]
    88bc:      	mov	x0, x19
    88c0:      	mov	x17, x8
    88c4:      	movk	x17, #0xbce9, lsl #48
    88c8:      	blraa	x9, x17
    88cc:      	mov	w0, #0x0                ; =0
    88d0:      	ldp	x29, x30, [sp, #0x30]
    88d4:      	ldp	x20, x19, [sp, #0x20]
    88d8:      	ldp	x22, x21, [sp, #0x10]
    88dc:      	ldp	x24, x23, [sp], #0x40
    88e0:      	retab
    88e4:      	ldr	x16, [x19]
    88e8:      	autda	x16, x22
    88ec:      	mov	x17, #0x958             ; =2392
    88f0:      	add	x16, x16, x17
    88f4:      	ldr	x8, [x16]
    88f8:      	mov	x0, x19
    88fc:      	movk	x16, #0xf698, lsl #48
    8900:      	blraa	x8, x16
    8904:      	add	w8, w23, #0x5
    8908:      	cmp	w24, #0x0
    890c:      	csel	w0, w23, w8, eq
    8910:      	b	0x88d0 <__ZN19AppleWrapperMailbox11postMailboxEjPvjb+0x23c>

0000000000008914 <__ZN19AppleWrapperMailbox25getWrapperPhysicalAddressEv>:
    8914:      	bti	c
    8918:      	pacibsp
    891c:      	stp	x29, x30, [sp, #-0x10]!
    8920:      	mov	x29, sp
    8924:      	ldr	x0, [x0, #0x148]
    8928:      	cbz	x0, 0x893c <__ZN19AppleWrapperMailbox25getWrapperPhysicalAddressEv+0x28>
    892c:      	bl	0xaa2c <_vsnprintf+0xaa2c>
    8930:      	cbz	x0, 0x8940 <__ZN19AppleWrapperMailbox25getWrapperPhysicalAddressEv+0x2c>
    8934:      	ldp	x29, x30, [sp], #0x10
    8938:      	retab
    893c:      	bl	0xa860 <__ZN19AppleWrapperMailbox25getWrapperPhysicalAddressEv.cold.2>
    8940:      	bl	0xa824 <__ZN19AppleWrapperMailbox25getWrapperPhysicalAddressEv.cold.1>

0000000000008944 <__ZNK19AppleWrapperMailbox15mailboxItemSizeEv>:
    8944:      	bti	c
    8948:      	mov	w0, #0x8                ; =8
    894c:      	ret

0000000000008950 <__ZN19AppleWrapperMailbox22getMailboxDebugEntriesEv>:
    8950:      	bti	c
    8954:      	mov	x0, #0x0                ; =0
    8958:      	ret

000000000000895c <__ZN19AppleWrapperMailbox10resetStateEv>:
    895c:      	bti	c
    8960:      	mov	w8, #0x8                ; =8
    8964:      	str	w8, [x0, #0x120]
    8968:      	str	xzr, [x0, #0x138]
    896c:      	mov	w0, #0x0                ; =0
    8970:      	ret

0000000000008974 <__ZN19AppleWrapperMailbox21getMailboxDebugStatusEv>:
    8974:      	bti	c
    8978:      	pacibsp
    897c:      	stp	x24, x23, [sp, #-0x40]!
    8980:      	stp	x22, x21, [sp, #0x10]
    8984:      	stp	x20, x19, [sp, #0x20]
    8988:      	stp	x29, x30, [sp, #0x30]
    898c:      	add	x29, sp, #0x30
    8990:      	mov	x20, x0
    8994:      	mov	x19, #0x0               ; =0
    8998:      	mov	x21, #0x0               ; =0
    899c:      	mov	x22, x0
    89a0:      	movk	x22, #0xcda1, lsl #48
    89a4:      	mov	w23, #0x1               ; =1
    89a8:      	ldr	x16, [x20]
    89ac:      	autda	x16, x22
    89b0:      	mov	x17, #0x8f0             ; =2288
    89b4:      	add	x16, x16, x17
    89b8:      	ldr	x8, [x16]
    89bc:      	mov	x0, x20
    89c0:      	mov	x1, x21
    89c4:      	mov	x2, x19
    89c8:      	movk	x16, #0x8eaf, lsl #48
    89cc:      	blraa	x8, x16
    89d0:      	tbnz	w0, #0x1f, 0x89f0 <__ZN19AppleWrapperMailbox21getMailboxDebugStatusEv+0x7c>
    89d4:      	tbz	w23, #0x0, 0x89f8 <__ZN19AppleWrapperMailbox21getMailboxDebugStatusEv+0x84>
    89d8:      	add	w19, w0, #0x1
    89dc:      	mov	x0, x19
    89e0:      	bl	0xa94c <_vsnprintf+0xa94c>
    89e4:      	mov	x21, x0
    89e8:      	mov	w23, #0x0               ; =0
    89ec:      	cbnz	x0, 0x89a8 <__ZN19AppleWrapperMailbox21getMailboxDebugStatusEv+0x34>
    89f0:      	mov	x0, #0x0                ; =0
    89f4:      	b	0x8a14 <__ZN19AppleWrapperMailbox21getMailboxDebugStatusEv+0xa0>
    89f8:      	mov	x0, x21
    89fc:      	bl	0xaadc <_vsnprintf+0xaadc>
    8a00:      	mov	x20, x0
    8a04:      	mov	x0, x21
    8a08:      	mov	x1, x19
    8a0c:      	bl	0xa8fc <_vsnprintf+0xa8fc>
    8a10:      	mov	x0, x20
    8a14:      	ldp	x29, x30, [sp, #0x30]
    8a18:      	ldp	x20, x19, [sp, #0x20]
    8a1c:      	ldp	x22, x21, [sp, #0x10]
    8a20:      	ldp	x24, x23, [sp], #0x40
    8a24:      	retab

0000000000008a28 <__ZN19AppleWrapperMailbox16getStructuredLogEv>:
    8a28:      	bti	c
    8a2c:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    8a30:      	add	x8, x8, #0x110
    8a34:      	add	x1, x8, #0x908
    8a38:      	ldr	x16, [x8, #0x908]
    8a3c:      	mov	x17, x1
    8a40:      	movk	x17, #0x300b, lsl #48
    8a44:      	braa	x16, x17

0000000000008a48 <__ZNK19AppleWrapperMailbox23_apInitializesMailboxesEv>:
    8a48:      	bti	c
    8a4c:      	mov	w0, #0x1                ; =1
    8a50:      	ret

0000000000008a54 <__ZN19AppleWrapperMailbox15_underflowCheckEjjPKc>:
    8a54:      	bti	c
    8a58:      	tst	w2, w1
    8a5c:      	b.ne	0x8a64 <__ZN19AppleWrapperMailbox15_underflowCheckEjjPKc+0x10>
    8a60:      	ret
    8a64:      	pacibsp
    8a68:      	sub	sp, sp, #0x30
    8a6c:      	stp	x29, x30, [sp, #0x20]
    8a70:      	add	x29, sp, #0x20
    8a74:      	mov	w8, #0x1                ; =1
    8a78:      	strb	w8, [x0, #0x108]
    8a7c:      	mov	w8, #0x410              ; =1040
    8a80:      	adrp	x9, 0x0 <_vsnprintf>
    8a84:      	add	x9, x9, #0x733
    8a88:      	stp	x9, x8, [sp, #0x10]
    8a8c:      	stp	x3, x1, [sp]
    8a90:      	adrp	x0, 0x0 <_vsnprintf>
    8a94:      	add	x0, x0, #0xf20
    8a98:      	bl	0xabbc <_vsnprintf+0xabbc>

0000000000008a9c <__ZN19AppleWrapperMailbox21_outboxUnderflowCheckEjj>:
    8a9c:      	bti	c
    8aa0:      	tst	w2, w1
    8aa4:      	b.ne	0x8aac <__ZN19AppleWrapperMailbox21_outboxUnderflowCheckEjj+0x10>
    8aa8:      	ret
    8aac:      	pacibsp
    8ab0:      	sub	sp, sp, #0x30
    8ab4:      	stp	x29, x30, [sp, #0x20]
    8ab8:      	add	x29, sp, #0x20
    8abc:      	mov	w8, #0x1                ; =1
    8ac0:      	strb	w8, [x0, #0x108]
    8ac4:      	mov	w8, #0x410              ; =1040
    8ac8:      	adrp	x9, 0x0 <_vsnprintf>
    8acc:      	add	x9, x9, #0x733
    8ad0:      	stp	x9, x8, [sp, #0x10]
    8ad4:      	adrp	x8, 0x0 <_vsnprintf>
    8ad8:      	add	x8, x8, #0xf45
    8adc:      	stp	x8, x1, [sp]
    8ae0:      	adrp	x0, 0x0 <_vsnprintf>
    8ae4:      	add	x0, x0, #0xf20
    8ae8:      	bl	0xabbc <_vsnprintf+0xabbc>

0000000000008aec <__ZN19AppleWrapperMailbox20_inboxUnderflowCheckEjj>:
    8aec:      	bti	c
    8af0:      	tst	w2, w1
    8af4:      	b.ne	0x8afc <__ZN19AppleWrapperMailbox20_inboxUnderflowCheckEjj+0x10>
    8af8:      	ret
    8afc:      	pacibsp
    8b00:      	sub	sp, sp, #0x30
    8b04:      	stp	x29, x30, [sp, #0x20]
    8b08:      	add	x29, sp, #0x20
    8b0c:      	mov	w8, #0x1                ; =1
    8b10:      	strb	w8, [x0, #0x108]
    8b14:      	mov	w8, #0x410              ; =1040
    8b18:      	adrp	x9, 0x0 <_vsnprintf>
    8b1c:      	add	x9, x9, #0x733
    8b20:      	stp	x9, x8, [sp, #0x10]
    8b24:      	adrp	x8, 0x0 <_vsnprintf>
    8b28:      	add	x8, x8, #0xf4c
    8b2c:      	stp	x8, x1, [sp]
    8b30:      	adrp	x0, 0x0 <_vsnprintf>
    8b34:      	add	x0, x0, #0xf20
    8b38:      	bl	0xabbc <_vsnprintf+0xabbc>

0000000000008b3c <__ZNK19AppleWrapperMailbox25_inboxEmptyInterruptIndexEv>:
    8b3c:      	bti	c
    8b40:      	mov	w0, #0x1                ; =1
    8b44:      	ret

0000000000008b48 <__ZNK19AppleWrapperMailbox29_outboxNotEmptyInterruptIndexEv>:
    8b48:      	bti	c
    8b4c:      	mov	w0, #0x2                ; =2
    8b50:      	ret

0000000000008b54 <__ZN19AppleWrapperMailbox21_get_integer_propertyEP15IORegistryEntryPKcPj>:
    8b54:      	bti	c
    8b58:      	pacibsp
    8b5c:      	stp	x22, x21, [sp, #-0x30]!
    8b60:      	stp	x20, x19, [sp, #0x10]
    8b64:      	stp	x29, x30, [sp, #0x20]
    8b68:      	add	x29, sp, #0x20
    8b6c:      	mov	x19, x2
    8b70:      	ldr	x16, [x0]
    8b74:      	mov	x17, x0
    8b78:      	movk	x17, #0xcda1, lsl #48
    8b7c:      	autda	x16, x17
    8b80:      	mov	x17, #0x2d8             ; =728
    8b84:      	add	x16, x16, x17
    8b88:      	ldr	x8, [x16]
    8b8c:      	movk	x16, #0x37a5, lsl #48
    8b90:      	blraa	x8, x16
    8b94:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    8b98:      	ldr	x8, [x8, #0xe48]
    8b9c:      	ldr	x1, [x8]
    8ba0:      	bl	0xaa7c <_vsnprintf+0xaa7c>
    8ba4:      	cbz	x0, 0x8c40 <__ZN19AppleWrapperMailbox21_get_integer_propertyEP15IORegistryEntryPKcPj+0xec>
    8ba8:      	mov	x20, x0
    8bac:      	ldr	x16, [x0]
    8bb0:      	mov	x17, x0
    8bb4:      	movk	x17, #0xcda1, lsl #48
    8bb8:      	autda	x16, x17
    8bbc:      	mov	x17, #0x160             ; =352
    8bc0:      	add	x16, x16, x17
    8bc4:      	ldr	x8, [x16]
    8bc8:      	movk	x16, #0xbb9b, lsl #48
    8bcc:      	blraa	x8, x16
    8bd0:      	cmp	w0, #0x4
    8bd4:      	b.hs	0x8be0 <__ZN19AppleWrapperMailbox21_get_integer_propertyEP15IORegistryEntryPKcPj+0x8c>
    8bd8:      	mov	w0, #0x0                ; =0
    8bdc:      	b	0x8c40 <__ZN19AppleWrapperMailbox21_get_integer_propertyEP15IORegistryEntryPKcPj+0xec>
    8be0:      	mov	x22, x20
    8be4:      	movk	x22, #0xcda1, lsl #48
    8be8:      	ldr	x16, [x20]
    8bec:      	autda	x16, x22
    8bf0:      	mov	x17, #0x198             ; =408
    8bf4:      	add	x16, x16, x17
    8bf8:      	ldr	x8, [x16]
    8bfc:      	mov	x0, x20
    8c00:      	movk	x16, #0xd240, lsl #48
    8c04:      	blraa	x8, x16
    8c08:      	mov	x21, x0
    8c0c:      	ldr	x16, [x20]
    8c10:      	autda	x16, x22
    8c14:      	mov	x17, #0x160             ; =352
    8c18:      	add	x16, x16, x17
    8c1c:      	ldr	x8, [x16]
    8c20:      	mov	x0, x20
    8c24:      	movk	x16, #0xbb9b, lsl #48
    8c28:      	blraa	x8, x16
    8c2c:      	cmp	w0, #0x3
    8c30:      	b.ls	0x8c50 <__ZN19AppleWrapperMailbox21_get_integer_propertyEP15IORegistryEntryPKcPj+0xfc>
    8c34:      	ldr	w8, [x21]
    8c38:      	str	w8, [x19]
    8c3c:      	mov	w0, #0x1                ; =1
    8c40:      	ldp	x29, x30, [sp, #0x20]
    8c44:      	ldp	x20, x19, [sp, #0x10]
    8c48:      	ldp	x22, x21, [sp], #0x30
    8c4c:      	retab
    8c50:      	brk	#0x800

0000000000008c54 <__ZN19AppleWrapperMailbox29_get_integer_property_defaultEP15IORegistryEntryPKcj>:
    8c54:      	bti	c
    8c58:      	pacibsp
    8c5c:      	sub	sp, sp, #0x30
    8c60:      	stp	x20, x19, [sp, #0x10]
    8c64:      	stp	x29, x30, [sp, #0x20]
    8c68:      	add	x29, sp, #0x20
    8c6c:      	mov	x19, x2
    8c70:      	str	wzr, [sp, #0xc]
    8c74:      	add	x2, sp, #0xc
    8c78:      	bl	0x8b54 <__ZN19AppleWrapperMailbox21_get_integer_propertyEP15IORegistryEntryPKcPj>
    8c7c:      	ldr	w8, [sp, #0xc]
    8c80:      	cmp	w0, #0x0
    8c84:      	csel	w0, w8, w19, ne
    8c88:      	ldp	x29, x30, [sp, #0x20]
    8c8c:      	ldp	x20, x19, [sp, #0x10]
    8c90:      	add	sp, sp, #0x30
    8c94:      	retab

0000000000008c98 <__ZN19AppleWrapperMailbox7stopCPUEv>:
    8c98:      	bti	c
    8c9c:      	ldr	x16, [x0]
    8ca0:      	mov	x17, x0
    8ca4:      	movk	x17, #0xcda1, lsl #48
    8ca8:      	autda	x16, x17
    8cac:      	mov	x17, #0x8c8             ; =2248
    8cb0:      	add	x16, x16, x17
    8cb4:      	ldr	x8, [x16]
    8cb8:      	mov	x3, x16
    8cbc:      	mov	x16, x8
    8cc0:      	mov	w1, #0x0                ; =0
    8cc4:      	mov	w2, #0x0                ; =0
    8cc8:      	mov	x17, x3
    8ccc:      	movk	x17, #0xcbe4, lsl #48
    8cd0:      	braa	x16, x17

0000000000008cd4 <__ZN19AppleWrapperMailbox7stopCPUEb>:
    8cd4:      	bti	c
    8cd8:      	ldr	x16, [x0]
    8cdc:      	mov	x17, x0
    8ce0:      	movk	x17, #0xcda1, lsl #48
    8ce4:      	autda	x16, x17
    8ce8:      	mov	x17, #0x8c8             ; =2248
    8cec:      	add	x16, x16, x17
    8cf0:      	ldr	x8, [x16]
    8cf4:      	mov	x3, x16
    8cf8:      	mov	x16, x8
    8cfc:      	mov	w2, #0x0                ; =0
    8d00:      	mov	x17, x3
    8d04:      	movk	x17, #0xcbe4, lsl #48
    8d08:      	braa	x16, x17

0000000000008d0c <__ZN8AppleIOP10logTimeoutEj>:
    8d0c:      	bti	c
    8d10:      	mov	w1, w1
    8d14:      	add	x0, x0, #0x90
    8d18:      	b	0x9718 <__ZN18AppleIOPMailboxLog10logTimeoutEy>

0000000000008d1c <__ZN8AppleIOP10_lockInboxEv>:
    8d1c:      	bti	c
    8d20:      	pacibsp
    8d24:      	stp	x22, x21, [sp, #-0x30]!
    8d28:      	stp	x20, x19, [sp, #0x10]
    8d2c:      	stp	x29, x30, [sp, #0x20]
    8d30:      	add	x29, sp, #0x20
    8d34:      	mov	x19, x0
    8d38:      	ldr	x20, [x0, #0xd0]
    8d3c:      	mov	w0, #0x0                ; =0
    8d40:      	bl	0xabac <_vsnprintf+0xabac>
    8d44:      	mov	x21, x0
    8d48:      	mov	x0, x20
    8d4c:      	bl	0xa97c <_vsnprintf+0xa97c>
    8d50:      	str	w21, [x19, #0xd8]
    8d54:      	ldp	x29, x30, [sp, #0x20]
    8d58:      	ldp	x20, x19, [sp, #0x10]
    8d5c:      	ldp	x22, x21, [sp], #0x30
    8d60:      	retab

0000000000008d64 <__ZN8AppleIOP12_unlockInboxEv>:
    8d64:      	bti	c
    8d68:      	pacibsp
    8d6c:      	stp	x20, x19, [sp, #-0x20]!
    8d70:      	stp	x29, x30, [sp, #0x10]
    8d74:      	add	x29, sp, #0x10
    8d78:      	ldr	x8, [x0, #0xd0]
    8d7c:      	ldr	w19, [x0, #0xd8]
    8d80:      	mov	x0, x8
    8d84:      	bl	0xa98c <_vsnprintf+0xa98c>
    8d88:      	mov	x0, x19
    8d8c:      	ldp	x29, x30, [sp, #0x10]
    8d90:      	ldp	x20, x19, [sp], #0x20
    8d94:      	autibsp
    8d98:      	eor	x16, x30, x30, lsl #1
    8d9c:      	tbz	x16, #0x3e, 0x8da4 <__ZN8AppleIOP12_unlockInboxEv+0x40>
    8da0:      	brk	#0xc471
    8da4:      	b	0xabac <_vsnprintf+0xabac>

0000000000008da8 <__ZN8AppleIOP11_lockOutboxEv>:
    8da8:      	bti	c
    8dac:      	pacibsp
    8db0:      	stp	x22, x21, [sp, #-0x30]!
    8db4:      	stp	x20, x19, [sp, #0x10]
    8db8:      	stp	x29, x30, [sp, #0x20]
    8dbc:      	add	x29, sp, #0x20
    8dc0:      	mov	x19, x0
    8dc4:      	ldr	x20, [x0, #0xe0]
    8dc8:      	mov	w0, #0x0                ; =0
    8dcc:      	bl	0xabac <_vsnprintf+0xabac>
    8dd0:      	mov	x21, x0
    8dd4:      	mov	x0, x20
    8dd8:      	bl	0xa97c <_vsnprintf+0xa97c>
    8ddc:      	str	w21, [x19, #0xe8]
    8de0:      	ldp	x29, x30, [sp, #0x20]
    8de4:      	ldp	x20, x19, [sp, #0x10]
    8de8:      	ldp	x22, x21, [sp], #0x30
    8dec:      	retab

0000000000008df0 <__ZN8AppleIOP13_unlockOutboxEv>:
    8df0:      	bti	c
    8df4:      	pacibsp
    8df8:      	stp	x20, x19, [sp, #-0x20]!
    8dfc:      	stp	x29, x30, [sp, #0x10]
    8e00:      	add	x29, sp, #0x10
    8e04:      	ldr	x8, [x0, #0xe0]
    8e08:      	ldr	w19, [x0, #0xe8]
    8e0c:      	mov	x0, x8
    8e10:      	bl	0xa98c <_vsnprintf+0xa98c>
    8e14:      	mov	x0, x19
    8e18:      	ldp	x29, x30, [sp, #0x10]
    8e1c:      	ldp	x20, x19, [sp], #0x20
    8e20:      	autibsp
    8e24:      	eor	x16, x30, x30, lsl #1
    8e28:      	tbz	x16, #0x3e, 0x8e30 <__ZN8AppleIOP13_unlockOutboxEv+0x40>
    8e2c:      	brk	#0xc471
    8e30:      	b	0xabac <_vsnprintf+0xabac>

0000000000008e34 <__ZN19AppleWrapperMailbox4_regEj>:
    8e34:      	bti	c
    8e38:      	ldr	x8, [x0, #0x100]
    8e3c:      	ldr	w0, [x8, w1, uxtw]
    8e40:      	ret

0000000000008e44 <__ZN19AppleWrapperMailbox9MetaClassD0Ev>:
    8e44:      	bti	c
    8e48:      	b	0xaa4c <_vsnprintf+0xaa4c>

0000000000008e4c <__GLOBAL__sub_I_AppleWrapperMailbox.cpp>:
    8e4c:      	bti	c
    8e50:      	pacibsp
    8e54:      	stp	x29, x30, [sp, #-0x10]!
    8e58:      	mov	x29, sp
    8e5c:      	adrp	x0, 0xc000 <_kmod_info>
    8e60:      	add	x0, x0, #0x128
    8e64:      	adrp	x1, 0x1000 <_vsnprintf+0x1000>
    8e68:      	add	x1, x1, #0x348
    8e6c:      	adrp	x2, 0xc000 <_kmod_info>
    8e70:      	add	x2, x2, #0x150
    8e74:      	mov	w3, #0x160              ; =352
    8e78:      	bl	0xaa3c <_vsnprintf+0xaa3c>
    8e7c:      	adrp	x16, 0x11000 <__ZTV13AppleA7IOPNub+0x418>
    8e80:      	add	x16, x16, #0xff8
    8e84:      	add	x16, x16, #0x10
    8e88:      	mov	x17, x0
    8e8c:      	movk	x17, #0xcda1, lsl #48
    8e90:      	pacda	x16, x17
    8e94:      	str	x16, [x0]
    8e98:      	ldp	x29, x30, [sp], #0x10
    8e9c:      	retab

0000000000008ea0 <__GLOBAL__D_a>:
    8ea0:      	bti	c
    8ea4:      	adrp	x0, 0xc000 <_kmod_info>
    8ea8:      	add	x0, x0, #0x128
    8eac:      	b	0xaa4c <_vsnprintf+0xaa4c>

0000000000008eb0 <_OUTLINED_FUNCTION_0>:
    8eb0:      	stp	x8, x9, [sp, #0x10]
    8eb4:      	adrp	x8, 0x1000 <_vsnprintf+0x1000>
    8eb8:      	add	x8, x8, #0x3a2
    8ebc:      	adrp	x9, 0x0 <_vsnprintf>
    8ec0:      	add	x9, x9, #0x64a
    8ec4:      	stp	x9, x8, [sp]
    8ec8:      	adrp	x0, 0x0 <_vsnprintf>
    8ecc:      	add	x0, x0, #0x625
    8ed0:      	eor	x16, x30, x30, lsl #1
    8ed4:      	tbz	x16, #0x3e, 0x8edc <_OUTLINED_FUNCTION_0+0x2c>
    8ed8:      	brk	#0xc471
    8edc:      	b	0xabbc <_vsnprintf+0xabbc>

0000000000008ee0 <__ZN8AppleIOP9MetaClassC1Ev>:
    8ee0:      	bti	c
    8ee4:      	pacibsp
    8ee8:      	stp	x29, x30, [sp, #-0x10]!
    8eec:      	mov	x29, sp
    8ef0:      	adrp	x1, 0x1000 <_vsnprintf+0x1000>
    8ef4:      	add	x1, x1, #0x526
    8ef8:      	adrp	x2, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    8efc:      	ldr	x2, [x2, #0xe28]
    8f00:      	mov	w3, #0xf0               ; =240
    8f04:      	bl	0xaa3c <_vsnprintf+0xaa3c>
    8f08:      	adrp	x16, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    8f0c:      	add	x16, x16, #0xa98
    8f10:      	add	x16, x16, #0x10
    8f14:      	mov	x17, x0
    8f18:      	movk	x17, #0xcda1, lsl #48
    8f1c:      	pacda	x16, x17
    8f20:      	str	x16, [x0]
    8f24:      	ldp	x29, x30, [sp], #0x10
    8f28:      	retab

0000000000008f2c <__ZN8AppleIOP9MetaClassD1Ev>:
    8f2c:      	bti	c
    8f30:      	b	0xaa4c <_vsnprintf+0xaa4c>

0000000000008f34 <__ZN8AppleIOPC2EPK11OSMetaClass>:
    8f34:      	bti	c
    8f38:      	pacibsp
    8f3c:      	stp	x29, x30, [sp, #-0x10]!
    8f40:      	mov	x29, sp
    8f44:      	bl	0xaa0c <_vsnprintf+0xaa0c>
    8f48:      	adrp	x16, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    8f4c:      	add	x16, x16, #0x110
    8f50:      	add	x16, x16, #0x10
    8f54:      	mov	x17, x0
    8f58:      	movk	x17, #0xcda1, lsl #48
    8f5c:      	pacda	x16, x17
    8f60:      	str	x16, [x0]
    8f64:      	str	xzr, [x0, #0x90]
    8f68:      	str	wzr, [x0, #0x98]
    8f6c:      	ldp	x29, x30, [sp], #0x10
    8f70:      	retab

0000000000008f74 <__ZN8AppleIOPD2Ev>:
    8f74:      	bti	c
    8f78:      	pacibsp
    8f7c:      	stp	x20, x19, [sp, #-0x20]!
    8f80:      	stp	x29, x30, [sp, #0x10]
    8f84:      	add	x29, sp, #0x10
    8f88:      	mov	x19, x0
    8f8c:      	adrp	x16, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    8f90:      	add	x16, x16, #0x110
    8f94:      	add	x16, x16, #0x10
    8f98:      	mov	x17, x0
    8f9c:      	movk	x17, #0xcda1, lsl #48
    8fa0:      	pacda	x16, x17
    8fa4:      	str	x16, [x0]
    8fa8:      	ldr	x0, [x0, #0x90]
    8fac:      	cbz	x0, 0x8fbc <__ZN8AppleIOPD2Ev+0x48>
    8fb0:      	ldr	w8, [x19, #0x98]
    8fb4:      	lsl	x1, x8, #3
    8fb8:      	bl	0xa8fc <_vsnprintf+0xa8fc>
    8fbc:      	mov	x0, x19
    8fc0:      	ldp	x29, x30, [sp, #0x10]
    8fc4:      	ldp	x20, x19, [sp], #0x20
    8fc8:      	autibsp
    8fcc:      	eor	x16, x30, x30, lsl #1
    8fd0:      	tbz	x16, #0x3e, 0x8fd8 <__ZN8AppleIOPD2Ev+0x64>
    8fd4:      	brk	#0xc471
    8fd8:      	b	0xaa1c <_vsnprintf+0xaa1c>

0000000000008fdc <__ZNK8AppleIOP12getMetaClassEv>:
    8fdc:      	bti	c
    8fe0:      	adrp	x0, 0xc000 <_kmod_info>
    8fe4:      	add	x0, x0, #0x150
    8fe8:      	ret

0000000000008fec <__ZN8AppleIOP9MetaClassC2Ev>:
    8fec:      	bti	c
    8ff0:      	pacibsp
    8ff4:      	stp	x29, x30, [sp, #-0x10]!
    8ff8:      	mov	x29, sp
    8ffc:      	adrp	x1, 0x1000 <_vsnprintf+0x1000>
    9000:      	add	x1, x1, #0x526
    9004:      	adrp	x2, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    9008:      	ldr	x2, [x2, #0xe28]
    900c:      	mov	w3, #0xf0               ; =240
    9010:      	bl	0xaa3c <_vsnprintf+0xaa3c>
    9014:      	adrp	x16, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    9018:      	add	x16, x16, #0xa98
    901c:      	add	x16, x16, #0x10
    9020:      	mov	x17, x0
    9024:      	movk	x17, #0xcda1, lsl #48
    9028:      	pacda	x16, x17
    902c:      	str	x16, [x0]
    9030:      	ldp	x29, x30, [sp], #0x10
    9034:      	retab

0000000000009038 <__ZNK8AppleIOP9MetaClass5allocEv>:
    9038:      	bti	c
    903c:      	mov	x0, #0x0                ; =0
    9040:      	ret

0000000000009044 <__ZN8AppleIOPnwEm>:
    9044:      	bti	c
    9048:      	mov	x1, x0
    904c:      	adrp	x0, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    9050:      	add	x0, x0, #0xc60
    9054:      	b	0xa9cc <_vsnprintf+0xa9cc>

0000000000009058 <__ZN8AppleIOPdlEPvm>:
    9058:      	bti	c
    905c:      	mov	x2, x1
    9060:      	mov	x1, x0
    9064:      	adrp	x0, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    9068:      	add	x0, x0, #0xc60
    906c:      	b	0xa9bc <_vsnprintf+0xa9bc>

0000000000009070 <__ZN8AppleIOP16getStructuredLogEv>:
    9070:      	bti	c
    9074:      	add	x0, x0, #0x90
    9078:      	ret

000000000000907c <__ZN8AppleIOP9getMsgLogEPjS0_>:
    907c:      	bti	c
    9080:      	add	x0, x0, #0x90
    9084:      	b	0x9754 <__ZN18AppleIOPMailboxLog6getLogEPjS0_>

0000000000009088 <__ZN8AppleIOP9MetaClassD0Ev>:
    9088:      	bti	c
    908c:      	b	0xaa4c <_vsnprintf+0xaa4c>

0000000000009090 <__ZN8AppleIOP10logTimeoutEj>:
    9090:      	bti	c
    9094:      	mov	w1, w1
    9098:      	add	x0, x0, #0x90
    909c:      	b	0x9718 <__ZN18AppleIOPMailboxLog10logTimeoutEy>

00000000000090a0 <__ZN8AppleIOP10_lockInboxEv>:
    90a0:      	bti	c
    90a4:      	pacibsp
    90a8:      	stp	x22, x21, [sp, #-0x30]!
    90ac:      	stp	x20, x19, [sp, #0x10]
    90b0:      	stp	x29, x30, [sp, #0x20]
    90b4:      	add	x29, sp, #0x20
    90b8:      	mov	x19, x0
    90bc:      	ldr	x20, [x0, #0xd0]
    90c0:      	mov	w0, #0x0                ; =0
    90c4:      	bl	0xabac <_vsnprintf+0xabac>
    90c8:      	mov	x21, x0
    90cc:      	mov	x0, x20
    90d0:      	bl	0xa97c <_vsnprintf+0xa97c>
    90d4:      	str	w21, [x19, #0xd8]
    90d8:      	ldp	x29, x30, [sp, #0x20]
    90dc:      	ldp	x20, x19, [sp, #0x10]
    90e0:      	ldp	x22, x21, [sp], #0x30
    90e4:      	retab

00000000000090e8 <__ZN8AppleIOP12_unlockInboxEv>:
    90e8:      	bti	c
    90ec:      	pacibsp
    90f0:      	stp	x20, x19, [sp, #-0x20]!
    90f4:      	stp	x29, x30, [sp, #0x10]
    90f8:      	add	x29, sp, #0x10
    90fc:      	ldr	x8, [x0, #0xd0]
    9100:      	ldr	w19, [x0, #0xd8]
    9104:      	mov	x0, x8
    9108:      	bl	0xa98c <_vsnprintf+0xa98c>
    910c:      	mov	x0, x19
    9110:      	ldp	x29, x30, [sp, #0x10]
    9114:      	ldp	x20, x19, [sp], #0x20
    9118:      	autibsp
    911c:      	eor	x16, x30, x30, lsl #1
    9120:      	tbz	x16, #0x3e, 0x9128 <__ZN8AppleIOP12_unlockInboxEv+0x40>
    9124:      	brk	#0xc471
    9128:      	b	0xabac <_vsnprintf+0xabac>

000000000000912c <__ZN8AppleIOP11_lockOutboxEv>:
    912c:      	bti	c
    9130:      	pacibsp
    9134:      	stp	x22, x21, [sp, #-0x30]!
    9138:      	stp	x20, x19, [sp, #0x10]
    913c:      	stp	x29, x30, [sp, #0x20]
    9140:      	add	x29, sp, #0x20
    9144:      	mov	x19, x0
    9148:      	ldr	x20, [x0, #0xe0]
    914c:      	mov	w0, #0x0                ; =0
    9150:      	bl	0xabac <_vsnprintf+0xabac>
    9154:      	mov	x21, x0
    9158:      	mov	x0, x20
    915c:      	bl	0xa97c <_vsnprintf+0xa97c>
    9160:      	str	w21, [x19, #0xe8]
    9164:      	ldp	x29, x30, [sp, #0x20]
    9168:      	ldp	x20, x19, [sp, #0x10]
    916c:      	ldp	x22, x21, [sp], #0x30
    9170:      	retab

0000000000009174 <__ZN8AppleIOP13_unlockOutboxEv>:
    9174:      	bti	c
    9178:      	pacibsp
    917c:      	stp	x20, x19, [sp, #-0x20]!
    9180:      	stp	x29, x30, [sp, #0x10]
    9184:      	add	x29, sp, #0x10
    9188:      	ldr	x8, [x0, #0xe0]
    918c:      	ldr	w19, [x0, #0xe8]
    9190:      	mov	x0, x8
    9194:      	bl	0xa98c <_vsnprintf+0xa98c>
    9198:      	mov	x0, x19
    919c:      	ldp	x29, x30, [sp, #0x10]
    91a0:      	ldp	x20, x19, [sp], #0x20
    91a4:      	autibsp
    91a8:      	eor	x16, x30, x30, lsl #1
    91ac:      	tbz	x16, #0x3e, 0x91b4 <__ZN8AppleIOP13_unlockOutboxEv+0x40>
    91b0:      	brk	#0xc471
    91b4:      	b	0xabac <_vsnprintf+0xabac>

00000000000091b8 <__GLOBAL__sub_I_AppleIOP.cpp>:
    91b8:      	bti	c
    91bc:      	pacibsp
    91c0:      	stp	x29, x30, [sp, #-0x10]!
    91c4:      	mov	x29, sp
    91c8:      	adrp	x0, 0xc000 <_kmod_info>
    91cc:      	add	x0, x0, #0x150
    91d0:      	adrp	x1, 0x1000 <_vsnprintf+0x1000>
    91d4:      	add	x1, x1, #0x526
    91d8:      	adrp	x2, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    91dc:      	ldr	x2, [x2, #0xe28]
    91e0:      	mov	w3, #0xf0               ; =240
    91e4:      	bl	0xaa3c <_vsnprintf+0xaa3c>
    91e8:      	adrp	x16, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    91ec:      	add	x16, x16, #0xa98
    91f0:      	add	x16, x16, #0x10
    91f4:      	mov	x17, x0
    91f8:      	movk	x17, #0xcda1, lsl #48
    91fc:      	pacda	x16, x17
    9200:      	str	x16, [x0]
    9204:      	ldp	x29, x30, [sp], #0x10
    9208:      	retab

000000000000920c <__GLOBAL__D_a>:
    920c:      	bti	c
    9210:      	adrp	x0, 0xc000 <_kmod_info>
    9214:      	add	x0, x0, #0x150
    9218:      	b	0xaa4c <_vsnprintf+0xaa4c>

000000000000921c <__ZN18AppleIOPMailboxLog4initEjPKcj>:
    921c:      	bti	c
    9220:      	pacibsp
    9224:      	stp	x20, x19, [sp, #-0x20]!
    9228:      	stp	x29, x30, [sp, #0x10]
    922c:      	add	x29, sp, #0x10
    9230:      	mov	x19, x0
    9234:      	cbz	x2, 0x9244 <__ZN18AppleIOPMailboxLog4initEjPKcj+0x28>
    9238:      	ldr	w8, [x2]
    923c:      	rev	w8, w8
    9240:      	str	w8, [x19, #0x18]
    9244:      	lsr	w8, w1, #3
    9248:      	add	w9, w8, #0x3
    924c:      	mul	w20, w3, w9
    9250:      	str	w8, [x19, #0x14]
    9254:      	str	wzr, [x19, #0x10]
    9258:      	cbz	w20, 0x929c <__ZN18AppleIOPMailboxLog4initEjPKcj+0x80>
    925c:      	ubfiz	x0, x20, #3, #32
    9260:      	bl	0xa95c <_vsnprintf+0xa95c>
    9264:      	mov	x8, x0
    9268:      	ldr	x0, [x19]
    926c:      	ldr	w9, [x19, #0x8]
    9270:      	str	x8, [x19]
    9274:      	str	w20, [x19, #0x8]
    9278:      	cbz	x0, 0x929c <__ZN18AppleIOPMailboxLog4initEjPKcj+0x80>
    927c:      	lsl	x1, x9, #3
    9280:      	ldp	x29, x30, [sp, #0x10]
    9284:      	ldp	x20, x19, [sp], #0x20
    9288:      	autibsp
    928c:      	eor	x16, x30, x30, lsl #1
    9290:      	tbz	x16, #0x3e, 0x9298 <__ZN18AppleIOPMailboxLog4initEjPKcj+0x7c>
    9294:      	brk	#0xc471
    9298:      	b	0xa8fc <_vsnprintf+0xa8fc>
    929c:      	ldp	x29, x30, [sp, #0x10]
    92a0:      	ldp	x20, x19, [sp], #0x20
    92a4:      	retab

00000000000092a8 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj>:
    92a8:      	bti	c
    92ac:      	pacibsp
    92b0:      	stp	x26, x25, [sp, #-0x50]!
    92b4:      	stp	x24, x23, [sp, #0x10]
    92b8:      	stp	x22, x21, [sp, #0x20]
    92bc:      	stp	x20, x19, [sp, #0x30]
    92c0:      	stp	x29, x30, [sp, #0x40]
    92c4:      	add	x29, sp, #0x40
    92c8:      	ldr	x8, [x0]
    92cc:      	cbz	x8, 0x9650 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3a8>
    92d0:      	mov	x19, x4
    92d4:      	mov	x24, x3
    92d8:      	mov	x22, x2
    92dc:      	mov	x21, x1
    92e0:      	mov	x20, x0
    92e4:      	mov	w25, w2
    92e8:      	ldr	w23, [x20, #0x10]
    92ec:      	ldr	w8, [x20, #0x10]
    92f0:      	ldr	w9, [x20, #0x14]
    92f4:      	add	w8, w8, w9
    92f8:      	add	w8, w8, #0x3
    92fc:      	ldr	w9, [x20, #0x8]
    9300:      	udiv	w10, w8, w9
    9304:      	msub	w1, w10, w9, w8
    9308:      	add	x2, x20, #0x10
    930c:      	mov	x0, x23
    9310:      	bl	0xa9ac <_vsnprintf+0xa9ac>
    9314:      	cbz	w0, 0x92e8 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x40>
    9318:      	bl	0xab8c <_vsnprintf+0xab8c>
    931c:      	ldr	x8, [x20]
    9320:      	cbz	x8, 0x9350 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0xa8>
    9324:      	ldr	w9, [x20, #0x8]
    9328:      	add	x10, x8, x9, lsl #3
    932c:      	eor	x16, x8, x10
    9330:      	tst	x16, #0xffc0000000000000
    9334:      	b.eq	0x933c <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x94>
    9338:      	movk	x10, #0xc8a2, lsl #48
    933c:      	subs	x9, x10, x8
    9340:      	b.lo	0x934c <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0xa4>
    9344:      	lsr	x10, x9, #32
    9348:      	cbz	x10, 0x9354 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0xac>
    934c:      	bl	0xa8ac <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.7>
    9350:      	mov	w9, #0x0                ; =0
    9354:      	lsl	x10, x23, #3
    9358:      	cmp	x10, w10, sxtw
    935c:      	b.ne	0x9688 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3e0>
    9360:      	lsl	x10, x23, #35
    9364:      	tbnz	x10, #0x3f, 0x968c <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3e4>
    9368:      	lsl	w10, w23, #3
    936c:      	add	w11, w10, #0x8
    9370:      	cmp	w11, w9
    9374:      	b.hi	0x968c <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3e4>
    9378:      	adds	x8, x8, x10
    937c:      	cset	w10, hs
    9380:      	sbfx	x9, x10, #0, #1
    9384:      	eor	x10, x9, x10
    9388:      	cbnz	x10, 0x9690 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3e8>
    938c:      	tbnz	x9, #0x3f, 0x9690 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3e8>
    9390:      	str	x0, [x8]
    9394:      	bl	0xab9c <_vsnprintf+0xab9c>
    9398:      	ldr	x8, [x20]
    939c:      	cbz	x8, 0x93cc <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x124>
    93a0:      	ldr	w9, [x20, #0x8]
    93a4:      	add	x10, x8, x9, lsl #3
    93a8:      	eor	x16, x8, x10
    93ac:      	tst	x16, #0xffc0000000000000
    93b0:      	b.eq	0x93b8 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x110>
    93b4:      	movk	x10, #0xc8a2, lsl #48
    93b8:      	subs	x9, x10, x8
    93bc:      	b.lo	0x93c8 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x120>
    93c0:      	lsr	x10, x9, #32
    93c4:      	cbz	x10, 0x93d0 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x128>
    93c8:      	bl	0xa8ac <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.7>
    93cc:      	mov	w9, #0x0                ; =0
    93d0:      	add	w10, w23, #0x1
    93d4:      	lsl	x11, x10, #3
    93d8:      	cmp	x11, w11, sxtw
    93dc:      	b.ne	0x9694 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3ec>
    93e0:      	lsl	x11, x10, #35
    93e4:      	tbnz	x11, #0x3f, 0x9698 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3f0>
    93e8:      	lsl	w10, w10, #3
    93ec:      	add	w11, w10, #0x8
    93f0:      	cmp	w11, w9
    93f4:      	b.hi	0x9698 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3f0>
    93f8:      	adds	x9, x8, x10
    93fc:      	cset	w11, hs
    9400:      	sbfx	x10, x11, #0, #1
    9404:      	eor	x11, x10, x11
    9408:      	cbnz	x11, 0x969c <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3f4>
    940c:      	tbnz	x10, #0x3f, 0x969c <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3f4>
    9410:      	str	x0, [x9]
    9414:      	cbz	x8, 0x9444 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x19c>
    9418:      	ldr	w9, [x20, #0x8]
    941c:      	add	x10, x8, x9, lsl #3
    9420:      	eor	x16, x8, x10
    9424:      	tst	x16, #0xffc0000000000000
    9428:      	b.eq	0x9430 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x188>
    942c:      	movk	x10, #0xc8a2, lsl #48
    9430:      	subs	x9, x10, x8
    9434:      	b.lo	0x9440 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x198>
    9438:      	lsr	x10, x9, #32
    943c:      	cbz	x10, 0x9448 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x1a0>
    9440:      	bl	0xa8ac <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.7>
    9444:      	mov	w9, #0x0                ; =0
    9448:      	add	w10, w23, #0x2
    944c:      	lsl	x11, x10, #3
    9450:      	cmp	x11, w11, sxtw
    9454:      	b.ne	0x96a0 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3f8>
    9458:      	lsl	x11, x10, #35
    945c:      	tbnz	x11, #0x3f, 0x96a4 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3fc>
    9460:      	lsl	w10, w10, #3
    9464:      	add	w11, w10, #0x8
    9468:      	cmp	w11, w9
    946c:      	b.hi	0x96a4 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3fc>
    9470:      	adds	x9, x8, x10
    9474:      	cset	w11, hs
    9478:      	sbfx	x10, x11, #0, #1
    947c:      	eor	x11, x10, x11
    9480:      	cbnz	x11, 0x96a8 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x400>
    9484:      	tbnz	x10, #0x3f, 0x96a8 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x400>
    9488:      	and	x10, x24, #0x3
    948c:      	str	x10, [x9]
    9490:      	ldr	w9, [x20, #0x14]
    9494:      	cbz	w9, 0x95b4 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x30c>
    9498:      	mov	x10, #0x0               ; =0
    949c:      	add	w11, w23, #0x3
    94a0:      	add	x13, x11, x10
    94a4:      	cbz	x21, 0x94e4 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x23c>
    94a8:      	cmp	x10, x25
    94ac:      	b.hs	0x94e4 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x23c>
    94b0:      	ldr	x12, [x21, x10, lsl #3]
    94b4:      	cbz	x8, 0x9560 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x2b8>
    94b8:      	ldr	w14, [x20, #0x8]
    94bc:      	add	x15, x8, x14, lsl #3
    94c0:      	eor	x16, x8, x15
    94c4:      	tst	x16, #0xffc0000000000000
    94c8:      	b.eq	0x94d0 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x228>
    94cc:      	movk	x15, #0xc8a2, lsl #48
    94d0:      	subs	x14, x15, x8
    94d4:      	b.lo	0x9680 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3d8>
    94d8:      	lsr	x15, x14, #32
    94dc:      	cbnz	x15, 0x9680 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3d8>
    94e0:      	b	0x9564 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x2bc>
    94e4:      	cbz	x8, 0x9514 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x26c>
    94e8:      	ldr	w12, [x20, #0x8]
    94ec:      	add	x14, x8, x12, lsl #3
    94f0:      	eor	x16, x8, x14
    94f4:      	tst	x16, #0xffc0000000000000
    94f8:      	b.eq	0x9500 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x258>
    94fc:      	movk	x14, #0xc8a2, lsl #48
    9500:      	subs	x12, x14, x8
    9504:      	b.lo	0x9684 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3dc>
    9508:      	lsr	x14, x12, #32
    950c:      	cbnz	x14, 0x9684 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3dc>
    9510:      	b	0x9518 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x270>
    9514:      	mov	w12, #0x0               ; =0
    9518:      	mov	w13, w13
    951c:      	lsl	x14, x13, #3
    9520:      	cmp	x14, w14, sxtw
    9524:      	b.ne	0x9668 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3c0>
    9528:      	lsl	x14, x13, #35
    952c:      	tbnz	x14, #0x3f, 0x9674 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3cc>
    9530:      	lsl	w13, w13, #3
    9534:      	add	w14, w13, #0x8
    9538:      	cmp	w14, w12
    953c:      	b.hi	0x9674 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3cc>
    9540:      	adds	x13, x8, x13
    9544:      	cset	w14, hs
    9548:      	sbfx	x12, x14, #0, #1
    954c:      	eor	x14, x12, x14
    9550:      	cbnz	x14, 0x9678 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3d0>
    9554:      	tbnz	x12, #0x3f, 0x9678 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3d0>
    9558:      	mov	x12, #0x0               ; =0
    955c:      	b	0x95a4 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x2fc>
    9560:      	mov	w14, #0x0               ; =0
    9564:      	mov	w13, w13
    9568:      	lsl	x15, x13, #3
    956c:      	cmp	x15, w15, sxtw
    9570:      	b.ne	0x966c <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3c4>
    9574:      	lsl	x15, x13, #35
    9578:      	tbnz	x15, #0x3f, 0x9670 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3c8>
    957c:      	lsl	w13, w13, #3
    9580:      	add	w15, w13, #0x8
    9584:      	cmp	w15, w14
    9588:      	b.hi	0x9670 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3c8>
    958c:      	adds	x13, x8, x13
    9590:      	cset	w15, hs
    9594:      	sbfx	x14, x15, #0, #1
    9598:      	eor	x15, x14, x15
    959c:      	cbnz	x15, 0x967c <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3d4>
    95a0:      	tbnz	x14, #0x3f, 0x967c <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3d4>
    95a4:      	str	x12, [x13]
    95a8:      	add	x10, x10, #0x1
    95ac:      	cmp	x9, x10
    95b0:      	b.ne	0x94a0 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x1f8>
    95b4:      	cbz	x21, 0x9650 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3a8>
    95b8:      	cbz	w19, 0x9650 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3a8>
    95bc:      	cmp	w9, #0x2
    95c0:      	b.eq	0x95f8 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x350>
    95c4:      	cmp	w9, #0x1
    95c8:      	b.ne	0x9650 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3a8>
    95cc:      	cbz	w22, 0x9650 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3a8>
    95d0:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    95d4:      	ldr	x8, [x8, #0xe70]
    95d8:      	ldr	w8, [x8]
    95dc:      	tst	w8, #0xfffffff7
    95e0:      	b.eq	0x9650 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3a8>
    95e4:      	ldr	x2, [x21]
    95e8:      	ldr	w1, [x20, #0x18]
    95ec:      	mov	x0, x19
    95f0:      	mov	x3, #0x0                ; =0
    95f4:      	b	0x9620 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x378>
    95f8:      	cmp	w22, #0x2
    95fc:      	b.lo	0x9650 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3a8>
    9600:      	adrp	x8, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    9604:      	ldr	x8, [x8, #0xe70]
    9608:      	ldr	w8, [x8]
    960c:      	tst	w8, #0xfffffff7
    9610:      	b.eq	0x9650 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3a8>
    9614:      	ldp	x2, x3, [x21]
    9618:      	ldr	w1, [x20, #0x18]
    961c:      	mov	x0, x19
    9620:      	mov	x4, #0x0                ; =0
    9624:      	mov	x5, #0x0                ; =0
    9628:      	ldp	x29, x30, [sp, #0x40]
    962c:      	ldp	x20, x19, [sp, #0x30]
    9630:      	ldp	x22, x21, [sp, #0x20]
    9634:      	ldp	x24, x23, [sp, #0x10]
    9638:      	ldp	x26, x25, [sp], #0x50
    963c:      	autibsp
    9640:      	eor	x16, x30, x30, lsl #1
    9644:      	tbz	x16, #0x3e, 0x964c <__ZN18AppleIOPMailboxLog6logMsgEPvjyj+0x3a4>
    9648:      	brk	#0xc471
    964c:      	b	0xab6c <_vsnprintf+0xab6c>
    9650:      	ldp	x29, x30, [sp, #0x40]
    9654:      	ldp	x20, x19, [sp, #0x30]
    9658:      	ldp	x22, x21, [sp, #0x20]
    965c:      	ldp	x24, x23, [sp, #0x10]
    9660:      	ldp	x26, x25, [sp], #0x50
    9664:      	retab
    9668:      	bl	0xa8e8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.16>
    966c:      	bl	0xa8e8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.16>
    9670:      	bl	0xa8c0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.8>
    9674:      	bl	0xa8c0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.8>
    9678:      	bl	0xa8d4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.9>
    967c:      	bl	0xa8d4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.9>
    9680:      	bl	0xa8ac <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.7>
    9684:      	bl	0xa8ac <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.7>
    9688:      	bl	0xa8e8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.16>
    968c:      	bl	0xa8c0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.8>
    9690:      	bl	0xa8d4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.9>
    9694:      	bl	0xa8e8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.16>
    9698:      	bl	0xa8c0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.8>
    969c:      	bl	0xa8d4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.9>
    96a0:      	bl	0xa8e8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.16>
    96a4:      	bl	0xa8c0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.8>
    96a8:      	bl	0xa8d4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.9>

00000000000096ac <__ZNK18AppleIOPMailboxLog6_countEv>:
    96ac:      	bti	c
    96b0:      	ldr	w0, [x0, #0x8]
    96b4:      	ret

00000000000096b8 <__ZN18AppleIOPMailboxLog18logMessageReceivedEPv>:
    96b8:      	bti	c
    96bc:      	ldr	w2, [x0, #0x14]
    96c0:      	mov	x3, #0x0                ; =0
    96c4:      	mov	w4, #0x10               ; =16
    96c8:      	movk	w4, #0x8704, lsl #16
    96cc:      	b	0x92a8 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj>

00000000000096d0 <__ZN18AppleIOPMailboxLog14logMessageSentEPv>:
    96d0:      	bti	c
    96d4:      	ldr	w2, [x0, #0x14]
    96d8:      	mov	w3, #0x2                ; =2
    96dc:      	mov	w4, #0x14               ; =20
    96e0:      	movk	w4, #0x8704, lsl #16
    96e4:      	b	0x92a8 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj>

00000000000096e8 <__ZN18AppleIOPMailboxLog19logReceiveInterruptEv>:
    96e8:      	bti	c
    96ec:      	mov	x1, #0x0                ; =0
    96f0:      	mov	w2, #0x0                ; =0
    96f4:      	mov	w3, #0x1                ; =1
    96f8:      	mov	w4, #0x0                ; =0
    96fc:      	b	0x92a8 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj>

0000000000009700 <__ZN18AppleIOPMailboxLog20logTransmitInterruptEv>:
    9700:      	bti	c
    9704:      	mov	x1, #0x0                ; =0
    9708:      	mov	w2, #0x0                ; =0
    970c:      	mov	w3, #0x3                ; =3
    9710:      	mov	w4, #0x0                ; =0
    9714:      	b	0x92a8 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj>

0000000000009718 <__ZN18AppleIOPMailboxLog10logTimeoutEy>:
    9718:      	bti	c
    971c:      	pacibsp
    9720:      	sub	sp, sp, #0x20
    9724:      	stp	x29, x30, [sp, #0x10]
    9728:      	add	x29, sp, #0x10
    972c:      	orr	x8, x1, #0x8000000000000000
    9730:      	str	x8, [sp, #0x8]
    9734:      	add	x1, sp, #0x8
    9738:      	mov	w2, #0x1                ; =1
    973c:      	mov	w3, #0x1                ; =1
    9740:      	mov	w4, #0x0                ; =0
    9744:      	bl	0x92a8 <__ZN18AppleIOPMailboxLog6logMsgEPvjyj>
    9748:      	ldp	x29, x30, [sp, #0x10]
    974c:      	add	sp, sp, #0x20
    9750:      	retab

0000000000009754 <__ZN18AppleIOPMailboxLog6getLogEPjS0_>:
    9754:      	bti	c
    9758:      	ldr	w8, [x0, #0x8]
    975c:      	str	w8, [x1]
    9760:      	cbz	x2, 0x9770 <__ZN18AppleIOPMailboxLog6getLogEPjS0_+0x1c>
    9764:      	ldr	w8, [x0, #0x14]
    9768:      	add	w8, w8, #0x3
    976c:      	str	w8, [x2]
    9770:      	ldr	x0, [x0]
    9774:      	ret

0000000000009778 <__ZN18AppleIOPMailboxLog6getPosEv>:
    9778:      	bti	c
    977c:      	ldr	w0, [x0, #0x10]
    9780:      	ret

0000000000009784 <__ZN18AppleIOPMailboxLog10getMessageEjjPy>:
    9784:      	bti	c
    9788:      	pacibsp
    978c:      	stp	x29, x30, [sp, #-0x10]!
    9790:      	mov	x29, sp
    9794:      	ldr	w9, [x0, #0x14]
    9798:      	add	w8, w9, #0x3
    979c:      	mul	w8, w8, w2
    97a0:      	ldr	w11, [x0, #0x8]
    97a4:      	udiv	w10, w8, w11
    97a8:      	msub	w8, w10, w11, w8
    97ac:      	cmp	w8, w1
    97b0:      	csel	w10, w11, wzr, hi
    97b4:      	add	w10, w1, w10
    97b8:      	sub	w10, w10, w8
    97bc:      	ldr	x8, [x0]
    97c0:      	cbz	x3, 0x9838 <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0xb4>
    97c4:      	cbz	x8, 0x97f0 <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x6c>
    97c8:      	add	x12, x8, x11, lsl #3
    97cc:      	eor	x16, x8, x12
    97d0:      	tst	x16, #0xffc0000000000000
    97d4:      	b.eq	0x97dc <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x58>
    97d8:      	movk	x12, #0xc8a2, lsl #48
    97dc:      	subs	x12, x12, x8
    97e0:      	b.lo	0x97ec <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x68>
    97e4:      	lsr	x13, x12, #32
    97e8:      	cbz	x13, 0x97f4 <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x70>
    97ec:      	bl	0xa8ac <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.7>
    97f0:      	mov	w12, #0x0               ; =0
    97f4:      	lsl	x13, x10, #3
    97f8:      	cmp	x13, w13, sxtw
    97fc:      	b.ne	0x98c4 <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x140>
    9800:      	lsl	x13, x10, #35
    9804:      	tbnz	x13, #0x3f, 0x98c8 <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x144>
    9808:      	lsl	w13, w10, #3
    980c:      	add	w14, w13, #0x8
    9810:      	cmp	w14, w12
    9814:      	b.hi	0x98c8 <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x144>
    9818:      	adds	x12, x8, x13
    981c:      	cset	w14, hs
    9820:      	sbfx	x13, x14, #0, #1
    9824:      	eor	x14, x13, x14
    9828:      	cbnz	x14, 0x98cc <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x148>
    982c:      	tbnz	x13, #0x3f, 0x98cc <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x148>
    9830:      	ldr	x12, [x12]
    9834:      	str	x12, [x3]
    9838:      	cbz	x8, 0x9864 <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0xe0>
    983c:      	add	x12, x8, x11, lsl #3
    9840:      	eor	x16, x8, x12
    9844:      	tst	x16, #0xffc0000000000000
    9848:      	b.eq	0x9850 <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0xcc>
    984c:      	movk	x12, #0xc8a2, lsl #48
    9850:      	subs	x11, x12, x8
    9854:      	b.lo	0x9860 <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0xdc>
    9858:      	lsr	x12, x11, #32
    985c:      	cbz	x12, 0x9868 <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0xe4>
    9860:      	bl	0xa8ac <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.7>
    9864:      	mov	w11, #0x0               ; =0
    9868:      	add	w9, w9, w10
    986c:      	add	w9, w9, #0x2
    9870:      	lsl	x10, x9, #3
    9874:      	cmp	x10, w10, sxtw
    9878:      	b.ne	0x98b8 <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x134>
    987c:      	lsl	x10, x9, #35
    9880:      	tbnz	x10, #0x3f, 0x98bc <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x138>
    9884:      	lsl	w9, w9, #3
    9888:      	add	w10, w9, #0x8
    988c:      	cmp	w10, w11
    9890:      	b.hi	0x98bc <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x138>
    9894:      	adds	x8, x8, x9
    9898:      	cset	w10, hs
    989c:      	sbfx	x9, x10, #0, #1
    98a0:      	eor	x10, x9, x10
    98a4:      	cbnz	x10, 0x98c0 <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x13c>
    98a8:      	tbnz	x9, #0x3f, 0x98c0 <__ZN18AppleIOPMailboxLog10getMessageEjjPy+0x13c>
    98ac:      	ldr	x0, [x8]
    98b0:      	ldp	x29, x30, [sp], #0x10
    98b4:      	retab
    98b8:      	bl	0xa8e8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.16>
    98bc:      	bl	0xa8c0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.8>
    98c0:      	bl	0xa8d4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.9>
    98c4:      	bl	0xa8e8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.16>
    98c8:      	bl	0xa8c0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.8>
    98cc:      	bl	0xa8d4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.9>

00000000000098d0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter>:
    98d0:      	bti	c
    98d4:      	pacibsp
    98d8:      	sub	sp, sp, #0x80
    98dc:      	stp	x28, x27, [sp, #0x20]
    98e0:      	stp	x26, x25, [sp, #0x30]
    98e4:      	stp	x24, x23, [sp, #0x40]
    98e8:      	stp	x22, x21, [sp, #0x50]
    98ec:      	stp	x20, x19, [sp, #0x60]
    98f0:      	stp	x29, x30, [sp, #0x70]
    98f4:      	add	x29, sp, #0x70
    98f8:      	mov	x19, x1
    98fc:      	mov	x20, x0
    9900:      	adrp	x1, 0x1000 <_vsnprintf+0x1000>
    9904:      	add	x1, x1, #0x55c
    9908:      	mov	x0, x19
    990c:      	bl	0x7380 <__ZN20AppleIOPBufferWriter5writeEPKcz>
    9910:      	ldr	w9, [x20, #0x8]
    9914:      	cbz	w9, 0x9ba0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x2d0>
    9918:      	mov	w25, #0x0               ; =0
    991c:      	adrp	x24, 0x1000 <_vsnprintf+0x1000>
    9920:      	add	x24, x24, #0x5b1
    9924:      	adrp	x21, 0x1000 <_vsnprintf+0x1000>
    9928:      	add	x21, x21, #0x5b4
    992c:      	adrp	x26, 0x1000 <_vsnprintf+0x1000>
    9930:      	add	x26, x26, #0x596
    9934:      	mov	x27, #0x800000000       ; =34359738368
    9938:      	mov	x28, #-0x100000001      ; =-4294967297
    993c:      	adrp	x22, 0x1000 <_vsnprintf+0x1000>
    9940:      	add	x22, x22, #0x5c3
    9944:      	ldr	x8, [x20]
    9948:      	add	x11, x8, w9, uxtw #3
    994c:      	cbz	x8, 0x9964 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x94>
    9950:      	subs	x10, x11, x8
    9954:      	b.lo	0x9bf4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x324>
    9958:      	lsr	x9, x10, #32
    995c:      	cbnz	x9, 0x9bf4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x324>
    9960:      	b	0x9968 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x98>
    9964:      	mov	w10, #0x0               ; =0
    9968:      	mov	w9, w25
    996c:      	lsl	x12, x9, #3
    9970:      	cmp	x12, w12, sxtw
    9974:      	b.ne	0x9bd0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x300>
    9978:      	lsl	x12, x9, #35
    997c:      	tbnz	x12, #0x3f, 0x9bd4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x304>
    9980:      	lsl	w12, w9, #3
    9984:      	add	w13, w12, #0x8
    9988:      	cmp	w13, w10
    998c:      	b.hi	0x9bd4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x304>
    9990:      	adds	x10, x8, x12
    9994:      	cset	w13, hs
    9998:      	sbfx	x12, x13, #0, #1
    999c:      	eor	x13, x12, x13
    99a0:      	cbnz	x13, 0x9bd8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x308>
    99a4:      	tbnz	x12, #0x3f, 0x9bd8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x308>
    99a8:      	ldr	x10, [x10]
    99ac:      	cbz	x8, 0x99c4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0xf4>
    99b0:      	subs	x12, x11, x8
    99b4:      	b.lo	0x9bf8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x328>
    99b8:      	lsr	x13, x12, #32
    99bc:      	cbnz	x13, 0x9bf8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x328>
    99c0:      	b	0x99c8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0xf8>
    99c4:      	mov	w12, #0x0               ; =0
    99c8:      	add	w13, w25, #0x1
    99cc:      	lsl	x14, x13, #3
    99d0:      	cmp	x14, w14, sxtw
    99d4:      	b.ne	0x9bdc <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x30c>
    99d8:      	lsl	x14, x13, #35
    99dc:      	tbnz	x14, #0x3f, 0x9be0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x310>
    99e0:      	lsl	w13, w13, #3
    99e4:      	add	w14, w13, #0x8
    99e8:      	cmp	w14, w12
    99ec:      	b.hi	0x9be0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x310>
    99f0:      	adds	x12, x8, x13
    99f4:      	cset	w14, hs
    99f8:      	sbfx	x13, x14, #0, #1
    99fc:      	eor	x14, x13, x14
    9a00:      	cbnz	x14, 0x9be4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x314>
    9a04:      	tbnz	x13, #0x3f, 0x9be4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x314>
    9a08:      	ldr	x12, [x12]
    9a0c:      	cbz	x8, 0x9a24 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x154>
    9a10:      	subs	x11, x11, x8
    9a14:      	b.lo	0x9bfc <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x32c>
    9a18:      	lsr	x13, x11, #32
    9a1c:      	cbnz	x13, 0x9bfc <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x32c>
    9a20:      	b	0x9a28 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x158>
    9a24:      	mov	w11, #0x0               ; =0
    9a28:      	add	w13, w9, #0x2
    9a2c:      	lsl	x14, x13, #3
    9a30:      	cmp	x14, w14, sxtw
    9a34:      	b.ne	0x9be8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x318>
    9a38:      	lsl	x14, x13, #35
    9a3c:      	tbnz	x14, #0x3f, 0x9bec <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x31c>
    9a40:      	lsl	w13, w13, #3
    9a44:      	add	w14, w13, #0x8
    9a48:      	cmp	w14, w11
    9a4c:      	b.hi	0x9bec <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x31c>
    9a50:      	adds	x8, x8, x13
    9a54:      	cset	w13, hs
    9a58:      	sbfx	x11, x13, #0, #1
    9a5c:      	eor	x13, x11, x13
    9a60:      	cbnz	x13, 0x9bf0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x320>
    9a64:      	tbnz	x11, #0x3f, 0x9bf0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x320>
    9a68:      	add	w25, w9, #0x3
    9a6c:      	ldr	x23, [x8]
    9a70:      	tst	x23, #0x2
    9a74:      	csel	x8, x21, x24, eq
    9a78:      	stp	x10, x8, [sp, #0x8]
    9a7c:      	str	x12, [sp]
    9a80:      	mov	x0, x19
    9a84:      	mov	x1, x26
    9a88:      	bl	0x7380 <__ZN20AppleIOPBufferWriter5writeEPKcz>
    9a8c:      	ldr	w8, [x20, #0x14]
    9a90:      	tbnz	w23, #0x0, 0x9b74 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x2a4>
    9a94:      	cbz	w8, 0x9b84 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x2b4>
    9a98:      	mov	x21, x24
    9a9c:      	mov	w26, #0x0               ; =0
    9aa0:      	lsl	x23, x25, #35
    9aa4:      	mov	x8, #-0x8               ; =-8
    9aa8:      	movk	x8, #0x7fff, lsl #16
    9aac:      	add	x24, x8, w25, uxtw #3
    9ab0:      	ldr	w9, [x20, #0x8]
    9ab4:      	cmp	x25, x9
    9ab8:      	b.hs	0x9b54 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x284>
    9abc:      	ldr	x8, [x20]
    9ac0:      	cbz	x8, 0x9aec <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x21c>
    9ac4:      	add	x10, x8, x9, lsl #3
    9ac8:      	eor	x16, x8, x10
    9acc:      	tst	x16, #0xffc0000000000000
    9ad0:      	b.eq	0x9ad8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x208>
    9ad4:      	movk	x10, #0xc8a2, lsl #48
    9ad8:      	subs	x9, x10, x8
    9adc:      	b.lo	0x9bcc <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x2fc>
    9ae0:      	lsr	x10, x9, #32
    9ae4:      	cbnz	x10, 0x9bcc <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x2fc>
    9ae8:      	b	0x9af0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x220>
    9aec:      	mov	w9, #0x0                ; =0
    9af0:      	add	x24, x24, #0x8
    9af4:      	cmp	x24, x28
    9af8:      	b.ls	0x9bc0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x2f0>
    9afc:      	tbnz	x23, #0x3f, 0x9bc4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x2f4>
    9b00:      	lsr	x10, x23, #32
    9b04:      	add	w11, w10, #0x8
    9b08:      	cmp	w11, w9
    9b0c:      	b.hi	0x9bc4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x2f4>
    9b10:      	adds	x8, x8, x10
    9b14:      	cset	w10, hs
    9b18:      	sbfx	x9, x10, #0, #1
    9b1c:      	eor	x10, x9, x10
    9b20:      	cbnz	x10, 0x9bc8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x2f8>
    9b24:      	tbnz	x9, #0x3f, 0x9bc8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x2f8>
    9b28:      	add	x23, x23, x27
    9b2c:      	add	x25, x25, #0x1
    9b30:      	add	w26, w26, #0x1
    9b34:      	ldr	x8, [x8]
    9b38:      	str	x8, [sp]
    9b3c:      	mov	x0, x19
    9b40:      	mov	x1, x22
    9b44:      	bl	0x7380 <__ZN20AppleIOPBufferWriter5writeEPKcz>
    9b48:      	ldr	w8, [x20, #0x14]
    9b4c:      	cmp	w26, w8
    9b50:      	b.lo	0x9ab0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x1e0>
    9b54:      	adrp	x1, 0x1000 <_vsnprintf+0x1000>
    9b58:      	add	x1, x1, #0x5cd
    9b5c:      	mov	x24, x21
    9b60:      	adrp	x21, 0x1000 <_vsnprintf+0x1000>
    9b64:      	add	x21, x21, #0x5b4
    9b68:      	adrp	x26, 0x1000 <_vsnprintf+0x1000>
    9b6c:      	add	x26, x26, #0x596
    9b70:      	b	0x9b8c <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x2bc>
    9b74:      	add	w25, w8, w25
    9b78:      	adrp	x1, 0x1000 <_vsnprintf+0x1000>
    9b7c:      	add	x1, x1, #0x5b7
    9b80:      	b	0x9b8c <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x2bc>
    9b84:      	adrp	x1, 0x1000 <_vsnprintf+0x1000>
    9b88:      	add	x1, x1, #0x5cd
    9b8c:      	mov	x0, x19
    9b90:      	bl	0x7380 <__ZN20AppleIOPBufferWriter5writeEPKcz>
    9b94:      	ldr	w9, [x20, #0x8]
    9b98:      	cmp	w25, w9
    9b9c:      	b.lo	0x9944 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter+0x74>
    9ba0:      	ldp	x29, x30, [sp, #0x70]
    9ba4:      	ldp	x20, x19, [sp, #0x60]
    9ba8:      	ldp	x22, x21, [sp, #0x50]
    9bac:      	ldp	x24, x23, [sp, #0x40]
    9bb0:      	ldp	x26, x25, [sp, #0x30]
    9bb4:      	ldp	x28, x27, [sp, #0x20]
    9bb8:      	add	sp, sp, #0x80
    9bbc:      	retab
    9bc0:      	bl	0xa8e8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.16>
    9bc4:      	bl	0xa8c0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.8>
    9bc8:      	bl	0xa8d4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.9>
    9bcc:      	bl	0xa8ac <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.7>
    9bd0:      	bl	0xa8e8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.16>
    9bd4:      	bl	0xa8c0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.8>
    9bd8:      	bl	0xa8d4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.9>
    9bdc:      	bl	0xa8e8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.16>
    9be0:      	bl	0xa8c0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.8>
    9be4:      	bl	0xa8d4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.9>
    9be8:      	bl	0xa8e8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.16>
    9bec:      	bl	0xa8c0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.8>
    9bf0:      	bl	0xa8d4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.9>
    9bf4:      	bl	0xa8ac <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.7>
    9bf8:      	bl	0xa8ac <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.7>
    9bfc:      	bl	0xa8ac <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.7>

0000000000009c00 <_OUTLINED_FUNCTION_0>:
    9c00:      	adrp	x0, 0x1000 <_vsnprintf+0x1000>
    9c04:      	add	x0, x0, #0x10d
    9c08:      	eor	x16, x30, x30, lsl #1
    9c0c:      	tbz	x16, #0x3e, 0x9c14 <_OUTLINED_FUNCTION_0+0x14>
    9c10:      	brk	#0xc471
    9c14:      	b	0x9d80 <__ZN9os_detail21panic_trapping_policy4trapEPKc>

0000000000009c18 <_OUTLINED_FUNCTION_1>:
    9c18:      	adrp	x0, 0x1000 <_vsnprintf+0x1000>
    9c1c:      	add	x0, x0, #0x9e
    9c20:      	eor	x16, x30, x30, lsl #1
    9c24:      	tbz	x16, #0x3e, 0x9c2c <_OUTLINED_FUNCTION_1+0x14>
    9c28:      	brk	#0xc471
    9c2c:      	b	0x9d80 <__ZN9os_detail21panic_trapping_policy4trapEPKc>

0000000000009c30 <_OUTLINED_FUNCTION_2>:
    9c30:      	adrp	x0, 0x1000 <_vsnprintf+0x1000>
    9c34:      	add	x0, x0, #0x1a
    9c38:      	eor	x16, x30, x30, lsl #1
    9c3c:      	tbz	x16, #0x3e, 0x9c44 <_OUTLINED_FUNCTION_2+0x14>
    9c40:      	brk	#0xc471
    9c44:      	b	0x9d80 <__ZN9os_detail21panic_trapping_policy4trapEPKc>

0000000000009c48 <_OUTLINED_FUNCTION_3>:
    9c48:      	adrp	x0, 0x0 <_vsnprintf>
    9c4c:      	add	x0, x0, #0xfa8
    9c50:      	eor	x16, x30, x30, lsl #1
    9c54:      	tbz	x16, #0x3e, 0x9c5c <_OUTLINED_FUNCTION_3+0x14>
    9c58:      	brk	#0xc471
    9c5c:      	b	0x9d80 <__ZN9os_detail21panic_trapping_policy4trapEPKc>

0000000000009c60 <__start>:
    9c60:      	bti	c
    9c64:      	adrp	x8, 0xc000 <_kmod_info>
    9c68:      	add	x8, x8, #0xc8
    9c6c:      	ldr	x16, [x8]
    9c70:      	cbz	x16, 0x9c7c <__start+0x1c>
    9c74:      	mov	x17, #0xe4fe            ; =58622
    9c78:      	braa	x16, x17
    9c7c:      	mov	w0, #0x0                ; =0
    9c80:      	ret

0000000000009c84 <_OSKextGetCurrentIdentifier>:
    9c84:      	bti	c
    9c88:      	adrp	x8, 0xc000 <_kmod_info>
    9c8c:      	add	x8, x8, #0x0
    9c90:      	add	x0, x8, #0x10
    9c94:      	ret

0000000000009c98 <_OSKextGetCurrentVersionString>:
    9c98:      	bti	c
    9c9c:      	adrp	x8, 0xc000 <_kmod_info>
    9ca0:      	add	x8, x8, #0x0
    9ca4:      	add	x0, x8, #0x50
    9ca8:      	ret

0000000000009cac <_OSKextGetCurrentLoadTag>:
    9cac:      	bti	c
    9cb0:      	adrp	x8, 0xc000 <_kmod_info>
    9cb4:      	add	x8, x8, #0x0
    9cb8:      	ldr	w0, [x8, #0xc]
    9cbc:      	ret

0000000000009cc0 <__stop>:
    9cc0:      	bti	c
    9cc4:      	adrp	x8, 0xc000 <_kmod_info>
    9cc8:      	add	x8, x8, #0xd0
    9ccc:      	ldr	x16, [x8]
    9cd0:      	cbz	x16, 0x9cdc <__stop+0x1c>
    9cd4:      	mov	x17, #0xe4fe            ; =58622
    9cd8:      	braa	x16, x17
    9cdc:      	mov	w0, #0x0                ; =0
    9ce0:      	ret

0000000000009ce4 <__ZN10AppleA7IOPD1Ev>:
    9ce4:      	bti	c
    9ce8:      	brk	#0x1

0000000000009cec <__ZN10AppleA7IOPD0Ev>:
    9cec:      	bti	c
    9cf0:      	brk	#0x1

0000000000009cf4 <__ZN10AppleA7IOP12_mapFirmwareEyP18IOMemoryDescriptorj>:
    9cf4:      	bti	c
    9cf8:      	pacibsp
    9cfc:      	sub	sp, sp, #0x20
    9d00:      	stp	x29, x30, [sp, #0x10]
    9d04:      	add	x29, sp, #0x10
    9d08:      	mov	w8, #0x445              ; =1093
    9d0c:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

0000000000009d10 <__ZN10AppleA7IOP14_unmapFirmwareEv>:
    9d10:      	bti	c
    9d14:      	pacibsp
    9d18:      	sub	sp, sp, #0x20
    9d1c:      	stp	x29, x30, [sp, #0x10]
    9d20:      	add	x29, sp, #0x10
    9d24:      	mov	w8, #0x44b              ; =1099
    9d28:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

0000000000009d2c <__ZN10AppleA7IOP7_runCPUEb>:
    9d2c:      	bti	c
    9d30:      	pacibsp
    9d34:      	sub	sp, sp, #0x20
    9d38:      	stp	x29, x30, [sp, #0x10]
    9d3c:      	add	x29, sp, #0x10
    9d40:      	mov	w8, #0x451              ; =1105
    9d44:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

0000000000009d48 <__ZN10AppleA7IOP12_generateNMIEv>:
    9d48:      	bti	c
    9d4c:      	pacibsp
    9d50:      	sub	sp, sp, #0x20
    9d54:      	stp	x29, x30, [sp, #0x10]
    9d58:      	add	x29, sp, #0x10
    9d5c:      	mov	w8, #0x457              ; =1111
    9d60:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

0000000000009d64 <__ZN10AppleA7IOP16_syncIOPTimebaseEv>:
    9d64:      	bti	c
    9d68:      	pacibsp
    9d6c:      	sub	sp, sp, #0x20
    9d70:      	stp	x29, x30, [sp, #0x10]
    9d74:      	add	x29, sp, #0x10
    9d78:      	mov	w8, #0x45d              ; =1117
    9d7c:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

0000000000009d80 <__ZN9os_detail21panic_trapping_policy4trapEPKc>:
    9d80:      	bti	c
    9d84:      	pacibsp
    9d88:      	sub	sp, sp, #0x30
    9d8c:      	stp	x29, x30, [sp, #0x20]
    9d90:      	add	x29, sp, #0x20
    9d94:      	mov	w8, #0x35               ; =53
    9d98:      	str	x8, [sp, #0x10]
    9d9c:      	adrp	x8, 0x0 <_vsnprintf>
    9da0:      	add	x8, x8, #0xf99
    9da4:      	stp	x0, x8, [sp]
    9da8:      	adrp	x0, 0x0 <_vsnprintf>
    9dac:      	add	x0, x0, #0xf8d
    9db0:      	bl	0xabbc <_vsnprintf+0xabbc>

0000000000009db4 <__ZN10AppleA7IOP5startEP9IOService.cold.1>:
    9db4:      	bti	c
    9db8:      	pacibsp
    9dbc:      	sub	sp, sp, #0x40
    9dc0:      	stp	x29, x30, [sp, #0x30]
    9dc4:      	add	x29, sp, #0x30
    9dc8:      	mov	w8, #0x29               ; =41
    9dcc:      	adrp	x9, 0x0 <_vsnprintf>
    9dd0:      	add	x9, x9, #0x733
    9dd4:      	stp	x9, x8, [sp, #0x20]
    9dd8:      	adrp	x9, 0x0 <_vsnprintf>
    9ddc:      	add	x9, x9, #0x747
    9de0:      	bl	0x6cd4 <_OUTLINED_FUNCTION_0>

0000000000009de4 <__ZN10AppleA7IOP5startEP9IOService.cold.2>:
    9de4:      	bti	c
    9de8:      	pacibsp
    9dec:      	sub	sp, sp, #0x40
    9df0:      	stp	x29, x30, [sp, #0x30]
    9df4:      	add	x29, sp, #0x30
    9df8:      	mov	w8, #0x4c               ; =76
    9dfc:      	adrp	x9, 0x0 <_vsnprintf>
    9e00:      	add	x9, x9, #0x733
    9e04:      	stp	x9, x8, [sp, #0x20]
    9e08:      	adrp	x9, 0x0 <_vsnprintf>
    9e0c:      	add	x9, x9, #0x83e
    9e10:      	bl	0x6cd4 <_OUTLINED_FUNCTION_0>

0000000000009e14 <__ZN10AppleA7IOP5startEP9IOService.cold.3>:
    9e14:      	bti	c
    9e18:      	pacibsp
    9e1c:      	sub	sp, sp, #0x40
    9e20:      	stp	x29, x30, [sp, #0x30]
    9e24:      	add	x29, sp, #0x30
    9e28:      	mov	w8, #0x4a               ; =74
    9e2c:      	adrp	x9, 0x0 <_vsnprintf>
    9e30:      	add	x9, x9, #0x733
    9e34:      	stp	x9, x8, [sp, #0x20]
    9e38:      	adrp	x9, 0x0 <_vsnprintf>
    9e3c:      	add	x9, x9, #0x81e
    9e40:      	bl	0x6cd4 <_OUTLINED_FUNCTION_0>

0000000000009e44 <__ZN10AppleA7IOP5startEP9IOService.cold.4>:
    9e44:      	bti	c
    9e48:      	pacibsp
    9e4c:      	sub	sp, sp, #0x40
    9e50:      	stp	x29, x30, [sp, #0x30]
    9e54:      	add	x29, sp, #0x30
    9e58:      	mov	w8, #0x6f               ; =111
    9e5c:      	adrp	x9, 0x0 <_vsnprintf>
    9e60:      	add	x9, x9, #0x733
    9e64:      	stp	x9, x8, [sp, #0x20]
    9e68:      	adrp	x9, 0x0 <_vsnprintf>
    9e6c:      	add	x9, x9, #0x890
    9e70:      	bl	0x6cd4 <_OUTLINED_FUNCTION_0>

0000000000009e74 <__ZN10AppleA7IOP5startEP9IOService.cold.5>:
    9e74:      	bti	c
    9e78:      	pacibsp
    9e7c:      	sub	sp, sp, #0x40
    9e80:      	stp	x29, x30, [sp, #0x30]
    9e84:      	add	x29, sp, #0x30
    9e88:      	mov	w8, #0x66               ; =102
    9e8c:      	adrp	x9, 0x0 <_vsnprintf>
    9e90:      	add	x9, x9, #0x733
    9e94:      	stp	x9, x8, [sp, #0x20]
    9e98:      	adrp	x9, 0x0 <_vsnprintf>
    9e9c:      	add	x9, x9, #0x877
    9ea0:      	bl	0x6cd4 <_OUTLINED_FUNCTION_0>

0000000000009ea4 <__ZN10AppleA7IOP5startEP9IOService.cold.6>:
    9ea4:      	bti	c
    9ea8:      	pacibsp
    9eac:      	sub	sp, sp, #0x40
    9eb0:      	stp	x29, x30, [sp, #0x30]
    9eb4:      	add	x29, sp, #0x30
    9eb8:      	mov	w8, #0xb3               ; =179
    9ebc:      	adrp	x9, 0x0 <_vsnprintf>
    9ec0:      	add	x9, x9, #0x733
    9ec4:      	stp	x9, x8, [sp, #0x20]
    9ec8:      	adrp	x9, 0x0 <_vsnprintf>
    9ecc:      	add	x9, x9, #0xa05
    9ed0:      	bl	0x6cd4 <_OUTLINED_FUNCTION_0>

0000000000009ed4 <__ZN10AppleA7IOP5startEP9IOService.cold.7>:
    9ed4:      	bti	c
    9ed8:      	pacibsp
    9edc:      	sub	sp, sp, #0x40
    9ee0:      	stp	x29, x30, [sp, #0x30]
    9ee4:      	add	x29, sp, #0x30
    9ee8:      	mov	w8, #0x3f               ; =63
    9eec:      	adrp	x9, 0x0 <_vsnprintf>
    9ef0:      	add	x9, x9, #0x733
    9ef4:      	stp	x9, x8, [sp, #0x20]
    9ef8:      	adrp	x9, 0x0 <_vsnprintf>
    9efc:      	add	x9, x9, #0x7ea
    9f00:      	bl	0x6cd4 <_OUTLINED_FUNCTION_0>

0000000000009f04 <__ZN10AppleA7IOP5startEP9IOService.cold.8>:
    9f04:      	bti	c
    9f08:      	pacibsp
    9f0c:      	sub	sp, sp, #0x40
    9f10:      	stp	x29, x30, [sp, #0x30]
    9f14:      	add	x29, sp, #0x30
    9f18:      	mov	w8, #0x3d               ; =61
    9f1c:      	adrp	x9, 0x0 <_vsnprintf>
    9f20:      	add	x9, x9, #0x733
    9f24:      	stp	x9, x8, [sp, #0x20]
    9f28:      	adrp	x9, 0x0 <_vsnprintf>
    9f2c:      	add	x9, x9, #0x7cf
    9f30:      	bl	0x6cd4 <_OUTLINED_FUNCTION_0>

0000000000009f34 <__ZN10AppleA7IOP5startEP9IOService.cold.9>:
    9f34:      	bti	c
    9f38:      	pacibsp
    9f3c:      	sub	sp, sp, #0x40
    9f40:      	stp	x29, x30, [sp, #0x30]
    9f44:      	add	x29, sp, #0x30
    9f48:      	mov	w8, #0x38               ; =56
    9f4c:      	adrp	x9, 0x0 <_vsnprintf>
    9f50:      	add	x9, x9, #0x733
    9f54:      	stp	x9, x8, [sp, #0x20]
    9f58:      	adrp	x9, 0x0 <_vsnprintf>
    9f5c:      	add	x9, x9, #0x77c
    9f60:      	bl	0x6cd4 <_OUTLINED_FUNCTION_0>

0000000000009f64 <__ZN10AppleA7IOP5startEP9IOService.cold.10>:
    9f64:      	bti	c
    9f68:      	pacibsp
    9f6c:      	sub	sp, sp, #0x40
    9f70:      	stp	x29, x30, [sp, #0x30]
    9f74:      	add	x29, sp, #0x30
    9f78:      	mov	w8, #0x25               ; =37
    9f7c:      	adrp	x9, 0x0 <_vsnprintf>
    9f80:      	add	x9, x9, #0x733
    9f84:      	stp	x9, x8, [sp, #0x20]
    9f88:      	adrp	x9, 0x0 <_vsnprintf>
    9f8c:      	add	x9, x9, #0x71b
    9f90:      	bl	0x6cd4 <_OUTLINED_FUNCTION_0>

0000000000009f94 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej.cold.1>:
    9f94:      	bti	c
    9f98:      	pacibsp
    9f9c:      	sub	sp, sp, #0x40
    9fa0:      	stp	x29, x30, [sp, #0x30]
    9fa4:      	add	x29, sp, #0x30
    9fa8:      	mov	w8, #0x114              ; =276
    9fac:      	adrp	x9, 0x0 <_vsnprintf>
    9fb0:      	add	x9, x9, #0x733
    9fb4:      	stp	x9, x8, [sp, #0x20]
    9fb8:      	adrp	x9, 0x0 <_vsnprintf>
    9fbc:      	add	x9, x9, #0xaa7
    9fc0:      	stp	x8, x9, [sp, #0x10]
    9fc4:      	adrp	x8, 0x0 <_vsnprintf>
    9fc8:      	add	x8, x8, #0xa12
    9fcc:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

0000000000009fd0 <__ZN10AppleA7IOP19startCPUWithOptionsEP15IOSlaveFirmwarej.cold.2>:
    9fd0:      	bti	c
    9fd4:      	pacibsp
    9fd8:      	sub	sp, sp, #0x40
    9fdc:      	stp	x29, x30, [sp, #0x30]
    9fe0:      	add	x29, sp, #0x30
    9fe4:      	mov	w8, #0xff               ; =255
    9fe8:      	adrp	x9, 0x0 <_vsnprintf>
    9fec:      	add	x9, x9, #0x733
    9ff0:      	stp	x9, x8, [sp, #0x20]
    9ff4:      	adrp	x9, 0x0 <_vsnprintf>
    9ff8:      	add	x9, x9, #0xa64
    9ffc:      	stp	x8, x9, [sp, #0x10]
    a000:      	adrp	x8, 0x0 <_vsnprintf>
    a004:      	add	x8, x8, #0xa12
    a008:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a00c <__ZN10AppleA7IOP7stopCPUEbb.cold.1>:
    a00c:      	bti	c
    a010:      	pacibsp
    a014:      	sub	sp, sp, #0x40
    a018:      	stp	x29, x30, [sp, #0x30]
    a01c:      	add	x29, sp, #0x30
    a020:      	ldr	x8, [x0, #0xb0]
    a024:      	mov	w9, #0x163              ; =355
    a028:      	str	x9, [sp, #0x20]
    a02c:      	adrp	x9, 0x0 <_vsnprintf>
    a030:      	add	x9, x9, #0x733
    a034:      	mov	w10, #0x1               ; =1
    a038:      	stp	x10, x9, [sp, #0x10]
    a03c:      	stp	x8, x10, [sp]
    a040:      	adrp	x0, 0x0 <_vsnprintf>
    a044:      	add	x0, x0, #0xace
    a048:      	bl	0xabbc <_vsnprintf+0xabbc>

000000000000a04c <__ZN10AppleA7IOP16disablePowerLateEv.cold.1>:
    a04c:      	bti	c
    a050:      	pacibsp
    a054:      	sub	sp, sp, #0x20
    a058:      	stp	x29, x30, [sp, #0x10]
    a05c:      	add	x29, sp, #0x10
    a060:      	mov	w8, #0x1b4              ; =436
    a064:      	adrp	x9, 0x0 <_vsnprintf>
    a068:      	add	x9, x9, #0x733
    a06c:      	stp	x9, x8, [sp]
    a070:      	adrp	x0, 0x0 <_vsnprintf>
    a074:      	add	x0, x0, #0xb30
    a078:      	bl	0xabbc <_vsnprintf+0xabbc>

000000000000a07c <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.1>:
    a07c:      	bti	c
    a080:      	pacibsp
    a084:      	sub	sp, sp, #0x40
    a088:      	stp	x29, x30, [sp, #0x30]
    a08c:      	add	x29, sp, #0x30
    a090:      	mov	w8, #0x1ff              ; =511
    a094:      	adrp	x9, 0x0 <_vsnprintf>
    a098:      	add	x9, x9, #0x733
    a09c:      	stp	x9, x8, [sp, #0x20]
    a0a0:      	adrp	x9, 0x0 <_vsnprintf>
    a0a4:      	add	x9, x9, #0xbb7
    a0a8:      	bl	0x6d04 <_OUTLINED_FUNCTION_1>

000000000000a0ac <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.4>:
    a0ac:      	bti	c
    a0b0:      	pacibsp
    a0b4:      	stp	x29, x30, [sp, #-0x10]!
    a0b8:      	mov	x29, sp
    a0bc:      	adrp	x0, 0x1000 <_vsnprintf+0x1000>
    a0c0:      	add	x0, x0, #0x9e
    a0c4:      	bl	0x9d80 <__ZN9os_detail21panic_trapping_policy4trapEPKc>

000000000000a0c8 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.3>:
    a0c8:      	bti	c
    a0cc:      	pacibsp
    a0d0:      	sub	sp, sp, #0x40
    a0d4:      	stp	x29, x30, [sp, #0x30]
    a0d8:      	add	x29, sp, #0x30
    a0dc:      	mov	w8, #0x225              ; =549
    a0e0:      	adrp	x9, 0x0 <_vsnprintf>
    a0e4:      	add	x9, x9, #0x733
    a0e8:      	stp	x9, x8, [sp, #0x20]
    a0ec:      	adrp	x9, 0x0 <_vsnprintf>
    a0f0:      	add	x9, x9, #0xbb7
    a0f4:      	bl	0x6d04 <_OUTLINED_FUNCTION_1>

000000000000a0f8 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.5>:
    a0f8:      	bti	c
    a0fc:      	pacibsp
    a100:      	sub	sp, sp, #0x40
    a104:      	stp	x29, x30, [sp, #0x30]
    a108:      	add	x29, sp, #0x30
    a10c:      	mov	w8, #0x23e              ; =574
    a110:      	adrp	x9, 0x0 <_vsnprintf>
    a114:      	add	x9, x9, #0x733
    a118:      	stp	x9, x8, [sp, #0x20]
    a11c:      	adrp	x9, 0x0 <_vsnprintf>
    a120:      	add	x9, x9, #0xbb7
    a124:      	bl	0x6d04 <_OUTLINED_FUNCTION_1>

000000000000a128 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.6>:
    a128:      	bti	c
    a12c:      	pacibsp
    a130:      	stp	x29, x30, [sp, #-0x10]!
    a134:      	mov	x29, sp
    a138:      	adrp	x0, 0x1000 <_vsnprintf+0x1000>
    a13c:      	add	x0, x0, #0x10d
    a140:      	bl	0x9d80 <__ZN9os_detail21panic_trapping_policy4trapEPKc>

000000000000a144 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.7>:
    a144:      	bti	c
    a148:      	pacibsp
    a14c:      	stp	x29, x30, [sp, #-0x10]!
    a150:      	mov	x29, sp
    a154:      	adrp	x0, 0x1000 <_vsnprintf+0x1000>
    a158:      	add	x0, x0, #0x1a
    a15c:      	bl	0x9d80 <__ZN9os_detail21panic_trapping_policy4trapEPKc>

000000000000a160 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.8>:
    a160:      	bti	c
    a164:      	pacibsp
    a168:      	sub	sp, sp, #0x40
    a16c:      	stp	x29, x30, [sp, #0x30]
    a170:      	add	x29, sp, #0x30
    a174:      	mov	w8, #0x227              ; =551
    a178:      	adrp	x9, 0x0 <_vsnprintf>
    a17c:      	add	x9, x9, #0x733
    a180:      	stp	x9, x8, [sp, #0x20]
    a184:      	adrp	x9, 0x0 <_vsnprintf>
    a188:      	add	x9, x9, #0xc2e
    a18c:      	bl	0x6d04 <_OUTLINED_FUNCTION_1>

000000000000a190 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.9>:
    a190:      	bti	c
    a194:      	pacibsp
    a198:      	sub	sp, sp, #0x40
    a19c:      	stp	x29, x30, [sp, #0x30]
    a1a0:      	add	x29, sp, #0x30
    a1a4:      	mov	w8, #0x226              ; =550
    a1a8:      	adrp	x9, 0x0 <_vsnprintf>
    a1ac:      	add	x9, x9, #0x733
    a1b0:      	stp	x9, x8, [sp, #0x20]
    a1b4:      	adrp	x9, 0x0 <_vsnprintf>
    a1b8:      	add	x9, x9, #0xc15
    a1bc:      	bl	0x6d04 <_OUTLINED_FUNCTION_1>

000000000000a1c0 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.10>:
    a1c0:      	bti	c
    a1c4:      	pacibsp
    a1c8:      	sub	sp, sp, #0x40
    a1cc:      	stp	x29, x30, [sp, #0x30]
    a1d0:      	add	x29, sp, #0x30
    a1d4:      	mov	w8, #0x21e              ; =542
    a1d8:      	adrp	x9, 0x0 <_vsnprintf>
    a1dc:      	add	x9, x9, #0x733
    a1e0:      	stp	x9, x8, [sp, #0x20]
    a1e4:      	adrp	x9, 0x0 <_vsnprintf>
    a1e8:      	add	x9, x9, #0xbea
    a1ec:      	bl	0x6d04 <_OUTLINED_FUNCTION_1>

000000000000a1f0 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.11>:
    a1f0:      	bti	c
    a1f4:      	pacibsp
    a1f8:      	sub	sp, sp, #0x40
    a1fc:      	stp	x29, x30, [sp, #0x30]
    a200:      	add	x29, sp, #0x30
    a204:      	mov	w8, #0x21d              ; =541
    a208:      	adrp	x9, 0x0 <_vsnprintf>
    a20c:      	add	x9, x9, #0x733
    a210:      	stp	x9, x8, [sp, #0x20]
    a214:      	adrp	x9, 0x0 <_vsnprintf>
    a218:      	add	x9, x9, #0xbcf
    a21c:      	bl	0x6d04 <_OUTLINED_FUNCTION_1>

000000000000a220 <__ZN10AppleA7IOP21_dartMapiBootFirmwareEP8IOMapper.cold.14>:
    a220:      	bti	c
    a224:      	pacibsp
    a228:      	stp	x29, x30, [sp, #-0x10]!
    a22c:      	mov	x29, sp
    a230:      	adrp	x0, 0x0 <_vsnprintf>
    a234:      	add	x0, x0, #0xfa8
    a238:      	bl	0x9d80 <__ZN9os_detail21panic_trapping_policy4trapEPKc>

000000000000a23c <__ZN10AppleA7IOP24_dartMapMemoryDescriptorEP8IOMapperP18IOMemoryDescriptorPy.cold.1>:
    a23c:      	bti	c
    a240:      	pacibsp
    a244:      	sub	sp, sp, #0x40
    a248:      	stp	x29, x30, [sp, #0x30]
    a24c:      	add	x29, sp, #0x30
    a250:      	mov	w8, #0x252              ; =594
    a254:      	adrp	x9, 0x0 <_vsnprintf>
    a258:      	add	x9, x9, #0x733
    a25c:      	stp	x9, x8, [sp, #0x20]
    a260:      	adrp	x9, 0x0 <_vsnprintf>
    a264:      	add	x9, x9, #0xcd1
    a268:      	stp	x8, x9, [sp, #0x10]
    a26c:      	adrp	x8, 0x0 <_vsnprintf>
    a270:      	add	x8, x8, #0xc54
    a274:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a278 <__ZN10AppleA7IOP24_dartMapMemoryDescriptorEP8IOMapperP18IOMemoryDescriptorPy.cold.2>:
    a278:      	bti	c
    a27c:      	pacibsp
    a280:      	sub	sp, sp, #0x40
    a284:      	stp	x29, x30, [sp, #0x30]
    a288:      	add	x29, sp, #0x30
    a28c:      	mov	w8, #0x24a              ; =586
    a290:      	adrp	x9, 0x0 <_vsnprintf>
    a294:      	add	x9, x9, #0x733
    a298:      	stp	x9, x8, [sp, #0x20]
    a29c:      	adrp	x9, 0x0 <_vsnprintf>
    a2a0:      	add	x9, x9, #0xcbe
    a2a4:      	stp	x8, x9, [sp, #0x10]
    a2a8:      	adrp	x8, 0x0 <_vsnprintf>
    a2ac:      	add	x8, x8, #0xc54
    a2b0:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a2b4 <__ZN10AppleA7IOP17setDoorbellActionEPFvP8OSObjectPvjES1_S2_j.cold.1>:
    a2b4:      	bti	c
    a2b8:      	pacibsp
    a2bc:      	sub	sp, sp, #0x40
    a2c0:      	stp	x29, x30, [sp, #0x30]
    a2c4:      	add	x29, sp, #0x30
    a2c8:      	mov	w8, #0x299              ; =665
    a2cc:      	adrp	x9, 0x0 <_vsnprintf>
    a2d0:      	add	x9, x9, #0x733
    a2d4:      	stp	x9, x8, [sp, #0x20]
    a2d8:      	adrp	x9, 0x0 <_vsnprintf>
    a2dc:      	add	x9, x9, #0xd8d
    a2e0:      	stp	x8, x9, [sp, #0x10]
    a2e4:      	adrp	x8, 0x0 <_vsnprintf>
    a2e8:      	add	x8, x8, #0xd2a
    a2ec:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a2f0 <__ZN10AppleA7IOP14_outboxHandlerEP22IOInterruptEventSource.cold.1>:
    a2f0:      	bti	c
    a2f4:      	pacibsp
    a2f8:      	sub	sp, sp, #0x40
    a2fc:      	stp	x29, x30, [sp, #0x30]
    a300:      	add	x29, sp, #0x30
    a304:      	mov	w8, #0x2d3              ; =723
    a308:      	adrp	x9, 0x0 <_vsnprintf>
    a30c:      	add	x9, x9, #0x733
    a310:      	stp	x9, x8, [sp, #0x20]
    a314:      	adrp	x9, 0x0 <_vsnprintf>
    a318:      	add	x9, x9, #0xa64
    a31c:      	stp	x8, x9, [sp, #0x10]
    a320:      	adrp	x8, 0x0 <_vsnprintf>
    a324:      	add	x8, x8, #0xda0
    a328:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a32c <__ZN10AppleA7IOP14getMailboxBulkEPvPj.cold.1>:
    a32c:      	bti	c
    a330:      	pacibsp
    a334:      	sub	sp, sp, #0x40
    a338:      	stp	x29, x30, [sp, #0x30]
    a33c:      	add	x29, sp, #0x30
    a340:      	mov	w8, #0x31f              ; =799
    a344:      	adrp	x9, 0x0 <_vsnprintf>
    a348:      	add	x9, x9, #0x733
    a34c:      	stp	x9, x8, [sp, #0x20]
    a350:      	adrp	x9, 0x0 <_vsnprintf>
    a354:      	add	x9, x9, #0xe3d
    a358:      	stp	x8, x9, [sp, #0x10]
    a35c:      	adrp	x8, 0x0 <_vsnprintf>
    a360:      	add	x8, x8, #0xde2
    a364:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a368 <__ZN10AppleA7IOP14getMailboxBulkEPvPj.cold.2>:
    a368:      	bti	c
    a36c:      	pacibsp
    a370:      	sub	sp, sp, #0x40
    a374:      	stp	x29, x30, [sp, #0x30]
    a378:      	add	x29, sp, #0x30
    a37c:      	mov	w8, #0x31e              ; =798
    a380:      	adrp	x9, 0x0 <_vsnprintf>
    a384:      	add	x9, x9, #0x733
    a388:      	stp	x9, x8, [sp, #0x20]
    a38c:      	adrp	x9, 0x0 <_vsnprintf>
    a390:      	add	x9, x9, #0xe26
    a394:      	stp	x8, x9, [sp, #0x10]
    a398:      	adrp	x8, 0x0 <_vsnprintf>
    a39c:      	add	x8, x8, #0xde2
    a3a0:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a3a4 <__ZN10AppleA7IOP11postMailboxEjPvjb.cold.1>:
    a3a4:      	bti	c
    a3a8:      	pacibsp
    a3ac:      	sub	sp, sp, #0x40
    a3b0:      	stp	x29, x30, [sp, #0x30]
    a3b4:      	add	x29, sp, #0x30
    a3b8:      	mov	w8, #0x373              ; =883
    a3bc:      	adrp	x9, 0x0 <_vsnprintf>
    a3c0:      	add	x9, x9, #0x733
    a3c4:      	stp	x9, x8, [sp, #0x20]
    a3c8:      	adrp	x9, 0x0 <_vsnprintf>
    a3cc:      	add	x9, x9, #0xea0
    a3d0:      	stp	x8, x9, [sp, #0x10]
    a3d4:      	adrp	x8, 0x0 <_vsnprintf>
    a3d8:      	add	x8, x8, #0xe59
    a3dc:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a3e0 <__ZN10AppleA7IOP25getWrapperPhysicalAddressEv.cold.1>:
    a3e0:      	bti	c
    a3e4:      	pacibsp
    a3e8:      	sub	sp, sp, #0x40
    a3ec:      	stp	x29, x30, [sp, #0x30]
    a3f0:      	add	x29, sp, #0x30
    a3f4:      	mov	w8, #0x3b0              ; =944
    a3f8:      	adrp	x9, 0x0 <_vsnprintf>
    a3fc:      	add	x9, x9, #0x733
    a400:      	stp	x9, x8, [sp, #0x20]
    a404:      	adrp	x9, 0x0 <_vsnprintf>
    a408:      	add	x9, x9, #0xf08
    a40c:      	stp	x8, x9, [sp, #0x10]
    a410:      	adrp	x8, 0x0 <_vsnprintf>
    a414:      	add	x8, x8, #0xeab
    a418:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a41c <__ZN10AppleA7IOP25getWrapperPhysicalAddressEv.cold.2>:
    a41c:      	bti	c
    a420:      	pacibsp
    a424:      	sub	sp, sp, #0x40
    a428:      	stp	x29, x30, [sp, #0x30]
    a42c:      	add	x29, sp, #0x30
    a430:      	mov	w8, #0x3ae              ; =942
    a434:      	adrp	x9, 0x0 <_vsnprintf>
    a438:      	add	x9, x9, #0x733
    a43c:      	stp	x9, x8, [sp, #0x20]
    a440:      	adrp	x9, 0x0 <_vsnprintf>
    a444:      	add	x9, x9, #0xeed
    a448:      	stp	x8, x9, [sp, #0x10]
    a44c:      	adrp	x8, 0x0 <_vsnprintf>
    a450:      	add	x8, x8, #0xeab
    a454:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a458 <__ZN20AppleIOPBufferWriter5writeEPKcz.cold.1>:
    a458:      	bti	c
    a45c:      	pacibsp
    a460:      	sub	sp, sp, #0x40
    a464:      	stp	x29, x30, [sp, #0x30]
    a468:      	add	x29, sp, #0x30
    a46c:      	mov	w8, #0x3a               ; =58
    a470:      	adrp	x9, 0x1000 <_vsnprintf+0x1000>
    a474:      	add	x9, x9, #0x32f
    a478:      	stp	x9, x8, [sp, #0x20]
    a47c:      	adrp	x9, 0x1000 <_vsnprintf+0x1000>
    a480:      	add	x9, x9, #0x321
    a484:      	stp	x8, x9, [sp, #0x10]
    a488:      	adrp	x8, 0x1000 <_vsnprintf+0x1000>
    a48c:      	add	x8, x8, #0x2ed
    a490:      	adrp	x9, 0x1000 <_vsnprintf+0x1000>
    a494:      	add	x9, x9, #0x23e
    a498:      	stp	x9, x8, [sp]
    a49c:      	adrp	x0, 0x0 <_vsnprintf>
    a4a0:      	add	x0, x0, #0x625
    a4a4:      	bl	0xabbc <_vsnprintf+0xabbc>

000000000000a4a8 <__ZN19AppleWrapperMailboxD1Ev>:
    a4a8:      	bti	c
    a4ac:      	brk	#0x1

000000000000a4b0 <__ZN19AppleWrapperMailboxD0Ev>:
    a4b0:      	bti	c
    a4b4:      	brk	#0x1

000000000000a4b8 <__ZN19AppleWrapperMailbox12_mapFirmwareEyP18IOMemoryDescriptorj>:
    a4b8:      	bti	c
    a4bc:      	pacibsp
    a4c0:      	sub	sp, sp, #0x20
    a4c4:      	stp	x29, x30, [sp, #0x10]
    a4c8:      	add	x29, sp, #0x10
    a4cc:      	mov	w8, #0x445              ; =1093
    a4d0:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

000000000000a4d4 <__ZN19AppleWrapperMailbox14_unmapFirmwareEv>:
    a4d4:      	bti	c
    a4d8:      	pacibsp
    a4dc:      	sub	sp, sp, #0x20
    a4e0:      	stp	x29, x30, [sp, #0x10]
    a4e4:      	add	x29, sp, #0x10
    a4e8:      	mov	w8, #0x44b              ; =1099
    a4ec:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

000000000000a4f0 <__ZN19AppleWrapperMailbox7_runCPUEb>:
    a4f0:      	bti	c
    a4f4:      	pacibsp
    a4f8:      	sub	sp, sp, #0x20
    a4fc:      	stp	x29, x30, [sp, #0x10]
    a500:      	add	x29, sp, #0x10
    a504:      	mov	w8, #0x451              ; =1105
    a508:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

000000000000a50c <__ZN19AppleWrapperMailbox12_generateNMIEv>:
    a50c:      	bti	c
    a510:      	pacibsp
    a514:      	sub	sp, sp, #0x20
    a518:      	stp	x29, x30, [sp, #0x10]
    a51c:      	add	x29, sp, #0x10
    a520:      	mov	w8, #0x457              ; =1111
    a524:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

000000000000a528 <__ZN19AppleWrapperMailbox16_syncIOPTimebaseEv>:
    a528:      	bti	c
    a52c:      	pacibsp
    a530:      	sub	sp, sp, #0x20
    a534:      	stp	x29, x30, [sp, #0x10]
    a538:      	add	x29, sp, #0x10
    a53c:      	mov	w8, #0x45d              ; =1117
    a540:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

000000000000a544 <__ZN19AppleWrapperMailbox19startCPUWithOptionsEP15IOSlaveFirmwarej>:
    a544:      	bti	c
    a548:      	pacibsp
    a54c:      	sub	sp, sp, #0x20
    a550:      	stp	x29, x30, [sp, #0x10]
    a554:      	add	x29, sp, #0x10
    a558:      	mov	w8, #0x464              ; =1124
    a55c:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

000000000000a560 <__ZN19AppleWrapperMailbox7stopCPUEbb>:
    a560:      	bti	c
    a564:      	pacibsp
    a568:      	sub	sp, sp, #0x20
    a56c:      	stp	x29, x30, [sp, #0x10]
    a570:      	add	x29, sp, #0x10
    a574:      	mov	w8, #0x46a              ; =1130
    a578:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

000000000000a57c <__ZN19AppleWrapperMailbox16disablePowerLateEv>:
    a57c:      	bti	c
    a580:      	pacibsp
    a584:      	sub	sp, sp, #0x20
    a588:      	stp	x29, x30, [sp, #0x10]
    a58c:      	add	x29, sp, #0x10
    a590:      	mov	w8, #0x470              ; =1136
    a594:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

000000000000a598 <__ZN19AppleWrapperMailbox21supportReleaseOnEntryEv>:
    a598:      	bti	c
    a59c:      	pacibsp
    a5a0:      	sub	sp, sp, #0x20
    a5a4:      	stp	x29, x30, [sp, #0x10]
    a5a8:      	add	x29, sp, #0x10
    a5ac:      	mov	w8, #0x476              ; =1142
    a5b0:      	bl	0x6d58 <_OUTLINED_FUNCTION_3>

000000000000a5b4 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.1>:
    a5b4:      	bti	c
    a5b8:      	pacibsp
    a5bc:      	sub	sp, sp, #0x40
    a5c0:      	stp	x29, x30, [sp, #0x30]
    a5c4:      	add	x29, sp, #0x30
    a5c8:      	mov	w8, #0x29               ; =41
    a5cc:      	adrp	x9, 0x0 <_vsnprintf>
    a5d0:      	add	x9, x9, #0x733
    a5d4:      	stp	x9, x8, [sp, #0x20]
    a5d8:      	adrp	x9, 0x0 <_vsnprintf>
    a5dc:      	add	x9, x9, #0x747
    a5e0:      	bl	0x8eb0 <_OUTLINED_FUNCTION_0>

000000000000a5e4 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.2>:
    a5e4:      	bti	c
    a5e8:      	pacibsp
    a5ec:      	sub	sp, sp, #0x40
    a5f0:      	stp	x29, x30, [sp, #0x30]
    a5f4:      	add	x29, sp, #0x30
    a5f8:      	mov	w8, #0xb3               ; =179
    a5fc:      	adrp	x9, 0x0 <_vsnprintf>
    a600:      	add	x9, x9, #0x733
    a604:      	stp	x9, x8, [sp, #0x20]
    a608:      	adrp	x9, 0x0 <_vsnprintf>
    a60c:      	add	x9, x9, #0xa05
    a610:      	bl	0x8eb0 <_OUTLINED_FUNCTION_0>

000000000000a614 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.3>:
    a614:      	bti	c
    a618:      	pacibsp
    a61c:      	sub	sp, sp, #0x40
    a620:      	stp	x29, x30, [sp, #0x30]
    a624:      	add	x29, sp, #0x30
    a628:      	mov	w8, #0x6f               ; =111
    a62c:      	adrp	x9, 0x0 <_vsnprintf>
    a630:      	add	x9, x9, #0x733
    a634:      	stp	x9, x8, [sp, #0x20]
    a638:      	adrp	x9, 0x0 <_vsnprintf>
    a63c:      	add	x9, x9, #0x890
    a640:      	bl	0x8eb0 <_OUTLINED_FUNCTION_0>

000000000000a644 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.4>:
    a644:      	bti	c
    a648:      	pacibsp
    a64c:      	sub	sp, sp, #0x40
    a650:      	stp	x29, x30, [sp, #0x30]
    a654:      	add	x29, sp, #0x30
    a658:      	mov	w8, #0x66               ; =102
    a65c:      	adrp	x9, 0x0 <_vsnprintf>
    a660:      	add	x9, x9, #0x733
    a664:      	stp	x9, x8, [sp, #0x20]
    a668:      	adrp	x9, 0x0 <_vsnprintf>
    a66c:      	add	x9, x9, #0x877
    a670:      	bl	0x8eb0 <_OUTLINED_FUNCTION_0>

000000000000a674 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.5>:
    a674:      	bti	c
    a678:      	pacibsp
    a67c:      	sub	sp, sp, #0x40
    a680:      	stp	x29, x30, [sp, #0x30]
    a684:      	add	x29, sp, #0x30
    a688:      	mov	w8, #0x3f               ; =63
    a68c:      	adrp	x9, 0x0 <_vsnprintf>
    a690:      	add	x9, x9, #0x733
    a694:      	stp	x9, x8, [sp, #0x20]
    a698:      	adrp	x9, 0x0 <_vsnprintf>
    a69c:      	add	x9, x9, #0x7ea
    a6a0:      	bl	0x8eb0 <_OUTLINED_FUNCTION_0>

000000000000a6a4 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.6>:
    a6a4:      	bti	c
    a6a8:      	pacibsp
    a6ac:      	sub	sp, sp, #0x40
    a6b0:      	stp	x29, x30, [sp, #0x30]
    a6b4:      	add	x29, sp, #0x30
    a6b8:      	mov	w8, #0x3d               ; =61
    a6bc:      	adrp	x9, 0x0 <_vsnprintf>
    a6c0:      	add	x9, x9, #0x733
    a6c4:      	stp	x9, x8, [sp, #0x20]
    a6c8:      	adrp	x9, 0x0 <_vsnprintf>
    a6cc:      	add	x9, x9, #0x7cf
    a6d0:      	bl	0x8eb0 <_OUTLINED_FUNCTION_0>

000000000000a6d4 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.7>:
    a6d4:      	bti	c
    a6d8:      	pacibsp
    a6dc:      	sub	sp, sp, #0x40
    a6e0:      	stp	x29, x30, [sp, #0x30]
    a6e4:      	add	x29, sp, #0x30
    a6e8:      	mov	w8, #0x38               ; =56
    a6ec:      	adrp	x9, 0x0 <_vsnprintf>
    a6f0:      	add	x9, x9, #0x733
    a6f4:      	stp	x9, x8, [sp, #0x20]
    a6f8:      	adrp	x9, 0x0 <_vsnprintf>
    a6fc:      	add	x9, x9, #0x77c
    a700:      	bl	0x8eb0 <_OUTLINED_FUNCTION_0>

000000000000a704 <__ZN19AppleWrapperMailbox5startEP9IOService.cold.8>:
    a704:      	bti	c
    a708:      	pacibsp
    a70c:      	sub	sp, sp, #0x40
    a710:      	stp	x29, x30, [sp, #0x30]
    a714:      	add	x29, sp, #0x30
    a718:      	mov	w8, #0x25               ; =37
    a71c:      	adrp	x9, 0x0 <_vsnprintf>
    a720:      	add	x9, x9, #0x733
    a724:      	stp	x9, x8, [sp, #0x20]
    a728:      	adrp	x9, 0x0 <_vsnprintf>
    a72c:      	add	x9, x9, #0x71b
    a730:      	bl	0x8eb0 <_OUTLINED_FUNCTION_0>

000000000000a734 <__ZN19AppleWrapperMailbox17setDoorbellActionEPFvP8OSObjectPvjES1_S2_j.cold.1>:
    a734:      	bti	c
    a738:      	pacibsp
    a73c:      	sub	sp, sp, #0x40
    a740:      	stp	x29, x30, [sp, #0x30]
    a744:      	add	x29, sp, #0x30
    a748:      	mov	w8, #0x299              ; =665
    a74c:      	adrp	x9, 0x0 <_vsnprintf>
    a750:      	add	x9, x9, #0x733
    a754:      	stp	x9, x8, [sp, #0x20]
    a758:      	adrp	x9, 0x0 <_vsnprintf>
    a75c:      	add	x9, x9, #0xd8d
    a760:      	stp	x8, x9, [sp, #0x10]
    a764:      	adrp	x8, 0x1000 <_vsnprintf+0x1000>
    a768:      	add	x8, x8, #0x3d7
    a76c:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a770 <__ZN19AppleWrapperMailbox14_outboxHandlerEP22IOInterruptEventSource.cold.1>:
    a770:      	bti	c
    a774:      	pacibsp
    a778:      	sub	sp, sp, #0x40
    a77c:      	stp	x29, x30, [sp, #0x30]
    a780:      	add	x29, sp, #0x30
    a784:      	mov	w8, #0x2d3              ; =723
    a788:      	adrp	x9, 0x0 <_vsnprintf>
    a78c:      	add	x9, x9, #0x733
    a790:      	stp	x9, x8, [sp, #0x20]
    a794:      	adrp	x9, 0x0 <_vsnprintf>
    a798:      	add	x9, x9, #0xa64
    a79c:      	stp	x8, x9, [sp, #0x10]
    a7a0:      	adrp	x8, 0x1000 <_vsnprintf+0x1000>
    a7a4:      	add	x8, x8, #0x443
    a7a8:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a7ac <__ZN19AppleWrapperMailbox14getMailboxBulkEPvPj.cold.1>:
    a7ac:      	bti	c
    a7b0:      	pacibsp
    a7b4:      	sub	sp, sp, #0x40
    a7b8:      	stp	x29, x30, [sp, #0x30]
    a7bc:      	add	x29, sp, #0x30
    a7c0:      	mov	w8, #0x31f              ; =799
    a7c4:      	adrp	x9, 0x0 <_vsnprintf>
    a7c8:      	add	x9, x9, #0x733
    a7cc:      	stp	x9, x8, [sp, #0x20]
    a7d0:      	adrp	x9, 0x0 <_vsnprintf>
    a7d4:      	add	x9, x9, #0xe3d
    a7d8:      	stp	x8, x9, [sp, #0x10]
    a7dc:      	adrp	x8, 0x1000 <_vsnprintf+0x1000>
    a7e0:      	add	x8, x8, #0x48e
    a7e4:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a7e8 <__ZN19AppleWrapperMailbox14getMailboxBulkEPvPj.cold.2>:
    a7e8:      	bti	c
    a7ec:      	pacibsp
    a7f0:      	sub	sp, sp, #0x40
    a7f4:      	stp	x29, x30, [sp, #0x30]
    a7f8:      	add	x29, sp, #0x30
    a7fc:      	mov	w8, #0x31e              ; =798
    a800:      	adrp	x9, 0x0 <_vsnprintf>
    a804:      	add	x9, x9, #0x733
    a808:      	stp	x9, x8, [sp, #0x20]
    a80c:      	adrp	x9, 0x0 <_vsnprintf>
    a810:      	add	x9, x9, #0xe26
    a814:      	stp	x8, x9, [sp, #0x10]
    a818:      	adrp	x8, 0x1000 <_vsnprintf+0x1000>
    a81c:      	add	x8, x8, #0x48e
    a820:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a824 <__ZN19AppleWrapperMailbox25getWrapperPhysicalAddressEv.cold.1>:
    a824:      	bti	c
    a828:      	pacibsp
    a82c:      	sub	sp, sp, #0x40
    a830:      	stp	x29, x30, [sp, #0x30]
    a834:      	add	x29, sp, #0x30
    a838:      	mov	w8, #0x3b0              ; =944
    a83c:      	adrp	x9, 0x0 <_vsnprintf>
    a840:      	add	x9, x9, #0x733
    a844:      	stp	x9, x8, [sp, #0x20]
    a848:      	adrp	x9, 0x0 <_vsnprintf>
    a84c:      	add	x9, x9, #0xf08
    a850:      	stp	x8, x9, [sp, #0x10]
    a854:      	adrp	x8, 0x1000 <_vsnprintf+0x1000>
    a858:      	add	x8, x8, #0x4db
    a85c:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a860 <__ZN19AppleWrapperMailbox25getWrapperPhysicalAddressEv.cold.2>:
    a860:      	bti	c
    a864:      	pacibsp
    a868:      	sub	sp, sp, #0x40
    a86c:      	stp	x29, x30, [sp, #0x30]
    a870:      	add	x29, sp, #0x30
    a874:      	mov	w8, #0x3ae              ; =942
    a878:      	adrp	x9, 0x0 <_vsnprintf>
    a87c:      	add	x9, x9, #0x733
    a880:      	stp	x9, x8, [sp, #0x20]
    a884:      	adrp	x9, 0x0 <_vsnprintf>
    a888:      	add	x9, x9, #0xeed
    a88c:      	stp	x8, x9, [sp, #0x10]
    a890:      	adrp	x8, 0x1000 <_vsnprintf+0x1000>
    a894:      	add	x8, x8, #0x4db
    a898:      	bl	0x6d34 <_OUTLINED_FUNCTION_2>

000000000000a89c <__ZN8AppleIOPD1Ev>:
    a89c:      	bti	c
    a8a0:      	brk	#0x1

000000000000a8a4 <__ZN8AppleIOPD0Ev>:
    a8a4:      	bti	c
    a8a8:      	brk	#0x1

000000000000a8ac <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.7>:
    a8ac:      	bti	c
    a8b0:      	pacibsp
    a8b4:      	stp	x29, x30, [sp, #-0x10]!
    a8b8:      	mov	x29, sp
    a8bc:      	bl	0x9c48 <_OUTLINED_FUNCTION_3>

000000000000a8c0 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.8>:
    a8c0:      	bti	c
    a8c4:      	pacibsp
    a8c8:      	stp	x29, x30, [sp, #-0x10]!
    a8cc:      	mov	x29, sp
    a8d0:      	bl	0x9c18 <_OUTLINED_FUNCTION_1>

000000000000a8d4 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.9>:
    a8d4:      	bti	c
    a8d8:      	pacibsp
    a8dc:      	stp	x29, x30, [sp, #-0x10]!
    a8e0:      	mov	x29, sp
    a8e4:      	bl	0x9c00 <_OUTLINED_FUNCTION_0>

000000000000a8e8 <__ZN18AppleIOPMailboxLog9formatLogER20AppleIOPBufferWriter.cold.16>:
    a8e8:      	bti	c
    a8ec:      	pacibsp
    a8f0:      	stp	x29, x30, [sp, #-0x10]!
    a8f4:      	mov	x29, sp
    a8f8:      	bl	0x9c30 <_OUTLINED_FUNCTION_2>

Disassembly of section __TEXT_EXEC,__auth_stubs:

000000000000a8fc <__auth_stubs>:
    a8fc:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a900:      	add	x17, x17, #0xca0
    a904:      	ldr	x16, [x17]
    a908:      	braa	x16, x17
    a90c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a910:      	add	x17, x17, #0xca8
    a914:      	ldr	x16, [x17]
    a918:      	braa	x16, x17
    a91c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a920:      	add	x17, x17, #0xcb0
    a924:      	ldr	x16, [x17]
    a928:      	braa	x16, x17
    a92c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a930:      	add	x17, x17, #0xcb8
    a934:      	ldr	x16, [x17]
    a938:      	braa	x16, x17
    a93c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a940:      	add	x17, x17, #0xcc0
    a944:      	ldr	x16, [x17]
    a948:      	braa	x16, x17
    a94c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a950:      	add	x17, x17, #0xcc8
    a954:      	ldr	x16, [x17]
    a958:      	braa	x16, x17
    a95c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a960:      	add	x17, x17, #0xcd0
    a964:      	ldr	x16, [x17]
    a968:      	braa	x16, x17
    a96c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a970:      	add	x17, x17, #0xcd8
    a974:      	ldr	x16, [x17]
    a978:      	braa	x16, x17
    a97c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a980:      	add	x17, x17, #0xce0
    a984:      	ldr	x16, [x17]
    a988:      	braa	x16, x17
    a98c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a990:      	add	x17, x17, #0xce8
    a994:      	ldr	x16, [x17]
    a998:      	braa	x16, x17
    a99c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a9a0:      	add	x17, x17, #0xcf0
    a9a4:      	ldr	x16, [x17]
    a9a8:      	braa	x16, x17
    a9ac:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a9b0:      	add	x17, x17, #0xcf8
    a9b4:      	ldr	x16, [x17]
    a9b8:      	braa	x16, x17
    a9bc:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a9c0:      	add	x17, x17, #0xd00
    a9c4:      	ldr	x16, [x17]
    a9c8:      	braa	x16, x17
    a9cc:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a9d0:      	add	x17, x17, #0xd08
    a9d4:      	ldr	x16, [x17]
    a9d8:      	braa	x16, x17
    a9dc:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a9e0:      	add	x17, x17, #0xd10
    a9e4:      	ldr	x16, [x17]
    a9e8:      	braa	x16, x17
    a9ec:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    a9f0:      	add	x17, x17, #0xd18
    a9f4:      	ldr	x16, [x17]
    a9f8:      	braa	x16, x17
    a9fc:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aa00:      	add	x17, x17, #0xd20
    aa04:      	ldr	x16, [x17]
    aa08:      	braa	x16, x17
    aa0c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aa10:      	add	x17, x17, #0xd28
    aa14:      	ldr	x16, [x17]
    aa18:      	braa	x16, x17
    aa1c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aa20:      	add	x17, x17, #0xd30
    aa24:      	ldr	x16, [x17]
    aa28:      	braa	x16, x17
    aa2c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aa30:      	add	x17, x17, #0xd38
    aa34:      	ldr	x16, [x17]
    aa38:      	braa	x16, x17
    aa3c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aa40:      	add	x17, x17, #0xd40
    aa44:      	ldr	x16, [x17]
    aa48:      	braa	x16, x17
    aa4c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aa50:      	add	x17, x17, #0xd48
    aa54:      	ldr	x16, [x17]
    aa58:      	braa	x16, x17
    aa5c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aa60:      	add	x17, x17, #0xd50
    aa64:      	ldr	x16, [x17]
    aa68:      	braa	x16, x17
    aa6c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aa70:      	add	x17, x17, #0xd58
    aa74:      	ldr	x16, [x17]
    aa78:      	braa	x16, x17
    aa7c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aa80:      	add	x17, x17, #0xd60
    aa84:      	ldr	x16, [x17]
    aa88:      	braa	x16, x17
    aa8c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aa90:      	add	x17, x17, #0xd68
    aa94:      	ldr	x16, [x17]
    aa98:      	braa	x16, x17
    aa9c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aaa0:      	add	x17, x17, #0xd70
    aaa4:      	ldr	x16, [x17]
    aaa8:      	braa	x16, x17
    aaac:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aab0:      	add	x17, x17, #0xd78
    aab4:      	ldr	x16, [x17]
    aab8:      	braa	x16, x17
    aabc:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aac0:      	add	x17, x17, #0xd80
    aac4:      	ldr	x16, [x17]
    aac8:      	braa	x16, x17
    aacc:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aad0:      	add	x17, x17, #0xd88
    aad4:      	ldr	x16, [x17]
    aad8:      	braa	x16, x17
    aadc:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aae0:      	add	x17, x17, #0xd90
    aae4:      	ldr	x16, [x17]
    aae8:      	braa	x16, x17
    aaec:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aaf0:      	add	x17, x17, #0xd98
    aaf4:      	ldr	x16, [x17]
    aaf8:      	braa	x16, x17
    aafc:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    ab00:      	add	x17, x17, #0xda0
    ab04:      	ldr	x16, [x17]
    ab08:      	braa	x16, x17
    ab0c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    ab10:      	add	x17, x17, #0xda8
    ab14:      	ldr	x16, [x17]
    ab18:      	braa	x16, x17
    ab1c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    ab20:      	add	x17, x17, #0xdb0
    ab24:      	ldr	x16, [x17]
    ab28:      	braa	x16, x17
    ab2c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    ab30:      	add	x17, x17, #0xdb8
    ab34:      	ldr	x16, [x17]
    ab38:      	braa	x16, x17
    ab3c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    ab40:      	add	x17, x17, #0xdc0
    ab44:      	ldr	x16, [x17]
    ab48:      	braa	x16, x17
    ab4c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    ab50:      	add	x17, x17, #0xdc8
    ab54:      	ldr	x16, [x17]
    ab58:      	braa	x16, x17
    ab5c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    ab60:      	add	x17, x17, #0xdd0
    ab64:      	ldr	x16, [x17]
    ab68:      	braa	x16, x17
    ab6c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    ab70:      	add	x17, x17, #0xdd8
    ab74:      	ldr	x16, [x17]
    ab78:      	braa	x16, x17
    ab7c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    ab80:      	add	x17, x17, #0xde0
    ab84:      	ldr	x16, [x17]
    ab88:      	braa	x16, x17
    ab8c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    ab90:      	add	x17, x17, #0xde8
    ab94:      	ldr	x16, [x17]
    ab98:      	braa	x16, x17
    ab9c:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    aba0:      	add	x17, x17, #0xdf0
    aba4:      	ldr	x16, [x17]
    aba8:      	braa	x16, x17
    abac:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    abb0:      	add	x17, x17, #0xdf8
    abb4:      	ldr	x16, [x17]
    abb8:      	braa	x16, x17
    abbc:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    abc0:      	add	x17, x17, #0xe00
    abc4:      	ldr	x16, [x17]
    abc8:      	braa	x16, x17
    abcc:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    abd0:      	add	x17, x17, #0xe08
    abd4:      	ldr	x16, [x17]
    abd8:      	braa	x16, x17
    abdc:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    abe0:      	add	x17, x17, #0xe10
    abe4:      	ldr	x16, [x17]
    abe8:      	braa	x16, x17
    abec:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    abf0:      	add	x17, x17, #0xe18
    abf4:      	ldr	x16, [x17]
    abf8:      	braa	x16, x17
    abfc:      	adrp	x17, 0x12000 <__ZTVN19AppleWrapperMailbox9MetaClassE+0x8>
    ac00:      	add	x17, x17, #0xe20
    ac04:      	ldr	x16, [x17]
    ac08:      	braa	x16, x17
