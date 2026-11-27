// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesAdsPicture.func1
// function_id: FUNC-0xe694c0
// entry: 0xe694c0  body_end(excl): 0xe696e4
// instructions: 109

00e694c0  4c8d6424d0              LEA R12,[RSP + -0x30]
00e694c5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e694c9  0f86f4010000            JBE 0x00e696c3
00e694cf  55                      PUSH RBP
00e694d0  4889e5                  MOV RBP,RSP
00e694d3  4881eca8000000          SUB RSP,0xa8
00e694da  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e694e2  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e694ea  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e694ee  4889d9                  MOV RCX,RBX
00e694f1  4889c3                  MOV RBX,RAX
00e694f4  4889d0                  MOV RAX,RDX
00e694f7  e8445d0000              CALL 0x00e6f240
00e694fc  0f1f4000                NOP dword ptr [RAX]
00e69500  483dc8000000            CMP RAX,0xc8
00e69506  0f84ae010000            JZ 0x00e696ba
00e6950c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e69511  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e69516  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e6951b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e69520  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e69528  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e6952f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e69537  ffd2                    CALL RDX
00e69539  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e6953d  4889d8                  MOV RAX,RBX
00e69540  ffd1                    CALL RCX
00e69542  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e69547  90                      NOP
00e69548  bb0c000000              MOV EBX,0xc
00e6954d  488d0549062900          LEA RAX,[0x10f9b9d]
00e69554  e8a77d8dff              CALL 0x00741300
00e69559  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e69561  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e69566  488d0593420e00          LEA RAX,[0xf4d800]
00e6956d  e80e8e5aff              CALL 0x00412380
00e69572  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e69577  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e6957f  488d0d888d2a00          LEA RCX,[0x111230e]
00e69586  488908                  MOV qword ptr [RAX],RCX
00e69589  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e6958e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e69596  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e6959b  488d05bef31c00          LEA RAX,[0x1038960]
00e695a2  e8b9e85aff              CALL 0x00417e60
00e695a7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e695af  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e695b7  833d2200430100          CMP dword ptr [0x022995e0],0x0
00e695be  6690                    NOP
00e695c0  7507                    JNZ 0x00e695c9
00e695c2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e695c7  eb14                    JMP 0x00e695dd
00e695c9  e8f2a660ff              CALL 0x00473cc0
00e695ce  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e695d3  49890b                  MOV qword ptr [R11],RCX
00e695d6  488b10                  MOV RDX,qword ptr [RAX]
00e695d9  49895308                MOV qword ptr [R11 + 0x8],RDX
00e695dd  488908                  MOV qword ptr [RAX],RCX
00e695e0  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e695e5  bb0a000000              MOV EBX,0xa
00e695ea  e8713b62ff              CALL 0x0048d160
00e695ef  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e695f4  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e695f9  488b0d988d3f01          MOV RCX,qword ptr [0x02262398]
00e69600  488d05b95c1200          LEA RAX,[0xf8f2c0]
00e69607  4889cb                  MOV RBX,RCX
00e6960a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e6960f  e82ccf5aff              CALL 0x00416540
00e69614  488b18                  MOV RBX,qword ptr [RAX]
00e69617  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e6961b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e69624  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e6962d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e69632  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e6963a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e6963f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e69647  31c0                    XOR EAX,EAX
00e69649  488d3de045c800          LEA RDI,[0x1aedc30]
00e69650  be01000000              MOV ESI,0x1
00e69655  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e6965a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e6965f  90                      NOP
00e69660  e8bbfe5eff              CALL 0x00459520
00e69665  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e6966d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e69675  488d0524df1500          LEA RAX,[0xfc75a0]
00e6967c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e69684  e837645aff              CALL 0x0040fac0
00e69689  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e69691  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e69695  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e6969a  4889c7                  MOV RDI,RAX
00e6969d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e696a5  4889ca                  MOV RDX,RCX
00e696a8  488d0df1de1500          LEA RCX,[0xfc75a0]
00e696af  ffd2                    CALL RDX
00e696b1  4881c4a8000000          ADD RSP,0xa8
00e696b8  5d                      POP RBP
00e696b9  c3                      RET
00e696ba  4881c4a8000000          ADD RSP,0xa8
00e696c1  5d                      POP RBP
00e696c2  c3                      RET
00e696c3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e696c8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e696cd  e86e8660ff              CALL 0x00471d40
00e696d2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e696d7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e696dc  0f1f4000                NOP dword ptr [RAX]
00e696e0  e9dbfdffff              JMP 0x00e694c0
