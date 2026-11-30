// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/datasets_repo::app/internal/web/repository/api_repo/datasets_repo.(*repo).Search  (FUNC-0xd26100, entry 0xd26100)


/* WARNING: Removing unreachable block (ram,0x00d26ab3) */
/* WARNING: Removing unreachable block (ram,0x00d26eb3) */
/* WARNING: Removing unreachable block (ram,0x00d268f7) */
/* WARNING: Removing unreachable block (ram,0x00d267d6) */
/* WARNING: Removing unreachable block (ram,0x00d266d6) */
/* WARNING: Removing unreachable block (ram,0x00d265c8) */
/* WARNING: Removing unreachable block (ram,0x00d26674) */
/* WARNING: Removing unreachable block (ram,0x00d26774) */
/* WARNING: Removing unreachable block (ram,0x00d26849) */
/* WARNING: Removing unreachable block (ram,0x00d26a00) */
/* WARNING: Removing unreachable block (ram,0x00d26f02) */
/* WARNING: Removing unreachable block (ram,0x00d26b02) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/datasets_repo.(*repo).Search(app/internal/web/repository/api_repo/datasets_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/repository/api_repo/datasets_repo/datasets_entity.SearchParam params, string
   scene, app/internal/web/repository/api_repo/datasets_repo/datasets_entity.SearchResponse ~r0,
   app/internal/web/repository/api_repo/datasets_repo/datasets_entity.SearchResponse ~r0, error ~r1,
   error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c67c8 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/datasets_repo/repo_result.go:61
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/datasets_repo.(*repo).Search(8, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) Search(core.Context,
   datasets_entity.SearchParam, string) (datasets_entity.SearchResponse, error, int)
   Golang method in type {@address 00fdf920 *datasets_repo.repo} */

multireturn_app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponse_error_int_
 app/internal/web/repository/api_repo/datasets_repo::
 app_internal_web_repository_api_repo_datasets_repo___repo__Search
           (app_internal_web_repository_api_repo_datasets_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
           app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchParam param_3,
           string param_4)

{
  void *pvVar1;
  char cVar2;
  unsafe_Pointer pvVar3;
  int iVar4;
  time_Duration timeout;
  undefined8 *puVar5;
  char *pcVar6;
  uint oldCap;
  uint uVar7;
  int iVar8;
  int *piVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  any v;
  string sVar12;
  string sVar13;
  string a0;
  string sVar14;
  context_Context parent;
  string s;
  string sVar15;
  string s_00;
  string s_01;
  string val;
  error err;
  error eVar16;
  string val_00;
  error err_00;
  multireturn_context_Context_context_CancelFunc___ mVar17;
  __byte val_01;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var18;
  __byte data;
  multireturn___byte_error_ mVar19;
  multireturn___uint8_error_ mVar20;
  multireturn_app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponse_error_int_
  mVar21;
  multireturn_app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponse_error_int_
  mVar22;
  multireturn_app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponse_error_int_
  mVar23;
  string a1;
  string a1_00;
  string a1_01;
  any v_00;
  string s_02;
  string s_03;
  string s_04;
  string message;
  string message_00;
  string a0_00;
  string a0_01;
  string a0_02;
  string a0_03;
  string a0_04;
  string a0_05;
  string method;
  __interface___ args;
  __interface___ args_00;
  __interface___ _Var24;
  __interface___ _Var25;
  string a2;
  app_internal_web_repository_api_repo_datasets_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_4_spill;
  int local_208;
  int local_200;
  int local_1f8;
  error_itab *local_1f0;
  uint local_1e8;
  uint local_1e0;
  uint8 local_1d8 [32];
  uint8 local_1b8 [32];
  uint8 local_198 [32];
  uint8 local_178 [32];
  char *local_158;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_150;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_148;
  uint8 *local_140;
  char *local_138;
  char *local_130;
  uint8 *local_128;
  uint8 *local_120;
  char *local_118;
  uint8 *local_110;
  net_http_Header local_108;
  net_http_Header local_100;
  net_http_Header local_f8;
  void *local_f0;
  interface___ (*local_e8) [3];
  go_uber_org_zap_SugaredLogger *local_e0;
  interface___ (*local_d8) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_d0;
  app_internal_pkg_httplib_filter_PrometheusBuilder *local_c8;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_c0;
  string (*local_b8) [1];
  string (*local_b0) [1];
  string (*local_a8) [1];
  char *local_a0;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_98;
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponse *local_90;
  error local_88;
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponseRecords *local_78
  ;
  int local_70;
  int iStack_68;
  internal_abi_Type *local_60;
  string *psStack_58;
  internal_abi_Type *local_50;
  unsafe_Pointer pvStack_48;
  internal_abi_Type *local_40;
  string *psStack_38;
  internal_abi_Type *local_30;
  unsafe_Pointer pvStack_28;
  internal_abi_Type *local_20;
  unsafe_Pointer pvStack_18;
  context_CancelFunc *local_10;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/datasets_repo/datasets_entity.SearchResponse
                       * &response@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: []uint8 paramsJson@[???]
                       Unresolved local var: string qid@[???]
                       Unresolved local var: string token@[???]
                       Unresolved local var: string searchUrl@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  iVar8 = param_4.len;
  piVar9 = (int *)param_4.str;
  uVar10 = 0;
  uVar11 = 0;
  while (&local_208 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_78 = (app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponseRecords
              *)0x0;
  local_88.data = (void *)uVar11;
  local_88.tab = (runtime_itab *)uVar10;
  local_70 = uVar10;
  iStack_68 = uVar11;
  local_10 = (context_CancelFunc *)uVar10;
  pvVar3 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
                       app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchParam___Struct_type
                       .Type,&param_3);
  v.data = pvVar3;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
           app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchParam___Struct_type
  ;
  mVar19 = encoding/json::encoding_json_Marshal(v);
  local_1f8 = mVar19.~r0.cap;
  local_200 = mVar19.~r0.len;
  local_110 = mVar19.~r0.array;
  local_90 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
                         app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponse___Struct_type
                         .Type);
  (local_90->Records).array =
       (app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponseRecords *)
       0x0;
  iVar4 = app/internal/pkg/intid::app_internal_pkg_intid_AdmQidInt
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  sVar12 = strconv::strconv_FormatInt(iVar4,10);
  local_158 = sVar12.str;
  iVar4 = app/internal/pkg/intid::app_internal_pkg_intid_RealOrgIdInt
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (iVar4 == 0) {
    sVar12.len = sVar12.len;
    sVar12.str = local_158;
  }
  else {
    iVar4 = app/internal/pkg/intid::app_internal_pkg_intid_RealOrgIdInt
                      ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    sVar12 = strconv::strconv_FormatInt(iVar4,10);
  }
  local_208 = sVar12.len;
  local_118 = sVar12.str;
  cVar2 = (*(code *)(v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.tab)->fun[0])
                    (v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.data);
  if (cVar2 == '\0') {
    iVar4 = local_208;
    pcVar6 = local_118;
  }
  else {
    sVar15.len = local_208;
    sVar15.str = local_118;
    a0_00.len = 4;
    a0_00.str = "test";
    runtime::runtime_concatstring2(&local_178,a0_00,sVar15);
    iVar4 = 10;
    pcVar6 = &DAT_010f8290;
  }
  a1.len = iVar4;
  a1.str = pcVar6;
  a0_01.len = 5;
  a0_01.str = 
  "user-apikbproxy&sid=ECDSATRACEKey \"fd@%dAllow:8080/{2,}&#43;&#10;&#11;&#12;&#13;&#32;&#61;&#96;data-attr(\"\'<=`\t\n\f\r styletitleclassismapmediascopeshapesizesstartwidthxmlnsthrow/heapmutexType(eventredisInts:Ptrs:fcntlsse41sse42ssse3SHA-1P-224P-256P-384P-521 (at no IPClassframetype.%s-%salukubarlabciavbiskeboontcornugallojauerkkcorkscorlipawnedisnjivanulikosojspeanoputerrigikrozajrumgrsolbasotavuccor \t\n\f\rfree"
  ;
  sVar13 = runtime::runtime_concatstring2(&local_198,a0_01,a1);
  local_130 = sVar13.str;
  if (((iVar8 == 10) && (*piVar9 == 0x6974617265646f6d)) && ((short)piVar9[1] == 0x6e6f)) {
    sVar13.len = 0x20;
    sVar13.str = 
    "dataset-l3w2bM7rX3kLuvKdhWcKNN4Edataset-AgFctcXus6gFYBxXoTDIjMmx/etc/pki/tls/certs/ca-bundle.crtx509: unsupported elliptic curvex509: invalid constraint value: x509: malformed subjectPublicKeyx509: invalid private key lengthx509: cannot parse rfc822Name %qx509: ECDSA verification failurex509: unknown SignatureAlgorithminvalid raw url or method: %s %s%-6s %-25s --> %s (%d handlers)\nLoaded HTML Templates (%d): \n%s\nnode %s shared between templatesunfinished JS regexp charset: %qOTEL_EVENT_ATTRIBUTE_COUNT_LIMIT\" not supported for cpu option \"ecdsa: internal error: r is zeroecdsa: internal error: s is zeroed25519: bad public key length: crypto/aes: input not full blockcrypto/des: input not full blockcrypto/ecdh: invalid private keyunexpected character, want colonexpected end of string, found %qlanguage: tag is not well-formed---"
    ;
  }
  else if (iVar8 == 0x15) {
    cVar2 = runtime::runtime_memequal(piVar9,"intent_rag_moderation",0x15);
    if (cVar2 == '\0') {
      sVar13.len = sVar13.len;
      sVar13.str = local_130;
    }
    else {
      sVar13.len = 0x20;
      sVar13.str = 
      "dataset-AgFctcXus6gFYBxXoTDIjMmx/etc/pki/tls/certs/ca-bundle.crtx509: unsupported elliptic curvex509: invalid constraint value: x509: malformed subjectPublicKeyx509: invalid private key lengthx509: cannot parse rfc822Name %qx509: ECDSA verification failurex509: unknown SignatureAlgorithminvalid raw url or method: %s %s%-6s %-25s --> %s (%d handlers)\nLoaded HTML Templates (%d): \n%s\nnode %s shared between templatesunfinished JS regexp charset: %qOTEL_EVENT_ATTRIBUTE_COUNT_LIMIT\" not supported for cpu option \"ecdsa: internal error: r is zeroecdsa: internal error: s is zeroed25519: bad public key length: crypto/aes: input not full blockcrypto/des: input not full blockcrypto/ecdh: invalid private keyunexpected character, want colonexpected end of string, found %qlanguage: tag is not well-formed---"
      ;
    }
  }
  local_130 = sVar13.str;
  if ((((iVar8 == 5) && ((sdword)*piVar9 == 0x6b697061)) && (*(char *)((int)piVar9 + 4) == 'b')) ||
     (iVar8 == 0)) {
    a0.len = 0x1a;
    a0.str = &DAT_0110baed;
  }
  else {
    if (((iVar8 != 10) || (*piVar9 != 0x6974617265646f6d)) || ((short)piVar9[1] != 0x6e6f)) {
      if (iVar8 == 0x15) {
        cVar2 = runtime::runtime_memequal(piVar9,"intent_rag_moderation",0x15);
      }
      else {
        cVar2 = '\0';
      }
      if (cVar2 == '\0') {
        a0_02.len = 7;
        a0_02.str = "http://";
        a2.len = 0xe;
        a2.str = ".rag.qihoo.net";
        a0 = runtime::runtime_concatstring3(&local_1b8,a0_02,param_4,a2);
        goto LAB_00d26488;
      }
    }
    a0.len = 0x1f;
    a0.str = &DAT_01112a90;
  }
LAB_00d26488:
  a1_00.len = 0x13;
  a1_00.str = "/v1/datasets/search";
  sVar12 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1_00);
  local_128 = (uint8 *)sVar12.str;
  a0_03.len = 0xf;
  a0_03.str = "datasets_search";
  sVar14 = (string)runtime::runtime_concatstring2(&local_1d8,a0_03,param_4);
  timeout = app_internal_web_repository_api_repo_datasets_repo_getTimeout(sVar14);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar17 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar17.~r1;
  sVar14.len = sVar12.len;
  sVar14.str = local_128;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_148 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar17.~r0,sVar14,method);
  local_f8 = local_148->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_1e0 = sVar12.len;
  local_a0 = sVar12.str;
  local_a8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_a8)[0].len = 0x10;
  (*local_a8)[0].str = "application/json";
  s_02.len = local_1e0;
  s_02.str = local_a0;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_f8,
                      s_02);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_a8;
  a1_01.len = sVar13.len;
  a1_01.str = local_130;
  a0_04.len = 7;
  a0_04.str = "Bearer ";
  sVar12 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_04,a1_01);
  local_138 = sVar12.str;
  local_100 = local_148->req->Header;
  s_00.len = 0xd;
  s_00.str = "Authorization";
  sVar15 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_1e0 = sVar15.len;
  local_a0 = sVar15.str;
  local_b0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_b0)[0].len = sVar12.len;
  (*local_b0)[0].str = local_138;
  s_03.len = local_1e0;
  s_03.str = local_a0;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_100,
                      s_03);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_b0;
  sVar14 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_140 = sVar14.str;
  local_108 = local_148->req->Header;
  s_01.len = 0xc;
  s_01.str = "X-Request-ID";
  sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_01);
  local_1e0 = sVar12.len;
  local_a0 = sVar12.str;
  local_b8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_b8)[0].len = sVar14.len;
  (*local_b8)[0].str = (char *)local_140;
  s_04.len = local_1e0;
  s_04.str = local_a0;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_108,
                      s_04);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_b8;
  val_01.len = local_200;
  val_01.array = local_110;
  val_01.cap = local_1f8;
  runtime::runtime_convTslice(val_01);
  local_150 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_148);
  (local_150->setting).Retries = 1;
  pvVar1 = net_http_DefaultTransport.data;
  (local_150->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_150->setting).Transport.data = pvVar1;
  local_98 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_c0 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_c0->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  local_c8 = runtime::runtime_newobject
                       (&app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (local_c8->Api).len = 0x13;
  (local_c8->Api).str = "/v1/datasets/search";
  a0_05.len = 0xf;
  a0_05.str = "datasets_search";
  sVar12 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_05,param_4);
  local_c8->Module = sVar12;
  local_c0->R = local_c8;
  local_98 = local_c0;
  local_1e0 = (local_150->setting).FilterChains.len;
  local_1e8 = local_1e0 + 1;
  oldCap = (local_150->setting).FilterChains.cap;
  local_d0 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (local_150->setting).FilterChains.array;
  if (oldCap < local_1e8) {
    _Var18 = runtime::runtime_growslice
                       (local_d0,local_1e8,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var18.cap;
    local_1e8 = _Var18.len;
    local_d0 = _Var18.array;
  }
  iVar8 = local_1e0 - oldCap;
  iVar4 = local_1e8 - local_1e0;
  uVar7 = local_1e0 << 3;
  local_1e0 = oldCap;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_d0 + (uVar7 & iVar8 >> 0x3f)),iVar4,&local_98,1);
  (local_150->setting).FilterChains.len = local_1e8;
  (local_150->setting).FilterChains.cap = local_1e0;
  (local_150->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_d0;
  mVar20 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_150);
  local_f0 = mVar20.~r1.data;
  local_1f0 = mVar20.~r1.tab;
  data.cap = mVar20.~r0.cap;
  data.len = mVar20.~r0.len;
  local_120 = mVar20.~r0.array;
  if (local_1f0 != (error_itab *)0x0) {
    sVar12 = (*local_1f0->Error)(local_f0);
    local_1e0 = sVar12.len;
    local_a0 = sVar12.str;
    local_d8 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_d8)[0].tab = (interface____itab *)&string___String_type;
    (*local_d8)[0].data = &gostr_datasets_search_api_err;
    val.len = local_1e0;
    val.str = local_a0;
    pvVar3 = runtime::runtime_convTstring(val);
    (*local_d8)[1].tab = (interface____itab *)&string___String_type;
    (*local_d8)[1].data = pvVar3;
    sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_110,local_200);
    pvVar3 = runtime::runtime_convTstring(sVar12);
    (*local_d8)[2].tab = (interface____itab *)&string___String_type;
    (*local_d8)[2].data = pvVar3;
    args.len = 3;
    args.array = (interface___ *)local_d8;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    err.data = local_f0;
    err.tab = (runtime_itab *)local_1f0;
    message.len = 0x17;
    message.str = (uint8 *)"datasets search api err";
    local_88 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    local_78 = (local_90->Records).array;
    local_70 = (local_90->Records).len;
    iStack_68 = (local_90->Records).cap;
    (*local_10->F)((context_CancelFunc *)local_88.tab);
    mVar21.~r0.Records.len = local_70;
    mVar21.~r0.Records.array = local_78;
    mVar21.~r0.Records.cap = iStack_68;
    mVar21.~r2 = 0x2782;
    mVar21.~r1.tab = (error_itab *)local_88.tab;
    mVar21.~r1.data = local_88.data;
    return mVar21;
  }
  local_e0 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_40 = &string___String_type;
  psStack_38 = &gostr_datasets_search_response;
  local_30 = (internal_abi_Type *)uVar10;
  pvStack_28 = (unsafe_Pointer)uVar11;
  local_20 = (internal_abi_Type *)uVar10;
  pvStack_18 = (unsafe_Pointer)uVar11;
  sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_110,local_200);
  pvStack_28 = runtime::runtime_convTstring(sVar12);
  local_30 = &string___String_type;
  sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_120,data.len);
  pvStack_18 = runtime::runtime_convTstring(sVar12);
  local_20 = &string___String_type;
  _Var24.len = 3;
  _Var24.array = (interface___ *)&local_40;
  _Var24.cap = 3;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_e0,_Var24);
  data.array = local_120;
  v_00.data = local_90;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
              _app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponse___Pointer_type
  ;
  eVar16 = encoding/json::encoding_json_Unmarshal(data,v_00);
  local_f0 = eVar16.data;
  local_1f0 = eVar16.tab;
  if (local_1f0 != (error_itab *)0x0) {
    sVar12 = (*local_1f0->Error)(local_f0);
    local_1e0 = sVar12.len;
    local_a0 = sVar12.str;
    local_e8 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_e8)[0].tab = (interface____itab *)&string___String_type;
    (*local_e8)[0].data = &gostr_unmarshal_datasets_search_respon;
    val_00.len = local_1e0;
    val_00.str = local_a0;
    pvVar3 = runtime::runtime_convTstring(val_00);
    (*local_e8)[1].tab = (interface____itab *)&string___String_type;
    (*local_e8)[1].data = pvVar3;
    sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_120,data.len);
    pvVar3 = runtime::runtime_convTstring(sVar12);
    (*local_e8)[2].tab = (interface____itab *)&string___String_type;
    (*local_e8)[2].data = pvVar3;
    args_00.len = 3;
    args_00.array = (interface___ *)local_e8;
    args_00.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    err_00.data = local_f0;
    err_00.tab = (runtime_itab *)local_1f0;
    message_00.len = 0x26;
    message_00.str = (uint8 *)"unmarshal datasets search response err";
    local_88 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_00,message_00);
    local_78 = (local_90->Records).array;
    local_70 = (local_90->Records).len;
    iStack_68 = (local_90->Records).cap;
    (*local_10->F)((context_CancelFunc *)local_88.tab);
    mVar23.~r0.Records.len = local_70;
    mVar23.~r0.Records.array = local_78;
    mVar23.~r0.Records.cap = iStack_68;
    mVar23.~r2 = 0x2783;
    mVar23.~r1.tab = (error_itab *)local_88.tab;
    mVar23.~r1.data = local_88.data;
    return mVar23;
  }
  if ((local_90->Records).len == 0) {
    local_e0 = (go_uber_org_zap_SugaredLogger *)
               app/internal/pkg/log::app_internal_pkg_log_NewLogger
                         ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_60 = &string___String_type;
    psStack_58 = &gostr_datasets_search_response_empty;
    local_50 = (internal_abi_Type *)uVar10;
    pvStack_48 = (unsafe_Pointer)uVar11;
    sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_120,data.len);
    pvStack_48 = runtime::runtime_convTstring(sVar12);
    local_50 = &string___String_type;
    _Var25.len = 2;
    _Var25.array = (interface___ *)&local_60;
    _Var25.cap = 2;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_e0,_Var25);
  }
  local_78 = (local_90->Records).array;
  local_70 = (local_90->Records).len;
  iStack_68 = (local_90->Records).cap;
  local_88.data = (void *)uVar11;
  local_88.tab = (runtime_itab *)uVar10;
  (*local_10->F)((context_CancelFunc *)local_10->F);
  mVar22.~r0.Records.len = local_70;
  mVar22.~r0.Records.array = local_78;
  mVar22.~r0.Records.cap = iStack_68;
  mVar22.~r1.tab = (error_itab *)local_88.tab;
  mVar22.~r1.data = local_88.data;
  mVar22.~r2 = 0;
  return mVar22;
}

