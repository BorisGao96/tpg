// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).IncrBy
// function_id: FUNC-0xa5f620
// entry: 0xa5f620  body_end(excl): 0xa5f82c
// instructions: 94

00a5f620  4c8d6424c8              LEA R12,[RSP + -0x38]
00a5f625  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00a5f629  0f86ac010000            JBE 0x00a5f7db
00a5f62f  55                      PUSH RBP
00a5f630  4889e5                  MOV RBP,RSP
00a5f633  4881ecb0000000          SUB RSP,0xb0
00a5f63a  66440fd6bc24a8000000    MOVQ qword ptr [RSP + 0xa8],XMM15
00a5f644  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00a5f64c  4889b424e0000000        MOV qword ptr [RSP + 0xe0],RSI
00a5f654  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00a5f659  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00a5f661  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00a5f669  4c898424e8000000        MOV qword ptr [RSP + 0xe8],R8
00a5f671  c644243700              MOV byte ptr [RSP + 0x37],0x0
00a5f676  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00a5f67f  90                      NOP
00a5f680  e87b8ca7ff              CALL 0x004d8300
00a5f685  4889442450              MOV qword ptr [RSP + 0x50],RAX
00a5f68a  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00a5f68f  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00a5f694  90                      NOP
00a5f695  488d05c4765800          LEA RAX,[0xfe6d60]
00a5f69c  0f1f4000                NOP dword ptr [RAX]
00a5f6a0  e8db2c9bff              CALL 0x00412380
00a5f6a5  4889442460              MOV qword ptr [RSP + 0x60],RAX
00a5f6aa  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00a5f6b0  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00a5f6b6  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00a5f6bf  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00a5f6c8  488d0d71010000          LEA RCX,[0xa5f840]
00a5f6cf  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00a5f6d4  4889442478              MOV qword ptr [RSP + 0x78],RAX
00a5f6d9  488bb424d0000000        MOV RSI,qword ptr [RSP + 0xd0]
00a5f6e1  4889b42488000000        MOV qword ptr [RSP + 0x88],RSI
00a5f6e9  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00a5f6f1  4889bc2480000000        MOV qword ptr [RSP + 0x80],RDI
00a5f6f9  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00a5f6fe  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00a5f706  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00a5f70b  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00a5f713  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00a5f718  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00a5f720  488d4c2470              LEA RCX,[RSP + 0x70]
00a5f725  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00a5f72d  c644243701              MOV byte ptr [RSP + 0x37],0x1
00a5f732  31c9                    XOR ECX,ECX
00a5f734  eb33                    JMP 0x00a5f769
00a5f736  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00a5f73b  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00a5f743  488b14cb                MOV RDX,qword ptr [RBX + RCX*0x8]
00a5f747  488b32                  MOV RSI,qword ptr [RDX]
00a5f74a  ffd6                    CALL RSI
00a5f74c  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00a5f751  48ffc1                  INC RCX
00a5f754  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00a5f759  488bb424d0000000        MOV RSI,qword ptr [RSP + 0xd0]
00a5f761  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00a5f769  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00a5f771  4939c9                  CMP R9,RCX
00a5f774  7fc0                    JG 0x00a5f736
00a5f776  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00a5f77e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00a5f782  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5f786  488d1d3b110a01          LEA RBX,[0x1b008c8]
00a5f78d  488d0d2c968301          LEA RCX,[0x2298dc0]
00a5f794  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00a5f799  e8c206f2ff              CALL 0x0097fe60
00a5f79e  488b5048                MOV RDX,qword ptr [RAX + 0x48]
00a5f7a2  4889542438              MOV qword ptr [RSP + 0x38],RDX
00a5f7a7  c644243700              MOV byte ptr [RSP + 0x37],0x0
00a5f7ac  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00a5f7b4  4c8b0a                  MOV R9,qword ptr [RDX]
00a5f7b7  41ffd1                  CALL R9
00a5f7ba  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00a5f7bf  4881c4b0000000          ADD RSP,0xb0
00a5f7c6  5d                      POP RBP
00a5f7c7  c3                      RET
00a5f7db  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5f7e0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5f7e5  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5f7ea  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5f7ef  4889742428              MOV qword ptr [RSP + 0x28],RSI
00a5f7f4  4c89442430              MOV qword ptr [RSP + 0x30],R8
00a5f7f9  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00a5f7fe  6690                    NOP
00a5f800  e8db25a1ff              CALL 0x00471de0
00a5f805  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5f80a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5f80f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5f814  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5f819  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00a5f81e  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00a5f823  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00a5f828  e9f3fdffff              JMP 0x00a5f620
