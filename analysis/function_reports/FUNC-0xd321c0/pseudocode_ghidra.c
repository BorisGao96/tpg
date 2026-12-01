// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service/entity::app/internal/web/service/chat_service/entity.selectSecurityAction  (FUNC-0xd321c0, entry 0xd321c0)


/* DWARF original prototype: void
   app/internal/web/service/chat_service/entity.selectSecurityAction([]string actions, string ~r0)
   Golang function info: {@address 021c81f8 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/entity/param.go:197
   Golang stacktrace signature: func
   app/internal/web/service/chat_service/entity.selectSecurityAction(struct? {8, 8, 8}) ??? */

string app/internal/web/service/chat_service/entity::
       app_internal_web_service_chat_service_entity_selectSecurityAction(__string actions)

{
  undefined *puVar1;
  char cVar2;
  int iVar3;
  string sVar4;
  __string actions_spill;
  int local_88;
  uint8 *local_80;
  string *local_78;
  undefined **local_70;
  undefined *local_68;
  undefined8 local_60;
  undefined *local_58;
  undefined8 local_50;
  undefined *local_48;
  undefined8 local_40;
  undefined *local_38;
  undefined8 local_30;
  undefined *local_28;
  undefined8 local_20;
  undefined *local_18;
  undefined8 local_10;
  
  while (&local_30 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
                    /* Unresolved local var: string candidate@[???] */
  runtime::runtime_duffzero_0047438b(&local_88);
  local_60 = 6;
  local_68 = &DAT_010f298c;
  local_50 = 5;
  local_58 = &DAT_010ef2d7;
  local_40 = 6;
  local_48 = &DAT_010f2992;
  local_30 = 8;
  local_38 = &DAT_010f5b6f;
  local_20 = 7;
  local_28 = &DAT_010f4262;
  local_10 = 4;
  local_18 = &DAT_010ea9fb;
  local_70 = &local_68;
  local_88 = 0;
  do {
    if (5 < local_88) {
      return (string)ZEXT816(0);
    }
    local_80 = *local_70;
    puVar1 = local_70[1];
    local_78 = actions.array;
    for (iVar3 = 0; iVar3 < actions.len; iVar3 = iVar3 + 1) {
      sVar4 = app_internal_web_service_chat_service_entity_normalizeSecurityAction(*local_78);
      if (((undefined *)sVar4.len == puVar1) &&
         (cVar2 = runtime::runtime_memequal(sVar4.str,local_80,(undefined *)sVar4.len),
         cVar2 != '\0')) {
        sVar4.len = (int)puVar1;
        sVar4.str = local_80;
        return sVar4;
      }
      local_78 = local_78 + 1;
    }
    local_70 = local_70 + 2;
    local_88 = local_88 + 1;
                    /* Unresolved local var: string action@[???] */
  } while( true );
}

