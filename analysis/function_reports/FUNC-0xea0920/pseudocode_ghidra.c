// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).UpdateLog.func1  (FUNC-0xea0920, entry 0xea0920)


/* WARNING: Removing unreachable block (ram,0x00ea0d62) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).UpdateLog.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f6318 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_update_log.go:33
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).UpdateLog.func1(struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::app_internal_router_middleware___middleware__UpdateLog_func1
               (_closure *_context)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_08;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_09;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_10;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_11;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_12;
  runtime_itab *in_RAX;
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  unsafe_Pointer pvVar7;
  void *in_RBX;
  string sVar8;
  string sVar9;
  string sVar10;
  any v;
  string sVar11;
  multireturn___byte_error_ mVar12;
  __interface___ args;
  runtime_itab *prStack0000000000000008;
  void *pvStack0000000000000010;
  int local_110;
  int local_108;
  int local_100;
  uint8 *local_f8;
  uint8 *local_f0;
  go_uber_org_zap_Logger *local_e8;
  interface___ (*local_e0) [2];
  uint8 *local_d8;
  uint8 *local_d0;
  uint8 *local_c8;
  uint8 *local_c0;
  uint8 *local_b8;
  char *local_b0;
  undefined1 local_a8 [8];
  uint8 *local_a0;
  int local_98;
  uint8 *local_90;
  int local_88;
  uint8 *local_80;
  int local_78;
  uint8 *local_70;
  int local_68;
  uint8 *local_60;
  int local_58;
  int local_50;
  int local_48;
  int local_40;
  int local_38;
  int local_30;
  uint8 *local_28;
  int local_20;
  string local_18;
  
  prStack0000000000000008 = in_RAX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var: string modelAction@[???]
                       Unresolved local var: []uint8 rst@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/internal/router/middleware.MultiModelApiTraceStruct
                       traceData@[???] */
  while (&local_110 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  (*(code *)prStack0000000000000008[7].fun[0])(pvStack0000000000000010);
  c.data = pvStack0000000000000010;
  c.tab = prStack0000000000000008;
  sVar8 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyActionString(c);
  local_20 = sVar8.len;
  local_f0 = sVar8.str;
  if ((((((local_20 != 0xd) || (*(int *)local_f0 != 0x6e655f736c6f6f74)) ||
        (*(sdword *)(local_f0 + 8) != 0x6772616c)) || (local_f0[0xc] != 0x65)) &&
      (((local_20 != 0xe || (*(int *)local_f0 != 0x65725f736c6f6f74)) ||
       ((*(sdword *)(local_f0 + 8) != 0x65766f6d || (*(short *)(local_f0 + 0xc) != 0x6762)))))) &&
     (((local_20 != 0xc || (*(int *)local_f0 != 0x65725f736c6f6f74)) ||
      (*(sdword *)(local_f0 + 8) != 0x65766f6d)))) {
    return;
  }
  c_00.data = pvStack0000000000000010;
  c_00.tab = prStack0000000000000008;
  sVar8 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_00);
  local_100 = sVar8.len;
  local_b8 = sVar8.str;
  c_01.data = pvStack0000000000000010;
  c_01.tab = prStack0000000000000008;
  sVar8 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyShortString(c_01);
  local_108 = sVar8.len;
  local_c0 = sVar8.str;
  c_02.data = pvStack0000000000000010;
  c_02.tab = prStack0000000000000008;
  sVar8 = app/internal/pkg/intid::app_internal_pkg_intid_MMApiUserString(c_02);
  local_110 = sVar8.len;
  local_c8 = sVar8.str;
  c_03.data = pvStack0000000000000010;
  c_03.tab = prStack0000000000000008;
  sVar8 = app/internal/pkg/intid::app_internal_pkg_intid_MMApiQidString(c_03);
  local_d0 = sVar8.str;
  c_04.data = pvStack0000000000000010;
  c_04.tab = prStack0000000000000008;
  sVar9 = app/internal/pkg/intid::app_internal_pkg_intid_MMApiMidString(c_04);
  local_d8 = sVar9.str;
  c_05.data = pvStack0000000000000010;
  c_05.tab = prStack0000000000000008;
  iVar1 = app/internal/pkg/intid::app_internal_pkg_intid_MMApiTextSensiCostInt(c_05);
  c_06.data = pvStack0000000000000010;
  c_06.tab = prStack0000000000000008;
  iVar2 = app/internal/pkg/intid::app_internal_pkg_intid_MMApiImgSensiCostInt(c_06);
  c_07.data = pvStack0000000000000010;
  c_07.tab = prStack0000000000000008;
  iVar3 = app/internal/pkg/intid::app_internal_pkg_intid_MMApiModelCostInt(c_07);
  c_08.data = pvStack0000000000000010;
  c_08.tab = prStack0000000000000008;
  iVar4 = app/internal/pkg/intid::app_internal_pkg_intid_MMApiDoProcessCostInt(c_08);
  c_09.data = pvStack0000000000000010;
  c_09.tab = prStack0000000000000008;
  iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_MMApiModelCostInt(c_09);
  c_10.data = pvStack0000000000000010;
  c_10.tab = prStack0000000000000008;
  iVar6 = app/internal/pkg/intid::app_internal_pkg_intid_MMApiTotalCostInt(c_10);
  c_11.data = pvStack0000000000000010;
  c_11.tab = prStack0000000000000008;
  sVar10 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyNameString(c_11);
  local_b0 = "image_and_audio_api";
  runtime::runtime_duffcopy_004746b4(local_a8,&gostr_image_and_audio_api.len);
  local_a0 = local_b8;
  local_98 = local_100;
  local_90 = local_c0;
  local_88 = local_108;
  local_80 = local_c8;
  local_78 = local_110;
  local_70 = local_d0;
  local_60 = local_d8;
  local_28 = local_f0;
  local_68 = sVar8.len;
  local_58 = sVar9.len;
  local_50 = iVar1;
  local_48 = iVar2;
  local_40 = iVar3;
  local_38 = iVar4 - iVar5;
  local_30 = iVar6;
  local_18 = sVar10;
  pvVar7 = runtime::runtime_convT
                     (&app_internal_router_middleware_MultiModelApiTraceStruct___Struct_type.Type,
                      &local_b0);
  v.data = pvVar7;
  v.tab = (interface____itab *)
          &app_internal_router_middleware_MultiModelApiTraceStruct___Struct_type;
  mVar12 = encoding/json::encoding_json_Marshal(v);
  local_f8 = mVar12.~r0.array;
  if (mVar12.~r1.tab == (error_itab *)0x0) {
    sVar8.len = 0x13;
    sVar8.str = (uint8 *)"image_and_audio_api";
    local_e8 = (go_uber_org_zap_Logger *)app/internal/pkg/log::app_internal_pkg_log_New(sVar8);
    sVar11 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_f8,mVar12.~r0.len);
    go.uber.org/zap::go_uber_org_zap___Logger__Info
              (local_e8,sVar11,(__go_uber_org_zap_zapcore_Field)ZEXT824(0));
    return;
  }
  sVar11 = (*(mVar12.~r1.tab)->Error)(mVar12.~r1.data);
  local_100 = sVar11.len;
  local_b8 = (uint8 *)sVar11.str;
  local_e0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_e0)[0].tab = (interface____itab *)&string___String_type;
  (*local_e0)[0].data = &gostr_marshal_trace_log_data_err_;
  sVar11.len = local_100;
  sVar11.str = (char *)local_b8;
  pvVar7 = runtime::runtime_convTstring(sVar11);
  (*local_e0)[1].tab = (interface____itab *)&string___String_type;
  (*local_e0)[1].data = pvVar7;
  c_12.data = pvStack0000000000000010;
  c_12.tab = prStack0000000000000008;
  args.len = 2;
  args.array = (interface___ *)local_e0;
  args.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error(c_12,args);
  return;
}

