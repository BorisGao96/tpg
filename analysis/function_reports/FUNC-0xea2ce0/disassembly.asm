// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/crontab_service::app/internal/web/service/crontab_service.(*service).SyncRedisLicenseInfo
// function_id: FUNC-0xea2ce0
// entry: 0xea2ce0  body_end(excl): 0xea2d9b
// instructions: 39

00ea2ce0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00ea2ce4  0f869e000000            JBE 0x00ea2d88
00ea2cea  55                      PUSH RBP
00ea2ceb  4889e5                  MOV RBP,RSP
00ea2cee  4883ec30                SUB RSP,0x30
00ea2cf2  4889442440              MOV qword ptr [RSP + 0x40],RAX
00ea2cf7  48b800e40b5402000000    MOV RAX,0x2540be400
00ea2d01  e83adc5cff              CALL 0x00470940
00ea2d06  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00ea2d0b  e890000000              CALL 0x00ea2da0
00ea2d10  84c0                    TEST AL,AL
00ea2d12  7437                    JZ 0x00ea2d4b
00ea2d14  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00ea2d19  4c8b0a                  MOV R9,qword ptr [RDX]
00ea2d1c  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00ea2d20  4d8b4978                MOV R9,qword ptr [R9 + 0x78]
00ea2d24  488d1d36902500          LEA RBX,[0x10fbd61]
00ea2d2b  b90e000000              MOV ECX,0xe
00ea2d30  488d3d81b1c400          LEA RDI,[0x1aedeb8]
00ea2d37  be01000000              MOV ESI,0x1
00ea2d3c  49b8005847f80d000000    MOV R8,0xdf8475800
00ea2d46  41ffd1                  CALL R9
00ea2d49  ebac                    JMP 0x00ea2cf7
00ea2d4b  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00ea2d50  4c8b0a                  MOV R9,qword ptr [RDX]
00ea2d53  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00ea2d57  4d8b4978                MOV R9,qword ptr [R9 + 0x78]
00ea2d5b  488d1dff8f2500          LEA RBX,[0x10fbd61]
00ea2d62  b90e000000              MOV ECX,0xe
00ea2d67  488d3d8b602400          LEA RDI,[0x10e8df9]
00ea2d6e  be01000000              MOV ESI,0x1
00ea2d73  49b8005847f80d000000    MOV R8,0xdf8475800
00ea2d7d  0f1f00                  NOP dword ptr [RAX]
00ea2d80  41ffd1                  CALL R9
00ea2d83  e96fffffff              JMP 0x00ea2cf7
00ea2d88  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea2d8d  e84ef05cff              CALL 0x00471de0
00ea2d92  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea2d97  e944ffffff              JMP 0x00ea2ce0
