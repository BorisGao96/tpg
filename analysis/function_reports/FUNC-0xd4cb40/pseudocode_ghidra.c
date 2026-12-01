// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).GetResult  (FUNC-0xd4cb40, entry 0xd4cb40)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).GetResult(app/internal/web/repository/api_repo/sensitive_word_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string word, string source, bool ~r0,
   string ~r1, error ~r2, int ~r3)
   Golang function info: {@address 021ca220 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:577
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).GetResult(8, struct? {8, 8},
   struct? {8, 8}, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetResult(core.Context, string, string) (bool,
   string, error, int)
   Golang method in type {@address 01058d00 *sensitive_word_repo.repo} */

multireturn_bool_string_error_int_
app/internal/web/repository/api_repo/sensitive_word_repo::
app_internal_web_repository_api_repo_sensitive_word_repo___repo__GetResult
          (app_internal_web_repository_api_repo_sensitive_word_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,string param_4)

{
  undefined1 auVar1 [24];
  char cVar2;
  uint8 *puVar3;
  int iVar4;
  undefined8 extraout_R8;
  undefined8 uVar5;
  undefined8 extraout_R9;
  string sVar6;
  multireturn_bool_string_error_int_ mVar7;
  multireturn_bool_string_error_int_ mVar8;
  multireturn_bool_bool_string_error_int_ mVar9;
  undefined1 uStack0000000000000000;
  app_internal_web_repository_api_repo_sensitive_word_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  string param_4_spill;
  
                    /* Unresolved local var: bool isHit@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: string sensitiveWord@[???]
                       Unresolved local var: error err@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  sVar6 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  iVar4 = sVar6.len;
  puVar3 = sVar6.str;
  if (iVar4 == 0x35) {
    cVar2 = runtime::runtime_memequal
                      (puVar3,"<redacted:53B@0x112c338>",0x35);
  }
  else {
    cVar2 = '\0';
  }
  if (cVar2 == '\0') {
    if (iVar4 == 0x35) {
      cVar2 = runtime::runtime_memequal
                        (puVar3,"<redacted:53B@0x112c36d>",0x35);
    }
    else {
      cVar2 = '\0';
    }
  }
  else {
    cVar2 = '\x01';
  }
  if (cVar2 == '\0') {
    if (iVar4 == 0x35) {
      cVar2 = runtime::runtime_memequal
                        (puVar3,"<redacted:53B@0x112c3a2>",0x35);
    }
    else {
      cVar2 = '\0';
    }
  }
  else {
    cVar2 = '\x01';
  }
  if (cVar2 == '\0') {
    if (iVar4 == 0x35) {
      cVar2 = runtime::runtime_memequal
                        (puVar3,"<redacted:53B@0x112c3d7>",0x35);
    }
    else {
      cVar2 = '\0';
    }
    if (cVar2 == '\0') {
      if (((param_4.len == 6) && (*(sdword *)param_4.str == 0x77736e61)) &&
         ((short)*(sdword *)((int)param_4.str + 4) == 0x7265)) {
        app_internal_web_repository_api_repo_sensitive_word_repo_getShortAnswer((string)param_3);
      }
      mVar9 = app_internal_web_repository_api_repo_sensitive_word_repo___repo__getApiResult(self);
      uVar5 = CONCAT62((int6)((uint)extraout_R8 >> 0x10),mVar9.~r4._6_2_);
      mVar7.~r0 = mVar9.~r0;
      if (mVar9._32_8_ == 0) {
        mVar8.~r1.str = (char *)mVar9._16_8_;
        mVar8.~r0 = mVar7.~r0;
        mVar8.~r1.len = mVar9.~r3._6_8_;
        auVar1._8_8_ = extraout_R9;
        auVar1._0_8_ = uVar5;
        auVar1._16_8_ = 0;
        auVar1 = auVar1 << 0x40;
        mVar8.~r2.tab = (error_itab *)auVar1._0_8_;
        mVar8.~r2.data = (unsafe_Pointer)auVar1._8_8_;
        mVar8.~r3 = auVar1._16_8_;
        return mVar8;
      }
      mVar7.~r1.str = (char *)mVar9._16_8_;
      mVar7.~r2.data = (unsafe_Pointer)uVar5;
      mVar7.~r2.tab = (error_itab *)mVar9._32_8_;
      mVar7.~r1.len = mVar9.~r3._6_8_;
      mVar7.~r3 = extraout_R9;
      return mVar7;
    }
  }
  mVar7 = app_internal_web_repository_api_repo_sensitive_word_repo___repo__Check
                    (self,param_2,param_3,param_4);
  return mVar7;
}

