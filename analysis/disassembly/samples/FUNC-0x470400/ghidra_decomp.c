
/* DWARF original prototype: void runtime.morestackc(void)
   Golang function info: {@address 01fc6c10 "Flags: []"}
   Golang source: /usr/local/go/src/runtime/stack.go:1299
   Golang stacktrace signature: func runtime.morestackc() ???
   Golang signature [from_snapshot]: func runtime.morestackc() */

void runtime::runtime_morestackc(void)

{
  string s;
  
  s.len = 0x32;
  s.str = "attempt to execute system stack code on user stack";
                    /* WARNING: Subroutine does not return */
  runtime_throw(s);
}

