// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: sync/atomic::sync/atomic.(*Pointer[net/http.response]).CompareAndSwap  (FUNC-0x7ccfa0, entry 0x7ccfa0)


/* DWARF original prototype: void sync/atomic.(*Pointer[net/http.response]).CompareAndSwap(.param9
   x, .param10 old, .param10 new, bool swapped)
   Golang function info: {@address 02068670 "Flags: []"}
   Golang source: /usr/local/go/src/sync/atomic/type.go:63
   Golang stacktrace signature: func sync/atomic.(*Pointer[net/http.response]).CompareAndSwap(8, 8)
   ???
   Golang signature [from_rtti_method]: func (*Pointer[net/http.response])
   CompareAndSwap(*http.response, *http.response) bool
   Golang method in type {@address 00fe5280 *atomic.Pointer[net/http.response]} */

bool sync/atomic::sync_atomic___Pointer_net_http_response___CompareAndSwap
               (sync_atomic_Pointer_net_http_response_ *self,uintptr **generics_dict,
               net_http_response *param_3,net_http_response *param_4)

{
  bool bVar1;
  undefined1 uStack0000000000000000;
  sync_atomic_Pointer_net_http_response_ *self_spill;
  uintptr **generics_dict_spill;
  net_http_response *param_3_spill;
  net_http_response *param_4_spill;
  undefined1 auStack_20 [24];
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    self_spill = self;
    generics_dict_spill = generics_dict;
    param_3_spill = param_3;
    runtime::runtime_morestack_noctxt();
    self = self_spill;
    param_3 = param_3_spill;
    generics_dict = generics_dict_spill;
  }
  if ((CURRENT_G._panic != (runtime__panic *)0x0) && ((CURRENT_G._panic)->argp == &self_spill)) {
    (CURRENT_G._panic)->argp = auStack_20;
  }
  bVar1 = sync_atomic_CompareAndSwapPointer(&self->v,generics_dict,param_3);
  return bVar1;
}

