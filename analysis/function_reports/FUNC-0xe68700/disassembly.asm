// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesDoodle.func1
// function_id: FUNC-0xe68700
// entry: 0xe68700  body_end(excl): 0xe68924
// instructions: 109

00e68700  4c8d6424d0              LEA R12,[RSP + -0x30]
00e68705  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e68709  0f86f4010000            JBE 0x00e68903
00e6870f  55                      PUSH RBP
00e68710  4889e5                  MOV RBP,RSP
00e68713  4881eca8000000          SUB RSP,0xa8
00e6871a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e68722  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e6872a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e6872e  4889d9                  MOV RCX,RBX
00e68731  4889c3                  MOV RBX,RAX
00e68734  4889d0                  MOV RAX,RDX
00e68737  e844200000              CALL 0x00e6a780
00e6873c  0f1f4000                NOP dword ptr [RAX]
00e68740  483dc8000000            CMP RAX,0xc8
00e68746  0f84ae010000            JZ 0x00e688fa
00e6874c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e68751  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e68756  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e6875b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e68760  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e68768  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e6876f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e68777  ffd2                    CALL RDX
00e68779  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e6877d  4889d8                  MOV RAX,RBX
00e68780  ffd1                    CALL RCX
00e68782  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e68787  90                      NOP
00e68788  bb0c000000              MOV EBX,0xc
00e6878d  488d0509142900          LEA RAX,[0x10f9b9d]
00e68794  e8678b8dff              CALL 0x00741300
00e68799  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e687a1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e687a6  488d0553500e00          LEA RAX,[0xf4d800]
00e687ad  e8ce9b5aff              CALL 0x00412380
00e687b2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e687b7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e687bf  488d0d489b2a00          LEA RCX,[0x111230e]
00e687c6  488908                  MOV qword ptr [RAX],RCX
00e687c9  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e687ce  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e687d6  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e687db  488d057e011d00          LEA RAX,[0x1038960]
00e687e2  e879f65aff              CALL 0x00417e60
00e687e7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e687ef  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e687f7  833de20d430100          CMP dword ptr [0x022995e0],0x0
00e687fe  6690                    NOP
00e68800  7507                    JNZ 0x00e68809
00e68802  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e68807  eb14                    JMP 0x00e6881d
00e68809  e8b2b460ff              CALL 0x00473cc0
00e6880e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e68813  49890b                  MOV qword ptr [R11],RCX
00e68816  488b10                  MOV RDX,qword ptr [RAX]
00e68819  49895308                MOV qword ptr [R11 + 0x8],RDX
00e6881d  488908                  MOV qword ptr [RAX],RCX
00e68820  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e68825  bb0a000000              MOV EBX,0xa
00e6882a  e8314962ff              CALL 0x0048d160
00e6882f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e68834  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e68839  488b0d589b3f01          MOV RCX,qword ptr [0x02262398]
00e68840  488d05796a1200          LEA RAX,[0xf8f2c0]
00e68847  4889cb                  MOV RBX,RCX
00e6884a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e6884f  e8ecdc5aff              CALL 0x00416540
00e68854  488b18                  MOV RBX,qword ptr [RAX]
00e68857  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e6885b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e68864  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e6886d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e68872  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e6887a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e6887f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e68887  31c0                    XOR EAX,EAX
00e68889  488d3da053c800          LEA RDI,[0x1aedc30]
00e68890  be01000000              MOV ESI,0x1
00e68895  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e6889a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e6889f  90                      NOP
00e688a0  e87b0c5fff              CALL 0x00459520
00e688a5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e688ad  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e688b5  488d05e4ec1500          LEA RAX,[0xfc75a0]
00e688bc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e688c4  e8f7715aff              CALL 0x0040fac0
00e688c9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e688d1  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e688d5  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e688da  4889c7                  MOV RDI,RAX
00e688dd  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e688e5  4889ca                  MOV RDX,RCX
00e688e8  488d0db1ec1500          LEA RCX,[0xfc75a0]
00e688ef  ffd2                    CALL RDX
00e688f1  4881c4a8000000          ADD RSP,0xa8
00e688f8  5d                      POP RBP
00e688f9  c3                      RET
00e688fa  4881c4a8000000          ADD RSP,0xa8
00e68901  5d                      POP RBP
00e68902  c3                      RET
00e68903  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e68908  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6890d  e82e9460ff              CALL 0x00471d40
00e68912  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e68917  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6891c  0f1f4000                NOP dword ptr [RAX]
00e68920  e9dbfdffff              JMP 0x00e68700
