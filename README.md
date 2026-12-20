# k-graph-matching

K0770 · 二部图匹配 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

二部图最大匹配(Kuhn 增广路)求解器，计算左右部顶点间的最大一对一匹配数并校验顶点集规模。

## 架构与安装

根门面 [`graph_matching.k`](graph_matching.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import graph_matching;`：

```sh
k add kense-labs/k-graph-matching --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](graph_matching.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：2x2 二部图全部 16 种邻接矩阵及零尺寸校验共 20 组二部图匹配。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
