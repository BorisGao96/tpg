// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetEmbeddingResult  (FUNC-0xd3aea0, entry 0xd3aea0)


/* WARNING: Removing unreachable block (ram,0x00d3b773) */
/* WARNING: Removing unreachable block (ram,0x00d3b947) */
/* WARNING: Removing unreachable block (ram,0x00d3b5c8) */
/* WARNING: Removing unreachable block (ram,0x00d3b508) */
/* WARNING: Removing unreachable block (ram,0x00d3b3f3) */
/* WARNING: Removing unreachable block (ram,0x00d3b4a2) */
/* WARNING: Removing unreachable block (ram,0x00d3b58f) */
/* WARNING: Removing unreachable block (ram,0x00d3b6c0) */
/* WARNING: Removing unreachable block (ram,0x00d3b9c0) */
/* WARNING: Removing unreachable block (ram,0x00d3b7a6) */
/* WARNING: Removing unreachable block (ram,0x00d3b049) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetEmbeddingResult(app/internal/web/repository/api_repo/openai_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string model, interface_{} input,
   app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity.OpenaiEmbeddingsResponse
   ~r0, 
   app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity.OpenaiEmbeddingsResponse
   ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021c89c0 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:525
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetEmbeddingResult(8, struct? {8,
   8}, struct? {8, 8}, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetEmbeddingResult(core.Context, string,
   interface {}) (bert_model_entity.OpenaiEmbeddingsResponse, error, int)
   Golang method in type {@address 01076700 *openai_model_repo.repo} */

multireturn_app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsResponse_error_int__x86_64
 app/internal/web/repository/api_repo/openai_model_repo::
 app_internal_web_repository_api_repo_openai_model_repo___repo__GetEmbeddingResult
           (app_internal_web_repository_api_repo_openai_model_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
           interface___ param_4)

{
  unsafe_Pointer pvVar1;
  char *pcVar2;
  undefined8 *puVar3;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar4;
  char *pcVar5;
  char *pcVar6;
  char *pcVar7;
  char *pcVar8;
  uint oldCap;
  char *pcVar9;
  char *pcVar10;
  char *pcVar11;
  uint uVar12;
  int iVar13;
  uint newLen;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  error_itab *peVar22;
  int iVar23;
  int iVar24;
  int iVar25;
  int iVar26;
  app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsData
  *paVar27;
  int dstLen;
  app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsData
  *paVar28;
  app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsData
  *paVar29;
  app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsData
  *paVar30;
  int iVar31;
  int iVar32;
  int iVar33;
  int iVar34;
  unsafe_Pointer pvVar35;
  unsafe_Pointer pvVar36;
  unsafe_Pointer pvVar37;
  unsafe_Pointer pvVar38;
  error_itab *peVar39;
  error_itab *peVar40;
  error_itab *peVar41;
  error_itab *peVar42;
  any v;
  string sVar43;
  error eVar44;
  string sVar45;
  string val;
  context_Context ctx;
  string s;
  string s_00;
  string sVar46;
  string val_00;
  error err;
  error eVar47;
  __byte val_01;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var48;
  multireturn___byte_error_ mVar49;
  multireturn___uint8_error_ mVar50;
  multireturn_string_string_string_ mVar51;
  string a1;
  string a1_00;
  any v_00;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  string rawurl;
  string s_01;
  string s_02;
  string message;
  string a0;
  multireturn_app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsResponse_error_int__x86_64
  mVar52;
  __interface___ _Var53;
  string method;
  undefined1 auVar54 [56];
  undefined1 auVar55 [56];
  undefined1 auVar56 [56];
  undefined1 auVar57 [32];
  undefined1 auVar58 [32];
  undefined1 auVar59 [32];
  undefined1 auVar60 [24];
  undefined1 auVar61 [24];
  undefined1 auVar62 [24];
  undefined1 auVar63 [24];
  undefined1 auVar64 [16];
  undefined1 auVar65 [16];
  undefined1 auVar66 [16];
  undefined1 auVar67 [16];
  undefined1 auVar68 [40];
  undefined1 auVar69 [40];
  undefined1 auVar70 [40];
  undefined1 auVar71 [40];
  undefined1 auVar72 [16];
  undefined1 auVar73 [16];
  undefined1 auVar74 [16];
  undefined1 auVar75 [16];
  undefined1 auVar76 [24];
  undefined1 auVar77 [24];
  undefined1 auVar78 [24];
  undefined1 auVar79 [24];
  undefined1 auVar80 [16];
  undefined1 auVar81 [16];
  undefined1 auVar82 [16];
  undefined1 auVar83 [16];
  undefined1 auVar84 [88];
  undefined1 auVar85 [48];
  undefined1 auVar86 [24];
  error ~r1_return_result_alias;
  int ~r2_return_result_alias;
  app_internal_web_repository_api_repo_openai_model_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  interface___ param_4_spill;
  uint local_178;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_170;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_168;
  char *local_160;
  uint8 *local_158;
  uint8 *local_150;
  net_http_Header local_148;
  net_http_Header local_140;
  void *local_138;
  uint8 *local_130;
  uint8 *local_128;
  uint8 *local_120;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_118;
  github_com_pkg_errors_stack *local_110;
  interface___ (*local_108) [2];
  interface___ (*local_100) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_f8;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_f0;
  string (*local_e8) [1];
  string (*local_e0) [1];
  char *local_d8;
  go_uber_org_zap_SugaredLogger *local_d0;
  interface___ (*local_c8) [2];
  unsafe_Pointer local_c0;
  interface____itab *local_b8;
  app_internal_web_repository_api_repo_openai_model_repo_repo *local_b0;
  app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsResponse
  *local_a8;
  char *local_a0;
  int iStack_98;
  interface____itab *local_90;
  unsafe_Pointer pvStack_88;
  internal_abi_Type *local_80;
  string *psStack_78;
  internal_abi_Type *local_70;
  unsafe_Pointer pvStack_68;
  internal_abi_Type *local_60;
  unsafe_Pointer pvStack_58;
  error_itab *local_50;
  error_itab *peStack_48;
  unsafe_Pointer local_40;
  error_itab *local_38;
  unsafe_Pointer pvStack_30;
  error_itab *local_28;
  unsafe_Pointer pvStack_20;
  error_itab *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity.OpenaiEmbeddingsResponse
                       * &response@[???]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string apiBase@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity.EmbeddingsBertParam
                       param@[???] */
  ~r1_return_result_alias.tab = (error_itab *)0x0;
  ~r1_return_result_alias.data = (unsafe_Pointer)0x0;
  while (&local_178 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_c0 = param_4.data;
  local_b8 = param_4.tab;
  local_b0 = self;
  local_50 = ~r1_return_result_alias.tab;
  peStack_48 = ~r1_return_result_alias.tab;
  local_40 = ~r1_return_result_alias.data;
  local_38 = ~r1_return_result_alias.tab;
  pvStack_30 = ~r1_return_result_alias.data;
  local_28 = ~r1_return_result_alias.tab;
  pvStack_20 = ~r1_return_result_alias.data;
  local_18 = ~r1_return_result_alias.tab;
  pvStack_10 = ~r1_return_result_alias.data;
  local_a8 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity::
                         app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsResponse___Struct_type
                         .Type);
  local_90 = local_b8;
  pvStack_88 = local_c0;
  local_a0 = param_3.str;
  iStack_98 = param_3.len;
  pvVar1 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity::
                       app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_EmbeddingsBertParam___Struct_type
                       .Type,&local_a0);
  v.data = pvVar1;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity::
           app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_EmbeddingsBertParam___Struct_type
  ;
  mVar49 = encoding/json::encoding_json_Marshal(v);
  local_138 = mVar49.~r1.data;
  peVar22 = mVar49.~r1.tab;
  val_01.cap = mVar49.~r0.cap;
  val_01.len = mVar49.~r0.len;
  local_150 = mVar49.~r0.array;
  if (peVar22 != (error_itab *)0x0) {
    sVar43 = (*peVar22->Error)(local_138);
    local_178 = sVar43.len;
    local_b8 = (interface____itab *)sVar43.str;
    local_c8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_c8)[0].tab = (interface____itab *)&string___String_type;
    (*local_c8)[0].data = &gostr_post_openai_embeddings_marshal_p;
    sVar43.len = local_178;
    sVar43.str = (char *)local_b8;
    pvVar1 = runtime::runtime_convTstring(sVar43);
    (*local_c8)[1].tab = (interface____itab *)&string___String_type;
    (*local_c8)[1].data = pvVar1;
    args.len = 2;
    args.array = (interface___ *)local_c8;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    eVar44.data = local_138;
    eVar44.tab = (runtime_itab *)peVar22;
    sVar45.len = 0x28;
    sVar45.str = (uint8 *)"post openai embeddings marshal param err";
    eVar44 = github.com/pkg/errors::github_com_pkg_errors_Wrap(eVar44,sVar45);
    ~r2_return_result_alias = 0x27df;
    ~r1_return_result_alias.tab = (error_itab *)eVar44.tab;
    ~r1_return_result_alias.data = eVar44.data;
    pvVar35 = (unsafe_Pointer)(local_a8->Usage).PromptTokens;
    peVar39 = (error_itab *)(local_a8->Usage).TotalTokens;
    auVar80 = CONCAT88(pvVar35,peVar39);
    pcVar8 = (char *)(local_a8->Data).cap;
    iVar23 = (int)(local_a8->Model).str;
    auVar64 = CONCAT88(pcVar8,iVar23);
    iVar31 = (local_a8->Object).len;
    auVar76 = CONCAT816(iVar31,auVar80);
    iVar18 = (local_a8->Model).len;
    paVar27 = (app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsData
               *)(local_a8->Object).str;
    auVar72 = CONCAT88(iVar18,paVar27);
    iVar13 = (local_a8->Data).len;
    auVar60 = CONCAT816(iVar13,auVar64);
    pcVar2 = (char *)(local_a8->Data).array;
    auVar57 = CONCAT248(__r1_return_result_alias,pcVar2);
    auVar68 = CONCAT1624(auVar72,auVar76);
    auVar54 = CONCAT3224(auVar57,auVar60);
    mVar52 = (multireturn_app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsResponse_error_int__x86_64
              )CONCAT5640(auVar54,auVar68);
    return mVar52;
  }
  app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  mVar51 = app_internal_web_repository_api_repo_openai_model_repo___repo__getFreeEndpoint(local_b0);
  local_128 = mVar51.~r1.str;
  local_130 = mVar51.~r2.str;
  sVar45 = app_internal_web_repository_api_repo_openai_model_repo___repo__getDomain(local_b0);
  a1.len = 0xe;
  a1.str = "/v1/embeddings";
  sVar43 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar45,a1);
  val.len = sVar43.len;
  local_120 = (uint8 *)sVar43.str;
  local_d0 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_80 = &string___String_type;
  psStack_78 = &gostr_request_openai_embeddings_api;
  val.str = (char *)local_120;
  local_70 = (internal_abi_Type *)~r1_return_result_alias.tab;
  pvStack_68 = ~r1_return_result_alias.data;
  local_60 = (internal_abi_Type *)~r1_return_result_alias.tab;
  pvStack_58 = ~r1_return_result_alias.data;
  pvStack_68 = runtime::runtime_convTstring(val);
  local_70 = &string___String_type;
  sVar46.len = mVar51.~r1.len;
  sVar46.str = (char *)local_128;
  pvStack_58 = runtime::runtime_convTstring(sVar46);
  local_60 = &string___String_type;
  _Var53.len = 3;
  _Var53.array = (interface___ *)&local_80;
  _Var53.cap = 3;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_d0,_Var53);
  ctx.data = &runtime_zerobase;
  ctx.tab = (runtime_itab *)&context::context_backgroundCtx__implements__context_Context__itab;
  rawurl.len = val.len;
  rawurl.str = local_120;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_170 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx(ctx,rawurl,method);
  val_01.array = local_150;
  runtime::runtime_convTslice(val_01);
  local_168 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_170);
  local_140 = local_168->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar43 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_178 = sVar43.len;
  local_d8 = sVar43.str;
  local_e0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_e0)[0].len = 0x10;
  (*local_e0)[0].str = "application/json";
  s_01.len = local_178;
  s_01.str = local_d8;
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_140,
                      s_01);
  puVar3[1] = 1;
  puVar3[2] = 1;
  *puVar3 = local_e0;
  a1_00.len = mVar51.~r2.len;
  a1_00.str = (char *)local_130;
  a0.len = 7;
  a0.str = "Bearer ";
  sVar43 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1_00);
  local_160 = sVar43.str;
  local_148 = local_168->req->Header;
  s_00.len = 0xd;
  s_00.str = "Authorization";
  sVar46 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_178 = sVar46.len;
  local_d8 = sVar46.str;
  local_e8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_e8)[0].len = sVar43.len;
  (*local_e8)[0].str = local_160;
  s_02.len = local_178;
  s_02.str = local_d8;
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_148,
                      s_02);
  puVar3[1] = 1;
  puVar3[2] = 1;
  *puVar3 = local_e8;
  (local_168->setting).ConnectTimeout = 5000000000;
  (local_168->setting).ReadWriteTimeout = 5000000000;
  local_118 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_f0 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_f0->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar4 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar4->Api).len = val.len;
  (paVar4->Api).str = (char *)local_120;
  (paVar4->Module).len = 0x11;
  (paVar4->Module).str = &DAT_011001c0;
  local_f0->R = paVar4;
  local_118 = local_f0;
  local_178 = (local_168->setting).FilterChains.len;
  newLen = local_178 + 1;
  oldCap = (local_168->setting).FilterChains.cap;
  local_f8 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (local_168->setting).FilterChains.array;
  if (oldCap < newLen) {
    _Var48 = runtime::runtime_growslice
                       (local_f8,newLen,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var48.cap;
    newLen = _Var48.len;
    local_f8 = _Var48.array;
  }
  iVar14 = local_178 - oldCap;
  dstLen = newLen - local_178;
  uVar12 = local_178 << 3;
  local_178 = newLen;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_f8 + (uVar12 & iVar14 >> 0x3f)),dstLen,&local_118,1);
  (local_168->setting).FilterChains.len = local_178;
  (local_168->setting).FilterChains.cap = oldCap;
  (local_168->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_f8;
  mVar50 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_168);
  local_138 = mVar50.~r1.data;
  peVar22 = mVar50.~r1.tab;
  local_158 = mVar50.~r0.array;
  if (peVar22 != (error_itab *)0x0) {
    sVar43 = (*peVar22->Error)(local_138);
    local_178 = sVar43.len;
    local_d8 = sVar43.str;
    local_100 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_100)[0].tab = (interface____itab *)&string___String_type;
    (*local_100)[0].data = &gostr_openai_embeddings_api_err;
    val_00.len = local_178;
    val_00.str = local_d8;
    pvVar1 = runtime::runtime_convTstring(val_00);
    (*local_100)[1].tab = (interface____itab *)&string___String_type;
    (*local_100)[1].data = pvVar1;
    (*local_100)[2].tab = local_b8;
    (*local_100)[2].data = local_c0;
    args_00.len = 3;
    args_00.array = (interface___ *)local_100;
    args_00.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    err.data = local_138;
    err.tab = (runtime_itab *)peVar22;
    message.len = 0x19;
    message.str = (uint8 *)"openai embeddings api err";
    eVar44 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    ~r2_return_result_alias = 0x27e0;
    ~r1_return_result_alias.tab = (error_itab *)eVar44.tab;
    ~r1_return_result_alias.data = eVar44.data;
    pvVar36 = (unsafe_Pointer)(local_a8->Usage).PromptTokens;
    peVar40 = (error_itab *)(local_a8->Usage).TotalTokens;
    auVar81 = CONCAT88(pvVar36,peVar40);
    pcVar9 = (char *)(local_a8->Data).cap;
    iVar24 = (int)(local_a8->Model).str;
    auVar65 = CONCAT88(pcVar9,iVar24);
    iVar32 = (local_a8->Object).len;
    auVar77 = CONCAT816(iVar32,auVar81);
    iVar19 = (local_a8->Model).len;
    paVar28 = (app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsData
               *)(local_a8->Object).str;
    auVar73 = CONCAT88(iVar19,paVar28);
    iVar15 = (local_a8->Data).len;
    auVar61 = CONCAT816(iVar15,auVar65);
    pcVar5 = (char *)(local_a8->Data).array;
    auVar58 = CONCAT248(__r1_return_result_alias,pcVar5);
    auVar69 = CONCAT1624(auVar73,auVar77);
    auVar55 = CONCAT3224(auVar58,auVar61);
    mVar52 = (multireturn_app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsResponse_error_int__x86_64
              )CONCAT5640(auVar55,auVar69);
    return mVar52;
  }
  v_00.data = local_a8;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity::
              _app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsResponse___Pointer_type
  ;
  eVar47 = encoding/json::encoding_json_Unmarshal((__byte)mVar50.~r0,v_00);
  if (eVar47.tab == (error_itab *)0x0) {
    pvVar38 = (unsafe_Pointer)(local_a8->Usage).PromptTokens;
    peVar42 = (error_itab *)(local_a8->Usage).TotalTokens;
    auVar83 = CONCAT88(pvVar38,peVar42);
    pcVar11 = (char *)(local_a8->Data).cap;
    iVar26 = (int)(local_a8->Model).str;
    auVar67 = CONCAT88(pcVar11,iVar26);
    iVar34 = (local_a8->Object).len;
    auVar79 = CONCAT816(iVar34,auVar83);
    iVar21 = (local_a8->Model).len;
    paVar30 = (app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsData
               *)(local_a8->Object).str;
    auVar75 = CONCAT88(iVar21,paVar30);
    iVar17 = (local_a8->Data).len;
    auVar63 = CONCAT816(iVar17,auVar67);
    pcVar7 = (char *)(local_a8->Data).array;
    auVar86 = CONCAT168(~r1_return_result_alias,pcVar7);
    auVar71 = CONCAT1624(auVar75,auVar79);
    auVar85 = CONCAT2424(auVar86,auVar63);
    auVar84 = CONCAT4840(auVar85,auVar71);
    ~r2_return_result_alias = 0;
    return (multireturn_app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsResponse_error_int__x86_64
            )CONCAT888(~r2_return_result_alias,auVar84);
  }
  local_108 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_108)[0].tab = (interface____itab *)&string___String_type;
  (*local_108)[0].data = &gostr_unmarshal_openai_embeddings_resp;
  sVar43 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_158,mVar50.~r0.len);
  pvVar1 = runtime::runtime_convTstring(sVar43);
  (*local_108)[1].tab = (interface____itab *)&string___String_type;
  (*local_108)[1].data = pvVar1;
  args_01.len = 2;
  args_01.array = (interface___ *)local_108;
  args_01.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
  local_110 = github.com/pkg/errors::github_com_pkg_errors_callers();
  ~r1_return_result_alias.data =
       runtime::runtime_newobject
                 (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
  (((github_com_pkg_errors_fundamental *)~r1_return_result_alias.data)->msg).len = 0x28;
  (((github_com_pkg_errors_fundamental *)~r1_return_result_alias.data)->msg).str = &DAT_0112023f;
  ((github_com_pkg_errors_fundamental *)~r1_return_result_alias.data)->stack =
       (github_com_pkg_errors_stack *)local_110;
  ~r1_return_result_alias.tab =
       (error_itab *)
       &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
  ~r2_return_result_alias = 0x27e1;
  pvVar37 = (unsafe_Pointer)(local_a8->Usage).PromptTokens;
  peVar41 = (error_itab *)(local_a8->Usage).TotalTokens;
  auVar82 = CONCAT88(pvVar37,peVar41);
  pcVar10 = (char *)(local_a8->Data).cap;
  iVar25 = (int)(local_a8->Model).str;
  auVar66 = CONCAT88(pcVar10,iVar25);
  iVar33 = (local_a8->Object).len;
  auVar78 = CONCAT816(iVar33,auVar82);
  iVar20 = (local_a8->Model).len;
  paVar29 = (app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsData
             *)(local_a8->Object).str;
  auVar74 = CONCAT88(iVar20,paVar29);
  iVar16 = (local_a8->Data).len;
  auVar62 = CONCAT816(iVar16,auVar66);
  pcVar6 = (char *)(local_a8->Data).array;
  auVar59 = CONCAT248(__r1_return_result_alias,pcVar6);
  auVar70 = CONCAT1624(auVar74,auVar78);
  auVar56 = CONCAT3224(auVar59,auVar62);
  mVar52 = (multireturn_app_internal_web_repository_api_repo_bert_model_repo_bert_model_entity_OpenaiEmbeddingsResponse_error_int__x86_64
            )CONCAT5640(auVar56,auVar70);
  return mVar52;
}

