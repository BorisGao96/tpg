// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/search_result_repo::app/internal/web/repository/api_repo/search_result_repo.generateAuthorizationHeader  (FUNC-0xd44680, entry 0xd44680)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/search_result_repo.generateAuthorizationHeader(string
   accessKey, string secret, string headerDate, string requestUri, string ~r0)
   Golang function info: {@address 021c9570 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/search_result_repo/repo_result.go:64
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/search_result_repo.generateAuthorizationHeader(struct? {8,
   8}, struct? {8, 8}, struct? {8, 8}, struct? {8, 8}) ??? */

string app/internal/web/repository/api_repo/search_result_repo::
       app_internal_web_repository_api_repo_search_result_repo_generateAuthorizationHeader
                 (string accessKey,string secret,string headerDate,string requestUri)

{
  internal_abi_Type *piVar1;
  undefined8 uVar2;
  string sVar3;
  hash_Hash hVar4;
  string sVar5;
  string format;
  __byte key;
  __uint8 _Var6;
  __any a;
  __any a_00;
  undefined1 uStack0000000000000000;
  string accessKey_spill;
  string secret_spill;
  string headerDate_spill;
  string requestUri_spill;
  __uint8 in_stack_ffffffffffffff90;
  internal_abi_Type *local_28;
  unsafe_Pointer pvStack_20;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: string sign@[???]
                       Unresolved local var: hash.Hash h@[???]
                       Unresolved local var: string authHeader@[???] */
  piVar1 = (internal_abi_Type *)0x0;
  uVar2 = 0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_28 = piVar1;
  pvStack_20 = (unsafe_Pointer)uVar2;
  local_18 = piVar1;
  pvStack_10 = (unsafe_Pointer)uVar2;
  pvStack_20 = runtime::runtime_convTstring((string)requestUri);
  local_28 = &string___String_type;
  pvStack_10 = runtime::runtime_convTstring((string)headerDate);
  local_18 = &string___String_type;
  sVar3.len = 0x18;
  sVar3.str = "GET %s HTTP/1.1\ndate: %s";
  a.len = 2;
  a.array = (any *)&local_28;
  a.cap = 2;
  sVar3 = fmt::fmt_Sprintf(sVar3,a);
  key = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)secret);
  hVar4 = crypto/hmac::crypto_hmac_New((func___hash_Hash *)&PTR_crypto_sha256_New_019c0350,key);
  runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,sVar3);
  (*(hVar4.tab)->Write)(hVar4.data,in_stack_ffffffffffffff90);
  _Var6 = (*(hVar4.tab)->Sum)(hVar4.data,in_stack_ffffffffffffff90);
  sVar3 = encoding/base64::encoding_base64___Encoding__EncodeToString
                    ((encoding_base64_Encoding *)encoding_base64_StdEncoding,_Var6);
  local_28 = piVar1;
  pvStack_20 = (unsafe_Pointer)uVar2;
  local_18 = piVar1;
  pvStack_10 = (unsafe_Pointer)uVar2;
  pvStack_20 = runtime::runtime_convTstring((string)accessKey);
  local_28 = &string___String_type;
  pvStack_10 = runtime::runtime_convTstring(sVar3);
  local_18 = &string___String_type;
  format.len = 0x58;
  format.str = 
  "hmac username=\"%s\", algorithm=\"hmac-sha256\", headers=\"request-line date\", signature=\"%s\""
  ;
  a_00.len = 2;
  a_00.array = (any *)&local_28;
  a_00.cap = 2;
  sVar5 = (string)fmt::fmt_Sprintf(format,a_00);
  return sVar5;
}

