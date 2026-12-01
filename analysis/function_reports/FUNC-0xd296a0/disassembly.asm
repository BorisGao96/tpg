// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/freq_limit_info_repo::app/internal/web/repository/api_repo/freq_limit_info_repo.(*repo).GetRandomRejectLibrary
// function_id: FUNC-0xd296a0
// entry: 0xd296a0  body_end(excl): 0xd2a39b
// instructions: 581

00d296a0  4c8da424e0feffff        LEA R12,[RSP + -0x120]
00d296a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d296ac  0f86c20c0000            JBE 0x00d2a374
00d296b2  55                      PUSH RBP
00d296b3  4889e5                  MOV RBP,RSP
00d296b6  4881ec98010000          SUB RSP,0x198
00d296bd  66440fd6bc2490010000    MOVQ qword ptr [RSP + 0x190],XMM15
00d296c7  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00d296cf  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00d296d7  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00d296df  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d296e4  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d296ed  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00d296f6  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00d296ff  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d29708  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d29711  488d05c85b2e00          LEA RAX,[0x100f2e0]
00d29718  e8638c6eff              CALL 0x00412380
00d2971d  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d29725  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00d2972d  488d052cc93200          LEA RAX,[0x1056060]
00d29734  e887636eff              CALL 0x0040fac0
00d29739  4889c3                  MOV RBX,RAX
00d2973c  488d051dc93200          LEA RAX,[0x1056060]
00d29743  e818857fff              CALL 0x00521c60
00d29748  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d29750  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d29755  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00d2975a  4889c7                  MOV RDI,RAX
00d2975d  4889de                  MOV RSI,RBX
00d29760  31c0                    XOR EAX,EAX
00d29762  488d1d5fce3d00          LEA RBX,[0x11065c8]
00d29769  b916000000              MOV ECX,0x16
00d2976e  e80dfd72ff              CALL 0x00459480
00d29773  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d2977b  488b11                  MOV RDX,qword ptr [RCX]
00d2977e  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00d29782  488b5248                MOV RDX,qword ptr [RDX + 0x48]
00d29786  4889c7                  MOV RDI,RAX
00d29789  4889f0                  MOV RAX,RSI
00d2978c  4989d8                  MOV R8,RBX
00d2978f  4889fb                  MOV RBX,RDI
00d29792  4c89c1                  MOV RCX,R8
00d29795  ffd2                    CALL RDX
00d29797  4885db                  TEST RBX,RBX
00d2979a  742d                    JZ 0x00d297c9
00d2979c  4889d9                  MOV RCX,RBX
00d2979f  4889c3                  MOV RBX,RAX
00d297a2  31c0                    XOR EAX,EAX
00d297a4  e8170273ff              CALL 0x004599c0
00d297a9  488d3db0b81e00          LEA RDI,[0xf15060]
00d297b0  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d297b8  e8431c7fff              CALL 0x0051b400
00d297bd  0f1f00                  NOP dword ptr [RAX]
00d297c0  4885c0                  TEST RAX,RAX
00d297c3  0f84d90a0000            JZ 0x00d2a2a2
00d297c9  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00d297d1  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00d297d9  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00d297e1  488d3dd0b93d00          LEA RDI,[0x11051b8]
00d297e8  be15000000              MOV ESI,0x15
00d297ed  e8cef0ffff              CALL 0x00d288c0
00d297f2  4889d9                  MOV RCX,RBX
00d297f5  488d3d0bbf3f00          LEA RDI,[0x1125707]
00d297fc  be2d000000              MOV ESI,0x2d
00d29801  4889c3                  MOV RBX,RAX
00d29804  31c0                    XOR EAX,EAX
00d29806  e875fc72ff              CALL 0x00459480
00d2980b  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d29813  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d29818  488d0599b93d00          LEA RAX,[0x11051b8]
00d2981f  bb15000000              MOV EBX,0x15
00d29824  e877efffff              CALL 0x00d287a0
00d29829  488d1d90f55601          LEA RBX,[0x2298dc0]
00d29830  4889c1                  MOV RCX,RAX
00d29833  488d05766fdd00          LEA RAX,[0x1b007b0]
00d2983a  e8215281ff              CALL 0x0053ea60
00d2983f  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00d29847  c644243701              MOV byte ptr [RSP + 0x37],0x1
00d2984c  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d29854  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00d29859  488d3597063c00          LEA RSI,[0x10e9ef7]
00d29860  41b804000000            MOV R8D,0x4
00d29866  e8d5e9fdff              CALL 0x00d08240
00d2986b  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d29873  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d29878  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d2987d  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d29885  e836656eff              CALL 0x0040fdc0
00d2988a  488d1d4ffb1f00          LEA RBX,[0xf293e0]
00d29891  4889c1                  MOV RCX,RAX
00d29894  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d2989c  0f1f4000                NOP dword ptr [RAX]
00d298a0  e8dbecfdff              CALL 0x00d08580
00d298a5  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d298ad  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d298b1  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d298b5  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00d298bd  90                      NOP
00d298be  90                      NOP
00d298bf  bb0c000000              MOV EBX,0xc
00d298c4  488d05d2023d00          LEA RAX,[0x10f9b9d]
00d298cb  e8307aa1ff              CALL 0x00741300
00d298d0  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d298d8  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d298e0  488d05193f2200          LEA RAX,[0xf4d800]
00d298e7  e8948a6eff              CALL 0x00412380
00d298ec  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d298f4  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d298fc  488d1585483d00          LEA RDX,[0x10fe188]
00d29903  488910                  MOV qword ptr [RAX],RDX
00d29906  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d2990e  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d29916  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00d2991e  488d053bf03000          LEA RAX,[0x1038960]
00d29925  e836e56eff              CALL 0x00417e60
00d2992a  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d29932  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2993a  833d9ffc560100          CMP dword ptr [0x022995e0],0x0
00d29941  750a                    JNZ 0x00d2994d
00d29943  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d2994b  eb17                    JMP 0x00d29964
00d2994d  e86ea374ff              CALL 0x00473cc0
00d29952  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d2995a  49890b                  MOV qword ptr [R11],RCX
00d2995d  488b10                  MOV RDX,qword ptr [RAX]
00d29960  49895308                MOV qword ptr [R11 + 0x8],RDX
00d29964  488908                  MOV qword ptr [RAX],RCX
00d29967  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00d2996f  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00d29977  e86412ffff              CALL 0x00d1abe0
00d2997c  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d29981  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d29989  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d29991  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d29995  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d29999  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00d299a1  90                      NOP
00d299a2  488d0560243d00          LEA RAX,[0x10fbe09]
00d299a9  bb0e000000              MOV EBX,0xe
00d299ae  e84d79a1ff              CALL 0x00741300
00d299b3  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d299bb  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d299c3  488d05363e2200          LEA RAX,[0xf4d800]
00d299ca  e8b1896eff              CALL 0x00412380
00d299cf  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d299d4  48894808                MOV qword ptr [RAX + 0x8],RCX
00d299d8  833d01fc560100          CMP dword ptr [0x022995e0],0x0
00d299df  90                      NOP
00d299e0  750a                    JNZ 0x00d299ec
00d299e2  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00d299ea  eb10                    JMP 0x00d299fc
00d299ec  e8afa274ff              CALL 0x00473ca0
00d299f1  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00d299f9  498913                  MOV qword ptr [R11],RDX
00d299fc  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d29a04  488910                  MOV qword ptr [RAX],RDX
00d29a07  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d29a0f  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d29a17  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00d29a1f  488d053aef3000          LEA RAX,[0x1038960]
00d29a26  e835e46eff              CALL 0x00417e60
00d29a2b  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d29a33  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d29a3b  833d9efb560100          CMP dword ptr [0x022995e0],0x0
00d29a42  750a                    JNZ 0x00d29a4e
00d29a44  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d29a4c  eb17                    JMP 0x00d29a65
00d29a4e  e86da274ff              CALL 0x00473cc0
00d29a53  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d29a5b  49890b                  MOV qword ptr [R11],RCX
00d29a5e  488b10                  MOV RDX,qword ptr [RAX]
00d29a61  49895308                MOV qword ptr [R11 + 0x8],RDX
00d29a65  488908                  MOV qword ptr [RAX],RCX
00d29a68  488b0d618c5101          MOV RCX,qword ptr [0x022426d0]
00d29a6f  488b15628c5101          MOV RDX,qword ptr [0x022426d8]
00d29a76  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d29a7e  48894b58                MOV qword ptr [RBX + 0x58],RCX
00d29a82  833d57fb560100          CMP dword ptr [0x022995e0],0x0
00d29a89  7410                    JZ 0x00d29a9b
00d29a8b  e830a274ff              CALL 0x00473cc0
00d29a90  498913                  MOV qword ptr [R11],RDX
00d29a93  488b4b60                MOV RCX,qword ptr [RBX + 0x60]
00d29a97  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d29a9b  48895360                MOV qword ptr [RBX + 0x60],RDX
00d29a9f  90                      NOP
00d29aa0  48c7437801000000        MOV qword ptr [RBX + 0x78],0x1
00d29aa8  48c78424c800000000000000  MOV qword ptr [RSP + 0xc8],0x0
00d29ab4  488d0525052b00          LEA RAX,[0xfd9fe0]
00d29abb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d29ac0  e8bb886eff              CALL 0x00412380
00d29ac5  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d29acd  488d0decbcffff          LEA RCX,[0xd257c0]
00d29ad4  488908                  MOV qword ptr [RAX],RCX
00d29ad7  488d0522962c00          LEA RAX,[0xff3100]
00d29ade  6690                    NOP
00d29ae0  e89b886eff              CALL 0x00412380
00d29ae5  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d29aea  48894808                MOV qword ptr [RAX + 0x8],RCX
00d29aee  833debfa560100          CMP dword ptr [0x022995e0],0x0
00d29af5  750b                    JNZ 0x00d29b02
00d29af7  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d29aff  90                      NOP
00d29b00  eb10                    JMP 0x00d29b12
00d29b02  e899a174ff              CALL 0x00473ca0
00d29b07  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d29b0f  498913                  MOV qword ptr [R11],RDX
00d29b12  488910                  MOV qword ptr [RAX],RDX
00d29b15  48c7401815000000        MOV qword ptr [RAX + 0x18],0x15
00d29b1d  488d1594b63d00          LEA RDX,[0x11051b8]
00d29b24  48895010                MOV qword ptr [RAX + 0x10],RDX
00d29b28  833db1fa560100          CMP dword ptr [0x022995e0],0x0
00d29b2f  750f                    JNZ 0x00d29b40
00d29b31  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d29b39  eb1d                    JMP 0x00d29b58
00d29b40  e87ba174ff              CALL 0x00473cc0
00d29b45  498903                  MOV qword ptr [R11],RAX
00d29b48  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d29b50  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d29b54  4d894308                MOV qword ptr [R11 + 0x8],R8
00d29b58  48894208                MOV qword ptr [RDX + 0x8],RAX
00d29b5c  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00d29b64  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d29b6c  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d29b73  4c8d4301                LEA R8,[RBX + 0x1]
00d29b77  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d29b7e  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d29b85  4c39c1                  CMP RCX,R8
00d29b88  7327                    JNC 0x00d29bb1
00d29b8a  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d29b92  4c89c3                  MOV RBX,R8
00d29b95  bf01000000              MOV EDI,0x1
00d29b9a  488d357fac2500          LEA RSI,[0xf84820]
00d29ba1  e83abb72ff              CALL 0x004556e0
00d29ba6  4989d8                  MOV R8,RBX
00d29ba9  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d29bb1  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00d29bb9  4c89442478              MOV qword ptr [RSP + 0x78],R8
00d29bbe  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d29bc6  4889da                  MOV RDX,RBX
00d29bc9  4829cb                  SUB RBX,RCX
00d29bcc  4929d0                  SUB R8,RDX
00d29bcf  48c1e203                SHL RDX,0x3
00d29bd3  48c1fb3f                SAR RBX,0x3f
00d29bd7  4821da                  AND RDX,RBX
00d29bda  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d29bde  488dbc24c8000000        LEA RDI,[RSP + 0xc8]
00d29be6  be01000000              MOV ESI,0x1
00d29beb  488d052eac2500          LEA RAX,[0xf84820]
00d29bf2  4c89c1                  MOV RCX,R8
00d29bf5  e866f06eff              CALL 0x00418c60
00d29bfa  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d29bff  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00d29c07  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d29c0e  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d29c16  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d29c1d  833dbcf9560100          CMP dword ptr [0x022995e0],0x0
00d29c24  750a                    JNZ 0x00d29c30
00d29c26  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d29c2e  eb1b                    JMP 0x00d29c4b
00d29c30  e88ba074ff              CALL 0x00473cc0
00d29c35  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d29c3d  49890b                  MOV qword ptr [R11],RCX
00d29c40  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d29c47  49895308                MOV qword ptr [R11 + 0x8],RDX
00d29c4b  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d29c52  e80909feff              CALL 0x00d0a560
00d29c57  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d29c60  4885ff                  TEST RDI,RDI
00d29c63  0f84e2010000            JZ 0x00d29e4b
00d29c69  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00d29c6e  4889b424b0000000        MOV qword ptr [RSP + 0xb0],RSI
00d29c76  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d29c7a  4889f0                  MOV RAX,RSI
00d29c7d  ffd1                    CALL RCX
00d29c7f  488d0d02423d00          LEA RCX,[0x10fde88]
00d29c86  bf10000000              MOV EDI,0x10
00d29c8b  e870b57eff              CALL 0x00515200
00d29c90  4885c0                  TEST RAX,RAX
00d29c93  0f8db1000000            JGE 0x00d29d4a
00d29c99  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d29c9e  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d29ca2  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d29caa  ffd1                    CALL RCX
00d29cac  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d29cb4  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d29cbc  488d055d262200          LEA RAX,[0xf4c320]
00d29cc3  e8b8866eff              CALL 0x00412380
00d29cc8  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d29cd0  488d0de9072100          LEA RCX,[0xf3a4c0]
00d29cd7  488908                  MOV qword ptr [RAX],RCX
00d29cda  488d152fabdc00          LEA RDX,[0x1af4810]
00d29ce1  48895008                MOV qword ptr [RAX + 0x8],RDX
00d29ce5  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d29ced  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00d29cf5  e826606eff              CALL 0x0040fd20
00d29cfa  488d0dbf072100          LEA RCX,[0xf3a4c0]
00d29d01  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d29d09  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d29d0d  833dccf8560100          CMP dword ptr [0x022995e0],0x0
00d29d14  7410                    JZ 0x00d29d26
00d29d16  e8a59f74ff              CALL 0x00473cc0
00d29d1b  498903                  MOV qword ptr [R11],RAX
00d29d1e  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d29d22  4d894308                MOV qword ptr [R11 + 0x8],R8
00d29d26  48894218                MOV qword ptr [RDX + 0x18],RAX
00d29d2a  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00d29d32  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00d29d3a  4889d1                  MOV RCX,RDX
00d29d3d  bf02000000              MOV EDI,0x2
00d29d42  4889fe                  MOV RSI,RDI
00d29d45  e85621ffff              CALL 0x00d1bea0
00d29d4a  e8d1e4d2ff              CALL 0x00a58220
00d29d4f  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d29d57  488d0522be2d00          LEA RAX,[0x1005b80]
00d29d5e  6690                    NOP
00d29d60  e81b866eff              CALL 0x00412380
00d29d65  48c740082c000000        MOV qword ptr [RAX + 0x8],0x2c
00d29d6d  488d0d10a83f00          LEA RCX,[0x1124584]
00d29d74  488908                  MOV qword ptr [RAX],RCX
00d29d77  833d62f8560100          CMP dword ptr [0x022995e0],0x0
00d29d7e  6690                    NOP
00d29d80  750a                    JNZ 0x00d29d8c
00d29d82  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d29d8a  eb10                    JMP 0x00d29d9c
00d29d8c  e80f9f74ff              CALL 0x00473ca0
00d29d91  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d29d99  49890b                  MOV qword ptr [R11],RCX
00d29d9c  48894810                MOV qword ptr [RAX + 0x10],RCX
00d29da0  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d29da8  0f1001                  MOVUPS XMM0,xmmword ptr [RCX]
00d29dab  0f11842460010000        MOVUPS xmmword ptr [RSP + 0x160],XMM0
00d29db3  0f104110                MOVUPS XMM0,xmmword ptr [RCX + 0x10]
00d29db7  0f11842470010000        MOVUPS xmmword ptr [RSP + 0x170],XMM0
00d29dbf  0f104120                MOVUPS XMM0,xmmword ptr [RCX + 0x20]
00d29dc3  0f11842480010000        MOVUPS xmmword ptr [RSP + 0x180],XMM0
00d29dcb  488d0d4ec7dc00          LEA RCX,[0x1af6520]
00d29dd2  48898c2430010000        MOV qword ptr [RSP + 0x130],RCX
00d29dda  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00d29de2  48c7442438cd270000      MOV qword ptr [RSP + 0x38],0x27cd
00d29deb  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d29df0  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d29df8  488b02                  MOV RAX,qword ptr [RDX]
00d29dfb  ffd0                    CALL RAX
00d29dfd  4c8b5c2438              MOV R11,qword ptr [RSP + 0x38]
00d29e02  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00d29e0a  4c8b8c2430010000        MOV R9,qword ptr [RSP + 0x130]
00d29e12  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00d29e1a  4c8b942438010000        MOV R10,qword ptr [RSP + 0x138]
00d29e22  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d29e2a  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00d29e32  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00d29e3a  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00d29e42  4881c498010000          ADD RSP,0x198
00d29e49  5d                      POP RBP
00d29e4a  c3                      RET
00d29e4b  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d29e53  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d29e58  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d29e5d  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00d29e65  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00d29e6d  e8ee1affff              CALL 0x00d1b960
00d29e72  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d29e7a  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00d29e83  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00d29e8c  488d0d2d062100          LEA RCX,[0xf3a4c0]
00d29e93  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00d29e9b  488d157ea9dc00          LEA RDX,[0x1af4820]
00d29ea2  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d29eaa  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d29eb2  31c0                    XOR EAX,EAX
00d29eb4  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d29eb9  e842f972ff              CALL 0x00459800
00d29ebe  6690                    NOP
00d29ec0  e85b5e6eff              CALL 0x0040fd20
00d29ec5  488d0df4052100          LEA RCX,[0xf3a4c0]
00d29ecc  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00d29ed4  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00d29edc  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d29ee4  488d9c2440010000        LEA RBX,[RSP + 0x140]
00d29eec  bf02000000              MOV EDI,0x2
00d29ef1  4889f9                  MOV RCX,RDI
00d29ef4  e847aadaff              CALL 0x00ad4940
00d29ef9  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d29f01  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d29f06  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d29f0b  488d3d4eb11e00          LEA RDI,[0xf15060]
00d29f12  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d29f1a  e8e1147fff              CALL 0x0051b400
00d29f1f  90                      NOP
00d29f20  4885c0                  TEST RAX,RAX
00d29f23  7524                    JNZ 0x00d29f49
00d29f25  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d29f2d  4c8b02                  MOV R8,qword ptr [RDX]
00d29f30  4d85c0                  TEST R8,R8
00d29f33  0f8448020000            JZ 0x00d2a181
00d29f39  0f1f8000000000          NOP dword ptr [RAX]
00d29f40  4885c0                  TEST RAX,RAX
00d29f43  0f849c000000            JZ 0x00d29fe5
00d29f49  488d05d0232200          LEA RAX,[0xf4c320]
00d29f50  e82b846eff              CALL 0x00412380
00d29f55  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d29f5d  488d0d5c052100          LEA RCX,[0xf3a4c0]
00d29f64  488908                  MOV qword ptr [RAX],RCX
00d29f67  488d15c2a8dc00          LEA RDX,[0x1af4830]
00d29f6e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d29f72  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d29f7a  31c0                    XOR EAX,EAX
00d29f7c  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d29f81  e87af872ff              CALL 0x00459800
00d29f86  e8955d6eff              CALL 0x0040fd20
00d29f8b  488d0d2e052100          LEA RCX,[0xf3a4c0]
00d29f92  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d29f9a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d29f9e  833d3bf6560100          CMP dword ptr [0x022995e0],0x0
00d29fa5  7410                    JZ 0x00d29fb7
00d29fa7  e8149d74ff              CALL 0x00473cc0
00d29fac  498903                  MOV qword ptr [R11],RAX
00d29faf  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d29fb3  4d894308                MOV qword ptr [R11 + 0x8],R8
00d29fb7  48894218                MOV qword ptr [RDX + 0x18],RAX
00d29fbb  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00d29fc3  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00d29fcb  4889d1                  MOV RCX,RDX
00d29fce  bf02000000              MOV EDI,0x2
00d29fd3  4889fe                  MOV RSI,RDI
00d29fd6  e8c51effff              CALL 0x00d1bea0
00d29fdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d29fe0  e99d000000              JMP 0x00d2a082
00d29fe5  4d85c0                  TEST R8,R8
00d29fe8  0f8494000000            JZ 0x00d2a082
00d29fee  488d052b232200          LEA RAX,[0xf4c320]
00d29ff5  e886836eff              CALL 0x00412380
00d29ffa  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d2a002  488d0db7042100          LEA RCX,[0xf3a4c0]
00d2a009  488908                  MOV qword ptr [RAX],RCX
00d2a00c  488d0d2da8dc00          LEA RCX,[0x1af4840]
00d2a013  48894808                MOV qword ptr [RAX + 0x8],RCX
00d2a017  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d2a01f  488b11                  MOV RDX,qword ptr [RCX]
00d2a022  4889d0                  MOV RAX,RDX
00d2a025  e8765c6eff              CALL 0x0040fca0
00d2a02a  488d0d0f062100          LEA RCX,[0xf3a640]
00d2a031  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d2a039  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2a03d  833d9cf5560100          CMP dword ptr [0x022995e0],0x0
00d2a044  7410                    JZ 0x00d2a056
00d2a046  e8759c74ff              CALL 0x00473cc0
00d2a04b  498903                  MOV qword ptr [R11],RAX
00d2a04e  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d2a052  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2a056  48894218                MOV qword ptr [RDX + 0x18],RAX
00d2a05a  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00d2a062  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00d2a06a  4889d1                  MOV RCX,RDX
00d2a06d  bf02000000              MOV EDI,0x2
00d2a072  4889fe                  MOV RSI,RDI
00d2a075  e8261effff              CALL 0x00d1bea0
00d2a07a  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d2a082  e899e1d2ff              CALL 0x00a58220
00d2a087  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d2a08f  488d05eaba2d00          LEA RAX,[0x1005b80]
00d2a096  e8e5826eff              CALL 0x00412380
00d2a09b  48c740082c000000        MOV qword ptr [RAX + 0x8],0x2c
00d2a0a3  488d0ddaa43f00          LEA RCX,[0x1124584]
00d2a0aa  488908                  MOV qword ptr [RAX],RCX
00d2a0ad  833d2cf5560100          CMP dword ptr [0x022995e0],0x0
00d2a0b4  750c                    JNZ 0x00d2a0c2
00d2a0b6  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d2a0be  6690                    NOP
00d2a0c0  eb10                    JMP 0x00d2a0d2
00d2a0c2  e8d99b74ff              CALL 0x00473ca0
00d2a0c7  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d2a0cf  49890b                  MOV qword ptr [R11],RCX
00d2a0d2  48894810                MOV qword ptr [RAX + 0x10],RCX
00d2a0d6  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d2a0de  0f1001                  MOVUPS XMM0,xmmword ptr [RCX]
00d2a0e1  0f11842460010000        MOVUPS xmmword ptr [RSP + 0x160],XMM0
00d2a0e9  0f104110                MOVUPS XMM0,xmmword ptr [RCX + 0x10]
00d2a0ed  0f11842470010000        MOVUPS xmmword ptr [RSP + 0x170],XMM0
00d2a0f5  0f104120                MOVUPS XMM0,xmmword ptr [RCX + 0x20]
00d2a0f9  0f11842480010000        MOVUPS xmmword ptr [RSP + 0x180],XMM0
00d2a101  488d0d18c4dc00          LEA RCX,[0x1af6520]
00d2a108  48898c2430010000        MOV qword ptr [RSP + 0x130],RCX
00d2a110  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00d2a118  48c7442438ce270000      MOV qword ptr [RSP + 0x38],0x27ce
00d2a121  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d2a126  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d2a12e  488b02                  MOV RAX,qword ptr [RDX]
00d2a131  ffd0                    CALL RAX
00d2a133  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00d2a13b  4c8b5c2438              MOV R11,qword ptr [RSP + 0x38]
00d2a140  4c8b8c2430010000        MOV R9,qword ptr [RSP + 0x130]
00d2a148  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00d2a150  4c8b942438010000        MOV R10,qword ptr [RSP + 0x138]
00d2a158  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d2a160  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00d2a168  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00d2a170  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00d2a178  4881c498010000          ADD RSP,0x198
00d2a17f  5d                      POP RBP
00d2a180  c3                      RET
00d2a181  31c0                    XOR EAX,EAX
00d2a183  488d1d3ec43d00          LEA RBX,[0x11065c8]
00d2a18a  b916000000              MOV ECX,0x16
00d2a18f  488bbc2498000000        MOV RDI,qword ptr [RSP + 0x98]
00d2a197  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00d2a19c  0f1f4000                NOP dword ptr [RAX]
00d2a1a0  e8dbf272ff              CALL 0x00459480
00d2a1a5  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d2a1ad  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d2a1b5  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d2a1ba  31c0                    XOR EAX,EAX
00d2a1bc  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d2a1c4  e837f672ff              CALL 0x00459800
00d2a1c9  488b942408020000        MOV RDX,qword ptr [RSP + 0x208]
00d2a1d1  4c8b02                  MOV R8,qword ptr [RDX]
00d2a1d4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00d2a1d8  4d8b4078                MOV R8,qword ptr [R8 + 0x78]
00d2a1dc  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d2a1e4  4889c7                  MOV RDI,RAX
00d2a1e7  4889de                  MOV RSI,RBX
00d2a1ea  4889d0                  MOV RAX,RDX
00d2a1ed  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00d2a1f5  4c89c2                  MOV RDX,R8
00d2a1f8  49b8005847f80d000000    MOV R8,0xdf8475800
00d2a202  ffd2                    CALL RDX
00d2a204  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d2a20c  0f1002                  MOVUPS XMM0,xmmword ptr [RDX]
00d2a20f  0f11842460010000        MOVUPS xmmword ptr [RSP + 0x160],XMM0
00d2a217  0f104210                MOVUPS XMM0,xmmword ptr [RDX + 0x10]
00d2a21b  0f11842470010000        MOVUPS xmmword ptr [RSP + 0x170],XMM0
00d2a223  0f104220                MOVUPS XMM0,xmmword ptr [RDX + 0x20]
00d2a227  0f11842480010000        MOVUPS xmmword ptr [RSP + 0x180],XMM0
00d2a22f  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d2a238  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d2a241  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d2a246  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d2a24e  4c8b02                  MOV R8,qword ptr [RDX]
00d2a251  41ffd0                  CALL R8
00d2a254  4c8b5c2438              MOV R11,qword ptr [RSP + 0x38]
00d2a259  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00d2a261  4c8b8c2430010000        MOV R9,qword ptr [RSP + 0x130]
00d2a269  4c8b942438010000        MOV R10,qword ptr [RSP + 0x138]
00d2a271  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00d2a279  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d2a281  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00d2a289  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00d2a291  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00d2a299  4881c498010000          ADD RSP,0x198
00d2a2a0  5d                      POP RBP
00d2a2a1  c3                      RET
00d2a2a2  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d2a2aa  0f1002                  MOVUPS XMM0,xmmword ptr [RDX]
00d2a2ad  0f11842460010000        MOVUPS xmmword ptr [RSP + 0x160],XMM0
00d2a2b5  0f104210                MOVUPS XMM0,xmmword ptr [RDX + 0x10]
00d2a2b9  0f11842470010000        MOVUPS xmmword ptr [RSP + 0x170],XMM0
00d2a2c1  0f104220                MOVUPS XMM0,xmmword ptr [RDX + 0x20]
00d2a2c5  0f11842480010000        MOVUPS xmmword ptr [RSP + 0x180],XMM0
00d2a2cd  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d2a2d6  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d2a2df  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00d2a2e7  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00d2a2ef  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d2a2f7  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00d2a2ff  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00d2a307  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00d2a30f  4531c9                  XOR R9D,R9D
00d2a312  4531d2                  XOR R10D,R10D
00d2a315  4531db                  XOR R11D,R11D
00d2a318  4881c498010000          ADD RSP,0x198
00d2a31f  5d                      POP RBP
00d2a320  c3                      RET
00d2a374  4889442468              MOV qword ptr [RSP + 0x68],RAX
00d2a379  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d2a37e  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00d2a383  e8587a74ff              CALL 0x00471de0
00d2a388  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00d2a38d  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d2a392  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d2a397  e904f3ffff              JMP 0x00d296a0
