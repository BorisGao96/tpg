// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).InitParam.func1  (FUNC-0xea1740, entry 0xea1740)


/* WARNING: Removing unreachable block (ram,0x00ea1a24) */
/* WARNING: Removing unreachable block (ram,0x00ea1938) */
/* WARNING: Removing unreachable block (ram,0x00ea199a) */
/* WARNING: Removing unreachable block (ram,0x00ea1a88) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).InitParam.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f65b0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_init_param.go:26
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).InitParam.func1(struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::app_internal_router_middleware___middleware__InitParam_func1
               (_closure *_context)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  github_com_google_uuid_UUID uuid;
  char cVar1;
  byte bVar2;
  uint32 uVar3;
  runtime_itab *in_RAX;
  net_textproto_MIMEHeader prVar4;
  undefined8 *puVar5;
  unsafe_Pointer pvVar6;
  int iVar7;
  char *pcVar8;
  int extraout_RAX;
  runtime_hmap *h;
  void *in_RBX;
  uint uVar9;
  undefined1 *puVar10;
  runtime_mapextra *prVar11;
  string sVar12;
  undefined1 auVar13 [16];
  string s;
  string s_00;
  string val;
  string val_00;
  string val_01;
  string s_01;
  __uint8 dst;
  time_Time tVar14;
  multireturn_int_error_ mVar15;
  string s_02;
  string s_03;
  string substr;
  string sVar16;
  string sVar17;
  string sVar18;
  string sVar19;
  string sVar20;
  string sVar21;
  string sVar22;
  runtime_itab *prStack0000000000000008;
  void *pvStack0000000000000010;
  undefined1 auStackY_930 [128];
  undefined8 in_stack_fffffffffffff750;
  undefined8 in_stack_fffffffffffff758;
  undefined1 local_830 [391];
  byte local_6a9;
  int local_6a8;
  int local_6a0;
  int local_698;
  int local_690;
  int local_688;
  int local_680;
  int local_678;
  undefined4 local_64c;
  undefined4 uStack_648;
  undefined4 uStack_644;
  undefined4 uStack_640;
  uint32 uStack_63c;
  undefined1 *local_638;
  runtime_mapextra *prStack_630;
  char *local_628;
  char *local_620;
  char *local_618;
  char *local_610;
  runtime_hmap *local_608;
  runtime_hmap *local_600;
  string (*local_5f8) [1];
  string (*local_5f0) [1];
  char *local_5e8;
  char *local_5e0;
  uint local_5d8;
  int local_5d0;
  time_Location *local_5c8;
  uint local_5c0;
  int local_5b8;
  time_Location *local_5b0;
  undefined1 local_5a8 [12];
  uint32 uStack_59c;
  undefined1 *local_598;
  runtime_mapextra *prStack_590;
  undefined1 *local_588;
  runtime_mapextra *prStack_580;
  runtime_hiter local_578;
  undefined1 local_518 [272];
  undefined1 local_408 [120];
  runtime_hmap *local_390;
  undefined1 local_208 [512];
  
  puVar10 = (undefined1 *)0x0;
  prVar11 = (runtime_mapextra *)0x0;
  prStack0000000000000008 = in_RAX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var: map[string]string jianguanApikeyMap@[???]
                       Unresolved local var: bool isJianguan@[???]
                       Unresolved local var: string requestId@[???]
                       Unresolved local var: string realIp@[???]
                       Unresolved local var: string clientIp@[???]
                       Unresolved local var: string requestApiKey@[???]
                       Unresolved local var: string aisgApiKey@[???]
                       Unresolved local var: string orgId@[???]
                       Unresolved local var: string forwardedFor@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (local_830 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  prVar4 = (net_textproto_MIMEHeader)
           (**(code **)&prStack0000000000000008[5].hash)(pvStack0000000000000010);
  sVar12.len = 0xc;
  sVar12.str = "X-Request-ID";
  sVar12 = net/textproto::net_textproto_MIMEHeader_Get(prVar4,sVar12);
  if (sVar12.len == 0) {
    prVar4 = (net_textproto_MIMEHeader)
             (**(code **)&prStack0000000000000008[5].hash)(pvStack0000000000000010);
    sVar16.len = 8;
    sVar16.str = "TRACE-ID";
    sVar12 = net/textproto::net_textproto_MIMEHeader_Get(prVar4,sVar16);
    if (sVar12.len == 0) {
      github.com/google/uuid::github_com_google_uuid_NewUUID();
                    /* Unresolved local var: uint8[36] buf@[???] */
      local_64c = SUB84(puVar10,0);
      uStack_644 = (undefined4)((uint)puVar10 >> 0x20);
      uStack_640 = SUB84(prVar11,0);
      uStack_63c = (uint32)((uint)prVar11 >> 0x20);
      uuid[8] = (char)in_stack_fffffffffffff758;
      uuid[9] = (char)((uint)in_stack_fffffffffffff758 >> 8);
      uuid[10] = (char)((uint)in_stack_fffffffffffff758 >> 0x10);
      uuid[0xb] = (char)((uint)in_stack_fffffffffffff758 >> 0x18);
      uuid[0xc] = (char)((uint)in_stack_fffffffffffff758 >> 0x20);
      uuid[0xd] = (char)((uint)in_stack_fffffffffffff758 >> 0x28);
      uuid[0xe] = (char)((uint)in_stack_fffffffffffff758 >> 0x30);
      uuid[0xf] = (char)((uint)in_stack_fffffffffffff758 >> 0x38);
      uuid[0] = (char)in_stack_fffffffffffff750;
      uuid[1] = (char)((uint)in_stack_fffffffffffff750 >> 8);
      uuid[2] = (char)((uint)in_stack_fffffffffffff750 >> 0x10);
      uuid[3] = (char)((uint)in_stack_fffffffffffff750 >> 0x18);
      uuid[4] = (char)((uint)in_stack_fffffffffffff750 >> 0x20);
      uuid[5] = (char)((uint)in_stack_fffffffffffff750 >> 0x28);
      uuid[6] = (char)((uint)in_stack_fffffffffffff750 >> 0x30);
      uuid[7] = (char)((uint)in_stack_fffffffffffff750 >> 0x38);
      dst.len = 0x24;
      dst.array = (uint8 *)&local_64c;
      dst.cap = 0x24;
      uStack_648 = local_64c;
      local_638 = puVar10;
      prStack_630 = prVar11;
      github.com/google/uuid::github_com_google_uuid_encodeHex(dst,uuid);
      sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,(uint8 *)&local_64c,0x24);
    }
  }
  local_6a0 = sVar12.len;
  local_620 = sVar12.str;
  auVar13 = (*(code *)prStack0000000000000008[2].inter)(pvStack0000000000000010);
  local_698 = auVar13._8_8_;
  local_618 = auVar13._0_8_;
  prVar4 = (net_textproto_MIMEHeader)
           (**(code **)&prStack0000000000000008[5].hash)(pvStack0000000000000010);
  sVar17.len = 9;
  sVar17.str = "X-Real-IP";
  sVar12 = net/textproto::net_textproto_MIMEHeader_Get(prVar4,sVar17);
  local_678 = sVar12.len;
  local_5e0 = sVar12.str;
  local_600 = (runtime_hmap *)(**(code **)&prStack0000000000000008[5].hash)(pvStack0000000000000010)
  ;
  s.len = 9;
  s.str = "X-Real-IP";
  sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_680 = sVar12.len;
  local_5e8 = sVar12.str;
  local_5f0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  if (local_678 != 0) {
    local_698 = local_678;
  }
  (*local_5f0)[0].len = local_698;
  if (local_678 != 0) {
    local_618 = local_5e0;
  }
  (*local_5f0)[0].str = local_618;
  s_02.len = local_680;
  s_02.str = local_5e8;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_600,s_02);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_5f0;
  local_608 = (runtime_hmap *)(**(code **)&prStack0000000000000008[5].hash)(pvStack0000000000000010)
  ;
  s_00.len = 0xc;
  s_00.str = "X-Request-ID";
  sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_678 = sVar12.len;
  local_5e0 = sVar12.str;
  local_5f8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_5f8)[0].len = local_6a0;
  (*local_5f8)[0].str = local_620;
  s_03.len = local_678;
  s_03.str = local_5e0;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_608,s_03);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_5f8;
  val.len = local_698;
  val.str = local_618;
  pvVar6 = runtime::runtime_convTstring(val);
  (**(code **)&prStack0000000000000008[0xb].hash)
            (pvStack0000000000000010,"ip",2,&string___String_type,pvVar6);
  val_00.len = local_6a0;
  val_00.str = local_620;
  pvVar6 = runtime::runtime_convTstring(val_00);
  (**(code **)&prStack0000000000000008[0xb].hash)
            (pvStack0000000000000010,"request_id",10,&string___String_type,pvVar6);
  tVar14 = time::time_Now();
  local_5c8 = tVar14.loc;
  local_5d0 = tVar14.ext;
  local_5d8 = tVar14.wall;
  iVar7 = local_5d0;
  if ((int)local_5d8 < 0) {
    iVar7 = ((local_5d8 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
  }
  local_5c0 = local_5d8;
  local_5b8 = local_5d0;
  local_5b0 = local_5c8;
  pvVar6 = runtime::runtime_convT64(iVar7 - 0xe7791f700);
  (**(code **)&prStack0000000000000008[0xb].hash)
            (pvStack0000000000000010,"created",7,&int___Int_type,pvVar6);
  tVar14 = time::time_Now();
  local_5b0 = tVar14.loc;
  local_5b8 = tVar14.ext;
  local_5c0 = tVar14.wall;
  pvVar6 = runtime::runtime_convT(&time::time_Time___Struct_type.Type,&local_5c0);
  (**(code **)&prStack0000000000000008[0xb].hash)
            (pvStack0000000000000010,"init_time",9,&time::time_Time___Struct_type,pvVar6);
  iVar7 = (*(code *)prStack0000000000000008[10].inter)(pvStack0000000000000010);
  sVar12 = net/url::net_url___URL__String(*(net_url_URL **)(iVar7 + 0x10));
  pvVar6 = runtime::runtime_convTstring(sVar12);
  (**(code **)&prStack0000000000000008[0xb].hash)
            (pvStack0000000000000010,"path",4,&string___String_type,pvVar6);
  prVar4 = (net_textproto_MIMEHeader)
           (**(code **)&prStack0000000000000008[5].hash)(pvStack0000000000000010);
  sVar18.len = 0xd;
  sVar18.str = "Authorization";
  val_01 = net/textproto::net_textproto_MIMEHeader_Get(prVar4,sVar18);
  if (val_01.len < 7) {
    cVar1 = '\0';
  }
  else {
    local_6a8 = val_01.len;
    local_628 = val_01.str;
    cVar1 = runtime::runtime_memequal(val_01.str,"Bearer ",7);
    val_01.len = local_6a8;
    val_01.str = local_628;
  }
  uVar9 = val_01.len;
  pcVar8 = val_01.str;
  if (cVar1 != '\0') {
    if (uVar9 < 7) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceB(7,uVar9,uVar9);
    }
    val_01.len = uVar9 - 7;
    val_01.str = pcVar8 + ((dword)((int)-(uVar9 - 7) >> 0x3f) & 7);
  }
  pvVar6 = runtime::runtime_convTstring(val_01);
  (**(code **)&prStack0000000000000008[0xb].hash)
            (pvStack0000000000000010,"api-key",7,&string___String_type,pvVar6);
  prVar4 = (net_textproto_MIMEHeader)
           (**(code **)&prStack0000000000000008[5].hash)(pvStack0000000000000010);
  sVar19.len = 0xe;
  sVar19.str = "x-aisg-api-key";
  sVar12 = net/textproto::net_textproto_MIMEHeader_Get(prVar4,sVar19);
  pvVar6 = runtime::runtime_convTstring(sVar12);
  (**(code **)&prStack0000000000000008[0xb].hash)
            (pvStack0000000000000010,"aisg-api-key",0xc,&string___String_type,pvVar6);
  prVar4 = (net_textproto_MIMEHeader)
           (**(code **)&prStack0000000000000008[5].hash)(pvStack0000000000000010);
  sVar20.len = 0x13;
  sVar20.str = "360GPT-Organization";
  sVar12 = net/textproto::net_textproto_MIMEHeader_Get(prVar4,sVar20);
  if (sVar12.len != 0) {
                    /* Unresolved local var: int orgIdInt@[???] */
    mVar15 = strconv::strconv_Atoi(sVar12);
    pvVar6 = runtime::runtime_convT64(mVar15.~r0);
    (**(code **)&prStack0000000000000008[0xb].hash)
              (pvStack0000000000000010,&DAT_010e9967,3,&int___Int_type,pvVar6);
  }
  prVar4 = (net_textproto_MIMEHeader)
           (**(code **)&prStack0000000000000008[5].hash)(pvStack0000000000000010);
  sVar21.len = 0x13;
  sVar21.str = "OpenAI-Organization";
  sVar12 = net/textproto::net_textproto_MIMEHeader_Get(prVar4,sVar21);
  if (sVar12.len != 0) {
                    /* Unresolved local var: int orgIdInt@[???] */
    mVar15 = strconv::strconv_Atoi(sVar12);
    pvVar6 = runtime::runtime_convT64(mVar15.~r0);
    (**(code **)&prStack0000000000000008[0xb].hash)
              (pvStack0000000000000010,&DAT_010e9967,3,&int___Int_type,pvVar6);
  }
  prVar4 = (net_textproto_MIMEHeader)
           (**(code **)&prStack0000000000000008[5].hash)(pvStack0000000000000010);
  sVar22.len = 0xf;
  sVar22.str = "X-Forwarded-For";
  sVar12 = net/textproto::net_textproto_MIMEHeader_Get(prVar4,sVar22);
  if (sVar12.len != 0) {
    pvVar6 = runtime::runtime_convTstring(sVar12);
    (**(code **)&prStack0000000000000008[0xb].hash)
              (pvStack0000000000000010,"X-Forwarded-For",0xf,&string___String_type,pvVar6);
  }
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  local_688 = extraout_RAX;
  runtime::runtime_duffcopy_00474580(local_208,auStackY_930 + 0x80);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
  local_5a8._0_8_ = puVar10;
  unique0x10000bd8 = prVar11;
  local_598 = puVar10;
  prStack_590 = prVar11;
  local_588 = puVar10;
  prStack_580 = prVar11;
  runtime::runtime_duffzero_0047434b(&local_578.overflow);
  local_598 = local_518;
  uVar3 = runtime::runtime_fastrand();
  uStack_59c = uVar3;
  if (local_688 == 0) {
    h = local_390;
  }
  else {
    h = (runtime_hmap *)local_5a8;
  }
                    /* Unresolved local var: string key@[???] */
  runtime::runtime_duffzero_0047438b(&local_598);
  runtime::runtime_mapiterinit(&map_string_string___Map_type,h,&local_578);
  bVar2 = 0;
  while (local_578.key != (undefined8 *)0x0) {
    local_610 = *(char **)local_578.key;
    local_690 = *(int *)((int)local_578.key + 8);
    c.data = pvStack0000000000000010;
    c.tab = prStack0000000000000008;
    local_6a9 = bVar2;
    s_01 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c);
    substr.len = local_690;
    substr.str = local_610;
    local_678 = strings::strings_Index((string)s_01,substr);
    runtime::runtime_mapiternext(&local_578);
    bVar2 = -1 < local_678 | local_6a9;
  }
  (**(code **)&prStack0000000000000008[0xb].hash)
            (pvStack0000000000000010,"is_jianguan",0xb,&bool___Bool_type,
             runtime_staticuint64s + bVar2);
  (**(code **)&prStack0000000000000008[0xb].hash)
            (pvStack0000000000000010,"is_private",10,&bool___Bool_type,0x2212ac8);
  return;
}

