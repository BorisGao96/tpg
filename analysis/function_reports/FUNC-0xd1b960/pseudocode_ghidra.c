// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/log::app/internal/pkg/log.NewLogger  (FUNC-0xd1b960, entry 0xd1b960)


/* DWARF original prototype: void
   app/internal/pkg/log.NewLogger(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   go.uber.org/zap.SugaredLogger * ~r0)
   Golang function info: {@address 021c5330 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/log/log.go:16
   Golang stacktrace signature: func app/internal/pkg/log.NewLogger(struct? {8, 8}) ??? */

go_uber_org_zap_SugaredLogger *
app/internal/pkg/log::app_internal_pkg_log_NewLogger
          (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c)

{
  bool bVar1;
  runtime_itab *prVar2;
  int iVar3;
  int iVar4;
  go_uber_org_zap_SugaredLogger *pgVar5;
  char extraout_CL;
  void *pvVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  string sVar9;
  string sVar10;
  undefined1 auVar11 [16];
  string val;
  string val_00;
  __rune _Var12;
  multireturn_string_error__conflict2 mVar13;
  string s;
  __interface___ _Var14;
  __interface___ _Var15;
  __interface___ _Var16;
  __interface___ _Var17;
  __interface___ _Var18;
  __interface___ _Var19;
  __rune a;
  __interface___ _Var20;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  int32 local_c0 [22];
  undefined1 local_68 [40];
  go_uber_org_zap_SugaredLogger *local_40;
  go_uber_org_zap_SugaredLogger *local_38;
  uint8 *local_30;
  internal_abi_Type *local_28;
  string *psStack_20;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: go.uber.org/zap.SugaredLogger * log@[???]
                       Unresolved local var: bool exist@[???]
                       Unresolved local var: string realIp@[???]
                       Unresolved local var: string hostname@[???]
                       Unresolved local var: string requestId@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: string apiKeyPart@[???]
                       Unresolved local var: string model@[???]
                       Unresolved local var: string apiKeyName@[???] */
  pvVar6 = c.data;
  prVar2 = c.tab;
  uVar7 = 0;
  uVar8 = 0;
  while (local_68 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_40 = (go_uber_org_zap_SugaredLogger *)go.uber.org/zap::go_uber_org_zap_S();
  if (prVar2 == (runtime_itab *)0x0) {
    return (go_uber_org_zap_SugaredLogger *)local_40;
  }
  bVar1 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(c);
  if (bVar1) {
    return (go_uber_org_zap_SugaredLogger *)local_40;
  }
  iVar3 = (*(code *)prVar2[10].inter)(pvVar6);
  sVar9.len = 9;
  sVar9.str = "X-Real-IP";
  sVar9 = net/textproto::net_textproto_MIMEHeader_Get
                    (*(net_textproto_MIMEHeader *)(iVar3 + 0x38),sVar9);
  if (sVar9.len == 0) {
    sVar9 = (string)(*(code *)prVar2[2].inter)(pvVar6);
    local_28 = &string___String_type;
    psStack_20 = &gostr_ip;
    local_18 = (internal_abi_Type *)uVar7;
    pvStack_10 = (unsafe_Pointer)uVar8;
    pvStack_10 = runtime::runtime_convTstring(sVar9);
    local_18 = &string___String_type;
    _Var15.len = 2;
    _Var15.array = (interface___ *)&local_28;
    _Var15.cap = 2;
    local_38 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_40,_Var15);
  }
  else {
    local_28 = &string___String_type;
    psStack_20 = &gostr_ip;
    local_18 = (internal_abi_Type *)uVar7;
    pvStack_10 = (unsafe_Pointer)uVar8;
    pvStack_10 = runtime::runtime_convTstring(sVar9);
    local_18 = &string___String_type;
    _Var14.len = 2;
    _Var14.array = (interface___ *)&local_28;
    _Var14.cap = 2;
    local_38 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_40,_Var14);
  }
  mVar13 = os::os_hostname();
  local_28 = &string___String_type;
  psStack_20 = &gostr_hostname;
  local_18 = (internal_abi_Type *)uVar7;
  pvStack_10 = (unsafe_Pointer)uVar8;
  pvStack_10 = runtime::runtime_convTstring((string)mVar13.name);
  local_18 = &string___String_type;
  _Var16.len = 2;
  _Var16.array = (interface___ *)&local_28;
  _Var16.cap = 2;
  local_38 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_38,_Var16);
  sVar10 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c);
  local_28 = &string___String_type;
  psStack_20 = &gostr_request_id;
  local_18 = (internal_abi_Type *)uVar7;
  pvStack_10 = (unsafe_Pointer)uVar8;
  pvStack_10 = runtime::runtime_convTstring((string)sVar10);
  local_18 = &string___String_type;
  _Var17.len = 2;
  _Var17.array = (interface___ *)&local_28;
  _Var17.cap = 2;
  local_38 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_38,_Var17);
  auVar11 = (*(code *)prVar2[3].fun[0])(pvVar6,"api-key",7);
  if (extraout_CL == '\0') {
    return (go_uber_org_zap_SugaredLogger *)local_38;
  }
  if (auVar11._0_8_ != &string___String_type) {
    return (go_uber_org_zap_SugaredLogger *)local_38;
  }
  iVar3 = auVar11._8_8_[1];
  if (0xf < iVar3) {
    iVar3 = 0x10;
  }
  local_28 = &string___String_type;
  psStack_20 = &gostr_api_key;
  val.len = iVar3;
  val.str = (char *)*auVar11._8_8_;
  local_18 = (internal_abi_Type *)uVar7;
  pvStack_10 = (unsafe_Pointer)uVar8;
  pvStack_10 = runtime::runtime_convTstring(val);
  local_18 = &string___String_type;
  _Var18.len = 2;
  _Var18.array = (interface___ *)&local_28;
  _Var18.cap = 2;
  local_38 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_38,_Var18);
  sVar10 = app/internal/pkg/intid::app_internal_pkg_intid_ModelString(c);
  local_28 = &string___String_type;
  psStack_20 = &gostr_model;
  local_18 = (internal_abi_Type *)uVar7;
  pvStack_10 = (unsafe_Pointer)uVar8;
  pvStack_10 = runtime::runtime_convTstring((string)sVar10);
  local_18 = &string___String_type;
  _Var19.len = 2;
  _Var19.array = (interface___ *)&local_28;
  _Var19.cap = 2;
  local_38 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_38,_Var19);
  sVar10 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyNameString(c);
  local_30 = sVar10.str;
  iVar4 = runtime::runtime_countrunes((string)sVar10);
  if (iVar4 < 4) {
    val_00.len = sVar10.len;
    val_00.str = (char *)local_30;
  }
  else {
    s.len = sVar10.len;
    s.str = (char *)local_30;
    _Var12 = runtime::runtime_stringtoslicerune((int32 (*) [32])local_c0,s);
    if ((uint)_Var12.cap < 4) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceAcap(_Var12.array,_Var12.len,4);
    }
    a.len = 4;
    a.array = _Var12.array;
    a.cap = _Var12.cap;
    val_00 = runtime::runtime_slicerunetostring((runtime_tmpBuf *)0x0,a);
  }
  local_28 = &string___String_type;
  psStack_20 = &gostr_api_key_name;
  local_18 = (internal_abi_Type *)uVar7;
  pvStack_10 = (unsafe_Pointer)uVar8;
  pvStack_10 = runtime::runtime_convTstring(val_00);
  local_18 = &string___String_type;
  _Var20.len = 2;
  _Var20.array = (interface___ *)&local_28;
  _Var20.cap = 2;
  pgVar5 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_38,_Var20);
  return (go_uber_org_zap_SugaredLogger *)pgVar5;
}

