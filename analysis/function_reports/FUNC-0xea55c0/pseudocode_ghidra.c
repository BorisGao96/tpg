// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router::app/internal/router.setWebRouter  (FUNC-0xea55c0, entry 0xea55c0)


/* WARNING: Removing unreachable block (ram,0x00ea5780) */
/* WARNING: Removing unreachable block (ram,0x00ea5660) */
/* WARNING: Removing unreachable block (ram,0x00ea5635) */
/* WARNING: Removing unreachable block (ram,0x00ea5690) */
/* WARNING: Removing unreachable block (ram,0x00ea582c) */
/* DWARF original prototype: void app/internal/router.setWebRouter(app/internal/router.resource * r)
   Golang function info: {@address 021f6ed8 "Flags: []"}
   Golang source: /go/src/app/internal/router/router_web.go:7
   Golang stacktrace signature: func app/internal/router.setWebRouter(8) ??? */

void app/internal/router::app_internal_router_setWebRouter(app_internal_router_resource *r)

{
  void *pvVar1;
  app_internal_pkg_cache_Repo_itab *paVar2;
  go_uber_org_zap_Logger *pgVar3;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *pvVar4;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *pvVar5;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *pvVar6;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *pvVar7;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *pvVar8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *(*papvVar9) [5];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *(*papvVar10) [1];
  undefined1 auVar11 [16];
  app_internal_router_resource *r_spill;
  app_internal_web_controller_chat_handler_handler *local_20;
  app_internal_web_service_chat_service_Service local_18;
  
                    /* Unresolved local var: app/internal/web/controller/chat_handler.Handler
                       chatHandler@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.RouterGroup
                       chatApi@[???] */
  while (&local_20 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  pvVar1 = (r->cache).data;
  paVar2 = (app_internal_pkg_cache_Repo_itab *)(r->cache).tab;
  pgVar3 = (go_uber_org_zap_Logger *)r->logger;
  local_18 = app/internal/web/service/chat_service::app_internal_web_service_chat_service_New
                       (r->cache,r->es);
  local_20 = runtime::runtime_newobject
                       (&app/internal/web/controller/chat_handler::
                         app_internal_web_controller_chat_handler_handler___Struct_type.Type);
  local_20->logger = pgVar3;
  (local_20->cache).tab = paVar2;
  (local_20->cache).data = pvVar1;
  (local_20->chatService).tab = (app_internal_web_service_chat_service_Service_itab *)local_18.tab;
  (local_20->chatService).data = local_18.data;
  pvVar4 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *)
           (**(code **)&(r->middles).tab[7].hash)((r->middles).data);
  pvVar5 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *)
           (**(code **)&(r->middles).tab[0x13].hash)((r->middles).data);
  pvVar6 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *)
           (*(code *)(r->middles).tab[1].inter)((r->middles).data);
  pvVar7 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *)
           (*(code *)(r->middles).tab[8]._type)((r->middles).data);
  pvVar8 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *)
           (*(code *)(r->middles).tab[8].fun[0])((r->middles).data);
  papvVar9 = runtime::runtime_newobject
                       (&v.src.corp.qihoo.net/soweb/go-lego/gin-core::
                         _5_v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc___Array_type.
                         Type);
  (*papvVar9)[0] = pvVar4;
  (*papvVar9)[1] = pvVar5;
  (*papvVar9)[2] = pvVar6;
  (*papvVar9)[3] = pvVar7;
  (*papvVar9)[4] = pvVar8;
  auVar11 = (*(code *)((r->mux).tab)->fun[0])((r->mux).data,"v1",2,papvVar9,5,5);
  pvVar4 = app/internal/web/controller/chat_handler::
           app_internal_web_controller_chat_handler___handler__Completions(local_20);
  papvVar10 = runtime::runtime_newobject
                        (&v.src.corp.qihoo.net/soweb/go-lego/gin-core::
                          _1_v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc___Array_type.
                          Type);
  (*papvVar10)[0] = pvVar4;
  (**(code **)(auVar11._0_8_ + 0x50))(auVar11._8_8_,"/chat/completions",0x11,papvVar10,1,1);
  return;
}

