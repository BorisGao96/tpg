// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/browser_result_repo::app/internal/web/repository/api_repo/browser_result_repo.(*repo).GetResult
// function_id: FUNC-0xe42180
// entry: 0xe42180  body_end(excl): 0xe42b56
// instructions: 467

00e42180  4c8da424d0fdffff        LEA R12,[RSP + -0x230]
00e42188  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4218c  0f8689090000            JBE 0x00e42b1b
00e42192  55                      PUSH RBP
00e42193  4889e5                  MOV RBP,RSP
00e42196  4881eca8020000          SUB RSP,0x2a8
00e4219d  66440fd6bc24a0020000    MOVQ qword ptr [RSP + 0x2a0],XMM15
00e421a7  4889bc24d0020000        MOV qword ptr [RSP + 0x2d0],RDI
00e421af  4889b424d8020000        MOV qword ptr [RSP + 0x2d8],RSI
00e421b7  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e421bf  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e421c7  c644244700              MOV byte ptr [RSP + 0x47],0x0
00e421cc  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00e421d5  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00e421de  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00e421e7  e874ffffff              CALL 0x00e42160
00e421ec  4889d9                  MOV RCX,RBX
00e421ef  488d3d72c62b00          LEA RDI,[0x10fe868]
00e421f6  be10000000              MOV ESI,0x10
00e421fb  4889c3                  MOV RBX,RAX
00e421fe  31c0                    XOR EAX,EAX
00e42200  e87b7261ff              CALL 0x00459480
00e42205  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e4220d  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e42212  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00e4221b  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00e42224  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00e4222d  488dbc2450010000        LEA RDI,[RSP + 0x150]
00e42235  488d7fd0                LEA RDI,[RDI + -0x30]
00e42239  0f1f8000000000          NOP dword ptr [RAX]
00e42240  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e42245  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4224a  e8e52063ff              CALL 0x00474334
00e4224f  488b6d00                MOV RBP,qword ptr [RBP]
00e42253  488d8c2450010000        LEA RCX,[RSP + 0x150]
00e4225b  48898c2430010000        MOV qword ptr [RSP + 0x130],RCX
00e42263  e8988361ff              CALL 0x0045a600
00e42268  8984242c010000          MOV dword ptr [RSP + 0x12c],EAX
00e4226f  90                      NOP
00e42270  488d0549872000          LEA RAX,[0x104a9c0]
00e42277  488d9c2420010000        LEA RBX,[RSP + 0x120]
00e4227f  488d0d78762a00          LEA RCX,[0x10e98fe]
00e42286  bf03000000              MOV EDI,0x3
00e4228b  e8d05b5dff              CALL 0x00417e60
00e42290  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00e42294  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e42298  48ffc3                  INC RBX
00e4229b  488b10                  MOV RDX,qword ptr [RAX]
00e4229e  6690                    NOP
00e422a0  4839d9                  CMP RCX,RBX
00e422a3  7350                    JNC 0x00e422f5
00e422a5  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e422ad  4889d0                  MOV RAX,RDX
00e422b0  bf01000000              MOV EDI,0x1
00e422b5  488d3504820f00          LEA RSI,[0xf3a4c0]
00e422bc  0f1f4000                NOP dword ptr [RAX]
00e422c0  e81b3461ff              CALL 0x004556e0
00e422c5  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e422cd  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e422d1  833d0873450100          CMP dword ptr [0x022995e0],0x0
00e422d8  740f                    JZ 0x00e422e9
00e422da  e8e11963ff              CALL 0x00473cc0
00e422df  498903                  MOV qword ptr [R11],RAX
00e422e2  488b32                  MOV RSI,qword ptr [RDX]
00e422e5  49897308                MOV qword ptr [R11 + 0x8],RSI
00e422e9  488902                  MOV qword ptr [RDX],RAX
00e422ec  4889c1                  MOV RCX,RAX
00e422ef  4889d0                  MOV RAX,RDX
00e422f2  4889ca                  MOV RDX,RCX
00e422f5  48895808                MOV qword ptr [RAX + 0x8],RBX
00e422f9  488d73ff                LEA RSI,[RBX + -0x1]
00e422fd  48c1e604                SHL RSI,0x4
00e42301  4c8b8424d8020000        MOV R8,qword ptr [RSP + 0x2d8]
00e42309  4c89443208              MOV qword ptr [RDX + RSI*0x1 + 0x8],R8
00e4230e  833dcb72450100          CMP dword ptr [0x022995e0],0x0
00e42315  750b                    JNZ 0x00e42322
00e42317  4c8b8424d0020000        MOV R8,qword ptr [RSP + 0x2d0]
00e4231f  90                      NOP
00e42320  eb18                    JMP 0x00e4233a
00e42322  e8991963ff              CALL 0x00473cc0
00e42327  4c8b8424d0020000        MOV R8,qword ptr [RSP + 0x2d0]
00e4232f  4d8903                  MOV qword ptr [R11],R8
00e42332  4c8b0c32                MOV R9,qword ptr [RDX + RSI*0x1]
00e42336  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e4233a  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00e4233e  90                      NOP
00e4233f  488d057a862000          LEA RAX,[0x104a9c0]
00e42346  488d9c2420010000        LEA RBX,[RSP + 0x120]
00e4234e  488d0d9bcf2a00          LEA RCX,[0x10ef2f0]
00e42355  bf05000000              MOV EDI,0x5
00e4235a  e8015b5dff              CALL 0x00417e60
00e4235f  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00e42363  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e42367  48ffc3                  INC RBX
00e4236a  488b10                  MOV RDX,qword ptr [RAX]
00e4236d  4839d9                  CMP RCX,RBX
00e42370  734c                    JNC 0x00e423be
00e42372  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e4237a  4889d0                  MOV RAX,RDX
00e4237d  bf01000000              MOV EDI,0x1
00e42382  488d3537810f00          LEA RSI,[0xf3a4c0]
00e42389  e8523361ff              CALL 0x004556e0
00e4238e  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e42396  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e4239a  833d3f72450100          CMP dword ptr [0x022995e0],0x0
00e423a1  740f                    JZ 0x00e423b2
00e423a3  e8181963ff              CALL 0x00473cc0
00e423a8  498903                  MOV qword ptr [R11],RAX
00e423ab  488b0a                  MOV RCX,qword ptr [RDX]
00e423ae  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e423b2  488902                  MOV qword ptr [RDX],RAX
00e423b5  4889c1                  MOV RCX,RAX
00e423b8  4889d0                  MOV RAX,RDX
00e423bb  4889ca                  MOV RDX,RCX
00e423be  48895808                MOV qword ptr [RAX + 0x8],RBX
00e423c2  488d4bff                LEA RCX,[RBX + -0x1]
00e423c6  48c1e104                SHL RCX,0x4
00e423ca  48c7440a0801000000      MOV qword ptr [RDX + RCX*0x1 + 0x8],0x1
00e423d3  833d0672450100          CMP dword ptr [0x022995e0],0x0
00e423da  740c                    JZ 0x00e423e8
00e423dc  488b340a                MOV RSI,qword ptr [RDX + RCX*0x1]
00e423e0  e8bb1863ff              CALL 0x00473ca0
00e423e5  498933                  MOV qword ptr [R11],RSI
00e423e8  488d35c9baca00          LEA RSI,[0x1aedeb8]
00e423ef  4889340a                MOV qword ptr [RDX + RCX*0x1],RSI
00e423f3  488d05ed9e2b00          LEA RAX,[0x10fc2e7]
00e423fa  bb0e000000              MOV EBX,0xe
00e423ff  90                      NOP
00e42400  e83bfcffff              CALL 0x00e42040
00e42405  488d1db4694501          LEA RBX,[0x2298dc0]
00e4240c  4889c1                  MOV RCX,RAX
00e4240f  488d059ae3cb00          LEA RAX,[0x1b007b0]
00e42416  e845c66fff              CALL 0x0053ea60
00e4241b  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00e42423  c644244701              MOV byte ptr [RSP + 0x47],0x1
00e42428  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e42430  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e42435  488d35bb7a2a00          LEA RSI,[0x10e9ef7]
00e4243c  41b804000000            MOV R8D,0x4
00e42442  e8f95decff              CALL 0x00d08240
00e42447  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e4244f  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00e42453  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00e42457  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e4245f  90                      NOP
00e42460  90                      NOP
00e42461  bb0c000000              MOV EBX,0xc
00e42466  488d0530772b00          LEA RAX,[0x10f9b9d]
00e4246d  e88eee8fff              CALL 0x00741300
00e42472  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e4247a  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e4247f  488d057ab31000          LEA RAX,[0xf4d800]
00e42486  e8f5fe5cff              CALL 0x00412380
00e4248b  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e42493  48c7400821000000        MOV qword ptr [RAX + 0x8],0x21
00e4249b  488d0d232c2d00          LEA RCX,[0x11150c5]
00e424a2  488908                  MOV qword ptr [RAX],RCX
00e424a5  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00e424ad  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e424b5  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e424ba  488d059f641f00          LEA RAX,[0x1038960]
00e424c1  e89a595dff              CALL 0x00417e60
00e424c6  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e424ce  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e424d6  833d0371450100          CMP dword ptr [0x022995e0],0x0
00e424dd  750a                    JNZ 0x00e424e9
00e424df  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e424e7  eb17                    JMP 0x00e42500
00e424e9  e8d21763ff              CALL 0x00473cc0
00e424ee  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e424f6  49890b                  MOV qword ptr [R11],RCX
00e424f9  488b10                  MOV RDX,qword ptr [RAX]
00e424fc  49895308                MOV qword ptr [R11 + 0x8],RDX
00e42500  488908                  MOV qword ptr [RAX],RCX
00e42503  488d842420010000        LEA RAX,[RSP + 0x120]
00e4250b  e8f0bc74ff              CALL 0x0058e200
00e42510  e80bd85cff              CALL 0x0040fd20
00e42515  488d1da47f0f00          LEA RBX,[0xf3a4c0]
00e4251c  4889c1                  MOV RCX,RAX
00e4251f  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e42527  e85460ecff              CALL 0x00d08580
00e4252c  90                      NOP
00e4252d  48c7407801000000        MOV qword ptr [RAX + 0x78],0x1
00e42535  488b0d94014001          MOV RCX,qword ptr [0x022426d0]
00e4253c  488b1595014001          MOV RDX,qword ptr [0x022426d8]
00e42543  48894858                MOV qword ptr [RAX + 0x58],RCX
00e42547  833d9270450100          CMP dword ptr [0x022995e0],0x0
00e4254e  7410                    JZ 0x00e42560
00e42550  e86b1763ff              CALL 0x00473cc0
00e42555  498913                  MOV qword ptr [R11],RDX
00e42558  488b4860                MOV RCX,qword ptr [RAX + 0x60]
00e4255c  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e42560  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e42568  48895060                MOV qword ptr [RAX + 0x60],RDX
00e4256c  48c78424b000000000000000  MOV qword ptr [RSP + 0xb0],0x0
00e42578  488d05617a1900          LEA RAX,[0xfd9fe0]
00e4257f  90                      NOP
00e42580  e8fbfd5cff              CALL 0x00412380
00e42585  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e4258d  488d0d2c32eeff          LEA RCX,[0xd257c0]
00e42594  488908                  MOV qword ptr [RAX],RCX
00e42597  488d05620b1b00          LEA RAX,[0xff3100]
00e4259e  6690                    NOP
00e425a0  e8dbfd5cff              CALL 0x00412380
00e425a5  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e425aa  48894808                MOV qword ptr [RAX + 0x8],RCX
00e425ae  833d2b70450100          CMP dword ptr [0x022995e0],0x0
00e425b5  750b                    JNZ 0x00e425c2
00e425b7  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e425bf  90                      NOP
00e425c0  eb10                    JMP 0x00e425d2
00e425c2  e8d91663ff              CALL 0x00473ca0
00e425c7  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e425cf  498913                  MOV qword ptr [R11],RDX
00e425d2  488910                  MOV qword ptr [RAX],RDX
00e425d5  48c740180e000000        MOV qword ptr [RAX + 0x18],0xe
00e425dd  4c8d05039d2b00          LEA R8,[0x10fc2e7]
00e425e4  4c894010                MOV qword ptr [RAX + 0x10],R8
00e425e8  833df16f450100          CMP dword ptr [0x022995e0],0x0
00e425ef  750f                    JNZ 0x00e42600
00e425f1  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00e425f9  eb1d                    JMP 0x00e42618
00e42600  e8bb1663ff              CALL 0x00473cc0
00e42605  498903                  MOV qword ptr [R11],RAX
00e42608  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00e42610  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e42614  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e42618  49894008                MOV qword ptr [R8 + 0x8],RAX
00e4261c  4c898424b0000000        MOV qword ptr [RSP + 0xb0],R8
00e42624  4c8b842480000000        MOV R8,qword ptr [RSP + 0x80]
00e4262c  498b9890000000          MOV RBX,qword ptr [R8 + 0x90]
00e42633  4c8d4b01                LEA R9,[RBX + 0x1]
00e42637  4d8b9098000000          MOV R10,qword ptr [R8 + 0x98]
00e4263e  498b8088000000          MOV RAX,qword ptr [R8 + 0x88]
00e42645  4d39ca                  CMP R10,R9
00e42648  7327                    JNC 0x00e42671
00e4264a  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e4264f  4c89cb                  MOV RBX,R9
00e42652  4c89d1                  MOV RCX,R10
00e42655  bf01000000              MOV EDI,0x1
00e4265a  488d35bf211400          LEA RSI,[0xf84820]
00e42661  e87a3061ff              CALL 0x004556e0
00e42666  4989d9                  MOV R9,RBX
00e42669  4989ca                  MOV R10,RCX
00e4266c  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e42671  4c894c2478              MOV qword ptr [RSP + 0x78],R9
00e42676  4c89542470              MOV qword ptr [RSP + 0x70],R10
00e4267b  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e42683  4889da                  MOV RDX,RBX
00e42686  4c29d3                  SUB RBX,R10
00e42689  4c89c9                  MOV RCX,R9
00e4268c  4829d1                  SUB RCX,RDX
00e4268f  48c1e203                SHL RDX,0x3
00e42693  48c1fb3f                SAR RBX,0x3f
00e42697  4821da                  AND RDX,RBX
00e4269a  488d1c10                LEA RBX,[RAX + RDX*0x1]
00e4269e  488dbc24b0000000        LEA RDI,[RSP + 0xb0]
00e426a6  be01000000              MOV ESI,0x1
00e426ab  488d056e211400          LEA RAX,[0xf84820]
00e426b2  e8a9655dff              CALL 0x00418c60
00e426b7  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e426bc  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e426c4  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00e426cb  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e426d0  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00e426d7  833d026f450100          CMP dword ptr [0x022995e0],0x0
00e426de  6690                    NOP
00e426e0  750a                    JNZ 0x00e426ec
00e426e2  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e426ea  eb1b                    JMP 0x00e42707
00e426ec  e8cf1563ff              CALL 0x00473cc0
00e426f1  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e426f9  49890b                  MOV qword ptr [R11],RCX
00e426fc  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00e42703  49895308                MOV qword ptr [R11 + 0x8],RDX
00e42707  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00e4270e  e84d7eecff              CALL 0x00d0a560
00e42713  4885ff                  TEST RDI,RDI
00e42716  0f8471010000            JZ 0x00e4288d
00e4271c  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00e42721  4889b42498000000        MOV qword ptr [RSP + 0x98],RSI
00e42729  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e4272d  4889f0                  MOV RAX,RSI
00e42730  ffd1                    CALL RCX
00e42732  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e4273a  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e4273f  488d053acd1000          LEA RAX,[0xf4f480]
00e42746  e835fc5cff              CALL 0x00412380
00e4274b  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e42753  488d0d667d0f00          LEA RCX,[0xf3a4c0]
00e4275a  488908                  MOV qword ptr [RAX],RCX
00e4275d  488d152c20cb00          LEA RDX,[0x1af4790]
00e42764  48895008                MOV qword ptr [RAX + 0x8],RDX
00e42768  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e4276d  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e42775  e8a6d55cff              CALL 0x0040fd20
00e4277a  488d0d3f7d0f00          LEA RCX,[0xf3a4c0]
00e42781  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e42789  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e4278d  833d4c6e450100          CMP dword ptr [0x022995e0],0x0
00e42794  7410                    JZ 0x00e427a6
00e42796  e8251563ff              CALL 0x00473cc0
00e4279b  498903                  MOV qword ptr [R11],RAX
00e4279e  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e427a2  49897308                MOV qword ptr [R11 + 0x8],RSI
00e427a6  48894218                MOV qword ptr [RDX + 0x18],RAX
00e427aa  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e427b2  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00e427b7  e864d55cff              CALL 0x0040fd20
00e427bc  488d0dfd7c0f00          LEA RCX,[0xf3a4c0]
00e427c3  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e427cb  48894a20                MOV qword ptr [RDX + 0x20],RCX
00e427cf  833d0a6e450100          CMP dword ptr [0x022995e0],0x0
00e427d6  7410                    JZ 0x00e427e8
00e427d8  e8e31463ff              CALL 0x00473cc0
00e427dd  498903                  MOV qword ptr [R11],RAX
00e427e0  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00e427e4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e427e8  48894228                MOV qword ptr [RDX + 0x28],RAX
00e427ec  488b8424c0020000        MOV RAX,qword ptr [RSP + 0x2c0]
00e427f4  488b9c24c8020000        MOV RBX,qword ptr [RSP + 0x2c8]
00e427fc  4889d1                  MOV RCX,RDX
00e427ff  bf03000000              MOV EDI,0x3
00e42804  4889fe                  MOV RSI,RDI
00e42807  e89496edff              CALL 0x00d1bea0
00e4280c  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e42811  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e42819  488d0de7922c00          LEA RCX,[0x110bb07]
00e42820  bf1a000000              MOV EDI,0x1a
00e42825  e8164ac1ff              CALL 0x00a57240
00e4282a  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00e42833  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e4283b  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00e42843  48c74424487d270000      MOV qword ptr [RSP + 0x48],0x277d
00e4284c  c644244700              MOV byte ptr [RSP + 0x47],0x0
00e42851  488b9424a0020000        MOV RDX,qword ptr [RSP + 0x2a0]
00e42859  4c8b02                  MOV R8,qword ptr [RDX]
00e4285c  41ffd0                  CALL R8
00e4285f  488b742448              MOV RSI,qword ptr [RSP + 0x48]
00e42864  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e4286c  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00e42874  488bbc2408010000        MOV RDI,qword ptr [RSP + 0x108]
00e4287c  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e42884  4881c4a8020000          ADD RSP,0x2a8
00e4288b  5d                      POP RBP
00e4288c  c3                      RET
00e4288d  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e42895  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e4289a  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00e4289f  488d059a0e1b00          LEA RAX,[0xff3740]
00e428a6  e8d5fa5cff              CALL 0x00412380
00e428ab  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e428b3  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e428b8  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e428bd  488d3ddcb40d00          LEA RDI,[0xf1dda0]
00e428c4  4889c6                  MOV RSI,RAX
00e428c7  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e428cf  e82c8b6dff              CALL 0x0051b400
00e428d4  4885c0                  TEST RAX,RAX
00e428d7  0f8477010000            JZ 0x00e42a54
00e428dd  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00e428e5  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e428ea  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e428ee  4889d8                  MOV RAX,RBX
00e428f1  ffd1                    CALL RCX
00e428f3  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e428fb  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e42900  488d0579cb1000          LEA RAX,[0xf4f480]
00e42907  e874fa5cff              CALL 0x00412380
00e4290c  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e42914  488d0da57b0f00          LEA RCX,[0xf3a4c0]
00e4291b  488908                  MOV qword ptr [RAX],RCX
00e4291e  488d157b1ecb00          LEA RDX,[0x1af47a0]
00e42925  48895008                MOV qword ptr [RAX + 0x8],RDX
00e42929  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e4292e  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e42936  e8e5d35cff              CALL 0x0040fd20
00e4293b  488d0d7e7b0f00          LEA RCX,[0xf3a4c0]
00e42942  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e4294a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e4294e  833d8b6c450100          CMP dword ptr [0x022995e0],0x0
00e42955  7410                    JZ 0x00e42967
00e42957  e8641363ff              CALL 0x00473cc0
00e4295c  498903                  MOV qword ptr [R11],RAX
00e4295f  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e42963  49897308                MOV qword ptr [R11 + 0x8],RSI
00e42967  48894218                MOV qword ptr [RDX + 0x18],RAX
00e4296b  31c0                    XOR EAX,EAX
00e4296d  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e42975  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e4297a  e8816e61ff              CALL 0x00459800
00e4297f  90                      NOP
00e42980  e89bd35cff              CALL 0x0040fd20
00e42985  488d15347b0f00          LEA RDX,[0xf3a4c0]
00e4298c  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e42994  48895120                MOV qword ptr [RCX + 0x20],RDX
00e42998  833d416c450100          CMP dword ptr [0x022995e0],0x0
00e4299f  90                      NOP
00e429a0  7410                    JZ 0x00e429b2
00e429a2  e8191363ff              CALL 0x00473cc0
00e429a7  498903                  MOV qword ptr [R11],RAX
00e429aa  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00e429ae  49895308                MOV qword ptr [R11 + 0x8],RDX
00e429b2  48894128                MOV qword ptr [RCX + 0x28],RAX
00e429b6  488b8424c0020000        MOV RAX,qword ptr [RSP + 0x2c0]
00e429be  488b9c24c8020000        MOV RBX,qword ptr [RSP + 0x2c8]
00e429c6  bf03000000              MOV EDI,0x3
00e429cb  4889fe                  MOV RSI,RDI
00e429ce  e8cd94edff              CALL 0x00d1bea0
00e429d3  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e429d8  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e429e0  488d0dfd8f2d00          LEA RCX,[0x111b9e4]
00e429e7  bf25000000              MOV EDI,0x25
00e429ec  e84f48c1ff              CALL 0x00a57240
00e429f1  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00e429fa  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e42a02  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00e42a0a  48c74424489a270000      MOV qword ptr [RSP + 0x48],0x279a
00e42a13  c644244700              MOV byte ptr [RSP + 0x47],0x0
00e42a18  488b9424a0020000        MOV RDX,qword ptr [RSP + 0x2a0]
00e42a20  4c8b02                  MOV R8,qword ptr [RDX]
00e42a23  41ffd0                  CALL R8
00e42a26  488b742448              MOV RSI,qword ptr [RSP + 0x48]
00e42a2b  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e42a33  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00e42a3b  488bbc2408010000        MOV RDI,qword ptr [RSP + 0x108]
00e42a43  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e42a4b  4881c4a8020000          ADD RSP,0x2a8
00e42a52  5d                      POP RBP
00e42a53  c3                      RET
00e42a54  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e42a5c  488b0a                  MOV RCX,qword ptr [RDX]
00e42a5f  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e42a63  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00e42a67  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e42a6b  488b8424c0020000        MOV RAX,qword ptr [RSP + 0x2c0]
00e42a73  488b9c24c8020000        MOV RBX,qword ptr [RSP + 0x2c8]
00e42a7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e42a80  e8db000000              CALL 0x00e42b60
00e42a85  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e42a8d  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00e42a95  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00e42a9e  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00e42aa7  c644244700              MOV byte ptr [RSP + 0x47],0x0
00e42aac  488b9424a0020000        MOV RDX,qword ptr [RSP + 0x2a0]
00e42ab4  4c8b0a                  MOV R9,qword ptr [RDX]
00e42ab7  41ffd1                  CALL R9
00e42aba  488b742448              MOV RSI,qword ptr [RSP + 0x48]
00e42abf  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e42ac7  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e42acf  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00e42ad7  488bbc2408010000        MOV RDI,qword ptr [RSP + 0x108]
00e42adf  4881c4a8020000          ADD RSP,0x2a8
00e42ae6  5d                      POP RBP
00e42ae7  c3                      RET
00e42b1b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e42b20  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e42b25  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e42b2a  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e42b2f  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e42b34  e8a7f262ff              CALL 0x00471de0
00e42b39  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e42b3e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e42b43  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e42b48  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e42b4d  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e42b52  e929f6ffff              JMP 0x00e42180
