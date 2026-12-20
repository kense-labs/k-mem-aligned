# 有限域契约验证

- 实现提交 `d0a0eabf792d91334ad899cfe5196da2b3c7d1dd`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为对齐缓冲页分配器，校验 2 的幂对齐约束并计算对齐起点、填充字节与剩余页容量。
- [独立判据及枚举](model.k) 生成 72 个观察值，期望为真的有 24 个，为假的有 48 个。
- 输入边界为游标 0..15、对齐 0/1/2/3/4/8、请求字节 0/4/8/16 共 64 组对齐分配。
- 契约文件 SHA-256 为 `e5643d489212ca4cb565ab8c885bc9b79585dbc02b412ecb92b90eacdc65ddf9`。

## 结果

```text
states: 143 generated, 72 distinct, 0 left on queue, depth 2
actions (times enabled): Done=71 Evaluate=71
VERDICT: PASS
states: 145 generated, 73 distinct, 0 left on queue, depth 2
actions (times enabled): Done=72 Evaluate=72
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if align <= 0 || (align & (align - 1)) != 0 || align > 256 {` 改为 `    if align <= 0 || align > 256 {` 后，第 9 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
