// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForModifyAssistant.func1
// function_id: FUNC-0xe80720
// entry: 0xe80720  body_end(excl): 0xe80944
// instructions: 109

00e80720  4c8d6424d0              LEA R12,[RSP + -0x30]
00e80725  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e80729  0f86f4010000            JBE 0x00e80923
00e8072f  55                      PUSH RBP
00e80730  4889e5                  MOV RBP,RSP
00e80733  4881eca8000000          SUB RSP,0xa8
00e8073a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e80742  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e8074a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8074e  4889d9                  MOV RCX,RBX
00e80751  4889c3                  MOV RBX,RAX
00e80754  4889d0                  MOV RAX,RDX
00e80757  e804020000              CALL 0x00e80960
00e8075c  0f1f4000                NOP dword ptr [RAX]
00e80760  483dc8000000            CMP RAX,0xc8
00e80766  0f84ae010000            JZ 0x00e8091a
00e8076c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e80771  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e80776  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e8077b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e80780  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e80788  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e8078f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e80797  ffd2                    CALL RDX
00e80799  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e8079d  4889d8                  MOV RAX,RBX
00e807a0  ffd1                    CALL RCX
00e807a2  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e807a7  90                      NOP
00e807a8  bb0c000000              MOV EBX,0xc
00e807ad  488d05e9932700          LEA RAX,[0x10f9b9d]
00e807b4  e8470b8cff              CALL 0x00741300
00e807b9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e807c1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e807c6  488d0533d00c00          LEA RAX,[0xf4d800]
00e807cd  e8ae1b59ff              CALL 0x00412380
00e807d2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e807d7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e807df  488d0d281b2900          LEA RCX,[0x111230e]
00e807e6  488908                  MOV qword ptr [RAX],RCX
00e807e9  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e807ee  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e807f6  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e807fb  488d055e811b00          LEA RAX,[0x1038960]
00e80802  e8597659ff              CALL 0x00417e60
00e80807  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e8080f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e80817  833dc28d410100          CMP dword ptr [0x022995e0],0x0
00e8081e  6690                    NOP
00e80820  7507                    JNZ 0x00e80829
00e80822  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e80827  eb14                    JMP 0x00e8083d
00e80829  e892345fff              CALL 0x00473cc0
00e8082e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e80833  49890b                  MOV qword ptr [R11],RCX
00e80836  488b10                  MOV RDX,qword ptr [RAX]
00e80839  49895308                MOV qword ptr [R11 + 0x8],RDX
00e8083d  488908                  MOV qword ptr [RAX],RCX
00e80840  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e80845  bb0a000000              MOV EBX,0xa
00e8084a  e811c960ff              CALL 0x0048d160
00e8084f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e80854  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e80859  488b0d381b3e01          MOV RCX,qword ptr [0x02262398]
00e80860  488d0559ea1000          LEA RAX,[0xf8f2c0]
00e80867  4889cb                  MOV RBX,RCX
00e8086a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e8086f  e8cc5c59ff              CALL 0x00416540
00e80874  488b18                  MOV RBX,qword ptr [RAX]
00e80877  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e8087b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e80884  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e8088d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e80892  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e8089a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e8089f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e808a7  31c0                    XOR EAX,EAX
00e808a9  488d3d80d3c600          LEA RDI,[0x1aedc30]
00e808b0  be01000000              MOV ESI,0x1
00e808b5  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e808ba  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e808bf  90                      NOP
00e808c0  e85b8c5dff              CALL 0x00459520
00e808c5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e808cd  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e808d5  488d05c46c1400          LEA RAX,[0xfc75a0]
00e808dc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e808e4  e8d7f158ff              CALL 0x0040fac0
00e808e9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e808f1  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e808f5  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e808fa  4889c7                  MOV RDI,RAX
00e808fd  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e80905  4889ca                  MOV RDX,RCX
00e80908  488d0d916c1400          LEA RCX,[0xfc75a0]
00e8090f  ffd2                    CALL RDX
00e80911  4881c4a8000000          ADD RSP,0xa8
00e80918  5d                      POP RBP
00e80919  c3                      RET
00e8091a  4881c4a8000000          ADD RSP,0xa8
00e80921  5d                      POP RBP
00e80922  c3                      RET
00e80923  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e80928  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e8092d  e80e145fff              CALL 0x00471d40
00e80932  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e80937  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e8093c  0f1f4000                NOP dword ptr [RAX]
00e80940  e9dbfdffff              JMP 0x00e80720
