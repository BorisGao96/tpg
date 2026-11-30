// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.hostsFirstDialContext  (FUNC-0xd33ba0, entry 0xd33ba0)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.hostsFirstDialContext(context.Context ctx,
   string network, string addr, net.Conn ~r0, error ~r1)
   Golang function info: {@address 021c8448 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:62
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.hostsFirstDialContext(struct? {8, 8},
   struct? {8, 8}, struct? {8, 8}) ??? */

multireturn_net_Conn_error_
app/internal/web/repository/api_repo/openai_model_repo::
app_internal_web_repository_api_repo_openai_model_repo_hostsFirstDialContext
          (context_Context ctx,string network,string addr)

{
  string a0;
  multireturn_net_Conn_error_ mVar1;
  multireturn_net_Conn_error_ mVar2;
  multireturn_net_Conn_error_ mVar3;
  multireturn_string_string_error_ mVar4;
  string a1;
  string a0_00;
  string a2;
  undefined1 uStack0000000000000000;
  context_Context ctx_spill;
  string network_spill;
  string addr_spill;
  int local_58;
  
                    /* Unresolved local var: string host@[???]
                       Unresolved local var: string port@[???]
                       Unresolved local var: error err@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  mVar4 = net::net_SplitHostPort((string)addr);
  if (mVar4.~r2.tab != (error_itab *)0x0) {
    mVar1 = net::net___Dialer__DialContext
                      ((net_Dialer *)
                       app_internal_web_repository_api_repo_openai_model_repo_defaultDialer,
                       (context_Context)ctx,(string)network,(string)addr);
    mVar3.~r0.tab = (runtime_itab *)mVar1.~r0.tab;
    mVar3.~r0.data = mVar1.~r0.data;
    mVar3.~r1.tab = (runtime_itab *)mVar1.~r1.tab;
    mVar3.~r1.data = mVar1.~r1.data;
    return mVar3;
  }
                    /* Unresolved local var: string ip@[???] */
  a0 = app_internal_web_repository_api_repo_openai_model_repo_lookupLocalHosts((string)mVar4.~r0);
  if (a0.len != 0) {
    internal/bytealg::internal_bytealg_IndexByteString();
    if (local_58 < 0) {
      a1.len = 1;
      a1.str = ":";
      addr = (string)runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,(string)a0,a1,mVar4.~r1);
    }
    else {
      a0_00.len = 1;
      a0_00.str = "[";
      a2.len = 2;
      a2.str = "]:";
      addr = (string)runtime::runtime_concatstring4
                               ((runtime_tmpBuf *)0x0,a0_00,(string)a0,a2,mVar4.~r1);
    }
  }
  mVar1 = net::net___Dialer__DialContext
                    ((net_Dialer *)
                     app_internal_web_repository_api_repo_openai_model_repo_defaultDialer,
                     (context_Context)ctx,(string)network,(string)addr);
  mVar2.~r0.tab = (runtime_itab *)mVar1.~r0.tab;
  mVar2.~r0.data = mVar1.~r0.data;
  mVar2.~r1.tab = (runtime_itab *)mVar1.~r1.tab;
  mVar2.~r1.data = mVar1.~r1.data;
  return mVar2;
}

