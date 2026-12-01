// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.md5Encode  (FUNC-0xd4f040, entry 0xd4f040)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.md5Encode(string str, string ~r0)
   Golang function info: {@address 021ca3d8 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:735
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.md5Encode(struct? {8, 8}) ??? */

string app/internal/web/repository/api_repo/sensitive_word_repo::
       app_internal_web_repository_api_repo_sensitive_word_repo_md5Encode(string str)

{
  internal_abi_ArrayType *piVar1;
  undefined8 uVar2;
  string sVar3;
  string format;
  __byte data;
  __any a;
  undefined1 uStack0000000000000000;
  string str_spill;
  undefined1 local_70 [40];
  undefined8 local_48;
  undefined8 uStack_40;
  uint8 local_38 [32];
  internal_abi_ArrayType *local_18;
  unsafe_Pointer pvStack_10;
  
  piVar1 = (internal_abi_ArrayType *)0x0;
  uVar2 = 0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  data = runtime::runtime_stringtoslicebyte(&local_38,(string)str);
  local_70._0_16_ = crypto/md5::crypto_md5_Sum(data);
  local_48 = local_70._0_8_;
  uStack_40 = local_70._8_8_;
  local_18 = piVar1;
  pvStack_10 = (unsafe_Pointer)uVar2;
  pvStack_10 = runtime::runtime_convTnoptr(&_16_uint8___Array_type.Type,&local_48);
  local_18 = &_16_uint8___Array_type;
  format.len = 2;
  format.str = "%x";
  a.len = 1;
  a.array = (any *)&local_18;
  a.cap = 1;
  sVar3 = (string)fmt::fmt_Sprintf(format,a);
  return sVar3;
}

