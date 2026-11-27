# Markdown → Word

用 Pandoc Markdown 编写正文，通过 pandoc-crossref 生成图表编号和交叉引用，再导出为 Word 文档。正文在 Markdown 中维护，Word 的外观由项目自己的 `reference.docx` 决定。

## 开始使用

```bash
nix develop
```

交互式会话使用 fish，工具依赖由 `flake.lock` 锁定。

首次使用时，生成默认的 Word 参考文件：

```bash
pandoc -o reference.docx --print-default-data-file reference.docx
```

导出示例：

```bash
mkdir -p build
pandoc -d pandoc/docx.yaml examples/report.md -o build/report.docx
```

结果保存在 `build/report.docx`。也可以不进入交互式 shell，直接执行导出：

```bash
nix develop --command pandoc -d pandoc/docx.yaml examples/report.md -o build/report.docx
```

执行前同样需要准备好 `reference.docx` 和 `build/` 目录。

## 编写正文

完整示例见 [examples/report.md](examples/report.md)。

- 图片路径按项目根目录填写，例如 `examples/flow.png`；资源查找位置由 `pandoc/docx.yaml` 的 `resource-path` 设置。

图片与引用：

```markdown
处理流程见 @fig:flow。

![示例处理流程](examples/flow.png){#fig:flow}
```

表格与引用：

```markdown
结果见 @tbl:results。

| 项目 | 数量 |
|:---|---:|
| 有效条目 | 9 |

: 示例数据 {#tbl:results}
```

图、表标签分别使用 `fig:`、`tbl:` 前缀，标签名称保持唯一。引用标记与前后文字间保留空格，避免中文正文被误识别为标签的一部分。

编号和引用链接在导出时生成。修改正文或图表顺序后，应从 Markdown 重新导出；在 Word 中重排图表不会自动更新这些引用编号。

## 调整 Word 样式

在 Word 中打开 `reference.docx`，对照实际模板调整纸张、页边距、页眉页脚和命名样式。常用样式如下：

| 内容 | 对应样式 |
| --- | --- |
| 正文 | Normal、Body Text、First Paragraph |
| 各级标题 | Heading 1、Heading 2、Heading 3 |
| 图表题注 | Image Caption、Table Caption、Caption |
| 表格边框和底纹 | Table |
| 表格内的文字 | Compact |
| 代码块、行内代码 | Source Code、Verbatim Char |
| 引用链接和其他超链接 | Hyperlink |

修改命名样式后保存参考文件，再重新导出。仅给参考文件中的某段示例文字设置直接格式，不会改变 Pandoc 使用的样式定义；参考文件的正文也不会复制到输出中。

如果真实模板主要使用直接格式，应先将同类格式整理为对应的命名样式，也可以通过 Word 的样式管理功能导入所需样式。[Pandoc 的参考文档说明](https://pandoc.org/MANUAL.html#option--reference-doc)列出了完整的样式名称。

`reference.docx` 默认被 Git 忽略。完成项目定制后，可以调整 `.gitignore`，将参考文件纳入该项目的版本管理。

## 调整导出配置

[pandoc/docx.yaml](pandoc/docx.yaml) 保存通用转换选项，包括章节编号、中文图表前缀和引用链接。它不绑定输入文件或输出位置。

默认保留代码高亮；如需关闭，取消 `highlight-style: null` 的注释。图表题注名称由 `figureTitle`、`tableTitle` 设置，正文引用前缀由 `figPrefix`、`tblPrefix` 设置。更多选项见 [pandoc-crossref 文档](https://lierdakil.github.io/pandoc-crossref/#customization)。

正文拆成多个文件时，在命令中按顺序传入。例如，已有以下两个章节文件时：

```bash
pandoc -d pandoc/docx.yaml content/01-overview.md content/02-method.md -o build/report.docx
```

Pandoc 会合并文件后处理，图表引用可以跨章节。
