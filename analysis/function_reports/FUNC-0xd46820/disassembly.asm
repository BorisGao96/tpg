// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesExtractImageFeatureParam
// function_id: FUNC-0xd46820
// entry: 0xd46820  body_end(excl): 0xd46937
// instructions: 69

00d46820  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d46824  0f86f0000000            JBE 0x00d4691a
00d4682a  55                      PUSH RBP
00d4682b  4889e5                  MOV RBP,RSP
00d4682e  4883ec18                SUB RSP,0x18
00d46832  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d46836  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4683f  90                      NOP
00d46840  48394808                CMP qword ptr [RAX + 0x8],RCX
00d46844  0f85c8000000            JNZ 0x00d46912
00d4684a  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d4684e  48394818                CMP qword ptr [RAX + 0x18],RCX
00d46852  0f85ba000000            JNZ 0x00d46912
00d46858  488b4b28                MOV RCX,qword ptr [RBX + 0x28]
00d4685c  0f1f4000                NOP dword ptr [RAX]
00d46860  48394828                CMP qword ptr [RAX + 0x28],RCX
00d46864  0f85a8000000            JNZ 0x00d46912
00d4686a  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00d4686e  48394b30                CMP qword ptr [RBX + 0x30],RCX
00d46872  0f859a000000            JNZ 0x00d46912
00d46878  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00d4687c  0f1f4000                NOP dword ptr [RAX]
00d46880  48394b38                CMP qword ptr [RBX + 0x38],RCX
00d46884  0f8588000000            JNZ 0x00d46912
00d4688a  488b4840                MOV RCX,qword ptr [RAX + 0x40]
00d4688e  48394b40                CMP qword ptr [RBX + 0x40],RCX
00d46892  0f857a000000            JNZ 0x00d46912
00d46898  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d4689d  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d468a2  488d4848                LEA RCX,[RAX + 0x48]
00d468a6  488d5348                LEA RDX,[RBX + 0x48]
00d468aa  4889c8                  MOV RAX,RCX
00d468ad  4889d3                  MOV RBX,RDX
00d468b0  e82bf8ffff              CALL 0x00d460e0
00d468b5  84c0                    TEST AL,AL
00d468b7  7459                    JZ 0x00d46912
00d468b9  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d468be  488b1a                  MOV RBX,qword ptr [RDX]
00d468c1  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d468c6  488b06                  MOV RAX,qword ptr [RSI]
00d468c9  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d468cd  e8ae0e6cff              CALL 0x00407780
00d468d2  84c0                    TEST AL,AL
00d468d4  743c                    JZ 0x00d46912
00d468d6  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d468db  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d468df  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d468e4  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d468e8  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d468ec  e88f0e6cff              CALL 0x00407780
00d468f1  84c0                    TEST AL,AL
00d468f3  741d                    JZ 0x00d46912
00d468f5  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d468fa  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d468fe  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d46903  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00d46907  488b4a28                MOV RCX,qword ptr [RDX + 0x28]
00d4690b  e8700e6cff              CALL 0x00407780
00d46910  eb02                    JMP 0x00d46914
00d46912  31c0                    XOR EAX,EAX
00d46914  4883c418                ADD RSP,0x18
00d46918  5d                      POP RBP
00d46919  c3                      RET
00d4691a  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4691f  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d46924  e8b7b472ff              CALL 0x00471de0
00d46929  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4692e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d46933  e9e8feffff              JMP 0x00d46820
