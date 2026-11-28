// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).getToolsQueryValue  (FUNC-0xe8e6c0, entry 0xe8e6c0)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).getToolsQueryValue(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string query, map[string]string
   promptParamsMap,
   []app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateMessage
   messageTpl, string ~r0)
   Golang function info: {@address 021f5718 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_prompt.go:342
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).getToolsQueryValue(8, struct? {8, 8}, struct? {8,
   8}, 8, struct? {8, 8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   getToolsQueryValue(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

string app/internal/router/middleware::
       app_internal_router_middleware___middleware__getToolsQueryValue
                 (app_internal_router_middleware_middleware *self)

{
  string sVar1;
  undefined1 auVar2 [16];
  char cVar3;
  int in_RSI;
  int *in_RDI;
  runtime_hmap *in_R8;
  uint uVar4;
  undefined8 *in_R9;
  int in_R10;
  bool bVar5;
  string s;
  string s_00;
  string sVar6;
  string s_01;
  string sVar7;
  string s_02;
  string ky;
  string old;
  string old_00;
  string a0;
  string a2;
  string a2_00;
  multireturn_unsafe_Pointer_bool_ mVar8;
  string new;
  string new_00;
  app_internal_router_middleware_middleware *self_spill;
  int *piStack0000000000000020;
  undefined8 *puStack0000000000000038;
  uint8 local_d0 [32];
  uint8 local_b0 [8];
  undefined1 local_a8 [24];
  char *local_90;
  char *local_88;
  char *local_80;
  char *local_78;
  runtime_hmap *local_70;
  runtime_hiter local_68;
  
  piStack0000000000000020 = in_RDI;
  puStack0000000000000038 = in_R9;
                    /* Unresolved local var: string result@[???] */
  while (local_a8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (((in_RSI == 0x10) && (*piStack0000000000000020 == 0x7088bcef72657375)) &&
     (piStack0000000000000020[1] == -0x7643108b8f92908e)) {
    if (in_R10 == 0) {
      sVar7 = (string)ZEXT816(0);
    }
    else {
      s.len = in_R10 + -1;
      if (puStack0000000000000038[s.len * 4 + 1] == 4) {
        if (*(sdword *)puStack0000000000000038[s.len * 4] == 0x72657375) {
                    /* Unresolved local var: string tmp@[???] */
          s_01.len = puStack0000000000000038[s.len * 4 + 3];
          local_78 = (char *)puStack0000000000000038[s.len * 4 + 2];
                    /* Unresolved local var: string key@[???]
                       Unresolved local var: string val@[???] */
          runtime::runtime_duffzero_0047438b(&local_88);
          runtime::runtime_mapiterinit(&map_string_string___Map_type,in_R8,&local_68);
          while (local_68.key != (string *)0x0) {
            local_88 = *(char **)local_68.elem;
            s.len = *(int *)((int)local_68.elem + 8);
            a0.len = 2;
            a0.str = "{{";
            a2_00.len = 2;
            a2_00.str = "}}";
            sVar6 = runtime::runtime_concatstring3
                              ((runtime_tmpBuf *)local_b0,a0,*(string *)local_68.key,a2_00);
            s_01.len = s_01.len;
            s_01.str = local_78;
            new_00.len = s.len;
            new_00.str = local_88;
            sVar6 = strings::strings_Replace(s_01,sVar6,new_00,-1);
            s_01.len = sVar6.len;
            local_78 = sVar6.str;
            runtime::runtime_mapiternext(&local_68);
          }
          s_02.len = s_01.len;
          s_02.str = local_78;
          old_00.len = 0xd;
          old_00.str = "{{#context#}}";
          sVar7 = (string)strings::strings_Replace(s_02,old_00,(string)ZEXT816(0),-1);
        }
        else {
          sVar7 = (string)ZEXT816(0);
        }
      }
      else {
        sVar7 = (string)ZEXT816(0);
      }
    }
  }
  else {
    if (in_RSI == 0x12) {
      local_70 = in_R8;
      cVar3 = runtime::runtime_memequal(piStack0000000000000020,s_system_prompt_01100a7d,0x12);
      if (cVar3 != '\0') {
        if (in_R10 == 0) {
          return (string)ZEXT816(0);
        }
        if (puStack0000000000000038[1] != 6) {
          return (string)ZEXT816(0);
        }
        if (*(sdword *)*puStack0000000000000038 != 0x74737973) {
          return (string)ZEXT816(0);
        }
        if ((short)((sdword *)*puStack0000000000000038)[1] != 0x6d65) {
          return (string)ZEXT816(0);
        }
                    /* Unresolved local var: string tmp@[???] */
        s.len = puStack0000000000000038[3];
        local_80 = (char *)puStack0000000000000038[2];
                    /* Unresolved local var: string key@[???]
                       Unresolved local var: string val@[???] */
        runtime::runtime_duffzero_0047438b(&local_88);
        runtime::runtime_mapiterinit(&map_string_string___Map_type,local_70,&local_68);
        while (local_68.key != (string *)0x0) {
          local_90 = *(char **)local_68.elem;
          s_01.len = *(int *)((int)local_68.elem + 8);
          sVar6.len = 2;
          sVar6.str = "{{";
          a2.len = 2;
          a2.str = "}}";
          sVar6 = runtime::runtime_concatstring3(&local_d0,sVar6,*(string *)local_68.key,a2);
          s.len = s.len;
          s.str = local_80;
          new.len = s_01.len;
          new.str = local_90;
          sVar6 = strings::strings_Replace(s,sVar6,new,-1);
          s.len = sVar6.len;
          local_80 = sVar6.str;
          runtime::runtime_mapiternext(&local_68);
        }
        s_00.len = s.len;
        s_00.str = local_80;
        old.len = 0xd;
        old.str = "{{#context#}}";
        sVar7 = (string)strings::strings_Replace(s_00,old,(string)ZEXT816(0),-1);
        return sVar7;
      }
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: string val@[???] */
      in_R8 = local_70;
    }
    ky.len = in_RSI;
    ky.str = (char *)piStack0000000000000020;
    mVar8 = runtime::runtime_mapaccess2_faststr(&map_string_string___Map_type,in_R8,ky);
    bVar5 = mVar8.~r1 != false;
    uVar4 = 0;
    if (bVar5) {
      uVar4 = *(uint *)((int)mVar8.~r0 + 8);
    }
    sVar1.len = uVar4;
    sVar1.str = *(uint8 **)mVar8.~r0;
    auVar2._8_8_ = 0;
    auVar2._0_8_ = uVar4;
    sVar7 = (string)(auVar2 << 0x40);
    if (bVar5) {
      sVar7 = sVar1;
    }
  }
  return sVar7;
}

