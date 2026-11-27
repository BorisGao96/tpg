// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkProxyModelPermission  (FUNC-0xe86e80, entry 0xe86e80)


/* WARNING: Removing unreachable block (ram,0x00e87012) */
/* WARNING: Removing unreachable block (ram,0x00e86fb0) */
/* WARNING: Removing unreachable block (ram,0x00e87273) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkProxyModelPermission(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f5270 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:4118
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkProxyModelPermission(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkProxyModelPermission(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkProxyModelPermission
          (app_internal_router_middleware_middleware *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar1;
  char cVar2;
  net_url_Values self_00;
  undefined8 *puVar3;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar4;
  string *psVar5;
  int iVar6;
  unsafe_Pointer pvVar7;
  void *in_RCX;
  uint64 key;
  int iVar8;
  runtime_itab *in_RBX;
  undefined8 uVar9;
  undefined8 uVar10;
  string sVar11;
  string sVar12;
  string s;
  string val;
  multireturn_int_int_string_ mVar13;
  multireturn_int_int_string_ mVar14;
  multireturn_int_int_string_ mVar15;
  multireturn_int_int_string_ mVar16;
  string sVar17;
  __interface___ args;
  string s_00;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_2b0 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffdd0;
  unsafe_Pointer in_stack_fffffffffffffdd8;
  string in_stack_fffffffffffffde0;
  undefined1 local_1b0 [48];
  int local_180;
  int local_178;
  uint64 local_170;
  int local_168;
  int local_160;
  char *local_158;
  char *local_150;
  int local_148;
  runtime_hmap *local_140;
  interface___ (*local_138) [2];
  undefined8 *local_130;
  string (*local_128) [1];
  char *local_120;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_118;
  undefined1 local_110 [40];
  undefined8 *local_e8;
  int local_e0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_90;
  undefined8 auStack_88 [16];
  
  uVar9 = 0;
  uVar10 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: net/http.Request * req@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: string reqModel@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (local_1b0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_148 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  sVar11.len = 8;
  sVar11.str = "Ref-Prom";
  sVar11 = net/textproto::net_textproto_MIMEHeader_Get
                     (*(net_textproto_MIMEHeader *)(local_148 + 0x38),sVar11);
  local_180 = sVar11.len;
  local_158 = sVar11.str;
  sVar11 = strings::strings_TrimSpace(sVar11);
  if (sVar11.len == 0) {
    self_00 = net/url::net_url___URL__Query(*(net_url_URL **)(local_148 + 0x10));
    sVar17.len = 8;
    sVar17.str = "ref_prom";
    sVar12 = net/url::net_url_Values_Get(self_00,sVar17);
    local_178 = sVar12.len;
    local_150 = sVar12.str;
    if (local_178 != 0) {
      local_140 = *(runtime_hmap **)(local_148 + 0x38);
      s.len = 8;
      s.str = "Ref-Prom";
      sVar11 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
      local_160 = sVar11.len;
      local_120 = sVar11.str;
      local_128 = runtime::runtime_newobject(&_1_string___Array_type.Type);
      (*local_128)[0].len = local_178;
      (*local_128)[0].str = local_150;
      s_00.len = local_160;
      s_00.str = local_120;
      puVar3 = runtime::runtime_mapassign_faststr
                         (&net/textproto::net_textproto_MIMEHeader___Map_type,local_140,s_00);
      puVar3[1] = 1;
      puVar3[2] = 1;
      *puVar3 = local_128;
      sVar12.len = local_178;
      sVar12.str = local_150;
    }
  }
  else {
    sVar12.len = local_180;
    sVar12.str = local_158;
  }
  local_178 = sVar12.len;
  local_150 = sVar12.str;
  if (local_178 == 0) {
    mVar14.~r2 = (string)ZEXT816(0);
    mVar14.~r0 = 200;
    mVar14.~r1 = 0;
    return mVar14;
  }
  c.data = pvStack0000000000000018;
  c.tab = prStack0000000000000010;
  app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c);
  local_90 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar9;
  auStack_88[0] = uVar10;
  runtime::runtime_duffzero_00474382(auStack_88);
  vVar1.data = in_stack_fffffffffffffdd8;
  vVar1.tab = in_stack_fffffffffffffdd0;
  pmVar4 = (*((self->admManageApi).tab)->GetKeyInfo)
                     ((self->admManageApi).data,prStack0000000000000010,vVar1,
                      in_stack_fffffffffffffde0);
  local_90 = in_stack_fffffffffffffdd0;
  runtime::runtime_duffcopy_004746d0(auStack_88,auStackY_2b0 + 0x88);
  local_118 = local_90;
  runtime::runtime_duffcopy_004746d0(local_110,auStack_88);
  if (pmVar4 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                 *)0x0) {
    local_170 = key;
    psVar5 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        key);
    mVar13.~r1 = local_170;
    mVar13.~r0 = 500;
    mVar13.~r2 = *psVar5;
    return mVar13;
  }
  local_160 = local_e0;
  iVar6 = 0;
  iVar8 = local_178;
  do {
    if (local_e0 <= iVar6) {
      local_138 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_138)[0].tab = (interface____itab *)&string___String_type;
      (*local_138)[0].data = &gostr_check_param_model_not_allow_;
      val.len = local_178;
      val.str = local_150;
      pvVar7 = runtime::runtime_convTstring(val);
      (*local_138)[1].tab = (interface____itab *)&string___String_type;
      (*local_138)[1].data = pvVar7;
      c_00.data = pvStack0000000000000018;
      c_00.tab = prStack0000000000000010;
      args.len = 2;
      args.array = (interface___ *)local_138;
      args.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_00,args);
      mVar16.~r1 = 0x3e9;
      mVar16.~r0 = 400;
      mVar16.~r2.len = 0x15;
      mVar16.~r2.str = (uint8 *)s__01104a95;
      return mVar16;
    }
    if (local_e8[1] == iVar8) {
      local_168 = iVar6;
      local_130 = local_e8;
      cVar2 = runtime::runtime_memequal(local_150,*local_e8);
      if (cVar2 != '\0') {
        mVar15.~r2 = (string)ZEXT816(0);
        mVar15.~r0 = 200;
        mVar15.~r1 = 0;
        return mVar15;
      }
      iVar6 = local_168;
      iVar8 = local_178;
      local_e8 = local_130;
      local_e0 = local_160;
    }
    local_e8 = local_e8 + 4;
    iVar6 = iVar6 + 1;
  } while( true );
}

