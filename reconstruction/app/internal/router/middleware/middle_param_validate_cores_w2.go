// Reconstruction of app/internal/router/middleware — param_validate check 核心占位面
// （本面已完成退役：35 个受控占位于第二波 A/B/C 三批全部真实现落码摘除——
// A 批 10 件（checkProxyModelPermission+assistant/thread/run 族 9，
// w2a_range/w2a_cores_small/w2a_cores_large）、B 批 10 件（6 range 助手
// w2b_range+Generations/Moderations/AudioSpeech/Evaluate 4 核心 w2b_cores_genmod/
// w2b_cores_evalaud）、C 批 15 件（images 族 14 核心 w2c_cores_img1/img2/img3+
// checkParamForNoFilter 巨核）。本文件保留为退役墓碑（路径在册 0260，sha 随版本
// bump），记录占位面生命周期；param_validate 第二波残量=零（45/45 全交付），
// MOD-011 269/269 待 11 个 type:.eq 收口波后 COMPLETED 判定。
//
// ISSUE-P07-010 保持 OPEN。§12 注记：本文件不含凭据/内网地址。
package middleware
