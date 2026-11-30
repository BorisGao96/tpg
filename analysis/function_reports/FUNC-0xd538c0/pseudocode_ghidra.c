// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResultNotStream.func1  (FUNC-0xd538c0, entry 0xd538c0)


/* WARNING: Removing unreachable block (ram,0x00d53d15) */
/* WARNING: Removing unreachable block (ram,0x00d53bf9) */
/* WARNING: Removing unreachable block (ram,0x00d53b2e) */
/* WARNING: Removing unreachable block (ram,0x00d539e3) */
/* WARNING: Removing unreachable block (ram,0x00d53a96) */
/* WARNING: Removing unreachable block (ram,0x00d53b8d) */
/* WARNING: Removing unreachable block (ram,0x00d53c32) */
/* WARNING: Removing unreachable block (ram,0x00d53e50) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResultNotStream.func1(error ~r0,
   error ~r0)
   Golang function info: {@address 021ca808 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:305
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResultNotStream.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *repo */

error app/internal/web/repository/api_repo/so_model_repo::
      app_internal_web_repository_api_repo_so_model_repo___repo__GetResultNotStream_func1
                (_closure *_context)

{
  _closureF *p_Var1;
  _closureF *p_Var2;
  _closureF *p_Var3;
  runtime_itab *prVar4;
  int iVar5;
  void *pvVar6;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *self;
  undefined8 *puVar7;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar8;
  net_http_Response *pnVar9;
  unsafe_Pointer pvVar10;
  uint oldCap;
  uint newLen;
  internal_abi_Type *piVar11;
  void *pvVar12;
  context_Context parent;
  string sVar13;
  string sVar14;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string s;
  io_Reader r;
  error eVar15;
  error eVar16;
  string format;
  error eVar17;
  string format_00;
  error eVar18;
  error eVar19;
  multireturn_context_Context_context_CancelFunc___ mVar20;
  __byte val;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var21;
  multireturn_net_http_Response___error_ mVar22;
  multireturn___byte_error_ mVar23;
  string s_00;
  string s_01;
  string method;
  __any a;
  __any a_00;
  string sVar24;
  uint8 *local_c8;
  unsafe_Pointer local_c0;
  _closureF *local_b8;
  net_http_Header local_b0;
  net_http_Header local_a8;
  _closureF *local_a0;
  _closureF *local_98;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_90;
  github_com_beego_beego_v2_client_httplib_FilterChain **local_88;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_80;
  string (*local_78) [1];
  string (*local_70) [1];
  char *local_68;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_60;
  _closureF *local_58;
  error local_50;
  internal_abi_Type *local_40;
  void *pvStack_38;
  code *local_30;
  runtime_itab *local_28;
  void *pvStack_20;
  internal_abi_Type *local_18;
  context_CancelFunc *pcStack_10;
  
                    /* Unresolved local var: int timeout@[???]
                       Unresolved local var: []uint8 * &res@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: net/http.Response * resp@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: encoding/json.RawMessage modelParam@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string podIp@[???]
                       Unresolved local var: []uint8 body@[???] */
  piVar11 = (internal_abi_Type *)0x0;
  pvVar12 = (void *)0x0;
  while (&local_c8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  p_Var1 = _context[5].F;
  p_Var2 = _context[6].F;
  p_Var3 = _context[3].F;
  local_98 = _context[2].F;
  local_b8 = _context[4].F;
  local_58 = _context[9].F;
  prVar4 = (runtime_itab *)_context[7].F;
  local_a0 = _context[8].F;
  local_50.data = pvVar12;
  local_50.tab = (error_itab *)piVar11;
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  local_18 = piVar11;
  pcStack_10 = pvVar12;
  mVar20 = context::context_WithTimeout(parent,(int)_context[1].F * 1000000000);
  pcStack_10 = mVar20.~r1;
  sVar14.len = (int)p_Var3;
  sVar14.str = (uint8 *)local_98;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_60 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                       ((context_Context)mVar20.~r0,sVar14,method);
  val.len = (int)p_Var1;
  val.array = (uint8 *)local_b8;
  val.cap = (int)p_Var2;
  runtime::runtime_convTslice(val);
  self = github.com/beego/beego/v2/client/httplib::
         github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                   ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_60);
  pvVar6 = net_http_DefaultTransport.data;
  (self->setting).Transport.tab = net_http_DefaultTransport.tab;
  (self->setting).Transport.data = pvVar6;
  local_a8 = self->req->Header;
  sVar13.len = 0xc;
  sVar13.str = "Content-Type";
  sVar13 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar13);
  local_68 = sVar13.str;
  local_70 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_70)[0].len = 0x10;
  (*local_70)[0].str = "application/json";
  s_00.len = sVar13.len;
  s_00.str = local_68;
  puVar7 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_a8,
                      s_00);
  puVar7[1] = 1;
  puVar7[2] = 1;
  *puVar7 = local_70;
  c.data = local_a0;
  c.tab = prVar4;
  sVar14 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c);
  local_c8 = sVar14.str;
  local_b0 = self->req->Header;
  s.len = 3;
  s.str = "sid";
  sVar13 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_68 = sVar13.str;
  local_78 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_78)[0].len = sVar14.len;
  (*local_78)[0].str = (char *)local_c8;
  s_01.len = sVar13.len;
  s_01.str = local_68;
  puVar7 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_b0,
                      s_01);
  puVar7[1] = 1;
  puVar7[2] = 1;
  *puVar7 = local_78;
  local_90 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_80 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_80->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar8 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar8->Api).len = (int)p_Var3;
  (paVar8->Api).str = (char *)local_98;
  (paVar8->Module).len = 0x13;
  (paVar8->Module).str = &DAT_01102823;
  local_80->R = paVar8;
  local_90 = local_80;
  iVar5 = (self->setting).FilterChains.len;
  newLen = iVar5 + 1;
  oldCap = (self->setting).FilterChains.cap;
  local_88 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (self->setting).FilterChains.array;
  if (oldCap < newLen) {
    _Var21 = runtime::runtime_growslice
                       (local_88,newLen,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var21.cap;
    newLen = _Var21.len;
    local_88 = _Var21.array;
  }
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_88 + (iVar5 << 3 & (int)(iVar5 - oldCap) >> 0x3f)),
             newLen - iVar5,&local_90,1);
  (self->setting).FilterChains.len = newLen;
  (self->setting).FilterChains.cap = oldCap;
  (self->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_88;
  mVar22 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__getResponse
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)self);
  pnVar9 = mVar22.~r0;
  if (mVar22.~r1.tab != (runtime_itab *)0x0) {
    local_50 = (error)mVar22.~r1;
    (*pcStack_10->F)((context_CancelFunc *)pcStack_10->F);
    eVar19.tab = (runtime_itab *)local_50.tab;
    eVar19.data = local_50.data;
    return eVar19;
  }
  local_28 = (pnVar9->Body).tab;
  if (local_28 == (runtime_itab *)0x0) {
    sVar13 = net/http::net_http_StatusText(pnVar9->StatusCode);
    local_40 = piVar11;
    pvStack_38 = pvVar12;
    pvStack_38 = runtime::runtime_convTstring(sVar13);
    local_40 = &string___String_type;
    format_00.len = 0xd;
    format_00.str = "body empty:%s";
    a_00.len = 1;
    a_00.array = (any *)&local_40;
    a_00.cap = 1;
    local_50 = fmt::fmt_Errorf(format_00,a_00);
    (*pcStack_10->F)((context_CancelFunc *)local_50.tab);
    eVar18.tab = (runtime_itab *)local_50.tab;
    eVar18.data = local_50.data;
    return eVar18;
  }
  pvStack_20 = (pnVar9->Body).data;
  if (pnVar9->StatusCode != 200) {
    (*(code *)local_28->fun[0])(pvStack_20);
    sVar13 = net/http::net_http_StatusText(pnVar9->StatusCode);
    local_40 = piVar11;
    pvStack_38 = pvVar12;
    pvStack_38 = runtime::runtime_convTstring(sVar13);
    local_40 = &string___String_type;
    format.len = 0x15;
    format.str = "http code not 200: %s";
    a.len = 1;
    a.array = (any *)&local_40;
    a.cap = 1;
    local_50 = fmt::fmt_Errorf(format,a);
    (*pcStack_10->F)((context_CancelFunc *)local_50.tab);
    eVar17.tab = (runtime_itab *)local_50.tab;
    eVar17.data = local_50.data;
    return eVar17;
  }
  local_30 = app_internal_web_repository_api_repo_so_model_repo___repo__GetResultNotStream_func1_1;
  local_18 = (internal_abi_Type *)&local_30;
  sVar24.len = 0xc;
  sVar24.str = "infer_pod_ip";
  sVar13 = net/textproto::net_textproto_MIMEHeader_Get
                     ((net_textproto_MIMEHeader)pnVar9->Header,sVar24);
  pvVar10 = runtime::runtime_convTstring(sVar13);
  (**(code **)&prVar4[0xb].hash)(local_a0,"infer_pod_ip",0xc,&string___String_type,pvVar10);
  local_c0 = (pnVar9->Body).data;
  r.tab = (io_Reader_itab *)
          runtime::runtime_convI2I
                    (&io::io_Reader___Interface_type,(runtime_itab *)(pnVar9->Body).tab);
  r.data = local_c0;
  mVar23 = io::io_ReadAll(r);
  if (mVar23.~r1.tab == (error_itab *)0x0) {
    *(int *)(local_58 + 8) = mVar23.~r0.len;
    *(int *)(local_58 + 0x10) = mVar23.~r0.cap;
    *(uint8 **)local_58 = mVar23.~r0.array;
    local_50.data = pvVar12;
    local_50.tab = (error_itab *)piVar11;
    (**(code **)local_18)();
    (*pcStack_10->F)((context_CancelFunc *)pcStack_10->F);
    eVar15.tab = (runtime_itab *)local_50.tab;
    eVar15.data = local_50.data;
    return eVar15;
  }
  local_50 = mVar23.~r1;
  (**(code **)local_18)();
  (*pcStack_10->F)((context_CancelFunc *)pcStack_10->F);
  eVar16.tab = (runtime_itab *)local_50.tab;
  eVar16.data = local_50.data;
  return eVar16;
}

