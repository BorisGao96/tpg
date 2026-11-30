// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).process  (FUNC-0xd31280, entry 0xd31280)


/* WARNING: Removing unreachable block (ram,0x00d31380) */
/* DWARF original prototype: void app/pkg/r3labs/sse.(*Server).process(app/pkg/r3labs/sse.Server *
   s, app/pkg/r3labs/sse.Event * event, app/pkg/r3labs/sse.Event * ~r0)
   Golang function info: {@address 021c7e38 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/server.go:151
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Server).process(8, 8) ???
   Golang signature [params_missing, return_info_missing]: func (*Server) process(???) ???
   Golang method in type {@address 01053040 *sse.Server} */

app_pkg_r3labs_sse_Event *
app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__process(app_pkg_r3labs_sse_Server *self)

{
  int iVar1;
  __uint8 _Var2;
  int len;
  app_pkg_r3labs_sse_Event *in_RBX;
  int iVar3;
  __uint8 _Var4;
  __uint8 _Var5;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_Server *self_spill;
  app_pkg_r3labs_sse_Event *paStack0000000000000010;
  
  paStack0000000000000010 = in_RBX;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (self->EncodeBase64 != false) {
                    /* Unresolved local var: []uint8 output@[???] */
    iVar1 = (paStack0000000000000010->Data).len;
    if (encoding_base64_StdEncoding->padChar == -1) {
      iVar3 = iVar1 * 8 + 5;
      len = (SUB168(SEXT816(-0x5555555555555555) * SEXT816(iVar3),8) + iVar1 * 8 + 5 >> 2) -
            (iVar3 >> 0x3f);
    }
    else {
      len = ((SUB168(SEXT816(-0x5555555555555555) * SEXT816(iVar1 + 2),8) + iVar1 + 2 >> 1) -
            (iVar1 + 2 >> 0x3f)) * 4;
    }
    _Var4 = runtime::runtime_makeslice(&uint8___Uint8_type,len,len);
    _Var2.array = (paStack0000000000000010->Data).array;
    _Var2.len = (paStack0000000000000010->Data).len;
    _Var2.cap = (paStack0000000000000010->Data).cap;
    _Var5.len = len;
    _Var5.array = _Var4.array;
    _Var5.cap = len;
    encoding/base64::encoding_base64___Encoding__Encode
              ((encoding_base64_Encoding *)encoding_base64_StdEncoding,_Var5,_Var2);
    (paStack0000000000000010->Data).len = len;
    (paStack0000000000000010->Data).cap = len;
    (paStack0000000000000010->Data).array = _Var4.array;
  }
  return paStack0000000000000010;
}

