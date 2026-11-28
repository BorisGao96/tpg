// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).InitProxyParam
// function_id: FUNC-0xe5b7e0
// entry: 0xe5b7e0  body_end(excl): 0xe5b884
// instructions: 38

00e5b7e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e5b7e4  0f8690000000            JBE 0x00e5b87a
00e5b7ea  55                      PUSH RBP
00e5b7eb  4889e5                  MOV RBP,RSP
00e5b7ee  4883ec28                SUB RSP,0x28
00e5b7f2  e8e9755bff              CALL 0x00412de0
00e5b7f7  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e5b7fc  4889c3                  MOV RBX,RAX
00e5b7ff  488d0dc3662a00          LEA RCX,[0x1101ec9]
00e5b806  bf13000000              MOV EDI,0x13
00e5b80b  488d054e0a1300          LEA RAX,[0xf8c260]
00e5b812  e849c65bff              CALL 0x00417e60
00e5b817  48c7400813000000        MOV qword ptr [RAX + 0x8],0x13
00e5b81f  833dbadd430100          CMP dword ptr [0x022995e0],0x0
00e5b826  740b                    JZ 0x00e5b833
00e5b828  488b08                  MOV RCX,qword ptr [RAX]
00e5b82b  e8708461ff              CALL 0x00473ca0
00e5b830  49890b                  MOV qword ptr [R11],RCX
00e5b833  488d0da2662a00          LEA RCX,[0x1101edc]
00e5b83a  488908                  MOV qword ptr [RAX],RCX
00e5b83d  488d059ccd1700          LEA RAX,[0xfd85e0]
00e5b844  e8376b5bff              CALL 0x00412380
00e5b849  488d0d50000000          LEA RCX,[0xe5b8a0]
00e5b850  488908                  MOV qword ptr [RAX],RCX
00e5b853  833d86dd430100          CMP dword ptr [0x022995e0],0x0
00e5b85a  7507                    JNZ 0x00e5b863
00e5b85c  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5b861  eb0d                    JMP 0x00e5b870
00e5b863  e8388461ff              CALL 0x00473ca0
00e5b868  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5b86d  49890b                  MOV qword ptr [R11],RCX
00e5b870  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5b874  4883c428                ADD RSP,0x28
00e5b878  5d                      POP RBP
00e5b879  c3                      RET
00e5b87a  e8616561ff              CALL 0x00471de0
00e5b87f  90                      NOP
00e5b880  e95bffffff              JMP 0x00e5b7e0
