# k-collections-multimap

K0086 · 多值映射 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

泛型多值映射，按哈希排序，以键相等性区分冲突，同键按插入顺序返回全部值，按零基序号删除并支持遍历。固定大小键值按值存储，引用数据的寿命由调用者保证。插删可能线性移动，不保证跨哈希的插入顺序或并发修改安全。

## 架构与安装

公开接口与实现位于 [`collections_multimap.k`](collections_multimap.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collections_multimap;`：

```sh
k add kense-labs/k-collections-multimap --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](collections_multimap.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：两种键的全部五步插入序列、两种目标键和 -1 至 5 删除序号，对照逐步计数、原始位序和剩余成员位图核对查询、删除及遍历。端到端另测常量哈希碰撞、重复值、空表和独立实例。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
