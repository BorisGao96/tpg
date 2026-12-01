// Reconstruction of app/configs (MOD-001, P06-B14).
// Functions reconstructed (R06_IMPLEMENTED):
//   - FUNC-0x8c0920 init            → package-level var config = new(Config) (decl configs.go:14)
//   - FUNC-0x8c0640 Init            → configs.go:212
//   - FUNC-0x8c08c0 Init.func1      → configs.go:233 (closure literal inside Init; static funcval 0x19bf308, no capture)
//   - FUNC-0x8c0860 checkConfigValidation → configs.go:241
// Evidence: analysis/function_reports/FUNC-0x8c0640/analysis.md (E2/E5), FUNC-0x8c0860 (E2/E5),
// FUNC-0x8c08c0 (E2/E5), FUNC-0x8c0920 (E2/E3/E5).
// Type layout: configs.Config 608B / configs.ConfigExtCnfFile 512B(44 fields) 恢复自
// DWARF (Config @0x10189a, ConfigExtCnfFile @0x16b93f) + 运行时类型元数据 ELF 直读
// (StructField name/tag @reflect 元数据；字段偏移逐一核对 == DWARF data_member_location)。
// R-state: R06

package configs

import (
	"context"
	"encoding/json" // ConfigExtCnfFile.Tools = json.RawMessage
	"flag"
	"os"
	"time"

	"github.com/fsnotify/fsnotify"           // DEP-008 v1.7.0
	"github.com/go-playground/validator/v10" // DEP-022 v10.20.0
	"github.com/spf13/viper"                 // DEP-053 v1.18.2
)

// configs.go:14 — FUNC-0x8c0920: init 唯一动作是 config = runtime.newobject(*configs.Config)
// 并经写屏障写入全局 0x2261700；DB references 中该全局唯一 WRITE 边即此处（单写者实证）。
var config = new(Config) // app/configs.config @0x2261700（symtab 28765）
// 跨包消费方（cache.New / config.GetCnf）经受控访问器 GetConfig() 表达（B21 统一惯例，见下方 TODO）。

// configs.Config — 608B；9 个顶层字段偏移/标签自 DWARF @0x10189a + 运行时元数据双重恢复。
// 嵌套匿名结构（MySQL/JWT/ApiConfig/ConfigExt/Redis 包装）保持匿名以还原编译器类型去重形态；
// 具名子类型 RedisConfig/PrometheusConfig/SentryConfig/TransConfig/ReverseConfig/ReverseRouter 与 DWARF 一致。
type Config struct {
	MySQL struct { // offset 0, size 152, mapstructure:"mysql"
		Read struct { // offset 0, size 64
			Addr string `mapstructure:"addr"`
			User string `mapstructure:"user"`
			Pass string `mapstructure:"pass"`
			Name string `mapstructure:"name"`
		} `mapstructure:"read"`
		Write struct { // offset 64, size 64
			Addr string `mapstructure:"addr"`
			User string `mapstructure:"user"`
			Pass string `mapstructure:"pass"`
			Name string `mapstructure:"name"`
		} `mapstructure:"write"`
		Base struct { // offset 128, size 24
			MaxOpenConn     int           `mapstructure:"maxOpenConn"`
			MaxIdleConn     int           `mapstructure:"maxIdleConn"`
			ConnMaxLifeTime time.Duration `mapstructure:"connMaxLifeTime"`
		} `mapstructure:"base"`
	} `mapstructure:"mysql"`
	Redis struct { // offset 152, size 160, mapstructure:"redis"
		Read  RedisConfig `mapstructure:"read"`
		Write RedisConfig `mapstructure:"write"`
	} `mapstructure:"redis"`
	JWT struct { // offset 312, size 24, mapstructure:"jwt"
		Secret         string        `mapstructure:"secret"`
		ExpireDuration time.Duration `mapstructure:"expireDuration"`
	} `mapstructure:"jwt"`
	Prometheus PrometheusConfig `mapstructure:"prometheus"` // offset 336, size 88
	Sentry     SentryConfig     `mapstructure:"sentry"`     // offset 424, size 16
	ApiConfig  struct {         // offset 440, size 32, mapstructure:"api_config"
		RobotApi     string `mapstructure:"robot_api"`
		IpAddressApi string `mapstructure:"ip_address_api"`
	} `mapstructure:"api_config"`
	Trans     TransConfig `mapstructure:"trans"` // offset 472, size 80
	ConfigExt struct {    // offset 552, size 32, mapstructure:"config_ext"
		CnfFile    string `mapstructure:"cnf_file"`     // offset 552 — ext 配置文件路径（GetCnf/FUNC-0xd17160 消费）
		ImgCnfFile string `mapstructure:"img_cnf_file"` // offset 568
	} `mapstructure:"config_ext"`
	ReversProxy []ReverseConfig `mapstructure:"reverse_proxy"` // offset 584
}

// RedisConfig — 80B（DWARF @0xe3cc7）。Addr 的 validate:"required" 是全二进制唯一
// validate 规则载体（ELF 字节扫描恰 1 处 @0xf05014，B14 P1-1 反相勘误终判）；
// validator/v10 嵌套下潜命中 Config.Redis.{Read,Write} → read/write addr 任一为空即 Init 第三闸 gopanic。
type RedisConfig struct {
	Addr         string `mapstructure:"addr" validate:"required"` // offset 0
	Pass         string `mapstructure:"pass"`                     // offset 16
	Db           int    `mapstructure:"db"`                       // offset 32
	MaxRetries   int    `mapstructure:"maxRetries"`               // offset 40
	PoolSize     int    `mapstructure:"poolSize"`                 // offset 48
	MinIdleConns int    `mapstructure:"minIdleConns"`             // offset 56
	DialTimeout  int64  `mapstructure:"DialTimeout"`              // offset 64（运行时标签首字母大写为二进制直读原样）
	ReadTimeout  int64  `mapstructure:"ReadTimeout"`              // offset 72
}

// PrometheusConfig — 88B（DWARF @0x101961）。
type PrometheusConfig struct {
	Appname     string    `mapstructure:"appname"`      // offset 0
	WatchPath   []string  `mapstructure:"watch_path"`   // offset 16
	Buckets     []float64 `mapstructure:"buckets"`      // offset 40
	MetricsPath string    `mapstructure:"metrics_path"` // offset 64
	MetricsPort int       `mapstructure:"metrics_port"` // offset 80
}

// SentryConfig — 16B（DWARF @0x101a01）。
type SentryConfig struct {
	Dsn string `mapstructure:"dsn"` // offset 0
}

// TransConfig — 80B（DWARF @0xe4114；含 SignKey，5×string）。
type TransConfig struct {
	Api          string `mapstructure:"api"`           // offset 0
	BusinessCode string `mapstructure:"business_code"` // offset 16
	MerchantId   string `mapstructure:"merchant_id"`   // offset 32
	UseAccount   string `mapstructure:"use_account"`   // offset 48
	SignKey      string `mapstructure:"sign_key"`      // offset 64
}

// ReverseConfig — 64B/项（DWARF @0x101a9e）。
type ReverseConfig struct {
	Name     string            `mapstructure:"name"`     // offset 0
	Endpoint string            `mapstructure:"endpoint"` // offset 16
	Hosts    map[string]string `mapstructure:"hosts"`    // offset 32
	Maps     []ReverseRouter   `mapstructure:"maps"`     // offset 40
}

// ReverseRouter — 56B（运行时 @0x103d160）。
type ReverseRouter struct {
	Charge  bool   `mapstructure:"charge"`   // offset 0
	Method  string `mapstructure:"method"`   // offset 8
	InPath  string `mapstructure:"in_path"`  // offset 24
	OutPath string `mapstructure:"out_path"` // offset 40
}

// ConfigExtCnfFile — 512B/44 字段（DWARF @0x16b93f；运行时 StructField 逐项核对一致）。
// 由 app/internal/pkg/config.GetCnf（FUNC-0xd17160）经 os.ReadFile+json.Unmarshal 装载，
// JSON 键为 snake_case json 标签（运行时元数据直读，tpg_common_service.json 32/32 键吻合）。
type ConfigExtCnfFile struct {
	ModelPercentCall              map[string][]PercentCfg                        `json:"model_percent_call"`                // offset 0
	ModelUsageAdr                 string                                         `json:"model_usage_adr"`                   // offset 8
	OpenaiResource                map[string][]OpenaiResourceCfg                 `json:"openai_resource"`                   // offset 24
	VectorEnableApikey            []string                                       `json:"vector_enable_apikey"`              // offset 32
	VectorConfig                  map[string]VectorCfg                           `json:"vector_config"`                     // offset 56
	TpmSwitchLevel                map[string]float64                             `json:"tpm_switch_level"`                  // offset 64
	ModelFallbackLevel            map[string]float64                             `json:"model_fallback_level"`              // offset 72
	VipUserLevel                  map[string]int                                 `json:"vip_user_level"`                    // offset 80
	ModelAlias                    map[string]string                              `json:"model_alias"`                       // offset 88
	SensitiveRandomReply          []string                                       `json:"sensitive_random_reply"`            // offset 96
	JianguanApikey                map[string]string                              `json:"jianguan_apikey"`                   // offset 120
	PingceApikey                  map[string]string                              `json:"pingce_apikey"`                     // offset 128
	SafeReviewApikey              map[string]string                              `json:"safe_review_apikey"`                // offset 136
	ModelUseProxy                 map[string]bool                                `json:"model_use_proxy"`                   // offset 144
	OpenaiModelConfig             map[string]map[string]int                      `json:"openai_model_config"`               // offset 152
	ModelProxyAdr                 string                                         `json:"model_proxy_adr"`                   // offset 160
	ModuleSkipConfig              map[string]bool                                `json:"module_skip_config"`                // offset 176
	ModelDispatch                 map[string][]string                            `json:"model_dispatch"`                    // offset 184
	TimeoutConfig                 map[string]int                                 `json:"timeout_config"`                    // offset 192
	ModelProxyAdrIdc              map[string]string                              `json:"model_proxy_adr_idc"`               // offset 200
	ModelDispatchDisable          []string                                       `json:"model_dispatch_disable"`            // offset 208
	QidModelLevel                 map[string]map[string]int                      `json:"qid_model_level"`                   // offset 232
	PerfLevel                     int                                            `json:"perf_level"`                        // offset 240
	ConstCfg                      map[string]int                                 `json:"const_cfg"`                         // offset 248
	UseDefaultParam               map[string][]string                            `json:"use_default_param"`                 // offset 256
	DependencyAdrIdc              map[string]map[string]string                   `json:"dependency_adr_idc"`                // offset 264
	KeyInfo                       string                                         `json:"key_info"`                          // offset 272
	ModelConfig                   string                                         `json:"model_config"`                      // offset 288
	IsQuantization                bool                                           `json:"is_quantization"`                   // offset 304
	Tools                         json.RawMessage                                `json:"tools"`                             // offset 312（无 omitempty，运行时直读）
	RetrievalPromptTpl            string                                         `json:"retrieval_prompt_tpl"`              // offset 336
	UniSensitiveAbility           map[string][]string                            `json:"uni_sensitive_ability"`             // offset 352
	UniSensitiveImageAbilityStage map[string]map[string]UniSensitiveAbilityStage `json:"uni_sensitive_image_ability_stage"` // offset 360
	BehaviorAuditAbility          []string                                       `json:"behavior_audit_ability"`            // offset 368
	SafeStrategy                  map[string]string                              `json:"safe_strategy"`                     // offset 392
	SafeReplyMode                 string                                         `json:"safe_reply_mode"`                   // offset 400
	SaasApikey                    string                                         `json:"saas_apikey"`                       // offset 416
	UseSaasSafetyReplyModel       bool                                           `json:"use_saas_safety_reply_model"`       // offset 432
	UseAscendSafetyReplyModel     bool                                           `json:"use_ascend_safety_reply_model"`     // offset 433
	SafetyDefaultApp              string                                         `json:"safety_default_app"`                // offset 440
	SafetyDefaultLocation         string                                         `json:"safety_default_location"`           // offset 456
	LicenseApi                    string                                         `json:"license_api"`                       // offset 472
	SafetyModelPromptPrefix       map[string]string                              `json:"safety_model_prompt_prefix"`        // offset 488
	AdminApi                      string                                         `json:"admin_api"`                         // offset 496
}

// PercentCfg — 48B（DWARF @0xe4382；运行时 @0x103d2e0）。
type PercentCfg struct {
	Key   string `json:"key"`   // offset 0
	Start int    `json:"start"` // offset 16
	End   int    `json:"end"`   // offset 24
	Path  string `json:"path"`  // offset 32
}

// OpenaiResourceCfg — 112B（DWARF @0x16beb6；运行时 @0x107cfa0）。
type OpenaiResourceCfg struct {
	Channel        string   `json:"channel"`         // offset 0
	ApiBase        string   `json:"api_base"`        // offset 16
	ApiKey         []string `json:"api_key"`         // offset 32
	Quota          int      `json:"quota"`           // offset 56
	ContentFilter  string   `json:"content_filter"`  // offset 64
	Tpm            int      `json:"tpm"`             // offset 80
	Rpm            int      `json:"rpm"`             // offset 88
	OrganizationId string   `json:"organization_id"` // offset 96
}

// VectorCfg — 48B（DWARF @0x16bfb4；运行时 @0x1007ae0）。
type VectorCfg struct {
	Enable bool             `json:"enable"` // offset 0
	Type   string           `json:"type"`   // offset 8
	Skills []VectorCfgSkill `json:"skills"` // offset 24
}

// VectorCfgSkill — 96B（DWARF @0x16c068；运行时 @0x1065520）。
type VectorCfgSkill struct {
	Source        string   `json:"source"`         // offset 0
	Enable        bool     `json:"enable"`         // offset 16
	Score         float64  `json:"score"`          // offset 24
	IncludeApikey []string `json:"include_apikey"` // offset 32
	ExcludeApikey []string `json:"exclude_apikey"` // offset 56
	PromptId      string   `json:"prompt_id"`      // offset 80
}

// UniSensitiveAbilityStage — 24B（DWARF @0x16c1aa；运行时 @0xfbf3a0）。
type UniSensitiveAbilityStage struct {
	AbilityList []string `json:"ability_list"` // offset 0
}

// GetConfig 返回包级配置指针。
// TODO_RECONSTRUCTION(function_id=N/A（编译器内联访问器，ELF 无独立符号）, issue_id=N/A,
// 原因=cache.New/config.GetCnf 等跨包消费方对未导出全局 configs.config(0x2261700) 的 DATA 读在源码层
// 需经导出访问器表达（编译后内联为等价直读），预期替换条件=P08/P09 若给出原访问器符号名则更名,
// 可能影响=仅函数名，不改语义；当前名 GetConfig 为受控重建命名)
func GetConfig() *Config { return config }

// Reconstruction of FUNC-0x8c0640 (P06-B14) — evidence: analysis.md (E2/E5); R-state: R06
// configs.go:212；唯一直接调用方 main.main @0xea972c；三处 panic 位点 0x8c0813/0x8c0820/0x8c0829。
func Init() {
	configfile := flag.String("configfile", "/var/cmconfig/configs.toml", "the configurations of app, default: /etc/app/config.toml") // 0x8c0680
	configtype := flag.String("configtype", "toml", "the configurations type of app, eg: toml, yaml, json, default: toml")            // 0x8c06ba
	flag.Parse()                                                                                                                      // B14 观察 panicSliceB @0x8c0835 系 flag.Parse 内部 os.Args[1:] 边界（stdlib Parse 无参签名，调用方形态按 stdlib 复原）
	if *configfile != "" {                                                                                                            // SetConfigFile 内联存 v.configFile(v+0x60) @0x8c0707-0x8c073c
		viper.SetConfigFile(*configfile)
	}
	if *configtype != "" { // SetConfigType 内联存 v.configType(v+0x70) @0x8c0740-0x8c0775
		viper.SetConfigType(*configtype)
	}
	if err := viper.ReadInConfig(); err != nil { // 0x8c0780
		panic(err) // 0x8c0829
	}
	if err := viper.Unmarshal(config); err != nil { // 0x8c07b1；实参 iface{*configs.Config @0xf0caa0, config}
		panic(err) // 0x8c0820
	}
	if err := checkConfigValidation(); err != nil { // 0x8c07c0
		panic(err) // 0x8c0813
	}
	viper.WatchConfig() // 0x8c07d2
	// Init.func1（FUNC-0x8c08c0，configs.go:233）：静态 funcval 0x19bf308 内联存 v.onConfigChange(v+0x188)；
	// 热重载只做 Unmarshal+panic，不重跑 checkConfigValidation（校验闸仅启动路径，不对称性保持）。
	viper.OnConfigChange(func(e fsnotify.Event) {
		if err := viper.Unmarshal(config); err != nil {
			panic(err) // 0x8c0900 gopanic
		}
	})
}

// Reconstruction of FUNC-0x8c0860 (P06-B14) — evidence: analysis.md (E2/E5); R-state: R06
// configs.go:241；唯一调用方 Init @0x8c07c0。
// 语义：validator/v10 v10.20.0 默认嵌套下潜 → 命中 RedisConfig.Addr `validate:"required"`
// （全 ELF 恰 1 处 validate 标签 @0xf05014）；redis read/write addr 任一为空即返回 ValidationError。
func checkConfigValidation() error {
	validate := validator.New()                             // 0x8c0875 validator/v10.New
	return validate.StructCtx(context.Background(), config) // 0x8c0896；context.Background() 编译为静态 itab+zerobase
}
