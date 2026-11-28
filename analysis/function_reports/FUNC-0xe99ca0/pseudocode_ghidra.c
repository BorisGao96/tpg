// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetSkillCategoryByRagModeration  (FUNC-0xe99ca0, entry 0xe99ca0)


/* WARNING: Removing unreachable block (ram,0x00e99fb9) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).GetSkillCategoryByRagModeration(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam param, string ~r0)
   Golang function info: {@address 021f5e28 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:585
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).GetSkillCategoryByRagModeration(???, struct? {???,
   ???}) ???
   Golang signature [from_rtti_method]: func (*middleware)
   GetSkillCategoryByRagModeration(core.Context, chat_service.CompletionsParam) string
   Golang method in type {@address 010d6da0 *middleware.middleware} */

string app/internal/router/middleware::
       app_internal_router_middleware___middleware__GetSkillCategoryByRagModeration
                 (app_internal_router_middleware_middleware *self,
                 v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
                 app_internal_web_service_chat_service_CompletionsParam param_3)

{
  uint32 uVar1;
  internal_abi_SliceType *piVar2;
  string *psVar3;
  int iVar4;
  void *self_00;
  Search *pSVar5;
  internal_abi_MapType *piVar6;
  internal_abi_Type *piVar7;
  unsafe_Pointer pvVar8;
  int iVar9;
  int *piVar10;
  runtime_hmap *h;
  error eVar11;
  string a0;
  __byte data;
  multireturn_app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponse_error_int_
  mVar12;
  any v;
  __interface___ args;
  app_internal_router_middleware_middleware *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  undefined1 auStackY_280 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffffe00;
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchParam
  in_stack_fffffffffffffe10;
  string in_stack_fffffffffffffea0;
  undefined1 auStack_14e [54];
  int *local_118;
  interface___ (*local_110) [2];
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponseRecords
  *local_108;
  string *local_100;
  runtime_hiter local_f8;
  string local_98;
  string (*local_88) [1];
  undefined8 local_80;
  undefined8 local_78;
  undefined *local_58;
  undefined8 local_50;
  undefined1 local_48;
  undefined *local_40;
  undefined8 local_38;
  undefined *local_30;
  undefined8 local_28;
  undefined8 local_20;
  undefined1 local_18;
  undefined8 local_10;
  
                    /* Unresolved local var: string query@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/datasets_repo/datasets_entity.SearchParam
                       vectorParams@[???] */
  while (auStack_14e + -0x32 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (param_3.Messages.len == 0) {
    a0 = (string)ZEXT816(0);
  }
  else if (param_3.Messages.array[param_3.Messages.len + -1].Role.len == 4) {
    if (*(sdword *)param_3.Messages.array[param_3.Messages.len + -1].Role.str == 0x72657375) {
      piVar2 = (internal_abi_SliceType *)
               param_3.Messages.array[param_3.Messages.len + -1].Content.tab;
      psVar3 = param_3.Messages.array[param_3.Messages.len + -1].Content.data;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
      if (piVar2 != (internal_abi_SliceType *)0x0) {
        uVar1 = (piVar2->Type).Hash;
        if (uVar1 == 0x778cdb8) {
          if (piVar2 == (internal_abi_SliceType *)&string___String_type) {
            a0 = *psVar3;
            goto LAB_00e99da0;
          }
        }
        else if ((uVar1 == 0xd99de76) && (piVar2 == &__interface______Slice_type)) {
          piVar10 = (int *)psVar3->str;
          iVar4 = psVar3->len;
          a0 = (string)ZEXT816(0);
          for (iVar9 = 0; iVar9 < iVar4; iVar9 = iVar9 + 1) {
            piVar6 = (internal_abi_MapType *)*piVar10;
            if (piVar6 != (internal_abi_MapType *)0x0) {
              uVar1 = (piVar6->Type).Hash;
              h = (runtime_hmap *)piVar10[1];
              local_118 = piVar10;
              if (uVar1 == 0x778cdb8) {
                if (piVar6 == (internal_abi_MapType *)&string___String_type) {
                  a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)h);
                  piVar10 = local_118;
                }
              }
              else if ((uVar1 == 0x38a195a4) && (piVar6 == &map_string_interface______Map_type)) {
                runtime::runtime_duffzero_0047438b(&local_118);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,h,&local_f8);
                while (local_f8.key != (unsafe_Pointer)0x0) {
                  piVar7 = *(internal_abi_Type **)local_f8.elem;
                  if (((piVar7 != (internal_abi_Type *)0x0) && (piVar7->Hash == 0x778cdb8)) &&
                     (piVar7 == &string___String_type)) {
                    a0 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,a0,**(string **)((int)local_f8.elem + 8));
                  }
                  runtime::runtime_mapiternext(&local_f8);
                }
                piVar10 = local_118;
              }
            }
            piVar10 = piVar10 + 2;
          }
          goto LAB_00e99da0;
        }
      }
      a0 = (string)ZEXT816(0);
    }
    else {
      a0 = (string)ZEXT816(0);
    }
  }
  else {
    a0 = (string)ZEXT816(0);
  }
LAB_00e99da0:
  if (a0.len == 0) {
    return (string)ZEXT816(0);
  }
  runtime::runtime_duffzero_00474379(&local_f8.overflow);
  local_98 = a0;
  local_88 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_88)[0].len = 0x24;
  (*local_88)[0].str = &DAT_01119a6c;
  local_80 = 1;
  local_78 = 1;
  local_58 = &DAT_010faf65;
  local_50 = 0xd;
  local_48 = 1;
  local_40 = &DAT_010f2536;
  local_38 = 6;
  local_30 = &DAT_010ff5bb;
  local_28 = 0x11;
  local_20 = 1;
  local_18 = 1;
  local_10 = 0x3fee666666666666;
  self_00 = (self->datasets).data;
  pSVar5 = ((self->datasets).tab)->Search;
  runtime::runtime_duffcopy_004746c2(auStackY_280 + 0x80,&local_98);
  mVar12 = (*pSVar5)(self_00,in_stack_fffffffffffffe00,in_stack_fffffffffffffe10,
                     in_stack_fffffffffffffea0);
  local_108 = mVar12.~r0.Records.array;
  if (mVar12.~r0.Records.len == 0) {
    return (string)ZEXT816(0);
  }
                    /* Unresolved local var: struct_{_Category_string_"json:\"类别\""_} *
                       &rstMap@[???]
                       Unresolved local var: error err@[???] */
  local_100 = &runtime::runtime_newobject
                         (&struct___Category_string__json___类别________Struct_type.Type)->
               Category;
  local_100->str = (char *)0x0;
  data = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(local_108->Segment).Answer);
  v.data = local_100;
  v.tab = (interface____itab *)&_struct___Category_string__json___类别________Pointer_type;
  eVar11 = encoding/json::encoding_json_Unmarshal(data,v);
  if (eVar11.tab == (error_itab *)0x0) {
    return *local_100;
  }
  local_110 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_110)[0].tab = (interface____itab *)&string___String_type;
  (*local_110)[0].data = &gostr_unmarshal_skill_category_rag_mod;
  pvVar8 = runtime::runtime_convTstring((local_108->Segment).Answer);
  (*local_110)[1].tab = (interface____itab *)&string___String_type;
  (*local_110)[1].data = pvVar8;
  args.len = 2;
  args.array = (interface___ *)local_110;
  args.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
  return (string)ZEXT816(0);
}

