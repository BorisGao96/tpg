// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/datasets_repo::app/internal/web/repository/api_repo/datasets_repo.(*repo).BatchInsert  (FUNC-0xd27080, entry 0xd27080)


/* WARNING: Removing unreachable block (ram,0x00d27933) */
/* WARNING: Removing unreachable block (ram,0x00d27b13) */
/* WARNING: Removing unreachable block (ram,0x00d27783) */
/* WARNING: Removing unreachable block (ram,0x00d27696) */
/* WARNING: Removing unreachable block (ram,0x00d27588) */
/* WARNING: Removing unreachable block (ram,0x00d27634) */
/* WARNING: Removing unreachable block (ram,0x00d276f9) */
/* WARNING: Removing unreachable block (ram,0x00d27880) */
/* WARNING: Removing unreachable block (ram,0x00d27b62) */
/* WARNING: Removing unreachable block (ram,0x00d27982) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/datasets_repo.(*repo).BatchInsert(app/internal/web/repository/api_repo/datasets_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string datasetId, string documentId,
   app/internal/web/repository/api_repo/datasets_repo/datasets_entity.BatchInsertParam params,
   string scene,
   app/internal/web/repository/api_repo/datasets_repo/datasets_entity.BatchInsertResponse ~r0,
   app/internal/web/repository/api_repo/datasets_repo/datasets_entity.BatchInsertResponse ~r0, error
   ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c6820 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/datasets_repo/repo_result.go:109
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/datasets_repo.(*repo).BatchInsert(8, struct? {8, 8}, struct?
   {8, 8}, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) BatchInsert(core.Context, string, string,
   datasets_entity.BatchInsertParam, string) (datasets_entity.BatchInsertResponse, error, int)
   Golang method in type {@address 00fdf920 *datasets_repo.repo} */

multireturn_app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertResponse_error_int_
 app/internal/web/repository/api_repo/datasets_repo::
 app_internal_web_repository_api_repo_datasets_repo___repo__BatchInsert
           (app_internal_web_repository_api_repo_datasets_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,string param_4
           ,app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertParam
            param_5,string param_6)

{
  void *pvVar1;
  char cVar2;
  unsafe_Pointer pvVar3;
  int iVar4;
  time_Duration timeout;
  undefined8 *puVar5;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar6;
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
  string scene;
  context_Context parent;
  string s;
  string s_00;
  string sVar14;
  string val;
  error err;
  error eVar15;
  string val_00;
  error err_00;
  multireturn_context_Context_context_CancelFunc___ mVar16;
  __byte val_01;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var17;
  multireturn___byte_error_ mVar18;
  multireturn___uint8_error_ mVar19;
  multireturn_app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertResponse_error_int_
  mVar20;
  multireturn_app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertResponse_error_int_
  mVar21;
  multireturn_app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertResponse_error_int_
  mVar22;
  string a1;
  string a1_00;
  string a1_01;
  any v_00;
  string old;
  string old_00;
  string rawurl;
  string s_01;
  string s_02;
  string message;
  string message_00;
  string a0_00;
  string a0_01;
  string a0_02;
  string a0_03;
  string method;
  __interface___ args;
  __interface___ args_00;
  string a2;
  app_internal_web_repository_api_repo_datasets_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  string param_4_spill;
  string param_6_spill;
  int local_160;
  error_itab *local_158;
  uint local_150;
  uint local_148;
  uint8 local_140 [32];
  uint8 local_120 [32];
  uint8 local_100 [32];
  char *local_e0;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_d8;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_d0;
  char *local_c8;
  char *local_c0;
  uint8 *local_b8;
  char *local_b0;
  uint8 *local_a8;
  uint8 *local_a0;
  net_http_Header local_98;
  void *local_90;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_88;
  interface___ (*local_80) [3];
  interface___ (*local_78) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_70;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_68;
  string (*local_60) [1];
  net_http_Header local_58;
  string (*local_50) [1];
  char *local_48;
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertResponse *local_40;
  error local_38;
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertResponseSegments
  *local_28;
  int local_20;
  int iStack_18;
  context_CancelFunc *local_10;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/datasets_repo/datasets_entity.BatchInsertResponse
                       * &response@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: []uint8 paramsJson@[???]
                       Unresolved local var: string qid@[???]
                       Unresolved local var: string token@[???]
                       Unresolved local var: string insertUrl@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  iVar8 = param_6.len;
  piVar9 = (int *)param_6.str;
  uVar10 = 0;
  uVar11 = 0;
  while (&local_160 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_28 = (app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertResponseSegments
              *)0x0;
  local_38.data = (void *)uVar11;
  local_38.tab = (runtime_itab *)uVar10;
  local_20 = uVar10;
  iStack_18 = uVar11;
  local_10 = (context_CancelFunc *)uVar10;
  pvVar3 = runtime::runtime_convTslice((__byte)param_5.Segments);
  v.data = pvVar3;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
           app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertParam___Struct_type
  ;
  mVar18 = encoding/json::encoding_json_Marshal(v);
  val_01.cap = mVar18.~r0.cap;
  val_01.len = mVar18.~r0.len;
  local_a8 = mVar18.~r0.array;
  local_40 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
                         app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertResponse___Struct_type
                         .Type);
  (local_40->Segments).array =
       (app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertResponseSegments
        *)0x0;
  iVar4 = app/internal/pkg/intid::app_internal_pkg_intid_AdmQidInt
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  sVar12 = strconv::strconv_FormatInt(iVar4,10);
  local_e0 = sVar12.str;
  iVar4 = app/internal/pkg/intid::app_internal_pkg_intid_RealOrgIdInt
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (iVar4 == 0) {
    sVar12.len = sVar12.len;
    sVar12.str = local_e0;
  }
  else {
    iVar4 = app/internal/pkg/intid::app_internal_pkg_intid_RealOrgIdInt
                      ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    sVar12 = strconv::strconv_FormatInt(iVar4,10);
  }
  local_b0 = sVar12.str;
  cVar2 = (*(code *)(v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.tab)->fun[0])
                    (v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.data);
  if (cVar2 == '\0') {
    sVar14.len = sVar12.len;
    sVar14.str = local_b0;
  }
  else {
    a1.len = sVar12.len;
    a1.str = local_b0;
    a0_00.len = 4;
    a0_00.str = "test";
    sVar14 = runtime::runtime_concatstring2(&local_100,a0_00,a1);
  }
  a0_01.len = 5;
  a0_01.str = 
  "user-apikbproxy&sid=ECDSATRACEKey \"fd@%dAllow:8080/{2,}&#43;&#10;&#11;&#12;&#13;&#32;&#61;&#96;data-attr(\"\'<=`\t\n\f\r styletitleclassismapmediascopeshapesizesstartwidthxmlnsthrow/heapmutexType(eventredisInts:Ptrs:fcntlsse41sse42ssse3SHA-1P-224P-256P-384P-521 (at no IPClassframetype.%s-%salukubarlabciavbiskeboontcornugallojauerkkcorkscorlipawnedisnjivanulikosojspeanoputerrigikrozajrumgrsolbasotavuccor \t\n\f\rfree"
  ;
  sVar13 = runtime::runtime_concatstring2(&local_120,a0_01,sVar14);
  local_c0 = sVar13.str;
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
      sVar13.str = local_c0;
    }
    else {
      sVar13.len = 0x20;
      sVar13.str = 
      "dataset-AgFctcXus6gFYBxXoTDIjMmx/etc/pki/tls/certs/ca-bundle.crtx509: unsupported elliptic curvex509: invalid constraint value: x509: malformed subjectPublicKeyx509: invalid private key lengthx509: cannot parse rfc822Name %qx509: ECDSA verification failurex509: unknown SignatureAlgorithminvalid raw url or method: %s %s%-6s %-25s --> %s (%d handlers)\nLoaded HTML Templates (%d): \n%s\nnode %s shared between templatesunfinished JS regexp charset: %qOTEL_EVENT_ATTRIBUTE_COUNT_LIMIT\" not supported for cpu option \"ecdsa: internal error: r is zeroecdsa: internal error: s is zeroed25519: bad public key length: crypto/aes: input not full blockcrypto/des: input not full blockcrypto/ecdh: invalid private keyunexpected character, want colonexpected end of string, found %qlanguage: tag is not well-formed---"
      ;
    }
  }
  local_c0 = sVar13.str;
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
        a0 = runtime::runtime_concatstring3(&local_140,a0_02,param_6,a2);
        goto LAB_00d2740b;
      }
    }
    a0.len = 0x1f;
    a0.str = &DAT_01112a90;
  }
LAB_00d2740b:
  a1_00.len = 0x3a;
  a1_00.str = "/v1/datasets/{dataset_id}/documents/{document_id}/segments";
  sVar12 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1_00);
  old.len = 0xc;
  old.str = "{dataset_id}";
  sVar12 = strings::strings_Replace(sVar12,old,param_3,-1);
  old_00.len = 0xd;
  old_00.str = "{document_id}";
  sVar12 = strings::strings_Replace(sVar12,old_00,param_4,-1);
  local_160 = sVar12.len;
  local_a0 = (uint8 *)sVar12.str;
  scene.len = 0x15;
  scene.str = (uint8 *)"datasets_batch_insert";
  timeout = app_internal_web_repository_api_repo_datasets_repo_getTimeout(scene);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar16 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar16.~r1;
  rawurl.len = local_160;
  rawurl.str = local_a0;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_d0 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                       ((context_Context)mVar16.~r0,rawurl,method);
  local_98 = local_d0->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_148 = sVar12.len;
  local_48 = sVar12.str;
  local_50 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_50)[0].len = 0x10;
  (*local_50)[0].str = "application/json";
  s_01.len = local_148;
  s_01.str = local_48;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_98,
                      s_01);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_50;
  a1_01.len = sVar13.len;
  a1_01.str = local_c0;
  a0_03.len = 7;
  a0_03.str = "Bearer ";
  sVar12 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_03,a1_01);
  local_c8 = sVar12.str;
  local_58 = local_d0->req->Header;
  s_00.len = 0xd;
  s_00.str = "Authorization";
  sVar14 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_148 = sVar14.len;
  local_48 = sVar14.str;
  local_60 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_60)[0].len = sVar12.len;
  (*local_60)[0].str = local_c8;
  s_02.len = local_148;
  s_02.str = local_48;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_58,
                      s_02);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_60;
  val_01.array = local_a8;
  runtime::runtime_convTslice(val_01);
  local_d8 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                       ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_d0);
  pvVar1 = net_http_DefaultTransport.data;
  (local_d8->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_d8->setting).Transport.data = pvVar1;
  local_88 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_68 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_68->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar6 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar6->Api).len = 0x13;
  (paVar6->Api).str = "/v1/datasets/search";
  (paVar6->Module).len = 0x15;
  (paVar6->Module).str = "datasets_batch_insert";
  local_68->R = paVar6;
  local_88 = local_68;
  local_148 = (local_d8->setting).FilterChains.len;
  local_150 = local_148 + 1;
  oldCap = (local_d8->setting).FilterChains.cap;
  local_70 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (local_d8->setting).FilterChains.array;
  if (oldCap < local_150) {
    _Var17 = runtime::runtime_growslice
                       (local_70,local_150,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var17.cap;
    local_150 = _Var17.len;
    local_70 = _Var17.array;
  }
  iVar8 = local_148 - oldCap;
  iVar4 = local_150 - local_148;
  uVar7 = local_148 << 3;
  local_148 = oldCap;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_70 + (uVar7 & iVar8 >> 0x3f)),iVar4,&local_88,1);
  (local_d8->setting).FilterChains.len = local_150;
  (local_d8->setting).FilterChains.cap = local_148;
  (local_d8->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_70;
  mVar19 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_d8);
  local_90 = mVar19.~r1.data;
  local_158 = mVar19.~r1.tab;
  local_b8 = mVar19.~r0.array;
  if (local_158 != (error_itab *)0x0) {
    sVar12 = (*local_158->Error)(local_90);
    local_148 = sVar12.len;
    local_48 = sVar12.str;
    local_78 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_78)[0].tab = (interface____itab *)&string___String_type;
    (*local_78)[0].data = &gostr_datasets_batch_insert_api_err;
    val.len = local_148;
    val.str = local_48;
    pvVar3 = runtime::runtime_convTstring(val);
    (*local_78)[1].tab = (interface____itab *)&string___String_type;
    (*local_78)[1].data = pvVar3;
    sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_a8,val_01.len);
    pvVar3 = runtime::runtime_convTstring(sVar12);
    (*local_78)[2].tab = (interface____itab *)&string___String_type;
    (*local_78)[2].data = pvVar3;
    args.len = 3;
    args.array = (interface___ *)local_78;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    err.data = local_90;
    err.tab = (runtime_itab *)local_158;
    message.len = 0x1d;
    message.str = (uint8 *)"datasets batch insert api err";
    local_38 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    local_28 = (local_40->Segments).array;
    local_20 = (local_40->Segments).len;
    iStack_18 = (local_40->Segments).cap;
    (*local_10->F)((context_CancelFunc *)local_38.tab);
    mVar20.~r0.Segments.len = local_20;
    mVar20.~r0.Segments.array = local_28;
    mVar20.~r0.Segments.cap = iStack_18;
    mVar20.~r2 = 0x27a3;
    mVar20.~r1.tab = (error_itab *)local_38.tab;
    mVar20.~r1.data = local_38.data;
    return mVar20;
  }
  v_00.data = local_40;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
              _app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertResponse___Pointer_type
  ;
  eVar15 = encoding/json::encoding_json_Unmarshal((__byte)mVar19.~r0,v_00);
  local_90 = eVar15.data;
  local_158 = eVar15.tab;
  if (local_158 == (error_itab *)0x0) {
    local_28 = (local_40->Segments).array;
    local_20 = (local_40->Segments).len;
    iStack_18 = (local_40->Segments).cap;
    local_38.data = (void *)uVar11;
    local_38.tab = (runtime_itab *)uVar10;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar22.~r0.Segments.len = local_20;
    mVar22.~r0.Segments.array = local_28;
    mVar22.~r0.Segments.cap = iStack_18;
    mVar22.~r1.tab = (error_itab *)local_38.tab;
    mVar22.~r1.data = local_38.data;
    mVar22.~r2 = 0;
    return mVar22;
  }
  sVar12 = (*local_158->Error)(local_90);
  local_148 = sVar12.len;
  local_48 = sVar12.str;
  local_80 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
  (*local_80)[0].tab = (interface____itab *)&string___String_type;
  (*local_80)[0].data = &gostr_unmarshal_datasets_batch_insert_r;
  val_00.len = local_148;
  val_00.str = local_48;
  pvVar3 = runtime::runtime_convTstring(val_00);
  (*local_80)[1].tab = (interface____itab *)&string___String_type;
  (*local_80)[1].data = pvVar3;
  sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b8,mVar19.~r0.len);
  pvVar3 = runtime::runtime_convTstring(sVar12);
  (*local_80)[2].tab = (interface____itab *)&string___String_type;
  (*local_80)[2].data = pvVar3;
  args_00.len = 3;
  args_00.array = (interface___ *)local_80;
  args_00.cap = 3;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  err_00.data = local_90;
  err_00.tab = (runtime_itab *)local_158;
  message_00.len = 0x2c;
  message_00.str = (uint8 *)"unmarshal datasets batch insert response err";
  local_38 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_00,message_00);
  local_28 = (local_40->Segments).array;
  local_20 = (local_40->Segments).len;
  iStack_18 = (local_40->Segments).cap;
  (*local_10->F)((context_CancelFunc *)local_38.tab);
  mVar21.~r0.Segments.len = local_20;
  mVar21.~r0.Segments.array = local_28;
  mVar21.~r0.Segments.cap = iStack_18;
  mVar21.~r2 = 0x27a4;
  mVar21.~r1.tab = (error_itab *)local_38.tab;
  mVar21.~r1.data = local_38.data;
  return mVar21;
}

