// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router::app/internal/router.NewHTTPServer.func1
// function_id: FUNC-0xea5420
// entry: 0xea5420  body_end(excl): 0xea54b7
// instructions: 32

00ea5420  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00ea5424  0f8684000000            JBE 0x00ea54ae
00ea542a  55                      PUSH RBP
00ea542b  4889e5                  MOV RBP,RSP
00ea542e  4883ec38                SUB RSP,0x38
00ea5432  66440fd67c2430          MOVQ qword ptr [RSP + 0x30],XMM15
00ea5439  c644240f00              MOV byte ptr [RSP + 0xf],0x0
00ea543e  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00ea5442  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00ea5446  440f117c2420            MOVUPS xmmword ptr [RSP + 0x20],XMM15
00ea544c  488d1d6d000000          LEA RBX,[0xea54c0]
00ea5453  48895c2420              MOV qword ptr [RSP + 0x20],RBX
00ea5458  48894c2428              MOV qword ptr [RSP + 0x28],RCX
00ea545d  488d4c2420              LEA RCX,[RSP + 0x20]
00ea5462  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00ea5467  c644240f01              MOV byte ptr [RSP + 0xf],0x1
00ea546c  488b4a28                MOV RCX,qword ptr [RDX + 0x28]
00ea5470  488b5230                MOV RDX,qword ptr [RDX + 0x30]
00ea5474  440f117c2410            MOVUPS xmmword ptr [RSP + 0x10],XMM15
00ea547a  48894c2410              MOV qword ptr [RSP + 0x10],RCX
00ea547f  4889542418              MOV qword ptr [RSP + 0x18],RDX
00ea5484  488d442410              LEA RAX,[RSP + 0x10]
00ea5489  e852d8ffff              CALL 0x00ea2ce0
00ea548e  c644240f00              MOV byte ptr [RSP + 0xf],0x0
00ea5493  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00ea5498  488b0a                  MOV RCX,qword ptr [RDX]
00ea549b  ffd1                    CALL RCX
00ea549d  4883c438                ADD RSP,0x38
00ea54a1  5d                      POP RBP
00ea54a2  c3                      RET
00ea54ae  e88dc85cff              CALL 0x00471d40
00ea54b3  e968ffffff              JMP 0x00ea5420
