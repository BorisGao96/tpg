// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service/entity::type:.eq.app/internal/web/service/chat_service/entity.ContentSecurityTraceStruct
// function_id: FUNC-0xd323e0
// entry: 0xd323e0  body_end(excl): 0xd3257c
// instructions: 100

00d323e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d323e4  0f8675010000            JBE 0x00d3255f
00d323ea  55                      PUSH RBP
00d323eb  4889e5                  MOV RBP,RSP
00d323ee  4883ec18                SUB RSP,0x18
00d323f2  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d323f6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d323ff  90                      NOP
00d32400  48394b08                CMP qword ptr [RBX + 0x8],RCX
00d32404  0f854d010000            JNZ 0x00d32557
00d3240a  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d3240e  48395018                CMP qword ptr [RAX + 0x18],RDX
00d32412  0f853f010000            JNZ 0x00d32557
00d32418  488b5328                MOV RDX,qword ptr [RBX + 0x28]
00d3241c  0f1f4000                NOP dword ptr [RAX]
00d32420  48395028                CMP qword ptr [RAX + 0x28],RDX
00d32424  0f852d010000            JNZ 0x00d32557
00d3242a  488b5030                MOV RDX,qword ptr [RAX + 0x30]
00d3242e  48395330                CMP qword ptr [RBX + 0x30],RDX
00d32432  0f851f010000            JNZ 0x00d32557
00d32438  488b5340                MOV RDX,qword ptr [RBX + 0x40]
00d3243c  0f1f4000                NOP dword ptr [RAX]
00d32440  48395040                CMP qword ptr [RAX + 0x40],RDX
00d32444  0f850d010000            JNZ 0x00d32557
00d3244a  488b5350                MOV RDX,qword ptr [RBX + 0x50]
00d3244e  48395050                CMP qword ptr [RAX + 0x50],RDX
00d32452  0f85ff000000            JNZ 0x00d32557
00d32458  488b5360                MOV RDX,qword ptr [RBX + 0x60]
00d3245c  0f1f4000                NOP dword ptr [RAX]
00d32460  48395060                CMP qword ptr [RAX + 0x60],RDX
00d32464  0f85ed000000            JNZ 0x00d32557
00d3246a  488b5370                MOV RDX,qword ptr [RBX + 0x70]
00d3246e  48395070                CMP qword ptr [RAX + 0x70],RDX
00d32472  0f85df000000            JNZ 0x00d32557
00d32478  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d3247d  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d32482  488b13                  MOV RDX,qword ptr [RBX]
00d32485  488b30                  MOV RSI,qword ptr [RAX]
00d32488  4889f0                  MOV RAX,RSI
00d3248b  4889d3                  MOV RBX,RDX
00d3248e  e8ed526dff              CALL 0x00407780
00d32493  84c0                    TEST AL,AL
00d32495  0f84bc000000            JZ 0x00d32557
00d3249b  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d324a0  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d324a4  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d324a9  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d324ad  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d324b1  e8ca526dff              CALL 0x00407780
00d324b6  84c0                    TEST AL,AL
00d324b8  0f8499000000            JZ 0x00d32557
00d324be  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d324c3  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d324c7  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d324cc  488b4620                MOV RAX,qword ptr [RSI + 0x20]
00d324d0  488b4e28                MOV RCX,qword ptr [RSI + 0x28]
00d324d4  e8a7526dff              CALL 0x00407780
00d324d9  84c0                    TEST AL,AL
00d324db  747a                    JZ 0x00d32557
00d324dd  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d324e2  488b5a38                MOV RBX,qword ptr [RDX + 0x38]
00d324e6  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d324eb  488b4638                MOV RAX,qword ptr [RSI + 0x38]
00d324ef  488b4e40                MOV RCX,qword ptr [RSI + 0x40]
00d324f3  e888526dff              CALL 0x00407780
00d324f8  84c0                    TEST AL,AL
00d324fa  745b                    JZ 0x00d32557
00d324fc  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d32501  488b5a48                MOV RBX,qword ptr [RDX + 0x48]
00d32505  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d3250a  488b4648                MOV RAX,qword ptr [RSI + 0x48]
00d3250e  488b4e50                MOV RCX,qword ptr [RSI + 0x50]
00d32512  e869526dff              CALL 0x00407780
00d32517  84c0                    TEST AL,AL
00d32519  743c                    JZ 0x00d32557
00d3251b  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d32520  488b5a58                MOV RBX,qword ptr [RDX + 0x58]
00d32524  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d32529  488b4658                MOV RAX,qword ptr [RSI + 0x58]
00d3252d  488b4e60                MOV RCX,qword ptr [RSI + 0x60]
00d32531  e84a526dff              CALL 0x00407780
00d32536  84c0                    TEST AL,AL
00d32538  741d                    JZ 0x00d32557
00d3253a  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3253f  488b5a68                MOV RBX,qword ptr [RDX + 0x68]
00d32543  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d32548  488b4268                MOV RAX,qword ptr [RDX + 0x68]
00d3254c  488b4a70                MOV RCX,qword ptr [RDX + 0x70]
00d32550  e82b526dff              CALL 0x00407780
00d32555  eb02                    JMP 0x00d32559
00d32557  31c0                    XOR EAX,EAX
00d32559  4883c418                ADD RSP,0x18
00d3255d  5d                      POP RBP
00d3255e  c3                      RET
00d3255f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d32564  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d32569  e872f873ff              CALL 0x00471de0
00d3256e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d32573  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d32578  e963feffff              JMP 0x00d323e0
