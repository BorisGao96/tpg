// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamRangeForModifyAssistant  (FUNC-0xe81480, entry 0xe81480)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamRangeForModifyAssistant(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/assistants_service/entity.ModifyAssistantParam params,
   app/internal/web/service/assistants_service/entity.ModifyAssistantParam ~r0,
   app/internal/web/service/assistants_service/entity.ModifyAssistantParam ~r0, bool ~r1, string
   ~r2, error ~r3, int ~r4)
   Golang function info: {@address 021f4a88 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3647
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamRangeForModifyAssistant(8, struct? {8, 8})
   ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamRangeForModifyAssistant(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_app_internal_web_service_assistants_service_entity_ModifyAssistantParam_bool_string_error_int__x86_64
* app/internal/router/middleware::
  app_internal_router_middleware___middleware__checkParamRangeForModifyAssistant
            (app_internal_router_middleware_middleware *self)

{
  string s;
  char cVar1;
  int iVar2;
  float64 *pfVar3;
  bool bVar4;
  string substr;
  undefined1 uStack0000000000000000;
  app_internal_router_middleware_middleware *self_spill;
  int in_stack_00000010;
  string *in_stack_00000018;
  string *in_stack_00000020;
  string *in_stack_00000028;
  double *in_stack_00000030;
  double *in_stack_00000038;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    self = (app_internal_router_middleware_middleware *)runtime::runtime_morestack_noctxt(self);
  }
  if ((in_stack_00000018 != (string *)0x0) &&
     (iVar2 = runtime::runtime_countrunes(*in_stack_00000018), 0x100 < iVar2)) {
    return (multireturn_app_internal_web_service_assistants_service_entity_ModifyAssistantParam_bool_string_error_int__x86_64
            *)self_spill;
  }
  if ((in_stack_00000020 != (string *)0x0) &&
     (iVar2 = runtime::runtime_countrunes(*in_stack_00000020), 0x200 < iVar2)) {
    return (multireturn_app_internal_web_service_assistants_service_entity_ModifyAssistantParam_bool_string_error_int__x86_64
            *)self_spill;
  }
  if ((in_stack_00000028 != (string *)0x0) &&
     (iVar2 = runtime::runtime_countrunes(*in_stack_00000028), 0x3e800 < iVar2)) {
    return (multireturn_app_internal_web_service_assistants_service_entity_ModifyAssistantParam_bool_string_error_int__x86_64
            *)self_spill;
  }
  if ((in_stack_00000010 < 6) ||
     (cVar1 = runtime::runtime_memequal(self_spill,"360GPT",6), cVar1 == '\0')) {
    s.len = in_stack_00000010;
    s.str = (char *)self_spill;
    substr.len = 6;
    substr.str = "360gpt";
    iVar2 = strings::strings_Index(s,substr);
    bVar4 = -1 < iVar2;
  }
  else {
    bVar4 = true;
  }
  if (!bVar4) {
    if (in_stack_00000030 != (double *)0x0) {
      if ((*in_stack_00000030 < 0.0) || (2.0 < *in_stack_00000030)) {
        return (multireturn_app_internal_web_service_assistants_service_entity_ModifyAssistantParam_bool_string_error_int__x86_64
                *)self_spill;
      }
      if (in_stack_00000030 != (double *)0x0) goto LAB_00e81829;
    }
                    /* Unresolved local var: float64 * &temperature@[???] */
    pfVar3 = runtime::runtime_newobject(&float64___Float64_type);
    *pfVar3 = 1.0;
LAB_00e81829:
    if (in_stack_00000038 != (double *)0x0) {
      if ((*in_stack_00000038 <= 0.0) || (1.0 < *in_stack_00000038)) {
        return (multireturn_app_internal_web_service_assistants_service_entity_ModifyAssistantParam_bool_string_error_int__x86_64
                *)self_spill;
      }
      if (in_stack_00000038 != (double *)0x0) {
        return (multireturn_app_internal_web_service_assistants_service_entity_ModifyAssistantParam_bool_string_error_int__x86_64
                *)self_spill;
      }
    }
                    /* Unresolved local var: float64 * &topP@[???] */
    pfVar3 = runtime::runtime_newobject(&float64___Float64_type);
    *pfVar3 = 1.0;
    return (multireturn_app_internal_web_service_assistants_service_entity_ModifyAssistantParam_bool_string_error_int__x86_64
            *)self_spill;
  }
  if (in_stack_00000030 != (double *)0x0) {
    if ((*in_stack_00000030 < 0.0) || (1.0 < *in_stack_00000030)) {
      return (multireturn_app_internal_web_service_assistants_service_entity_ModifyAssistantParam_bool_string_error_int__x86_64
              *)self_spill;
    }
    if (in_stack_00000030 != (double *)0x0) goto LAB_00e81659;
  }
                    /* Unresolved local var: float64 * &tmp@[???] */
  pfVar3 = runtime::runtime_newobject(&float64___Float64_type);
  *pfVar3 = 0.9;
LAB_00e81659:
  if (in_stack_00000038 != (double *)0x0) {
    if ((*in_stack_00000038 < 0.0) || (1.0 < *in_stack_00000038)) {
      return (multireturn_app_internal_web_service_assistants_service_entity_ModifyAssistantParam_bool_string_error_int__x86_64
              *)self_spill;
    }
    if (in_stack_00000038 != (double *)0x0) {
      return (multireturn_app_internal_web_service_assistants_service_entity_ModifyAssistantParam_bool_string_error_int__x86_64
              *)self_spill;
    }
  }
                    /* Unresolved local var: float64 * &tmp@[???] */
  pfVar3 = runtime::runtime_newobject(&float64___Float64_type);
  *pfVar3 = 0.5;
  return (multireturn_app_internal_web_service_assistants_service_entity_ModifyAssistantParam_bool_string_error_int__x86_64
          *)self_spill;
}

