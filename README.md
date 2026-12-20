# k-text-width

K0025 · 终端列宽 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 Unicode 16 East Asian Width 计算单码点终端宽度，组合符为零。未合并 emoji 序列。

## 架构与安装

根门面 [`text_width.k`](text_width.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import text_width;`：

```sh
k add kense-labs/k-text-width --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](text_width.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：全部 ASCII 控制符和可打印字符。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
