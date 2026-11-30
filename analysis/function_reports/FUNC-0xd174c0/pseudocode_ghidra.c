// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/util::app/internal/pkg/util.ContextIsNil  (FUNC-0xd174c0, entry 0xd174c0)


/* DWARF original prototype: void
   app/internal/pkg/util.ContextIsNil(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context ctx, bool
   ~r0)
   Golang function info: {@address 021c3418 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/util/common.go:10
   Golang stacktrace signature: func app/internal/pkg/util.ContextIsNil(struct? {8, 8}) ??? */

bool app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
               (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx)

{
  internal_abi_Type *piVar1;
  dword dVar2;
  void *pvVar3;
  bool bVar4;
  reflect_Value rVar5;
  reflect_Value self;
  string sVar6;
  undefined1 uStack0000000000000000;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_spill;
  
                    /* Unresolved local var: reflect.Value rv@[???] */
  pvVar3 = ctx.data;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (ctx.tab == (runtime_itab *)0x0) {
    return true;
  }
  piVar1 = (internal_abi_Type *)(ctx.tab)->_type;
  if (piVar1 == (internal_abi_Type *)0x0) {
    piVar1 = (internal_abi_Type *)0x0;
    pvVar3 = (void *)0x0;
    rVar5.flag = 0;
  }
  else {
                    /* Unresolved local var: internal/abi.Type * t@[???]
                       Unresolved local var: reflect.flag f@[???] */
    if (piVar1 == (internal_abi_Type *)0x0) {
      piVar1 = (internal_abi_Type *)0x0;
      pvVar3 = (void *)0x0;
      rVar5.flag = 0;
    }
    else {
      rVar5.flag = (uint)(piVar1->Kind_ & 0x1f);
      if ((piVar1->Kind_ & 0x20) == 0) {
        rVar5.flag = rVar5.flag | 0x80;
      }
    }
  }
  if (((dword)rVar5.flag & 0x1f) == 0x16) {
    rVar5.ptr = pvVar3;
    rVar5.typ_ = piVar1;
    rVar5.flag = rVar5.flag;
    rVar5 = reflect::reflect_Value_Elem(rVar5);
    rVar5.flag = rVar5.flag;
    pvVar3 = rVar5.ptr;
    piVar1 = rVar5.typ_;
  }
  if (((dword)rVar5.flag & 0x1f) != 0x19) {
    return false;
  }
  self.ptr = pvVar3;
  self.typ_ = piVar1;
  self.flag = rVar5.flag;
  sVar6.len = 3;
  sVar6.str = "ctx";
  rVar5 = reflect::reflect_Value_FieldByName(self,sVar6);
  self.ptr = rVar5.ptr;
  dVar2 = (dword)rVar5.flag;
  if ((dVar2 & 0x1f) != 0x16) {
    return false;
  }
                    /* Unresolved local var: void * ptr@[???] */
  if ((dVar2 >> 9 & 1) == 0) {
    if ((dVar2 >> 7 & 1) != 0) {
      self.ptr = (undefined8 *)*self.ptr;
    }
    bVar4 = self.ptr == (undefined8 *)0x0;
  }
  else {
    bVar4 = false;
  }
  return bVar4;
}

