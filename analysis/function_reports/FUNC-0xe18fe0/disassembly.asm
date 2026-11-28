// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.getErrorEventDataFromErrCode
// function_id: FUNC-0xe18fe0
// entry: 0xe18fe0  body_end(excl): 0xe19064
// instructions: 30

00e18fe0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e18fe4  7669                    JBE 0x00e1904f
00e18fe6  55                      PUSH RBP
00e18fe7  4889e5                  MOV RBP,RSP
00e18fea  4883ec30                SUB RSP,0x30
00e18fee  48c744241800000000      MOV qword ptr [RSP + 0x18],0x0
00e18ff7  440f117c2420            MOVUPS xmmword ptr [RSP + 0x20],XMM15
00e18ffd  4889442418              MOV qword ptr [RSP + 0x18],RAX
00e19002  488b1d8f934401          MOV RBX,qword ptr [0x02262398]
00e19009  4889c1                  MOV RCX,RAX
00e1900c  488d05ad621700          LEA RAX,[0xf8f2c0]
00e19013  e828d55fff              CALL 0x00416540
00e19018  488b10                  MOV RDX,qword ptr [RAX]
00e1901b  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00e1901f  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e19024  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e19029  488d0550581d00          LEA RAX,[0xfee880]
00e19030  488d5c2418              LEA RBX,[RSP + 0x18]
00e19035  e8866a5fff              CALL 0x0040fac0
00e1903a  4889c3                  MOV RBX,RAX
00e1903d  488d053c581d00          LEA RAX,[0xfee880]
00e19044  e8178c70ff              CALL 0x00521c60
00e19049  4883c430                ADD RSP,0x30
00e1904d  5d                      POP RBP
00e1904e  c3                      RET
00e1904f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e19054  e8878d65ff              CALL 0x00471de0
00e19059  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e1905e  6690                    NOP
00e19060  e97bffffff              JMP 0x00e18fe0
