// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).ServeHTTP
// function_id: FUNC-0xd2f980
// entry: 0xd2f980  body_end(excl): 0xd30644
// instructions: 587

00d2f980  4c8da424c0feffff        LEA R12,[RSP + -0x140]
00d2f988  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d2f98c  0f867d0c0000            JBE 0x00d3060f
00d2f992  55                      PUSH RBP
00d2f993  4889e5                  MOV RBP,RSP
00d2f996  4881ecb8010000          SUB RSP,0x1b8
00d2f99d  48899c24d0010000        MOV qword ptr [RSP + 0x1d0],RBX
00d2f9a5  4889bc24e0010000        MOV qword ptr [RSP + 0x1e0],RDI
00d2f9ad  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d2f9b5  48898c24d8010000        MOV qword ptr [RSP + 0x1d8],RCX
00d2f9bd  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00d2f9c5  488d05d44a2700          LEA RAX,[0xfa44a0]
00d2f9cc  e8af056eff              CALL 0x0040ff80
00d2f9d1  4885c0                  TEST RAX,RAX
00d2f9d4  0f84af020000            JZ 0x00d2fc89
00d2f9da  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00d2f9e2  4889442470              MOV qword ptr [RSP + 0x70],RAX
00d2f9e7  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d2f9ef  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d2f9f3  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00d2f9fb  ffd2                    CALL RDX
00d2f9fd  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d2fa05  90                      NOP
00d2fa06  bb0c000000              MOV EBX,0xc
00d2fa0b  488d058ba13c00          LEA RAX,[0x10f9b9d]
00d2fa12  e8e918a1ff              CALL 0x00741300
00d2fa17  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d2fa1f  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00d2fa27  488d05d2dd2100          LEA RAX,[0xf4d800]
00d2fa2e  e84d296eff              CALL 0x00412380
00d2fa33  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d2fa3b  48c7400811000000        MOV qword ptr [RAX + 0x8],0x11
00d2fa43  488d0d82fb3c00          LEA RCX,[0x10ff5cc]
00d2fa4a  488908                  MOV qword ptr [RAX],RCX
00d2fa4d  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00d2fa55  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d2fa5d  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00d2fa65  488d05f48e3000          LEA RAX,[0x1038960]
00d2fa6c  e8ef836eff              CALL 0x00417e60
00d2fa71  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2fa79  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2fa81  833d589b560100          CMP dword ptr [0x022995e0],0x0
00d2fa88  750a                    JNZ 0x00d2fa94
00d2fa8a  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d2fa92  eb17                    JMP 0x00d2faab
00d2fa94  e8274274ff              CALL 0x00473cc0
00d2fa99  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d2faa1  49890b                  MOV qword ptr [R11],RCX
00d2faa4  488b10                  MOV RDX,qword ptr [RAX]
00d2faa7  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2faab  488908                  MOV qword ptr [RAX],RCX
00d2faae  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d2fab6  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d2faba  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00d2fac2  ffd2                    CALL RDX
00d2fac4  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d2facc  90                      NOP
00d2facd  bb0d000000              MOV EBX,0xd
00d2fad2  488d05e8b13c00          LEA RAX,[0x10facc1]
00d2fad9  e82218a1ff              CALL 0x00741300
00d2fade  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d2fae6  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00d2faee  488d050bdd2100          LEA RAX,[0xf4d800]
00d2faf5  e886286eff              CALL 0x00412380
00d2fafa  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d2fb02  48c7400808000000        MOV qword ptr [RAX + 0x8],0x8
00d2fb0a  488d0d96593c00          LEA RCX,[0x10f54a7]
00d2fb11  488908                  MOV qword ptr [RAX],RCX
00d2fb14  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00d2fb1c  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d2fb24  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00d2fb2c  488d052d8e3000          LEA RAX,[0x1038960]
00d2fb33  e828836eff              CALL 0x00417e60
00d2fb38  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2fb40  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2fb48  833d919a560100          CMP dword ptr [0x022995e0],0x0
00d2fb4f  750f                    JNZ 0x00d2fb60
00d2fb51  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d2fb59  eb1c                    JMP 0x00d2fb77
00d2fb60  e85b4174ff              CALL 0x00473cc0
00d2fb65  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d2fb6d  49890b                  MOV qword ptr [R11],RCX
00d2fb70  488b10                  MOV RDX,qword ptr [RAX]
00d2fb73  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2fb77  488908                  MOV qword ptr [RAX],RCX
00d2fb7a  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d2fb82  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d2fb86  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00d2fb8e  ffd2                    CALL RDX
00d2fb90  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d2fb98  bb0a000000              MOV EBX,0xa
00d2fb9d  488d059a7e3c00          LEA RAX,[0x10f7a3e]
00d2fba4  e85717a1ff              CALL 0x00741300
00d2fba9  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d2fbb1  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00d2fbb9  488d0540dc2100          LEA RAX,[0xf4d800]
00d2fbc0  e8bb276eff              CALL 0x00412380
00d2fbc5  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d2fbcd  48c740080a000000        MOV qword ptr [RAX + 0x8],0xa
00d2fbd5  488d0d027f3c00          LEA RCX,[0x10f7ade]
00d2fbdc  488908                  MOV qword ptr [RAX],RCX
00d2fbdf  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00d2fbe7  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d2fbef  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00d2fbf7  488d05628d3000          LEA RAX,[0x1038960]
00d2fbfe  6690                    NOP
00d2fc00  e85b826eff              CALL 0x00417e60
00d2fc05  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2fc0d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2fc15  833dc499560100          CMP dword ptr [0x022995e0],0x0
00d2fc1c  750a                    JNZ 0x00d2fc28
00d2fc1e  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00d2fc26  eb17                    JMP 0x00d2fc3f
00d2fc28  e8934074ff              CALL 0x00473cc0
00d2fc2d  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00d2fc35  498913                  MOV qword ptr [R11],RDX
00d2fc38  488b30                  MOV RSI,qword ptr [RAX]
00d2fc3b  49897308                MOV qword ptr [R11 + 0x8],RSI
00d2fc3f  488910                  MOV qword ptr [RAX],RDX
00d2fc42  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00d2fc4a  488b1a                  MOV RBX,qword ptr [RDX]
00d2fc4d  488dbc2458010000        LEA RDI,[RSP + 0x158]
00d2fc55  488d7fe0                LEA RDI,[RDI + -0x20]
00d2fc59  0f1f8000000000          NOP dword ptr [RAX]
00d2fc60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2fc65  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2fc6a  e81c4774ff              CALL 0x0047438b
00d2fc6f  488b6d00                MOV RBP,qword ptr [RBP]
00d2fc73  488d05e6c52500          LEA RAX,[0xf8c260]
00d2fc7a  488d8c2458010000        LEA RCX,[RSP + 0x158]
00d2fc82  e839456eff              CALL 0x004141c0
00d2fc87  eb3f                    JMP 0x00d2fcc8
00d2fc89  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00d2fc91  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d2fc99  488d0de8603d00          LEA RCX,[0x1105d88]
00d2fca0  bf16000000              MOV EDI,0x16
00d2fca5  bef4010000              MOV ESI,0x1f4
00d2fcaa  e8f1d9a7ff              CALL 0x007ad6a0
00d2fcaf  4881c4b8010000          ADD RSP,0x1b8
00d2fcb6  5d                      POP RBP
00d2fcb7  c3                      RET
00d2fcb8  488908                  MOV qword ptr [RAX],RCX
00d2fcbb  488d842458010000        LEA RAX,[RSP + 0x158]
00d2fcc3  e898476eff              CALL 0x00414460
00d2fcc8  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00d2fcd0  4885c9                  TEST RCX,RCX
00d2fcd3  0f8423010000            JZ 0x00d2fdfc
00d2fcd9  488b11                  MOV RDX,qword ptr [RCX]
00d2fcdc  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00d2fce4  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00d2fce8  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00d2fced  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00d2fcf5  488b7308                MOV RSI,qword ptr [RBX + 0x8]
00d2fcf9  4889742458              MOV qword ptr [RSP + 0x58],RSI
00d2fcfe  488bbc2430010000        MOV RDI,qword ptr [RSP + 0x130]
00d2fd06  4c8b4718                MOV R8,qword ptr [RDI + 0x18]
00d2fd0a  488b1b                  MOV RBX,qword ptr [RBX]
00d2fd0d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00d2fd15  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00d2fd1d  0f1f00                  NOP dword ptr [RAX]
00d2fd20  41ffd0                  CALL R8
00d2fd23  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d2fd2b  90                      NOP
00d2fd2c  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00d2fd31  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00d2fd39  e8c215a1ff              CALL 0x00741300
00d2fd3e  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d2fd46  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00d2fd4e  488d05abda2100          LEA RAX,[0xf4d800]
00d2fd55  e826266eff              CALL 0x00412380
00d2fd5a  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d2fd5f  48894808                MOV qword ptr [RAX + 0x8],RCX
00d2fd63  833d7698560100          CMP dword ptr [0x022995e0],0x0
00d2fd6a  750a                    JNZ 0x00d2fd76
00d2fd6c  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00d2fd74  eb10                    JMP 0x00d2fd86
00d2fd76  e8253f74ff              CALL 0x00473ca0
00d2fd7b  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00d2fd83  498913                  MOV qword ptr [R11],RDX
00d2fd86  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d2fd8e  488910                  MOV qword ptr [RAX],RDX
00d2fd91  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2fd99  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d2fda1  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00d2fda9  488d05b08b3000          LEA RAX,[0x1038960]
00d2fdb0  e8ab806eff              CALL 0x00417e60
00d2fdb5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2fdbd  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2fdc5  833d1498560100          CMP dword ptr [0x022995e0],0x0
00d2fdcc  7512                    JNZ 0x00d2fde0
00d2fdce  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d2fdd6  e9ddfeffff              JMP 0x00d2fcb8
00d2fde0  e8db3e74ff              CALL 0x00473cc0
00d2fde5  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d2fded  49890b                  MOV qword ptr [R11],RCX
00d2fdf0  488b10                  MOV RDX,qword ptr [RAX]
00d2fdf3  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2fdf7  e9bcfeffff              JMP 0x00d2fcb8
00d2fdfc  488b8c24e0010000        MOV RCX,qword ptr [RSP + 0x1e0]
00d2fe04  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00d2fe08  e8f3f585ff              CALL 0x0058f400
00d2fe0d  4889c3                  MOV RBX,RAX
00d2fe10  488d0ddb013c00          LEA RCX,[0x10efff2]
00d2fe17  bf06000000              MOV EDI,0x6
00d2fe1c  488d059dab3100          LEA RAX,[0x104a9c0]
00d2fe23  e898786eff              CALL 0x004176c0
00d2fe28  4883780800              CMP qword ptr [RAX + 0x8],0x0
00d2fe2d  7507                    JNZ 0x00d2fe36
00d2fe2f  4531c0                  XOR R8D,R8D
00d2fe32  31d2                    XOR EDX,EDX
00d2fe34  eb0a                    JMP 0x00d2fe40
00d2fe36  488b10                  MOV RDX,qword ptr [RAX]
00d2fe39  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d2fe3d  488b12                  MOV RDX,qword ptr [RDX]
00d2fe40  4d85c0                  TEST R8,R8
00d2fe43  0f8425020000            JZ 0x00d3006e
00d2fe49  4c89442450              MOV qword ptr [RSP + 0x50],R8
00d2fe4e  4889942498000000        MOV qword ptr [RSP + 0x98],RDX
00d2fe56  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00d2fe5e  4889d3                  MOV RBX,RDX
00d2fe61  4c89c1                  MOV RCX,R8
00d2fe64  e897120000              CALL 0x00d31100
00d2fe69  4885c0                  TEST RAX,RAX
00d2fe6c  752a                    JNZ 0x00d2fe98
00d2fe6e  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00d2fe76  80781a00                CMP byte ptr [RAX + 0x1a],0x0
00d2fe7a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d2fe80  0f84b7010000            JZ 0x00d3003d
00d2fe86  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d2fe8e  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d2fe93  e8880a0000              CALL 0x00d30920
00d2fe98  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d2fea0  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00d2fea8  488b7238                MOV RSI,qword ptr [RDX + 0x38]
00d2feac  488d1dbfb03c00          LEA RBX,[0x10faf72]
00d2feb3  b90d000000              MOV ECX,0xd
00d2feb8  4889f0                  MOV RAX,RSI
00d2febb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d2fec0  e8fbeca0ff              CALL 0x0073ebc0
00d2fec5  4885db                  TEST RBX,RBX
00d2fec8  7504                    JNZ 0x00d2fece
00d2feca  31c0                    XOR EAX,EAX
00d2fecc  eb0e                    JMP 0x00d2fedc
00d2fece  e8ad8a75ff              CALL 0x00488980
00d2fed3  4885db                  TEST RBX,RBX
00d2fed6  0f8532010000            JNZ 0x00d3000e
00d2fedc  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00d2fee4  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00d2fee8  4889c3                  MOV RBX,RAX
00d2feeb  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d2fef3  e868160000              CALL 0x00d31560
00d2fef8  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00d2ff00  488d05b90d3300          LEA RAX,[0x1060cc0]
00d2ff07  e874246eff              CALL 0x00412380
00d2ff0c  488d154d070000          LEA RDX,[0xd30660]
00d2ff13  488910                  MOV qword ptr [RAX],RDX
00d2ff16  833dc396560100          CMP dword ptr [0x022995e0],0x0
00d2ff1d  7523                    JNZ 0x00d2ff42
00d2ff1f  488b8c24e0010000        MOV RCX,qword ptr [RSP + 0x1e0]
00d2ff27  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d2ff2f  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00d2ff37  488bb424b0000000        MOV RSI,qword ptr [RSP + 0xb0]
00d2ff3f  90                      NOP
00d2ff40  eb34                    JMP 0x00d2ff76
00d2ff42  e8b93d74ff              CALL 0x00473d00
00d2ff47  488b8c24e0010000        MOV RCX,qword ptr [RSP + 0x1e0]
00d2ff4f  49890b                  MOV qword ptr [R11],RCX
00d2ff52  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d2ff5a  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2ff5e  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00d2ff66  49895b10                MOV qword ptr [R11 + 0x10],RBX
00d2ff6a  488bb424b0000000        MOV RSI,qword ptr [RSP + 0xb0]
00d2ff72  49897318                MOV qword ptr [R11 + 0x18],RSI
00d2ff76  48894808                MOV qword ptr [RAX + 0x8],RCX
00d2ff7a  48895010                MOV qword ptr [RAX + 0x10],RDX
00d2ff7e  48895818                MOV qword ptr [RAX + 0x18],RBX
00d2ff82  48897020                MOV qword ptr [RAX + 0x20],RSI
00d2ff86  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d2ff8b  48894830                MOV qword ptr [RAX + 0x30],RCX
00d2ff8f  833d4a96560100          CMP dword ptr [0x022995e0],0x0
00d2ff96  750a                    JNZ 0x00d2ffa2
00d2ff98  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00d2ffa0  eb10                    JMP 0x00d2ffb2
00d2ffa2  e8f93c74ff              CALL 0x00473ca0
00d2ffa7  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00d2ffaf  49890b                  MOV qword ptr [R11],RCX
00d2ffb2  48894828                MOV qword ptr [RAX + 0x28],RCX
00d2ffb6  e8858571ff              CALL 0x00448540
00d2ffbb  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d2ffc3  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d2ffc7  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00d2ffcf  bbc8000000              MOV EBX,0xc8
00d2ffd4  ffd2                    CALL RDX
00d2ffd6  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d2ffdb  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d2ffdf  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d2ffe7  ffd2                    CALL RDX
00d2ffe9  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00d2fff1  488b4108                MOV RAX,qword ptr [RCX + 0x8]
00d2fff5  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d2fffd  48c78424f000000000000000  MOV qword ptr [RSP + 0xf0],0x0
00d30009  e997000000              JMP 0x00d300a5
00d3000e  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00d30016  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d3001e  488d0d65233e00          LEA RCX,[0x111238a]
00d30025  bf1f000000              MOV EDI,0x1f
00d3002a  be90010000              MOV ESI,0x190
00d3002f  e86cd6a7ff              CALL 0x007ad6a0
00d30034  4881c4b8010000          ADD RSP,0x1b8
00d3003b  5d                      POP RBP
00d3003c  c3                      RET
00d3003d  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00d30045  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d3004d  488d0d89f53c00          LEA RCX,[0x10ff5dd]
00d30054  bf11000000              MOV EDI,0x11
00d30059  bef4010000              MOV ESI,0x1f4
00d3005e  6690                    NOP
00d30060  e83bd6a7ff              CALL 0x007ad6a0
00d30065  4881c4b8010000          ADD RSP,0x1b8
00d3006c  5d                      POP RBP
00d3006d  c3                      RET
00d3006e  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00d30076  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d3007e  488d0d57883d00          LEA RCX,[0x11088dc]
00d30085  bf18000000              MOV EDI,0x18
00d3008a  bef4010000              MOV ESI,0x1f4
00d3008f  e80cd6a7ff              CALL 0x007ad6a0
00d30094  4881c4b8010000          ADD RSP,0x1b8
00d3009b  5d                      POP RBP
00d3009c  c3                      RET
00d3009d  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00d300a5  488d9c24f0000000        LEA RBX,[RSP + 0xf0]
00d300ad  e86eb16dff              CALL 0x0040b220
00d300b2  84c0                    TEST AL,AL
00d300b4  0f8497030000            JZ 0x00d30451
00d300ba  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d300c2  48c78424f000000000000000  MOV qword ptr [RSP + 0xf0],0x0
00d300ce  48837a3800              CMP qword ptr [RDX + 0x38],0x0
00d300d3  7511                    JNZ 0x00d300e6
00d300d5  4883ba8000000000        CMP qword ptr [RDX + 0x80],0x0
00d300dd  0f1f00                  NOP dword ptr [RAX]
00d300e0  0f8421030000            JZ 0x00d30407
00d300e6  48899424e8000000        MOV qword ptr [RSP + 0xe8],RDX
00d300ee  4c8b9c24c8010000        MOV R11,qword ptr [RSP + 0x1c8]
00d300f6  49837b0800              CMP qword ptr [R11 + 0x8],0x0
00d300fb  7508                    JNZ 0x00d30105
00d300fd  31c0                    XOR EAX,EAX
00d300ff  90                      NOP
00d30100  e97d000000              JMP 0x00d30182
00d30105  e8f6817aff              CALL 0x004d8300
00d3010a  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d30112  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d30117  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00d3011f  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d30127  488b32                  MOV RSI,qword ptr [RDX]
00d3012a  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00d3012e  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d30132  4c8b8c24c8010000        MOV R9,qword ptr [RSP + 0x1c8]
00d3013a  4d8b5108                MOV R10,qword ptr [R9 + 0x8]
00d3013e  4889f0                  MOV RAX,RSI
00d30141  4889fb                  MOV RBX,RDI
00d30144  4c89c1                  MOV RCX,R8
00d30147  4c89d7                  MOV RDI,R10
00d3014a  e871797aff              CALL 0x004d7ac0
00d3014f  4889c7                  MOV RDI,RAX
00d30152  4889de                  MOV RSI,RBX
00d30155  4989c8                  MOV R8,RCX
00d30158  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d30160  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d30165  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d3016d  e84e637aff              CALL 0x004d64c0
00d30172  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d3017a  4c8b9c24c8010000        MOV R11,qword ptr [RSP + 0x1c8]
00d30182  84c0                    TEST AL,AL
00d30184  0f8513ffffff            JNZ 0x00d3009d
00d3018a  48837a3800              CMP qword ptr [RDX + 0x38],0x0
00d3018f  0f8476010000            JZ 0x00d3030b
00d30195  41807b1900              CMP byte ptr [R11 + 0x19],0x0
00d3019a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d301a0  0f8524010000            JNZ 0x00d302ca
00d301a6  c64424463a              MOV byte ptr [RSP + 0x46],0x3a
00d301ab  48837a3800              CMP qword ptr [RDX + 0x38],0x0
00d301b0  7504                    JNZ 0x00d301b6
00d301b2  31c0                    XOR EAX,EAX
00d301b4  eb23                    JMP 0x00d301d9
00d301b6  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00d301ba  488d5c2446              LEA RBX,[RSP + 0x46]
00d301bf  b901000000              MOV ECX,0x1
00d301c4  e8b7756dff              CALL 0x00407780
00d301c9  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d301d1  4c8b9c24c8010000        MOV R11,qword ptr [RSP + 0x1c8]
00d301d9  84c0                    TEST AL,AL
00d301db  7477                    JZ 0x00d30254
00d301dd  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d301e6  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00d301ea  488b5a38                MOV RBX,qword ptr [RDX + 0x38]
00d301ee  488b4a40                MOV RCX,qword ptr [RDX + 0x40]
00d301f2  e8c9fb6dff              CALL 0x0040fdc0
00d301f7  488d15e2911f00          LEA RDX,[0xf293e0]
00d301fe  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d30206  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d3020e  488d058b572700          LEA RAX,[0xfa59a0]
00d30215  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d3021d  0f1f00                  NOP dword ptr [RAX]
00d30220  e85bfc6dff              CALL 0x0040fe80
00d30225  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d3022d  488d0d36973b00          LEA RCX,[0x10e996a]
00d30234  bf03000000              MOV EDI,0x3
00d30239  488db42448010000        LEA RSI,[RSP + 0x148]
00d30241  41b801000000            MOV R8D,0x1
00d30247  4d89c1                  MOV R9,R8
00d3024a  e851fe7cff              CALL 0x005000a0
00d3024f  e9a4020000              JMP 0x00d304f8
00d30254  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d3025d  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00d30261  488b5a38                MOV RBX,qword ptr [RDX + 0x38]
00d30265  488b4a40                MOV RCX,qword ptr [RDX + 0x40]
00d30269  e852fb6dff              CALL 0x0040fdc0
00d3026e  488d156b911f00          LEA RDX,[0xf293e0]
00d30275  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d3027d  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d30285  488d0514572700          LEA RAX,[0xfa59a0]
00d3028c  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d30294  e8e7fb6dff              CALL 0x0040fe80
00d30299  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d302a1  488d0d14673c00          LEA RCX,[0x10f69bc]
00d302a8  bf09000000              MOV EDI,0x9
00d302ad  488db42448010000        LEA RSI,[RSP + 0x148]
00d302b5  41b801000000            MOV R8D,0x1
00d302bb  4d89c1                  MOV R9,R8
00d302be  6690                    NOP
00d302c0  e8dbfd7cff              CALL 0x005000a0
00d302c5  e92e020000              JMP 0x00d304f8
00d302ca  c64424470a              MOV byte ptr [RSP + 0x47],0xa
00d302cf  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00d302d3  488b5a38                MOV RBX,qword ptr [RDX + 0x38]
00d302d7  488b4a40                MOV RCX,qword ptr [RDX + 0x40]
00d302db  488d7c2447              LEA RDI,[RSP + 0x47]
00d302e0  be01000000              MOV ESI,0x1
00d302e5  4989f0                  MOV R8,RSI
00d302e8  4531c9                  XOR R9D,R9D
00d302eb  49c7c2ffffffff          MOV R10,-0x1
00d302f2  e8297b7eff              CALL 0x00517e20
00d302f7  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d302fc  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d30304  31c9                    XOR ECX,ECX
00d30306  e9e4010000              JMP 0x00d304ef
00d3030b  4883ba8000000000        CMP qword ptr [RDX + 0x80],0x0
00d30313  747a                    JZ 0x00d3038f
00d30315  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d3031e  488b4278                MOV RAX,qword ptr [RDX + 0x78]
00d30322  488b9a80000000          MOV RBX,qword ptr [RDX + 0x80]
00d30329  488b8a88000000          MOV RCX,qword ptr [RDX + 0x88]
00d30330  e88bfa6dff              CALL 0x0040fdc0
00d30335  488d15a4901f00          LEA RDX,[0xf293e0]
00d3033c  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d30344  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d3034c  488d054d562700          LEA RAX,[0xfa59a0]
00d30353  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d3035b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d30360  e81bfb6dff              CALL 0x0040fe80
00d30365  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d3036d  488d0d8feb3b00          LEA RCX,[0x10eef03]
00d30374  bf05000000              MOV EDI,0x5
00d30379  488db42448010000        LEA RSI,[RSP + 0x148]
00d30381  41b801000000            MOV R8D,0x1
00d30387  4d89c1                  MOV R9,R8
00d3038a  e811fd7cff              CALL 0x005000a0
00d3038f  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d30398  488d0d21a12000          LEA RCX,[0xf3a4c0]
00d3039f  48898c2448010000        MOV qword ptr [RSP + 0x148],RCX
00d303a7  488d159214dc00          LEA RDX,[0x1af1840]
00d303ae  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00d303b6  488d05e3552700          LEA RAX,[0xfa59a0]
00d303bd  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d303c5  e8b6fa6dff              CALL 0x0040fe80
00d303ca  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d303d2  488d8c2448010000        LEA RCX,[RSP + 0x148]
00d303da  bf01000000              MOV EDI,0x1
00d303df  4889fe                  MOV RSI,RDI
00d303e2  e839007dff              CALL 0x00500420
00d303e7  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d303ec  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d303f0  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d303f8  ffd2                    CALL RDX
00d303fa  4c8b9c24c8010000        MOV R11,qword ptr [RSP + 0x1c8]
00d30402  e996fcffff              JMP 0x00d3009d
00d30407  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00d30410  488d15a9a02000          LEA RDX,[0xf3a4c0]
00d30417  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00d3041f  488d159a18dc00          LEA RDX,[0x1af1cc0]
00d30426  4889942440010000        MOV qword ptr [RSP + 0x140],RDX
00d3042e  488b1d3b175301          MOV RBX,qword ptr [0x02261b70]
00d30435  488d05a461dc00          LEA RAX,[0x1af65e0]
00d3043c  488d8c2438010000        LEA RCX,[RSP + 0x138]
00d30444  bf01000000              MOV EDI,0x1
00d30449  4889fe                  MOV RSI,RDI
00d3044c  e88f027dff              CALL 0x005006e0
00d30451  4881c4b8010000          ADD RSP,0x1b8
00d30458  5d                      POP RBP
00d30459  c3                      RET
00d3045a  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d3045f  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d30468  488d1449                LEA RDX,[RCX + RCX*0x2]
00d3046c  488b34d0                MOV RSI,qword ptr [RAX + RDX*0x8]
00d30470  488b5cd008              MOV RBX,qword ptr [RAX + RDX*0x8 + 0x8]
00d30475  488b54d010              MOV RDX,qword ptr [RAX + RDX*0x8 + 0x10]
00d3047a  4889f0                  MOV RAX,RSI
00d3047d  4889d1                  MOV RCX,RDX
00d30480  e83bf96dff              CALL 0x0040fdc0
00d30485  488d15548f1f00          LEA RDX,[0xf293e0]
00d3048c  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d30494  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d3049c  488d05fd542700          LEA RAX,[0xfa59a0]
00d304a3  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d304ab  e8d0f96dff              CALL 0x0040fe80
00d304b0  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d304b8  488d0dfd643c00          LEA RCX,[0x10f69bc]
00d304bf  bf09000000              MOV EDI,0x9
00d304c4  488db42448010000        LEA RSI,[RSP + 0x148]
00d304cc  41b801000000            MOV R8D,0x1
00d304d2  4d89c1                  MOV R9,R8
00d304d5  e8c6fb7cff              CALL 0x005000a0
00d304da  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d304df  48ffc1                  INC RCX
00d304e2  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d304ea  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d304ef  4839cb                  CMP RBX,RCX
00d304f2  0f8f62ffffff            JG 0x00d3045a
00d304f8  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d30500  48837a5000              CMP qword ptr [RDX + 0x50],0x0
00d30505  747b                    JZ 0x00d30582
00d30507  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d30510  488b4248                MOV RAX,qword ptr [RDX + 0x48]
00d30514  488b5a50                MOV RBX,qword ptr [RDX + 0x50]
00d30518  488b4a58                MOV RCX,qword ptr [RDX + 0x58]
00d3051c  0f1f4000                NOP dword ptr [RAX]
00d30520  e89bf86dff              CALL 0x0040fdc0
00d30525  488d15b48e1f00          LEA RDX,[0xf293e0]
00d3052c  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d30534  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d3053c  488d055d542700          LEA RAX,[0xfa59a0]
00d30543  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d3054b  e830f96dff              CALL 0x0040fe80
00d30550  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d30558  488d0d9b773c00          LEA RCX,[0x10f7cfa]
00d3055f  bf0a000000              MOV EDI,0xa
00d30564  488db42448010000        LEA RSI,[RSP + 0x148]
00d3056c  41b801000000            MOV R8D,0x1
00d30572  4d89c1                  MOV R9,R8
00d30575  e826fb7cff              CALL 0x005000a0
00d3057a  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d30582  48837a6800              CMP qword ptr [RDX + 0x68],0x0
00d30587  7479                    JZ 0x00d30602
00d30589  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d30592  488b4260                MOV RAX,qword ptr [RDX + 0x60]
00d30596  488b5a68                MOV RBX,qword ptr [RDX + 0x68]
00d3059a  488b4a70                MOV RCX,qword ptr [RDX + 0x70]
00d3059e  6690                    NOP
00d305a0  e81bf86dff              CALL 0x0040fdc0
00d305a5  488d15348e1f00          LEA RDX,[0xf293e0]
00d305ac  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d305b4  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d305bc  488d05dd532700          LEA RAX,[0xfa59a0]
00d305c3  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d305cb  e8b0f86dff              CALL 0x0040fe80
00d305d0  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d305d8  488d0d25773c00          LEA RCX,[0x10f7d04]
00d305df  bf0a000000              MOV EDI,0xa
00d305e4  488db42448010000        LEA RSI,[RSP + 0x148]
00d305ec  41b801000000            MOV R8D,0x1
00d305f2  4d89c1                  MOV R9,R8
00d305f5  e8a6fa7cff              CALL 0x005000a0
00d305fa  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d30602  4c8b9c24c8010000        MOV R11,qword ptr [RSP + 0x1c8]
00d3060a  e9fcfcffff              JMP 0x00d3030b
00d3060f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d30614  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d30619  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d3061e  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d30623  e8b81774ff              CALL 0x00471de0
00d30628  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d3062d  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d30632  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d30637  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d3063c  0f1f4000                NOP dword ptr [RAX]
00d30640  e93bf3ffff              JMP 0x00d2f980
