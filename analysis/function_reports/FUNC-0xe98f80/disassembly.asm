// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration
// function_id: FUNC-0xe98f80
// entry: 0xe98f80  body_end(excl): 0xe992ed
// instructions: 158

00e98f80  4c8da424d0feffff        LEA R12,[RSP + -0x130]
00e98f88  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e98f8c  0f8622030000            JBE 0x00e992b4
00e98f92  55                      PUSH RBP
00e98f93  4889e5                  MOV RBP,RSP
00e98f96  4881eca8010000          SUB RSP,0x1a8
00e98f9d  48899c2418030000        MOV qword ptr [RSP + 0x318],RBX
00e98fa5  48899c2488010000        MOV qword ptr [RSP + 0x188],RBX
00e98fad  48898c2420030000        MOV qword ptr [RSP + 0x320],RCX
00e98fb5  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e98fbd  488d051cca2200          LEA RAX,[0x10c59e0]
00e98fc4  e8b79357ff              CALL 0x00412380
00e98fc9  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e98fd1  833d0806400100          CMP dword ptr [0x022995e0],0x0
00e98fd8  741f                    JZ 0x00e98ff9
00e98fda  4889c3                  MOV RBX,RAX
00e98fdd  488d8c24b8010000        LEA RCX,[RSP + 0x1b8]
00e98fe5  488d05f4c92200          LEA RAX,[0x10c59e0]
00e98fec  e82ffb57ff              CALL 0x00418b20
00e98ff1  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e98ff9  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00e99001  488908                  MOV qword ptr [RAX],RCX
00e99004  488d7808                LEA RDI,[RAX + 0x8]
00e99008  4889bc2480010000        MOV qword ptr [RSP + 0x180],RDI
00e99010  488db424c0010000        LEA RSI,[RSP + 0x1c0]
00e99018  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e99020  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e99025  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9902a  e8ebb55dff              CALL 0x0047461a
00e9902f  488b6d00                MOV RBP,qword ptr [RBP]
00e99033  488d0586140a00          LEA RAX,[0xf3a4c0]
00e9903a  e8419357ff              CALL 0x00412380
00e9903f  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e99047  48c70000000000          MOV qword ptr [RAX],0x0
00e9904e  488d05cb0a1700          LEA RAX,[0x1009b20]
00e99055  e8269357ff              CALL 0x00412380
00e9905a  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e99062  bb01000000              MOV EBX,0x1
00e99067  e8f4745eff              CALL 0x00480560
00e9906c  488d058d7a1c00          LEA RAX,[0x1060b00]
00e99073  e8089357ff              CALL 0x00412380
00e99078  488d0d81020000          LEA RCX,[0xe99300]
00e9907f  488908                  MOV qword ptr [RAX],RCX
00e99082  833d5705400100          CMP dword ptr [0x022995e0],0x0
00e99089  751a                    JNZ 0x00e990a5
00e9908b  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e99093  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e9909b  488b9c2410030000        MOV RBX,qword ptr [RSP + 0x310]
00e990a3  eb28                    JMP 0x00e990cd
00e990a5  e836ac5dff              CALL 0x00473ce0
00e990aa  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e990b2  49890b                  MOV qword ptr [R11],RCX
00e990b5  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e990bd  49895308                MOV qword ptr [R11 + 0x8],RDX
00e990c1  488b9c2410030000        MOV RBX,qword ptr [RSP + 0x310]
00e990c9  49895b10                MOV qword ptr [R11 + 0x10],RBX
00e990cd  48894808                MOV qword ptr [RAX + 0x8],RCX
00e990d1  48895010                MOV qword ptr [RAX + 0x10],RDX
00e990d5  48895818                MOV qword ptr [RAX + 0x18],RBX
00e990d9  488bb42488010000        MOV RSI,qword ptr [RSP + 0x188]
00e990e1  48897020                MOV qword ptr [RAX + 0x20],RSI
00e990e5  833df404400100          CMP dword ptr [0x022995e0],0x0
00e990ec  7514                    JNZ 0x00e99102
00e990ee  488bbc2420030000        MOV RDI,qword ptr [RSP + 0x320]
00e990f6  4c8b842498010000        MOV R8,qword ptr [RSP + 0x198]
00e990fe  6690                    NOP
00e99100  eb1c                    JMP 0x00e9911e
00e99102  e8b9ab5dff              CALL 0x00473cc0
00e99107  488bbc2420030000        MOV RDI,qword ptr [RSP + 0x320]
00e9910f  49893b                  MOV qword ptr [R11],RDI
00e99112  4c8b842498010000        MOV R8,qword ptr [RSP + 0x198]
00e9911a  4d894308                MOV qword ptr [R11 + 0x8],R8
00e9911e  48897828                MOV qword ptr [RAX + 0x28],RDI
00e99122  4c894030                MOV qword ptr [RAX + 0x30],R8
00e99126  e815f45aff              CALL 0x00448540
00e9912b  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e99133  488b09                  MOV RCX,qword ptr [RCX]
00e99136  48890c24                MOV qword ptr [RSP],RCX
00e9913a  488d7c2408              LEA RDI,[RSP + 0x8]
00e9913f  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e99147  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9914c  488d6c24f0              LEA RBP,[RSP + -0x10]
00e99151  e8c4b45dff              CALL 0x0047461a
00e99156  488b6d00                MOV RBP,qword ptr [RBP]
00e9915a  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e99162  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00e9916a  488b8c2420030000        MOV RCX,qword ptr [RSP + 0x320]
00e99172  e8290b0000              CALL 0x00e99ca0
00e99177  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e99180  4885db                  TEST RBX,RBX
00e99183  0f8489000000            JZ 0x00e99212
00e99189  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e99191  48899c2470010000        MOV qword ptr [RSP + 0x170],RBX
00e99199  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00e991a1  488b9c2420030000        MOV RBX,qword ptr [RSP + 0x320]
00e991a9  e812e3e7ff              CALL 0x00d174c0
00e991ae  84c0                    TEST AL,AL
00e991b0  7547                    JNZ 0x00e991f9
00e991b2  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e991ba  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00e991c2  e8596b57ff              CALL 0x0040fd20
00e991c7  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e991cf  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e991d6  488d1d50912700          LEA RBX,[0x111232d]
00e991dd  488d3ddc120a00          LEA RDI,[0xf3a4c0]
00e991e4  4889c6                  MOV RSI,RAX
00e991e7  488b842420030000        MOV RAX,qword ptr [RSP + 0x320]
00e991ef  4889ca                  MOV RDX,RCX
00e991f2  b91f000000              MOV ECX,0x1f
00e991f7  ffd2                    CALL RDX
00e991f9  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e99201  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00e99209  4881c4a8010000          ADD RSP,0x1a8
00e99210  5d                      POP RBP
00e99211  c3                      RET
00e99212  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e9921a  e881745eff              CALL 0x004806a0
00e9921f  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00e99227  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e9922c  7479                    JZ 0x00e992a7
00e9922e  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00e99236  488b9c2420030000        MOV RBX,qword ptr [RSP + 0x320]
00e9923e  6690                    NOP
00e99240  e87be2e7ff              CALL 0x00d174c0
00e99245  84c0                    TEST AL,AL
00e99247  7546                    JNZ 0x00e9928f
00e99249  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00e99251  488b01                  MOV RAX,qword ptr [RCX]
00e99254  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e99258  e8c36a57ff              CALL 0x0040fd20
00e9925d  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e99265  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e9926c  488d1dba902700          LEA RBX,[0x111232d]
00e99273  488d3d46120a00          LEA RDI,[0xf3a4c0]
00e9927a  4889c6                  MOV RSI,RAX
00e9927d  488b842420030000        MOV RAX,qword ptr [RSP + 0x320]
00e99285  4889ca                  MOV RDX,RCX
00e99288  b91f000000              MOV ECX,0x1f
00e9928d  ffd2                    CALL RDX
00e9928f  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00e99297  488b01                  MOV RAX,qword ptr [RCX]
00e9929a  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e9929e  4881c4a8010000          ADD RSP,0x1a8
00e992a5  5d                      POP RBP
00e992a6  c3                      RET
00e992a7  31c0                    XOR EAX,EAX
00e992a9  31db                    XOR EBX,EBX
00e992ab  4881c4a8010000          ADD RSP,0x1a8
00e992b2  5d                      POP RBP
00e992b3  c3                      RET
00e992b4  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e992bc  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e992c4  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e992cc  e80f8b5dff              CALL 0x00471de0
00e992d1  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e992d9  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e992e1  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e992e9  e992fcffff              JMP 0x00e98f80
