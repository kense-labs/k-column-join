# 有限域契约验证

- 实现提交 `2d457a1e75d06a2f61be6485d44f1034b8ea23be`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为关系列连接内核，支持 INNER(1) 与 LEFT(2) 连接，正确处理重复键笛卡尔积与 NULL 键(<=0)永不相等语义。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 18 个，为假的有 18 个。
- 输入边界为连接类型 0..3、左表键与右表重复/NULL 键组合共 48 组连接验证。
- 契约文件 SHA-256 为 `a807453b596d71106e8c03fae7e50290f2bdf4dc3f6d23ac75f6ec2bfccbf20b`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `            if lkeys[i] > 0 && lkeys[i] == rkeys[j] {` 改为 `            if lkeys[i] == rkeys[j] {` 后，第 9 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
