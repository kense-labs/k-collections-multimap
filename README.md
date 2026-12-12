# k-collections-multimap

K0086 · 多值映射 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

泛型多值映射，按哈希排序，以键相等性区分冲突，同键按插入顺序返回全部值，按零基序号删除并支持遍历。固定大小键值按值存储，引用数据的寿命由调用者保证。插删可能线性移动，不保证跨哈希的插入顺序或并发修改安全。

## 使用与验证

在消费项目运行 `k add kense-labs/k-collections-multimap` 和 `k lock`，然后在源码中使用 `import collections_multimap;`。

[实现](collections_multimap.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

两种键的全部五步插入序列、两种目标键和 -1 至 5 删除序号，对照逐步计数、原始位序和剩余成员位图核对查询、删除及遍历。端到端另测常量哈希碰撞、重复值、空表和独立实例。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
