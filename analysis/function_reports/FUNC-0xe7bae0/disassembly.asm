// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.checkParamRangeForImagesSimpleDraw
// function_id: FUNC-0xe7bae0
// entry: 0xe7bae0  body_end(excl): 0xe7bd79
// instructions: 137

00e7bae0  4c8da424c8feffff        LEA R12,[RSP + -0x138]
00e7bae8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7baec  0f867e020000            JBE 0x00e7bd70
00e7baf2  55                      PUSH RBP
00e7baf3  4889e5                  MOV RBP,RSP
00e7baf6  4881ecb0010000          SUB RSP,0x1b0
00e7bafd  440f117c2450            MOVUPS xmmword ptr [RSP + 0x50],XMM15
00e7bb03  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00e7bb09  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00e7bb0f  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e7bb18  488dbc2420010000        LEA RDI,[RSP + 0x120]
00e7bb20  488d7fd0                LEA RDI,[RDI + -0x30]
00e7bb24  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7bb29  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7bb2e  e846885fff              CALL 0x00474379
00e7bb33  488b6d00                MOV RBP,qword ptr [RBP]
00e7bb37  488d842418010000        LEA RAX,[RSP + 0x118]
00e7bb3f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e7bb44  e8b7ea5dff              CALL 0x0045a600
00e7bb49  8944245c                MOV dword ptr [RSP + 0x5c],EAX
00e7bb4d  488d054c091100          LEA RAX,[0xf8c4a0]
00e7bb54  488d5c2450              LEA RBX,[RSP + 0x50]
00e7bb59  488d0d17332700          LEA RCX,[0x10eee77]
00e7bb60  bf05000000              MOV EDI,0x5
00e7bb65  e8f6c259ff              CALL 0x00417e60
00e7bb6a  c60001                  MOV byte ptr [RAX],0x1
00e7bb6d  488d052c091100          LEA RAX,[0xf8c4a0]
00e7bb74  488d5c2450              LEA RBX,[RSP + 0x50]
00e7bb79  488d0ddfe92600          LEA RCX,[0x10ea55f]
00e7bb80  bf04000000              MOV EDI,0x4
00e7bb85  e8d6c259ff              CALL 0x00417e60
00e7bb8a  c60001                  MOV byte ptr [RAX],0x1
00e7bb8d  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00e7bb95  488bbc24f0010000        MOV RDI,qword ptr [RSP + 0x1f0]
00e7bb9d  488d05fc081100          LEA RAX,[0xf8c4a0]
00e7bba4  488d5c2450              LEA RBX,[RSP + 0x50]
00e7bba9  e8d2be59ff              CALL 0x00417a80
00e7bbae  84db                    TEST BL,BL
00e7bbb0  0f84a0010000            JZ 0x00e7bd56
00e7bbb6  4883bc24f001000004      CMP qword ptr [RSP + 0x1f0],0x4
00e7bbbf  90                      NOP
00e7bbc0  7557                    JNZ 0x00e7bc19
00e7bbc2  488b9424e8010000        MOV RDX,qword ptr [RSP + 0x1e8]
00e7bbca  813a74657874            CMP dword ptr [RDX],0x74786574
00e7bbd0  7547                    JNZ 0x00e7bc19
00e7bbd2  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e7bbda  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e7bbde  6690                    NOP
00e7bbe0  4885db                  TEST RBX,RBX
00e7bbe3  7507                    JNZ 0x00e7bbec
00e7bbe5  b901000000              MOV ECX,0x1
00e7bbea  eb0f                    JMP 0x00e7bbfb
00e7bbec  488b02                  MOV RAX,qword ptr [RDX]
00e7bbef  e82cd35eff              CALL 0x00468f20
00e7bbf4  4883f832                CMP RAX,0x32
00e7bbf8  0f9fc1                  SETG CL
00e7bbfb  84c9                    TEST CL,CL
00e7bbfd  741a                    JZ 0x00e7bc19
00e7bbff  b801000000              MOV EAX,0x1
00e7bc04  488d1d3d962a00          LEA RBX,[0x1125248]
00e7bc0b  b92d000000              MOV ECX,0x2d
00e7bc10  4881c4b0010000          ADD RSP,0x1b0
00e7bc17  5d                      POP RBP
00e7bc18  c3                      RET
00e7bc19  4883bc24f001000005      CMP qword ptr [RSP + 0x1f0],0x5
00e7bc22  753f                    JNZ 0x00e7bc63
00e7bc24  488b9424e8010000        MOV RDX,qword ptr [RSP + 0x1e8]
00e7bc2c  813a696d6167            CMP dword ptr [RDX],0x67616d69
00e7bc32  752f                    JNZ 0x00e7bc63
00e7bc34  807a0465                CMP byte ptr [RDX + 0x4],0x65
00e7bc38  7529                    JNZ 0x00e7bc63
00e7bc3a  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00e7bc42  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e7bc47  751a                    JNZ 0x00e7bc63
00e7bc49  b801000000              MOV EAX,0x1
00e7bc4e  488d1d38262a00          LEA RBX,[0x111e28d]
00e7bc55  b927000000              MOV ECX,0x27
00e7bc5a  4881c4b0010000          ADD RSP,0x1b0
00e7bc61  5d                      POP RBP
00e7bc62  c3                      RET
00e7bc63  4883bc240802000000      CMP qword ptr [RSP + 0x208],0x0
00e7bc6c  0f84bb000000            JZ 0x00e7bd2d
00e7bc72  440f117c2420            MOVUPS xmmword ptr [RSP + 0x20],XMM15
00e7bc78  440f117c2430            MOVUPS xmmword ptr [RSP + 0x30],XMM15
00e7bc7e  440f117c2440            MOVUPS xmmword ptr [RSP + 0x40],XMM15
00e7bc84  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00e7bc8d  488dbc2488000000        LEA RDI,[RSP + 0x88]
00e7bc95  488d7fd0                LEA RDI,[RDI + -0x30]
00e7bc99  0f1f8000000000          NOP dword ptr [RAX]
00e7bca0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7bca5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7bcaa  e8ca865fff              CALL 0x00474379
00e7bcaf  488b6d00                MOV RBP,qword ptr [RBP]
00e7bcb3  488d842480000000        LEA RAX,[RSP + 0x80]
00e7bcbb  4889442430              MOV qword ptr [RSP + 0x30],RAX
00e7bcc0  e83be95dff              CALL 0x0045a600
00e7bcc5  8944242c                MOV dword ptr [RSP + 0x2c],EAX
00e7bcc9  488d05d0071100          LEA RAX,[0xf8c4a0]
00e7bcd0  488d5c2420              LEA RBX,[RSP + 0x20]
00e7bcd5  488d0dc3992700          LEA RCX,[0x10f569f]
00e7bcdc  bf08000000              MOV EDI,0x8
00e7bce1  e87ac159ff              CALL 0x00417e60
00e7bce6  c60001                  MOV byte ptr [RAX],0x1
00e7bce9  488d05b0071100          LEA RAX,[0xf8c4a0]
00e7bcf0  488d5c2420              LEA RBX,[RSP + 0x20]
00e7bcf5  488d0de4312700          LEA RCX,[0x10eeee0]
00e7bcfc  bf05000000              MOV EDI,0x5
00e7bd01  e85ac159ff              CALL 0x00417e60
00e7bd06  c60001                  MOV byte ptr [RAX],0x1
00e7bd09  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00e7bd11  488b08                  MOV RCX,qword ptr [RAX]
00e7bd14  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7bd18  488d0581071100          LEA RAX,[0xf8c4a0]
00e7bd1f  488d5c2420              LEA RBX,[RSP + 0x20]
00e7bd24  e857bd59ff              CALL 0x00417a80
00e7bd29  84db                    TEST BL,BL
00e7bd2b  740f                    JZ 0x00e7bd3c
00e7bd2d  31c0                    XOR EAX,EAX
00e7bd2f  31db                    XOR EBX,EBX
00e7bd31  31c9                    XOR ECX,ECX
00e7bd33  4881c4b0010000          ADD RSP,0x1b0
00e7bd3a  5d                      POP RBP
00e7bd3b  c3                      RET
00e7bd3c  b801000000              MOV EAX,0x1
00e7bd41  488d1d114d2800          LEA RBX,[0x1100a59]
00e7bd48  b912000000              MOV ECX,0x12
00e7bd4d  4881c4b0010000          ADD RSP,0x1b0
00e7bd54  5d                      POP RBP
00e7bd55  c3                      RET
00e7bd56  b801000000              MOV EAX,0x1
00e7bd5b  488d1dce9f2800          LEA RBX,[0x1105d30]
00e7bd62  b916000000              MOV ECX,0x16
00e7bd67  4881c4b0010000          ADD RSP,0x1b0
00e7bd6e  5d                      POP RBP
00e7bd6f  c3                      RET
00e7bd70  e86b605fff              CALL 0x00471de0
00e7bd75  e966fdffff              JMP 0x00e7bae0
