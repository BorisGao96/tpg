// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/crontab_service::app/internal/web/service/crontab_service.(*service).SyncRedisLicenseInfo  (FUNC-0xea2ce0, entry 0xea2ce0)


/* DWARF original prototype: void
   app/internal/web/service/crontab_service.(*service).SyncRedisLicenseInfo(app/internal/web/service/crontab_service.service
   * s)
   Golang function info: {@address 021f6a28 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/service/crontab_service/service_sync_redis_freqlimit_info.go:56
   Golang stacktrace signature: func
   app/internal/web/service/crontab_service.(*service).SyncRedisLicenseInfo(8) ???
   Golang signature [recv_artificial, params_missing, return_info_missing]: func (*service)
   SyncRedisLicenseInfo(???) ???
   Golang method in type *service */

void app/internal/web/service/crontab_service::
     app_internal_web_service_crontab_service___service__SyncRedisLicenseInfo(void *self)

{
  bool bVar1;
  undefined1 uStack0000000000000000;
  void *self_spill;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  do {
    while( true ) {
                    /* Unresolved local var: bool isOk@[???] */
      time::time_Sleep(10000000000);
      bVar1 = app_internal_web_service_crontab_service___service__checkLicense(self);
      if (!bVar1) break;
      (**(code **)(*(int *)self + 0x78))
                (*(undefined8 *)((int)self + 8),"license_status",0xe,"1",1,60000000000);
    }
    (**(code **)(*(int *)self + 0x78))
              (*(undefined8 *)((int)self + 8),"license_status",0xe,"0",1,60000000000);
  } while( true );
}

