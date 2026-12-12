# 网页流桥接接口草案

建议导入名为 `frontend_streams`。以下为讨论用伪签名，未承诺 K ABI。

```text
read_stream(input, options) -> Result
streams_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 网页上下文与事件，首个夹具使用「为网页流桥接构造最小有效网页上下文与事件，调用 read_stream。对照组覆盖挂载、更新、卸载同一元素」 |
| 成功 | 返回页面变更或数据结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。卸载时取消监听和待处理任务 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
