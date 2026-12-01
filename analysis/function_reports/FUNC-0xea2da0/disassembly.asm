// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/crontab_service::app/internal/web/service/crontab_service.(*service).checkLicense
// function_id: FUNC-0xea2da0
// entry: 0xea2da0  body_end(excl): 0xea37c4
// instructions: 465

00ea2da0  4c8da42428f9ffff        LEA R12,[RSP + -0x6d8]
00ea2da8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea2dac  0f86060a0000            JBE 0x00ea37b8
00ea2db2  55                      PUSH RBP
00ea2db3  4889e5                  MOV RBP,RSP
00ea2db6  4881ec50070000          SUB RSP,0x750
00ea2dbd  66440fd6bc2448070000    MOVQ qword ptr [RSP + 0x748],XMM15
00ea2dc7  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00ea2dcf  c684240602000000        MOV byte ptr [RSP + 0x206],0x0
00ea2dd7  488dbc2448050000        LEA RDI,[RSP + 0x548]
00ea2ddf  90                      NOP
00ea2de0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea2de5  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea2dea  e809155dff              CALL 0x004742f8
00ea2def  488b6d00                MOV RBP,qword ptr [RBP]
00ea2df3  e86843e7ff              CALL 0x00d17160
00ea2df8  488dbc2448050000        LEA RDI,[RSP + 0x548]
00ea2e00  4889e6                  MOV RSI,RSP
00ea2e03  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea2e08  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea2e0d  e86e175dff              CALL 0x00474580
00ea2e12  488b6d00                MOV RBP,qword ptr [RBP]
00ea2e16  488dbc2448030000        LEA RDI,[RSP + 0x348]
00ea2e1e  488db42448050000        LEA RSI,[RSP + 0x548]
00ea2e26  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea2e2b  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea2e30  e84b175dff              CALL 0x00474580
00ea2e35  488b6d00                MOV RBP,qword ptr [RBP]
00ea2e39  4885c0                  TEST RAX,RAX
00ea2e3c  7406                    JZ 0x00ea2e44
00ea2e3e  31d2                    XOR EDX,EDX
00ea2e40  31c9                    XOR ECX,ECX
00ea2e42  eb10                    JMP 0x00ea2e54
00ea2e44  488b8c2420050000        MOV RCX,qword ptr [RSP + 0x520]
00ea2e4c  488b942428050000        MOV RDX,qword ptr [RSP + 0x528]
00ea2e54  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00ea2e5c  48898c2498020000        MOV qword ptr [RSP + 0x298],RCX
00ea2e64  90                      NOP
00ea2e65  488d0518072600          LEA RAX,[0x1103584]
00ea2e6c  bb14000000              MOV EBX,0x14
00ea2e71  e8aa3665ff              CALL 0x004f6520
00ea2e76  4885ff                  TEST RDI,RDI
00ea2e79  0f8574080000            JNZ 0x00ea36f3
00ea2e7f  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00ea2e87  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00ea2e8f  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00ea2e97  e8645463ff              CALL 0x004d8300
00ea2e9c  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00ea2ea4  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00ea2eac  48898c24f0020000        MOV qword ptr [RSP + 0x2f0],RCX
00ea2eb4  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00ea2ebc  90                      NOP
00ea2ebd  480fbae03f              BT RAX,0x3f
00ea2ec2  7315                    JNC 0x00ea2ed9
00ea2ec4  48d1e0                  SHL RAX,0x1
00ea2ec7  48c1e81f                SHR RAX,0x1f
00ea2ecb  48b9807fb1d70d000000    MOV RCX,0xdd7b17f80
00ea2ed5  488d1c08                LEA RBX,[RAX + RCX*0x1]
00ea2ed9  48b900096e88f1ffffff    MOV RCX,-0xe7791f700
00ea2ee3  488d0419                LEA RAX,[RCX + RBX*0x1]
00ea2ee7  bb0a000000              MOV EBX,0xa
00ea2eec  e86fa25eff              CALL 0x0048d160
00ea2ef1  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00ea2ef9  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00ea2f01  90                      NOP
00ea2f02  e8d9fe56ff              CALL 0x00412de0
00ea2f07  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00ea2f0f  e8ccfe56ff              CALL 0x00412de0
00ea2f14  48898424c8020000        MOV qword ptr [RSP + 0x2c8],RAX
00ea2f1c  488d05bdfd1900          LEA RAX,[0x1042ce0]
00ea2f23  e858f456ff              CALL 0x00412380
00ea2f28  833db1663f0100          CMP dword ptr [0x022995e0],0x0
00ea2f2f  7512                    JNZ 0x00ea2f43
00ea2f31  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00ea2f39  488bb424c8020000        MOV RSI,qword ptr [RSP + 0x2c8]
00ea2f41  eb1c                    JMP 0x00ea2f5f
00ea2f43  e8780d5dff              CALL 0x00473cc0
00ea2f48  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00ea2f50  498913                  MOV qword ptr [R11],RDX
00ea2f53  488bb424c8020000        MOV RSI,qword ptr [RSP + 0x2c8]
00ea2f5b  49897308                MOV qword ptr [R11 + 0x8],RSI
00ea2f5f  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00ea2f67  488910                  MOV qword ptr [RAX],RDX
00ea2f6a  48897020                MOV qword ptr [RAX + 0x20],RSI
00ea2f6e  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00ea2f76  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00ea2f7e  488bbc2410020000        MOV RDI,qword ptr [RSP + 0x210]
00ea2f86  e8150583ff              CALL 0x006d34a0
00ea2f8b  488d051ed8c500          LEA RAX,[0x1b007b0]
00ea2f92  488d1d275e3f01          LEA RBX,[0x2298dc0]
00ea2f99  b900ca9a3b              MOV ECX,0x3b9aca00
00ea2f9e  6690                    NOP
00ea2fa0  e8bbba69ff              CALL 0x0053ea60
00ea2fa5  48898c2448070000        MOV qword ptr [RSP + 0x748],RCX
00ea2fad  c684240702000001        MOV byte ptr [RSP + 0x207],0x1
00ea2fb5  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00ea2fbd  488bbc2438020000        MOV RDI,qword ptr [RSP + 0x238]
00ea2fc5  488d3598632400          LEA RSI,[0x10e9364]
00ea2fcc  41b803000000            MOV R8D,0x3
00ea2fd2  e86952e6ff              CALL 0x00d08240
00ea2fd7  4889842468020000        MOV qword ptr [RSP + 0x268],RAX
00ea2fdf  488b5818                MOV RBX,qword ptr [RAX + 0x18]
00ea2fe3  90                      NOP
00ea2fe4  488d0dc8392500          LEA RCX,[0x10f69b3]
00ea2feb  bf09000000              MOV EDI,0x9
00ea2ff0  488d0569950e00          LEA RAX,[0xf8c560]
00ea2ff7  e8844a57ff              CALL 0x00417a80
00ea2ffc  0f1f4000                NOP dword ptr [RAX]
00ea3000  84db                    TEST BL,BL
00ea3002  0f84ee000000            JZ 0x00ea30f6
00ea3008  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00ea300c  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00ea3010  48ffc3                  INC RBX
00ea3013  488b00                  MOV RAX,qword ptr [RAX]
00ea3016  4839d9                  CMP RCX,RBX
00ea3019  7311                    JNC 0x00ea302c
00ea301b  bf01000000              MOV EDI,0x1
00ea3020  488d3599740900          LEA RSI,[0xf3a4c0]
00ea3027  e8b4265bff              CALL 0x004556e0
00ea302c  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00ea3034  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00ea303c  488d53ff                LEA RDX,[RBX + -0x1]
00ea3040  48c1e204                SHL RDX,0x4
00ea3044  488bb42418020000        MOV RSI,qword ptr [RSP + 0x218]
00ea304c  4889741008              MOV qword ptr [RAX + RDX*0x1 + 0x8],RSI
00ea3051  833d88653f0100          CMP dword ptr [0x022995e0],0x0
00ea3058  750a                    JNZ 0x00ea3064
00ea305a  4c8b842480020000        MOV R8,qword ptr [RSP + 0x280]
00ea3062  eb18                    JMP 0x00ea307c
00ea3064  e8570c5dff              CALL 0x00473cc0
00ea3069  4c8b842480020000        MOV R8,qword ptr [RSP + 0x280]
00ea3071  4d8903                  MOV qword ptr [R11],R8
00ea3074  4c8b0c10                MOV R9,qword ptr [RAX + RDX*0x1]
00ea3078  4d894b08                MOV qword ptr [R11 + 0x8],R9
00ea307c  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00ea3084  4c890410                MOV qword ptr [RAX + RDX*0x1],R8
00ea3088  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00ea3090  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00ea3094  488d0d18392500          LEA RCX,[0x10f69b3]
00ea309b  bf09000000              MOV EDI,0x9
00ea30a0  488d05b9940e00          LEA RAX,[0xf8c560]
00ea30a7  e8b44d57ff              CALL 0x00417e60
00ea30ac  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00ea30b4  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea30b8  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00ea30c0  48895010                MOV qword ptr [RAX + 0x10],RDX
00ea30c4  833d15653f0100          CMP dword ptr [0x022995e0],0x0
00ea30cb  750a                    JNZ 0x00ea30d7
00ea30cd  488b9424c0020000        MOV RDX,qword ptr [RSP + 0x2c0]
00ea30d5  eb17                    JMP 0x00ea30ee
00ea30d7  e8e40b5dff              CALL 0x00473cc0
00ea30dc  488b9424c0020000        MOV RDX,qword ptr [RSP + 0x2c0]
00ea30e4  498913                  MOV qword ptr [R11],RDX
00ea30e7  488b30                  MOV RSI,qword ptr [RAX]
00ea30ea  49897308                MOV qword ptr [R11 + 0x8],RSI
00ea30ee  488910                  MOV qword ptr [RAX],RDX
00ea30f1  e9ac000000              JMP 0x00ea31a2
00ea30f6  488d0503a70a00          LEA RAX,[0xf4d800]
00ea30fd  0f1f00                  NOP dword ptr [RAX]
00ea3100  e87bf256ff              CALL 0x00412380
00ea3105  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00ea310d  48894808                MOV qword ptr [RAX + 0x8],RCX
00ea3111  833dc8643f0100          CMP dword ptr [0x022995e0],0x0
00ea3118  750a                    JNZ 0x00ea3124
00ea311a  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00ea3122  eb10                    JMP 0x00ea3134
00ea3124  e8770b5dff              CALL 0x00473ca0
00ea3129  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00ea3131  498913                  MOV qword ptr [R11],RDX
00ea3134  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00ea313c  488910                  MOV qword ptr [RAX],RDX
00ea313f  488bb42468020000        MOV RSI,qword ptr [RSP + 0x268]
00ea3147  488b5e18                MOV RBX,qword ptr [RSI + 0x18]
00ea314b  488d0d61382500          LEA RCX,[0x10f69b3]
00ea3152  bf09000000              MOV EDI,0x9
00ea3157  488d0502940e00          LEA RAX,[0xf8c560]
00ea315e  6690                    NOP
00ea3160  e8fb4c57ff              CALL 0x00417e60
00ea3165  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00ea316d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00ea3175  833d64643f0100          CMP dword ptr [0x022995e0],0x0
00ea317c  750a                    JNZ 0x00ea3188
00ea317e  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00ea3186  eb17                    JMP 0x00ea319f
00ea3188  e8330b5dff              CALL 0x00473cc0
00ea318d  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00ea3195  498913                  MOV qword ptr [R11],RDX
00ea3198  488b30                  MOV RSI,qword ptr [RAX]
00ea319b  49897308                MOV qword ptr [R11 + 0x8],RSI
00ea319f  488910                  MOV qword ptr [RAX],RDX
00ea31a2  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00ea31aa  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00ea31ae  90                      NOP
00ea31af  488d05aa930e00          LEA RAX,[0xf8c560]
00ea31b6  488d0d7a5b2500          LEA RCX,[0x10f8d37]
00ea31bd  bf0b000000              MOV EDI,0xb
00ea31c2  e8b94857ff              CALL 0x00417a80
00ea31c7  84db                    TEST BL,BL
00ea31c9  0f84e0000000            JZ 0x00ea32af
00ea31cf  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00ea31d3  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00ea31d7  48ffc3                  INC RBX
00ea31da  488b00                  MOV RAX,qword ptr [RAX]
00ea31dd  0f1f00                  NOP dword ptr [RAX]
00ea31e0  4839d9                  CMP RCX,RBX
00ea31e3  7311                    JNC 0x00ea31f6
00ea31e5  bf01000000              MOV EDI,0x1
00ea31ea  488d35cf720900          LEA RSI,[0xf3a4c0]
00ea31f1  e8ea245bff              CALL 0x004556e0
00ea31f6  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00ea31fe  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00ea3206  488d53ff                LEA RDX,[RBX + -0x1]
00ea320a  48c1e204                SHL RDX,0x4
00ea320e  48c744100807000000      MOV qword ptr [RAX + RDX*0x1 + 0x8],0x7
00ea3217  833dc2633f0100          CMP dword ptr [0x022995e0],0x0
00ea321e  6690                    NOP
00ea3220  740c                    JZ 0x00ea322e
00ea3222  488b3410                MOV RSI,qword ptr [RAX + RDX*0x1]
00ea3226  e8750a5dff              CALL 0x00473ca0
00ea322b  498933                  MOV qword ptr [R11],RSI
00ea322e  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00ea3236  488d35b40a2500          LEA RSI,[0x10f3cf1]
00ea323d  48893410                MOV qword ptr [RAX + RDX*0x1],RSI
00ea3241  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00ea3249  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00ea324d  488d0de35a2500          LEA RCX,[0x10f8d37]
00ea3254  bf0b000000              MOV EDI,0xb
00ea3259  488d0500930e00          LEA RAX,[0xf8c560]
00ea3260  e8fb4b57ff              CALL 0x00417e60
00ea3265  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00ea326d  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea3271  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00ea3279  48895010                MOV qword ptr [RAX + 0x10],RDX
00ea327d  833d5c633f0100          CMP dword ptr [0x022995e0],0x0
00ea3284  750a                    JNZ 0x00ea3290
00ea3286  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00ea328e  eb17                    JMP 0x00ea32a7
00ea3290  e82b0a5dff              CALL 0x00473cc0
00ea3295  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00ea329d  49890b                  MOV qword ptr [R11],RCX
00ea32a0  488b10                  MOV RDX,qword ptr [RAX]
00ea32a3  49895308                MOV qword ptr [R11 + 0x8],RDX
00ea32a7  488908                  MOV qword ptr [RAX],RCX
00ea32aa  e98b000000              JMP 0x00ea333a
00ea32af  488d054aa50a00          LEA RAX,[0xf4d800]
00ea32b6  e8c5f056ff              CALL 0x00412380
00ea32bb  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00ea32c3  48c7400807000000        MOV qword ptr [RAX + 0x8],0x7
00ea32cb  488d0d1f0a2500          LEA RCX,[0x10f3cf1]
00ea32d2  488908                  MOV qword ptr [RAX],RCX
00ea32d5  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00ea32dd  488b5918                MOV RBX,qword ptr [RCX + 0x18]
00ea32e1  bf0b000000              MOV EDI,0xb
00ea32e6  488d0573920e00          LEA RAX,[0xf8c560]
00ea32ed  488d0d435a2500          LEA RCX,[0x10f8d37]
00ea32f4  e8674b57ff              CALL 0x00417e60
00ea32f9  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00ea3301  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00ea3309  833dd0623f0100          CMP dword ptr [0x022995e0],0x0
00ea3310  750e                    JNZ 0x00ea3320
00ea3312  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00ea331a  eb1b                    JMP 0x00ea3337
00ea3320  e89b095dff              CALL 0x00473cc0
00ea3325  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00ea332d  49890b                  MOV qword ptr [R11],RCX
00ea3330  488b10                  MOV RDX,qword ptr [RAX]
00ea3333  49895308                MOV qword ptr [R11 + 0x8],RDX
00ea3337  488908                  MOV qword ptr [RAX],RCX
00ea333a  488d05bf5b2200          LEA RAX,[0x10c8f00]
00ea3341  e83af056ff              CALL 0x00412380
00ea3346  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00ea334e  488d05cb1f2200          LEA RAX,[0x10c5320]
00ea3355  e826f056ff              CALL 0x00412380
00ea335a  833d7f623f0100          CMP dword ptr [0x022995e0],0x0
00ea3361  750a                    JNZ 0x00ea336d
00ea3363  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00ea336b  eb10                    JMP 0x00ea337d
00ea336d  e82e095dff              CALL 0x00473ca0
00ea3372  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00ea337a  49890b                  MOV qword ptr [R11],RCX
00ea337d  48894860                MOV qword ptr [RAX + 0x60],RCX
00ea3381  c680a000000001          MOV byte ptr [RAX + 0xa0],0x1
00ea3388  833d51623f0100          CMP dword ptr [0x022995e0],0x0
00ea338f  750f                    JNZ 0x00ea33a0
00ea3391  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00ea3399  eb20                    JMP 0x00ea33bb
00ea33a0  e81b095dff              CALL 0x00473cc0
00ea33a5  498903                  MOV qword ptr [R11],RAX
00ea33a8  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00ea33b0  488b91a0000000          MOV RDX,qword ptr [RCX + 0xa0]
00ea33b7  49895308                MOV qword ptr [R11 + 0x8],RDX
00ea33bb  488981a0000000          MOV qword ptr [RCX + 0xa0],RAX
00ea33c2  488d15373ec500          LEA RDX,[0x1af7200]
00ea33c9  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00ea33d1  48895058                MOV qword ptr [RAX + 0x58],RDX
00ea33d5  833d04623f0100          CMP dword ptr [0x022995e0],0x0
00ea33dc  7412                    JZ 0x00ea33f0
00ea33de  6690                    NOP
00ea33e0  e8db085dff              CALL 0x00473cc0
00ea33e5  49890b                  MOV qword ptr [R11],RCX
00ea33e8  488b5060                MOV RDX,qword ptr [RAX + 0x60]
00ea33ec  49895308                MOV qword ptr [R11 + 0x8],RDX
00ea33f0  48894860                MOV qword ptr [RAX + 0x60],RCX
00ea33f4  e86771e6ff              CALL 0x00d0a560
00ea33f9  0f1f8000000000          NOP dword ptr [RAX]
00ea3400  4885ff                  TEST RDI,RDI
00ea3403  0f851e020000            JNZ 0x00ea3627
00ea3409  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00ea3411  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00ea3419  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00ea3421  488d05b8ef1500          LEA RAX,[0x10023e0]
00ea3428  e853ef56ff              CALL 0x00412380
00ea342d  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00ea3435  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00ea343d  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00ea3445  488d3dd4540800          LEA RDI,[0xf28920]
00ea344c  4889c6                  MOV RSI,RAX
00ea344f  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00ea3457  e8a47f67ff              CALL 0x0051b400
00ea345c  0f1f4000                NOP dword ptr [RAX]
00ea3460  4885c0                  TEST RAX,RAX
00ea3463  0f8598000000            JNZ 0x00ea3501
00ea3469  488bb424d8020000        MOV RSI,qword ptr [RSP + 0x2d8]
00ea3471  48833e00                CMP qword ptr [RSI],0x0
00ea3475  7528                    JNZ 0x00ea349f
00ea3477  488b4e10                MOV RCX,qword ptr [RSI + 0x10]
00ea347b  488bbc2418020000        MOV RDI,qword ptr [RSP + 0x218]
00ea3483  4839cf                  CMP RDI,RCX
00ea3486  7404                    JZ 0x00ea348c
00ea3488  31c0                    XOR EAX,EAX
00ea348a  eb15                    JMP 0x00ea34a1
00ea348c  488b4608                MOV RAX,qword ptr [RSI + 0x8]
00ea3490  488b9c2480020000        MOV RBX,qword ptr [RSP + 0x280]
00ea3498  e8e34256ff              CALL 0x00407780
00ea349d  eb02                    JMP 0x00ea34a1
00ea349f  31c0                    XOR EAX,EAX
00ea34a1  84c0                    TEST AL,AL
00ea34a3  742e                    JZ 0x00ea34d3
00ea34a5  c684240602000001        MOV byte ptr [RSP + 0x206],0x1
00ea34ad  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00ea34b5  488b942448070000        MOV RDX,qword ptr [RSP + 0x748]
00ea34bd  488b02                  MOV RAX,qword ptr [RDX]
00ea34c0  ffd0                    CALL RAX
00ea34c2  0fb6842406020000        MOVZX EAX,byte ptr [RSP + 0x206]
00ea34ca  4881c450070000          ADD RSP,0x750
00ea34d1  5d                      POP RBP
00ea34d2  c3                      RET
00ea34d3  c684240602000000        MOV byte ptr [RSP + 0x206],0x0
00ea34db  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00ea34e3  488b942448070000        MOV RDX,qword ptr [RSP + 0x748]
00ea34eb  488b02                  MOV RAX,qword ptr [RDX]
00ea34ee  ffd0                    CALL RAX
00ea34f0  0fb6842406020000        MOVZX EAX,byte ptr [RSP + 0x206]
00ea34f8  4881c450070000          ADD RSP,0x750
00ea34ff  5d                      POP RBP
00ea3500  c3                      RET
00ea3501  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00ea3509  48899c2490020000        MOV qword ptr [RSP + 0x290],RBX
00ea3511  e86ae0c2ff              CALL 0x00ad1580
00ea3516  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00ea351e  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00ea3526  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00ea352a  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00ea3532  ffd1                    CALL RCX
00ea3534  48898424a0020000        MOV qword ptr [RSP + 0x2a0],RAX
00ea353c  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00ea3544  440f11bc2418030000      MOVUPS xmmword ptr [RSP + 0x318],XMM15
00ea354d  440f11bc2428030000      MOVUPS xmmword ptr [RSP + 0x328],XMM15
00ea3556  440f11bc2438030000      MOVUPS xmmword ptr [RSP + 0x338],XMM15
00ea355f  488d0d5a6f0900          LEA RCX,[0xf3a4c0]
00ea3566  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00ea356e  488d151be7c400          LEA RDX,[0x1af1c90]
00ea3575  4889942420030000        MOV qword ptr [RSP + 0x320],RDX
00ea357d  31c0                    XOR EAX,EAX
00ea357f  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00ea3587  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00ea358f  e86c625bff              CALL 0x00459800
00ea3594  e887c756ff              CALL 0x0040fd20
00ea3599  488d0d206f0900          LEA RCX,[0xf3a4c0]
00ea35a0  48898c2428030000        MOV qword ptr [RSP + 0x328],RCX
00ea35a8  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00ea35b0  488b8424a0020000        MOV RAX,qword ptr [RSP + 0x2a0]
00ea35b8  488b9c2448020000        MOV RBX,qword ptr [RSP + 0x248]
00ea35c0  e85bc756ff              CALL 0x0040fd20
00ea35c5  488d0df46e0900          LEA RCX,[0xf3a4c0]
00ea35cc  48898c2438030000        MOV qword ptr [RSP + 0x338],RCX
00ea35d4  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00ea35dc  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00ea35e4  488d9c2418030000        LEA RBX,[RSP + 0x318]
00ea35ec  b903000000              MOV ECX,0x3
00ea35f1  4889cf                  MOV RDI,RCX
00ea35f4  e84714c3ff              CALL 0x00ad4a40
00ea35f9  c684240602000000        MOV byte ptr [RSP + 0x206],0x0
00ea3601  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00ea3609  488b942448070000        MOV RDX,qword ptr [RSP + 0x748]
00ea3611  488b02                  MOV RAX,qword ptr [RDX]
00ea3614  ffd0                    CALL RAX
00ea3616  0fb6842406020000        MOVZX EAX,byte ptr [RSP + 0x206]
00ea361e  4881c450070000          ADD RSP,0x750
00ea3625  5d                      POP RBP
00ea3626  c3                      RET
00ea3627  4889bc2430020000        MOV qword ptr [RSP + 0x230],RDI
00ea362f  4889b42490020000        MOV qword ptr [RSP + 0x290],RSI
00ea3637  e844dfc2ff              CALL 0x00ad1580
00ea363c  4889842460020000        MOV qword ptr [RSP + 0x260],RAX
00ea3644  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00ea364c  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00ea3650  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00ea3658  ffd1                    CALL RCX
00ea365a  440f11bc24f8020000      MOVUPS xmmword ptr [RSP + 0x2f8],XMM15
00ea3663  440f11bc2408030000      MOVUPS xmmword ptr [RSP + 0x308],XMM15
00ea366c  488d0d4d6e0900          LEA RCX,[0xf3a4c0]
00ea3673  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00ea367b  488d15fee5c400          LEA RDX,[0x1af1c80]
00ea3682  4889942400030000        MOV qword ptr [RSP + 0x300],RDX
00ea368a  e891c656ff              CALL 0x0040fd20
00ea368f  488d0d2a6e0900          LEA RCX,[0xf3a4c0]
00ea3696  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00ea369e  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00ea36a6  488b842460020000        MOV RAX,qword ptr [RSP + 0x260]
00ea36ae  488d9c24f8020000        LEA RBX,[RSP + 0x2f8]
00ea36b6  b902000000              MOV ECX,0x2
00ea36bb  4889cf                  MOV RDI,RCX
00ea36be  6690                    NOP
00ea36c0  e87b13c3ff              CALL 0x00ad4a40
00ea36c5  c684240602000000        MOV byte ptr [RSP + 0x206],0x0
00ea36cd  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00ea36d5  488b942448070000        MOV RDX,qword ptr [RSP + 0x748]
00ea36dd  488b02                  MOV RAX,qword ptr [RDX]
00ea36e0  ffd0                    CALL RAX
00ea36e2  0fb6842406020000        MOVZX EAX,byte ptr [RSP + 0x206]
00ea36ea  4881c450070000          ADD RSP,0x750
00ea36f1  5d                      POP RBP
00ea36f2  c3                      RET
00ea36f3  4889b42490020000        MOV qword ptr [RSP + 0x290],RSI
00ea36fb  4889bc2430020000        MOV qword ptr [RSP + 0x230],RDI
00ea3703  e878dec2ff              CALL 0x00ad1580
00ea3708  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00ea3710  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00ea3718  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00ea371c  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00ea3724  ffd1                    CALL RCX
00ea3726  440f11bc24f8020000      MOVUPS xmmword ptr [RSP + 0x2f8],XMM15
00ea372f  440f11bc2408030000      MOVUPS xmmword ptr [RSP + 0x308],XMM15
00ea3738  488d0d816d0900          LEA RCX,[0xf3a4c0]
00ea373f  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00ea3747  488d1522e5c400          LEA RDX,[0x1af1c70]
00ea374e  4889942400030000        MOV qword ptr [RSP + 0x300],RDX
00ea3756  e8c5c556ff              CALL 0x0040fd20
00ea375b  488d0d5e6d0900          LEA RCX,[0xf3a4c0]
00ea3762  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00ea376a  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00ea3772  488b842478020000        MOV RAX,qword ptr [RSP + 0x278]
00ea377a  488d9c24f8020000        LEA RBX,[RSP + 0x2f8]
00ea3782  b902000000              MOV ECX,0x2
00ea3787  4889cf                  MOV RDI,RCX
00ea378a  e8b112c3ff              CALL 0x00ad4a40
00ea378f  c684240602000000        MOV byte ptr [RSP + 0x206],0x0
00ea3797  31c0                    XOR EAX,EAX
00ea3799  4881c450070000          ADD RSP,0x750
00ea37a0  5d                      POP RBP
00ea37a1  c3                      RET
00ea37b8  e823e65cff              CALL 0x00471de0
00ea37bd  0f1f00                  NOP dword ptr [RAX]
00ea37c0  e9dbf5ffff              JMP 0x00ea2da0
