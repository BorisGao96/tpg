// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/search_result_repo::app/internal/web/repository/api_repo/search_result_repo.(*repo).GetResult  (FUNC-0xd448c0, entry 0xd448c0)


/* WARNING: Removing unreachable block (ram,0x00d45079) */
/* WARNING: Removing unreachable block (ram,0x00d45358) */
/* WARNING: Removing unreachable block (ram,0x00d44fc6) */
/* WARNING: Removing unreachable block (ram,0x00d44e4e) */
/* WARNING: Removing unreachable block (ram,0x00d44da2) */
/* WARNING: Removing unreachable block (ram,0x00d44c78) */
/* WARNING: Removing unreachable block (ram,0x00d44cda) */
/* WARNING: Removing unreachable block (ram,0x00d44e08) */
/* WARNING: Removing unreachable block (ram,0x00d44ed0) */
/* WARNING: Removing unreachable block (ram,0x00d45560) */
/* WARNING: Removing unreachable block (ram,0x00d4530c) */
/* WARNING: Removing unreachable block (ram,0x00d450bb) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/search_result_repo.(*repo).GetResult(app/internal/web/repository/api_repo/search_result_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string word, []string searchKeywords,
   []app/internal/web/repository/api_repo/search_result_repo/search_result_entity.SearchResultRst
   ~r0, 
   []app/internal/web/repository/api_repo/search_result_repo/search_result_entity.SearchResultRst
   ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c95c8 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/search_result_repo/repo_result.go:75
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/search_result_repo.(*repo).GetResult(8, struct? {8, 8},
   struct? {8, 8}, struct? {8, 8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetResult(core.Context, string, []string)
   ([]search_result_entity.SearchResultRst, error, int)
   Golang method in type {@address 00faa3a0 *search_result_repo.repo} */

multireturn___app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst_error_int_
 app/internal/web/repository/api_repo/search_result_repo::
 app_internal_web_repository_api_repo_search_result_repo___repo__GetResult
           (app_internal_web_repository_api_repo_search_result_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
           __string param_4)

{
  int iVar1;
  app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultOutput
  *paVar2;
  int iVar3;
  int *piVar4;
  void *pvVar5;
  net_http_Request *pnVar6;
  time_Duration timeout;
  undefined8 *puVar7;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar8;
  unsafe_Pointer pvVar9;
  uint uVar10;
  app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultOutput
  *src;
  uint oldCap;
  uint uVar11;
  int iVar12;
  uintptr *puVar13;
  int iVar14;
  undefined8 uVar15;
  int iVar16;
  string sVar17;
  string sVar18;
  string sVar19;
  string sVar20;
  context_Context parent;
  string s;
  string accessKey;
  string s_00;
  string val;
  string val_00;
  error err;
  error eVar21;
  string val_01;
  error err_00;
  string sVar22;
  __string _Var23;
  time_Time tVar24;
  time_Time self_00;
  multireturn_context_Context_context_CancelFunc___ mVar25;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var26;
  __byte data;
  __app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
  _Var27;
  multireturn___uint8_error_ mVar28;
  multireturn___app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst_error_int_
  mVar29;
  multireturn___app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst_error_int_
  mVar30;
  multireturn___app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst_error_int_
  mVar31;
  string a1;
  string sep;
  string a1_00;
  string a1_01;
  string a1_02;
  string sVar32;
  any v;
  string rawurl;
  string s_01;
  string secret;
  string s_02;
  string message;
  string message_00;
  string requestUri;
  string method;
  string headerDate;
  __interface___ args;
  __interface___ args_00;
  string a0;
  string a0_00;
  string a0_01;
  string a2;
  string a2_00;
  app_internal_web_repository_api_repo_search_result_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  __string param_4_spill;
  int local_1a0;
  int local_198;
  int local_190;
  error_itab *local_188;
  int local_180;
  uint local_178;
  uint local_170;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_168;
  uint8 *local_160;
  char *local_158;
  uint8 *local_150;
  app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
  *local_148;
  uint8 *local_140;
  char *local_138;
  net_http_Header local_130;
  net_http_Header local_128;
  void *local_120;
  uint8 *local_118;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_110;
  app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultOutput
  *local_108;
  interface___ (*local_100) [3];
  interface___ (*local_f8) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_f0;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_e8;
  string (*local_e0) [1];
  string (*local_d8) [1];
  uint8 *local_d0;
  app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultResponse
  *local_c8;
  error local_c0;
  app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
  *local_b0;
  uint local_a8;
  uint uStack_a0;
  uint local_98;
  int local_90;
  undefined8 local_88;
  char *local_80;
  int local_78;
  string local_50;
  context_CancelFunc *local_10;
  
                    /* Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/search_result_repo/search_result_entity.SearchResultResponse
                       * &response@[???]
                       Unresolved local var: string forwardFor@[???]
                       Unresolved local var: []string ipArr@[???]
                       Unresolved local var: string ip@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/search_result_repo/search_result_entity.SearchResultRst
                       rst@[???]
                       Unresolved local var: string searchResultUrl@[???]
                       Unresolved local var: string date@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/search_result_repo/search_result_entity.SearchResultOutput
                       results@[???] */
  uVar15 = 0;
  iVar16 = 0;
  while (&local_1a0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_b0 = (app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
              *)0x0;
  local_c0.data = (void *)iVar16;
  local_c0.tab = (runtime_itab *)uVar15;
  local_a8 = uVar15;
  uStack_a0 = iVar16;
  local_10 = (context_CancelFunc *)uVar15;
  pnVar6 = (*(param_2.tab)->Request)(param_2.data);
  sVar17.len = 0xf;
  sVar17.str = "X-Forwarded-For";
  sVar17 = net/textproto::net_textproto_MIMEHeader_Get(pnVar6->Header,sVar17);
  sVar19.len = 1;
  sVar19.str = ",";
  _Var23 = strings::strings_genSplit(sVar17,sVar19,0,-1);
  if (_Var23.len == 0) {
    local_190 = 0;
    local_138 = (char *)0x0;
  }
  else {
    local_190 = (_Var23.array)->len;
    local_138 = (_Var23.array)->str;
  }
  sVar18 = app_internal_web_repository_api_repo_search_result_repo_getDomain();
  local_170 = sVar18.len;
  local_d0 = sVar18.str;
  sVar17 = net/url::net_url_escape(param_3,6);
  a1.len = 0x44;
  a1.str = "/apis/qss/l1eng/aisearcher?d=pc&src=zhinao_api&from=searcher&ai_c=30";
  a0.len = local_170;
  a0.str = (char *)local_d0;
  a2.len = 4;
  a2.str = "&oq=";
  sVar17 = runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0,a1,a2,sVar17);
  if (param_4.len != 0) {
    sep.len = 1;
    sep.str = "|";
    local_150 = (uint8 *)sVar17.str;
    sVar19 = strings::strings_Join(param_4,sep);
    sVar19 = net/url::net_url_escape(sVar19,6);
    a1_00.len = 3;
    a1_00.str = "&q=";
    a0_00.len = sVar17.len;
    a0_00.str = (char *)local_150;
    sVar17 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,a0_00,a1_00,sVar19);
  }
  if (local_190 != 0) {
    a1_01.len = 3;
    a1_01.str = "&a=";
    a2_00.len = local_190;
    a2_00.str = local_138;
    sVar17 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,sVar17,a1_01,a2_00);
  }
  local_150 = (uint8 *)sVar17.str;
  sVar18 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (sVar18.len == 0) {
    sVar20.len = sVar17.len;
    sVar20.str = (char *)local_150;
  }
  else {
    sVar18 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    a1_02.len = 5;
    a1_02.str = "&sid=";
    a0_01.len = sVar17.len;
    a0_01.str = (char *)local_150;
    sVar20 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,a0_01,a1_02,(string)sVar18);
  }
  val_00.len = sVar20.len;
  local_150 = (uint8 *)sVar20.str;
  tVar24 = time::time_Now();
  local_90 = tVar24.ext;
  local_98 = tVar24.wall;
  if ((int)local_98 < 0) {
    local_90 = ((local_98 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
    local_98 = local_98 & 0x3fffffff;
  }
  local_88 = 0;
  self_00.ext = local_90;
  self_00.wall = local_98;
  self_00.loc = (time_Location *)0x0;
  sVar32.len = 0x1d;
  sVar32.str = "Mon, 02 Jan 2006 15:04:05 GMT";
  sVar17 = time::time_Time_Format(self_00,sVar32);
  local_180 = sVar17.len;
  local_118 = (uint8 *)sVar17.str;
  sVar18.len = 0xd;
  sVar18.str = (uint8 *)"search_result";
  timeout = app_internal_web_repository_api_repo_search_result_repo_getTimeout(sVar18);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar25 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar25.~r1;
  rawurl.len = val_00.len;
  rawurl.str = local_150;
  method.len = 3;
  method.str = (uint8 *)"GET";
  local_168 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar25.~r0,rawurl,method);
  local_128 = local_168->req->Header;
  s.len = 4;
  s.str = "Date";
  sVar17 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_170 = sVar17.len;
  local_d0 = (uint8 *)sVar17.str;
  local_d8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_d8)[0].len = local_180;
  (*local_d8)[0].str = (char *)local_118;
  s_01.len = local_170;
  s_01.str = (char *)local_d0;
  puVar7 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_128,
                      s_01);
  puVar7[1] = 1;
  puVar7[2] = 1;
  *puVar7 = local_d8;
  accessKey.len = 0x14;
  accessKey.str = (uint8 *)"<redacted:20B@0x1103de0>";   /* AGENTS s.12 redacted, value ELF-verifiable */
  secret.len = 0x28;
  secret.str = (uint8 *)"<redacted:40B@0x111fe07>";   /* AGENTS s.12 redacted, value ELF-verifiable */
  requestUri.len = 0x1a;
  requestUri.str = (uint8 *)"/apis/qss/l1eng/aisearcher";
  headerDate.len = local_180;
  headerDate.str = local_118;
  sVar18 = app_internal_web_repository_api_repo_search_result_repo_generateAuthorizationHeader
                     (accessKey,secret,headerDate,requestUri);
  local_160 = sVar18.str;
  local_130 = local_168->req->Header;
  s_00.len = 0xd;
  s_00.str = "Authorization";
  sVar17 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_170 = sVar17.len;
  local_d0 = (uint8 *)sVar17.str;
  local_e0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_e0)[0].len = sVar18.len;
  (*local_e0)[0].str = (char *)local_160;
  s_02.len = local_170;
  s_02.str = (char *)local_d0;
  puVar7 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_130,
                      s_02);
  puVar7[1] = 1;
  puVar7[2] = 1;
  *puVar7 = local_e0;
  (local_168->setting).Retries = 1;
  pvVar5 = net_http_DefaultTransport.data;
  (local_168->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_168->setting).Transport.data = pvVar5;
  local_110 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_e8 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_e8->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar8 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar8->Api).len = 0x44;
  (paVar8->Api).str = "/apis/qss/l1eng/aisearcher?d=pc&src=zhinao_api&from=searcher&ai_c=30";
  (paVar8->Module).len = 0xd;
  (paVar8->Module).str = "search_result";
  local_e8->R = paVar8;
  local_110 = local_e8;
  local_170 = (local_168->setting).FilterChains.len;
  local_178 = local_170 + 1;
  uVar10 = (local_168->setting).FilterChains.cap;
  local_f0 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (local_168->setting).FilterChains.array;
  if (uVar10 < local_178) {
    _Var26 = runtime::runtime_growslice
                       (local_f0,local_178,uVar10,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    uVar10 = _Var26.cap;
    local_178 = _Var26.len;
    local_f0 = _Var26.array;
  }
  iVar12 = local_170 - uVar10;
  iVar14 = local_178 - local_170;
  uVar11 = local_170 << 3;
  local_170 = uVar10;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_f0 + (uVar11 & iVar12 >> 0x3f)),iVar14,&local_110,1);
  (local_168->setting).FilterChains.len = local_178;
  (local_168->setting).FilterChains.cap = local_170;
  (local_168->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_f0;
  mVar28 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_168);
  local_120 = mVar28.~r1.data;
  local_188 = mVar28.~r1.tab;
  local_198 = mVar28.~r0.cap;
  local_1a0 = mVar28.~r0.len;
  local_140 = mVar28.~r0.array;
  if (local_188 != (error_itab *)0x0) {
    sVar17 = (*local_188->Error)(local_120);
    local_170 = sVar17.len;
    local_d0 = (uint8 *)sVar17.str;
    local_f8 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_f8)[0].tab = (interface____itab *)&string___String_type;
    (*local_f8)[0].data = &gostr_get_search_result_api_err;
    val.len = local_170;
    val.str = (char *)local_d0;
    pvVar9 = runtime::runtime_convTstring(val);
    (*local_f8)[1].tab = (interface____itab *)&string___String_type;
    (*local_f8)[1].data = pvVar9;
    val_00.str = (char *)local_150;
    pvVar9 = runtime::runtime_convTstring(val_00);
    (*local_f8)[2].tab = (interface____itab *)&string___String_type;
    (*local_f8)[2].data = pvVar9;
    args.len = 3;
    args.array = (interface___ *)local_f8;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    err.data = local_120;
    err.tab = (runtime_itab *)local_188;
    message.len = 0x19;
    message.str = (uint8 *)"get search result api err";
    local_c0 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    local_b0 = (app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
                *)&runtime_zerobase;
    local_a8 = uVar15;
    uStack_a0 = iVar16;
    (*local_10->F)((context_CancelFunc *)local_c0.tab);
    mVar29.~r0.len = local_a8;
    mVar29.~r0.array = local_b0;
    mVar29.~r0.cap = uStack_a0;
    mVar29.~r2 = 0x2789;
    mVar29.~r1.tab = (error_itab *)local_c0.tab;
    mVar29.~r1.data = local_c0.data;
    return mVar29;
  }
  local_c8 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/search_result_repo/search_result_entity
                         ::
                         app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultResponse___Struct_type
                         .Type);
  data.len = local_1a0;
  data.array = local_140;
  data.cap = local_198;
  v.data = local_c8;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/search_result_repo/search_result_entity::
           _app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultResponse___Pointer_type
  ;
  eVar21 = encoding/json::encoding_json_Unmarshal(data,v);
  local_120 = eVar21.data;
  local_188 = eVar21.tab;
  if (local_188 != (error_itab *)0x0) {
    sVar17 = (*local_188->Error)(local_120);
    local_170 = sVar17.len;
    local_d0 = (uint8 *)sVar17.str;
    local_100 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_100)[0].tab = (interface____itab *)&string___String_type;
    (*local_100)[0].data = &gostr_unmarshal_search_result_response;
    val_01.len = local_170;
    val_01.str = (char *)local_d0;
    pvVar9 = runtime::runtime_convTstring(val_01);
    (*local_100)[1].tab = (interface____itab *)&string___String_type;
    (*local_100)[1].data = pvVar9;
    sVar17 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_140,local_1a0);
    pvVar9 = runtime::runtime_convTstring(sVar17);
    (*local_100)[2].tab = (interface____itab *)&string___String_type;
    (*local_100)[2].data = pvVar9;
    args_00.len = 3;
    args_00.array = (interface___ *)local_100;
    args_00.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    err_00.data = local_120;
    err_00.tab = (runtime_itab *)local_188;
    message_00.len = 0x24;
    message_00.str = (uint8 *)"unmarshal search result response err";
    local_c0 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_00,message_00);
    local_b0 = (app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
                *)&runtime_zerobase;
    local_a8 = uVar15;
    uStack_a0 = iVar16;
    (*local_10->F)((context_CancelFunc *)local_c0.tab);
    mVar30.~r0.len = local_a8;
    mVar30.~r0.array = local_b0;
    mVar30.~r0.cap = uStack_a0;
    mVar30.~r2 = 0x278a;
    mVar30.~r1.tab = (error_itab *)local_c0.tab;
    mVar30.~r1.data = local_c0.data;
    return mVar30;
  }
  iVar12 = (local_c8->Data).OneboxResults.len;
  paVar2 = (local_c8->Data).OutputResults.array;
  iVar3 = (local_c8->Data).OutputResults.len;
  if (iVar12 == 0) {
    src = paVar2;
    iVar12 = iVar3;
  }
  else {
    src = (local_c8->Data).OneboxResults.array;
    iVar14 = (src->Type).len;
    piVar4 = (int *)(src->Type).str;
    if (((iVar14 == 7) && ((sdword)*piVar4 == 0x74616577)) &&
       (*(short *)((int)piVar4 + 4) == 0x6568)) {
      if (*(char *)((int)piVar4 + 6) == 'r') goto LAB_00d45270;
    }
    if (iVar14 == 9) {
      if (*piVar4 == 0x7261635f6d656f70) {
        if ((char)piVar4[1] != 'd') {
          src = paVar2;
          iVar12 = iVar3;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/search_result_repo/search_result_entity.SearchResultOutput
                       val@[???] */
        }
      }
      else {
        src = paVar2;
        iVar12 = iVar3;
      }
    }
    else {
      src = paVar2;
      iVar12 = iVar3;
    }
  }
LAB_00d45270:
  oldCap = 0;
  puVar13 = &runtime_zerobase;
  uVar10 = 0;
  uVar11 = 0;
  while ((int)uVar11 < iVar12) {
    local_170 = uVar11;
    local_148 = (app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
                 *)puVar13;
    local_108 = src;
    runtime::runtime_duffcopy_004746de(&local_80,src);
    iVar14 = local_78;
                    /* Unresolved local var: string url@[???] */
    local_178 = uVar10 + 1;
    local_158 = local_80;
    sVar22 = app_internal_web_repository_api_repo_search_result_repo_trimHtml(local_50);
    uVar10 = local_178;
    if (oldCap < local_178) {
      local_178 = sVar22.len;
      local_d0 = sVar22.str;
      _Var27 = runtime::runtime_growslice
                         (local_148,uVar10,oldCap,1,
                          &app/internal/web/repository/api_repo/search_result_repo/search_result_entity
                           ::
                           app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst___Struct_type
                           .Type);
      oldCap = _Var27.cap;
      uVar10 = _Var27.len;
      puVar13 = (uintptr *)_Var27.array;
      sVar22.len = local_178;
      sVar22.str = local_d0;
    }
    else {
      puVar13 = (uintptr *)local_148;
    }
    iVar1 = uVar10 - 1;
    (((app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
       *)((int)puVar13 + iVar1 * 0x20))->Url).len = iVar14;
    (((app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
       *)((int)puVar13 + iVar1 * 0x20))->Content).len = sVar22.len;
    (((app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
       *)((int)puVar13 + iVar1 * 0x20))->Url).str = local_158;
    (((app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
       *)((int)puVar13 + iVar1 * 0x20))->Content).str = (char *)sVar22.str;
    if (0x1d < (int)uVar10) break;
    src = local_108 + 1;
    uVar11 = local_170 + 1;
  }
  local_c0.data = (void *)iVar16;
  local_c0.tab = (runtime_itab *)uVar15;
  local_b0 = (app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
              *)puVar13;
  local_a8 = uVar10;
  uStack_a0 = oldCap;
  (*local_10->F)((context_CancelFunc *)local_10->F);
  mVar31.~r0.len = local_a8;
  mVar31.~r0.array = local_b0;
  mVar31.~r0.cap = uStack_a0;
  mVar31.~r1.tab = (error_itab *)local_c0.tab;
  mVar31.~r1.data = local_c0.data;
  mVar31.~r2 = 0;
  return mVar31;
}

