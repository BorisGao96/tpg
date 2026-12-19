# P09-B64 轮前独立复跑批摘录（EV-P09-006；ART-P09-0036）

- 背景：P09-B64=业主改向裁决的 17 行计数列登记更正轮（初版落码任务前提经盘面实查不成立：13 仓库层模块已于 P07-B41 全量交付并通过外审；缺陷仅在 module_tasks.csv 计数列 0=系统性登记漂移）。
- 本件=本轮轮前独立复跑批（p09b12_cargo_*）的决定性摘录：终门全部声称（13 仓库层包 -race 全覆盖+middleware 整包 -race 十轮+裸跑+全模块 sweep+双树 gofmt）于本轮预字节面逐轮落盘；信封内终门为 capture_output rc 断言（成功即丢弃，b62/b63 同口径），在盘决定性证据=本批逐轮原始输出。
- 摘录规则：整文件逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚。
- 轮次：P09-B64（S-20261219-003；登记脚本 p09_b11_register.py ART-P09-0035）。
- 由 P09-B64 登记轮 p09_b11_register.py（S-20261219-003）在登记事务内确定性生成；源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致

### E1 | 双树 gofmt（cargo）
proves: go-lego/app 双树 gofmt -l 输出 0 行+双 rc=0——终门 gofmt 声称的在盘证据
source: /home/bas/tpg-harness/p09b12_cargo_gofmt.log
sha256: b93e66a443517e3fa5ebef89e8ec067b5640abf28f5c2d959f115c16ffa9184d (128 bytes)
```text
=== cargo gofmt -l reconstruction/go-lego (expect empty) ===
rc=0
=== cargo gofmt -l reconstruction/app (expect empty) ===
rc=0
```

### E2 | 13 仓库层包 -race 全覆盖（cargo）
proves: 13 包逐包 -race -count=1：13/13 rc=0、0 FAIL、0 DATA RACE——本轮新增终门段（13 仓库层包全覆盖）的在盘证据
note: GOTOOLCHAIN=go1.21.5 注入+QIHOO_IDC=prod 进程级
source: /home/bas/tpg-harness/p09b12_cargo_repo13.log
sha256: f3c02a0df195f9f006244dbe7814d4df5e6361d2c7e6ec7645f8d39cbbc1ffb3 (2593 bytes)
```text
=== cargo repo13 -race browser_result_repo ===
?   	app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/browser_result_repo	1.125s
rc=0
=== cargo repo13 -race datasets_repo ===
?   	app/internal/web/repository/api_repo/datasets_repo/datasets_entity	[no test files]
ok  	app/internal/web/repository/api_repo/datasets_repo	1.130s
rc=0
=== cargo repo13 -race freq_limit_info_repo ===
?   	app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/freq_limit_info_repo	1.126s
rc=0
=== cargo repo13 -race gpu_usage_api_repo ===
?   	app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/gpu_usage_api_repo	1.108s
rc=0
=== cargo repo13 -race llm_model_repo ===
ok  	app/internal/web/repository/api_repo/llm_model_repo	1.140s
rc=0
=== cargo repo13 -race location_info_repo ===
?   	app/internal/web/repository/api_repo/location_info_repo/location_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/location_info_repo	1.135s
rc=0
=== cargo repo13 -race openai_tokenize_repo ===
?   	app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/openai_tokenize_repo	1.107s
rc=0
=== cargo repo13 -race pot_api_repo ===
?   	app/internal/web/repository/api_repo/pot_api_repo/pot_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/pot_api_repo	1.168s
rc=0
=== cargo repo13 -race push_to_pingce_repo ===
?   	app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity	[no test files]
ok  	app/internal/web/repository/api_repo/push_to_pingce_repo	1.103s
rc=0
=== cargo repo13 -race robot_repo ===
ok  	app/internal/web/repository/api_repo/robot_repo	1.087s
rc=0
=== cargo repo13 -race search_result_repo ===
?   	app/internal/web/repository/api_repo/search_result_repo/search_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/search_result_repo	1.117s
rc=0
=== cargo repo13 -race so_model_tokenize_repo ===
?   	app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/so_model_tokenize_repo	1.088s
rc=0
=== cargo repo13 -race vector_model_repo ===
?   	app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity	[no test files]
ok  	app/internal/web/repository/api_repo/vector_model_repo	1.132s
rc=0
```

### E3 | middleware 整包 -race 十轮（cargo）
proves: 10 轮逐轮落盘 10 ok 0 race 0 FAIL——middleware 终门声称的独立重证
source: /home/bas/tpg-harness/p09b12_cargo_race.log
sha256: 7c50e64ddd3a186851acd161a887c42633935810feb51725108a9a2c781b4dd8 (791 bytes)
```text
=== cargo -race round 1/10 ===
ok  	app/internal/router/middleware	7.130s
rc=0
=== cargo -race round 2/10 ===
ok  	app/internal/router/middleware	7.230s
rc=0
=== cargo -race round 3/10 ===
ok  	app/internal/router/middleware	7.217s
rc=0
=== cargo -race round 4/10 ===
ok  	app/internal/router/middleware	7.165s
rc=0
=== cargo -race round 5/10 ===
ok  	app/internal/router/middleware	7.124s
rc=0
=== cargo -race round 6/10 ===
ok  	app/internal/router/middleware	7.100s
rc=0
=== cargo -race round 7/10 ===
ok  	app/internal/router/middleware	7.140s
rc=0
=== cargo -race round 8/10 ===
ok  	app/internal/router/middleware	7.190s
rc=0
=== cargo -race round 9/10 ===
ok  	app/internal/router/middleware	7.111s
rc=0
=== cargo -race round 10/10 ===
ok  	app/internal/router/middleware	7.145s
rc=0
```

### E4 | middleware 裸跑（cargo）
proves: 裸跑 1 ok rc=0
source: /home/bas/tpg-harness/p09b12_cargo_bare.log
sha256: 7cd13bd42eebb2395490adf9825f85bdf29824d678cd149de7aa4790491cd081 (82 bytes)
```text
=== cargo middleware bare run ===
ok  	app/internal/router/middleware	5.785s
rc=0
```

### E5 | app 全模块 sweep（cargo）
proves: 无 skip 恰 35 ok 0 FAIL——全模块 sweep 终门声称的独立重证
source: /home/bas/tpg-harness/p09b12_cargo_sweep.log
sha256: 697ea2c002831b29fab79a0b17bbabac68fecb0df4c2af90c29abd527d0c870e (3750 bytes)
```text
=== cargo app full-module sweep (go test -count=1 -p 1 ./...) ===
ok  	app	10.130s
?   	app/configs	[no test files]
ok  	app/docs	0.008s
?   	app/internal/pkg/cache	[no test files]
ok  	app/internal/pkg/config	0.014s
?   	app/internal/pkg/db	[no test files]
ok  	app/internal/pkg/httplib_filter	0.194s
ok  	app/internal/pkg/intid	0.033s
ok  	app/internal/pkg/kafka_reporter	0.625s
?   	app/internal/pkg/log	[no test files]
?   	app/internal/pkg/util	[no test files]
ok  	app/internal/router	0.037s
ok  	app/internal/router/middleware	5.776s
?   	app/internal/web/code	[no test files]
ok  	app/internal/web/controller/chat_handler	0.037s
ok  	app/internal/web/repository/api_repo/adm_manage_api_repo	0.111s
ok  	app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity	0.006s
ok  	app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity	0.005s
ok  	app/internal/web/repository/api_repo/browser_result_repo	0.039s
?   	app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/datasets_repo	0.030s
?   	app/internal/web/repository/api_repo/datasets_repo/datasets_entity	[no test files]
ok  	app/internal/web/repository/api_repo/freq_limit_info_repo	0.058s
?   	app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/gpu_usage_api_repo	0.033s
?   	app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/llm_model_repo	0.043s
ok  	app/internal/web/repository/api_repo/location_info_repo	0.038s
?   	app/internal/web/repository/api_repo/location_info_repo/location_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/openai_model_repo	0.079s
ok  	app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity	0.005s
ok  	app/internal/web/repository/api_repo/openai_tokenize_repo	0.026s
?   	app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/pot_api_repo	0.031s
?   	app/internal/web/repository/api_repo/pot_api_repo/pot_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/push_to_pingce_repo	0.058s
?   	app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity	[no test files]
ok  	app/internal/web/repository/api_repo/robot_repo	0.027s
ok  	app/internal/web/repository/api_repo/search_result_repo	0.032s
?   	app/internal/web/repository/api_repo/search_result_repo/search_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/sensitive_word_repo	0.076s
?   	app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity	[no test files]
ok  	app/internal/web/repository/api_repo/so_model_repo	0.075s
ok  	app/internal/web/repository/api_repo/so_model_repo/so_model_entity	0.007s
ok  	app/internal/web/repository/api_repo/so_model_tokenize_repo	0.041s
?   	app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/vector_model_repo	0.057s
?   	app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity	[no test files]
?   	app/internal/web/service/assistants_service/entity	[no test files]
?   	app/internal/web/service/audio_service/entity	[no test files]
ok  	app/internal/web/service/chat_service	16.848s
ok  	app/internal/web/service/chat_service/entity	0.009s
ok  	app/internal/web/service/crontab_service	0.015s
ok  	app/internal/web/service/images_service/entity	0.036s
?   	app/internal/web/service/moderations_service	[no test files]
ok  	app/pkg/r3labs/sse	0.049s
rc=0
```

### E6 | 零生产漂移对证（presnap）
proves: 本轮 zero-touch 面（生产树+登记面+IT/EVREG/FP/MM/FM/dep 平面+历史脚本+既有摘录件）逐文件 sha256 清单——cargo 复跑批与本轮终字节面的零生产漂移对证锚（run_production 前置逐文件对账）
note: GOTOOLCHAIN=go1.21.5 注入+QIHOO_IDC=prod 进程级
source: /home/bas/tpg-harness/p09b12_presnap/target_files.sha
sha256: ddcd66179b6d34f6012a9cf1e2ea5db37cee7fe97869e97697124e50203cde47 (6650 bytes)
```text
e07722ad8910bc33011d17913b5327a1934ac0c67f516e3cd247a4b6f21de616  AGENTS.md
2d2d1cfe54f2915d5ff99fb75f269483e7e595e34fecdc27c82c0e0da4aebc9c  analysis/dependencies/dep_feature_matrix.json
b0bd42f075a8ade8977d2dff816197b90fcaaf4e218951e000e2c09dafb527cd  analysis/dependencies/dep_feature_matrix.md
6226dabe4043acfccafacc8c4f946c6c8c8b15181cf1763633d613622e61a4c6  analysis/dependencies/p03_validation_report.json
086f081cb4f414b9c1f540d6e53048c6daad903a285ad8b2546233f8b1b243ff  analysis/disassembly/samples/w6_router_asm.jsonl
d40f3a133ccaa3fef8131e2630f021f50bf411e850fba0350c4e7e4ccd308dcd  analysis/disassembly/samples/w7_asm.jsonl
fe765baf9e49d2b2ff03a0e858e02c9b695813ecd4d2164ee18c66658f986cad  analysis/disassembly/samples/w9_eq_orig_disasm.jsonl
09a9e82224ae1a4eb4c5a63befcd2614efd629371c5c69fea13432a9f716538b  analysis/function_reports/W7/new_family_evidence.md
8bd6df1fd34d3ae2edb2f5e324b86493a3946fdf27e335e90b20ae35439f73c7  analysis/function_reports/W7/stdcontext_evidence.md
96cc148deff5152e5f94232d7290300698501af8b6ac8e35ae2e310e07d259a2  analysis/function_reports/W9/w9_eq_evidence.md
6dc9ac92c6a82bf3e7e73d11eaec675bbb3471f7f09c7ddfe1a9e01e7bc8e55a  analysis/reconstruction/source_mapping/MOD-040.json
db432af3acbdad9c58dfaf207df52b7735642842f68e15bbe1f35fdf706dd00e  automation/scripts/p06_txn.py
ad2c25f650292916dbb31be996291bdc0347018bc8559c27f2cd9632e3893b4a  automation/scripts/p07_dirrect_r4e_register.py
89d684dc301be0b498b49358a1b05cdf740dc97baacbf16ab149daee0e80d34d  automation/scripts/p07_dirrect_r4f_register.py
290127390cd3151c11e7dbc0806a28a037e708446e9f0e689d9cabeee86b8363  automation/scripts/p07_dirrect_r4g_register.py
d241590d770b185fb81a08993b72319f221785fa6bd09f1d379f89f114200b5f  automation/scripts/p07_dirrect_r4h_register.py
689272f915f86b5d3a1b23e094dc00038fb275f0984c6189de3098333d7c62c6  automation/scripts/p07_dirrect_r4i_register.py
388ebce047a05a646987fe35b822f07d15c56bf68d82ee6e0b420a094f6a6d94  automation/scripts/p07_dirrect_r4j_register.py
2a6dd172f26b1a4b5607f9b6258b3ebfa49fc9f04633c50df9d812cc0bdc4ebc  automation/scripts/p07_dirrect_r4k_register.py
53f89d87715bdbbc538ba5f88f66ae48f5c962cbcf406fdfb069900823ab7764  automation/scripts/p07_dirrect_r4l_register.py
d3b47b418488ea57f0f0b3265f84602b2d185abd4d91791fd9530b69343d7578  automation/scripts/p07_dirrect_r4m_register.py
58d12144601ab01b4c288b45f60ef5befd18485fa3c8c7d8b4cee0f359fc569d  automation/scripts/p07_register_common.py
d262664efc0cd4fa3db6924d10e5b0b76259310d4918b014199f00ed488eba2d  automation/scripts/p09_b10_register.py
da9bf5cf01a836157bf95e6300e829dceddb48cb684ed8f58c0c0022c54909bf  automation/scripts/p09_b1_register.py
5ca4ac2b9d05a71dc568ca23977edcf87d737bd24ee80119ec7a7d607b6d78c8  automation/scripts/p09_b2_register.py
3ecd2e4f583f7a9914a31cde0664875b6fa6f8e0ca180c194aebbe9c1593e919  automation/scripts/p09_b3_register.py
ee4756ec643f0c2f9f2857c8fc6c9bdbee1c162391805aa720d632e6f75b8ea9  automation/scripts/p09_b4_register.py
7de53c547697d56156b5d85aa6df946a48b649bea3472cd62f045b27e1e2d1dd  automation/scripts/p09_b58_dep_matrix.py
06ed0d373a7d16fea6d5699554607fe93ccc22c72cfde38cddd622f73b0ff745  automation/scripts/p09_b5_register.py
2afb49a7a8d90552ff15ba303998a62b8da4c5948612e27aee60f6a3621f68a0  automation/scripts/p09_b6_register.py
79122e182883fc923e4e9f5a58182c37b912df8e8e3d433829ef4a6f49517067  automation/scripts/p09_b7_register.py
eac31421b6f724b457b6fcde195951c2822d3a6470c10d81666b67f8ca99a1b6  automation/scripts/p09_b8_register.py
5a0ff2ff8ca7805cbe1cf2a680adbdca2efce4a7078244d2477da25e93ab571f  automation/scripts/p09_b9_register.py
5046e872d91179052d21db2d584fbf2283ed43631ae8f8aee434bafd6d3a77cb  automation/validators/p03_validate_classification.py
62e9daeea0465efb02fdb76884fc662f9d195ab3ad6d837129f05be7ef03e072  automation/validators/p06_validate_registry.py
65089197a95559654089bc3f65e9f80caa3f38b74101dd6bcc5daed10005bc37  reconstruction/app/go.mod
1b59971cf2f5ee8c30da6515f789d483624a4c2e6a516abcbce655a6c3146e0e  reconstruction/app/go.sum
c3894c7e9da3c111f3ef6dcdeca1456e28f7ded51c04ca13390a0c3427448494  reconstruction/app/internal/pkg/db/db.go
b217b87d854bc055f9c3e5977a67b3386e018acb60a0c699508c23cd24567b65  reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go
da72ad2f1e4748fd1964494e220cae0393ba06b03a9e6b5aef4ce31aadf825e5  reconstruction/app/internal/router/middleware/middle_process_retrieval_w44b_test.go
bfab1708b57bc531f45e85690bc71839953a2f650471552e1c7dbbd72011b859  reconstruction/app/internal/router/middleware/middle_process_web_search_w44c_test.go
82a07c57bc13886a01bd52036014f2a882be35dfa544ecde37b06613a1c02cfb  reconstruction/app/internal/router/router.go
995c0a06d5bf1faec1053634b742ce4171815154c15fa9d6a7fefa5bb5b4684f  reconstruction/app/main.go
aa0f6af614c56bbf0ba198b2df84189a905234eed4ca842dc017f3054aa3c5f4  reconstruction/go-lego/gin-core/router.go
6c287e7fd1cfbac5a18537e57165f2fc8d01faf966a07b763006ab6cf08f0e03  reconstruction/go-lego/gin-core/router_test.go
9088e74d8e9acb5b3a69ae55543b25d54663eb9bd82ee45fc2bd64cbf05f111a  reconstruction/go-lego/gin-core/std_context.go
4fcb35088c7d9ea8aa7c0b639bcfba7030b08e18fd543b60e03cff2acb4c32ba  reconstruction/go-lego/pkg/logger/logger_test.go
642c936880a9fa944b50975fa71c4f9eac5b355c7b9339ade52f4e5d9575d4c9  reconstruction/go-lego/prometheus/middlewares/middlewares.go
0a5bf5918bea1e4dbe4d738bbe27133fa1d69d46b447f44b5892e58967d95abc  reconstruction/go-lego/prometheus/middlewares/middlewares_test.go
5a34f4e742a1c2e73f536cd513e181831cd2d8ce44d20306c6499c4b80b45f31  reconstruction/go-lego/prometheus/middlewares/prometheus.go
953338cf1a48ae7ad08babe022840af6bc868fb3471cb8326d75eaefbca53b78  reconstruction/go-lego/prometheus/middlewares/prometheus_test.go
a161bc7edc9565fb971ec3b878bb9d74cf67ee0ec1d6351efccd4b6e081c24ab  reconstruction/go-lego/prometheus/prometheus.go
e576084c5be2b1f050fe538aeeff53b17c28e3d83ad1e04e0960a9b0e987f277  reports/p07_module_overview.md
68a1a88c0a846d96c41b591c0682cf158a5c42ccc2d19b8d0da6592e0bce1764  tracking/csv/dependency_master.csv
b917d874bad55c5cacb4229c7afacc8aaa7ef6b12ae43c9947727a6cb13a66c7  tracking/csv/function_master.csv
b43cb0c6eabcbe5ce7454cf32f637ccabae384c136b212f93c6ce6e3ee1184c1  tracking/csv/function_progress.csv
c18f706234f8b59456766aa9e18b8b65a06ba8f4352608505e6facfb23616728  tracking/csv/issue_tracker.csv
541d4979defd369357184ef33c21819ae0edaf74c2495b213e6f397e51131626  tracking/csv/module_master.csv
38070c4a4c1bde2b5ceaf4c529fa4f6f0e2a20a0d8f7cc7ebeb6efe31c51f81b  validation/run_logs/p09_b61_excerpts.md
40ba101d26473944881737c2916f86e59041fcbab54c174c0fd8dff5e7144b3e  validation/w9_probe/instruction_comparison.md
```

