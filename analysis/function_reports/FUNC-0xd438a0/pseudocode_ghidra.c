// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/robot_repo::app/internal/web/repository/api_repo/robot_repo.(*repo).SendMessage  (FUNC-0xd438a0, entry 0xd438a0)


/* WARNING: Removing unreachable block (ram,0x00d43d23) */
/* WARNING: Removing unreachable block (ram,0x00d43c4c) */
/* WARNING: Removing unreachable block (ram,0x00d43ae8) */
/* WARNING: Removing unreachable block (ram,0x00d43a08) */
/* WARNING: Removing unreachable block (ram,0x00d43a34) */
/* WARNING: Removing unreachable block (ram,0x00d43b58) */
/* WARNING: Removing unreachable block (ram,0x00d43c85) */
/* WARNING: Removing unreachable block (ram,0x00d43d5c) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/robot_repo.(*repo).SendMessage(app/internal/web/repository/api_repo/robot_repo.repo
   * r, context.Context ctx, string userType, string message, string groupID, error ~r0, error ~r0)
   Golang function info: {@address 021c9340 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/robot_repo/repo_result.go:55
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/robot_repo.(*repo).SendMessage(8, struct? {8, 8}, struct?
   {8, 8}, struct? {8, 8}, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) SendMessage(context.Context, string, string,
   string) error
   Golang method in type {@address 00fae4a0 *robot_repo.repo} */

error app/internal/web/repository/api_repo/robot_repo::
      app_internal_web_repository_api_repo_robot_repo___repo__SendMessage
                (app_internal_web_repository_api_repo_robot_repo_repo *self,context_Context param_2,
                string param_3,string param_4,string param_5)

{
  char cVar1;
  string *psVar2;
  bytes_Reader *pbVar3;
  undefined8 *puVar4;
  net_http_Response *pnVar5;
  unsafe_Pointer pvVar6;
  int iVar7;
  char *pcVar8;
  uint uVar9;
  error_itab *peVar10;
  bool bVar11;
  internal_abi_Type *piVar12;
  uint8 *puVar13;
  string sVar14;
  string sVar15;
  any v;
  context_Context ctx;
  string s;
  string s_00;
  string format;
  io_Reader r;
  error eVar16;
  string format_00;
  multireturn_net_http_Request___error_ mVar17;
  __string _Var18;
  multireturn_net_http_Response___error_ mVar19;
  __byte data;
  multireturn___byte_error_ mVar20;
  any v_00;
  string method;
  string url;
  __any a;
  __any a_00;
  __any a_01;
  __any a_02;
  io_Reader body;
  app_internal_web_repository_api_repo_robot_repo_repo *self_spill;
  context_Context param_2_spill;
  string param_3_spill;
  string param_4_spill;
  string param_5_spill;
  uint8 *local_c8;
  app_internal_web_repository_api_repo_robot_repo_groupRequest *local_c0;
  net_http_Request *local_b8;
  runtime_hmap *local_b0;
  runtime_hmap *local_a8;
  unsafe_Pointer local_a0;
  uint8 *local_98;
  char *local_90;
  unsafe_Pointer local_88;
  undefined8 *local_80;
  undefined8 *local_78;
  app_internal_web_repository_api_repo_robot_repo_gResponse *local_70;
  error local_68;
  internal_abi_Type *local_58;
  uint8 *puStack_50;
  undefined1 local_48 [24];
  internal_abi_Type *local_30;
  string *psStack_28;
  internal_abi_Type *local_20;
  string *psStack_18;
  internal_abi_Type *local_10;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/robot_repo.groupRequest * reqData@[???]
                       Unresolved local var: net/http.Request * req@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/robot_repo.gResponse * &resp@[???]
                       Unresolved local var: net/http.Response * res@[???]
                       Unresolved local var: string addr@[???]
                       Unresolved local var: []uint8 data@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: []uint8 retBytes@[???] */
  iVar7 = param_5.len;
  pcVar8 = param_5.str;
  piVar12 = (internal_abi_Type *)0x0;
  puVar13 = (uint8 *)0x0;
  while (&local_c8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_30 = &string___String_type;
  psStack_28 = &gostr_http___robot_so_qihoo_net;
  local_20 = &string___String_type;
  psStack_18 = &gostr_chatso;
  sVar14.len = 0x21;
  sVar14.str = "%s/360home/send_to_group/?from=%s";
  a.len = 2;
  a.array = (any *)&local_30;
  a.cap = 2;
  local_10 = piVar12;
  local_68.tab = (error_itab *)piVar12;
  local_68.data = puVar13;
  sVar14 = fmt::fmt_Sprintf(sVar14,a);
  local_90 = sVar14.str;
  cVar1 = (*(code *)(v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.tab)->fun[0])
                    (v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.data);
  local_c0 = runtime::runtime_newobject
                       (&app_internal_web_repository_api_repo_robot_repo_groupRequest___Struct_type.
                         Type);
  (local_c0->Type).len = 4;
  (local_c0->Type).str = "text";
  psVar2 = *runtime::runtime_newobject(&_1_string___Array_type.Type);
  if (cVar1 != '\0') {
    iVar7 = 0x10;
  }
  psVar2->len = iVar7;
  if (cVar1 != '\0') {
    pcVar8 = &DAT_010fed28;
  }
  psVar2->str = pcVar8;
  (local_c0->Groups).len = 1;
  (local_c0->Groups).cap = 1;
  (local_c0->Groups).array = psVar2;
  local_30 = piVar12;
  psStack_28 = (string *)puVar13;
  local_20 = piVar12;
  psStack_18 = (string *)puVar13;
  psStack_28 = runtime::runtime_convTstring(param_3);
  local_30 = &string___String_type;
  psStack_18 = runtime::runtime_convTstring(param_4);
  local_20 = &string___String_type;
  sVar15.len = 0x5a;
  sVar15.str = s_api__s__s_0113829c;
  a_00.len = 2;
  a_00.array = (any *)&local_30;
  a_00.cap = 2;
  sVar15 = fmt::fmt_Sprintf(sVar15,a_00);
  (local_c0->Message).Content = sVar15;
  v.data = local_c0;
  v.tab = (interface____itab *)
          &_app_internal_web_repository_api_repo_robot_repo_groupRequest___Pointer_type;
  mVar20 = encoding/json::encoding_json_Marshal(v);
  local_98 = mVar20.~r0.array;
  if (mVar20.~r1.tab != (error_itab *)0x0) {
    return mVar20.~r1;
  }
  pbVar3 = runtime::runtime_newobject(&bytes::bytes_Reader___Struct_type.Type);
  (pbVar3->s).len = mVar20.~r0.len;
  (pbVar3->s).cap = mVar20.~r0.cap;
  (pbVar3->s).array = local_98;
  pbVar3->i = 0;
  pbVar3->prevRune = -1;
  ctx.data = &runtime_zerobase;
  ctx.tab = (context_Context_itab *)
            &context::context_backgroundCtx__implements__context_Context__itab;
  method.len = 4;
  method.str = "POST";
  url.len = sVar14.len;
  url.str = local_90;
  body.data = pbVar3;
  body.tab = (io_Reader_itab *)&bytes::_bytes_Reader__implements__io_Reader__itab;
  mVar17 = net/http::net_http_NewRequestWithContext(ctx,method,url,body);
  local_a0 = mVar17.~r1.data;
  local_b8 = mVar17.~r0;
  if (mVar17.~r1.tab != (error_itab *)0x0) {
    return mVar17.~r1;
  }
  local_a8 = local_b8->Header;
  s.len = 0xd;
  s.str = "Authorization";
  sVar14 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_a8,sVar14);
  uVar9 = puVar4[1] + 1;
  psVar2 = (string *)*puVar4;
  if ((uint)puVar4[2] < uVar9) {
    local_78 = puVar4;
    _Var18 = runtime::runtime_growslice(psVar2,uVar9,puVar4[2],1,&string___String_type);
    uVar9 = _Var18.len;
    psVar2 = _Var18.array;
    local_78[2] = _Var18.cap;
    *local_78 = psVar2;
    puVar4 = local_78;
  }
  puVar4[1] = uVar9;
  psVar2[uVar9 - 1].len = 0x3e;
  psVar2[uVar9 - 1].str = &DAT_01131d71;
  local_b0 = local_b8->Header;
  s_00.len = 0xc;
  s_00.str = "Content-Type";
  sVar14 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_b0,sVar14);
  uVar9 = puVar4[1] + 1;
  psVar2 = (string *)*puVar4;
  if ((uint)puVar4[2] < uVar9) {
    local_80 = puVar4;
    _Var18 = runtime::runtime_growslice(psVar2,uVar9,puVar4[2],1,&string___String_type);
    uVar9 = _Var18.len;
    psVar2 = _Var18.array;
    local_80[2] = _Var18.cap;
    *local_80 = psVar2;
    puVar4 = local_80;
  }
  puVar4[1] = uVar9;
  psVar2[uVar9 - 1].len = 0x10;
  psVar2[uVar9 - 1].str = "application/json";
  pnVar5 = (net_http_Response *)0x0;
  peVar10 = (error_itab *)0x0;
  pvVar6 = local_a0;
  for (iVar7 = 0; iVar7 < 3; iVar7 = iVar7 + 1) {
    mVar19 = net/http::net_http___Client__do((net_http_Client *)net_http_DefaultClient,local_b8);
    pvVar6 = mVar19.~r1.data;
    peVar10 = mVar19.~r1.tab;
    pnVar5 = mVar19.~r0;
    if ((peVar10 == (error_itab *)0x0) && (pnVar5->StatusCode < 500)) break;
                    /* Unresolved local var: int i@[???] */
  }
  if (pnVar5 != (net_http_Response *)0x0) {
    local_48._16_8_ = (pnVar5->Body).data;
    local_48._8_8_ = (pnVar5->Body).tab;
    local_48._0_8_ = app_internal_web_repository_api_repo_robot_repo___repo__SendMessage_func1;
    local_10 = (internal_abi_Type *)local_48;
  }
  bVar11 = pnVar5 != (net_http_Response *)0x0;
  if (peVar10 != (error_itab *)0x0) {
    local_68.data = pvVar6;
    local_68.tab = peVar10;
    if (bVar11) {
      (*(code *)local_10->Size_)();
    }
    return local_68;
  }
  if (pnVar5->StatusCode != 200) {
    local_58 = piVar12;
    puStack_50 = puVar13;
    puStack_50 = runtime::runtime_convTstring(pnVar5->Status);
    local_58 = &string___String_type;
    format.len = 0x17;
    format.str = "send message failed, %s";
    a_01.len = 1;
    a_01.array = (any *)&local_58;
    a_01.cap = 1;
    local_68 = fmt::fmt_Errorf(format,a_01);
    if (bVar11) {
      (*(code *)local_10->Size_)();
    }
    return local_68;
  }
  local_88 = (pnVar5->Body).data;
  r.tab = (io_Reader_itab *)
          runtime::runtime_convI2I
                    (&io::io_Reader___Interface_type,(runtime_itab *)(pnVar5->Body).tab);
  r.data = local_88;
  mVar20 = io::io_ReadAll(r);
  data.cap = mVar20.~r0.cap;
  data.len = mVar20.~r0.len;
  local_c8 = mVar20.~r0.array;
  if (mVar20.~r1.tab != (error_itab *)0x0) {
    local_68 = mVar20.~r1;
    if (bVar11) {
      (*(code *)local_10->Size_)();
    }
    return local_68;
  }
                    /* Unresolved local var: error err@[???] */
  local_70 = runtime::runtime_newobject
                       (&app_internal_web_repository_api_repo_robot_repo_gResponse___Struct_type.
                         Type);
  (local_70->Message).str = (char *)0x0;
  data.array = local_c8;
  v_00.data = local_70;
  v_00.tab = (interface____itab *)
             &_app_internal_web_repository_api_repo_robot_repo_gResponse___Pointer_type;
  eVar16 = encoding/json::encoding_json_Unmarshal(data,v_00);
  if (eVar16.tab != (error_itab *)0x0) {
    local_68 = eVar16;
    if (bVar11) {
      (*(code *)local_10->Size_)();
    }
    return local_68;
  }
  if (local_70->Code == 0) {
    local_68.data = puVar13;
    local_68.tab = (error_itab *)piVar12;
    if (bVar11) {
      (*(code *)local_10->Size_)();
    }
    return local_68;
  }
  local_30 = piVar12;
  psStack_28 = (string *)puVar13;
  local_20 = piVar12;
  psStack_18 = (string *)puVar13;
  psStack_28 = runtime::runtime_convT64(local_70->Code);
  local_30 = &int___Int_type;
  psStack_18 = runtime::runtime_convTstring(local_70->Message);
  local_20 = &string___String_type;
  format_00.len = 0x1c;
  format_00.str = "send message failed, %d - %s";
  a_02.len = 2;
  a_02.array = (any *)&local_30;
  a_02.cap = 2;
  local_68 = fmt::fmt_Errorf(format_00,a_02);
  if (bVar11) {
    (*(code *)local_10->Size_)();
  }
  return local_68;
}

