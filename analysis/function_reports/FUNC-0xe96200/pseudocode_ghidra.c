// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByWebSearch.func1  (FUNC-0xe96200, entry 0xe96200)


/* WARNING: Removing unreachable block (ram,0x00e962e0) */
/* WARNING: Removing unreachable block (ram,0x00e963f6) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).updateParamByWebSearch.func1(void)
   Golang function info: {@address 021f5ba8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:100
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).updateParamByWebSearch.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__updateParamByWebSearch_func1(_closure *_context)

{
  _closureF *p_Var1;
  undefined8 *puVar2;
  internal_abi_Type *piVar3;
  int iVar4;
  int iVar5;
  unsafe_Pointer pvVar6;
  int iVar7;
  string sVar8;
  string old;
  undefined1 uStack0000000000000000;
  
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &param@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  p_Var1 = _context[1].F;
  if (((((*(int *)(p_Var1 + 0x18) != 0) &&
        (puVar2 = *(undefined8 **)(p_Var1 + 0x10), puVar2[1] == 6)) &&
       (*(sdword *)*puVar2 == 0x74737973)) &&
      (((short)((sdword *)*puVar2)[1] == 0x6d65 &&
       (piVar3 = (internal_abi_Type *)puVar2[2], piVar3 != (internal_abi_Type *)0x0)))) &&
     ((piVar3->Hash == 0x778cdb8 && (piVar3 == &string___String_type)))) {
                    /* Unresolved local var: string inputStr@[???] */
    sVar8.len = 0xd;
    sVar8.str = "{{#context#}}";
    sVar8 = strings::strings_Replace(*(string *)puVar2[3],sVar8,(string)ZEXT816(0),-1);
    pvVar6 = runtime::runtime_convTstring(sVar8);
    if (*(int *)(p_Var1 + 0x18) == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    iVar4 = *(int *)(p_Var1 + 0x10);
    *(internal_abi_Type **)(iVar4 + 0x10) = &string___String_type;
    *(unsafe_Pointer *)(iVar4 + 0x18) = pvVar6;
  }
  iVar4 = *(int *)(p_Var1 + 0x18);
  if (iVar4 != 0) {
    iVar5 = *(int *)(p_Var1 + 0x10);
    iVar7 = iVar4 * 0x70;
    if ((*(int *)(iVar7 + -0x68 + iVar5) == 4) &&
       (**(sdword **)(iVar7 + -0x70 + iVar5) == 0x72657375)) {
      piVar3 = *(internal_abi_Type **)(iVar7 + -0x60 + iVar5);
      if ((piVar3 != (internal_abi_Type *)0x0) &&
         ((piVar3->Hash == 0x778cdb8 && (piVar3 == &string___String_type)))) {
                    /* Unresolved local var: string inputStr@[???] */
        old.len = 0xd;
        old.str = "{{#context#}}";
        sVar8 = strings::strings_Replace
                          (**(string **)(iVar7 + -0x58 + iVar5),old,(string)ZEXT816(0),-1);
        pvVar6 = runtime::runtime_convTstring(sVar8);
        if (*(uint *)(p_Var1 + 0x18) <= iVar4 - 1U) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex(iVar4 - 1U);
        }
        iVar4 = *(int *)(p_Var1 + 0x10);
        *(internal_abi_Type **)(iVar7 + -0x60 + iVar4) = &string___String_type;
        *(unsafe_Pointer *)(iVar7 + -0x58 + iVar4) = pvVar6;
      }
    }
  }
  return;
}

