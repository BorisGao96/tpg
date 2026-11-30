// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/browser_result_repo::app/internal/web/repository/api_repo/browser_result_repo.DoZlibUnCompress  (FUNC-0xe43460, entry 0xe43460)


/* WARNING: Removing unreachable block (ram,0x00e434b0) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/browser_result_repo.DoZlibUnCompress([]uint8 compressSrc,
   []uint8 ~r0)
   Golang function info: {@address 021f0938 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/browser_result_repo/repo_result.go:128
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/browser_result_repo.DoZlibUnCompress(struct? {8, 8, 8}) ???
    */

__uint8 app/internal/web/repository/api_repo/browser_result_repo::
        app_internal_web_repository_api_repo_browser_result_repo_DoZlibUnCompress
                  (__uint8 compressSrc)

{
  uint uVar1;
  uint uVar2;
  bytes_Reader *pbVar3;
  bytes_Buffer *pbVar4;
  io_Reader_itab *piVar5;
  io_Reader r;
  io_Writer dst;
  __uint8 _Var6;
  multireturn_io_ReadCloser_error_ mVar7;
  io_Reader src;
  undefined1 uStack0000000000000000;
  __uint8 compressSrc_spill;
  
                    /* Unresolved local var: bytes.Reader * b@[???]
                       Unresolved local var: bytes.Buffer * &out@[???]
                       Unresolved local var: io.ReadCloser r@[???]
                       Unresolved local var: uint8 * ~R0.data@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  pbVar3 = runtime::runtime_newobject(&bytes::bytes_Reader___Struct_type.Type);
  (pbVar3->s).len = compressSrc.len;
  (pbVar3->s).cap = compressSrc.cap;
  (pbVar3->s).array = compressSrc.array;
  pbVar3->i = 0;
  pbVar3->prevRune = -1;
  pbVar4 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  r.data = pbVar3;
  r.tab = (io_Reader_itab *)&bytes::_bytes_Reader__implements__io_Reader__itab;
  mVar7 = compress/zlib::compress_zlib_NewReaderDict(r,(__byte)ZEXT824(0));
  piVar5 = (io_Reader_itab *)
           runtime::runtime_convI2I(&io::io_Reader___Interface_type,(runtime_itab *)mVar7.~r0.tab);
  dst.data = pbVar4;
  dst.tab = (io_Writer_itab *)&bytes::_bytes_Buffer__implements__io_Writer__itab;
  src.data = mVar7.~r0.data;
  src.tab = piVar5;
  io::io_copyBuffer(dst,src,(__byte)ZEXT824(0));
  uVar1 = (pbVar4->buf).len;
  uVar2 = pbVar4->off;
  if (uVar1 < uVar2) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceB(uVar2,uVar1,uVar1);
  }
  _Var6.cap = (pbVar4->buf).cap - uVar2;
  _Var6.len = uVar1 - uVar2;
  _Var6.array = (pbVar4->buf).array + (uVar2 & -_Var6.cap >> 0x3f);
  return _Var6;
}

