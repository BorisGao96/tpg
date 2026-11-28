// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getCompletionTraceLogData
// function_id: FUNC-0xe19380
// entry: 0xe19380  body_end(excl): 0xe1cef8
// instructions: 2453

00e19380  4989e4                  MOV R12,RSP
00e19383  4981eca8170000          SUB R12,0x17a8
00e1938a  0f823c3b0000            JC 0x00e1cecc
00e19390  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e19394  0f86323b0000            JBE 0x00e1cecc
00e1939a  55                      PUSH RBP
00e1939b  4889e5                  MOV RBP,RSP
00e1939e  4881ec20180000          SUB RSP,0x1820
00e193a5  48899c2438180000        MOV qword ptr [RSP + 0x1838],RBX
00e193ad  48898c2440180000        MOV qword ptr [RSP + 0x1840],RCX
00e193b5  48899c24a0080000        MOV qword ptr [RSP + 0x8a0],RBX
00e193bd  4889842430180000        MOV qword ptr [RSP + 0x1830],RAX
00e193c5  4889d8                  MOV RAX,RBX
00e193c8  4889cb                  MOV RBX,RCX
00e193cb  e85017f0ff              CALL 0x00d1ab20
00e193d0  4883fb10                CMP RBX,0x10
00e193d4  7c05                    JL 0x00e193db
00e193d6  bb10000000              MOV EBX,0x10
00e193db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e193e0  4883fb02                CMP RBX,0x2
00e193e4  7c0a                    JL 0x00e193f0
00e193e6  668138666b              CMP word ptr [RAX],0x6b66
00e193eb  0f94c2                  SETZ DL
00e193ee  eb02                    JMP 0x00e193f2
00e193f0  31d2                    XOR EDX,EDX
00e193f2  48898424f0060000        MOV qword ptr [RSP + 0x6f0],RAX
00e193fa  48899c24f8020000        MOV qword ptr [RSP + 0x2f8],RBX
00e19402  84d2                    TEST DL,DL
00e19404  7420                    JZ 0x00e19426
00e19406  4883fb02                CMP RBX,0x2
00e1940a  0f82ae3a0000            JC 0x00e1cebe
00e19410  488d53fe                LEA RDX,[RBX + -0x2]
00e19414  4989d1                  MOV R9,RDX
00e19417  48f7da                  NEG RDX
00e1941a  48c1fa3f                SAR RDX,0x3f
00e1941e  83e202                  AND EDX,0x2
00e19421  4801c2                  ADD RDX,RAX
00e19424  eb06                    JMP 0x00e1942c
00e19426  4989d9                  MOV R9,RBX
00e19429  4889c2                  MOV RDX,RAX
00e1942c  4c898c2450020000        MOV qword ptr [RSP + 0x250],R9
00e19434  4889942410060000        MOV qword ptr [RSP + 0x610],RDX
00e1943c  90                      NOP
00e1943d  4889d0                  MOV RAX,RDX
00e19440  4c89cb                  MOV RBX,R9
00e19443  488d0dd645cd00          LEA RCX,[0x1aeda20]
00e1944a  bf01000000              MOV EDI,0x1
00e1944f  31f6                    XOR ESI,ESI
00e19451  49c7c0ffffffff          MOV R8,-0x1
00e19458  e8e3826fff              CALL 0x00511740
00e1945d  0f1f00                  NOP dword ptr [RAX]
00e19460  4885db                  TEST RBX,RBX
00e19463  7409                    JZ 0x00e1946e
00e19465  4c8b4808                MOV R9,qword ptr [RAX + 0x8]
00e19469  488b10                  MOV RDX,qword ptr [RAX]
00e1946c  eb10                    JMP 0x00e1947e
00e1946e  4c8b8c2450020000        MOV R9,qword ptr [RSP + 0x250]
00e19476  488b942410060000        MOV RDX,qword ptr [RSP + 0x610]
00e1947e  4c898c24b0020000        MOV qword ptr [RSP + 0x2b0],R9
00e19486  4889942480060000        MOV qword ptr [RSP + 0x680],RDX
00e1948e  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19496  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1949e  6690                    NOP
00e194a0  e81bedefff              CALL 0x00d181c0
00e194a5  48899c2480020000        MOV qword ptr [RSP + 0x280],RBX
00e194ad  4889842440060000        MOV qword ptr [RSP + 0x640],RAX
00e194b5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e194bd  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e194c5  e8b6edefff              CALL 0x00d18280
00e194ca  48899c2478020000        MOV qword ptr [RSP + 0x278],RBX
00e194d2  4889842438060000        MOV qword ptr [RSP + 0x638],RAX
00e194da  488d057f2d1700          LEA RAX,[0xf8c260]
00e194e1  e89a8e5fff              CALL 0x00412380
00e194e6  48898424b0080000        MOV qword ptr [RSP + 0x8b0],RAX
00e194ee  e8ed985fff              CALL 0x00412de0
00e194f3  833de600480100          CMP dword ptr [0x022995e0],0x0
00e194fa  750a                    JNZ 0x00e19506
00e194fc  488b8c24b0080000        MOV RCX,qword ptr [RSP + 0x8b0]
00e19504  eb17                    JMP 0x00e1951d
00e19506  e8b5a765ff              CALL 0x00473cc0
00e1950b  498903                  MOV qword ptr [R11],RAX
00e1950e  488b8c24b0080000        MOV RCX,qword ptr [RSP + 0x8b0]
00e19516  488b11                  MOV RDX,qword ptr [RCX]
00e19519  49895308                MOV qword ptr [R11 + 0x8],RDX
00e1951d  488901                  MOV qword ptr [RCX],RAX
00e19520  488d05392d1700          LEA RAX,[0xf8c260]
00e19527  e8548e5fff              CALL 0x00412380
00e1952c  48898424a8080000        MOV qword ptr [RSP + 0x8a8],RAX
00e19534  e8a7985fff              CALL 0x00412de0
00e19539  833da000480100          CMP dword ptr [0x022995e0],0x0
00e19540  750a                    JNZ 0x00e1954c
00e19542  488b8c24a8080000        MOV RCX,qword ptr [RSP + 0x8a8]
00e1954a  eb17                    JMP 0x00e19563
00e1954c  e86fa765ff              CALL 0x00473cc0
00e19551  498903                  MOV qword ptr [R11],RAX
00e19554  488b8c24a8080000        MOV RCX,qword ptr [RSP + 0x8a8]
00e1955c  488b11                  MOV RDX,qword ptr [RCX]
00e1955f  49895308                MOV qword ptr [R11 + 0x8],RDX
00e19563  488901                  MOV qword ptr [RCX],RAX
00e19566  e875985fff              CALL 0x00412de0
00e1956b  4889842488060000        MOV qword ptr [RSP + 0x688],RAX
00e19573  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00e1957b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e19580  4885c9                  TEST RCX,RCX
00e19583  0f8404010000            JZ 0x00e1968d
00e19589  31c0                    XOR EAX,EAX
00e1958b  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e19593  e8280464ff              CALL 0x004599c0
00e19598  488d3d81ce1000          LEA RDI,[0xf26420]
00e1959f  488bb424b0080000        MOV RSI,qword ptr [RSP + 0x8b0]
00e195a7  e8541e70ff              CALL 0x0051b400
00e195ac  488b9424b0080000        MOV RDX,qword ptr [RSP + 0x8b0]
00e195b4  488b1a                  MOV RBX,qword ptr [RDX]
00e195b7  488dbc24580b0000        LEA RDI,[RSP + 0xb58]
00e195bf  488d7fe0                LEA RDI,[RDI + -0x20]
00e195c3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e195c8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e195cd  e8b9ad65ff              CALL 0x0047438b
00e195d2  488b6d00                MOV RBP,qword ptr [RBP]
00e195d6  488d05832c1700          LEA RAX,[0xf8c260]
00e195dd  488d8c24580b0000        LEA RCX,[RSP + 0xb58]
00e195e5  e8d6ab5fff              CALL 0x004141c0
00e195ea  eb10                    JMP 0x00e195fc
00e195ec  488908                  MOV qword ptr [RAX],RCX
00e195ef  488d8424580b0000        LEA RAX,[RSP + 0xb58]
00e195f7  e864ae5fff              CALL 0x00414460
00e195fc  488b9424580b0000        MOV RDX,qword ptr [RSP + 0xb58]
00e19604  4885d2                  TEST RDX,RDX
00e19607  747c                    JZ 0x00e19685
00e19609  488b0a                  MOV RCX,qword ptr [RDX]
00e1960c  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e19610  488b9424600b0000        MOV RDX,qword ptr [RSP + 0xb60]
00e19618  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e1961c  4889b42470020000        MOV qword ptr [RSP + 0x270],RSI
00e19624  488b12                  MOV RDX,qword ptr [RDX]
00e19627  4889942430060000        MOV qword ptr [RSP + 0x630],RDX
00e1962f  488d052a2c1700          LEA RAX,[0xf8c260]
00e19636  488b9c2488060000        MOV RBX,qword ptr [RSP + 0x688]
00e1963e  6690                    NOP
00e19640  e81be85fff              CALL 0x00417e60
00e19645  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00e1964d  48895008                MOV qword ptr [RAX + 0x8],RDX
00e19651  833d88ff470100          CMP dword ptr [0x022995e0],0x0
00e19658  750a                    JNZ 0x00e19664
00e1965a  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e19662  eb88                    JMP 0x00e195ec
00e19664  e857a665ff              CALL 0x00473cc0
00e19669  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e19671  49890b                  MOV qword ptr [R11],RCX
00e19674  488b10                  MOV RDX,qword ptr [RAX]
00e19677  49895308                MOV qword ptr [R11 + 0x8],RDX
00e1967b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e19680  e967ffffff              JMP 0x00e195ec
00e19685  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00e1968d  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00e19695  4885c9                  TEST RCX,RCX
00e19698  0f840f010000            JZ 0x00e197ad
00e1969e  31c0                    XOR EAX,EAX
00e196a0  488b9c2438060000        MOV RBX,qword ptr [RSP + 0x638]
00e196a8  e8130364ff              CALL 0x004599c0
00e196ad  488d3d6ccd1000          LEA RDI,[0xf26420]
00e196b4  488bb424a8080000        MOV RSI,qword ptr [RSP + 0x8a8]
00e196bc  0f1f4000                NOP dword ptr [RAX]
00e196c0  e83b1d70ff              CALL 0x0051b400
00e196c5  488b9424a8080000        MOV RDX,qword ptr [RSP + 0x8a8]
00e196cd  488b1a                  MOV RBX,qword ptr [RDX]
00e196d0  488dbc24580b0000        LEA RDI,[RSP + 0xb58]
00e196d8  488d7fe0                LEA RDI,[RDI + -0x20]
00e196dc  0f1f4000                NOP dword ptr [RAX]
00e196e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e196e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e196ea  e89cac65ff              CALL 0x0047438b
00e196ef  488b6d00                MOV RBP,qword ptr [RBP]
00e196f3  488d05662b1700          LEA RAX,[0xf8c260]
00e196fa  488d8c24580b0000        LEA RCX,[RSP + 0xb58]
00e19702  e8b9aa5fff              CALL 0x004141c0
00e19707  eb10                    JMP 0x00e19719
00e19709  488908                  MOV qword ptr [RAX],RCX
00e1970c  488d8424580b0000        LEA RAX,[RSP + 0xb58]
00e19714  e847ad5fff              CALL 0x00414460
00e19719  488b9424580b0000        MOV RDX,qword ptr [RSP + 0xb58]
00e19721  4885d2                  TEST RDX,RDX
00e19724  747f                    JZ 0x00e197a5
00e19726  488b0a                  MOV RCX,qword ptr [RDX]
00e19729  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e1972d  488b9424600b0000        MOV RDX,qword ptr [RSP + 0xb60]
00e19735  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e19739  4889b42468020000        MOV qword ptr [RSP + 0x268],RSI
00e19741  488b12                  MOV RDX,qword ptr [RDX]
00e19744  4889942428060000        MOV qword ptr [RSP + 0x628],RDX
00e1974c  488d050d2b1700          LEA RAX,[0xf8c260]
00e19753  488b9c2488060000        MOV RBX,qword ptr [RSP + 0x688]
00e1975b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e19760  e8fbe65fff              CALL 0x00417e60
00e19765  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e1976d  48895008                MOV qword ptr [RAX + 0x8],RDX
00e19771  833d68fe470100          CMP dword ptr [0x022995e0],0x0
00e19778  750a                    JNZ 0x00e19784
00e1977a  488b8c2428060000        MOV RCX,qword ptr [RSP + 0x628]
00e19782  eb85                    JMP 0x00e19709
00e19784  e837a565ff              CALL 0x00473cc0
00e19789  488b8c2428060000        MOV RCX,qword ptr [RSP + 0x628]
00e19791  49890b                  MOV qword ptr [R11],RCX
00e19794  488b10                  MOV RDX,qword ptr [RAX]
00e19797  49895308                MOV qword ptr [R11 + 0x8],RDX
00e1979b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e197a0  e964ffffff              JMP 0x00e19709
00e197a5  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00e197ad  4889c3                  MOV RBX,RAX
00e197b0  488d05a92a1700          LEA RAX,[0xf8c260]
00e197b7  e8a48470ff              CALL 0x00521c60
00e197bc  4889842490060000        MOV qword ptr [RSP + 0x690],RAX
00e197c4  48899c24b8020000        MOV qword ptr [RSP + 0x2b8],RBX
00e197cc  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e197d4  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e197dc  0f1f4000                NOP dword ptr [RAX]
00e197e0  e89be7efff              CALL 0x00d17f80
00e197e5  4885db                  TEST RBX,RBX
00e197e8  7515                    JNZ 0x00e197ff
00e197ea  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e197f2  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e197fa  e841e8efff              CALL 0x00d18040
00e197ff  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e19807  4889842498060000        MOV qword ptr [RSP + 0x698],RAX
00e1980f  e8ecea6bff              CALL 0x004d8300
00e19814  48898424c0050000        MOV qword ptr [RSP + 0x5c0],RAX
00e1981c  48899c24b8050000        MOV qword ptr [RSP + 0x5b8],RBX
00e19824  48898c2498080000        MOV qword ptr [RSP + 0x898],RCX
00e1982c  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19834  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1983c  0f1f4000                NOP dword ptr [RAX]
00e19840  e8dbf1efff              CALL 0x00d18a20
00e19845  4889c7                  MOV RDI,RAX
00e19848  4889de                  MOV RSI,RBX
00e1984b  4989c8                  MOV R8,RCX
00e1984e  488b8424c0050000        MOV RAX,qword ptr [RSP + 0x5c0]
00e19856  488b9c24b8050000        MOV RBX,qword ptr [RSP + 0x5b8]
00e1985e  488b8c2498080000        MOV RCX,qword ptr [RSP + 0x898]
00e19866  e8d5e36bff              CALL 0x004d7c40
00e1986b  4889c1                  MOV RCX,RAX
00e1986e  48c1f83f                SAR RAX,0x3f
00e19872  4889c2                  MOV RDX,RAX
00e19875  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e1987f  4889d3                  MOV RBX,RDX
00e19882  48f7e9                  IMUL RCX
00e19885  48c1fa12                SAR RDX,0x12
00e19889  4829da                  SUB RDX,RBX
00e1988c  4889d0                  MOV RAX,RDX
00e1988f  e80c645fff              CALL 0x0040fca0
00e19894  488b8c24a0080000        MOV RCX,qword ptr [RSP + 0x8a0]
00e1989c  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e198a3  488d1d95292e00          LEA RBX,[0x10fc23f]
00e198aa  488d3d4f0e1200          LEA RDI,[0xf3a700]
00e198b1  4889c6                  MOV RSI,RAX
00e198b4  488b842440180000        MOV RAX,qword ptr [RSP + 0x1840]
00e198bc  b90e000000              MOV ECX,0xe
00e198c1  ffd2                    CALL RDX
00e198c3  90                      NOP
00e198c4  e8f7136eff              CALL 0x004facc0
00e198c9  48898424b0060000        MOV qword ptr [RSP + 0x6b0],RAX
00e198d1  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e198d9  488d0d18672d00          LEA RCX,[0x10efff8]
00e198e0  bf06000000              MOV EDI,0x6
00e198e5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e198ed  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e198f5  e886f7ffff              CALL 0x00e19080
00e198fa  e881f066ff              CALL 0x00488980
00e198ff  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00e19907  488b8c24a0080000        MOV RCX,qword ptr [RSP + 0x8a0]
00e1990f  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e19916  488b842440180000        MOV RAX,qword ptr [RSP + 0x1840]
00e1991e  6690                    NOP
00e19920  ffd2                    CALL RDX
00e19922  488b5838                MOV RBX,qword ptr [RAX + 0x38]
00e19926  488d05d3bc2600          LEA RAX,[0x1085600]
00e1992d  e82e8370ff              CALL 0x00521c60
00e19932  4889842478060000        MOV qword ptr [RSP + 0x678],RAX
00e1993a  48899c24a8020000        MOV qword ptr [RSP + 0x2a8],RBX
00e19942  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1994a  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19952  e84904f0ff              CALL 0x00d19da0
00e19957  e864f8ffff              CALL 0x00e191c0
00e1995c  48898424c8060000        MOV qword ptr [RSP + 0x6c8],RAX
00e19964  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00e1996c  48898c24c0060000        MOV qword ptr [RSP + 0x6c0],RCX
00e19974  4889bc24e0020000        MOV qword ptr [RSP + 0x2e0],RDI
00e1997c  488b9424a0080000        MOV RDX,qword ptr [RSP + 0x8a0]
00e19984  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e1998b  488b842440180000        MOV RAX,qword ptr [RSP + 0x1840]
00e19993  ffd6                    CALL RSI
00e19995  488b88b0000000          MOV RCX,qword ptr [RAX + 0xb0]
00e1999c  488b98b8000000          MOV RBX,qword ptr [RAX + 0xb8]
00e199a3  4889c8                  MOV RAX,RCX
00e199a6  e8757c75ff              CALL 0x00571620
00e199ab  4889842458060000        MOV qword ptr [RSP + 0x658],RAX
00e199b3  48899c2498020000        MOV qword ptr [RSP + 0x298],RBX
00e199bb  48898c2450060000        MOV qword ptr [RSP + 0x650],RCX
00e199c3  4889bc2490020000        MOV qword ptr [RSP + 0x290],RDI
00e199cb  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e199d3  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e199db  488d0d01342e00          LEA RCX,[0x10fcde3]
00e199e2  bf0f000000              MOV EDI,0xf
00e199e7  e894f6ffff              CALL 0x00e19080
00e199ec  488d0d0540cd00          LEA RCX,[0x1aed9f8]
00e199f3  bf01000000              MOV EDI,0x1
00e199f8  31f6                    XOR ESI,ESI
00e199fa  49c7c0ffffffff          MOV R8,-0x1
00e19a01  e83a7d6fff              CALL 0x00511740
00e19a06  4885db                  TEST RBX,RBX
00e19a09  7409                    JZ 0x00e19a14
00e19a0b  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e19a0f  488b00                  MOV RAX,qword ptr [RAX]
00e19a12  eb10                    JMP 0x00e19a24
00e19a14  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00e19a1c  488b842458060000        MOV RAX,qword ptr [RSP + 0x658]
00e19a24  48899c2498020000        MOV qword ptr [RSP + 0x298],RBX
00e19a2c  4889842458060000        MOV qword ptr [RSP + 0x658],RAX
00e19a34  488d0d812d2f00          LEA RCX,[0x110c7bc]
00e19a3b  bf1b000000              MOV EDI,0x1b
00e19a40  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19a48  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19a50  e8cbf6ffff              CALL 0x00e19120
00e19a55  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e19a5d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19a65  488d0d0b5b2e00          LEA RCX,[0x10ff577]
00e19a6c  bf11000000              MOV EDI,0x11
00e19a71  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19a79  e802f6ffff              CALL 0x00e19080
00e19a7e  48899c2488020000        MOV qword ptr [RSP + 0x288],RBX
00e19a86  4889842448060000        MOV qword ptr [RSP + 0x648],RAX
00e19a8e  488d0d99332e00          LEA RCX,[0x10fce2e]
00e19a95  bf0f000000              MOV EDI,0xf
00e19a9a  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19aa2  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19aaa  e8d1f5ffff              CALL 0x00e19080
00e19aaf  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00e19ab7  4883fa04                CMP RDX,0x4
00e19abb  7514                    JNZ 0x00e19ad1
00e19abd  488b942448060000        MOV RDX,qword ptr [RSP + 0x648]
00e19ac5  813a50415353            CMP dword ptr [RDX],0x53534150
00e19acb  7504                    JNZ 0x00e19ad1
00e19acd  31c0                    XOR EAX,EAX
00e19acf  31db                    XOR EBX,EBX
00e19ad1  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00e19ad9  4889842408060000        MOV qword ptr [RSP + 0x608],RAX
00e19ae1  488d0d08142e00          LEA RCX,[0x10faef0]
00e19ae8  bf0d000000              MOV EDI,0xd
00e19aed  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19af5  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19afd  0f1f00                  NOP dword ptr [RAX]
00e19b00  e87bf5ffff              CALL 0x00e19080
00e19b05  4885db                  TEST RBX,RBX
00e19b08  7407                    JZ 0x00e19b11
00e19b0a  ba01000000              MOV EDX,0x1
00e19b0f  eb54                    JMP 0x00e19b65
00e19b11  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19b19  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19b21  488d0d55222e00          LEA RCX,[0x10fbd7d]
00e19b28  bf0e000000              MOV EDI,0xe
00e19b2d  e84ef5ffff              CALL 0x00e19080
00e19b32  4885db                  TEST RBX,RBX
00e19b35  7407                    JZ 0x00e19b3e
00e19b37  ba01000000              MOV EDX,0x1
00e19b3c  eb27                    JMP 0x00e19b65
00e19b3e  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19b46  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19b4e  488d0d225a2e00          LEA RCX,[0x10ff577]
00e19b55  bf11000000              MOV EDI,0x11
00e19b5a  e821f5ffff              CALL 0x00e19080
00e19b5f  4885db                  TEST RBX,RBX
00e19b62  0f95c2                  SETNZ DL
00e19b65  84d2                    TEST DL,DL
00e19b67  7407                    JZ 0x00e19b70
00e19b69  ba01000000              MOV EDX,0x1
00e19b6e  eb54                    JMP 0x00e19bc4
00e19b70  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19b78  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19b80  488d0da7322e00          LEA RCX,[0x10fce2e]
00e19b87  bf0f000000              MOV EDI,0xf
00e19b8c  e8eff4ffff              CALL 0x00e19080
00e19b91  4885db                  TEST RBX,RBX
00e19b94  7407                    JZ 0x00e19b9d
00e19b96  ba01000000              MOV EDX,0x1
00e19b9b  eb27                    JMP 0x00e19bc4
00e19b9d  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19ba5  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19bad  488d0d44992e00          LEA RCX,[0x11034f8]
00e19bb4  bf14000000              MOV EDI,0x14
00e19bb9  e8c2f4ffff              CALL 0x00e19080
00e19bbe  4885db                  TEST RBX,RBX
00e19bc1  0f95c2                  SETNZ DL
00e19bc4  84d2                    TEST DL,DL
00e19bc6  7407                    JZ 0x00e19bcf
00e19bc8  ba01000000              MOV EDX,0x1
00e19bcd  eb54                    JMP 0x00e19c23
00e19bcf  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19bd7  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19bdf  488d0d3d6e2e00          LEA RCX,[0x1100a23]
00e19be6  bf12000000              MOV EDI,0x12
00e19beb  e890f4ffff              CALL 0x00e19080
00e19bf0  4885db                  TEST RBX,RBX
00e19bf3  7407                    JZ 0x00e19bfc
00e19bf5  ba01000000              MOV EDX,0x1
00e19bfa  eb27                    JMP 0x00e19c23
00e19bfc  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19c04  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19c0c  488d0d2a322e00          LEA RCX,[0x10fce3d]
00e19c13  bf0f000000              MOV EDI,0xf
00e19c18  e863f4ffff              CALL 0x00e19080
00e19c1d  4885db                  TEST RBX,RBX
00e19c20  0f95c2                  SETNZ DL
00e19c23  84d2                    TEST DL,DL
00e19c25  7511                    JNZ 0x00e19c38
00e19c27  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00e19c2f  4885d2                  TEST RDX,RDX
00e19c32  0f84aa020000            JZ 0x00e19ee2
00e19c38  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19c40  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19c48  488d0da1122e00          LEA RCX,[0x10faef0]
00e19c4f  bf0d000000              MOV EDI,0xd
00e19c54  e827f4ffff              CALL 0x00e19080
00e19c59  48899c24b0050000        MOV qword ptr [RSP + 0x5b0],RBX
00e19c61  4889842490080000        MOV qword ptr [RSP + 0x890],RAX
00e19c69  488d0d0d212e00          LEA RCX,[0x10fbd7d]
00e19c70  bf0e000000              MOV EDI,0xe
00e19c75  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19c7d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19c85  e8f6f3ffff              CALL 0x00e19080
00e19c8a  4889842488080000        MOV qword ptr [RSP + 0x888],RAX
00e19c92  48899c24a8050000        MOV qword ptr [RSP + 0x5a8],RBX
00e19c9a  488d0dd6582e00          LEA RCX,[0x10ff577]
00e19ca1  bf11000000              MOV EDI,0x11
00e19ca6  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19cae  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19cb6  e8c5f3ffff              CALL 0x00e19080
00e19cbb  4889842480080000        MOV qword ptr [RSP + 0x880],RAX
00e19cc3  48899c24a0050000        MOV qword ptr [RSP + 0x5a0],RBX
00e19ccb  488d0d26982e00          LEA RCX,[0x11034f8]
00e19cd2  bf14000000              MOV EDI,0x14
00e19cd7  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19cdf  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19ce7  e894f3ffff              CALL 0x00e19080
00e19cec  4889842478080000        MOV qword ptr [RSP + 0x878],RAX
00e19cf4  48899c2498050000        MOV qword ptr [RSP + 0x598],RBX
00e19cfc  488d0d206d2e00          LEA RCX,[0x1100a23]
00e19d03  bf12000000              MOV EDI,0x12
00e19d08  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19d10  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19d18  e863f3ffff              CALL 0x00e19080
00e19d1d  4889842470080000        MOV qword ptr [RSP + 0x870],RAX
00e19d25  48899c2490050000        MOV qword ptr [RSP + 0x590],RBX
00e19d2d  488d0d09312e00          LEA RCX,[0x10fce3d]
00e19d34  bf0f000000              MOV EDI,0xf
00e19d39  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e19d41  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19d49  e832f3ffff              CALL 0x00e19080
00e19d4e  4889842468080000        MOV qword ptr [RSP + 0x868],RAX
00e19d56  48899c2488050000        MOV qword ptr [RSP + 0x588],RBX
00e19d5e  488d05bb512600          LEA RAX,[0x107ef20]
00e19d65  e816865fff              CALL 0x00412380
00e19d6a  488b9424b0050000        MOV RDX,qword ptr [RSP + 0x5b0]
00e19d72  48895008                MOV qword ptr [RAX + 0x8],RDX
00e19d76  833d63f8470100          CMP dword ptr [0x022995e0],0x0
00e19d7d  750a                    JNZ 0x00e19d89
00e19d7f  488b942490080000        MOV RDX,qword ptr [RSP + 0x890]
00e19d87  eb10                    JMP 0x00e19d99
00e19d89  e8129f65ff              CALL 0x00473ca0
00e19d8e  488b942490080000        MOV RDX,qword ptr [RSP + 0x890]
00e19d96  498913                  MOV qword ptr [R11],RDX
00e19d99  488910                  MOV qword ptr [RAX],RDX
00e19d9c  488b9424a8050000        MOV RDX,qword ptr [RSP + 0x5a8]
00e19da4  48895018                MOV qword ptr [RAX + 0x18],RDX
00e19da8  833d31f8470100          CMP dword ptr [0x022995e0],0x0
00e19daf  750f                    JNZ 0x00e19dc0
00e19db1  488b942488080000        MOV RDX,qword ptr [RSP + 0x888]
00e19db9  eb15                    JMP 0x00e19dd0
00e19dc0  e8db9e65ff              CALL 0x00473ca0
00e19dc5  488b942488080000        MOV RDX,qword ptr [RSP + 0x888]
00e19dcd  498913                  MOV qword ptr [R11],RDX
00e19dd0  48895010                MOV qword ptr [RAX + 0x10],RDX
00e19dd4  488b9424a0050000        MOV RDX,qword ptr [RSP + 0x5a0]
00e19ddc  48895028                MOV qword ptr [RAX + 0x28],RDX
00e19de0  833df9f7470100          CMP dword ptr [0x022995e0],0x0
00e19de7  750a                    JNZ 0x00e19df3
00e19de9  488b942480080000        MOV RDX,qword ptr [RSP + 0x880]
00e19df1  eb10                    JMP 0x00e19e03
00e19df3  e8a89e65ff              CALL 0x00473ca0
00e19df8  488b942480080000        MOV RDX,qword ptr [RSP + 0x880]
00e19e00  498913                  MOV qword ptr [R11],RDX
00e19e03  48895020                MOV qword ptr [RAX + 0x20],RDX
00e19e07  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00e19e0f  48895030                MOV qword ptr [RAX + 0x30],RDX
00e19e13  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00e19e1b  48895040                MOV qword ptr [RAX + 0x40],RDX
00e19e1f  833dbaf7470100          CMP dword ptr [0x022995e0],0x0
00e19e26  750a                    JNZ 0x00e19e32
00e19e28  488bb42408060000        MOV RSI,qword ptr [RSP + 0x608]
00e19e30  eb10                    JMP 0x00e19e42
00e19e32  e8699e65ff              CALL 0x00473ca0
00e19e37  488bb42408060000        MOV RSI,qword ptr [RSP + 0x608]
00e19e3f  498933                  MOV qword ptr [R11],RSI
00e19e42  48897038                MOV qword ptr [RAX + 0x38],RSI
00e19e46  488bbc2498050000        MOV RDI,qword ptr [RSP + 0x598]
00e19e4e  48897850                MOV qword ptr [RAX + 0x50],RDI
00e19e52  833d87f7470100          CMP dword ptr [0x022995e0],0x0
00e19e59  750a                    JNZ 0x00e19e65
00e19e5b  488bbc2478080000        MOV RDI,qword ptr [RSP + 0x878]
00e19e63  eb10                    JMP 0x00e19e75
00e19e65  e8369e65ff              CALL 0x00473ca0
00e19e6a  488bbc2478080000        MOV RDI,qword ptr [RSP + 0x878]
00e19e72  49893b                  MOV qword ptr [R11],RDI
00e19e75  48897848                MOV qword ptr [RAX + 0x48],RDI
00e19e79  488bbc2490050000        MOV RDI,qword ptr [RSP + 0x590]
00e19e81  48897860                MOV qword ptr [RAX + 0x60],RDI
00e19e85  833d54f7470100          CMP dword ptr [0x022995e0],0x0
00e19e8c  750a                    JNZ 0x00e19e98
00e19e8e  488bbc2470080000        MOV RDI,qword ptr [RSP + 0x870]
00e19e96  eb10                    JMP 0x00e19ea8
00e19e98  e8039e65ff              CALL 0x00473ca0
00e19e9d  488bbc2470080000        MOV RDI,qword ptr [RSP + 0x870]
00e19ea5  49893b                  MOV qword ptr [R11],RDI
00e19ea8  48897858                MOV qword ptr [RAX + 0x58],RDI
00e19eac  488bbc2488050000        MOV RDI,qword ptr [RSP + 0x588]
00e19eb4  48897870                MOV qword ptr [RAX + 0x70],RDI
00e19eb8  833d21f7470100          CMP dword ptr [0x022995e0],0x0
00e19ebf  90                      NOP
00e19ec0  750a                    JNZ 0x00e19ecc
00e19ec2  488bbc2468080000        MOV RDI,qword ptr [RSP + 0x868]
00e19eca  eb10                    JMP 0x00e19edc
00e19ecc  e8cf9d65ff              CALL 0x00473ca0
00e19ed1  488bbc2468080000        MOV RDI,qword ptr [RSP + 0x868]
00e19ed9  49893b                  MOV qword ptr [R11],RDI
00e19edc  48897868                MOV qword ptr [RAX + 0x68],RDI
00e19ee0  eb02                    JMP 0x00e19ee4
00e19ee2  31c0                    XOR EAX,EAX
00e19ee4  48898424d0060000        MOV qword ptr [RSP + 0x6d0],RAX
00e19eec  488b9424a0080000        MOV RDX,qword ptr [RSP + 0x8a0]
00e19ef4  488b7278                MOV RSI,qword ptr [RDX + 0x78]
00e19ef8  488d1d89562e00          LEA RBX,[0x10ff588]
00e19eff  b911000000              MOV ECX,0x11
00e19f04  488b842440180000        MOV RAX,qword ptr [RSP + 0x1840]
00e19f0c  ffd6                    CALL RSI
00e19f0e  84c9                    TEST CL,CL
00e19f10  7410                    JZ 0x00e19f22
00e19f12  488d15c7c10f00          LEA RDX,[0xf160e0]
00e19f19  4839d0                  CMP RAX,RDX
00e19f1c  7406                    JZ 0x00e19f24
00e19f1e  31db                    XOR EBX,EBX
00e19f20  eb02                    JMP 0x00e19f24
00e19f22  31db                    XOR EBX,EBX
00e19f24  48899c24e0060000        MOV qword ptr [RSP + 0x6e0],RBX
00e19f2c  488b9424a0080000        MOV RDX,qword ptr [RSP + 0x8a0]
00e19f34  488b7278                MOV RSI,qword ptr [RDX + 0x78]
00e19f38  488b842440180000        MOV RAX,qword ptr [RSP + 0x1840]
00e19f40  b912000000              MOV ECX,0x12
00e19f45  488d1de96a2e00          LEA RBX,[0x1100a35]
00e19f4c  ffd6                    CALL RSI
00e19f4e  84c9                    TEST CL,CL
00e19f50  7410                    JZ 0x00e19f62
00e19f52  488d0d87c10f00          LEA RCX,[0xf160e0]
00e19f59  4839c8                  CMP RAX,RCX
00e19f5c  7406                    JZ 0x00e19f64
00e19f5e  31db                    XOR EBX,EBX
00e19f60  eb02                    JMP 0x00e19f64
00e19f62  31db                    XOR EBX,EBX
00e19f64  48899c24e8060000        MOV qword ptr [RSP + 0x6e8],RBX
00e19f6c  488b8c24e0060000        MOV RCX,qword ptr [RSP + 0x6e0]
00e19f74  4885c9                  TEST RCX,RCX
00e19f77  7505                    JNZ 0x00e19f7e
00e19f79  4885db                  TEST RBX,RBX
00e19f7c  744c                    JZ 0x00e19fca
00e19f7e  488d05bb471d00          LEA RAX,[0xfee740]
00e19f85  e8f6835fff              CALL 0x00412380
00e19f8a  833d4ff6470100          CMP dword ptr [0x022995e0],0x0
00e19f91  7512                    JNZ 0x00e19fa5
00e19f93  488b8c24e0060000        MOV RCX,qword ptr [RSP + 0x6e0]
00e19f9b  488b9424e8060000        MOV RDX,qword ptr [RSP + 0x6e8]
00e19fa3  eb1c                    JMP 0x00e19fc1
00e19fa5  e8169d65ff              CALL 0x00473cc0
00e19faa  488b8c24e0060000        MOV RCX,qword ptr [RSP + 0x6e0]
00e19fb2  49890b                  MOV qword ptr [R11],RCX
00e19fb5  488b9424e8060000        MOV RDX,qword ptr [RSP + 0x6e8]
00e19fbd  49895308                MOV qword ptr [R11 + 0x8],RDX
00e19fc1  488908                  MOV qword ptr [RAX],RCX
00e19fc4  48895008                MOV qword ptr [RAX + 0x8],RDX
00e19fc8  eb02                    JMP 0x00e19fcc
00e19fca  31c0                    XOR EAX,EAX
00e19fcc  48898424d8060000        MOV qword ptr [RSP + 0x6d8],RAX
00e19fd4  4889c3                  MOV RBX,RAX
00e19fd7  488b8424d0060000        MOV RAX,qword ptr [RSP + 0x6d0]
00e19fdf  90                      NOP
00e19fe0  e8bb7ff1ff              CALL 0x00d31fa0
00e19fe5  4889842460060000        MOV qword ptr [RSP + 0x660],RAX
00e19fed  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e19ff5  488d0d232e2e00          LEA RCX,[0x10fce1f]
00e19ffc  bf0f000000              MOV EDI,0xf
00e1a001  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a009  e872f0ffff              CALL 0x00e19080
00e1a00e  4889842490080000        MOV qword ptr [RSP + 0x890],RAX
00e1a016  48899c24b0050000        MOV qword ptr [RSP + 0x5b0],RBX
00e1a01e  488d0df9842d00          LEA RCX,[0x10f251e]
00e1a025  bf06000000              MOV EDI,0x6
00e1a02a  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a032  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a03a  e841f0ffff              CALL 0x00e19080
00e1a03f  4889842488080000        MOV qword ptr [RSP + 0x888],RAX
00e1a047  48899c24a8050000        MOV qword ptr [RSP + 0x5a8],RBX
00e1a04f  488d0df85b2e00          LEA RCX,[0x10ffc4e]
00e1a056  bf11000000              MOV EDI,0x11
00e1a05b  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a063  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a06b  e810f0ffff              CALL 0x00e19080
00e1a070  4889842480080000        MOV qword ptr [RSP + 0x880],RAX
00e1a078  48899c24a0050000        MOV qword ptr [RSP + 0x5a0],RBX
00e1a080  488d0d4a4e2d00          LEA RCX,[0x10eeed1]
00e1a087  bf05000000              MOV EDI,0x5
00e1a08c  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a094  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a09c  0f1f4000                NOP dword ptr [RAX]
00e1a0a0  e8dbefffff              CALL 0x00e19080
00e1a0a5  4889842478080000        MOV qword ptr [RSP + 0x878],RAX
00e1a0ad  48899c2498050000        MOV qword ptr [RSP + 0x598],RBX
00e1a0b5  488d0d8bc82d00          LEA RCX,[0x10f6947]
00e1a0bc  bf09000000              MOV EDI,0x9
00e1a0c1  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a0c9  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a0d1  e8aaefffff              CALL 0x00e19080
00e1a0d6  4889842470080000        MOV qword ptr [RSP + 0x870],RAX
00e1a0de  48899c2490050000        MOV qword ptr [RSP + 0x590],RBX
00e1a0e6  488d0d0b5f2d00          LEA RCX,[0x10efff8]
00e1a0ed  bf06000000              MOV EDI,0x6
00e1a0f2  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a0fa  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a102  e879efffff              CALL 0x00e19080
00e1a107  4889842468080000        MOV qword ptr [RSP + 0x868],RAX
00e1a10f  48899c2488050000        MOV qword ptr [RSP + 0x588],RBX
00e1a117  488d0dd20d2e00          LEA RCX,[0x10faef0]
00e1a11e  bf0d000000              MOV EDI,0xd
00e1a123  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a12b  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a133  e848efffff              CALL 0x00e19080
00e1a138  4889842460080000        MOV qword ptr [RSP + 0x860],RAX
00e1a140  48899c2480050000        MOV qword ptr [RSP + 0x580],RBX
00e1a148  488d0d2e1c2e00          LEA RCX,[0x10fbd7d]
00e1a14f  bf0e000000              MOV EDI,0xe
00e1a154  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a15c  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a164  e817efffff              CALL 0x00e19080
00e1a169  4889842458080000        MOV qword ptr [RSP + 0x858],RAX
00e1a171  48899c2478050000        MOV qword ptr [RSP + 0x578],RBX
00e1a179  488d0df7532e00          LEA RCX,[0x10ff577]
00e1a180  bf11000000              MOV EDI,0x11
00e1a185  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a18d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a195  e8e6eeffff              CALL 0x00e19080
00e1a19a  4889842450080000        MOV qword ptr [RSP + 0x850],RAX
00e1a1a2  48899c2470050000        MOV qword ptr [RSP + 0x570],RBX
00e1a1aa  488d0d250d2e00          LEA RCX,[0x10faed6]
00e1a1b1  bf0d000000              MOV EDI,0xd
00e1a1b6  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a1be  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a1c6  e855efffff              CALL 0x00e19120
00e1a1cb  4889842468050000        MOV qword ptr [RSP + 0x568],RAX
00e1a1d3  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a1db  488d0dc1d82e00          LEA RCX,[0x1107aa3]
00e1a1e2  bf17000000              MOV EDI,0x17
00e1a1e7  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a1ef  e82cefffff              CALL 0x00e19120
00e1a1f4  4889842460050000        MOV qword ptr [RSP + 0x560],RAX
00e1a1fc  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a204  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a20c  e88f04f0ff              CALL 0x00d1a6a0
00e1a211  4889842458050000        MOV qword ptr [RSP + 0x558],RAX
00e1a219  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a221  488d0d71532e00          LEA RCX,[0x10ff599]
00e1a228  bf11000000              MOV EDI,0x11
00e1a22d  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a235  e8e6eeffff              CALL 0x00e19120
00e1a23a  4889842450050000        MOV qword ptr [RSP + 0x550],RAX
00e1a242  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a24a  488d0d20fb2d00          LEA RCX,[0x10f9d71]
00e1a251  bf0c000000              MOV EDI,0xc
00e1a256  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a25e  6690                    NOP
00e1a260  e8bbeeffff              CALL 0x00e19120
00e1a265  4889842448050000        MOV qword ptr [RSP + 0x548],RAX
00e1a26d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a275  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a27d  0f1f00                  NOP dword ptr [RAX]
00e1a280  e85b0ff0ff              CALL 0x00d1b1e0
00e1a285  4889842448080000        MOV qword ptr [RSP + 0x848],RAX
00e1a28d  48899c2440050000        MOV qword ptr [RSP + 0x540],RBX
00e1a295  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a29d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a2a5  e8f6d5efff              CALL 0x00d178a0
00e1a2aa  4889842440080000        MOV qword ptr [RSP + 0x840],RAX
00e1a2b2  48899c2438050000        MOV qword ptr [RSP + 0x538],RBX
00e1a2ba  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a2c2  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a2ca  e8510ef0ff              CALL 0x00d1b120
00e1a2cf  4889842438080000        MOV qword ptr [RSP + 0x838],RAX
00e1a2d7  48899c2430050000        MOV qword ptr [RSP + 0x530],RBX
00e1a2df  488d0da9b32d00          LEA RCX,[0x10f568f]
00e1a2e6  bf08000000              MOV EDI,0x8
00e1a2eb  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a2f3  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a2fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1a300  e87bedffff              CALL 0x00e19080
00e1a305  4889842430080000        MOV qword ptr [RSP + 0x830],RAX
00e1a30d  48899c2428050000        MOV qword ptr [RSP + 0x528],RBX
00e1a315  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a31d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a325  e8f6d3efff              CALL 0x00d17720
00e1a32a  4889842428080000        MOV qword ptr [RSP + 0x828],RAX
00e1a332  48899c2420050000        MOV qword ptr [RSP + 0x520],RBX
00e1a33a  488d0d46b32d00          LEA RCX,[0x10f5687]
00e1a341  bf08000000              MOV EDI,0x8
00e1a346  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a34e  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a356  e825edffff              CALL 0x00e19080
00e1a35b  4889842420080000        MOV qword ptr [RSP + 0x820],RAX
00e1a363  48899c2418050000        MOV qword ptr [RSP + 0x518],RBX
00e1a36b  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a373  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a37b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1a380  e85bd4efff              CALL 0x00d177e0
00e1a385  4889842418080000        MOV qword ptr [RSP + 0x818],RAX
00e1a38d  48899c2410050000        MOV qword ptr [RSP + 0x510],RBX
00e1a395  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a39d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a3a5  e836e4efff              CALL 0x00d187e0
00e1a3aa  48b900f791770e000000    MOV RCX,0xe7791f700
00e1a3b4  488d1c08                LEA RBX,[RAX + RCX*0x1]
00e1a3b8  488b0d41744201          MOV RCX,qword ptr [0x02241800]
00e1a3bf  90                      NOP
00e1a3c0  31c0                    XOR EAX,EAX
00e1a3c2  488d3d70772e00          LEA RDI,[0x1101b39]
00e1a3c9  be13000000              MOV ESI,0x13
00e1a3ce  e88d456bff              CALL 0x004ce960
00e1a3d3  4889842410080000        MOV qword ptr [RSP + 0x810],RAX
00e1a3db  48899c2408050000        MOV qword ptr [RSP + 0x508],RBX
00e1a3e3  488d0d69012d00          LEA RCX,[0x10ea553]
00e1a3ea  bf04000000              MOV EDI,0x4
00e1a3ef  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a3f7  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a3ff  90                      NOP
00e1a400  e87becffff              CALL 0x00e19080
00e1a405  4889842408080000        MOV qword ptr [RSP + 0x808],RAX
00e1a40d  48899c2400050000        MOV qword ptr [RSP + 0x500],RBX
00e1a415  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a41d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a425  e8f6d5efff              CALL 0x00d17a20
00e1a42a  4889842400080000        MOV qword ptr [RSP + 0x800],RAX
00e1a432  48899c24f8040000        MOV qword ptr [RSP + 0x4f8],RBX
00e1a43a  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a442  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a44a  e891d6efff              CALL 0x00d17ae0
00e1a44f  48898424f8070000        MOV qword ptr [RSP + 0x7f8],RAX
00e1a457  48899c24f0040000        MOV qword ptr [RSP + 0x4f0],RBX
00e1a45f  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a467  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a46f  e82cd7efff              CALL 0x00d17ba0
00e1a474  48898424f0070000        MOV qword ptr [RSP + 0x7f0],RAX
00e1a47c  48899c24e8040000        MOV qword ptr [RSP + 0x4e8],RBX
00e1a484  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a48c  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a494  e8c7d7efff              CALL 0x00d17c60
00e1a499  48898424e8070000        MOV qword ptr [RSP + 0x7e8],RAX
00e1a4a1  48899c24e0040000        MOV qword ptr [RSP + 0x4e0],RBX
00e1a4a9  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a4b1  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a4b9  e8a2d4efff              CALL 0x00d17960
00e1a4be  48898424e0070000        MOV qword ptr [RSP + 0x7e0],RAX
00e1a4c6  48899c24d8040000        MOV qword ptr [RSP + 0x4d8],RBX
00e1a4ce  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a4d6  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a4de  6690                    NOP
00e1a4e0  e83b09f0ff              CALL 0x00d1ae20
00e1a4e5  48898424d8070000        MOV qword ptr [RSP + 0x7d8],RAX
00e1a4ed  48899c24d0040000        MOV qword ptr [RSP + 0x4d0],RBX
00e1a4f5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a4fd  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a505  e8f6dbefff              CALL 0x00d18100
00e1a50a  48898424d0070000        MOV qword ptr [RSP + 0x7d0],RAX
00e1a512  48899c24c8040000        MOV qword ptr [RSP + 0x4c8],RBX
00e1a51a  488d0dd78f2e00          LEA RCX,[0x11034f8]
00e1a521  bf14000000              MOV EDI,0x14
00e1a526  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a52e  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a536  e845ebffff              CALL 0x00e19080
00e1a53b  48898424c8070000        MOV qword ptr [RSP + 0x7c8],RAX
00e1a543  48899c24c0040000        MOV qword ptr [RSP + 0x4c0],RBX
00e1a54b  488d0dd1642e00          LEA RCX,[0x1100a23]
00e1a552  bf12000000              MOV EDI,0x12
00e1a557  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a55f  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a567  e814ebffff              CALL 0x00e19080
00e1a56c  48898424c0070000        MOV qword ptr [RSP + 0x7c0],RAX
00e1a574  48899c24b8040000        MOV qword ptr [RSP + 0x4b8],RBX
00e1a57c  488d0dba282e00          LEA RCX,[0x10fce3d]
00e1a583  bf0f000000              MOV EDI,0xf
00e1a588  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a590  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a598  e8e3eaffff              CALL 0x00e19080
00e1a59d  48898424b8070000        MOV qword ptr [RSP + 0x7b8],RAX
00e1a5a5  48899c24b0040000        MOV qword ptr [RSP + 0x4b0],RBX
00e1a5ad  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a5b5  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a5bd  0f1f00                  NOP dword ptr [RAX]
00e1a5c0  e81be5efff              CALL 0x00d18ae0
00e1a5c5  48898424a8040000        MOV qword ptr [RSP + 0x4a8],RAX
00e1a5cd  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a5d5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a5dd  0f1f00                  NOP dword ptr [RAX]
00e1a5e0  e8fbe7efff              CALL 0x00d18de0
00e1a5e5  48898424a0040000        MOV qword ptr [RSP + 0x4a0],RAX
00e1a5ed  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a5f5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a5fd  0f1f00                  NOP dword ptr [RAX]
00e1a600  e89be8efff              CALL 0x00d18ea0
00e1a605  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e1a60d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a615  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a61d  0f1f00                  NOP dword ptr [RAX]
00e1a620  e83be9efff              CALL 0x00d18f60
00e1a625  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e1a62d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a635  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a63d  0f1f00                  NOP dword ptr [RAX]
00e1a640  e8dbe9efff              CALL 0x00d19020
00e1a645  4889842488040000        MOV qword ptr [RSP + 0x488],RAX
00e1a64d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a655  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a65d  0f1f00                  NOP dword ptr [RAX]
00e1a660  e87beaefff              CALL 0x00d190e0
00e1a665  4889842480040000        MOV qword ptr [RSP + 0x480],RAX
00e1a66d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a675  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a67d  0f1f00                  NOP dword ptr [RAX]
00e1a680  e81bebefff              CALL 0x00d191a0
00e1a685  4889842478040000        MOV qword ptr [RSP + 0x478],RAX
00e1a68d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a695  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a69d  0f1f00                  NOP dword ptr [RAX]
00e1a6a0  e8bbebefff              CALL 0x00d19260
00e1a6a5  4889842470040000        MOV qword ptr [RSP + 0x470],RAX
00e1a6ad  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a6b5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a6bd  0f1f00                  NOP dword ptr [RAX]
00e1a6c0  e85becefff              CALL 0x00d19320
00e1a6c5  4889842468040000        MOV qword ptr [RSP + 0x468],RAX
00e1a6cd  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a6d5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a6dd  0f1f00                  NOP dword ptr [RAX]
00e1a6e0  e8fbecefff              CALL 0x00d193e0
00e1a6e5  4889842460040000        MOV qword ptr [RSP + 0x460],RAX
00e1a6ed  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a6f5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a6fd  0f1f00                  NOP dword ptr [RAX]
00e1a700  e89bedefff              CALL 0x00d194a0
00e1a705  4889842458040000        MOV qword ptr [RSP + 0x458],RAX
00e1a70d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a715  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a71d  0f1f00                  NOP dword ptr [RAX]
00e1a720  e83beeefff              CALL 0x00d19560
00e1a725  4889842450040000        MOV qword ptr [RSP + 0x450],RAX
00e1a72d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a735  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a73d  0f1f00                  NOP dword ptr [RAX]
00e1a740  e8dbeeefff              CALL 0x00d19620
00e1a745  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00e1a74d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a755  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a75d  0f1f00                  NOP dword ptr [RAX]
00e1a760  e87befefff              CALL 0x00d196e0
00e1a765  4889842440040000        MOV qword ptr [RSP + 0x440],RAX
00e1a76d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a775  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a77d  0f1f00                  NOP dword ptr [RAX]
00e1a780  e81bf0efff              CALL 0x00d197a0
00e1a785  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00e1a78d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a795  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a79d  0f1f00                  NOP dword ptr [RAX]
00e1a7a0  e8bbf0efff              CALL 0x00d19860
00e1a7a5  4889842430040000        MOV qword ptr [RSP + 0x430],RAX
00e1a7ad  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a7b5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a7bd  0f1f00                  NOP dword ptr [RAX]
00e1a7c0  e85bf1efff              CALL 0x00d19920
00e1a7c5  4889842428040000        MOV qword ptr [RSP + 0x428],RAX
00e1a7cd  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a7d5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a7dd  0f1f00                  NOP dword ptr [RAX]
00e1a7e0  e8fbf1efff              CALL 0x00d199e0
00e1a7e5  4889842420040000        MOV qword ptr [RSP + 0x420],RAX
00e1a7ed  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a7f5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a7fd  0f1f00                  NOP dword ptr [RAX]
00e1a800  e85bf3efff              CALL 0x00d19b60
00e1a805  4889842418040000        MOV qword ptr [RSP + 0x418],RAX
00e1a80d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a815  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a81d  0f1f00                  NOP dword ptr [RAX]
00e1a820  e87bf2efff              CALL 0x00d19aa0
00e1a825  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00e1a82d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a835  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a83d  0f1f00                  NOP dword ptr [RAX]
00e1a840  e85be3efff              CALL 0x00d18ba0
00e1a845  4889842408040000        MOV qword ptr [RSP + 0x408],RAX
00e1a84d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a855  488d0d24b42e00          LEA RCX,[0x1105c80]
00e1a85c  bf16000000              MOV EDI,0x16
00e1a861  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a869  e812e8ffff              CALL 0x00e19080
00e1a86e  48898424b0070000        MOV qword ptr [RSP + 0x7b0],RAX
00e1a876  48899c2400040000        MOV qword ptr [RSP + 0x400],RBX
00e1a87e  488d0da87a2f00          LEA RCX,[0x111232d]
00e1a885  bf1f000000              MOV EDI,0x1f
00e1a88a  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a892  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a89a  e8e1e7ffff              CALL 0x00e19080
00e1a89f  48898424a8070000        MOV qword ptr [RSP + 0x7a8],RAX
00e1a8a7  48899c24f8030000        MOV qword ptr [RSP + 0x3f8],RBX
00e1a8af  488d0dc5082f00          LEA RCX,[0x110b17b]
00e1a8b6  bf1a000000              MOV EDI,0x1a
00e1a8bb  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a8c3  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a8cb  e8b0e7ffff              CALL 0x00e19080
00e1a8d0  48898424a0070000        MOV qword ptr [RSP + 0x7a0],RAX
00e1a8d8  48899c24f0030000        MOV qword ptr [RSP + 0x3f0],RBX
00e1a8e0  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a8e8  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a8f0  e8ebe1efff              CALL 0x00d18ae0
00e1a8f5  48898424e8030000        MOV qword ptr [RSP + 0x3e8],RAX
00e1a8fd  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a905  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a90d  e8cef0efff              CALL 0x00d199e0
00e1a912  48898424e0030000        MOV qword ptr [RSP + 0x3e0],RAX
00e1a91a  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a922  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a92a  e871e2efff              CALL 0x00d18ba0
00e1a92f  48898424d8030000        MOV qword ptr [RSP + 0x3d8],RAX
00e1a937  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a93f  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a947  e854f1efff              CALL 0x00d19aa0
00e1a94c  48898424d0030000        MOV qword ptr [RSP + 0x3d0],RAX
00e1a954  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a95c  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a964  e837dcefff              CALL 0x00d185a0
00e1a969  4889842498070000        MOV qword ptr [RSP + 0x798],RAX
00e1a971  48899c24c8030000        MOV qword ptr [RSP + 0x3c8],RBX
00e1a979  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a981  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a989  e81209f0ff              CALL 0x00d1b2a0
00e1a98e  4889842490070000        MOV qword ptr [RSP + 0x790],RAX
00e1a996  48899c24c0030000        MOV qword ptr [RSP + 0x3c0],RBX
00e1a99e  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1a9a6  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1a9ae  e8addcefff              CALL 0x00d18660
00e1a9b3  48898424b8030000        MOV qword ptr [RSP + 0x3b8],RAX
00e1a9bb  488b8c24e8030000        MOV RCX,qword ptr [RSP + 0x3e8]
00e1a9c3  488b9424e0030000        MOV RDX,qword ptr [RSP + 0x3e0]
00e1a9cb  4829d1                  SUB RCX,RDX
00e1a9ce  48898c24e8030000        MOV qword ptr [RSP + 0x3e8],RCX
00e1a9d6  488b9424d8030000        MOV RDX,qword ptr [RSP + 0x3d8]
00e1a9de  488bb424d0030000        MOV RSI,qword ptr [RSP + 0x3d0]
00e1a9e6  4829f2                  SUB RDX,RSI
00e1a9e9  48899424e0030000        MOV qword ptr [RSP + 0x3e0],RDX
00e1a9f1  488b3568874401          MOV RSI,qword ptr [0x02263160]
00e1a9f8  488b3d69874401          MOV RDI,qword ptr [0x02263168]
00e1a9ff  488b7628                MOV RSI,qword ptr [RSI + 0x28]
00e1aa03  4889f8                  MOV RAX,RDI
00e1aa06  ffd6                    CALL RSI
00e1aa08  4889842488070000        MOV qword ptr [RSP + 0x788],RAX
00e1aa10  48899c24d8030000        MOV qword ptr [RSP + 0x3d8],RBX
00e1aa18  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1aa20  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1aa28  e8f3dcefff              CALL 0x00d18720
00e1aa2d  f20f118424b0030000      MOVSD qword ptr [RSP + 0x3b0],XMM0
00e1aa36  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1aa3e  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1aa46  e895f8efff              CALL 0x00d1a2e0
00e1aa4b  88842407020000          MOV byte ptr [RSP + 0x207],AL
00e1aa52  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1aa5a  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1aa62  e839f9efff              CALL 0x00d1a3a0
00e1aa67  88842406020000          MOV byte ptr [RSP + 0x206],AL
00e1aa6e  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1aa76  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1aa7e  6690                    NOP
00e1aa80  e8dbfcefff              CALL 0x00d1a760
00e1aa85  48898424d0030000        MOV qword ptr [RSP + 0x3d0],RAX
00e1aa8d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1aa95  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1aa9d  0f1f00                  NOP dword ptr [RAX]
00e1aaa0  e8bbe1efff              CALL 0x00d18c60
00e1aaa5  48898424a8030000        MOV qword ptr [RSP + 0x3a8],RAX
00e1aaad  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1aab5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1aabd  0f1f00                  NOP dword ptr [RAX]
00e1aac0  e85be2efff              CALL 0x00d18d20
00e1aac5  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00e1aacd  488b1dc4784401          MOV RBX,qword ptr [0x02262398]
00e1aad4  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e1aadc  488d05dd471700          LEA RAX,[0xf8f2c0]
00e1aae3  e858ba5fff              CALL 0x00416540
00e1aae8  488b08                  MOV RCX,qword ptr [RAX]
00e1aaeb  48898c2400060000        MOV qword ptr [RSP + 0x600],RCX
00e1aaf3  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e1aaf7  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e1aaff  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ab07  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ab0f  e8cceeefff              CALL 0x00d199e0
00e1ab14  4889842498030000        MOV qword ptr [RSP + 0x398],RAX
00e1ab1c  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ab24  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ab2c  e8eff9efff              CALL 0x00d1a520
00e1ab31  4889842490030000        MOV qword ptr [RSP + 0x390],RAX
00e1ab39  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ab41  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ab49  e852efefff              CALL 0x00d19aa0
00e1ab4e  4889842488030000        MOV qword ptr [RSP + 0x388],RAX
00e1ab56  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ab5e  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ab66  e875eeefff              CALL 0x00d199e0
00e1ab6b  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00e1ab73  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ab7b  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ab83  e858fdefff              CALL 0x00d1a8e0
00e1ab88  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00e1ab90  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ab98  488d0d32f22d00          LEA RCX,[0x10f9dd1]
00e1ab9f  bf0c000000              MOV EDI,0xc
00e1aba4  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1abac  e8cfe4ffff              CALL 0x00e19080
00e1abb1  4889842480070000        MOV qword ptr [RSP + 0x780],RAX
00e1abb9  48899c2470030000        MOV qword ptr [RSP + 0x370],RBX
00e1abc1  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1abc9  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1abd1  e88af5efff              CALL 0x00d1a160
00e1abd6  88842405020000          MOV byte ptr [RSP + 0x205],AL
00e1abdd  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1abe5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1abed  e82ecbefff              CALL 0x00d17720
00e1abf2  4889842478070000        MOV qword ptr [RSP + 0x778],RAX
00e1abfa  48899c2468030000        MOV qword ptr [RSP + 0x368],RBX
00e1ac02  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ac0a  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ac12  e8c9dbefff              CALL 0x00d187e0
00e1ac17  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00e1ac1f  bb07000000              MOV EBX,0x7
00e1ac24  488d0514962d00          LEA RAX,[0x10f423f]
00e1ac2b  e890926dff              CALL 0x004f3ec0
00e1ac30  4889842470070000        MOV qword ptr [RSP + 0x770],RAX
00e1ac38  48899c2458030000        MOV qword ptr [RSP + 0x358],RBX
00e1ac40  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ac48  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ac50  e84bccefff              CALL 0x00d178a0
00e1ac55  4889842468070000        MOV qword ptr [RSP + 0x768],RAX
00e1ac5d  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00e1ac65  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ac6d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ac75  e8a6efefff              CALL 0x00d19c20
00e1ac7a  4889842460070000        MOV qword ptr [RSP + 0x760],RAX
00e1ac82  48899c2448030000        MOV qword ptr [RSP + 0x348],RBX
00e1ac8a  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ac92  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ac9a  e841f0efff              CALL 0x00d19ce0
00e1ac9f  4889842458070000        MOV qword ptr [RSP + 0x758],RAX
00e1aca7  48899c2440030000        MOV qword ptr [RSP + 0x340],RBX
00e1acaf  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1acb7  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1acbf  90                      NOP
00e1acc0  e89bfaefff              CALL 0x00d1a760
00e1acc5  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e1accd  48b89eefa7c64b378941    MOV RAX,0x4189374bc6a7ef9e
00e1acd7  488b942490030000        MOV RDX,qword ptr [RSP + 0x390]
00e1acdf  4889d3                  MOV RBX,RDX
00e1ace2  48f7ea                  IMUL RDX
00e1ace5  48c1fa08                SAR RDX,0x8
00e1ace9  48c1fb3f                SAR RBX,0x3f
00e1aced  4829da                  SUB RDX,RBX
00e1acf0  4889942490030000        MOV qword ptr [RSP + 0x390],RDX
00e1acf8  488bb424a0080000        MOV RSI,qword ptr [RSP + 0x8a0]
00e1ad00  488bbe40010000          MOV RDI,qword ptr [RSI + 0x140]
00e1ad07  488b842440180000        MOV RAX,qword ptr [RSP + 0x1840]
00e1ad0f  ffd7                    CALL RDI
00e1ad11  488b4038                MOV RAX,qword ptr [RAX + 0x38]
00e1ad15  488d1d81ee2d00          LEA RBX,[0x10f9b9d]
00e1ad1c  b90c000000              MOV ECX,0xc
00e1ad21  e89a3e92ff              CALL 0x0073ebc0
00e1ad26  48898424f8050000        MOV qword ptr [RSP + 0x5f8],RAX
00e1ad2e  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00e1ad36  488b8c24a0080000        MOV RCX,qword ptr [RSP + 0x8a0]
00e1ad3e  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e1ad45  488b842440180000        MOV RAX,qword ptr [RSP + 0x1840]
00e1ad4d  ffd2                    CALL RDX
00e1ad4f  4889842450070000        MOV qword ptr [RSP + 0x750],RAX
00e1ad57  488b8c24a0080000        MOV RCX,qword ptr [RSP + 0x8a0]
00e1ad5f  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e1ad66  488b842440180000        MOV RAX,qword ptr [RSP + 0x1840]
00e1ad6e  ffd2                    CALL RDX
00e1ad70  4889842448070000        MOV qword ptr [RSP + 0x748],RAX
00e1ad78  488b8c24a0080000        MOV RCX,qword ptr [RSP + 0x8a0]
00e1ad80  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e1ad87  488b842440180000        MOV RAX,qword ptr [RSP + 0x1840]
00e1ad8f  ffd2                    CALL RDX
00e1ad91  4889842440070000        MOV qword ptr [RSP + 0x740],RAX
00e1ad99  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ada1  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ada9  e872eeefff              CALL 0x00d19c20
00e1adae  48899c2430030000        MOV qword ptr [RSP + 0x330],RBX
00e1adb6  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1adbe  488d0d30df2d00          LEA RCX,[0x10f8cf5]
00e1adc5  bf0b000000              MOV EDI,0xb
00e1adca  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1add2  e849e3ffff              CALL 0x00e19120
00e1add7  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e1addf  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ade7  488d0d12df2d00          LEA RCX,[0x10f8d00]
00e1adee  bf0b000000              MOV EDI,0xb
00e1adf3  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1adfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1ae00  e81be3ffff              CALL 0x00e19120
00e1ae05  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00e1ae0d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ae15  488d0dd61f2e00          LEA RCX,[0x10fcdf2]
00e1ae1c  bf0f000000              MOV EDI,0xf
00e1ae21  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ae29  e852e2ffff              CALL 0x00e19080
00e1ae2e  4889842438070000        MOV qword ptr [RSP + 0x738],RAX
00e1ae36  48899c2418030000        MOV qword ptr [RSP + 0x318],RBX
00e1ae3e  488d0dcc5b2e00          LEA RCX,[0x1100a11]
00e1ae45  bf12000000              MOV EDI,0x12
00e1ae4a  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ae52  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ae5a  e821e2ffff              CALL 0x00e19080
00e1ae5f  4889842430070000        MOV qword ptr [RSP + 0x730],RAX
00e1ae67  48899c2410030000        MOV qword ptr [RSP + 0x310],RBX
00e1ae6f  488d0df4ad2e00          LEA RCX,[0x1105c6a]
00e1ae76  bf16000000              MOV EDI,0x16
00e1ae7b  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ae83  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ae8b  e8f0e1ffff              CALL 0x00e19080
00e1ae90  4889842428070000        MOV qword ptr [RSP + 0x728],RAX
00e1ae98  48899c2408030000        MOV qword ptr [RSP + 0x308],RBX
00e1aea0  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1aea8  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1aeb0  e86bf0efff              CALL 0x00d19f20
00e1aeb5  88842404020000          MOV byte ptr [RSP + 0x204],AL
00e1aebc  488b0d45b3cf00          MOV RCX,qword ptr [0x01b16208]
00e1aec3  48898c24e8120000        MOV qword ptr [RSP + 0x12e8],RCX
00e1aecb  488dbc24f0120000        LEA RDI,[RSP + 0x12f0]
00e1aed3  488d3536b3cf00          LEA RSI,[0x1b16210]
00e1aeda  b9a6000000              MOV ECX,0xa6
00e1aedf  f348a5                  MOVSQ.REP RDI,RSI
00e1aee2  488b8c2490080000        MOV RCX,qword ptr [RSP + 0x890]
00e1aeea  48898c24f8120000        MOV qword ptr [RSP + 0x12f8],RCX
00e1aef2  488b8c24b0050000        MOV RCX,qword ptr [RSP + 0x5b0]
00e1aefa  48898c2400130000        MOV qword ptr [RSP + 0x1300],RCX
00e1af02  488b8c2488080000        MOV RCX,qword ptr [RSP + 0x888]
00e1af0a  48898c2408130000        MOV qword ptr [RSP + 0x1308],RCX
00e1af12  488b8c24a8050000        MOV RCX,qword ptr [RSP + 0x5a8]
00e1af1a  48898c2410130000        MOV qword ptr [RSP + 0x1310],RCX
00e1af22  488b8c2480080000        MOV RCX,qword ptr [RSP + 0x880]
00e1af2a  48898c2418130000        MOV qword ptr [RSP + 0x1318],RCX
00e1af32  488b8c24a0050000        MOV RCX,qword ptr [RSP + 0x5a0]
00e1af3a  48898c2420130000        MOV qword ptr [RSP + 0x1320],RCX
00e1af42  488b8c2478080000        MOV RCX,qword ptr [RSP + 0x878]
00e1af4a  48898c2428130000        MOV qword ptr [RSP + 0x1328],RCX
00e1af52  488b8c2498050000        MOV RCX,qword ptr [RSP + 0x598]
00e1af5a  48898c2430130000        MOV qword ptr [RSP + 0x1330],RCX
00e1af62  488b8c2470080000        MOV RCX,qword ptr [RSP + 0x870]
00e1af6a  48898c2438130000        MOV qword ptr [RSP + 0x1338],RCX
00e1af72  488b8c2490050000        MOV RCX,qword ptr [RSP + 0x590]
00e1af7a  48898c2440130000        MOV qword ptr [RSP + 0x1340],RCX
00e1af82  488b8c2468080000        MOV RCX,qword ptr [RSP + 0x868]
00e1af8a  48898c2448130000        MOV qword ptr [RSP + 0x1348],RCX
00e1af92  488b8c2488050000        MOV RCX,qword ptr [RSP + 0x588]
00e1af9a  48898c2450130000        MOV qword ptr [RSP + 0x1350],RCX
00e1afa2  488b8c2460080000        MOV RCX,qword ptr [RSP + 0x860]
00e1afaa  48898c2458130000        MOV qword ptr [RSP + 0x1358],RCX
00e1afb2  488b8c2480050000        MOV RCX,qword ptr [RSP + 0x580]
00e1afba  48898c2460130000        MOV qword ptr [RSP + 0x1360],RCX
00e1afc2  488b8c2458080000        MOV RCX,qword ptr [RSP + 0x858]
00e1afca  48898c2468130000        MOV qword ptr [RSP + 0x1368],RCX
00e1afd2  488b8c2478050000        MOV RCX,qword ptr [RSP + 0x578]
00e1afda  48898c2470130000        MOV qword ptr [RSP + 0x1370],RCX
00e1afe2  488b8c2450080000        MOV RCX,qword ptr [RSP + 0x850]
00e1afea  48898c2478130000        MOV qword ptr [RSP + 0x1378],RCX
00e1aff2  488b8c2470050000        MOV RCX,qword ptr [RSP + 0x570]
00e1affa  48898c2480130000        MOV qword ptr [RSP + 0x1380],RCX
00e1b002  488b8c2468050000        MOV RCX,qword ptr [RSP + 0x568]
00e1b00a  48898c2488130000        MOV qword ptr [RSP + 0x1388],RCX
00e1b012  488b8c2460050000        MOV RCX,qword ptr [RSP + 0x560]
00e1b01a  48898c2490130000        MOV qword ptr [RSP + 0x1390],RCX
00e1b022  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00e1b02a  48898c2498130000        MOV qword ptr [RSP + 0x1398],RCX
00e1b032  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e1b03a  48898c24a0130000        MOV qword ptr [RSP + 0x13a0],RCX
00e1b042  488b8c2448050000        MOV RCX,qword ptr [RSP + 0x548]
00e1b04a  48898c24a8130000        MOV qword ptr [RSP + 0x13a8],RCX
00e1b052  488b8c24f0060000        MOV RCX,qword ptr [RSP + 0x6f0]
00e1b05a  48898c24b0130000        MOV qword ptr [RSP + 0x13b0],RCX
00e1b062  488b8c24f8020000        MOV RCX,qword ptr [RSP + 0x2f8]
00e1b06a  48898c24b8130000        MOV qword ptr [RSP + 0x13b8],RCX
00e1b072  488b8c2448080000        MOV RCX,qword ptr [RSP + 0x848]
00e1b07a  48898c24c0130000        MOV qword ptr [RSP + 0x13c0],RCX
00e1b082  488b8c2440050000        MOV RCX,qword ptr [RSP + 0x540]
00e1b08a  48898c24c8130000        MOV qword ptr [RSP + 0x13c8],RCX
00e1b092  488b8c2440080000        MOV RCX,qword ptr [RSP + 0x840]
00e1b09a  48898c24d0130000        MOV qword ptr [RSP + 0x13d0],RCX
00e1b0a2  488b8c2438050000        MOV RCX,qword ptr [RSP + 0x538]
00e1b0aa  48898c24d8130000        MOV qword ptr [RSP + 0x13d8],RCX
00e1b0b2  488b8c2438080000        MOV RCX,qword ptr [RSP + 0x838]
00e1b0ba  48898c24e0130000        MOV qword ptr [RSP + 0x13e0],RCX
00e1b0c2  488b8c2430050000        MOV RCX,qword ptr [RSP + 0x530]
00e1b0ca  48898c24e8130000        MOV qword ptr [RSP + 0x13e8],RCX
00e1b0d2  488b8c2430080000        MOV RCX,qword ptr [RSP + 0x830]
00e1b0da  48898c24f0130000        MOV qword ptr [RSP + 0x13f0],RCX
00e1b0e2  488b8c2428050000        MOV RCX,qword ptr [RSP + 0x528]
00e1b0ea  48898c24f8130000        MOV qword ptr [RSP + 0x13f8],RCX
00e1b0f2  488b8c2428080000        MOV RCX,qword ptr [RSP + 0x828]
00e1b0fa  48898c2400140000        MOV qword ptr [RSP + 0x1400],RCX
00e1b102  488b8c2420050000        MOV RCX,qword ptr [RSP + 0x520]
00e1b10a  48898c2408140000        MOV qword ptr [RSP + 0x1408],RCX
00e1b112  488b8c2420080000        MOV RCX,qword ptr [RSP + 0x820]
00e1b11a  48898c2410140000        MOV qword ptr [RSP + 0x1410],RCX
00e1b122  488b8c2418050000        MOV RCX,qword ptr [RSP + 0x518]
00e1b12a  48898c2418140000        MOV qword ptr [RSP + 0x1418],RCX
00e1b132  488b8c2418080000        MOV RCX,qword ptr [RSP + 0x818]
00e1b13a  48898c2420140000        MOV qword ptr [RSP + 0x1420],RCX
00e1b142  488b8c2410050000        MOV RCX,qword ptr [RSP + 0x510]
00e1b14a  48898c2428140000        MOV qword ptr [RSP + 0x1428],RCX
00e1b152  488b8c2410080000        MOV RCX,qword ptr [RSP + 0x810]
00e1b15a  48898c2430140000        MOV qword ptr [RSP + 0x1430],RCX
00e1b162  488b8c2408050000        MOV RCX,qword ptr [RSP + 0x508]
00e1b16a  48898c2438140000        MOV qword ptr [RSP + 0x1438],RCX
00e1b172  488b8c2408080000        MOV RCX,qword ptr [RSP + 0x808]
00e1b17a  48898c2440140000        MOV qword ptr [RSP + 0x1440],RCX
00e1b182  488b8c2400050000        MOV RCX,qword ptr [RSP + 0x500]
00e1b18a  48898c2448140000        MOV qword ptr [RSP + 0x1448],RCX
00e1b192  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e1b19a  48898c2450140000        MOV qword ptr [RSP + 0x1450],RCX
00e1b1a2  488b8c24f8040000        MOV RCX,qword ptr [RSP + 0x4f8]
00e1b1aa  48898c2458140000        MOV qword ptr [RSP + 0x1458],RCX
00e1b1b2  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e1b1ba  48898c2460140000        MOV qword ptr [RSP + 0x1460],RCX
00e1b1c2  488b8c24f0040000        MOV RCX,qword ptr [RSP + 0x4f0]
00e1b1ca  48898c2468140000        MOV qword ptr [RSP + 0x1468],RCX
00e1b1d2  488b8c24f0070000        MOV RCX,qword ptr [RSP + 0x7f0]
00e1b1da  48898c2470140000        MOV qword ptr [RSP + 0x1470],RCX
00e1b1e2  488b8c24e8040000        MOV RCX,qword ptr [RSP + 0x4e8]
00e1b1ea  48898c2478140000        MOV qword ptr [RSP + 0x1478],RCX
00e1b1f2  488b8c24e8070000        MOV RCX,qword ptr [RSP + 0x7e8]
00e1b1fa  48898c2480140000        MOV qword ptr [RSP + 0x1480],RCX
00e1b202  488b8c24e0040000        MOV RCX,qword ptr [RSP + 0x4e0]
00e1b20a  48898c2488140000        MOV qword ptr [RSP + 0x1488],RCX
00e1b212  488b8c2480060000        MOV RCX,qword ptr [RSP + 0x680]
00e1b21a  48898c2490140000        MOV qword ptr [RSP + 0x1490],RCX
00e1b222  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00e1b22a  48898c2498140000        MOV qword ptr [RSP + 0x1498],RCX
00e1b232  488b8c24e0070000        MOV RCX,qword ptr [RSP + 0x7e0]
00e1b23a  48898c24b0140000        MOV qword ptr [RSP + 0x14b0],RCX
00e1b242  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e1b24a  48898c24b8140000        MOV qword ptr [RSP + 0x14b8],RCX
00e1b252  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00e1b25a  48898c24c0140000        MOV qword ptr [RSP + 0x14c0],RCX
00e1b262  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00e1b26a  48898c24c8140000        MOV qword ptr [RSP + 0x14c8],RCX
00e1b272  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00e1b27a  488b8c24b8020000        MOV RCX,qword ptr [RSP + 0x2b8]
00e1b282  31c0                    XOR EAX,EAX
00e1b284  e877e563ff              CALL 0x00459800
00e1b289  48898424d0140000        MOV qword ptr [RSP + 0x14d0],RAX
00e1b291  48899c24d8140000        MOV qword ptr [RSP + 0x14d8],RBX
00e1b299  488b8c24d8070000        MOV RCX,qword ptr [RSP + 0x7d8]
00e1b2a1  48898c24f0140000        MOV qword ptr [RSP + 0x14f0],RCX
00e1b2a9  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00e1b2b1  48898c24f8140000        MOV qword ptr [RSP + 0x14f8],RCX
00e1b2b9  488b8c24d0070000        MOV RCX,qword ptr [RSP + 0x7d0]
00e1b2c1  48898c2400150000        MOV qword ptr [RSP + 0x1500],RCX
00e1b2c9  488b8c24c8040000        MOV RCX,qword ptr [RSP + 0x4c8]
00e1b2d1  48898c2408150000        MOV qword ptr [RSP + 0x1508],RCX
00e1b2d9  488b8c2408060000        MOV RCX,qword ptr [RSP + 0x608]
00e1b2e1  48898c2410150000        MOV qword ptr [RSP + 0x1510],RCX
00e1b2e9  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00e1b2f1  48898c2418150000        MOV qword ptr [RSP + 0x1518],RCX
00e1b2f9  488b8c24c8070000        MOV RCX,qword ptr [RSP + 0x7c8]
00e1b301  48898c2420150000        MOV qword ptr [RSP + 0x1520],RCX
00e1b309  488b8c24c0040000        MOV RCX,qword ptr [RSP + 0x4c0]
00e1b311  48898c2428150000        MOV qword ptr [RSP + 0x1528],RCX
00e1b319  488b8c24c0070000        MOV RCX,qword ptr [RSP + 0x7c0]
00e1b321  48898c2430150000        MOV qword ptr [RSP + 0x1530],RCX
00e1b329  488b8c24b8040000        MOV RCX,qword ptr [RSP + 0x4b8]
00e1b331  48898c2438150000        MOV qword ptr [RSP + 0x1538],RCX
00e1b339  488b8c24b8070000        MOV RCX,qword ptr [RSP + 0x7b8]
00e1b341  48898c2440150000        MOV qword ptr [RSP + 0x1540],RCX
00e1b349  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e1b351  48898c2448150000        MOV qword ptr [RSP + 0x1548],RCX
00e1b359  488b8c24d0060000        MOV RCX,qword ptr [RSP + 0x6d0]
00e1b361  48898c2450150000        MOV qword ptr [RSP + 0x1550],RCX
00e1b369  488b8c24d8060000        MOV RCX,qword ptr [RSP + 0x6d8]
00e1b371  48898c2458150000        MOV qword ptr [RSP + 0x1558],RCX
00e1b379  488b8c2460060000        MOV RCX,qword ptr [RSP + 0x660]
00e1b381  48898c2460150000        MOV qword ptr [RSP + 0x1560],RCX
00e1b389  488b8c24a8040000        MOV RCX,qword ptr [RSP + 0x4a8]
00e1b391  48898c2468150000        MOV qword ptr [RSP + 0x1568],RCX
00e1b399  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00e1b3a1  48898c2470150000        MOV qword ptr [RSP + 0x1570],RCX
00e1b3a9  488b8c2498040000        MOV RCX,qword ptr [RSP + 0x498]
00e1b3b1  48898c2478150000        MOV qword ptr [RSP + 0x1578],RCX
00e1b3b9  488b8c2490040000        MOV RCX,qword ptr [RSP + 0x490]
00e1b3c1  48898c2480150000        MOV qword ptr [RSP + 0x1580],RCX
00e1b3c9  488b8c2488040000        MOV RCX,qword ptr [RSP + 0x488]
00e1b3d1  48898c2488150000        MOV qword ptr [RSP + 0x1588],RCX
00e1b3d9  488b8c2480040000        MOV RCX,qword ptr [RSP + 0x480]
00e1b3e1  48898c2490150000        MOV qword ptr [RSP + 0x1590],RCX
00e1b3e9  488b8c2478040000        MOV RCX,qword ptr [RSP + 0x478]
00e1b3f1  48898c2498150000        MOV qword ptr [RSP + 0x1598],RCX
00e1b3f9  488b8c2470040000        MOV RCX,qword ptr [RSP + 0x470]
00e1b401  48898c24a0150000        MOV qword ptr [RSP + 0x15a0],RCX
00e1b409  488b8c2468040000        MOV RCX,qword ptr [RSP + 0x468]
00e1b411  48898c24a8150000        MOV qword ptr [RSP + 0x15a8],RCX
00e1b419  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00e1b421  48898c24b0150000        MOV qword ptr [RSP + 0x15b0],RCX
00e1b429  488b8c2458040000        MOV RCX,qword ptr [RSP + 0x458]
00e1b431  48898c24b8150000        MOV qword ptr [RSP + 0x15b8],RCX
00e1b439  488b8c2450040000        MOV RCX,qword ptr [RSP + 0x450]
00e1b441  48898c24c0150000        MOV qword ptr [RSP + 0x15c0],RCX
00e1b449  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e1b451  48898c24c8150000        MOV qword ptr [RSP + 0x15c8],RCX
00e1b459  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e1b461  48898c24d0150000        MOV qword ptr [RSP + 0x15d0],RCX
00e1b469  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e1b471  48898c24d8150000        MOV qword ptr [RSP + 0x15d8],RCX
00e1b479  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e1b481  48898c24e0150000        MOV qword ptr [RSP + 0x15e0],RCX
00e1b489  488b8c2428040000        MOV RCX,qword ptr [RSP + 0x428]
00e1b491  48898c24e8150000        MOV qword ptr [RSP + 0x15e8],RCX
00e1b499  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e1b4a1  48898c24f0150000        MOV qword ptr [RSP + 0x15f0],RCX
00e1b4a9  488b8c2418040000        MOV RCX,qword ptr [RSP + 0x418]
00e1b4b1  48898c24f8150000        MOV qword ptr [RSP + 0x15f8],RCX
00e1b4b9  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e1b4c1  48898c2408160000        MOV qword ptr [RSP + 0x1608],RCX
00e1b4c9  488b8c2408040000        MOV RCX,qword ptr [RSP + 0x408]
00e1b4d1  48898c2400160000        MOV qword ptr [RSP + 0x1600],RCX
00e1b4d9  488b8c24b0070000        MOV RCX,qword ptr [RSP + 0x7b0]
00e1b4e1  48898c2410160000        MOV qword ptr [RSP + 0x1610],RCX
00e1b4e9  488b8c2400040000        MOV RCX,qword ptr [RSP + 0x400]
00e1b4f1  48898c2418160000        MOV qword ptr [RSP + 0x1618],RCX
00e1b4f9  488b8c24a8070000        MOV RCX,qword ptr [RSP + 0x7a8]
00e1b501  48898c2420160000        MOV qword ptr [RSP + 0x1620],RCX
00e1b509  488b8c24f8030000        MOV RCX,qword ptr [RSP + 0x3f8]
00e1b511  48898c2428160000        MOV qword ptr [RSP + 0x1628],RCX
00e1b519  488b8c24a0070000        MOV RCX,qword ptr [RSP + 0x7a0]
00e1b521  48898c2430160000        MOV qword ptr [RSP + 0x1630],RCX
00e1b529  488b8c24f0030000        MOV RCX,qword ptr [RSP + 0x3f0]
00e1b531  48898c2438160000        MOV qword ptr [RSP + 0x1638],RCX
00e1b539  488b8c24e8030000        MOV RCX,qword ptr [RSP + 0x3e8]
00e1b541  48898c2440160000        MOV qword ptr [RSP + 0x1640],RCX
00e1b549  488b8c24e0030000        MOV RCX,qword ptr [RSP + 0x3e0]
00e1b551  48898c2448160000        MOV qword ptr [RSP + 0x1648],RCX
00e1b559  488b8c2498070000        MOV RCX,qword ptr [RSP + 0x798]
00e1b561  48898c2450160000        MOV qword ptr [RSP + 0x1650],RCX
00e1b569  488b8c24c8030000        MOV RCX,qword ptr [RSP + 0x3c8]
00e1b571  48898c2458160000        MOV qword ptr [RSP + 0x1658],RCX
00e1b579  488b8c24b0060000        MOV RCX,qword ptr [RSP + 0x6b0]
00e1b581  48898c2460160000        MOV qword ptr [RSP + 0x1660],RCX
00e1b589  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e1b591  48898c2468160000        MOV qword ptr [RSP + 0x1668],RCX
00e1b599  488b8c2490070000        MOV RCX,qword ptr [RSP + 0x790]
00e1b5a1  48898c2470160000        MOV qword ptr [RSP + 0x1670],RCX
00e1b5a9  488b8c24c0030000        MOV RCX,qword ptr [RSP + 0x3c0]
00e1b5b1  48898c2478160000        MOV qword ptr [RSP + 0x1678],RCX
00e1b5b9  488b8c24b8030000        MOV RCX,qword ptr [RSP + 0x3b8]
00e1b5c1  48898c2480160000        MOV qword ptr [RSP + 0x1680],RCX
00e1b5c9  488b8c2488070000        MOV RCX,qword ptr [RSP + 0x788]
00e1b5d1  48898c2488160000        MOV qword ptr [RSP + 0x1688],RCX
00e1b5d9  488b8c24d8030000        MOV RCX,qword ptr [RSP + 0x3d8]
00e1b5e1  48898c2490160000        MOV qword ptr [RSP + 0x1690],RCX
00e1b5e9  f20f108424b0030000      MOVSD XMM0,qword ptr [RSP + 0x3b0]
00e1b5f2  f20f11842498160000      MOVSD qword ptr [RSP + 0x1698],XMM0
00e1b5fb  0fb68c2407020000        MOVZX ECX,byte ptr [RSP + 0x207]
00e1b603  888c24a1160000          MOV byte ptr [RSP + 0x16a1],CL
00e1b60a  0fb68c2406020000        MOVZX ECX,byte ptr [RSP + 0x206]
00e1b612  888c24a0160000          MOV byte ptr [RSP + 0x16a0],CL
00e1b619  488b8c24d0030000        MOV RCX,qword ptr [RSP + 0x3d0]
00e1b621  48898c24a8160000        MOV qword ptr [RSP + 0x16a8],RCX
00e1b629  488b8c24a8030000        MOV RCX,qword ptr [RSP + 0x3a8]
00e1b631  48898c24b0160000        MOV qword ptr [RSP + 0x16b0],RCX
00e1b639  488b8c24a0030000        MOV RCX,qword ptr [RSP + 0x3a0]
00e1b641  48898c24b8160000        MOV qword ptr [RSP + 0x16b8],RCX
00e1b649  488b8c2400060000        MOV RCX,qword ptr [RSP + 0x600]
00e1b651  48898c24c0160000        MOV qword ptr [RSP + 0x16c0],RCX
00e1b659  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e1b661  48898c24c8160000        MOV qword ptr [RSP + 0x16c8],RCX
00e1b669  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00e1b671  4883f9ff                CMP RCX,-0x1
00e1b675  0f843e180000            JZ 0x00e1ceb9
00e1b67b  488d5101                LEA RDX,[RCX + 0x1]
00e1b67f  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00e1b687  4989d2                  MOV R10,RDX
00e1b68a  4983faff                CMP R10,-0x1
00e1b68e  7507                    JNZ 0x00e1b697
00e1b690  48f7d8                  NEG RAX
00e1b693  31d2                    XOR EDX,EDX
00e1b695  eb05                    JMP 0x00e1b69c
00e1b697  4899                    CQO
00e1b699  49f7fa                  IDIV R10
00e1b69c  48898424d0160000        MOV qword ptr [RSP + 0x16d0],RAX
00e1b6a4  488b842488030000        MOV RAX,qword ptr [RSP + 0x388]
00e1b6ac  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00e1b6b4  4829d0                  SUB RAX,RDX
00e1b6b7  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00e1b6bf  90                      NOP
00e1b6c0  4883faff                CMP RDX,-0x1
00e1b6c4  0f84ea170000            JZ 0x00e1ceb4
00e1b6ca  48ffc2                  INC RDX
00e1b6cd  4989d2                  MOV R10,RDX
00e1b6d0  4983faff                CMP R10,-0x1
00e1b6d4  7507                    JNZ 0x00e1b6dd
00e1b6d6  48f7d8                  NEG RAX
00e1b6d9  31d2                    XOR EDX,EDX
00e1b6db  eb05                    JMP 0x00e1b6e2
00e1b6dd  4899                    CQO
00e1b6df  49f7fa                  IDIV R10
00e1b6e2  48898424d8160000        MOV qword ptr [RSP + 0x16d8],RAX
00e1b6ea  488b942480070000        MOV RDX,qword ptr [RSP + 0x780]
00e1b6f2  48899424e0160000        MOV qword ptr [RSP + 0x16e0],RDX
00e1b6fa  488b942470030000        MOV RDX,qword ptr [RSP + 0x370]
00e1b702  48899424e8160000        MOV qword ptr [RSP + 0x16e8],RDX
00e1b70a  0fb6942405020000        MOVZX EDX,byte ptr [RSP + 0x205]
00e1b712  889424f0160000          MOV byte ptr [RSP + 0x16f0],DL
00e1b719  488b942478070000        MOV RDX,qword ptr [RSP + 0x778]
00e1b721  48899424f8160000        MOV qword ptr [RSP + 0x16f8],RDX
00e1b729  488b942468030000        MOV RDX,qword ptr [RSP + 0x368]
00e1b731  4889942400170000        MOV qword ptr [RSP + 0x1700],RDX
00e1b739  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e1b741  4889942408170000        MOV qword ptr [RSP + 0x1708],RDX
00e1b749  31c0                    XOR EAX,EAX
00e1b74b  488b9c2470070000        MOV RBX,qword ptr [RSP + 0x770]
00e1b753  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e1b75b  488d3d71f92c00          LEA RDI,[0x10eb0d3]
00e1b762  be05000000              MOV ESI,0x5
00e1b767  4c8b842468070000        MOV R8,qword ptr [RSP + 0x768]
00e1b76f  4c8b8c2450030000        MOV R9,qword ptr [RSP + 0x350]
00e1b777  e8a4dd63ff              CALL 0x00459520
00e1b77c  4889842410170000        MOV qword ptr [RSP + 0x1710],RAX
00e1b784  48899c2418170000        MOV qword ptr [RSP + 0x1718],RBX
00e1b78c  488b942460070000        MOV RDX,qword ptr [RSP + 0x760]
00e1b794  4889942420170000        MOV qword ptr [RSP + 0x1720],RDX
00e1b79c  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e1b7a4  4889942428170000        MOV qword ptr [RSP + 0x1728],RDX
00e1b7ac  31c0                    XOR EAX,EAX
00e1b7ae  488b9c2478060000        MOV RBX,qword ptr [RSP + 0x678]
00e1b7b6  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00e1b7be  6690                    NOP
00e1b7c0  e83be063ff              CALL 0x00459800
00e1b7c5  4889842430170000        MOV qword ptr [RSP + 0x1730],RAX
00e1b7cd  48899c2438170000        MOV qword ptr [RSP + 0x1738],RBX
00e1b7d5  488b942458070000        MOV RDX,qword ptr [RSP + 0x758]
00e1b7dd  4889942440170000        MOV qword ptr [RSP + 0x1740],RDX
00e1b7e5  488b942440030000        MOV RDX,qword ptr [RSP + 0x340]
00e1b7ed  4889942448170000        MOV qword ptr [RSP + 0x1748],RDX
00e1b7f5  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00e1b7fd  4889942450170000        MOV qword ptr [RSP + 0x1750],RDX
00e1b805  488b9424f8050000        MOV RDX,qword ptr [RSP + 0x5f8]
00e1b80d  4889942458170000        MOV qword ptr [RSP + 0x1758],RDX
00e1b815  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e1b81d  4889942460170000        MOV qword ptr [RSP + 0x1760],RDX
00e1b825  488b942450070000        MOV RDX,qword ptr [RSP + 0x750]
00e1b82d  4c8b12                  MOV R10,qword ptr [RDX]
00e1b830  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1b834  4c89942468170000        MOV qword ptr [RSP + 0x1768],R10
00e1b83c  4889942470170000        MOV qword ptr [RSP + 0x1770],RDX
00e1b844  488b9424c8060000        MOV RDX,qword ptr [RSP + 0x6c8]
00e1b84c  4889942478170000        MOV qword ptr [RSP + 0x1778],RDX
00e1b854  488b9424e8020000        MOV RDX,qword ptr [RSP + 0x2e8]
00e1b85c  4889942480170000        MOV qword ptr [RSP + 0x1780],RDX
00e1b864  488b9424c0060000        MOV RDX,qword ptr [RSP + 0x6c0]
00e1b86c  4889942488170000        MOV qword ptr [RSP + 0x1788],RDX
00e1b874  488b9424e0020000        MOV RDX,qword ptr [RSP + 0x2e0]
00e1b87c  4889942490170000        MOV qword ptr [RSP + 0x1790],RDX
00e1b884  488b942458060000        MOV RDX,qword ptr [RSP + 0x658]
00e1b88c  4889942498170000        MOV qword ptr [RSP + 0x1798],RDX
00e1b894  488b942498020000        MOV RDX,qword ptr [RSP + 0x298]
00e1b89c  48899424a0170000        MOV qword ptr [RSP + 0x17a0],RDX
00e1b8a4  488b942450060000        MOV RDX,qword ptr [RSP + 0x650]
00e1b8ac  48899424a8170000        MOV qword ptr [RSP + 0x17a8],RDX
00e1b8b4  488b942490020000        MOV RDX,qword ptr [RSP + 0x290]
00e1b8bc  48899424b0170000        MOV qword ptr [RSP + 0x17b0],RDX
00e1b8c4  488b942448070000        MOV RDX,qword ptr [RSP + 0x748]
00e1b8cc  4c8b9280000000          MOV R10,qword ptr [RDX + 0x80]
00e1b8d3  488b9288000000          MOV RDX,qword ptr [RDX + 0x88]
00e1b8da  4c899424b8170000        MOV qword ptr [RSP + 0x17b8],R10
00e1b8e2  48899424c0170000        MOV qword ptr [RSP + 0x17c0],RDX
00e1b8ea  488b942440070000        MOV RDX,qword ptr [RSP + 0x740]
00e1b8f2  488b5258                MOV RDX,qword ptr [RDX + 0x58]
00e1b8f6  48899424c8170000        MOV qword ptr [RSP + 0x17c8],RDX
00e1b8fe  488b942430030000        MOV RDX,qword ptr [RSP + 0x330]
00e1b906  48899424d0170000        MOV qword ptr [RSP + 0x17d0],RDX
00e1b90e  488b942428030000        MOV RDX,qword ptr [RSP + 0x328]
00e1b916  48899424d8170000        MOV qword ptr [RSP + 0x17d8],RDX
00e1b91e  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e1b926  48899424e0170000        MOV qword ptr [RSP + 0x17e0],RDX
00e1b92e  488b942438070000        MOV RDX,qword ptr [RSP + 0x738]
00e1b936  48899424e8170000        MOV qword ptr [RSP + 0x17e8],RDX
00e1b93e  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e1b946  48899424f0170000        MOV qword ptr [RSP + 0x17f0],RDX
00e1b94e  488b942430070000        MOV RDX,qword ptr [RSP + 0x730]
00e1b956  48899424f8170000        MOV qword ptr [RSP + 0x17f8],RDX
00e1b95e  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e1b966  4889942400180000        MOV qword ptr [RSP + 0x1800],RDX
00e1b96e  488b942428070000        MOV RDX,qword ptr [RSP + 0x728]
00e1b976  4889942408180000        MOV qword ptr [RSP + 0x1808],RDX
00e1b97e  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e1b986  4889942410180000        MOV qword ptr [RSP + 0x1810],RDX
00e1b98e  0fb6942404020000        MOVZX EDX,byte ptr [RSP + 0x204]
00e1b996  88942418180000          MOV byte ptr [RSP + 0x1818],DL
00e1b99d  488d057caf1800          LEA RAX,[0xfa6920]
00e1b9a4  e8d7695fff              CALL 0x00412380
00e1b9a9  48898424c8080000        MOV qword ptr [RSP + 0x8c8],RAX
00e1b9b1  488d9c24e8120000        LEA RBX,[RSP + 0x12e8]
00e1b9b9  488d0540be2b00          LEA RAX,[0x10d7800]
00e1b9c0  e8fb405fff              CALL 0x0040fac0
00e1b9c5  4889c3                  MOV RBX,RAX
00e1b9c8  488d0531be2b00          LEA RAX,[0x10d7800]
00e1b9cf  e88c6270ff              CALL 0x00521c60
00e1b9d4  488b9424c8080000        MOV RDX,qword ptr [RSP + 0x8c8]
00e1b9dc  48893a                  MOV qword ptr [RDX],RDI
00e1b9df  833dfadb470100          CMP dword ptr [0x022995e0],0x0
00e1b9e6  7410                    JZ 0x00e1b9f8
00e1b9e8  e8d38265ff              CALL 0x00473cc0
00e1b9ed  498933                  MOV qword ptr [R11],RSI
00e1b9f0  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e1b9f4  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e1b9f8  48897208                MOV qword ptr [RDX + 0x8],RSI
00e1b9fc  488b0a                  MOV RCX,qword ptr [RDX]
00e1b9ff  90                      NOP
00e1ba00  4885c9                  TEST RCX,RCX
00e1ba03  0f859c0b0000            JNZ 0x00e1c5a5
00e1ba09  4889842470060000        MOV qword ptr [RSP + 0x670],RAX
00e1ba11  48899c24a0020000        MOV qword ptr [RSP + 0x2a0],RBX
00e1ba19  488d052c142e00          LEA RAX,[0x10fce4c]
00e1ba20  bb0f000000              MOV EBX,0xf
00e1ba25  e89606f0ff              CALL 0x00d1c0c0
00e1ba2a  4889842420070000        MOV qword ptr [RSP + 0x720],RAX
00e1ba32  488b9c2470060000        MOV RBX,qword ptr [RSP + 0x670]
00e1ba3a  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00e1ba42  31c0                    XOR EAX,EAX
00e1ba44  e8b7dd63ff              CALL 0x00459800
00e1ba49  4889d9                  MOV RCX,RBX
00e1ba4c  31ff                    XOR EDI,EDI
00e1ba4e  31f6                    XOR ESI,ESI
00e1ba50  4989f0                  MOV R8,RSI
00e1ba53  4889c3                  MOV RBX,RAX
00e1ba56  488b842420070000        MOV RAX,qword ptr [RSP + 0x720]
00e1ba5e  6690                    NOP
00e1ba60  e8bb66cbff              CALL 0x00ad2120
00e1ba65  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ba6d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ba75  e866e8efff              CALL 0x00d1a2e0
00e1ba7a  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ba82  89c1                    MOV ECX,EAX
00e1ba84  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ba8c  e8af99fdff              CALL 0x00df5440
00e1ba91  84c0                    TEST AL,AL
00e1ba93  0f84e0030000            JZ 0x00e1be79
00e1ba99  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1baa1  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1baa9  e8b2f2efff              CALL 0x00d1ad60
00e1baae  488b0dfb684401          MOV RCX,qword ptr [0x022623b0]
00e1bab5  440f11bc24180b0000      MOVUPS xmmword ptr [RSP + 0xb18],XMM15
00e1babe  440f11bc24280b0000      MOVUPS xmmword ptr [RSP + 0xb28],XMM15
00e1bac7  440f11bc24380b0000      MOVUPS xmmword ptr [RSP + 0xb38],XMM15
00e1bad0  440f11bc24480b0000      MOVUPS xmmword ptr [RSP + 0xb48],XMM15
00e1bad9  f20f10059753cd00        MOVSD XMM0,qword ptr [0x01af0e78]
00e1bae1  f20f118424180b0000      MOVSD qword ptr [RSP + 0xb18],XMM0
00e1baea  488d1556a02d00          LEA RDX,[0x10f5b47]
00e1baf1  48899424200b0000        MOV qword ptr [RSP + 0xb20],RDX
00e1baf9  48c78424280b000008000000  MOV qword ptr [RSP + 0xb28],0x8
00e1bb05  488d3d4a182e00          LEA RDI,[0x10fd356]
00e1bb0c  4889bc24300b0000        MOV qword ptr [RSP + 0xb30],RDI
00e1bb14  48c78424380b00000f000000  MOV qword ptr [RSP + 0xb38],0xf
00e1bb20  48898424400b0000        MOV qword ptr [RSP + 0xb40],RAX
00e1bb28  48899c24480b0000        MOV qword ptr [RSP + 0xb48],RBX
00e1bb30  f20f108c24180b0000      MOVSD XMM1,qword ptr [RSP + 0xb18]
00e1bb39  488bb424200b0000        MOV RSI,qword ptr [RSP + 0xb20]
00e1bb41  4c8b8424280b0000        MOV R8,qword ptr [RSP + 0xb28]
00e1bb49  4c8b9424500b0000        MOV R10,qword ptr [RSP + 0xb50]
00e1bb51  4989d9                  MOV R9,RBX
00e1bb54  4889f3                  MOV RBX,RSI
00e1bb57  be0f000000              MOV ESI,0xf
00e1bb5c  4989c3                  MOV R11,RAX
00e1bb5f  4889c8                  MOV RAX,RCX
00e1bb62  0f10c1                  MOVUPS XMM0,XMM1
00e1bb65  4c89c1                  MOV RCX,R8
00e1bb68  4d89d8                  MOV R8,R11
00e1bb6b  e8d0ddedff              CALL 0x00cf9940
00e1bb70  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1bb78  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1bb80  488d0d69f32d00          LEA RCX,[0x10faef0]
00e1bb87  bf0d000000              MOV EDI,0xd
00e1bb8c  e8efd4ffff              CALL 0x00e19080
00e1bb91  4883fb08                CMP RBX,0x8
00e1bb95  0f85ef000000            JNZ 0x00e1bc8a
00e1bb9b  48b97175657374696f6e    MOV RCX,0x6e6f697473657571
00e1bba5  483908                  CMP qword ptr [RAX],RCX
00e1bba8  0f85dc000000            JNZ 0x00e1bc8a
00e1bbae  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1bbb6  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1bbbe  6690                    NOP
00e1bbc0  e89bf1efff              CALL 0x00d1ad60
00e1bbc5  488b0de4674401          MOV RCX,qword ptr [0x022623b0]
00e1bbcc  440f11bc24d80a0000      MOVUPS xmmword ptr [RSP + 0xad8],XMM15
00e1bbd5  440f11bc24e80a0000      MOVUPS xmmword ptr [RSP + 0xae8],XMM15
00e1bbde  440f11bc24f80a0000      MOVUPS xmmword ptr [RSP + 0xaf8],XMM15
00e1bbe7  440f11bc24080b0000      MOVUPS xmmword ptr [RSP + 0xb08],XMM15
00e1bbf0  f20f10058052cd00        MOVSD XMM0,qword ptr [0x01af0e78]
00e1bbf8  f20f118424d80a0000      MOVSD qword ptr [RSP + 0xad8],XMM0
00e1bc01  488d153f9f2d00          LEA RDX,[0x10f5b47]
00e1bc08  48899424e00a0000        MOV qword ptr [RSP + 0xae0],RDX
00e1bc10  48c78424e80a000008000000  MOV qword ptr [RSP + 0xae8],0x8
00e1bc1c  488d3d752b2e00          LEA RDI,[0x10fe798]
00e1bc23  4889bc24f00a0000        MOV qword ptr [RSP + 0xaf0],RDI
00e1bc2b  48c78424f80a000010000000  MOV qword ptr [RSP + 0xaf8],0x10
00e1bc37  48898424000b0000        MOV qword ptr [RSP + 0xb00],RAX
00e1bc3f  48899c24080b0000        MOV qword ptr [RSP + 0xb08],RBX
00e1bc47  f20f108424d80a0000      MOVSD XMM0,qword ptr [RSP + 0xad8]
00e1bc50  488b9424e00a0000        MOV RDX,qword ptr [RSP + 0xae0]
00e1bc58  488bb424e80a0000        MOV RSI,qword ptr [RSP + 0xae8]
00e1bc60  4c8b9424100b0000        MOV R10,qword ptr [RSP + 0xb10]
00e1bc68  4989c0                  MOV R8,RAX
00e1bc6b  4989d9                  MOV R9,RBX
00e1bc6e  4889c8                  MOV RAX,RCX
00e1bc71  4889d3                  MOV RBX,RDX
00e1bc74  4889f1                  MOV RCX,RSI
00e1bc77  be10000000              MOV ESI,0x10
00e1bc7c  0f1f4000                NOP dword ptr [RAX]
00e1bc80  e8bbdcedff              CALL 0x00cf9940
00e1bc85  e9ef010000              JMP 0x00e1be79
00e1bc8a  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1bc92  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1bc9a  e8c1f0efff              CALL 0x00d1ad60
00e1bc9f  488b0d0a674401          MOV RCX,qword ptr [0x022623b0]
00e1bca6  440f11bc24980a0000      MOVUPS xmmword ptr [RSP + 0xa98],XMM15
00e1bcaf  440f11bc24a80a0000      MOVUPS xmmword ptr [RSP + 0xaa8],XMM15
00e1bcb8  440f11bc24b80a0000      MOVUPS xmmword ptr [RSP + 0xab8],XMM15
00e1bcc1  440f11bc24c80a0000      MOVUPS xmmword ptr [RSP + 0xac8],XMM15
00e1bcca  f20f1005a651cd00        MOVSD XMM0,qword ptr [0x01af0e78]
00e1bcd2  f20f118424980a0000      MOVSD qword ptr [RSP + 0xa98],XMM0
00e1bcdb  488d15806c2d00          LEA RDX,[0x10f2962]
00e1bce2  48899424a00a0000        MOV qword ptr [RSP + 0xaa0],RDX
00e1bcea  48c78424a80a000006000000  MOV qword ptr [RSP + 0xaa8],0x6
00e1bcf6  488d3d59162e00          LEA RDI,[0x10fd356]
00e1bcfd  4889bc24b00a0000        MOV qword ptr [RSP + 0xab0],RDI
00e1bd05  48c78424b80a00000f000000  MOV qword ptr [RSP + 0xab8],0xf
00e1bd11  48898424c00a0000        MOV qword ptr [RSP + 0xac0],RAX
00e1bd19  48899c24c80a0000        MOV qword ptr [RSP + 0xac8],RBX
00e1bd21  f20f108c24980a0000      MOVSD XMM1,qword ptr [RSP + 0xa98]
00e1bd2a  488bb424a00a0000        MOV RSI,qword ptr [RSP + 0xaa0]
00e1bd32  4c8b8424a80a0000        MOV R8,qword ptr [RSP + 0xaa8]
00e1bd3a  4c8b9424d00a0000        MOV R10,qword ptr [RSP + 0xad0]
00e1bd42  4989d9                  MOV R9,RBX
00e1bd45  4889f3                  MOV RBX,RSI
00e1bd48  be0f000000              MOV ESI,0xf
00e1bd4d  4989c3                  MOV R11,RAX
00e1bd50  4889c8                  MOV RAX,RCX
00e1bd53  0f10c1                  MOVUPS XMM0,XMM1
00e1bd56  4c89c1                  MOV RCX,R8
00e1bd59  4d89d8                  MOV R8,R11
00e1bd5c  0f1f4000                NOP dword ptr [RAX]
00e1bd60  e8dbdbedff              CALL 0x00cf9940
00e1bd65  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1bd6d  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1bd75  488d0d74f12d00          LEA RCX,[0x10faef0]
00e1bd7c  bf0d000000              MOV EDI,0xd
00e1bd81  e8fad2ffff              CALL 0x00e19080
00e1bd86  4883fb06                CMP RBX,0x6
00e1bd8a  0f85e9000000            JNZ 0x00e1be79
00e1bd90  8138616e7377            CMP dword ptr [RAX],0x77736e61
00e1bd96  0f85dd000000            JNZ 0x00e1be79
00e1bd9c  668178046572            CMP word ptr [RAX + 0x4],0x7265
00e1bda2  0f85d1000000            JNZ 0x00e1be79
00e1bda8  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1bdb0  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1bdb8  e8a3efefff              CALL 0x00d1ad60
00e1bdbd  488b0dec654401          MOV RCX,qword ptr [0x022623b0]
00e1bdc4  440f11bc24580a0000      MOVUPS xmmword ptr [RSP + 0xa58],XMM15
00e1bdcd  440f11bc24680a0000      MOVUPS xmmword ptr [RSP + 0xa68],XMM15
00e1bdd6  440f11bc24780a0000      MOVUPS xmmword ptr [RSP + 0xa78],XMM15
00e1bddf  440f11bc24880a0000      MOVUPS xmmword ptr [RSP + 0xa88],XMM15
00e1bde8  f20f10058850cd00        MOVSD XMM0,qword ptr [0x01af0e78]
00e1bdf0  f20f118424580a0000      MOVSD qword ptr [RSP + 0xa58],XMM0
00e1bdf9  488d15626b2d00          LEA RDX,[0x10f2962]
00e1be00  48899424600a0000        MOV qword ptr [RSP + 0xa60],RDX
00e1be08  48c78424680a000006000000  MOV qword ptr [RSP + 0xa68],0x6
00e1be14  488d3d7d292e00          LEA RDI,[0x10fe798]
00e1be1b  4889bc24700a0000        MOV qword ptr [RSP + 0xa70],RDI
00e1be23  48c78424780a000010000000  MOV qword ptr [RSP + 0xa78],0x10
00e1be2f  48898424800a0000        MOV qword ptr [RSP + 0xa80],RAX
00e1be37  48899c24880a0000        MOV qword ptr [RSP + 0xa88],RBX
00e1be3f  f20f108424580a0000      MOVSD XMM0,qword ptr [RSP + 0xa58]
00e1be48  488b9424600a0000        MOV RDX,qword ptr [RSP + 0xa60]
00e1be50  488bb424680a0000        MOV RSI,qword ptr [RSP + 0xa68]
00e1be58  4c8b9424900a0000        MOV R10,qword ptr [RSP + 0xa90]
00e1be60  4989c0                  MOV R8,RAX
00e1be63  4989d9                  MOV R9,RBX
00e1be66  4889c8                  MOV RAX,RCX
00e1be69  4889d3                  MOV RBX,RDX
00e1be6c  4889f1                  MOV RCX,RSI
00e1be6f  be10000000              MOV ESI,0x10
00e1be74  e8c7daedff              CALL 0x00cf9940
00e1be79  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1be81  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1be89  e8d2ebefff              CALL 0x00d1aa60
00e1be8e  bb0a000000              MOV EBX,0xa
00e1be93  e8c81267ff              CALL 0x0048d160
00e1be98  48898424f0050000        MOV qword ptr [RSP + 0x5f0],RAX
00e1bea0  48899c2430020000        MOV qword ptr [RSP + 0x230],RBX
00e1bea8  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1beb0  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1beb8  e8a3c7efff              CALL 0x00d18660
00e1bebd  bb0a000000              MOV EBX,0xa
00e1bec2  e8991267ff              CALL 0x0048d160
00e1bec7  48898424e8050000        MOV qword ptr [RSP + 0x5e8],RAX
00e1becf  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e1bed7  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1bedf  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1bee7  e874e8efff              CALL 0x00d1a760
00e1beec  488b0dbd644401          MOV RCX,qword ptr [0x022623b0]
00e1bef3  0f10056e59ce00          MOVUPS XMM0,xmmword ptr [0x01b01868]
00e1befa  0f118424180a0000        MOVUPS xmmword ptr [RSP + 0xa18],XMM0
00e1bf02  0f10056f59ce00          MOVUPS XMM0,xmmword ptr [0x01b01878]
00e1bf09  0f118424280a0000        MOVUPS xmmword ptr [RSP + 0xa28],XMM0
00e1bf11  0f10057059ce00          MOVUPS XMM0,xmmword ptr [0x01b01888]
00e1bf18  0f118424380a0000        MOVUPS xmmword ptr [RSP + 0xa38],XMM0
00e1bf20  0f10057159ce00          MOVUPS XMM0,xmmword ptr [0x01b01898]
00e1bf27  0f118424480a0000        MOVUPS xmmword ptr [RSP + 0xa48],XMM0
00e1bf2f  488b9424f0050000        MOV RDX,qword ptr [RSP + 0x5f0]
00e1bf37  48899424200a0000        MOV qword ptr [RSP + 0xa20],RDX
00e1bf3f  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e1bf47  48899424280a0000        MOV qword ptr [RSP + 0xa28],RDX
00e1bf4f  4c8b8424e8050000        MOV R8,qword ptr [RSP + 0x5e8]
00e1bf57  4c898424400a0000        MOV qword ptr [RSP + 0xa40],R8
00e1bf5f  4c8b8c2428020000        MOV R9,qword ptr [RSP + 0x228]
00e1bf67  4c898c24480a0000        MOV qword ptr [RSP + 0xa48],R9
00e1bf6f  48898424500a0000        MOV qword ptr [RSP + 0xa50],RAX
00e1bf77  f20f108424180a0000      MOVSD XMM0,qword ptr [RSP + 0xa18]
00e1bf80  488b9c24200a0000        MOV RBX,qword ptr [RSP + 0xa20]
00e1bf88  488bbc24300a0000        MOV RDI,qword ptr [RSP + 0xa30]
00e1bf90  488bb424380a0000        MOV RSI,qword ptr [RSP + 0xa38]
00e1bf98  4989c2                  MOV R10,RAX
00e1bf9b  4889c8                  MOV RAX,RCX
00e1bf9e  4889d1                  MOV RCX,RDX
00e1bfa1  e89ad9edff              CALL 0x00cf9940
00e1bfa6  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1bfae  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1bfb6  e8a5eaefff              CALL 0x00d1aa60
00e1bfbb  bb0a000000              MOV EBX,0xa
00e1bfc0  e89b1167ff              CALL 0x0048d160
00e1bfc5  48898424e0050000        MOV qword ptr [RSP + 0x5e0],RAX
00e1bfcd  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00e1bfd5  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1bfdd  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1bfe5  e876c6efff              CALL 0x00d18660
00e1bfea  bb0a000000              MOV EBX,0xa
00e1bfef  e86c1167ff              CALL 0x0048d160
00e1bff4  48898424d8050000        MOV qword ptr [RSP + 0x5d8],RAX
00e1bffc  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00e1c004  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1c00c  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1c014  e8c7caefff              CALL 0x00d18ae0
00e1c019  488b0d90634401          MOV RCX,qword ptr [0x022623b0]
00e1c020  440f11bc2460090000      MOVUPS xmmword ptr [RSP + 0x960],XMM15
00e1c029  440f11bc2468090000      MOVUPS xmmword ptr [RSP + 0x968],XMM15
00e1c032  440f11bc2478090000      MOVUPS xmmword ptr [RSP + 0x978],XMM15
00e1c03b  440f11bc2488090000      MOVUPS xmmword ptr [RSP + 0x988],XMM15
00e1c044  4889842460090000        MOV qword ptr [RSP + 0x960],RAX
00e1c04c  488b9424e0050000        MOV RDX,qword ptr [RSP + 0x5e0]
00e1c054  4889942468090000        MOV qword ptr [RSP + 0x968],RDX
00e1c05c  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e1c064  4889942470090000        MOV qword ptr [RSP + 0x970],RDX
00e1c06c  488d3509c82e00          LEA RSI,[0x110887c]
00e1c073  4889b42478090000        MOV qword ptr [RSP + 0x978],RSI
00e1c07b  48c784248009000018000000  MOV qword ptr [RSP + 0x980],0x18
00e1c087  4c8b8c24d8050000        MOV R9,qword ptr [RSP + 0x5d8]
00e1c08f  4c898c2488090000        MOV qword ptr [RSP + 0x988],R9
00e1c097  4c8b942418020000        MOV R10,qword ptr [RSP + 0x218]
00e1c09f  4c89942490090000        MOV qword ptr [RSP + 0x990],R10
00e1c0a7  488b9c2460090000        MOV RBX,qword ptr [RSP + 0x960]
00e1c0af  488b942468090000        MOV RDX,qword ptr [RSP + 0x968]
00e1c0b7  488bbc2470090000        MOV RDI,qword ptr [RSP + 0x970]
00e1c0bf  4889c8                  MOV RAX,RCX
00e1c0c2  4889d1                  MOV RCX,RDX
00e1c0c5  41b818000000            MOV R8D,0x18
00e1c0cb  e890dbedff              CALL 0x00cf9c60
00e1c0d0  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1c0d8  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1c0e0  488d0d60a82d00          LEA RCX,[0x10f6947]
00e1c0e7  bf09000000              MOV EDI,0x9
00e1c0ec  e88fcfffff              CALL 0x00e19080
00e1c0f1  4885db                  TEST RBX,RBX
00e1c0f4  0f8510010000            JNZ 0x00e1c20a
00e1c0fa  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1c102  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1c10a  e851e9efff              CALL 0x00d1aa60
00e1c10f  bb0a000000              MOV EBX,0xa
00e1c114  e8471067ff              CALL 0x0048d160
00e1c119  48898424d0050000        MOV qword ptr [RSP + 0x5d0],RAX
00e1c121  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00e1c129  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1c131  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1c139  e822c5efff              CALL 0x00d18660
00e1c13e  bb0a000000              MOV EBX,0xa
00e1c143  e8181067ff              CALL 0x0048d160
00e1c148  488b0d61624401          MOV RCX,qword ptr [0x022623b0]
00e1c14f  0f10055257ce00          MOVUPS XMM0,xmmword ptr [0x01b018a8]
00e1c156  0f118424d8090000        MOVUPS xmmword ptr [RSP + 0x9d8],XMM0
00e1c15e  0f10055357ce00          MOVUPS XMM0,xmmword ptr [0x01b018b8]
00e1c165  0f118424e8090000        MOVUPS xmmword ptr [RSP + 0x9e8],XMM0
00e1c16d  0f10055457ce00          MOVUPS XMM0,xmmword ptr [0x01b018c8]
00e1c174  0f118424f8090000        MOVUPS xmmword ptr [RSP + 0x9f8],XMM0
00e1c17c  0f10055557ce00          MOVUPS XMM0,xmmword ptr [0x01b018d8]
00e1c183  0f118424080a0000        MOVUPS xmmword ptr [RSP + 0xa08],XMM0
00e1c18b  488b9424d0050000        MOV RDX,qword ptr [RSP + 0x5d0]
00e1c193  48899424e0090000        MOV qword ptr [RSP + 0x9e0],RDX
00e1c19b  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00e1c1a3  48899424e8090000        MOV qword ptr [RSP + 0x9e8],RDX
00e1c1ab  48898424000a0000        MOV qword ptr [RSP + 0xa00],RAX
00e1c1b3  48899c24080a0000        MOV qword ptr [RSP + 0xa08],RBX
00e1c1bb  48c78424100a000001000000  MOV qword ptr [RSP + 0xa10],0x1
00e1c1c7  f20f108424d8090000      MOVSD XMM0,qword ptr [RSP + 0x9d8]
00e1c1d0  488bb424e0090000        MOV RSI,qword ptr [RSP + 0x9e0]
00e1c1d8  488bbc24f0090000        MOV RDI,qword ptr [RSP + 0x9f0]
00e1c1e0  4c8b8424f8090000        MOV R8,qword ptr [RSP + 0x9f8]
00e1c1e8  4989d9                  MOV R9,RBX
00e1c1eb  41ba01000000            MOV R10D,0x1
00e1c1f1  4889f3                  MOV RBX,RSI
00e1c1f4  4c89c6                  MOV RSI,R8
00e1c1f7  4989c0                  MOV R8,RAX
00e1c1fa  4889c8                  MOV RAX,RCX
00e1c1fd  4889d1                  MOV RCX,RDX
00e1c200  e83bd7edff              CALL 0x00cf9940
00e1c205  e908010000              JMP 0x00e1c312
00e1c20a  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1c212  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1c21a  e841e8efff              CALL 0x00d1aa60
00e1c21f  bb0a000000              MOV EBX,0xa
00e1c224  e8370f67ff              CALL 0x0048d160
00e1c229  48898424c8050000        MOV qword ptr [RSP + 0x5c8],RAX
00e1c231  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00e1c239  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1c241  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1c249  e812c4efff              CALL 0x00d18660
00e1c24e  bb0a000000              MOV EBX,0xa
00e1c253  e8080f67ff              CALL 0x0048d160
00e1c258  488b0d51614401          MOV RCX,qword ptr [0x022623b0]
00e1c25f  0f10054256ce00          MOVUPS XMM0,xmmword ptr [0x01b018a8]
00e1c266  0f11842498090000        MOVUPS xmmword ptr [RSP + 0x998],XMM0
00e1c26e  0f10054356ce00          MOVUPS XMM0,xmmword ptr [0x01b018b8]
00e1c275  0f118424a8090000        MOVUPS xmmword ptr [RSP + 0x9a8],XMM0
00e1c27d  0f10054456ce00          MOVUPS XMM0,xmmword ptr [0x01b018c8]
00e1c284  0f118424b8090000        MOVUPS xmmword ptr [RSP + 0x9b8],XMM0
00e1c28c  0f10054556ce00          MOVUPS XMM0,xmmword ptr [0x01b018d8]
00e1c293  0f118424c8090000        MOVUPS xmmword ptr [RSP + 0x9c8],XMM0
00e1c29b  488b9424c8050000        MOV RDX,qword ptr [RSP + 0x5c8]
00e1c2a3  48899424a0090000        MOV qword ptr [RSP + 0x9a0],RDX
00e1c2ab  488b942408020000        MOV RDX,qword ptr [RSP + 0x208]
00e1c2b3  48899424a8090000        MOV qword ptr [RSP + 0x9a8],RDX
00e1c2bb  48898424c0090000        MOV qword ptr [RSP + 0x9c0],RAX
00e1c2c3  48899c24c8090000        MOV qword ptr [RSP + 0x9c8],RBX
00e1c2cb  48c78424d009000000000000  MOV qword ptr [RSP + 0x9d0],0x0
00e1c2d7  f20f10842498090000      MOVSD XMM0,qword ptr [RSP + 0x998]
00e1c2e0  488bb424a0090000        MOV RSI,qword ptr [RSP + 0x9a0]
00e1c2e8  488bbc24b0090000        MOV RDI,qword ptr [RSP + 0x9b0]
00e1c2f0  4c8b8424b8090000        MOV R8,qword ptr [RSP + 0x9b8]
00e1c2f8  4989d9                  MOV R9,RBX
00e1c2fb  4531d2                  XOR R10D,R10D
00e1c2fe  4889f3                  MOV RBX,RSI
00e1c301  4c89c6                  MOV RSI,R8
00e1c304  4989c0                  MOV R8,RAX
00e1c307  4889c8                  MOV RAX,RCX
00e1c30a  4889d1                  MOV RCX,RDX
00e1c30d  e82ed6edff              CALL 0x00cf9940
00e1c312  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1c31a  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1c322  e8f9e7efff              CALL 0x00d1ab20
00e1c327  48898424f8060000        MOV qword ptr [RSP + 0x6f8],RAX
00e1c32f  48899c2400030000        MOV qword ptr [RSP + 0x300],RBX
00e1c337  488dbc24e8100000        LEA RDI,[RSP + 0x10e8]
00e1c33f  90                      NOP
00e1c340  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1c345  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1c34a  e8a97f65ff              CALL 0x004742f8
00e1c34f  488b6d00                MOV RBP,qword ptr [RBP]
00e1c353  e808aeefff              CALL 0x00d17160
00e1c358  488dbc24e8100000        LEA RDI,[RSP + 0x10e8]
00e1c360  4889e6                  MOV RSI,RSP
00e1c363  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1c368  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1c36d  e80e8265ff              CALL 0x00474580
00e1c372  488b6d00                MOV RBP,qword ptr [RBP]
00e1c376  488dbc24e80e0000        LEA RDI,[RSP + 0xee8]
00e1c37e  488db424e8100000        LEA RSI,[RSP + 0x10e8]
00e1c386  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1c38b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1c390  e8eb8165ff              CALL 0x00474580
00e1c395  488b6d00                MOV RBP,qword ptr [RBP]
00e1c399  488b8c24c8080000        MOV RCX,qword ptr [RSP + 0x8c8]
00e1c3a1  488901                  MOV qword ptr [RCX],RAX
00e1c3a4  833d35d2470100          CMP dword ptr [0x022995e0],0x0
00e1c3ab  7410                    JZ 0x00e1c3bd
00e1c3ad  e80e7965ff              CALL 0x00473cc0
00e1c3b2  49891b                  MOV qword ptr [R11],RBX
00e1c3b5  488b4108                MOV RAX,qword ptr [RCX + 0x8]
00e1c3b9  49894308                MOV qword ptr [R11 + 0x8],RAX
00e1c3bd  48895908                MOV qword ptr [RCX + 0x8],RBX
00e1c3c1  440f11bc2430090000      MOVUPS xmmword ptr [RSP + 0x930],XMM15
00e1c3ca  440f11bc2440090000      MOVUPS xmmword ptr [RSP + 0x940],XMM15
00e1c3d3  440f11bc2450090000      MOVUPS xmmword ptr [RSP + 0x950],XMM15
00e1c3dc  488dbc24d80d0000        LEA RDI,[RSP + 0xdd8]
00e1c3e4  488d7fd0                LEA RDI,[RDI + -0x30]
00e1c3e8  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1c3ed  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1c3f2  e8547f65ff              CALL 0x0047434b
00e1c3f7  488b6d00                MOV RBP,qword ptr [RBP]
00e1c3fb  488d8424d80d0000        LEA RAX,[RSP + 0xdd8]
00e1c403  4889842440090000        MOV qword ptr [RSP + 0x940],RAX
00e1c40b  e8f0e163ff              CALL 0x0045a600
00e1c410  8984243c090000          MOV dword ptr [RSP + 0x93c],EAX
00e1c417  440f11bc2400090000      MOVUPS xmmword ptr [RSP + 0x900],XMM15
00e1c420  440f11bc2410090000      MOVUPS xmmword ptr [RSP + 0x910],XMM15
00e1c429  440f11bc2420090000      MOVUPS xmmword ptr [RSP + 0x920],XMM15
00e1c432  488dbc24c80c0000        LEA RDI,[RSP + 0xcc8]
00e1c43a  488d7fd0                LEA RDI,[RDI + -0x30]
00e1c43e  6690                    NOP
00e1c440  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1c445  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1c44a  e8fc7e65ff              CALL 0x0047434b
00e1c44f  488b6d00                MOV RBP,qword ptr [RBP]
00e1c453  488d8424c80c0000        LEA RAX,[RSP + 0xcc8]
00e1c45b  4889842410090000        MOV qword ptr [RSP + 0x910],RAX
00e1c463  e898e163ff              CALL 0x0045a600
00e1c468  8984240c090000          MOV dword ptr [RSP + 0x90c],EAX
00e1c46f  440f11bc24d0080000      MOVUPS xmmword ptr [RSP + 0x8d0],XMM15
00e1c478  440f11bc24e0080000      MOVUPS xmmword ptr [RSP + 0x8e0],XMM15
00e1c481  440f11bc24f0080000      MOVUPS xmmword ptr [RSP + 0x8f0],XMM15
00e1c48a  488dbc24b80b0000        LEA RDI,[RSP + 0xbb8]
00e1c492  488d7fd0                LEA RDI,[RDI + -0x30]
00e1c496  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1c49f  90                      NOP
00e1c4a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1c4a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1c4aa  e89c7e65ff              CALL 0x0047434b
00e1c4af  488b6d00                MOV RBP,qword ptr [RBP]
00e1c4b3  488d8424b80b0000        LEA RAX,[RSP + 0xbb8]
00e1c4bb  48898424e0080000        MOV qword ptr [RSP + 0x8e0],RAX
00e1c4c3  e838e163ff              CALL 0x0045a600
00e1c4c8  898424dc080000          MOV dword ptr [RSP + 0x8dc],EAX
00e1c4cf  488b8424c8080000        MOV RAX,qword ptr [RSP + 0x8c8]
00e1c4d7  48833800                CMP qword ptr [RAX],0x0
00e1c4db  741a                    JZ 0x00e1c4f7
00e1c4dd  488d8c2430090000        LEA RCX,[RSP + 0x930]
00e1c4e5  488d942400090000        LEA RDX,[RSP + 0x900]
00e1c4ed  488d9c24d0080000        LEA RBX,[RSP + 0x8d0]
00e1c4f5  eb18                    JMP 0x00e1c50f
00e1c4f7  488b8c24600f0000        MOV RCX,qword ptr [RSP + 0xf60]
00e1c4ff  488b9424680f0000        MOV RDX,qword ptr [RSP + 0xf68]
00e1c507  488b9c24700f0000        MOV RBX,qword ptr [RSP + 0xf70]
00e1c50f  48898c24b8060000        MOV qword ptr [RSP + 0x6b8],RCX
00e1c517  48899c2468060000        MOV qword ptr [RSP + 0x668],RBX
00e1c51f  48899424a0060000        MOV qword ptr [RSP + 0x6a0],RDX
00e1c527  488d0592df1100          LEA RAX,[0xf3a4c0]
00e1c52e  e84d5e5fff              CALL 0x00412380
00e1c533  48898424c0080000        MOV qword ptr [RSP + 0x8c0],RAX
00e1c53b  48c70000000000          MOV qword ptr [RAX],0x0
00e1c542  488d0577df1100          LEA RAX,[0xf3a4c0]
00e1c549  e8325e5fff              CALL 0x00412380
00e1c54e  48898424b8080000        MOV qword ptr [RSP + 0x8b8],RAX
00e1c556  48c70000000000          MOV qword ptr [RAX],0x0
00e1c55d  488dbc24580b0000        LEA RDI,[RSP + 0xb58]
00e1c565  488d7fe0                LEA RDI,[RDI + -0x20]
00e1c569  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1c56e  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1c573  e8137e65ff              CALL 0x0047438b
00e1c578  488b6d00                MOV RBP,qword ptr [RBP]
00e1c57c  488b9c24b8060000        MOV RBX,qword ptr [RSP + 0x6b8]
00e1c584  488d8c24580b0000        LEA RCX,[RSP + 0xb58]
00e1c58c  488d05cdfc1600          LEA RAX,[0xf8c260]
00e1c593  e8287c5fff              CALL 0x004141c0
00e1c598  31c0                    XOR EAX,EAX
00e1c59a  31c9                    XOR ECX,ECX
00e1c59c  31d2                    XOR EDX,EDX
00e1c59e  6690                    NOP
00e1c5a0  e902010000              JMP 0x00e1c6a7
00e1c5a5  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00e1c5a9  4889f0                  MOV RAX,RSI
00e1c5ac  ffd1                    CALL RCX
00e1c5ae  4889842490080000        MOV qword ptr [RSP + 0x890],RAX
00e1c5b6  48899c24b0050000        MOV qword ptr [RSP + 0x5b0],RBX
00e1c5be  488d055bfd1200          LEA RAX,[0xf4c320]
00e1c5c5  e8b65d5fff              CALL 0x00412380
00e1c5ca  4889842418070000        MOV qword ptr [RSP + 0x718],RAX
00e1c5d2  488d0de7de1100          LEA RCX,[0xf3a4c0]
00e1c5d9  488908                  MOV qword ptr [RAX],RCX
00e1c5dc  488d151d54cd00          LEA RDX,[0x1af1a00]
00e1c5e3  48895008                MOV qword ptr [RAX + 0x8],RDX
00e1c5e7  488b9c24b0050000        MOV RBX,qword ptr [RSP + 0x5b0]
00e1c5ef  488b842490080000        MOV RAX,qword ptr [RSP + 0x890]
00e1c5f7  e824375fff              CALL 0x0040fd20
00e1c5fc  488d0dbdde1100          LEA RCX,[0xf3a4c0]
00e1c603  488b942418070000        MOV RDX,qword ptr [RSP + 0x718]
00e1c60b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e1c60f  833dcacf470100          CMP dword ptr [0x022995e0],0x0
00e1c616  7410                    JZ 0x00e1c628
00e1c618  e8a37665ff              CALL 0x00473cc0
00e1c61d  498903                  MOV qword ptr [R11],RAX
00e1c620  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e1c624  4d894308                MOV qword ptr [R11 + 0x8],R8
00e1c628  48894218                MOV qword ptr [RDX + 0x18],RAX
00e1c62c  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1c634  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1c63c  4889d1                  MOV RCX,RDX
00e1c63f  bf02000000              MOV EDI,0x2
00e1c644  4889fe                  MOV RSI,RDI
00e1c647  e854f8efff              CALL 0x00d1bea0
00e1c64c  31c0                    XOR EAX,EAX
00e1c64e  31db                    XOR EBX,EBX
00e1c650  4881c420180000          ADD RSP,0x1820
00e1c657  5d                      POP RBP
00e1c658  c3                      RET
00e1c659  48899c24a8060000        MOV qword ptr [RSP + 0x6a8],RBX
00e1c661  48898424c8020000        MOV qword ptr [RSP + 0x2c8],RAX
00e1c669  0f9dc1                  SETGE CL
00e1c66c  888c2401020000          MOV byte ptr [RSP + 0x201],CL
00e1c673  488d8424580b0000        LEA RAX,[RSP + 0xb58]
00e1c67b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1c680  e8db7d5fff              CALL 0x00414460
00e1c685  0fb6842403020000        MOVZX EAX,byte ptr [RSP + 0x203]
00e1c68d  0fb68c2401020000        MOVZX ECX,byte ptr [RSP + 0x201]
00e1c695  09c8                    OR EAX,ECX
00e1c697  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e1c69f  488b9424a8060000        MOV RDX,qword ptr [RSP + 0x6a8]
00e1c6a7  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e1c6af  48899424a8060000        MOV qword ptr [RSP + 0x6a8],RDX
00e1c6b7  88842403020000          MOV byte ptr [RSP + 0x203],AL
00e1c6be  488bb424580b0000        MOV RSI,qword ptr [RSP + 0xb58]
00e1c6c6  4885f6                  TEST RSI,RSI
00e1c6c9  0f84d0000000            JZ 0x00e1c79f
00e1c6cf  488b0e                  MOV RCX,qword ptr [RSI]
00e1c6d2  488b7e08                MOV RDI,qword ptr [RSI + 0x8]
00e1c6d6  488b9424600b0000        MOV RDX,qword ptr [RSP + 0xb60]
00e1c6de  488b32                  MOV RSI,qword ptr [RDX]
00e1c6e1  4889b42490080000        MOV qword ptr [RSP + 0x890],RSI
00e1c6e9  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1c6ed  48899424b0050000        MOV qword ptr [RSP + 0x5b0],RDX
00e1c6f5  488b8424f8060000        MOV RAX,qword ptr [RSP + 0x6f8]
00e1c6fd  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e1c705  e8f68a6fff              CALL 0x00515200
00e1c70a  4885c0                  TEST RAX,RAX
00e1c70d  7c7b                    JL 0x00e1c78a
00e1c70f  488b8c24c0080000        MOV RCX,qword ptr [RSP + 0x8c0]
00e1c717  48c7410809000000        MOV qword ptr [RCX + 0x8],0x9
00e1c71f  833dbace470100          CMP dword ptr [0x022995e0],0x0
00e1c726  740b                    JZ 0x00e1c733
00e1c728  488b11                  MOV RDX,qword ptr [RCX]
00e1c72b  e8707565ff              CALL 0x00473ca0
00e1c730  498913                  MOV qword ptr [R11],RDX
00e1c733  488d15dfa82d00          LEA RDX,[0x10f7019]
00e1c73a  488911                  MOV qword ptr [RCX],RDX
00e1c73d  488b9424b8080000        MOV RDX,qword ptr [RSP + 0x8b8]
00e1c745  48c7420810000000        MOV qword ptr [RDX + 0x8],0x10
00e1c74d  833d8cce470100          CMP dword ptr [0x022995e0],0x0
00e1c754  7505                    JNZ 0x00e1c75b
00e1c756  4885c0                  TEST RAX,RAX
00e1c759  eb10                    JMP 0x00e1c76b
00e1c75b  488b1a                  MOV RBX,qword ptr [RDX]
00e1c75e  6690                    NOP
00e1c760  e83b7565ff              CALL 0x00473ca0
00e1c765  49891b                  MOV qword ptr [R11],RBX
00e1c768  4885c0                  TEST RAX,RAX
00e1c76b  488d1d36202e00          LEA RBX,[0x10fe7a8]
00e1c772  48891a                  MOV qword ptr [RDX],RBX
00e1c775  488b8424b0050000        MOV RAX,qword ptr [RSP + 0x5b0]
00e1c77d  488b9c2490080000        MOV RBX,qword ptr [RSP + 0x890]
00e1c785  e9cffeffff              JMP 0x00e1c659
00e1c78a  488b8424c8020000        MOV RAX,qword ptr [RSP + 0x2c8]
00e1c792  488b9c24a8060000        MOV RBX,qword ptr [RSP + 0x6a8]
00e1c79a  e9bafeffff              JMP 0x00e1c659
00e1c79f  488dbc24580b0000        LEA RDI,[RSP + 0xb58]
00e1c7a7  488d7fe0                LEA RDI,[RDI + -0x20]
00e1c7ab  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1c7b0  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1c7b5  e8d17b65ff              CALL 0x0047438b
00e1c7ba  488b6d00                MOV RBP,qword ptr [RBP]
00e1c7be  488d059bfa1600          LEA RAX,[0xf8c260]
00e1c7c5  488b9c24a0060000        MOV RBX,qword ptr [RSP + 0x6a0]
00e1c7cd  488d8c24580b0000        LEA RCX,[RSP + 0xb58]
00e1c7d5  e8e6795fff              CALL 0x004141c0
00e1c7da  31c0                    XOR EAX,EAX
00e1c7dc  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e1c7e4  488b9424a8060000        MOV RDX,qword ptr [RSP + 0x6a8]
00e1c7ec  eb49                    JMP 0x00e1c837
00e1c7ee  48898424c8020000        MOV qword ptr [RSP + 0x2c8],RAX
00e1c7f6  48899c24a8060000        MOV qword ptr [RSP + 0x6a8],RBX
00e1c7fe  0f9dc1                  SETGE CL
00e1c801  888c2400020000          MOV byte ptr [RSP + 0x200],CL
00e1c808  488d8424580b0000        LEA RAX,[RSP + 0xb58]
00e1c810  e84b7c5fff              CALL 0x00414460
00e1c815  0fb6842402020000        MOVZX EAX,byte ptr [RSP + 0x202]
00e1c81d  0fb68c2400020000        MOVZX ECX,byte ptr [RSP + 0x200]
00e1c825  09c8                    OR EAX,ECX
00e1c827  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e1c82f  488b9424a8060000        MOV RDX,qword ptr [RSP + 0x6a8]
00e1c837  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e1c83f  48899424a8060000        MOV qword ptr [RSP + 0x6a8],RDX
00e1c847  88842402020000          MOV byte ptr [RSP + 0x202],AL
00e1c84e  488bb424580b0000        MOV RSI,qword ptr [RSP + 0xb58]
00e1c856  4885f6                  TEST RSI,RSI
00e1c859  0f84d3000000            JZ 0x00e1c932
00e1c85f  488b0e                  MOV RCX,qword ptr [RSI]
00e1c862  488b7e08                MOV RDI,qword ptr [RSI + 0x8]
00e1c866  488b9424600b0000        MOV RDX,qword ptr [RSP + 0xb60]
00e1c86e  488b32                  MOV RSI,qword ptr [RDX]
00e1c871  4889b42490080000        MOV qword ptr [RSP + 0x890],RSI
00e1c879  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1c87d  48899424b0050000        MOV qword ptr [RSP + 0x5b0],RDX
00e1c885  488b8424f8060000        MOV RAX,qword ptr [RSP + 0x6f8]
00e1c88d  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e1c895  e866896fff              CALL 0x00515200
00e1c89a  4885c0                  TEST RAX,RAX
00e1c89d  7c7e                    JL 0x00e1c91d
00e1c89f  488b8c24c0080000        MOV RCX,qword ptr [RSP + 0x8c0]
00e1c8a7  48c7410809000000        MOV qword ptr [RCX + 0x8],0x9
00e1c8af  833d2acd470100          CMP dword ptr [0x022995e0],0x0
00e1c8b6  7410                    JZ 0x00e1c8c8
00e1c8b8  488b11                  MOV RDX,qword ptr [RCX]
00e1c8bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1c8c0  e8db7365ff              CALL 0x00473ca0
00e1c8c5  498913                  MOV qword ptr [R11],RDX
00e1c8c8  488d1553a72d00          LEA RDX,[0x10f7022]
00e1c8cf  488911                  MOV qword ptr [RCX],RDX
00e1c8d2  488b9424b8080000        MOV RDX,qword ptr [RSP + 0x8b8]
00e1c8da  48c7420810000000        MOV qword ptr [RDX + 0x8],0x10
00e1c8e2  833df7cc470100          CMP dword ptr [0x022995e0],0x0
00e1c8e9  7505                    JNZ 0x00e1c8f0
00e1c8eb  4885c0                  TEST RAX,RAX
00e1c8ee  eb0e                    JMP 0x00e1c8fe
00e1c8f0  488b1a                  MOV RBX,qword ptr [RDX]
00e1c8f3  e8a87365ff              CALL 0x00473ca0
00e1c8f8  49891b                  MOV qword ptr [R11],RBX
00e1c8fb  4885c0                  TEST RAX,RAX
00e1c8fe  488d1db31e2e00          LEA RBX,[0x10fe7b8]
00e1c905  48891a                  MOV qword ptr [RDX],RBX
00e1c908  488b8424b0050000        MOV RAX,qword ptr [RSP + 0x5b0]
00e1c910  488b9c2490080000        MOV RBX,qword ptr [RSP + 0x890]
00e1c918  e9d1feffff              JMP 0x00e1c7ee
00e1c91d  488b8424c8020000        MOV RAX,qword ptr [RSP + 0x2c8]
00e1c925  488b9c24a8060000        MOV RBX,qword ptr [RSP + 0x6a8]
00e1c92d  e9bcfeffff              JMP 0x00e1c7ee
00e1c932  488dbc24580b0000        LEA RDI,[RSP + 0xb58]
00e1c93a  488d7fe0                LEA RDI,[RDI + -0x20]
00e1c93e  6690                    NOP
00e1c940  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1c945  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1c94a  e83c7a65ff              CALL 0x0047438b
00e1c94f  488b6d00                MOV RBP,qword ptr [RBP]
00e1c953  488d0506f91600          LEA RAX,[0xf8c260]
00e1c95a  488b9c2468060000        MOV RBX,qword ptr [RSP + 0x668]
00e1c962  488d8c24580b0000        LEA RCX,[RSP + 0xb58]
00e1c96a  e851785fff              CALL 0x004141c0
00e1c96f  eb0d                    JMP 0x00e1c97e
00e1c971  488d8424580b0000        LEA RAX,[RSP + 0xb58]
00e1c979  e8e27a5fff              CALL 0x00414460
00e1c97e  488b9424580b0000        MOV RDX,qword ptr [RSP + 0xb58]
00e1c986  4885d2                  TEST RDX,RDX
00e1c989  0f84a4010000            JZ 0x00e1cb33
00e1c98f  488b0a                  MOV RCX,qword ptr [RDX]
00e1c992  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e1c996  488b9424600b0000        MOV RDX,qword ptr [RSP + 0xb60]
00e1c99e  488b32                  MOV RSI,qword ptr [RDX]
00e1c9a1  4889b42420060000        MOV qword ptr [RSP + 0x620],RSI
00e1c9a9  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1c9ad  4889942460020000        MOV qword ptr [RSP + 0x260],RDX
00e1c9b5  488b8424f8060000        MOV RAX,qword ptr [RSP + 0x6f8]
00e1c9bd  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e1c9c5  e836886fff              CALL 0x00515200
00e1c9ca  4885c0                  TEST RAX,RAX
00e1c9cd  7ca2                    JL 0x00e1c971
00e1c9cf  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1c9d7  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1c9df  488d0d0ae52d00          LEA RCX,[0x10faef0]
00e1c9e6  bf0d000000              MOV EDI,0xd
00e1c9eb  e890c6ffff              CALL 0x00e19080
00e1c9f0  4885db                  TEST RBX,RBX
00e1c9f3  0f8578ffffff            JNZ 0x00e1c971
00e1c9f9  488d0500482400          LEA RAX,[0x1061200]
00e1ca00  e87b595fff              CALL 0x00412380
00e1ca05  488d0d54050000          LEA RCX,[0xe1cf60]
00e1ca0c  488908                  MOV qword ptr [RAX],RCX
00e1ca0f  833dcacb470100          CMP dword ptr [0x022995e0],0x0
00e1ca16  750a                    JNZ 0x00e1ca22
00e1ca18  488b942430180000        MOV RDX,qword ptr [RSP + 0x1830]
00e1ca20  eb10                    JMP 0x00e1ca32
00e1ca22  e8797265ff              CALL 0x00473ca0
00e1ca27  488b942430180000        MOV RDX,qword ptr [RSP + 0x1830]
00e1ca2f  498913                  MOV qword ptr [R11],RDX
00e1ca32  48895008                MOV qword ptr [RAX + 0x8],RDX
00e1ca36  488b9c24a0080000        MOV RBX,qword ptr [RSP + 0x8a0]
00e1ca3e  48895810                MOV qword ptr [RAX + 0x10],RBX
00e1ca42  833d97cb470100          CMP dword ptr [0x022995e0],0x0
00e1ca49  7522                    JNZ 0x00e1ca6d
00e1ca4b  488bb42440180000        MOV RSI,qword ptr [RSP + 0x1840]
00e1ca53  488bbc24c0080000        MOV RDI,qword ptr [RSP + 0x8c0]
00e1ca5b  4c8b8424b8080000        MOV R8,qword ptr [RSP + 0x8b8]
00e1ca63  4c8b8c24c8080000        MOV R9,qword ptr [RSP + 0x8c8]
00e1ca6b  eb34                    JMP 0x00e1caa1
00e1ca6d  e88e7265ff              CALL 0x00473d00
00e1ca72  488bb42440180000        MOV RSI,qword ptr [RSP + 0x1840]
00e1ca7a  498933                  MOV qword ptr [R11],RSI
00e1ca7d  488bbc24c0080000        MOV RDI,qword ptr [RSP + 0x8c0]
00e1ca85  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e1ca89  4c8b8424b8080000        MOV R8,qword ptr [RSP + 0x8b8]
00e1ca91  4d894310                MOV qword ptr [R11 + 0x10],R8
00e1ca95  4c8b8c24c8080000        MOV R9,qword ptr [RSP + 0x8c8]
00e1ca9d  4d894b18                MOV qword ptr [R11 + 0x18],R9
00e1caa1  4889842410070000        MOV qword ptr [RSP + 0x710],RAX
00e1caa9  48897018                MOV qword ptr [RAX + 0x18],RSI
00e1caad  48897820                MOV qword ptr [RAX + 0x20],RDI
00e1cab1  4c894028                MOV qword ptr [RAX + 0x28],R8
00e1cab5  4c894830                MOV qword ptr [RAX + 0x30],R9
00e1cab9  488d05c0681e00          LEA RAX,[0x1003380]
00e1cac0  e8bb585fff              CALL 0x00412380
00e1cac5  488d0d34040000          LEA RCX,[0xe1cf00]
00e1cacc  488908                  MOV qword ptr [RAX],RCX
00e1cacf  833d0acb470100          CMP dword ptr [0x022995e0],0x0
00e1cad6  750a                    JNZ 0x00e1cae2
00e1cad8  488b942410070000        MOV RDX,qword ptr [RSP + 0x710]
00e1cae0  eb10                    JMP 0x00e1caf2
00e1cae2  e8b97165ff              CALL 0x00473ca0
00e1cae7  488b942410070000        MOV RDX,qword ptr [RSP + 0x710]
00e1caef  498913                  MOV qword ptr [R11],RDX
00e1caf2  48895008                MOV qword ptr [RAX + 0x8],RDX
00e1caf6  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e1cafe  48895018                MOV qword ptr [RAX + 0x18],RDX
00e1cb02  833dd7ca470100          CMP dword ptr [0x022995e0],0x0
00e1cb09  750a                    JNZ 0x00e1cb15
00e1cb0b  488b942420060000        MOV RDX,qword ptr [RSP + 0x620]
00e1cb13  eb10                    JMP 0x00e1cb25
00e1cb15  e8867165ff              CALL 0x00473ca0
00e1cb1a  488b942420060000        MOV RDX,qword ptr [RSP + 0x620]
00e1cb22  498913                  MOV qword ptr [R11],RDX
00e1cb25  48895010                MOV qword ptr [RAX + 0x10],RDX
00e1cb29  e812ba62ff              CALL 0x00448540
00e1cb2e  e93efeffff              JMP 0x00e1c971
00e1cb33  0fb68c2403020000        MOVZX ECX,byte ptr [RSP + 0x203]
00e1cb3b  84c9                    TEST CL,CL
00e1cb3d  7510                    JNZ 0x00e1cb4f
00e1cb3f  0fb6942402020000        MOVZX EDX,byte ptr [RSP + 0x202]
00e1cb47  84d2                    TEST DL,DL
00e1cb49  0f842f020000            JZ 0x00e1cd7e
00e1cb4f  488b8c24a0080000        MOV RCX,qword ptr [RSP + 0x8a0]
00e1cb57  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e1cb5e  488b842440180000        MOV RAX,qword ptr [RSP + 0x1840]
00e1cb66  ffd2                    CALL RDX
00e1cb68  488b88e8000000          MOV RCX,qword ptr [RAX + 0xe8]
00e1cb6f  4885c9                  TEST RCX,RCX
00e1cb72  7409                    JZ 0x00e1cb7d
00e1cb74  488b90f0000000          MOV RDX,qword ptr [RAX + 0xf0]
00e1cb7b  eb0e                    JMP 0x00e1cb8b
00e1cb7d  488d0d2c3cce00          LEA RCX,[0x1b007b0]
00e1cb84  488d1535c24701          LEA RDX,[0x2298dc0]
00e1cb8b  4889942418060000        MOV qword ptr [RSP + 0x618],RDX
00e1cb93  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00e1cb9b  31c0                    XOR EAX,EAX
00e1cb9d  488b9c2470060000        MOV RBX,qword ptr [RSP + 0x670]
00e1cba5  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00e1cbad  e84ecc63ff              CALL 0x00459800
00e1cbb2  488b942430180000        MOV RDX,qword ptr [RSP + 0x1830]
00e1cbba  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e1cbbe  488b7a50                MOV RDI,qword ptr [RDX + 0x50]
00e1cbc2  4c8b8424b8080000        MOV R8,qword ptr [RSP + 0x8b8]
00e1cbca  4d8b10                  MOV R10,qword ptr [R8]
00e1cbcd  4d8b5808                MOV R11,qword ptr [R8 + 0x8]
00e1cbd1  488b7618                MOV RSI,qword ptr [RSI + 0x18]
00e1cbd5  488b8c2418060000        MOV RCX,qword ptr [RSP + 0x618]
00e1cbdd  4989c0                  MOV R8,RAX
00e1cbe0  4989d9                  MOV R9,RBX
00e1cbe3  4889f8                  MOV RAX,RDI
00e1cbe6  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e1cbee  488bbc24a8060000        MOV RDI,qword ptr [RSP + 0x6a8]
00e1cbf6  4989f4                  MOV R12,RSI
00e1cbf9  488bb424c8020000        MOV RSI,qword ptr [RSP + 0x2c8]
00e1cc01  41ffd4                  CALL R12
00e1cc04  488b9424c8080000        MOV RDX,qword ptr [RSP + 0x8c8]
00e1cc0c  488902                  MOV qword ptr [RDX],RAX
00e1cc0f  833dcac9470100          CMP dword ptr [0x022995e0],0x0
00e1cc16  7410                    JZ 0x00e1cc28
00e1cc18  e8a37065ff              CALL 0x00473cc0
00e1cc1d  49891b                  MOV qword ptr [R11],RBX
00e1cc20  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e1cc24  4d894308                MOV qword ptr [R11 + 0x8],R8
00e1cc28  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e1cc2c  4c8b02                  MOV R8,qword ptr [RDX]
00e1cc2f  4d85c0                  TEST R8,R8
00e1cc32  7511                    JNZ 0x00e1cc45
00e1cc34  440fb6842403020000      MOVZX R8D,byte ptr [RSP + 0x203]
00e1cc3d  4584c0                  TEST R8B,R8B
00e1cc40  e9f4000000              JMP 0x00e1cd39
00e1cc45  498b4818                MOV RCX,qword ptr [R8 + 0x18]
00e1cc49  4889d8                  MOV RAX,RBX
00e1cc4c  ffd1                    CALL RCX
00e1cc4e  488d0d33122e00          LEA RCX,[0x10fde88]
00e1cc55  bf10000000              MOV EDI,0x10
00e1cc5a  e8a1856fff              CALL 0x00515200
00e1cc5f  90                      NOP
00e1cc60  4885c0                  TEST RAX,RAX
00e1cc63  7c0f                    JL 0x00e1cc74
00e1cc65  0fb6942403020000        MOVZX EDX,byte ptr [RSP + 0x203]
00e1cc6d  84d2                    TEST DL,DL
00e1cc6f  e9bd000000              JMP 0x00e1cd31
00e1cc74  488b8c24c8080000        MOV RCX,qword ptr [RSP + 0x8c8]
00e1cc7c  488b11                  MOV RDX,qword ptr [RCX]
00e1cc7f  488b4108                MOV RAX,qword ptr [RCX + 0x8]
00e1cc83  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e1cc87  ffd2                    CALL RDX
00e1cc89  4889842490080000        MOV qword ptr [RSP + 0x890],RAX
00e1cc91  48899c24b0050000        MOV qword ptr [RSP + 0x5b0],RBX
00e1cc99  488d0580f61200          LEA RAX,[0xf4c320]
00e1cca0  e8db565fff              CALL 0x00412380
00e1cca5  4889842408070000        MOV qword ptr [RSP + 0x708],RAX
00e1ccad  488d0d0cd81100          LEA RCX,[0xf3a4c0]
00e1ccb4  488908                  MOV qword ptr [RAX],RCX
00e1ccb7  488d155273cd00          LEA RDX,[0x1af4010]
00e1ccbe  48895008                MOV qword ptr [RAX + 0x8],RDX
00e1ccc2  488b9c24b0050000        MOV RBX,qword ptr [RSP + 0x5b0]
00e1ccca  488b842490080000        MOV RAX,qword ptr [RSP + 0x890]
00e1ccd2  e849305fff              CALL 0x0040fd20
00e1ccd7  488d0de2d71100          LEA RCX,[0xf3a4c0]
00e1ccde  488b942408070000        MOV RDX,qword ptr [RSP + 0x708]
00e1cce6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e1ccea  833defc8470100          CMP dword ptr [0x022995e0],0x0
00e1ccf1  7410                    JZ 0x00e1cd03
00e1ccf3  e8c86f65ff              CALL 0x00473cc0
00e1ccf8  498903                  MOV qword ptr [R11],RAX
00e1ccfb  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e1ccff  4d894308                MOV qword ptr [R11 + 0x8],R8
00e1cd03  48894218                MOV qword ptr [RDX + 0x18],RAX
00e1cd07  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1cd0f  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1cd17  4889d1                  MOV RCX,RDX
00e1cd1a  bf02000000              MOV EDI,0x2
00e1cd1f  4889fe                  MOV RSI,RDI
00e1cd22  e879f1efff              CALL 0x00d1bea0
00e1cd27  0fb6942403020000        MOVZX EDX,byte ptr [RSP + 0x203]
00e1cd2f  84d2                    TEST DL,DL
00e1cd31  488b9424c8080000        MOV RDX,qword ptr [RSP + 0x8c8]
00e1cd39  7443                    JZ 0x00e1cd7e
00e1cd3b  488b942430180000        MOV RDX,qword ptr [RSP + 0x1830]
00e1cd43  4c8b82b8000000          MOV R8,qword ptr [RDX + 0xb8]
00e1cd4a  488b82c0000000          MOV RAX,qword ptr [RDX + 0xc0]
00e1cd51  488b9424c0080000        MOV RDX,qword ptr [RSP + 0x8c0]
00e1cd59  488b3a                  MOV RDI,qword ptr [RDX]
00e1cd5c  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e1cd60  498b5018                MOV RDX,qword ptr [R8 + 0x18]
00e1cd64  488b9c24a0080000        MOV RBX,qword ptr [RSP + 0x8a0]
00e1cd6c  488b8c2440180000        MOV RCX,qword ptr [RSP + 0x1840]
00e1cd74  ffd2                    CALL RDX
00e1cd76  488b9424c8080000        MOV RDX,qword ptr [RSP + 0x8c8]
00e1cd7e  488d057baa2b00          LEA RAX,[0x10d7800]
00e1cd85  488d9c24e8120000        LEA RBX,[RSP + 0x12e8]
00e1cd8d  e82e2d5fff              CALL 0x0040fac0
00e1cd92  4889c3                  MOV RBX,RAX
00e1cd95  488d0564aa2b00          LEA RAX,[0x10d7800]
00e1cd9c  0f1f4000                NOP dword ptr [RAX]
00e1cda0  e8bb4e70ff              CALL 0x00521c60
00e1cda5  488b8c24c8080000        MOV RCX,qword ptr [RSP + 0x8c8]
00e1cdad  488939                  MOV qword ptr [RCX],RDI
00e1cdb0  833d29c8470100          CMP dword ptr [0x022995e0],0x0
00e1cdb7  7410                    JZ 0x00e1cdc9
00e1cdb9  e8026f65ff              CALL 0x00473cc0
00e1cdbe  498933                  MOV qword ptr [R11],RSI
00e1cdc1  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e1cdc5  49895308                MOV qword ptr [R11 + 0x8],RDX
00e1cdc9  48897108                MOV qword ptr [RCX + 0x8],RSI
00e1cdcd  488b11                  MOV RDX,qword ptr [RCX]
00e1cdd0  4885d2                  TEST RDX,RDX
00e1cdd3  0f84b9000000            JZ 0x00e1ce92
00e1cdd9  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e1cddd  4889f0                  MOV RAX,RSI
00e1cde0  ffd1                    CALL RCX
00e1cde2  4889842490080000        MOV qword ptr [RSP + 0x890],RAX
00e1cdea  48899c24b0050000        MOV qword ptr [RSP + 0x5b0],RBX
00e1cdf2  488d0527f51200          LEA RAX,[0xf4c320]
00e1cdf9  e882555fff              CALL 0x00412380
00e1cdfe  4889842400070000        MOV qword ptr [RSP + 0x700],RAX
00e1ce06  488d0db3d61100          LEA RCX,[0xf3a4c0]
00e1ce0d  488908                  MOV qword ptr [RAX],RCX
00e1ce10  488d15e94bcd00          LEA RDX,[0x1af1a00]
00e1ce17  48895008                MOV qword ptr [RAX + 0x8],RDX
00e1ce1b  488b9c24b0050000        MOV RBX,qword ptr [RSP + 0x5b0]
00e1ce23  488b842490080000        MOV RAX,qword ptr [RSP + 0x890]
00e1ce2b  e8f02e5fff              CALL 0x0040fd20
00e1ce30  488d0d89d61100          LEA RCX,[0xf3a4c0]
00e1ce37  488b942400070000        MOV RDX,qword ptr [RSP + 0x700]
00e1ce3f  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e1ce43  833d96c7470100          CMP dword ptr [0x022995e0],0x0
00e1ce4a  7410                    JZ 0x00e1ce5c
00e1ce4c  e86f6e65ff              CALL 0x00473cc0
00e1ce51  498903                  MOV qword ptr [R11],RAX
00e1ce54  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e1ce58  4d894308                MOV qword ptr [R11 + 0x8],R8
00e1ce5c  48894218                MOV qword ptr [RDX + 0x18],RAX
00e1ce60  488b8424a0080000        MOV RAX,qword ptr [RSP + 0x8a0]
00e1ce68  488b9c2440180000        MOV RBX,qword ptr [RSP + 0x1840]
00e1ce70  4889d1                  MOV RCX,RDX
00e1ce73  bf02000000              MOV EDI,0x2
00e1ce78  4889fe                  MOV RSI,RDI
00e1ce7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1ce80  e81bf0efff              CALL 0x00d1bea0
00e1ce85  31c0                    XOR EAX,EAX
00e1ce87  31db                    XOR EBX,EBX
00e1ce89  4881c420180000          ADD RSP,0x1820
00e1ce90  5d                      POP RBP
00e1ce91  c3                      RET
00e1ce92  b922000000              MOV ECX,0x22
00e1ce97  4889c7                  MOV RDI,RAX
00e1ce9a  4889de                  MOV RSI,RBX
00e1ce9d  31c0                    XOR EAX,EAX
00e1ce9f  488d1dea9d2f00          LEA RBX,[0x1116c90]
00e1cea6  e8d5c563ff              CALL 0x00459480
00e1ceab  4881c420180000          ADD RSP,0x1820
00e1ceb2  5d                      POP RBP
00e1ceb3  c3                      RET
00e1ceb4  e8e7e761ff              CALL 0x0043b6a0
00e1ceb9  e8e2e761ff              CALL 0x0043b6a0
00e1cebe  b802000000              MOV EAX,0x2
00e1cec3  4889d9                  MOV RCX,RBX
00e1cec6  e8557265ff              CALL 0x00474120
00e1cecc  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e1ced1  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e1ced6  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e1cedb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1cee0  e8fb4e65ff              CALL 0x00471de0
00e1cee5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e1ceea  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e1ceef  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e1cef4  e987c4ffff              JMP 0x00e19380
