// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getModelRedirect  (FUNC-0xe16060, entry 0xe16060)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).getModelRedirect(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string model, string ~r0, error ~r1,
   int ~r2)
   Golang function info: {@address 021e93a0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:2930
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).getModelRedirect(8, struct? {8, 8}, struct? {8,
   8}) ???
   Golang signature [from_rtti_method]: func (*service) getModelRedirect(core.Context, string)
   (string, error, int)
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_string_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__getModelRedirect
          (app_internal_web_service_chat_service_service *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar1;
  char cVar2;
  net_http_Header self_00;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar3;
  undefined8 extraout_RCX;
  undefined8 extraout_RBX;
  int iVar4;
  char *pcVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  string sVar8;
  multireturn_string_error_int_ mVar9;
  multireturn_string_error_int_ mVar10;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  undefined1 auStackY_2c8 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffdb8;
  unsafe_Pointer in_stack_fffffffffffffdc0;
  string in_stack_fffffffffffffdc8;
  undefined1 local_1c8 [48];
  uint local_198;
  int local_190;
  char *local_188;
  char *local_180;
  runtime_hiter local_178;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_118;
  undefined1 local_110 [64];
  runtime_hmap *local_d0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_90;
  undefined8 auStack_88 [16];
  
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: string requestApiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  iVar4 = param_3.len;
  pcVar5 = param_3.str;
  uVar6 = 0;
  uVar7 = 0;
  while (local_1c8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  self_00 = (*(param_2.tab)->Header)(param_2.data);
  sVar8.len = 0xd;
  sVar8.str = "Authorization";
  sVar8 = net/textproto::net_textproto_MIMEHeader_Get(self_00,sVar8);
  sVar8.len = sVar8.len;
  if ((int)sVar8.len < 7) {
    cVar2 = '\0';
  }
  else {
    local_198 = sVar8.len;
    local_188 = sVar8.str;
    cVar2 = runtime::runtime_memequal(sVar8.str,"Bearer ",7);
    sVar8.len = local_198;
  }
  if ((cVar2 != '\0') && (sVar8.len < 7)) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceB(7,sVar8.len,sVar8.len);
  }
  local_90 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar6;
  auStack_88[0] = uVar7;
  runtime::runtime_duffzero_00474382(auStack_88);
  vVar1.data = in_stack_fffffffffffffdc0;
  vVar1.tab = in_stack_fffffffffffffdb8;
  pmVar3 = (*((self->admManageApi).tab)->GetKeyInfo)
                     ((self->admManageApi).data,param_2.tab,vVar1,in_stack_fffffffffffffdc8);
  local_90 = in_stack_fffffffffffffdb8;
  runtime::runtime_duffcopy_004746d0(auStack_88,auStackY_2c8 + 0x88);
  local_118 = local_90;
  runtime::runtime_duffcopy_004746d0(local_110,auStack_88);
  if (pmVar3 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                 *)0x0) {
    mVar9.~r1.tab = (error_itab *)pmVar3;
    mVar9.~r0 = param_3;
    mVar9.~r2 = extraout_RCX;
    mVar9.~r1.data = (unsafe_Pointer)extraout_RBX;
    return mVar9;
  }
  if (local_118 == (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0) {
                    /* Unresolved local var: string key@[???]
                       Unresolved local var: string val@[???] */
    runtime::runtime_duffzero_0047438b(&local_198);
    runtime::runtime_mapiterinit(&map_string_string___Map_type,local_d0,&local_178);
    while (local_178.key != (undefined8 *)0x0) {
      if (*(int *)((int)local_178.key + 8) == iVar4) {
        local_190 = *(int *)((int)local_178.elem + 8);
        local_180 = *(char **)local_178.elem;
        cVar2 = runtime::runtime_memequal(pcVar5,*(undefined8 *)local_178.key);
        if (cVar2 != '\0') {
          iVar4 = local_190;
          pcVar5 = local_180;
          break;
        }
      }
      runtime::runtime_mapiternext(&local_178);
    }
  }
  mVar10.~r0.len = iVar4;
  mVar10.~r0.str = pcVar5;
  mVar10.~r1.tab = (error_itab *)0x0;
  mVar10.~r1.data = (unsafe_Pointer)0x0;
  mVar10.~r2 = 0;
  return mVar10;
}

