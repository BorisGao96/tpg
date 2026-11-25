// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/controller/chat_handler::app/internal/web/controller/chat_handler.(*handler).Completions.func1
// function_id: FUNC-0xea3900
// entry: 0xea3900  body_end(excl): 0xea4164
// instructions: 381

00ea3900  4c8da424b8fdffff        LEA R12,[RSP + -0x248]
00ea3908  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea390c  0f8632080000            JBE 0x00ea4144
00ea3912  55                      PUSH RBP
00ea3913  4889e5                  MOV RBP,RSP
00ea3916  4881ecc0020000          SUB RSP,0x2c0
00ea391d  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00ea3925  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00ea392d  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00ea3931  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00ea3939  488d05a0202200          LEA RAX,[0x10c59e0]
00ea3940  e83bea56ff              CALL 0x00412380
00ea3945  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00ea394d  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00ea3955  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00ea395c  488d1dfd1d0700          LEA RBX,[0xf15760]
00ea3963  4889c6                  MOV RSI,RAX
00ea3966  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00ea396e  4889f1                  MOV RCX,RSI
00ea3971  ffd2                    CALL RDX
00ea3973  4885c0                  TEST RAX,RAX
00ea3976  0f84c5010000            JZ 0x00ea3b41
00ea397c  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00ea3980  4889d8                  MOV RAX,RBX
00ea3983  ffd1                    CALL RCX
00ea3985  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00ea398d  48899c24a8010000        MOV qword ptr [RSP + 0x1a8],RBX
00ea3995  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00ea399d  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00ea39a4  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00ea39ac  ffd2                    CALL RDX
00ea39ae  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00ea39b6  48899c24a0010000        MOV qword ptr [RSP + 0x1a0],RBX
00ea39be  488d055b890a00          LEA RAX,[0xf4c320]
00ea39c5  e8b6e956ff              CALL 0x00412380
00ea39ca  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00ea39d2  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00ea39da  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00ea39e2  e839c356ff              CALL 0x0040fd20
00ea39e7  488d0dd26a0900          LEA RCX,[0xf3a4c0]
00ea39ee  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00ea39f6  48890a                  MOV qword ptr [RDX],RCX
00ea39f9  833de05b3f0100          CMP dword ptr [0x022995e0],0x0
00ea3a00  7410                    JZ 0x00ea3a12
00ea3a02  e8b9025dff              CALL 0x00473cc0
00ea3a07  498903                  MOV qword ptr [R11],RAX
00ea3a0a  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00ea3a0e  49897308                MOV qword ptr [R11 + 0x8],RSI
00ea3a12  48894208                MOV qword ptr [RDX + 0x8],RAX
00ea3a16  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00ea3a1e  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea3a26  e8f5c256ff              CALL 0x0040fd20
00ea3a2b  488d0d8e6a0900          LEA RCX,[0xf3a4c0]
00ea3a32  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00ea3a3a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00ea3a3e  833d9b5b3f0100          CMP dword ptr [0x022995e0],0x0
00ea3a45  7410                    JZ 0x00ea3a57
00ea3a47  e874025dff              CALL 0x00473cc0
00ea3a4c  498903                  MOV qword ptr [R11],RAX
00ea3a4f  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00ea3a53  4d894308                MOV qword ptr [R11 + 0x8],R8
00ea3a57  48894218                MOV qword ptr [RDX + 0x18],RAX
00ea3a5b  488b8424d0020000        MOV RAX,qword ptr [RSP + 0x2d0]
00ea3a63  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00ea3a6b  4889d1                  MOV RCX,RDX
00ea3a6e  bf02000000              MOV EDI,0x2
00ea3a73  4889fe                  MOV RSI,RDI
00ea3a76  e82584e7ff              CALL 0x00d1bea0
00ea3a7b  b8e9030000              MOV EAX,0x3e9
00ea3a80  bb0a000000              MOV EBX,0xa
00ea3a85  e8d6965eff              CALL 0x0048d160
00ea3a8a  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00ea3a92  48899c2478010000        MOV qword ptr [RSP + 0x178],RBX
00ea3a9a  488b15f7e83b01          MOV RDX,qword ptr [0x02262398]
00ea3aa1  b9e9030000              MOV ECX,0x3e9
00ea3aa6  488d0513b80e00          LEA RAX,[0xf8f2c0]
00ea3aad  4889d3                  MOV RBX,RDX
00ea3ab0  e88b2a57ff              CALL 0x00416540
00ea3ab5  488b10                  MOV RDX,qword ptr [RAX]
00ea3ab8  4c8b4008                MOV R8,qword ptr [RAX + 0x8]
00ea3abc  440f11bc2420020000      MOVUPS xmmword ptr [RSP + 0x220],XMM15
00ea3ac5  440f11bc2430020000      MOVUPS xmmword ptr [RSP + 0x230],XMM15
00ea3ace  4c8b8c24b8010000        MOV R9,qword ptr [RSP + 0x1b8]
00ea3ad6  4c898c2420020000        MOV qword ptr [RSP + 0x220],R9
00ea3ade  4c8b8c2478010000        MOV R9,qword ptr [RSP + 0x178]
00ea3ae6  4c898c2428020000        MOV qword ptr [RSP + 0x228],R9
00ea3aee  4889942430020000        MOV qword ptr [RSP + 0x230],RDX
00ea3af6  4c89842438020000        MOV qword ptr [RSP + 0x238],R8
00ea3afe  488d059b3a1200          LEA RAX,[0xfc75a0]
00ea3b05  488d9c2420020000        LEA RBX,[RSP + 0x220]
00ea3b0d  e8aebf56ff              CALL 0x0040fac0
00ea3b12  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00ea3b1a  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00ea3b1e  bb90010000              MOV EBX,0x190
00ea3b23  488d0d763a1200          LEA RCX,[0xfc75a0]
00ea3b2a  4889c7                  MOV RDI,RAX
00ea3b2d  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00ea3b35  ffd2                    CALL RDX
00ea3b37  4881c4c0020000          ADD RSP,0x2c0
00ea3b3e  5d                      POP RBP
00ea3b3f  90                      NOP
00ea3b40  c3                      RET
00ea3b41  488b8424d0020000        MOV RAX,qword ptr [RSP + 0x2d0]
00ea3b49  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00ea3b51  e8ca6fe7ff              CALL 0x00d1ab20
00ea3b56  4883fb06                CMP RBX,0x6
00ea3b5a  7c05                    JL 0x00ea3b61
00ea3b5c  bb06000000              MOV EBX,0x6
00ea3b61  488b1548e83b01          MOV RDX,qword ptr [0x022623b0]
00ea3b68  0f100df9ddc500          MOVUPS XMM1,xmmword ptr [0x01b01968]
00ea3b6f  0f118c2480020000        MOVUPS xmmword ptr [RSP + 0x280],XMM1
00ea3b77  0f100dfaddc500          MOVUPS XMM1,xmmword ptr [0x01b01978]
00ea3b7e  0f118c2490020000        MOVUPS xmmword ptr [RSP + 0x290],XMM1
00ea3b86  0f100dfbddc500          MOVUPS XMM1,xmmword ptr [0x01b01988]
00ea3b8d  0f118c24a0020000        MOVUPS xmmword ptr [RSP + 0x2a0],XMM1
00ea3b95  0f100dfcddc500          MOVUPS XMM1,xmmword ptr [0x01b01998]
00ea3b9c  0f118c24b0020000        MOVUPS xmmword ptr [RSP + 0x2b0],XMM1
00ea3ba4  4c8b9c24f8010000        MOV R11,qword ptr [RSP + 0x1f8]
00ea3bac  4d8b23                  MOV R12,qword ptr [R11]
00ea3baf  498b4b08                MOV RCX,qword ptr [R11 + 0x8]
00ea3bb3  4c89a42488020000        MOV qword ptr [RSP + 0x288],R12
00ea3bbb  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00ea3bc3  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00ea3bcb  48899c24b0020000        MOV qword ptr [RSP + 0x2b0],RBX
00ea3bd3  f20f10842480020000      MOVSD XMM0,qword ptr [RSP + 0x280]
00ea3bdc  488bbc2498020000        MOV RDI,qword ptr [RSP + 0x298]
00ea3be4  488bb424a0020000        MOV RSI,qword ptr [RSP + 0x2a0]
00ea3bec  4c8b9424b8020000        MOV R10,qword ptr [RSP + 0x2b8]
00ea3bf4  4989c0                  MOV R8,RAX
00ea3bf7  4989d9                  MOV R9,RBX
00ea3bfa  4889d0                  MOV RAX,RDX
00ea3bfd  4c89e3                  MOV RBX,R12
00ea3c00  e83b5de5ff              CALL 0x00cf9940
00ea3c05  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00ea3c0d  4c8b5a18                MOV R11,qword ptr [RDX + 0x18]
00ea3c11  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00ea3c15  488bb424f8010000        MOV RSI,qword ptr [RSP + 0x1f8]
00ea3c1d  488b16                  MOV RDX,qword ptr [RSI]
00ea3c20  4d8b5b18                MOV R11,qword ptr [R11 + 0x18]
00ea3c24  48891424                MOV qword ptr [RSP],RDX
00ea3c28  488d5608                LEA RDX,[RSI + 0x8]
00ea3c2c  488d7c2408              LEA RDI,[RSP + 0x8]
00ea3c31  4889d6                  MOV RSI,RDX
00ea3c34  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00ea3c3d  0f1f00                  NOP dword ptr [RAX]
00ea3c40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea3c45  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea3c4a  e8cb095dff              CALL 0x0047461a
00ea3c4f  488b6d00                MOV RBP,qword ptr [RBP]
00ea3c53  488b9c24d0020000        MOV RBX,qword ptr [RSP + 0x2d0]
00ea3c5b  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00ea3c63  41ffd3                  CALL R11
00ea3c66  4885ff                  TEST RDI,RDI
00ea3c69  0f843d040000            JZ 0x00ea40ac
00ea3c6f  4c89842498010000        MOV qword ptr [RSP + 0x198],R8
00ea3c77  4889b424d8010000        MOV qword ptr [RSP + 0x1d8],RSI
00ea3c7f  4889bc2490010000        MOV qword ptr [RSP + 0x190],RDI
00ea3c87  488b0d22e73b01          MOV RCX,qword ptr [0x022623b0]
00ea3c8e  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00ea3c96  4c89c0                  MOV RAX,R8
00ea3c99  bb0a000000              MOV EBX,0xa
00ea3c9e  6690                    NOP
00ea3ca0  e8bb945eff              CALL 0x0048d160
00ea3ca5  0f1005fcdcc500          MOVUPS XMM0,xmmword ptr [0x01b019a8]
00ea3cac  0f11842440020000        MOVUPS xmmword ptr [RSP + 0x240],XMM0
00ea3cb4  0f1005fddcc500          MOVUPS XMM0,xmmword ptr [0x01b019b8]
00ea3cbb  0f11842450020000        MOVUPS xmmword ptr [RSP + 0x250],XMM0
00ea3cc3  0f1005fedcc500          MOVUPS XMM0,xmmword ptr [0x01b019c8]
00ea3cca  0f11842460020000        MOVUPS xmmword ptr [RSP + 0x260],XMM0
00ea3cd2  0f1005ffdcc500          MOVUPS XMM0,xmmword ptr [0x01b019d8]
00ea3cd9  0f11842470020000        MOVUPS xmmword ptr [RSP + 0x270],XMM0
00ea3ce1  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00ea3ce9  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00ea3cf1  f20f10842440020000      MOVSD XMM0,qword ptr [RSP + 0x240]
00ea3cfa  488bbc2458020000        MOV RDI,qword ptr [RSP + 0x258]
00ea3d02  488bb42460020000        MOV RSI,qword ptr [RSP + 0x260]
00ea3d0a  4c8b842468020000        MOV R8,qword ptr [RSP + 0x268]
00ea3d12  4c8b8c2470020000        MOV R9,qword ptr [RSP + 0x270]
00ea3d1a  4c8b942478020000        MOV R10,qword ptr [RSP + 0x278]
00ea3d22  4889d9                  MOV RCX,RBX
00ea3d25  4889c3                  MOV RBX,RAX
00ea3d28  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00ea3d30  e80b5ce5ff              CALL 0x00cf9940
00ea3d35  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea3d3d  bb0a000000              MOV EBX,0xa
00ea3d42  e819945eff              CALL 0x0048d160
00ea3d47  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00ea3d4f  48899c2470010000        MOV qword ptr [RSP + 0x170],RBX
00ea3d57  488b0d3ae63b01          MOV RCX,qword ptr [0x02262398]
00ea3d5e  488d055bb50e00          LEA RAX,[0xf8f2c0]
00ea3d65  4889cb                  MOV RBX,RCX
00ea3d68  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00ea3d70  e8cb2757ff              CALL 0x00416540
00ea3d75  488b08                  MOV RCX,qword ptr [RAX]
00ea3d78  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00ea3d7c  440f11bc2400020000      MOVUPS xmmword ptr [RSP + 0x200],XMM15
00ea3d85  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00ea3d8e  488bb424b0010000        MOV RSI,qword ptr [RSP + 0x1b0]
00ea3d96  4889b42400020000        MOV qword ptr [RSP + 0x200],RSI
00ea3d9e  488bb42470010000        MOV RSI,qword ptr [RSP + 0x170]
00ea3da6  4889b42408020000        MOV qword ptr [RSP + 0x208],RSI
00ea3dae  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00ea3db6  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00ea3dbe  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00ea3dc6  4881f995270000          CMP RCX,0x2795
00ea3dcd  741a                    JZ 0x00ea3de9
00ea3dcf  4881f99f270000          CMP RCX,0x279f
00ea3dd6  7411                    JZ 0x00ea3de9
00ea3dd8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00ea3de0  4881f9a2270000          CMP RCX,0x27a2
00ea3de7  7577                    JNZ 0x00ea3e60
00ea3de9  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00ea3df1  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00ea3df5  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00ea3dfd  ffd1                    CALL RCX
00ea3dff  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00ea3e07  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00ea3e0f  488d058a371200          LEA RAX,[0xfc75a0]
00ea3e16  488d9c2400020000        LEA RBX,[RSP + 0x200]
00ea3e1e  6690                    NOP
00ea3e20  e89bbc56ff              CALL 0x0040fac0
00ea3e25  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00ea3e2d  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00ea3e31  bbad010000              MOV EBX,0x1ad
00ea3e36  4889c7                  MOV RDI,RAX
00ea3e39  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00ea3e41  4889ca                  MOV RDX,RCX
00ea3e44  488d0d55371200          LEA RCX,[0xfc75a0]
00ea3e4b  ffd2                    CALL RDX
00ea3e4d  4881c4c0020000          ADD RSP,0x2c0
00ea3e54  5d                      POP RBP
00ea3e55  c3                      RET
00ea3e60  4881f998270000          CMP RCX,0x2798
00ea3e67  0f84d4010000            JZ 0x00ea4041
00ea3e6d  4881f999270000          CMP RCX,0x2799
00ea3e74  0f845c010000            JZ 0x00ea3fd6
00ea3e7a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00ea3e80  4881f994270000          CMP RCX,0x2794
00ea3e87  7429                    JZ 0x00ea3eb2
00ea3e89  4881f996270000          CMP RCX,0x2796
00ea3e90  7420                    JZ 0x00ea3eb2
00ea3e92  4881f997270000          CMP RCX,0x2797
00ea3e99  7417                    JZ 0x00ea3eb2
00ea3e9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea3ea0  4881f99e270000          CMP RCX,0x279e
00ea3ea7  7409                    JZ 0x00ea3eb2
00ea3ea9  4881f99d270000          CMP RCX,0x279d
00ea3eb0  756e                    JNZ 0x00ea3f20
00ea3eb2  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00ea3eba  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00ea3ebe  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00ea3ec6  ffd1                    CALL RCX
00ea3ec8  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00ea3ed0  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00ea3ed8  488d05c1361200          LEA RAX,[0xfc75a0]
00ea3edf  488d9c2400020000        LEA RBX,[RSP + 0x200]
00ea3ee7  e8d4bb56ff              CALL 0x0040fac0
00ea3eec  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00ea3ef4  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00ea3ef8  bbf4010000              MOV EBX,0x1f4
00ea3efd  4889c7                  MOV RDI,RAX
00ea3f00  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00ea3f08  4889ca                  MOV RDX,RCX
00ea3f0b  488d0d8e361200          LEA RCX,[0xfc75a0]
00ea3f12  ffd2                    CALL RDX
00ea3f14  4881c4c0020000          ADD RSP,0x2c0
00ea3f1b  5d                      POP RBP
00ea3f1c  c3                      RET
00ea3f20  4881f9ec030000          CMP RCX,0x3ec
00ea3f27  7420                    JZ 0x00ea3f49
00ea3f29  4881f9ee030000          CMP RCX,0x3ee
00ea3f30  7417                    JZ 0x00ea3f49
00ea3f32  4881f9ef030000          CMP RCX,0x3ef
00ea3f39  740e                    JZ 0x00ea3f49
00ea3f3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea3f40  4881f9f0030000          CMP RCX,0x3f0
00ea3f47  7545                    JNZ 0x00ea3f8e
00ea3f49  488d0550361200          LEA RAX,[0xfc75a0]
00ea3f50  488d9c2400020000        LEA RBX,[RSP + 0x200]
00ea3f58  e863bb56ff              CALL 0x0040fac0
00ea3f5d  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00ea3f65  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00ea3f69  bb91010000              MOV EBX,0x191
00ea3f6e  4889c7                  MOV RDI,RAX
00ea3f71  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00ea3f79  4889ca                  MOV RDX,RCX
00ea3f7c  488d0d1d361200          LEA RCX,[0xfc75a0]
00ea3f83  ffd2                    CALL RDX
00ea3f85  4881c4c0020000          ADD RSP,0x2c0
00ea3f8c  5d                      POP RBP
00ea3f8d  c3                      RET
00ea3f8e  488d050b361200          LEA RAX,[0xfc75a0]
00ea3f95  488d9c2400020000        LEA RBX,[RSP + 0x200]
00ea3f9d  0f1f00                  NOP dword ptr [RAX]
00ea3fa0  e81bbb56ff              CALL 0x0040fac0
00ea3fa5  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00ea3fad  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00ea3fb1  bbf4010000              MOV EBX,0x1f4
00ea3fb6  4889c7                  MOV RDI,RAX
00ea3fb9  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00ea3fc1  4889ca                  MOV RDX,RCX
00ea3fc4  488d0dd5351200          LEA RCX,[0xfc75a0]
00ea3fcb  ffd2                    CALL RDX
00ea3fcd  4881c4c0020000          ADD RSP,0x2c0
00ea3fd4  5d                      POP RBP
00ea3fd5  c3                      RET
00ea3fd6  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00ea3fde  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00ea3fe2  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00ea3fea  ffd1                    CALL RCX
00ea3fec  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00ea3ff4  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00ea3ffc  488d059d351200          LEA RAX,[0xfc75a0]
00ea4003  488d9c2400020000        LEA RBX,[RSP + 0x200]
00ea400b  e8b0ba56ff              CALL 0x0040fac0
00ea4010  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00ea4018  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00ea401c  bb90010000              MOV EBX,0x190
00ea4021  4889c7                  MOV RDI,RAX
00ea4024  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00ea402c  4889ca                  MOV RDX,RCX
00ea402f  488d0d6a351200          LEA RCX,[0xfc75a0]
00ea4036  ffd2                    CALL RDX
00ea4038  4881c4c0020000          ADD RSP,0x2c0
00ea403f  5d                      POP RBP
00ea4040  c3                      RET
00ea4041  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00ea4049  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00ea404d  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00ea4055  ffd1                    CALL RCX
00ea4057  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00ea405f  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00ea4067  488d0532351200          LEA RAX,[0xfc75a0]
00ea406e  488d9c2400020000        LEA RBX,[RSP + 0x200]
00ea4076  e845ba56ff              CALL 0x0040fac0
00ea407b  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00ea4083  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00ea4087  bb90010000              MOV EBX,0x190
00ea408c  4889c7                  MOV RDI,RAX
00ea408f  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00ea4097  4889ca                  MOV RDX,RCX
00ea409a  488d0dff341200          LEA RCX,[0xfc75a0]
00ea40a1  ffd2                    CALL RDX
00ea40a3  4881c4c0020000          ADD RSP,0x2c0
00ea40aa  5d                      POP RBP
00ea40ab  c3                      RET
00ea40ac  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00ea40b4  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00ea40bc  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00ea40c4  488b8424d0020000        MOV RAX,qword ptr [RSP + 0x2d0]
00ea40cc  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00ea40d4  e8e733e7ff              CALL 0x00d174c0
00ea40d9  84c0                    TEST AL,AL
00ea40db  755e                    JNZ 0x00ea413b
00ea40dd  488b9424f8010000        MOV RDX,qword ptr [RSP + 0x1f8]
00ea40e5  488b9290000000          MOV RDX,qword ptr [RDX + 0x90]
00ea40ec  4885d2                  TEST RDX,RDX
00ea40ef  7405                    JZ 0x00ea40f6
00ea40f1  803a00                  CMP byte ptr [RDX],0x0
00ea40f4  7545                    JNZ 0x00ea413b
00ea40f6  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00ea40fe  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00ea4106  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00ea410e  e8adbc56ff              CALL 0x0040fdc0
00ea4113  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00ea411b  488b92d0000000          MOV RDX,qword ptr [RDX + 0xd0]
00ea4122  bbc8000000              MOV EBX,0xc8
00ea4127  488d0d92cd0d00          LEA RCX,[0xf80ec0]
00ea412e  4889c7                  MOV RDI,RAX
00ea4131  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00ea4139  ffd2                    CALL RDX
00ea413b  4881c4c0020000          ADD RSP,0x2c0
00ea4142  5d                      POP RBP
00ea4143  c3                      RET
00ea4144  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea4149  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00ea414e  e8eddb5cff              CALL 0x00471d40
00ea4153  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea4158  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00ea415d  0f1f00                  NOP dword ptr [RAX]
00ea4160  e99bf7ffff              JMP 0x00ea3900
