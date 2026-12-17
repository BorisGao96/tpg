// B42 harness 增补：gin_core.Context 测试替身四方法 no-op（ShouldBindJSON/Mid/
// AbortWithStatusJSON/JSON——签名与真接口一致，替身嵌入接口后仍由此覆写承接）。
// 四方法在本包被测生产路径无消费，落 no-op 不伪造行为。
package datasets_repo

func (c mockCtx) ShouldBindJSON(obj any) error          { return nil }
func (c mockCtx) Mid() string                           { return "" }
func (c mockCtx) AbortWithStatusJSON(code int, obj any) {}
func (c mockCtx) JSON(code int, obj any)                {}
