// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ProcessBrowser.func1
// function_id: FUNC-0xe87380
// entry: 0xe87380  body_end(excl): 0xe876d3
// instructions: 153

00e87380  4c8d642490              LEA R12,[RSP + -0x70]
00e87385  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e87389  0f8625030000            JBE 0x00e876b4
00e8738f  55                      PUSH RBP
00e87390  4889e5                  MOV RBP,RSP
00e87393  4881ece8000000          SUB RSP,0xe8
00e8739a  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e873a2  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e873aa  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e873ae  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e873b6  e8450f65ff              CALL 0x004d8300
00e873bb  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e873c0  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e873c5  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e873cd  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e873d5  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e873dd  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e873e5  e8f6020000              CALL 0x00e876e0
00e873ea  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e873ef  48897c2450              MOV qword ptr [RSP + 0x50],RDI
00e873f4  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e873f9  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e87401  e8fa0e65ff              CALL 0x004d8300
00e87406  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00e8740b  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00e87410  4c8b8424b0000000        MOV R8,qword ptr [RSP + 0xb0]
00e87418  e8230865ff              CALL 0x004d7c40
00e8741d  4889c1                  MOV RCX,RAX
00e87420  48c1f83f                SAR RAX,0x3f
00e87424  4889c2                  MOV RDX,RAX
00e87427  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e87431  4889d3                  MOV RBX,RDX
00e87434  48f7e9                  IMUL RCX
00e87437  48c1fa12                SAR RDX,0x12
00e8743b  4829da                  SUB RDX,RBX
00e8743e  4889d0                  MOV RAX,RDX
00e87441  e85a8858ff              CALL 0x0040fca0
00e87446  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e8744e  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e87455  488d1decc02700          LEA RBX,[0x1103548]
00e8745c  488d3d9d320b00          LEA RDI,[0xf3a700]
00e87463  4889c6                  MOV RSI,RAX
00e87466  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e8746e  b914000000              MOV ECX,0x14
00e87473  ffd2                    CALL RDX
00e87475  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e8747a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e87480  483dc8000000            CMP RAX,0xc8
00e87486  0f841f020000            JZ 0x00e876ab
00e8748c  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e87494  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e8749b  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e874a3  ffd2                    CALL RDX
00e874a5  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e874a9  4889d8                  MOV RAX,RBX
00e874ac  ffd1                    CALL RCX
00e874ae  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e874b6  90                      NOP
00e874b7  bb0c000000              MOV EBX,0xc
00e874bc  488d05da262700          LEA RAX,[0x10f9b9d]
00e874c3  e8389e8bff              CALL 0x00741300
00e874c8  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e874d0  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e874d5  488d0524630c00          LEA RAX,[0xf4d800]
00e874dc  0f1f4000                NOP dword ptr [RAX]
00e874e0  e89bae58ff              CALL 0x00412380
00e874e5  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e874ed  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e874f5  488d0d12ae2800          LEA RCX,[0x111230e]
00e874fc  488908                  MOV qword ptr [RAX],RCX
00e874ff  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e87507  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e8750f  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e87514  488d0545141b00          LEA RAX,[0x1038960]
00e8751b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e87520  e83b0959ff              CALL 0x00417e60
00e87525  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e8752d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e87535  833da420410100          CMP dword ptr [0x022995e0],0x0
00e8753c  750a                    JNZ 0x00e87548
00e8753e  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e87546  eb17                    JMP 0x00e8755f
00e87548  e873c75eff              CALL 0x00473cc0
00e8754d  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e87555  49890b                  MOV qword ptr [R11],RCX
00e87558  488b10                  MOV RDX,qword ptr [RAX]
00e8755b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e8755f  488908                  MOV qword ptr [RAX],RCX
00e87562  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e87567  bb0a000000              MOV EBX,0xa
00e8756c  e8ef5b60ff              CALL 0x0048d160
00e87571  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e8757a  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e87583  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e8758b  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00e87593  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e8759b  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e875a3  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e875a8  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e875b0  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e875b8  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e875c0  e89b43e9ff              CALL 0x00d1b960
00e875c5  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e875cd  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e875d5  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00e875dd  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e875e5  4c8b9424e0000000        MOV R10,qword ptr [RSP + 0xe0]
00e875ed  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e875f5  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e875fa  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00e875ff  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e87607  e8941cfdff              CALL 0x00e592a0
00e8760c  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00e87615  e8068758ff              CALL 0x0040fd20
00e8761a  488d0d9f2e0b00          LEA RCX,[0xf3a4c0]
00e87621  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e87629  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e87631  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e87636  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e8763f  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e87647  31db                    XOR EBX,EBX
00e87649  31c9                    XOR ECX,ECX
00e8764b  31ff                    XOR EDI,EDI
00e8764d  488db424b8000000        LEA RSI,[RSP + 0xb8]
00e87655  41b801000000            MOV R8D,0x1
00e8765b  4d89c1                  MOV R9,R8
00e8765e  6690                    NOP
00e87660  e85be2c4ff              CALL 0x00ad58c0
00e87665  488d0534ff1300          LEA RAX,[0xfc75a0]
00e8766c  488d9c24c8000000        LEA RBX,[RSP + 0xc8]
00e87674  e8478458ff              CALL 0x0040fac0
00e87679  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e87681  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e87685  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00e8768a  4889c7                  MOV RDI,RAX
00e8768d  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e87695  4889ca                  MOV RDX,RCX
00e87698  488d0d01ff1300          LEA RCX,[0xfc75a0]
00e8769f  90                      NOP
00e876a0  ffd2                    CALL RDX
00e876a2  4881c4e8000000          ADD RSP,0xe8
00e876a9  5d                      POP RBP
00e876aa  c3                      RET
00e876ab  4881c4e8000000          ADD RSP,0xe8
00e876b2  5d                      POP RBP
00e876b3  c3                      RET
00e876b4  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e876b9  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e876be  6690                    NOP
00e876c0  e87ba65eff              CALL 0x00471d40
00e876c5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e876ca  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e876cf  e9acfcffff              JMP 0x00e87380
