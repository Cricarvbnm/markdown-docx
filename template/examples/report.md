# 项目概述

这是一份通用的 Markdown 报告示例。正文使用 **粗体** 表达强调，使用 `count` 表达行内代码。

## 处理流程

处理流程见 @fig:flow。图表编号在导出时生成，无需在正文中手写数字。

![示例处理流程](examples/flow.png){#fig:flow}

# 数据与结果

示例数据见 @tbl:results。

| 项目 | 数量 | 说明 |
|:---|---:|:---|
| 输入条目 | 10 | 左对齐的说明文字 |
| 有效条目 | 9 | 数量列右对齐 |
| 完成率 | 90% | 可按项目调整 |

: 示例数据 {#tbl:results}

## 代码示例

```python
def add(left: int, right: int) -> int:
    return left + right
```

更多语法参见 [Pandoc 使用手册](https://pandoc.org/MANUAL.html)。
