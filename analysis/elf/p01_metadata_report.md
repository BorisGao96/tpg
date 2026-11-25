# P01 ELF / Go 元信息报告

- 生成时间：2026-11-25T08:15:55Z（UTC）
- 输入：`original/app`（只读），SHA256 `774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd`（提取前已复核）
- 地址口径：非 PIE，image base `0x400000`；文中地址均为 VA，section 同时记录文件偏移

## 1. ELF 身份

- 类型 ET_EXEC，机器 EM_X86_64，入口 VA 0x4752e0，image base 0x400000
- 动态链接器：`/lib/ld-musl-x86_64.so.1`（musl，目标环境为 Alpine 系）
- Go BuildID（.note.go.buildid）：`H5MeqEeyGSX37OTSrtVq/InhcomcpVcF3fEBQd89M/eXK3MP7fwRPKetMstlVt/iAe66j0hU2MDGpYsbcwQ`
- 段数 9；section 数 36

## 2. Go 编译信息

- go version -m 状态：PARSED；工具链 Go 版本：go1.21.5
- 主模块：`{'path': 'app', 'version': '(devel)'}`
- 模块路径：`app`
- 依赖数：82（明细见 go_buildinfo.json；版本可信度评级属 P03）
- build settings：`{"-buildmode=exe": "", "-compiler=gc": "", "CGO_ENABLED=1": "", "CGO_CFLAGS=": "", "CGO_CPPFLAGS=": "", "CGO_CXXFLAGS=": "", "CGO_LDFLAGS=": "", "GOARCH=amd64": "", "GOOS=linux": "", "GOAMD64=v1": ""}`

## 3. PCLN（.gopclntab）

- 状态：PARSED；魔数 0xfffffff1（go1.20+）
- nfunc=28214，nfiles=1841，textStart=0x401000
- textStart 与 .text VA 一致：True
- functab 单调性：True；funcoff 基准：pcln_offset
- 成功解析函数数：28214

## 4. 符号表

- 状态：PARSED；符号总数 34135，STT_FUNC 28229
- 函数符号 VA 范围：{'min_va': '0x401000', 'max_end_va': '0xeaa5f0'}
- 覆盖包数（按符号名前缀）：883（前 50 见 symbols_summary.json）
- 未定义符号（外部动态导入）：['__errno_location', 'abort', 'fprintf', 'fputc', 'free', 'freeaddrinfo', 'fwrite', 'gai_strerror', 'getaddrinfo', 'getgrgid_r', 'getgrnam_r', 'getpwnam_r', 'getpwuid_r', 'malloc', 'mmap', 'munmap', 'nanosleep', 'pthread_attr_destroy', 'pthread_attr_getstacksize', 'pthread_attr_init', 'pthread_cond_broadcast', 'pthread_cond_wait', 'pthread_create', 'pthread_detach', 'pthread_key_create', 'pthread_mutex_lock', 'pthread_mutex_unlock', 'pthread_setspecific', 'pthread_sigmask', 'setenv', 'sigaction', 'sigaddset', 'sigemptyset', 'sigfillset', 'sigismember', 'stderr', 'strerror', 'sysconf', 'unsetenv', 'vfprintf']

## 5. DWARF

- 存在：True；解析：PARSED；CU 数：546
- producers：{"Go cmd/compile go1.21.5; regabi": 546}
- languages：{"0x16": 546}

## 6. 字符串普查

- 扫描范围：read-only, non-writable, non-executable PT_LOAD file images (mainly .rodata)
- 条目数：68874（ASCII，长度≥4；明细 strings_census.txt）
- go 版本字符串命中：['go1.17', 'go1.18', 'go1.20', 'go1.21.5']

## 7. 交叉验证与证据定位

- 函数计数三方可比：pclntab nfunc、symtab STT_FUNC、DWARF（CU 数仅能按包粒度佐证，单函数级留待 P02 DWARF walk）
- 证据登记见 `tracking/csv/evidence_registry.csv`（EV-P01-*）

## 8. 局限

- strings 普查不含 UTF-8/短字面量；命中不等于运行时使用
- pclntab 函数 size 为相邻入口差近似值，含对齐填充
- `.gosymtab` 在现代 Go 中恒为空（本次 size=0），不作为证据源
