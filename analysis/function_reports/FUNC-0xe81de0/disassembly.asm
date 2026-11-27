// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForCreateThread
// function_id: FUNC-0xe81de0
// entry: 0xe81de0  body_end(excl): 0xe82544
// instructions: 378

00e81de0  4c8d642498              LEA R12,[RSP + -0x68]
00e81de5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e81de9  0f862a070000            JBE 0x00e82519
00e81def  55                      PUSH RBP
00e81df0  4889e5                  MOV RBP,RSP
00e81df3  4881ece0000000          SUB RSP,0xe0
00e81dfa  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e81e02  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e81e0a  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e81e11  4889c8                  MOV RAX,RCX
00e81e14  ffd2                    CALL RDX
00e81e16  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e81e1b  7508                    JNZ 0x00e81e25
00e81e1d  31c9                    XOR ECX,ECX
00e81e1f  31db                    XOR EBX,EBX
00e81e21  31c0                    XOR EAX,EAX
00e81e23  eb42                    JMP 0x00e81e67
00e81e25  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e81e2d  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e81e34  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e81e3c  ffd2                    CALL RDX
00e81e3e  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e81e42  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e81e46  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e81e4e  488d054b3c1200          LEA RAX,[0xfa5aa0]
00e81e55  e826e058ff              CALL 0x0040fe80
00e81e5a  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e81e62  e8b9fc5fff              CALL 0x00481b20
00e81e67  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e81e6c  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e81e71  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e81e76  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e81e7e  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e81e85  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e81e8d  ffd6                    CALL RSI
00e81e8f  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e81e97  488d0542891800          LEA RAX,[0x100a7e0]
00e81e9e  6690                    NOP
00e81ea0  e8db0459ff              CALL 0x00412380
00e81ea5  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e81eaa  48894808                MOV qword ptr [RAX + 0x8],RCX
00e81eae  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e81eb3  48895010                MOV qword ptr [RAX + 0x10],RDX
00e81eb7  833d2277410100          CMP dword ptr [0x022995e0],0x0
00e81ebe  6690                    NOP
00e81ec0  7507                    JNZ 0x00e81ec9
00e81ec2  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e81ec7  eb0d                    JMP 0x00e81ed6
00e81ec9  e8d21d5fff              CALL 0x00473ca0
00e81ece  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e81ed3  498933                  MOV qword ptr [R11],RSI
00e81ed6  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e81edb  488930                  MOV qword ptr [RAX],RSI
00e81ede  488d1dbb4bc700          LEA RBX,[0x1af6aa0]
00e81ee5  4889c1                  MOV RCX,RAX
00e81ee8  488d05b1401200          LEA RAX,[0xfa5fa0]
00e81eef  e88ce058ff              CALL 0x0040ff80
00e81ef4  4885c0                  TEST RAX,RAX
00e81ef7  7442                    JZ 0x00e81f3b
00e81ef9  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00e81f02  488d0d974bc700          LEA RCX,[0x1af6aa0]
00e81f09  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e81f11  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e81f16  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e81f1e  488d05bb7f1800          LEA RAX,[0x1009ee0]
00e81f25  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e81f2d  e88edb58ff              CALL 0x0040fac0
00e81f32  488d0d5f94c700          LEA RCX,[0x1afb398]
00e81f39  eb40                    JMP 0x00e81f7b
00e81f3b  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00e81f44  488d0d554bc700          LEA RCX,[0x1af6aa0]
00e81f4b  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e81f53  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e81f58  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e81f60  488d0519ab1700          LEA RAX,[0xffca80]
00e81f67  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e81f6f  e84cdb58ff              CALL 0x0040fac0
00e81f74  488d0d4594c700          LEA RCX,[0x1afb3c0]
00e81f7b  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e81f83  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e81f87  833d5276410100          CMP dword ptr [0x022995e0],0x0
00e81f8e  7410                    JZ 0x00e81fa0
00e81f90  e82b1d5fff              CALL 0x00473cc0
00e81f95  498903                  MOV qword ptr [R11],RAX
00e81f98  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e81f9c  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e81fa0  48894248                MOV qword ptr [RDX + 0x48],RAX
00e81fa4  488d05f5581400          LEA RAX,[0xfc78a0]
00e81fab  e8d00359ff              CALL 0x00412380
00e81fb0  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e81fb8  48c70000000000          MOV qword ptr [RAX],0x0
00e81fbf  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e81fc7  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e81fce  488d1d4b490900          LEA RBX,[0xf16920]
00e81fd5  4889c6                  MOV RSI,RAX
00e81fd8  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e81fe0  4889f1                  MOV RCX,RSI
00e81fe3  ffd2                    CALL RDX
00e81fe5  4885c0                  TEST RAX,RAX
00e81fe8  0f854c010000            JNZ 0x00e8213a
00e81fee  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e81ff6  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e81ffd  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e82005  ffd2                    CALL RDX
00e82007  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e8200f  488d05ca871800          LEA RAX,[0x100a7e0]
00e82016  e8650359ff              CALL 0x00412380
00e8201b  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e82020  48894808                MOV qword ptr [RAX + 0x8],RCX
00e82024  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e82029  48894810                MOV qword ptr [RAX + 0x10],RCX
00e8202d  833dac75410100          CMP dword ptr [0x022995e0],0x0
00e82034  750a                    JNZ 0x00e82040
00e82036  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e8203b  eb10                    JMP 0x00e8204d
00e82040  e85b1c5fff              CALL 0x00473ca0
00e82045  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e8204a  498913                  MOV qword ptr [R11],RDX
00e8204d  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e82052  488910                  MOV qword ptr [RAX],RDX
00e82055  488d1d444ac700          LEA RBX,[0x1af6aa0]
00e8205c  4889c1                  MOV RCX,RAX
00e8205f  488d053a3f1200          LEA RAX,[0xfa5fa0]
00e82066  e815df58ff              CALL 0x0040ff80
00e8206b  4885c0                  TEST RAX,RAX
00e8206e  743e                    JZ 0x00e820ae
00e82070  488d0d294ac700          LEA RCX,[0x1af6aa0]
00e82077  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e8207f  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e82084  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e8208c  488d054d7e1800          LEA RAX,[0x1009ee0]
00e82093  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e8209b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e820a0  e81bda58ff              CALL 0x0040fac0
00e820a5  488d0dec92c700          LEA RCX,[0x1afb398]
00e820ac  eb37                    JMP 0x00e820e5
00e820ae  488d0deb49c700          LEA RCX,[0x1af6aa0]
00e820b5  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e820bd  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e820c2  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e820ca  488d05afa91700          LEA RAX,[0xffca80]
00e820d1  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e820d9  e8e2d958ff              CALL 0x0040fac0
00e820de  488d0ddb92c700          LEA RCX,[0x1afb3c0]
00e820e5  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e820ed  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e820f1  833de874410100          CMP dword ptr [0x022995e0],0x0
00e820f8  7410                    JZ 0x00e8210a
00e820fa  e8c11b5fff              CALL 0x00473cc0
00e820ff  498903                  MOV qword ptr [R11],RAX
00e82102  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e82106  49897308                MOV qword ptr [R11 + 0x8],RSI
00e8210a  48894248                MOV qword ptr [RDX + 0x48],RAX
00e8210e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e82116  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e8211a  488b32                  MOV RSI,qword ptr [RDX]
00e8211d  0f1f00                  NOP dword ptr [RAX]
00e82120  4885db                  TEST RBX,RBX
00e82123  740a                    JZ 0x00e8212f
00e82125  4889f7                  MOV RDI,RSI
00e82128  31c0                    XOR EAX,EAX
00e8212a  e95b030000              JMP 0x00e8248a
00e8212f  31c0                    XOR EAX,EAX
00e82131  31c9                    XOR ECX,ECX
00e82133  31ff                    XOR EDI,EDI
00e82135  e91b010000              JMP 0x00e82255
00e8213a  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e8213e  4889d8                  MOV RAX,RBX
00e82141  ffd1                    CALL RCX
00e82143  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e8214b  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e82150  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e82158  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e8215f  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e82167  ffd2                    CALL RDX
00e82169  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e82171  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e82176  488d05a3a10c00          LEA RAX,[0xf4c320]
00e8217d  0f1f00                  NOP dword ptr [RAX]
00e82180  e8fb0159ff              CALL 0x00412380
00e82185  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e8218d  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e82192  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00e8219a  e881db58ff              CALL 0x0040fd20
00e8219f  488d0d1a830b00          LEA RCX,[0xf3a4c0]
00e821a6  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e821ae  48890a                  MOV qword ptr [RDX],RCX
00e821b1  833d2874410100          CMP dword ptr [0x022995e0],0x0
00e821b8  7410                    JZ 0x00e821ca
00e821ba  e8011b5fff              CALL 0x00473cc0
00e821bf  498903                  MOV qword ptr [R11],RAX
00e821c2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e821c6  49897308                MOV qword ptr [R11 + 0x8],RSI
00e821ca  48894208                MOV qword ptr [RDX + 0x8],RAX
00e821ce  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e821d6  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00e821db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e821e0  e83bdb58ff              CALL 0x0040fd20
00e821e5  488d0dd4820b00          LEA RCX,[0xf3a4c0]
00e821ec  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e821f4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e821f8  833de173410100          CMP dword ptr [0x022995e0],0x0
00e821ff  90                      NOP
00e82200  7410                    JZ 0x00e82212
00e82202  e8b91a5fff              CALL 0x00473cc0
00e82207  498903                  MOV qword ptr [R11],RAX
00e8220a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e8220e  4d894308                MOV qword ptr [R11 + 0x8],R8
00e82212  48894218                MOV qword ptr [RDX + 0x18],RAX
00e82216  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e8221e  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e82226  4889d1                  MOV RCX,RDX
00e82229  bf02000000              MOV EDI,0x2
00e8222e  4889fe                  MOV RSI,RDI
00e82231  e86a9ce9ff              CALL 0x00d1bea0
00e82236  b890010000              MOV EAX,0x190
00e8223b  bbe9030000              MOV EBX,0x3e9
00e82240  488d0d95772900          LEA RCX,[0x11199dc]
00e82247  bf24000000              MOV EDI,0x24
00e8224c  4881c4e0000000          ADD RSP,0xe0
00e82253  5d                      POP RBP
00e82254  c3                      RET
00e82255  84c0                    TEST AL,AL
00e82257  0f84a9000000            JZ 0x00e82306
00e8225d  48894c2428              MOV qword ptr [RSP + 0x28],RCX
00e82262  48897c2450              MOV qword ptr [RSP + 0x50],RDI
00e82267  488d05b2a00c00          LEA RAX,[0xf4c320]
00e8226e  e80d0159ff              CALL 0x00412380
00e82273  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e82278  488d0d41820b00          LEA RCX,[0xf3a4c0]
00e8227f  488908                  MOV qword ptr [RAX],RCX
00e82282  488d15b7f7c600          LEA RDX,[0x1af1a40]
00e82289  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8228d  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e82292  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e82297  e884da58ff              CALL 0x0040fd20
00e8229c  488d0d1d820b00          LEA RCX,[0xf3a4c0]
00e822a3  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e822a8  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e822ac  833d2d73410100          CMP dword ptr [0x022995e0],0x0
00e822b3  7410                    JZ 0x00e822c5
00e822b5  e8061a5fff              CALL 0x00473cc0
00e822ba  498903                  MOV qword ptr [R11],RAX
00e822bd  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e822c1  4d894308                MOV qword ptr [R11 + 0x8],R8
00e822c5  48894218                MOV qword ptr [RDX + 0x18],RAX
00e822c9  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e822d1  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e822d9  4889d1                  MOV RCX,RDX
00e822dc  bf02000000              MOV EDI,0x2
00e822e1  4889fe                  MOV RSI,RDI
00e822e4  e8b79be9ff              CALL 0x00d1bea0
00e822e9  b890010000              MOV EAX,0x190
00e822ee  bbe9030000              MOV EBX,0x3e9
00e822f3  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e822f8  488b7c2428              MOV RDI,qword ptr [RSP + 0x28]
00e822fd  4881c4e0000000          ADD RSP,0xe0
00e82304  5d                      POP RBP
00e82305  c3                      RET
00e82306  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e8230a  4889b424c8000000        MOV qword ptr [RSP + 0xc8],RSI
00e82312  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00e8231a  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e82322  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e8232a  e891da58ff              CALL 0x0040fdc0
00e8232f  4889c3                  MOV RBX,RAX
00e82332  488d0567551400          LEA RAX,[0xfc78a0]
00e82339  e822f969ff              CALL 0x00521c60
00e8233e  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e82343  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e82348  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e8234d  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e82355  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e8235c  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e82364  ffd2                    CALL RDX
00e82366  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e8236e  488d056b841800          LEA RAX,[0x100a7e0]
00e82375  e8060059ff              CALL 0x00412380
00e8237a  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00e8237f  48895008                MOV qword ptr [RAX + 0x8],RDX
00e82383  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e82388  48895010                MOV qword ptr [RAX + 0x10],RDX
00e8238c  833d4d72410100          CMP dword ptr [0x022995e0],0x0
00e82393  750b                    JNZ 0x00e823a0
00e82395  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e8239a  eb11                    JMP 0x00e823ad
00e823a0  e8fb185fff              CALL 0x00473ca0
00e823a5  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e823aa  498913                  MOV qword ptr [R11],RDX
00e823ad  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e823b2  488910                  MOV qword ptr [RAX],RDX
00e823b5  488d1de446c700          LEA RBX,[0x1af6aa0]
00e823bc  4889c1                  MOV RCX,RAX
00e823bf  488d05da3b1200          LEA RAX,[0xfa5fa0]
00e823c6  e8b5db58ff              CALL 0x0040ff80
00e823cb  4885c0                  TEST RAX,RAX
00e823ce  743e                    JZ 0x00e8240e
00e823d0  488d0dc946c700          LEA RCX,[0x1af6aa0]
00e823d7  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e823df  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e823e4  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e823ec  488d05ed7a1800          LEA RAX,[0x1009ee0]
00e823f3  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e823fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e82400  e8bbd658ff              CALL 0x0040fac0
00e82405  488d0d8c8fc700          LEA RCX,[0x1afb398]
00e8240c  eb37                    JMP 0x00e82445
00e8240e  488d0d8b46c700          LEA RCX,[0x1af6aa0]
00e82415  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e8241d  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e82422  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e8242a  488d054fa61700          LEA RAX,[0xffca80]
00e82431  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e82439  e882d658ff              CALL 0x0040fac0
00e8243e  488d0d7b8fc700          LEA RCX,[0x1afb3c0]
00e82445  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e8244d  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e82451  833d8871410100          CMP dword ptr [0x022995e0],0x0
00e82458  7410                    JZ 0x00e8246a
00e8245a  e861185fff              CALL 0x00473cc0
00e8245f  498903                  MOV qword ptr [R11],RAX
00e82462  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e82466  49897308                MOV qword ptr [R11 + 0x8],RSI
00e8246a  48894248                MOV qword ptr [RDX + 0x48],RAX
00e8246e  b8c8000000              MOV EAX,0xc8
00e82473  31db                    XOR EBX,EBX
00e82475  31c9                    XOR ECX,ECX
00e82477  4889df                  MOV RDI,RBX
00e8247a  4881c4e0000000          ADD RSP,0xe0
00e82481  5d                      POP RBP
00e82482  c3                      RET
00e82483  498d7020                LEA RSI,[R8 + 0x20]
00e82487  48ffc0                  INC RAX
00e8248a  4839d8                  CMP RAX,RBX
00e8248d  7d7c                    JGE 0x00e8250b
00e8248f  4989f0                  MOV R8,RSI
00e82492  4c8b4e08                MOV R9,qword ptr [RSI + 0x8]
00e82496  4c8b16                  MOV R10,qword ptr [RSI]
00e82499  4983f904                CMP R9,0x4
00e8249d  7509                    JNZ 0x00e824a8
00e8249f  41813a75736572          CMP dword ptr [R10],0x72657375
00e824a6  741e                    JZ 0x00e824c6
00e824a8  4983f909                CMP R9,0x9
00e824ac  752b                    JNZ 0x00e824d9
00e824ae  49b9617373697374616e    MOV R9,0x6e61747369737361
00e824b8  4d390a                  CMP qword ptr [R10],R9
00e824bb  751c                    JNZ 0x00e824d9
00e824bd  41807a0874              CMP byte ptr [R10 + 0x8],0x74
00e824c2  740c                    JZ 0x00e824d0
00e824c4  eb13                    JMP 0x00e824d9
00e824c6  49b9617373697374616e    MOV R9,0x6e61747369737361
00e824d0  48837e1800              CMP qword ptr [RSI + 0x18],0x0
00e824d5  75ac                    JNZ 0x00e82483
00e824d7  eb19                    JMP 0x00e824f2
00e824d9  4889fe                  MOV RSI,RDI
00e824dc  b801000000              MOV EAX,0x1
00e824e1  b926000000              MOV ECX,0x26
00e824e6  488d3d57a42900          LEA RDI,[0x111c944]
00e824ed  e963fdffff              JMP 0x00e82255
00e824f2  4889fe                  MOV RSI,RDI
00e824f5  b801000000              MOV EAX,0x1
00e824fa  b919000000              MOV ECX,0x19
00e824ff  488d3d3c782800          LEA RDI,[0x1109d42]
00e82506  e94afdffff              JMP 0x00e82255
00e8250b  4889fe                  MOV RSI,RDI
00e8250e  31c0                    XOR EAX,EAX
00e82510  31c9                    XOR ECX,ECX
00e82512  31ff                    XOR EDI,EDI
00e82514  e93cfdffff              JMP 0x00e82255
00e82519  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e8251e  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e82523  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e82528  e8b3f85eff              CALL 0x00471de0
00e8252d  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e82532  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e82537  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e8253c  0f1f4000                NOP dword ptr [RAX]
00e82540  e99bf8ffff              JMP 0x00e81de0
