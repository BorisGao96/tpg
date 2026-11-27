// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamRangeForCreateRun
// function_id: FUNC-0xe84940
// entry: 0xe84940  body_end(excl): 0xe84eb8
// instructions: 251

00e84940  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e84944  0f8665050000            JBE 0x00e84eaf
00e8494a  55                      PUSH RBP
00e8494b  4889e5                  MOV RBP,RSP
00e8494e  4883ec68                SUB RSP,0x68
00e84952  440f117c2420            MOVUPS xmmword ptr [RSP + 0x20],XMM15
00e84958  440f117c2428            MOVUPS xmmword ptr [RSP + 0x28],XMM15
00e8495e  440f117c2438            MOVUPS xmmword ptr [RSP + 0x38],XMM15
00e84964  440f117c2448            MOVUPS xmmword ptr [RSP + 0x48],XMM15
00e8496a  440f117c2458            MOVUPS xmmword ptr [RSP + 0x58],XMM15
00e84970  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e84978  4885d2                  TEST RDX,RDX
00e8497b  7418                    JZ 0x00e84995
00e8497d  488b02                  MOV RAX,qword ptr [RDX]
00e84980  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e84984  e897455eff              CALL 0x00468f20
00e84989  483d00e80300            CMP RAX,0x3e800
00e8498f  0f8f71040000            JG 0x00e84e06
00e84995  4883bc249000000006      CMP qword ptr [RSP + 0x90],0x6
00e8499e  6690                    NOP
00e849a0  7c24                    JL 0x00e849c6
00e849a2  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e849aa  488d1d55db2600          LEA RBX,[0x10f2506]
00e849b1  b906000000              MOV ECX,0x6
00e849b6  e8c52d58ff              CALL 0x00407780
00e849bb  84c0                    TEST AL,AL
00e849bd  7407                    JZ 0x00e849c6
00e849bf  ba01000000              MOV EDX,0x1
00e849c4  eb27                    JMP 0x00e849ed
00e849c6  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e849ce  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00e849d6  488d0d2fdb2600          LEA RCX,[0x10f250c]
00e849dd  bf06000000              MOV EDI,0x6
00e849e2  e8190869ff              CALL 0x00515200
00e849e7  4885c0                  TEST RAX,RAX
00e849ea  0f9dc2                  SETGE DL
00e849ed  84d2                    TEST DL,DL
00e849ef  0f84ba010000            JZ 0x00e84baf
00e849f5  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e849fd  0f1f00                  NOP dword ptr [RAX]
00e84a00  4885d2                  TEST RDX,RDX
00e84a03  0f84c8000000            JZ 0x00e84ad1
00e84a09  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e84a0d  0f57c9                  XORPS XMM1,XMM1
00e84a10  660f2ec1                UCOMISD XMM0,XMM1
00e84a14  7212                    JC 0x00e84a28
00e84a16  f20f10155ac4c600        MOVSD XMM2,qword ptr [0x01af0e78]
00e84a1e  660f2ed0                UCOMISD XMM2,XMM0
00e84a22  0f83b4000000            JNC 0x00e84adc
00e84a28  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e84a2d  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e84a32  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e84a3a  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e84a3f  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e84a47  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e84a4c  0f108424a0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xa0]
00e84a54  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e84a59  0f108424b0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xb0]
00e84a61  0f11442458              MOVUPS xmmword ptr [RSP + 0x58],XMM0
00e84a66  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e84a6b  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e84a70  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e84a75  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e84a7a  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e84a7f  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e84a84  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e84a89  4c8b542458              MOV R10,qword ptr [RSP + 0x58]
00e84a8e  4c8b5c2460              MOV R11,qword ptr [RSP + 0x60]
00e84a93  c68424c000000001        MOV byte ptr [RSP + 0xc0],0x1
00e84a9b  488d15b6ab2800          LEA RDX,[0x110f658]
00e84aa2  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00e84aaa  48c78424d00000001d000000  MOV qword ptr [RSP + 0xd0],0x1d
00e84ab6  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e84abf  48c78424e800000000000000  MOV qword ptr [RSP + 0xe8],0x0
00e84acb  4883c468                ADD RSP,0x68
00e84acf  5d                      POP RBP
00e84ad0  c3                      RET
00e84ad1  0f57c9                  XORPS XMM1,XMM1
00e84ad4  f20f10159cc3c600        MOVSD XMM2,qword ptr [0x01af0e78]
00e84adc  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00e84ae4  4885d2                  TEST RDX,RDX
00e84ae7  0f8482020000            JZ 0x00e84d6f
00e84aed  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e84af1  660f2ec1                UCOMISD XMM0,XMM1
00e84af5  720f                    JC 0x00e84b06
00e84af7  660f2ed0                UCOMISD XMM2,XMM0
00e84afb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e84b00  0f8369020000            JNC 0x00e84d6f
00e84b06  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e84b0b  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e84b10  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e84b18  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e84b1d  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e84b25  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e84b2a  0f108424a0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xa0]
00e84b32  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e84b37  0f108424b0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xb0]
00e84b3f  0f11442458              MOVUPS xmmword ptr [RSP + 0x58],XMM0
00e84b44  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e84b49  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e84b4e  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e84b53  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e84b58  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e84b5d  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e84b62  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e84b67  4c8b542458              MOV R10,qword ptr [RSP + 0x58]
00e84b6c  4c8b5c2460              MOV R11,qword ptr [RSP + 0x60]
00e84b71  c68424c000000001        MOV byte ptr [RSP + 0xc0],0x1
00e84b79  488d1524272800          LEA RDX,[0x11072a4]
00e84b80  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00e84b88  48c78424d000000017000000  MOV qword ptr [RSP + 0xd0],0x17
00e84b94  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e84b9d  48c78424e800000000000000  MOV qword ptr [RSP + 0xe8],0x0
00e84ba9  4883c468                ADD RSP,0x68
00e84bad  5d                      POP RBP
00e84bae  c3                      RET
00e84baf  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e84bb7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e84bc0  4885d2                  TEST RDX,RDX
00e84bc3  0f84c8000000            JZ 0x00e84c91
00e84bc9  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e84bcd  0f57c9                  XORPS XMM1,XMM1
00e84bd0  660f2ec1                UCOMISD XMM0,XMM1
00e84bd4  7212                    JC 0x00e84be8
00e84bd6  f20f101542c3c600        MOVSD XMM2,qword ptr [0x01af0f20]
00e84bde  660f2ed0                UCOMISD XMM2,XMM0
00e84be2  0f83ac000000            JNC 0x00e84c94
00e84be8  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e84bed  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e84bf2  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e84bfa  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e84bff  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e84c07  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e84c0c  0f108424a0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xa0]
00e84c14  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e84c19  0f108424b0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xb0]
00e84c21  0f11442458              MOVUPS xmmword ptr [RSP + 0x58],XMM0
00e84c26  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e84c2b  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e84c30  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e84c35  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e84c3a  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e84c3f  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e84c44  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e84c49  4c8b542458              MOV R10,qword ptr [RSP + 0x58]
00e84c4e  4c8b5c2460              MOV R11,qword ptr [RSP + 0x60]
00e84c53  c68424c000000001        MOV byte ptr [RSP + 0xc0],0x1
00e84c5b  488d15d9a92800          LEA RDX,[0x110f63b]
00e84c62  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00e84c6a  48c78424d00000001d000000  MOV qword ptr [RSP + 0xd0],0x1d
00e84c76  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e84c7f  48c78424e800000000000000  MOV qword ptr [RSP + 0xe8],0x0
00e84c8b  4883c468                ADD RSP,0x68
00e84c8f  5d                      POP RBP
00e84c90  c3                      RET
00e84c91  0f57c9                  XORPS XMM1,XMM1
00e84c94  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00e84c9c  0f1f4000                NOP dword ptr [RAX]
00e84ca0  4885d2                  TEST RDX,RDX
00e84ca3  0f84c6000000            JZ 0x00e84d6f
00e84ca9  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e84cad  660f2ec1                UCOMISD XMM0,XMM1
00e84cb1  7613                    JBE 0x00e84cc6
00e84cb3  f20f100dbdc1c600        MOVSD XMM1,qword ptr [0x01af0e78]
00e84cbb  660f2ec8                UCOMISD XMM1,XMM0
00e84cbf  90                      NOP
00e84cc0  0f83a9000000            JNC 0x00e84d6f
00e84cc6  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e84ccb  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e84cd0  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e84cd8  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e84cdd  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e84ce5  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e84cea  0f108424a0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xa0]
00e84cf2  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e84cf7  0f108424b0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xb0]
00e84cff  0f11442458              MOVUPS xmmword ptr [RSP + 0x58],XMM0
00e84d04  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e84d09  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e84d0e  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e84d13  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e84d18  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e84d1d  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e84d22  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e84d27  4c8b542458              MOV R10,qword ptr [RSP + 0x58]
00e84d2c  4c8b5c2460              MOV R11,qword ptr [RSP + 0x60]
00e84d31  c68424c000000001        MOV byte ptr [RSP + 0xc0],0x1
00e84d39  488d15980f2800          LEA RDX,[0x1105cd8]
00e84d40  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00e84d48  48c78424d000000016000000  MOV qword ptr [RSP + 0xd0],0x16
00e84d54  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e84d5d  48c78424e800000000000000  MOV qword ptr [RSP + 0xe8],0x0
00e84d69  4883c468                ADD RSP,0x68
00e84d6d  5d                      POP RBP
00e84d6e  c3                      RET
00e84d6f  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e84d74  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e84d79  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e84d81  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e84d86  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e84d8e  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e84d93  0f108424a0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xa0]
00e84d9b  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e84da0  0f108424b0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xb0]
00e84da8  0f11442458              MOVUPS xmmword ptr [RSP + 0x58],XMM0
00e84dad  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e84db2  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e84db7  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e84dbc  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e84dc1  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e84dc6  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e84dcb  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e84dd0  4c8b542458              MOV R10,qword ptr [RSP + 0x58]
00e84dd5  4c8b5c2460              MOV R11,qword ptr [RSP + 0x60]
00e84dda  c68424c000000000        MOV byte ptr [RSP + 0xc0],0x0
00e84de2  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e84deb  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e84df4  48c78424e800000000000000  MOV qword ptr [RSP + 0xe8],0x0
00e84e00  4883c468                ADD RSP,0x68
00e84e04  5d                      POP RBP
00e84e05  c3                      RET
00e84e06  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e84e0b  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e84e10  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e84e18  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e84e1d  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e84e25  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e84e2a  0f108424a0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xa0]
00e84e32  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e84e37  0f108424b0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xb0]
00e84e3f  0f11442458              MOVUPS xmmword ptr [RSP + 0x58],XMM0
00e84e44  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e84e49  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e84e4e  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e84e53  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e84e58  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e84e5d  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e84e62  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e84e67  4c8b542458              MOV R10,qword ptr [RSP + 0x58]
00e84e6c  4c8b5c2460              MOV R11,qword ptr [RSP + 0x60]
00e84e71  c68424c000000001        MOV byte ptr [RSP + 0xc0],0x1
00e84e79  488d1534942900          LEA RDX,[0x111e2b4]
00e84e80  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00e84e88  48c78424d000000027000000  MOV qword ptr [RSP + 0xd0],0x27
00e84e94  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e84e9d  48c78424e800000000000000  MOV qword ptr [RSP + 0xe8],0x0
00e84ea9  4883c468                ADD RSP,0x68
00e84ead  5d                      POP RBP
00e84eae  c3                      RET
00e84eaf  e82ccf5eff              CALL 0x00471de0
00e84eb4  e987faffff              JMP 0x00e84940
