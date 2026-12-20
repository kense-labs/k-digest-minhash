# k-digest-minhash

K0320 · 集合相似签名 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

16 置换 MinHash 集合相似签名生成器与 Jaccard 相似度估计器（输出 0..1000 千分比），拒绝空签名或维度不匹配。

## 架构与安装

根门面 [`digest_minhash.k`](digest_minhash.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import digest_minhash;`：

```sh
k add kense-labs/k-digest-minhash --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](digest_minhash.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖相同集合 (1000)、完全不相交集合 (0)、部分重叠集合及空集合拒绝共 24 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
