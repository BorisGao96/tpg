// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).InitParam.func1
// function_id: FUNC-0xea1740
// entry: 0xea1740  body_end(excl): 0xea213b
// instructions: 450

00ea1740  4c8da424d0f7ffff        LEA R12,[RSP + -0x830]
00ea1748  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea174c  0f86cc090000            JBE 0x00ea211e
00ea1752  55                      PUSH RBP
00ea1753  4889e5                  MOV RBP,RSP
00ea1756  4881eca8080000          SUB RSP,0x8a8
00ea175d  48898424b8080000        MOV qword ptr [RSP + 0x8b8],RAX
00ea1765  48899c24c0080000        MOV qword ptr [RSP + 0x8c0],RBX
00ea176d  488b88b0000000          MOV RCX,qword ptr [RAX + 0xb0]
00ea1774  4889d8                  MOV RAX,RBX
00ea1777  ffd1                    CALL RCX
00ea1779  488d1dfd852500          LEA RBX,[0x10f9d7d]
00ea1780  b90c000000              MOV ECX,0xc
00ea1785  e836d489ff              CALL 0x0073ebc0
00ea178a  4885db                  TEST RBX,RBX
00ea178d  0f85a6000000            JNZ 0x00ea1839
00ea1793  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea179b  488b91b0000000          MOV RDX,qword ptr [RCX + 0xb0]
00ea17a2  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea17aa  ffd2                    CALL RDX
00ea17ac  488d1de43e2500          LEA RBX,[0x10f5697]
00ea17b3  b908000000              MOV ECX,0x8
00ea17b8  e803d489ff              CALL 0x0073ebc0
00ea17bd  0f1f00                  NOP dword ptr [RAX]
00ea17c0  4885db                  TEST RBX,RBX
00ea17c3  7574                    JNZ 0x00ea1839
00ea17c5  e87612f5ff              CALL 0x00df2a40
00ea17ca  0f100424                MOVUPS XMM0,xmmword ptr [RSP]
00ea17ce  0f11842454020000        MOVUPS xmmword ptr [RSP + 0x254],XMM0
00ea17d6  0f10842454020000        MOVUPS XMM0,xmmword ptr [RSP + 0x254]
00ea17de  0f11842444020000        MOVUPS xmmword ptr [RSP + 0x244],XMM0
00ea17e6  440f11bc2464020000      MOVUPS xmmword ptr [RSP + 0x264],XMM15
00ea17ef  440f11bc2468020000      MOVUPS xmmword ptr [RSP + 0x268],XMM15
00ea17f8  440f11bc2478020000      MOVUPS xmmword ptr [RSP + 0x278],XMM15
00ea1801  0f10842444020000        MOVUPS XMM0,xmmword ptr [RSP + 0x244]
00ea1809  0f110424                MOVUPS xmmword ptr [RSP],XMM0
00ea180d  488d842464020000        LEA RAX,[RSP + 0x264]
00ea1815  bb24000000              MOV EBX,0x24
00ea181a  4889d9                  MOV RCX,RBX
00ea181d  0f1f00                  NOP dword ptr [RAX]
00ea1820  e8db0ef5ff              CALL 0x00df2700
00ea1825  31c0                    XOR EAX,EAX
00ea1827  488d9c2464020000        LEA RBX,[RSP + 0x264]
00ea182f  b924000000              MOV ECX,0x24
00ea1834  e8c77f5bff              CALL 0x00459800
00ea1839  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00ea1841  4889842490020000        MOV qword ptr [RSP + 0x290],RAX
00ea1849  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1851  488b5140                MOV RDX,qword ptr [RCX + 0x40]
00ea1855  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea185d  ffd2                    CALL RDX
00ea185f  4889842498020000        MOV qword ptr [RSP + 0x298],RAX
00ea1867  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00ea186f  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1877  488b91b0000000          MOV RDX,qword ptr [RCX + 0xb0]
00ea187e  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1886  ffd2                    CALL RDX
00ea1888  488d1dc1502500          LEA RBX,[0x10f6950]
00ea188f  b909000000              MOV ECX,0x9
00ea1894  e827d389ff              CALL 0x0073ebc0
00ea1899  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00ea18a1  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00ea18a9  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea18b1  488b91b0000000          MOV RDX,qword ptr [RCX + 0xb0]
00ea18b8  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea18c0  ffd2                    CALL RDX
00ea18c2  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00ea18ca  90                      NOP
00ea18cb  bb09000000              MOV EBX,0x9
00ea18d0  488d0579502500          LEA RAX,[0x10f6950]
00ea18d7  e824fa89ff              CALL 0x00741300
00ea18dc  48898424c8020000        MOV qword ptr [RSP + 0x2c8],RAX
00ea18e4  48899c2430020000        MOV qword ptr [RSP + 0x230],RBX
00ea18ec  488d050dbf0a00          LEA RAX,[0xf4d800]
00ea18f3  e8880a57ff              CALL 0x00412380
00ea18f8  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00ea1900  4885c9                  TEST RCX,RCX
00ea1903  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00ea190b  480f45d1                CMOVNZ RDX,RCX
00ea190f  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00ea1917  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea191b  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00ea1923  488b9c24d0020000        MOV RBX,qword ptr [RSP + 0x2d0]
00ea192b  480f45cb                CMOVNZ RCX,RBX
00ea192f  833daa7c3f0100          CMP dword ptr [0x022995e0],0x0
00ea1936  7408                    JZ 0x00ea1940
00ea1938  e863235dff              CALL 0x00473ca0
00ea193d  49890b                  MOV qword ptr [R11],RCX
00ea1940  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00ea1948  48898c2498020000        MOV qword ptr [RSP + 0x298],RCX
00ea1950  488908                  MOV qword ptr [RAX],RCX
00ea1953  488b9c24b0020000        MOV RBX,qword ptr [RSP + 0x2b0]
00ea195b  488bbc2430020000        MOV RDI,qword ptr [RSP + 0x230]
00ea1963  488d05f66f1900          LEA RAX,[0x1038960]
00ea196a  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00ea1972  e8e96457ff              CALL 0x00417e60
00ea1977  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00ea197f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00ea1987  833d527c3f0100          CMP dword ptr [0x022995e0],0x0
00ea198e  750a                    JNZ 0x00ea199a
00ea1990  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00ea1998  eb17                    JMP 0x00ea19b1
00ea199a  e821235dff              CALL 0x00473cc0
00ea199f  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00ea19a7  49890b                  MOV qword ptr [R11],RCX
00ea19aa  488b10                  MOV RDX,qword ptr [RAX]
00ea19ad  49895308                MOV qword ptr [R11 + 0x8],RDX
00ea19b1  488908                  MOV qword ptr [RAX],RCX
00ea19b4  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea19bc  488b91b0000000          MOV RDX,qword ptr [RCX + 0xb0]
00ea19c3  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea19cb  ffd2                    CALL RDX
00ea19cd  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00ea19d5  90                      NOP
00ea19d6  bb0c000000              MOV EBX,0xc
00ea19db  488d059b832500          LEA RAX,[0x10f9d7d]
00ea19e2  e819f989ff              CALL 0x00741300
00ea19e7  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00ea19ef  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00ea19f7  488d0502be0a00          LEA RAX,[0xf4d800]
00ea19fe  6690                    NOP
00ea1a00  e87b0957ff              CALL 0x00412380
00ea1a05  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00ea1a0d  48894808                MOV qword ptr [RAX + 0x8],RCX
00ea1a11  833dc87b3f0100          CMP dword ptr [0x022995e0],0x0
00ea1a18  750a                    JNZ 0x00ea1a24
00ea1a1a  488b942490020000        MOV RDX,qword ptr [RSP + 0x290]
00ea1a22  eb10                    JMP 0x00ea1a34
00ea1a24  e877225dff              CALL 0x00473ca0
00ea1a29  488b942490020000        MOV RDX,qword ptr [RSP + 0x290]
00ea1a31  498913                  MOV qword ptr [R11],RDX
00ea1a34  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00ea1a3c  488910                  MOV qword ptr [RAX],RDX
00ea1a3f  488b9c24a8020000        MOV RBX,qword ptr [RSP + 0x2a8]
00ea1a47  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00ea1a4f  488bbc2438020000        MOV RDI,qword ptr [RSP + 0x238]
00ea1a57  488d05026f1900          LEA RAX,[0x1038960]
00ea1a5e  6690                    NOP
00ea1a60  e8fb6357ff              CALL 0x00417e60
00ea1a65  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00ea1a6d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00ea1a75  833d647b3f0100          CMP dword ptr [0x022995e0],0x0
00ea1a7c  750a                    JNZ 0x00ea1a88
00ea1a7e  488b8c24b8020000        MOV RCX,qword ptr [RSP + 0x2b8]
00ea1a86  eb17                    JMP 0x00ea1a9f
00ea1a88  e833225dff              CALL 0x00473cc0
00ea1a8d  488b8c24b8020000        MOV RCX,qword ptr [RSP + 0x2b8]
00ea1a95  49890b                  MOV qword ptr [R11],RCX
00ea1a98  488b10                  MOV RDX,qword ptr [RAX]
00ea1a9b  49895308                MOV qword ptr [R11 + 0x8],RDX
00ea1a9f  488908                  MOV qword ptr [RAX],RCX
00ea1aa2  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00ea1aaa  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00ea1ab2  e869e256ff              CALL 0x0040fd20
00ea1ab7  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1abf  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00ea1ac6  488d1d97732400          LEA RBX,[0x10e8e64]
00ea1acd  488d3dec890900          LEA RDI,[0xf3a4c0]
00ea1ad4  4889c6                  MOV RSI,RAX
00ea1ad7  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1adf  b902000000              MOV ECX,0x2
00ea1ae4  ffd2                    CALL RDX
00ea1ae6  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00ea1aee  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00ea1af6  e825e256ff              CALL 0x0040fd20
00ea1afb  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1b03  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00ea1b0a  488d1dd5612500          LEA RBX,[0x10f7ce6]
00ea1b11  488d3da8890900          LEA RDI,[0xf3a4c0]
00ea1b18  4889c6                  MOV RSI,RAX
00ea1b1b  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1b23  b90a000000              MOV ECX,0xa
00ea1b28  ffd2                    CALL RDX
00ea1b2a  e8d16763ff              CALL 0x004d8300
00ea1b2f  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00ea1b37  48899c24f8020000        MOV qword ptr [RSP + 0x2f8],RBX
00ea1b3f  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00ea1b47  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00ea1b4f  48899c24e0020000        MOV qword ptr [RSP + 0x2e0],RBX
00ea1b57  48898c24e8020000        MOV qword ptr [RSP + 0x2e8],RCX
00ea1b5f  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00ea1b67  90                      NOP
00ea1b68  480fbae13f              BT RCX,0x3f
00ea1b6d  7315                    JNC 0x00ea1b84
00ea1b6f  48d1e1                  SHL RCX,0x1
00ea1b72  48c1e91f                SHR RCX,0x1f
00ea1b76  48ba807fb1d70d000000    MOV RDX,0xdd7b17f80
00ea1b80  488d1c11                LEA RBX,[RCX + RDX*0x1]
00ea1b84  48b900096e88f1ffffff    MOV RCX,-0xe7791f700
00ea1b8e  488d0419                LEA RAX,[RCX + RBX*0x1]
00ea1b92  e809e156ff              CALL 0x0040fca0
00ea1b97  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1b9f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00ea1ba6  488d1d3d212500          LEA RBX,[0x10f3cea]
00ea1bad  488d3d8c8a0900          LEA RDI,[0xf3a640]
00ea1bb4  4889c6                  MOV RSI,RAX
00ea1bb7  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1bbf  b907000000              MOV ECX,0x7
00ea1bc4  ffd2                    CALL RDX
00ea1bc6  e8356763ff              CALL 0x004d8300
00ea1bcb  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00ea1bd3  48899c24f8020000        MOV qword ptr [RSP + 0x2f8],RBX
00ea1bdb  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00ea1be3  488d05b6602200          LEA RAX,[0x10c7ca0]
00ea1bea  488d9c24f0020000        LEA RBX,[RSP + 0x2f0]
00ea1bf2  e8c9de56ff              CALL 0x0040fac0
00ea1bf7  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1bff  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00ea1c06  488d1d9d4d2500          LEA RBX,[0x10f69aa]
00ea1c0d  488d3d8c602200          LEA RDI,[0x10c7ca0]
00ea1c14  4889c6                  MOV RSI,RAX
00ea1c17  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1c1f  b909000000              MOV ECX,0x9
00ea1c24  ffd2                    CALL RDX
00ea1c26  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1c2e  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00ea1c35  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1c3d  ffd2                    CALL RDX
00ea1c3f  488b4010                MOV RAX,qword ptr [RAX + 0x10]
00ea1c43  e878b16eff              CALL 0x0058cdc0
00ea1c48  e8d3e056ff              CALL 0x0040fd20
00ea1c4d  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1c55  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00ea1c5c  488d1dbc822400          LEA RBX,[0x10e9f1f]
00ea1c63  488d3d56880900          LEA RDI,[0xf3a4c0]
00ea1c6a  4889c6                  MOV RSI,RAX
00ea1c6d  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1c75  b904000000              MOV ECX,0x4
00ea1c7a  ffd2                    CALL RDX
00ea1c7c  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1c84  488b91b0000000          MOV RDX,qword ptr [RCX + 0xb0]
00ea1c8b  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1c93  ffd2                    CALL RDX
00ea1c95  488d1d488f2500          LEA RBX,[0x10fabe4]
00ea1c9c  b90d000000              MOV ECX,0xd
00ea1ca1  e81acf89ff              CALL 0x0073ebc0
00ea1ca6  4883fb07                CMP RBX,0x7
00ea1caa  7d04                    JGE 0x00ea1cb0
00ea1cac  31c9                    XOR ECX,ECX
00ea1cae  eb33                    JMP 0x00ea1ce3
00ea1cb0  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00ea1cb8  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00ea1cc0  488d1d15202500          LEA RBX,[0x10f3cdc]
00ea1cc7  b907000000              MOV ECX,0x7
00ea1ccc  e8af5a56ff              CALL 0x00407780
00ea1cd1  488b9c2408020000        MOV RBX,qword ptr [RSP + 0x208]
00ea1cd9  89c1                    MOV ECX,EAX
00ea1cdb  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00ea1ce3  84c9                    TEST CL,CL
00ea1ce5  741e                    JZ 0x00ea1d05
00ea1ce7  4883fb07                CMP RBX,0x7
00ea1ceb  0f821f040000            JC 0x00ea2110
00ea1cf1  4883c3f9                ADD RBX,-0x7
00ea1cf5  4889d9                  MOV RCX,RBX
00ea1cf8  48f7d9                  NEG RCX
00ea1cfb  48c1f93f                SAR RCX,0x3f
00ea1cff  83e107                  AND ECX,0x7
00ea1d02  4801c8                  ADD RAX,RCX
00ea1d05  e816e056ff              CALL 0x0040fd20
00ea1d0a  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1d12  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00ea1d19  488d1dc31f2500          LEA RBX,[0x10f3ce3]
00ea1d20  488d3d99870900          LEA RDI,[0xf3a4c0]
00ea1d27  4889c6                  MOV RSI,RAX
00ea1d2a  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1d32  b907000000              MOV ECX,0x7
00ea1d37  ffd2                    CALL RDX
00ea1d39  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1d41  488b91b0000000          MOV RDX,qword ptr [RCX + 0xb0]
00ea1d48  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1d50  ffd2                    CALL RDX
00ea1d52  488d1db0a02500          LEA RBX,[0x10fbe09]
00ea1d59  b90e000000              MOV ECX,0xe
00ea1d5e  6690                    NOP
00ea1d60  e85bce89ff              CALL 0x0073ebc0
00ea1d65  e8b6df56ff              CALL 0x0040fd20
00ea1d6a  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1d72  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00ea1d79  488d1d45802500          LEA RBX,[0x10f9dc5]
00ea1d80  488d3d39870900          LEA RDI,[0xf3a4c0]
00ea1d87  4889c6                  MOV RSI,RAX
00ea1d8a  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1d92  b90c000000              MOV ECX,0xc
00ea1d97  ffd2                    CALL RDX
00ea1d99  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1da1  488b91b0000000          MOV RDX,qword ptr [RCX + 0xb0]
00ea1da8  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1db0  ffd2                    CALL RDX
00ea1db2  488d1d53022600          LEA RBX,[0x110200c]
00ea1db9  b913000000              MOV ECX,0x13
00ea1dbe  6690                    NOP
00ea1dc0  e8fbcd89ff              CALL 0x0073ebc0
00ea1dc5  4885db                  TEST RBX,RBX
00ea1dc8  7439                    JZ 0x00ea1e03
00ea1dca  e8b16b5eff              CALL 0x00488980
00ea1dcf  e8ccde56ff              CALL 0x0040fca0
00ea1dd4  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1ddc  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00ea1de3  488d1d7d7b2400          LEA RBX,[0x10e9967]
00ea1dea  488d3d4f880900          LEA RDI,[0xf3a640]
00ea1df1  4889c6                  MOV RSI,RAX
00ea1df4  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1dfc  b903000000              MOV ECX,0x3
00ea1e01  ffd2                    CALL RDX
00ea1e03  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1e0b  488b91b0000000          MOV RDX,qword ptr [RCX + 0xb0]
00ea1e12  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1e1a  ffd2                    CALL RDX
00ea1e1c  488d1dfc012600          LEA RBX,[0x110201f]
00ea1e23  b913000000              MOV ECX,0x13
00ea1e28  e893cd89ff              CALL 0x0073ebc0
00ea1e2d  4885db                  TEST RBX,RBX
00ea1e30  7439                    JZ 0x00ea1e6b
00ea1e32  e8496b5eff              CALL 0x00488980
00ea1e37  e864de56ff              CALL 0x0040fca0
00ea1e3c  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1e44  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00ea1e4b  488d1d157b2400          LEA RBX,[0x10e9967]
00ea1e52  488d3de7870900          LEA RDI,[0xf3a640]
00ea1e59  4889c6                  MOV RSI,RAX
00ea1e5c  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1e64  b903000000              MOV ECX,0x3
00ea1e69  ffd2                    CALL RDX
00ea1e6b  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1e73  488b91b0000000          MOV RDX,qword ptr [RCX + 0xb0]
00ea1e7a  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1e82  ffd2                    CALL RDX
00ea1e84  488d1d58af2500          LEA RBX,[0x10fcde3]
00ea1e8b  b90f000000              MOV ECX,0xf
00ea1e90  e82bcd89ff              CALL 0x0073ebc0
00ea1e95  4885db                  TEST RBX,RBX
00ea1e98  7434                    JZ 0x00ea1ece
00ea1e9a  e881de56ff              CALL 0x0040fd20
00ea1e9f  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00ea1ea7  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00ea1eae  488d1d2eaf2500          LEA RBX,[0x10fcde3]
00ea1eb5  488d3d04860900          LEA RDI,[0xf3a4c0]
00ea1ebc  4889c6                  MOV RSI,RAX
00ea1ebf  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea1ec7  b90f000000              MOV ECX,0xf
00ea1ecc  ffd2                    CALL RDX
00ea1ece  488dbc24a8060000        LEA RDI,[RSP + 0x6a8]
00ea1ed6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00ea1edf  90                      NOP
00ea1ee0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea1ee5  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea1eea  e809245dff              CALL 0x004742f8
00ea1eef  488b6d00                MOV RBP,qword ptr [RBP]
00ea1ef3  e86852e7ff              CALL 0x00d17160
00ea1ef8  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00ea1f00  488dbc24a8060000        LEA RDI,[RSP + 0x6a8]
00ea1f08  4889e6                  MOV RSI,RSP
00ea1f0b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea1f10  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea1f15  e866265dff              CALL 0x00474580
00ea1f1a  488b6d00                MOV RBP,qword ptr [RBP]
00ea1f1e  488dbc24a8040000        LEA RDI,[RSP + 0x4a8]
00ea1f26  488db424a8060000        LEA RSI,[RSP + 0x6a8]
00ea1f2e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00ea1f37  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00ea1f40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea1f45  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea1f4a  e831265dff              CALL 0x00474580
00ea1f4f  488b6d00                MOV RBP,qword ptr [RBP]
00ea1f53  440f11bc2408030000      MOVUPS xmmword ptr [RSP + 0x308],XMM15
00ea1f5c  440f11bc2418030000      MOVUPS xmmword ptr [RSP + 0x318],XMM15
00ea1f65  440f11bc2428030000      MOVUPS xmmword ptr [RSP + 0x328],XMM15
00ea1f6e  488dbc2498030000        LEA RDI,[RSP + 0x398]
00ea1f76  488d7fd0                LEA RDI,[RDI + -0x30]
00ea1f7a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00ea1f80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea1f85  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea1f8a  e8bc235dff              CALL 0x0047434b
00ea1f8f  488b6d00                MOV RBP,qword ptr [RBP]
00ea1f93  488d8c2498030000        LEA RCX,[RSP + 0x398]
00ea1f9b  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00ea1fa3  e858865bff              CALL 0x0045a600
00ea1fa8  89842414030000          MOV dword ptr [RSP + 0x314],EAX
00ea1faf  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00ea1fb7  4885c0                  TEST RAX,RAX
00ea1fba  740a                    JZ 0x00ea1fc6
00ea1fbc  488d942408030000        LEA RDX,[RSP + 0x308]
00ea1fc4  eb08                    JMP 0x00ea1fce
00ea1fc6  488b942420050000        MOV RDX,qword ptr [RSP + 0x520]
00ea1fce  488dbc2438030000        LEA RDI,[RSP + 0x338]
00ea1fd6  488d7fe0                LEA RDI,[RDI + -0x20]
00ea1fda  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00ea1fe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea1fe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea1fea  e89c235dff              CALL 0x0047438b
00ea1fef  488b6d00                MOV RBP,qword ptr [RBP]
00ea1ff3  488d0566a20e00          LEA RAX,[0xf8c260]
00ea1ffa  4889d3                  MOV RBX,RDX
00ea1ffd  488d8c2438030000        LEA RCX,[RSP + 0x338]
00ea2005  e8b62157ff              CALL 0x004141c0
00ea200a  31c0                    XOR EAX,EAX
00ea200c  eb79                    JMP 0x00ea2087
00ea200e  88842407020000          MOV byte ptr [RSP + 0x207],AL
00ea2015  488b0a                  MOV RCX,qword ptr [RDX]
00ea2018  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00ea2020  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00ea2024  4889942420020000        MOV qword ptr [RSP + 0x220],RDX
00ea202c  488b8424b8080000        MOV RAX,qword ptr [RSP + 0x8b8]
00ea2034  488b9c24c0080000        MOV RBX,qword ptr [RSP + 0x8c0]
00ea203c  0f1f4000                NOP dword ptr [RAX]
00ea2040  e8db8ae7ff              CALL 0x00d1ab20
00ea2045  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00ea204d  488bbc2420020000        MOV RDI,qword ptr [RSP + 0x220]
00ea2055  e8a63167ff              CALL 0x00515200
00ea205a  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00ea2062  488d842438030000        LEA RAX,[RSP + 0x338]
00ea206a  e8f12357ff              CALL 0x00414460
00ea206f  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00ea2077  4885c9                  TEST RCX,RCX
00ea207a  0f9dc0                  SETGE AL
00ea207d  0fb68c2407020000        MOVZX ECX,byte ptr [RSP + 0x207]
00ea2085  09c8                    OR EAX,ECX
00ea2087  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00ea208f  4885d2                  TEST RDX,RDX
00ea2092  0f8576ffffff            JNZ 0x00ea200e
00ea2098  488b9424b8080000        MOV RDX,qword ptr [RSP + 0x8b8]
00ea20a0  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00ea20a7  440fb6c8                MOVZX R9D,AL
00ea20ab  4c8d150e0a3701          LEA R10,[0x2212ac0]
00ea20b2  4b8d34ca                LEA RSI,[R10 + R9*0x8]
00ea20b6  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea20be  488d1d676c2500          LEA RBX,[0x10f8d2c]
00ea20c5  b90b000000              MOV ECX,0xb
00ea20ca  488d3d2f840900          LEA RDI,[0xf3a500]
00ea20d1  41ffd0                  CALL R8
00ea20d4  488b9424b8080000        MOV RDX,qword ptr [RSP + 0x8b8]
00ea20dc  488b9270010000          MOV RDX,qword ptr [RDX + 0x170]
00ea20e3  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00ea20eb  488d1dfe5b2500          LEA RBX,[0x10f7cf0]
00ea20f2  b90a000000              MOV ECX,0xa
00ea20f7  488d3d02840900          LEA RDI,[0xf3a500]
00ea20fe  488d35c3093701          LEA RSI,[0x2212ac8]
00ea2105  ffd2                    CALL RDX
00ea2107  4881c4a8080000          ADD RSP,0x8a8
00ea210e  5d                      POP RBP
00ea210f  c3                      RET
00ea2110  b807000000              MOV EAX,0x7
00ea2115  4889d9                  MOV RCX,RBX
00ea2118  e803205dff              CALL 0x00474120
00ea211e  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea2123  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00ea2128  e8b3fc5cff              CALL 0x00471de0
00ea212d  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea2132  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00ea2137  e904f6ffff              JMP 0x00ea1740
