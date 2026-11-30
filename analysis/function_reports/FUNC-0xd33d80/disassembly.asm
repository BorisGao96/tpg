// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.lookupLocalHosts
// function_id: FUNC-0xd33d80
// entry: 0xd33d80  body_end(excl): 0xd33f3c
// instructions: 113

00d33d80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d33d84  0f8695010000            JBE 0x00d33f1f
00d33d8a  55                      PUSH RBP
00d33d8b  4889e5                  MOV RBP,RSP
00d33d8e  4883ec78                SUB RSP,0x78
00d33d92  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00d33d9a  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d33da2  90                      NOP
00d33da3  488d050c423c00          LEA RAX,[0x10f7fb6]
00d33daa  bb0a000000              MOV EBX,0xa
00d33daf  e86c277cff              CALL 0x004f6520
00d33db4  4885ff                  TEST RDI,RDI
00d33db7  7535                    JNZ 0x00d33dee
00d33db9  4889d9                  MOV RCX,RBX
00d33dbc  4889c3                  MOV RBX,RAX
00d33dbf  31c0                    XOR EAX,EAX
00d33dc1  e83a5a72ff              CALL 0x00459800
00d33dc6  488d0d2b9bdb00          LEA RCX,[0x1aed8f8]
00d33dcd  bf01000000              MOV EDI,0x1
00d33dd2  31f6                    XOR ESI,ESI
00d33dd4  49c7c0ffffffff          MOV R8,-0x1
00d33ddb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d33de0  e85bd97dff              CALL 0x00511740
00d33de5  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d33dea  31c9                    XOR ECX,ECX
00d33dec  eb20                    JMP 0x00d33e0e
00d33dee  31c0                    XOR EAX,EAX
00d33df0  31db                    XOR EBX,EBX
00d33df2  4883c478                ADD RSP,0x78
00d33df6  5d                      POP RBP
00d33df7  c3                      RET
00d33df8  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00d33dfd  4883c010                ADD RAX,0x10
00d33e01  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d33e06  48ffc1                  INC RCX
00d33e09  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d33e0e  4839cb                  CMP RBX,RCX
00d33e11  0f8e94000000            JLE 0x00d33eab
00d33e17  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d33e1c  4889442470              MOV qword ptr [RSP + 0x70],RAX
00d33e21  488b08                  MOV RCX,qword ptr [RAX]
00d33e24  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d33e28  4889c8                  MOV RAX,RCX
00d33e2b  e850097eff              CALL 0x00514780
00d33e30  4885db                  TEST RBX,RBX
00d33e33  7507                    JNZ 0x00d33e3c
00d33e35  ba01000000              MOV EDX,0x1
00d33e3a  eb06                    JMP 0x00d33e42
00d33e3c  803823                  CMP byte ptr [RAX],0x23
00d33e3f  0f94c2                  SETZ DL
00d33e42  84d2                    TEST DL,DL
00d33e44  75b2                    JNZ 0x00d33df8
00d33e46  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00d33e4b  4889442458              MOV qword ptr [RSP + 0x58],RAX
00d33e50  488d0dc19fdb00          LEA RCX,[0x1aede18]
00d33e57  bf01000000              MOV EDI,0x1
00d33e5c  0f1f4000                NOP dword ptr [RAX]
00d33e60  e89b137eff              CALL 0x00515200
00d33e65  4885c0                  TEST RAX,RAX
00d33e68  7c0f                    JL 0x00d33e79
00d33e6a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00d33e6f  4839c2                  CMP RDX,RAX
00d33e72  730a                    JNC 0x00d33e7e
00d33e74  e99d000000              JMP 0x00d33f16
00d33e79  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00d33e7e  4889c3                  MOV RBX,RAX
00d33e81  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d33e86  e875db7dff              CALL 0x00511a00
00d33e8b  4883fb02                CMP RBX,0x2
00d33e8f  0f8c63ffffff            JL 0x00d33df8
00d33e95  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d33e9a  488d5010                LEA RDX,[RAX + 0x10]
00d33e9e  488d73ff                LEA RSI,[RBX + -0x1]
00d33ea2  4889742448              MOV qword ptr [RSP + 0x48],RSI
00d33ea7  31c9                    XOR ECX,ECX
00d33ea9  eb25                    JMP 0x00d33ed0
00d33eab  31c0                    XOR EAX,EAX
00d33ead  31db                    XOR EBX,EBX
00d33eaf  4883c478                ADD RSP,0x78
00d33eb3  5d                      POP RBP
00d33eb4  c3                      RET
00d33eb5  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d33eba  4883c210                ADD RDX,0x10
00d33ebe  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d33ec3  48ffc1                  INC RCX
00d33ec6  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d33ecb  488b742448              MOV RSI,qword ptr [RSP + 0x48]
00d33ed0  4839f1                  CMP RCX,RSI
00d33ed3  0f8d1fffffff            JGE 0x00d33df8
00d33ed9  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00d33ede  4889542468              MOV qword ptr [RSP + 0x68],RDX
00d33ee3  488b02                  MOV RAX,qword ptr [RDX]
00d33ee6  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00d33eea  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d33ef2  488bbc2490000000        MOV RDI,qword ptr [RSP + 0x90]
00d33efa  e881107eff              CALL 0x00514f80
00d33eff  90                      NOP
00d33f00  84c0                    TEST AL,AL
00d33f02  74b1                    JZ 0x00d33eb5
00d33f04  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d33f09  488b01                  MOV RAX,qword ptr [RCX]
00d33f0c  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00d33f10  4883c478                ADD RSP,0x78
00d33f14  5d                      POP RBP
00d33f15  c3                      RET
00d33f16  4889c1                  MOV RCX,RAX
00d33f19  e8820174ff              CALL 0x004740a0
00d33f1f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d33f24  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d33f29  e8b2de73ff              CALL 0x00471de0
00d33f2e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d33f33  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d33f38  e943feffff              JMP 0x00d33d80
