# 有限域契约验证

- 实现提交 `a1205d7e957e50d384578562f6d97ff17097c856`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按 https://www.w3.org/TR/xml-names/ 处理作用域遮蔽、默认命名空间取消、无前缀属性和 xml 保留绑定。按元素先序编号及可选属性名返回 URI 和局部名。检查全文未绑定前缀与展开后重复属性。未检查 URI 语法、完整 Unicode 名称字符表和 DTD 默认属性。
- [独立判据及枚举](model.k) 生成 129 个观察值，期望为真的有 37 个，为假的有 92 个。
- 输入边界为有无前缀、两层声明开关、四个目标元素、元素或属性查询及两档深度，核对默认绑定、兄弟恢复、缺失与失败不写入。另测保留前缀、URI 转义、空文档和展开后冲突位置。
- 契约文件 SHA-256 为 `f3a33bb49c998f4581b269248e8f6dfcacea35552d860872f59dd35e602adb28`。

## 结果

```text
states: 257 generated, 129 distinct, 0 left on queue, depth 2
actions (times enabled): Done=128 Evaluate=128
VERDICT: PASS
states: 259 generated, 130 distinct, 0 left on queue, depth 2
actions (times enabled): Done=129 Evaluate=129
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `id, q, attr)` 改为 `id, q, false)` 后，第 73 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
