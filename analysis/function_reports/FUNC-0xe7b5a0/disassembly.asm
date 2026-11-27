// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.checkParamRangeForImagesSR
// function_id: FUNC-0xe7b5a0
// entry: 0xe7b5a0  body_end(excl): 0xe7b7d9
// instructions: 113

00e7b5a0  4c8da424c8feffff        LEA R12,[RSP + -0x138]
00e7b5a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7b5ac  0f861e020000            JBE 0x00e7b7d0
00e7b5b2  55                      PUSH RBP
00e7b5b3  4889e5                  MOV RBP,RSP
00e7b5b6  4881ecb0010000          SUB RSP,0x1b0
00e7b5bd  488b9424e8010000        MOV RDX,qword ptr [RSP + 0x1e8]
00e7b5c5  4885d2                  TEST RDX,RDX
00e7b5c8  743a                    JZ 0x00e7b604
00e7b5ca  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e7b5ce  f20f100da258c700        MOVSD XMM1,qword ptr [0x01af0e78]
00e7b5d6  660f2ec8                UCOMISD XMM1,XMM0
00e7b5da  770e                    JA 0x00e7b5ea
00e7b5dc  f20f100d4c59c700        MOVSD XMM1,qword ptr [0x01af0f30]
00e7b5e4  660f2ec1                UCOMISD XMM0,XMM1
00e7b5e8  761a                    JBE 0x00e7b604
00e7b5ea  b801000000              MOV EAX,0x1
00e7b5ef  488d1db6d22800          LEA RBX,[0x11088ac]
00e7b5f6  b918000000              MOV ECX,0x18
00e7b5fb  4881c4b0010000          ADD RSP,0x1b0
00e7b602  5d                      POP RBP
00e7b603  c3                      RET
00e7b604  4883bc24f801000000      CMP qword ptr [RSP + 0x1f8],0x0
00e7b60d  0f849e000000            JZ 0x00e7b6b1
00e7b613  440f117c2450            MOVUPS xmmword ptr [RSP + 0x50],XMM15
00e7b619  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00e7b61f  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00e7b625  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e7b62e  488dbc2420010000        LEA RDI,[RSP + 0x120]
00e7b636  488d7fd0                LEA RDI,[RDI + -0x30]
00e7b63a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e7b640  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7b645  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7b64a  e82a8d5fff              CALL 0x00474379
00e7b64f  488b6d00                MOV RBP,qword ptr [RBP]
00e7b653  488d842418010000        LEA RAX,[RSP + 0x118]
00e7b65b  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e7b660  e89bef5dff              CALL 0x0045a600
00e7b665  8944245c                MOV dword ptr [RSP + 0x5c],EAX
00e7b669  488d05300e1100          LEA RAX,[0xf8c4a0]
00e7b670  488d5c2450              LEA RBX,[RSP + 0x50]
00e7b675  488d0dae6e2700          LEA RCX,[0x10f252a]
00e7b67c  bf06000000              MOV EDI,0x6
00e7b681  e8dac759ff              CALL 0x00417e60
00e7b686  c60001                  MOV byte ptr [RAX],0x1
00e7b689  488b8424f8010000        MOV RAX,qword ptr [RSP + 0x1f8]
00e7b691  488b08                  MOV RCX,qword ptr [RAX]
00e7b694  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7b698  488d05010e1100          LEA RAX,[0xf8c4a0]
00e7b69f  488d5c2450              LEA RBX,[RSP + 0x50]
00e7b6a4  e8d7c359ff              CALL 0x00417a80
00e7b6a9  84db                    TEST BL,BL
00e7b6ab  0f8405010000            JZ 0x00e7b7b6
00e7b6b1  4883bc240802000000      CMP qword ptr [RSP + 0x208],0x0
00e7b6ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e7b6c0  0f84c7000000            JZ 0x00e7b78d
00e7b6c6  440f117c2420            MOVUPS xmmword ptr [RSP + 0x20],XMM15
00e7b6cc  440f117c2430            MOVUPS xmmword ptr [RSP + 0x30],XMM15
00e7b6d2  440f117c2440            MOVUPS xmmword ptr [RSP + 0x40],XMM15
00e7b6d8  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00e7b6e1  488dbc2488000000        LEA RDI,[RSP + 0x88]
00e7b6e9  488d7fd0                LEA RDI,[RDI + -0x30]
00e7b6ed  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7b6f6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7b6ff  90                      NOP
00e7b700  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7b705  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7b70a  e86a8c5fff              CALL 0x00474379
00e7b70f  488b6d00                MOV RBP,qword ptr [RBP]
00e7b713  488d842480000000        LEA RAX,[RSP + 0x80]
00e7b71b  4889442430              MOV qword ptr [RSP + 0x30],RAX
00e7b720  e8dbee5dff              CALL 0x0045a600
00e7b725  8944242c                MOV dword ptr [RSP + 0x2c],EAX
00e7b729  488d05700d1100          LEA RAX,[0xf8c4a0]
00e7b730  488d5c2420              LEA RBX,[RSP + 0x20]
00e7b735  488d0d639f2700          LEA RCX,[0x10f569f]
00e7b73c  bf08000000              MOV EDI,0x8
00e7b741  e81ac759ff              CALL 0x00417e60
00e7b746  c60001                  MOV byte ptr [RAX],0x1
00e7b749  488d05500d1100          LEA RAX,[0xf8c4a0]
00e7b750  488d5c2420              LEA RBX,[RSP + 0x20]
00e7b755  488d0d84372700          LEA RCX,[0x10eeee0]
00e7b75c  bf05000000              MOV EDI,0x5
00e7b761  e8fac659ff              CALL 0x00417e60
00e7b766  c60001                  MOV byte ptr [RAX],0x1
00e7b769  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00e7b771  488b08                  MOV RCX,qword ptr [RAX]
00e7b774  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7b778  488d05210d1100          LEA RAX,[0xf8c4a0]
00e7b77f  488d5c2420              LEA RBX,[RSP + 0x20]
00e7b784  e8f7c259ff              CALL 0x00417a80
00e7b789  84db                    TEST BL,BL
00e7b78b  740f                    JZ 0x00e7b79c
00e7b78d  31c0                    XOR EAX,EAX
00e7b78f  31db                    XOR EBX,EBX
00e7b791  31c9                    XOR ECX,ECX
00e7b793  4881c4b0010000          ADD RSP,0x1b0
00e7b79a  5d                      POP RBP
00e7b79b  c3                      RET
00e7b79c  b801000000              MOV EAX,0x1
00e7b7a1  488d1db1522800          LEA RBX,[0x1100a59]
00e7b7a8  b912000000              MOV ECX,0x12
00e7b7ad  4881c4b0010000          ADD RSP,0x1b0
00e7b7b4  5d                      POP RBP
00e7b7b5  c3                      RET
00e7b7b6  b801000000              MOV EAX,0x1
00e7b7bb  488d1d6ea52800          LEA RBX,[0x1105d30]
00e7b7c2  b916000000              MOV ECX,0x16
00e7b7c7  4881c4b0010000          ADD RSP,0x1b0
00e7b7ce  5d                      POP RBP
00e7b7cf  c3                      RET
00e7b7d0  e80b665fff              CALL 0x00471de0
00e7b7d5  e9c6fdffff              JMP 0x00e7b5a0
