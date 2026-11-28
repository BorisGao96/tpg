// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).isNeedSafeReview
// function_id: FUNC-0xe1d740
// entry: 0xe1d740  body_end(excl): 0xe1df64
// instructions: 418

00e1d740  4c8da424d8feffff        LEA R12,[RSP + -0x128]
00e1d748  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e1d74c  0f86d5070000            JBE 0x00e1df27
00e1d752  55                      PUSH RBP
00e1d753  4889e5                  MOV RBP,RSP
00e1d756  4881eca0010000          SUB RSP,0x1a0
00e1d75d  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e1d765  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00e1d76d  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00e1d775  4889bc24c8010000        MOV qword ptr [RSP + 0x1c8],RDI
00e1d77d  4889b424d0010000        MOV qword ptr [RSP + 0x1d0],RSI
00e1d785  488d05d4102600          LEA RAX,[0x107e860]
00e1d78c  e8ef4b5fff              CALL 0x00412380
00e1d791  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e1d799  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e1d7a2  440f11bc24e8000000      MOVUPS xmmword ptr [RSP + 0xe8],XMM15
00e1d7ab  488d0dec4f2e00          LEA RCX,[0x110279e]
00e1d7b2  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e1d7ba  48c78424e000000013000000  MOV qword ptr [RSP + 0xe0],0x13
00e1d7c6  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e1d7ce  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e1d7d6  488b8c24d0010000        MOV RCX,qword ptr [RSP + 0x1d0]
00e1d7de  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00e1d7e6  488d9c24d8000000        LEA RBX,[RSP + 0xd8]
00e1d7ee  488d050b0e1d00          LEA RAX,[0xfee600]
00e1d7f5  e8c6225fff              CALL 0x0040fac0
00e1d7fa  4889c3                  MOV RBX,RAX
00e1d7fd  488d05fc0d1d00          LEA RAX,[0xfee600]
00e1d804  e8574470ff              CALL 0x00521c60
00e1d809  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e1d811  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e1d816  488d0543491300          LEA RAX,[0xf52160]
00e1d81d  0f1f00                  NOP dword ptr [RAX]
00e1d820  e85b4b5fff              CALL 0x00412380
00e1d825  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e1d82d  48c7400804000000        MOV qword ptr [RAX + 0x8],0x4
00e1d835  488d0d17cd2c00          LEA RCX,[0x10ea553]
00e1d83c  488908                  MOV qword ptr [RAX],RCX
00e1d83f  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e1d847  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e1d84c  31c0                    XOR EAX,EAX
00e1d84e  e8adbf63ff              CALL 0x00459800
00e1d853  e8c8245fff              CALL 0x0040fd20
00e1d858  488d0d61cc1100          LEA RCX,[0xf3a4c0]
00e1d85f  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e1d867  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e1d86b  833d6ebd470100          CMP dword ptr [0x022995e0],0x0
00e1d872  7410                    JZ 0x00e1d884
00e1d874  e8476465ff              CALL 0x00473cc0
00e1d879  498903                  MOV qword ptr [R11],RAX
00e1d87c  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e1d880  49897308                MOV qword ptr [R11 + 0x8],RSI
00e1d884  48894218                MOV qword ptr [RDX + 0x18],RAX
00e1d888  4889d0                  MOV RAX,RDX
00e1d88b  bb01000000              MOV EBX,0x1
00e1d890  4889d9                  MOV RCX,RBX
00e1d893  e828255fff              CALL 0x0040fdc0
00e1d898  4889c3                  MOV RBX,RAX
00e1d89b  488d05fead1000          LEA RAX,[0xf286a0]
00e1d8a2  e8b94370ff              CALL 0x00521c60
00e1d8a7  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e1d8af  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e1d8b4  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00e1d8b9  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e1d8c1  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00e1d8c9  e892d1efff              CALL 0x00d1aa60
00e1d8ce  bb0a000000              MOV EBX,0xa
00e1d8d3  e888f866ff              CALL 0x0048d160
00e1d8d8  488b157966ce00          MOV RDX,qword ptr [0x01b03f58]
00e1d8df  48899424f8000000        MOV qword ptr [RSP + 0xf8],RDX
00e1d8e7  0f10057266ce00          MOVUPS XMM0,xmmword ptr [0x01b03f60]
00e1d8ee  0f11842400010000        MOVUPS xmmword ptr [RSP + 0x100],XMM0
00e1d8f6  0f10057366ce00          MOVUPS XMM0,xmmword ptr [0x01b03f70]
00e1d8fd  0f11842410010000        MOVUPS xmmword ptr [RSP + 0x110],XMM0
00e1d905  0f10057466ce00          MOVUPS XMM0,xmmword ptr [0x01b03f80]
00e1d90c  0f11842420010000        MOVUPS xmmword ptr [RSP + 0x120],XMM0
00e1d914  0f10057566ce00          MOVUPS XMM0,xmmword ptr [0x01b03f90]
00e1d91b  0f11842430010000        MOVUPS xmmword ptr [RSP + 0x130],XMM0
00e1d923  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e1d92b  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00e1d933  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00e1d938  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e1d940  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e1d945  4889942418010000        MOV qword ptr [RSP + 0x118],RDX
00e1d94d  b905000000              MOV ECX,0x5
00e1d952  4889c7                  MOV RDI,RAX
00e1d955  4889de                  MOV RSI,RBX
00e1d958  31c0                    XOR EAX,EAX
00e1d95a  488d1d53192d00          LEA RBX,[0x10ef2b4]
00e1d961  e81abb63ff              CALL 0x00459480
00e1d966  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e1d96e  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e1d976  488d05238c2300          LEA RAX,[0x10565a0]
00e1d97d  488d9c24f8000000        LEA RBX,[RSP + 0xf8]
00e1d985  e836215fff              CALL 0x0040fac0
00e1d98a  4889c3                  MOV RBX,RAX
00e1d98d  488d050c8c2300          LEA RAX,[0x10565a0]
00e1d994  e8c74270ff              CALL 0x00521c60
00e1d999  0f1f8000000000          NOP dword ptr [RAX]
00e1d9a0  4885ff                  TEST RDI,RDI
00e1d9a3  0f84ac000000            JZ 0x00e1da55
00e1d9a9  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e1d9ad  4889f0                  MOV RAX,RSI
00e1d9b0  ffd1                    CALL RCX
00e1d9b2  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e1d9ba  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e1d9bf  488d055ae91200          LEA RAX,[0xf4c320]
00e1d9c6  e8b5495fff              CALL 0x00412380
00e1d9cb  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e1d9d3  488d0de6ca1100          LEA RCX,[0xf3a4c0]
00e1d9da  488908                  MOV qword ptr [RAX],RCX
00e1d9dd  488d153c66cd00          LEA RDX,[0x1af4020]
00e1d9e4  48895008                MOV qword ptr [RAX + 0x8],RDX
00e1d9e8  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e1d9ed  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e1d9f5  e826235fff              CALL 0x0040fd20
00e1d9fa  488d0dbfca1100          LEA RCX,[0xf3a4c0]
00e1da01  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e1da09  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e1da0d  833dccbb470100          CMP dword ptr [0x022995e0],0x0
00e1da14  7410                    JZ 0x00e1da26
00e1da16  e8a56265ff              CALL 0x00473cc0
00e1da1b  498903                  MOV qword ptr [R11],RAX
00e1da1e  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e1da22  4d894308                MOV qword ptr [R11 + 0x8],R8
00e1da26  48894218                MOV qword ptr [RDX + 0x18],RAX
00e1da2a  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e1da32  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00e1da3a  4889d1                  MOV RCX,RDX
00e1da3d  bf02000000              MOV EDI,0x2
00e1da42  4889fe                  MOV RSI,RDI
00e1da45  e856e4efff              CALL 0x00d1bea0
00e1da4a  31c0                    XOR EAX,EAX
00e1da4c  4881c4a0010000          ADD RSP,0x1a0
00e1da53  5d                      POP RBP
00e1da54  c3                      RET
00e1da55  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e1da5d  4c8b92e8000000          MOV R10,qword ptr [RDX + 0xe8]
00e1da64  488b92f0000000          MOV RDX,qword ptr [RDX + 0xf0]
00e1da6b  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00e1da6f  4889c7                  MOV RDI,RAX
00e1da72  4889de                  MOV RSI,RBX
00e1da75  4989c8                  MOV R8,RCX
00e1da78  4531c9                  XOR R9D,R9D
00e1da7b  4889d0                  MOV RAX,RDX
00e1da7e  488b9c24b8010000        MOV RBX,qword ptr [RSP + 0x1b8]
00e1da86  488b8c24c0010000        MOV RCX,qword ptr [RSP + 0x1c0]
00e1da8e  41ffd2                  CALL R10
00e1da91  4885ff                  TEST RDI,RDI
00e1da94  0f857a010000            JNZ 0x00e1dc14
00e1da9a  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e1da9f  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e1daa4  488d3d757b0f00          LEA RDI,[0xf15620]
00e1daab  488bb424d0000000        MOV RSI,qword ptr [RSP + 0xd0]
00e1dab3  e848d96fff              CALL 0x0051b400
00e1dab8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e1dac0  4885c0                  TEST RAX,RAX
00e1dac3  0f85b1000000            JNZ 0x00e1db7a
00e1dac9  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e1dad1  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e1dad6  0f8443010000            JZ 0x00e1dc1f
00e1dadc  488d05bd561e00          LEA RAX,[0x10031a0]
00e1dae3  e898485fff              CALL 0x00412380
00e1dae8  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e1daf0  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e1daf5  0f8621040000            JBE 0x00e1df1c
00e1dafb  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e1db03  488b11                  MOV RDX,qword ptr [RCX]
00e1db06  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e1db0a  4d85c0                  TEST R8,R8
00e1db0d  7462                    JZ 0x00e1db71
00e1db0f  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e1db13  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e1db17  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1db20  4181f9b8cd7807          CMP R9D,0x778cdb8
00e1db27  742c                    JZ 0x00e1db55
00e1db29  4181f976de990d          CMP R9D,0xd99de76
00e1db30  753f                    JNZ 0x00e1db71
00e1db32  4c8d0da7c41000          LEA R9,[0xf29fe0]
00e1db39  4d39c8                  CMP R8,R9
00e1db3c  7533                    JNZ 0x00e1db71
00e1db3e  4c8b02                  MOV R8,qword ptr [RDX]
00e1db41  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1db45  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e1db4a  31c9                    XOR ECX,ECX
00e1db4c  31db                    XOR EBX,EBX
00e1db4e  31f6                    XOR ESI,ESI
00e1db50  e9f3010000              JMP 0x00e1dd48
00e1db55  488d3564c91100          LEA RSI,[0xf3a4c0]
00e1db5c  0f1f4000                NOP dword ptr [RAX]
00e1db60  4939f0                  CMP R8,RSI
00e1db63  750c                    JNZ 0x00e1db71
00e1db65  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e1db69  488b12                  MOV RDX,qword ptr [RDX]
00e1db6c  e9b9000000              JMP 0x00e1dc2a
00e1db71  31ff                    XOR EDI,EDI
00e1db73  31d2                    XOR EDX,EDX
00e1db75  e9b0000000              JMP 0x00e1dc2a
00e1db7a  488d059fe71200          LEA RAX,[0xf4c320]
00e1db81  e8fa475fff              CALL 0x00412380
00e1db86  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e1db8e  488d0d2bc91100          LEA RCX,[0xf3a4c0]
00e1db95  488908                  MOV qword ptr [RAX],RCX
00e1db98  488d15f13fcd00          LEA RDX,[0x1af1b90]
00e1db9f  48895008                MOV qword ptr [RAX + 0x8],RDX
00e1dba3  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e1dba8  31c0                    XOR EAX,EAX
00e1dbaa  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e1dbaf  e84cbc63ff              CALL 0x00459800
00e1dbb4  e867215fff              CALL 0x0040fd20
00e1dbb9  488d0d00c91100          LEA RCX,[0xf3a4c0]
00e1dbc0  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00e1dbc8  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e1dbcc  833d0dba470100          CMP dword ptr [0x022995e0],0x0
00e1dbd3  7410                    JZ 0x00e1dbe5
00e1dbd5  e8e66065ff              CALL 0x00473cc0
00e1dbda  498903                  MOV qword ptr [R11],RAX
00e1dbdd  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e1dbe1  4d894308                MOV qword ptr [R11 + 0x8],R8
00e1dbe5  48894218                MOV qword ptr [RDX + 0x18],RAX
00e1dbe9  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e1dbf1  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00e1dbf9  4889d1                  MOV RCX,RDX
00e1dbfc  bf02000000              MOV EDI,0x2
00e1dc01  4889fe                  MOV RSI,RDI
00e1dc04  e897e2efff              CALL 0x00d1bea0
00e1dc09  31c0                    XOR EAX,EAX
00e1dc0b  4881c4a0010000          ADD RSP,0x1a0
00e1dc12  5d                      POP RBP
00e1dc13  c3                      RET
00e1dc14  31c0                    XOR EAX,EAX
00e1dc16  4881c4a0010000          ADD RSP,0x1a0
00e1dc1d  5d                      POP RBP
00e1dc1e  c3                      RET
00e1dc1f  31c0                    XOR EAX,EAX
00e1dc21  4881c4a0010000          ADD RSP,0x1a0
00e1dc28  5d                      POP RBP
00e1dc29  c3                      RET
00e1dc2a  31c0                    XOR EAX,EAX
00e1dc2c  4889d3                  MOV RBX,RDX
00e1dc2f  4889f9                  MOV RCX,RDI
00e1dc32  e889bd63ff              CALL 0x004599c0
00e1dc37  488d3d82ef1000          LEA RDI,[0xf2cbc0]
00e1dc3e  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e1dc46  e8b5d76fff              CALL 0x0051b400
00e1dc4b  4885c0                  TEST RAX,RAX
00e1dc4e  7555                    JNZ 0x00e1dca5
00e1dc50  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e1dc58  4883790809              CMP qword ptr [RCX + 0x8],0x9
00e1dc5d  75c0                    JNZ 0x00e1dc1f
00e1dc5f  488b11                  MOV RDX,qword ptr [RCX]
00e1dc62  48bb53656e7369746976    MOV RBX,0x76697469736e6553
00e1dc6c  48391a                  CMP qword ptr [RDX],RBX
00e1dc6f  75ae                    JNZ 0x00e1dc1f
00e1dc71  807a0865                CMP byte ptr [RDX + 0x8],0x65
00e1dc75  75a8                    JNZ 0x00e1dc1f
00e1dc77  4883791809              CMP qword ptr [RCX + 0x18],0x9
00e1dc7c  75a1                    JNZ 0x00e1dc1f
00e1dc7e  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00e1dc82  48ba44616e6765726f75    MOV RDX,0x756f7265676e6144
00e1dc8c  483911                  CMP qword ptr [RCX],RDX
00e1dc8f  758e                    JNZ 0x00e1dc1f
00e1dc91  80790873                CMP byte ptr [RCX + 0x8],0x73
00e1dc95  7588                    JNZ 0x00e1dc1f
00e1dc97  b801000000              MOV EAX,0x1
00e1dc9c  4881c4a0010000          ADD RSP,0x1a0
00e1dca3  5d                      POP RBP
00e1dca4  c3                      RET
00e1dca5  488d0574e61200          LEA RAX,[0xf4c320]
00e1dcac  e8cf465fff              CALL 0x00412380
00e1dcb1  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e1dcb9  488d0d00c81100          LEA RCX,[0xf3a4c0]
00e1dcc0  488908                  MOV qword ptr [RAX],RCX
00e1dcc3  488d15d63ecd00          LEA RDX,[0x1af1ba0]
00e1dcca  48895008                MOV qword ptr [RAX + 0x8],RDX
00e1dcce  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e1dcd3  31c0                    XOR EAX,EAX
00e1dcd5  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e1dcda  e821bb63ff              CALL 0x00459800
00e1dcdf  90                      NOP
00e1dce0  e83b205fff              CALL 0x0040fd20
00e1dce5  488d0dd4c71100          LEA RCX,[0xf3a4c0]
00e1dcec  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e1dcf4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e1dcf8  833de1b8470100          CMP dword ptr [0x022995e0],0x0
00e1dcff  90                      NOP
00e1dd00  7410                    JZ 0x00e1dd12
00e1dd02  e8b95f65ff              CALL 0x00473cc0
00e1dd07  498903                  MOV qword ptr [R11],RAX
00e1dd0a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e1dd0e  4d894308                MOV qword ptr [R11 + 0x8],R8
00e1dd12  48894218                MOV qword ptr [RDX + 0x18],RAX
00e1dd16  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e1dd1e  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00e1dd26  4889d1                  MOV RCX,RDX
00e1dd29  bf02000000              MOV EDI,0x2
00e1dd2e  4889fe                  MOV RSI,RDI
00e1dd31  e86ae1efff              CALL 0x00d1bea0
00e1dd36  31c0                    XOR EAX,EAX
00e1dd38  4881c4a0010000          ADD RSP,0x1a0
00e1dd3f  5d                      POP RBP
00e1dd40  c3                      RET
00e1dd41  4983c010                ADD R8,0x10
00e1dd45  48ffc1                  INC RCX
00e1dd48  4839d1                  CMP RCX,RDX
00e1dd4b  0f8d01010000            JGE 0x00e1de52
00e1dd51  4d8b08                  MOV R9,qword ptr [R8]
00e1dd54  4d85c9                  TEST R9,R9
00e1dd57  0f84e9000000            JZ 0x00e1de46
00e1dd5d  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e1dd62  4c89842498000000        MOV qword ptr [RSP + 0x98],R8
00e1dd6a  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e1dd6e  4d8b5808                MOV R11,qword ptr [R8 + 0x8]
00e1dd72  4181fab8cd7807          CMP R10D,0x778cdb8
00e1dd79  7558                    JNZ 0x00e1ddd3
00e1dd7b  4c8d153ec71100          LEA R10,[0xf3a4c0]
00e1dd82  4d39d1                  CMP R9,R10
00e1dd85  7540                    JNZ 0x00e1ddc7
00e1dd87  498b3b                  MOV RDI,qword ptr [R11]
00e1dd8a  498b5308                MOV RDX,qword ptr [R11 + 0x8]
00e1dd8e  31c0                    XOR EAX,EAX
00e1dd90  4889d9                  MOV RCX,RBX
00e1dd93  4889f3                  MOV RBX,RSI
00e1dd96  4889d6                  MOV RSI,RDX
00e1dd99  e8e2b663ff              CALL 0x00459480
00e1dd9e  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e1dda3  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e1dda8  4c8b842498000000        MOV R8,qword ptr [RSP + 0x98]
00e1ddb0  4c8d1549ea1600          LEA R10,[0xf8c800]
00e1ddb7  4889c6                  MOV RSI,RAX
00e1ddba  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e1ddc2  e97affffff              JMP 0x00e1dd41
00e1ddc7  4c8d1532ea1600          LEA R10,[0xf8c800]
00e1ddce  e96effffff              JMP 0x00e1dd41
00e1ddd3  4181faa495a138          CMP R10D,0x38a195a4
00e1ddda  755e                    JNZ 0x00e1de3a
00e1dddc  4c8d151dea1600          LEA R10,[0xf8c800]
00e1dde3  4d39d1                  CMP R9,R10
00e1dde6  0f8555ffffff            JNZ 0x00e1dd41
00e1ddec  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e1ddf1  4889b42490000000        MOV qword ptr [RSP + 0x90],RSI
00e1ddf9  488dbc2440010000        LEA RDI,[RSP + 0x140]
00e1de01  488d7fe0                LEA RDI,[RDI + -0x20]
00e1de05  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1de0a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1de0f  e8776565ff              CALL 0x0047438b
00e1de14  488b6d00                MOV RBP,qword ptr [RBP]
00e1de18  4c89d0                  MOV RAX,R10
00e1de1b  4c89db                  MOV RBX,R11
00e1de1e  488d8c2440010000        LEA RCX,[RSP + 0x140]
00e1de26  e895635fff              CALL 0x004141c0
00e1de2b  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e1de30  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e1de38  eb4a                    JMP 0x00e1de84
00e1de3a  4c8d15bfe91600          LEA R10,[0xf8c800]
00e1de41  e9fbfeffff              JMP 0x00e1dd41
00e1de46  4c8d15b3e91600          LEA R10,[0xf8c800]
00e1de4d  e9effeffff              JMP 0x00e1dd41
00e1de52  4889df                  MOV RDI,RBX
00e1de55  4889f2                  MOV RDX,RSI
00e1de58  e9cdfdffff              JMP 0x00e1dc2a
00e1de5d  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e1de62  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e1de6a  488d842440010000        LEA RAX,[RSP + 0x140]
00e1de72  e8e9655fff              CALL 0x00414460
00e1de77  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e1de7c  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e1de84  4883bc244001000000      CMP qword ptr [RSP + 0x140],0x0
00e1de8d  7461                    JZ 0x00e1def0
00e1de8f  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e1de97  4c8b02                  MOV R8,qword ptr [RDX]
00e1de9a  4d85c0                  TEST R8,R8
00e1de9d  7446                    JZ 0x00e1dee5
00e1de9f  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e1dea7  7526                    JNZ 0x00e1decf
00e1dea9  4c8d0d10c61100          LEA R9,[0xf3a4c0]
00e1deb0  4d39c8                  CMP R8,R9
00e1deb3  7521                    JNZ 0x00e1ded6
00e1deb5  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1deb9  488b3a                  MOV RDI,qword ptr [RDX]
00e1debc  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e1dec0  4889cb                  MOV RBX,RCX
00e1dec3  4889c1                  MOV RCX,RAX
00e1dec6  31c0                    XOR EAX,EAX
00e1dec8  e8b3b563ff              CALL 0x00459480
00e1decd  eb8e                    JMP 0x00e1de5d
00e1decf  4c8d0deac51100          LEA R9,[0xf3a4c0]
00e1ded6  4889c3                  MOV RBX,RAX
00e1ded9  4889c8                  MOV RAX,RCX
00e1dedc  0f1f4000                NOP dword ptr [RAX]
00e1dee0  e978ffffff              JMP 0x00e1de5d
00e1dee5  4889c3                  MOV RBX,RAX
00e1dee8  4889c8                  MOV RAX,RCX
00e1deeb  e96dffffff              JMP 0x00e1de5d
00e1def0  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e1def5  4c8b842498000000        MOV R8,qword ptr [RSP + 0x98]
00e1defd  4c8d15fce81600          LEA R10,[0xf8c800]
00e1df04  4889c3                  MOV RBX,RAX
00e1df07  4889ce                  MOV RSI,RCX
00e1df0a  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e1df12  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e1df17  e925feffff              JMP 0x00e1dd41
00e1df1c  31c0                    XOR EAX,EAX
00e1df1e  4889c1                  MOV RCX,RAX
00e1df21  e83a6165ff              CALL 0x00474060
00e1df27  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e1df2c  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e1df31  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e1df36  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e1df3b  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e1df40  e89b3e65ff              CALL 0x00471de0
00e1df45  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e1df4a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e1df4f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e1df54  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e1df59  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e1df5e  6690                    NOP
00e1df60  e9dbf7ffff              JMP 0x00e1d740
