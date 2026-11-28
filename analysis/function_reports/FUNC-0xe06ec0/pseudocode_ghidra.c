// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).streamServerRun  (FUNC-0xe06ec0, entry 0xe06ec0)


/* WARNING: Removing unreachable block (ram,0x00e06f77) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).streamServerRun(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c)
   Golang function info: {@address 021e9010 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:1708
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).streamServerRun(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*service) streamServerRun(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__streamServerRun
               (app_internal_web_service_chat_service_service *self)

{
  app_pkg_r3labs_sse_Server *self_00;
  runtime_hmap *h;
  string (*pasVar1) [1];
  undefined8 *puVar2;
  net_http_Request *pnVar3;
  net_http_ResponseWriter_itab *pnVar4;
  undefined8 in_RCX;
  int in_RBX;
  undefined1 auVar5 [16];
  string sVar6;
  net_http_ResponseWriter nVar7;
  undefined1 uStack0000000000000000;
  app_internal_web_service_chat_service_service *self_spill;
  int iStack0000000000000010;
  undefined8 uStack0000000000000018;
  
  uStack0000000000000018 = in_RCX;
  iStack0000000000000010 = in_RBX;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  auVar5 = (**(code **)(iStack0000000000000010 + 0x168))(uStack0000000000000018);
  h = (runtime_hmap *)(**(code **)(auVar5._0_8_ + 0x28))(auVar5._8_8_);
  sVar6.len = 0x11;
  sVar6.str = &DAT_010ffc2c;
  sVar6 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar6);
  pasVar1 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*pasVar1)[0].len = 2;
  (*pasVar1)[0].str = "no";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,h,sVar6);
  puVar2[1] = 1;
  puVar2[2] = 1;
  *puVar2 = pasVar1;
  auVar5 = (**(code **)(iStack0000000000000010 + 0x168))(uStack0000000000000018);
  pnVar3 = (net_http_Request *)(**(code **)(iStack0000000000000010 + 0x140))(uStack0000000000000018)
  ;
  self_00 = self->es;
  pnVar4 = (net_http_ResponseWriter_itab *)
           runtime::runtime_convI2I
                     (&net/http::net_http_ResponseWriter___Interface_type,auVar5._0_8_);
  nVar7.data = auVar5._8_8_;
  nVar7.tab = pnVar4;
  app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__ServeHTTP(self_00,nVar7,pnVar3);
  return;
}

