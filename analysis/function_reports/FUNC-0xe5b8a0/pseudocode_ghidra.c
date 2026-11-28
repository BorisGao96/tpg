// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).InitProxyParam.func1  (FUNC-0xe5b8a0, entry 0xe5b8a0)


/* WARNING: Removing unreachable block (ram,0x00e5bec9) */
/* WARNING: Removing unreachable block (ram,0x00e5bb62) */
/* WARNING: Removing unreachable block (ram,0x00e5ba80) */
/* WARNING: Removing unreachable block (ram,0x00e5bad7) */
/* WARNING: Removing unreachable block (ram,0x00e5bbc2) */
/* WARNING: Removing unreachable block (ram,0x00e5bf28) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).InitProxyParam.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f2410 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_init_param.go:297
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).InitProxyParam.func1(struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__InitProxyParam_func1
               (struct___F_uintptr__X0_map_string_string__ *_context)

{
  uint uVar1;
  string sVar2;
  string sVar3;
  string sVar4;
  github_com_google_uuid_UUID uuid;
  char cVar5;
  int in_RAX;
  net_textproto_MIMEHeader prVar6;
  int iVar7;
  undefined8 *puVar8;
  char *pcVar9;
  unsafe_Pointer pvVar10;
  net_url_Values prVar11;
  undefined8 in_RBX;
  uint uVar12;
  undefined8 extraout_RBX;
  bool bVar13;
  undefined8 uVar14;
  undefined8 uVar15;
  string sVar16;
  undefined1 auVar17 [16];
  string sVar18;
  string s;
  string s_00;
  string val;
  undefined1 auVar19 [16];
  string sVar20;
  string val_00;
  string s_01;
  __uint8 dst;
  string s_02;
  string s_03;
  string ky;
  string s_04;
  string sVar21;
  string sVar22;
  string sVar23;
  string sVar24;
  string sVar25;
  multireturn_unsafe_Pointer_bool_ mVar26;
  int iStack0000000000000008;
  undefined8 uStack0000000000000010;
  undefined8 in_stack_fffffffffffffed8;
  undefined8 in_stack_fffffffffffffee0;
  undefined1 auStack_a8 [12];
  undefined4 local_9c;
  undefined4 uStack_98;
  undefined4 uStack_94;
  undefined4 uStack_90;
  undefined4 uStack_8c;
  undefined8 local_88;
  undefined8 uStack_80;
  char *local_78;
  int *local_70;
  char *local_68;
  char *local_60;
  map_string_string local_58;
  char *local_50;
  runtime_hmap *local_48;
  runtime_hmap *local_40;
  string (*local_38) [1];
  runtime_hmap *local_30;
  string (*local_28) [1];
  string (*local_20) [1];
  char *local_18;
  char *local_10;
  
  uVar14 = 0;
  uVar15 = 0;
  iStack0000000000000008 = in_RAX;
  uStack0000000000000010 = in_RBX;
                    /* Unresolved local var: map[string]string pathModels@[???]
                       Unresolved local var: bool ok@[???]
                       Unresolved local var: string requestId@[???]
                       Unresolved local var: string realIp@[???]
                       Unresolved local var: string clientIp@[???]
                       Unresolved local var: string requestApiKey@[???]
                       Unresolved local var: string path@[???]
                       Unresolved local var: string model@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (auStack_a8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_58 = _context->X0;
  prVar6 = (net_textproto_MIMEHeader)
           (**(code **)(iStack0000000000000008 + 0xb0))(uStack0000000000000010);
  sVar16.len = 0xc;
  sVar16.str = "X-Request-ID";
  sVar16 = net/textproto::net_textproto_MIMEHeader_Get(prVar6,sVar16);
  if (sVar16.len == 0) {
    prVar6 = (net_textproto_MIMEHeader)
             (**(code **)(iStack0000000000000008 + 0xb0))(uStack0000000000000010);
    sVar18.len = 8;
    sVar18.str = "TRACE-ID";
    sVar16 = net/textproto::net_textproto_MIMEHeader_Get(prVar6,sVar18);
    if (sVar16.len == 0) {
      github.com/google/uuid::github_com_google_uuid_NewUUID();
                    /* Unresolved local var: uint8[36] buf@[???] */
      local_9c = (undefined4)uVar14;
      uStack_94 = (undefined4)((uint)uVar14 >> 0x20);
      uStack_90 = (undefined4)uVar15;
      uStack_8c = (undefined4)((uint)uVar15 >> 0x20);
      uuid[8] = (char)in_stack_fffffffffffffee0;
      uuid[9] = (char)((uint)in_stack_fffffffffffffee0 >> 8);
      uuid[10] = (char)((uint)in_stack_fffffffffffffee0 >> 0x10);
      uuid[0xb] = (char)((uint)in_stack_fffffffffffffee0 >> 0x18);
      uuid[0xc] = (char)((uint)in_stack_fffffffffffffee0 >> 0x20);
      uuid[0xd] = (char)((uint)in_stack_fffffffffffffee0 >> 0x28);
      uuid[0xe] = (char)((uint)in_stack_fffffffffffffee0 >> 0x30);
      uuid[0xf] = (char)((uint)in_stack_fffffffffffffee0 >> 0x38);
      uuid[0] = (char)in_stack_fffffffffffffed8;
      uuid[1] = (char)((uint)in_stack_fffffffffffffed8 >> 8);
      uuid[2] = (char)((uint)in_stack_fffffffffffffed8 >> 0x10);
      uuid[3] = (char)((uint)in_stack_fffffffffffffed8 >> 0x18);
      uuid[4] = (char)((uint)in_stack_fffffffffffffed8 >> 0x20);
      uuid[5] = (char)((uint)in_stack_fffffffffffffed8 >> 0x28);
      uuid[6] = (char)((uint)in_stack_fffffffffffffed8 >> 0x30);
      uuid[7] = (char)((uint)in_stack_fffffffffffffed8 >> 0x38);
      dst.len = 0x24;
      dst.array = (uint8 *)&local_9c;
      dst.cap = 0x24;
      uStack_98 = local_9c;
      local_88 = uVar14;
      uStack_80 = uVar15;
      github.com/google/uuid::github_com_google_uuid_encodeHex(dst,uuid);
      sVar16 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,(uint8 *)&local_9c,0x24);
    }
  }
  local_68 = sVar16.str;
  auVar17 = (**(code **)(iStack0000000000000008 + 0x40))(uStack0000000000000010);
  local_60 = auVar17._0_8_;
  prVar6 = (net_textproto_MIMEHeader)
           (**(code **)(iStack0000000000000008 + 0xb0))(uStack0000000000000010);
  sVar21.len = 9;
  sVar21.str = "X-Real-IP";
  sVar18 = net/textproto::net_textproto_MIMEHeader_Get(prVar6,sVar21);
  sVar21.str = sVar18.len;
  local_10 = sVar18.str;
  iVar7 = (**(code **)(iStack0000000000000008 + 0x140))(uStack0000000000000010);
  local_40 = *(runtime_hmap **)(iVar7 + 0x38);
  s.len = 9;
  s.str = "X-Real-IP";
  sVar18 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_18 = sVar18.str;
  local_20 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  iVar7 = auVar17._8_8_;
  if (sVar21.str != 0) {
    iVar7 = sVar21.str;
  }
  (*local_20)[0].len = iVar7;
  pcVar9 = local_60;
  if (sVar21.str != 0) {
    pcVar9 = local_10;
  }
  (*local_20)[0].str = pcVar9;
  s_02.len = sVar18.len;
  s_02.str = local_18;
  puVar8 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_40,s_02);
  puVar8[1] = 1;
  puVar8[2] = 1;
  *puVar8 = local_20;
  iVar7 = (**(code **)(iStack0000000000000008 + 0x140))(uStack0000000000000010);
  local_48 = *(runtime_hmap **)(iVar7 + 0x38);
  s_00.len = 0xc;
  s_00.str = "X-Request-ID";
  sVar18 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_10 = sVar18.str;
  local_28 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_28)[0].len = sVar16.len;
  (*local_28)[0].str = local_68;
  s_03.len = sVar18.len;
  s_03.str = local_10;
  puVar8 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_48,s_03);
  puVar8[1] = 1;
  puVar8[2] = 1;
  *puVar8 = local_28;
  prVar6 = (net_textproto_MIMEHeader)
           (**(code **)(iStack0000000000000008 + 0xb0))(uStack0000000000000010);
  sVar22.len = 0xd;
  sVar22.str = "Authorization";
  val = net/textproto::net_textproto_MIMEHeader_Get(prVar6,sVar22);
  if (val.len < 7) {
    cVar5 = '\0';
  }
  else {
    local_78 = val.str;
    cVar5 = runtime::runtime_memequal(val.str,"Bearer ",7);
    val.len = val.len;
    val.str = local_78;
  }
  uVar12 = val.len;
  pcVar9 = val.str;
  if (cVar5 != '\0') {
    if (uVar12 < 7) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceB(7,uVar12,uVar12);
    }
    val.len = uVar12 - 7;
    val.str = pcVar9 + ((dword)((int)-(uVar12 - 7) >> 0x3f) & 7);
  }
  pvVar10 = runtime::runtime_convTstring(val);
  (**(code **)(iStack0000000000000008 + 0x170))
            (uStack0000000000000010,"api-key",7,&string___String_type,pvVar10);
  auVar17 = (**(code **)(iStack0000000000000008 + 0x140))(uStack0000000000000010);
  iVar7 = *(int *)(auVar17._0_8_ + 0x10);
  uVar12 = *(uint *)(iVar7 + 0x40);
  local_70 = *(int **)(iVar7 + 0x38);
  if (uVar12 == 0) {
    auVar19._8_8_ = 0;
    auVar19._0_8_ = auVar17._8_8_;
    auVar19 = auVar19 << 0x40;
  }
  else {
    auVar19 = runtime::runtime_memequal((int)local_70 + (uVar12 - 1),"/",1);
  }
  if (auVar19[0] != '\0') {
    uVar1 = uVar12 - 1;
    bVar13 = uVar12 < uVar1;
    uVar12 = uVar1;
    if (bVar13) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceAlen(auVar19._0_8_,auVar19._8_8_,uVar1);
    }
  }
  ky.len = uVar12;
  ky.str = (char *)local_70;
  mVar26 = runtime::runtime_mapaccess2_faststr(&map_string_string___Map_type,local_58,ky);
  sVar20.len._1_7_ = (int7)((uint)extraout_RBX >> 8);
  sVar20.len._0_1_ = mVar26.~r1;
  sVar20.str = *(char **)mVar26.~r0;
  iVar7 = *(int *)((int)mVar26.~r0 + 8);
  if (mVar26.~r1 == false) {
    iVar7 = (**(code **)(iStack0000000000000008 + 0x140))(uStack0000000000000010);
    prVar11 = net/url::net_url___URL__Query(*(net_url_URL **)(iVar7 + 0x10));
    sVar23.len = 8;
    sVar23.str = "ref_prom";
    sVar20 = net/url::net_url_Values_Get(prVar11,sVar23);
    if (sVar20.len == 0) {
      iVar7 = (**(code **)(iStack0000000000000008 + 0x140))(uStack0000000000000010);
      sVar24.len = 8;
      sVar24.str = "Ref-Prom";
      sVar20 = net/textproto::net_textproto_MIMEHeader_Get
                         (*(net_textproto_MIMEHeader *)(iVar7 + 0x38),sVar24);
    }
    iVar7 = sVar20.len;
  }
  pcVar9 = sVar20.str;
  sVar4.len = iVar7;
  sVar4.str = pcVar9;
  sVar3.len = iVar7;
  sVar3.str = pcVar9;
  sVar2.len = iVar7;
  sVar2.str = pcVar9;
  val_00.len = iVar7;
  val_00.str = pcVar9;
  if ((((uVar12 == 0xd) && (val_00 = sVar2, *local_70 == 0x736c6c612f31762f)) &&
      (val_00 = sVar3, (sdword)local_70[1] == 0x63726165)) &&
     (val_00 = sVar4, *(char *)((int)local_70 + 0xc) == 'h')) {
    iVar7 = (**(code **)(iStack0000000000000008 + 0x140))(uStack0000000000000010);
    prVar11 = net/url::net_url___URL__Query(*(net_url_URL **)(iVar7 + 0x10));
    sVar25.len = 4;
    sVar25.str = "plan";
    val_00 = net/url::net_url_Values_Get(prVar11,sVar25);
  }
  local_50 = val_00.str;
  if (val_00.len != 0) {
    pvVar10 = runtime::runtime_convTstring(val_00);
    (**(code **)(iStack0000000000000008 + 0x170))
              (uStack0000000000000010,"model",5,&string___String_type,pvVar10);
    iVar7 = (**(code **)(iStack0000000000000008 + 0x140))(uStack0000000000000010);
    local_30 = *(runtime_hmap **)(iVar7 + 0x38);
    s_01.len = 8;
    s_01.str = "Ref-Prom";
    sVar16 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_01);
    local_10 = sVar16.str;
    local_38 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_38)[0].len = val_00.len;
    (*local_38)[0].str = local_50;
    s_04.len = sVar16.len;
    s_04.str = local_10;
    puVar8 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,local_30,s_04);
    puVar8[1] = 1;
    puVar8[2] = 1;
    *puVar8 = local_38;
  }
  return;
}

