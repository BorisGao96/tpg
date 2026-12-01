// Reconstruction of app/internal/pkg/config (MOD-004, P06-B18).
// Function reconstructed (R06_IMPLEMENTED):
//   - FUNC-0xd17160 GetCnf → config.go:27（58 条 DETERMINED 入边，19 包跨包 ext 配置装载器）
// Evidence: analysis/function_reports/FUNC-0xd17160/analysis.md (E2/E5)；
// ConfigExtCnfFile 512B/44 字段与错误路径字符串（20B/30B）均 ELF 直读核对。
// R-state: R06

package config

import (
	"encoding/json"
	"os"

	"app/configs"

	"github.com/pkg/errors" // DEP-039 v0.9.1
	"go.uber.org/zap"       // DEP-068 v1.24.0
)

// Reconstruction of FUNC-0xd17160 (P06-B18) — evidence: analysis.md (E2/E5); R-state: R06
// config.go:27。每次调用重新 ReadFile+Unmarshal，无缓存全局（58 调用点逐次读盘，直接证据）。
// 返回值三出口均 duffcopy 512B *cnf（newobject 分配即清零，错误路径从未被写入 → 零值）。
// B18-R1 勘误后形态：cnf := new(ConfigExtCnfFile) 指针语义。
func GetCnf() (configs.ConfigExtCnfFile, error) {
	cnf := new(configs.ConfigExtCnfFile)          // 0xd17198 类型描述符 @0x10ccee0 → 0xd171a0 runtime.newobject
	c := *configs.GetConfig()                     // 0xd171aa 载入 configs.config @0x2261700 + 0xd171ca duffcopy 608B 整结构
	data, err := os.ReadFile(c.ConfigExt.CnfFile) // 0xd171d3 offset 552 CnfFile；0xd171e6 os.ReadFile
	if err != nil {                               // 0xd171eb TEST RDI,RDI
		zap.S().Error("err:", err)                                    // 0xd17200/0xd17260（"err:" 静态头 @0x1af3d80）
		return *cnf, errors.New("read config file err" + err.Error()) // concatstring2 前缀 20B @0x1103c78 + pkg/errors.New 内联（callers+fundamental）
	}
	if err := json.Unmarshal(data, cnf); err != nil { // 0xd17326 iface{*ConfigExtCnfFile @0xf0cc20, cnf}
		zap.S().Error("err:", err)                                              // 0xd17353/0xd173ae
		return *cnf, errors.New("read config file unmarshal err" + err.Error()) // 前缀 30B @0x111146f
	}
	return *cnf, nil // 0xd1746a-0xd1748a duffcopy 512B → ~r0；XOR EAX/EAX → nil
}
