
/home/httperry/QuickTouch/kdk_extracted/AppleA7IOP-ASCWrap-v4_arm64e:	file format mach-o arm64

Disassembly of section __TEXT_EXEC,__text:

0000000000004000 <__ZN14AppleASCWrapV49MetaClassC1Ev>:
    4000:      	bti	c
    4004:      	pacibsp
    4008:      	stp	x29, x30, [sp, #-0x10]!
    400c:      	mov	x29, sp
    4010:      	adrp	x1, 0x0 <_snprintf>
    4014:      	add	x1, x1, #0x5d8
    4018:      	adrp	x2, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    401c:      	ldr	x2, [x2, #0x878]
    4020:      	mov	w3, #0x1a8              ; =424
    4024:      	bl	0x560c <_snprintf+0x560c>
    4028:      	adrp	x16, 0xc000 <_snprintf+0xc000>
    402c:      	add	x16, x16, #0xab0
    4030:      	add	x16, x16, #0x10
    4034:      	mov	x17, x0
    4038:      	movk	x17, #0xcda1, lsl #48
    403c:      	pacda	x16, x17
    4040:      	str	x16, [x0]
    4044:      	ldp	x29, x30, [sp], #0x10
    4048:      	retab

000000000000404c <__ZN14AppleASCWrapV49MetaClassD1Ev>:
    404c:      	bti	c
    4050:      	b	0x561c <_snprintf+0x561c>

0000000000004054 <__ZN14AppleASCWrapV4C2EPK11OSMetaClass>:
    4054:      	bti	c
    4058:      	pacibsp
    405c:      	stp	x29, x30, [sp, #-0x10]!
    4060:      	mov	x29, sp
    4064:      	bl	0x55ec <_snprintf+0x55ec>
    4068:      	adrp	x16, 0xc000 <_snprintf+0xc000>
    406c:      	add	x16, x16, #0x30
    4070:      	add	x16, x16, #0x10
    4074:      	mov	x17, x0
    4078:      	movk	x17, #0xcda1, lsl #48
    407c:      	pacda	x16, x17
    4080:      	str	x16, [x0]
    4084:      	str	wzr, [x0, #0x188]
    4088:      	str	xzr, [x0, #0x1a0]
    408c:      	ldp	x29, x30, [sp], #0x10
    4090:      	retab

0000000000004094 <__ZN14AppleASCWrapV4C1EPK11OSMetaClass>:
    4094:      	bti	c
    4098:      	pacibsp
    409c:      	stp	x29, x30, [sp, #-0x10]!
    40a0:      	mov	x29, sp
    40a4:      	bl	0x55ec <_snprintf+0x55ec>
    40a8:      	adrp	x16, 0xc000 <_snprintf+0xc000>
    40ac:      	add	x16, x16, #0x30
    40b0:      	add	x16, x16, #0x10
    40b4:      	mov	x17, x0
    40b8:      	movk	x17, #0xcda1, lsl #48
    40bc:      	pacda	x16, x17
    40c0:      	str	x16, [x0]
    40c4:      	str	wzr, [x0, #0x188]
    40c8:      	str	xzr, [x0, #0x1a0]
    40cc:      	ldp	x29, x30, [sp], #0x10
    40d0:      	retab

00000000000040d4 <__ZN14AppleASCWrapV4D2Ev>:
    40d4:      	bti	c
    40d8:      	b	0x55fc <_snprintf+0x55fc>

00000000000040dc <__ZN14AppleASCWrapV4D1Ev>:
    40dc:      	bti	c
    40e0:      	b	0x55fc <_snprintf+0x55fc>

00000000000040e4 <__ZN14AppleASCWrapV4D0Ev>:
    40e4:      	bti	c
    40e8:      	pacibsp
    40ec:      	stp	x20, x19, [sp, #-0x20]!
    40f0:      	stp	x29, x30, [sp, #0x10]
    40f4:      	add	x29, sp, #0x10
    40f8:      	mov	x19, x0
    40fc:      	bl	0x55fc <_snprintf+0x55fc>
    4100:      	adrp	x0, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    4104:      	add	x0, x0, #0x750
    4108:      	mov	x1, x19
    410c:      	mov	w2, #0x1a8              ; =424
    4110:      	ldp	x29, x30, [sp, #0x10]
    4114:      	ldp	x20, x19, [sp], #0x20
    4118:      	autibsp
    411c:      	eor	x16, x30, x30, lsl #1
    4120:      	tbz	x16, #0x3e, 0x4128 <__ZN14AppleASCWrapV4D0Ev+0x44>
    4124:      	brk	#0xc471
    4128:      	b	0x558c <_snprintf+0x558c>

000000000000412c <__ZN14AppleASCWrapV4dlEPvm>:
    412c:      	bti	c
    4130:      	mov	x2, x1
    4134:      	mov	x1, x0
    4138:      	adrp	x0, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    413c:      	add	x0, x0, #0x750
    4140:      	b	0x558c <_snprintf+0x558c>

0000000000004144 <__ZNK14AppleASCWrapV412getMetaClassEv>:
    4144:      	bti	c
    4148:      	adrp	x0, 0x8000 <_kmod_info>
    414c:      	add	x0, x0, #0xd8
    4150:      	ret

0000000000004154 <__ZN14AppleASCWrapV49MetaClassC2Ev>:
    4154:      	bti	c
    4158:      	pacibsp
    415c:      	stp	x29, x30, [sp, #-0x10]!
    4160:      	mov	x29, sp
    4164:      	adrp	x1, 0x0 <_snprintf>
    4168:      	add	x1, x1, #0x5d8
    416c:      	adrp	x2, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    4170:      	ldr	x2, [x2, #0x878]
    4174:      	mov	w3, #0x1a8              ; =424
    4178:      	bl	0x560c <_snprintf+0x560c>
    417c:      	adrp	x16, 0xc000 <_snprintf+0xc000>
    4180:      	add	x16, x16, #0xab0
    4184:      	add	x16, x16, #0x10
    4188:      	mov	x17, x0
    418c:      	movk	x17, #0xcda1, lsl #48
    4190:      	pacda	x16, x17
    4194:      	str	x16, [x0]
    4198:      	ldp	x29, x30, [sp], #0x10
    419c:      	retab

00000000000041a0 <__ZNK14AppleASCWrapV49MetaClass5allocEv>:
    41a0:      	bti	c
    41a4:      	pacibsp
    41a8:      	stp	x20, x19, [sp, #-0x20]!
    41ac:      	stp	x29, x30, [sp, #0x10]
    41b0:      	add	x29, sp, #0x10
    41b4:      	adrp	x0, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    41b8:      	add	x0, x0, #0x750
    41bc:      	mov	w1, #0x1a8              ; =424
    41c0:      	bl	0x559c <_snprintf+0x559c>
    41c4:      	mov	x19, x0
    41c8:      	adrp	x20, 0x8000 <_kmod_info>
    41cc:      	add	x20, x20, #0xd8
    41d0:      	mov	x1, x20
    41d4:      	bl	0x55ec <_snprintf+0x55ec>
    41d8:      	adrp	x16, 0xc000 <_snprintf+0xc000>
    41dc:      	add	x16, x16, #0x30
    41e0:      	add	x16, x16, #0x10
    41e4:      	mov	x17, x0
    41e8:      	movk	x17, #0xcda1, lsl #48
    41ec:      	pacda	x16, x17
    41f0:      	str	x16, [x0]
    41f4:      	str	wzr, [x0, #0x188]
    41f8:      	str	xzr, [x0, #0x1a0]
    41fc:      	mov	x0, x20
    4200:      	bl	0x567c <_snprintf+0x567c>
    4204:      	mov	x0, x19
    4208:      	ldp	x29, x30, [sp, #0x10]
    420c:      	ldp	x20, x19, [sp], #0x20
    4210:      	retab

0000000000004214 <__ZN14AppleASCWrapV4nwEm>:
    4214:      	bti	c
    4218:      	mov	x1, x0
    421c:      	adrp	x0, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    4220:      	add	x0, x0, #0x750
    4224:      	b	0x559c <_snprintf+0x559c>

0000000000004228 <__ZN14AppleASCWrapV4C1Ev>:
    4228:      	bti	c
    422c:      	pacibsp
    4230:      	stp	x20, x19, [sp, #-0x20]!
    4234:      	stp	x29, x30, [sp, #0x10]
    4238:      	add	x29, sp, #0x10
    423c:      	mov	x19, x0
    4240:      	adrp	x20, 0x8000 <_kmod_info>
    4244:      	add	x20, x20, #0xd8
    4248:      	mov	x1, x20
    424c:      	bl	0x55ec <_snprintf+0x55ec>
    4250:      	adrp	x16, 0xc000 <_snprintf+0xc000>
    4254:      	add	x16, x16, #0x30
    4258:      	add	x16, x16, #0x10
    425c:      	mov	x17, x0
    4260:      	movk	x17, #0xcda1, lsl #48
    4264:      	pacda	x16, x17
    4268:      	str	x16, [x0]
    426c:      	str	wzr, [x0, #0x188]
    4270:      	str	xzr, [x0, #0x1a0]
    4274:      	mov	x0, x20
    4278:      	bl	0x567c <_snprintf+0x567c>
    427c:      	mov	x0, x19
    4280:      	ldp	x29, x30, [sp, #0x10]
    4284:      	ldp	x20, x19, [sp], #0x20
    4288:      	retab

000000000000428c <__ZN14AppleASCWrapV4C2Ev>:
    428c:      	bti	c
    4290:      	pacibsp
    4294:      	stp	x20, x19, [sp, #-0x20]!
    4298:      	stp	x29, x30, [sp, #0x10]
    429c:      	add	x29, sp, #0x10
    42a0:      	mov	x19, x0
    42a4:      	adrp	x20, 0x8000 <_kmod_info>
    42a8:      	add	x20, x20, #0xd8
    42ac:      	mov	x1, x20
    42b0:      	bl	0x55ec <_snprintf+0x55ec>
    42b4:      	adrp	x16, 0xc000 <_snprintf+0xc000>
    42b8:      	add	x16, x16, #0x30
    42bc:      	add	x16, x16, #0x10
    42c0:      	mov	x17, x0
    42c4:      	movk	x17, #0xcda1, lsl #48
    42c8:      	pacda	x16, x17
    42cc:      	str	x16, [x0]
    42d0:      	str	wzr, [x0, #0x188]
    42d4:      	str	xzr, [x0, #0x1a0]
    42d8:      	mov	x0, x20
    42dc:      	bl	0x567c <_snprintf+0x567c>
    42e0:      	mov	x0, x19
    42e4:      	ldp	x29, x30, [sp, #0x10]
    42e8:      	ldp	x20, x19, [sp], #0x20
    42ec:      	retab

00000000000042f0 <__ZN14AppleASCWrapV410initializeEv>:
    42f0:      	bti	c
    42f4:      	pacibsp
    42f8:      	stp	x20, x19, [sp, #-0x20]!
    42fc:      	stp	x29, x30, [sp, #0x10]
    4300:      	add	x29, sp, #0x10
    4304:      	mov	x19, x0
    4308:      	ldr	x0, [x0, #0xf8]
    430c:      	ldr	x16, [x0]
    4310:      	mov	x17, x0
    4314:      	movk	x17, #0xcda1, lsl #48
    4318:      	autda	x16, x17
    431c:      	mov	x17, #0x710             ; =1808
    4320:      	add	x16, x16, x17
    4324:      	ldr	x8, [x16]
    4328:      	mov	w1, #0x1                ; =1
    432c:      	mov	w2, #0x0                ; =0
    4330:      	movk	x16, #0xd52d, lsl #48
    4334:      	blraa	x8, x16
    4338:      	str	x0, [x19, #0x190]
    433c:      	cbz	x0, 0x43a4 <__ZN14AppleASCWrapV410initializeEv+0xb4>
    4340:      	ldr	x16, [x0]
    4344:      	mov	x17, x0
    4348:      	movk	x17, #0xcda1, lsl #48
    434c:      	autda	x16, x17
    4350:      	mov	x17, #0x138             ; =312
    4354:      	add	x16, x16, x17
    4358:      	ldr	x8, [x16]
    435c:      	movk	x16, #0x34f6, lsl #48
    4360:      	blraa	x8, x16
    4364:      	str	x0, [x19, #0x198]
    4368:      	cbz	x0, 0x43a8 <__ZN14AppleASCWrapV410initializeEv+0xb8>
    436c:      	adrp	x8, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    4370:      	ldr	x8, [x8, #0x880]
    4374:      	add	x1, x8, #0x980
    4378:      	ldr	x16, [x8, #0x980]
    437c:      	mov	x0, x19
    4380:      	ldp	x29, x30, [sp, #0x10]
    4384:      	ldp	x20, x19, [sp], #0x20
    4388:      	autibsp
    438c:      	eor	x17, x30, x30, lsl #1
    4390:      	tbz	x17, #0x3e, 0x4398 <__ZN14AppleASCWrapV410initializeEv+0xa8>
    4394:      	brk	#0xc471
    4398:      	mov	x17, x1
    439c:      	movk	x17, #0x4a10, lsl #48
    43a0:      	braa	x16, x17
    43a4:      	bl	0x546c <__ZN14AppleASCWrapV410initializeEv.cold.2>
    43a8:      	bl	0x5430 <__ZN14AppleASCWrapV410initializeEv.cold.1>

00000000000043ac <__ZN14AppleASCWrapV411_setIORVBAREy>:
    43ac:      	bti	c
    43b0:      	orr	x8, x1, #0x1
    43b4:      	ldr	w9, [x0, #0x188]
    43b8:      	ldr	x10, [x0, #0x198]
    43bc:      	add	x9, x10, x9
    43c0:      	str	x8, [x9]
    43c4:      	ret

00000000000043c8 <__ZN14AppleASCWrapV416_isIORVBARLockedEv>:
    43c8:      	bti	c
    43cc:      	ldr	w8, [x0, #0x188]
    43d0:      	ldr	x9, [x0, #0x198]
    43d4:      	add	x8, x9, x8
    43d8:      	ldr	x8, [x8]
    43dc:      	and	w0, w8, #0x1
    43e0:      	ret

00000000000043e4 <__ZN14AppleASCWrapV412_mapFirmwareEyP18IOMemoryDescriptorj>:
    43e4:      	bti	c
    43e8:      	pacibsp
    43ec:      	stp	x20, x19, [sp, #-0x20]!
    43f0:      	stp	x29, x30, [sp, #0x10]
    43f4:      	add	x29, sp, #0x10
    43f8:      	tbnz	w3, #0x1, 0x4440 <__ZN14AppleASCWrapV412_mapFirmwareEyP18IOMemoryDescriptorj+0x5c>
    43fc:      	mov	x19, x0
    4400:      	bl	0x55ac <_snprintf+0x55ac>
    4404:      	cbz	w0, 0x442c <__ZN14AppleASCWrapV412_mapFirmwareEyP18IOMemoryDescriptorj+0x48>
    4408:      	ldr	x1, [x19, #0x138]
    440c:      	mov	x0, x19
    4410:      	ldp	x29, x30, [sp, #0x10]
    4414:      	ldp	x20, x19, [sp], #0x20
    4418:      	autibsp
    441c:      	eor	x16, x30, x30, lsl #1
    4420:      	tbz	x16, #0x3e, 0x4428 <__ZN14AppleASCWrapV412_mapFirmwareEyP18IOMemoryDescriptorj+0x44>
    4424:      	brk	#0xc471
    4428:      	b	0x55cc <_snprintf+0x55cc>
    442c:      	ldr	w8, [x19, #0x188]
    4430:      	ldr	x9, [x19, #0x198]
    4434:      	add	x8, x9, x8
    4438:      	ldr	x8, [x8]
    443c:      	tbz	w8, #0x0, 0x444c <__ZN14AppleASCWrapV412_mapFirmwareEyP18IOMemoryDescriptorj+0x68>
    4440:      	ldp	x29, x30, [sp, #0x10]
    4444:      	ldp	x20, x19, [sp], #0x20
    4448:      	retab
    444c:      	bl	0x54a8 <__ZN14AppleASCWrapV412_mapFirmwareEyP18IOMemoryDescriptorj.cold.1>

0000000000004450 <__ZN14AppleASCWrapV414_unmapFirmwareEv>:
    4450:      	bti	c
    4454:      	pacibsp
    4458:      	stp	x20, x19, [sp, #-0x20]!
    445c:      	stp	x29, x30, [sp, #0x10]
    4460:      	add	x29, sp, #0x10
    4464:      	mov	x19, x0
    4468:      	ldr	x0, [x0, #0x1a0]
    446c:      	cbz	x0, 0x44c0 <__ZN14AppleASCWrapV414_unmapFirmwareEv+0x70>
    4470:      	ldr	x16, [x0]
    4474:      	mov	x17, x0
    4478:      	movk	x17, #0xcda1, lsl #48
    447c:      	autda	x16, x17
    4480:      	mov	x17, #0x150             ; =336
    4484:      	add	x16, x16, x17
    4488:      	ldr	x8, [x16]
    448c:      	mov	w1, #0x1                ; =1
    4490:      	movk	x16, #0x9c32, lsl #48
    4494:      	blraa	x8, x16
    4498:      	ldr	x0, [x19, #0x1a0]
    449c:      	cbz	x0, 0x44bc <__ZN14AppleASCWrapV414_unmapFirmwareEv+0x6c>
    44a0:      	ldr	x16, [x0]
    44a4:      	mov	x17, x0
    44a8:      	movk	x17, #0xcda1, lsl #48
    44ac:      	autda	x16, x17
    44b0:      	ldr	x8, [x16, #0x28]!
    44b4:      	movk	x16, #0x3a87, lsl #48
    44b8:      	blraa	x8, x16
    44bc:      	str	xzr, [x19, #0x1a0]
    44c0:      	ldp	x29, x30, [sp, #0x10]
    44c4:      	ldp	x20, x19, [sp], #0x20
    44c8:      	retab

00000000000044cc <__ZN14AppleASCWrapV413_triggerTimerEv>:
    44cc:      	bti	c
    44d0:      	mov	w8, #0x10               ; =16
    44d4:      	ldr	x9, [x0, #0x100]
    44d8:      	str	w8, [x9, #0x1004]
    44dc:      	mov	w8, #0x1                ; =1
    44e0:      	str	w8, [x9, #0x1014]
    44e4:      	ret

00000000000044e8 <__ZN14AppleASCWrapV412_generateNMIEv>:
    44e8:      	bti	c
    44ec:      	mov	w8, #0x10               ; =16
    44f0:      	ldr	x9, [x0, #0x100]
    44f4:      	str	w8, [x9, #0x1004]
    44f8:      	mov	w8, #0x1                ; =1
    44fc:      	str	w8, [x9, #0x1014]
    4500:      	ret

0000000000004504 <__ZN14AppleASCWrapV47_isIdleEPj>:
    4504:      	bti	c
    4508:      	pacibsp
    450c:      	stp	x20, x19, [sp, #-0x20]!
    4510:      	stp	x29, x30, [sp, #0x10]
    4514:      	add	x29, sp, #0x10
    4518:      	mov	x19, x1
    451c:      	ldr	x16, [x0]
    4520:      	mov	x17, x0
    4524:      	movk	x17, #0xcda1, lsl #48
    4528:      	autda	x16, x17
    452c:      	mov	x17, #0x9a8             ; =2472
    4530:      	add	x16, x16, x17
    4534:      	ldr	x8, [x16]
    4538:      	mov	w1, #0x8000             ; =32768
    453c:      	movk	x16, #0xaaa7, lsl #48
    4540:      	blraa	x8, x16
    4544:      	cbz	x19, 0x454c <__ZN14AppleASCWrapV47_isIdleEPj+0x48>
    4548:      	str	w0, [x19]
    454c:      	tst	w0, #0x3
    4550:      	cset	w0, ne
    4554:      	ldp	x29, x30, [sp, #0x10]
    4558:      	ldp	x20, x19, [sp], #0x20
    455c:      	retab

0000000000004560 <__ZN14AppleASCWrapV47_runCPUEb>:
    4560:      	bti	c
    4564:      	ldrb	w8, [x0, #0x132]
    4568:      	tbz	w8, #0x0, 0x460c <__ZN14AppleASCWrapV47_runCPUEb+0xac>
    456c:      	pacibsp
    4570:      	stp	x20, x19, [sp, #-0x20]!
    4574:      	stp	x29, x30, [sp, #0x10]
    4578:      	add	x29, sp, #0x10
    457c:      	mov	x20, x1
    4580:      	mov	x19, x0
    4584:      	ldr	x16, [x0]
    4588:      	mov	x17, x0
    458c:      	movk	x17, #0xcda1, lsl #48
    4590:      	autda	x16, x17
    4594:      	mov	x17, #0x9a8             ; =2472
    4598:      	add	x16, x16, x17
    459c:      	ldr	x8, [x16]
    45a0:      	mov	w1, #0x44               ; =68
    45a4:      	movk	x16, #0xaaa7, lsl #48
    45a8:      	blraa	x8, x16
    45ac:      	ldr	x8, [x19, #0x100]
    45b0:      	cbz	w20, 0x45c0 <__ZN14AppleASCWrapV47_runCPUEb+0x60>
    45b4:      	orr	w9, w0, #0x10
    45b8:      	str	w9, [x8, #0x44]
    45bc:      	b	0x4600 <__ZN14AppleASCWrapV47_runCPUEb+0xa0>
    45c0:      	mov	x9, x19
    45c4:      	movk	x9, #0xcda1, lsl #48
    45c8:      	and	w10, w0, #0xffffffef
    45cc:      	str	w10, [x8, #0x44]
    45d0:      	ldr	x16, [x19]
    45d4:      	autda	x16, x9
    45d8:      	mov	x17, #0x9a8             ; =2472
    45dc:      	add	x16, x16, x17
    45e0:      	ldr	x8, [x16]
    45e4:      	mov	x0, x19
    45e8:      	mov	w1, #0x44               ; =68
    45ec:      	movk	x16, #0xaaa7, lsl #48
    45f0:      	blraa	x8, x16
    45f4:      	and	w8, w0, #0xffffffdf
    45f8:      	ldr	x9, [x19, #0x100]
    45fc:      	str	w8, [x9, #0x44]
    4600:      	ldp	x29, x30, [sp, #0x10]
    4604:      	ldp	x20, x19, [sp], #0x20
    4608:      	autibsp
    460c:      	ret

0000000000004610 <__ZN14AppleASCWrapV410getMailboxEjPvb>:
    4610:      	bti	c
    4614:      	pacibsp
    4618:      	sub	sp, sp, #0x20
    461c:      	stp	x29, x30, [sp, #0x10]
    4620:      	add	x29, sp, #0x10
    4624:      	mov	x1, x2
    4628:      	mov	w8, #0x1                ; =1
    462c:      	stur	w8, [x29, #-0x4]
    4630:      	ldr	x16, [x0]
    4634:      	mov	x17, x0
    4638:      	movk	x17, #0xcda1, lsl #48
    463c:      	autda	x16, x17
    4640:      	mov	x17, #0x918             ; =2328
    4644:      	add	x16, x16, x17
    4648:      	ldr	x8, [x16]
    464c:      	sub	x2, x29, #0x4
    4650:      	movk	x16, #0xa823, lsl #48
    4654:      	blraa	x8, x16
    4658:      	mov	w8, #0x2c7              ; =711
    465c:      	movk	w8, #0xe000, lsl #16
    4660:      	add	w9, w8, #0x11
    4664:      	ldur	w10, [x29, #-0x4]
    4668:      	cmp	w10, #0x1
    466c:      	ccmp	w0, w8, #0x4, ne
    4670:      	csel	w0, w9, w0, ne
    4674:      	ldp	x29, x30, [sp, #0x10]
    4678:      	add	sp, sp, #0x20
    467c:      	retab

0000000000004680 <__ZN14AppleASCWrapV422getMailboxDebugEntriesEv>:
    4680:      	bti	c
    4684:      	pacibsp
    4688:      	stp	x24, x23, [sp, #-0x40]!
    468c:      	stp	x22, x21, [sp, #0x10]
    4690:      	stp	x20, x19, [sp, #0x20]
    4694:      	stp	x29, x30, [sp, #0x30]
    4698:      	add	x29, sp, #0x30
    469c:      	sub	sp, sp, #0x200
    46a0:      	mov	x19, x0
    46a4:      	mov	w20, #0x0               ; =0
    46a8:      	movi.2d	v0, #0000000000000000
    46ac:      	stp	q0, q0, [sp, #0x1e0]
    46b0:      	stp	q0, q0, [sp, #0x1c0]
    46b4:      	stp	q0, q0, [sp, #0x1a0]
    46b8:      	stp	q0, q0, [sp, #0x180]
    46bc:      	stp	q0, q0, [sp, #0x160]
    46c0:      	stp	q0, q0, [sp, #0x140]
    46c4:      	stp	q0, q0, [sp, #0x120]
    46c8:      	stp	q0, q0, [sp, #0x100]
    46cc:      	stp	q0, q0, [sp, #0xe0]
    46d0:      	stp	q0, q0, [sp, #0xc0]
    46d4:      	stp	q0, q0, [sp, #0xa0]
    46d8:      	stp	q0, q0, [sp, #0x80]
    46dc:      	stp	q0, q0, [sp, #0x60]
    46e0:      	stp	q0, q0, [sp, #0x40]
    46e4:      	stp	q0, q0, [sp, #0x20]
    46e8:      	mov	x21, x0
    46ec:      	movk	x21, #0xcda1, lsl #48
    46f0:      	mov	x22, sp
    46f4:      	mov	w23, #0x8150            ; =33104
    46f8:      	stp	q0, q0, [sp]
    46fc:      	ldr	x16, [x19]
    4700:      	autda	x16, x21
    4704:      	mov	x17, #0x9a8             ; =2472
    4708:      	add	x16, x16, x17
    470c:      	ldr	x8, [x16]
    4710:      	add	w1, w20, w23
    4714:      	mov	x0, x19
    4718:      	movk	x16, #0xaaa7, lsl #48
    471c:      	blraa	x8, x16
    4720:      	adds	x8, x22, w20, uxtw
    4724:      	cset	w9, hs
    4728:      	sbfx	x10, x9, #0, #1
    472c:      	eor	x9, x10, x9
    4730:      	cbnz	x9, 0x4768 <__ZN14AppleASCWrapV422getMailboxDebugEntriesEv+0xe8>
    4734:      	str	w0, [x8]
    4738:      	add	w20, w20, #0x4
    473c:      	cmp	w20, #0x200
    4740:      	b.ne	0x46fc <__ZN14AppleASCWrapV422getMailboxDebugEntriesEv+0x7c>
    4744:      	mov	x0, sp
    4748:      	mov	w1, #0x200              ; =512
    474c:      	bl	0x564c <_snprintf+0x564c>
    4750:      	add	sp, sp, #0x200
    4754:      	ldp	x29, x30, [sp, #0x30]
    4758:      	ldp	x20, x19, [sp, #0x20]
    475c:      	ldp	x22, x21, [sp, #0x10]
    4760:      	ldp	x24, x23, [sp], #0x40
    4764:      	retab
    4768:      	bl	0x54d8 <__ZN14AppleASCWrapV422getMailboxDebugEntriesEv.cold.1>

000000000000476c <__ZN14AppleASCWrapV414getMailboxBulkEPvPj>:
    476c:      	bti	c
    4770:      	pacibsp
    4774:      	stp	x26, x25, [sp, #-0x50]!
    4778:      	stp	x24, x23, [sp, #0x10]
    477c:      	stp	x22, x21, [sp, #0x20]
    4780:      	stp	x20, x19, [sp, #0x30]
    4784:      	stp	x29, x30, [sp, #0x40]
    4788:      	add	x29, sp, #0x40
    478c:      	cbz	x1, 0x48dc <__ZN14AppleASCWrapV414getMailboxBulkEPvPj+0x170>
    4790:      	mov	x19, x2
    4794:      	cbz	x2, 0x48e0 <__ZN14AppleASCWrapV414getMailboxBulkEPvPj+0x174>
    4798:      	mov	x21, x1
    479c:      	mov	x20, x0
    47a0:      	ldr	w24, [x19]
    47a4:      	bl	0x565c <_snprintf+0x565c>
    47a8:      	cbz	w0, 0x47b8 <__ZN14AppleASCWrapV414getMailboxBulkEPvPj+0x4c>
    47ac:      	mov	x22, x0
    47b0:      	mov	w25, #0x0               ; =0
    47b4:      	b	0x48bc <__ZN14AppleASCWrapV414getMailboxBulkEPvPj+0x150>
    47b8:      	ldr	x16, [x20]
    47bc:      	mov	x23, x20
    47c0:      	movk	x23, #0xcda1, lsl #48
    47c4:      	mov	x17, x20
    47c8:      	movk	x17, #0xcda1, lsl #48
    47cc:      	autda	x16, x17
    47d0:      	mov	x17, #0x960             ; =2400
    47d4:      	add	x16, x16, x17
    47d8:      	ldr	x8, [x16]
    47dc:      	mov	x0, x20
    47e0:      	movk	x16, #0x603f, lsl #48
    47e4:      	blraa	x8, x16
    47e8:      	ldr	x16, [x20]
    47ec:      	mov	x17, x20
    47f0:      	movk	x17, #0xcda1, lsl #48
    47f4:      	autda	x16, x17
    47f8:      	mov	x17, #0x9a8             ; =2472
    47fc:      	add	x16, x16, x17
    4800:      	ldr	x8, [x16]
    4804:      	mov	x0, x20
    4808:      	mov	w1, #0x8114             ; =33044
    480c:      	movk	x16, #0xaaa7, lsl #48
    4810:      	blraa	x8, x16
    4814:      	mov	x22, x0
    4818:      	mov	x0, x20
    481c:      	mov	x1, x22
    4820:      	mov	w2, #0xc0000            ; =786432
    4824:      	bl	0x55dc <_snprintf+0x55dc>
    4828:      	and	w8, w22, #0xf00000
    482c:      	cmp	w8, #0x0
    4830:      	mov	w25, #0x0               ; =0
    4834:      	ccmp	w24, #0x0, #0x4, ne
    4838:      	b.ne	0x4848 <__ZN14AppleASCWrapV414getMailboxBulkEPvPj+0xdc>
    483c:      	mov	w22, #0x2d8             ; =728
    4840:      	movk	w22, #0xe000, lsl #16
    4844:      	b	0x489c <__ZN14AppleASCWrapV414getMailboxBulkEPvPj+0x130>
    4848:      	add	x22, x21, w25, uxtw #4
    484c:      	ldr	x16, [x20]
    4850:      	autda	x16, x23
    4854:      	mov	x17, #0x998             ; =2456
    4858:      	add	x16, x16, x17
    485c:      	ldr	x8, [x16]
    4860:      	mov	x0, x20
    4864:      	mov	x1, x22
    4868:      	movk	x16, #0xa58e, lsl #48
    486c:      	blraa	x8, x16
    4870:      	ldr	w26, [x22, #0xc]
    4874:      	add	x0, x20, #0x90
    4878:      	mov	x1, x22
    487c:      	bl	0x563c <_snprintf+0x563c>
    4880:      	str	wzr, [x22, #0xc]
    4884:      	add	w25, w25, #0x1
    4888:      	and	w8, w26, #0xf00000
    488c:      	cmp	w8, #0x100, lsl #12     ; =0x100000
    4890:      	ccmp	w24, w25, #0x0, ne
    4894:      	b.hi	0x4848 <__ZN14AppleASCWrapV414getMailboxBulkEPvPj+0xdc>
    4898:      	mov	w22, #0x0               ; =0
    489c:      	ldr	x16, [x20]
    48a0:      	autda	x16, x23
    48a4:      	mov	x17, #0x968             ; =2408
    48a8:      	add	x16, x16, x17
    48ac:      	ldr	x8, [x16]
    48b0:      	mov	x0, x20
    48b4:      	movk	x16, #0x17ae, lsl #48
    48b8:      	blraa	x8, x16
    48bc:      	str	w25, [x19]
    48c0:      	mov	x0, x22
    48c4:      	ldp	x29, x30, [sp, #0x40]
    48c8:      	ldp	x20, x19, [sp, #0x30]
    48cc:      	ldp	x22, x21, [sp, #0x20]
    48d0:      	ldp	x24, x23, [sp, #0x10]
    48d4:      	ldp	x26, x25, [sp], #0x50
    48d8:      	retab
    48dc:      	bl	0x5530 <__ZN14AppleASCWrapV414getMailboxBulkEPvPj.cold.2>
    48e0:      	bl	0x54f4 <__ZN14AppleASCWrapV414getMailboxBulkEPvPj.cold.1>

00000000000048e4 <__ZN14AppleASCWrapV47_outboxEPv>:
    48e4:      	bti	c
    48e8:      	mov	w8, #0x8830             ; =34864
    48ec:      	ldr	x9, [x0, #0x100]
    48f0:      	add	x8, x9, x8
    48f4:      	ldp	x8, x9, [x8]
    48f8:      	stp	x8, x9, [x1]
    48fc:      	ret

0000000000004900 <__ZN14AppleASCWrapV46_inboxEPv>:
    4900:      	bti	c
    4904:      	mov	w8, #0x8800             ; =34816
    4908:      	ldp	x9, x10, [x1]
    490c:      	ldr	x11, [x0, #0x100]
    4910:      	add	x8, x11, x8
    4914:      	stp	x9, x10, [x8]
    4918:      	ret

000000000000491c <__ZN14AppleASCWrapV419_getKICInboxEnabledEv>:
    491c:      	bti	c
    4920:      	pacibsp
    4924:      	stp	x29, x30, [sp, #-0x10]!
    4928:      	mov	x29, sp
    492c:      	ldr	x16, [x0]
    4930:      	mov	x17, x0
    4934:      	movk	x17, #0xcda1, lsl #48
    4938:      	autda	x16, x17
    493c:      	mov	x17, #0x9a8             ; =2472
    4940:      	add	x16, x16, x17
    4944:      	ldr	x8, [x16]
    4948:      	mov	w1, #0x8110             ; =33040
    494c:      	movk	x16, #0xaaa7, lsl #48
    4950:      	blraa	x8, x16
    4954:      	and	w0, w0, #0x1
    4958:      	ldp	x29, x30, [sp], #0x10
    495c:      	retab

0000000000004960 <__ZN14AppleASCWrapV414_getInboxEmptyEv>:
    4960:      	bti	c
    4964:      	pacibsp
    4968:      	stp	x29, x30, [sp, #-0x10]!
    496c:      	mov	x29, sp
    4970:      	ldr	x16, [x0]
    4974:      	mov	x17, x0
    4978:      	movk	x17, #0xcda1, lsl #48
    497c:      	autda	x16, x17
    4980:      	mov	x17, #0x9a8             ; =2472
    4984:      	add	x16, x16, x17
    4988:      	ldr	x8, [x16]
    498c:      	mov	w1, #0x8110             ; =33040
    4990:      	movk	x16, #0xaaa7, lsl #48
    4994:      	blraa	x8, x16
    4998:      	ubfx	w0, w0, #17, #1
    499c:      	ldp	x29, x30, [sp], #0x10
    49a0:      	retab

00000000000049a4 <__ZN14AppleASCWrapV413_getInboxFullEv>:
    49a4:      	bti	c
    49a8:      	pacibsp
    49ac:      	stp	x20, x19, [sp, #-0x20]!
    49b0:      	stp	x29, x30, [sp, #0x10]
    49b4:      	add	x29, sp, #0x10
    49b8:      	mov	x19, x0
    49bc:      	ldr	x16, [x0]
    49c0:      	mov	x17, x0
    49c4:      	movk	x17, #0xcda1, lsl #48
    49c8:      	autda	x16, x17
    49cc:      	mov	x17, #0x9a8             ; =2472
    49d0:      	add	x16, x16, x17
    49d4:      	ldr	x8, [x16]
    49d8:      	mov	w1, #0x8110             ; =33040
    49dc:      	movk	x16, #0xaaa7, lsl #48
    49e0:      	blraa	x8, x16
    49e4:      	mov	x20, x0
    49e8:      	mov	x0, x19
    49ec:      	mov	x1, x20
    49f0:      	mov	w2, #0xc0000            ; =786432
    49f4:      	bl	0x55bc <_snprintf+0x55bc>
    49f8:      	ubfx	w0, w20, #16, #1
    49fc:      	ldp	x29, x30, [sp, #0x10]
    4a00:      	ldp	x20, x19, [sp], #0x20
    4a04:      	retab

0000000000004a08 <__ZN14AppleASCWrapV413_enableOutboxEb>:
    4a08:      	bti	c
    4a0c:      	pacibsp
    4a10:      	stp	x22, x21, [sp, #-0x30]!
    4a14:      	stp	x20, x19, [sp, #0x10]
    4a18:      	stp	x29, x30, [sp, #0x20]
    4a1c:      	add	x29, sp, #0x20
    4a20:      	mov	x19, x1
    4a24:      	mov	x20, x0
    4a28:      	ldr	x16, [x0]
    4a2c:      	mov	x17, x0
    4a30:      	movk	x17, #0xcda1, lsl #48
    4a34:      	autda	x16, x17
    4a38:      	mov	x17, #0x9a8             ; =2472
    4a3c:      	add	x16, x16, x17
    4a40:      	ldr	x8, [x16]
    4a44:      	mov	w21, #0x8114            ; =33044
    4a48:      	mov	w1, #0x8114             ; =33044
    4a4c:      	movk	x16, #0xaaa7, lsl #48
    4a50:      	blraa	x8, x16
    4a54:      	and	w8, w0, #0xfffffffe
    4a58:      	orr	w8, w8, w19
    4a5c:      	ldr	x9, [x20, #0x100]
    4a60:      	add	x9, x9, x21
    4a64:      	str	w8, [x9]
    4a68:      	ldp	x29, x30, [sp, #0x20]
    4a6c:      	ldp	x20, x19, [sp, #0x10]
    4a70:      	ldp	x22, x21, [sp], #0x30
    4a74:      	retab

0000000000004a78 <__ZN14AppleASCWrapV424renderMailboxDebugStatusEPcm>:
    4a78:      	bti	c
    4a7c:      	pacibsp
    4a80:      	sub	sp, sp, #0x60
    4a84:      	stp	x24, x23, [sp, #0x20]
    4a88:      	stp	x22, x21, [sp, #0x30]
    4a8c:      	stp	x20, x19, [sp, #0x40]
    4a90:      	stp	x29, x30, [sp, #0x50]
    4a94:      	add	x29, sp, #0x50
    4a98:      	mov	x19, x2
    4a9c:      	mov	x20, x1
    4aa0:      	mov	x21, x0
    4aa4:      	bl	0x566c <_snprintf+0x566c>
    4aa8:      	tbz	w0, #0x0, 0x4b80 <__ZN14AppleASCWrapV424renderMailboxDebugStatusEPcm+0x108>
    4aac:      	ldr	x16, [x21]
    4ab0:      	mov	x17, x21
    4ab4:      	movk	x17, #0xcda1, lsl #48
    4ab8:      	autda	x16, x17
    4abc:      	mov	x17, #0x9a8             ; =2472
    4ac0:      	add	x16, x16, x17
    4ac4:      	ldr	x8, [x16]
    4ac8:      	mov	x0, x21
    4acc:      	mov	w1, #0x8000             ; =32768
    4ad0:      	movk	x16, #0xaaa7, lsl #48
    4ad4:      	blraa	x8, x16
    4ad8:      	mov	x22, x0
    4adc:      	ldr	x16, [x21]
    4ae0:      	mov	x17, x21
    4ae4:      	movk	x17, #0xcda1, lsl #48
    4ae8:      	autda	x16, x17
    4aec:      	mov	x17, #0x9a8             ; =2472
    4af0:      	add	x16, x16, x17
    4af4:      	ldr	x8, [x16]
    4af8:      	mov	x0, x21
    4afc:      	mov	w1, #0x8110             ; =33040
    4b00:      	movk	x16, #0xaaa7, lsl #48
    4b04:      	blraa	x8, x16
    4b08:      	mov	x23, x0
    4b0c:      	mov	x17, x21
    4b10:      	ldr	x16, [x21]
    4b14:      	movk	x17, #0xcda1, lsl #48
    4b18:      	autda	x16, x17
    4b1c:      	mov	x17, x16
    4b20:      	xpacd	x17
    4b24:      	cmp	x16, x17
    4b28:      	b.eq	0x4b30 <__ZN14AppleASCWrapV424renderMailboxDebugStatusEPcm+0xb8>
    4b2c:      	brk	#0xc472
    4b30:      	add	x8, x16, #0x9a8
    4b34:      	ldr	x9, [x16, #0x9a8]
    4b38:      	mov	x0, x21
    4b3c:      	mov	w1, #0x8114             ; =33044
    4b40:      	mov	x17, x8
    4b44:      	movk	x17, #0xaaa7, lsl #48
    4b48:      	blraa	x9, x17
    4b4c:      	stp	x23, x0, [sp, #0x8]
    4b50:      	str	x22, [sp]
    4b54:      	adrp	x2, 0x0 <_snprintf>
    4b58:      	add	x2, x2, #0x832
    4b5c:      	mov	x0, x20
    4b60:      	mov	x1, x19
    4b64:      	bl	0x56ac <_snprintf+0x56ac>
    4b68:      	ldp	x29, x30, [sp, #0x50]
    4b6c:      	ldp	x20, x19, [sp, #0x40]
    4b70:      	ldp	x22, x21, [sp, #0x30]
    4b74:      	ldp	x24, x23, [sp, #0x20]
    4b78:      	add	sp, sp, #0x60
    4b7c:      	retab
    4b80:      	adrp	x2, 0x0 <_snprintf>
    4b84:      	add	x2, x2, #0x81e
    4b88:      	mov	x0, x20
    4b8c:      	mov	x1, x19
    4b90:      	ldp	x29, x30, [sp, #0x50]
    4b94:      	ldp	x20, x19, [sp, #0x40]
    4b98:      	ldp	x22, x21, [sp, #0x30]
    4b9c:      	ldp	x24, x23, [sp, #0x20]
    4ba0:      	add	sp, sp, #0x60
    4ba4:      	autibsp
    4ba8:      	eor	x16, x30, x30, lsl #1
    4bac:      	tbz	x16, #0x3e, 0x4bb4 <__ZN14AppleASCWrapV424renderMailboxDebugStatusEPcm+0x13c>
    4bb0:      	brk	#0xc471
    4bb4:      	b	0x56ac <_snprintf+0x56ac>

0000000000004bb8 <__ZN14AppleASCWrapV415_getOutboxEmptyEv>:
    4bb8:      	bti	c
    4bbc:      	pacibsp
    4bc0:      	stp	x20, x19, [sp, #-0x20]!
    4bc4:      	stp	x29, x30, [sp, #0x10]
    4bc8:      	add	x29, sp, #0x10
    4bcc:      	mov	x19, x0
    4bd0:      	ldr	x16, [x0]
    4bd4:      	mov	x17, x0
    4bd8:      	movk	x17, #0xcda1, lsl #48
    4bdc:      	autda	x16, x17
    4be0:      	mov	x17, #0x9a8             ; =2472
    4be4:      	add	x16, x16, x17
    4be8:      	ldr	x8, [x16]
    4bec:      	mov	w1, #0x8114             ; =33044
    4bf0:      	movk	x16, #0xaaa7, lsl #48
    4bf4:      	blraa	x8, x16
    4bf8:      	mov	x20, x0
    4bfc:      	mov	x0, x19
    4c00:      	mov	x1, x20
    4c04:      	mov	w2, #0xc0000            ; =786432
    4c08:      	bl	0x55dc <_snprintf+0x55dc>
    4c0c:      	ubfx	w0, w20, #17, #1
    4c10:      	ldp	x29, x30, [sp, #0x10]
    4c14:      	ldp	x20, x19, [sp], #0x20
    4c18:      	retab

0000000000004c1c <__ZN14AppleASCWrapV421_disableAllInterruptsEv>:
    4c1c:      	bti	c
    4c20:      	ret

0000000000004c24 <__ZN14AppleASCWrapV421_enableInboxInterruptEb>:
    4c24:      	bti	c
    4c28:      	ret

0000000000004c2c <__ZN14AppleASCWrapV422_enableOutboxInterruptEb>:
    4c2c:      	bti	c
    4c30:      	ret

0000000000004c34 <__ZNK14AppleASCWrapV415mailboxItemSizeEv>:
    4c34:      	bti	c
    4c38:      	mov	w0, #0x10               ; =16
    4c3c:      	ret

0000000000004c40 <__ZN14AppleASCWrapV421supportReleaseOnEntryEv>:
    4c40:      	bti	c
    4c44:      	mov	w0, #0x0                ; =0
    4c48:      	ret

0000000000004c4c <__ZN14AppleASCWrapV49MetaClassD0Ev>:
    4c4c:      	bti	c
    4c50:      	b	0x561c <_snprintf+0x561c>

0000000000004c54 <__ZN10AppleA7IOP7stopCPUEv>:
    4c54:      	bti	c
    4c58:      	ldr	x16, [x0]
    4c5c:      	mov	x17, x0
    4c60:      	movk	x17, #0xcda1, lsl #48
    4c64:      	autda	x16, x17
    4c68:      	mov	x17, #0x8c8             ; =2248
    4c6c:      	add	x16, x16, x17
    4c70:      	ldr	x8, [x16]
    4c74:      	mov	x3, x16
    4c78:      	mov	x16, x8
    4c7c:      	mov	w1, #0x0                ; =0
    4c80:      	mov	w2, #0x0                ; =0
    4c84:      	mov	x17, x3
    4c88:      	movk	x17, #0xcbe4, lsl #48
    4c8c:      	braa	x16, x17

0000000000004c90 <__ZN10AppleA7IOP7stopCPUEb>:
    4c90:      	bti	c
    4c94:      	ldr	x16, [x0]
    4c98:      	mov	x17, x0
    4c9c:      	movk	x17, #0xcda1, lsl #48
    4ca0:      	autda	x16, x17
    4ca4:      	mov	x17, #0x8c8             ; =2248
    4ca8:      	add	x16, x16, x17
    4cac:      	ldr	x8, [x16]
    4cb0:      	mov	x3, x16
    4cb4:      	mov	x16, x8
    4cb8:      	mov	w2, #0x0                ; =0
    4cbc:      	mov	x17, x3
    4cc0:      	movk	x17, #0xcbe4, lsl #48
    4cc4:      	braa	x16, x17

0000000000004cc8 <__ZN8AppleIOP10logTimeoutEj>:
    4cc8:      	bti	c
    4ccc:      	mov	w1, w1
    4cd0:      	add	x0, x0, #0x90
    4cd4:      	b	0x562c <_snprintf+0x562c>

0000000000004cd8 <__ZN8AppleIOP10_lockInboxEv>:
    4cd8:      	bti	c
    4cdc:      	pacibsp
    4ce0:      	stp	x22, x21, [sp, #-0x30]!
    4ce4:      	stp	x20, x19, [sp, #0x10]
    4ce8:      	stp	x29, x30, [sp, #0x20]
    4cec:      	add	x29, sp, #0x20
    4cf0:      	mov	x19, x0
    4cf4:      	ldr	x20, [x0, #0xd0]
    4cf8:      	mov	w0, #0x0                ; =0
    4cfc:      	bl	0x568c <_snprintf+0x568c>
    4d00:      	mov	x21, x0
    4d04:      	mov	x0, x20
    4d08:      	bl	0x556c <_snprintf+0x556c>
    4d0c:      	str	w21, [x19, #0xd8]
    4d10:      	ldp	x29, x30, [sp, #0x20]
    4d14:      	ldp	x20, x19, [sp, #0x10]
    4d18:      	ldp	x22, x21, [sp], #0x30
    4d1c:      	retab

0000000000004d20 <__ZN8AppleIOP12_unlockInboxEv>:
    4d20:      	bti	c
    4d24:      	pacibsp
    4d28:      	stp	x20, x19, [sp, #-0x20]!
    4d2c:      	stp	x29, x30, [sp, #0x10]
    4d30:      	add	x29, sp, #0x10
    4d34:      	ldr	x8, [x0, #0xd0]
    4d38:      	ldr	w19, [x0, #0xd8]
    4d3c:      	mov	x0, x8
    4d40:      	bl	0x557c <_snprintf+0x557c>
    4d44:      	mov	x0, x19
    4d48:      	ldp	x29, x30, [sp, #0x10]
    4d4c:      	ldp	x20, x19, [sp], #0x20
    4d50:      	autibsp
    4d54:      	eor	x16, x30, x30, lsl #1
    4d58:      	tbz	x16, #0x3e, 0x4d60 <__ZN8AppleIOP12_unlockInboxEv+0x40>
    4d5c:      	brk	#0xc471
    4d60:      	b	0x568c <_snprintf+0x568c>

0000000000004d64 <__ZN8AppleIOP11_lockOutboxEv>:
    4d64:      	bti	c
    4d68:      	pacibsp
    4d6c:      	stp	x22, x21, [sp, #-0x30]!
    4d70:      	stp	x20, x19, [sp, #0x10]
    4d74:      	stp	x29, x30, [sp, #0x20]
    4d78:      	add	x29, sp, #0x20
    4d7c:      	mov	x19, x0
    4d80:      	ldr	x20, [x0, #0xe0]
    4d84:      	mov	w0, #0x0                ; =0
    4d88:      	bl	0x568c <_snprintf+0x568c>
    4d8c:      	mov	x21, x0
    4d90:      	mov	x0, x20
    4d94:      	bl	0x556c <_snprintf+0x556c>
    4d98:      	str	w21, [x19, #0xe8]
    4d9c:      	ldp	x29, x30, [sp, #0x20]
    4da0:      	ldp	x20, x19, [sp, #0x10]
    4da4:      	ldp	x22, x21, [sp], #0x30
    4da8:      	retab

0000000000004dac <__ZN8AppleIOP13_unlockOutboxEv>:
    4dac:      	bti	c
    4db0:      	pacibsp
    4db4:      	stp	x20, x19, [sp, #-0x20]!
    4db8:      	stp	x29, x30, [sp, #0x10]
    4dbc:      	add	x29, sp, #0x10
    4dc0:      	ldr	x8, [x0, #0xe0]
    4dc4:      	ldr	w19, [x0, #0xe8]
    4dc8:      	mov	x0, x8
    4dcc:      	bl	0x557c <_snprintf+0x557c>
    4dd0:      	mov	x0, x19
    4dd4:      	ldp	x29, x30, [sp, #0x10]
    4dd8:      	ldp	x20, x19, [sp], #0x20
    4ddc:      	autibsp
    4de0:      	eor	x16, x30, x30, lsl #1
    4de4:      	tbz	x16, #0x3e, 0x4dec <__ZN8AppleIOP13_unlockOutboxEv+0x40>
    4de8:      	brk	#0xc471
    4dec:      	b	0x568c <_snprintf+0x568c>

0000000000004df0 <__ZN10AppleA7IOP4_regEj>:
    4df0:      	bti	c
    4df4:      	ldr	x8, [x0, #0x100]
    4df8:      	ldr	w0, [x8, w1, uxtw]
    4dfc:      	ret

0000000000004e00 <__GLOBAL__sub_I_AppleASCWrapV4.cpp>:
    4e00:      	bti	c
    4e04:      	pacibsp
    4e08:      	stp	x29, x30, [sp, #-0x10]!
    4e0c:      	mov	x29, sp
    4e10:      	adrp	x0, 0x8000 <_kmod_info>
    4e14:      	add	x0, x0, #0xd8
    4e18:      	adrp	x1, 0x0 <_snprintf>
    4e1c:      	add	x1, x1, #0x5d8
    4e20:      	adrp	x2, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    4e24:      	ldr	x2, [x2, #0x878]
    4e28:      	mov	w3, #0x1a8              ; =424
    4e2c:      	bl	0x560c <_snprintf+0x560c>
    4e30:      	adrp	x16, 0xc000 <_snprintf+0xc000>
    4e34:      	add	x16, x16, #0xab0
    4e38:      	add	x16, x16, #0x10
    4e3c:      	mov	x17, x0
    4e40:      	movk	x17, #0xcda1, lsl #48
    4e44:      	pacda	x16, x17
    4e48:      	str	x16, [x0]
    4e4c:      	ldp	x29, x30, [sp], #0x10
    4e50:      	retab

0000000000004e54 <__GLOBAL__D_a>:
    4e54:      	bti	c
    4e58:      	adrp	x0, 0x8000 <_kmod_info>
    4e5c:      	add	x0, x0, #0xd8
    4e60:      	b	0x561c <_snprintf+0x561c>

0000000000004e64 <_OUTLINED_FUNCTION_0>:
    4e64:      	adrp	x9, 0x0 <_snprintf>
    4e68:      	add	x9, x9, #0x656
    4e6c:      	stp	x9, x8, [sp]
    4e70:      	adrp	x0, 0x0 <_snprintf>
    4e74:      	add	x0, x0, #0x631
    4e78:      	eor	x16, x30, x30, lsl #1
    4e7c:      	tbz	x16, #0x3e, 0x4e84 <_OUTLINED_FUNCTION_0+0x20>
    4e80:      	brk	#0xc471
    4e84:      	b	0x569c <_snprintf+0x569c>

0000000000004e88 <__ZN17AppleASCWrapV4SEP9MetaClassC1Ev>:
    4e88:      	bti	c
    4e8c:      	pacibsp
    4e90:      	stp	x29, x30, [sp, #-0x10]!
    4e94:      	mov	x29, sp
    4e98:      	adrp	x1, 0x0 <_snprintf>
    4e9c:      	add	x1, x1, #0x8ea
    4ea0:      	adrp	x2, 0x8000 <_kmod_info>
    4ea4:      	add	x2, x2, #0xd8
    4ea8:      	mov	w3, #0x1a8              ; =424
    4eac:      	bl	0x560c <_snprintf+0x560c>
    4eb0:      	adrp	x16, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    4eb4:      	add	x16, x16, #0x648
    4eb8:      	add	x16, x16, #0x10
    4ebc:      	mov	x17, x0
    4ec0:      	movk	x17, #0xcda1, lsl #48
    4ec4:      	pacda	x16, x17
    4ec8:      	str	x16, [x0]
    4ecc:      	ldp	x29, x30, [sp], #0x10
    4ed0:      	retab

0000000000004ed4 <__ZN17AppleASCWrapV4SEP9MetaClassD1Ev>:
    4ed4:      	bti	c
    4ed8:      	b	0x561c <_snprintf+0x561c>

0000000000004edc <__ZN17AppleASCWrapV4SEPC2EPK11OSMetaClass>:
    4edc:      	bti	c
    4ee0:      	pacibsp
    4ee4:      	stp	x29, x30, [sp, #-0x10]!
    4ee8:      	mov	x29, sp
    4eec:      	bl	0x4054 <__ZN14AppleASCWrapV4C2EPK11OSMetaClass>
    4ef0:      	adrp	x16, 0xc000 <_snprintf+0xc000>
    4ef4:      	add	x16, x16, #0xbc8
    4ef8:      	add	x16, x16, #0x10
    4efc:      	mov	x17, x0
    4f00:      	movk	x17, #0xcda1, lsl #48
    4f04:      	pacda	x16, x17
    4f08:      	str	x16, [x0]
    4f0c:      	ldp	x29, x30, [sp], #0x10
    4f10:      	retab

0000000000004f14 <__ZN17AppleASCWrapV4SEPC1EPK11OSMetaClass>:
    4f14:      	bti	c
    4f18:      	pacibsp
    4f1c:      	stp	x29, x30, [sp, #-0x10]!
    4f20:      	mov	x29, sp
    4f24:      	bl	0x4054 <__ZN14AppleASCWrapV4C2EPK11OSMetaClass>
    4f28:      	adrp	x16, 0xc000 <_snprintf+0xc000>
    4f2c:      	add	x16, x16, #0xbc8
    4f30:      	add	x16, x16, #0x10
    4f34:      	mov	x17, x0
    4f38:      	movk	x17, #0xcda1, lsl #48
    4f3c:      	pacda	x16, x17
    4f40:      	str	x16, [x0]
    4f44:      	ldp	x29, x30, [sp], #0x10
    4f48:      	retab

0000000000004f4c <__ZN17AppleASCWrapV4SEPD2Ev>:
    4f4c:      	bti	c
    4f50:      	b	0x40d4 <__ZN14AppleASCWrapV4D2Ev>

0000000000004f54 <__ZN17AppleASCWrapV4SEPD1Ev>:
    4f54:      	bti	c
    4f58:      	b	0x40d4 <__ZN14AppleASCWrapV4D2Ev>

0000000000004f5c <__ZN17AppleASCWrapV4SEPD0Ev>:
    4f5c:      	bti	c
    4f60:      	pacibsp
    4f64:      	stp	x20, x19, [sp, #-0x20]!
    4f68:      	stp	x29, x30, [sp, #0x10]
    4f6c:      	add	x29, sp, #0x10
    4f70:      	mov	x19, x0
    4f74:      	bl	0x40d4 <__ZN14AppleASCWrapV4D2Ev>
    4f78:      	adrp	x0, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    4f7c:      	add	x0, x0, #0x790
    4f80:      	mov	x1, x19
    4f84:      	mov	w2, #0x1a8              ; =424
    4f88:      	ldp	x29, x30, [sp, #0x10]
    4f8c:      	ldp	x20, x19, [sp], #0x20
    4f90:      	autibsp
    4f94:      	eor	x16, x30, x30, lsl #1
    4f98:      	tbz	x16, #0x3e, 0x4fa0 <__ZN17AppleASCWrapV4SEPD0Ev+0x44>
    4f9c:      	brk	#0xc471
    4fa0:      	b	0x558c <_snprintf+0x558c>

0000000000004fa4 <__ZN17AppleASCWrapV4SEPdlEPvm>:
    4fa4:      	bti	c
    4fa8:      	mov	x2, x1
    4fac:      	mov	x1, x0
    4fb0:      	adrp	x0, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    4fb4:      	add	x0, x0, #0x790
    4fb8:      	b	0x558c <_snprintf+0x558c>

0000000000004fbc <__ZNK17AppleASCWrapV4SEP12getMetaClassEv>:
    4fbc:      	bti	c
    4fc0:      	adrp	x0, 0x8000 <_kmod_info>
    4fc4:      	add	x0, x0, #0x100
    4fc8:      	ret

0000000000004fcc <__ZN17AppleASCWrapV4SEP9MetaClassC2Ev>:
    4fcc:      	bti	c
    4fd0:      	pacibsp
    4fd4:      	stp	x29, x30, [sp, #-0x10]!
    4fd8:      	mov	x29, sp
    4fdc:      	adrp	x1, 0x0 <_snprintf>
    4fe0:      	add	x1, x1, #0x8ea
    4fe4:      	adrp	x2, 0x8000 <_kmod_info>
    4fe8:      	add	x2, x2, #0xd8
    4fec:      	mov	w3, #0x1a8              ; =424
    4ff0:      	bl	0x560c <_snprintf+0x560c>
    4ff4:      	adrp	x16, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    4ff8:      	add	x16, x16, #0x648
    4ffc:      	add	x16, x16, #0x10
    5000:      	mov	x17, x0
    5004:      	movk	x17, #0xcda1, lsl #48
    5008:      	pacda	x16, x17
    500c:      	str	x16, [x0]
    5010:      	ldp	x29, x30, [sp], #0x10
    5014:      	retab

0000000000005018 <__ZNK17AppleASCWrapV4SEP9MetaClass5allocEv>:
    5018:      	bti	c
    501c:      	pacibsp
    5020:      	stp	x20, x19, [sp, #-0x20]!
    5024:      	stp	x29, x30, [sp, #0x10]
    5028:      	add	x29, sp, #0x10
    502c:      	adrp	x0, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5030:      	add	x0, x0, #0x790
    5034:      	mov	w1, #0x1a8              ; =424
    5038:      	bl	0x559c <_snprintf+0x559c>
    503c:      	mov	x19, x0
    5040:      	adrp	x20, 0x8000 <_kmod_info>
    5044:      	add	x20, x20, #0x100
    5048:      	mov	x1, x20
    504c:      	bl	0x4054 <__ZN14AppleASCWrapV4C2EPK11OSMetaClass>
    5050:      	adrp	x16, 0xc000 <_snprintf+0xc000>
    5054:      	add	x16, x16, #0xbc8
    5058:      	add	x16, x16, #0x10
    505c:      	mov	x17, x0
    5060:      	movk	x17, #0xcda1, lsl #48
    5064:      	pacda	x16, x17
    5068:      	str	x16, [x0]
    506c:      	mov	x0, x20
    5070:      	bl	0x567c <_snprintf+0x567c>
    5074:      	mov	x0, x19
    5078:      	ldp	x29, x30, [sp, #0x10]
    507c:      	ldp	x20, x19, [sp], #0x20
    5080:      	retab

0000000000005084 <__ZN17AppleASCWrapV4SEPnwEm>:
    5084:      	bti	c
    5088:      	mov	x1, x0
    508c:      	adrp	x0, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5090:      	add	x0, x0, #0x790
    5094:      	b	0x559c <_snprintf+0x559c>

0000000000005098 <__ZN17AppleASCWrapV4SEPC1Ev>:
    5098:      	bti	c
    509c:      	pacibsp
    50a0:      	stp	x20, x19, [sp, #-0x20]!
    50a4:      	stp	x29, x30, [sp, #0x10]
    50a8:      	add	x29, sp, #0x10
    50ac:      	mov	x19, x0
    50b0:      	adrp	x20, 0x8000 <_kmod_info>
    50b4:      	add	x20, x20, #0x100
    50b8:      	mov	x1, x20
    50bc:      	bl	0x4054 <__ZN14AppleASCWrapV4C2EPK11OSMetaClass>
    50c0:      	adrp	x16, 0xc000 <_snprintf+0xc000>
    50c4:      	add	x16, x16, #0xbc8
    50c8:      	add	x16, x16, #0x10
    50cc:      	mov	x17, x0
    50d0:      	movk	x17, #0xcda1, lsl #48
    50d4:      	pacda	x16, x17
    50d8:      	str	x16, [x0]
    50dc:      	mov	x0, x20
    50e0:      	bl	0x567c <_snprintf+0x567c>
    50e4:      	mov	x0, x19
    50e8:      	ldp	x29, x30, [sp, #0x10]
    50ec:      	ldp	x20, x19, [sp], #0x20
    50f0:      	retab

00000000000050f4 <__ZN17AppleASCWrapV4SEPC2Ev>:
    50f4:      	bti	c
    50f8:      	pacibsp
    50fc:      	stp	x20, x19, [sp, #-0x20]!
    5100:      	stp	x29, x30, [sp, #0x10]
    5104:      	add	x29, sp, #0x10
    5108:      	mov	x19, x0
    510c:      	adrp	x20, 0x8000 <_kmod_info>
    5110:      	add	x20, x20, #0x100
    5114:      	mov	x1, x20
    5118:      	bl	0x4054 <__ZN14AppleASCWrapV4C2EPK11OSMetaClass>
    511c:      	adrp	x16, 0xc000 <_snprintf+0xc000>
    5120:      	add	x16, x16, #0xbc8
    5124:      	add	x16, x16, #0x10
    5128:      	mov	x17, x0
    512c:      	movk	x17, #0xcda1, lsl #48
    5130:      	pacda	x16, x17
    5134:      	str	x16, [x0]
    5138:      	mov	x0, x20
    513c:      	bl	0x567c <_snprintf+0x567c>
    5140:      	mov	x0, x19
    5144:      	ldp	x29, x30, [sp, #0x10]
    5148:      	ldp	x20, x19, [sp], #0x20
    514c:      	retab

0000000000005150 <__ZN17AppleASCWrapV4SEP12_mapFirmwareEyP18IOMemoryDescriptorj>:
    5150:      	bti	c
    5154:      	ret

0000000000005158 <__ZN17AppleASCWrapV4SEP14_unmapFirmwareEv>:
    5158:      	bti	c
    515c:      	ret

0000000000005160 <__ZN17AppleASCWrapV4SEP9MetaClassD0Ev>:
    5160:      	bti	c
    5164:      	b	0x561c <_snprintf+0x561c>

0000000000005168 <__ZN10AppleA7IOP7stopCPUEv>:
    5168:      	bti	c
    516c:      	ldr	x16, [x0]
    5170:      	mov	x17, x0
    5174:      	movk	x17, #0xcda1, lsl #48
    5178:      	autda	x16, x17
    517c:      	mov	x17, #0x8c8             ; =2248
    5180:      	add	x16, x16, x17
    5184:      	ldr	x8, [x16]
    5188:      	mov	x3, x16
    518c:      	mov	x16, x8
    5190:      	mov	w1, #0x0                ; =0
    5194:      	mov	w2, #0x0                ; =0
    5198:      	mov	x17, x3
    519c:      	movk	x17, #0xcbe4, lsl #48
    51a0:      	braa	x16, x17

00000000000051a4 <__ZN10AppleA7IOP7stopCPUEb>:
    51a4:      	bti	c
    51a8:      	ldr	x16, [x0]
    51ac:      	mov	x17, x0
    51b0:      	movk	x17, #0xcda1, lsl #48
    51b4:      	autda	x16, x17
    51b8:      	mov	x17, #0x8c8             ; =2248
    51bc:      	add	x16, x16, x17
    51c0:      	ldr	x8, [x16]
    51c4:      	mov	x3, x16
    51c8:      	mov	x16, x8
    51cc:      	mov	w2, #0x0                ; =0
    51d0:      	mov	x17, x3
    51d4:      	movk	x17, #0xcbe4, lsl #48
    51d8:      	braa	x16, x17

00000000000051dc <__ZN8AppleIOP10logTimeoutEj>:
    51dc:      	bti	c
    51e0:      	mov	w1, w1
    51e4:      	add	x0, x0, #0x90
    51e8:      	b	0x562c <_snprintf+0x562c>

00000000000051ec <__ZN8AppleIOP10_lockInboxEv>:
    51ec:      	bti	c
    51f0:      	pacibsp
    51f4:      	stp	x22, x21, [sp, #-0x30]!
    51f8:      	stp	x20, x19, [sp, #0x10]
    51fc:      	stp	x29, x30, [sp, #0x20]
    5200:      	add	x29, sp, #0x20
    5204:      	mov	x19, x0
    5208:      	ldr	x20, [x0, #0xd0]
    520c:      	mov	w0, #0x0                ; =0
    5210:      	bl	0x568c <_snprintf+0x568c>
    5214:      	mov	x21, x0
    5218:      	mov	x0, x20
    521c:      	bl	0x556c <_snprintf+0x556c>
    5220:      	str	w21, [x19, #0xd8]
    5224:      	ldp	x29, x30, [sp, #0x20]
    5228:      	ldp	x20, x19, [sp, #0x10]
    522c:      	ldp	x22, x21, [sp], #0x30
    5230:      	retab

0000000000005234 <__ZN8AppleIOP12_unlockInboxEv>:
    5234:      	bti	c
    5238:      	pacibsp
    523c:      	stp	x20, x19, [sp, #-0x20]!
    5240:      	stp	x29, x30, [sp, #0x10]
    5244:      	add	x29, sp, #0x10
    5248:      	ldr	x8, [x0, #0xd0]
    524c:      	ldr	w19, [x0, #0xd8]
    5250:      	mov	x0, x8
    5254:      	bl	0x557c <_snprintf+0x557c>
    5258:      	mov	x0, x19
    525c:      	ldp	x29, x30, [sp, #0x10]
    5260:      	ldp	x20, x19, [sp], #0x20
    5264:      	autibsp
    5268:      	eor	x16, x30, x30, lsl #1
    526c:      	tbz	x16, #0x3e, 0x5274 <__ZN8AppleIOP12_unlockInboxEv+0x40>
    5270:      	brk	#0xc471
    5274:      	b	0x568c <_snprintf+0x568c>

0000000000005278 <__ZN8AppleIOP11_lockOutboxEv>:
    5278:      	bti	c
    527c:      	pacibsp
    5280:      	stp	x22, x21, [sp, #-0x30]!
    5284:      	stp	x20, x19, [sp, #0x10]
    5288:      	stp	x29, x30, [sp, #0x20]
    528c:      	add	x29, sp, #0x20
    5290:      	mov	x19, x0
    5294:      	ldr	x20, [x0, #0xe0]
    5298:      	mov	w0, #0x0                ; =0
    529c:      	bl	0x568c <_snprintf+0x568c>
    52a0:      	mov	x21, x0
    52a4:      	mov	x0, x20
    52a8:      	bl	0x556c <_snprintf+0x556c>
    52ac:      	str	w21, [x19, #0xe8]
    52b0:      	ldp	x29, x30, [sp, #0x20]
    52b4:      	ldp	x20, x19, [sp, #0x10]
    52b8:      	ldp	x22, x21, [sp], #0x30
    52bc:      	retab

00000000000052c0 <__ZN8AppleIOP13_unlockOutboxEv>:
    52c0:      	bti	c
    52c4:      	pacibsp
    52c8:      	stp	x20, x19, [sp, #-0x20]!
    52cc:      	stp	x29, x30, [sp, #0x10]
    52d0:      	add	x29, sp, #0x10
    52d4:      	ldr	x8, [x0, #0xe0]
    52d8:      	ldr	w19, [x0, #0xe8]
    52dc:      	mov	x0, x8
    52e0:      	bl	0x557c <_snprintf+0x557c>
    52e4:      	mov	x0, x19
    52e8:      	ldp	x29, x30, [sp, #0x10]
    52ec:      	ldp	x20, x19, [sp], #0x20
    52f0:      	autibsp
    52f4:      	eor	x16, x30, x30, lsl #1
    52f8:      	tbz	x16, #0x3e, 0x5300 <__ZN8AppleIOP13_unlockOutboxEv+0x40>
    52fc:      	brk	#0xc471
    5300:      	b	0x568c <_snprintf+0x568c>

0000000000005304 <__ZN10AppleA7IOP4_regEj>:
    5304:      	bti	c
    5308:      	ldr	x8, [x0, #0x100]
    530c:      	ldr	w0, [x8, w1, uxtw]
    5310:      	ret

0000000000005314 <__GLOBAL__sub_I_AppleASCWrapV4SEP.cpp>:
    5314:      	bti	c
    5318:      	pacibsp
    531c:      	stp	x29, x30, [sp, #-0x10]!
    5320:      	mov	x29, sp
    5324:      	adrp	x0, 0x8000 <_kmod_info>
    5328:      	add	x0, x0, #0x100
    532c:      	adrp	x1, 0x0 <_snprintf>
    5330:      	add	x1, x1, #0x8ea
    5334:      	adrp	x2, 0x8000 <_kmod_info>
    5338:      	add	x2, x2, #0xd8
    533c:      	mov	w3, #0x1a8              ; =424
    5340:      	bl	0x560c <_snprintf+0x560c>
    5344:      	adrp	x16, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5348:      	add	x16, x16, #0x648
    534c:      	add	x16, x16, #0x10
    5350:      	mov	x17, x0
    5354:      	movk	x17, #0xcda1, lsl #48
    5358:      	pacda	x16, x17
    535c:      	str	x16, [x0]
    5360:      	ldp	x29, x30, [sp], #0x10
    5364:      	retab

0000000000005368 <__GLOBAL__D_a>:
    5368:      	bti	c
    536c:      	adrp	x0, 0x8000 <_kmod_info>
    5370:      	add	x0, x0, #0x100
    5374:      	b	0x561c <_snprintf+0x561c>

0000000000005378 <__start>:
    5378:      	bti	c
    537c:      	adrp	x8, 0x8000 <_kmod_info>
    5380:      	add	x8, x8, #0xc8
    5384:      	ldr	x16, [x8]
    5388:      	cbz	x16, 0x5394 <__start+0x1c>
    538c:      	mov	x17, #0xe4fe            ; =58622
    5390:      	braa	x16, x17
    5394:      	mov	w0, #0x0                ; =0
    5398:      	ret

000000000000539c <_OSKextGetCurrentIdentifier>:
    539c:      	bti	c
    53a0:      	adrp	x8, 0x8000 <_kmod_info>
    53a4:      	add	x8, x8, #0x0
    53a8:      	add	x0, x8, #0x10
    53ac:      	ret

00000000000053b0 <_OSKextGetCurrentVersionString>:
    53b0:      	bti	c
    53b4:      	adrp	x8, 0x8000 <_kmod_info>
    53b8:      	add	x8, x8, #0x0
    53bc:      	add	x0, x8, #0x50
    53c0:      	ret

00000000000053c4 <_OSKextGetCurrentLoadTag>:
    53c4:      	bti	c
    53c8:      	adrp	x8, 0x8000 <_kmod_info>
    53cc:      	add	x8, x8, #0x0
    53d0:      	ldr	w0, [x8, #0xc]
    53d4:      	ret

00000000000053d8 <__stop>:
    53d8:      	bti	c
    53dc:      	adrp	x8, 0x8000 <_kmod_info>
    53e0:      	add	x8, x8, #0xd0
    53e4:      	ldr	x16, [x8]
    53e8:      	cbz	x16, 0x53f4 <__stop+0x1c>
    53ec:      	mov	x17, #0xe4fe            ; =58622
    53f0:      	braa	x16, x17
    53f4:      	mov	w0, #0x0                ; =0
    53f8:      	ret

00000000000053fc <__ZN9os_detail21panic_trapping_policy4trapEPKc>:
    53fc:      	bti	c
    5400:      	pacibsp
    5404:      	sub	sp, sp, #0x30
    5408:      	stp	x29, x30, [sp, #0x20]
    540c:      	add	x29, sp, #0x20
    5410:      	mov	w8, #0x35               ; =53
    5414:      	str	x8, [sp, #0x10]
    5418:      	adrp	x8, 0x0 <_snprintf>
    541c:      	add	x8, x8, #0x87c
    5420:      	stp	x0, x8, [sp]
    5424:      	adrp	x0, 0x0 <_snprintf>
    5428:      	add	x0, x0, #0x870
    542c:      	bl	0x569c <_snprintf+0x569c>

0000000000005430 <__ZN14AppleASCWrapV410initializeEv.cold.1>:
    5430:      	bti	c
    5434:      	pacibsp
    5438:      	sub	sp, sp, #0x40
    543c:      	stp	x29, x30, [sp, #0x30]
    5440:      	add	x29, sp, #0x30
    5444:      	mov	w8, #0x3d               ; =61
    5448:      	adrp	x9, 0x0 <_snprintf>
    544c:      	add	x9, x9, #0x749
    5450:      	stp	x9, x8, [sp, #0x20]
    5454:      	adrp	x9, 0x0 <_snprintf>
    5458:      	add	x9, x9, #0x760
    545c:      	stp	x8, x9, [sp, #0x10]
    5460:      	adrp	x8, 0x0 <_snprintf>
    5464:      	add	x8, x8, #0x703
    5468:      	bl	0x4e64 <_OUTLINED_FUNCTION_0>

000000000000546c <__ZN14AppleASCWrapV410initializeEv.cold.2>:
    546c:      	bti	c
    5470:      	pacibsp
    5474:      	sub	sp, sp, #0x40
    5478:      	stp	x29, x30, [sp, #0x30]
    547c:      	add	x29, sp, #0x30
    5480:      	mov	w8, #0x3b               ; =59
    5484:      	adrp	x9, 0x0 <_snprintf>
    5488:      	add	x9, x9, #0x749
    548c:      	stp	x9, x8, [sp, #0x20]
    5490:      	adrp	x9, 0x0 <_snprintf>
    5494:      	add	x9, x9, #0x72d
    5498:      	stp	x8, x9, [sp, #0x10]
    549c:      	adrp	x8, 0x0 <_snprintf>
    54a0:      	add	x8, x8, #0x703
    54a4:      	bl	0x4e64 <_OUTLINED_FUNCTION_0>

00000000000054a8 <__ZN14AppleASCWrapV412_mapFirmwareEyP18IOMemoryDescriptorj.cold.1>:
    54a8:      	bti	c
    54ac:      	pacibsp
    54b0:      	sub	sp, sp, #0x20
    54b4:      	stp	x29, x30, [sp, #0x10]
    54b8:      	add	x29, sp, #0x10
    54bc:      	mov	w8, #0x97               ; =151
    54c0:      	adrp	x9, 0x0 <_snprintf>
    54c4:      	add	x9, x9, #0x749
    54c8:      	stp	x9, x8, [sp]
    54cc:      	adrp	x0, 0x0 <_snprintf>
    54d0:      	add	x0, x0, #0x775
    54d4:      	bl	0x569c <_snprintf+0x569c>

00000000000054d8 <__ZN14AppleASCWrapV422getMailboxDebugEntriesEv.cold.1>:
    54d8:      	bti	c
    54dc:      	pacibsp
    54e0:      	stp	x29, x30, [sp, #-0x10]!
    54e4:      	mov	x29, sp
    54e8:      	adrp	x0, 0x0 <_snprintf>
    54ec:      	add	x0, x0, #0x88b
    54f0:      	bl	0x53fc <__ZN9os_detail21panic_trapping_policy4trapEPKc>

00000000000054f4 <__ZN14AppleASCWrapV414getMailboxBulkEPvPj.cold.1>:
    54f4:      	bti	c
    54f8:      	pacibsp
    54fc:      	sub	sp, sp, #0x40
    5500:      	stp	x29, x30, [sp, #0x30]
    5504:      	add	x29, sp, #0x30
    5508:      	mov	w8, #0x196              ; =406
    550c:      	adrp	x9, 0x0 <_snprintf>
    5510:      	add	x9, x9, #0x749
    5514:      	stp	x9, x8, [sp, #0x20]
    5518:      	adrp	x9, 0x0 <_snprintf>
    551c:      	add	x9, x9, #0x802
    5520:      	stp	x8, x9, [sp, #0x10]
    5524:      	adrp	x8, 0x0 <_snprintf>
    5528:      	add	x8, x8, #0x7a3
    552c:      	bl	0x4e64 <_OUTLINED_FUNCTION_0>

0000000000005530 <__ZN14AppleASCWrapV414getMailboxBulkEPvPj.cold.2>:
    5530:      	bti	c
    5534:      	pacibsp
    5538:      	sub	sp, sp, #0x40
    553c:      	stp	x29, x30, [sp, #0x30]
    5540:      	add	x29, sp, #0x30
    5544:      	mov	w8, #0x195              ; =405
    5548:      	adrp	x9, 0x0 <_snprintf>
    554c:      	add	x9, x9, #0x749
    5550:      	stp	x9, x8, [sp, #0x20]
    5554:      	adrp	x9, 0x0 <_snprintf>
    5558:      	add	x9, x9, #0x7eb
    555c:      	stp	x8, x9, [sp, #0x10]
    5560:      	adrp	x8, 0x0 <_snprintf>
    5564:      	add	x8, x8, #0x7a3
    5568:      	bl	0x4e64 <_OUTLINED_FUNCTION_0>

Disassembly of section __TEXT_EXEC,__auth_stubs:

000000000000556c <__auth_stubs>:
    556c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5570:      	add	x17, x17, #0x7d0
    5574:      	ldr	x16, [x17]
    5578:      	braa	x16, x17
    557c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5580:      	add	x17, x17, #0x7d8
    5584:      	ldr	x16, [x17]
    5588:      	braa	x16, x17
    558c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5590:      	add	x17, x17, #0x7e0
    5594:      	ldr	x16, [x17]
    5598:      	braa	x16, x17
    559c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    55a0:      	add	x17, x17, #0x7e8
    55a4:      	ldr	x16, [x17]
    55a8:      	braa	x16, x17
    55ac:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    55b0:      	add	x17, x17, #0x7f0
    55b4:      	ldr	x16, [x17]
    55b8:      	braa	x16, x17
    55bc:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    55c0:      	add	x17, x17, #0x7f8
    55c4:      	ldr	x16, [x17]
    55c8:      	braa	x16, x17
    55cc:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    55d0:      	add	x17, x17, #0x800
    55d4:      	ldr	x16, [x17]
    55d8:      	braa	x16, x17
    55dc:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    55e0:      	add	x17, x17, #0x808
    55e4:      	ldr	x16, [x17]
    55e8:      	braa	x16, x17
    55ec:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    55f0:      	add	x17, x17, #0x810
    55f4:      	ldr	x16, [x17]
    55f8:      	braa	x16, x17
    55fc:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5600:      	add	x17, x17, #0x818
    5604:      	ldr	x16, [x17]
    5608:      	braa	x16, x17
    560c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5610:      	add	x17, x17, #0x820
    5614:      	ldr	x16, [x17]
    5618:      	braa	x16, x17
    561c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5620:      	add	x17, x17, #0x828
    5624:      	ldr	x16, [x17]
    5628:      	braa	x16, x17
    562c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5630:      	add	x17, x17, #0x830
    5634:      	ldr	x16, [x17]
    5638:      	braa	x16, x17
    563c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5640:      	add	x17, x17, #0x838
    5644:      	ldr	x16, [x17]
    5648:      	braa	x16, x17
    564c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5650:      	add	x17, x17, #0x840
    5654:      	ldr	x16, [x17]
    5658:      	braa	x16, x17
    565c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5660:      	add	x17, x17, #0x848
    5664:      	ldr	x16, [x17]
    5668:      	braa	x16, x17
    566c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5670:      	add	x17, x17, #0x850
    5674:      	ldr	x16, [x17]
    5678:      	braa	x16, x17
    567c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5680:      	add	x17, x17, #0x858
    5684:      	ldr	x16, [x17]
    5688:      	braa	x16, x17
    568c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    5690:      	add	x17, x17, #0x860
    5694:      	ldr	x16, [x17]
    5698:      	braa	x16, x17
    569c:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    56a0:      	add	x17, x17, #0x868
    56a4:      	ldr	x16, [x17]
    56a8:      	braa	x16, x17
    56ac:      	adrp	x17, 0xd000 <__ZTV17AppleASCWrapV4SEP+0x438>
    56b0:      	add	x17, x17, #0x870
    56b4:      	ldr	x16, [x17]
    56b8:      	braa	x16, x17
