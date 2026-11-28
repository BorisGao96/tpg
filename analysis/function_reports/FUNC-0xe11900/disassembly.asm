// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream.func3
// function_id: FUNC-0xe11900
// entry: 0xe11900  body_end(excl): 0xe11b3d
// instructions: 107

00e11900  4c8da424b0feffff        LEA R12,[RSP + -0x150]
00e11908  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e1190c  0f8622020000            JBE 0x00e11b34
00e11912  55                      PUSH RBP
00e11913  4889e5                  MOV RBP,RSP
00e11916  4881ecc8010000          SUB RSP,0x1c8
00e1191d  66440fd6bc24c0010000    MOVQ qword ptr [RSP + 0x1c0],XMM15
00e11927  c684247f01000000        MOV byte ptr [RSP + 0x17f],0x0
00e1192f  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e11933  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e1193b  488b5a28                MOV RBX,qword ptr [RDX + 0x28]
00e1193f  48899c2498010000        MOV qword ptr [RSP + 0x198],RBX
00e11947  488b7240                MOV RSI,qword ptr [RDX + 0x40]
00e1194b  4889b424a8010000        MOV qword ptr [RSP + 0x1a8],RSI
00e11953  488b7a20                MOV RDI,qword ptr [RDX + 0x20]
00e11957  4889bc2490010000        MOV qword ptr [RSP + 0x190],RDI
00e1195f  4c8b4238                MOV R8,qword ptr [RDX + 0x38]
00e11963  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00e1196b  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e1196f  4c898c24a0010000        MOV qword ptr [RSP + 0x1a0],R9
00e11977  4c8b5248                MOV R10,qword ptr [RDX + 0x48]
00e1197b  4c899424b0010000        MOV qword ptr [RSP + 0x1b0],R10
00e11983  4c8b5a30                MOV R11,qword ptr [RDX + 0x30]
00e11987  4c899c2480010000        MOV qword ptr [RSP + 0x180],R11
00e1198f  0fb65210                MOVZX EDX,byte ptr [RDX + 0x10]
00e11993  8894247e010000          MOV byte ptr [RSP + 0x17e],DL
00e1199a  4c8d253ff0ba00          LEA R12,[0x19c09e0]
00e119a1  4c89a424c0010000        MOV qword ptr [RSP + 0x1c0],R12
00e119a9  c684247f01000001        MOV byte ptr [RSP + 0x17f],0x1
00e119b1  b880969800              MOV EAX,0x989680
00e119b6  e885ef65ff              CALL 0x00470940
00e119bb  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e119c3  488d1df68a1200          LEA RBX,[0xf3a4c0]
00e119ca  488d0ddf24ce00          LEA RCX,[0x1af3eb0]
00e119d1  e84ab866ff              CALL 0x0047d220
00e119d6  888c247d010000          MOV byte ptr [RSP + 0x17d],CL
00e119dd  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e119e5  488d1dd48a1200          LEA RBX,[0xf3a4c0]
00e119ec  488d0dcd24ce00          LEA RCX,[0x1af3ec0]
00e119f3  e828b866ff              CALL 0x0047d220
00e119f8  0fb694247e010000        MOVZX EDX,byte ptr [RSP + 0x17e]
00e11a00  84d2                    TEST DL,DL
00e11a02  74ad                    JZ 0x00e119b1
00e11a04  440fb684247d010000      MOVZX R8D,byte ptr [RSP + 0x17d]
00e11a0d  4584c0                  TEST R8B,R8B
00e11a10  749f                    JZ 0x00e119b1
00e11a12  84c9                    TEST CL,CL
00e11a14  749b                    JZ 0x00e119b1
00e11a16  488bb424a8010000        MOV RSI,qword ptr [RSP + 0x1a8]
00e11a1e  488b16                  MOV RDX,qword ptr [RSI]
00e11a21  48891424                MOV qword ptr [RSP],RDX
00e11a25  4883c608                ADD RSI,0x8
00e11a29  488d7c2408              LEA RDI,[RSP + 0x8]
00e11a2e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e11a37  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e11a40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e11a45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e11a4a  e8cb2b66ff              CALL 0x0047461a
00e11a4f  488b6d00                MOV RBP,qword ptr [RBP]
00e11a53  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e11a5b  488d1db61ed000          LEA RBX,[0x1b13918]
00e11a62  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e11a6a  488bbc24b8010000        MOV RDI,qword ptr [RSP + 0x1b8]
00e11a72  e86924ffff              CALL 0x00e03ee0
00e11a77  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e11a7f  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e11a83  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e11a87  833d527b480100          CMP dword ptr [0x022995e0],0x0
00e11a8e  740f                    JZ 0x00e11a9f
00e11a90  e82b2266ff              CALL 0x00473cc0
00e11a95  498903                  MOV qword ptr [R11],RAX
00e11a98  488b0a                  MOV RCX,qword ptr [RDX]
00e11a9b  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e11a9f  488902                  MOV qword ptr [RDX],RAX
00e11aa2  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e11aaa  488938                  MOV qword ptr [RAX],RDI
00e11aad  833d2c7b480100          CMP dword ptr [0x022995e0],0x0
00e11ab4  7410                    JZ 0x00e11ac6
00e11ab6  e8052266ff              CALL 0x00473cc0
00e11abb  498933                  MOV qword ptr [R11],RSI
00e11abe  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e11ac2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e11ac6  48897008                MOV qword ptr [RAX + 0x8],RSI
00e11aca  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e11ad2  4c8901                  MOV qword ptr [RCX],R8
00e11ad5  488b10                  MOV RDX,qword ptr [RAX]
00e11ad8  4885d2                  TEST RDX,RDX
00e11adb  7433                    JZ 0x00e11b10
00e11add  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00e11ae1  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00e11ae9  48895308                MOV qword ptr [RBX + 0x8],RDX
00e11aed  833dec7a480100          CMP dword ptr [0x022995e0],0x0
00e11af4  7410                    JZ 0x00e11b06
00e11af6  e8c52166ff              CALL 0x00473cc0
00e11afb  498903                  MOV qword ptr [R11],RAX
00e11afe  488b5310                MOV RDX,qword ptr [RBX + 0x10]
00e11b02  49895308                MOV qword ptr [R11 + 0x8],RDX
00e11b06  48894310                MOV qword ptr [RBX + 0x10],RAX
00e11b0a  488b01                  MOV RAX,qword ptr [RCX]
00e11b0d  488903                  MOV qword ptr [RBX],RAX
00e11b10  c684247f01000000        MOV byte ptr [RSP + 0x17f],0x0
00e11b18  e883800100              CALL 0x00e29ba0
00e11b1d  4881c4c8010000          ADD RSP,0x1c8
00e11b24  5d                      POP RBP
00e11b25  c3                      RET
00e11b34  e8070266ff              CALL 0x00471d40
00e11b39  e9c2fdffff              JMP 0x00e11900
