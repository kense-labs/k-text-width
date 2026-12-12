# 有限域契约验证

- 实现提交 `52d8d44b1c190e84bb75a36fd36ab50581c06a50`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按 Unicode 16 East Asian Width 计算单码点终端宽度，组合符为零。未合并 emoji 序列。
- [独立判据及枚举](model.k) 生成 128 个观察值，期望为真的有 95 个，为假的有 33 个。
- 输入边界为全部 ASCII 控制符和可打印字符。
- 契约文件 SHA-256 为 `137e264e43f92443d12b99be84459f6c4828f0bea9ff7fb407866ab7feb7f027`。

## 结果

```text
states: 255 generated, 128 distinct, 0 left on queue, depth 2
actions (times enabled): Done=127 Evaluate=127
VERDICT: PASS
states: 257 generated, 129 distinct, 0 left on queue, depth 2
actions (times enabled): Done=128 Evaluate=128
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if cp < 32 || cp == 127 || (cp >= 128 && cp < 160) || cp > 1114111 || (cp >= 55296 && cp <= 57343) { return -1; }` 改为 `    if cp < 31 || cp == 127 || (cp >= 128 && cp < 160) || cp > 1114111 || (cp >= 55296 && cp <= 57343) { return -1; }` 后，第 31 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
