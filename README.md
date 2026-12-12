# k-doc-namespaces

K0250 · 命名空间解析 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 https://www.w3.org/TR/xml-names/ 处理作用域遮蔽、默认命名空间取消、无前缀属性和 xml 保留绑定。按元素先序编号及可选属性名返回 URI 和局部名。检查全文未绑定前缀与展开后重复属性。未检查 URI 语法、完整 Unicode 名称字符表和 DTD 默认属性。

## 使用与验证

在消费项目运行 `k add kense-labs/k-doc-namespaces` 和 `k lock`，然后在源码中使用 `import doc_namespaces;`。

[实现](doc_namespaces.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

有无前缀、两层声明开关、四个目标元素、元素或属性查询及两档深度，核对默认绑定、兄弟恢复、缺失与失败不写入。另测保留前缀、URI 转义、空文档和展开后冲突位置。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
