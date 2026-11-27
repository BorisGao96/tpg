// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamRangeForCreateRun  (FUNC-0xe84940, entry 0xe84940)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamRangeForCreateRun(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/assistants_service/entity.CreateRunParam params,
   app/internal/web/service/assistants_service/entity.CreateRunParam ~r0,
   app/internal/web/service/assistants_service/entity.CreateRunParam ~r0, bool ~r1, string ~r2,
   error ~r3, int ~r4)
   Golang function info: {@address 021f4f00 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3926
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamRangeForCreateRun(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamRangeForCreateRun(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_app_internal_web_service_assistants_service_entity_CreateRunParam_bool_string_error_int__x86_64
* app/internal/router/middleware::
  app_internal_router_middleware___middleware__checkParamRangeForCreateRun
            (app_internal_router_middleware_middleware *self)

{
  string s;
  char cVar1;
  int iVar2;
  bool bVar3;
  string substr;
  undefined1 uStack0000000000000000;
  app_internal_router_middleware_middleware *self_spill;
  char *in_stack_00000018;
  int in_stack_00000020;
  string *in_stack_00000028;
  double *in_stack_00000030;
  double *in_stack_00000038;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    self = (app_internal_router_middleware_middleware *)runtime::runtime_morestack_noctxt(self);
  }
  if ((in_stack_00000028 != (string *)0x0) &&
     (iVar2 = runtime::runtime_countrunes(*in_stack_00000028), 0x3e800 < iVar2)) {
    return (multireturn_app_internal_web_service_assistants_service_entity_CreateRunParam_bool_string_error_int__x86_64
            *)self_spill;
  }
  if ((in_stack_00000020 < 6) ||
     (cVar1 = runtime::runtime_memequal(in_stack_00000018,"360GPT",6), cVar1 == '\0')) {
    s.len = in_stack_00000020;
    s.str = in_stack_00000018;
    substr.len = 6;
    substr.str = "360gpt";
    iVar2 = strings::strings_Index(s,substr);
    bVar3 = -1 < iVar2;
  }
  else {
    bVar3 = true;
  }
  if (bVar3) {
    if ((in_stack_00000030 != (double *)0x0) &&
       ((*in_stack_00000030 < 0.0 || (1.0 < *in_stack_00000030)))) {
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateRunParam_bool_string_error_int__x86_64
              *)self_spill;
    }
    if ((in_stack_00000038 != (double *)0x0) &&
       ((*in_stack_00000038 < 0.0 || (1.0 < *in_stack_00000038)))) {
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateRunParam_bool_string_error_int__x86_64
              *)self_spill;
    }
  }
  else {
    if ((in_stack_00000030 != (double *)0x0) &&
       ((*in_stack_00000030 < 0.0 || (2.0 < *in_stack_00000030)))) {
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateRunParam_bool_string_error_int__x86_64
              *)self_spill;
    }
    if ((in_stack_00000038 != (double *)0x0) &&
       ((*in_stack_00000038 <= 0.0 || (1.0 < *in_stack_00000038)))) {
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateRunParam_bool_string_error_int__x86_64
              *)self_spill;
    }
  }
  return (multireturn_app_internal_web_service_assistants_service_entity_CreateRunParam_bool_string_error_int__x86_64
          *)self_spill;
}

