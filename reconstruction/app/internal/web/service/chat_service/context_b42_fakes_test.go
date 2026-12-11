// B42 harness 增补（工作副本）：gin_core.Context 测试替身增补槽补齐（ShouldBindJSON/Mid/
// AbortWithStatusJSON/JSON——stub 增补面，itab 偏移见 stub 包注）。既有交付测试文件零字节改动；
// 四方法在本包被测生产路径无消费，落 no-op 不伪造行为。
package chat_service

func (c *paramStubContext) ShouldBindJSON(obj any) error          { return nil }
func (c *paramStubContext) Mid() string                           { return "" }
func (c *paramStubContext) AbortWithStatusJSON(code int, obj any) {}
func (c *paramStubContext) JSON(code int, obj any)                {}
