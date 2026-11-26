// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesExtractImageFeature.func1  (FUNC-0xe514a0, entry 0xe514a0)


/* WARNING: Removing unreachable block (ram,0x00e51790) */
/* WARNING: Removing unreachable block (ram,0x00e51bc8) */
/* WARNING: Removing unreachable block (ram,0x00e519d6) */
/* WARNING: Removing unreachable block (ram,0x00e515a0) */
/* WARNING: Removing unreachable block (ram,0x00e51673) */
/* WARNING: Removing unreachable block (ram,0x00e51a97) */
/* WARNING: Removing unreachable block (ram,0x00e5174e) */
/* WARNING: Removing unreachable block (ram,0x00e51888) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).FreqLimitForImagesExtractImageFeature.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f1890 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_freq_limit.go:1021
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).FreqLimitForImagesExtractImageFeature.func1(struct?
   {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__FreqLimitForImagesExtractImageFeature_func1
               (struct___F_uintptr__X0__middleware_middleware__ *_context)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  runtime_itab *in_RAX;
  int iVar1;
  unsafe_Pointer pvVar2;
  undefined8 *puVar3;
  string *psVar4;
  int iVar5;
  runtime_itab *prVar6;
  void *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  io_Reader r;
  runtime_iface rVar10;
  undefined1 auVar11 [16];
  string val;
  string s;
  string sVar12;
  string s_00;
  multireturn_int_int_string_ mVar13;
  multireturn___byte_error_ mVar14;
  string a1;
  string a1_00;
  runtime_iface i;
  __interface___ args;
  string s_01;
  string s_02;
  string a2;
  string a2_00;
  runtime_itab *prStack0000000000000008;
  void *pvStack0000000000000010;
  int local_f0;
  char *local_e8;
  char *local_e0;
  bytes_Buffer *local_d8;
  bytes_Buffer *local_d0;
  uint8 *local_c8;
  app_internal_router_middleware_middleware *local_c0;
  runtime_hmap *local_b8;
  runtime_hmap *local_b0;
  uint8 *local_a8;
  string (*local_a0) [1];
  string (*local_98) [1];
  interface___ (*local_90) [2];
  char *local_88;
  int local_80;
  char *local_78;
  app_internal_web_service_images_service_entity_ImagesExtractImageFeatureParam *local_70;
  runtime_itab *local_68;
  bytes_Buffer *pbStack_60;
  runtime_itab *local_58;
  bytes_Buffer *pbStack_50;
  char *local_48;
  int iStack_40;
  string local_38;
  char *local_28;
  int iStack_20;
  string local_18;
  
  uVar8 = 0;
  uVar9 = 0;
  prStack0000000000000008 = in_RAX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: int httpCode@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesExtractImageFeatureParam
                       * &reply@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int defaultSample@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (&local_f0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_c0 = _context->X0;
  iVar1 = (*(code *)prStack0000000000000008[10].inter)(pvStack0000000000000010);
  if (*(int *)(iVar1 + 0x40) == 0) {
    iVar5 = 0;
    r.data = 0;
    local_a8 = (uint8 *)0x0;
    peVar7 = extraout_RDI;
  }
  else {
    iVar1 = (*(code *)prStack0000000000000008[10].inter)(pvStack0000000000000010);
    local_78 = *(char **)(iVar1 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar1 + 0x40));
    r.data = local_78;
    mVar14 = io::io_ReadAll(r);
    peVar7 = mVar14.~r1.tab;
    iVar5 = mVar14.~r0.cap;
    r.data = mVar14.~r0.len;
    local_a8 = mVar14.~r0.array;
  }
  local_80 = (*(code *)prStack0000000000000008[10].inter)
                       (pvStack0000000000000010,r.data,iVar5,peVar7);
  local_d0 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_d0->buf).len = r.data;
  (local_d0->buf).cap = iVar5;
  (local_d0->buf).array = local_a8;
  rVar10.data = local_d0;
  rVar10.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar10 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar10);
  if (rVar10.tab == (runtime_itab *)0x0) {
    local_68 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_60 = local_d0;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_68);
    prVar6 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_58 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_50 = local_d0;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_58);
    prVar6 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_80 + 0x40) = prVar6;
  *(unsafe_Pointer *)(local_80 + 0x48) = pvVar2;
  local_70 = runtime::runtime_newobject
                       (&app/internal/web/service/images_service/entity::
                         app_internal_web_service_images_service_entity_ImagesExtractImageFeatureParam___Struct_type
                         .Type);
                    /* Unresolved local var: error err@[???] */
  auVar11 = (*(code *)prStack0000000000000008[0xd]._type)
                      (pvStack0000000000000010,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesExtractImageFeatureParam___Pointer_type
                       ,local_70);
  if (auVar11._0_8_ != 0) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
    auVar11 = (**(code **)(auVar11._0_8_ + 0x18))(auVar11._8_8_);
    local_f0 = auVar11._8_8_;
    local_78 = auVar11._0_8_;
    auVar11 = (**(code **)&prStack0000000000000008[7].hash)(pvStack0000000000000010);
    val.len = auVar11._8_8_;
    local_88 = auVar11._0_8_;
    local_90 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    sVar12.len = local_f0;
    sVar12.str = local_78;
    pvVar2 = runtime::runtime_convTstring(sVar12);
    (*local_90)[0].tab = (interface____itab *)&string___String_type;
    (*local_90)[0].data = pvVar2;
    val.str = local_88;
    pvVar2 = runtime::runtime_convTstring(val);
    (*local_90)[1].tab = (interface____itab *)&string___String_type;
    (*local_90)[1].data = pvVar2;
    c.data = pvStack0000000000000010;
    c.tab = prStack0000000000000008;
    args.len = 2;
    args.array = (interface___ *)local_90;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    auVar11 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
    local_b0 = (runtime_hmap *)(**(code **)(auVar11._0_8_ + 0x28))(auVar11._8_8_);
    s.len = 0xc;
    s.str = "Content-Type";
    sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
    local_f0 = sVar12.len;
    local_78 = sVar12.str;
    local_98 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_98)[0].len = 0x1f;
    (*local_98)[0].str = "application/json; charset=utf-8";
    s_01.len = local_f0;
    s_01.str = local_78;
    puVar3 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,local_b0,s_01);
    puVar3[1] = 1;
    puVar3[2] = 1;
    *puVar3 = local_98;
    sVar12 = strconv::strconv_FormatInt(0x3e9,10);
    local_e0 = sVar12.str;
    psVar4 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3e9);
    local_18.len = uVar9;
    local_18.str = (char *)uVar8;
    local_28 = local_e0;
    a1.len = 1;
    a1.str = ":";
    a2.len = 0x24;
    a2.str = s__011199dc;
    iStack_20 = sVar12.len;
    local_18 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,*psVar4,a1,a2);
    pvVar2 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                         .Type,&local_28);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,400,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
               ,pvVar2);
    return;
  }
  local_80 = (*(code *)prStack0000000000000008[10].inter)(pvStack0000000000000010);
  local_d8 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_d8->buf).len = r.data;
  (local_d8->buf).cap = iVar5;
  (local_d8->buf).array = local_a8;
  i.data = local_d8;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar10 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar10.tab == (runtime_itab *)0x0) {
    local_68 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_60 = local_d8;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_68);
    prVar6 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_58 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_50 = local_d8;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_58);
    prVar6 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_80 + 0x40) = prVar6;
  *(unsafe_Pointer *)(local_80 + 0x48) = pvVar2;
  mVar13 = app_internal_router_middleware___middleware__checkApikeyLimitForImages(local_c0);
  local_c8 = mVar13.~r2.str;
  if (mVar13.~r0 == 200) {
    return;
  }
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
  auVar11 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
  local_b8 = (runtime_hmap *)(**(code **)(auVar11._0_8_ + 0x28))(auVar11._8_8_);
  s_00.len = 0xc;
  s_00.str = "Content-Type";
  sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_f0 = sVar12.len;
  local_78 = sVar12.str;
  local_a0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_a0)[0].len = 0x1f;
  (*local_a0)[0].str = "application/json; charset=utf-8";
  s_02.len = local_f0;
  s_02.str = local_78;
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_b8,s_02);
  puVar3[1] = 1;
  puVar3[2] = 1;
  *puVar3 = local_a0;
  sVar12 = strconv::strconv_FormatInt(mVar13.~r1,10);
  local_e8 = sVar12.str;
  psVar4 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                      mVar13.~r1);
  local_38.len = uVar9;
  local_38.str = (char *)uVar8;
  local_48 = local_e8;
  a1_00.len = 1;
  a1_00.str = ":";
  a2_00.len = mVar13.~r2.len;
  a2_00.str = (char *)local_c8;
  iStack_40 = sVar12.len;
  local_38 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,*psVar4,a1_00,a2_00);
  pvVar2 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                       .Type,&local_48);
  (*(code *)prStack0000000000000008[1]._type)
            (pvStack0000000000000010,mVar13.~r0,
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
             ,pvVar2);
  return;
}

