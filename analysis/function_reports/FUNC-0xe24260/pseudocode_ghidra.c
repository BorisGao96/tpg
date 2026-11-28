// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream.func1  (FUNC-0xe24260, entry 0xe24260)


/* WARNING: Removing unreachable block (ram,0x00e2470a) */
/* WARNING: Removing unreachable block (ram,0x00e24626) */
/* WARNING: Removing unreachable block (ram,0x00e24560) */
/* WARNING: Removing unreachable block (ram,0x00e2477d) */
/* WARNING: Removing unreachable block (ram,0x00e2468c) */
/* WARNING: Removing unreachable block (ram,0x00e24451) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream.func1(int
   i)
   Golang function info: {@address 021e9a78 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:4277
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream.func1(8)
   ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__processSensitiveAnswerNewForNotStream_func1
               (struct___F_uintptr__X0__sync_WaitGroup__X1____int32__X2__chat_service_service__X3_core_Context__X4___chat_service_SensitiveAnswerRst__X5__int__X6__string__X7__string__
                *_context)

{
  uint uVar1;
  int iVar2;
  uint in_RAX;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  undefined8 extraout_R8;
  int extraout_R9;
  string sVar11;
  string s;
  string s_00;
  string new;
  string new_00;
  __rune a;
  __rune a_00;
  __rune a_01;
  multireturn_bool_bool_string_error_int_ mVar12;
  uint uStack0000000000000008;
  uint local_b8;
  uint8 local_b0 [32];
  uint8 local_90 [32];
  app_internal_web_service_chat_service_SensitiveAnswerRst *local_70;
  char *local_68;
  char *local_60;
  app_internal_web_service_chat_service_service *local_58;
  char *local_50;
  unsafe_Pointer local_48;
  string *local_40;
  __int32 *local_38;
  string *local_30;
  int *local_28;
  code *local_20;
  sync_WaitGroup *psStack_18;
  code **local_10;
  
  uStack0000000000000008 = in_RAX;
                    /* Unresolved local var: sync.WaitGroup * &wg@[???]
                       Unresolved local var: []int32 * &questionAllRune@[???]
                       Unresolved local var: app/internal/web/service/chat_service.service * s@[???]
                       Unresolved local var: int * &j@[???]
                       Unresolved local var: string * &reasoningContent@[???]
                       Unresolved local var: string * &msgContent@[???]
                       Unresolved local var: int endIdx@[???]
                       Unresolved local var: bool hit@[???]
                       Unresolved local var: bool mask@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var:
                       []app/internal/web/service/chat_service.SensitiveAnswerRst.6
                       sensitiveRst@[???]
                       Unresolved local var: string inputMask@[???]
                       Unresolved local var: error err@[???] */
  while (&local_b8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  psStack_18 = _context->X0;
  local_b8 = (int)uStack0000000000000008 / 300;
  uVar9 = uStack0000000000000008 + 300;
  local_38 = _context->X1;
  local_70 = (_context->X4).array;
  uVar1 = (_context->X4).len;
  local_40 = _context->X6;
  local_30 = _context->X7;
  local_58 = _context->X2;
  local_48 = (_context->X3).data;
  local_28 = _context->X5;
  local_20 = 
  app_internal_web_service_chat_service___service__processSensitiveAnswerNewForNotStream_func1_1;
  local_10 = &local_20;
  time::time_Sleep(local_b8 * 20000000);
  uVar3 = local_38->len;
  if ((int)uVar3 < (int)uVar9) {
    uVar9 = uVar3;
  }
  if ((uint)local_38->cap < uVar9) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceAcap();
  }
  if (uVar9 < uStack0000000000000008) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceB(uStack0000000000000008,uVar3,uVar9);
  }
  iVar10 = uVar9 - uStack0000000000000008;
  iVar6 = local_38->cap - uStack0000000000000008;
  uVar3 = uStack0000000000000008 << 2;
  a.len = iVar10;
  a.array = (int32 *)((int)local_38->array + (-iVar6 >> 0x3f & uVar3));
  a.cap = iVar6;
  runtime::runtime_slicerunetostring((runtime_tmpBuf *)0x0,a);
  mVar12 = app_internal_web_service_chat_service___service__processSensitiveAnswerCommon(local_58);
  pcVar5 = mVar12._16_8_;
  iVar6 = mVar12.~r3._6_8_;
  uVar8 = mVar12.~r2._6_8_;
  uVar4 = mVar12._0_8_;
  if (mVar12._32_8_ != (error_itab *)0x0) {
    if (uVar1 <= local_b8) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    local_70[local_b8].IsHit = false;
    local_70[local_b8].IsMask = false;
    local_70[local_b8].Err.tab = mVar12._32_8_;
    local_70[local_b8].ErrCode = extraout_R9;
    local_70[local_b8].Err.data =
         (unsafe_Pointer)CONCAT62((int6)((uint)extraout_R8 >> 0x10),mVar12.~r4._6_2_);
    (**local_10)();
    return;
  }
  if (iVar6 != 0) {
    local_50 = pcVar5;
    if (*local_28 == 0) {
      if ((uint)local_38->cap < uVar9) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicSliceAcap(uVar4,uVar8,uVar9);
      }
      local_60 = local_40->str;
      iVar2 = local_40->len;
      iVar7 = local_38->cap - uStack0000000000000008;
      a_00.len = iVar10;
      a_00.array = (int32 *)((int)local_38->array + (uVar3 & -iVar7 >> 0x3f));
      a_00.cap = iVar7;
      sVar11 = runtime::runtime_slicerunetostring(&local_90,a_00);
      s.len = iVar2;
      s.str = local_60;
      new.len = iVar6;
      new.str = local_50;
      sVar11 = strings::strings_Replace(s,sVar11,new,-1);
      *local_40 = sVar11;
    }
    else {
      if ((uint)local_38->cap < uVar9) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicSliceAcap(uVar4,uVar8,uVar9);
      }
      local_68 = local_30->str;
      iVar2 = local_30->len;
      iVar7 = local_38->cap - uStack0000000000000008;
      a_01.len = iVar10;
      a_01.array = (int32 *)((int)local_38->array + (uVar3 & -iVar7 >> 0x3f));
      a_01.cap = iVar7;
      sVar11 = runtime::runtime_slicerunetostring(&local_b0,a_01);
      s_00.len = iVar2;
      s_00.str = local_68;
      new_00.len = iVar6;
      new_00.str = local_50;
      sVar11 = strings::strings_Replace(s_00,sVar11,new_00,-1);
      *local_30 = sVar11;
    }
    uVar4 = (uint)mVar12.~r0;
    uVar8 = (uint)mVar12.~r2.str._6_1_;
  }
  if ((char)uVar4 != '\0') {
    if (uVar1 <= local_b8) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    local_70[local_b8].IsHit = true;
    local_70[local_b8].IsMask = false;
    local_70[local_b8].Err.tab = (error_itab *)0x0;
    local_70[local_b8].ErrCode = 0;
    local_70[local_b8].Err.data = (unsafe_Pointer)0x0;
    (**local_10)();
    return;
  }
  if ((char)uVar8 == '\0') {
    if (uVar1 <= local_b8) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    local_70[local_b8].IsHit = false;
    local_70[local_b8].IsMask = false;
    local_70[local_b8].Err.tab = (error_itab *)0x0;
    local_70[local_b8].ErrCode = 0;
    local_70[local_b8].Err.data = (unsafe_Pointer)0x0;
    (**local_10)();
    return;
  }
  if (uVar1 <= local_b8) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex();
  }
  local_70[local_b8].IsHit = false;
  local_70[local_b8].IsMask = true;
  local_70[local_b8].Err.tab = (error_itab *)0x0;
  local_70[local_b8].ErrCode = 0;
  local_70[local_b8].Err.data = (unsafe_Pointer)0x0;
  (**local_10)();
  return;
}

