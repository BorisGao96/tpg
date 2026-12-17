// B42 harness 增补：gin_core.Context 测试替身四方法 no-op（ShouldBindJSON/Mid/
// AbortWithStatusJSON/JSON——签名与真接口一致，替身嵌入接口后仍由此覆写承接）。
// 四方法在本包被测生产路径无消费，落 no-op 不伪造行为。
package so_model_tokenize_repo

func (c *fakeCtx) ShouldBindJSON(obj any) error          { return nil }
func (c *fakeCtx) Mid() string                           { return "" }
func (c *fakeCtx) AbortWithStatusJSON(code int, obj any) {}
func (c *fakeCtx) JSON(code int, obj any)                {}
