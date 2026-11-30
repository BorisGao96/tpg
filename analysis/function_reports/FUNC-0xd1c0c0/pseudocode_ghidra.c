// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/log::app/internal/pkg/log.New  (FUNC-0xd1c0c0, entry 0xd1c0c0)


/* WARNING: Removing unreachable block (ram,0x00d1c342) */
/* DWARF original prototype: void app/internal/pkg/log.New(string module, go.uber.org/zap.Logger *
   ~r0, go.uber.org/zap.Logger * ~r0)
   Golang function info: {@address 021c53e0 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/log/log.go:84
   Golang stacktrace signature: func app/internal/pkg/log.New(struct? {8, 8}) ??? */

go_uber_org_zap_Logger * app/internal/pkg/log::app_internal_pkg_log_New(string module)

{
  undefined8 *puVar1;
  go_uber_org_zap_Logger *pgVar2;
  bool bVar3;
  internal_abi_Type *piVar4;
  undefined8 uVar5;
  string sVar6;
  any e;
  multireturn_go_uber_org_zap_Logger___error_ mVar7;
  __v_src_corp_qihoo_net_soweb_go_lego_pkg_logger_Option opts;
  __any a;
  string ky;
  string s;
  multireturn_unsafe_Pointer_bool_ mVar8;
  string module_spill;
  undefined1 auStackY_1b8 [128];
  gopkg_in_natefinch_lumberjack_2ev2_Logger in_stack_fffffffffffffec8;
  char *local_b8;
  code *local_b0;
  sync_Mutex *psStack_a8;
  internal_abi_Type *local_a0;
  unsafe_Pointer pvStack_98;
  undefined **local_90;
  v_src_corp_qihoo_net_soweb_go_lego_pkg_logger_Option **ppvStack_88;
  undefined **local_80;
  undefined **ppuStack_78;
  char *local_70;
  int local_68;
  internal_abi_Type *local_10;
  
                    /* Unresolved local var: go.uber.org/zap.Logger * log@[???]
                       Unresolved local var: bool ok@[???]
                       Unresolved local var: go.uber.org/zap.Logger * newLog@[???]
                       Unresolved local var: string filename@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: gopkg.in/natefinch/lumberjack%2ev2.Logger cfg@[???] */
  piVar4 = (internal_abi_Type *)0x0;
  uVar5 = 0;
  while (&local_b8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_a0 = piVar4;
  pvStack_98 = (unsafe_Pointer)uVar5;
  local_10 = piVar4;
  pvStack_98 = runtime::runtime_convTstring((string)module);
  local_a0 = &string___String_type;
  sVar6.len = 0x20;
  sVar6.str = "log/zhinao_common_service_%s.log";
  a.len = 1;
  a.array = (any *)&local_a0;
  a.cap = 1;
  sVar6 = fmt::fmt_Sprintf(sVar6,a);
  sVar6.len = sVar6.len;
  local_b8 = sVar6.str;
  mVar8 = runtime::runtime_mapaccess2_faststr
                    (&map_string__zap_Logger___Map_type,(runtime_hmap *)app_internal_pkg_log_mlog,
                     sVar6);
  if (mVar8.~r1 != false) {
    return *(go_uber_org_zap_Logger **)mVar8.~r0;
  }
  if (module.len == 0) {
    pgVar2 = go.uber.org/zap::go_uber_org_zap_L();
    return pgVar2;
  }
  LOCK();
  bVar3 = app_internal_pkg_log_mmux.state == 0;
  if (bVar3) {
    app_internal_pkg_log_mmux.state = 1;
  }
  UNLOCK();
  if (!bVar3) {
    sync::sync___Mutex__lockSlow((sync_Mutex *)&app_internal_pkg_log_mmux);
  }
  local_b0 = app_internal_pkg_log_New_func4;
  psStack_a8 = &app_internal_pkg_log_mmux;
  local_10 = (internal_abi_Type *)&local_b0;
  ky.len = sVar6.len;
  ky.str = local_b8;
  mVar8 = runtime::runtime_mapaccess2_faststr
                    (&map_string__zap_Logger___Map_type,(runtime_hmap *)app_internal_pkg_log_mlog,ky
                    );
  if (mVar8.~r1 != false) {
    pgVar2 = *(go_uber_org_zap_Logger **)mVar8.~r0;
    (**(code **)local_10)();
    return pgVar2;
  }
  runtime::runtime_duffcopy_004746ec(&local_70,&DAT_01b061d8);
  local_70 = local_b8;
  local_68 = sVar6.len;
  runtime::runtime_duffcopy_004746ec(auStackY_1b8 + 0x80,&local_70);
  ppvStack_88 = v.src.corp.qihoo.net/soweb/go-lego/pkg/logger::
                v_src_corp_qihoo_net_soweb_go_lego_pkg_logger_WithFileRotationPConfig
                          (in_stack_fffffffffffffec8);
  local_90 = &PTR_app_internal_pkg_log_New_WithInfoLevel_func1_019c0990;
  local_80 = &PTR_app_internal_pkg_log_New_WithDisableGlobalLogger_func2_019c0988;
  ppuStack_78 = &PTR_app_internal_pkg_log_New_WithDisableConsole_func3_019c0980;
  opts.len = 4;
  opts.array = (v_src_corp_qihoo_net_soweb_go_lego_pkg_logger_Option ***)&local_90;
  opts.cap = 4;
  mVar7 = v.src.corp.qihoo.net/soweb/go-lego/pkg/logger::
          v_src_corp_qihoo_net_soweb_go_lego_pkg_logger_NewJSONLogger(opts);
  if (mVar7.~r1.tab != (runtime_itab *)0x0) {
    e.data = mVar7.~r1.data;
    e.tab = (interface____itab *)(mVar7.~r1.tab)->_type;
                    /* WARNING: Subroutine does not return */
    runtime::runtime_gopanic(e);
  }
  s.len = sVar6.len;
  s.str = local_b8;
  puVar1 = runtime::runtime_mapassign_faststr
                     (&map_string__zap_Logger___Map_type,(runtime_hmap *)app_internal_pkg_log_mlog,s
                     );
  *puVar1 = mVar7.~r0;
  (**(code **)local_10)();
  return mVar7.~r0;
}

