// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).CompletionsEvaluate.func1
// function_id: FUNC-0xdf7140
// entry: 0xdf7140  body_end(excl): 0xdf79e9
// instructions: 379

00df7140  4c8da42440fcffff        LEA R12,[RSP + -0x3c0]
00df7148  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df714c  0f868d080000            JBE 0x00df79df
00df7152  55                      PUSH RBP
00df7153  4889e5                  MOV RBP,RSP
00df7156  4881ec38040000          SUB RSP,0x438
00df715d  66440fd6bc2430040000    MOVQ qword ptr [RSP + 0x430],XMM15
00df7167  c68424ff00000000        MOV byte ptr [RSP + 0xff],0x0
00df716f  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00df7173  4889b424c8010000        MOV qword ptr [RSP + 0x1c8],RSI
00df717b  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00df717f  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00df7187  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00df718b  48899c2488010000        MOV qword ptr [RSP + 0x188],RBX
00df7193  488b7a20                MOV RDI,qword ptr [RDX + 0x20]
00df7197  4889bc2470010000        MOV qword ptr [RSP + 0x170],RDI
00df719f  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00df71a3  4c89842468010000        MOV qword ptr [RSP + 0x168],R8
00df71ab  488b5230                MOV RDX,qword ptr [RDX + 0x30]
00df71af  4889942400010000        MOV qword ptr [RSP + 0x100],RDX
00df71b7  4c8d0dfa97bc00          LEA R9,[0x19c09b8]
00df71be  4c898c2430040000        MOV qword ptr [RSP + 0x430],R9
00df71c6  c68424ff00000001        MOV byte ptr [RSP + 0xff],0x1
00df71ce  4c8b8ec0000000          MOV R9,qword ptr [RSI + 0xc0]
00df71d5  410fb609                MOVZX ECX,byte ptr [R9]
00df71d9  e862e2ffff              CALL 0x00df5440
00df71de  6690                    NOP
00df71e0  84c0                    TEST AL,AL
00df71e2  0f8420010000            JZ 0x00df7308
00df71e8  440f11bc24e0010000      MOVUPS xmmword ptr [RSP + 0x1e0],XMM15
00df71f1  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00df71fa  440f11bc2400020000      MOVUPS xmmword ptr [RSP + 0x200],XMM15
00df7203  488dbc2420030000        LEA RDI,[RSP + 0x320]
00df720b  488d7fd0                LEA RDI,[RDI + -0x30]
00df720f  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00df7218  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00df7220  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df7225  488d6c24f0              LEA RBP,[RSP + -0x10]
00df722a  e81cd167ff              CALL 0x0047434b
00df722f  488b6d00                MOV RBP,qword ptr [RBP]
00df7233  488d842420030000        LEA RAX,[RSP + 0x320]
00df723b  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00df7243  e8b83366ff              CALL 0x0045a600
00df7248  898424ec010000          MOV dword ptr [RSP + 0x1ec],EAX
00df724f  488d050a501900          LEA RAX,[0xf8c260]
00df7256  488d9c24e0010000        LEA RBX,[RSP + 0x1e0]
00df725e  488d0dea322f00          LEA RCX,[0x10ea54f]
00df7265  bf04000000              MOV EDI,0x4
00df726a  e8f10b62ff              CALL 0x00417e60
00df726f  48c7400804000000        MOV qword ptr [RAX + 0x8],0x4
00df7277  833d62234a0100          CMP dword ptr [0x022995e0],0x0
00df727e  6690                    NOP
00df7280  740b                    JZ 0x00df728d
00df7282  488b10                  MOV RDX,qword ptr [RAX]
00df7285  e816ca67ff              CALL 0x00473ca0
00df728a  498913                  MOV qword ptr [R11],RDX
00df728d  488d15bf322f00          LEA RDX,[0x10ea553]
00df7294  488910                  MOV qword ptr [RAX],RDX
00df7297  488d05c24f1900          LEA RAX,[0xf8c260]
00df729e  488d9c24e0010000        LEA RBX,[RSP + 0x1e0]
00df72a6  488d0d9f262f00          LEA RCX,[0x10e994c]
00df72ad  bf03000000              MOV EDI,0x3
00df72b2  e8a90b62ff              CALL 0x00417e60
00df72b7  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00df72bf  833d1a234a0100          CMP dword ptr [0x022995e0],0x0
00df72c6  740b                    JZ 0x00df72d3
00df72c8  488b10                  MOV RDX,qword ptr [RAX]
00df72cb  e8d0c967ff              CALL 0x00473ca0
00df72d0  498913                  MOV qword ptr [R11],RDX
00df72d3  488d1538b22f00          LEA RDX,[0x10f2512]
00df72da  488910                  MOV qword ptr [RAX],RDX
00df72dd  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00df72e5  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00df72e9  4c8b5218                MOV R10,qword ptr [RDX + 0x18]
00df72ed  4c89942460010000        MOV qword ptr [RSP + 0x160],R10
00df72f5  31c0                    XOR EAX,EAX
00df72f7  31c9                    XOR ECX,ECX
00df72f9  488d9c24f8000000        LEA RBX,[RSP + 0xf8]
00df7301  31f6                    XOR ESI,ESI
00df7303  e9be000000              JMP 0x00df73c6
00df7308  4889e7                  MOV RDI,RSP
00df730b  488bb424c8010000        MOV RSI,qword ptr [RSP + 0x1c8]
00df7313  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00df731c  0f1f4000                NOP dword ptr [RAX]
00df7320  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df7325  488d6c24f0              LEA RBP,[RSP + -0x10]
00df732a  e85bd367ff              CALL 0x0047468a
00df732f  488b6d00                MOV RBP,qword ptr [RBP]
00df7333  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00df733b  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00df7343  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00df734b  488bbc2468010000        MOV RDI,qword ptr [RSP + 0x168]
00df7353  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00df735b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df7360  e8db1c0000              CALL 0x00df9040
00df7365  c68424ff00000000        MOV byte ptr [RSP + 0xff],0x0
00df736d  e8ce360300              CALL 0x00e2aa40
00df7372  4881c438040000          ADD RSP,0x438
00df7379  5d                      POP RBP
00df737a  c3                      RET
00df737b  488db42410020000        LEA RSI,[RSP + 0x210]
00df7383  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df7388  488d6c24f0              LEA RBP,[RSP + -0x10]
00df738d  e84cd367ff              CALL 0x004746de
00df7392  488b6d00                MOV RBP,qword ptr [RBP]
00df7396  4c8b8c24c0010000        MOV R9,qword ptr [RSP + 0x1c0]
00df739e  4983c120                ADD R9,0x20
00df73a2  4c8b9c2458010000        MOV R11,qword ptr [RSP + 0x158]
00df73aa  49ffc3                  INC R11
00df73ad  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00df73b5  4c8b942460010000        MOV R10,qword ptr [RSP + 0x160]
00df73bd  4889de                  MOV RSI,RBX
00df73c0  4889c3                  MOV RBX,RAX
00df73c3  4c89d8                  MOV RAX,R11
00df73c6  4c39d0                  CMP RAX,R10
00df73c9  0f8d81010000            JGE 0x00df7550
00df73cf  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00df73d7  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00df73df  4889b42418010000        MOV qword ptr [RSP + 0x118],RSI
00df73e7  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00df73ef  4c898c24c0010000        MOV qword ptr [RSP + 0x1c0],R9
00df73f7  498b09                  MOV RCX,qword ptr [R9]
00df73fa  498b5108                MOV RDX,qword ptr [R9 + 0x8]
00df73fe  498b7110                MOV RSI,qword ptr [R9 + 0x10]
00df7402  4889b424b8010000        MOV qword ptr [RSP + 0x1b8],RSI
00df740a  4d8b4118                MOV R8,qword ptr [R9 + 0x18]
00df740e  4c89842450010000        MOV qword ptr [RSP + 0x150],R8
00df7416  488dbc2410020000        LEA RDI,[RSP + 0x210]
00df741e  488d7ff0                LEA RDI,[RDI + -0x10]
00df7422  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df7427  488d6c24f0              LEA RBP,[RSP + -0x10]
00df742c  e855cf67ff              CALL 0x00474386
00df7431  488b6d00                MOV RBP,qword ptr [RBP]
00df7435  488d05244e1900          LEA RAX,[0xf8c260]
00df743c  488d9c24e0010000        LEA RBX,[RSP + 0x1e0]
00df7444  4889d7                  MOV RDI,RDX
00df7447  e8740262ff              CALL 0x004176c0
00df744c  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00df7454  48ffc2                  INC RDX
00df7457  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00df745f  488b30                  MOV RSI,qword ptr [RAX]
00df7462  4c8b4008                MOV R8,qword ptr [RAX + 0x8]
00df7466  4889b42410020000        MOV qword ptr [RSP + 0x210],RSI
00df746e  4c89842418020000        MOV qword ptr [RSP + 0x218],R8
00df7476  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00df747e  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00df7486  e8958861ff              CALL 0x0040fd20
00df748b  488d152e301400          LEA RDX,[0xf3a4c0]
00df7492  4889942420020000        MOV qword ptr [RSP + 0x220],RDX
00df749a  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00df74a2  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00df74aa  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00df74b2  4839d9                  CMP RCX,RBX
00df74b5  720b                    JC 0x00df74c2
00df74b7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00df74bf  90                      NOP
00df74c0  eb19                    JMP 0x00df74db
00df74c2  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00df74ca  bf01000000              MOV EDI,0x1
00df74cf  488d354a0c2700          LEA RSI,[0x1068120]
00df74d6  e805e265ff              CALL 0x004556e0
00df74db  486bd370                IMUL RDX,RBX,0x70
00df74df  488d3c02                LEA RDI,[RDX + RAX*0x1]
00df74e3  488d7f90                LEA RDI,[RDI + -0x70]
00df74e7  833df2204a0100          CMP dword ptr [0x022995e0],0x0
00df74ee  0f8487feffff            JZ 0x00df737b
00df74f4  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00df74fc  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00df7504  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00df750c  4889bc24a8010000        MOV qword ptr [RSP + 0x1a8],RDI
00df7514  488d05050c2700          LEA RAX,[0x1068120]
00df751b  4889fb                  MOV RBX,RDI
00df751e  488d8c2410020000        LEA RCX,[RSP + 0x210]
00df7526  e8f51562ff              CALL 0x00418b20
00df752b  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00df7533  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00df753b  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00df7543  488bbc24a8010000        MOV RDI,qword ptr [RSP + 0x1a8]
00df754b  e92bfeffff              JMP 0x00df737b
00df7550  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00df7558  4889df                  MOV RDI,RBX
00df755b  4989c8                  MOV R8,RCX
00df755e  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00df7566  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00df756e  e86d8a0200              CALL 0x00e1ffe0
00df7573  4885f6                  TEST RSI,RSI
00df7576  0f85d7020000            JNZ 0x00df7853
00df757c  0f1f4000                NOP dword ptr [RAX]
00df7580  4883fb06                CMP RBX,0x6
00df7584  0f854a020000            JNZ 0x00df77d4
00df758a  813872656a65            CMP dword ptr [RAX],0x656a6572
00df7590  0f853e020000            JNZ 0x00df77d4
00df7596  668178046374            CMP word ptr [RAX + 0x4],0x7463
00df759c  0f1f4000                NOP dword ptr [RAX]
00df75a0  0f852e020000            JNZ 0x00df77d4
00df75a6  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00df75ae  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00df75b6  e82512f2ff              CALL 0x00d187e0
00df75bb  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00df75c3  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00df75cb  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00df75d3  e84801f2ff              CALL 0x00d17720
00df75d8  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00df75e0  48899c2458010000        MOV qword ptr [RSP + 0x158],RBX
00df75e8  e85300f5ff              CALL 0x00d47640
00df75ed  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00df75f5  48899c2450010000        MOV qword ptr [RSP + 0x150],RBX
00df75fd  488dbc2480020000        LEA RDI,[RSP + 0x280]
00df7605  488d7fe0                LEA RDI,[RDI + -0x20]
00df7609  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df760e  488d6c24f0              LEA RBP,[RSP + -0x10]
00df7613  e85ccd67ff              CALL 0x00474374
00df7618  488b6d00                MOV RBP,qword ptr [RBP]
00df761c  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00df7624  488b11                  MOV RDX,qword ptr [RCX]
00df7627  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00df762b  48899424b0020000        MOV qword ptr [RSP + 0x2b0],RDX
00df7633  48898c24b8020000        MOV qword ptr [RSP + 0x2b8],RCX
00df763b  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00df7643  48898c2498020000        MOV qword ptr [RSP + 0x298],RCX
00df764b  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00df7653  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00df765b  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00df7663  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00df766b  488d05ae491600          LEA RAX,[0xf5c020]
00df7672  e809ad61ff              CALL 0x00412380
00df7677  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00df767f  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00df7687  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00df768f  e88c8661ff              CALL 0x0040fd20
00df7694  488d0d252e1400          LEA RCX,[0xf3a4c0]
00df769b  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00df76a3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00df76a7  833d321f4a0100          CMP dword ptr [0x022995e0],0x0
00df76ae  7410                    JZ 0x00df76c0
00df76b0  e80bc667ff              CALL 0x00473cc0
00df76b5  498903                  MOV qword ptr [R11],RAX
00df76b8  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00df76bc  49894b08                MOV qword ptr [R11 + 0x8],RCX
00df76c0  48894218                MOV qword ptr [RDX + 0x18],RAX
00df76c4  48c742680e000000        MOV qword ptr [RDX + 0x68],0xe
00df76cc  833d0d1f4a0100          CMP dword ptr [0x022995e0],0x0
00df76d3  740c                    JZ 0x00df76e1
00df76d5  488b4a60                MOV RCX,qword ptr [RDX + 0x60]
00df76d9  e8c2c567ff              CALL 0x00473ca0
00df76de  49890b                  MOV qword ptr [R11],RCX
00df76e1  488d0da3463000          LEA RCX,[0x10fbd8b]
00df76e8  48894a60                MOV qword ptr [RDX + 0x60],RCX
00df76ec  4889942480020000        MOV qword ptr [RSP + 0x280],RDX
00df76f4  48c784248802000001000000  MOV qword ptr [RSP + 0x288],0x1
00df7700  48c784249002000001000000  MOV qword ptr [RSP + 0x290],0x1
00df770c  488d058d012a00          LEA RAX,[0x10978a0]
00df7713  488d9c2480020000        LEA RBX,[RSP + 0x280]
00df771b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df7720  e89b8361ff              CALL 0x0040fac0
00df7725  4889c3                  MOV RBX,RAX
00df7728  488d0571012a00          LEA RAX,[0x10978a0]
00df772f  e82ca572ff              CALL 0x00521c60
00df7734  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00df773c  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00df7744  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00df774c  488d05cde82600          LEA RAX,[0x1066020]
00df7753  e828ac61ff              CALL 0x00412380
00df7758  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00df7760  48894838                MOV qword ptr [RAX + 0x38],RCX
00df7764  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00df776c  48894840                MOV qword ptr [RAX + 0x40],RCX
00df7770  833d691e4a0100          CMP dword ptr [0x022995e0],0x0
00df7777  750a                    JNZ 0x00df7783
00df7779  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00df7781  eb10                    JMP 0x00df7793
00df7783  e818c567ff              CALL 0x00473ca0
00df7788  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00df7790  498913                  MOV qword ptr [R11],RDX
00df7793  48895030                MOV qword ptr [RAX + 0x30],RDX
00df7797  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00df779f  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00df77a3  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00df77ab  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00df77b3  4889c7                  MOV RDI,RAX
00df77b6  4889d0                  MOV RAX,RDX
00df77b9  e82297f3ff              CALL 0x00d30ee0
00df77be  c68424ff00000000        MOV byte ptr [RSP + 0xff],0x0
00df77c6  e875320300              CALL 0x00e2aa40
00df77cb  4881c438040000          ADD RSP,0x438
00df77d2  5d                      POP RBP
00df77d3  c3                      RET
00df77d4  4883fb0a                CMP RBX,0xa
00df77d8  756c                    JNZ 0x00df7846
00df77da  48ba736166655f6d6f64    MOV RDX,0x646f6d5f65666173
00df77e4  483910                  CMP qword ptr [RAX],RDX
00df77e7  755d                    JNZ 0x00df7846
00df77e9  66817808656c            CMP word ptr [RAX + 0x8],0x6c65
00df77ef  7555                    JNZ 0x00df7846
00df77f1  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00df77f9  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00df7801  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00df7809  488d3d40b12f00          LEA RDI,[0x10f2950]
00df7810  be06000000              MOV ESI,0x6
00df7815  e846e80100              CALL 0x00e16060
00df781a  488bb424c8010000        MOV RSI,qword ptr [RSP + 0x1c8]
00df7822  48895e08                MOV qword ptr [RSI + 0x8],RBX
00df7826  833db31d4a0100          CMP dword ptr [0x022995e0],0x0
00df782d  740f                    JZ 0x00df783e
00df782f  e88cc467ff              CALL 0x00473cc0
00df7834  498903                  MOV qword ptr [R11],RAX
00df7837  488b16                  MOV RDX,qword ptr [RSI]
00df783a  49895308                MOV qword ptr [R11 + 0x8],RDX
00df783e  488906                  MOV qword ptr [RSI],RAX
00df7841  e9c2faffff              JMP 0x00df7308
00df7846  488bb424c8010000        MOV RSI,qword ptr [RSP + 0x1c8]
00df784e  e9b5faffff              JMP 0x00df7308
00df7853  4c898c2428010000        MOV qword ptr [RSP + 0x128],R9
00df785b  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00df7863  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00df786b  e850fcf1ff              CALL 0x00d174c0
00df7870  84c0                    TEST AL,AL
00df7872  0f8543010000            JNZ 0x00df79bb
00df7878  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00df7880  bb0a000000              MOV EBX,0xa
00df7885  e8d65869ff              CALL 0x0048d160
00df788a  e8918461ff              CALL 0x0040fd20
00df788f  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00df7897  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df789e  488d1d53872f00          LEA RBX,[0x10efff8]
00df78a5  488d3d142c1400          LEA RDI,[0xf3a4c0]
00df78ac  4889c6                  MOV RSI,RAX
00df78af  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00df78b7  b906000000              MOV ECX,0x6
00df78bc  ffd2                    CALL RDX
00df78be  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00df78c6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df78cd  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00df78d5  488d1d0df12f00          LEA RBX,[0x10f69e9]
00df78dc  488d3d5d2d1400          LEA RDI,[0xf3a640]
00df78e3  488d355e98cf00          LEA RSI,[0x1af1148]
00df78ea  b909000000              MOV ECX,0x9
00df78ef  ffd2                    CALL RDX
00df78f1  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00df78f9  e8e2160200              CALL 0x00e18fe0
00df78fe  4889d9                  MOV RCX,RBX
00df7901  4889c3                  MOV RBX,RAX
00df7904  31c0                    XOR EAX,EAX
00df7906  e8f51e66ff              CALL 0x00459800
00df790b  e8108461ff              CALL 0x0040fd20
00df7910  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00df7918  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df791f  488d1d21f02f00          LEA RBX,[0x10f6947]
00df7926  488d3d932b1400          LEA RDI,[0xf3a4c0]
00df792d  4889c6                  MOV RSI,RAX
00df7930  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00df7938  b909000000              MOV ECX,0x9
00df793d  ffd2                    CALL RDX
00df793f  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00df7947  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00df794f  e80c40f2ff              CALL 0x00d1b960
00df7954  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00df795c  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00df7964  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00df796c  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00df7974  e8071a0200              CALL 0x00e19380
00df7979  440f11bc24d0010000      MOVUPS xmmword ptr [RSP + 0x1d0],XMM15
00df7982  e8998361ff              CALL 0x0040fd20
00df7987  488d0d322b1400          LEA RCX,[0xf3a4c0]
00df798e  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00df7996  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00df799e  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00df79a6  488d9c24d0010000        LEA RBX,[RSP + 0x1d0]
00df79ae  b901000000              MOV ECX,0x1
00df79b3  4889cf                  MOV RDI,RCX
00df79b6  e885cfcdff              CALL 0x00ad4940
00df79bb  c68424ff00000000        MOV byte ptr [RSP + 0xff],0x0
00df79c3  e878300300              CALL 0x00e2aa40
00df79c8  4881c438040000          ADD RSP,0x438
00df79cf  5d                      POP RBP
00df79d0  c3                      RET
00df79df  90                      NOP
00df79e0  e85ba367ff              CALL 0x00471d40
00df79e5  e956f7ffff              JMP 0x00df7140
