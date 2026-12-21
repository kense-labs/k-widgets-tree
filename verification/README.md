# 有限域契约验证

- 实现提交 `e00cce5348b5c670214c85121cd44eadf2732d0c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为树形选择器状态与节点激活引擎，支持展开折叠、禁用节点拦截与键盘选中，禁用态不发出提交事件。
- [独立判据及枚举](model.k) 生成 30 个观察值，期望为真的有 11 个，为假的有 19 个。
- 输入边界为节点数、目标索引、禁用位掩码与隐藏状态共 48 组树节点选择验证。
- 契约文件 SHA-256 为 `043aeab946be50dd90d4a87e8fa74455bfe9a33267b77f7244d019683422264f`。

## 结果

```text
states: 59 generated, 30 distinct, 0 left on queue, depth 2
actions (times enabled): Done=29 Evaluate=29
VERDICT: PASS
states: 61 generated, 31 distinct, 0 left on queue, depth 2
actions (times enabled): Done=30 Evaluate=30
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if widgets_tree_core::bit_set(disabled_mask, node_id) {` 改为 `    if false {` 后，第 10 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
