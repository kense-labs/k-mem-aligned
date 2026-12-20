# k-mem-aligned

K1005 · 对齐缓冲页 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

对齐缓冲页分配器，校验 2 的幂对齐约束并计算对齐起点、填充字节与剩余页容量。

## 架构与安装

根门面 [`mem_aligned.k`](mem_aligned.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import mem_aligned;`：

```sh
k add kense-labs/k-mem-aligned --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](mem_aligned.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：游标 0..15、对齐 0/1/2/3/4/8、请求字节 0/4/8/16 共 64 组对齐分配。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
