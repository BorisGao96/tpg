// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).ServeHTTP  (FUNC-0xd2f980, entry 0xd2f980)


/* WARNING: Removing unreachable block (ram,0x00d2ff42) */
/* WARNING: Removing unreachable block (ram,0x00d2fc28) */
/* WARNING: Removing unreachable block (ram,0x00d2fa94) */
/* WARNING: Removing unreachable block (ram,0x00d2fb60) */
/* WARNING: Removing unreachable block (ram,0x00d2fd76) */
/* WARNING: Removing unreachable block (ram,0x00d2ffa2) */
/* WARNING: Removing unreachable block (ram,0x00d2fde0) */
/* DWARF original prototype: void app/pkg/r3labs/sse.(*Server).ServeHTTP(app/pkg/r3labs/sse.Server *
   s, net/http.ResponseWriter w, net/http.Request * r)
   Golang function info: {@address 021c79d0 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/http.go:16
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Server).ServeHTTP(8, struct? {8, 8}, 8)
   ???
   Golang signature [from_rtti_method]: func (*Server) ServeHTTP(http.ResponseWriter, *http.Request)
   Golang method in type {@address 01053040 *sse.Server} */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__ServeHTTP
               (app_pkg_r3labs_sse_Server *self,net_http_ResponseWriter param_2,
               net_http_Request *param_3)

{
  runtime_hmap *h;
  time_Time *ptVar1;
  bool bVar2;
  char cVar3;
  undefined8 *puVar4;
  net_url_Values h_00;
  int *piVar5;
  struct___F_uintptr__X0__http_Request__X1__sse_Subscriber__X2__sse_Server__X3__sse_Stream__X4_string__
  *fn;
  void *self_00;
  int iVar6;
  internal_abi_SliceType *piVar7;
  undefined8 uVar8;
  runtime_iface rVar9;
  string sVar10;
  string s;
  string s_00;
  string s_01;
  net_http_ResponseWriter w;
  string s_02;
  net_http_ResponseWriter w_00;
  net_http_ResponseWriter w_01;
  net_http_ResponseWriter w_02;
  io_Writer w_03;
  io_Writer w_04;
  io_Writer w_05;
  io_Writer w_06;
  io_Writer w_07;
  io_Writer w_08;
  io_Writer w_09;
  io_Writer w_10;
  time_Time tVar11;
  time_Time tVar12;
  time_Time self_01;
  ____byte _Var13;
  multireturn_int_error_ mVar14;
  __byte val;
  __any a;
  __any a_00;
  string sVar15;
  string sVar16;
  string sVar17;
  string s_03;
  string s_04;
  string s_05;
  string s_06;
  string ky;
  string error;
  string error_00;
  string error_01;
  string format;
  string format_00;
  string format_01;
  string format_02;
  string format_03;
  string format_04;
  __any a_01;
  __any a_02;
  __any a_03;
  __any a_04;
  __any a_05;
  __any a_06;
  __byte sep;
  app_pkg_r3labs_sse_Server *self_spill;
  net_http_ResponseWriter param_2_spill;
  net_http_Request *param_3_spill;
  undefined1 local_17a;
  undefined1 local_179;
  int local_178;
  int local_170;
  int local_168;
  int local_160;
  int local_158;
  runtime_itab *local_150;
  int64 local_148;
  uint64 local_140;
  int local_138;
  __byte *local_130;
  char *local_128;
  char *local_120;
  app_pkg_r3labs_sse_Subscriber *local_118;
  app_pkg_r3labs_sse_Stream *local_110;
  char *local_108;
  net_http_Header local_100;
  net_http_Header local_f8;
  net_http_Header local_f0;
  net_http_Header local_e8;
  unsafe_Pointer local_e0;
  time_Time *local_d8;
  time_Time *local_d0;
  time_Location *local_c8;
  runtime_hchan *local_c0;
  string (*local_b8) [1];
  string (*local_b0) [1];
  string (*local_a8) [1];
  string (*local_a0) [1];
  char *local_98;
  net_http_ResponseWriter_itab *local_90;
  internal_abi_Type *local_88;
  string *psStack_80;
  internal_abi_SliceType *local_78;
  string *psStack_70;
  runtime_hiter local_68;
  
                    /* Unresolved local var: app/pkg/r3labs/sse.Stream * stream@[???]
                       Unresolved local var: int eventid@[???]
                       Unresolved local var: app/pkg/r3labs/sse.Subscriber * sub@[???]
                       Unresolved local var: net/http.Flusher flusher@[???]
                       Unresolved local var: string streamID@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: []uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  self_00 = param_2.data;
  piVar7 = (internal_abi_SliceType *)0x0;
  uVar8 = 0;
  while (&local_140 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_90 = param_2.tab;
  rVar9 = runtime::runtime_assertI2I2
                    (&net/http::net_http_Flusher___Interface_type,(runtime_iface)param_2);
  local_e0 = rVar9.data;
  local_150 = rVar9.tab;
  if (local_150 == (runtime_itab *)0x0) {
    w.data = self_00;
    w.tab = local_90;
    sVar10.len = 0x16;
    sVar10.str = "Streaming unsupported!";
    net/http::net_http_Error(w,sVar10,500);
    return;
  }
  local_e8 = (*local_90->Header)(self_00);
  s.len = 0xc;
  s.str = "Content-Type";
  sVar10 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_138 = sVar10.len;
  local_98 = sVar10.str;
  local_a0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_a0)[0].len = 0x11;
  (*local_a0)[0].str = "text/event-stream";
  s_03.len = local_138;
  s_03.str = local_98;
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_e8,s_03);
  puVar4[1] = 1;
  puVar4[2] = 1;
  *puVar4 = local_a0;
  local_f0 = (*local_90->Header)(self_00);
  s_00.len = 0xd;
  s_00.str = "Cache-Control";
  sVar10 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_138 = sVar10.len;
  local_98 = sVar10.str;
  local_a8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_a8)[0].len = 8;
  (*local_a8)[0].str = "no-cache";
  s_04.len = local_138;
  s_04.str = local_98;
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_f0,s_04);
  puVar4[1] = 1;
  puVar4[2] = 1;
  *puVar4 = local_a8;
  local_f8 = (*local_90->Header)(self_00);
  s_01.len = 10;
  s_01.str = "ConnectionKeep-Alivelocal-addrimage/webpimage/jpegaudio/aiffaudio";
  sVar10 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_01);
  local_138 = sVar10.len;
  local_98 = sVar10.str;
  local_b0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_b0)[0].len = 10;
  (*local_b0)[0].str = "keep-alive";
  s_05.len = local_138;
  s_05.str = local_98;
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_f8,s_05);
  puVar4[1] = 1;
  puVar4[2] = 1;
  *puVar4 = local_b0;
                    /* Unresolved local var: string k@[???]
                       Unresolved local var: string v@[???] */
  h = self->Headers;
  runtime::runtime_duffzero_0047438b(&local_88);
  runtime::runtime_mapiterinit(&map_string_string___Map_type,h,&local_68);
  while (local_68.key != (undefined8 *)0x0) {
    local_108 = *(char **)local_68.key;
    local_160 = *(int *)((int)local_68.key + 8);
    local_168 = *(int *)((int)local_68.elem + 8);
    local_120 = *(char **)local_68.elem;
    local_100 = (*local_90->Header)(self_00);
    s_02.len = local_160;
    s_02.str = local_108;
    sVar10 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_02);
    local_138 = sVar10.len;
    local_98 = sVar10.str;
    local_b8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_b8)[0].len = local_168;
    (*local_b8)[0].str = local_120;
    s_06.len = local_138;
    s_06.str = local_98;
    puVar4 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,local_100,s_06);
    puVar4[1] = 1;
    puVar4[2] = 1;
    *puVar4 = local_b8;
    runtime::runtime_mapiternext(&local_68);
  }
  h_00 = net/url::net_url___URL__Query(param_3->URL);
  ky.len = 6;
  ky.str = "stream";
                    /* Unresolved local var: []string vs@[???] */
  piVar5 = runtime::runtime_mapaccess1_faststr(&net/url::net_url_Values___Map_type,h_00,ky);
  if (piVar5[1] == 0) {
    local_170 = 0;
    local_128 = (char *)0x0;
  }
  else {
    local_170 = ((undefined8 *)*piVar5)[1];
    local_128 = *(char **)*piVar5;
  }
  if (local_170 == 0) {
    w_02.data = self_00;
    w_02.tab = local_90;
    error_01.len = 0x18;
    error_01.str = "Please specify a stream!";
    net/http::net_http_Error(w_02,error_01,500);
    return;
  }
  sVar15.len = local_170;
  sVar15.str = local_128;
  local_110 = app_pkg_r3labs_sse___Server__getStream(self,sVar15);
  if (local_110 == (app_pkg_r3labs_sse_Stream *)0x0) {
    if (self->AutoStream == false) {
      w_01.data = self_00;
      w_01.tab = local_90;
      error_00.len = 0x11;
      error_00.str = "Stream not found!";
      net/http::net_http_Error(w_01,error_00,500);
      return;
    }
    sVar16.len = local_170;
    sVar16.str = local_128;
    local_110 = app_pkg_r3labs_sse___Server__CreateStream(self,sVar16);
  }
                    /* Unresolved local var: string id@[???] */
  sVar17.len = 0xd;
  sVar17.str = "Last-Event-ID";
  sVar10 = net/textproto::net_textproto_MIMEHeader_Get(param_3->Header,sVar17);
                    /* Unresolved local var: error err@[???] */
  if ((sVar10.len != 0) &&
     (mVar14 = strconv::strconv_Atoi(sVar10), mVar14.~r1.tab != (error_itab *)0x0)) {
    w_00.data = self_00;
    w_00.tab = local_90;
    error.len = 0x1f;
    error.str = "Last-Event-ID must be a number!";
    net/http::net_http_Error(w_00,error,400);
    return;
  }
  local_118 = (app_pkg_r3labs_sse_Subscriber *)app_pkg_r3labs_sse___Stream__addSubscriber(local_110)
  ;
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0__http_Request__X1__sse_Subscriber__X2__sse_Server__X3__sse_Stream__X4_string_____Struct_type
                   .Type);
  fn->F = (uintptr)app_pkg_r3labs_sse___Server__ServeHTTP_func1;
  fn->X0 = param_3;
  fn->X1 = local_118;
  fn->X2 = self;
  fn->X3 = local_110;
  (fn->X4).len = local_170;
  (fn->X4).str = local_128;
  runtime::runtime_newproc((runtime_funcval *)fn);
  (*local_90->WriteHeader)(self_00,200);
  (*(code *)local_150->fun[0])(local_e0);
                    /* Unresolved local var: app/pkg/r3labs/sse.Event * ev@[???] */
  local_c0 = local_118->connection;
  local_d0 = (time_Time *)0x0;
  while( true ) {
    bVar2 = runtime::runtime_chanrecv2(local_c0,&local_d0);
    ptVar1 = local_d0;
    if (!bVar2) {
      return;
    }
    local_d0 = (time_Time *)0x0;
    if ((ptVar1[2].ext == 0) && (ptVar1[5].ext == 0)) break;
    local_d8 = ptVar1;
    if (self->EventTTL == 0) {
      bVar2 = false;
    }
    else {
      tVar11 = time::time_Now();
      local_c8 = tVar11.loc;
      local_148 = tVar11.ext;
      local_140 = tVar11.wall;
      tVar12 = time::time_Time_Add(*local_d8,self->EventTTL);
      self_01.ext = local_148;
      self_01.wall = local_140;
      self_01.loc = (time_Location *)local_c8;
      bVar2 = time::time_Time_After(self_01,tVar12);
    }
    if (bVar2 == false) {
      if (local_d8[2].ext != 0) {
        if (self->SplitData == false) {
          local_17a = 0x3a;
          if (local_d8[2].ext == 0) {
            cVar3 = '\0';
          }
          else {
            cVar3 = runtime::runtime_memequal(local_d8[2].wall,&local_17a,1);
          }
          local_78 = piVar7;
          psStack_70 = (string *)uVar8;
          if (cVar3 == '\0') {
            psStack_70 = runtime::runtime_convTslice(*(__byte *)(local_d8 + 2));
            local_78 = &__uint8___Slice_type;
            w_04.tab = (io_Writer_itab *)
                       runtime::runtime_convI2I
                                 (&io::io_Writer___Interface_type,(runtime_itab *)local_90);
            w_04.data = self_00;
            format_00.len = 9;
            format_00.str = "data: %s\n";
            a_02.len = 1;
            a_02.array = (any *)&local_78;
            a_02.cap = 1;
            fmt::fmt_Fprintf(w_04,format_00,a_02);
          }
          else {
            psStack_70 = runtime::runtime_convTslice(*(__byte *)(local_d8 + 2));
            local_78 = &__uint8___Slice_type;
            w_03.tab = (io_Writer_itab *)
                       runtime::runtime_convI2I
                                 (&io::io_Writer___Interface_type,(runtime_itab *)local_90);
            w_03.data = self_00;
            format.len = 3;
            format.str = "%s\n";
            a_01.len = 1;
            a_01.array = (any *)&local_78;
            a_01.cap = 1;
            fmt::fmt_Fprintf(w_03,format,a_01);
          }
        }
        else {
                    /* Unresolved local var: [][]uint8 sd@[???] */
          local_179 = 10;
          sep.len = 1;
          sep.array = &local_179;
          sep.cap = 1;
          _Var13 = bytes::bytes_genSplit(*(__byte *)(local_d8 + 2),sep,0,-1);
          local_178 = _Var13.len;
          local_130 = _Var13.array;
                    /* Unresolved local var: int i@[???] */
          iVar6 = 0;
          while (iVar6 < local_178) {
            val.len = local_130[iVar6].len;
            val.array = local_130[iVar6].array;
            val.cap = local_130[iVar6].cap;
            local_158 = iVar6;
            local_78 = piVar7;
            psStack_70 = (string *)uVar8;
            psStack_70 = runtime::runtime_convTslice(val);
            local_78 = &__uint8___Slice_type;
            w_08.tab = (io_Writer_itab *)
                       runtime::runtime_convI2I
                                 (&io::io_Writer___Interface_type,(runtime_itab *)local_90);
            w_08.data = self_00;
            format_02.len = 9;
            format_02.str = "data: %s\n";
            a_04.len = 1;
            a_04.array = (any *)&local_78;
            a_04.cap = 1;
            fmt::fmt_Fprintf(w_08,format_02,a_04);
            iVar6 = local_158 + 1;
          }
        }
        if (local_d8[3].ext != 0) {
          local_78 = piVar7;
          psStack_70 = (string *)uVar8;
          psStack_70 = runtime::runtime_convTslice(*(__byte *)(local_d8 + 3));
          local_78 = &__uint8___Slice_type;
          w_09.tab = (io_Writer_itab *)
                     runtime::runtime_convI2I
                               (&io::io_Writer___Interface_type,(runtime_itab *)local_90);
          w_09.data = self_00;
          format_03.len = 10;
          format_03.str = "event: %s\n";
          a_05.len = 1;
          a_05.array = (any *)&local_78;
          a_05.cap = 1;
          fmt::fmt_Fprintf(w_09,format_03,a_05);
        }
        if (local_d8[4].ext != 0) {
          local_78 = piVar7;
          psStack_70 = (string *)uVar8;
          psStack_70 = runtime::runtime_convTslice(*(__byte *)(local_d8 + 4));
          local_78 = &__uint8___Slice_type;
          w_10.tab = (io_Writer_itab *)
                     runtime::runtime_convI2I
                               (&io::io_Writer___Interface_type,(runtime_itab *)local_90);
          w_10.data = self_00;
          format_04.len = 10;
          format_04.str = "retry: %s\n";
          a_06.len = 1;
          a_06.array = (any *)&local_78;
          a_06.cap = 1;
          fmt::fmt_Fprintf(w_10,format_04,a_06);
        }
      }
      if (local_d8[5].ext != 0) {
        local_78 = piVar7;
        psStack_70 = (string *)uVar8;
        psStack_70 = runtime::runtime_convTslice(*(__byte *)(local_d8 + 5));
        local_78 = &__uint8___Slice_type;
        w_05.tab = (io_Writer_itab *)
                   runtime::runtime_convI2I
                             (&io::io_Writer___Interface_type,(runtime_itab *)local_90);
        w_05.data = self_00;
        format_01.len = 5;
        format_01.str = ": %s\n";
        a_03.len = 1;
        a_03.array = (any *)&local_78;
        a_03.cap = 1;
        fmt::fmt_Fprintf(w_05,format_01,a_03);
      }
      local_78 = (internal_abi_SliceType *)&string___String_type;
      psStack_70 = &::gostr_;
      w_06.tab = (io_Writer_itab *)
                 runtime::runtime_convI2I(&io::io_Writer___Interface_type,(runtime_itab *)local_90);
      w_06.data = self_00;
      a.len = 1;
      a.array = (any *)&local_78;
      a.cap = 1;
      mVar14 = fmt::fmt_Fprint(w_06,a);
      (*(code *)local_150->fun[0])(local_e0,mVar14.~r1.tab);
    }
  }
  local_88 = &string___String_type;
  psStack_80 = &gostr_ev_data_empty;
  w_07.data = os_Stdout;
  w_07.tab = (io_Writer_itab *)&os::_os_File__implements__io_Writer__itab;
  a_00.len = 1;
  a_00.array = (any *)&local_88;
  a_00.cap = 1;
  fmt::fmt_Fprintln(w_07,a_00);
  return;
}

