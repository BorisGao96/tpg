// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.getErrorEventDataFromErrCode  (FUNC-0xe18fe0, entry 0xe18fe0)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.getErrorEventDataFromErrCode(int errCode, []uint8 ~r0)
   Golang function info: {@address 021e9448 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:3301
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.getErrorEventDataFromErrCode(8) ??? */

__uint8 app/internal/web/service/chat_service::
        app_internal_web_service_chat_service_getErrorEventDataFromErrCode(int errCode)

{
  undefined8 *puVar1;
  unsafe_Pointer pvVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  any v;
  multireturn___byte_error_ mVar5;
  undefined1 uStack0000000000000000;
  int errCode_spill;
  int local_20;
  undefined8 local_18;
  undefined8 uStack_10;
  
                    /* Unresolved local var: []uint8 byteData@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service/entity.ReplyResponse rst@[???] */
  uVar3 = 0;
  uVar4 = 0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_20 = errCode;
  local_18 = uVar3;
  uStack_10 = uVar4;
  puVar1 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                      errCode);
  local_18 = *puVar1;
  uStack_10 = puVar1[1];
  pvVar2 = runtime::runtime_convT
                     (&app/internal/web/service/chat_service/entity::
                       app_internal_web_service_chat_service_entity_ReplyResponse___Struct_type.Type
                      ,&local_20);
  v.data = pvVar2;
  v.tab = (interface____itab *)
          &app/internal/web/service/chat_service/entity::
           app_internal_web_service_chat_service_entity_ReplyResponse___Struct_type;
  mVar5 = encoding/json::encoding_json_Marshal(v);
  return (__uint8)mVar5.~r0;
}

