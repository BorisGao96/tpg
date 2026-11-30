// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).CreateStream
// function_id: FUNC-0xd30920
// entry: 0xd30920  body_end(excl): 0xd30c6b
// instructions: 166

00d30920  4c8d6424e8              LEA R12,[RSP + -0x18]
00d30925  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d30929  0f8615030000            JBE 0x00d30c44
00d3092f  55                      PUSH RBP
00d30930  4889e5                  MOV RBP,RSP
00d30933  4881ec90000000          SUB RSP,0x90
00d3093a  66440fd6bc2488000000    MOVQ qword ptr [RSP + 0x88],XMM15
00d30944  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00d3094c  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00d30954  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00d3095c  c644242700              MOV byte ptr [RSP + 0x27],0x0
00d30961  48c744243000000000      MOV qword ptr [RSP + 0x30],0x0
00d3096a  8400                    TEST byte ptr [RAX],AL
00d3096c  488d5038                LEA RDX,[RAX + 0x38]
00d30970  4889542470              MOV qword ptr [RSP + 0x70],RDX
00d30975  4889d0                  MOV RAX,RDX
00d30978  e803f974ff              CALL 0x00480280
00d3097d  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00d30983  488d0df6020000          LEA RCX,[0xd30c80]
00d3098a  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00d3098f  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d30994  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00d3099c  488d4c2478              LEA RCX,[RSP + 0x78]
00d309a1  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00d309a9  c644242701              MOV byte ptr [RSP + 0x27],0x1
00d309ae  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00d309b6  488b5930                MOV RBX,qword ptr [RCX + 0x30]
00d309ba  488d051fbd2500          LEA RAX,[0xf8c6e0]
00d309c1  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00d309c9  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00d309d1  e8ea6c6eff              CALL 0x004176c0
00d309d6  48833800                CMP qword ptr [RAX],0x0
00d309da  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d309e0  0f85fb010000            JNZ 0x00d30be1
00d309e6  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00d309ee  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d309f2  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d309f7  0fb6711b                MOVZX ESI,byte ptr [RCX + 0x1b]
00d309fb  4088742425              MOV byte ptr [RSP + 0x25],SIL
00d30a00  0fb6791a                MOVZX EDI,byte ptr [RCX + 0x1a]
00d30a04  40887c2426              MOV byte ptr [RSP + 0x26],DIL
00d30a09  4c8b4120                MOV R8,qword ptr [RCX + 0x20]
00d30a0d  4c89442448              MOV qword ptr [RSP + 0x48],R8
00d30a12  4c8b4928                MOV R9,qword ptr [RCX + 0x28]
00d30a16  4c894c2440              MOV qword ptr [RSP + 0x40],R9
00d30a1b  488d055ee62000          LEA RAX,[0xf3f080]
00d30a22  31db                    XOR EBX,EBX
00d30a24  e8d7986dff              CALL 0x0040a300
00d30a29  4889442468              MOV qword ptr [RSP + 0x68],RAX
00d30a2e  31db                    XOR EBX,EBX
00d30a30  488d0549e62000          LEA RAX,[0xf3f080]
00d30a37  e8c4986dff              CALL 0x0040a300
00d30a3c  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d30a41  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00d30a46  488d05f3e52000          LEA RAX,[0xf3f040]
00d30a4d  e8ae986dff              CALL 0x0040a300
00d30a52  4889442458              MOV qword ptr [RSP + 0x58],RAX
00d30a57  31db                    XOR EBX,EBX
00d30a59  488d05a0c92000          LEA RAX,[0xf3d400]
00d30a60  e89b986dff              CALL 0x0040a300
00d30a65  4889442450              MOV qword ptr [RSP + 0x50],RAX
00d30a6a  488d054f0a3700          LEA RAX,[0x10a14c0]
00d30a71  e80a196eff              CALL 0x00412380
00d30a76  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00d30a7e  48894808                MOV qword ptr [RAX + 0x8],RCX
00d30a82  833d578b560100          CMP dword ptr [0x022995e0],0x0
00d30a89  750a                    JNZ 0x00d30a95
00d30a8b  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d30a93  eb10                    JMP 0x00d30aa5
00d30a95  e8063274ff              CALL 0x00473ca0
00d30a9a  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d30aa2  498913                  MOV qword ptr [R11],RDX
00d30aa5  488910                  MOV qword ptr [RAX],RDX
00d30aa8  0fb65c2425              MOVZX EBX,byte ptr [RSP + 0x25]
00d30aad  885874                  MOV byte ptr [RAX + 0x74],BL
00d30ab0  440f117848              MOVUPS xmmword ptr [RAX + 0x48],XMM15
00d30ab5  488d1d04835601          LEA RBX,[0x2298dc0]
00d30abc  48895840                MOV qword ptr [RAX + 0x40],RBX
00d30ac0  0fb6742426              MOVZX ESI,byte ptr [RSP + 0x26]
00d30ac5  40887075                MOV byte ptr [RAX + 0x75],SIL
00d30ac9  833d108b560100          CMP dword ptr [0x022995e0],0x0
00d30ad0  7516                    JNZ 0x00d30ae8
00d30ad2  488b742468              MOV RSI,qword ptr [RSP + 0x68]
00d30ad7  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00d30adc  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00d30ae1  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00d30ae6  eb28                    JMP 0x00d30b10
00d30ae8  e8133274ff              CALL 0x00473d00
00d30aed  488b742468              MOV RSI,qword ptr [RSP + 0x68]
00d30af2  498933                  MOV qword ptr [R11],RSI
00d30af5  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00d30afa  49897b08                MOV qword ptr [R11 + 0x8],RDI
00d30afe  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00d30b03  4d894310                MOV qword ptr [R11 + 0x10],R8
00d30b07  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00d30b0c  4d894b18                MOV qword ptr [R11 + 0x18],R9
00d30b10  48897030                MOV qword ptr [RAX + 0x30],RSI
00d30b14  48897838                MOV qword ptr [RAX + 0x38],RDI
00d30b18  4c894010                MOV qword ptr [RAX + 0x10],R8
00d30b1c  4c894818                MOV qword ptr [RAX + 0x18],R9
00d30b20  440f117860              MOVUPS xmmword ptr [RAX + 0x60],XMM15
00d30b25  48895858                MOV qword ptr [RAX + 0x58],RBX
00d30b29  833db08a560100          CMP dword ptr [0x022995e0],0x0
00d30b30  750e                    JNZ 0x00d30b40
00d30b32  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d30b37  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00d30b3c  eb18                    JMP 0x00d30b56
00d30b40  e87b3174ff              CALL 0x00473cc0
00d30b45  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d30b4a  49891b                  MOV qword ptr [R11],RBX
00d30b4d  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00d30b52  49897308                MOV qword ptr [R11 + 0x8],RSI
00d30b56  4889442438              MOV qword ptr [RSP + 0x38],RAX
00d30b5b  48895878                MOV qword ptr [RAX + 0x78],RBX
00d30b5f  4889b080000000          MOV qword ptr [RAX + 0x80],RSI
00d30b66  e875080000              CALL 0x00d313e0
00d30b6b  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00d30b73  488b5930                MOV RBX,qword ptr [RCX + 0x30]
00d30b77  488d0562bb2500          LEA RAX,[0xf8c6e0]
00d30b7e  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00d30b86  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00d30b8e  e8cd726eff              CALL 0x00417e60
00d30b93  8400                    TEST byte ptr [RAX],AL
00d30b95  833d448a560100          CMP dword ptr [0x022995e0],0x0
00d30b9c  7507                    JNZ 0x00d30ba5
00d30b9e  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00d30ba3  eb14                    JMP 0x00d30bb9
00d30ba5  e8163174ff              CALL 0x00473cc0
00d30baa  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00d30baf  49890b                  MOV qword ptr [R11],RCX
00d30bb2  488b18                  MOV RBX,qword ptr [RAX]
00d30bb5  49895b08                MOV qword ptr [R11 + 0x8],RBX
00d30bb9  488908                  MOV qword ptr [RAX],RCX
00d30bbc  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00d30bc1  c644242700              MOV byte ptr [RSP + 0x27],0x0
00d30bc6  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00d30bce  488b02                  MOV RAX,qword ptr [RDX]
00d30bd1  ffd0                    CALL RAX
00d30bd3  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d30bd8  4881c490000000          ADD RSP,0x90
00d30bdf  5d                      POP RBP
00d30be0  c3                      RET
00d30be1  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00d30be9  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00d30bed  488d05ecba2500          LEA RAX,[0xf8c6e0]
00d30bf4  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00d30bfc  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00d30c04  e8b76a6eff              CALL 0x004176c0
00d30c09  488b10                  MOV RDX,qword ptr [RAX]
00d30c0c  4889542430              MOV qword ptr [RSP + 0x30],RDX
00d30c11  c644242700              MOV byte ptr [RSP + 0x27],0x0
00d30c16  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00d30c1e  488b32                  MOV RSI,qword ptr [RDX]
00d30c21  ffd6                    CALL RSI
00d30c23  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d30c28  4881c490000000          ADD RSP,0x90
00d30c2f  5d                      POP RBP
00d30c30  c3                      RET
00d30c44  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d30c49  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d30c4e  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d30c53  e8881174ff              CALL 0x00471de0
00d30c58  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d30c5d  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d30c62  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d30c67  e9b4fcffff              JMP 0x00d30920
