// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.buildPlatformURL  (FUNC-0xdf4ac0, entry 0xdf4ac0)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.buildPlatformURL(net/http.Request * req, string ~r0)
   Golang function info: {@address 021e8450 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/agent_tools_report.go:15
   Golang stacktrace signature: func app/internal/web/service/chat_service.buildPlatformURL(8) ???
    */

string app/internal/web/service/chat_service::app_internal_web_service_chat_service_buildPlatformURL
                 (net_http_Request *req)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  string sVar5;
  string sVar6;
  multireturn_string_string_error_ mVar7;
  string a1;
  string a1_00;
  string a1_01;
  string a0;
  string a0_00;
  string a0_01;
  string t;
  string a3;
  string a2;
  string a2_00;
  net_http_Request *req_spill;
  int local_a8;
  uint8 local_60 [32];
  uint8 local_40 [32];
  char *local_20;
  char *local_18;
  char *local_10;
  
                    /* Unresolved local var: string scheme@[???]
                       Unresolved local var: string host@[???]
                       Unresolved local var: string port@[???]
                       Unresolved local var: error err@[???] */
  while (local_40 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (req == (net_http_Request *)0x0) {
    return (string)ZEXT816(0);
  }
  if (req->TLS == (crypto_tls_ConnectionState *)0x0) {
    sVar5.len = 0x11;
    sVar5.str = "X-Forwarded-Proto";
    sVar5 = net/textproto::net_textproto_MIMEHeader_Get((net_textproto_MIMEHeader)req->Header,sVar5)
    ;
    t.len = 5;
    t.str = "https";
    bVar1 = strings::strings_EqualFold(sVar5,t);
    if (!bVar1) {
      iVar2 = 4;
      local_20 = "http";
      goto LAB_00df4b53;
    }
  }
  iVar2 = 5;
  local_20 = "https";
LAB_00df4b53:
  mVar7 = net::net_SplitHostPort((string)req->RemoteAddr);
  local_18 = mVar7.~r1.str;
  iVar4 = mVar7.~r1.len;
  iVar3 = mVar7.~r0.len;
  local_10 = mVar7.~r0.str;
  if (((mVar7.~r2.tab != (error_itab *)0x0) || (iVar3 == 0)) || (iVar4 == 0)) {
    return (string)ZEXT816(0);
  }
  internal/bytealg::internal_bytealg_IndexByteString();
  if (local_a8 < 0) {
    a1_00.len = 1;
    a1_00.str = ":";
    a0_00.len = iVar3;
    a0_00.str = local_10;
    a2_00.len = iVar4;
    a2_00.str = local_18;
    sVar5 = runtime::runtime_concatstring3(&local_60,a0_00,a1_00,a2_00);
  }
  else {
    a1.len = iVar3;
    a1.str = local_10;
    a0.len = 1;
    a0.str = "[";
    a3.len = iVar4;
    a3.str = local_18;
    a2.len = 2;
    a2.str = "]:";
    sVar5 = runtime::runtime_concatstring4(&local_40,a0,a1,a2,a3);
  }
  a1_01.len = 3;
  a1_01.str = "://";
  a0_01.len = iVar2;
  a0_01.str = local_20;
  sVar6 = (string)runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,a0_01,a1_01,sVar5);
  return sVar6;
}

