// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesSRParam
// function_id: FUNC-0xd46ec0
// entry: 0xd46ec0  body_end(excl): 0xd46f94
// instructions: 55

00d46ec0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d46ec4  0f86ad000000            JBE 0x00d46f77
00d46eca  55                      PUSH RBP
00d46ecb  4889e5                  MOV RBP,RSP
00d46ece  4883ec18                SUB RSP,0x18
00d46ed2  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d46ed6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d46edf  90                      NOP
00d46ee0  48394808                CMP qword ptr [RAX + 0x8],RCX
00d46ee4  0f8585000000            JNZ 0x00d46f6f
00d46eea  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d46eee  48394818                CMP qword ptr [RAX + 0x18],RCX
00d46ef2  757b                    JNZ 0x00d46f6f
00d46ef4  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d46ef9  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d46efe  488d4860                LEA RCX,[RAX + 0x60]
00d46f02  488d5360                LEA RDX,[RBX + 0x60]
00d46f06  4889c8                  MOV RAX,RCX
00d46f09  4889d3                  MOV RBX,RDX
00d46f0c  e8cff1ffff              CALL 0x00d460e0
00d46f11  84c0                    TEST AL,AL
00d46f13  745a                    JZ 0x00d46f6f
00d46f15  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46f1a  488b1a                  MOV RBX,qword ptr [RDX]
00d46f1d  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46f22  488b06                  MOV RAX,qword ptr [RSI]
00d46f25  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d46f29  e852086cff              CALL 0x00407780
00d46f2e  84c0                    TEST AL,AL
00d46f30  743d                    JZ 0x00d46f6f
00d46f32  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46f37  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d46f3b  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46f40  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d46f44  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d46f48  e833086cff              CALL 0x00407780
00d46f4d  84c0                    TEST AL,AL
00d46f4f  741e                    JZ 0x00d46f6f
00d46f51  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d46f56  4883c020                ADD RAX,0x20
00d46f5a  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d46f5f  4883c320                ADD RBX,0x20
00d46f63  b940000000              MOV ECX,0x40
00d46f68  e813086cff              CALL 0x00407780
00d46f6d  eb02                    JMP 0x00d46f71
00d46f6f  31c0                    XOR EAX,EAX
00d46f71  4883c418                ADD RSP,0x18
00d46f75  5d                      POP RBP
00d46f76  c3                      RET
00d46f77  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d46f7c  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d46f81  e85aae72ff              CALL 0x00471de0
00d46f86  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d46f8b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d46f90  e92bffffff              JMP 0x00d46ec0
