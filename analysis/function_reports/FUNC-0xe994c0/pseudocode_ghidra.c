// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetIntentResultByRagModeration  (FUNC-0xe994c0, entry 0xe994c0)


/* WARNING: Removing unreachable block (ram,0x00e998f9) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).GetIntentResultByRagModeration(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam param, []string datasetIds, []string
   docIds, string ~r0)
   Golang function info: {@address 021f5dd8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:530
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).GetIntentResultByRagModeration(???, struct? {???,
   ???}) ???
   Golang signature [from_rtti_method]: func (*middleware)
   GetIntentResultByRagModeration(core.Context, chat_service.CompletionsParam, []string, []string)
   string
   Golang method in type {@address 010d6da0 *middleware.middleware} */

string app/internal/router/middleware::
       app_internal_router_middleware___middleware__GetIntentResultByRagModeration
                 (app_internal_router_middleware_middleware *self,
                 v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
                 app_internal_web_service_chat_service_CompletionsParam param_3,__string param_4,
                 __string param_5)

{
  uint32 uVar1;
  internal_abi_SliceType *piVar2;
  string *psVar3;
  void *self_00;
  Search *pSVar4;
  internal_abi_MapType *piVar5;
  runtime_hmap *h;
  internal_abi_Type *piVar6;
  char cVar7;
  unsafe_Pointer pvVar8;
  int iVar9;
  string *psVar10;
  char *pcVar11;
  int *piVar12;
  int iVar13;
  error eVar14;
  string sVar15;
  string sVar16;
  string sVar17;
  __byte data;
  __string _Var18;
  multireturn_app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponse_error_int_
  mVar19;
  any v;
  string sep;
  __interface___ args;
  multireturn_float64_error_ mVar20;
  app_internal_router_middleware_middleware *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  __string param_4_spill;
  __string param_5_spill;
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
  struct___Intent_string__json___意图识别_____ *local_100;
  runtime_hiter local_f8;
  char *local_98;
  int local_90;
  string *local_88;
  int local_80;
  int local_78;
  string *local_70;
  int local_68;
  int local_60;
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
  psVar10 = param_4.array;
  while (auStack_14e + -0x32 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (param_3.Messages.len == 0) {
    sVar17 = (string)ZEXT816(0);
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
            sVar17 = *psVar3;
            goto LAB_00e99620;
          }
        }
        else if ((uVar1 == 0xd99de76) && (piVar2 == &__interface______Slice_type)) {
          piVar12 = (int *)psVar3->str;
          iVar9 = psVar3->len;
          sVar17 = (string)ZEXT816(0);
          for (iVar13 = 0; iVar13 < iVar9; iVar13 = iVar13 + 1) {
            piVar5 = (internal_abi_MapType *)*piVar12;
            if (piVar5 == (internal_abi_MapType *)0x0) {
LAB_00e99ada:
            }
            else {
              uVar1 = (piVar5->Type).Hash;
              h = (runtime_hmap *)piVar12[1];
              local_118 = piVar12;
              if (uVar1 == 0x778cdb8) {
                if (piVar5 != (internal_abi_MapType *)&string___String_type) goto LAB_00e99ada;
                sVar17 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,sVar17,*(string *)h);
                piVar12 = local_118;
              }
              else {
                if ((uVar1 != 0x38a195a4) || (piVar5 != &map_string_interface______Map_type))
                goto LAB_00e99ada;
                runtime::runtime_duffzero_0047438b(&local_118);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,h,&local_f8);
                while (local_f8.key != (unsafe_Pointer)0x0) {
                  piVar6 = *(internal_abi_Type **)local_f8.elem;
                  if (((piVar6 != (internal_abi_Type *)0x0) && (piVar6->Hash == 0x778cdb8)) &&
                     (piVar6 == &string___String_type)) {
                    sVar17 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,sVar17,
                                        **(string **)((int)local_f8.elem + 8));
                  }
                  runtime::runtime_mapiternext(&local_f8);
                }
                piVar12 = local_118;
              }
            }
            piVar12 = piVar12 + 2;
          }
          goto LAB_00e99620;
        }
      }
      sVar17 = (string)ZEXT816(0);
    }
    else {
      sVar17 = (string)ZEXT816(0);
    }
  }
  else {
    sVar17 = (string)ZEXT816(0);
  }
LAB_00e99620:
  pcVar11 = sVar17.str;
  if (sVar17.len == 0) {
    return (string)ZEXT816(0);
  }
  runtime::runtime_duffzero_00474379(&local_f8.overflow);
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
  pSVar4 = ((self->datasets).tab)->Search;
  local_98 = pcVar11;
  local_90 = sVar17.len;
  local_88 = psVar10;
  local_80 = param_4.len;
  local_78 = param_4.cap;
  local_70 = param_5.array;
  local_68 = param_5.len;
  local_60 = param_5.cap;
  runtime::runtime_duffcopy_004746c2(auStackY_280 + 0x80,&local_98);
  mVar19 = (*pSVar4)(self_00,in_stack_fffffffffffffe00,in_stack_fffffffffffffe10,
                     in_stack_fffffffffffffea0);
  local_108 = mVar19.~r0.Records.array;
  if (mVar19.~r0.Records.len != 0) {
                    /* Unresolved local var: struct_{_Intent_string_"json:\"意图识别\""_} *
                       &rstMap@[???]
                       Unresolved local var: error err@[???] */
    local_100 = runtime::runtime_newobject
                          (&struct___Intent_string__json___意图识别________Struct_type.Type);
    (local_100->Intent).str = (char *)0x0;
    data = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(local_108->Segment).Answer);
    v.data = local_100;
    v.tab = (interface____itab *)&_struct___Intent_string__json___意图识别________Pointer_type;
    eVar14 = encoding/json::encoding_json_Unmarshal(data,v);
    if (eVar14.tab != (error_itab *)0x0) {
      local_110 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_110)[0].tab = (interface____itab *)&string___String_type;
      (*local_110)[0].data = &gostr_unmarshal_intent_rag_moderation_m;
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
    iVar9 = (local_100->Intent).len;
    if (iVar9 != 0) {
      pcVar11 = (local_100->Intent).str;
      cVar7 = runtime::runtime_memequal(pcVar11 + iVar9 + -1,"}",1);
      if (cVar7 != '\0') {
        iVar9 = iVar9 + -1;
                    /* Unresolved local var: []string valArr@[???]
                       Unresolved local var: string val@[???] */
      }
      sVar17.len = iVar9;
      sVar17.str = pcVar11;
      sep.len = 4;
      sep.str = "RAG:";
      _Var18 = strings::strings_genSplit(sVar17,sep,0,-1);
      if (_Var18.len == 2) {
                    /* Unresolved local var: float64 valFloat@[???]
                       Unresolved local var: error err@[???] */
        mVar20 = strconv::strconv_ParseFloat(_Var18.array[1],0x40);
        if (mVar20.~r1.tab == (error_itab *)0x0) {
          if ((double)mVar20.~r0 < 0.5) {
            sVar16.len = 3;
            sVar16.str = "llm";
            return sVar16;
          }
          sVar15.len = 6;
          sVar15.str = "search";
          return sVar15;
        }
      }
    }
  }
  return (string)ZEXT816(0);
}

