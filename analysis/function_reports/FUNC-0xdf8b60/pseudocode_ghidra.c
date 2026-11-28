// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getStreamId  (FUNC-0xdf8b60, entry 0xdf8b60)


/* WARNING: Removing unreachable block (ram,0x00df8c23) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).getStreamId(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021e87f0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:622
   Golang stacktrace signature: func app/internal/web/service/chat_service.(*service).getStreamId(8,
   struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*service) getStreamId(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_string_error_int_
app/internal/web/service/chat_service::app_internal_web_service_chat_service___service__getStreamId
          (app_internal_web_service_chat_service_service *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  github_com_google_uuid_UUID uuid;
  runtime_itab *extraout_RAX;
  unsafe_Pointer pvVar1;
  void *in_RCX;
  runtime_itab *in_RBX;
  void *extraout_RBX;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined1 auVar4 [16];
  string val;
  error eVar5;
  __uint8 dst;
  multireturn_string_error_int_ mVar6;
  multireturn_string_error_int_ mVar7;
  string message;
  __interface___ args;
  app_internal_web_service_chat_service_service *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined4 in_stack_ffffffffffffff40;
  undefined4 in_stack_ffffffffffffff44;
  undefined4 in_stack_ffffffffffffff48;
  undefined4 in_stack_ffffffffffffff4c;
  runtime_itab *local_98;
  int local_90;
  uint8 local_64 [32];
  undefined4 local_44;
  undefined4 uStack_40;
  undefined4 uStack_3c;
  undefined4 uStack_38;
  undefined4 uStack_34;
  undefined8 local_30;
  undefined8 uStack_28;
  void *local_20;
  interface___ (*local_18) [2];
  char *local_10;
  
  uVar2 = 0;
  uVar3 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: error err@[???]
                       Unresolved local var: string streamId@[???] */
  while (&uStack_40 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  github.com/google/uuid::github_com_google_uuid_NewUUID();
  if (extraout_RAX == (runtime_itab *)0x0) {
                    /* Unresolved local var: uint8[36] buf@[???] */
    local_44 = (undefined4)uVar2;
    uStack_3c = (undefined4)((uint)uVar2 >> 0x20);
    uStack_38 = (undefined4)uVar3;
    uStack_34 = (undefined4)((uint)uVar3 >> 0x20);
    uuid[4] = (char)in_stack_ffffffffffffff44;
    uuid[5] = (char)((dword)in_stack_ffffffffffffff44 >> 8);
    uuid[6] = (char)((dword)in_stack_ffffffffffffff44 >> 0x10);
    uuid[7] = (char)((dword)in_stack_ffffffffffffff44 >> 0x18);
    uuid[0] = (char)in_stack_ffffffffffffff40;
    uuid[1] = (char)((dword)in_stack_ffffffffffffff40 >> 8);
    uuid[2] = (char)((dword)in_stack_ffffffffffffff40 >> 0x10);
    uuid[3] = (char)((dword)in_stack_ffffffffffffff40 >> 0x18);
    uuid[8] = (char)in_stack_ffffffffffffff48;
    uuid[9] = (char)((dword)in_stack_ffffffffffffff48 >> 8);
    uuid[10] = (char)((dword)in_stack_ffffffffffffff48 >> 0x10);
    uuid[0xb] = (char)((dword)in_stack_ffffffffffffff48 >> 0x18);
    uuid[0xc] = (char)in_stack_ffffffffffffff4c;
    uuid[0xd] = (char)((dword)in_stack_ffffffffffffff4c >> 8);
    uuid[0xe] = (char)((dword)in_stack_ffffffffffffff4c >> 0x10);
    uuid[0xf] = (char)((dword)in_stack_ffffffffffffff4c >> 0x18);
    dst.len = 0x24;
    dst.array = (uint8 *)&local_44;
    dst.cap = 0x24;
    uStack_40 = local_44;
    local_30 = uVar2;
    uStack_28 = uVar3;
    github.com/google/uuid::github_com_google_uuid_encodeHex(dst,uuid);
    runtime::runtime_slicebytetostring(&local_64,(uint8 *)&local_44,0x24);
    mVar7.~r0 = v.src.corp.qihoo.net/soweb/go-lego/pkg/md5::
                v_src_corp_qihoo_net_soweb_go_lego_pkg_md5___md5__Encrypt(&local_98);
    mVar7.~r1.tab = (runtime_itab *)0x0;
    mVar7.~r1.data = (void *)0x0;
    mVar7.~r2 = 0;
    return mVar7;
  }
  local_98 = extraout_RAX;
  local_20 = extraout_RBX;
  auVar4 = (*(code *)extraout_RAX->fun[0])(extraout_RBX);
  local_90 = auVar4._8_8_;
  local_10 = auVar4._0_8_;
  local_18 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_18)[0].tab = (interface____itab *)&string___String_type;
  (*local_18)[0].data = &gostr_completion_streamId_uuid_generat;
  val.len = local_90;
  val.str = local_10;
  pvVar1 = runtime::runtime_convTstring(val);
  (*local_18)[1].tab = (interface____itab *)&string___String_type;
  (*local_18)[1].data = pvVar1;
  c.data = pvStack0000000000000018;
  c.tab = prStack0000000000000010;
  args.len = 2;
  args.array = (interface___ *)local_18;
  args.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
  eVar5.data = local_20;
  eVar5.tab = local_98;
  message.len = 0x27;
  message.str = (uint8 *)"completion streamId uuid generate error";
  eVar5 = github.com/pkg/errors::github_com_pkg_errors_Wrap(eVar5,message);
  mVar6.~r1.tab = eVar5.tab;
  mVar6.~r0.str = (uint8 *)0x0;
  mVar6.~r0.len = 0;
  mVar6.~r2 = 0x277e;
  mVar6.~r1.data = eVar5.data;
  return mVar6;
}

