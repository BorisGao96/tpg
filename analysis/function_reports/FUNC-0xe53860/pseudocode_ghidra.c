// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkApikeyLimitForModerations  (FUNC-0xe53860, entry 0xe53860)


/* WARNING: Removing unreachable block (ram,0x00e53b13) */
/* WARNING: Removing unreachable block (ram,0x00e53cc4) */
/* WARNING: Removing unreachable block (ram,0x00e53a36) */
/* WARNING: Removing unreachable block (ram,0x00e53963) */
/* WARNING: Removing unreachable block (ram,0x00e53c03) */
/* WARNING: Removing unreachable block (ram,0x00e53cf8) */
/* WARNING: Removing unreachable block (ram,0x00e53b58) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkApikeyLimitForModerations(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f1c80 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_freq_limit.go:1192
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkApikeyLimitForModerations(8, struct? {8, 8})
   ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkApikeyLimitForModerations(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkApikeyLimitForModerations
          (app_internal_router_middleware_middleware *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar1;
  string sVar2;
  string a4;
  string sVar3;
  char cVar4;
  int iVar5;
  unsafe_Pointer pvVar6;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar7;
  string *psVar8;
  void *in_RCX;
  runtime_itab *prVar9;
  uint64 key;
  char *pcVar10;
  string *psVar11;
  char *pcVar12;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar13;
  app_internal_web_service_moderations_service_ModerationsParam *paVar14;
  double dVar15;
  undefined8 uVar16;
  undefined8 uVar17;
  io_Reader r;
  runtime_iface rVar18;
  undefined1 auVar19 [16];
  string val;
  string sVar20;
  string sVar21;
  time_Time tVar22;
  __string _Var23;
  multireturn_int64_error_ mVar24;
  multireturn_int_int_string_ mVar25;
  multireturn_int_int_string_ mVar26;
  multireturn_string_error_ mVar27;
  multireturn_int_int_string_ mVar28;
  multireturn_int_int_string_ mVar29;
  multireturn_int_int_string_ mVar30;
  multireturn___byte_error_ mVar31;
  string a1;
  string a1_00;
  string a1_01;
  runtime_iface i;
  string a0;
  __interface___ args;
  string sep;
  string a2;
  string a2_00;
  string a2_01;
  string a3;
  string a3_00;
  string a3_01;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_370 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffd10;
  unsafe_Pointer in_stack_fffffffffffffd18;
  string in_stack_fffffffffffffd20;
  undefined1 local_270 [48];
  uint local_240;
  int local_238;
  int local_230;
  uint64 local_228;
  int local_220;
  int local_218;
  int64 local_210;
  int local_208;
  char *local_200;
  uint64 local_1f8;
  int local_1f0;
  int local_1e8;
  int local_1e0;
  char *local_1d8;
  int local_1d0;
  int local_1c8;
  int local_1c0;
  string *local_1b8;
  char *local_1b0;
  bytes_Buffer *local_1a8;
  bytes_Buffer *local_1a0;
  uint8 *local_198;
  char *local_190;
  char *local_188;
  string *local_180;
  interface___ (*local_178) [2];
  char *local_170;
  int local_168;
  char *local_160;
  app_internal_web_service_moderations_service_ModerationsParam *local_158;
  runtime_itab *local_150;
  bytes_Buffer *pbStack_148;
  runtime_itab *local_140;
  bytes_Buffer *pbStack_138;
  uint local_130;
  int local_128;
  time_Location *local_120;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_118;
  undefined1 local_110 [40];
  string *local_e8;
  int local_e0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_90;
  undefined8 auStack_88 [16];
  
  uVar16 = 0;
  uVar17 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var:
                       app/internal/web/service/moderations_service.ModerationsParam * &reply@[???]
                       Unresolved local var: int64 requestsPerMin@[???]
                       Unresolved local var: int64 tokensPerMin@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: int tokens@[???]
                       Unresolved local var: int64 maxToken@[???]
                       Unresolved local var: int64 reqCount@[???]
                       Unresolved local var: int64 tokenCount@[???]
                       Unresolved local var: time.Duration lastTime@[???]
                       Unresolved local var: int64 timeNow@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string userKey@[???]
                       Unresolved local var: string inputStr@[???]
                       Unresolved local var: string availableStr@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: string * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (local_270 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar5 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar5 + 0x40) == 0) {
    local_1e8 = 0;
    local_1f0 = 0;
    local_198 = (uint8 *)0x0;
    peVar13 = extraout_RDI;
  }
  else {
    iVar5 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_160 = *(char **)(iVar5 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar5 + 0x40));
    r.data = local_160;
    mVar31 = io::io_ReadAll(r);
    peVar13 = mVar31.~r1.tab;
    local_1e8 = mVar31.~r0.cap;
    local_1f0 = mVar31.~r0.len;
    local_198 = mVar31.~r0.array;
  }
  local_168 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_1f0,local_1e8,peVar13);
  local_1a0 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_1a0->buf).len = local_1f0;
  (local_1a0->buf).cap = local_1e8;
  (local_1a0->buf).array = local_198;
  rVar18.data = local_1a0;
  rVar18.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar18 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar18);
  if (rVar18.tab == (runtime_itab *)0x0) {
    local_150 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_148 = local_1a0;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_150);
    prVar9 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_140 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_138 = local_1a0;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_140);
    prVar9 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_168 + 0x40) = prVar9;
  *(unsafe_Pointer *)(local_168 + 0x48) = pvVar6;
  local_158 = runtime::runtime_newobject
                        (&app/internal/web/service/moderations_service::
                          app_internal_web_service_moderations_service_ModerationsParam___Struct_type
                          .Type);
                    /* Unresolved local var: error err@[???] */
  auVar19 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/moderations_service::
                        _app_internal_web_service_moderations_service_ModerationsParam___Pointer_type
                       ,local_158);
  if (auVar19._0_8_ != 0) {
    auVar19 = (**(code **)(auVar19._0_8_ + 0x18))(auVar19._8_8_);
    local_1c0 = auVar19._8_8_;
    local_160 = auVar19._0_8_;
    auVar19 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    local_1c8 = auVar19._8_8_;
    local_170 = auVar19._0_8_;
    local_178 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    sVar21.len = local_1c0;
    sVar21.str = local_160;
    pvVar6 = runtime::runtime_convTstring(sVar21);
    (*local_178)[0].tab = (interface____itab *)&string___String_type;
    (*local_178)[0].data = pvVar6;
    val.len = local_1c8;
    val.str = local_170;
    pvVar6 = runtime::runtime_convTstring(val);
    (*local_178)[1].tab = (interface____itab *)&string___String_type;
    (*local_178)[1].data = pvVar6;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_178;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar25.~r1 = 0x3e9;
    mVar25.~r0 = 400;
    mVar25.~r2.len = 0x24;
    mVar25.~r2.str = (uint8 *)s__011199dc;
    return mVar25;
  }
  local_168 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  local_1a8 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_1a8->buf).len = local_1f0;
  (local_1a8->buf).cap = local_1e8;
  (local_1a8->buf).array = local_198;
  i.data = local_1a8;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar18 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar18.tab == (runtime_itab *)0x0) {
    local_150 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_148 = local_1a8;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_150);
    prVar9 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_140 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_138 = local_1a8;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_140);
    prVar9 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_168 + 0x40) = prVar9;
  *(unsafe_Pointer *)(local_168 + 0x48) = pvVar6;
  if ((local_158->Model).len == 0) {
    (local_158->Model).len = 0x1a;
    (local_158->Model).str = &DAT_0110b161;
  }
  pvVar6 = runtime::runtime_convTstring(local_158->Model);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"model",5,&string___String_type,pvVar6);
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_90 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar16;
  auStack_88[0] = uVar17;
  runtime::runtime_duffzero_00474382(auStack_88);
  vVar1.data = in_stack_fffffffffffffd18;
  vVar1.tab = in_stack_fffffffffffffd10;
  pmVar7 = (*((self->admManageApi).tab)->GetKeyInfo)
                     ((self->admManageApi).data,prStack0000000000000010,vVar1,
                      in_stack_fffffffffffffd20);
  local_90 = in_stack_fffffffffffffd10;
  runtime::runtime_duffcopy_004746d0(auStack_88,auStackY_370 + 0x88);
  local_118 = local_90;
  runtime::runtime_duffcopy_004746d0(local_110,auStack_88);
  if (pmVar7 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                 *)0x0) {
    local_1f8 = key;
    psVar8 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        key);
    mVar26.~r1 = local_1f8;
    mVar26.~r0 = 500;
    mVar26.~r2 = *psVar8;
    return mVar26;
  }
  local_1c0 = local_e0;
  iVar5 = 0;
  paVar14 = local_158;
  do {
    if (local_e0 <= iVar5) {
      local_200 = (char *)0x64;
      local_208 = 120000;
LAB_00e53f27:
      c_01.data = pvStack0000000000000018;
      c_01.tab = prStack0000000000000010;
      iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_AdmQidInt(c_01);
      sVar20 = strconv::strconv_FormatInt(iVar5,10);
                    /* Unresolved local var: string val@[???] */
      psVar11 = (local_158->Input).array;
      local_1c0 = (local_158->Input).len;
      iVar5 = 0;
      sVar21 = (string)ZEXT816(0);
      while( true ) {
        local_238 = sVar20.len;
        local_1b0 = sVar20.str;
        if (local_1c0 <= iVar5) break;
        local_1c8 = iVar5;
        local_180 = psVar11;
        sVar21 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,sVar21,*psVar11);
        sVar20.len = local_238;
        sVar20.str = local_1b0;
        psVar11 = local_180 + 1;
        iVar5 = local_1c8 + 1;
      }
      local_228 = runtime::runtime_countrunes(sVar21);
      pvVar6 = runtime::runtime_convT64(local_228);
      (**(code **)&prStack0000000000000010[0xb].hash)
                (pvStack0000000000000018,"prompt_tokens",0xd,&int___Int_type,pvVar6);
      tVar22 = time::time_Now();
      local_120 = tVar22.loc;
      local_128 = tVar22.ext;
      local_130 = tVar22.wall;
      if ((int)local_130 < 0) {
        iVar5 = ((local_130 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
      }
      else {
        iVar5 = local_128;
      }
      local_1e0 = (int)(sdword)((dword)tVar22.wall & 0x3fffffff) + iVar5 * 1000000000;
      local_230 = local_1e0 + -0x5e4dfc14c2e60000;
      a1.len = 1;
      a1.str = "_";
      a2.len = local_238;
      a2.str = local_1b0;
      a3.len = 7;
      a3.str = "_status";
      runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,local_158->Model,a1,a2,a3);
      sVar2.len = (int)in_stack_fffffffffffffd18;
      sVar2.str = (char *)in_stack_fffffffffffffd10;
      mVar27 = (*((self->cache).tab)->Get)((self->cache).data,sVar2);
      if (mVar27.~r0.len == 0) {
        pcVar10 = local_200;
        local_218 = local_208;
      }
      else {
        sep.len = 1;
        sep.str = "_";
        _Var23 = strings::strings_genSplit(mVar27.~r0,sep,0,-1);
        local_240 = _Var23.len;
        local_1b8 = _Var23.array;
        if (local_240 == 0) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex(0,0,0);
        }
        mVar24 = strconv::strconv_ParseInt(*local_1b8,10,0x40);
        local_210 = mVar24.~r0;
        if (local_240 < 2) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex(1,mVar24.~r1.tab,1);
        }
        mVar24 = strconv::strconv_ParseInt(local_1b8[1],10,0x40);
        local_220 = mVar24.~r0;
        if (local_240 < 3) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex(2,mVar24.~r1.tab,2);
        }
        mVar24 = strconv::strconv_ParseInt(local_1b8[2],10,0x40);
        dVar15 = (double)((local_1e0 - mVar24.~r0) + -0x5e4dfc14c2e60000) / 1000000000.0;
        iVar5 = (int)((double)(int)local_200 * dVar15);
        pcVar12 = (char *)(((SUB168(SEXT816(-0x7777777777777777) * SEXT816(iVar5),8) + iVar5 >> 5) -
                           (iVar5 >> 0x3f)) + local_210);
        iVar5 = (int)((double)local_208 * dVar15);
        iVar5 = ((SUB168(SEXT816(-0x7777777777777777) * SEXT816(iVar5),8) + iVar5 >> 5) -
                (iVar5 >> 0x3f)) + local_220;
        pcVar10 = local_200;
        if ((int)pcVar12 < (int)local_200) {
          pcVar10 = pcVar12;
        }
        local_218 = local_208;
        if (iVar5 < local_208) {
          local_218 = iVar5;
        }
      }
      if (0 < (int)pcVar10) {
        if ((int)local_228 <= local_218) {
          sVar21 = strconv::strconv_FormatInt((int64)(pcVar10 + -1),10);
          local_1c0 = sVar21.len;
          local_160 = sVar21.str;
          sVar21 = strconv::strconv_FormatInt(local_218 - local_228,10);
          local_1c8 = sVar21.len;
          local_170 = sVar21.str;
          sVar21 = strconv::strconv_FormatInt(local_230,10);
          local_1d0 = sVar21.len;
          local_188 = sVar21.str;
          a1_00.len = 1;
          a1_00.str = "_";
          a2_00.len = local_238;
          a2_00.str = local_1b0;
          a3_00.len = 7;
          a3_00.str = "_status";
          sVar21 = runtime::runtime_concatstring4
                             ((runtime_tmpBuf *)0x0,local_158->Model,a1_00,a2_00,a3_00);
          local_1d8 = (char *)sVar21.len;
          local_190 = sVar21.str;
          a4.len = local_1d0;
          a4.str = local_188;
          a1_01.len = 1;
          a1_01.str = "_";
          a0.len = local_1c0;
          a0.str = local_160;
          a2_01.len = local_1c8;
          a2_01.str = local_170;
          a3_01.len = 1;
          a3_01.str = "_";
          pcVar10 = local_188;
          iVar5 = local_1d0;
          runtime::runtime_concatstring5((runtime_tmpBuf *)0x0,a0,a1_01,a2_01,a3_01,a4);
          sVar3.len = iVar5;
          sVar3.str = pcVar10;
          (*((self->cache).tab)->Set)
                    ((self->cache).data,sVar3,in_stack_fffffffffffffd20,(time_Duration)local_190);
          mVar29.~r2 = (string)ZEXT816(0);
          mVar29.~r0 = 200;
          mVar29.~r1 = 0;
          return mVar29;
        }
        if (0 < (int)pcVar10) {
          mVar28.~r1 = 0x3ed;
          mVar28.~r0 = 0x1ad;
          mVar28.~r2.len = 0x27;
          mVar28.~r2.str = (uint8 *)s_api_key_token_0111e218;
          return mVar28;
        }
      }
      mVar30.~r1 = 0x3ed;
      mVar30.~r0 = 0x1ad;
      mVar30.~r2.len = 0x25;
      mVar30.~r2.str = (uint8 *)s_api_key_0111b260;
      return mVar30;
    }
    if ((paVar14->Model).len == local_e8->len) {
      local_1d8 = local_e8[1].str;
      local_1d0 = local_e8[1].len;
      local_1c8 = iVar5;
      local_180 = local_e8;
      cVar4 = runtime::runtime_memequal(local_e8->str,(paVar14->Model).str);
      if (cVar4 != '\0') {
        local_200 = local_1d8;
        local_208 = local_1d0;
        goto LAB_00e53f27;
      }
      iVar5 = local_1c8;
      local_e8 = local_180;
      local_e0 = local_1c0;
      paVar14 = local_158;
    }
    local_e8 = local_e8 + 2;
    iVar5 = iVar5 + 1;
  } while( true );
}

