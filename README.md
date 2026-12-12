# k-cli-help

K 语言的帮助页面生成库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

从命令名、选项和描述渲染稳定的帮助文本。按字节对齐，拒绝重复项与控制字符。

## 使用

```k
import cli_help from "kense-labs/k-cli-help@main";
```

[实际接口](cli_help.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0 到 31 字节的渲染预算与两种命令名。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
