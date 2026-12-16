### type:.eq.go.opentelemetry.io/otel/attribute.Value
| # | orig VA | bytes | mnem | operands | regen VA | bytes= | mnem= | op= |
|---|---------|-------|------|----------|----------|--------|-------|-----|
| 0 | 0xbe80e0 | 493b6610 | CMPQ | SP, 0x10(R14) | 0xa6eae0 | = | = | = |
| 1 | 0xbe80e4 | 767b | JBE | 0xbe8161 | 0xa6eae4 | = | = | X |
| 2 | 0xbe80e6 | 55 | PUSHQ | BP | 0xa6eae6 | = | = | = |
| 3 | 0xbe80e7 | 4889e5 | MOVQ | SP, BP | 0xa6eae7 | = | = | = |
| 4 | 0xbe80ea | 4883ec18 | SUBQ | $0x18, SP | 0xa6eaea | = | = | = |
| 5 | 0xbe80ee | 488b10 | MOVQ | 0(AX), DX | 0xa6eaee | = | = | = |
| 6 | 0xbe80f1 | 483913 | CMPQ | 0(BX), DX | 0xa6eaf1 | = | = | = |
| 7 | 0xbe80f4 | 7563 | JNE | 0xbe8159 | 0xa6eaf4 | = | = | X |
| 8 | 0xbe80f6 | 488b5008 | MOVQ | 0x8(AX), DX | 0xa6eaf6 | = | = | = |
| 9 | 0xbe80fa | 660f1f440000 | NOPW | 0(AX)(AX*1) | 0xa6eafa | = | = | = |
| 10 | 0xbe8100 | 48395308 | CMPQ | 0x8(BX), DX | 0xa6eb00 | = | = | = |
| 11 | 0xbe8104 | 7553 | JNE | 0xbe8159 | 0xa6eb04 | = | = | X |
| 12 | 0xbe8106 | 488b4818 | MOVQ | 0x18(AX), CX | 0xa6eb06 | = | = | = |
| 13 | 0xbe810a | 48394b18 | CMPQ | 0x18(BX), CX | 0xa6eb0a | = | = | = |
| 14 | 0xbe810e | 7549 | JNE | 0xbe8159 | 0xa6eb0e | = | = | X |
| 15 | 0xbe8110 | 4889442428 | MOVQ | AX, 0x28(SP) | 0xa6eb10 | = | = | = |
| 16 | 0xbe8115 | 48895c2430 | MOVQ | BX, 0x30(SP) | 0xa6eb15 | = | = | = |
| 17 | 0xbe811a | 488b5310 | MOVQ | 0x10(BX), DX | 0xa6eb1a | = | = | = |
| 18 | 0xbe811e | 488b7010 | MOVQ | 0x10(AX), SI | 0xa6eb1e | = | = | = |
| 19 | 0xbe8122 | 4889f0 | MOVQ | SI, AX | 0xa6eb22 | = | = | = |
| 20 | 0xbe8125 | 4889d3 | MOVQ | DX, BX | 0xa6eb25 | = | = | = |
| 21 | 0xbe8128 | e853f681ff | CALL | runtime.memequal(SB) | 0xa6eb28 | X | = | = |
| 22 | 0xbe812d | 84c0 | TESTL | AL, AL | 0xa6eb2d | = | = | = |
| 23 | 0xbe812f | 7428 | JE | 0xbe8159 | 0xa6eb2f | = | = | X |
| 24 | 0xbe8131 | 488b542428 | MOVQ | 0x28(SP), DX | 0xa6eb31 | = | = | = |
| 25 | 0xbe8136 | 488b4220 | MOVQ | 0x20(DX), AX | 0xa6eb36 | = | = | = |
| 26 | 0xbe813a | 488b742430 | MOVQ | 0x30(SP), SI | 0xa6eb3a | = | = | = |
| 27 | 0xbe813f | 90 | NOPL |  | 0xa6eb3f | = | = | = |
| 28 | 0xbe8140 | 48394620 | CMPQ | 0x20(SI), AX | 0xa6eb40 | = | = | = |
| 29 | 0xbe8144 | 7404 | JE | 0xbe814a | 0xa6eb44 | = | = | X |
| 30 | 0xbe8146 | 31c0 | XORL | AX, AX | 0xa6eb46 | = | = | = |
| 31 | 0xbe8148 | eb11 | JMP | 0xbe815b | 0xa6eb48 | = | = | X |
| 32 | 0xbe814a | 488b5a28 | MOVQ | 0x28(DX), BX | 0xa6eb4a | = | = | = |
| 33 | 0xbe814e | 488b4e28 | MOVQ | 0x28(SI), CX | 0xa6eb4e | = | = | = |
| 34 | 0xbe8152 | e8690782ff | CALL | runtime.efaceeq(SB) | 0xa6eb52 | X | = | = |
| 35 | 0xbe8157 | eb02 | JMP | 0xbe815b | 0xa6eb57 | = | = | X |
| 36 | 0xbe8159 | 31c0 | XORL | AX, AX | 0xa6eb59 | = | = | = |
| 37 | 0xbe815b | 4883c418 | ADDQ | $0x18, SP | 0xa6eb5b | = | = | = |
| 38 | 0xbe815f | 5d | POPQ | BP | 0xa6eb5f | = | = | = |
| 39 | 0xbe8160 | c3 | RET |  | 0xa6eb60 | = | = | = |
| 40 | 0xbe8161 | 4889442408 | MOVQ | AX, 0x8(SP) | 0xa6eb61 | = | = | = |
| 41 | 0xbe8166 | 48895c2410 | MOVQ | BX, 0x10(SP) | 0xa6eb66 | = | = | = |
| 42 | 0xbe816b | e8709c88ff | CALL | runtime.morestack_noctxt.abi0(SB) | 0xa6eb6b | X | = | = |
| 43 | 0xbe8170 | 488b442408 | MOVQ | 0x8(SP), AX | 0xa6eb70 | = | = | = |
| 44 | 0xbe8175 | 488b5c2410 | MOVQ | 0x10(SP), BX | 0xa6eb75 | = | = | = |
| 45 | 0xbe817a | e961ffffff | JMP | type:.eq.go.opentelemetry.io/otel/attribute.Value(SB) | 0xa6eb7a | = | = | = |

### type:.eq.go.opentelemetry.io/otel/attribute.KeyValue
| # | orig VA | bytes | mnem | operands | regen VA | bytes= | mnem= | op= |
|---|---------|-------|------|----------|----------|--------|-------|-----|
| 0 | 0xbe8180 | 493b6610 | CMPQ | SP, 0x10(R14) | 0xa6eb80 | = | = | = |
| 1 | 0xbe8184 | 7652 | JBE | 0xbe81d8 | 0xa6eb84 | = | = | X |
| 2 | 0xbe8186 | 55 | PUSHQ | BP | 0xa6eb86 | = | = | = |
| 3 | 0xbe8187 | 4889e5 | MOVQ | SP, BP | 0xa6eb87 | = | = | = |
| 4 | 0xbe818a | 4883ec18 | SUBQ | $0x18, SP | 0xa6eb8a | = | = | = |
| 5 | 0xbe818e | 488b4808 | MOVQ | 0x8(AX), CX | 0xa6eb8e | = | = | = |
| 6 | 0xbe8192 | 48394b08 | CMPQ | 0x8(BX), CX | 0xa6eb92 | = | = | = |
| 7 | 0xbe8196 | 751f | JNE | 0xbe81b7 | 0xa6eb96 | = | = | X |
| 8 | 0xbe8198 | 4889442428 | MOVQ | AX, 0x28(SP) | 0xa6eb98 | = | = | = |
| 9 | 0xbe819d | 48895c2430 | MOVQ | BX, 0x30(SP) | 0xa6eb9d | = | = | = |
| 10 | 0xbe81a2 | 488b13 | MOVQ | 0(BX), DX | 0xa6eba2 | = | = | = |
| 11 | 0xbe81a5 | 488b30 | MOVQ | 0(AX), SI | 0xa6eba5 | = | = | = |
| 12 | 0xbe81a8 | 4889f0 | MOVQ | SI, AX | 0xa6eba8 | = | = | = |
| 13 | 0xbe81ab | 4889d3 | MOVQ | DX, BX | 0xa6ebab | = | = | = |
| 14 | 0xbe81ae | e8cdf581ff | CALL | runtime.memequal(SB) | 0xa6ebae | X | = | = |
| 15 | 0xbe81b3 | 84c0 | TESTL | AL, AL | 0xa6ebb3 | = | = | = |
| 16 | 0xbe81b5 | 7504 | JNE | 0xbe81bb | 0xa6ebb5 | = | = | X |
| 17 | 0xbe81b7 | 31c0 | XORL | AX, AX | 0xa6ebb7 | = | = | = |
| 18 | 0xbe81b9 | eb17 | JMP | 0xbe81d2 | 0xa6ebb9 | = | = | X |
| 19 | 0xbe81bb | 488b442428 | MOVQ | 0x28(SP), AX | 0xa6ebbb | = | = | = |
| 20 | 0xbe81c0 | 4883c010 | ADDQ | $0x10, AX | 0xa6ebc0 | = | = | = |
| 21 | 0xbe81c4 | 488b5c2430 | MOVQ | 0x30(SP), BX | 0xa6ebc4 | = | = | = |
| 22 | 0xbe81c9 | 4883c310 | ADDQ | $0x10, BX | 0xa6ebc9 | = | = | = |
| 23 | 0xbe81cd | e80effffff | CALL | type:.eq.go.opentelemetry.io/otel/attribute.Value(SB) | 0xa6ebcd | = | = | = |
| 24 | 0xbe81d2 | 4883c418 | ADDQ | $0x18, SP | 0xa6ebd2 | = | = | = |
| 25 | 0xbe81d6 | 5d | POPQ | BP | 0xa6ebd6 | = | = | = |
| 26 | 0xbe81d7 | c3 | RET |  | 0xa6ebd7 | = | = | = |
| 27 | 0xbe81d8 | 4889442408 | MOVQ | AX, 0x8(SP) | 0xa6ebd8 | = | = | = |
| 28 | 0xbe81dd | 48895c2410 | MOVQ | BX, 0x10(SP) | 0xa6ebdd | = | = | = |
| 29 | 0xbe81e2 | e8f99b88ff | CALL | runtime.morestack_noctxt.abi0(SB) | 0xa6ebe2 | X | = | = |
| 30 | 0xbe81e7 | 488b442408 | MOVQ | 0x8(SP), AX | 0xa6ebe7 | = | = | = |
| 31 | 0xbe81ec | 488b5c2410 | MOVQ | 0x10(SP), BX | 0xa6ebec | = | = | = |
| 32 | 0xbe81f1 | eb8d | JMP | type:.eq.go.opentelemetry.io/otel/attribute.KeyValue(SB) | 0xa6ebf1 | = | = | = |

### type:.eq.[2]go.opentelemetry.io/otel/attribute.KeyValue
| # | orig VA | bytes | mnem | operands | regen VA | bytes= | mnem= | op= |
|---|---------|-------|------|----------|----------|--------|-------|-----|
| 0 | 0xbea660 | 493b6610 | CMPQ | SP, 0x10(R14) | 0xa71060 | = | = | = |
| 1 | 0xbea664 | 765f | JBE | 0xbea6c5 | 0xa71064 | = | = | X |
| 2 | 0xbea666 | 55 | PUSHQ | BP | 0xa71066 | = | = | = |
| 3 | 0xbea667 | 4889e5 | MOVQ | SP, BP | 0xa71067 | = | = | = |
| 4 | 0xbea66a | 4883ec18 | SUBQ | $0x18, SP | 0xa7106a | = | = | = |
| 5 | 0xbea66e | 4889442428 | MOVQ | AX, 0x28(SP) | 0xa7106e | = | = | = |
| 6 | 0xbea673 | 48895c2430 | MOVQ | BX, 0x30(SP) | 0xa71073 | = | = | = |
| 7 | 0xbea678 | 31c9 | XORL | CX, CX | 0xa71078 | = | = | = |
| 8 | 0xbea67a | eb12 | JMP | 0xbea68e | 0xa7107a | = | = | X |
| 9 | 0xbea67c | 488b4c2410 | MOVQ | 0x10(SP), CX | 0xa7107c | = | = | = |
| 10 | 0xbea681 | 48ffc1 | INCQ | CX | 0xa71081 | = | = | = |
| 11 | 0xbea684 | 488b442428 | MOVQ | 0x28(SP), AX | 0xa71084 | = | = | = |
| 12 | 0xbea689 | 488b5c2430 | MOVQ | 0x30(SP), BX | 0xa71089 | = | = | = |
| 13 | 0xbea68e | 4883f902 | CMPQ | CX, $0x2 | 0xa7108e | = | = | = |
| 14 | 0xbea692 | 7d28 | JGE | 0xbea6bc | 0xa71092 | = | = | X |
| 15 | 0xbea694 | 48894c2410 | MOVQ | CX, 0x10(SP) | 0xa71094 | = | = | = |
| 16 | 0xbea699 | 48c1e106 | SHLQ | $0x6, CX | 0xa71099 | = | = | = |
| 17 | 0xbea69d | 488d3401 | LEAQ | 0(CX)(AX*1), SI | 0xa7109d | = | = | = |
| 18 | 0xbea6a1 | 4801d9 | ADDQ | BX, CX | 0xa710a1 | = | = | = |
| 19 | 0xbea6a4 | 4889f0 | MOVQ | SI, AX | 0xa710a4 | = | = | = |
| 20 | 0xbea6a7 | 4889cb | MOVQ | CX, BX | 0xa710a7 | = | = | = |
| 21 | 0xbea6aa | e8d1daffff | CALL | type:.eq.go.opentelemetry.io/otel/attribute.KeyValue(SB) | 0xa710aa | = | = | = |
| 22 | 0xbea6af | 84c0 | TESTL | AL, AL | 0xa710af | = | = | = |
| 23 | 0xbea6b1 | 75c9 | JNE | 0xbea67c | 0xa710b1 | = | = | X |
| 24 | 0xbea6b3 | 488b4c2410 | MOVQ | 0x10(SP), CX | 0xa710b3 | = | = | = |
| 25 | 0xbea6b8 | 4883f902 | CMPQ | CX, $0x2 | 0xa710b8 | = | = | = |
| 26 | 0xbea6bc | 0f9dc0 | SETGE | AL | 0xa710bc | = | = | = |
| 27 | 0xbea6bf | 4883c418 | ADDQ | $0x18, SP | 0xa710bf | = | = | = |
| 28 | 0xbea6c3 | 5d | POPQ | BP | 0xa710c3 | = | = | = |
| 29 | 0xbea6c4 | c3 | RET |  | 0xa710c4 | = | = | = |
| 30 | 0xbea6c5 | 4889442408 | MOVQ | AX, 0x8(SP) | 0xa710c5 | = | = | = |
| 31 | 0xbea6ca | 48895c2410 | MOVQ | BX, 0x10(SP) | 0xa710ca | = | = | = |
| 32 | 0xbea6cf | e80c7788ff | CALL | runtime.morestack_noctxt.abi0(SB) | 0xa710cf | X | = | = |
| 33 | 0xbea6d4 | 488b442408 | MOVQ | 0x8(SP), AX | 0xa710d4 | = | = | = |
| 34 | 0xbea6d9 | 488b5c2410 | MOVQ | 0x10(SP), BX | 0xa710d9 | = | = | = |
| 35 | 0xbea6de | 6690 | NOPW |  | 0xa710de | = | = | = |
| 36 | 0xbea6e0 | e97bffffff | JMP | type:.eq.[2]go.opentelemetry.io/otel/attribute.KeyValue(SB) | 0xa710e0 | = | = | = |

