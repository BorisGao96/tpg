// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesPanoramaGen
// function_id: FUNC-0xe68940
// entry: 0xe68940  body_end(excl): 0xe689a1
// instructions: 26

00e68940  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e68944  764a                    JBE 0x00e68990
00e68946  55                      PUSH RBP
00e68947  4889e5                  MOV RBP,RSP
00e6894a  4883ec10                SUB RSP,0x10
00e6894e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e68953  488d0586fd1600          LEA RAX,[0xfd86e0]
00e6895a  e8219a5aff              CALL 0x00412380
00e6895f  488d0d5a000000          LEA RCX,[0xe689c0]
00e68966  488908                  MOV qword ptr [RAX],RCX
00e68969  833d700c430100          CMP dword ptr [0x022995e0],0x0
00e68970  7507                    JNZ 0x00e68979
00e68972  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e68977  eb0d                    JMP 0x00e68986
00e68979  e822b360ff              CALL 0x00473ca0
00e6897e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e68983  49890b                  MOV qword ptr [R11],RCX
00e68986  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6898a  4883c410                ADD RSP,0x10
00e6898e  5d                      POP RBP
00e6898f  c3                      RET
00e68990  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e68995  e8469460ff              CALL 0x00471de0
00e6899a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6899f  90                      NOP
00e689a0  eb9e                    JMP 0x00e68940
