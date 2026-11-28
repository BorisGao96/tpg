// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func1  (FUNC-0xe1cf60, entry 0xe1cf60)


/* WARNING: Removing unreachable block (ram,0x00e1d40b) */
/* WARNING: Removing unreachable block (ram,0x00e1d2a3) */
/* WARNING: Removing unreachable block (ram,0x00e1d089) */
/* WARNING: Removing unreachable block (ram,0x00e1d04d) */
/* WARNING: Removing unreachable block (ram,0x00e1d114) */
/* WARNING: Removing unreachable block (ram,0x00e1d320) */
/* WARNING: Removing unreachable block (ram,0x00e1d4cd) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func1(string val)
   Golang function info: {@address 021e9640 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:3621
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func1(struct? {8, 8})
   ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__getCompletionTraceLogData_func1
               (struct___F_uintptr__X0__chat_service_service__X1_core_Context__X2__string__X3__string__X4__error__
                *_context)

{
  uint32 uVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar2;
  internal_abi_SliceType *piVar3;
  string *psVar4;
  internal_abi_MapType *piVar5;
  runtime_hmap *h;
  internal_abi_Type *piVar6;
  bool bVar7;
  char *in_RAX;
  undefined7 extraout_var;
  undefined8 *puVar8;
  net_http_Request *pnVar9;
  error_itab *self;
  unsafe_Pointer pvVar10;
  error_itab *extraout_RAX;
  int iVar11;
  int iVar12;
  uint8 *puVar13;
  int iVar14;
  int in_RBX;
  int *piVar15;
  string sVar16;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  string s;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  any v;
  error eVar17;
  string sVar18;
  string val;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  string a0;
  string sVar19;
  __byte data;
  multireturn___byte_error_ mVar20;
  any v_00;
  string s_00;
  string s_01;
  string substr;
  string a0_00;
  __interface___ args;
  char *pcStack0000000000000008;
  int iStack0000000000000010;
  context_Context in_stack_fffffffffffffe90;
  string in_stack_fffffffffffffea0;
  string in_stack_fffffffffffffeb0;
  string in_stack_fffffffffffffec0;
  int local_f0;
  int local_e8;
  uintptr *local_e0;
  uint8 *local_d8;
  uint8 *local_d0;
  runtime_hmap *local_c8;
  app_internal_web_service_chat_service_service *local_c0;
  uint8 *local_b8;
  unsafe_Pointer local_b0;
  int *local_a8;
  interface___ (*local_a0) [2];
  uint8 *local_98;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_90;
  string *local_88;
  string *local_80;
  error *local_78;
  runtime_hiter local_70;
  undefined **local_10;
  
  pcStack0000000000000008 = in_RAX;
  iStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/web/service/chat_service.service * s@[???]
                       Unresolved local var: string * &labelType@[???]
                       Unresolved local var: string * &sendGroup@[???]
                       Unresolved local var: error * &err@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var: uint8 * ~R0.data@[???]
                       Unresolved local var: uintptr ~R0.itab@[???] */
  while (&local_f0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_c0 = _context->X0;
  pvVar2 = (_context->X1).tab;
  local_b0 = (_context->X1).data;
  local_78 = _context->X4;
  local_88 = _context->X3;
  local_80 = _context->X2;
  local_10 = &
             PTR_app_internal_web_service_chat_service___service__getCompletionTraceLogData_func1_1_019c0a30
  ;
  sVar16.len = 9;
  sVar16.str = (uint8 *)"reply_rst";
  app_internal_web_service_chat_service_getTraceFieldData
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)_context->X1,sVar16);
  bVar7 = app_internal_web_service_chat_service___service__isNeedSafeReview(local_c0);
  self = (error_itab *)CONCAT71(extraout_var,bVar7);
  if (!bVar7) goto LAB_00e1d247;
                    /* Unresolved local var: map[string]string safeReviewContent@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       * &tmpMsg@[???]
                       Unresolved local var: string tmpContent@[???]
                       Unresolved local var: []uint8 safeReviewContentJson@[???] */
  local_80->len = 0xf;
  local_80->str = &DAT_010fd365;
  local_88->len = iStack0000000000000010;
  local_88->str = pcStack0000000000000008;
  local_c8 = (runtime_hmap *)runtime::runtime_makemap_small();
  c.data = local_b0;
  c.tab = (runtime_itab *)pvVar2;
  sVar16 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c);
  local_e8 = sVar16.len;
  local_98 = sVar16.str;
  sVar18.len = 10;
  sVar18.str = "request_id";
  puVar8 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,local_c8,sVar18);
  puVar8[1] = local_e8;
  *puVar8 = local_98;
  c_00.data = local_b0;
  c_00.tab = (runtime_itab *)pvVar2;
  sVar16 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageString(c_00);
  local_d8 = sVar16.str;
  local_90 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Slice_type
                         .Type);
  local_90->array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
       &runtime_zerobase;
  c_01.data = local_b0;
  c_01.tab = (runtime_itab *)pvVar2;
  s = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageString(c_01);
  data = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)s);
  v_00.data = local_90;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              ___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Pointer_type
  ;
  encoding/json::encoding_json_Unmarshal(data,v_00);
  iVar14 = local_90->len;
  if (iVar14 == 0) {
    a0.len = sVar16.len;
    a0.str = (char *)local_d8;
    goto LAB_00e1d25a;
  }
  piVar3 = (internal_abi_SliceType *)local_90->array[iVar14 + -1].Content.tab;
  psVar4 = local_90->array[iVar14 + -1].Content.data;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e1d227:
    a0 = (string)ZEXT816(0);
  }
  else {
    uVar1 = (piVar3->Type).Hash;
    if (uVar1 == 0x778cdb8) {
      if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e1d227;
      a0 = *psVar4;
    }
    else {
      if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e1d227;
      piVar15 = (int *)psVar4->str;
      iVar14 = psVar4->len;
      iVar11 = 0;
      a0 = (string)ZEXT816(0);
      local_e8 = iVar14;
      while( true ) {
        iVar12 = a0.len;
        if (iVar14 <= iVar11) break;
        piVar5 = (internal_abi_MapType *)*piVar15;
        if (piVar5 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar5->Type).Hash;
          h = (runtime_hmap *)piVar15[1];
          local_f0 = iVar11;
          local_a8 = piVar15;
          if (uVar1 == 0x778cdb8) {
            if (piVar5 == (internal_abi_MapType *)&string___String_type) {
              a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)h);
              iVar11 = local_f0;
              iVar14 = local_e8;
              piVar15 = local_a8;
            }
          }
          else if ((uVar1 == 0x38a195a4) && (piVar5 == &map_string_interface______Map_type)) {
            local_b8 = (uint8 *)a0.str;
            runtime::runtime_duffzero_0047438b(&local_90);
            runtime::runtime_mapiterinit(&map_string_interface______Map_type,h,&local_70);
            puVar13 = local_b8;
            while (a0.len = iVar12, a0.str = (char *)puVar13, local_70.key != (unsafe_Pointer)0x0) {
              piVar6 = *(internal_abi_Type **)local_70.elem;
              if (piVar6 == (internal_abi_Type *)0x0) {
                sVar19.len = iVar12;
                sVar19.str = (char *)puVar13;
              }
              else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                a0_00.len = iVar12;
                a0_00.str = (char *)puVar13;
                sVar19 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,a0_00,
                                    **(string **)((int)local_70.elem + 8));
              }
              else {
                sVar19.len = iVar12;
                sVar19.str = (char *)puVar13;
              }
              iVar12 = sVar19.len;
              local_98 = (uint8 *)sVar19.str;
              runtime::runtime_mapiternext(&local_70);
              puVar13 = local_98;
            }
            iVar11 = local_f0;
            iVar14 = local_e8;
            piVar15 = local_a8;
          }
        }
        piVar15 = piVar15 + 2;
        iVar11 = iVar11 + 1;
      }
    }
  }
LAB_00e1d25a:
  local_d8 = (uint8 *)a0.str;
  s_00.len = 8;
  s_00.str = "messages";
  puVar8 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,local_c8,s_00);
  puVar8[1] = a0.len;
  *puVar8 = local_d8;
  c_02.data = local_b0;
  c_02.tab = (runtime_itab *)pvVar2;
  sVar16 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionReplyRstString(c_02);
  local_e8 = sVar16.len;
  local_98 = sVar16.str;
  s_01.len = 5;
  s_01.str = "reply";
  puVar8 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,local_c8,s_01);
  puVar8[1] = local_e8;
  *puVar8 = local_98;
  v.data = local_c8;
  v.tab = (interface____itab *)&map_string_string___Map_type;
  mVar20 = encoding/json::encoding_json_Marshal(v);
  local_d0 = mVar20.~r0.array;
  pnVar9 = (*pvVar2->Request)(local_b0);
  if ((pnVar9->ctx).tab == (context_Context_itab *)0x0) {
    local_e0 = &runtime_zerobase;
  }
  else {
    local_e0 = (pnVar9->ctx).data;
  }
  runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_d0,mVar20.~r0.len);
  eVar17 = (*((local_c0->robotRepo).tab)->SendMessage)
                     ((local_c0->robotRepo).data,in_stack_fffffffffffffe90,in_stack_fffffffffffffea0
                      ,in_stack_fffffffffffffeb0,in_stack_fffffffffffffec0);
  self = eVar17.tab;
  *local_78 = eVar17;
  if (local_78->tab != (error_itab *)0x0) {
    sVar18 = (*local_78->tab->Error)(eVar17.data);
    substr.len = 0x10;
    substr.str = "context canceled";
    self = (error_itab *)strings::strings_Index(sVar18,substr);
    if ((int)self < 0) {
      sVar18 = (*local_78->tab->Error)(local_78->data);
      local_e8 = sVar18.len;
      local_98 = (uint8 *)sVar18.str;
      local_a0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_a0)[0].tab = (interface____itab *)&string___String_type;
      (*local_a0)[0].data = &gostr_send_robot_message_failed_;
      val.len = local_e8;
      val.str = (char *)local_98;
      pvVar10 = runtime::runtime_convTstring(val);
      (*local_a0)[1].tab = (interface____itab *)&string___String_type;
      (*local_a0)[1].data = pvVar10;
      c_03.data = local_b0;
      c_03.tab = (runtime_itab *)pvVar2;
      args.len = 2;
      args.array = (interface___ *)local_a0;
      args.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_03,args);
      self = extraout_RAX;
    }
  }
LAB_00e1d247:
  app_internal_web_service_chat_service___service__getCompletionTraceLogData_func1_1(self);
  return;
}

