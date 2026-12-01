// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesInPaintParam
// function_id: FUNC-0xd46a20
// entry: 0xd46a20  body_end(excl): 0xd46b2c
// instructions: 70

00d46a20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d46a24  0f86e5000000            JBE 0x00d46b0f
00d46a2a  55                      PUSH RBP
00d46a2b  4889e5                  MOV RBP,RSP
00d46a2e  4883ec18                SUB RSP,0x18
00d46a32  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d46a36  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d46a3f  90                      NOP
00d46a40  48394808                CMP qword ptr [RAX + 0x8],RCX
00d46a44  0f85bd000000            JNZ 0x00d46b07
00d46a4a  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d46a4e  48394818                CMP qword ptr [RAX + 0x18],RCX
00d46a52  0f85af000000            JNZ 0x00d46b07
00d46a58  488b4b28                MOV RCX,qword ptr [RBX + 0x28]
00d46a5c  0f1f4000                NOP dword ptr [RAX]
00d46a60  48394828                CMP qword ptr [RAX + 0x28],RCX
00d46a64  0f859d000000            JNZ 0x00d46b07
00d46a6a  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d46a6f  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d46a74  488d4858                LEA RCX,[RAX + 0x58]
00d46a78  488d5358                LEA RDX,[RBX + 0x58]
00d46a7c  4889c8                  MOV RAX,RCX
00d46a7f  4889d3                  MOV RBX,RDX
00d46a82  e859f6ffff              CALL 0x00d460e0
00d46a87  84c0                    TEST AL,AL
00d46a89  747c                    JZ 0x00d46b07
00d46a8b  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46a90  488b1a                  MOV RBX,qword ptr [RDX]
00d46a93  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46a98  488b06                  MOV RAX,qword ptr [RSI]
00d46a9b  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d46a9f  90                      NOP
00d46aa0  e8db0c6cff              CALL 0x00407780
00d46aa5  84c0                    TEST AL,AL
00d46aa7  745e                    JZ 0x00d46b07
00d46aa9  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46aae  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d46ab2  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46ab7  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d46abb  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d46abf  90                      NOP
00d46ac0  e8bb0c6cff              CALL 0x00407780
00d46ac5  84c0                    TEST AL,AL
00d46ac7  743e                    JZ 0x00d46b07
00d46ac9  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46ace  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d46ad2  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46ad7  488b4620                MOV RAX,qword ptr [RSI + 0x20]
00d46adb  488b4e28                MOV RCX,qword ptr [RSI + 0x28]
00d46adf  90                      NOP
00d46ae0  e89b0c6cff              CALL 0x00407780
00d46ae5  84c0                    TEST AL,AL
00d46ae7  741e                    JZ 0x00d46b07
00d46ae9  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d46aee  4883c030                ADD RAX,0x30
00d46af2  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d46af7  4883c330                ADD RBX,0x30
00d46afb  b928000000              MOV ECX,0x28
00d46b00  e87b0c6cff              CALL 0x00407780
00d46b05  eb02                    JMP 0x00d46b09
00d46b07  31c0                    XOR EAX,EAX
00d46b09  4883c418                ADD RSP,0x18
00d46b0d  5d                      POP RBP
00d46b0e  c3                      RET
00d46b0f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d46b14  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d46b19  e8c2b272ff              CALL 0x00471de0
00d46b1e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d46b23  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d46b28  e9f3feffff              JMP 0x00d46a20
