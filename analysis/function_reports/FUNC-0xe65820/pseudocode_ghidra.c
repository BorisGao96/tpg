// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.checkFunctionParamExist  (FUNC-0xe65820, entry 0xe65820)


/* DWARF original prototype: void
   app/internal/router/middleware.checkFunctionParamExist(app/internal/web/service/chat_service.CompletionsParam
   params, bool ~r0)
   Golang function info: {@address 021f2d48 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:801
   Golang stacktrace signature: func app/internal/router/middleware.checkFunctionParamExist() ??? */

bool app/internal/router/middleware::app_internal_router_middleware_checkFunctionParamExist
               (app_internal_web_service_chat_service_CompletionsParam params)

{
  bool bVar1;
  char cVar2;
  app_internal_router_middleware_ToolStruct *paVar3;
  int iVar4;
  any v;
  multireturn___byte_error_ mVar5;
  any v_00;
  undefined4 local_18;
  undefined4 uStack_14;
  undefined4 uStack_10;
  undefined4 uStack_c;
  
                    /* Unresolved local var: app/internal/router/middleware.ToolStruct.1 *
                       &toolStu@[???] */
  while (&local_18 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  paVar3 = runtime::runtime_newobject(&app_internal_router_middleware_ToolStruct___Struct_type.Type)
  ;
  (paVar3->Type).str = (char *)0x0;
  (paVar3->Function).Name.str = (char *)0x0;
                    /* Unresolved local var: map[string]interface_{} toolChoice@[???] */
  if ((internal_abi_MapType *)params.ToolChoice._type == &map_string_interface______Map_type) {
    v.data = params.ToolChoice.data;
    v.tab = (interface____itab *)&map_string_interface______Map_type;
                    /* Unresolved local var: []uint8 toolChoiceJson@[???] */
    mVar5 = encoding/json::encoding_json_Marshal(v);
    bVar1 = encoding/json::encoding_json_Valid(mVar5.~r0);
    if (((bVar1) &&
        (v_00.data = paVar3,
        v_00.tab = (interface____itab *)&_app_internal_router_middleware_ToolStruct___Pointer_type,
        encoding/json::encoding_json_Unmarshal(mVar5.~r0,v_00), (paVar3->Type).len == 8)) &&
       (*(int *)(paVar3->Type).str == 0x6e6f6974636e7566)) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct
                       val@[???] */
      iVar4 = 0;
      do {
        if (params.Tools.len <= iVar4) {
          return false;
        }
        local_18 = *(undefined4 *)&(params.Tools.array)->Retrieval;
        uStack_14 = *(undefined4 *)((int)&(params.Tools.array)->Retrieval + 4);
        uStack_10 = *(undefined4 *)&(params.Tools.array)->Browser;
        uStack_c = *(undefined4 *)((int)&(params.Tools.array)->Browser + 4);
        if ((((params.Tools.array)->Type).len == 8) &&
           (*(int *)((params.Tools.array)->Type).str == 0x6e6f6974636e7566)) {
          if ((paVar3->Function).Name.len == ((params.Tools.array)->Function->Name).len) {
            cVar2 = runtime::runtime_memequal
                              (((params.Tools.array)->Function->Name).str,
                               (paVar3->Function).Name.str);
          }
          else {
            cVar2 = '\0';
          }
          if (cVar2 != '\0') {
            return true;
          }
        }
        params.Tools.array = params.Tools.array + 1;
        iVar4 = iVar4 + 1;
      } while( true );
    }
  }
  return true;
}

