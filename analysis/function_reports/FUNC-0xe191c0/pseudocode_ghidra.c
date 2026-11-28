// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.ParseEndpoint  (FUNC-0xe191c0, entry 0xe191c0)


/* DWARF original prototype: void app/internal/web/service/chat_service.ParseEndpoint(string
   endpoint, string ~r0, string ~r1)
   Golang function info: {@address 021e9550 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:3332
   Golang stacktrace signature: func app/internal/web/service/chat_service.ParseEndpoint(struct? {8,
   8}) ??? */

multireturn_string_string_
app/internal/web/service/chat_service::app_internal_web_service_chat_service_ParseEndpoint
          (string endpoint)

{
  int iVar1;
  char extraout_AL;
  uint8 *puVar2;
  int iVar3;
  undefined1 *puVar4;
  int iVar5;
  string sVar6;
  string endpoint_00;
  string host;
  multireturn_net_url_URL___error_ mVar7;
  multireturn_string_string_ mVar8;
  multireturn_string_string_ mVar9;
  multireturn_string_string_ mVar10;
  multireturn_string_string_ mVar11;
  multireturn_string_string_ mVar12;
  multireturn___net_IP_error_ mVar13;
  multireturn_string_string_error_ mVar14;
  string a1;
  string a0;
  string substr;
  undefined1 uStack0000000000000000;
  string endpoint_spill;
  undefined1 local_40 [32];
  uint8 *local_20;
  uint8 *local_18;
  uint8 *local_10;
  
                    /* Unresolved local var: []net.IP ips@[???]
                       Unresolved local var: string host@[???]
                       Unresolved local var: string port@[???]
                       Unresolved local var: error err@[???] */
  iVar5 = endpoint.len;
  puVar2 = endpoint.str;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
                    /* Unresolved local var: net/url.URL * u@[???]
                       Unresolved local var: error err@[???] */
  mVar7 = net/url::net_url_Parse((string)endpoint);
  if (mVar7.~r1.tab == (error_itab *)0x0) {
    iVar1 = ((mVar7.~r0)->Host).len;
    if (iVar1 != 0) {
      puVar2 = (uint8 *)((mVar7.~r0)->Host).str;
      iVar5 = iVar1;
    }
  }
  else {
  }
  sVar6.len = iVar5;
  sVar6.str = (char *)puVar2;
  local_10 = puVar2;
  mVar14 = net::net_SplitHostPort(sVar6);
  local_20 = mVar14.~r1.str;
  mVar8.~r1.len = mVar14.~r1.len;
  host.len = mVar14.~r0.len;
  local_18 = mVar14.~r0.str;
  if (mVar14.~r2.tab != (error_itab *)0x0) {
    sVar6 = (*(mVar14.~r2.tab)->Error)(mVar14.~r2.data);
    substr.len = 0xc;
    substr.str = "missing port";
    iVar3 = strings::strings_Index(sVar6,substr);
    if (iVar3 < 0) {
      mVar9.~r1 = (string)ZEXT816(0);
      mVar9.~r0 = (string)ZEXT816(0);
      return mVar9;
    }
    a1.len = 3;
    a1.str = ":80";
    a0.len = iVar5;
    a0.str = (char *)local_10;
    endpoint_00 = (string)runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1);
    mVar8 = app_internal_web_service_chat_service_ParseEndpoint(endpoint_00);
    return mVar8;
  }
                    /* Unresolved local var: uint8[16] addr@[???]
                       Unresolved local var: bool valid@[???] */
  net::net_parseIP(mVar14.~r0);
  if (extraout_AL == '\0') {
    puVar4 = (undefined1 *)0x0;
  }
  else {
    puVar4 = local_40;
                    /* Unresolved local var: net.IP ip@[???] */
  }
  if (puVar4 != (undefined1 *)0x0) {
    mVar12.~r0.len = host.len;
    mVar12.~r0.str = local_18;
    mVar12.~r1.len = mVar8.~r1.len;
    mVar12.~r1.str = local_20;
    return mVar12;
  }
  host.str = (char *)local_18;
  mVar13 = net::net_LookupIP(host);
  if (mVar13.~r1.tab != (error_itab *)0x0) {
    mVar11.~r1 = (string)ZEXT816(0);
    mVar11.~r0 = (string)ZEXT816(0);
    return mVar11;
  }
  if (mVar13.~r0.len == 0) {
    mVar10.~r1 = (string)ZEXT816(0);
    mVar10.~r0 = (string)ZEXT816(0);
    return mVar10;
  }
  mVar8.~r0 = (string)net::net_IP_String(*mVar13.~r0.array);
  mVar8.~r1.str = local_20;
  return mVar8;
}

