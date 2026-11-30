// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/browser_result_repo::app/internal/web/repository/api_repo/browser_result_repo.DecodeB64  (FUNC-0xe435c0, entry 0xe435c0)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/browser_result_repo.DecodeB64(string message, string retour)
   Golang function info: {@address 021f0990 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/browser_result_repo/repo_result.go:136
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/browser_result_repo.DecodeB64(struct? {8, 8}) ??? */

string app/internal/web/repository/api_repo/browser_result_repo::
       app_internal_web_repository_api_repo_browser_result_repo_DecodeB64(string message)

{
  int len;
  uint uVar1;
  string sVar2;
  __uint8 _Var3;
  __byte _Var4;
  undefined1 uStack0000000000000000;
  string message_spill;
  uint8 local_30 [32];
  uint8 *local_10;
  
                    /* Unresolved local var: []uint8 base64Text@[???] */
  uVar1 = message.len;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (encoding_base64_StdEncoding->padChar == -1) {
    len = (int)(((uint)((int)(uVar1 * 6) >> 0x3f) >> 0x3d) + uVar1 * 6) >> 3;
  }
  else {
    len = (uVar1 >> 2) * 3;
  }
  _Var3 = runtime::runtime_makeslice(&uint8___Uint8_type,len,len);
  local_10 = _Var3.array;
  _Var4 = runtime::runtime_stringtoslicebyte(&local_30,(string)message);
  _Var3.len = len;
  _Var3.array = local_10;
  _Var3.cap = len;
  encoding/base64::encoding_base64___Encoding__Decode
            ((encoding_base64_Encoding *)encoding_base64_StdEncoding,_Var3,(__uint8)_Var4);
  sVar2 = (string)runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_10,len);
  return sVar2;
}

