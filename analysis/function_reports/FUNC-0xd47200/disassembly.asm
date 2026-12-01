// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesStyleTransferParam
// function_id: FUNC-0xd47200
// entry: 0xd47200  body_end(excl): 0xd47317
// instructions: 69

00d47200  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d47204  0f86f0000000            JBE 0x00d472fa
00d4720a  55                      PUSH RBP
00d4720b  4889e5                  MOV RBP,RSP
00d4720e  4883ec18                SUB RSP,0x18
00d47212  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d47216  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4721f  90                      NOP
00d47220  48394808                CMP qword ptr [RAX + 0x8],RCX
00d47224  0f85c8000000            JNZ 0x00d472f2
00d4722a  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d4722e  48394818                CMP qword ptr [RAX + 0x18],RCX
00d47232  0f85ba000000            JNZ 0x00d472f2
00d47238  488b4b28                MOV RCX,qword ptr [RBX + 0x28]
00d4723c  0f1f4000                NOP dword ptr [RAX]
00d47240  48394828                CMP qword ptr [RAX + 0x28],RCX
00d47244  0f85a8000000            JNZ 0x00d472f2
00d4724a  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00d4724e  48394b30                CMP qword ptr [RBX + 0x30],RCX
00d47252  0f859a000000            JNZ 0x00d472f2
00d47258  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00d4725c  0f1f4000                NOP dword ptr [RAX]
00d47260  48394b38                CMP qword ptr [RBX + 0x38],RCX
00d47264  0f8588000000            JNZ 0x00d472f2
00d4726a  488b4840                MOV RCX,qword ptr [RAX + 0x40]
00d4726e  48394b40                CMP qword ptr [RBX + 0x40],RCX
00d47272  0f857a000000            JNZ 0x00d472f2
00d47278  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d4727d  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d47282  488d4848                LEA RCX,[RAX + 0x48]
00d47286  488d5348                LEA RDX,[RBX + 0x48]
00d4728a  4889c8                  MOV RAX,RCX
00d4728d  4889d3                  MOV RBX,RDX
00d47290  e84beeffff              CALL 0x00d460e0
00d47295  84c0                    TEST AL,AL
00d47297  7459                    JZ 0x00d472f2
00d47299  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4729e  488b1a                  MOV RBX,qword ptr [RDX]
00d472a1  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d472a6  488b06                  MOV RAX,qword ptr [RSI]
00d472a9  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d472ad  e8ce046cff              CALL 0x00407780
00d472b2  84c0                    TEST AL,AL
00d472b4  743c                    JZ 0x00d472f2
00d472b6  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d472bb  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d472bf  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d472c4  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d472c8  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d472cc  e8af046cff              CALL 0x00407780
00d472d1  84c0                    TEST AL,AL
00d472d3  741d                    JZ 0x00d472f2
00d472d5  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d472da  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d472de  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d472e3  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00d472e7  488b4a28                MOV RCX,qword ptr [RDX + 0x28]
00d472eb  e890046cff              CALL 0x00407780
00d472f0  eb02                    JMP 0x00d472f4
00d472f2  31c0                    XOR EAX,EAX
00d472f4  4883c418                ADD RSP,0x18
00d472f8  5d                      POP RBP
00d472f9  c3                      RET
00d472fa  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d472ff  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d47304  e8d7aa72ff              CALL 0x00471de0
00d47309  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4730e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d47313  e9e8feffff              JMP 0x00d47200
