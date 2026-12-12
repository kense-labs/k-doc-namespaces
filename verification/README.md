# 有限域契约验证

- 实现提交 `5b421475519601768d2499d8f199f303a0aa1c02`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按 https://www.w3.org/TR/xml-names/ 处理作用域遮蔽、默认命名空间取消、无前缀属性和 xml 保留绑定。按元素先序编号及可选属性名返回 URI 和局部名。检查全文未绑定前缀与展开后重复属性。未检查 URI 语法、完整 Unicode 名称字符表和 DTD 默认属性。
- [独立判据及枚举](model.k) 生成 128 个观察值，期望为真的有 36 个，为假的有 92 个。
- 输入边界为有无前缀、两层声明开关、四个目标元素、元素或属性查询及两档深度，核对默认绑定、兄弟恢复、缺失与失败不写入。另测保留前缀、URI 转义、空文档和展开后冲突位置。
- 契约文件 SHA-256 为 `071332b7cb872f7284b6afa433e83503a3a77d7c80de183bc6c81cd07bb13239`。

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

在临时副本把 `id, q, attr)` 改为 `id, q, false)` 后，第 73 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
