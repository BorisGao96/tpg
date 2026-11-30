// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).PreReportUse  (FUNC-0xd1f820, entry 0xd1f820)


/* WARNING: Removing unreachable block (ram,0x00d1ff46) */
/* WARNING: Removing unreachable block (ram,0x00d20106) */
/* WARNING: Removing unreachable block (ram,0x00d1fd88) */
/* WARNING: Removing unreachable block (ram,0x00d1fce9) */
/* WARNING: Removing unreachable block (ram,0x00d1fbef) */
/* WARNING: Removing unreachable block (ram,0x00d1f9ce) */
/* WARNING: Removing unreachable block (ram,0x00d1fcac) */
/* WARNING: Removing unreachable block (ram,0x00d1fd4f) */
/* WARNING: Removing unreachable block (ram,0x00d1fe6c) */
/* WARNING: Removing unreachable block (ram,0x00d20178) */
/* WARNING: Removing unreachable block (ram,0x00d1ff8a) */
/* WARNING: Removing unreachable block (ram,0x00d1f98a) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).PreReportUse(app/internal/web/repository/api_repo/adm_manage_api_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseParam
   params,
   app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseResponse
   ~r0, 
   app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseResponse
   ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c6148 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:240
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).PreReportUse(8, struct? {8, 8})
   ???
   Golang signature [from_rtti_method]: func (*repo) PreReportUse(core.Context,
   adm_manage_api_entity.PreReportUseParam) (adm_manage_api_entity.PreReportUseResponse, error, int)
   Golang method in type {@address 0104b440 *adm_manage_api_repo.repo} */

multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
 app/internal/web/repository/api_repo/adm_manage_api_repo::
 app_internal_web_repository_api_repo_adm_manage_api_repo___repo__PreReportUse
           (app_internal_web_repository_api_repo_adm_manage_api_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
           app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam
           param_3)

{
  int iVar1;
  void *pvVar2;
  bool bVar3;
  unsafe_Pointer pvVar4;
  time_Duration timeout;
  undefined8 *puVar5;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar6;
  int iVar7;
  uint oldCap;
  uint newLen;
  error_itab *peVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  string sVar11;
  string sVar12;
  any v;
  error eVar13;
  string scene;
  context_Context parent;
  string s;
  string sVar14;
  string s_00;
  string val;
  error err;
  error eVar15;
  multireturn_context_Context_context_CancelFunc___ mVar16;
  __byte val_00;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var17;
  multireturn___byte_error_ mVar18;
  multireturn___uint8_error_ mVar19;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar20;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar21;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar22;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar23;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar24;
  any v_00;
  string rawurl;
  string s_01;
  string s_02;
  string substr;
  string message;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  string method;
  app_internal_web_repository_api_repo_adm_manage_api_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  uint8 *local_d0;
  net_http_Header local_c8;
  net_http_Header local_c0;
  void *local_b8;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_b0;
  uint8 *local_a8;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_a0;
  github_com_pkg_errors_stack *local_98;
  interface___ (*local_90) [2];
  interface___ (*local_88) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_80;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_78;
  string (*local_70) [1];
  string (*local_68) [1];
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_60;
  interface___ (*local_58) [3];
  char *local_50;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse
  *local_48;
  error local_40;
  int local_30;
  char *pcStack_28;
  int local_20;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseData
  aStack_18;
  context_CancelFunc *local_10;
  
  uVar9 = 0;
  uVar10 = 0;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseResponse
                       * &response@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: []uint8 paramsJson@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???] */
  while (&local_d0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_40.data = (void *)uVar10;
  local_40.tab = (runtime_itab *)uVar9;
  local_30 = uVar9;
  pcStack_28 = (char *)uVar10;
  local_20 = uVar9;
  aStack_18.Pid = uVar10;
  local_10 = (context_CancelFunc *)uVar9;
  local_48 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                         ::
                         app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
                         .Type);
  (local_48->Message).str = (char *)0x0;
  bVar3 = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (bVar3) {
    mVar24.~r1.tab = (error_itab *)0x0;
    mVar24.~r1.data = (unsafe_Pointer)0x0;
    mVar24.~r0 = *local_48;
    mVar24.~r2 = 0;
    return mVar24;
  }
  sVar11 = app_internal_web_repository_api_repo_adm_manage_api_repo_getDomain();
  sVar12.len = 0x1a;
  sVar12.str = "/manage_api/pre_report_use";
  sVar12 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar11,sVar12);
  local_a8 = (uint8 *)sVar12.str;
  pvVar4 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                       ::
                       app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam___Struct_type
                       .Type,&param_3);
  v.data = pvVar4;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
           app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam___Struct_type
  ;
  mVar18 = encoding/json::encoding_json_Marshal(v);
  local_b8 = mVar18.~r1.data;
  peVar8 = mVar18.~r1.tab;
  val_00.cap = mVar18.~r0.cap;
  val_00.len = mVar18.~r0.len;
  local_d0 = mVar18.~r0.array;
  if (peVar8 != (error_itab *)0x0) {
    sVar12 = (*peVar8->Error)(local_b8);
    sVar14.len = sVar12.len;
    local_50 = sVar12.str;
    local_58 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_58)[0].tab = (interface____itab *)&string___String_type;
    (*local_58)[0].data = &gostr_adm_pre_report_param_marshal_err;
    sVar14.str = local_50;
    pvVar4 = runtime::runtime_convTstring(sVar14);
    (*local_58)[1].tab = (interface____itab *)&string___String_type;
    (*local_58)[1].data = pvVar4;
    pvVar4 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                         ::
                         app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam___Struct_type
                         .Type,&param_3);
    (*local_58)[2].tab =
         (interface____itab *)
         &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam___Struct_type
    ;
    (*local_58)[2].data = pvVar4;
    args.len = 3;
    args.array = (interface___ *)local_58;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    eVar13.data = local_b8;
    eVar13.tab = (runtime_itab *)peVar8;
    sVar11.len = 0x20;
    sVar11.str = (uint8 *)"adm pre report param marshal err";
    eVar13 = github.com/pkg/errors::github_com_pkg_errors_Wrap(eVar13,sVar11);
    mVar20.~r2 = 0x27c6;
    mVar20.~r1.tab = (error_itab *)eVar13.tab;
    mVar20.~r1.data = eVar13.data;
    mVar20.~r0 = *local_48;
    return mVar20;
  }
  scene.len = 0x12;
  scene.str = (uint8 *)"adm_pre_report_use";
  timeout = app_internal_web_repository_api_repo_adm_manage_api_repo_getTimeout(scene);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar16 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar16.~r1;
  rawurl.len = sVar12.len;
  rawurl.str = local_a8;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_60 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                       ((context_Context)mVar16.~r0,rawurl,method);
  val_00.array = local_d0;
  runtime::runtime_convTslice(val_00);
  local_b0 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                       ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_60);
  local_c0 = local_b0->req->Header;
  s.len = 5;
  s.str = 
  "tokenBLOCKGrouppath\tuser-apikbproxy&sid=ECDSATRACEKey \"fd@%dAllow:8080/{2,}&#43;&#10;&#11;&#12;&#13;&#32;&#61;&#96;data-attr(\"\'<=`\t\n\f\r styletitleclassismapmediascopeshapesizesstartwidthxmlnsthrow/heapmutexType(eventredisInts:Ptrs:fcntlsse41sse42ssse3SHA-1P-224P-256P-384P-521 (at no IPClassframetype.%s-%salukubarlabciavbiskeboontcornugallojauerkkcorkscorlipawnedisnjivanulikosojspeanoputerrigikrozajrumgrsolbasotavuccor \t\n\f\rfree"
  ;
  sVar14 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_50 = sVar14.str;
  local_68 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_68)[0].len = 0x1c;
  (*local_68)[0].str = &DAT_0110e803;
  s_01.len = sVar14.len;
  s_01.str = local_50;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_c0,
                      s_01);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_68;
  local_c8 = local_b0->req->Header;
  s_00.len = 0xc;
  s_00.str = "Content-Type";
  sVar14 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_50 = sVar14.str;
  local_70 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_70)[0].len = 0x10;
  (*local_70)[0].str = "application/json";
  s_02.len = sVar14.len;
  s_02.str = local_50;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_c8,
                      s_02);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_70;
  pvVar2 = net_http_DefaultTransport.data;
  (local_b0->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_b0->setting).Transport.data = pvVar2;
  local_a0 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_78 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_78->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar6 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar6->Api).len = sVar12.len;
  (paVar6->Api).str = (char *)local_a8;
  (paVar6->Module).len = 0x12;
  (paVar6->Module).str = "adm_pre_report_use";
  local_78->R = paVar6;
  local_a0 = local_78;
  iVar1 = (local_b0->setting).FilterChains.len;
  newLen = iVar1 + 1;
  oldCap = (local_b0->setting).FilterChains.cap;
  local_80 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (local_b0->setting).FilterChains.array;
  if (oldCap < newLen) {
    _Var17 = runtime::runtime_growslice
                       (local_80,newLen,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var17.cap;
    newLen = _Var17.len;
    local_80 = _Var17.array;
  }
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_80 + (iVar1 << 3 & (int)(iVar1 - oldCap) >> 0x3f)),
             newLen - iVar1,&local_a0,1);
  (local_b0->setting).FilterChains.len = newLen;
  (local_b0->setting).FilterChains.cap = oldCap;
  (local_b0->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_80;
  mVar19 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_b0);
  local_b8 = mVar19.~r1.data;
  peVar8 = mVar19.~r1.tab;
  if (peVar8 == (error_itab *)0x0) {
    v_00.data = local_48;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                _app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Pointer_type
    ;
    eVar15 = encoding/json::encoding_json_Unmarshal((__byte)mVar19.~r0,v_00);
    if (eVar15.tab == (error_itab *)0x0) {
      local_30 = local_48->Errno;
      pcStack_28 = (local_48->Message).str;
      local_20 = (local_48->Message).len;
      aStack_18.Pid = (local_48->Data).Pid;
      local_40.data = (void *)uVar10;
      local_40.tab = (runtime_itab *)uVar9;
      (*local_10->F)((context_CancelFunc *)local_10->F);
      mVar23.~r0.Message.str = pcStack_28;
      mVar23.~r0.Errno = local_30;
      mVar23.~r0.Message.len = local_20;
      mVar23.~r0.Data.Pid = aStack_18.Pid;
      mVar23.~r1.tab = (error_itab *)local_40.tab;
      mVar23.~r1.data = local_40.data;
      mVar23.~r2 = 0;
      return mVar23;
    }
    local_90 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_90)[0].tab = (interface____itab *)&string___String_type;
    (*local_90)[0].data = &gostr_unmarshal_pre_use_response_err_r;
    sVar12 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar19.~r0.array,mVar19.~r0.len);
    pvVar4 = runtime::runtime_convTstring(sVar12);
    (*local_90)[1].tab = (interface____itab *)&string___String_type;
    (*local_90)[1].data = pvVar4;
    args_01.len = 2;
    args_01.array = (interface___ *)local_90;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    local_98 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_40.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_40.data)->msg).len = 0x1e;
    (((github_com_pkg_errors_fundamental *)local_40.data)->msg).str = &DAT_01111523;
    ((github_com_pkg_errors_fundamental *)local_40.data)->stack =
         (github_com_pkg_errors_stack *)local_98;
    local_30 = local_48->Errno;
    pcStack_28 = (local_48->Message).str;
    local_20 = (local_48->Message).len;
    aStack_18.Pid = (local_48->Data).Pid;
    local_40.tab = (runtime_itab *)
                   &github.com/pkg/errors::
                    _github_com_pkg_errors_fundamental__implements__error__itab;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar22.~r0.Message.str = pcStack_28;
    mVar22.~r0.Errno = local_30;
    mVar22.~r0.Message.len = local_20;
    mVar22.~r0.Data.Pid = aStack_18.Pid;
    mVar22.~r2 = 0x27c5;
    mVar22.~r1.tab = (error_itab *)local_40.tab;
    mVar22.~r1.data = local_40.data;
    return mVar22;
  }
  sVar12 = (*peVar8->Error)(local_b8);
  substr.len = 0x10;
  substr.str = "context canceled";
  iVar7 = strings::strings_Index(sVar12,substr);
  if (iVar7 < 0) {
    sVar12 = (*peVar8->Error)(local_b8);
    val.len = sVar12.len;
    local_50 = sVar12.str;
    local_88 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_88)[0].tab = (interface____itab *)&string___String_type;
    (*local_88)[0].data = &gostr_adm_pre_report_api_err;
    val.str = local_50;
    pvVar4 = runtime::runtime_convTstring(val);
    (*local_88)[1].tab = (interface____itab *)&string___String_type;
    (*local_88)[1].data = pvVar4;
    pvVar4 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                         ::
                         app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam___Struct_type
                         .Type,&param_3);
    (*local_88)[2].tab =
         (interface____itab *)
         &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam___Struct_type
    ;
    (*local_88)[2].data = pvVar4;
    args_00.len = 3;
    args_00.array = (interface___ *)local_88;
    args_00.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  }
  err.data = local_b8;
  err.tab = (runtime_itab *)peVar8;
  message.len = 0x16;
  message.str = (uint8 *)"adm pre report api err";
  local_40 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
  local_30 = local_48->Errno;
  pcStack_28 = (local_48->Message).str;
  local_20 = (local_48->Message).len;
  aStack_18.Pid = (local_48->Data).Pid;
  (*local_10->F)((context_CancelFunc *)local_40.tab);
  mVar21.~r0.Message.str = pcStack_28;
  mVar21.~r0.Errno = local_30;
  mVar21.~r0.Message.len = local_20;
  mVar21.~r0.Data.Pid = aStack_18.Pid;
  mVar21.~r2 = 0x27c7;
  mVar21.~r1.tab = (error_itab *)local_40.tab;
  mVar21.~r1.data = local_40.data;
  return mVar21;
}

