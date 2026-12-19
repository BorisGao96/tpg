#!/bin/sh
# P10 harness 自检入口 — 环境纪律 + 拷贝钉扎对账 + OS 级无网隔离 + 端到端自检。
# 用法: sh run_selfcheck.sh（harness 根运行；日志落 logs/）
set -e
cd "$(dirname "$0")"
TS=$(date -u +%Y%m%dT%H%M%SZ)
LOG="logs/selfcheck_$TS.log"

export GOTOOLCHAIN=go1.21.5
export QIHOO_IDC=prod

echo "== P10 harness self-check $TS ==" | tee "$LOG"

echo "[1/4] §12 预扫（harness 新文本面）" | tee -a "$LOG"
# 新文本=p10harness 包 + snapshot + 本脚本；凭据体形态（sk- 词族/连字复合词内嵌）+ 真实凭据值形态
SCAN_HITS=$(grep -rnE 'sk-[A-Za-z0-9]' app/internal/web/repository/api_repo/p10harness/ snapshot/*.sh 2>/dev/null | grep -cv 'REDACTED_TOKEN' || true)
if [ "$SCAN_HITS" != "0" ]; then
  echo "FATAL: §12 预扫命中 $SCAN_HITS 处，终止" | tee -a "$LOG"
  grep -rnE 'sk-[A-Za-z0-9]' app/internal/web/repository/api_repo/p10harness/ snapshot/*.sh | tee -a "$LOG"
  exit 1
fi
echo "prescan: 0 hits" | tee -a "$LOG"

echo "[2/4] 拷贝钉扎对账（snapshot/copy_manifest.sha256）" | tee -a "$LOG"
if sha256sum -c snapshot/copy_manifest.sha256 --quiet > /dev/null 2>&1; then
  echo "manifest: $(wc -l < snapshot/copy_manifest.sha256) files OK" | tee -a "$LOG"
else
  echo "FATAL: 拷贝面漂移，终止" | tee -a "$LOG"
  sha256sum -c snapshot/copy_manifest.sha256 2>&1 | grep -v ': OK' | tee -a "$LOG"
  exit 1
fi

echo "[3/4] 端到端自检（unshare 网络命名空间：无环回外接口，OS 层出网物理不可达）" | tee -a "$LOG"
cd app
# B5 扩面：第二段为 chat_service 范围化驱动（-run 锚定 TestP10B5 前缀，仅跑 B5 注入
# 测试、不跑生产包全量测试面——其并发披露面按 !race 口径不参与本门；无 -race）。
if command -v unshare > /dev/null 2>&1 && unshare -rn true 2> /dev/null; then
  unshare -rn sh -c 'ip link set lo up && exec env GOTOOLCHAIN=go1.21.5 QIHOO_IDC=prod go test ./internal/web/repository/api_repo/p10harness/ -count=1 -v' 2>&1 | tee -a "../$LOG"
  unshare -rn sh -c 'ip link set lo up && exec env GOTOOLCHAIN=go1.21.5 QIHOO_IDC=prod go test ./internal/web/service/chat_service/ -run "^TestP10B5" -count=1 -v' 2>&1 | tee -a "../$LOG"
else
  echo "WARN: unshare 不可用，降级为进程内护栏单独保障" | tee -a "../$LOG"
  env GOTOOLCHAIN=go1.21.5 QIHOO_IDC=prod go test ./internal/web/repository/api_repo/p10harness/ -count=1 -v 2>&1 | tee -a "../$LOG"
  env GOTOOLCHAIN=go1.21.5 QIHOO_IDC=prod go test ./internal/web/service/chat_service/ -run "^TestP10B5" -count=1 -v 2>&1 | tee -a "../$LOG"
fi
cd ..

echo "[4/4] 结果" | tee -a "$LOG"
if grep -q '^--- FAIL:' "$LOG"; then
  echo "SELF-CHECK: FAIL" | tee -a "$LOG"
  exit 1
fi
if ! grep -q '^ok ' "$LOG"; then
  echo "SELF-CHECK: FAIL (no ok line)" | tee -a "$LOG"
  exit 1
fi
echo "SELF-CHECK: PASS ($LOG)" | tee -a "$LOG"
