# k-doc-namespaces

K0250 · 命名空间解析 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 https://www.w3.org/TR/xml-names/ 处理作用域遮蔽、默认命名空间取消、无前缀属性和 xml 保留绑定。按元素先序编号及可选属性名返回 URI 和局部名。检查全文未绑定前缀与展开后重复属性。未检查 URI 语法、完整 Unicode 名称字符表和 DTD 默认属性。

## 架构与安装

根门面 [`doc_namespaces.k`](doc_namespaces.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import doc_namespaces;`：

```sh
k add kense-labs/k-doc-namespaces --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](doc_namespaces.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：有无前缀、两层声明开关、四个目标元素、元素或属性查询及两档深度，核对默认绑定、兄弟恢复、缺失与失败不写入。另测保留前缀、URI 转义、空文档和展开后冲突位置。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
