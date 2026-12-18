# P09-B57 登记轮运行日志决定性摘录（EV-P09-001；ART-P09-0026）

- 背景：B57/B58 两轮外审共同点名的证据边界缺口——race 门禁与验证链日志在仓库外（/home/bas/tpg-harness）、外审不可独立复核；本件把 P09-B57 轮关键运行断言的决定性摘录入仓，使外审可在仓内独立复核。
- 摘录规则：每类只取能独立证明关键断言的运行记录；各源文件均为单记录短日志，整文件即决定性段，逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚。
- 轮次：P09-B57（S-20261217-004，ISSUE-P07-010 勘误重开轮；登记脚本 p09_b4_register.py ART-P09-0020；零文件 bump）。
- 由 P09-B60 登记轮 p09_b7_register.py（S-20261218-003）在登记事务内确定性生成；源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致

### E1 | r1 attempt-1 前置拒绝（盘面漂移防护真实触发）
proves: 轮前状态断言拒绝漂移盘面——issue_tracker tail 断言（IT closed_at 错锚轮次锚点，正确锚=B55 独立常量）触发 PRECONDITION REFUSAL；守卫拒绝语义真实存在
source: /home/bas/tpg-harness/p09b4_r1_run.log
sha256: a3070fb3ad26c86eeb5fab619bb58eac8bf981a55952049675c9649960c0e689 (49 bytes)
```text
PRECONDITION REFUSAL: issue_tracker tail drifted
```

### E2 | r1 attempt-2 self-test 回滚（活体断言非双态被自测拦截）
proves: 事务内终门 self-test 阶段真实拦截缺陷并整体回滚——IT_010_RESOLUTION_B56 活体断言非双态（AssertionError），回滚清盘
source: /home/bas/tpg-harness/p09b4_r1_run2.log
sha256: 85c57c721022069ac9d18eede69e7a5391ae106ab50749b77f155895e93a4841 (686 bytes)
```text
FATAL: terminal gate failed at p09_b4_register.py --self-test (rc=1); rolling back all files
Traceback (most recent call last):
  File "/home/bas/tpg-harness/p09b4-r1/automation/scripts/p09_b4_register.py", line 1616, in <module>
    main()
    ~~~~^^
  File "/home/bas/tpg-harness/p09b4-r1/automation/scripts/p09_b4_register.py", line 1596, in main
    run_self_test()
    ~~~~~~~~~~~~~^^
  File "/home/bas/tpg-harness/p09b4-r1/automation/scripts/p09_b4_register.py", line 1547, in run_self_test
    assert _i010l[12] == IT_010_RESOLUTION_B56, \
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: SELF-TEST FAIL: IT_010_RESOLUTION_B56 != the live ISSUE-P07-010 resolution
```

### E3 | r1 attempt-3 / r2b fresh-copy 一次通过（OK 面）
proves: fresh-copy 复演 rc=0 一次通过链 OK 面（零文件 bump/快照 v176 4248 行/终门在信封内顺序跑）；r1 attempt-3 与 r2b 重跑两份日志字节同一
note: 字节同一对（sha ccd3b58c…）双名披露
source: /home/bas/tpg-harness/p09b4_r1_run3.log
sha256: ccd3b58c92f2902663fefd86544d10c057582b3878531fea200d307d536211f6 (1076 bytes)
```text
OK P09-B57 written with anchor 2026-12-17T20:00:00Z
  the P09 fourth round: ISSUE-P07-010 reopened CLOSED->OPEN per the B56 external-review rejection (P1 wrong race-object conflation) with the two-family separation landed: the lifecycle family remediation stays valid; the shared-data family proven ALIVE by the independent probe (seam-removed -race dual-source full dual stacks + bare 10/10 FAIL cost missing + sha-reconciled restore 3/3 re-green); the production semantics adjudication stands (asm-faithful original behavior, no-synchronization stance); the issue stays OPEN keeping the risk state; the B56 rejection verdict folded; zero file bumps (disk == the B56 terminal byte-for-byte, pre-round bare-validator drift = exactly the empty set); REG 4247->4248; BT/PT +P09-B57, SH S-20261217-004, VR VAL-P09-0020..0022, snapshot 036 v176 (4248 rows PASS 0 drift, bump-before-snapshot); zero-touch holds (FP/EVREG/MT/MM/FM and all delivered faces byte-untouched); the terminal gate ran the -race x10 + bare + full-module sweep with NO skip, sequentially INSIDE the envelope
```

source: /home/bas/tpg-harness/p09b4_r2b_run.log
sha256: ccd3b58c92f2902663fefd86544d10c057582b3878531fea200d307d536211f6 (1076 bytes)
（字节同一：sha256 与本段上文相同，内容不重复引）

### E4 | r2 副本中程删除 FATAL（-race 门真实 trip+回滚级联如实披露）
proves: 整包 -race 轮 5/10 FAIL（副本被并发删除中程：chdir no such file or directory）触发 FATAL 回滚；回滚自身 FileNotFoundError（副本已删）级联失败如实披露
source: /home/bas/tpg-harness/p09b4_r2_run.log
sha256: ed136ccee4c01efc273ad53c1d53504bf40905b41b479e7926a71af6a29ec286 (1141 bytes)
```text
Traceback (most recent call last):
  File "/home/bas/tpg-harness/p09b4-r2/automation/scripts/p09_b4_register.py", line 1155, in run_production
SystemExit: FATAL: terminal gate failed (middleware whole-package -race round 5/10 rc=1, VR row VAL-P09-0021); rolling back all files
chdir /home/bas/tpg-harness/p09b4-r2/reconstruction/app/internal/router/middleware: no such file or directory
FAIL	app/internal/router/middleware	0.000s
FAIL


During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/home/bas/tpg-harness/p09b4-r2/automation/scripts/p09_b4_register.py", line 1623, in <module>
  File "/home/bas/tpg-harness/p09b4-r2/automation/scripts/p09_b4_register.py", line 1619, in main
  File "/home/bas/tpg-harness/p09b4-r2/automation/scripts/p09_b4_register.py", line 1180, in run_production
  File "/home/bas/tpg-harness/p09b4-r2/automation/scripts/p06_txn.py", line 44, in rollback
  File "/home/bas/tpg-harness/p09b4-r2/automation/scripts/p06_txn.py", line 24, in atomic_write
FileNotFoundError: [Errno 2] No such file or directory: '/home/bas/tpg-harness/p09b4-r2/AGENTS.md.rtmp'
```

### E5 | --verify PASS（零文件 bump 全脸 reg==disk）
proves: 收口复核 --verify 独立复跑 PASS——自注册行 reg==disk/零文件 bump 全脸字节钉扎/快照 v176 在册/CK/MF 指针与 2 跳历史段落完好
source: /home/bas/tpg-harness/p09b4_r2b_verify.log
sha256: f1f39c53b1319f91ddb568e7b83656c435fa0f30dd829891144cfca1ef5f8f3f (506 bytes)
```text
P09B4 VERIFY PASS: registry 4248 rows at the P09-B57 terminal state; the self row reg==disk (zero file bumps, every delivered face reg==disk byte-pinned); ISSUE-P07-010 reopened CLOSED->OPEN with the errata two-family resolution (open_issue_ids 14->15); CK/MF pointers at P09-B57 with the 2-hop history paragraphs (B56/B55) intact; BT/PT +P09-B57, SH S-20261217-004 (functions=0), VR VAL-P09-0020..0022, snapshot 036 v176 pins the on-disk PASS record; FP/EVREG/MT/MM/FM zero-touch; deliverable sweep clean
```

### E6 | ONE-SHOT 重入拒绝（12 项执行态命中枚举）
proves: ONE-SHOT 守卫拒绝重入并逐项枚举 12 个已执行态命中（REG 自行/CK 段落与指针/VR 行/SH 行/BT/PT/IT 重开态/快照 v176 等）——重入防护语义真实
source: /home/bas/tpg-harness/p09b4_r2b_oneshot.log
sha256: 77e891a3869b5eac9bbb554a2927af64766442a48a813b24dfec838b4555efa9 (649 bytes)
```text
ONE-SHOT GUARD: records already present (fully or partially executed) -> artifact_registry: ART-P09-0020 already present; checkpoint: the P09-B57 paragraph already present; checkpoint: last_session_id already S-20261217-004; manifest: the P09-B57 paragraph already present; validation_results: VAL-P09-0020..0022 rows already present; validation_results: VAL-P06-002 v176 marker already present; session_history: S-20261217-004 row already present; batch_tasks: P09-B57 row already present; project_tasks: P09-B57 row already present; issue_tracker: ISSUE-P07-010 already reopened; artifact_registry: ART-P06-036 already at v176; refusing to re-run
```

### E7 | 生产落盘 rc=0（真仓直跑）
proves: 生产在真仓直跑成功（OK 面+rc=0），与 fresh-copy 复演同形
source: /home/bas/tpg-harness/p09b4_production.log
sha256: 5b47e88387d1144738102dd599faac77d79ec8e00aac5ac21656ec5d747f5f67 (1081 bytes)
```text
OK P09-B57 written with anchor 2026-12-17T20:00:00Z
  the P09 fourth round: ISSUE-P07-010 reopened CLOSED->OPEN per the B56 external-review rejection (P1 wrong race-object conflation) with the two-family separation landed: the lifecycle family remediation stays valid; the shared-data family proven ALIVE by the independent probe (seam-removed -race dual-source full dual stacks + bare 10/10 FAIL cost missing + sha-reconciled restore 3/3 re-green); the production semantics adjudication stands (asm-faithful original behavior, no-synchronization stance); the issue stays OPEN keeping the risk state; the B56 rejection verdict folded; zero file bumps (disk == the B56 terminal byte-for-byte, pre-round bare-validator drift = exactly the empty set); REG 4247->4248; BT/PT +P09-B57, SH S-20261217-004, VR VAL-P09-0020..0022, snapshot 036 v176 (4248 rows PASS 0 drift, bump-before-snapshot); zero-touch holds (FP/EVREG/MT/MM/FM and all delivered faces byte-untouched); the terminal gate ran the -race x10 + bare + full-module sweep with NO skip, sequentially INSIDE the envelope
rc=0
```

