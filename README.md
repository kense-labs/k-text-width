# k-text-width

K 语言的终端列宽库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 Unicode 16 East Asian Width 计算单码点终端宽度，组合符为零。未合并 emoji 序列。

## 使用

```k
import text_width from "kense-labs/k-text-width@main";
```

[实际接口](text_width.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为全部 ASCII 控制符和可打印字符。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
