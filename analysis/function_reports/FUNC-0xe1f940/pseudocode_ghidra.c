// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.getSplitMessages  (FUNC-0xe1f940, entry 0xe1f940)


/* WARNING: Removing unreachable block (ram,0x00e1fe49) */
/* WARNING: Removing unreachable block (ram,0x00e1fac9) */
/* WARNING: Removing unreachable block (ram,0x00e1fc26) */
/* WARNING: Removing unreachable block (ram,0x00e1fd40) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.getSplitMessages([]app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
   messages, []string ~r0, int ~r1)
   Golang function info: {@address 021e9850 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:3867
   Golang stacktrace signature: func app/internal/web/service/chat_service.getSplitMessages(struct?
   {8, 8, 8}) ??? */

multireturn___string_int_
app/internal/web/service/chat_service::app_internal_web_service_chat_service_getSplitMessages
          (__app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
           messages)

{
  string *psVar1;
  uint uVar2;
  uint newLen;
  uint uVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  int32 *piVar8;
  bool bVar9;
  string sVar10;
  string sVar11;
  string sVar12;
  string sVar13;
  __rune _Var14;
  __string _Var15;
  multireturn___string_int_ mVar16;
  __rune a;
  __rune a_00;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
  messages_spill;
  uint8 local_148 [4];
  uint8 local_144 [4];
  uint8 local_140 [4];
  uint8 local_13c [4];
  uint local_138;
  uint local_130;
  int local_128;
  uint local_120;
  uint local_118;
  uint local_110;
  int local_108;
  int local_100;
  int local_f8;
  uint local_f0;
  uint local_e8;
  uint local_e0;
  uint local_d8;
  int local_d0;
  uint local_c8;
  int32 local_c0 [32];
  int32 *local_40;
  string *local_38;
  string *local_30;
  int32 *local_28;
  sdword *local_20;
  char *local_18;
  string *local_10;
  
                    /* Unresolved local var: int endIdx@[???]
                       Unresolved local var: int splitIdx@[???]
                       Unresolved local var: int splitIdxInner@[???]
                       Unresolved local var: []string questionSplitArr@[???]
                       Unresolved local var: []string questionAllArr@[???] */
  while (&local_108 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  mVar16 = app_internal_web_service_chat_service_getMultiModalText(messages);
  local_128 = mVar16.~r1;
  local_108 = mVar16.~r0.len;
  local_10 = mVar16.~r0.array;
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var: string val@[???] */
  local_100 = 0;
  local_110 = 0;
  uVar3 = 0;
  local_38 = (string *)&runtime_zerobase;
  local_120 = 0;
  do {
    if (local_108 <= local_100) {
      mVar16.~r0.len = uVar3;
      mVar16.~r0.array = (string *)local_38;
      mVar16.~r1 = local_120;
      mVar16.~r0.cap = local_110;
      return mVar16;
    }
    local_118 = uVar3;
    _Var14 = runtime::runtime_stringtoslicerune(&local_c0,(string)*local_10);
    uVar6 = _Var14.cap;
    uVar3 = _Var14.len;
    piVar8 = _Var14.array;
    if (local_128 == local_100) {
      local_120 = local_118;
    }
    if ((int)uVar3 < 0x12d) {
      sVar13 = runtime::runtime_slicerunetostring((runtime_tmpBuf *)0x0,_Var14);
      uVar3 = local_118 + 1;
      if (local_110 < uVar3) {
        local_c8 = sVar13.len;
        local_18 = sVar13.str;
        _Var15 = runtime::runtime_growslice(local_38,uVar3,local_110,1,&string___String_type);
        local_110 = _Var15.cap;
        uVar3 = _Var15.len;
        local_38 = _Var15.array;
        sVar13.len = local_c8;
        sVar13.str = local_18;
      }
      local_38[uVar3 - 1].len = sVar13.len;
      local_38[uVar3 - 1].str = sVar13.str;
    }
    else {
      iVar4 = local_100;
      uVar5 = local_120;
      newLen = local_118;
      psVar1 = local_38;
      uVar2 = local_110;
      while( true ) {
        local_118 = newLen;
        local_110 = uVar2;
        local_38 = psVar1;
        if ((int)uVar3 < 0x12d) break;
        iVar7 = 299;
        local_138 = uVar3;
        local_130 = uVar6;
        local_40 = piVar8;
        while( true ) {
          piVar8 = local_40;
          uVar6 = local_130;
          uVar3 = local_138;
          newLen = local_118;
          psVar1 = local_38;
          uVar2 = local_110;
          if (iVar7 < 0xfa) break;
          local_20 = local_40 + iVar7;
          local_f8 = iVar7;
          sVar13 = runtime::runtime_intstring(&local_13c,(int)*local_20);
          if (((sVar13.len == 3) && (*(short *)sVar13.str == -0x4311)) &&
             ((char)*(short *)((int)sVar13.str + 2) == -0x74)) {
            bVar9 = true;
          }
          else {
            sVar13 = runtime::runtime_intstring(&local_140,(int)*local_20);
            if ((sVar13.len == 3) && (*(short *)sVar13.str == -0x7f1d)) {
              bVar9 = (char)*(short *)((int)sVar13.str + 2) == -0x7e;
            }
            else {
              bVar9 = false;
            }
          }
          if (bVar9) {
            bVar9 = true;
          }
          else {
            sVar13 = runtime::runtime_intstring(&local_144,(int)*local_20);
            if (sVar13.len == 1) {
              bVar9 = *sVar13.str == ',';
            }
            else {
              bVar9 = false;
            }
          }
          if (bVar9) {
            bVar9 = true;
          }
          else {
            sVar13 = runtime::runtime_intstring(&local_148,(int)*local_20);
            if (sVar13.len == 1) {
              bVar9 = *sVar13.str == '.';
            }
            else {
              bVar9 = false;
            }
          }
          if (bVar9) {
            local_c8 = local_118 + 1;
            local_d0 = local_f8 + 1;
            _Var14.len = local_d0;
            _Var14.array = local_40;
            _Var14.cap = local_130;
            sVar10 = runtime::runtime_slicerunetostring((runtime_tmpBuf *)0x0,_Var14);
            uVar3 = local_c8;
            if (local_110 < local_c8) {
              local_c8 = sVar10.len;
              local_18 = sVar10.str;
              _Var15 = runtime::runtime_growslice(local_38,uVar3,local_110,1,&string___String_type);
              uVar2 = _Var15.cap;
              newLen = _Var15.len;
              psVar1 = _Var15.array;
              sVar10.len = local_c8;
              sVar10.str = local_18;
            }
            else {
              uVar2 = local_110;
              newLen = local_c8;
              psVar1 = local_38;
            }
            psVar1[newLen - 1].len = sVar10.len;
            uVar6 = (local_130 - local_f8) - 1;
            piVar8 = (int32 *)((local_d0 << 2 & (int)-uVar6 >> 0x3f) + (int)local_40);
            psVar1[newLen - 1].str = sVar10.str;
            uVar3 = (local_138 - local_f8) - 1;
            iVar4 = local_100;
            uVar5 = local_120;
            iVar7 = local_f8;
            break;
          }
          iVar7 = local_f8 + -1;
          iVar4 = local_100;
          uVar5 = local_120;
        }
        if (iVar7 < 0xfa) {
          if (uVar6 < 300) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicSliceAcap(piVar8,uVar3,300,uVar5,iVar4);
          }
          a.len = 300;
          a.array = piVar8;
          a.cap = uVar6;
          local_f0 = uVar3;
          local_e8 = uVar6;
          local_e0 = uVar2;
          local_d8 = newLen;
          local_30 = psVar1;
          local_28 = piVar8;
          sVar11 = runtime::runtime_slicerunetostring((runtime_tmpBuf *)0x0,a);
          newLen = local_d8 + 1;
          if (local_e0 < newLen) {
            local_c8 = sVar11.len;
            local_18 = sVar11.str;
            _Var15 = runtime::runtime_growslice(local_30,newLen,local_e0,1,&string___String_type);
            uVar2 = _Var15.cap;
            newLen = _Var15.len;
            psVar1 = _Var15.array;
            sVar11.len = local_c8;
            sVar11.str = local_18;
          }
          else {
            uVar2 = local_e0;
            psVar1 = local_30;
          }
          psVar1[newLen - 1].len = sVar11.len;
          psVar1[newLen - 1].str = sVar11.str;
          if (local_f0 < 300) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicSliceB(300,sVar11.len,local_f0);
          }
          uVar6 = local_e8 - 300;
          piVar8 = (int32 *)((uint)((dword)((int)-uVar6 >> 0x3f) & 0x4b0) + (int)local_28);
          uVar3 = local_f0 - 300;
          iVar4 = local_100;
          uVar5 = local_120;
        }
      }
      a_00.len = uVar3;
      a_00.array = piVar8;
      a_00.cap = uVar6;
      sVar12 = runtime::runtime_slicerunetostring((runtime_tmpBuf *)0x0,a_00);
      uVar3 = local_118 + 1;
      if (local_110 < uVar3) {
        local_c8 = sVar12.len;
        local_18 = sVar12.str;
        _Var15 = runtime::runtime_growslice(local_38,uVar3,local_110,1,&string___String_type);
        local_110 = _Var15.cap;
        uVar3 = _Var15.len;
        local_38 = _Var15.array;
        sVar12.len = local_c8;
        sVar12.str = local_18;
      }
      local_38[uVar3 - 1].len = sVar12.len;
      local_38[uVar3 - 1].str = sVar12.str;
    }
    local_10 = local_10 + 1;
    local_100 = local_100 + 1;
                    /* Unresolved local var: []int32 valRune@[???] */
                    /* Unresolved local var: int i@[???] */
  } while( true );
}

