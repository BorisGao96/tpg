// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.getImgUrl
// function_id: FUNC-0xe1e5e0
// entry: 0xe1e5e0  body_end(excl): 0xe1e98e
// instructions: 199

00e1e5e0  4c8da42460ffffff        LEA R12,[RSP + -0xa0]
00e1e5e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e1e5ec  0f8675030000            JBE 0x00e1e967
00e1e5f2  55                      PUSH RBP
00e1e5f3  4889e5                  MOV RBP,RSP
00e1e5f6  4881ec18010000          SUB RSP,0x118
00e1e5fd  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e1e605  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00e1e60d  31c9                    XOR ECX,ECX
00e1e60f  31d2                    XOR EDX,EDX
00e1e611  31f6                    XOR ESI,ESI
00e1e613  488d3da6a74701          LEA RDI,[0x2298dc0]
00e1e61a  4531c0                  XOR R8D,R8D
00e1e61d  eb0d                    JMP 0x00e1e62c
00e1e61f  4883c070                ADD RAX,0x70
00e1e623  48ffc1                  INC RCX
00e1e626  4c89d6                  MOV RSI,R10
00e1e629  4c89cf                  MOV RDI,R9
00e1e62c  4839cb                  CMP RBX,RCX
00e1e62f  7e7c                    JLE 0x00e1e6ad
00e1e631  4989f9                  MOV R9,RDI
00e1e634  488dbc24a8000000        LEA RDI,[RSP + 0xa8]
00e1e63c  4989f2                  MOV R10,RSI
00e1e63f  4889c6                  MOV RSI,RAX
00e1e642  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1e647  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1e64c  e88d6065ff              CALL 0x004746de
00e1e651  488b6d00                MOV RBP,qword ptr [RBP]
00e1e655  4c8d5bff                LEA R11,[RBX + -0x1]
00e1e659  4c39d9                  CMP RCX,R11
00e1e65c  4c0f44c2                CMOVZ R8,RDX
00e1e660  4c8d1d79b91000          LEA R11,[0xf29fe0]
00e1e667  4c399c24b8000000        CMP qword ptr [RSP + 0xb8],R11
00e1e66f  7513                    JNZ 0x00e1e684
00e1e671  4c8ba424c0000000        MOV R12,qword ptr [RSP + 0xc0]
00e1e679  4d8b2c24                MOV R13,qword ptr [R12]
00e1e67d  4d8b642408              MOV R12,qword ptr [R12 + 0x8]
00e1e682  eb0c                    JMP 0x00e1e690
00e1e684  41bc00000000            MOV R12D,0x0
00e1e68a  41bd00000000            MOV R13D,0x0
00e1e690  758d                    JNZ 0x00e1e61f
00e1e692  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e1e697  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e1e69f  4c89642458              MOV qword ptr [RSP + 0x58],R12
00e1e6a4  4c89442440              MOV qword ptr [RSP + 0x40],R8
00e1e6a9  31f6                    XOR ESI,ESI
00e1e6ab  eb55                    JMP 0x00e1e702
00e1e6ad  4889f8                  MOV RAX,RDI
00e1e6b0  4889d3                  MOV RBX,RDX
00e1e6b3  4889f1                  MOV RCX,RSI
00e1e6b6  4c89c7                  MOV RDI,R8
00e1e6b9  4881c418010000          ADD RSP,0x118
00e1e6c0  5d                      POP RBP
00e1e6c1  c3                      RET
00e1e6c2  4c8bac2498000000        MOV R13,qword ptr [RSP + 0x98]
00e1e6ca  4983c510                ADD R13,0x10
00e1e6ce  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e1e6d3  48ffc6                  INC RSI
00e1e6d6  4c8b642458              MOV R12,qword ptr [RSP + 0x58]
00e1e6db  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e1e6e3  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00e1e6e8  4c8d1df1b81000          LEA R11,[0xf29fe0]
00e1e6ef  4989ca                  MOV R10,RCX
00e1e6f2  4989c1                  MOV R9,RAX
00e1e6f5  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e1e6fd  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e1e702  4c39e6                  CMP RSI,R12
00e1e705  0f8d14ffffff            JGE 0x00e1e61f
00e1e70b  4d8b7d00                MOV R15,qword ptr [R13]
00e1e70f  4c8d1deae01600          LEA R11,[0xf8c800]
00e1e716  4d39df                  CMP R15,R11
00e1e719  0f8535020000            JNZ 0x00e1e954
00e1e71f  4889542448              MOV qword ptr [RSP + 0x48],RDX
00e1e724  4889742470              MOV qword ptr [RSP + 0x70],RSI
00e1e729  4c89ac2498000000        MOV qword ptr [RSP + 0x98],R13
00e1e731  4c89542450              MOV qword ptr [RSP + 0x50],R10
00e1e736  4c898c2480000000        MOV qword ptr [RSP + 0x80],R9
00e1e73e  498b5d08                MOV RBX,qword ptr [R13 + 0x8]
00e1e742  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e1e747  4c89d8                  MOV RAX,R11
00e1e74a  488d0df2bd2c00          LEA RCX,[0x10ea543]
00e1e751  bf04000000              MOV EDI,0x4
00e1e756  e8658f5fff              CALL 0x004176c0
00e1e75b  488b10                  MOV RDX,qword ptr [RAX]
00e1e75e  488d355bbd1100          LEA RSI,[0xf3a4c0]
00e1e765  4839f2                  CMP RDX,RSI
00e1e768  741e                    JZ 0x00e1e788
00e1e76a  488d1d4fbd1100          LEA RBX,[0xf3a4c0]
00e1e771  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e1e776  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00e1e77b  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e1e783  e93affffff              JMP 0x00e1e6c2
00e1e788  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e1e78c  4889d0                  MOV RAX,RDX
00e1e78f  488d0d8a31cd00          LEA RCX,[0x1af1920]
00e1e796  e825a15eff              CALL 0x004088c0
00e1e79b  84c0                    TEST AL,AL
00e1e79d  751e                    JNZ 0x00e1e7bd
00e1e79f  488d1d1abd1100          LEA RBX,[0xf3a4c0]
00e1e7a6  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e1e7ab  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00e1e7b0  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e1e7b8  e905ffffff              JMP 0x00e1e6c2
00e1e7bd  488d053ce01600          LEA RAX,[0xf8c800]
00e1e7c4  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e1e7c9  488d0d5c812d00          LEA RCX,[0x10f692c]
00e1e7d0  bf09000000              MOV EDI,0x9
00e1e7d5  e8e68e5fff              CALL 0x004176c0
00e1e7da  48833800                CMP qword ptr [RAX],0x0
00e1e7de  6690                    NOP
00e1e7e0  7523                    JNZ 0x00e1e805
00e1e7e2  488d1dd7bc1100          LEA RBX,[0xf3a4c0]
00e1e7e9  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e1e7ee  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00e1e7f3  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e1e7fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1e800  e9bdfeffff              JMP 0x00e1e6c2
00e1e805  488d05f4df1600          LEA RAX,[0xf8c800]
00e1e80c  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e1e811  488d0d14812d00          LEA RCX,[0x10f692c]
00e1e818  bf09000000              MOV EDI,0x9
00e1e81d  0f1f00                  NOP dword ptr [RAX]
00e1e820  e89b8e5fff              CALL 0x004176c0
00e1e825  488d15d4df1600          LEA RDX,[0xf8c800]
00e1e82c  483910                  CMP qword ptr [RAX],RDX
00e1e82f  7506                    JNZ 0x00e1e837
00e1e831  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00e1e835  eb02                    JMP 0x00e1e839
00e1e837  31f6                    XOR ESI,ESI
00e1e839  4889b42488000000        MOV qword ptr [RSP + 0x88],RSI
00e1e841  4889d0                  MOV RAX,RDX
00e1e844  4889f3                  MOV RBX,RSI
00e1e847  488d0db0b02c00          LEA RCX,[0x10e98fe]
00e1e84e  bf03000000              MOV EDI,0x3
00e1e853  e8688e5fff              CALL 0x004176c0
00e1e858  48833800                CMP qword ptr [RAX],0x0
00e1e85c  751e                    JNZ 0x00e1e87c
00e1e85e  488d1d5bbc1100          LEA RBX,[0xf3a4c0]
00e1e865  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e1e86a  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00e1e86f  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e1e877  e946feffff              JMP 0x00e1e6c2
00e1e87c  488d057ddf1600          LEA RAX,[0xf8c800]
00e1e883  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e1e88b  488d0d6cb02c00          LEA RCX,[0x10e98fe]
00e1e892  bf03000000              MOV EDI,0x3
00e1e897  e8248e5fff              CALL 0x004176c0
00e1e89c  488b10                  MOV RDX,qword ptr [RAX]
00e1e89f  488d1d1abc1100          LEA RBX,[0xf3a4c0]
00e1e8a6  4839da                  CMP RDX,RBX
00e1e8a9  0f8596000000            JNZ 0x00e1e945
00e1e8af  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00e1e8b4  48ffc2                  INC RDX
00e1e8b7  4c8b4008                MOV R8,qword ptr [RAX + 0x8]
00e1e8bb  4d8b08                  MOV R9,qword ptr [R8]
00e1e8be  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e1e8c2  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e1e8c7  4839d1                  CMP RCX,RDX
00e1e8ca  720a                    JC 0x00e1e8d6
00e1e8cc  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e1e8d4  eb3c                    JMP 0x00e1e912
00e1e8d6  4c89442468              MOV qword ptr [RSP + 0x68],R8
00e1e8db  4c898c2490000000        MOV qword ptr [RSP + 0x90],R9
00e1e8e3  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e1e8eb  bf01000000              MOV EDI,0x1
00e1e8f0  4889de                  MOV RSI,RBX
00e1e8f3  4889d3                  MOV RBX,RDX
00e1e8f6  e8e56d63ff              CALL 0x004556e0
00e1e8fb  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e1e900  4c8b8c2490000000        MOV R9,qword ptr [RSP + 0x90]
00e1e908  4889da                  MOV RDX,RBX
00e1e90b  488d1daebb1100          LEA RBX,[0xf3a4c0]
00e1e912  4c8d52ff                LEA R10,[RDX + -0x1]
00e1e916  49c1e204                SHL R10,0x4
00e1e91a  4e89441008              MOV qword ptr [RAX + R10*0x1 + 0x8],R8
00e1e91f  833dbaac470100          CMP dword ptr [0x022995e0],0x0
00e1e926  7410                    JZ 0x00e1e938
00e1e928  e8935365ff              CALL 0x00473cc0
00e1e92d  4d890b                  MOV qword ptr [R11],R9
00e1e930  4e8b0410                MOV R8,qword ptr [RAX + R10*0x1]
00e1e934  4d894308                MOV qword ptr [R11 + 0x8],R8
00e1e938  4e890c10                MOV qword ptr [RAX + R10*0x1],R9
00e1e93c  0f1f4000                NOP dword ptr [RAX]
00e1e940  e97dfdffff              JMP 0x00e1e6c2
00e1e945  4889d0                  MOV RAX,RDX
00e1e948  488d0dd1611500          LEA RCX,[0xf74b20]
00e1e94f  e8ec0f5fff              CALL 0x0040f940
00e1e954  4c89f8                  MOV RAX,R15
00e1e957  4c89db                  MOV RBX,R11
00e1e95a  488d0dbf611500          LEA RCX,[0xf74b20]
00e1e961  e8da0f5fff              CALL 0x0040f940
00e1e967  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e1e96c  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e1e971  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e1e976  e8653465ff              CALL 0x00471de0
00e1e97b  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e1e980  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e1e985  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e1e98a  e951fcffff              JMP 0x00e1e5e0
