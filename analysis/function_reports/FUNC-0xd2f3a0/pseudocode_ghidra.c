// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.containsDoubleNewline  (FUNC-0xd2f3a0, entry 0xd2f3a0)


/* DWARF original prototype: void app/pkg/r3labs/sse.containsDoubleNewline([]uint8 data, int ~r0,
   int ~r1)
   Golang function info: {@address 021c7818 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/event.go:67
   Golang stacktrace signature: func app/pkg/r3labs/sse.containsDoubleNewline(struct? {8, 8, 8}) ???
    */

multireturn_int_int_ app/pkg/r3labs/sse::app_pkg_r3labs_sse_containsDoubleNewline(__uint8 data)

{
  int iVar1;
  int iVar2;
  int iVar3;
  multireturn_int_int_ mVar4;
  __byte sep;
  __byte sep_00;
  __byte sep_01;
  __byte sep_02;
  __byte sep_03;
  undefined1 uStack0000000000000000;
  __uint8 data_spill;
  undefined2 local_36;
  undefined2 local_34;
  undefined2 local_32;
  undefined1 local_30;
  undefined2 local_2f;
  undefined1 local_2d;
  undefined4 local_2c;
  int local_28;
  int local_20;
  int local_18;
  int local_10;
  
                    /* Unresolved local var: int crcr@[???]
                       Unresolved local var: int lflf@[???]
                       Unresolved local var: int crlflf@[???]
                       Unresolved local var: int lfcrlf@[???]
                       Unresolved local var: int crlfcrlf@[???]
                       Unresolved local var: int minPos@[???]
                       Unresolved local var: int nlen@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_34 = 0xd0d;
  sep.len = 2;
  sep.array = (uint8 *)&local_34;
  sep.cap = 2;
  local_10 = bytes::bytes_Index((__byte)data,sep);
  local_36 = 0xa0a;
  sep_00.len = 2;
  sep_00.array = (uint8 *)&local_36;
  sep_00.cap = 2;
  local_28 = bytes::bytes_Index((__byte)data,sep_00);
  local_2f = 0xa0d;
  local_2d = 10;
  sep_01.len = 3;
  sep_01.array = (uint8 *)&local_2f;
  sep_01.cap = 3;
  local_18 = bytes::bytes_Index((__byte)data,sep_01);
  local_32 = 0xd0a;
  local_30 = 10;
  sep_02.len = 3;
  sep_02.array = (uint8 *)&local_32;
  sep_02.cap = 3;
  local_20 = bytes::bytes_Index((__byte)data,sep_02);
  local_2c = 0xa0d0a0d;
  sep_03.len = 4;
  sep_03.array = (uint8 *)&local_2c;
  sep_03.cap = 4;
  iVar1 = bytes::bytes_Index((__byte)data,sep_03);
  iVar2 = iVar1;
  if (-1 < local_20) {
    if (iVar1 < 0) {
      iVar2 = local_20;
    }
    else if (local_20 <= iVar1) {
      iVar2 = local_20;
    }
  }
  if (-1 < local_18) {
    if (iVar2 < 0) {
      iVar2 = local_18;
    }
    else if (local_18 <= iVar2) {
      iVar2 = local_18;
    }
  }
  if (-1 < local_28) {
    if (iVar2 < 0) {
      iVar2 = local_28;
    }
    else if (local_28 <= iVar2) {
      iVar2 = local_28;
    }
  }
  if (-1 < local_10) {
    if (iVar2 < 0) {
      iVar2 = local_10;
    }
    else if (local_10 <= iVar2) {
      iVar2 = local_10;
    }
  }
  if (iVar1 == iVar2) {
    iVar3 = 4;
  }
  else if ((local_18 == iVar2) || (local_20 == iVar2)) {
    iVar3 = 3;
  }
  else {
    iVar3 = 2;
  }
  mVar4.~r1 = iVar3;
  mVar4.~r0 = iVar2;
  return mVar4;
}

