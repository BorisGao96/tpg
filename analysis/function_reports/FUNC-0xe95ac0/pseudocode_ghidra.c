// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByWebSearch.func4  (FUNC-0xe95ac0, entry 0xe95ac0)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).updateParamByWebSearch.func4(void)
   Golang function info: {@address 021f5ac0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:191
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).updateParamByWebSearch.func4() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__updateParamByWebSearch_func4
               (struct___F_uintptr__X0__chat_service_CompletionsParam__X1__middleware_middleware__X2_core_Context__X3__int__X4_chan_bool__
                *_context)

{
  char cVar1;
  uint32 uVar2;
  int iVar3;
  int extraout_RAX;
  undefined8 *puVar4;
  int *piVar5;
  void *self;
  bool bVar6;
  unsafe_Pointer pvVar7;
  runtime_mapextra *prVar8;
  string substr;
  string ky;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar9;
  undefined1 auStackY_a50 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffff630;
  string in_stack_fffffffffffff640;
  undefined1 local_950 [391];
  undefined1 local_7c9;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_7c8;
  runtime_hmap *local_7c0;
  app_internal_router_middleware_middleware *local_7b8;
  chan_bool local_7b0;
  unsafe_Pointer local_7a8;
  int *local_7a0;
  app_internal_web_service_chat_service_CompletionsParam *local_798;
  undefined1 local_790 [12];
  uint32 uStack_784;
  undefined1 *local_780;
  runtime_mapextra *prStack_778;
  unsafe_Pointer local_770;
  runtime_mapextra *prStack_768;
  undefined1 local_760 [208];
  undefined1 local_690 [224];
  int local_5b0;
  undefined1 local_550 [320];
  undefined1 local_410 [152];
  runtime_hmap *local_378;
  undefined1 local_210 [512];
  undefined **local_10;
  
  pvVar7 = (unsafe_Pointer)0x0;
  prVar8 = (runtime_mapextra *)0x0;
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &param@[???]
                       Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: int * &rstLen@[???]
                       Unresolved local var: chan_bool chConfig@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???] */
  while (local_950 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_798 = _context->X0;
  local_7b8 = _context->X1;
  local_7c8 = (_context->X2).tab;
  local_7a8 = (_context->X2).data;
  local_7a0 = _context->X3;
  local_7b0 = _context->X4;
  local_10 = &
             PTR_app_internal_router_middleware___middleware__updateParamByWebSearch_func4_1_019bfcb0
  ;
  local_7c9 = 1;
  if (((local_798->Model).len < 6) ||
     (cVar1 = runtime::runtime_memequal((local_798->Model).str,"360GPT",6), cVar1 == '\0')) {
    substr.len = 6;
    substr.str = "360gpt";
    iVar3 = strings::strings_Index(local_798->Model,substr);
    bVar6 = -1 < iVar3;
  }
  else {
    bVar6 = true;
  }
  if (bVar6) {
                    /* Unresolved local var: string realModel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???] */
    vVar9.data = local_7a8;
    vVar9.tab = local_7c8;
    app_internal_router_middleware___middleware__getModelRedirect(local_7b8,vVar9,local_798->Model);
    runtime::runtime_duffzero_0047433d(local_550);
    (*((local_7b8->admManageApi).tab)->GetModelConfig)
              ((local_7b8->admManageApi).data,local_7c8,in_stack_fffffffffffff630,
               in_stack_fffffffffffff640);
    runtime::runtime_duffcopy_00474628(local_550,auStackY_a50 + 0x80);
    runtime::runtime_duffcopy_00474628(local_690,local_550);
    if (0 < local_5b0) {
      *local_7a0 = local_5b0 / 2;
    }
  }
  else {
                    /* Unresolved local var: map[string]int modelPromptTokensMap@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
    local_790._0_8_ = pvVar7;
    unique0x10000379 = prVar8;
    local_780 = pvVar7;
    prStack_778 = prVar8;
    local_770 = pvVar7;
    prStack_768 = prVar8;
    runtime::runtime_duffzero_00474362(local_790);
    local_780 = local_760;
    uVar2 = runtime::runtime_fastrand();
    uStack_784 = uVar2;
    runtime::runtime_duffzero_004742f8(local_210);
    app/internal/pkg/config::app_internal_pkg_config_GetCnf();
    runtime::runtime_duffcopy_00474580(local_210,auStackY_a50 + 0x80);
    runtime::runtime_duffcopy_00474580(local_410,local_210);
    if (extraout_RAX == 0) {
      ky.len = 0xd;
      ky.str = "prompt_tokens";
                    /* Unresolved local var: map[string]map[string]int openaiModelConfig@[???] */
      puVar4 = runtime::runtime_mapaccess1_faststr
                         (&map_string_map_string_int___Map_type,local_378,ky);
      local_7c0 = (runtime_hmap *)*puVar4;
    }
    else {
      local_7c0 = (runtime_hmap *)local_790;
    }
    piVar5 = runtime::runtime_mapaccess1_faststr
                       (&map_string_int___Map_type,local_7c0,local_798->Model);
    if (0 < *piVar5) {
      piVar5 = runtime::runtime_mapaccess1_faststr
                         (&map_string_int___Map_type,local_7c0,local_798->Model);
      *local_7a0 = *piVar5 / 2;
    }
  }
  runtime::runtime_chansend1(local_7b0,&runtime_gcbits__);
  local_7c9 = 0;
  app_internal_router_middleware___middleware__updateParamByWebSearch_func4_1(self);
  return;
}

