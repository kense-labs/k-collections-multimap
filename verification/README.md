# 有限域契约验证

- 实现提交 `859c94cb9b9f400fae23dc604c1f72159144100c`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为泛型多值映射，按哈希排序，以键相等性区分冲突，同键按插入顺序返回全部值，按零基序号删除并支持遍历。固定大小键值按值存储，引用数据的寿命由调用者保证。插删可能线性移动，不保证跨哈希的插入顺序或并发修改安全。
- [独立判据及枚举](model.k) 生成 448 个观察值，期望为真的有 160 个，为假的有 288 个。
- 输入边界为两种键的全部五步插入序列、两种目标键和 -1 至 5 删除序号，对照逐步计数、原始位序和剩余成员位图核对查询、删除及遍历。端到端另测常量哈希碰撞、重复值、空表和独立实例。
- 契约文件 SHA-256 为 `8b9cc1c54fcf1234a2777d9c92ff8d26d3141132e8f19289ae347af3089cd2bf`。

## 结果

```text
states: 895 generated, 448 distinct, 0 left on queue, depth 2
actions (times enabled): Done=447 Evaluate=447
VERDICT: PASS
states: 897 generated, 449 distinct, 0 left on queue, depth 2
actions (times enabled): Done=448 Evaluate=448
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `n == occurrence` 改为 `n == occurrence + 1` 后，第 1 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
