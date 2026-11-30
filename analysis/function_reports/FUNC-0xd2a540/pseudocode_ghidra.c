// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/gpu_usage_api_repo::app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage  (FUNC-0xd2a540, entry 0xd2a540)


/* WARNING: Removing unreachable block (ram,0x00d2a729) */
/* WARNING: Removing unreachable block (ram,0x00d2a6ee) */
/* WARNING: Removing unreachable block (ram,0x00d2a76c) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage(app/internal/web/repository/api_repo/gpu_usage_api_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string modelType,
   app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity.GpuUsageResponse
   ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021c6b90 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/gpu_usage_api_repo/repo_result.go:67
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage(8, struct? {8, 8},
   struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetGpuUsage(core.Context, string)
   (gpu_usage_api_entity.GpuUsageResponse, error, int)
   Golang method in type {@address 00faa1a0 *gpu_usage_api_repo.repo} */

multireturn_app_internal_web_repository_api_repo_gpu_usage_api_repo_gpu_usage_api_entity_GpuUsageResponse_error_int_
 app/internal/web/repository/api_repo/gpu_usage_api_repo::
 app_internal_web_repository_api_repo_gpu_usage_api_repo___repo__GetGpuUsage
           (app_internal_web_repository_api_repo_gpu_usage_api_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  undefined1 auVar1 [24];
  bool bVar2;
  internal_abi_Type *piVar3;
  struct___F_uintptr__X0__sync_WaitGroup__X1_string__X2__gpu_usage_api_repo_repo__X3_core_Context__
  *fn;
  int extraout_RAX;
  int iVar4;
  int iVar5;
  char *pcVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string sVar9;
  time_Time tVar10;
  multireturn_unsafe_Pointer_bool_ mVar11;
  interface___ iVar12;
  interface___ iVar13;
  interface___ iVar14;
  __interface___ _Var15;
  multireturn_app_internal_web_repository_api_repo_gpu_usage_api_repo_gpu_usage_api_entity_GpuUsageResponse_error_int_
  mVar16;
  multireturn_app_internal_web_repository_api_repo_gpu_usage_api_repo_gpu_usage_api_entity_GpuUsageResponse_error_int_
  mVar17;
  multireturn_app_internal_web_repository_api_repo_gpu_usage_api_repo_gpu_usage_api_entity_GpuUsageResponse_error_int_
  mVar18;
  multireturn_interface____bool_ mVar19;
  app_internal_web_repository_api_repo_gpu_usage_api_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  undefined1 auStack_6d0 [128];
  undefined1 local_650 [384];
  int local_4d0;
  double local_4c8;
  int local_4c0;
  go_uber_org_zap_SugaredLogger *local_4b8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_4b0;
  sync_WaitGroup *local_4a8;
  char *local_4a0;
  int local_498;
  char *local_490;
  int local_488;
  char *local_480;
  int local_478;
  uint local_470;
  int local_468;
  time_Location *local_460;
  uint local_458;
  int local_450;
  time_Location *local_448;
  uint local_440;
  int local_438;
  time_Location *local_430;
  internal_abi_Type *local_428;
  string *psStack_420;
  internal_abi_Type *local_418;
  unsafe_Pointer pvStack_410;
  undefined1 local_408 [248];
  runtime_hmap *local_310;
  undefined1 local_208 [512];
  
                    /* Unresolved local var: float64 fallbackUsage@[???]
                       Unresolved local var: int64 fallbackUsageTimestamp@[???]
                       Unresolved local var: bool ok@[???]
                       Unresolved local var: sync.WaitGroup * &wg@[???]
                       Unresolved local var: int64 expireSecond@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity.GpuUsageResponse
                       response@[???]
                       Unresolved local var: interface_{} tmpVal@[???]
                       Unresolved local var: interface_{} tmpValTimestamp@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  iVar5 = param_3.len;
  pcVar6 = param_3.str;
  uVar7 = 0;
  uVar8 = 0;
  while (local_650 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_4b0 = param_2.tab;
  bVar2 = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (bVar2) {
    auVar1 = ZEXT824(0);
    mVar18.~r1.tab = (error_itab *)0x0;
    mVar18.~r1.data = (unsafe_Pointer)0x0;
    mVar18.~r0.Model.str = (char *)auVar1._0_8_;
    mVar18.~r0.Model.len = auVar1._8_8_;
    mVar18.~r0.Usage = (float64)auVar1._16_8_;
    mVar18.~r2 = 0;
    return mVar18;
  }
  iVar12.data = &local_480;
  iVar12.tab = (interface____itab *)&string___String_type;
  local_480 = pcVar6;
  local_478 = iVar5;
  mVar19 = sync::sync___Map__Load((sync_Map *)&app_internal_pkg_config_ModelGpuUsageFallback,iVar12)
  ;
  piVar3 = mVar19.~r0.tab;
  if (mVar19.~r1 == false) {
    local_4c8 = -1.0;
  }
  else if (((piVar3 == (internal_abi_Type *)0x0) || (piVar3->Hash != 0x93592d94)) ||
          (piVar3 != &float64___Float64_type)) {
    local_4c8 = -1.0;
  }
  else {
    local_4c8 = *mVar19.~r0.data;
  }
  iVar13.data = &local_490;
  iVar13.tab = (interface____itab *)&string___String_type;
  local_490 = pcVar6;
  local_488 = iVar5;
  mVar19 = sync::sync___Map__Load
                     ((sync_Map *)&app_internal_pkg_config_ModelGpuUsageFallbackTimestamp,iVar13);
  piVar3 = mVar19.~r0.tab;
  if (mVar19.~r1 == false) {
    local_4d0 = 0;
  }
  else if (((piVar3 == (internal_abi_Type *)0x0) || (piVar3->Hash != 0x99d6dd43)) ||
          (piVar3 != &int64___Int64_type)) {
    local_4d0 = 0;
  }
  else {
    local_4d0 = *mVar19.~r0.data;
  }
  local_4a8 = runtime::runtime_newobject(&sync::sync_WaitGroup___Struct_type.Type);
  sync::sync___WaitGroup__Add(local_4a8,1);
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0__sync_WaitGroup__X1_string__X2__gpu_usage_api_repo_repo__X3_core_Context_____Struct_type
                   .Type);
  fn->F = (uintptr)app_internal_web_repository_api_repo_gpu_usage_api_repo___repo__GetGpuUsage_func1
  ;
  fn->X0 = local_4a8;
  (fn->X1).len = iVar5;
  (fn->X1).str = pcVar6;
  fn->X2 = self;
  (fn->X3).tab = local_4b0;
  (fn->X3).data = param_2.data;
  runtime::runtime_newproc((runtime_funcval *)fn);
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,auStack_6d0);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
  if (extraout_RAX == 0) {
    sVar9.len = 0x1d;
    sVar9.str = "gpu_usage_local_expire_second";
                    /* Unresolved local var: int expireSecondTmp@[???]
                       Unresolved local var: bool ok@[???] */
    mVar11 = runtime::runtime_mapaccess2_faststr(&map_string_int___Map_type,local_310,sVar9);
    local_4c0 = 10;
    if (mVar11.~r1 != false) {
      local_4c0 = *(int *)mVar11.~r0;
    }
  }
  else {
    local_4c0 = 10;
  }
  tVar10 = time::time_Now();
  local_430 = tVar10.loc;
  local_438 = tVar10.ext;
  local_440 = tVar10.wall;
  iVar4 = local_438;
  if ((int)local_440 < 0) {
    iVar4 = ((local_440 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
  }
  if (local_4c0 < (iVar4 - local_4d0) + -0xe7791f700) {
    c.data = param_2.data;
    c.tab = (runtime_itab *)local_4b0;
    local_4b8 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
    tVar10 = time::time_Now();
    local_448 = tVar10.loc;
    local_450 = tVar10.ext;
    local_458 = tVar10.wall;
    iVar4 = local_450;
    if ((int)local_458 < 0) {
      iVar4 = ((local_458 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
    }
    sVar9 = strconv::strconv_FormatInt((iVar4 - local_4d0) + -0xe7791f700,10);
    local_428 = &string___String_type;
    psStack_420 = &gostr_gpu_usage_local_data_expire;
    local_418 = (internal_abi_Type *)uVar7;
    pvStack_410 = (unsafe_Pointer)uVar8;
    pvStack_410 = runtime::runtime_convTstring(sVar9);
    local_418 = &string___String_type;
    _Var15.len = 2;
    _Var15.array = (interface___ *)&local_428;
    _Var15.cap = 2;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_4b8,_Var15);
  }
  if ((local_4c8 != -1.0) || (NAN(local_4c8))) {
    tVar10 = time::time_Now();
    local_460 = tVar10.loc;
    local_468 = tVar10.ext;
    local_470 = tVar10.wall;
    iVar4 = local_468;
    if ((int)local_470 < 0) {
      iVar4 = ((local_470 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
    }
    if ((iVar4 - local_4d0) + -0xe7791f700 <= local_4c0) {
      mVar17.~r0.Usage = (float64)local_4c8;
      mVar17.~r0.Model.str = (char *)0x0;
      mVar17.~r0.Model.len = 0;
      mVar17.~r1.tab = (error_itab *)0x0;
      mVar17.~r1.data = (unsafe_Pointer)0x0;
      mVar17.~r2 = 0;
      return mVar17;
    }
  }
  sync::sync___WaitGroup__Wait(local_4a8);
  iVar14.data = &local_4a0;
  iVar14.tab = (interface____itab *)&string___String_type;
  local_4a0 = pcVar6;
  local_498 = iVar5;
  mVar19 = sync::sync___Map__Load((sync_Map *)&app_internal_pkg_config_ModelGpuUsageFallback,iVar14)
  ;
  piVar3 = mVar19.~r0.tab;
  if (mVar19.~r1 == false) {
    uVar7 = 0xbff0000000000000;
  }
  else if (((piVar3 == (internal_abi_Type *)0x0) || (piVar3->Hash != 0x93592d94)) ||
          (piVar3 != &float64___Float64_type)) {
    uVar7 = 0xbff0000000000000;
  }
  else {
    uVar7 = *mVar19.~r0.data;
  }
  mVar16.~r0.Usage = (float64)uVar7;
  mVar16.~r0.Model.str = (char *)0x0;
  mVar16.~r0.Model.len = 0;
  mVar16.~r1.tab = (error_itab *)0x0;
  mVar16.~r1.data = (unsafe_Pointer)0x0;
  mVar16.~r2 = 0;
  return mVar16;
}

