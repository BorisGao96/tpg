// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func2
// function_id: FUNC-0xe9dfa0
// entry: 0xe9dfa0  body_end(excl): 0xe9e397
// instructions: 169

00e9dfa0  4c8da42470faffff        LEA R12,[RSP + -0x590]
00e9dfa8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e9dfac  0f86dc030000            JBE 0x00e9e38e
00e9dfb2  55                      PUSH RBP
00e9dfb3  4889e5                  MOV RBP,RSP
00e9dfb6  4881ec08060000          SUB RSP,0x608
00e9dfbd  66440fd6bc2400060000    MOVQ qword ptr [RSP + 0x600],XMM15
00e9dfc7  c68424cf02000000        MOV byte ptr [RSP + 0x2cf],0x0
00e9dfcf  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e9dfd3  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e9dfdb  488b4a28                MOV RCX,qword ptr [RDX + 0x28]
00e9dfdf  48898c24f0020000        MOV qword ptr [RSP + 0x2f0],RCX
00e9dfe7  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00e9dfeb  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e9dff3  488b7238                MOV RSI,qword ptr [RDX + 0x38]
00e9dff7  4889b42408030000        MOV qword ptr [RSP + 0x308],RSI
00e9dfff  488b7a10                MOV RDI,qword ptr [RDX + 0x10]
00e9e003  4889bc2430030000        MOV qword ptr [RSP + 0x330],RDI
00e9e00b  4c8d4708                LEA R8,[RDI + 0x8]
00e9e00f  4c89842428030000        MOV qword ptr [RSP + 0x328],R8
00e9e017  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e9e01b  4c898c2440030000        MOV qword ptr [RSP + 0x340],R9
00e9e023  4c8b5220                MOV R10,qword ptr [RDX + 0x20]
00e9e027  4c89942448030000        MOV qword ptr [RSP + 0x348],R10
00e9e02f  4c8b5a40                MOV R11,qword ptr [RDX + 0x40]
00e9e033  4c899c24f8020000        MOV qword ptr [RSP + 0x2f8],R11
00e9e03b  488b5248                MOV RDX,qword ptr [RDX + 0x48]
00e9e03f  4889942400030000        MOV qword ptr [RSP + 0x300],RDX
00e9e047  4c8d25421cb200          LEA R12,[0x19bfc90]
00e9e04e  4c89a42400060000        MOV qword ptr [RSP + 0x600],R12
00e9e056  c68424cf02000001        MOV byte ptr [RSP + 0x2cf],0x1
00e9e05e  6690                    NOP
00e9e060  e89ba263ff              CALL 0x004d8300
00e9e065  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00e9e06d  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00e9e075  48898c2420030000        MOV qword ptr [RSP + 0x320],RCX
00e9e07d  488d055c792200          LEA RAX,[0x10c59e0]
00e9e084  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00e9e08c  e82f1a57ff              CALL 0x0040fac0
00e9e091  4889c3                  MOV RBX,RAX
00e9e094  488d0545792200          LEA RAX,[0x10c59e0]
00e9e09b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9e0a0  e8bb3b68ff              CALL 0x00521c60
00e9e0a5  488d3db4760700          LEA RDI,[0xf15760]
00e9e0ac  488bb42430030000        MOV RSI,qword ptr [RSP + 0x330]
00e9e0b4  e847d367ff              CALL 0x0051b400
00e9e0b9  440f11bc24a8040000      MOVUPS xmmword ptr [RSP + 0x4a8],XMM15
00e9e0c2  488dbc24b0040000        LEA RDI,[RSP + 0x4b0]
00e9e0ca  488d7fd0                LEA RDI,[RDI + -0x30]
00e9e0ce  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9e0d7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9e0e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9e0e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9e0ea  e845625dff              CALL 0x00474334
00e9e0ef  488b6d00                MOV RBP,qword ptr [RBP]
00e9e0f3  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e9e0fb  488b08                  MOV RCX,qword ptr [RAX]
00e9e0fe  48890c24                MOV qword ptr [RSP],RCX
00e9e102  488d7c2408              LEA RDI,[RSP + 0x8]
00e9e107  488bb42428030000        MOV RSI,qword ptr [RSP + 0x328]
00e9e10f  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9e118  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e9e120  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9e125  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9e12a  e8eb645dff              CALL 0x0047461a
00e9e12f  488b6d00                MOV RBP,qword ptr [RBP]
00e9e133  488b9c24d0020000        MOV RBX,qword ptr [RSP + 0x2d0]
00e9e13b  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00e9e143  488b8424f0020000        MOV RAX,qword ptr [RSP + 0x2f0]
00e9e14b  e81016ffff              CALL 0x00e8f760
00e9e150  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e9e158  48899424a8040000        MOV qword ptr [RSP + 0x4a8],RDX
00e9e160  488dbc24b0040000        LEA RDI,[RSP + 0x4b0]
00e9e168  488db42460010000        LEA RSI,[RSP + 0x160]
00e9e170  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9e179  0f1f8000000000          NOP dword ptr [RAX]
00e9e180  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9e185  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9e18a  e88b645dff              CALL 0x0047461a
00e9e18f  488b6d00                MOV RBP,qword ptr [RBP]
00e9e193  488b9424a8040000        MOV RDX,qword ptr [RSP + 0x4a8]
00e9e19b  4889942450030000        MOV qword ptr [RSP + 0x350],RDX
00e9e1a3  488dbc2458030000        LEA RDI,[RSP + 0x358]
00e9e1ab  488db424b0040000        LEA RSI,[RSP + 0x4b0]
00e9e1b3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9e1bc  0f1f4000                NOP dword ptr [RAX]
00e9e1c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9e1c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9e1ca  e84b645dff              CALL 0x0047461a
00e9e1cf  488b6d00                MOV RBP,qword ptr [RBP]
00e9e1d3  833d06b43f0100          CMP dword ptr [0x022995e0],0x0
00e9e1da  744c                    JZ 0x00e9e228
00e9e1dc  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e9e1e4  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e9e1ec  48899c2410030000        MOV qword ptr [RSP + 0x310],RBX
00e9e1f4  488d05e5772200          LEA RAX,[0x10c59e0]
00e9e1fb  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00e9e203  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e9e20b  e810a957ff              CALL 0x00418b20
00e9e210  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e9e218  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e9e220  488b9c2410030000        MOV RBX,qword ptr [RSP + 0x310]
00e9e228  488b942450030000        MOV RDX,qword ptr [RSP + 0x350]
00e9e230  4c8b842430030000        MOV R8,qword ptr [RSP + 0x330]
00e9e238  498910                  MOV qword ptr [R8],RDX
00e9e23b  488bbc2428030000        MOV RDI,qword ptr [RSP + 0x328]
00e9e243  488db42458030000        LEA RSI,[RSP + 0x358]
00e9e24b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9e250  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9e255  e8c0635dff              CALL 0x0047461a
00e9e25a  488b6d00                MOV RBP,qword ptr [RBP]
00e9e25e  488b942440030000        MOV RDX,qword ptr [RSP + 0x340]
00e9e266  488902                  MOV qword ptr [RDX],RAX
00e9e269  833d70b33f0100          CMP dword ptr [0x022995e0],0x0
00e9e270  7410                    JZ 0x00e9e282
00e9e272  e8495a5dff              CALL 0x00473cc0
00e9e277  49891b                  MOV qword ptr [R11],RBX
00e9e27a  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9e27e  49897308                MOV qword ptr [R11 + 0x8],RSI
00e9e282  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e9e286  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e9e28e  48890a                  MOV qword ptr [RDX],RCX
00e9e291  488b8424d0020000        MOV RAX,qword ptr [RSP + 0x2d0]
00e9e299  488b9c2408030000        MOV RBX,qword ptr [RSP + 0x308]
00e9e2a1  e81a92e7ff              CALL 0x00d174c0
00e9e2a6  84c0                    TEST AL,AL
00e9e2a8  757a                    JNZ 0x00e9e324
00e9e2aa  e851a063ff              CALL 0x004d8300
00e9e2af  488bbc24e0020000        MOV RDI,qword ptr [RSP + 0x2e0]
00e9e2b7  488bb424e8020000        MOV RSI,qword ptr [RSP + 0x2e8]
00e9e2bf  4c8b842420030000        MOV R8,qword ptr [RSP + 0x320]
00e9e2c7  e8749963ff              CALL 0x004d7c40
00e9e2cc  4889c1                  MOV RCX,RAX
00e9e2cf  48c1f83f                SAR RAX,0x3f
00e9e2d3  4889c2                  MOV RDX,RAX
00e9e2d6  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e9e2e0  4889d3                  MOV RBX,RDX
00e9e2e3  48f7e9                  IMUL RCX
00e9e2e6  48c1fa12                SAR RDX,0x12
00e9e2ea  4829da                  SUB RDX,RBX
00e9e2ed  4889d0                  MOV RAX,RDX
00e9e2f0  e8ab1957ff              CALL 0x0040fca0
00e9e2f5  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e9e2fd  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e9e304  488d1d517a2600          LEA RBX,[0x1105d5c]
00e9e30b  488d3deec30900          LEA RDI,[0xf3a700]
00e9e312  4889c6                  MOV RSI,RAX
00e9e315  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e9e31d  b916000000              MOV ECX,0x16
00e9e322  ffd2                    CALL RDX
00e9e324  488b8424d0020000        MOV RAX,qword ptr [RSP + 0x2d0]
00e9e32c  488b9c2408030000        MOV RBX,qword ptr [RSP + 0x308]
00e9e334  e827bbe7ff              CALL 0x00d19e60
00e9e339  84c0                    TEST AL,AL
00e9e33b  7416                    JZ 0x00e9e353
00e9e33d  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e9e345  488d1d6cf5c400          LEA RBX,[0x1aed8b8]
00e9e34c  e88fc156ff              CALL 0x0040a4e0
00e9e351  eb14                    JMP 0x00e9e367
00e9e353  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00e9e35b  488d1d56f5c400          LEA RBX,[0x1aed8b8]
00e9e362  e879c156ff              CALL 0x0040a4e0
00e9e367  c68424cf02000000        MOV byte ptr [RSP + 0x2cf],0x0
00e9e36f  e8ec2b0000              CALL 0x00ea0f60
00e9e374  4881c408060000          ADD RSP,0x608
00e9e37b  5d                      POP RBP
00e9e37c  c3                      RET
00e9e38e  e8ad395dff              CALL 0x00471d40
00e9e393  e908fcffff              JMP 0x00e9dfa0
