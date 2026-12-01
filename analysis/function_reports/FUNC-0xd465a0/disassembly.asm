// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesDocumentParam
// function_id: FUNC-0xd465a0
// entry: 0xd465a0  body_end(excl): 0xd466da
// instructions: 78

00d465a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d465a4  0f8613010000            JBE 0x00d466bd
00d465aa  55                      PUSH RBP
00d465ab  4889e5                  MOV RBP,RSP
00d465ae  4883ec18                SUB RSP,0x18
00d465b2  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d465b6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d465bf  90                      NOP
00d465c0  48394808                CMP qword ptr [RAX + 0x8],RCX
00d465c4  0f85eb000000            JNZ 0x00d466b5
00d465ca  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d465ce  48394818                CMP qword ptr [RAX + 0x18],RCX
00d465d2  0f85dd000000            JNZ 0x00d466b5
00d465d8  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00d465dc  0f1f4000                NOP dword ptr [RAX]
00d465e0  48394b28                CMP qword ptr [RBX + 0x28],RCX
00d465e4  0f85cb000000            JNZ 0x00d466b5
00d465ea  488b4b38                MOV RCX,qword ptr [RBX + 0x38]
00d465ee  48394838                CMP qword ptr [RAX + 0x38],RCX
00d465f2  0f85bd000000            JNZ 0x00d466b5
00d465f8  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d465fd  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d46602  488d4868                LEA RCX,[RAX + 0x68]
00d46606  488d5368                LEA RDX,[RBX + 0x68]
00d4660a  4889c8                  MOV RAX,RCX
00d4660d  4889d3                  MOV RBX,RDX
00d46610  e8cbfaffff              CALL 0x00d460e0
00d46615  84c0                    TEST AL,AL
00d46617  0f8498000000            JZ 0x00d466b5
00d4661d  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46622  488b1a                  MOV RBX,qword ptr [RDX]
00d46625  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d4662a  488b06                  MOV RAX,qword ptr [RSI]
00d4662d  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d46631  e84a116cff              CALL 0x00407780
00d46636  84c0                    TEST AL,AL
00d46638  747b                    JZ 0x00d466b5
00d4663a  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4663f  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d46643  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46648  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d4664c  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d46650  e82b116cff              CALL 0x00407780
00d46655  84c0                    TEST AL,AL
00d46657  745c                    JZ 0x00d466b5
00d46659  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4665e  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d46662  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46667  488b4620                MOV RAX,qword ptr [RSI + 0x20]
00d4666b  488b4e28                MOV RCX,qword ptr [RSI + 0x28]
00d4666f  e80c116cff              CALL 0x00407780
00d46674  84c0                    TEST AL,AL
00d46676  743d                    JZ 0x00d466b5
00d46678  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4667d  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00d46681  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46686  488b4630                MOV RAX,qword ptr [RSI + 0x30]
00d4668a  488b4e38                MOV RCX,qword ptr [RSI + 0x38]
00d4668e  e8ed106cff              CALL 0x00407780
00d46693  84c0                    TEST AL,AL
00d46695  741e                    JZ 0x00d466b5
00d46697  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d4669c  4883c040                ADD RAX,0x40
00d466a0  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d466a5  4883c340                ADD RBX,0x40
00d466a9  b928000000              MOV ECX,0x28
00d466ae  e8cd106cff              CALL 0x00407780
00d466b3  eb02                    JMP 0x00d466b7
00d466b5  31c0                    XOR EAX,EAX
00d466b7  4883c418                ADD RSP,0x18
00d466bb  5d                      POP RBP
00d466bc  c3                      RET
00d466bd  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d466c2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d466c7  e814b772ff              CALL 0x00471de0
00d466cc  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d466d1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d466d6  e9c5feffff              JMP 0x00d465a0
