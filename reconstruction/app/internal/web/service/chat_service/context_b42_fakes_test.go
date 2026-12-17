// B42 harness 增补：gin_core.Context 测试替身四方法 no-op（ShouldBindJSON/Mid/
// AbortWithStatusJSON/JSON——签名与真接口一致，替身嵌入接口后仍由此覆写承接）。
// 四方法在本包被测生产路径无消费，落 no-op 不伪造行为。
package chat_service

func (c *paramStubContext) ShouldBindJSON(obj any) error          { return nil }
func (c *paramStubContext) Mid() string                           { return "" }
func (c *paramStubContext) AbortWithStatusJSON(code int, obj any) {}
func (c *paramStubContext) JSON(code int, obj any)                {}
