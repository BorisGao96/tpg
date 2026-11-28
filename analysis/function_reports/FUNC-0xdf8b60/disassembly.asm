// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getStreamId
// function_id: FUNC-0xdf8b60
// entry: 0xdf8b60  body_end(excl): 0xdf8d24
// instructions: 93

00df8b60  4c8d6424c0              LEA R12,[RSP + -0x40]
00df8b65  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df8b69  0f868e010000            JBE 0x00df8cfd
00df8b6f  55                      PUSH RBP
00df8b70  4889e5                  MOV RBP,RSP
00df8b73  4881ecb8000000          SUB RSP,0xb8
00df8b7a  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00df8b82  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00df8b8a  e8b19effff              CALL 0x00df2a40
00df8b8f  0f100424                MOVUPS XMM0,xmmword ptr [RSP]
00df8b93  0f1144244c              MOVUPS xmmword ptr [RSP + 0x4c],XMM0
00df8b98  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00df8ba0  4885c0                  TEST RAX,RAX
00df8ba3  0f84e4000000            JZ 0x00df8c8d
00df8ba9  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00df8bb1  4889442428              MOV qword ptr [RSP + 0x28],RAX
00df8bb6  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00df8bba  4889d8                  MOV RAX,RBX
00df8bbd  ffd1                    CALL RCX
00df8bbf  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00df8bc7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00df8bcc  488d054d371500          LEA RAX,[0xf4c320]
00df8bd3  e8a89761ff              CALL 0x00412380
00df8bd8  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00df8be0  488d0dd9181400          LEA RCX,[0xf3a4c0]
00df8be7  488908                  MOV qword ptr [RAX],RCX
00df8bea  488d152fb2cf00          LEA RDX,[0x1af3e20]
00df8bf1  48895008                MOV qword ptr [RAX + 0x8],RDX
00df8bf5  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00df8bfa  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00df8c02  e8197161ff              CALL 0x0040fd20
00df8c07  488d0db2181400          LEA RCX,[0xf3a4c0]
00df8c0e  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00df8c16  48894a10                MOV qword ptr [RDX + 0x10],RCX
00df8c1a  833dbf094a0100          CMP dword ptr [0x022995e0],0x0
00df8c21  7410                    JZ 0x00df8c33
00df8c23  e898b067ff              CALL 0x00473cc0
00df8c28  498903                  MOV qword ptr [R11],RAX
00df8c2b  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00df8c2f  4d894308                MOV qword ptr [R11 + 0x8],R8
00df8c33  48894218                MOV qword ptr [RDX + 0x18],RAX
00df8c37  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00df8c3f  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00df8c47  4889d1                  MOV RCX,RDX
00df8c4a  bf02000000              MOV EDI,0x2
00df8c4f  4889fe                  MOV RSI,RDI
00df8c52  e84932f2ff              CALL 0x00d1bea0
00df8c57  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00df8c5c  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00df8c64  488d0dd65c3200          LEA RCX,[0x111e941]
00df8c6b  bf27000000              MOV EDI,0x27
00df8c70  e8cbe5c5ff              CALL 0x00a57240
00df8c75  4889c1                  MOV RCX,RAX
00df8c78  4889df                  MOV RDI,RBX
00df8c7b  be7e270000              MOV ESI,0x277e
00df8c80  31c0                    XOR EAX,EAX
00df8c82  31db                    XOR EBX,EBX
00df8c84  4881c4b8000000          ADD RSP,0xb8
00df8c8b  5d                      POP RBP
00df8c8c  c3                      RET
00df8c8d  0f1044244c              MOVUPS XMM0,xmmword ptr [RSP + 0x4c]
00df8c92  0f1144243c              MOVUPS xmmword ptr [RSP + 0x3c],XMM0
00df8c97  440f117c247c            MOVUPS xmmword ptr [RSP + 0x7c],XMM15
00df8c9d  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00df8ca6  440f11bc2490000000      MOVUPS xmmword ptr [RSP + 0x90],XMM15
00df8caf  0f1044243c              MOVUPS XMM0,xmmword ptr [RSP + 0x3c]
00df8cb4  0f110424                MOVUPS xmmword ptr [RSP],XMM0
00df8cb8  488d44247c              LEA RAX,[RSP + 0x7c]
00df8cbd  bb24000000              MOV EBX,0x24
00df8cc2  4889d9                  MOV RCX,RBX
00df8cc5  e8369affff              CALL 0x00df2700
00df8cca  488d44245c              LEA RAX,[RSP + 0x5c]
00df8ccf  488d5c247c              LEA RBX,[RSP + 0x7c]
00df8cd4  b924000000              MOV ECX,0x24
00df8cd9  e8220b66ff              CALL 0x00459800
00df8cde  4889d9                  MOV RCX,RBX
00df8ce1  4889c3                  MOV RBX,RAX
00df8ce4  488d442428              LEA RAX,[RSP + 0x28]
00df8ce9  e852bcffff              CALL 0x00df4940
00df8cee  31c9                    XOR ECX,ECX
00df8cf0  31ff                    XOR EDI,EDI
00df8cf2  31f6                    XOR ESI,ESI
00df8cf4  4881c4b8000000          ADD RSP,0xb8
00df8cfb  5d                      POP RBP
00df8cfc  c3                      RET
00df8cfd  4889442408              MOV qword ptr [RSP + 0x8],RAX
00df8d02  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00df8d07  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00df8d0c  e8cf9067ff              CALL 0x00471de0
00df8d11  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00df8d16  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00df8d1b  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00df8d20  e93bfeffff              JMP 0x00df8b60
