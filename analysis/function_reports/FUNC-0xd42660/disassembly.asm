// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/push_to_pingce_repo::app/internal/web/repository/api_repo/push_to_pingce_repo.(*repo).PushToPingCe
// function_id: FUNC-0xd42660
// entry: 0xd42660  body_end(excl): 0xd43884
// instructions: 865

00d42660  4c8da424f8fcffff        LEA R12,[RSP + -0x308]
00d42668  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4266c  0f86d4110000            JBE 0x00d43846
00d42672  55                      PUSH RBP
00d42673  4889e5                  MOV RBP,RSP
00d42676  4881ec80030000          SUB RSP,0x380
00d4267d  66440fd6bc2478030000    MOVQ qword ptr [RSP + 0x378],XMM15
00d42687  4889bc24a8030000        MOV qword ptr [RSP + 0x3a8],RDI
00d4268f  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00d42697  48899c2498030000        MOV qword ptr [RSP + 0x398],RBX
00d4269f  4889b424b0030000        MOV qword ptr [RSP + 0x3b0],RSI
00d426a7  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d426ac  48c78424a801000000000000  MOV qword ptr [RSP + 0x1a8],0x0
00d426b8  440f11bc24b0010000      MOVUPS xmmword ptr [RSP + 0x1b0],XMM15
00d426c1  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00d426ca  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d426d3  488d0566332b00          LEA RAX,[0xff5a40]
00d426da  e8a1fc6cff              CALL 0x00412380
00d426df  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00d426e7  48c7400800000000        MOV qword ptr [RAX + 0x8],0x0
00d426ef  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00d426f7  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00d426ff  90                      NOP
00d42700  e81bfeffff              CALL 0x00d42520
00d42705  4889d9                  MOV RCX,RBX
00d42708  488d3d58db3d00          LEA RDI,[0x1120267]
00d4270f  be28000000              MOV ESI,0x28
00d42714  4889c3                  MOV RBX,RAX
00d42717  31c0                    XOR EAX,EAX
00d42719  e8626d71ff              CALL 0x00459480
00d4271e  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d42726  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00d4272e  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00d42736  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00d4273e  6690                    NOP
00d42740  e81b92fdff              CALL 0x00d1b960
00d42745  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00d4274d  440f11bc24d8010000      MOVUPS xmmword ptr [RSP + 0x1d8],XMM15
00d42756  440f11bc24e8010000      MOVUPS xmmword ptr [RSP + 0x1e8],XMM15
00d4275f  488d0d5a7d1f00          LEA RCX,[0xf3a4c0]
00d42766  48898c24d8010000        MOV qword ptr [RSP + 0x1d8],RCX
00d4276e  488d151b31db00          LEA RDX,[0x1af5890]
00d42775  48899424e0010000        MOV qword ptr [RSP + 0x1e0],RDX
00d4277d  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d42785  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00d4278d  e88ed56cff              CALL 0x0040fd20
00d42792  488d0d277d1f00          LEA RCX,[0xf3a4c0]
00d42799  48898c24e8010000        MOV qword ptr [RSP + 0x1e8],RCX
00d427a1  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00d427a9  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00d427b1  488d9c24d8010000        LEA RBX,[RSP + 0x1d8]
00d427b9  bf02000000              MOV EDI,0x2
00d427be  4889f9                  MOV RCX,RDI
00d427c1  e87a21d9ff              CALL 0x00ad4940
00d427c6  440f11bc24f8010000      MOVUPS xmmword ptr [RSP + 0x1f8],XMM15
00d427cf  440f11bc2408020000      MOVUPS xmmword ptr [RSP + 0x208],XMM15
00d427d8  440f11bc2418020000      MOVUPS xmmword ptr [RSP + 0x218],XMM15
00d427e1  488dbc2428020000        LEA RDI,[RSP + 0x228]
00d427e9  488d7fd0                LEA RDI,[RDI + -0x30]
00d427ed  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d427f6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d427ff  90                      NOP
00d42800  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d42805  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4280a  e8251b73ff              CALL 0x00474334
00d4280f  488b6d00                MOV RBP,qword ptr [RBP]
00d42813  488d8c2428020000        LEA RCX,[RSP + 0x228]
00d4281b  48898c2408020000        MOV qword ptr [RSP + 0x208],RCX
00d42823  e8d87d71ff              CALL 0x0045a600
00d42828  89842404020000          MOV dword ptr [RSP + 0x204],EAX
00d4282f  90                      NOP
00d42830  488d0589813000          LEA RAX,[0x104a9c0]
00d42837  488d9c24f8010000        LEA RBX,[RSP + 0x1f8]
00d4283f  488d0d0a043b00          LEA RCX,[0x10f2c50]
00d42846  bf06000000              MOV EDI,0x6
00d4284b  e810566dff              CALL 0x00417e60
00d42850  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d42854  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d42858  48ffc3                  INC RBX
00d4285b  488b10                  MOV RDX,qword ptr [RAX]
00d4285e  6690                    NOP
00d42860  4839d9                  CMP RCX,RBX
00d42863  7350                    JNC 0x00d428b5
00d42865  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00d4286d  4889d0                  MOV RAX,RDX
00d42870  bf01000000              MOV EDI,0x1
00d42875  488d35447c1f00          LEA RSI,[0xf3a4c0]
00d4287c  0f1f4000                NOP dword ptr [RAX]
00d42880  e85b2e71ff              CALL 0x004556e0
00d42885  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00d4288d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d42891  833d486d550100          CMP dword ptr [0x022995e0],0x0
00d42898  740f                    JZ 0x00d428a9
00d4289a  e8211473ff              CALL 0x00473cc0
00d4289f  498903                  MOV qword ptr [R11],RAX
00d428a2  488b32                  MOV RSI,qword ptr [RDX]
00d428a5  49897308                MOV qword ptr [R11 + 0x8],RSI
00d428a9  488902                  MOV qword ptr [RDX],RAX
00d428ac  4889c1                  MOV RCX,RAX
00d428af  4889d0                  MOV RAX,RDX
00d428b2  4889ca                  MOV RDX,RCX
00d428b5  48895808                MOV qword ptr [RAX + 0x8],RBX
00d428b9  488d73ff                LEA RSI,[RBX + -0x1]
00d428bd  48c1e604                SHL RSI,0x4
00d428c1  48c744320801000000      MOV qword ptr [RDX + RSI*0x1 + 0x8],0x1
00d428ca  833d0f6d550100          CMP dword ptr [0x022995e0],0x0
00d428d1  740c                    JZ 0x00d428df
00d428d3  4c8b0416                MOV R8,qword ptr [RSI + RDX*0x1]
00d428d7  e8c41373ff              CALL 0x00473ca0
00d428dc  4d8903                  MOV qword ptr [R11],R8
00d428df  4c8d05cab4da00          LEA R8,[0x1aeddb0]
00d428e6  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d428ea  90                      NOP
00d428eb  488d05ce803000          LEA RAX,[0x104a9c0]
00d428f2  488d9c24f8010000        LEA RBX,[RSP + 0x1f8]
00d428fa  488d0d971d3b00          LEA RCX,[0x10f4698]
00d42901  bf07000000              MOV EDI,0x7
00d42906  e855556dff              CALL 0x00417e60
00d4290b  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d4290f  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d42913  48ffc3                  INC RBX
00d42916  488b10                  MOV RDX,qword ptr [RAX]
00d42919  4839d9                  CMP RCX,RBX
00d4291c  734c                    JNC 0x00d4296a
00d4291e  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00d42926  4889d0                  MOV RAX,RDX
00d42929  bf01000000              MOV EDI,0x1
00d4292e  488d358b7b1f00          LEA RSI,[0xf3a4c0]
00d42935  e8a62d71ff              CALL 0x004556e0
00d4293a  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00d42942  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d42946  833d936c550100          CMP dword ptr [0x022995e0],0x0
00d4294d  740f                    JZ 0x00d4295e
00d4294f  e86c1373ff              CALL 0x00473cc0
00d42954  498903                  MOV qword ptr [R11],RAX
00d42957  488b0a                  MOV RCX,qword ptr [RDX]
00d4295a  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d4295e  488902                  MOV qword ptr [RDX],RAX
00d42961  4889c1                  MOV RCX,RAX
00d42964  4889d0                  MOV RAX,RDX
00d42967  4889ca                  MOV RDX,RCX
00d4296a  48895808                MOV qword ptr [RAX + 0x8],RBX
00d4296e  488d43ff                LEA RAX,[RBX + -0x1]
00d42972  48c1e004                SHL RAX,0x4
00d42976  488b8c24b0030000        MOV RCX,qword ptr [RSP + 0x3b0]
00d4297e  48894c0208              MOV qword ptr [RDX + RAX*0x1 + 0x8],RCX
00d42983  833d566c550100          CMP dword ptr [0x022995e0],0x0
00d4298a  750a                    JNZ 0x00d42996
00d4298c  488b8c24a8030000        MOV RCX,qword ptr [RSP + 0x3a8]
00d42994  eb18                    JMP 0x00d429ae
00d42996  e8251373ff              CALL 0x00473cc0
00d4299b  488b8c24a8030000        MOV RCX,qword ptr [RSP + 0x3a8]
00d429a3  49890b                  MOV qword ptr [R11],RCX
00d429a6  488b1c10                MOV RBX,qword ptr [RAX + RDX*0x1]
00d429aa  49895b08                MOV qword ptr [R11 + 0x8],RBX
00d429ae  48890c02                MOV qword ptr [RDX + RAX*0x1],RCX
00d429b2  e8495979ff              CALL 0x004d8300
00d429b7  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00d429bf  48899c24c8010000        MOV qword ptr [RSP + 0x1c8],RBX
00d429c7  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00d429cf  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00d429d7  90                      NOP
00d429d8  480fbae03f              BT RAX,0x3f
00d429dd  7315                    JNC 0x00d429f4
00d429df  48d1e0                  SHL RAX,0x1
00d429e2  48c1e81f                SHR RAX,0x1f
00d429e6  48b9807fb1d70d000000    MOV RCX,0xdd7b17f80
00d429f0  488d1c01                LEA RBX,[RCX + RAX*0x1]
00d429f4  48b900096e88f1ffffff    MOV RCX,-0xe7791f700
00d429fe  488d0419                LEA RAX,[RCX + RBX*0x1]
00d42a02  bb0a000000              MOV EBX,0xa
00d42a07  e854a774ff              CALL 0x0048d160
00d42a0c  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00d42a14  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d42a19  488d0d0b643a00          LEA RCX,[0x10e8e2b]
00d42a20  bf02000000              MOV EDI,0x2
00d42a25  488d05947f3000          LEA RAX,[0x104a9c0]
00d42a2c  488d9c24f8010000        LEA RBX,[RSP + 0x1f8]
00d42a34  e827546dff              CALL 0x00417e60
00d42a39  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d42a3d  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d42a41  48ffc3                  INC RBX
00d42a44  488b10                  MOV RDX,qword ptr [RAX]
00d42a47  4839d9                  CMP RCX,RBX
00d42a4a  734f                    JNC 0x00d42a9b
00d42a4c  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00d42a54  4889d0                  MOV RAX,RDX
00d42a57  bf01000000              MOV EDI,0x1
00d42a5c  488d355d7a1f00          LEA RSI,[0xf3a4c0]
00d42a63  e8782c71ff              CALL 0x004556e0
00d42a68  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00d42a70  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d42a74  833d656b550100          CMP dword ptr [0x022995e0],0x0
00d42a7b  7412                    JZ 0x00d42a8f
00d42a7d  0f1f00                  NOP dword ptr [RAX]
00d42a80  e83b1273ff              CALL 0x00473cc0
00d42a85  498903                  MOV qword ptr [R11],RAX
00d42a88  488b0a                  MOV RCX,qword ptr [RDX]
00d42a8b  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d42a8f  488902                  MOV qword ptr [RDX],RAX
00d42a92  4889c1                  MOV RCX,RAX
00d42a95  4889d0                  MOV RAX,RDX
00d42a98  4889ca                  MOV RDX,RCX
00d42a9b  48895808                MOV qword ptr [RAX + 0x8],RBX
00d42a9f  488d4bff                LEA RCX,[RBX + -0x1]
00d42aa3  48c1e104                SHL RCX,0x4
00d42aa7  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00d42aac  4889740a08              MOV qword ptr [RDX + RCX*0x1 + 0x8],RSI
00d42ab1  833d286b550100          CMP dword ptr [0x022995e0],0x0
00d42ab8  750a                    JNZ 0x00d42ac4
00d42aba  488bb424a0000000        MOV RSI,qword ptr [RSP + 0xa0]
00d42ac2  eb18                    JMP 0x00d42adc
00d42ac4  e8f71173ff              CALL 0x00473cc0
00d42ac9  488bb424a0000000        MOV RSI,qword ptr [RSP + 0xa0]
00d42ad1  498933                  MOV qword ptr [R11],RSI
00d42ad4  488b3c0a                MOV RDI,qword ptr [RDX + RCX*0x1]
00d42ad8  49897b08                MOV qword ptr [R11 + 0x8],RDI
00d42adc  4889340a                MOV qword ptr [RDX + RCX*0x1],RSI
00d42ae0  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00d42ae8  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00d42af0  e82b52fdff              CALL 0x00d17d20
00d42af5  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d42afd  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d42b02  488d0da3023b00          LEA RCX,[0x10f2dac]
00d42b09  bf06000000              MOV EDI,0x6
00d42b0e  488d05ab7e3000          LEA RAX,[0x104a9c0]
00d42b15  488d9c24f8010000        LEA RBX,[RSP + 0x1f8]
00d42b1d  0f1f00                  NOP dword ptr [RAX]
00d42b20  e83b536dff              CALL 0x00417e60
00d42b25  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d42b29  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d42b2d  48ffc3                  INC RBX
00d42b30  488b10                  MOV RDX,qword ptr [RAX]
00d42b33  4839d9                  CMP RCX,RBX
00d42b36  734c                    JNC 0x00d42b84
00d42b38  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00d42b40  4889d0                  MOV RAX,RDX
00d42b43  bf01000000              MOV EDI,0x1
00d42b48  488d3571791f00          LEA RSI,[0xf3a4c0]
00d42b4f  e88c2b71ff              CALL 0x004556e0
00d42b54  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00d42b5c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d42b60  833d796a550100          CMP dword ptr [0x022995e0],0x0
00d42b67  740f                    JZ 0x00d42b78
00d42b69  e8521173ff              CALL 0x00473cc0
00d42b6e  498903                  MOV qword ptr [R11],RAX
00d42b71  488b0a                  MOV RCX,qword ptr [RDX]
00d42b74  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d42b78  488902                  MOV qword ptr [RDX],RAX
00d42b7b  4889c1                  MOV RCX,RAX
00d42b7e  4889d0                  MOV RAX,RDX
00d42b81  4889ca                  MOV RDX,RCX
00d42b84  48895808                MOV qword ptr [RAX + 0x8],RBX
00d42b88  488d4bff                LEA RCX,[RBX + -0x1]
00d42b8c  48c1e104                SHL RCX,0x4
00d42b90  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00d42b95  4889740a08              MOV qword ptr [RDX + RCX*0x1 + 0x8],RSI
00d42b9a  833d3f6a550100          CMP dword ptr [0x022995e0],0x0
00d42ba1  750a                    JNZ 0x00d42bad
00d42ba3  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00d42bab  eb18                    JMP 0x00d42bc5
00d42bad  e80e1173ff              CALL 0x00473cc0
00d42bb2  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00d42bba  498933                  MOV qword ptr [R11],RSI
00d42bbd  488b3c11                MOV RDI,qword ptr [RCX + RDX*0x1]
00d42bc1  49897b08                MOV qword ptr [R11 + 0x8],RDI
00d42bc5  4889340a                MOV qword ptr [RDX + RCX*0x1],RSI
00d42bc9  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00d42bd1  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00d42bd9  e84258fdff              CALL 0x00d18420
00d42bde  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d42be6  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d42beb  488d0dc26e3a00          LEA RCX,[0x10e9ab4]
00d42bf2  bf03000000              MOV EDI,0x3
00d42bf7  488d05c27d3000          LEA RAX,[0x104a9c0]
00d42bfe  488d9c24f8010000        LEA RBX,[RSP + 0x1f8]
00d42c06  e855526dff              CALL 0x00417e60
00d42c0b  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d42c0f  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d42c13  48ffc3                  INC RBX
00d42c16  488b10                  MOV RDX,qword ptr [RAX]
00d42c19  4839d9                  CMP RCX,RBX
00d42c1c  734c                    JNC 0x00d42c6a
00d42c1e  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00d42c26  4889d0                  MOV RAX,RDX
00d42c29  bf01000000              MOV EDI,0x1
00d42c2e  488d358b781f00          LEA RSI,[0xf3a4c0]
00d42c35  e8a62a71ff              CALL 0x004556e0
00d42c3a  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00d42c42  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d42c46  833d9369550100          CMP dword ptr [0x022995e0],0x0
00d42c4d  740f                    JZ 0x00d42c5e
00d42c4f  e86c1073ff              CALL 0x00473cc0
00d42c54  498903                  MOV qword ptr [R11],RAX
00d42c57  488b0a                  MOV RCX,qword ptr [RDX]
00d42c5a  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d42c5e  488902                  MOV qword ptr [RDX],RAX
00d42c61  4889c1                  MOV RCX,RAX
00d42c64  4889d0                  MOV RAX,RDX
00d42c67  4889ca                  MOV RDX,RCX
00d42c6a  48895808                MOV qword ptr [RAX + 0x8],RBX
00d42c6e  488d4bff                LEA RCX,[RBX + -0x1]
00d42c72  48c1e104                SHL RCX,0x4
00d42c76  488b742468              MOV RSI,qword ptr [RSP + 0x68]
00d42c7b  4889740a08              MOV qword ptr [RDX + RCX*0x1 + 0x8],RSI
00d42c80  833d5969550100          CMP dword ptr [0x022995e0],0x0
00d42c87  750a                    JNZ 0x00d42c93
00d42c89  488bb424c0000000        MOV RSI,qword ptr [RSP + 0xc0]
00d42c91  eb18                    JMP 0x00d42cab
00d42c93  e8281073ff              CALL 0x00473cc0
00d42c98  488bb424c0000000        MOV RSI,qword ptr [RSP + 0xc0]
00d42ca0  498933                  MOV qword ptr [R11],RSI
00d42ca3  488b3c0a                MOV RDI,qword ptr [RDX + RCX*0x1]
00d42ca7  49897b08                MOV qword ptr [R11 + 0x8],RDI
00d42cab  4889340a                MOV qword ptr [RDX + RCX*0x1],RSI
00d42caf  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00d42cb7  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00d42cbf  90                      NOP
00d42cc0  e85b84fdff              CALL 0x00d1b120
00d42cc5  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d42ccd  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d42cd2  488d0de5593b00          LEA RCX,[0x10f86be]
00d42cd9  bf0a000000              MOV EDI,0xa
00d42cde  488d05db7c3000          LEA RAX,[0x104a9c0]
00d42ce5  488d9c24f8010000        LEA RBX,[RSP + 0x1f8]
00d42ced  e86e516dff              CALL 0x00417e60
00d42cf2  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d42cf6  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d42cfa  48ffc3                  INC RBX
00d42cfd  488b10                  MOV RDX,qword ptr [RAX]
00d42d00  4839d9                  CMP RCX,RBX
00d42d03  7350                    JNC 0x00d42d55
00d42d05  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d42d0d  4889d0                  MOV RAX,RDX
00d42d10  bf01000000              MOV EDI,0x1
00d42d15  488d35a4771f00          LEA RSI,[0xf3a4c0]
00d42d1c  0f1f4000                NOP dword ptr [RAX]
00d42d20  e8bb2971ff              CALL 0x004556e0
00d42d25  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00d42d2d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d42d31  833da868550100          CMP dword ptr [0x022995e0],0x0
00d42d38  740f                    JZ 0x00d42d49
00d42d3a  e8810f73ff              CALL 0x00473cc0
00d42d3f  498903                  MOV qword ptr [R11],RAX
00d42d42  488b0a                  MOV RCX,qword ptr [RDX]
00d42d45  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d42d49  488902                  MOV qword ptr [RDX],RAX
00d42d4c  4889c1                  MOV RCX,RAX
00d42d4f  4889d0                  MOV RAX,RDX
00d42d52  4889ca                  MOV RDX,RCX
00d42d55  48895808                MOV qword ptr [RAX + 0x8],RBX
00d42d59  488d4bff                LEA RCX,[RBX + -0x1]
00d42d5d  48c1e104                SHL RCX,0x4
00d42d61  488b742460              MOV RSI,qword ptr [RSP + 0x60]
00d42d66  4889740a08              MOV qword ptr [RDX + RCX*0x1 + 0x8],RSI
00d42d6b  833d6e68550100          CMP dword ptr [0x022995e0],0x0
00d42d72  750c                    JNZ 0x00d42d80
00d42d74  488bb424b8000000        MOV RSI,qword ptr [RSP + 0xb8]
00d42d7c  eb1a                    JMP 0x00d42d98
00d42d80  e83b0f73ff              CALL 0x00473cc0
00d42d85  488bb424b8000000        MOV RSI,qword ptr [RSP + 0xb8]
00d42d8d  498933                  MOV qword ptr [R11],RSI
00d42d90  488b3c0a                MOV RDI,qword ptr [RDX + RCX*0x1]
00d42d94  49897b08                MOV qword ptr [R11 + 0x8],RDI
00d42d98  4889340a                MOV qword ptr [RDX + RCX*0x1],RSI
00d42d9c  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00d42da4  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00d42dac  e82f57fdff              CALL 0x00d184e0
00d42db1  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d42db9  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d42dbe  488d0d0cc13a00          LEA RCX,[0x10eeed1]
00d42dc5  bf05000000              MOV EDI,0x5
00d42dca  488d05ef7b3000          LEA RAX,[0x104a9c0]
00d42dd1  488d9c24f8010000        LEA RBX,[RSP + 0x1f8]
00d42dd9  e882506dff              CALL 0x00417e60
00d42dde  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d42de2  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d42de6  48ffc3                  INC RBX
00d42de9  488b10                  MOV RDX,qword ptr [RAX]
00d42dec  4839d9                  CMP RCX,RBX
00d42def  734c                    JNC 0x00d42e3d
00d42df1  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00d42df9  4889d0                  MOV RAX,RDX
00d42dfc  bf01000000              MOV EDI,0x1
00d42e01  488d35b8761f00          LEA RSI,[0xf3a4c0]
00d42e08  e8d32871ff              CALL 0x004556e0
00d42e0d  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00d42e15  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d42e19  833dc067550100          CMP dword ptr [0x022995e0],0x0
00d42e20  740f                    JZ 0x00d42e31
00d42e22  e8990e73ff              CALL 0x00473cc0
00d42e27  498903                  MOV qword ptr [R11],RAX
00d42e2a  488b0a                  MOV RCX,qword ptr [RDX]
00d42e2d  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d42e31  488902                  MOV qword ptr [RDX],RAX
00d42e34  4889c1                  MOV RCX,RAX
00d42e37  4889d0                  MOV RAX,RDX
00d42e3a  4889ca                  MOV RDX,RCX
00d42e3d  48895808                MOV qword ptr [RAX + 0x8],RBX
00d42e41  488d4bff                LEA RCX,[RBX + -0x1]
00d42e45  48c1e104                SHL RCX,0x4
00d42e49  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00d42e4e  4889740a08              MOV qword ptr [RDX + RCX*0x1 + 0x8],RSI
00d42e53  833d8667550100          CMP dword ptr [0x022995e0],0x0
00d42e5a  750a                    JNZ 0x00d42e66
00d42e5c  488bb424b0000000        MOV RSI,qword ptr [RSP + 0xb0]
00d42e64  eb18                    JMP 0x00d42e7e
00d42e66  e8550e73ff              CALL 0x00473cc0
00d42e6b  488bb424b0000000        MOV RSI,qword ptr [RSP + 0xb0]
00d42e73  498933                  MOV qword ptr [R11],RSI
00d42e76  488b3c0a                MOV RDI,qword ptr [RDX + RCX*0x1]
00d42e7a  49897b08                MOV qword ptr [R11 + 0x8],RDI
00d42e7e  4889340a                MOV qword ptr [RDX + RCX*0x1],RSI
00d42e82  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00d42e8a  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00d42e92  e8897cfdff              CALL 0x00d1ab20
00d42e97  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d42e9f  90                      NOP
00d42ea0  4883fb10                CMP RBX,0x10
00d42ea4  7c05                    JL 0x00d42eab
00d42ea6  bb10000000              MOV EBX,0x10
00d42eab  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d42eb3  488d05067b3000          LEA RAX,[0x104a9c0]
00d42eba  488d0df1fe3a00          LEA RCX,[0x10f2db2]
00d42ec1  bf06000000              MOV EDI,0x6
00d42ec6  488d9c24f8010000        LEA RBX,[RSP + 0x1f8]
00d42ece  e88d4f6dff              CALL 0x00417e60
00d42ed3  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d42ed7  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d42edb  48ffc3                  INC RBX
00d42ede  488b10                  MOV RDX,qword ptr [RAX]
00d42ee1  4839d9                  CMP RCX,RBX
00d42ee4  734f                    JNC 0x00d42f35
00d42ee6  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00d42eee  4889d0                  MOV RAX,RDX
00d42ef1  bf01000000              MOV EDI,0x1
00d42ef6  488d35c3751f00          LEA RSI,[0xf3a4c0]
00d42efd  0f1f00                  NOP dword ptr [RAX]
00d42f00  e8db2771ff              CALL 0x004556e0
00d42f05  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00d42f0d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d42f11  833dc866550100          CMP dword ptr [0x022995e0],0x0
00d42f18  740f                    JZ 0x00d42f29
00d42f1a  e8a10d73ff              CALL 0x00473cc0
00d42f1f  498903                  MOV qword ptr [R11],RAX
00d42f22  488b0a                  MOV RCX,qword ptr [RDX]
00d42f25  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d42f29  488902                  MOV qword ptr [RDX],RAX
00d42f2c  4889c1                  MOV RCX,RAX
00d42f2f  4889d0                  MOV RAX,RDX
00d42f32  4889ca                  MOV RDX,RCX
00d42f35  48895808                MOV qword ptr [RAX + 0x8],RBX
00d42f39  488d4bff                LEA RCX,[RBX + -0x1]
00d42f3d  48c1e104                SHL RCX,0x4
00d42f41  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00d42f49  4889740a08              MOV qword ptr [RDX + RCX*0x1 + 0x8],RSI
00d42f4e  833d8b66550100          CMP dword ptr [0x022995e0],0x0
00d42f55  750b                    JNZ 0x00d42f62
00d42f57  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00d42f5f  90                      NOP
00d42f60  eb18                    JMP 0x00d42f7a
00d42f62  e8590d73ff              CALL 0x00473cc0
00d42f67  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00d42f6f  498933                  MOV qword ptr [R11],RSI
00d42f72  488b3c11                MOV RDI,qword ptr [RCX + RDX*0x1]
00d42f76  49897b08                MOV qword ptr [R11 + 0x8],RDI
00d42f7a  4889340a                MOV qword ptr [RDX + RCX*0x1],RSI
00d42f7e  488d0528973b00          LEA RAX,[0x10fc6ad]
00d42f85  bb0e000000              MOV EBX,0xe
00d42f8a  e8b1f5ffff              CALL 0x00d42540
00d42f8f  488d1d2a5e5501          LEA RBX,[0x2298dc0]
00d42f96  4889c1                  MOV RCX,RAX
00d42f99  488d0510d8db00          LEA RAX,[0x1b007b0]
00d42fa0  e8bbba7fff              CALL 0x0053ea60
00d42fa5  48898c2478030000        MOV qword ptr [RSP + 0x378],RCX
00d42fad  c644244701              MOV byte ptr [RSP + 0x47],0x1
00d42fb2  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d42fba  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00d42fc2  488d352e6f3a00          LEA RSI,[0x10e9ef7]
00d42fc9  41b804000000            MOV R8D,0x4
00d42fcf  e86c52fcff              CALL 0x00d08240
00d42fd4  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00d42fdc  488d8424f8010000        LEA RAX,[RSP + 0x1f8]
00d42fe4  e817b284ff              CALL 0x0058e200
00d42fe9  e832cd6cff              CALL 0x0040fd20
00d42fee  488d1dcb741f00          LEA RBX,[0xf3a4c0]
00d42ff5  4889c1                  MOV RCX,RAX
00d42ff8  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00d43000  e87b55fcff              CALL 0x00d08580
00d43005  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00d4300d  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d43011  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d43015  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00d4301d  90                      NOP
00d4301e  90                      NOP
00d4301f  bb0c000000              MOV EBX,0xc
00d43024  488d05726b3b00          LEA RAX,[0x10f9b9d]
00d4302b  e8d0e29fff              CALL 0x00741300
00d43030  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d43038  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00d43040  488d05b9a72000          LEA RAX,[0xf4d800]
00d43047  e834f36cff              CALL 0x00412380
00d4304c  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d43054  48c7400821000000        MOV qword ptr [RAX + 0x8],0x21
00d4305c  488d0d62203d00          LEA RCX,[0x11150c5]
00d43063  488908                  MOV qword ptr [RAX],RCX
00d43066  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00d4306e  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d43076  488bbc2498000000        MOV RDI,qword ptr [RSP + 0x98]
00d4307e  488d05db582f00          LEA RAX,[0x1038960]
00d43085  e8d64d6dff              CALL 0x00417e60
00d4308a  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d43092  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4309a  833d3f65550100          CMP dword ptr [0x022995e0],0x0
00d430a1  750a                    JNZ 0x00d430ad
00d430a3  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d430ab  eb17                    JMP 0x00d430c4
00d430ad  e80e0c73ff              CALL 0x00473cc0
00d430b2  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d430ba  49890b                  MOV qword ptr [R11],RCX
00d430bd  488b10                  MOV RDX,qword ptr [RAX]
00d430c0  49895308                MOV qword ptr [R11 + 0x8],RDX
00d430c4  488908                  MOV qword ptr [RAX],RCX
00d430c7  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00d430cf  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d430d3  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d430d7  48899424d8000000        MOV qword ptr [RSP + 0xd8],RDX
00d430df  90                      NOP
00d430e0  90                      NOP
00d430e1  488d051de53b00          LEA RAX,[0x1101605]
00d430e8  bb12000000              MOV EBX,0x12
00d430ed  e80ee29fff              CALL 0x00741300
00d430f2  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d430fa  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00d43102  488d05f7a62000          LEA RAX,[0xf4d800]
00d43109  e872f26cff              CALL 0x00412380
00d4310e  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d43116  48c7400811000000        MOV qword ptr [RAX + 0x8],0x11
00d4311e  488d0dacd03b00          LEA RCX,[0x11001d1]
00d43125  488908                  MOV qword ptr [RAX],RCX
00d43128  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00d43130  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d43138  488bbc2498000000        MOV RDI,qword ptr [RSP + 0x98]
00d43140  488d0519582f00          LEA RAX,[0x1038960]
00d43147  e8144d6dff              CALL 0x00417e60
00d4314c  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d43154  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4315c  833d7d64550100          CMP dword ptr [0x022995e0],0x0
00d43163  750a                    JNZ 0x00d4316f
00d43165  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d4316d  eb17                    JMP 0x00d43186
00d4316f  e84c0b73ff              CALL 0x00473cc0
00d43174  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d4317c  49890b                  MOV qword ptr [R11],RCX
00d4317f  488b10                  MOV RDX,qword ptr [RAX]
00d43182  49895308                MOV qword ptr [R11 + 0x8],RDX
00d43186  488908                  MOV qword ptr [RAX],RCX
00d43189  48c784248801000000000000  MOV qword ptr [RSP + 0x188],0x0
00d43195  488d05446e2900          LEA RAX,[0xfd9fe0]
00d4319c  0f1f4000                NOP dword ptr [RAX]
00d431a0  e8dbf16cff              CALL 0x00412380
00d431a5  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d431ad  488d0d0c26feff          LEA RCX,[0xd257c0]
00d431b4  488908                  MOV qword ptr [RAX],RCX
00d431b7  488d0542ff2a00          LEA RAX,[0xff3100]
00d431be  6690                    NOP
00d431c0  e8bbf16cff              CALL 0x00412380
00d431c5  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d431cd  48894808                MOV qword ptr [RAX + 0x8],RCX
00d431d1  833d0864550100          CMP dword ptr [0x022995e0],0x0
00d431d8  750a                    JNZ 0x00d431e4
00d431da  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d431e2  eb10                    JMP 0x00d431f4
00d431e4  e8b70a73ff              CALL 0x00473ca0
00d431e9  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d431f1  498913                  MOV qword ptr [R11],RDX
00d431f4  488910                  MOV qword ptr [RAX],RDX
00d431f7  48c740180e000000        MOV qword ptr [RAX + 0x18],0xe
00d431ff  488d15a7943b00          LEA RDX,[0x10fc6ad]
00d43206  48895010                MOV qword ptr [RAX + 0x10],RDX
00d4320a  833dcf63550100          CMP dword ptr [0x022995e0],0x0
00d43211  750d                    JNZ 0x00d43220
00d43213  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d4321b  eb1b                    JMP 0x00d43238
00d43220  e89b0a73ff              CALL 0x00473cc0
00d43225  498903                  MOV qword ptr [R11],RAX
00d43228  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d43230  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d43234  4d894308                MOV qword ptr [R11 + 0x8],R8
00d43238  48894208                MOV qword ptr [RDX + 0x8],RAX
00d4323c  4889942488010000        MOV qword ptr [RSP + 0x188],RDX
00d43244  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d4324c  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d43253  4c8d4301                LEA R8,[RBX + 0x1]
00d43257  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d4325e  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d43265  4c39c1                  CMP RCX,R8
00d43268  7327                    JNC 0x00d43291
00d4326a  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00d43272  4c89c3                  MOV RBX,R8
00d43275  bf01000000              MOV EDI,0x1
00d4327a  488d359f152400          LEA RSI,[0xf84820]
00d43281  e85a2471ff              CALL 0x004556e0
00d43286  4989d8                  MOV R8,RBX
00d43289  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d43291  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00d43299  4c89842490000000        MOV qword ptr [RSP + 0x90],R8
00d432a1  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d432a9  4929d8                  SUB R8,RBX
00d432ac  4989d9                  MOV R9,RBX
00d432af  4829cb                  SUB RBX,RCX
00d432b2  49c1e103                SHL R9,0x3
00d432b6  48c1fb3f                SAR RBX,0x3f
00d432ba  4921d9                  AND R9,RBX
00d432bd  4a8d1c08                LEA RBX,[RAX + R9*0x1]
00d432c1  488dbc2488010000        LEA RDI,[RSP + 0x188]
00d432c9  be01000000              MOV ESI,0x1
00d432ce  488d054b152400          LEA RAX,[0xf84820]
00d432d5  4c89c1                  MOV RCX,R8
00d432d8  e883596dff              CALL 0x00418c60
00d432dd  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d432e5  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00d432ed  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d432f4  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00d432fc  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d43303  833dd662550100          CMP dword ptr [0x022995e0],0x0
00d4330a  750a                    JNZ 0x00d43316
00d4330c  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d43314  eb1b                    JMP 0x00d43331
00d43316  e8a50973ff              CALL 0x00473cc0
00d4331b  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d43323  49890b                  MOV qword ptr [R11],RCX
00d43326  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d4332d  49895308                MOV qword ptr [R11 + 0x8],RDX
00d43331  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d43338  e82372fcff              CALL 0x00d0a560
00d4333d  0f1f00                  NOP dword ptr [RAX]
00d43340  4885ff                  TEST RDI,RDI
00d43343  0f8433010000            JZ 0x00d4347c
00d43349  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d4334d  4889f0                  MOV RAX,RSI
00d43350  ffd1                    CALL RCX
00d43352  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d4335a  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00d43362  488d05b78f2000          LEA RAX,[0xf4c320]
00d43369  e812f06cff              CALL 0x00412380
00d4336e  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d43376  488d0d43711f00          LEA RCX,[0xf3a4c0]
00d4337d  488908                  MOV qword ptr [RAX],RCX
00d43380  488d151925db00          LEA RDX,[0x1af58a0]
00d43387  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4338b  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d43393  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00d4339b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d433a0  e87bc96cff              CALL 0x0040fd20
00d433a5  488d0d14711f00          LEA RCX,[0xf3a4c0]
00d433ac  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d433b4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d433b8  833d2162550100          CMP dword ptr [0x022995e0],0x0
00d433bf  90                      NOP
00d433c0  7410                    JZ 0x00d433d2
00d433c2  e8f90873ff              CALL 0x00473cc0
00d433c7  498903                  MOV qword ptr [R11],RAX
00d433ca  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d433ce  4d894308                MOV qword ptr [R11 + 0x8],R8
00d433d2  48894218                MOV qword ptr [RDX + 0x18],RAX
00d433d6  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00d433de  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00d433e6  4889d1                  MOV RCX,RDX
00d433e9  bf02000000              MOV EDI,0x2
00d433ee  4889fe                  MOV RSI,RDI
00d433f1  e8aa8afdff              CALL 0x00d1bea0
00d433f6  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d433fe  4c8b02                  MOV R8,qword ptr [RDX]
00d43401  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00d43405  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d43409  4c898424a8010000        MOV qword ptr [RSP + 0x1a8],R8
00d43411  4c898c24b0010000        MOV qword ptr [RSP + 0x1b0],R9
00d43419  48899424b8010000        MOV qword ptr [RSP + 0x1b8],RDX
00d43421  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00d4342a  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d43433  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d43438  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00d43440  4c8b02                  MOV R8,qword ptr [RDX]
00d43443  41ffd0                  CALL R8
00d43446  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d4344b  488bbc2498010000        MOV RDI,qword ptr [RSP + 0x198]
00d43453  488bb424a0010000        MOV RSI,qword ptr [RSP + 0x1a0]
00d4345b  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d43463  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00d4346b  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d43473  4881c480030000          ADD RSP,0x380
00d4347a  5d                      POP RBP
00d4347b  c3                      RET
00d4347c  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d43481  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d43489  488d3d90d71d00          LEA RDI,[0xf20c20]
00d43490  488bb42490010000        MOV RSI,qword ptr [RSP + 0x190]
00d43498  e8637f7dff              CALL 0x0051b400
00d4349d  0f1f00                  NOP dword ptr [RAX]
00d434a0  4885c0                  TEST RAX,RAX
00d434a3  0f8549020000            JNZ 0x00d436f2
00d434a9  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00d434b1  48833900                CMP qword ptr [RCX],0x0
00d434b5  0f8418010000            JZ 0x00d435d3
00d434bb  488d055e8e2000          LEA RAX,[0xf4c320]
00d434c2  e8b9ee6cff              CALL 0x00412380
00d434c7  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d434cf  488d0dea6f1f00          LEA RCX,[0xf3a4c0]
00d434d6  488908                  MOV qword ptr [RAX],RCX
00d434d9  488d15e023db00          LEA RDX,[0x1af58c0]
00d434e0  48895008                MOV qword ptr [RAX + 0x8],RDX
00d434e4  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00d434ec  31c0                    XOR EAX,EAX
00d434ee  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d434f3  e8086371ff              CALL 0x00459800
00d434f8  e823c86cff              CALL 0x0040fd20
00d434fd  488d0dbc6f1f00          LEA RCX,[0xf3a4c0]
00d43504  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d4350c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d43510  833dc960550100          CMP dword ptr [0x022995e0],0x0
00d43517  7410                    JZ 0x00d43529
00d43519  e8a20773ff              CALL 0x00473cc0
00d4351e  498903                  MOV qword ptr [R11],RAX
00d43521  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d43525  4d894308                MOV qword ptr [R11 + 0x8],R8
00d43529  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4352d  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00d43535  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00d4353d  4889d1                  MOV RCX,RDX
00d43540  bf02000000              MOV EDI,0x2
00d43545  4889fe                  MOV RSI,RDI
00d43548  e85389fdff              CALL 0x00d1bea0
00d4354d  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d43555  4c8b02                  MOV R8,qword ptr [RDX]
00d43558  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00d4355c  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d43560  4c898424a8010000        MOV qword ptr [RSP + 0x1a8],R8
00d43568  4c898c24b0010000        MOV qword ptr [RSP + 0x1b0],R9
00d43570  48899424b8010000        MOV qword ptr [RSP + 0x1b8],RDX
00d43578  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00d43581  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d4358a  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d4358f  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00d43597  4c8b02                  MOV R8,qword ptr [RDX]
00d4359a  41ffd0                  CALL R8
00d4359d  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d435a2  488bbc2498010000        MOV RDI,qword ptr [RSP + 0x198]
00d435aa  488bb424a0010000        MOV RSI,qword ptr [RSP + 0x1a0]
00d435b2  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d435ba  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00d435c2  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d435ca  4881c480030000          ADD RSP,0x380
00d435d1  5d                      POP RBP
00d435d2  c3                      RET
00d435d3  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00d435db  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00d435e3  e87883fdff              CALL 0x00d1b960
00d435e8  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00d435f0  440f11bc24d8010000      MOVUPS xmmword ptr [RSP + 0x1d8],XMM15
00d435f9  440f11bc24e8010000      MOVUPS xmmword ptr [RSP + 0x1e8],XMM15
00d43602  488d0db76e1f00          LEA RCX,[0xf3a4c0]
00d43609  48898c24d8010000        MOV qword ptr [RSP + 0x1d8],RCX
00d43611  488d15b822db00          LEA RDX,[0x1af58d0]
00d43618  48899424e0010000        MOV qword ptr [RSP + 0x1e0],RDX
00d43620  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00d43628  31c0                    XOR EAX,EAX
00d4362a  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d4362f  e8cc6171ff              CALL 0x00459800
00d43634  e8e7c66cff              CALL 0x0040fd20
00d43639  488d0d806e1f00          LEA RCX,[0xf3a4c0]
00d43640  48898c24e8010000        MOV qword ptr [RSP + 0x1e8],RCX
00d43648  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00d43650  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00d43658  488d9c24d8010000        LEA RBX,[RSP + 0x1d8]
00d43660  b902000000              MOV ECX,0x2
00d43665  4889cf                  MOV RDI,RCX
00d43668  e8d312d9ff              CALL 0x00ad4940
00d4366d  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00d43675  488b11                  MOV RDX,qword ptr [RCX]
00d43678  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00d4367c  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00d43680  48899424a8010000        MOV qword ptr [RSP + 0x1a8],RDX
00d43688  4889b424b0010000        MOV qword ptr [RSP + 0x1b0],RSI
00d43690  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00d43698  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00d436a1  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d436aa  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d436af  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00d436b7  488b0a                  MOV RCX,qword ptr [RDX]
00d436ba  ffd1                    CALL RCX
00d436bc  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d436c1  488bbc2498010000        MOV RDI,qword ptr [RSP + 0x198]
00d436c9  488bb424a0010000        MOV RSI,qword ptr [RSP + 0x1a0]
00d436d1  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d436d9  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00d436e1  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d436e9  4881c480030000          ADD RSP,0x380
00d436f0  5d                      POP RBP
00d436f1  c3                      RET
00d436f2  488d05278c2000          LEA RAX,[0xf4c320]
00d436f9  e882ec6cff              CALL 0x00412380
00d436fe  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d43706  488d0db36d1f00          LEA RCX,[0xf3a4c0]
00d4370d  488908                  MOV qword ptr [RAX],RCX
00d43710  488d159921db00          LEA RDX,[0x1af58b0]
00d43717  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4371b  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00d43723  31c0                    XOR EAX,EAX
00d43725  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d4372a  e8d16071ff              CALL 0x00459800
00d4372f  e8ecc56cff              CALL 0x0040fd20
00d43734  488d0d856d1f00          LEA RCX,[0xf3a4c0]
00d4373b  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d43743  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d43747  833d925e550100          CMP dword ptr [0x022995e0],0x0
00d4374e  7410                    JZ 0x00d43760
00d43750  e86b0573ff              CALL 0x00473cc0
00d43755  498903                  MOV qword ptr [R11],RAX
00d43758  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d4375c  4d894308                MOV qword ptr [R11 + 0x8],R8
00d43760  48894218                MOV qword ptr [RDX + 0x18],RAX
00d43764  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00d4376c  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00d43774  4889d1                  MOV RCX,RDX
00d43777  bf02000000              MOV EDI,0x2
00d4377c  4889fe                  MOV RSI,RDI
00d4377f  90                      NOP
00d43780  e81b87fdff              CALL 0x00d1bea0
00d43785  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d4378d  4c8b02                  MOV R8,qword ptr [RDX]
00d43790  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00d43794  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d43798  4c898424a8010000        MOV qword ptr [RSP + 0x1a8],R8
00d437a0  4c898c24b0010000        MOV qword ptr [RSP + 0x1b0],R9
00d437a8  48899424b8010000        MOV qword ptr [RSP + 0x1b8],RDX
00d437b0  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00d437b9  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d437c2  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d437c7  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00d437cf  4c8b02                  MOV R8,qword ptr [RDX]
00d437d2  41ffd0                  CALL R8
00d437d5  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d437da  488bbc2498010000        MOV RDI,qword ptr [RSP + 0x198]
00d437e2  488bb424a0010000        MOV RSI,qword ptr [RSP + 0x1a0]
00d437ea  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d437f2  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00d437fa  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d43802  4881c480030000          ADD RSP,0x380
00d43809  5d                      POP RBP
00d4380a  c3                      RET
00d43846  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4384b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d43850  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d43855  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d4385a  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d4385f  90                      NOP
00d43860  e87be572ff              CALL 0x00471de0
00d43865  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4386a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d4386f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d43874  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d43879  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d4387e  6690                    NOP
00d43880  e9dbedffff              JMP 0x00d42660
