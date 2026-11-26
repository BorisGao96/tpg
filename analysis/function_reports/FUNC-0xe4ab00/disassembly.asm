// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkApikeyLimitForAudioSpeech
// function_id: FUNC-0xe4ab00
// entry: 0xe4ab00  body_end(excl): 0xe4bb3a
// instructions: 692

00e4ab00  4c8da424d0fbffff        LEA R12,[RSP + -0x430]
00e4ab08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4ab0c  0f86d90f0000            JBE 0x00e4baeb
00e4ab12  55                      PUSH RBP
00e4ab13  4889e5                  MOV RBP,RSP
00e4ab16  4881eca8040000          SUB RSP,0x4a8
00e4ab1d  48898424b8040000        MOV qword ptr [RSP + 0x4b8],RAX
00e4ab25  48899c24c0040000        MOV qword ptr [RSP + 0x4c0],RBX
00e4ab2d  48898c24c8040000        MOV qword ptr [RSP + 0x4c8],RCX
00e4ab35  4889bc24d0040000        MOV qword ptr [RSP + 0x4d0],RDI
00e4ab3d  4889b424d8040000        MOV qword ptr [RSP + 0x4d8],RSI
00e4ab45  4c898c24e8040000        MOV qword ptr [RSP + 0x4e8],R9
00e4ab4d  4c898424e0040000        MOV qword ptr [RSP + 0x4e0],R8
00e4ab55  4889d8                  MOV RAX,RBX
00e4ab58  4889cb                  MOV RBX,RCX
00e4ab5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e4ab60  e8bbffecff              CALL 0x00d1ab20
00e4ab65  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e4ab6d  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00e4ab75  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e4ab7d  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e4ab85  e896e361ff              CALL 0x00468f20
00e4ab8a  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e4ab92  e809515cff              CALL 0x0040fca0
00e4ab97  488b8c24c0040000        MOV RCX,qword ptr [RSP + 0x4c0]
00e4ab9f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e4aba6  488d1d29032b00          LEA RBX,[0x10faed6]
00e4abad  488d3d8cfa0e00          LEA RDI,[0xf3a640]
00e4abb4  4889c6                  MOV RSI,RAX
00e4abb7  488b8424c8040000        MOV RAX,qword ptr [RSP + 0x4c8]
00e4abbf  b90d000000              MOV ECX,0xd
00e4abc4  ffd2                    CALL RDX
00e4abc6  440f11bc2420040000      MOVUPS xmmword ptr [RSP + 0x420],XMM15
00e4abcf  488dbc2428040000        LEA RDI,[RSP + 0x428]
00e4abd7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e4abe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e4abe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4abea  e8939762ff              CALL 0x00474382
00e4abef  488b6d00                MOV RBP,qword ptr [RBP]
00e4abf3  488b8c24b8040000        MOV RCX,qword ptr [RSP + 0x4b8]
00e4abfb  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e4abff  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e4ac03  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e4ac07  488b9c24c0040000        MOV RBX,qword ptr [RSP + 0x4c0]
00e4ac0f  488bbc24a0010000        MOV RDI,qword ptr [RSP + 0x1a0]
00e4ac17  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e4ac1f  488b8c24c8040000        MOV RCX,qword ptr [RSP + 0x4c8]
00e4ac27  ffd2                    CALL RDX
00e4ac29  488b1424                MOV RDX,qword ptr [RSP]
00e4ac2d  4889942420040000        MOV qword ptr [RSP + 0x420],RDX
00e4ac35  488dbc2428040000        LEA RDI,[RSP + 0x428]
00e4ac3d  488d742408              LEA RSI,[RSP + 0x8]
00e4ac42  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e4ac47  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4ac4c  e87f9a62ff              CALL 0x004746d0
00e4ac51  488b6d00                MOV RBP,qword ptr [RBP]
00e4ac55  488b942420040000        MOV RDX,qword ptr [RSP + 0x420]
00e4ac5d  4889942498030000        MOV qword ptr [RSP + 0x398],RDX
00e4ac65  488dbc24a0030000        LEA RDI,[RSP + 0x3a0]
00e4ac6d  488db42428040000        LEA RSI,[RSP + 0x428]
00e4ac75  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e4ac7e  6690                    NOP
00e4ac80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e4ac85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4ac8a  e8419a62ff              CALL 0x004746d0
00e4ac8f  488b6d00                MOV RBP,qword ptr [RBP]
00e4ac93  4885c0                  TEST RAX,RAX
00e4ac96  7527                    JNZ 0x00e4acbf
00e4ac98  488b9424c8030000        MOV RDX,qword ptr [RSP + 0x3c8]
00e4aca0  488bb424d0030000        MOV RSI,qword ptr [RSP + 0x3d0]
00e4aca8  4889b42450010000        MOV qword ptr [RSP + 0x150],RSI
00e4acb0  488bbc24d8040000        MOV RDI,qword ptr [RSP + 0x4d8]
00e4acb8  31c0                    XOR EAX,EAX
00e4acba  e9900d0000              JMP 0x00e4ba4f
00e4acbf  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e4acc7  48899c2498010000        MOV qword ptr [RSP + 0x198],RBX
00e4accf  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e4acd7  488b05d2764101          MOV RAX,qword ptr [0x022623b0]
00e4acde  f20f1005426bcb00        MOVSD XMM0,qword ptr [0x01b01828]
00e4ace6  488b1d436bcb00          MOV RBX,qword ptr [0x01b01830]
00e4aced  488b0d446bcb00          MOV RCX,qword ptr [0x01b01838]
00e4acf4  488b3d456bcb00          MOV RDI,qword ptr [0x01b01840]
00e4acfb  488b35466bcb00          MOV RSI,qword ptr [0x01b01848]
00e4ad02  4c8b05476bcb00          MOV R8,qword ptr [0x01b01850]
00e4ad09  4c8b0d486bcb00          MOV R9,qword ptr [0x01b01858]
00e4ad10  4c8b15496bcb00          MOV R10,qword ptr [0x01b01860]
00e4ad17  e824eceaff              CALL 0x00cf9940
00e4ad1c  488d05fd781f00          LEA RAX,[0x1042620]
00e4ad23  488d9c2498030000        LEA RBX,[RSP + 0x398]
00e4ad2b  e8904d5cff              CALL 0x0040fac0
00e4ad30  4889c3                  MOV RBX,RAX
00e4ad33  488d05e6781f00          LEA RAX,[0x1042620]
00e4ad3a  e8216f6dff              CALL 0x00521c60
00e4ad3f  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e4ad47  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e4ad4f  488b8424c0040000        MOV RAX,qword ptr [RSP + 0x4c0]
00e4ad57  488b9c24c8040000        MOV RBX,qword ptr [RSP + 0x4c8]
00e4ad5f  90                      NOP
00e4ad60  e8fb0bedff              CALL 0x00d1b960
00e4ad65  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e4ad6d  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e4ad75  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e4ad7e  6690                    NOP
00e4ad80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e4ad85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4ad8a  e8f39562ff              CALL 0x00474382
00e4ad8f  488b6d00                MOV RBP,qword ptr [RBP]
00e4ad93  488d1526f70e00          LEA RDX,[0xf3a4c0]
00e4ad9a  4889942418030000        MOV qword ptr [RSP + 0x318],RDX
00e4ada2  4c8d1db76bca00          LEA R11,[0x1af1960]
00e4ada9  4c899c2420030000        MOV qword ptr [RSP + 0x320],R11
00e4adb1  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00e4adb9  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e4adc1  31c0                    XOR EAX,EAX
00e4adc3  e838ea60ff              CALL 0x00459800
00e4adc8  e8534f5cff              CALL 0x0040fd20
00e4adcd  488d15ecf60e00          LEA RDX,[0xf3a4c0]
00e4add4  4889942428030000        MOV qword ptr [RSP + 0x328],RDX
00e4addc  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e4ade4  4889942438030000        MOV qword ptr [RSP + 0x338],RDX
00e4adec  4c8d1d7d6bca00          LEA R11,[0x1af1970]
00e4adf3  4c899c2440030000        MOV qword ptr [RSP + 0x340],R11
00e4adfb  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e4ae03  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e4ae0b  e8104f5cff              CALL 0x0040fd20
00e4ae10  488d15a9f60e00          LEA RDX,[0xf3a4c0]
00e4ae17  4889942448030000        MOV qword ptr [RSP + 0x348],RDX
00e4ae1f  4889842450030000        MOV qword ptr [RSP + 0x350],RAX
00e4ae27  4889942458030000        MOV qword ptr [RSP + 0x358],RDX
00e4ae2f  4c8d1d4a6bca00          LEA R11,[0x1af1980]
00e4ae36  4c899c2460030000        MOV qword ptr [RSP + 0x360],R11
00e4ae3e  4c8b9c2400010000        MOV R11,qword ptr [RSP + 0x100]
00e4ae46  4d85db                  TEST R11,R11
00e4ae49  7406                    JZ 0x00e4ae51
00e4ae4b  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e4ae4f  eb03                    JMP 0x00e4ae54
00e4ae51  4c89d8                  MOV RAX,R11
00e4ae54  4889842468030000        MOV qword ptr [RSP + 0x368],RAX
00e4ae5c  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e4ae64  48898c2470030000        MOV qword ptr [RSP + 0x370],RCX
00e4ae6c  4889942478030000        MOV qword ptr [RSP + 0x378],RDX
00e4ae74  488d0d156bca00          LEA RCX,[0x1af1990]
00e4ae7b  48898c2480030000        MOV qword ptr [RSP + 0x380],RCX
00e4ae83  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e4ae8b  e8104e5cff              CALL 0x0040fca0
00e4ae90  488d0da9f70e00          LEA RCX,[0xf3a640]
00e4ae97  48898c2488030000        MOV qword ptr [RSP + 0x388],RCX
00e4ae9f  4889842490030000        MOV qword ptr [RSP + 0x390],RAX
00e4aea7  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e4aeac  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e4aeb5  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00e4aebd  bb02000000              MOV EBX,0x2
00e4aec2  31c9                    XOR ECX,ECX
00e4aec4  31ff                    XOR EDI,EDI
00e4aec6  488db42418030000        LEA RSI,[RSP + 0x318]
00e4aece  41b808000000            MOV R8D,0x8
00e4aed4  4d89c1                  MOV R9,R8
00e4aed7  e8e4a9c8ff              CALL 0x00ad58c0
00e4aedc  b8e8030000              MOV EAX,0x3e8
00e4aee1  b9001bb700              MOV ECX,0xb71b00
00e4aee6  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e4aeee  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e4aef6  488b9c24c8040000        MOV RBX,qword ptr [RSP + 0x4c8]
00e4aefe  488b8424c0040000        MOV RAX,qword ptr [RSP + 0x4c0]
00e4af06  e855fbecff              CALL 0x00d1aa60
00e4af0b  bb0a000000              MOV EBX,0xa
00e4af10  e84b2264ff              CALL 0x0048d160
00e4af15  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e4af1d  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e4af25  e8d6d368ff              CALL 0x004d8300
00e4af2a  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e4af32  48899c24d8010000        MOV qword ptr [RSP + 0x1d8],RBX
00e4af3a  48898c24e0010000        MOV qword ptr [RSP + 0x1e0],RCX
00e4af42  488b8c24d0010000        MOV RCX,qword ptr [RSP + 0x1d0]
00e4af4a  480fbae13f              BT RCX,0x3f
00e4af4f  731a                    JNC 0x00e4af6b
00e4af51  4889ca                  MOV RDX,RCX
00e4af54  48d1e1                  SHL RCX,0x1
00e4af57  48c1e91f                SHR RCX,0x1f
00e4af5b  49bc807fb1d70d000000    MOV R12,0xdd7b17f80
00e4af65  4a8d1c21                LEA RBX,[RCX + R12*0x1]
00e4af69  eb03                    JMP 0x00e4af6e
00e4af6b  4889ca                  MOV RDX,RCX
00e4af6e  4c69e300ca9a3b          IMUL R12,RBX,0x3b9aca00
00e4af75  81e2ffffff3f            AND EDX,0x3fffffff
00e4af7b  4863d2                  MOVSXD RDX,EDX
00e4af7e  4c01e2                  ADD RDX,R12
00e4af81  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e4af89  49bc00001a3deb03b2a1    MOV R12,-0x5e4dfc14c2e60000
00e4af93  4d8d2c14                LEA R13,[R12 + RDX*0x1]
00e4af97  4c89ac24c0000000        MOV qword ptr [RSP + 0xc0],R13
00e4af9f  31c0                    XOR EAX,EAX
00e4afa1  488b9c24d0040000        MOV RBX,qword ptr [RSP + 0x4d0]
00e4afa9  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e4afb1  488d3d405fca00          LEA RDI,[0x1af0ef8]
00e4afb8  be01000000              MOV ESI,0x1
00e4afbd  4c8b842460010000        MOV R8,qword ptr [RSP + 0x160]
00e4afc5  4c8b8c24b8000000        MOV R9,qword ptr [RSP + 0xb8]
00e4afcd  4c8d15018d2a00          LEA R10,[0x10f3cd5]
00e4afd4  41bb07000000            MOV R11D,0x7
00e4afda  e801e660ff              CALL 0x004595e0
00e4afdf  488b9424b8040000        MOV RDX,qword ptr [RSP + 0x4b8]
00e4afe7  4c8b6208                MOV R12,qword ptr [RDX + 0x8]
00e4afeb  4c8b6a10                MOV R13,qword ptr [RDX + 0x10]
00e4afef  4d8b642448              MOV R12,qword ptr [R12 + 0x48]
00e4aff4  4889d9                  MOV RCX,RBX
00e4aff7  4889c3                  MOV RBX,RAX
00e4affa  4c89e8                  MOV RAX,R13
00e4affd  0f1f00                  NOP dword ptr [RAX]
00e4b000  41ffd4                  CALL R12
00e4b003  4885db                  TEST RBX,RBX
00e4b006  7524                    JNZ 0x00e4b02c
00e4b008  4c8b9424e0000000        MOV R10,qword ptr [RSP + 0xe0]
00e4b010  4c8b9c24c8000000        MOV R11,qword ptr [RSP + 0xc8]
00e4b018  4c89d6                  MOV RSI,R10
00e4b01b  4531c0                  XOR R8D,R8D
00e4b01e  31c0                    XOR EAX,EAX
00e4b020  31c9                    XOR ECX,ECX
00e4b022  31db                    XOR EBX,EBX
00e4b024  4d89d9                  MOV R9,R11
00e4b027  e98f010000              JMP 0x00e4b1bb
00e4b02c  90                      NOP
00e4b02d  488d0dc45eca00          LEA RCX,[0x1af0ef8]
00e4b034  bf01000000              MOV EDI,0x1
00e4b039  31f6                    XOR ESI,ESI
00e4b03b  49c7c0ffffffff          MOV R8,-0x1
00e4b042  e8f9666cff              CALL 0x00511740
00e4b047  4885db                  TEST RBX,RBX
00e4b04a  0f86ee090000            JBE 0x00e4ba3e
00e4b050  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e4b058  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e4b060  488b10                  MOV RDX,qword ptr [RAX]
00e4b063  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e4b067  b90a000000              MOV ECX,0xa
00e4b06c  bf40000000              MOV EDI,0x40
00e4b071  4889d0                  MOV RAX,RDX
00e4b074  e807d463ff              CALL 0x00488480
00e4b079  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e4b081  4883fa01                CMP RDX,0x1
00e4b085  0f86a6090000            JBE 0x00e4ba31
00e4b08b  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e4b093  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e4b09b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e4b09f  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e4b0a3  b90a000000              MOV ECX,0xa
00e4b0a8  bf40000000              MOV EDI,0x40
00e4b0ad  e8ced363ff              CALL 0x00488480
00e4b0b2  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e4b0ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e4b0c0  4883fa02                CMP RDX,0x2
00e4b0c4  0f865a090000            JBE 0x00e4ba24
00e4b0ca  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e4b0d2  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e4b0da  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e4b0de  488b5a28                MOV RBX,qword ptr [RDX + 0x28]
00e4b0e2  b90a000000              MOV ECX,0xa
00e4b0e7  bf40000000              MOV EDI,0x40
00e4b0ec  e88fd363ff              CALL 0x00488480
00e4b0f1  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e4b0f9  4829c2                  SUB RDX,RAX
00e4b0fc  48be00001a3deb03b2a1    MOV RSI,-0x5e4dfc14c2e60000
00e4b106  4801f2                  ADD RDX,RSI
00e4b109  0f57c0                  XORPS XMM0,XMM0
00e4b10c  f2480f2ac2              CVTSI2SD XMM0,RDX
00e4b111  f20f100d6f5dca00        MOVSD XMM1,qword ptr [0x01af0e88]
00e4b119  f20f5ec1                DIVSD XMM0,XMM1
00e4b11d  488bb424e0000000        MOV RSI,qword ptr [RSP + 0xe0]
00e4b125  0f57c9                  XORPS XMM1,XMM1
00e4b128  f2480f2ace              CVTSI2SD XMM1,RSI
00e4b12d  f20f59c8                MULSD XMM1,XMM0
00e4b131  f24c0f2cc1              CVTTSD2SI R8,XMM1
00e4b136  4d89c1                  MOV R9,R8
00e4b139  49c1f83f                SAR R8,0x3f
00e4b13d  4889c1                  MOV RCX,RAX
00e4b140  48b88988888888888888    MOV RAX,-0x7777777777777777
00e4b14a  4889d3                  MOV RBX,RDX
00e4b14d  49f7e9                  IMUL R9
00e4b150  4c01ca                  ADD RDX,R9
00e4b153  48c1fa05                SAR RDX,0x5
00e4b157  4c29c2                  SUB RDX,R8
00e4b15a  4c8b842418010000        MOV R8,qword ptr [RSP + 0x118]
00e4b162  4c01c2                  ADD RDX,R8
00e4b165  4c8b8c24c8000000        MOV R9,qword ptr [RSP + 0xc8]
00e4b16d  0f57c9                  XORPS XMM1,XMM1
00e4b170  f2490f2ac9              CVTSI2SD XMM1,R9
00e4b175  f20f59c8                MULSD XMM1,XMM0
00e4b179  f24c0f2cd1              CVTTSD2SI R10,XMM1
00e4b17e  48b88988888888888888    MOV RAX,-0x7777777777777777
00e4b188  4889d7                  MOV RDI,RDX
00e4b18b  49f7ea                  IMUL R10
00e4b18e  4c01d2                  ADD RDX,R10
00e4b191  48c1fa05                SAR RDX,0x5
00e4b195  49c1fa3f                SAR R10,0x3f
00e4b199  4c29d2                  SUB RDX,R10
00e4b19c  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e4b1a4  4801c2                  ADD RDX,RAX
00e4b1a7  4839fe                  CMP RSI,RDI
00e4b1aa  4989f2                  MOV R10,RSI
00e4b1ad  480f4ff7                CMOVG RSI,RDI
00e4b1b1  4939d1                  CMP R9,RDX
00e4b1b4  4d89cb                  MOV R11,R9
00e4b1b7  4c0f4fca                CMOVG R9,RDX
00e4b1bb  4889b424e8000000        MOV qword ptr [RSP + 0xe8],RSI
00e4b1c3  4c898c24d8000000        MOV qword ptr [RSP + 0xd8],R9
00e4b1cb  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00e4b1d3  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e4b1db  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e4b1e3  4c89842418010000        MOV qword ptr [RSP + 0x118],R8
00e4b1eb  4885f6                  TEST RSI,RSI
00e4b1ee  0f8ed3040000            JLE 0x00e4b6c7
00e4b1f4  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e4b1fc  0f1f4000                NOP dword ptr [RAX]
00e4b200  4c39ca                  CMP RDX,R9
00e4b203  0f8e5b030000            JLE 0x00e4b564
00e4b209  4885f6                  TEST RSI,RSI
00e4b20c  0f8eb5040000            JLE 0x00e4b6c7
00e4b212  488b0d97714101          MOV RCX,qword ptr [0x022623b0]
00e4b219  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e4b221  488b8424c0040000        MOV RAX,qword ptr [RSP + 0x4c0]
00e4b229  488b9c24c8040000        MOV RBX,qword ptr [RSP + 0x4c8]
00e4b231  e86afdecff              CALL 0x00d1afa0
00e4b236  440f11bc2428020000      MOVUPS xmmword ptr [RSP + 0x228],XMM15
00e4b23f  440f11bc2438020000      MOVUPS xmmword ptr [RSP + 0x238],XMM15
00e4b248  440f11bc2448020000      MOVUPS xmmword ptr [RSP + 0x248],XMM15
00e4b251  440f11bc2458020000      MOVUPS xmmword ptr [RSP + 0x258],XMM15
00e4b25a  f20f1005165cca00        MOVSD XMM0,qword ptr [0x01af0e78]
00e4b262  f20f11842428020000      MOVSD qword ptr [RSP + 0x228],XMM0
00e4b26b  488d0df2d52b00          LEA RCX,[0x1108864]
00e4b272  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e4b27a  48c784243802000018000000  MOV qword ptr [RSP + 0x238],0x18
00e4b286  b90a000000              MOV ECX,0xa
00e4b28b  4889c7                  MOV RDI,RAX
00e4b28e  4889de                  MOV RSI,RBX
00e4b291  31c0                    XOR EAX,EAX
00e4b293  488d1dcac92a00          LEA RBX,[0x10f7c64]
00e4b29a  e8e1e160ff              CALL 0x00459480
00e4b29f  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e4b2a7  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00e4b2af  4c8d059ce62900          LEA R8,[0x10e9952]
00e4b2b6  4c89842450020000        MOV qword ptr [RSP + 0x250],R8
00e4b2be  48c784245802000003000000  MOV qword ptr [RSP + 0x258],0x3
00e4b2ca  f20f10842428020000      MOVSD XMM0,qword ptr [RSP + 0x228]
00e4b2d3  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e4b2db  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e4b2e3  4c8b942460020000        MOV R10,qword ptr [RSP + 0x260]
00e4b2eb  4889c7                  MOV RDI,RAX
00e4b2ee  4889de                  MOV RSI,RBX
00e4b2f1  41b903000000            MOV R9D,0x3
00e4b2f7  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e4b2ff  4889cb                  MOV RBX,RCX
00e4b302  4889d1                  MOV RCX,RDX
00e4b305  e836e6eaff              CALL 0x00cf9940
00e4b30a  488b8424c0040000        MOV RAX,qword ptr [RSP + 0x4c0]
00e4b312  488b9c24c8040000        MOV RBX,qword ptr [RSP + 0x4c8]
00e4b31a  e84106edff              CALL 0x00d1b960
00e4b31f  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e4b327  488b9c24c8040000        MOV RBX,qword ptr [RSP + 0x4c8]
00e4b32f  488b8424c0040000        MOV RAX,qword ptr [RSP + 0x4c0]
00e4b337  e8c4a6efff              CALL 0x00d45a00
00e4b33c  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00e4b344  48899c2450010000        MOV qword ptr [RSP + 0x150],RBX
00e4b34c  488dbc24a8020000        LEA RDI,[RSP + 0x2a8]
00e4b354  488d7ff0                LEA RDI,[RDI + -0x10]
00e4b358  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e4b360  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e4b365  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4b36a  e8179062ff              CALL 0x00474386
00e4b36f  488b6d00                MOV RBP,qword ptr [RBP]
00e4b373  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e4b37b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e4b380  e81b495cff              CALL 0x0040fca0
00e4b385  488d0d74f30e00          LEA RCX,[0xf3a700]
00e4b38c  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00e4b394  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00e4b39c  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e4b3a4  e8f7485cff              CALL 0x0040fca0
00e4b3a9  488d0d50f30e00          LEA RCX,[0xf3a700]
00e4b3b0  48898c24b8020000        MOV qword ptr [RSP + 0x2b8],RCX
00e4b3b8  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00e4b3c0  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e4b3c8  e8d3485cff              CALL 0x0040fca0
00e4b3cd  488d0d2cf30e00          LEA RCX,[0xf3a700]
00e4b3d4  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e4b3dc  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00e4b3e4  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e4b3ec  e8af485cff              CALL 0x0040fca0
00e4b3f1  488d0d08f30e00          LEA RCX,[0xf3a700]
00e4b3f8  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e4b400  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00e4b408  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e4b410  e88b485cff              CALL 0x0040fca0
00e4b415  488d0de4f20e00          LEA RCX,[0xf3a700]
00e4b41c  48898c24e8020000        MOV qword ptr [RSP + 0x2e8],RCX
00e4b424  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e4b42c  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e4b434  e867485cff              CALL 0x0040fca0
00e4b439  488d0dc0f20e00          LEA RCX,[0xf3a700]
00e4b440  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e4b448  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e4b450  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e4b458  e843485cff              CALL 0x0040fca0
00e4b45d  488d0d9cf20e00          LEA RCX,[0xf3a700]
00e4b464  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00e4b46c  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e4b474  488d05d5f12e00          LEA RAX,[0x113a650]
00e4b47b  bb85000000              MOV EBX,0x85
00e4b480  488d8c24a8020000        LEA RCX,[RSP + 0x2a8]
00e4b488  bf07000000              MOV EDI,0x7
00e4b48d  4889fe                  MOV RSI,RDI
00e4b490  e82b4d6bff              CALL 0x005001c0
00e4b495  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e4b49d  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e4b4a5  440f11bc24e8010000      MOVUPS xmmword ptr [RSP + 0x1e8],XMM15
00e4b4ae  440f11bc24f8010000      MOVUPS xmmword ptr [RSP + 0x1f8],XMM15
00e4b4b7  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00e4b4bf  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00e4b4c7  e854485cff              CALL 0x0040fd20
00e4b4cc  488d0dedef0e00          LEA RCX,[0xf3a4c0]
00e4b4d3  48898c24e8010000        MOV qword ptr [RSP + 0x1e8],RCX
00e4b4db  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00e4b4e3  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e4b4eb  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00e4b4f3  e828485cff              CALL 0x0040fd20
00e4b4f8  488d0dc1ef0e00          LEA RCX,[0xf3a4c0]
00e4b4ff  48898c24f8010000        MOV qword ptr [RSP + 0x1f8],RCX
00e4b507  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e4b50f  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e4b514  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e4b51d  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4b525  31db                    XOR EBX,EBX
00e4b527  31c9                    XOR ECX,ECX
00e4b529  31ff                    XOR EDI,EDI
00e4b52b  488db424e8010000        LEA RSI,[RSP + 0x1e8]
00e4b533  41b802000000            MOV R8D,0x2
00e4b539  4d89c1                  MOV R9,R8
00e4b53c  0f1f4000                NOP dword ptr [RAX]
00e4b540  e87ba3c8ff              CALL 0x00ad58c0
00e4b545  b8ad010000              MOV EAX,0x1ad
00e4b54a  bbed030000              MOV EBX,0x3ed
00e4b54f  488d0dc22c2d00          LEA RCX,[0x111e218]
00e4b556  bf27000000              MOV EDI,0x27
00e4b55b  4881c4a8040000          ADD RSP,0x4a8
00e4b562  5d                      POP RBP
00e4b563  c3                      RET
00e4b564  488d46ff                LEA RAX,[RSI + -0x1]
00e4b568  bb0a000000              MOV EBX,0xa
00e4b56d  e8ee1b64ff              CALL 0x0048d160
00e4b572  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00e4b57a  48899c2450010000        MOV qword ptr [RSP + 0x150],RBX
00e4b582  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4b58a  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e4b592  4829d1                  SUB RCX,RDX
00e4b595  4889c8                  MOV RAX,RCX
00e4b598  bb0a000000              MOV EBX,0xa
00e4b59d  0f1f00                  NOP dword ptr [RAX]
00e4b5a0  e8bb1b64ff              CALL 0x0048d160
00e4b5a5  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e4b5ad  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e4b5b5  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e4b5bd  bb0a000000              MOV EBX,0xa
00e4b5c2  e8991b64ff              CALL 0x0048d160
00e4b5c7  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e4b5cf  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e4b5d7  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e4b5df  488d3d1259ca00          LEA RDI,[0x1af0ef8]
00e4b5e6  be01000000              MOV ESI,0x1
00e4b5eb  4c8b842460010000        MOV R8,qword ptr [RSP + 0x160]
00e4b5f3  4c8b8c24b8000000        MOV R9,qword ptr [RSP + 0xb8]
00e4b5fb  4c8d15d3862a00          LEA R10,[0x10f3cd5]
00e4b602  41bb07000000            MOV R11D,0x7
00e4b608  31c0                    XOR EAX,EAX
00e4b60a  488b9c24d0040000        MOV RBX,qword ptr [RSP + 0x4d0]
00e4b612  e8c9df60ff              CALL 0x004595e0
00e4b617  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e4b61f  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00e4b627  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00e4b62f  48890c24                MOV qword ptr [RSP],RCX
00e4b633  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e4b63b  48894c2408              MOV qword ptr [RSP + 0x8],RCX
00e4b640  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00e4b648  488d3da958ca00          LEA RDI,[0x1af0ef8]
00e4b64f  be01000000              MOV ESI,0x1
00e4b654  4c8b8424c0010000        MOV R8,qword ptr [RSP + 0x1c0]
00e4b65c  4c8b8c2440010000        MOV R9,qword ptr [RSP + 0x140]
00e4b664  4989fa                  MOV R10,RDI
00e4b667  4989f3                  MOV R11,RSI
00e4b66a  31c0                    XOR EAX,EAX
00e4b66c  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e4b674  e867e060ff              CALL 0x004596e0
00e4b679  488b8c24b8040000        MOV RCX,qword ptr [RSP + 0x4b8]
00e4b681  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e4b685  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00e4b689  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00e4b68d  4889c7                  MOV RDI,RAX
00e4b690  4889de                  MOV RSI,RBX
00e4b693  49b8005847f80d000000    MOV R8,0xdf8475800
00e4b69d  4889c8                  MOV RAX,RCX
00e4b6a0  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00e4b6a8  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e4b6b0  ffd2                    CALL RDX
00e4b6b2  b8c8000000              MOV EAX,0xc8
00e4b6b7  31db                    XOR EBX,EBX
00e4b6b9  31c9                    XOR ECX,ECX
00e4b6bb  4889df                  MOV RDI,RBX
00e4b6be  4881c4a8040000          ADD RSP,0x4a8
00e4b6c5  5d                      POP RBP
00e4b6c6  c3                      RET
00e4b6c7  488b0de26c4101          MOV RCX,qword ptr [0x022623b0]
00e4b6ce  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e4b6d6  488b8424c0040000        MOV RAX,qword ptr [RSP + 0x4c0]
00e4b6de  488b9c24c8040000        MOV RBX,qword ptr [RSP + 0x4c8]
00e4b6e6  e8b5f8ecff              CALL 0x00d1afa0
00e4b6eb  440f11bc2468020000      MOVUPS xmmword ptr [RSP + 0x268],XMM15
00e4b6f4  440f11bc2478020000      MOVUPS xmmword ptr [RSP + 0x278],XMM15
00e4b6fd  440f11bc2488020000      MOVUPS xmmword ptr [RSP + 0x288],XMM15
00e4b706  440f11bc2498020000      MOVUPS xmmword ptr [RSP + 0x298],XMM15
00e4b70f  f20f10056157ca00        MOVSD XMM0,qword ptr [0x01af0e78]
00e4b717  f20f11842468020000      MOVSD qword ptr [RSP + 0x268],XMM0
00e4b720  488d0d3dd12b00          LEA RCX,[0x1108864]
00e4b727  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e4b72f  48c784247802000018000000  MOV qword ptr [RSP + 0x278],0x18
00e4b73b  b908000000              MOV ECX,0x8
00e4b740  4889c7                  MOV RDI,RAX
00e4b743  4889de                  MOV RSI,RBX
00e4b746  31c0                    XOR EAX,EAX
00e4b748  488d1d189f2a00          LEA RBX,[0x10f5667]
00e4b74f  e82cdd60ff              CALL 0x00459480
00e4b754  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e4b75c  48899c2488020000        MOV qword ptr [RSP + 0x288],RBX
00e4b764  4c8d05e7e12900          LEA R8,[0x10e9952]
00e4b76b  4c89842490020000        MOV qword ptr [RSP + 0x290],R8
00e4b773  48c784249802000003000000  MOV qword ptr [RSP + 0x298],0x3
00e4b77f  f20f10842468020000      MOVSD XMM0,qword ptr [RSP + 0x268]
00e4b788  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00e4b790  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00e4b798  4c8b9424a0020000        MOV R10,qword ptr [RSP + 0x2a0]
00e4b7a0  4889c7                  MOV RDI,RAX
00e4b7a3  4889de                  MOV RSI,RBX
00e4b7a6  41b903000000            MOV R9D,0x3
00e4b7ac  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e4b7b4  4889cb                  MOV RBX,RCX
00e4b7b7  4889d1                  MOV RCX,RDX
00e4b7ba  e881e1eaff              CALL 0x00cf9940
00e4b7bf  488b8424c0040000        MOV RAX,qword ptr [RSP + 0x4c0]
00e4b7c7  488b9c24c8040000        MOV RBX,qword ptr [RSP + 0x4c8]
00e4b7cf  e88c01edff              CALL 0x00d1b960
00e4b7d4  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e4b7dc  488b9c24c8040000        MOV RBX,qword ptr [RSP + 0x4c8]
00e4b7e4  488b8424c0040000        MOV RAX,qword ptr [RSP + 0x4c0]
00e4b7ec  e80fa2efff              CALL 0x00d45a00
00e4b7f1  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00e4b7f9  48899c2450010000        MOV qword ptr [RSP + 0x150],RBX
00e4b801  488dbc24a8020000        LEA RDI,[RSP + 0x2a8]
00e4b809  488d7ff0                LEA RDI,[RDI + -0x10]
00e4b80d  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e4b816  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e4b81f  90                      NOP
00e4b820  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e4b825  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4b82a  e8578b62ff              CALL 0x00474386
00e4b82f  488b6d00                MOV RBP,qword ptr [RBP]
00e4b833  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e4b83b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e4b840  e85b445cff              CALL 0x0040fca0
00e4b845  488d0db4ee0e00          LEA RCX,[0xf3a700]
00e4b84c  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00e4b854  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00e4b85c  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e4b864  e837445cff              CALL 0x0040fca0
00e4b869  488d0d90ee0e00          LEA RCX,[0xf3a700]
00e4b870  48898c24b8020000        MOV qword ptr [RSP + 0x2b8],RCX
00e4b878  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00e4b880  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e4b888  e813445cff              CALL 0x0040fca0
00e4b88d  488d0d6cee0e00          LEA RCX,[0xf3a700]
00e4b894  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e4b89c  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00e4b8a4  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e4b8ac  e8ef435cff              CALL 0x0040fca0
00e4b8b1  488d0d48ee0e00          LEA RCX,[0xf3a700]
00e4b8b8  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e4b8c0  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00e4b8c8  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e4b8d0  e8cb435cff              CALL 0x0040fca0
00e4b8d5  488d0d24ee0e00          LEA RCX,[0xf3a700]
00e4b8dc  48898c24e8020000        MOV qword ptr [RSP + 0x2e8],RCX
00e4b8e4  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e4b8ec  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e4b8f4  e8a7435cff              CALL 0x0040fca0
00e4b8f9  488d0d00ee0e00          LEA RCX,[0xf3a700]
00e4b900  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e4b908  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e4b910  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e4b918  e883435cff              CALL 0x0040fca0
00e4b91d  488d0ddced0e00          LEA RCX,[0xf3a700]
00e4b924  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00e4b92c  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e4b934  488d0590ec2e00          LEA RAX,[0x113a5cb]
00e4b93b  bb85000000              MOV EBX,0x85
00e4b940  488d8c24a8020000        LEA RCX,[RSP + 0x2a8]
00e4b948  bf07000000              MOV EDI,0x7
00e4b94d  4889fe                  MOV RSI,RDI
00e4b950  e86b486bff              CALL 0x005001c0
00e4b955  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e4b95d  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e4b965  440f11bc2408020000      MOVUPS xmmword ptr [RSP + 0x208],XMM15
00e4b96e  440f11bc2418020000      MOVUPS xmmword ptr [RSP + 0x218],XMM15
00e4b977  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00e4b97f  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00e4b987  e894435cff              CALL 0x0040fd20
00e4b98c  488d0d2deb0e00          LEA RCX,[0xf3a4c0]
00e4b993  48898c2408020000        MOV qword ptr [RSP + 0x208],RCX
00e4b99b  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e4b9a3  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e4b9ab  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00e4b9b3  e868435cff              CALL 0x0040fd20
00e4b9b8  488d0d01eb0e00          LEA RCX,[0xf3a4c0]
00e4b9bf  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e4b9c7  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e4b9cf  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e4b9d4  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e4b9dd  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4b9e5  31db                    XOR EBX,EBX
00e4b9e7  31c9                    XOR ECX,ECX
00e4b9e9  31ff                    XOR EDI,EDI
00e4b9eb  488db42408020000        LEA RSI,[RSP + 0x208]
00e4b9f3  41b802000000            MOV R8D,0x2
00e4b9f9  4d89c1                  MOV R9,R8
00e4b9fc  0f1f4000                NOP dword ptr [RAX]
00e4ba00  e8bb9ec8ff              CALL 0x00ad58c0
00e4ba05  b8ad010000              MOV EAX,0x1ad
00e4ba0a  bbed030000              MOV EBX,0x3ed
00e4ba0f  488d0d4af82c00          LEA RCX,[0x111b260]
00e4ba16  bf25000000              MOV EDI,0x25
00e4ba1b  4881c4a8040000          ADD RSP,0x4a8
00e4ba22  5d                      POP RBP
00e4ba23  c3                      RET
00e4ba24  b802000000              MOV EAX,0x2
00e4ba29  4889c1                  MOV RCX,RAX
00e4ba2c  e82f8662ff              CALL 0x00474060
00e4ba31  b801000000              MOV EAX,0x1
00e4ba36  4889c1                  MOV RCX,RAX
00e4ba39  e8228662ff              CALL 0x00474060
00e4ba3e  31c0                    XOR EAX,EAX
00e4ba40  4889c1                  MOV RCX,RAX
00e4ba43  e8188662ff              CALL 0x00474060
00e4ba48  4883c220                ADD RDX,0x20
00e4ba4c  48ffc0                  INC RAX
00e4ba4f  4839f0                  CMP RAX,RSI
00e4ba52  0f8d84000000            JGE 0x00e4badc
00e4ba58  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e4ba5c  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e4ba60  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e4ba64  4839cf                  CMP RDI,RCX
00e4ba67  75df                    JNZ 0x00e4ba48
00e4ba69  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e4ba71  48899424a8010000        MOV qword ptr [RSP + 0x1a8],RDX
00e4ba79  4c898c2438010000        MOV qword ptr [RSP + 0x138],R9
00e4ba81  4c89842430010000        MOV qword ptr [RSP + 0x130],R8
00e4ba89  488b02                  MOV RAX,qword ptr [RDX]
00e4ba8c  488b9c24d0040000        MOV RBX,qword ptr [RSP + 0x4d0]
00e4ba94  e8e7bc5bff              CALL 0x00407780
00e4ba99  84c0                    TEST AL,AL
00e4ba9b  7522                    JNZ 0x00e4babf
00e4ba9d  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e4baa5  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e4baad  488bb42450010000        MOV RSI,qword ptr [RSP + 0x150]
00e4bab5  488bbc24d8040000        MOV RDI,qword ptr [RSP + 0x4d8]
00e4babd  eb89                    JMP 0x00e4ba48
00e4babf  488bbc24d8040000        MOV RDI,qword ptr [RSP + 0x4d8]
00e4bac7  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e4bacf  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e4bad7  e90af4ffff              JMP 0x00e4aee6
00e4badc  b8e8030000              MOV EAX,0x3e8
00e4bae1  b9001bb700              MOV ECX,0xb71b00
00e4bae6  e9fbf3ffff              JMP 0x00e4aee6
00e4baeb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4baf0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e4baf5  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e4bafa  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e4baff  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e4bb04  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e4bb09  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00e4bb0e  e8cd6262ff              CALL 0x00471de0
00e4bb13  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4bb18  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e4bb1d  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e4bb22  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e4bb27  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e4bb2c  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e4bb31  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00e4bb36  e9c5efffff              JMP 0x00e4ab00
