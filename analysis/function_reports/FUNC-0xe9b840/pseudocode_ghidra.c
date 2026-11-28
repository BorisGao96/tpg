// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetIntentResultNew.func1  (FUNC-0xe9b840, entry 0xe9b840)


/* WARNING: Removing unreachable block (ram,0x00e9b973) */
/* WARNING: Removing unreachable block (ram,0x00e9b944) */
/* WARNING: Removing unreachable block (ram,0x00e9b9a6) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).GetIntentResultNew.func1(void)
   Golang function info: {@address 021f5ec8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:717
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).GetIntentResultNew.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__GetIntentResultNew_func1
               (struct___F_uintptr__X0_string__X1_string__X2___string__X3__middleware_middleware__X4_core_Context__
                *_context)

{
  runtime__type *prVar1;
  AbortWithError *pAVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar3;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar4;
  string sVar5;
  time_Time self;
  time_Time self_00;
  multireturn_app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertResponse_error_int_
  mVar6;
  string sVar7;
  int in_stack_ffffffffffffff50;
  string in_stack_ffffffffffffff58;
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertParam
  in_stack_ffffffffffffff68;
  string in_stack_ffffffffffffff80;
  AbortWithStatusJSON *local_48;
  char *local_40;
  app_internal_router_middleware_middleware *local_38;
  runtime_interfacetype *local_30;
  undefined *local_28;
  unsafe_Pointer local_20;
  AbortWithStatus *local_18;
  undefined **local_10;
  
                    /* Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: string history@[???]
                       Unresolved local var: string val@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var: string datasetId@[???]
                       Unresolved local var: string documentId@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/datasets_repo/datasets_entity.BatchInsertParam
                       vectorParams@[???] */
  while (&local_48 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  prVar1 = (runtime__type *)(_context->X0).len;
  local_30 = (runtime_interfacetype *)(_context->X0).str;
  local_40 = (_context->X1).str;
  pAVar2 = (AbortWithError *)(_context->X1).len;
  local_38 = _context->X3;
  local_20 = (_context->X4).data;
  local_28 = &DAT_01119ab4;
  if (1 < (_context->X2).len) {
    local_28 = &DAT_01119ad8;
  }
  local_10 = &PTR_app_internal_router_middleware___middleware__GetIntentResultNew_func1_1_019bfc68;
  self = time::time_Now();
  self_00 = time::time_Time_Add((time_Time)self,0x9356907420000);
  sVar7.len = 0x13;
  sVar7.str = "2006-01-02T15:04:05";
  sVar5 = time::time_Time_Format(self_00,sVar7);
  local_48 = (AbortWithStatusJSON *)sVar5.len;
  local_18 = (AbortWithStatus *)sVar5.str;
  pvVar4 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)
           runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
                       _1_app_internal_web_repository_api_repo_datasets_repo_datasets_entity_BatchInsertParamSegments___Array_type
                       .Type);
  pvVar4->_type = prVar1;
  pvVar4->inter = local_30;
  pvVar4->AbortWithError = pAVar2;
  *(char **)&pvVar4->hash = local_40;
  pvVar4->AbortWithStatusJSON = local_48;
  pvVar4->AbortWithStatus = local_18;
  vVar3.data = &DAT_00000001;
  vVar3.tab = pvVar4;
  sVar5.len = in_stack_ffffffffffffff50;
  sVar5.str = &DAT_00000001;
  mVar6 = (*((local_38->datasets).tab)->BatchInsert)
                    ((local_38->datasets).data,vVar3,sVar5,in_stack_ffffffffffffff58,
                     in_stack_ffffffffffffff68,in_stack_ffffffffffffff80);
  app_internal_router_middleware___middleware__GetIntentResultNew_func1_1(mVar6.~r0.Segments.array);
  return;
}

