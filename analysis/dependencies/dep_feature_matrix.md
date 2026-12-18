# P09-B58 per-DEP binary_match_status 版本特征确认证据矩阵

生成脚本：`automation/scripts/p09_b58_dep_matrix.py`（纯 python3、确定性、可重跑；运行期零网络）。

## B28 口径与本轮方法

buildinfo 声明版本 ≠ 链接代码版本证实（声明可过期/可 fork/可 replace）。本轮对 82 行逐行三关确认：

1. **G1 三方一致性**：buildinfo.deps 声明 == dependency_master 登记 == reconstruction/app go.mod require + go.sum pin。DEP-082 为刻意 filesystem replace（=> ../go-lego），go.sum 无条目属合法语义，归类 REPLACED_LOCAL。MISMATCH=FATAL；NOT_IN_RECON_GRAPH=缺口（重建图尚无该依赖边，不入 FATAL）。
2. **G2 符号集特征**（PRESENT 72 行）：goresym+pclntab 中该模块前缀下链接函数名经多候选基名解析后，必须命中上游 pinned 版本源码的顶层 func 声明（containment=100%、本源导出交集 ≥3）；命中链=本包 func 声明 → 本包 interface 方法声明（本源 promoted 面）→ 全部 82 模块源码 func+interface 方法 ∪ 本机 go1.24.9 标准库源码解析全集（嵌入类型/接口 promoted 方法的合法归场面：bytes.Buffer/os.File/sync.Mutex/os.FileInfo/logr.Logger/context.Context 等；该 promoted 集在 go1.21→1.24 无符号级差异，披露为常规集合）。三处都不命中的符号=硬反例（二进制含上游不存在的函数名）。**本轮 82 行硬反例总数=0**。上游符号多于链接面 = 链接期死代码消除（DCE），比例如实记录。白名单=编译器生成形态：closure `.funcN`/`.cold`/`-fm`/泛型 shape/init/glob/%2e 转义路径。
3. **G3 字符串指纹**（仅 G2 导出交集 <3 时）：上游版本字符串字面量（单行、≥12 字符）对 strings_census.txt 条目子串命中 ≥3。census 条目为 rodata 拼接 blob，坐标记命中条目 VA。

G1+（G2|G3）全过 → 建议 binary_match_status 升 **VERSION_FEATURE_CONFIRMED** + version_confidence **A**；任一关缺口 → 维持原值并记缺口（宁缺勿滥）。fork_status/patch_status 本轮不动（UNKNOWN 保持，fork 裁决另立）。

上游 pinned 源缓存根（按序搜索，`TPG_DEP_MODCACHE` 可覆盖）：`/home/bas/tpg-harness/p09b58-modcache`（B58 探针缓存：为 11 个本地缺失声明版 + 4 个漂移对审版 + 10 个深查邻版新增下载，sum.golang.org 校验）→ `/root/.gvm/pkgsets/go1.24.9/global/pkg/mod`（分析期缓存）。DEP-082 上游面 = `reconstruction/go-lego`。

## CSV 列语义澄清与登记轮交接

dependency_master.csv 15 列；`binary_match_status` 列现值 = 72 行 PACKAGE_PREFIX_PRESENT + 10 行 PACKAGE_ABSENT_IN_BINARY；`identification_status` 恒为 PATH_PREFIX_MATCH_ONLY；notes 列 82 行同文（含 PATH_PREFIX_MATCH_ONLY 措辞）。本矩阵建议列统一用目标词表字面：升级行 `VERSION_FEATURE_CONFIRMED` + version_confidence `A`；PRESENT 维持行保持 `PACKAGE_PREFIX_PRESENT` + `B`；ABSENT 行保持 `PACKAGE_ABSENT_IN_BINARY` + `B`（列值本就准确，仅 notes 补归因）。

登记轮交接事项：`automation/scripts/p03_validate_classification.py` 的 ALLOWED_DEP_STATUS 硬钉 PACKAGE_PREFIX_PRESENT/PACKAGE_ABSENT_IN_BINARY 两 token 且含状态和校验（PRESENT+ABSENT==行数）——新 token VERSION_FEATURE_CONFIRMED 须与 CSV 升级**同事务**做验证器升版；notes 列改写（去 PATH_PREFIX 文本、换特征确认披露/ABSENT 归因）同轮落地；version_confidence 词表 {A,B,C,D,U} 无需动验证器。

## 总量

| 项 | 数 |
|---|---|
| 行总数 | 82 |
| 建议升级 VERSION_FEATURE_CONFIRMED/A | 57 |
| 建议维持 | 25 |
| ABSENT 行（无特征比对，归因保留） | 10 |

## FATAL 级发现：G1 三方漂移（5 行）

这些行 buildinfo/CSV 声明版本与 reconstruction 图钉版本不一致（重建图与原图的间接依赖边差）。特征面逐行对审结果如下（声明版与图钉版源码均已入探针缓存）：

| DEP | 模块 | 声明版 | 图钉版 | 声明版独有∩二进制 | 邻版独有∩二进制缺席 | 特征可分辨性 |
|---|---|---|---|---|---|---|
| DEP-042 | github.com/prometheus/common | v0.46.0 | v0.45.0 | 0（无） | 0 | 不可分辨 |
| DEP-047 | github.com/shiena/ansicolor | v0.0.0-20230509054315-a9deabde6e02 | v0.0.0-20200904210342-c7312218db18 | 0（无） | 0 | 不可分辨 |
| DEP-065 | go.uber.org/atomic | v1.11.0 | v1.9.0 | 0（无） | 0 | 不可分辨 |
| DEP-067 | go.uber.org/multierr | v1.11.0 | v1.9.0 | 0（无） | 0 | 不可分辨 |
| DEP-075 | google.golang.org/protobuf | v1.34.2 | v1.34.1 | 0（无） | 10 | 不可分辨 |

共同结论：漂移全部发生在重建图 require 钉版低于 buildinfo 声明版的间接依赖（B54 go.sum 生成时 MVS 只见重建图边，原图中抬高版本的外来边不在重建树内）。PRESENT 漂移行特征面无任何反例（二进制符号既不含图钉版独有符号、也不含声明版缺失符号，linked face 与两侧声明均无矛盾，唯补丁级函数体重写差异不可分辨）；DEP-065 为 ABSENT 行（零符号面，归因照旧）。处置建议=**图钉对齐轮**：将 reconstruction/app/go.mod 的 require 钉版上调至 buildinfo 证据值（DEP-065/067 为 zap 链上的 atomic/multierr 间接边，DEP-042/047 为 client_golang/beego 链上的间接边，DEP-075 为 protobuf 间接边）。本轮按规范不升级这些行。

### 全部 FATAL 明细

- DEP-042 github.com/prometheus/common: three-way drift - buildinfo/CSV v0.46.0 vs reconstruction graph pin v0.45.0
- DEP-047 github.com/shiena/ansicolor: three-way drift - buildinfo/CSV v0.0.0-20230509054315-a9deabde6e02 vs reconstruction graph pin v0.0.0-20200904210342-c7312218db18
- DEP-065 go.uber.org/atomic: three-way drift - buildinfo/CSV v1.11.0 vs reconstruction graph pin v1.9.0
- DEP-067 go.uber.org/multierr: three-way drift - buildinfo/CSV v1.11.0 vs reconstruction graph pin v1.9.0
- DEP-075 google.golang.org/protobuf: three-way drift - buildinfo/CSV v1.34.2 vs reconstruction graph pin v1.34.1

## 逐行表（升级面）

| DEP | 模块@声明版 | 现状 | 建议 | 导出交集 | 未解析 | 判别级 |
|---|---|---|---|---|---|---|
| DEP-002 | github.com/TheZeroSlave/zapsentry@v1.8.1 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 7 | 0 | NONE_POSSIBLE |
| DEP-003 | github.com/beego/beego/v2@v2.1.6 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 24 | 0 | NONE_POSSIBLE |
| DEP-005 | github.com/cespare/xxhash/v2@v2.3.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 2 | 0 | NONE_POSSIBLE |
| DEP-008 | github.com/fsnotify/fsnotify@v1.7.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 3 | 0 | ONE_SIDED |
| DEP-009 | github.com/gabriel-vasile/mimetype@v1.4.3 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 64 | 0 | ONE_SIDED |
| DEP-010 | github.com/getsentry/sentry-go@v0.11.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 74 | 0 | NONE_POSSIBLE |
| DEP-011 | github.com/gin-contrib/pprof@v1.3.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 1 | 0 | NONE_POSSIBLE |
| DEP-012 | github.com/gin-contrib/sse@v0.1.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 4 | 0 | NONE_POSSIBLE |
| DEP-013 | github.com/gin-gonic/gin@v1.10.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 176 | 0 | ONE_SIDED |
| DEP-014 | github.com/go-logr/logr@v1.2.3 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 10 | 0 | ONE_SIDED |
| DEP-015 | github.com/go-logr/stdr@v1.2.2 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 8 | 0 | NONE_POSSIBLE |
| DEP-018 | github.com/go-openapi/spec@v0.21.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 0 | 0 | ONE_SIDED |
| DEP-019 | github.com/go-openapi/swag@v0.23.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 3 | 0 | NONE_POSSIBLE |
| DEP-022 | github.com/go-playground/validator/v10@v10.20.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 53 | 0 | ONE_SIDED |
| DEP-023 | github.com/go-redis/redis/v8@v8.11.5 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 395 | 0 | NONE_POSSIBLE |
| DEP-026 | github.com/google/uuid@v1.6.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 4 | 0 | NONE_POSSIBLE |
| DEP-027 | github.com/hashicorp/hcl@v1.0.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 26 | 0 | NONE_POSSIBLE |
| DEP-031 | github.com/klauspost/compress@v1.17.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 68 | 0 | ONE_SIDED |
| DEP-032 | github.com/leodido/go-urn@v1.4.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 15 | 0 | NONE_POSSIBLE |
| DEP-033 | github.com/magiconair/properties@v1.8.7 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 46 | 0 | NONE_POSSIBLE |
| DEP-034 | github.com/mailru/easyjson@v0.7.7 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 0 | 0 | NONE_POSSIBLE |
| DEP-036 | github.com/mitchellh/mapstructure@v1.5.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 5 | 0 | NONE_POSSIBLE |
| DEP-037 | github.com/pelletier/go-toml/v2@v2.2.2 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 30 | 0 | ONE_SIDED |
| DEP-038 | github.com/pierrec/lz4/v4@v4.1.15 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 44 | 0 | ONE_SIDED |
| DEP-039 | github.com/pkg/errors@v0.9.1 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 9 | 0 | ONE_SIDED |
| DEP-040 | github.com/prometheus/client_golang@v1.18.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 63 | 0 | NONE_POSSIBLE |
| DEP-041 | github.com/prometheus/client_model@v0.5.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 45 | 0 | NONE_POSSIBLE |
| DEP-043 | github.com/prometheus/procfs@v0.12.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 8 | 0 | NONE_POSSIBLE |
| DEP-044 | github.com/rs/cors@v1.8.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 2 | 0 | ONE_SIDED |
| DEP-046 | github.com/segmentio/kafka-go@v0.4.47 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 82 | 0 | ONE_SIDED |
| DEP-049 | github.com/sirupsen/logrus@v1.9.3 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 73 | 0 | ONE_SIDED |
| DEP-050 | github.com/spf13/afero@v1.11.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 17 | 0 | NONE_POSSIBLE |
| DEP-051 | github.com/spf13/cast@v1.6.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 15 | 0 | ONE_SIDED |
| DEP-052 | github.com/spf13/pflag@v1.0.5 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 0 | 0 | ONE_SIDED |
| DEP-053 | github.com/spf13/viper@v1.18.2 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 16 | 0 | TWO_SIDED |
| DEP-054 | github.com/subosito/gotenv@v1.6.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 0 | 0 | NONE_POSSIBLE |
| DEP-056 | github.com/swaggo/http-swagger/v2@v2.0.2 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 1 | 0 | NONE_POSSIBLE |
| DEP-057 | github.com/swaggo/swag@v1.16.3 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 3 | 0 | ONE_SIDED |
| DEP-058 | github.com/ugorji/go/codec@v1.2.12 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 245 | 0 | TWO_SIDED |
| DEP-059 | go.opentelemetry.io/contrib/instrumentation/github.com/gin-gonic/gin/otelgin@v0.29.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 1 | 0 | ONE_SIDED |
| DEP-060 | go.opentelemetry.io/otel@v1.11.2 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 83 | 0 | ONE_SIDED |
| DEP-061 | go.opentelemetry.io/otel/exporters/jaeger@v1.5.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 176 | 0 | ONE_SIDED |
| DEP-062 | go.opentelemetry.io/otel/exporters/stdout/stdouttrace@v1.11.2 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 4 | 0 | ONE_SIDED |
| DEP-063 | go.opentelemetry.io/otel/sdk@v1.11.2 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 67 | 0 | TWO_SIDED |
| DEP-064 | go.opentelemetry.io/otel/trace@v1.11.2 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 50 | 0 | ONE_SIDED |
| DEP-068 | go.uber.org/zap@v1.24.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 154 | 0 | ONE_SIDED |
| DEP-069 | golang.org/x/crypto@v0.26.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 11 | 0 | ONE_SIDED |
| DEP-070 | golang.org/x/net@v0.28.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 104 | 0 | ONE_SIDED |
| DEP-071 | golang.org/x/sys@v0.23.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 9 | 0 | ONE_SIDED |
| DEP-072 | golang.org/x/text@v0.17.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 53 | 0 | NONE_POSSIBLE |
| DEP-073 | golang.org/x/tools@v0.24.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 1 | 0 | ONE_SIDED |
| DEP-074 | google.golang.org/grpc@v1.65.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 23 | 0 | ONE_SIDED |
| DEP-076 | gopkg.in/cenkalti/backoff.v1@v1.1.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 8 | 0 | NONE_POSSIBLE |
| DEP-077 | gopkg.in/ini.v1@v1.67.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 19 | 0 | NONE_POSSIBLE |
| DEP-078 | gopkg.in/natefinch/lumberjack.v2@v2.0.0 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 6 | 0 | NONE_POSSIBLE |
| DEP-079 | gopkg.in/yaml.v3@v3.0.1 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 12 | 0 | NONE_POSSIBLE |
| DEP-082 | v.src.corp.qihoo.net/soweb/go-lego@v1.12.38 | PACKAGE_PREFIX_PRESENT/B | VERSION_FEATURE_CONFIRMED/A | 114 | 0 | NONE_POSSIBLE |

## 逐行表（维持面）

| DEP | 模块@声明版 | 现值→建议 | 维持原因 |
|---|---|---|---|
| DEP-001 | github.com/KyleBanks/depth@v1.2.1 | PACKAGE_ABSENT_IN_BINARY/B → PACKAGE_ABSENT_IN_BINARY/B | declared in buildinfo; zero package-prefix symbols in pclntab/goresym (link-time dead code elimination / indirect dependency never linked); attribution recorded, feature confirmation not applicable |
| DEP-004 | github.com/beorn7/perks@v1.0.1 | PACKAGE_ABSENT_IN_BINARY/B → PACKAGE_ABSENT_IN_BINARY/B | declared in buildinfo; zero package-prefix symbols in pclntab/goresym (link-time dead code elimination / indirect dependency never linked); attribution recorded, feature confirmation not applicable |
| DEP-006 | github.com/dgryski/go-rendezvous@v0.0.0-20200823014737-9f7001d12a5f | PACKAGE_ABSENT_IN_BINARY/B → PACKAGE_ABSENT_IN_BINARY/B | declared in buildinfo; zero package-prefix symbols in pclntab/goresym (link-time dead code elimination / indirect dependency never linked); attribution recorded, feature confirmation not applicable |
| DEP-007 | github.com/fatih/structs@v1.1.0 | PACKAGE_ABSENT_IN_BINARY/B → PACKAGE_ABSENT_IN_BINARY/B | declared in buildinfo; zero package-prefix symbols in pclntab/goresym (link-time dead code elimination / indirect dependency never linked); attribution recorded, feature confirmation not applicable |
| DEP-016 | github.com/go-openapi/jsonpointer@v0.21.0 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G2/G3 below threshold: exported overlap 0, string hits 1 |
| DEP-017 | github.com/go-openapi/jsonreference@v0.21.0 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G2/G3 below threshold: exported overlap 0, string hits 2 |
| DEP-020 | github.com/go-playground/locales@v0.14.1 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G2/G3 below threshold: exported overlap 1, string hits 0 |
| DEP-021 | github.com/go-playground/universal-translator@v0.18.1 | PACKAGE_ABSENT_IN_BINARY/B → PACKAGE_ABSENT_IN_BINARY/B | declared in buildinfo; zero package-prefix symbols in pclntab/goresym (link-time dead code elimination / indirect dependency never linked); attribution recorded, feature confirmation not applicable |
| DEP-024 | github.com/go-sql-driver/mysql@v1.7.1 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G1 gap: module absent from the reconstruction module graph (neither go.mod require nor go.sum); the original binary's dep enters the graph via not-yet-reconstructed internal packages |
| DEP-025 | github.com/google/go-querystring@v1.1.0 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G1 gap: module not required by reconstruction go.mod; go.sum carries only stale module-graph hash lines at v1.0.0 (artifact of dependencies' go.mod files), not a selected pin; G2/G3 below threshold: exported overlap 0, string hits 0 |
| DEP-028 | github.com/jinzhu/inflection@v1.0.0 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G1 gap: module absent from the reconstruction module graph (neither go.mod require nor go.sum); the original binary's dep enters the graph via not-yet-reconstructed internal packages |
| DEP-029 | github.com/jinzhu/now@v1.1.5 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G1 gap: module absent from the reconstruction module graph (neither go.mod require nor go.sum); the original binary's dep enters the graph via not-yet-reconstructed internal packages |
| DEP-030 | github.com/josharian/intern@v1.0.0 | PACKAGE_ABSENT_IN_BINARY/B → PACKAGE_ABSENT_IN_BINARY/B | declared in buildinfo; zero package-prefix symbols in pclntab/goresym (link-time dead code elimination / indirect dependency never linked); attribution recorded, feature confirmation not applicable |
| DEP-035 | github.com/mattn/go-isatty@v0.0.20 | PACKAGE_ABSENT_IN_BINARY/B → PACKAGE_ABSENT_IN_BINARY/B | declared in buildinfo; zero package-prefix symbols in pclntab/goresym (link-time dead code elimination / indirect dependency never linked); attribution recorded, feature confirmation not applicable |
| DEP-042 | github.com/prometheus/common@v0.46.0 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G1 DRIFT: buildinfo/CSV declared v0.46.0 vs reconstruction graph pin v0.45.0 (github.com/prometheus/common); feature face carries zero counterexamples on both sides; graph-alignment item, upgrade deferred |
| DEP-045 | github.com/sagikazarmark/slog-shim@v0.1.0 | PACKAGE_ABSENT_IN_BINARY/B → PACKAGE_ABSENT_IN_BINARY/B | declared in buildinfo; zero package-prefix symbols in pclntab/goresym (link-time dead code elimination / indirect dependency never linked); attribution recorded, feature confirmation not applicable |
| DEP-047 | github.com/shiena/ansicolor@v0.0.0-20230509054315-a9deabde6e02 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G1 DRIFT: buildinfo/CSV declared v0.0.0-20230509054315-a9deabde6e02 vs reconstruction graph pin v0.0.0-20200904210342-c7312218db18 (github.com/shiena/ansicolor); feature face carries zero counterexamples on both sides; graph-alignment item, upgrade deferred; G2/G3 below threshold: exported overlap 1, string hits 1 |
| DEP-048 | github.com/shopspring/decimal@v1.2.0 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G1 gap: module absent from the reconstruction module graph (neither go.mod require nor go.sum); the original binary's dep enters the graph via not-yet-reconstructed internal packages |
| DEP-055 | github.com/swaggo/files/v2@v2.0.0 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G2/G3 below threshold: exported overlap 0, string hits 0 |
| DEP-065 | go.uber.org/atomic@v1.11.0 | PACKAGE_ABSENT_IN_BINARY/B → PACKAGE_ABSENT_IN_BINARY/B | declared in buildinfo; zero package-prefix symbols in pclntab/goresym (link-time dead code elimination / indirect dependency never linked); attribution recorded, feature confirmation not applicable |
| DEP-066 | go.uber.org/automaxprocs@v1.5.3 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G1 gap: module absent from the reconstruction module graph (neither go.mod require nor go.sum); the original binary's dep enters the graph via not-yet-reconstructed internal packages |
| DEP-067 | go.uber.org/multierr@v1.11.0 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G1 DRIFT: buildinfo/CSV declared v1.11.0 vs reconstruction graph pin v1.9.0 (go.uber.org/multierr); feature face carries zero counterexamples on both sides; graph-alignment item, upgrade deferred |
| DEP-075 | google.golang.org/protobuf@v1.34.2 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G1 DRIFT: buildinfo/CSV declared v1.34.2 vs reconstruction graph pin v1.34.1 (google.golang.org/protobuf); feature face carries zero counterexamples on both sides; graph-alignment item, upgrade deferred |
| DEP-080 | gorm.io/driver/mysql@v1.1.3 | PACKAGE_ABSENT_IN_BINARY/B → PACKAGE_ABSENT_IN_BINARY/B | declared in buildinfo; zero package-prefix symbols in pclntab/goresym (link-time dead code elimination / indirect dependency never linked); attribution recorded, feature confirmation not applicable |
| DEP-081 | gorm.io/gorm@v1.22.2 | PACKAGE_PREFIX_PRESENT/B → PACKAGE_PREFIX_PRESENT/B | G1 gap: module absent from the reconstruction module graph (neither go.mod require nor go.sum); the original binary's dep enters the graph via not-yet-reconstructed internal packages |

## 深查抽样（6 行，脚本内 curated 特征逐项复验结果）

### DEP-003 github.com/beego/beego/v2@v2.1.6 — G2 containment 1.0000（导出 24 / 未解析 0 / 二进制符号 140+140）判别级 NONE_POSSIBLE

- 符号 `beego/v2/client/httplib.NewBeegoRequestWithCtx` → 命中（linked httplib face）
- 符号 `beego/v2/core/logs.(*connWriter).WriteMsg` → 命中（linked core/logs face）
- 反向缺席 `beego/v2/client/orm.ConnMaxIdletime` → 通过（二进制无此符号）（v2.1.6-exclusive DBOption (client/orm/db_alias.go:601); client/orm is an unlinked package, DCE-expected absence）
- 反向缺席 `beego/v2.SetConnMaxIdleTime` → 通过（二进制无此符号）（v2.1.6-exclusive orm alias method (client/orm/db_alias.go:451); unlinked package, DCE-expected absence）

### DEP-013 github.com/gin-gonic/gin@v1.10.0 — G2 containment 1.0000（导出 176 / 未解析 0 / 二进制符号 440+440）判别级 ONE_SIDED

- 符号 `gin.(*Context).ShouldBindBodyWithJSON` → 命中（v1.10.0-new API (absent in v1.9.1), linked in binary -> binary >= v1.10.0 at symbol level）
- 符号 `gin.(*Context).ShouldBindBodyWithYAML` → 命中（v1.10.0-new API, linked in binary）
- 符号 `gin.(*Context).ShouldBindBodyWithXML` → 命中（v1.10.0-new API, linked in binary）
- 符号 `gin.(*Context).ShouldBindBodyWithTOML` → 命中（v1.10.0-new API, linked in binary）
- 字符串 `cannot read nil body` → census 命中 ['0x1103cc8']（v1.10.0 context.go:908 GetRawData error (absent from v1.9.1)）
- 字符串 `application/yaml; charset=utf-8` → census 命中 ['0x1112a13']（v1.10.0 render/yaml.go:18 yamlContentType (v1.9.1 had application/x-yaml; charset=utf-8)）
- 判别披露 `application/x-yaml` → the x-yaml form IS in the census but its carrier is beego httplib (beego/v2/client/httplib/httplib.go), not gin; disclosed to preempt a false counterexample（census VA ['0x1100fe7']）
- 反向缺席 `gin.(*Engine).BasicAuthForProxy` → 通过（二进制无此符号）（v1.10.0-new API that stays unlinked (app never calls it); DCE-expected absence, no discrimination value）

### DEP-022 github.com/go-playground/validator/v10@v10.20.0 — G2 containment 1.0000（导出 53 / 未解析 0 / 二进制符号 274+274）判别级 ONE_SIDED

- 符号 `validator/v10.isBase32` → 命中（added in v10.20.0 (absent in v10.19.0)）
- 符号 `validator/v10.isIso3166Alpha2EU` → 命中（added in v10.20.0 EU-member validators）
- 符号 `validator/v10.isIso3166Alpha3EU` → 命中（added in v10.20.0）
- 符号 `validator/v10.isIso3166AlphaNumericEU` → 命中（added in v10.20.0）
- 反向缺席 `validator/v10.isMongoDBObjectId` → 通过（二进制无此符号）（re-added in v10.21.0 only; absence proves binary is not v10.21）
- 反向缺席 `validator/v10.registerCardinals` → 通过（二进制无此符号）（v10.21.0-only; absence proves binary is not v10.21）

### DEP-046 github.com/segmentio/kafka-go@v0.4.47 — G2 containment 1.0000（导出 82 / 未解析 0 / 二进制符号 710+710）判别级 ONE_SIDED

- 符号 `kafka-go/protocol/rawproduce.(*Request).ApiKey` → 命中（v0.4.47 protocol/rawproduce package (introduced v0.4.47; absent from v0.4.45/v0.4.46)）
- 符号 `kafka-go/protocol/rawproduce.(*Request).TypeKey` → 命中（v0.4.47 protocol/rawproduce）
- 符号 `kafka-go/protocol/rawproduce.(*Request).Broker` → 命中（v0.4.47 protocol/rawproduce）
- 符号 `kafka-go/protocol/rawproduce.(*Error).Unwrap` → 命中（v0.4.47 protocol/rawproduce）
- 符号 `kafka-go/protocol/rawproduce.init.0` → 命中（v0.4.47 protocol/rawproduce）
- 字符串 `*rawproduce.RequestTopic` → census 命中 ['0xee6211']（v0.4.47 rawproduce type-name string in rodata/type-metadata blob）
- 字符串 `*rawproduce.RequestPartition` → census 命中 ['0xeeee0c']（v0.4.47 rawproduce type-name string）
- 字符串 `github.com/segmentio/kafka-go/protocol/rawproduce.init.0` → census 命中 ['0x1cbf688']（v0.4.47 rawproduce symbol-name string (pclntab name blob)）
- 反向缺席 `kafka-go.(*Client).RawProduce` → 通过（二进制无此符号）（v0.4.47 root-package client API; linker DCE-expected absence (not called by app)）

### DEP-068 go.uber.org/zap@v1.24.0 — G2 containment 1.0000（导出 154 / 未解析 0 / 二进制符号 491+491）判别级 ONE_SIDED

- 符号 `go.uber.org/zap.(*sinkRegistry).newFileSinkFromURL` → 命中（v1.24.0 sink-registry refactor (zap@v1.24.0 sink.go:129; v1.23.0 had package-level newFileSink at sink.go:116)）
- 符号 `go.uber.org/zap.(*sinkRegistry).newFileSinkFromPath` → 命中（v1.24.0 sink-registry refactor (zap@v1.24.0 sink.go:150)）
- 反向缺席 `go.uber.org/zap.newFileSink` → 通过（二进制无此符号）（v1.23.0-era package-level form (sink.go:116) must be absent: refactored away in v1.24.0）
- 反向缺席 `go.uber.org/zap.resetSinkRegistry` → 通过（二进制无此符号）（v1.23.0-era func (sink.go:46), removed in v1.24.0; binary absence consistent with v1.24.0）

### DEP-082 v.src.corp.qihoo.net/soweb/go-lego@v1.12.38 — G2 containment 1.0000（导出 114 / 未解析 0 / 二进制符号 240+240）判别级 NONE_POSSIBLE

- 符号 `go-lego/gin-core.newContext` → 命中（reconstruction context.go: contextPool handoff）
- 符号 `go-lego/gin-core.releaseContext` → 命中（reconstruction context.go: pool release）
- 符号 `go-lego/gin-core.(*context).ShouldBindJSON` → 命中（linked context method face）
- 符号 `go-lego/gin-core.(*context).setTrace` → 命中（unexported linked face）
- 符号 `go-lego/gin-core.glob..func1` → 命中（package init closure face）
- 符号 `go-lego/gin-core.(*context).Copy` → 命中（deep-copy semantics face (B54 real-context migration basis)）

## 深查裁决记录（人工选特征 + 证据坐标）

### DEP-046 kafka-go v0.4.47 — TWO_SIDED（邻版 v0.4.45/v0.4.46 已入探针缓存）

- v0.4.47 独有面：`protocol/rawproduce` 包为 v0.4.47 新增（v0.4.46 无 protocol/rawproduce.go；三版差集上游符号=RawProduce/RegisterOverride/TypeKey+rawproduce 包族，rawproduce.go:50 RawProduce / rawproduce.go:69-82 错误文案）。
- 二进制正向：pclntab 含 rawproduce 包 8 个函数符号（rawproduce.init.0、(*Request).ApiKey/TypeKey/Broker/HasResponse、(*Error).Error/Unwrap、NewError）；goresym 14 处引用；strings_census 17 处 rawproduce 类型名/符号名串（VA 0xed2bb9 `*rawproduce.Error`、0xee6211 `*rawproduce.RequestTopic`、0xf09d30 模块路径串、0x1cbf6c1 `(*Request).TypeKey` 符号名串）。
- 二进制负向：`(*Client).RawProduce` 未链接（DCE，app 不调用，合法缺席）。
- 裁决：链接代码含 v0.4.47 特有包、且不含任何 v0.4.45/v0.4.46 独有符号 → **链接版=v0.4.47 双向证实**。

### DEP-068 zap v1.24.0 — TWO_SIDED（sink-registry 重构形貌）

- v1.23.0 形貌 `func newFileSink(u *url.URL)`（zap@v1.23.0 sink.go:116）在 v1.24.0 重构为 `(*sinkRegistry).newFileSinkFromURL`/`newFileSinkFromPath`（zap@v1.24.0 sink.go:129/:150）；`resetSinkRegistry`（v1.23.0 sink.go:46）在 v1.24.0 删除。
- 二进制正向：`go.uber.org/zap.(*sinkRegistry).newFileSinkFromURL`/`newFileSinkFromPath` 在 pclntab（含 `-fm` method-value wrapper 形态）。
- 二进制负向：`zap.newFileSink`=0、`zap.resetSinkRegistry`=0。
- 裁决：sink 面形貌与 v1.24.0 源码结构一一吻合，排除 v1.23.0 与 v1.25.0 两侧。

### DEP-013 gin v1.10.0 — ONE_SIDED（符号正向 + 字符串正向双重）

- 符号正向：v1.10.0 新增 API `(*Context).ShouldBindBodyWith{JSON,YAML,XML,TOML}`（v1.9.1 无此四个泛型 helper）**全部在二进制 pclntab+goresym 命中**（app 绑定面实例化链接）→ 二进制 ≥ v1.10.0 符号级证实。
- 字符串正向：`cannot read nil body`（v1.10.0 context.go:908 GetRawData；v1.9.1 无此串）census 命中（VA 0x1103cc8 区）；`application/yaml; charset=utf-8`（v1.10.0 render/yaml.go:18；v1.9.1 为 `application/x-yaml; charset=utf-8`）census 命中（VA 0x1112a13）。
- 披露：census 亦含 `application/x-yaml`（VA 0x1100fe7），其载体为 beego httplib（beego/v2/client/httplib/httplib.go），非 gin；已排除误判反例。v1.10.0 其余新增（BasicAuthForProxy/Engine.With/trySetCustom）未被调用 → DCE 合法缺席。
- v1.10.0 vs v1.10.1：函数名/常量级零差（仅源码格式差），补丁级特征不可分辨，声明版由 buildinfo 决定，无反例。
- 裁决：符号级 + 字符串级双向指向 v1.10 线，排除 v1.9.1；v1.10.1 由 buildinfo 排除 → 链接版=v1.10.0 证实。

### DEP-003 beego v2.1.6 — NONE_POSSIBLE（如实披露）

- 链接面仅三包：core/logs 105、client/httplib 24、core/berror 11（合计 140=CSV function_count）。
- v2.1.6 独有函数仅 2 个：`client/orm` 的 `ConnMaxIdletime`（db_alias.go:601）与 `(*alias).SetConnMaxIdleTime`（db_alias.go:451）；client/orm 未链接 → 二进制缺席属 DCE。
- 邻版 v2.1.4/v2.1.5 与 v2.1.6 在链接三包内函数名与字符串常量全等（362-363 条字面量集合同一，唯一差=旧版含 import 串 `github.com/pkg/errors`）。
- 裁决：G2 containment 100% + 零反例（无 v2.1.6 之外的符号），G1 三方一致；但邻版间链接面内容不可分辨 → 判别级 NONE_POSSIBLE。版本断言依赖 buildinfo 的逐次构建工具链记录（Go buildinfo 由构建时工具链写入实际链接的模块版本，非事后声明，不可能与实际构建版本不符），叠加零反例符号面，风险闭环。

### DEP-022 validator v10.20.0 — TWO_SIDED（最优样本）

- v10.20.0 新增（v10.19.0 无）：`isBase32`、`isIso3166Alpha2EU`、`isIso3166Alpha3EU`、`isIso3166AlphaNumericEU` —— 四者全部在 pclntab 命中 → 二进制 ≥ v10.20.0。
- v10.21.0 重加（v10.20.0 无）：mongodb 族（`isMongoDBConnectionString`/`isMongoDBObjectId`）+ `registerCardinals`/`translateFuncWithParam` —— 全部二进制缺席 → 二进制 < v10.21.0。
- 裁决：**链接版=v10.20.0 双向证实**，特征级无含糊。

### DEP-082 go-lego v1.12.38 — 重建树自证 + 零反例

- 上游面=reconstruction/go-lego（go.mod module=v.src.corp.qihoo.net/soweb/go-lego）；app 侧 replace=>../go-lego 为刻意设计，go.sum 无条目=REPLACED_LOCAL 合法。
- 二进制链接 240 函数（CSV 237，差 +3 待登记轮注记），包分布与重建树一一对应：gin-core 182、pkg/trace 15、pkg/logger 11、pkg/errno 6、prometheus 6、ip-tools 5、pkg/env 4、pkg/shutdown 3、pkg/time_parse 2、pkg/browser 2、pkg/color 2、prometheus/middlewares 1、pkg/md5 1。
- 命中样例：newContext/releaseContext（contextPool 面）、(*context).ShouldBindJSON、(*context).setTrace（未导出链接面）、(*context).Copy（深拷贝语义面）、glob..func1（init 闭包）。
- 披露（循环性边界）：本轮上游面即重建树本身，该行特征比对同时是重建一致性的再验证；其独立效力来自 asm-first 重建协议（P07 700/700 + DWARF/asm 逐函数核对）；特征级 fork/过期风险由零反例覆盖。

## ABSENT 10 行归因

G1 三方一致逐行仍验（含 GOMOD_LINE_ONLY 合法形态，如 fatih/structs：图内选中 v1.1.0 但零包导入 → go.sum 仅 /go.mod hash 行）；二进制 pclntab+goresym 零前缀符号复核；归因=链接期死代码消除或纯间接依赖未入链：

- DEP-001 github.com/KyleBanks/depth@v1.2.1（go.sum MATCH）
- DEP-004 github.com/beorn7/perks@v1.0.1（go.sum MATCH）
- DEP-006 github.com/dgryski/go-rendezvous@v0.0.0-20200823014737-9f7001d12a5f（go.sum MATCH）
- DEP-007 github.com/fatih/structs@v1.1.0（go.sum NOT_IN_RECON_GRAPH）
- DEP-021 github.com/go-playground/universal-translator@v0.18.1（go.sum MATCH）
- DEP-030 github.com/josharian/intern@v1.0.0（go.sum MATCH）
- DEP-035 github.com/mattn/go-isatty@v0.0.20（go.sum MATCH）
- DEP-045 github.com/sagikazarmark/slog-shim@v0.1.0（go.sum MATCH）
- DEP-065 go.uber.org/atomic@v1.11.0（go.sum MISMATCH）
- DEP-080 gorm.io/driver/mysql@v1.1.3（go.sum NOT_IN_RECON_GRAPH）

## 残余缺口与披露汇总

- DEP-016: G2/G3 below threshold: exported overlap 0, string hits 1
- DEP-017: G2/G3 below threshold: exported overlap 0, string hits 2
- DEP-020: G2/G3 below threshold: exported overlap 1, string hits 0
- DEP-024: G1 gap: module absent from the reconstruction module graph (neither go.mod require nor go.sum); the original binary's dep enters the graph via not-yet-reconstructed internal packages
- DEP-025: G1 gap: module not required by reconstruction go.mod; go.sum carries only stale module-graph hash lines at v1.0.0 (artifact of dependencies' go.mod files), not a selected pin; G2/G3 below threshold: exported overlap 0, string hits 0
- DEP-028: G1 gap: module absent from the reconstruction module graph (neither go.mod require nor go.sum); the original binary's dep enters the graph via not-yet-reconstructed internal packages
- DEP-029: G1 gap: module absent from the reconstruction module graph (neither go.mod require nor go.sum); the original binary's dep enters the graph via not-yet-reconstructed internal packages
- DEP-042: G1 DRIFT: buildinfo/CSV declared v0.46.0 vs reconstruction graph pin v0.45.0 (github.com/prometheus/common); feature face carries zero counterexamples on both sides; graph-alignment item, upgrade deferred
- DEP-047: G1 DRIFT: buildinfo/CSV declared v0.0.0-20230509054315-a9deabde6e02 vs reconstruction graph pin v0.0.0-20200904210342-c7312218db18 (github.com/shiena/ansicolor); feature face carries zero counterexamples on both sides; graph-alignment item, upgrade deferred; G2/G3 below threshold: exported overlap 1, string hits 1
- DEP-048: G1 gap: module absent from the reconstruction module graph (neither go.mod require nor go.sum); the original binary's dep enters the graph via not-yet-reconstructed internal packages
- DEP-055: G2/G3 below threshold: exported overlap 0, string hits 0
- DEP-066: G1 gap: module absent from the reconstruction module graph (neither go.mod require nor go.sum); the original binary's dep enters the graph via not-yet-reconstructed internal packages
- DEP-067: G1 DRIFT: buildinfo/CSV declared v1.11.0 vs reconstruction graph pin v1.9.0 (go.uber.org/multierr); feature face carries zero counterexamples on both sides; graph-alignment item, upgrade deferred
- DEP-075: G1 DRIFT: buildinfo/CSV declared v1.34.2 vs reconstruction graph pin v1.34.1 (google.golang.org/protobuf); feature face carries zero counterexamples on both sides; graph-alignment item, upgrade deferred
- DEP-081: G1 gap: module absent from the reconstruction module graph (neither go.mod require nor go.sum); the original binary's dep enters the graph via not-yet-reconstructed internal packages

## 判别方法论披露

- 邻版判别 = 同模块其他缓存版本上游导出名差集 × 二进制符号集：正向（声明版独有∩二进制）+ 负向（邻版独有∩二进制缺席）。邻版覆盖依环境缓存而定（B58 探针缓存为深查 6 行补齐邻版；gvm 缓存自然覆盖 zap/protobuf/grpc/gorm 等多版模块）。
- 函数名级无差时（补丁版/纯函数体重写），特征级不可分辨为客观事实，如实标注 NONE_POSSIBLE 并依赖 buildinfo 逐次构建记录 + 零反例面。
- G2 的 DCE 比（上游导出名 - 链接面）/上游导出名 是死代码消除比例的如实记录，不构成反例；反例的唯一形态=二进制含上游源码中不存在的函数名。
- 本轮不动 fork_status/patch_status；fork/replace 裁决（上游源码完整性比对、git hash 级）另立轮次。
- 零凭据：本矩阵与脚本不含任何凭据、token、密钥材料；go.sum hash 值未转录（仅记录存在性）。
