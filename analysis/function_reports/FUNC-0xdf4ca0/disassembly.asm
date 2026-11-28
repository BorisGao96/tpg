// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.New
// function_id: FUNC-0xdf4ca0
// entry: 0xdf4ca0  body_end(excl): 0xdf5424
// instructions: 388

00df4ca0  4c8d6424f0              LEA R12,[RSP + -0x10]
00df4ca5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df4ca9  0f864e070000            JBE 0x00df53fd
00df4caf  55                      PUSH RBP
00df4cb0  4889e5                  MOV RBP,RSP
00df4cb3  4881ec88000000          SUB RSP,0x88
00df4cba  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00df4cc2  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00df4cca  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00df4cd2  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00df4cda  90                      NOP
00df4cdb  488d053e2a1d00          LEA RAX,[0xfc7720]
00df4ce2  e899d661ff              CALL 0x00412380
00df4ce7  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df4cef  488908                  MOV qword ptr [RAX],RCX
00df4cf2  833de7484a0100          CMP dword ptr [0x022995e0],0x0
00df4cf9  750a                    JNZ 0x00df4d05
00df4cfb  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4d03  eb10                    JMP 0x00df4d15
00df4d05  e896ef67ff              CALL 0x00473ca0
00df4d0a  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4d12  498913                  MOV qword ptr [R11],RDX
00df4d15  4889442478              MOV qword ptr [RSP + 0x78],RAX
00df4d1a  48895008                MOV qword ptr [RAX + 0x8],RDX
00df4d1e  488d05fb9b1f00          LEA RAX,[0xfee920]
00df4d25  e856d661ff              CALL 0x00412380
00df4d2a  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df4d32  488908                  MOV qword ptr [RAX],RCX
00df4d35  833da4484a0100          CMP dword ptr [0x022995e0],0x0
00df4d3c  750a                    JNZ 0x00df4d48
00df4d3e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4d46  eb10                    JMP 0x00df4d58
00df4d48  e853ef67ff              CALL 0x00473ca0
00df4d4d  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4d55  498913                  MOV qword ptr [R11],RDX
00df4d58  48895008                MOV qword ptr [RAX + 0x8],RDX
00df4d5c  488d1de50ad100          LEA RBX,[0x1b05848]
00df4d63  48895810                MOV qword ptr [RAX + 0x10],RBX
00df4d67  833d72484a0100          CMP dword ptr [0x022995e0],0x0
00df4d6e  7507                    JNZ 0x00df4d77
00df4d70  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00df4d75  eb0d                    JMP 0x00df4d84
00df4d77  e824ef67ff              CALL 0x00473ca0
00df4d7c  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00df4d81  498933                  MOV qword ptr [R11],RSI
00df4d84  4889442470              MOV qword ptr [RSP + 0x70],RAX
00df4d89  48897018                MOV qword ptr [RAX + 0x18],RSI
00df4d8d  488d058ce11f00          LEA RAX,[0xff2f20]
00df4d94  e8e7d561ff              CALL 0x00412380
00df4d99  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df4da1  488908                  MOV qword ptr [RAX],RCX
00df4da4  833d35484a0100          CMP dword ptr [0x022995e0],0x0
00df4dab  750a                    JNZ 0x00df4db7
00df4dad  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4db5  eb10                    JMP 0x00df4dc7
00df4db7  e8e4ee67ff              CALL 0x00473ca0
00df4dbc  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4dc4  498913                  MOV qword ptr [R11],RDX
00df4dc7  48895008                MOV qword ptr [RAX + 0x8],RDX
00df4dcb  488d1d760ad100          LEA RBX,[0x1b05848]
00df4dd2  48895810                MOV qword ptr [RAX + 0x10],RBX
00df4dd6  833d03484a0100          CMP dword ptr [0x022995e0],0x0
00df4ddd  7507                    JNZ 0x00df4de6
00df4ddf  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00df4de4  eb0d                    JMP 0x00df4df3
00df4de6  e8b5ee67ff              CALL 0x00473ca0
00df4deb  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00df4df0  498933                  MOV qword ptr [R11],RSI
00df4df3  4889442468              MOV qword ptr [RSP + 0x68],RAX
00df4df8  48897018                MOV qword ptr [RAX + 0x18],RSI
00df4dfc  488d051d7b1d00          LEA RAX,[0xfcc920]
00df4e03  e878d561ff              CALL 0x00412380
00df4e08  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df4e10  488908                  MOV qword ptr [RAX],RCX
00df4e13  833dc6474a0100          CMP dword ptr [0x022995e0],0x0
00df4e1a  750a                    JNZ 0x00df4e26
00df4e1c  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4e24  eb10                    JMP 0x00df4e36
00df4e26  e875ee67ff              CALL 0x00473ca0
00df4e2b  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4e33  498913                  MOV qword ptr [R11],RDX
00df4e36  4889442460              MOV qword ptr [RSP + 0x60],RAX
00df4e3b  48895008                MOV qword ptr [RAX + 0x8],RDX
00df4e3f  488d05da791d00          LEA RAX,[0xfcc820]
00df4e46  e835d561ff              CALL 0x00412380
00df4e4b  4889442458              MOV qword ptr [RSP + 0x58],RAX
00df4e50  48c70000000000          MOV qword ptr [RAX],0x0
00df4e57  488d0542301d00          LEA RAX,[0xfc7ea0]
00df4e5e  6690                    NOP
00df4e60  e81bd561ff              CALL 0x00412380
00df4e65  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df4e6d  488908                  MOV qword ptr [RAX],RCX
00df4e70  833d69474a0100          CMP dword ptr [0x022995e0],0x0
00df4e77  750a                    JNZ 0x00df4e83
00df4e79  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4e81  eb10                    JMP 0x00df4e93
00df4e83  e818ee67ff              CALL 0x00473ca0
00df4e88  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4e90  498913                  MOV qword ptr [R11],RDX
00df4e93  4889442450              MOV qword ptr [RSP + 0x50],RAX
00df4e98  48895008                MOV qword ptr [RAX + 0x8],RDX
00df4e9c  488d05fd7a1d00          LEA RAX,[0xfcc9a0]
00df4ea3  e8d8d461ff              CALL 0x00412380
00df4ea8  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df4eb0  488908                  MOV qword ptr [RAX],RCX
00df4eb3  833d26474a0100          CMP dword ptr [0x022995e0],0x0
00df4eba  750a                    JNZ 0x00df4ec6
00df4ebc  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4ec4  eb10                    JMP 0x00df4ed6
00df4ec6  e8d5ed67ff              CALL 0x00473ca0
00df4ecb  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4ed3  498913                  MOV qword ptr [R11],RDX
00df4ed6  4889442448              MOV qword ptr [RSP + 0x48],RAX
00df4edb  48895008                MOV qword ptr [RAX + 0x8],RDX
00df4edf  488d05ba301d00          LEA RAX,[0xfc7fa0]
00df4ee6  e895d461ff              CALL 0x00412380
00df4eeb  488d0d5609d100          LEA RCX,[0x1b05848]
00df4ef2  488908                  MOV qword ptr [RAX],RCX
00df4ef5  833de4464a0100          CMP dword ptr [0x022995e0],0x0
00df4efc  7507                    JNZ 0x00df4f05
00df4efe  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00df4f03  eb0d                    JMP 0x00df4f12
00df4f05  e896ed67ff              CALL 0x00473ca0
00df4f0a  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00df4f0f  498913                  MOV qword ptr [R11],RDX
00df4f12  4889442440              MOV qword ptr [RSP + 0x40],RAX
00df4f17  48895008                MOV qword ptr [RAX + 0x8],RDX
00df4f1b  488d053ea01f00          LEA RAX,[0xfeef60]
00df4f22  e859d461ff              CALL 0x00412380
00df4f27  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df4f2f  488908                  MOV qword ptr [RAX],RCX
00df4f32  833da7464a0100          CMP dword ptr [0x022995e0],0x0
00df4f39  750a                    JNZ 0x00df4f45
00df4f3b  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4f43  eb10                    JMP 0x00df4f55
00df4f45  e856ed67ff              CALL 0x00473ca0
00df4f4a  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4f52  498913                  MOV qword ptr [R11],RDX
00df4f55  48895008                MOV qword ptr [RAX + 0x8],RDX
00df4f59  488d1de808d100          LEA RBX,[0x1b05848]
00df4f60  48895810                MOV qword ptr [RAX + 0x10],RBX
00df4f64  833d75464a0100          CMP dword ptr [0x022995e0],0x0
00df4f6b  7507                    JNZ 0x00df4f74
00df4f6d  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00df4f72  eb0d                    JMP 0x00df4f81
00df4f74  e827ed67ff              CALL 0x00473ca0
00df4f79  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00df4f7e  498933                  MOV qword ptr [R11],RSI
00df4f81  4889442438              MOV qword ptr [RSP + 0x38],RAX
00df4f86  48897018                MOV qword ptr [RAX + 0x18],RSI
00df4f8a  488d050f781d00          LEA RAX,[0xfcc7a0]
00df4f91  e8ead361ff              CALL 0x00412380
00df4f96  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df4f9e  488908                  MOV qword ptr [RAX],RCX
00df4fa1  833d38464a0100          CMP dword ptr [0x022995e0],0x0
00df4fa8  750a                    JNZ 0x00df4fb4
00df4faa  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4fb2  eb10                    JMP 0x00df4fc4
00df4fb4  e8e7ec67ff              CALL 0x00473ca0
00df4fb9  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4fc1  498913                  MOV qword ptr [R11],RDX
00df4fc4  4889442430              MOV qword ptr [RSP + 0x30],RAX
00df4fc9  48895008                MOV qword ptr [RAX + 0x8],RDX
00df4fcd  488d054c771d00          LEA RAX,[0xfcc720]
00df4fd4  e8a7d361ff              CALL 0x00412380
00df4fd9  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df4fe1  488908                  MOV qword ptr [RAX],RCX
00df4fe4  833df5454a0100          CMP dword ptr [0x022995e0],0x0
00df4feb  750a                    JNZ 0x00df4ff7
00df4fed  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df4ff5  eb10                    JMP 0x00df5007
00df4ff7  e8a4ec67ff              CALL 0x00473ca0
00df4ffc  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df5004  498913                  MOV qword ptr [R11],RDX
00df5007  4889442428              MOV qword ptr [RSP + 0x28],RAX
00df500c  48895008                MOV qword ptr [RAX + 0x8],RDX
00df5010  488d05892b1d00          LEA RAX,[0xfc7ba0]
00df5017  e864d361ff              CALL 0x00412380
00df501c  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df5024  488908                  MOV qword ptr [RAX],RCX
00df5027  833db2454a0100          CMP dword ptr [0x022995e0],0x0
00df502e  750a                    JNZ 0x00df503a
00df5030  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df5038  eb10                    JMP 0x00df504a
00df503a  e861ec67ff              CALL 0x00473ca0
00df503f  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df5047  498913                  MOV qword ptr [R11],RDX
00df504a  4889442420              MOV qword ptr [RSP + 0x20],RAX
00df504f  48895008                MOV qword ptr [RAX + 0x8],RDX
00df5053  488d05462d1d00          LEA RAX,[0xfc7da0]
00df505a  e821d361ff              CALL 0x00412380
00df505f  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df5067  488908                  MOV qword ptr [RAX],RCX
00df506a  833d6f454a0100          CMP dword ptr [0x022995e0],0x0
00df5071  750d                    JNZ 0x00df5080
00df5073  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df507b  eb13                    JMP 0x00df5090
00df5080  e81bec67ff              CALL 0x00473ca0
00df5085  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df508d  498913                  MOV qword ptr [R11],RDX
00df5090  4889442418              MOV qword ptr [RSP + 0x18],RAX
00df5095  48895008                MOV qword ptr [RAX + 0x8],RDX
00df5099  488d05802c1d00          LEA RAX,[0xfc7d20]
00df50a0  e8dbd261ff              CALL 0x00412380
00df50a5  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df50ad  488908                  MOV qword ptr [RAX],RCX
00df50b0  833d29454a0100          CMP dword ptr [0x022995e0],0x0
00df50b7  750a                    JNZ 0x00df50c3
00df50b9  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df50c1  eb10                    JMP 0x00df50d3
00df50c3  e8d8eb67ff              CALL 0x00473ca0
00df50c8  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df50d0  498913                  MOV qword ptr [R11],RDX
00df50d3  4889442410              MOV qword ptr [RSP + 0x10],RAX
00df50d8  48895008                MOV qword ptr [RAX + 0x8],RDX
00df50dc  488d055dab2b00          LEA RAX,[0x10afc40]
00df50e3  e898d261ff              CALL 0x00412380
00df50e8  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df50f0  488908                  MOV qword ptr [RAX],RCX
00df50f3  833de6444a0100          CMP dword ptr [0x022995e0],0x0
00df50fa  7512                    JNZ 0x00df510e
00df50fc  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00df5104  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00df510c  eb1c                    JMP 0x00df512a
00df510e  e8adeb67ff              CALL 0x00473cc0
00df5113  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00df511b  49890b                  MOV qword ptr [R11],RCX
00df511e  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00df5126  49895308                MOV qword ptr [R11 + 0x8],RDX
00df512a  48894808                MOV qword ptr [RAX + 0x8],RCX
00df512e  48895010                MOV qword ptr [RAX + 0x10],RDX
00df5132  488d0d17b9d000          LEA RCX,[0x1b00a50]
00df5139  48894818                MOV qword ptr [RAX + 0x18],RCX
00df513d  833d9c444a0100          CMP dword ptr [0x022995e0],0x0
00df5144  7507                    JNZ 0x00df514d
00df5146  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00df514b  eb0d                    JMP 0x00df515a
00df514d  e84eeb67ff              CALL 0x00473ca0
00df5152  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00df5157  49890b                  MOV qword ptr [R11],RCX
00df515a  48894820                MOV qword ptr [RAX + 0x20],RCX
00df515e  488d0d8319d100          LEA RCX,[0x1b06ae8]
00df5165  48894828                MOV qword ptr [RAX + 0x28],RCX
00df5169  833d70444a0100          CMP dword ptr [0x022995e0],0x0
00df5170  7507                    JNZ 0x00df5179
00df5172  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00df5177  eb0d                    JMP 0x00df5186
00df5179  e822eb67ff              CALL 0x00473ca0
00df517e  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00df5183  49890b                  MOV qword ptr [R11],RCX
00df5186  48894830                MOV qword ptr [RAX + 0x30],RCX
00df518a  488d0d7fedd000          LEA RCX,[0x1b03f10]
00df5191  48894838                MOV qword ptr [RAX + 0x38],RCX
00df5195  833d44444a0100          CMP dword ptr [0x022995e0],0x0
00df519c  7507                    JNZ 0x00df51a5
00df519e  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00df51a3  eb0d                    JMP 0x00df51b2
00df51a5  e8f6ea67ff              CALL 0x00473ca0
00df51aa  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00df51af  49890b                  MOV qword ptr [R11],RCX
00df51b2  48894840                MOV qword ptr [RAX + 0x40],RCX
00df51b6  488d0d0b72d000          LEA RCX,[0x1afc3c8]
00df51bd  48894848                MOV qword ptr [RAX + 0x48],RCX
00df51c1  833d18444a0100          CMP dword ptr [0x022995e0],0x0
00df51c8  7507                    JNZ 0x00df51d1
00df51ca  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00df51cf  eb0d                    JMP 0x00df51de
00df51d1  e8caea67ff              CALL 0x00473ca0
00df51d6  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00df51db  49890b                  MOV qword ptr [R11],RCX
00df51de  48894850                MOV qword ptr [RAX + 0x50],RCX
00df51e2  488d0d3765d000          LEA RCX,[0x1afb720]
00df51e9  48894858                MOV qword ptr [RAX + 0x58],RCX
00df51ed  833dec434a0100          CMP dword ptr [0x022995e0],0x0
00df51f4  750a                    JNZ 0x00df5200
00df51f6  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00df51fb  eb10                    JMP 0x00df520d
00df5200  e89bea67ff              CALL 0x00473ca0
00df5205  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00df520a  49890b                  MOV qword ptr [R11],RCX
00df520d  48894860                MOV qword ptr [RAX + 0x60],RCX
00df5211  488d0dd871d000          LEA RCX,[0x1afc3f0]
00df5218  48894868                MOV qword ptr [RAX + 0x68],RCX
00df521c  833dbd434a0100          CMP dword ptr [0x022995e0],0x0
00df5223  7507                    JNZ 0x00df522c
00df5225  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00df522a  eb0d                    JMP 0x00df5239
00df522c  e86fea67ff              CALL 0x00473ca0
00df5231  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00df5236  49890b                  MOV qword ptr [R11],RCX
00df5239  48894870                MOV qword ptr [RAX + 0x70],RCX
00df523d  488d0d0406d100          LEA RCX,[0x1b05848]
00df5244  48894878                MOV qword ptr [RAX + 0x78],RCX
00df5248  833d91434a0100          CMP dword ptr [0x022995e0],0x0
00df524f  7507                    JNZ 0x00df5258
00df5251  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00df5256  eb0d                    JMP 0x00df5265
00df5258  e843ea67ff              CALL 0x00473ca0
00df525d  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00df5262  49890b                  MOV qword ptr [R11],RCX
00df5265  48898880000000          MOV qword ptr [RAX + 0x80],RCX
00df526c  488d0dcd96d000          LEA RCX,[0x1afe940]
00df5273  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00df527a  833d5f434a0100          CMP dword ptr [0x022995e0],0x0
00df5281  7507                    JNZ 0x00df528a
00df5283  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00df5288  eb0d                    JMP 0x00df5297
00df528a  e811ea67ff              CALL 0x00473ca0
00df528f  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00df5294  49890b                  MOV qword ptr [R11],RCX
00df5297  48898890000000          MOV qword ptr [RAX + 0x90],RCX
00df529e  488d0d2b64d000          LEA RCX,[0x1afb6d0]
00df52a5  48898898000000          MOV qword ptr [RAX + 0x98],RCX
00df52ac  488d0d0d3b4a01          LEA RCX,[0x2298dc0]
00df52b3  488988a0000000          MOV qword ptr [RAX + 0xa0],RCX
00df52ba  488d0d3764d000          LEA RCX,[0x1afb6f8]
00df52c1  488988a8000000          MOV qword ptr [RAX + 0xa8],RCX
00df52c8  833d11434a0100          CMP dword ptr [0x022995e0],0x0
00df52cf  7507                    JNZ 0x00df52d8
00df52d1  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00df52d6  eb0d                    JMP 0x00df52e5
00df52d8  e8c3e967ff              CALL 0x00473ca0
00df52dd  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00df52e2  49890b                  MOV qword ptr [R11],RCX
00df52e5  488988b0000000          MOV qword ptr [RAX + 0xb0],RCX
00df52ec  488d0d2571d000          LEA RCX,[0x1afc418]
00df52f3  488988b8000000          MOV qword ptr [RAX + 0xb8],RCX
00df52fa  833ddf424a0100          CMP dword ptr [0x022995e0],0x0
00df5301  7507                    JNZ 0x00df530a
00df5303  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00df5308  eb0d                    JMP 0x00df5317
00df530a  e891e967ff              CALL 0x00473ca0
00df530f  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00df5314  49890b                  MOV qword ptr [R11],RCX
00df5317  488988c0000000          MOV qword ptr [RAX + 0xc0],RCX
00df531e  488d0d1b71d000          LEA RCX,[0x1afc440]
00df5325  488988c8000000          MOV qword ptr [RAX + 0xc8],RCX
00df532c  833dad424a0100          CMP dword ptr [0x022995e0],0x0
00df5333  750b                    JNZ 0x00df5340
00df5335  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00df533a  eb11                    JMP 0x00df534d
00df5340  e85be967ff              CALL 0x00473ca0
00df5345  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00df534a  49890b                  MOV qword ptr [R11],RCX
00df534d  488988d0000000          MOV qword ptr [RAX + 0xd0],RCX
00df5354  488d0d2db7d000          LEA RCX,[0x1b00a88]
00df535b  488988d8000000          MOV qword ptr [RAX + 0xd8],RCX
00df5362  833d77424a0100          CMP dword ptr [0x022995e0],0x0
00df5369  7507                    JNZ 0x00df5372
00df536b  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00df5370  eb0d                    JMP 0x00df537f
00df5372  e829e967ff              CALL 0x00473ca0
00df5377  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00df537c  49890b                  MOV qword ptr [R11],RCX
00df537f  488988e0000000          MOV qword ptr [RAX + 0xe0],RCX
00df5386  488d0dbb63d000          LEA RCX,[0x1afb748]
00df538d  488988e8000000          MOV qword ptr [RAX + 0xe8],RCX
00df5394  833d45424a0100          CMP dword ptr [0x022995e0],0x0
00df539b  7507                    JNZ 0x00df53a4
00df539d  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00df53a2  eb0d                    JMP 0x00df53b1
00df53a4  e8f7e867ff              CALL 0x00473ca0
00df53a9  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00df53ae  49890b                  MOV qword ptr [R11],RCX
00df53b1  488988f0000000          MOV qword ptr [RAX + 0xf0],RCX
00df53b8  488d0db195d000          LEA RCX,[0x1afe970]
00df53bf  488988f8000000          MOV qword ptr [RAX + 0xf8],RCX
00df53c6  833d13424a0100          CMP dword ptr [0x022995e0],0x0
00df53cd  7507                    JNZ 0x00df53d6
00df53cf  488b4c2410              MOV RCX,qword ptr [RSP + 0x10]
00df53d4  eb0d                    JMP 0x00df53e3
00df53d6  e8c5e867ff              CALL 0x00473ca0
00df53db  488b4c2410              MOV RCX,qword ptr [RSP + 0x10]
00df53e0  49890b                  MOV qword ptr [R11],RCX
00df53e3  48898800010000          MOV qword ptr [RAX + 0x100],RCX
00df53ea  4889c3                  MOV RBX,RAX
00df53ed  488d0554b8d000          LEA RAX,[0x1b00c48]
00df53f4  4881c488000000          ADD RSP,0x88
00df53fb  5d                      POP RBP
00df53fc  c3                      RET
00df53fd  4889442408              MOV qword ptr [RSP + 0x8],RAX
00df5402  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00df5407  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00df540c  e8cfc967ff              CALL 0x00471de0
00df5411  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00df5416  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00df541b  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00df5420  e97bf8ffff              JMP 0x00df4ca0
