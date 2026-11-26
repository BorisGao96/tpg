// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).freqLimitFunc  (FUNC-0xe46680, entry 0xe46680)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).freqLimitFunc(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string userKey, string model, int64
   maxToken, int64 requestsPerMin, int64 tokensPerMin, string rpmResponseStr, string tpmResponseStr,
   int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f0e98 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_freq_limit.go:196
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).freqLimitFunc(8, struct? {8, 8}, struct? {8, 8},
   struct? {8, 8}, 8, 8, 8, ...) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware) freqLimitFunc(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::app_internal_router_middleware___middleware__freqLimitFunc
          (app_internal_router_middleware_middleware *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  string a1;
  string a1_00;
  string a1_01;
  string a1_02;
  string a1_03;
  string a1_04;
  string a0;
  string a0_00;
  string a0_01;
  string a0_02;
  string sVar1;
  string sVar2;
  string sVar3;
  string sVar4;
  string sVar5;
  string sVar6;
  string sVar7;
  string sVar8;
  string sVar9;
  string sVar10;
  string sVar11;
  string sVar12;
  unsafe_Pointer pvVar13;
  uint64 val;
  go_uber_org_zap_SugaredLogger *self_00;
  void *in_RCX;
  uint64 val_00;
  runtime_itab *in_RBX;
  int in_RSI;
  char *in_RDI;
  char *in_R8;
  int in_R9;
  int in_R10;
  uint64 in_R11;
  double dVar14;
  double dVar15;
  internal_abi_Type *piVar16;
  undefined8 uVar17;
  string sVar18;
  string format;
  string format_00;
  multireturn_time_Duration_error_ mVar19;
  multireturn_int_int_string_ mVar20;
  multireturn_int_int_string_ mVar21;
  multireturn_int_int_string_ mVar22;
  string a1_05;
  string a1_06;
  string a1_07;
  string a1_08;
  string a1_09;
  string a0_03;
  string a0_04;
  string a0_05;
  string a0_06;
  string a0_07;
  string a0_08;
  string a0_09;
  string a0_10;
  __any a;
  __any a_00;
  app_internal_router_middleware_middleware *self_spill;
  undefined1 in_stack_00000010 [16];
  undefined1 in_stack_00000020 [16];
  app_internal_router_middleware_middleware *paStack0000000000000030;
  runtime_itab *prStack0000000000000038;
  void *pvStack0000000000000040;
  char *pcStack0000000000000048;
  int iStack0000000000000050;
  char *pcStack0000000000000058;
  int iStack0000000000000060;
  int iStack0000000000000068;
  uint64 uStack0000000000000070;
  char *in_stack_ffffffffffffff28;
  int in_stack_ffffffffffffff30;
  char *in_stack_ffffffffffffff38;
  int in_stack_ffffffffffffff40;
  go_uber_org_zap_SugaredLogger *local_58;
  char *local_50;
  internal_abi_Type *local_48;
  unsafe_Pointer pvStack_40;
  internal_abi_Type *local_38;
  unsafe_Pointer pvStack_30;
  internal_abi_Type *local_28;
  unsafe_Pointer pvStack_20;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
  piVar16 = (internal_abi_Type *)0x0;
  uVar17 = 0;
  paStack0000000000000030 = self;
  pvStack0000000000000040 = in_RCX;
  prStack0000000000000038 = in_RBX;
  iStack0000000000000050 = in_RSI;
  pcStack0000000000000048 = in_RDI;
  pcStack0000000000000058 = in_R8;
  iStack0000000000000060 = in_R9;
  iStack0000000000000068 = in_R10;
  uStack0000000000000070 = in_R11;
                    /* Unresolved local var: int64 rpmValInt@[???]
                       Unresolved local var: float64 rpmVal@[???]
                       Unresolved local var: time.Duration ttl@[???]
                       Unresolved local var: int64 tpmValInt@[???]
                       Unresolved local var: float64 tpmVal@[???]
                       Unresolved local var: error err2@[???] */
  while (&local_58 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  a1_05.len = iStack0000000000000050;
  a1_05.str = pcStack0000000000000048;
  a0_03.len = 0xf;
  a0_03.str = "freq_limit_new_";
  sVar18 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_03,a1_05);
  local_50 = sVar18.str;
  a0.len = iStack0000000000000060;
  a0.str = pcStack0000000000000058;
  a1_06.len = 4;
  a1_06.str = "_rpm";
  runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1_06);
  dVar14 = 1.0;
  sVar1.len = in_stack_ffffffffffffff30;
  sVar1.str = in_stack_ffffffffffffff28;
  sVar9.len = in_stack_ffffffffffffff40;
  sVar9.str = in_stack_ffffffffffffff38;
  (*((paStack0000000000000030->cache).tab)->ZIncrBy)
            ((paStack0000000000000030->cache).data,sVar1,1.0,sVar9);
  sVar18.len = iStack0000000000000050;
  sVar18.str = pcStack0000000000000048;
  a0_04.len = 0xf;
  a0_04.str = "freq_limit_new_";
  runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_04,sVar18);
  sVar2.len = in_stack_ffffffffffffff30;
  sVar2.str = in_stack_ffffffffffffff28;
  mVar19 = (*((paStack0000000000000030->cache).tab)->TTL)
                     ((paStack0000000000000030->cache).data,sVar2);
  if ((mVar19.~r1.tab == (error_itab *)0x0) && (mVar19.~r0 == -1)) {
    a1.len = iStack0000000000000050;
    a1.str = pcStack0000000000000048;
    a0_05.len = 0xf;
    a0_05.str = "freq_limit_new_";
    sVar18 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_05,a1);
    sVar3.len = in_stack_ffffffffffffff30;
    sVar3.str = in_stack_ffffffffffffff28;
    (*((paStack0000000000000030->cache).tab)->Expire)
              ((paStack0000000000000030->cache).data,sVar3,(time_Duration)sVar18.str);
  }
  a1_00.len = iStack0000000000000050;
  a1_00.str = pcStack0000000000000048;
  a0_06.len = 0xf;
  a0_06.str = "freq_limit_new_";
  sVar18 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_06,a1_00);
  local_50 = sVar18.str;
  a0_00.len = iStack0000000000000060;
  a0_00.str = pcStack0000000000000058;
  a1_07.len = 4;
  a1_07.str = "_tpm";
  runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,a1_07);
  dVar15 = (double)iStack0000000000000068;
  sVar4.len = in_stack_ffffffffffffff30;
  sVar4.str = in_stack_ffffffffffffff28;
  sVar10.len = in_stack_ffffffffffffff40;
  sVar10.str = in_stack_ffffffffffffff38;
  (*((paStack0000000000000030->cache).tab)->ZIncrBy)
            ((paStack0000000000000030->cache).data,sVar4,(float64)dVar15,sVar10);
  a1_01.len = iStack0000000000000050;
  a1_01.str = pcStack0000000000000048;
  a0_07.len = 0xf;
  a0_07.str = "freq_limit_new_";
  runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_07,a1_01);
  sVar5.len = in_stack_ffffffffffffff30;
  sVar5.str = in_stack_ffffffffffffff28;
  mVar19 = (*((paStack0000000000000030->cache).tab)->TTL)
                     ((paStack0000000000000030->cache).data,sVar5);
  val_00 = 0;
  if (dVar14 != 0.0) {
    val_00 = (int)dVar14;
  }
  if (NAN(dVar14)) {
    val_00 = (int)dVar14;
  }
  if ((mVar19.~r1.tab == (error_itab *)0x0) && (mVar19.~r0 == -1)) {
    a1_02.len = iStack0000000000000050;
    a1_02.str = pcStack0000000000000048;
    a0_08.len = 0xf;
    a0_08.str = "freq_limit_new_";
    sVar18 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_08,a1_02);
    sVar6.len = in_stack_ffffffffffffff30;
    sVar6.str = in_stack_ffffffffffffff28;
    (*((paStack0000000000000030->cache).tab)->Expire)
              ((paStack0000000000000030->cache).data,sVar6,(time_Duration)sVar18.str);
  }
  pvVar13 = runtime::runtime_convT64(val_00);
  (**(code **)&prStack0000000000000038[0xb].hash)
            (pvStack0000000000000040,"current_rpm",0xb,&int___Int_type,pvVar13);
  val = 0;
  if (dVar15 != 0.0) {
    val = (int)dVar15;
  }
  if (NAN(dVar15)) {
    val = (int)dVar15;
  }
  pvVar13 = runtime::runtime_convT64(val);
  (**(code **)&prStack0000000000000038[0xb].hash)
            (pvStack0000000000000040,"current_tpm",0xb,&int___Int_type,pvVar13);
  if (((int)uStack0000000000000070 < (int)val_00) || ((int)self_spill < (int)val)) {
    a1_03.len = iStack0000000000000050;
    a1_03.str = pcStack0000000000000048;
    a0_09.len = 0xf;
    a0_09.str = "freq_limit_new_";
    sVar18 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_09,a1_03);
    local_50 = sVar18.str;
    a0_01.len = iStack0000000000000060;
    a0_01.str = pcStack0000000000000058;
    a1_08.len = 4;
    a1_08.str = "_rpm";
    runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_01,a1_08);
    sVar7.len = in_stack_ffffffffffffff30;
    sVar7.str = in_stack_ffffffffffffff28;
    sVar11.len = in_stack_ffffffffffffff40;
    sVar11.str = in_stack_ffffffffffffff38;
    (*((paStack0000000000000030->cache).tab)->ZIncrBy)
              ((paStack0000000000000030->cache).data,sVar7,-1.0,sVar11);
    a1_04.len = iStack0000000000000050;
    a1_04.str = pcStack0000000000000048;
    a0_10.len = 0xf;
    a0_10.str = "freq_limit_new_";
    sVar18 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_10,a1_04);
    local_50 = sVar18.str;
    a0_02.len = iStack0000000000000060;
    a0_02.str = pcStack0000000000000058;
    a1_09.len = 4;
    a1_09.str = "_tpm";
    runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_02,a1_09);
    sVar8.len = in_stack_ffffffffffffff30;
    sVar8.str = in_stack_ffffffffffffff28;
    sVar12.len = in_stack_ffffffffffffff40;
    sVar12.str = in_stack_ffffffffffffff38;
    (*((paStack0000000000000030->cache).tab)->ZIncrBy)
              ((paStack0000000000000030->cache).data,sVar8,(float64)(double)-iStack0000000000000068,
               sVar12);
    if ((int)uStack0000000000000070 < (int)val_00) {
      (**(code **)&prStack0000000000000038[0xb].hash)
                (pvStack0000000000000040,"freq_limit_hit_metrics",0x16,&string___String_type,
                 &gostr_rpm);
      c_00.data = pvStack0000000000000040;
      c_00.tab = prStack0000000000000038;
      local_58 = (go_uber_org_zap_SugaredLogger *)
                 app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_00);
      local_28 = piVar16;
      pvStack_20 = (unsafe_Pointer)uVar17;
      local_18 = piVar16;
      pvStack_10 = (unsafe_Pointer)uVar17;
      pvStack_20 = runtime::runtime_convT64(val_00);
      local_28 = &int64___Int64_type;
      pvStack_10 = runtime::runtime_convT64(uStack0000000000000070);
      local_18 = &int64___Int64_type;
      format_00.len = 0x1e;
      format_00.str = "hit minute req limit new %d %d";
      a_00.len = 2;
      a_00.array = (any *)&local_28;
      a_00.cap = 2;
      sVar18 = fmt::fmt_Sprintf(format_00,a_00);
      local_38 = piVar16;
      pvStack_30 = (unsafe_Pointer)uVar17;
      pvStack_30 = runtime::runtime_convTstring(sVar18);
      local_38 = &string___String_type;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_58);
      mVar21.~r1 = 0x3ed;
      mVar21.~r0 = 0x1ad;
      mVar21.~r2 = (string)in_stack_00000010;
      return mVar21;
    }
    if ((int)self_spill < (int)val) {
      (**(code **)&prStack0000000000000038[0xb].hash)
                (pvStack0000000000000040,"freq_limit_hit_metrics",0x16,&string___String_type,
                 &gostr_tpm);
      c.data = pvStack0000000000000040;
      c.tab = prStack0000000000000038;
      self_00 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
      local_28 = piVar16;
      pvStack_20 = (unsafe_Pointer)uVar17;
      local_18 = piVar16;
      pvStack_10 = (unsafe_Pointer)uVar17;
      pvStack_20 = runtime::runtime_convT64(val);
      local_28 = &int64___Int64_type;
      pvStack_10 = runtime::runtime_convT64((uint64)self_spill);
      local_18 = &int64___Int64_type;
      format.len = 0x20;
      format.str = "hit minute token limit new %d %d";
      a.len = 2;
      a.array = (any *)&local_28;
      a.cap = 2;
      sVar18 = fmt::fmt_Sprintf(format,a);
      local_48 = piVar16;
      pvStack_40 = (unsafe_Pointer)uVar17;
      pvStack_40 = runtime::runtime_convTstring(sVar18);
      local_48 = &string___String_type;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(self_00);
      mVar20.~r1 = 0x3ed;
      mVar20.~r0 = 0x1ad;
      mVar20.~r2 = (string)in_stack_00000020;
      return mVar20;
    }
  }
  mVar22.~r2 = (string)ZEXT816(0);
  mVar22.~r0 = 200;
  mVar22.~r1 = 0;
  return mVar22;
}

