// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).GetResult
// function_id: FUNC-0xd4cb40
// entry: 0xd4cb40  body_end(excl): 0xd4cd84
// instructions: 140

00d4cb40  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d4cb44  0f86ea010000            JBE 0x00d4cd34
00d4cb4a  55                      PUSH RBP
00d4cb4b  4889e5                  MOV RBP,RSP
00d4cb4e  4883ec50                SUB RSP,0x50
00d4cb52  4c89842488000000        MOV qword ptr [RSP + 0x88],R8
00d4cb5a  4889b42480000000        MOV qword ptr [RSP + 0x80],RSI
00d4cb62  48897c2478              MOV qword ptr [RSP + 0x78],RDI
00d4cb67  4889442448              MOV qword ptr [RSP + 0x48],RAX
00d4cb6c  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00d4cb71  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d4cb76  4c898c2490000000        MOV qword ptr [RSP + 0x90],R9
00d4cb7e  4889d8                  MOV RAX,RBX
00d4cb81  4889cb                  MOV RBX,RCX
00d4cb84  e897dffcff              CALL 0x00d1ab20
00d4cb89  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00d4cb8e  4889442440              MOV qword ptr [RSP + 0x40],RAX
00d4cb93  4883fb35                CMP RBX,0x35
00d4cb97  7404                    JZ 0x00d4cb9d
00d4cb99  31c9                    XOR ECX,ECX
00d4cb9b  eb1d                    JMP 0x00d4cbba
00d4cb9d  488d1d94f73d00          LEA RBX,[0x112c338]
00d4cba4  b935000000              MOV ECX,0x35
00d4cba9  e8d2ab6bff              CALL 0x00407780
00d4cbae  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00d4cbb3  89c1                    MOV ECX,EAX
00d4cbb5  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d4cbba  84c9                    TEST CL,CL
00d4cbbc  7407                    JZ 0x00d4cbc5
00d4cbbe  b901000000              MOV ECX,0x1
00d4cbc3  eb2c                    JMP 0x00d4cbf1
00d4cbc5  4883fb35                CMP RBX,0x35
00d4cbc9  7404                    JZ 0x00d4cbcf
00d4cbcb  31c9                    XOR ECX,ECX
00d4cbcd  eb22                    JMP 0x00d4cbf1
00d4cbcf  488d1d97f73d00          LEA RBX,[0x112c36d]
00d4cbd6  b935000000              MOV ECX,0x35
00d4cbdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4cbe0  e89bab6bff              CALL 0x00407780
00d4cbe5  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00d4cbea  89c1                    MOV ECX,EAX
00d4cbec  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d4cbf1  84c9                    TEST CL,CL
00d4cbf3  740b                    JZ 0x00d4cc00
00d4cbf5  b901000000              MOV ECX,0x1
00d4cbfa  eb2b                    JMP 0x00d4cc27
00d4cc00  4883fb35                CMP RBX,0x35
00d4cc04  7404                    JZ 0x00d4cc0a
00d4cc06  31c9                    XOR ECX,ECX
00d4cc08  eb1d                    JMP 0x00d4cc27
00d4cc0a  488d1d91f73d00          LEA RBX,[0x112c3a2]
00d4cc11  b935000000              MOV ECX,0x35
00d4cc16  e865ab6bff              CALL 0x00407780
00d4cc1b  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00d4cc20  89c1                    MOV ECX,EAX
00d4cc22  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d4cc27  84c9                    TEST CL,CL
00d4cc29  751f                    JNZ 0x00d4cc4a
00d4cc2b  4883fb35                CMP RBX,0x35
00d4cc2f  7404                    JZ 0x00d4cc35
00d4cc31  31c0                    XOR EAX,EAX
00d4cc33  eb11                    JMP 0x00d4cc46
00d4cc35  488d1d9bf73d00          LEA RBX,[0x112c3d7]
00d4cc3c  b935000000              MOV ECX,0x35
00d4cc41  e83aab6bff              CALL 0x00407780
00d4cc46  84c0                    TEST AL,AL
00d4cc48  7437                    JZ 0x00d4cc81
00d4cc4a  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00d4cc4f  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00d4cc54  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d4cc59  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00d4cc5e  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00d4cc66  4c8b842488000000        MOV R8,qword ptr [RSP + 0x88]
00d4cc6e  4c8b8c2490000000        MOV R9,qword ptr [RSP + 0x90]
00d4cc76  e845aeffff              CALL 0x00d47ac0
00d4cc7b  4883c450                ADD RSP,0x50
00d4cc7f  5d                      POP RBP
00d4cc80  c3                      RET
00d4cc81  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d4cc89  4883fa06                CMP RDX,0x6
00d4cc8d  754a                    JNZ 0x00d4ccd9
00d4cc8f  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00d4cc97  813a616e7377            CMP dword ptr [RDX],0x77736e61
00d4cc9d  752b                    JNZ 0x00d4ccca
00d4cc9f  66817a046572            CMP word ptr [RDX + 0x4],0x7265
00d4cca5  740f                    JZ 0x00d4ccb6
00d4cca7  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d4ccaf  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00d4ccb4  eb30                    JMP 0x00d4cce6
00d4ccb6  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00d4ccbb  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d4ccc3  e8d8000000              CALL 0x00d4cda0
00d4ccc8  eb1c                    JMP 0x00d4cce6
00d4ccca  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d4ccd2  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00d4ccd7  eb0d                    JMP 0x00d4cce6
00d4ccd9  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d4cce1  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00d4cce6  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d4cceb  4889c7                  MOV RDI,RAX
00d4ccee  4889de                  MOV RSI,RBX
00d4ccf1  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00d4ccf6  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00d4ccfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4cd00  e85b020000              CALL 0x00d4cf60
00d4cd05  4885f6                  TEST RSI,RSI
00d4cd08  7415                    JZ 0x00d4cd1f
00d4cd0a  4889cb                  MOV RBX,RCX
00d4cd0d  4889f9                  MOV RCX,RDI
00d4cd10  4889f7                  MOV RDI,RSI
00d4cd13  4c89c6                  MOV RSI,R8
00d4cd16  4d89c8                  MOV R8,R9
00d4cd19  4883c450                ADD RSP,0x50
00d4cd1d  5d                      POP RBP
00d4cd1e  c3                      RET
00d4cd1f  4889cb                  MOV RBX,RCX
00d4cd22  4889f9                  MOV RCX,RDI
00d4cd25  4889f7                  MOV RDI,RSI
00d4cd28  4c89c6                  MOV RSI,R8
00d4cd2b  4d89c8                  MOV R8,R9
00d4cd2e  4883c450                ADD RSP,0x50
00d4cd32  5d                      POP RBP
00d4cd33  c3                      RET
00d4cd34  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4cd39  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d4cd3e  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d4cd43  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d4cd48  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d4cd4d  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d4cd52  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d4cd57  e8845072ff              CALL 0x00471de0
00d4cd5c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4cd61  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d4cd66  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d4cd6b  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d4cd70  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d4cd75  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d4cd7a  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d4cd7f  90                      NOP
00d4cd80  e9bbfdffff              JMP 0x00d4cb40
