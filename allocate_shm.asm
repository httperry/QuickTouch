            ;-- method.AppleSEPManager._allocateShm_bool_:
            ;-- AppleSEPManager::_allocateShm(bool):
            0xfffffe00099b4204      7f2303d5       pacibsp             ; AppleSEPManager::_allocateShm(bool)
            0xfffffe00099b4208      ffc306d1       sub sp, sp, 0x1b0
            0xfffffe00099b420c      fc6f17a9       stp x28, x27, [sp, 0x170]
            0xfffffe00099b4210      f65718a9       stp x22, x21, [sp, 0x180]
            0xfffffe00099b4214      f44f19a9       stp x20, x19, [sp, 0x190]
            0xfffffe00099b4218      fd7b1aa9       stp x29, x30, [sp, 0x1a0]
            0xfffffe00099b421c      fd830691       add x29, sp, 0x1a0
            0xfffffe00099b4220      4821ffb0       adrp x8, 0xfffffe0007ddd000
            0xfffffe00099b4224      085943f9       ldr x8, [x8, 0x6b0]
            0xfffffe00099b4228      080140f9       ldr x8, [x8]
            0xfffffe00099b422c      a8831cf8       stur x8, [x29, -0x38]
            0xfffffe00099b4230      089040f9       ldr x8, [x0, 0x120]
        ,=< 0xfffffe00099b4234      680e00b5       cbnz x8, 0xfffffe00099b4400
        |   0xfffffe00099b4238      f40301aa       mov x20, x1
        |   0xfffffe00099b423c      f30300aa       mov x19, x0
        |   0xfffffe00099b4240      8900a052       mov w9, 0x40000
        |   0xfffffe00099b4244      08008852       mov w8, 0x4000
        |   0xfffffe00099b4248      e8270129       stp w8, w9, [sp, 8]
       ,==< 0xfffffe00099b424c      a1030034       cbz w1, 0xfffffe00099b42c0
       ||   0xfffffe00099b4250      c0d7fef0       adrp x0, 0xfffffe00074af000
       ||   0xfffffe00099b4254      00742891       add x0, x0, 0xa1d
       ||   0xfffffe00099b4258      e1330091       add x1, sp, 0xc
       ||   0xfffffe00099b425c      82008052       mov w2, 4
       ||   0xfffffe00099b4260      136dc797       bl sym._PE_parse_boot_argn
      ,===< 0xfffffe00099b4264      20010034       cbz w0, 0xfffffe00099b4288
      |||   0xfffffe00099b4268      e80f40b9       ldr w8, [sp, 0xc]
      |||   0xfffffe00099b426c      698641b9       ldr w9, [x19, 0x184]
      |||   0xfffffe00099b4270      3f010071       cmp w9, 0
      |||   0xfffffe00099b4274      09008852       mov w9, 0x4000
      |||   0xfffffe00099b4278      0a008252       mov w10, 0x1000
      |||   0xfffffe00099b427c      4901899a       csel x9, x10, x9, eq
      |||   0xfffffe00099b4280      3f0108ea       tst x9, x8
     ,====< 0xfffffe00099b4284      a10d0054       b.ne 0xfffffe00099b4438
     |`---> 0xfffffe00099b4288      c0d7fef0       adrp x0, 0xfffffe00074af000
     | ||   0xfffffe00099b428c      00dc2991       add x0, x0, 0xa77
     | ||   0xfffffe00099b4290      e1230091       add x1, sp, 8
     | ||   0xfffffe00099b4294      82008052       mov w2, 4
     | ||   0xfffffe00099b4298      056dc797       bl sym._PE_parse_boot_argn
     | ||   0xfffffe00099b429c      e80b40b9       ldr w8, [sp, 8]
     |,===< 0xfffffe00099b42a0      00010034       cbz w0, 0xfffffe00099b42c0
     ||||   0xfffffe00099b42a4      698641b9       ldr w9, [x19, 0x184]
     ||||   0xfffffe00099b42a8      3f010071       cmp w9, 0
     ||||   0xfffffe00099b42ac      09008852       mov w9, 0x4000
     ||||   0xfffffe00099b42b0      0a008252       mov w10, 0x1000
     ||||   0xfffffe00099b42b4      4901899a       csel x9, x10, x9, eq
     ||||   0xfffffe00099b42b8      3f0108ea       tst x9, x8
    ,=====< 0xfffffe00099b42bc      010c0054       b.ne 0xfffffe00099b443c
    ||``--> 0xfffffe00099b42c0      c9d7feb0       adrp x9, 0xfffffe00074ad000
    ||  |   0xfffffe00099b42c4      206142fd       ldr d0, [x9, 0x4c0]
    ||  |   0xfffffe00099b42c8      e9430091       add x9, sp, 0x10
    ||  |   0xfffffe00099b42cc      a0831afc       stur d0, [x29, -0x58]
    ||  |   0xfffffe00099b42d0      bf031bf8       stur xzr, [x29, -0x50]
    ||  |   0xfffffe00099b42d4      6ab240b9       ldr w10, [x19, 0xb0]
    ||  |   0xfffffe00099b42d8      0b008252       mov w11, 0x1000
    ||  |   0xfffffe00099b42dc      aa2f3729       stp w10, w11, [x29, -0x48]
    ||  |   0xfffffe00099b42e0      bf031cf8       stur xzr, [x29, -0x40]
    ||  |   0xfffffe00099b42e4      6aca8952       mov w10, 0x4e53     ; 'SN'
    ||  |   0xfffffe00099b42e8      ea69a872       movk w10, 0x434f, lsl 16 ; 'OC'
    ||  |   0xfffffe00099b42ec      aa232729       stp w10, w8, [x29, -0xc8]
    ||  |   0xfffffe00099b42f0      bf0314f8       stur xzr, [x29, -0xc0]
    ||  |   0xfffffe00099b42f4      eaa88a52       mov w10, 0x5547     ; 'GU'
    ||  |   0xfffffe00099b42f8      4a88a872       movk w10, 0x4442, lsl 16 ; 'BD'
    ||  |   0xfffffe00099b42fc      aa232929       stp w10, w8, [x29, -0xb8]
    ||  |   0xfffffe00099b4300      bf0315f8       stur xzr, [x29, -0xb0]
    ||  |   0xfffffe00099b4304      c8d7feb0       adrp x8, 0xfffffe00074ad000
    ||  |   0xfffffe00099b4308      006542fd       ldr d0, [x8, 0x4c8]
    ||  |   0xfffffe00099b430c      a08315fc       stur d0, [x29, -0xa8]
    ||  |   0xfffffe00099b4310      bf0316f8       stur xzr, [x29, -0xa0]
    ||  |   0xfffffe00099b4314      68288852       mov w8, 0x4143      ; 'CA'
    ||  |   0xfffffe00099b4318      488aaa72       movk w8, 0x5452, lsl 16 ; 'RT'
    ||  |   0xfffffe00099b431c      ea0f40b9       ldr w10, [sp, 0xc]
    ||  |   0xfffffe00099b4320      a82b2d29       stp w8, w10, [x29, -0x98]
    ||  |   0xfffffe00099b4324      bf0317f8       stur xzr, [x29, -0x90]
    ||  |   0xfffffe00099b4328      c8d7feb0       adrp x8, 0xfffffe00074ad000
    ||  |   0xfffffe00099b432c      006942fd       ldr d0, [x8, 0x4d0]
    ||  |   0xfffffe00099b4330      a08317fc       stur d0, [x29, -0x88]
    ||  |   0xfffffe00099b4334      bf0318f8       stur xzr, [x29, -0x80]
    ||  |   0xfffffe00099b4338      c8d7feb0       adrp x8, 0xfffffe00074ad000
    ||  |   0xfffffe00099b433c      006d42fd       ldr d0, [x8, 0x4d8]
    ||  |   0xfffffe00099b4340      a08318fc       stur d0, [x29, -0x78]
    ||  |   0xfffffe00099b4344      bf0319f8       stur xzr, [x29, -0x70]
    ||  |   0xfffffe00099b4348      c8d7feb0       adrp x8, 0xfffffe00074ad000
    ||  |   0xfffffe00099b434c      007142fd       ldr d0, [x8, 0x4e0]
    ||  |   0xfffffe00099b4350      a08319fc       stur d0, [x29, -0x68]
    ||  |   0xfffffe00099b4354      bf031af8       stur xzr, [x29, -0x60]
    ||  |   0xfffffe00099b4358      40e5054f       movi v0.16b, 0xaa
    ||  |   0xfffffe00099b435c      200105ad       stp q0, q0, [x9, 0xa0]
    ||  |   0xfffffe00099b4360      200104ad       stp q0, q0, [x9, 0x80]
    ||  |   0xfffffe00099b4364      e08303ad       stp q0, q0, [sp, 0x70]
    ||  |   0xfffffe00099b4368      e08302ad       stp q0, q0, [sp, 0x50]
    ||  |   0xfffffe00099b436c      e08301ad       stp q0, q0, [sp, 0x30]
    ||  |   0xfffffe00099b4370      e8430091       add x8, sp, 0x10
    ||  |   0xfffffe00099b4374      16810091       add x22, x8, 0x20
    ||  |   0xfffffe00099b4378      e08300ad       stp q0, q0, [sp, 0x10]
    ||  |   0xfffffe00099b437c      e0430091       add x0, sp, 0x10
    ||  |   0xfffffe00099b4380      a16301d1       sub x1, x29, 0x58
    ||  |   0xfffffe00099b4384      02048052       mov w2, 0x20
    ||  |   0xfffffe00099b4388      03188052       mov w3, 0xc0
    ||  |   0xfffffe00099b438c      045da997       bl sym.___memcpy_chk
    ||  |   0xfffffe00099b4390      e10316aa       mov x1, x22
    ||  |   0xfffffe00099b4394      62008052       mov w2, 3
    ||  |   0xfffffe00099b4398      3cfeff97       bl method.AppleSEPManager._loadChannelObjectEntries_AppleSEPSharedMemoryBuffer::ChannelEntry__unsigned_int_ ; AppleSEPManager::_loadChannelObjectEntries(AppleSEPSharedMemoryBuffer::ChannelEntry*, unsigned int)
    ||  |   0xfffffe00099b439c      f50300aa       mov x21, x0
    ||  |   0xfffffe00099b43a0      b4010034       cbz w20, 0xfffffe00099b43d4
    ||  |   0xfffffe00099b43a4      a87e7c93       sbfiz x8, x21, 4, 0x20
    ||  |   0xfffffe00099b43a8      c0d2358b       add x0, x22, w21, sxtw 4
    ||  |   0xfffffe00099b43ac      09148052       mov w9, 0xa0
    ||  |   0xfffffe00099b43b0      29d135cb       sub x9, x9, w21, sxtw 4
    ||  |   0xfffffe00099b43b4      088502d1       sub x8, x8, 0xa1
    ||  |   0xfffffe00099b43b8      1f0503b1       cmn x8, 0xc1
    ||  |   0xfffffe00099b43bc      e333899a       csel x3, xzr, x9, lo
    ||  |   0xfffffe00099b43c0      a12303d1       sub x1, x29, 0xc8
    ||  |   0xfffffe00099b43c4      020e8052       mov w2, 0x70        ; 'p'
    ||  |   0xfffffe00099b43c8      f55ca997       bl sym.___memcpy_chk
    ||  |   0xfffffe00099b43cc      a2260011       add w2, w21, 9
    ||  |   0xfffffe00099b43d0      02000014       b 0xfffffe00099b43d8
    ||  |   0xfffffe00099b43d4      a20a0011       add w2, w21, 2
    ||  |   0xfffffe00099b43d8      63b640f9       ldr x3, [x19, 0x168]
    ||  |   0xfffffe00099b43dc      e1430091       add x1, sp, 0x10
    ||  |   0xfffffe00099b43e0      e00313aa       mov x0, x19
    ||  |   0xfffffe00099b43e4      f5efff97       bl method.AppleSEPSharedMemoryBuffer.createWithOwnerChannelsAndMapper_AppleSEPManager__AppleSEPSharedMemoryBuffer::ChannelEntry__int__IOMapper_ ; AppleSEPSharedMemoryBuffer::createWithOwnerChannelsAndMapper(AppleSEPManager*, AppleSEPSharedMemoryBuffer::ChannelEntry*, int, IOMapper*)
    ||  |   0xfffffe00099b43e8      609200f9       str x0, [x19, 0x120]
    ||  |   0xfffffe00099b43ec      400200b4       cbz x0, 0xfffffe00099b4434
    ||  |   0xfffffe00099b43f0      e00313aa       mov x0, x19
    ||  |   0xfffffe00099b43f4      b5feff97       bl method.AppleSEPManager._loadChannelObjectData__ ; AppleSEPManager::_loadChannelObjectData()
    ||  |   0xfffffe00099b43f8      e00313aa       mov x0, x19
    ||  |   0xfffffe00099b43fc      05ffff97       bl method.AppleSEPManager._loadFlagData__ ; AppleSEPManager::_loadFlagData()
    ||  `-> 0xfffffe00099b4400      a8835cf8       ldur x8, [x29, -0x38]
    ||      0xfffffe00099b4404      4921ffb0       adrp x9, 0xfffffe0007ddd000
    ||      0xfffffe00099b4408      295943f9       ldr x9, [x9, 0x6b0]
    ||      0xfffffe00099b440c      290140f9       ldr x9, [x9]
    ||      0xfffffe00099b4410      3f0108eb       cmp x9, x8
    ||      0xfffffe00099b4414      e1000054       b.ne 0xfffffe00099b4430
    ||      0xfffffe00099b4418      fd7b5aa9       ldp x29, x30, [sp, 0x1a0]
    ||      0xfffffe00099b441c      f44f59a9       ldp x20, x19, [sp, 0x190]
    ||      0xfffffe00099b4420      f65758a9       ldp x22, x21, [sp, 0x180]
    ||      0xfffffe00099b4424      fc6f57a9       ldp x28, x27, [sp, 0x170]
    ||      0xfffffe00099b4428      ffc30691       add sp, sp, 0x1b0
    ||      0xfffffe00099b442c      ff0f5fd6       retab
    ||      0xfffffe00099b4430      fa9da997       bl sym.___stack_chk_fail
    ||      0xfffffe00099b4434      65700094       bl method.AppleSEPManager._allocateShm_bool___clone_.cold.1_
    |`----> 0xfffffe00099b4438      82700094       bl method.AppleSEPManager._allocateShm_bool___clone_.cold.3_
    `-----> 0xfffffe00099b443c      6e700094       bl method.AppleSEPManager._allocateShm_bool___clone_.cold.2_
            ;-- method.AppleSEPManager.endpointForHandle_OSObject__void____OSObject__void__void___unsigned_int__void_:
            ;-- AppleSEPManager::endpointForHandle(OSObject*, void (*)(OSObject*, void*, void*), unsigned int, void*):
; AppleSEPManager::endpointForHandle(OSObject*, void (*)(OSObject*, vo
; id*, void*), unsigned int, void*)
            0xfffffe00099b4440      7f2303d5       pacibsp
            0xfffffe00099b4444      f85fbca9       stp x24, x23, [sp, -0x40]!
            0xfffffe00099b4448      f65701a9       stp x22, x21, [sp, 0x10]
            0xfffffe00099b444c      f44f02a9       stp x20, x19, [sp, 0x20]
            0xfffffe00099b4450      fd7b03a9       stp x29, x30, [sp, 0x30]
            0xfffffe00099b4454      fdc30091       add x29, sp, 0x30
            0xfffffe00099b4458      7f800071       cmp w3, 0x20