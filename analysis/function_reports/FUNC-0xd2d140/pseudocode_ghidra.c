// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).SubscribeWithContext  (FUNC-0xd2d140, entry 0xd2d140)


/* DWARF original prototype: void
   app/pkg/r3labs/sse.(*Client).SubscribeWithContext(app/pkg/r3labs/sse.Client * c, context.Context
   ctx, string stream, func(*app/pkg/r3labs/sse.Event) * * handler, error ~r0)
   Golang function info: {@address 021c74e0 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/client.go:105
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Client).SubscribeWithContext(8, struct?
   {8, 8}, struct? {8, 8}, 8) ???
   Golang signature [params_missing, return_info_missing]: func (*Client) SubscribeWithContext(???)
   ???
   Golang method in type {@address 0108cf40 *sse.Client} */

error app/pkg/r3labs/sse::app_pkg_r3labs_sse___Client__SubscribeWithContext
                (app_pkg_r3labs_sse_Client *self)

{
  backoff_BackOff_itab *pbVar1;
  gopkg_in_cenkalti_backoff_2ev1_ExponentialBackOff *pgVar2;
  error eVar3;
  gopkg_in_cenkalti_backoff_2ev1_BackOff b;
  gopkg_in_cenkalti_backoff_2ev1_BackOff b_00;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_Client *self_spill;
  gopkg_in_cenkalti_backoff_2ev1_Operation *local_40;
  app_pkg_r3labs_sse_Client *paStack_38;
  
                    /* Unresolved local var: func()_error * * operation@[???]
                       Unresolved local var: error err@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_40 = app_pkg_r3labs_sse___Client__SubscribeWithContext_func1;
  pbVar1 = (self->ReconnectStrategy).tab;
  paStack_38 = self;
  if (pbVar1 == (backoff_BackOff_itab *)0x0) {
    pgVar2 = gopkg.in/cenkalti/backoff%2ev1::gopkg_in_cenkalti_backoff_2ev1_NewExponentialBackOff();
    b_00.data = pgVar2;
    b_00.tab = (runtime_itab *)
               &gopkg.in/cenkalti/backoff.v1::
                _backoff_ExponentialBackOff__implements__backoff_BackOff__itab;
    eVar3 = gopkg.in/cenkalti/backoff%2ev1::gopkg_in_cenkalti_backoff_2ev1_RetryNotify
                      (&local_40,b_00,
                       (gopkg_in_cenkalti_backoff_2ev1_Notify **)self->ReconnectNotify);
  }
  else {
    b.data = (self->ReconnectStrategy).data;
    b.tab = (runtime_itab *)pbVar1;
    eVar3 = gopkg.in/cenkalti/backoff%2ev1::gopkg_in_cenkalti_backoff_2ev1_RetryNotify
                      (&local_40,b,(gopkg_in_cenkalti_backoff_2ev1_Notify **)self->ReconnectNotify);
  }
  return eVar3;
}

