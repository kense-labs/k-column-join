# k-column-join

K0729 · 连接运算 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

关系列连接内核，支持 INNER(1) 与 LEFT(2) 连接，正确处理重复键笛卡尔积与 NULL 键(<=0)永不相等语义。

## 架构与安装

根门面 [`column_join.k`](column_join.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import column_join;`：

```sh
k add kense-labs/k-column-join --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](column_join.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：连接类型 0..3、左表键与右表重复/NULL 键组合共 48 组连接验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
