// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).getRetrievalResult  (FUNC-0xe92200, entry 0xe92200)


/* WARNING: Removing unreachable block (ram,0x00e9282a) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).getRetrievalResult(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string query,
   app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.RetrievalStruct *
   retrievalCfg, int rstLen, string ~r0)
   Golang function info: {@address 021f5910 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_retrieval.go:223
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).getRetrievalResult(8, struct? {8, 8}, struct? {8,
   8}, 8, 8) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   getRetrievalResult(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

string app/internal/router/middleware::
       app_internal_router_middleware___middleware__getRetrievalResult
                 (app_internal_router_middleware_middleware *self)

{
  void *self_00;
  Search *pSVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_00;
  string a1;
  bool bVar2;
  char cVar3;
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponseRecords *paVar4;
  int32 *piVar5;
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponseRecordsOuter
  *paVar6;
  unsafe_Pointer pvVar7;
  void *in_RCX;
  uint uVar8;
  uint oldCap;
  int iVar9;
  uint newLen;
  runtime_itab *in_RBX;
  char *pcVar10;
  uint uVar11;
  int in_R8;
  uint in_R9;
  uint uVar12;
  int iVar13;
  undefined8 uVar14;
  undefined8 uVar15;
  string sVar16;
  string val;
  any v;
  string sVar17;
  __rune _Var18;
  __app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponseRecordsOuter
  _Var19;
  __byte val_00;
  multireturn___byte_error_ mVar20;
  multireturn_app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponse_error_int_
  mVar21;
  string a0;
  string a0_00;
  string a2;
  string a2_00;
  string a3;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  int iStack0000000000000030;
  uint uStack0000000000000038;
  undefined1 auStackY_488 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffffbf8;
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchParam
  in_stack_fffffffffffffc08;
  string in_stack_fffffffffffffc98;
  undefined1 auStack_356 [110];
  uint8 local_2e8 [32];
  uint8 local_2c8 [32];
  int32 local_2a8 [32];
  int32 local_228 [32];
  char *local_1a8;
  uint8 *local_1a0;
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponseRecordsOuter
  *local_198;
  uint8 *local_190;
  char *local_180;
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponseRecords
  *local_178;
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponseRecordsOuter
  *local_170;
  uint local_168;
  uint local_160;
  char *local_158;
  undefined8 uStack_150;
  undefined8 local_148;
  undefined8 local_140;
  char *local_138;
  int local_130;
  char *local_128;
  int local_120;
  undefined8 local_118;
  undefined8 local_110;
  undefined8 local_108;
  char *local_100;
  int local_f8;
  char *local_f0;
  int local_e8;
  char *local_e0;
  undefined8 local_d8;
  undefined8 local_d0;
  undefined8 local_c8;
  undefined8 local_c0;
  undefined8 local_b8;
  undefined8 local_b0;
  undefined1 local_98 [16];
  undefined8 local_88;
  undefined8 local_80;
  undefined8 local_78;
  undefined8 local_70;
  undefined8 local_68;
  undefined8 local_60;
  undefined *local_58;
  undefined8 local_50;
  undefined1 local_48;
  undefined *local_40;
  undefined8 local_38;
  undefined *local_30;
  undefined8 local_28;
  undefined8 local_20;
  undefined1 local_18;
  undefined8 local_10;
  
  uVar14 = 0;
  uVar15 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
  uStack0000000000000038 = in_R9;
                    /* Unresolved local var: error err@[???]
                       Unresolved local var: string res@[???]
                       Unresolved local var: string retrievalAnswer@[???]
                       Unresolved local var: []uint8 datasetsInfoJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/datasets_repo/datasets_entity.SearchResponseOuter
                       datasetsInfoResponseOuter@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/datasets_repo/datasets_entity.SearchParam
                       params@[???] */
  while (iStack0000000000000030 = in_R8, auStack_356 + -0x32 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
    in_R8 = iStack0000000000000030;
  }
  runtime::runtime_duffzero_00474379(&local_c8);
  local_88 = *(undefined8 *)(in_R8 + 0x58);
  local_80 = *(undefined8 *)(in_R8 + 0x60);
  local_78 = *(undefined8 *)(in_R8 + 0x68);
  local_70 = *(undefined8 *)(in_R8 + 0x70);
  local_68 = *(undefined8 *)(in_R8 + 0x78);
  local_60 = *(undefined8 *)(in_R8 + 0x80);
  local_58 = &DAT_010faf65;
  local_50 = 0xd;
  local_48 = 1;
  local_40 = &DAT_010f2536;
  local_38 = 6;
  local_30 = &DAT_01100aa1;
  local_28 = 0x12;
  local_20 = *(undefined8 *)(in_R8 + 0x30);
  local_18 = 1;
  local_10 = *(undefined8 *)(in_R8 + 0x38);
  self_00 = (self->datasets).data;
  pSVar1 = ((self->datasets).tab)->Search;
  runtime::runtime_duffcopy_004746c2(auStackY_488 + 0x80,local_98);
  mVar21 = (*pSVar1)(self_00,in_stack_fffffffffffffbf8,in_stack_fffffffffffffc08,
                     in_stack_fffffffffffffc98);
  paVar4 = mVar21.~r0.Records.array;
  if (mVar21.~r1.tab != (error_itab *)0x0) {
    return (string)ZEXT816(0);
  }
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/datasets_repo/datasets_entity.SearchResponseRecords
                       val@[???] */
  iVar13 = 0;
  iVar9 = 0;
                    /* Unresolved local var: []int32 tmp@[???] */
  oldCap = 0;
  newLen = 0;
  paVar6 = (app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponseRecordsOuter
            *)0x0;
  a0_00.str = 0;
  local_1a0 = (uint8 *)0x0;
  pcVar10 = (char *)0x0;
  uVar11 = uStack0000000000000038;
  while( true ) {
    local_198 = paVar6;
    if (mVar21.~r0.Records.len <= iVar13) break;
    local_100 = (paVar4->Segment).Content.str;
    local_1a8 = pcVar10;
    local_178 = paVar4;
    runtime::runtime_duffcopy_004746ec(&local_f8,&(paVar4->Segment).Content.len);
    sVar16.len = local_f8;
    sVar16.str = local_100;
    _Var18 = runtime::runtime_stringtoslicerune(&local_228,sVar16);
    uVar8 = _Var18.cap;
    _Var18.len = _Var18.len;
    piVar5 = _Var18.array;
    if (local_e8 == 0) {
      pcVar10 = local_1a8;
    }
    else {
      a1.len = local_f8;
      a1.str = local_100;
      a0.len = 9;
      a0.str = s__010f69a1;
      a2.len = 10;
      a2.str = s__010f7cdc;
      a3.len = local_e8;
      a3.str = local_f0;
      sVar16 = runtime::runtime_concatstring4(&local_2c8,a0,a1,a2,a3);
      _Var18 = runtime::runtime_stringtoslicerune(&local_2a8,sVar16);
      uVar8 = _Var18.cap;
      _Var18.len = _Var18.len;
      piVar5 = _Var18.array;
      pcVar10 = local_1a8;
      if ((((*(int *)(iStack0000000000000030 + 0x50) == 9) &&
           (**(int **)(iStack0000000000000030 + 0x48) == 0x6e65767265746e69)) &&
          ((char)(*(int **)(iStack0000000000000030 + 0x48))[1] == 'e')) && (iVar9 == 0)) {
        pcVar10 = local_f0;
        iVar9 = local_e8;
      }
    }
    local_180 = pcVar10;
    if ((int)uVar11 < (int)_Var18.len) {
      if (0 < iVar13) break;
      if ((int)_Var18.len <= (int)uVar11) goto LAB_00e92657;
      uVar12 = uVar11;
      if (uVar8 < uVar11) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicSliceAcap(piVar5,_Var18.len,uVar11);
      }
    }
    else {
LAB_00e92657:
      uVar12 = _Var18.len;
    }
    _Var18.len = uVar12;
    _Var18.array = piVar5;
    _Var18.cap = uVar8;
    sVar16 = runtime::runtime_slicerunetostring(&local_2e8,_Var18);
    a0_00.len = a0_00.str;
    a0_00.str = (char *)local_1a0;
    a2_00.len = 5;
    a2_00.str = "\n###\n";
    sVar16 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,a0_00,sVar16,a2_00);
    a0_00.str = sVar16.len;
    local_1a0 = (uint8 *)sVar16.str;
    newLen = newLen + 1;
    local_158 = (char *)uVar14;
    uStack_150 = uVar15;
    runtime::runtime_duffzero_00474390(&local_180);
    local_138 = local_100;
    local_130 = local_f8;
    local_128 = local_f0;
    local_120 = local_e8;
    local_118 = local_b0;
    local_148 = local_d0;
    local_140 = local_c8;
    local_158 = local_e0;
    uStack_150 = local_d8;
    local_110 = local_c0;
    local_108 = local_b8;
    uVar11 = uVar11 - uVar12;
    if (oldCap < newLen) {
      _Var19 = runtime::runtime_growslice
                         (local_198,newLen,oldCap,1,
                          &app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
                           app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponseRecordsOuter___Struct_type
                           .Type);
      oldCap = _Var19.cap;
      newLen = _Var19.len;
      paVar6 = _Var19.array;
    }
    else {
      paVar6 = local_198;
    }
    paVar6[newLen - 1].DatasetId.str = local_158;
    runtime::runtime_duffcopy_004746fa(&paVar6[newLen - 1].DatasetId.len,&uStack_150);
    paVar4 = local_178 + 1;
    iVar13 = iVar13 + 1;
    pcVar10 = local_180;
  }
  if (iVar9 != 0) {
    ctx.data = pvStack0000000000000018;
    ctx.tab = prStack0000000000000010;
    local_1a8 = pcVar10;
    bVar2 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
    if (!bVar2) {
      val.len = iVar9;
      val.str = local_1a8;
      pvVar7 = runtime::runtime_convTstring(val);
      (**(code **)&prStack0000000000000010[0xb].hash)
                (pvStack0000000000000018,"retrieval_white_answer",0x16,&string___String_type,pvVar7)
      ;
    }
  }
  val_00.len = newLen;
  val_00.array = (uint8 *)local_198;
  val_00.cap = oldCap;
  local_170 = local_198;
  local_168 = newLen;
  local_160 = oldCap;
  pvVar7 = runtime::runtime_convTslice(val_00);
  v.data = pvVar7;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
           app_internal_web_repository_api_repo_datasets_repo_datasets_entity_SearchResponseOuter___Struct_type
  ;
  mVar20 = encoding/json::encoding_json_Marshal(v);
  local_190 = mVar20.~r0.array;
  ctx_00.data = pvStack0000000000000018;
  ctx_00.tab = prStack0000000000000010;
  bVar2 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_00);
  if (!bVar2) {
    sVar16 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_190,mVar20.~r0.len);
    pvVar7 = runtime::runtime_convTstring(sVar16);
    (**(code **)&prStack0000000000000010[0xb].hash)
              (pvStack0000000000000018,"datasets",8,&string___String_type,pvVar7);
  }
  if ((int)a0_00.str < 4) {
    cVar3 = '\0';
  }
  else {
    cVar3 = runtime::runtime_memequal(local_1a0 + (a0_00.str - 4),"###\n",4);
  }
  if ((cVar3 != '\0') && (bVar2 = a0_00.str < a0_00.str - 4, a0_00.str = a0_00.str - 4, bVar2)) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceAlen();
  }
  sVar17.len = a0_00.str;
  sVar17.str = local_1a0;
  return sVar17;
}

