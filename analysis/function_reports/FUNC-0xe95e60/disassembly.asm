// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByWebSearch.func3
// function_id: FUNC-0xe95e60
// entry: 0xe95e60  body_end(excl): 0xe960aa
// instructions: 105

00e95e60  4c8da42488feffff        LEA R12,[RSP + -0x178]
00e95e68  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e95e6c  0f862f020000            JBE 0x00e960a1
00e95e72  55                      PUSH RBP
00e95e73  4889e5                  MOV RBP,RSP
00e95e76  4881ecf0010000          SUB RSP,0x1f0
00e95e7d  66440fd6bc24e8010000    MOVQ qword ptr [RSP + 0x1e8],XMM15
00e95e87  c684248701000000        MOV byte ptr [RSP + 0x187],0x0
00e95e8f  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e95e93  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e95e9b  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e95e9f  48898c24d8010000        MOV qword ptr [RSP + 0x1d8],RCX
00e95ea7  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00e95eab  48899c2490010000        MOV qword ptr [RSP + 0x190],RBX
00e95eb3  488b7228                MOV RSI,qword ptr [RDX + 0x28]
00e95eb7  4889b424c8010000        MOV qword ptr [RSP + 0x1c8],RSI
00e95ebf  488b7a40                MOV RDI,qword ptr [RDX + 0x40]
00e95ec3  4889bc24e0010000        MOV qword ptr [RSP + 0x1e0],RDI
00e95ecb  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e95ecf  4c898424b8010000        MOV qword ptr [RSP + 0x1b8],R8
00e95ed7  4c8b4a30                MOV R9,qword ptr [RDX + 0x30]
00e95edb  4c898c24b0010000        MOV qword ptr [RSP + 0x1b0],R9
00e95ee3  4c8b5238                MOV R10,qword ptr [RDX + 0x38]
00e95ee7  4c89942488010000        MOV qword ptr [RSP + 0x188],R10
00e95eef  488b5248                MOV RDX,qword ptr [RDX + 0x48]
00e95ef3  48899424c0010000        MOV qword ptr [RSP + 0x1c0],RDX
00e95efb  4c8d1da69db200          LEA R11,[0x19bfca8]
00e95f02  4c899c24e8010000        MOV qword ptr [RSP + 0x1e8],R11
00e95f0a  c684248701000001        MOV byte ptr [RSP + 0x187],0x1
00e95f12  e8e92364ff              CALL 0x004d8300
00e95f17  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e95f1f  48899c2498010000        MOV qword ptr [RSP + 0x198],RBX
00e95f27  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00e95f2f  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e95f37  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00e95f3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e95f40  4885d2                  TEST RDX,RDX
00e95f43  7409                    JZ 0x00e95f4e
00e95f45  803a00                  CMP byte ptr [RDX],0x0
00e95f48  0f8484000000            JZ 0x00e95fd2
00e95f4e  488bb424e0010000        MOV RSI,qword ptr [RSP + 0x1e0]
00e95f56  488b16                  MOV RDX,qword ptr [RSI]
00e95f59  48891424                MOV qword ptr [RSP],RDX
00e95f5d  4883c608                ADD RSI,0x8
00e95f61  488d7c2408              LEA RDI,[RSP + 0x8]
00e95f66  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e95f6b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e95f70  e8a5e65dff              CALL 0x0047461a
00e95f75  488b6d00                MOV RBP,qword ptr [RBP]
00e95f79  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e95f81  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00e95f89  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e95f91  488bbc24b0010000        MOV RDI,qword ptr [RSP + 0x1b0]
00e95f99  488bb42488010000        MOV RSI,qword ptr [RSP + 0x188]
00e95fa1  e8ba5a0000              CALL 0x00e9ba60
00e95fa6  488b9424d8010000        MOV RDX,qword ptr [RSP + 0x1d8]
00e95fae  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e95fb2  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e95fb6  833d2336400100          CMP dword ptr [0x022995e0],0x0
00e95fbd  7410                    JZ 0x00e95fcf
00e95fbf  90                      NOP
00e95fc0  e8fbdc5dff              CALL 0x00473cc0
00e95fc5  498903                  MOV qword ptr [R11],RAX
00e95fc8  488b0a                  MOV RCX,qword ptr [RDX]
00e95fcb  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e95fcf  488902                  MOV qword ptr [RDX],RAX
00e95fd2  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e95fda  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e95fe2  e8d914e8ff              CALL 0x00d174c0
00e95fe7  84c0                    TEST AL,AL
00e95fe9  757d                    JNZ 0x00e96068
00e95feb  e8102364ff              CALL 0x004d8300
00e95ff0  488bbc24a0010000        MOV RDI,qword ptr [RSP + 0x1a0]
00e95ff8  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e96000  4c8b8424d0010000        MOV R8,qword ptr [RSP + 0x1d0]
00e96008  e8331c64ff              CALL 0x004d7c40
00e9600d  4889c1                  MOV RCX,RAX
00e96010  48c1f83f                SAR RAX,0x3f
00e96014  4889c2                  MOV RDX,RAX
00e96017  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e96021  4889d3                  MOV RBX,RDX
00e96024  48f7e9                  IMUL RCX
00e96027  48c1fa12                SAR RDX,0x12
00e9602b  4829da                  SUB RDX,RBX
00e9602e  4889d0                  MOV RAX,RDX
00e96031  e86a9c57ff              CALL 0x0040fca0
00e96036  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e9603e  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e96045  488d1d660c2800          LEA RBX,[0x1116cb2]
00e9604c  488d3dad460a00          LEA RDI,[0xf3a700]
00e96053  4889c6                  MOV RSI,RAX
00e96056  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00e9605e  4889ca                  MOV RDX,RCX
00e96061  b922000000              MOV ECX,0x22
00e96066  ffd2                    CALL RDX
00e96068  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e96070  488d1d4178c500          LEA RBX,[0x1aed8b8]
00e96077  e8644457ff              CALL 0x0040a4e0
00e9607c  c684248701000000        MOV byte ptr [RSP + 0x187],0x0
00e96084  e857b30000              CALL 0x00ea13e0
00e96089  4881c4f0010000          ADD RSP,0x1f0
00e96090  5d                      POP RBP
00e96091  c3                      RET
00e960a1  e89abc5dff              CALL 0x00471d40
00e960a6  e9b5fdffff              JMP 0x00e95e60
