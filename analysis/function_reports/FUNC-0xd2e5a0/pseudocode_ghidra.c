// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).processEvent  (FUNC-0xd2e5a0, entry 0xd2e5a0)


/* WARNING: Removing unreachable block (ram,0x00d2f03a) */
/* WARNING: Removing unreachable block (ram,0x00d2eac5) */
/* WARNING: Removing unreachable block (ram,0x00d2ee08) */
/* WARNING: Removing unreachable block (ram,0x00d2ef58) */
/* WARNING: Removing unreachable block (ram,0x00d2ec0e) */
/* WARNING: Removing unreachable block (ram,0x00d2e8b4) */
/* WARNING: Removing unreachable block (ram,0x00d2f16f) */
/* DWARF original prototype: void
   app/pkg/r3labs/sse.(*Client).processEvent(app/pkg/r3labs/sse.Client * c, []uint8 msg,
   app/pkg/r3labs/sse.Event * event, error err)
   Golang function info: {@address 021c7768 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/client.go:351
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Client).processEvent(8, struct? {8, 8, 8})
   ???
   Golang signature [params_missing, return_info_missing]: func (*Client) processEvent(???) ???
   Golang method in type {@address 0108cf40 *sse.Client} */

multireturn_app_pkg_r3labs_sse_Event___error_
app/pkg/r3labs/sse::app_pkg_r3labs_sse___Client__processEvent(app_pkg_r3labs_sse_Client *self)

{
  uint8 *puVar1;
  char cVar2;
  __byte *p_Var3;
  errors_errorString *peVar4;
  int in_RCX;
  int iVar5;
  uint8 *puVar6;
  undefined8 in_RBX;
  int in_RDI;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  uint8 *puVar11;
  uint8 *puVar12;
  error eVar13;
  string format;
  ____byte _Var14;
  __byte s;
  multireturn_app_pkg_r3labs_sse_Event___error_ mVar15;
  __uint8 _Var16;
  multireturn_int_error_ mVar17;
  __any a;
  app_pkg_r3labs_sse_Client *self_spill;
  undefined8 uStack0000000000000010;
  int iStack0000000000000018;
  int iStack0000000000000020;
  undefined1 local_ea;
  undefined1 local_e9;
  uint local_e8;
  uint local_e0;
  uint local_d8;
  uint local_d0;
  uint local_c8;
  uint local_c0;
  uint local_b8;
  uint local_b0;
  uint local_a8;
  uint local_a0;
  uint local_98;
  uint local_90;
  uint local_88;
  uint local_80;
  int local_78;
  int local_70;
  uint8 *local_68;
  uint8 *local_60;
  uint8 *local_58;
  uint8 *local_50;
  uint8 *local_48;
  uint8 *local_40;
  uint8 *local_38;
  uint8 *local_30;
  __byte *local_28;
  app_pkg_r3labs_sse_Event *local_20;
  runtime__type *local_18;
  unsafe_Pointer pvStack_10;
  
  iStack0000000000000018 = in_RCX;
  uStack0000000000000010 = in_RBX;
  iStack0000000000000020 = in_RDI;
                    /* Unresolved local var: app/pkg/r3labs/sse.Event * &e@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (&local_b0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_20 = runtime::runtime_newobject(&app_pkg_r3labs_sse_Event___Struct_type.Type);
  if (iStack0000000000000018 == 0) {
    peVar4 = runtime::runtime_newobject(&errors::errors_errorString___Struct_type.Type);
    (peVar4->s).len = 0x17;
    (peVar4->s).str = &DAT_0110735c;
    mVar15.err.data = peVar4;
    mVar15.event = (app_pkg_r3labs_sse_Event *)SUB168(ZEXT816(0x1af6540) << 0x40,0);
    mVar15.err.tab = (runtime_itab *)SUB168(ZEXT816(0x1af6540) << 0x40,8);
    return mVar15;
  }
  s.len = iStack0000000000000018;
  s.array = (uint8 *)uStack0000000000000010;
  s.cap = iStack0000000000000020;
                    /* Unresolved local var: []uint8 line@[???] */
  _Var14 = bytes::bytes_FieldsFunc
                     (s,(func_rune__bool *)
                        &PTR_app_pkg_r3labs_sse___Client__processEvent_func1_019bfcc0);
  s.len = _Var14.len;
  p_Var3 = _Var14.array;
  iVar5 = 0;
  local_70 = s.len;
  while (iVar5 < s.len) {
    local_a0 = p_Var3->len;
    local_40 = p_Var3->array;
    local_98 = p_Var3->cap;
    local_78 = iVar5;
    local_28 = p_Var3;
    if ((int)local_a0 < app_pkg_r3labs_sse_headerID.len) {
      cVar2 = '\0';
    }
    else {
      cVar2 = runtime::runtime_memequal
                        (local_40,app_pkg_r3labs_sse_headerID.array,app_pkg_r3labs_sse_headerID.len)
      ;
      s.len = local_70;
    }
    if (cVar2 == '\0') {
      if ((int)local_a0 < app_pkg_r3labs_sse_headerData.len) {
        cVar2 = '\0';
      }
      else {
        cVar2 = runtime::runtime_memequal
                          (local_40,app_pkg_r3labs_sse_headerData.array,
                           app_pkg_r3labs_sse_headerData.len);
        s.len = local_70;
      }
      if (cVar2 == '\0') {
        local_ea = 0x3a;
        if (app_pkg_r3labs_sse_headerData.len == 0) {
          cVar2 = '\0';
          uVar7 = app_pkg_r3labs_sse_headerData.cap;
          uVar9 = app_pkg_r3labs_sse_headerData.len;
          puVar11 = app_pkg_r3labs_sse_headerData.array;
        }
        else {
          local_c0 = app_pkg_r3labs_sse_headerData.len;
          local_48 = app_pkg_r3labs_sse_headerData.array;
          local_b0 = app_pkg_r3labs_sse_headerData.cap;
          cVar2 = runtime::runtime_memequal
                            (app_pkg_r3labs_sse_headerData.array +
                             (-((app_pkg_r3labs_sse_headerData.cap -
                                app_pkg_r3labs_sse_headerData.len) + 1) >> 0x3f &
                             app_pkg_r3labs_sse_headerData.len - 1U),&local_ea,1);
          uVar7 = local_b0;
          s.len = local_70;
          uVar9 = local_c0;
          puVar11 = local_48;
        }
        if ((cVar2 != '\0') && (uVar9 = uVar9 - 1, uVar7 < uVar9)) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicSliceAcap(local_28,s.len,uVar9);
        }
        if (uVar9 == local_a0) {
          cVar2 = runtime::runtime_memequal(local_40,puVar11,local_a0);
          s.len = local_70;
        }
        else {
          cVar2 = '\0';
        }
        if (cVar2 == '\0') {
          if ((int)local_a0 < app_pkg_r3labs_sse_headerEvent.len) {
            cVar2 = '\0';
          }
          else {
            cVar2 = runtime::runtime_memequal
                              (local_40,app_pkg_r3labs_sse_headerEvent.array,
                               app_pkg_r3labs_sse_headerEvent.len);
            s.len = local_70;
          }
          if (cVar2 == '\0') {
            if ((int)local_a0 < app_pkg_r3labs_sse_headerRetry.len) {
              cVar2 = '\0';
            }
            else {
              cVar2 = runtime::runtime_memequal
                                (local_40,app_pkg_r3labs_sse_headerRetry.array,
                                 app_pkg_r3labs_sse_headerRetry.len);
              s.len = local_70;
            }
            if (cVar2 != '\0') {
              if ((local_40 == (uint8 *)0x0) || ((int)local_a0 < app_pkg_r3labs_sse_headerRetry.len)
                 ) {
                puVar6 = local_40;
                uVar7 = local_a0;
              }
              else {
                uVar9 = (int)-(local_98 - app_pkg_r3labs_sse_headerRetry.len) >> 0x3f &
                        app_pkg_r3labs_sse_headerRetry.len;
                uVar7 = local_a0 - app_pkg_r3labs_sse_headerRetry.len;
                puVar6 = local_40 + uVar9;
                if ((uVar7 != 0) && (local_40[uVar9] == 0x20)) {
                  puVar6 = puVar6 + ((dword)((int)-((local_98 - app_pkg_r3labs_sse_headerRetry.len)
                                                   + -1) >> 0x3f) & 1);
                  uVar7 = uVar7 - 1;
                }
                if (uVar7 != 0) {
                  if (puVar6[uVar7 - 1] == 10) {
                    uVar7 = uVar7 - 1;
                  }
                }
              }
              if (uVar7 == 0) {
                local_30 = (uint8 *)0x0;
                local_80 = 0;
                local_88 = 0;
              }
              else {
                local_e8 = uVar7;
                local_68 = puVar6;
                _Var16 = runtime::runtime_growslice
                                   ((unsafe_Pointer)0x0,uVar7,0,uVar7,&uint8___Uint8_type);
                local_88 = _Var16.cap;
                local_80 = _Var16.len;
                local_30 = _Var16.array;
                puVar6 = local_68;
                uVar7 = local_e8;
              }
              runtime::runtime_memmove(local_30,puVar6,uVar7);
              (local_20->Retry).len = local_80;
              (local_20->Retry).cap = local_88;
              (local_20->Retry).array = local_30;
              s.len = local_70;
            }
          }
          else {
            if ((local_40 == (uint8 *)0x0) || ((int)local_a0 < app_pkg_r3labs_sse_headerEvent.len))
            {
              puVar6 = local_40;
              uVar7 = local_a0;
            }
            else {
              uVar9 = (int)-(local_98 - app_pkg_r3labs_sse_headerEvent.len) >> 0x3f &
                      app_pkg_r3labs_sse_headerEvent.len;
              uVar7 = local_a0 - app_pkg_r3labs_sse_headerEvent.len;
              puVar6 = local_40 + uVar9;
              if ((uVar7 != 0) && (local_40[uVar9] == 0x20)) {
                puVar6 = puVar6 + ((dword)((int)-((local_98 - app_pkg_r3labs_sse_headerEvent.len) +
                                                 -1) >> 0x3f) & 1);
                uVar7 = uVar7 - 1;
              }
              if (uVar7 != 0) {
                if (puVar6[uVar7 - 1] == 10) {
                  uVar7 = uVar7 - 1;
                }
              }
            }
            if (uVar7 == 0) {
              local_30 = (uint8 *)0x0;
              local_80 = 0;
              local_88 = 0;
            }
            else {
              local_e0 = uVar7;
              local_60 = puVar6;
              _Var16 = runtime::runtime_growslice
                                 ((unsafe_Pointer)0x0,uVar7,0,uVar7,&uint8___Uint8_type);
              local_88 = _Var16.cap;
              local_80 = _Var16.len;
              local_30 = _Var16.array;
              puVar6 = local_60;
              uVar7 = local_e0;
            }
            runtime::runtime_memmove(local_30,puVar6,uVar7);
            (local_20->Event).len = local_80;
            (local_20->Event).cap = local_88;
            (local_20->Event).array = local_30;
            s.len = local_70;
          }
        }
        else {
          uVar7 = (local_20->Data).cap;
          uVar9 = (local_20->Data).len + 1;
          puVar6 = (local_20->Data).array;
          if (uVar7 < uVar9) {
            _Var16 = runtime::runtime_growslice(puVar6,uVar9,uVar7,1,&uint8___Uint8_type);
            uVar9 = _Var16.len;
            puVar6 = _Var16.array;
            (local_20->Data).cap = _Var16.cap;
            (local_20->Data).array = puVar6;
            s.len = local_70;
          }
          (local_20->Data).len = uVar9;
          puVar6[uVar9 - 1] = 10;
        }
      }
      else {
        uVar7 = (local_20->Data).cap;
        puVar6 = (local_20->Data).array;
        local_80 = (local_20->Data).len;
        if ((local_40 == (uint8 *)0x0) || ((int)local_a0 < app_pkg_r3labs_sse_headerData.len)) {
          uVar8 = local_a0;
          uVar9 = local_98;
          puVar12 = local_40;
        }
        else {
          uVar9 = local_98 - app_pkg_r3labs_sse_headerData.len;
          uVar10 = (int)-uVar9 >> 0x3f & app_pkg_r3labs_sse_headerData.len;
          uVar8 = local_a0 - app_pkg_r3labs_sse_headerData.len;
          puVar12 = local_40 + uVar10;
          if ((uVar8 != 0) && (local_40[uVar10] == 0x20)) {
            uVar9 = uVar9 - 1;
            puVar12 = puVar12 + ((dword)((int)-uVar9 >> 0x3f) & 1);
            uVar8 = uVar8 - 1;
          }
          if (uVar8 != 0) {
            if (puVar12[uVar8 - 1] == 10) {
              uVar8 = uVar8 - 1;
            }
          }
        }
        uVar8 = uVar8 + 1;
        if (uVar9 < uVar8) {
          local_90 = uVar7;
          local_38 = puVar6;
          _Var16 = runtime::runtime_growslice(puVar12,uVar8,uVar9,1,&uint8___Uint8_type);
          uVar8 = _Var16.len;
          uVar7 = local_90;
          puVar6 = local_38;
          puVar12 = _Var16.array;
        }
        local_30 = puVar12;
        local_88 = uVar8;
        local_30[local_88 - 1] = 10;
        uVar9 = local_80 + local_88;
        if (uVar7 < uVar9) {
          _Var16 = runtime::runtime_growslice(puVar6,uVar9,uVar7,local_88,&uint8___Uint8_type);
          uVar7 = _Var16.cap;
          uVar9 = _Var16.len;
          puVar6 = _Var16.array;
        }
        puVar12 = puVar6 + local_80;
        uVar8 = local_88;
        local_88 = uVar9;
        local_80 = uVar7;
        puVar1 = local_30;
        local_30 = puVar6;
        runtime::runtime_memmove(puVar12,puVar1,uVar8);
        (local_20->Data).len = local_88;
        (local_20->Data).cap = local_80;
        (local_20->Data).array = local_30;
        s.len = local_70;
      }
    }
    else {
      if ((local_40 == (uint8 *)0x0) || ((int)local_a0 < app_pkg_r3labs_sse_headerID.len)) {
        puVar6 = local_40;
        uVar7 = local_a0;
      }
      else {
        uVar9 = (int)-(local_98 - app_pkg_r3labs_sse_headerID.len) >> 0x3f &
                app_pkg_r3labs_sse_headerID.len;
        uVar7 = local_a0 - app_pkg_r3labs_sse_headerID.len;
        puVar6 = local_40 + uVar9;
        if ((uVar7 != 0) && (local_40[uVar9] == 0x20)) {
          puVar6 = puVar6 + ((dword)((int)-((local_98 - app_pkg_r3labs_sse_headerID.len) + -1) >>
                                    0x3f) & 1);
          uVar7 = uVar7 - 1;
        }
        if (uVar7 != 0) {
          if (puVar6[uVar7 - 1] == 10) {
            uVar7 = uVar7 - 1;
          }
        }
      }
      if (uVar7 == 0) {
        local_30 = (uint8 *)0x0;
        local_80 = 0;
        local_88 = 0;
      }
      else {
        local_d8 = uVar7;
        local_58 = puVar6;
        _Var16 = runtime::runtime_growslice((unsafe_Pointer)0x0,uVar7,0,uVar7,&uint8___Uint8_type);
        local_80 = _Var16.cap;
        local_88 = _Var16.len;
        local_30 = _Var16.array;
        puVar6 = local_58;
        uVar7 = local_d8;
      }
      runtime::runtime_memmove(local_30,puVar6,uVar7);
      (local_20->ID).len = local_88;
      (local_20->ID).cap = local_80;
      (local_20->ID).array = local_30;
      s.len = local_70;
    }
    p_Var3 = local_28 + 1;
    iVar5 = local_78 + 1;
  }
  local_e9 = 10;
  uVar7 = (local_20->Data).len;
  uVar9 = (local_20->Data).cap;
  puVar6 = (local_20->Data).array;
  if (uVar7 == 0) {
    cVar2 = '\0';
  }
  else {
    local_c8 = uVar7;
    local_b8 = uVar9;
    local_50 = puVar6;
    cVar2 = runtime::runtime_memequal
                      (puVar6 + ((int)-((uVar9 - uVar7) + 1) >> 0x3f & uVar7 - 1),&local_e9,1);
    uVar7 = local_c8;
    uVar9 = local_b8;
    puVar6 = local_50;
  }
  if ((cVar2 != '\0') && (uVar7 = uVar7 - 1, uVar9 < uVar7)) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceAcap();
  }
  (local_20->Data).len = uVar7;
  (local_20->Data).cap = uVar9;
  (local_20->Data).array = puVar6;
  if (self->EncodingBase64 != false) {
                    /* Unresolved local var: error err@[???]
                       Unresolved local var: int n@[???]
                       Unresolved local var: []uint8 buf@[???] */
    if (encoding_base64_StdEncoding->padChar == -1) {
      local_d0 = (int)(((uint)((int)(uVar7 * 6) >> 0x3f) >> 0x3d) + uVar7 * 6) >> 3;
    }
    else {
      local_d0 = (uVar7 >> 2) * 3;
    }
    _Var16 = runtime::runtime_makeslice(&uint8___Uint8_type,local_d0,local_d0);
    local_28 = (__byte *)_Var16.array;
    _Var16.len = local_d0;
    _Var16.array = (uint8 *)local_28;
    _Var16.cap = local_d0;
    mVar17 = encoding/base64::encoding_base64___Encoding__Decode
                       ((encoding_base64_Encoding *)encoding_base64_StdEncoding,_Var16,
                        local_20->Data);
    format.len = (unsafe_Pointer)0x0;
    uVar7 = mVar17.~r0;
    if (mVar17.~r1.tab != (error_itab *)0x0) {
      local_18 = (mVar17.~r1.tab)->_type;
      format.len = 0x22;
      format.str = "failed to decode event message: %s";
      a.len = 1;
      a.array = (any *)&local_18;
      a.cap = 1;
      local_a8 = mVar17.~r0;
      pvStack_10 = mVar17.~r1.data;
      eVar13 = fmt::fmt_Errorf(format,a);
      format.len = eVar13.data;
      uVar7 = local_a8;
    }
    if (local_d0 < uVar7) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceAcap(uVar7,format.len,uVar7);
    }
    (local_20->Data).len = uVar7;
    (local_20->Data).cap = local_d0;
    (local_20->Data).array = (uint8 *)local_28;
  }
  return (multireturn_app_pkg_r3labs_sse_Event___error_)ZEXT824(local_20);
}

