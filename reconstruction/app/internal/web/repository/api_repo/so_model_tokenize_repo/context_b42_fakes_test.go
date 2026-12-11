// B42 harness 增补（工作副本）：gin_core.Context 测试替身增补槽补齐（ShouldBindJSON/Mid/
// AbortWithStatusJSON/JSON——stub 增补面，itab 偏移见 stub 包注）。既有交付测试文件零字节改动；
// 四方法在本包被测生产路径无消费，落 no-op 不伪造行为。
package so_model_tokenize_repo

func (c *fakeCtx) ShouldBindJSON(obj any) error          { return nil }
func (c *fakeCtx) Mid() string                           { return "" }
func (c *fakeCtx) AbortWithStatusJSON(code int, obj any) {}
func (c *fakeCtx) JSON(code int, obj any)                {}
