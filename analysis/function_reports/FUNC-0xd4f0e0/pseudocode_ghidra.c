// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.hashMacSha1  (FUNC-0xd4f0e0, entry 0xd4f0e0)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.hashMacSha1([]uint8 data, []uint8
   secret, []uint8 ~r0)
   Golang function info: {@address 021ca430 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:739
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.hashMacSha1(struct? {8, 8, 8}, struct?
   {8, 8, 8}) ??? */

__uint8 app/internal/web/repository/api_repo/sensitive_word_repo::
        app_internal_web_repository_api_repo_sensitive_word_repo_hashMacSha1
                  (__uint8 data,__uint8 secret)

{
  hash_Hash hVar1;
  __uint8 _Var2;
  __uint8 _Var3;
  undefined1 uStack0000000000000000;
  __uint8 data_spill;
  __uint8 secret_spill;
  __uint8 in_stack_ffffffffffffffc8;
  
                    /* Unresolved local var: hash.Hash mac@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  hVar1 = crypto/hmac::crypto_hmac_New
                    ((func___hash_Hash *)&PTR_crypto_sha1_New_019c0348,(__byte)secret);
  (*(hVar1.tab)->Write)(hVar1.data,in_stack_ffffffffffffffc8);
  _Var2 = (*(hVar1.tab)->Sum)(hVar1.data,in_stack_ffffffffffffffc8);
  _Var3.array = _Var2.array;
  _Var3.len = _Var2.len;
  _Var3.cap = _Var2.cap;
  return _Var3;
}

