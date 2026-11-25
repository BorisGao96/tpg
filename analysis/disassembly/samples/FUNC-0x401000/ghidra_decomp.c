
/* Golang function info: {@address 01fa7a98 "Flags: []"}
   Golang stacktrace signature: func _cgo_9c8efe9babca_C2func_getaddrinfo() ??? */

undefined4 net__text_(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  undefined4 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined4 uVar5;
  int iVar6;
  undefined4 *puVar7;
  undefined8 *puVar8;
  undefined1 auVar9 [16];
  
  iVar6 = _cgo_topofstack(param_1,param_4);
  auVar9 = __errno_location();
  puVar8 = auVar9._8_8_;
  puVar7 = auVar9._0_8_;
  uVar2 = puVar8[3];
  uVar3 = puVar8[1];
  uVar4 = *puVar8;
  *puVar7 = 0;
  uVar5 = getaddrinfo(puVar7,puVar8,uVar2,uVar4,uVar3);
  uVar1 = *puVar7;
  auVar9 = _cgo_topofstack();
  *(undefined4 *)(auVar9._8_8_ + 0x20 + (auVar9._0_8_ - iVar6)) = uVar5;
  return uVar1;
}

