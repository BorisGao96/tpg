// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).setStreamParams  (FUNC-0xdf8d40, entry 0xdf8d40)


/* WARNING: Removing unreachable block (ram,0x00df8f69) */
/* WARNING: Removing unreachable block (ram,0x00df8f13) */
/* WARNING: Removing unreachable block (ram,0x00df8fc0) */
/* WARNING: Removing unreachable block (ram,0x00df8e80) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).setStreamParams(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string streamId, string ~r0, error
   ~r1, int ~r2)
   Golang function info: {@address 021e8848 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:633
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).setStreamParams(8, struct? {8, 8}, struct? {8,
   8}) ???
   Golang signature [from_rtti_method]: func (*service) setStreamParams(core.Context, string)
   (string, error, int)
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_string_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__setStreamParams
          (app_internal_web_service_chat_service_service *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  undefined1 auVar1 [24];
  uint32 uVar2;
  net_http_Request *pnVar3;
  interface___ (*paiVar4) [2];
  unsafe_Pointer pvVar5;
  string (*pasVar6) [1];
  undefined8 *puVar7;
  undefined1 *puVar8;
  runtime_mapextra *prVar9;
  error err;
  string sVar10;
  error eVar11;
  multireturn_string_error_int_ mVar12;
  multireturn_string_error_int_ mVar13;
  string message;
  __interface___ args;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  undefined1 local_188 [12];
  uint32 uStack_17c;
  undefined1 *local_178;
  runtime_mapextra *prStack_170;
  undefined1 *local_168;
  runtime_mapextra *prStack_160;
  undefined1 local_158 [336];
  
                    /* Unresolved local var: net/url.Values params@[???]
                       Unresolved local var: error err@[???] */
  puVar8 = (undefined1 *)0x0;
  prVar9 = (runtime_mapextra *)0x0;
  while (&local_178 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  pnVar3 = (*(param_2.tab)->Request)(param_2.data);
  sVar10 = pnVar3->URL->RawQuery;
                    /* Unresolved local var: net/url.Values m@[???]
                       Unresolved local var: error err@[???] */
  local_188._0_8_ = puVar8;
  unique0x100003c6 = prVar9;
  local_178 = puVar8;
  prStack_170 = prVar9;
  local_168 = puVar8;
  prStack_160 = prVar9;
  runtime::runtime_duffzero_00474334(local_188);
  local_178 = local_158;
  uVar2 = runtime::runtime_fastrand();
  uStack_17c = uVar2;
  err = net/url::net_url_parseQuery((net_url_Values)local_188,sVar10);
  if (err.tab == (error_itab *)0x0) {
    pasVar6 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*pasVar6)[0].len = param_3.len;
    (*pasVar6)[0].str = param_3.str;
    sVar10.len = 6;
    sVar10.str = "stream";
    puVar7 = runtime::runtime_mapassign_faststr
                       (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_188,sVar10);
    puVar7[1] = 1;
    puVar7[2] = 1;
    *puVar7 = pasVar6;
    pnVar3 = (*(param_2.tab)->Request)(param_2.data);
    sVar10 = net/url::net_url_Values_Encode((net_url_Values)local_188);
    pnVar3->URL->RawQuery = sVar10;
    auVar1 = ZEXT824(0);
    mVar13.~r1.data = (unsafe_Pointer)0x0;
    mVar13.~r2 = 0;
    mVar13.~r0.str = (char *)auVar1._0_8_;
    mVar13.~r0.len = auVar1._8_8_;
    mVar13.~r1.tab = (error_itab *)auVar1._16_8_;
    return mVar13;
  }
  sVar10 = (*(err.tab)->Error)(err.data);
  paiVar4 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*paiVar4)[0].tab = (interface____itab *)&string___String_type;
  (*paiVar4)[0].data = &gostr_completion_parse_query_error_;
  pvVar5 = runtime::runtime_convTstring(sVar10);
  (*paiVar4)[1].tab = (interface____itab *)&string___String_type;
  (*paiVar4)[1].data = pvVar5;
  args.len = 2;
  args.array = (interface___ *)paiVar4;
  args.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
  message.len = 0x1c;
  message.str = (uint8 *)"completion parse query error";
  eVar11 = github.com/pkg/errors::github_com_pkg_errors_Wrap((error)err,message);
  mVar12.~r1.tab = (error_itab *)eVar11.tab;
  mVar12.~r0.str = (char *)0x0;
  mVar12.~r0.len = 0;
  mVar12.~r2 = 0x277f;
  mVar12.~r1.data = eVar11.data;
  return mVar12;
}

