// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamRangeForCreateThreadAndRun  (FUNC-0xe85d00, entry 0xe85d00)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamRangeForCreateThreadAndRun(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/assistants_service/entity.CreateThreadAndRunParam params,
   app/internal/web/service/assistants_service/entity.CreateThreadAndRunParam ~r0, bool ~r1, string
   ~r2, error ~r3, int ~r4)
   Golang function info: {@address 021f5060 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:4016
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamRangeForCreateThreadAndRun(8, struct? {8,
   8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamRangeForCreateThreadAndRun(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam_bool_string_error_int_
* app/internal/router/middleware::
  app_internal_router_middleware___middleware__checkParamRangeForCreateThreadAndRun
            (app_internal_router_middleware_middleware *self)

{
  int *piVar1;
  string s;
  char cVar2;
  int iVar3;
  int iVar4;
  bool bVar5;
  string substr;
  undefined1 uStack0000000000000000;
  app_internal_router_middleware_middleware *self_spill;
  undefined8 *in_stack_00000018;
  int in_stack_00000020;
  char *in_stack_00000030;
  int in_stack_00000038;
  string *in_stack_00000040;
  undefined8 uStack0000000000000048;
  double *in_stack_00000050;
  undefined1 uStack0000000000000068;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  runtime::runtime_duffzero_0047438b(&uStack0000000000000048);
  if ((in_stack_00000040 != (string *)0x0) &&
     (iVar3 = runtime::runtime_countrunes(*in_stack_00000040), 0x3e800 < iVar3)) {
    runtime::runtime_duffcopy_004746ec(&uStack0000000000000068,&self_spill);
    return (multireturn_app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam_bool_string_error_int_
            *)&DAT_00000001;
  }
  for (iVar4 = 0; iVar4 < in_stack_00000020; iVar4 = iVar4 + 1) {
    piVar1 = (int *)*in_stack_00000018;
    if (((in_stack_00000018[1] != 4) || ((sdword)*piVar1 != 0x72657375)) &&
       ((in_stack_00000018[1] != 9 || ((*piVar1 != 0x6e61747369737361 || ((char)piVar1[1] != 't'))))
       )) {
      runtime::runtime_duffcopy_004746ec(&uStack0000000000000068,&self_spill);
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam_bool_string_error_int_
              *)&DAT_00000001;
    }
    in_stack_00000018 = in_stack_00000018 + 4;
  }
  if ((in_stack_00000038 < 6) ||
     (cVar2 = runtime::runtime_memequal(in_stack_00000030,"360GPT",6), cVar2 == '\0')) {
    s.len = in_stack_00000038;
    s.str = in_stack_00000030;
    substr.len = 6;
    substr.str = "360gpt";
    iVar3 = strings::strings_Index(s,substr);
    bVar5 = -1 < iVar3;
  }
  else {
    bVar5 = true;
  }
  if (bVar5) {
    if ((uStack0000000000000048 != (double *)0x0) &&
       ((*uStack0000000000000048 < 0.0 || (1.0 < *uStack0000000000000048)))) {
      runtime::runtime_duffcopy_004746ec(&uStack0000000000000068,&self_spill);
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam_bool_string_error_int_
              *)&DAT_00000001;
    }
    if ((in_stack_00000050 != (double *)0x0) &&
       ((*in_stack_00000050 < 0.0 || (1.0 < *in_stack_00000050)))) {
      runtime::runtime_duffcopy_004746ec(&uStack0000000000000068,&self_spill);
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam_bool_string_error_int_
              *)&DAT_00000001;
    }
  }
  else {
    if ((uStack0000000000000048 != (double *)0x0) &&
       ((*uStack0000000000000048 < 0.0 || (2.0 < *uStack0000000000000048)))) {
      runtime::runtime_duffcopy_004746ec(&uStack0000000000000068,&self_spill);
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam_bool_string_error_int_
              *)&DAT_00000001;
    }
    if ((in_stack_00000050 != (double *)0x0) &&
       ((*in_stack_00000050 <= 0.0 || (1.0 < *in_stack_00000050)))) {
      runtime::runtime_duffcopy_004746ec(&uStack0000000000000068,&self_spill);
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam_bool_string_error_int_
              *)&DAT_00000001;
    }
  }
  runtime::runtime_duffcopy_004746ec(&uStack0000000000000068,&self_spill);
  return (multireturn_app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam_bool_string_error_int_
          *)0x0;
}

