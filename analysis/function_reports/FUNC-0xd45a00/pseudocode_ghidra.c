// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/images_service/entity::app/internal/web/service/images_service/entity.GetImageType  (FUNC-0xd45a00, entry 0xd45a00)


/* DWARF original prototype: void
   app/internal/web/service/images_service/entity.GetImageType(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c, string ~r0)
   Golang function info: {@address 021c96d0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/images_service/entity/param.go:81
   Golang stacktrace signature: func
   app/internal/web/service/images_service/entity.GetImageType(struct? {8, 8}) ??? */

string app/internal/web/service/images_service/entity::
       app_internal_web_service_images_service_entity_GetImageType
                 (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c)

{
  bool bVar1;
  int iVar2;
  string sVar3;
  string sVar4;
  multireturn_unsafe_Pointer_bool_ mVar5;
  undefined1 uStack0000000000000000;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  
                    /* Unresolved local var: net/http.Request * request@[???]
                       Unresolved local var: net/url.URL * url@[???]
                       Unresolved local var: string path@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  bVar1 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(c);
  if (bVar1) {
    sVar4.len = 8;
    sVar4.str = (uint8 *)"notFound";
    return sVar4;
  }
  iVar2 = (*(code *)c.tab[10].inter)(c.data);
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: string t@[???] */
  mVar5 = runtime::runtime_mapaccess2_faststr
                    (&map_string_string___Map_type,
                     (runtime_hmap *)app_internal_web_service_images_service_entity_imageTypeMap,
                     *(string *)(*(int *)(iVar2 + 0x10) + 0x38));
  if (mVar5.~r1 == false) {
    sVar3.len = 8;
    sVar3.str = (uint8 *)"notFound";
    return sVar3;
  }
  return *mVar5.~r0;
}

