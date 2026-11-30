// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).run.func1  (FUNC-0xd317a0, entry 0xd317a0)


/* WARNING: Removing unreachable block (ram,0x00d31c85) */
/* WARNING: Removing unreachable block (ram,0x00d3195a) */
/* WARNING: Removing unreachable block (ram,0x00d3198e) */
/* WARNING: Removing unreachable block (ram,0x00d31d02) */
/* WARNING: Removing unreachable block (ram,0x00d31d3a) */
/* DWARF original prototype: void app/pkg/r3labs/sse.(*Stream).run.func1(app/pkg/r3labs/sse.Stream *
   str)
   Golang function info: {@address 021c8058 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/stream.go:51
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Stream).run.func1(8) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *Stream */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Stream__run_func1(_closure *_context)

{
  sdword *psVar1;
  uint uVar2;
  sdword sVar3;
  runtime_hchan *prVar4;
  uint uVar5;
  undefined8 *in_RAX;
  int iVar6;
  app_pkg_r3labs_sse_Subscriber **ppaVar7;
  struct___F_uintptr__X0_func_string___sse_Subscriber___X1_string__X2__sse_Subscriber__ *fn;
  uint uVar8;
  app_pkg_r3labs_sse_Subscriber *paVar9;
  unsafe_Pointer srcPtr;
  uint newLen;
  int iVar10;
  unsafe_Pointer pvVar11;
  ___app_pkg_r3labs_sse_Subscriber _Var12;
  multireturn_int_bool_ mVar13;
  undefined8 *puStack0000000000000008;
  uint local_d8;
  uint local_d0;
  uint local_c8;
  int local_c0;
  uint local_b8;
  uint local_b0;
  uint16 local_a8 [8];
  app_pkg_r3labs_sse_Subscriber *local_98;
  app_pkg_r3labs_sse_Subscriber *local_90;
  app_pkg_r3labs_sse_Event *local_88;
  char *local_80;
  func_string___sse_Subscriber_ *local_78;
  app_pkg_r3labs_sse_Subscriber **local_70;
  unsafe_Pointer local_68;
  app_pkg_r3labs_sse_Event *local_60;
  app_pkg_r3labs_sse_Subscriber *local_58;
  app_pkg_r3labs_sse_Subscriber *local_50;
  runtime_scase local_48;
  undefined8 local_38;
  app_pkg_r3labs_sse_Event **ppaStack_30;
  undefined8 local_28;
  app_pkg_r3labs_sse_Subscriber **ppaStack_20;
  undefined8 local_18;
  app_pkg_r3labs_sse_Subscriber **ppaStack_10;
  
  pvVar11 = (unsafe_Pointer)0x0;
  puStack0000000000000008 = in_RAX;
  while (&local_98 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  do {
    while( true ) {
      while( true ) {
                    /* Unresolved local var: app/pkg/r3labs/sse.Subscriber * subscriber@[???] */
        local_18 = puStack0000000000000008[6];
        local_50 = (app_pkg_r3labs_sse_Subscriber *)0x0;
                    /* Unresolved local var: app/pkg/r3labs/sse.Subscriber * subscriber@[???]
                       Unresolved local var: int i@[???] */
        local_28 = puStack0000000000000008[7];
        local_58 = (app_pkg_r3labs_sse_Subscriber *)0x0;
                    /* Unresolved local var: app/pkg/r3labs/sse.Event * event@[???] */
        local_38 = puStack0000000000000008[2];
        local_60 = (app_pkg_r3labs_sse_Event *)0x0;
        local_48.c = (runtime_hchan *)puStack0000000000000008[3];
        ppaStack_10 = &local_50;
        ppaStack_20 = &local_58;
        ppaStack_30 = &local_60;
        local_48.elem = pvVar11;
        mVar13 = runtime::runtime_selectgo(&local_48,local_a8,(uintptr *)0x0,0,4,true);
        iVar6 = mVar13.~r0;
        if (iVar6 == 0) {
          local_d0 = 0;
                    /* Unresolved local var: int i@[???] */
          while( true ) {
            if ((int)puStack0000000000000008[9] <= (int)local_d0) {
              LOCK();
              *(undefined4 *)(puStack0000000000000008 + 0xe) = 0;
              UNLOCK();
              puStack0000000000000008[9] = 0;
              return;
            }
            runtime::runtime_closechan
                      (*(runtime_hchan **)(*(int *)(puStack0000000000000008[8] + local_d0 * 8) + 8))
            ;
            if ((uint)puStack0000000000000008[9] <= local_d0) break;
            prVar4 = *(runtime_hchan **)(*(int *)(puStack0000000000000008[8] + local_d0 * 8) + 0x10)
            ;
            if (prVar4 != (runtime_hchan *)0x0) {
              runtime::runtime_chansend1(prVar4,&local_d8);
              if ((uint)puStack0000000000000008[9] <= local_d0) {
                    /* WARNING: Subroutine does not return */
                runtime::runtime_panicIndex();
              }
              runtime::runtime_closechan
                        (*(runtime_hchan **)
                          (*(int *)(puStack0000000000000008[8] + local_d0 * 8) + 0x10));
            }
            local_d0 = local_d0 + 1;
          }
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex();
        }
        if (iVar6 != 1) break;
        local_88 = local_60;
        if (*(char *)((int)puStack0000000000000008 + 0x74) != '\0') {
          app_pkg_r3labs_sse___EventLog__Add
                    ((app_pkg_r3labs_sse_EventLog *)(puStack0000000000000008 + 0xb),local_60);
                    /* Unresolved local var: int i@[???] */
        }
        local_b0 = puStack0000000000000008[9];
        uVar8 = 0;
        while ((int)uVar8 < (int)local_b0) {
          if ((uint)puStack0000000000000008[9] <= uVar8) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicIndex(uVar8);
          }
          local_c8 = uVar8;
          runtime::runtime_chansend1
                    (*(runtime_hchan **)(*(int *)(puStack0000000000000008[8] + uVar8 * 8) + 8),
                     &local_88);
          uVar8 = local_c8 + 1;
        }
      }
      if (iVar6 == 2) break;
      uVar8 = puStack0000000000000008[9] + 1;
      ppaVar7 = (app_pkg_r3labs_sse_Subscriber **)puStack0000000000000008[8];
      paVar9 = local_50;
      if ((uint)puStack0000000000000008[10] < uVar8) {
        local_90 = local_50;
        _Var12 = runtime::runtime_growslice
                           (ppaVar7,uVar8,puStack0000000000000008[10],1,
                            &_app_pkg_r3labs_sse_Subscriber___Pointer_type.Type);
        uVar8 = _Var12.len;
        ppaVar7 = _Var12.array;
        puStack0000000000000008[10] = _Var12.cap;
        puStack0000000000000008[8] = ppaVar7;
        paVar9 = local_90;
      }
      puStack0000000000000008[9] = uVar8;
      ppaVar7[uVar8 - 1] = paVar9;
      if (*(char *)((int)puStack0000000000000008 + 0x74) != '\0') {
        app_pkg_r3labs_sse___EventLog__Replay
                  ((app_pkg_r3labs_sse_EventLog *)(puStack0000000000000008 + 0xb),paVar9);
      }
    }
                    /* Unresolved local var: int i@[???] */
    for (uVar8 = 0; (int)uVar8 < (int)puStack0000000000000008[9]; uVar8 = uVar8 + 1) {
      if (*(app_pkg_r3labs_sse_Subscriber **)(puStack0000000000000008[8] + uVar8 * 8) == local_58)
      goto LAB_00d31ab7;
    }
    uVar8 = 0xffffffffffffffff;
LAB_00d31ab7:
    local_98 = local_58;
    if (uVar8 != 0xffffffffffffffff) {
      LOCK();
      psVar1 = (sdword *)(puStack0000000000000008 + 0xe);
      sVar3 = *psVar1;
      *psVar1 = *psVar1 + -1;
      UNLOCK();
      if ((uint)puStack0000000000000008[9] <= uVar8) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex(uVar8,sVar3);
      }
      local_d8 = uVar8;
      runtime::runtime_closechan
                (*(runtime_hchan **)(*(int *)(puStack0000000000000008[8] + uVar8 * 8) + 8));
      if ((uint)puStack0000000000000008[9] <= local_d8) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex();
      }
      prVar4 = *(runtime_hchan **)(*(int *)(puStack0000000000000008[8] + local_d8 * 8) + 0x10);
      if (prVar4 != (runtime_hchan *)0x0) {
        runtime::runtime_chansend1(prVar4,&local_d8);
        if ((uint)puStack0000000000000008[9] <= local_d8) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex();
        }
        runtime::runtime_closechan
                  (*(runtime_hchan **)(*(int *)(puStack0000000000000008[8] + local_d8 * 8) + 0x10));
      }
      uVar8 = puStack0000000000000008[10];
      if (uVar8 < local_d8) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicSliceAcap();
      }
      uVar5 = puStack0000000000000008[9];
      uVar2 = local_d8 + 1;
      if (uVar5 < uVar2) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicSliceB(uVar2,uVar5,uVar5);
      }
      newLen = uVar5 - 1;
      ppaVar7 = (app_pkg_r3labs_sse_Subscriber **)puStack0000000000000008[8];
      local_b8 = uVar5 - local_d8;
      srcPtr = (unsafe_Pointer)
               (((int)-((uVar8 - local_d8) + -1) >> 0x3f & uVar2 * 8) + (int)ppaVar7);
      iVar6 = local_b8 + -1;
      local_b0 = uVar5;
      if (uVar8 < newLen) {
        local_c0 = iVar6;
        local_68 = srcPtr;
        _Var12 = runtime::runtime_growslice
                           (ppaVar7,newLen,uVar8,iVar6,
                            &_app_pkg_r3labs_sse_Subscriber___Pointer_type.Type);
        uVar8 = _Var12.cap;
        newLen = _Var12.len;
        ppaVar7 = _Var12.array;
        srcPtr = local_68;
        iVar6 = local_c0;
      }
      iVar10 = local_b0 - local_b8;
      local_b8 = newLen;
      local_b0 = uVar8;
      local_70 = ppaVar7;
      runtime::runtime_typedslicecopy
                (&_app_pkg_r3labs_sse_Subscriber___Pointer_type.Type,
                 (unsafe_Pointer)(((int)(iVar10 - uVar8) >> 0x3f & iVar10 * 8) + (int)ppaVar7),
                 newLen - iVar10,srcPtr,iVar6);
      puStack0000000000000008[9] = local_b8;
      puStack0000000000000008[10] = local_b0;
      puStack0000000000000008[8] = local_70;
    }
    if ((func_string___sse_Subscriber_ *)puStack0000000000000008[0x10] !=
        (func_string___sse_Subscriber_ *)0x0) {
      local_80 = (char *)*puStack0000000000000008;
      local_b0 = puStack0000000000000008[1];
      local_78 = (func_string___sse_Subscriber_ *)puStack0000000000000008[0x10];
      fn = runtime::runtime_newobject
                     (&struct___F_uintptr__X0_func_string___sse_Subscriber___X1_string__X2__sse_Subscriber_____Struct_type
                       .Type);
      fn->F = (uintptr)app_pkg_r3labs_sse___Stream__run_func1_1;
      fn->X0 = local_78;
      (fn->X1).len = local_b0;
      (fn->X1).str = local_80;
      fn->X2 = local_98;
      runtime::runtime_newproc((runtime_funcval *)fn);
    }
  } while( true );
}

