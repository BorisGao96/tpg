// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForOpenaiImagesGenerations.func1  (FUNC-0xe48740, entry 0xe48740)


/* WARNING: Removing unreachable block (ram,0x00e48cf5) */
/* WARNING: Removing unreachable block (ram,0x00e48b95) */
/* WARNING: Removing unreachable block (ram,0x00e48af6) */
/* WARNING: Removing unreachable block (ram,0x00e48a4c) */
/* WARNING: Removing unreachable block (ram,0x00e489ac) */
/* WARNING: Removing unreachable block (ram,0x00e48fe4) */
/* WARNING: Removing unreachable block (ram,0x00e48913) */
/* WARNING: Removing unreachable block (ram,0x00e48840) */
/* WARNING: Removing unreachable block (ram,0x00e48fa2) */
/* WARNING: Removing unreachable block (ram,0x00e490cc) */
/* WARNING: Removing unreachable block (ram,0x00e489f5) */
/* WARNING: Removing unreachable block (ram,0x00e48aa2) */
/* WARNING: Removing unreachable block (ram,0x00e48b4c) */
/* WARNING: Removing unreachable block (ram,0x00e48c30) */
/* WARNING: Removing unreachable block (ram,0x00e48e16) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).FreqLimitForOpenaiImagesGenerations.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f0fa0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_freq_limit.go:380
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).FreqLimitForOpenaiImagesGenerations.func1(struct?
   {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__FreqLimitForOpenaiImagesGenerations_func1
               (struct___F_uintptr__X0__middleware_middleware__ *_context)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  runtime_itab *in_RAX;
  int iVar1;
  unsafe_Pointer pvVar2;
  string *psVar3;
  int *piVar4;
  undefined8 *puVar5;
  int iVar6;
  runtime_itab *prVar7;
  void *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  io_Reader r;
  runtime_iface rVar11;
  undefined1 auVar12 [16];
  any v;
  string sVar13;
  string val;
  string val_00;
  string s;
  multireturn_int_int_string_ mVar14;
  multireturn___byte_error_ mVar15;
  string a1;
  string a1_00;
  runtime_iface i;
  __interface___ args;
  string s_00;
  string s_01;
  string a2;
  string a2_00;
  runtime_itab *prStack0000000000000008;
  void *pvStack0000000000000010;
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
  interface___ (*local_98) [2];
  char *local_90;
  string (*local_88) [1];
  int local_80;
  char *local_78;
  app_internal_web_service_images_service_entity_OpenaiImagesGenerationsParam *local_70;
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
  
  uVar9 = 0;
  uVar10 = 0;
  prStack0000000000000008 = in_RAX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: int httpCode@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.OpenaiImagesGenerationsParam *
                       &reply@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (&local_e8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_c0 = _context->X0;
  iVar1 = (*(code *)prStack0000000000000008[10].inter)(pvStack0000000000000010);
  if (*(int *)(iVar1 + 0x40) == 0) {
    iVar6 = 0;
    r.data = 0;
    local_a8 = (uint8 *)0x0;
    peVar8 = extraout_RDI;
  }
  else {
    iVar1 = (*(code *)prStack0000000000000008[10].inter)(pvStack0000000000000010);
    local_78 = *(char **)(iVar1 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar1 + 0x40));
    r.data = local_78;
    mVar15 = io::io_ReadAll(r);
    peVar8 = mVar15.~r1.tab;
    iVar6 = mVar15.~r0.cap;
    r.data = mVar15.~r0.len;
    local_a8 = mVar15.~r0.array;
  }
  local_80 = (*(code *)prStack0000000000000008[10].inter)
                       (pvStack0000000000000010,r.data,iVar6,peVar8);
  local_d0 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_d0->buf).len = r.data;
  (local_d0->buf).cap = iVar6;
  (local_d0->buf).array = local_a8;
  rVar11.data = local_d0;
  rVar11.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar11 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar11);
  if (rVar11.tab == (runtime_itab *)0x0) {
    local_68 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_60 = local_d0;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_68);
    prVar7 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_58 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_50 = local_d0;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_58);
    prVar7 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_80 + 0x40) = prVar7;
  *(unsafe_Pointer *)(local_80 + 0x48) = pvVar2;
  local_70 = runtime::runtime_newobject
                       (&app/internal/web/service/images_service/entity::
                         app_internal_web_service_images_service_entity_OpenaiImagesGenerationsParam___Struct_type
                         .Type);
                    /* Unresolved local var: error err@[???] */
  auVar12 = (*(code *)prStack0000000000000008[0xd]._type)
                      (pvStack0000000000000010,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_OpenaiImagesGenerationsParam___Pointer_type
                       ,local_70);
  if (auVar12._0_8_ != 0) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
    auVar12 = (**(code **)(auVar12._0_8_ + 0x18))(auVar12._8_8_);
    val.len = auVar12._8_8_;
    local_78 = auVar12._0_8_;
    auVar12 = (**(code **)&prStack0000000000000008[7].hash)(pvStack0000000000000010);
    val_00.len = auVar12._8_8_;
    local_90 = auVar12._0_8_;
    local_98 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    val.str = local_78;
    pvVar2 = runtime::runtime_convTstring(val);
    (*local_98)[0].tab = (interface____itab *)&string___String_type;
    (*local_98)[0].data = pvVar2;
    val_00.str = local_90;
    pvVar2 = runtime::runtime_convTstring(val_00);
    (*local_98)[1].tab = (interface____itab *)&string___String_type;
    (*local_98)[1].data = pvVar2;
    c.data = pvStack0000000000000010;
    c.tab = prStack0000000000000008;
    args.len = 2;
    args.array = (interface___ *)local_98;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    auVar12 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
    local_b0 = (runtime_hmap *)(**(code **)(auVar12._0_8_ + 0x28))(auVar12._8_8_);
    s.len = 0xc;
    s.str = "Content-Type";
    sVar13 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
    local_78 = sVar13.str;
    local_a0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_a0)[0].len = 0x1f;
    (*local_a0)[0].str = "application/json; charset=utf-8";
    s_01.len = sVar13.len;
    s_01.str = local_78;
    puVar5 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,local_b0,s_01);
    puVar5[1] = 1;
    puVar5[2] = 1;
    *puVar5 = local_a0;
    sVar13 = strconv::strconv_FormatInt(0x3e9,10);
    local_e0 = sVar13.str;
    psVar3 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3e9);
    local_18.len = uVar10;
    local_18.str = (char *)uVar9;
    local_28 = local_e0;
    a1_00.len = 1;
    a1_00.str = ":";
    a2_00.len = 0x24;
    a2_00.str = s__011199dc;
    iStack_20 = sVar13.len;
    local_18 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,*psVar3,a1_00,a2_00);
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
  if (local_70->Model == (string *)0x0) {
                    /* Unresolved local var: string * &modelDefault@[???] */
    psVar3 = runtime::runtime_newobject(&string___String_type);
    psVar3->len = 8;
    psVar3->str = 
    "dall-e-3standard errCodeReqLimitImgLimitref_promRef-Promtrace_idmessagesTRACE-IDaimembercolorfuldatasets\nsystem:%s %s:%d_logger_un-limit48828125infinitystrconv.parsing ParseIntsignal: truncatereadlinkunlinkatopenfdatFuncTypePANIC=%vscavengepollDescrwmutexWrwmutexRtraceBufdeadlockraceFinipanicnilcgocheckrunnable is not  pointer packed=BAD RANK status unknown(trigger= npages= nalloc= nfreed=) errno=[signal GODEBUG= newval= mcount= bytes, , errno=\n-----\n\n stack=[ minLC=  maxpc= \tstack=[ minutes etypes CurveID(DOWNGRD\x01DOWNGRD"
    ;
    local_70->Model = psVar3;
  }
  if (local_70->N == (int *)0x0) {
                    /* Unresolved local var: int * &nDefault@[???] */
    piVar4 = runtime::runtime_newobject(&int___Int_type);
    *piVar4 = 1;
    local_70->N = piVar4;
  }
  if (local_70->Quality == (string *)0x0) {
                    /* Unresolved local var: string * &qualityDefault@[???] */
    psVar3 = runtime::runtime_newobject(&string___String_type);
    psVar3->len = 8;
    psVar3->str = 
    "standard errCodeReqLimitImgLimitref_promRef-Promtrace_idmessagesTRACE-IDaimembercolorfuldatasets\nsystem:%s %s:%d_logger_un-limit48828125infinitystrconv.parsing ParseIntsignal: truncatereadlinkunlinkatopenfdatFuncTypePANIC=%vscavengepollDescrwmutexWrwmutexRtraceBufdeadlockraceFinipanicnilcgocheckrunnable is not  pointer packed=BAD RANK status unknown(trigger= npages= nalloc= nfreed=) errno=[signal GODEBUG= newval= mcount= bytes, , errno=\n-----\n\n stack=[ minLC=  maxpc= \tstack=[ minutes etypes CurveID(DOWNGRD\x01DOWNGRD"
    ;
    local_70->Quality = psVar3;
  }
  if (local_70->Size == (string *)0x0) {
                    /* Unresolved local var: string * &sizeDefault@[???] */
    psVar3 = runtime::runtime_newobject(&string___String_type);
    psVar3->len = 9;
    psVar3->str = &DAT_010f6935;
    local_70->Size = psVar3;
  }
  if (local_70->ResponseFormat == (string *)0x0) {
                    /* Unresolved local var: string * &responseFormatDefault@[???] */
    psVar3 = runtime::runtime_newobject(&string___String_type);
    psVar3->len = 3;
    psVar3->str = "url";
    local_70->ResponseFormat = psVar3;
  }
  if (local_70->Style == (string *)0x0) {
                    /* Unresolved local var: string * &styleDefault@[???] */
    psVar3 = runtime::runtime_newobject(&string___String_type);
    psVar3->len = 5;
    psVar3->str = &DAT_010eeecc;
    local_70->Style = psVar3;
  }
  if (local_70->User == (string *)0x0) {
                    /* Unresolved local var: string * &userDefault@[???] */
    psVar3 = runtime::runtime_newobject(&string___String_type);
    psVar3->str = (char *)0x0;
    local_70->User = psVar3;
  }
  pvVar2 = runtime::runtime_convT
                     (&app/internal/web/service/images_service/entity::
                       app_internal_web_service_images_service_entity_OpenaiImagesGenerationsParam___Struct_type
                       .Type,local_70);
  v.data = pvVar2;
  v.tab = (interface____itab *)
          &app/internal/web/service/images_service/entity::
           app_internal_web_service_images_service_entity_OpenaiImagesGenerationsParam___Struct_type
  ;
  mVar15 = encoding/json::encoding_json_Marshal(v);
  local_a8 = mVar15.~r0.array;
  local_80 = (*(code *)prStack0000000000000008[10].inter)
                       (pvStack0000000000000010,mVar15.~r0.len,mVar15.~r0.cap,mVar15.~r1.tab);
  local_d8 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_d8->buf).len = mVar15.~r0.len;
  (local_d8->buf).cap = mVar15.~r0.cap;
  (local_d8->buf).array = local_a8;
  i.data = local_d8;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar11 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar11.tab == (runtime_itab *)0x0) {
    local_68 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_60 = local_d8;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_68);
    prVar7 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_58 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_50 = local_d8;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_58);
    prVar7 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_80 + 0x40) = prVar7;
  *(unsafe_Pointer *)(local_80 + 0x48) = pvVar2;
  mVar14 = app_internal_router_middleware___middleware__checkApikeyLimitForImages(local_c0);
  local_c8 = mVar14.~r2.str;
  if (mVar14.~r0 == 200) {
    return;
  }
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
  auVar12 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
  local_b8 = (runtime_hmap *)(**(code **)(auVar12._0_8_ + 0x28))(auVar12._8_8_);
  sVar13.len = 0xc;
  sVar13.str = "Content-Type";
  sVar13 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar13);
  local_78 = sVar13.str;
  local_88 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_88)[0].len = 0x1f;
  (*local_88)[0].str = "application/json; charset=utf-8";
  s_00.len = sVar13.len;
  s_00.str = local_78;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_b8,s_00);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_88;
  sVar13 = strconv::strconv_FormatInt(mVar14.~r1,10);
  local_e8 = sVar13.str;
  psVar3 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                      mVar14.~r1);
  local_38.len = uVar10;
  local_38.str = (char *)uVar9;
  local_48 = local_e8;
  a1.len = 1;
  a1.str = ":";
  a2.len = mVar14.~r2.len;
  a2.str = (char *)local_c8;
  iStack_40 = sVar13.len;
  local_38 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,*psVar3,a1,a2);
  pvVar2 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                       .Type,&local_48);
  (*(code *)prStack0000000000000008[1]._type)
            (pvStack0000000000000010,mVar14.~r0,
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
             ,pvVar2);
  return;
}

