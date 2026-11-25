
/* WARNING: Removing unreachable block (ram,0x0043d036) */
/* WARNING: Removing unreachable block (ram,0x0043cfe0) */
/* WARNING: Removing unreachable block (ram,0x0043ce8f) */
/* WARNING: Removing unreachable block (ram,0x0043ce5b) */
/* WARNING: Removing unreachable block (ram,0x0043cd3c) */
/* WARNING: Removing unreachable block (ram,0x0043ccc3) */
/* WARNING: Removing unreachable block (ram,0x0043cdb1) */
/* WARNING: Removing unreachable block (ram,0x0043cd5f) */
/* WARNING: Removing unreachable block (ram,0x0043cf03) */
/* WARNING: Removing unreachable block (ram,0x0043cfb9) */
/* WARNING: Removing unreachable block (ram,0x0043d06c) */
/* WARNING: Removing unreachable block (ram,0x0043cd82) */
/* WARNING: Removing unreachable block (ram,0x0043ceb4) */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* DWARF original prototype: void runtime.gopanic(interface_{} e)
   Golang function info: {@address 01fb97d8 "Flags: []"}
   Golang source: /usr/local/go/src/runtime/panic.go:826
   Golang stacktrace signature: func runtime.gopanic(struct? {8, 8}) ???
   Golang signature [param_substitution, from_snapshot]: func runtime.gopanic(e any) */

void runtime::runtime_gopanic(any e)

{
  uintptr uVar1;
  runtime__defer *prVar2;
  bool bVar3;
  internal_abi_PtrType *piVar4;
  runtime__defer *prVar5;
  uintptr *puVar6;
  runtime__defer *prVar7;
  unsafe_Pointer pvVar8;
  uintptr uVar9;
  string s;
  string s_00;
  string s_01;
  string s_02;
  any i;
  string s_03;
  string s_04;
  any i_00;
  string s_05;
  string s_06;
  string s_07;
  any i_01;
  string s_08;
  string sVar10;
  any i_02;
  string s_09;
  uintptr unaff_retaddr;
  any e_spill;
  runtime__panic local_40;
  
                    /* Unresolved local var: runtime.g * gp@[???]
                       Unresolved local var: runtime._panic p@[???] */
  e_spill.data = e.data;
  e_spill.tab = e.tab;
  pvVar8 = (unsafe_Pointer)0x0;
  uVar9 = 0;
  while (&local_40.link <= CURRENT_G.stackguard0) {
    runtime_morestack_noctxt();
  }
  if ((internal_abi_PtrType *)e_spill.tab == (internal_abi_PtrType *)0x0) {
    if (runtime_debug.panicnil.value == 1) {
      runtime___godebugInc__IncNonDefault(runtime_panicnil);
      piVar4 = (internal_abi_PtrType *)e_spill.tab;
      puVar6 = e_spill.data;
    }
    else {
      piVar4 = &_runtime_PanicNilError___Pointer_type;
      puVar6 = &runtime_zerobase;
    }
  }
  else {
    piVar4 = (internal_abi_PtrType *)e_spill.tab;
    puVar6 = e_spill.data;
  }
  if ((CURRENT_G.m)->curg != &CURRENT_G) {
    runtime_printlock();
    sVar10.len = 7;
    sVar10.str = "panic: ";
    runtime_printstring(sVar10);
    runtime_printunlock();
    i_02.data = puVar6;
    i_02.tab = (interface____itab *)piVar4;
    runtime_printany(i_02);
    runtime_printlock();
    runtime_printnl();
    runtime_printunlock();
    s_09.len = 0x15;
    s_09.str = "panic on system stack";
                    /* WARNING: Subroutine does not return */
    runtime_throw(s_09);
  }
  if ((CURRENT_G.m)->mallocing != 0) {
    runtime_printlock();
    s_07.len = 7;
    s_07.str = "panic: ";
    runtime_printstring(s_07);
    runtime_printunlock();
    i_01.data = puVar6;
    i_01.tab = (interface____itab *)piVar4;
    runtime_printany(i_01);
    runtime_printlock();
    runtime_printnl();
    runtime_printunlock();
    s_08.len = 0x13;
    s_08.str = "panic during malloc";
                    /* WARNING: Subroutine does not return */
    runtime_throw(s_08);
  }
  if (((CURRENT_G.m)->preemptoff).len != 0) {
    runtime_printlock();
    s_04.len = 7;
    s_04.str = "panic: ";
    runtime_printstring(s_04);
    runtime_printunlock();
    i_00.data = puVar6;
    i_00.tab = (interface____itab *)piVar4;
    runtime_printany(i_00);
    runtime_printlock();
    runtime_printnl();
    runtime_printunlock();
    runtime_printlock();
    s_05.len = 0x14;
    s_05.str = "preempt off reason: ";
    runtime_printstring(s_05);
    runtime_printunlock();
    sVar10 = (CURRENT_G.m)->preemptoff;
    runtime_printlock();
    runtime_printstring(sVar10);
    runtime_printunlock();
    runtime_printlock();
    runtime_printnl();
    runtime_printunlock();
    s_06.len = 0x17;
    s_06.str = "panic during preemptoff";
                    /* WARNING: Subroutine does not return */
    runtime_throw(s_06);
  }
  if ((CURRENT_G.m)->locks != 0) {
    runtime_printlock();
    s_02.len = 7;
    s_02.str = "panic: ";
    runtime_printstring(s_02);
    runtime_printunlock();
    i.data = puVar6;
    i.tab = (interface____itab *)piVar4;
    runtime_printany(i);
    runtime_printlock();
    runtime_printnl();
    runtime_printunlock();
    s_03.len = 0x13;
    s_03.str = "panic holding locks";
                    /* WARNING: Subroutine does not return */
    runtime_throw(s_03);
  }
  local_40.link = CURRENT_G._panic;
  CURRENT_G._panic = &local_40;
  LOCK();
  runtime_runningPanicDefers.value = runtime_runningPanicDefers.value + 1;
  UNLOCK();
  local_40.argp = pvVar8;
  local_40.arg.tab = (interface____itab *)piVar4;
  local_40.arg.data = puVar6;
  local_40.pc = uVar9;
  local_40.sp = pvVar8;
  local_40._48_8_ = uVar9;
  runtime_addOneOpenDeferFrame(&CURRENT_G,unaff_retaddr,&e_spill);
LAB_0043cd0a:
  do {
                    /* Unresolved local var: runtime._defer * d@[???]
                       Unresolved local var: bool done@[???]
                       Unresolved local var: uintptr pc@[???]
                       Unresolved local var: void * sp@[???] */
    prVar7 = CURRENT_G._defer;
    if (CURRENT_G._defer == (runtime__defer *)0x0) {
      runtime_preprintpanics(CURRENT_G._panic);
                    /* WARNING: Subroutine does not return */
      runtime_fatalpanic(CURRENT_G._panic);
    }
    if ((CURRENT_G._defer)->started != false) {
      if ((CURRENT_G._defer)->_panic != (runtime__panic *)0x0) {
        (CURRENT_G._defer)->_panic->aborted = true;
      }
      prVar7->_panic = (runtime__panic *)0x0;
      if (prVar7->openDefer == false) {
        prVar7->fn = (func__ *)0x0;
        CURRENT_G._defer = prVar7->link;
        runtime_freedefer(prVar7);
        goto LAB_0043cd0a;
      }
    }
    prVar7->started = true;
    prVar7->_panic = &local_40;
    if (prVar7->openDefer == false) {
      local_40.argp = (unsafe_Pointer)runtime_getargp();
      (*prVar7->fn->F)((func__ *)prVar7);
      bVar3 = true;
    }
    else {
      bVar3 = runtime_runOpenDeferFrame(prVar7);
      if ((bVar3) && (prVar7->_panic->recovered == false)) {
        runtime_addOneOpenDeferFrame(&CURRENT_G,0,(unsafe_Pointer)0x0);
      }
    }
    local_40.argp = (unsafe_Pointer)0x0;
    if (CURRENT_G._defer != prVar7) {
      s_01.len = 0x18;
      s_01.str = "bad defer entry in panic";
                    /* WARNING: Subroutine does not return */
      runtime_throw(s_01);
    }
    prVar7->_panic = (runtime__panic *)0x0;
    uVar9 = prVar7->sp;
    uVar1 = prVar7->pc;
    if (bVar3 != false) {
      prVar7->fn = (func__ *)0x0;
      CURRENT_G._defer = prVar7->link;
      local_40.argp = (unsafe_Pointer)0x0;
      runtime_freedefer(prVar7);
                    /* Unresolved local var: runtime._defer * d@[???]
                       Unresolved local var: runtime._defer * prev@[???] */
    }
  } while (local_40.recovered == false);
  CURRENT_G._panic = local_40.link;
  if (((local_40.link != (runtime__panic *)0x0) && ((local_40.link)->goexit != false)) &&
     ((local_40.link)->aborted != false)) {
    CURRENT_G.sigcode0 = (uintptr)(local_40.link)->sp;
    CURRENT_G.sigcode1 = (local_40.link)->pc;
    runtime_mcall(&PTR_runtime_recovery_019c02a8);
    s_00.len = 0x18;
    s_00.str = "bypassed recovery failed";
                    /* WARNING: Subroutine does not return */
    runtime_throw(s_00);
  }
  LOCK();
  runtime_runningPanicDefers.value = runtime_runningPanicDefers.value - 1;
  UNLOCK();
  if (bVar3 == false) {
    prVar7 = (CURRENT_G._defer)->link;
    prVar5 = CURRENT_G._defer;
                    /* Unresolved local var: runtime._defer * newd@[???] */
  }
  else {
    prVar5 = (runtime__defer *)0x0;
    prVar7 = CURRENT_G._defer;
  }
  while ((prVar7 != (runtime__defer *)0x0 && (prVar7->started == false))) {
    if (prVar7->openDefer == false) {
      prVar5 = prVar7;
      prVar7 = prVar7->link;
    }
    else {
      if (prVar5 == (runtime__defer *)0x0) {
        CURRENT_G._defer = prVar7->link;
      }
      else {
        prVar5->link = prVar7->link;
      }
      prVar2 = prVar7->link;
      runtime_freedefer(prVar7);
      prVar7 = prVar2;
    }
  }
  CURRENT_G._panic = local_40.link;
  do {
    if (CURRENT_G._panic == (runtime__panic *)0x0) {
LAB_0043d0b0:
      CURRENT_G.sig = 0;
LAB_0043d085:
      CURRENT_G.sigcode0 = uVar9;
      CURRENT_G.sigcode1 = uVar1;
      runtime_mcall(&PTR_runtime_recovery_019c02a8);
      s.len = 0xf;
      s.str = "recovery failed";
                    /* WARNING: Subroutine does not return */
      runtime_throw(s);
    }
    if ((CURRENT_G._panic)->aborted == false) {
      if (CURRENT_G._panic != (runtime__panic *)0x0) goto LAB_0043d085;
      goto LAB_0043d0b0;
    }
    CURRENT_G._panic = (CURRENT_G._panic)->link;
  } while( true );
}

