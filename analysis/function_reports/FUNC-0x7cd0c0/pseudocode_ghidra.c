// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: sync/atomic::sync/atomic.(*Pointer[net/http.response]).Load  (FUNC-0x7cd0c0, entry 0x7cd0c0)


/* DWARF original prototype: void sync/atomic.(*Pointer[net/http.response]).Load(.param0 x, .param1
   ~r0)
   Golang function info: {@address 02068778 "Flags: []"}
   Golang source: /usr/local/go/src/sync/atomic/type.go:54
   Golang stacktrace signature: func sync/atomic.(*Pointer[net/http.response]).Load() ???
   Golang signature [from_rtti_method]: func (*Pointer[net/http.response]) Load() *http.response
   Golang method in type {@address 00fe5280 *atomic.Pointer[net/http.response]} */

net_http_response *
sync/atomic::sync_atomic___Pointer_net_http_response___Load
          (sync_atomic_Pointer_net_http_response_ *self,uintptr **generics_dict)

{
  sync_atomic_Pointer_net_http_response_ *self_spill;
  uintptr **generics_dict_spill;
  
  if ((CURRENT_G._panic != (runtime__panic *)0x0) && ((CURRENT_G._panic)->argp == &self_spill)) {
    (CURRENT_G._panic)->argp = register0x00000020;
  }
  return self->v;
}

