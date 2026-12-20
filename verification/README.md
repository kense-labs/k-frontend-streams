# 有限域契约验证

- 实现提交 `dd56901827affa4aac1fd0d479cad97eda8578f9`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为WHATWG ReadableStream 读锁与分块消费状态机，防止未释放锁或已取消流继续读取并跟踪剩余字节。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 6 个，为假的有 30 个。
- 输入边界为流取消态、锁定态、剩余字节与请求块长共 48 组流读取验证。
- 契约文件 SHA-256 为 `a2209417acaba8dabc599d01b09719d850f8e8258f251caaafe9839ed1c5672d`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if st.cancelled {` 改为 `    if false {` 后，第 28 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
