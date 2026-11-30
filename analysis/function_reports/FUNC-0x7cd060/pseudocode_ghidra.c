// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: sync/atomic::sync/atomic.(*Pointer[net/http.response]).Store  (FUNC-0x7cd060, entry 0x7cd060)


/* DWARF original prototype: void sync/atomic.(*Pointer[net/http.response]).Store(.param3 x, .param4
   val)
   Golang function info: {@address 02068720 "Flags: []"}
   Golang source: /usr/local/go/src/sync/atomic/type.go:57
   Golang stacktrace signature: func sync/atomic.(*Pointer[net/http.response]).Store(8) ???
   Golang signature [from_rtti_method]: func (*Pointer[net/http.response]) Store(*http.response)
   Golang method in type {@address 00fe5280 *atomic.Pointer[net/http.response]} */

void sync/atomic::sync_atomic___Pointer_net_http_response___Store
               (sync_atomic_Pointer_net_http_response_ *self,uintptr **generics_dict,
               net_http_response *param_3)

{
  net_http_response *extraout_RCX;
  undefined1 uStack0000000000000000;
  sync_atomic_Pointer_net_http_response_ *self_spill;
  uintptr **generics_dict_spill;
  net_http_response *param_3_spill;
  undefined1 auStack_18 [16];
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    self_spill = self;
    generics_dict_spill = generics_dict;
    runtime::runtime_morestack_noctxt(self,generics_dict,param_3);
    self = self_spill;
    param_3 = extraout_RCX;
    generics_dict = generics_dict_spill;
  }
  if ((CURRENT_G._panic != (runtime__panic *)0x0) && ((CURRENT_G._panic)->argp == &self_spill)) {
    (CURRENT_G._panic)->argp = auStack_18;
  }
  sync_atomic_StorePointer(&self->v,generics_dict);
  return;
}

