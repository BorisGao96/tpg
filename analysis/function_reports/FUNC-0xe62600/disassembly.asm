// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForOpenaiImagesGenerations
// function_id: FUNC-0xe62600
// entry: 0xe62600  body_end(excl): 0xe62661
// instructions: 26

00e62600  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e62604  764a                    JBE 0x00e62650
00e62606  55                      PUSH RBP
00e62607  4889e5                  MOV RBP,RSP
00e6260a  4883ec10                SUB RSP,0x10
00e6260e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e62613  488d05c6601700          LEA RAX,[0xfd86e0]
00e6261a  e861fd5aff              CALL 0x00412380
00e6261f  488d0d5a000000          LEA RCX,[0xe62680]
00e62626  488908                  MOV qword ptr [RAX],RCX
00e62629  833db06f430100          CMP dword ptr [0x022995e0],0x0
00e62630  7507                    JNZ 0x00e62639
00e62632  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e62637  eb0d                    JMP 0x00e62646
00e62639  e8621661ff              CALL 0x00473ca0
00e6263e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e62643  49890b                  MOV qword ptr [R11],RCX
00e62646  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6264a  4883c410                ADD RSP,0x10
00e6264e  5d                      POP RBP
00e6264f  c3                      RET
00e62650  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e62655  e886f760ff              CALL 0x00471de0
00e6265a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6265f  90                      NOP
00e62660  eb9e                    JMP 0x00e62600
