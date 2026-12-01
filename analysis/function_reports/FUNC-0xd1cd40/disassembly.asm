// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/audio_service/entity::type:.eq.app/internal/web/service/audio_service/entity.AudioSpeechParam
// function_id: FUNC-0xd1cd40
// entry: 0xd1cd40  body_end(excl): 0xd1ce2c
// instructions: 61

00d1cd40  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1cd44  0f86c5000000            JBE 0x00d1ce0f
00d1cd4a  55                      PUSH RBP
00d1cd4b  4889e5                  MOV RBP,RSP
00d1cd4e  4883ec18                SUB RSP,0x18
00d1cd52  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d1cd56  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d1cd5f  90                      NOP
00d1cd60  48394b08                CMP qword ptr [RBX + 0x8],RCX
00d1cd64  0f859d000000            JNZ 0x00d1ce07
00d1cd6a  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d1cd6e  48395018                CMP qword ptr [RAX + 0x18],RDX
00d1cd72  0f858f000000            JNZ 0x00d1ce07
00d1cd78  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00d1cd7c  0f1f4000                NOP dword ptr [RAX]
00d1cd80  48395328                CMP qword ptr [RBX + 0x28],RDX
00d1cd84  0f857d000000            JNZ 0x00d1ce07
00d1cd8a  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1cd8f  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1cd94  488b13                  MOV RDX,qword ptr [RBX]
00d1cd97  488b30                  MOV RSI,qword ptr [RAX]
00d1cd9a  4889f0                  MOV RAX,RSI
00d1cd9d  4889d3                  MOV RBX,RDX
00d1cda0  e8dba96eff              CALL 0x00407780
00d1cda5  84c0                    TEST AL,AL
00d1cda7  745e                    JZ 0x00d1ce07
00d1cda9  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d1cdae  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d1cdb2  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d1cdb7  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d1cdbb  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d1cdbf  90                      NOP
00d1cdc0  e8bba96eff              CALL 0x00407780
00d1cdc5  84c0                    TEST AL,AL
00d1cdc7  743e                    JZ 0x00d1ce07
00d1cdc9  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d1cdce  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d1cdd2  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d1cdd7  488b4620                MOV RAX,qword ptr [RSI + 0x20]
00d1cddb  488b4e28                MOV RCX,qword ptr [RSI + 0x28]
00d1cddf  90                      NOP
00d1cde0  e89ba96eff              CALL 0x00407780
00d1cde5  84c0                    TEST AL,AL
00d1cde7  741e                    JZ 0x00d1ce07
00d1cde9  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d1cdee  4883c030                ADD RAX,0x30
00d1cdf2  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1cdf7  4883c330                ADD RBX,0x30
00d1cdfb  b930000000              MOV ECX,0x30
00d1ce00  e87ba96eff              CALL 0x00407780
00d1ce05  eb02                    JMP 0x00d1ce09
00d1ce07  31c0                    XOR EAX,EAX
00d1ce09  4883c418                ADD RSP,0x18
00d1ce0d  5d                      POP RBP
00d1ce0e  c3                      RET
00d1ce0f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1ce14  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1ce19  e8c24f75ff              CALL 0x00471de0
00d1ce1e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1ce23  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1ce28  e913ffffff              JMP 0x00d1cd40
