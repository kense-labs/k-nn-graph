# 有限域契约验证

- 实现提交 `7a8c2777b7281ac0d68a170cdd7de9e0dce55cdb`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为有向无环计算图（DAG）构建与前向求值器，拒绝环依赖与非法前驱下标，支持常数、加、乘与 ReLU 节点。
- [独立判据及枚举](model.k) 生成 10 个观察值，期望为真的有 5 个，为假的有 5 个。
- 输入边界为算子类型 0..4、前驱下标越界与容量边界共 24 组状态。
- 契约文件 SHA-256 为 `e93f589e886c537731a9188be70dbaf32f28eec4c61815a42aa9fd7da0e918ea`。

## 结果

```text
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
states: 21 generated, 11 distinct, 0 left on queue, depth 2
actions (times enabled): Done=10 Evaluate=10
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if op < 0 || op > 3 || g.count >= 16 {` 改为 `    if op < 0 || op >= 3 || g.count >= 16 {` 后，第 7 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
