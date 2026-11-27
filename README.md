# Markdown → Word

用 Markdown 编写正文，通过 Pandoc 和 pandoc-crossref 导出带章节编号、图表题注和交叉引用的 Word 文档。Word 的字体、段落和表格样式由各项目的 `reference.docx` 管理。

仓库以 Nix flake 模板分发，提供配套的开发环境和 Markdown 示例。依赖由 `flake.lock` 锁定，交互式开发环境使用 fish。

## 快速开始

在新目录中初始化项目：

```bash
mkdir my-report
cd my-report
nix flake init --template github:Cricarvbnm/markdown-docx#markdown-docx
nix develop
```

首次使用时生成默认的 Word 参考文件，再导出示例：

```bash
pandoc -o reference.docx --print-default-data-file reference.docx
mkdir -p build
pandoc -d pandoc/docx.yaml examples/report.md -o build/report.docx
```

打开 `build/report.docx` 查看结果。需要符合特定 Word 模板时，在 Word 中修改 `reference.docx` 的命名样式和页面设置，然后重新导出。已有定制参考文件时，不要再次运行生成命令覆盖它。

初始化后的项目 README 包含完整的写作、交叉引用和样式配置说明，也可直接阅读 [项目使用指南](template/README.md)。

## 模板内容

| 路径 | 用途 |
| --- | --- |
| `template/flake.nix`、`template/flake.lock` | 新项目的开发环境入口和依赖锁定 |
| `template/shell.nix` | Pandoc、pandoc-crossref、fish 等工具配置 |
| `template/pandoc/docx.yaml` | DOCX 导出、中文题注和引用配置 |
| `template/examples/` | Markdown、表格、代码、图片和交叉引用示例 |
| `template/README.md` | 初始化后项目的使用说明 |
| `template/.gitignore` | 构建产物、缓存和本地参考文件的忽略规则 |

`reference.docx` 在使用模板的项目中生成，再根据实际要求调整，不作为通用模板的一部分分发。

## 维护仓库

根目录的 `flake.nix` 提供 `templates.markdown-docx` 和默认模板，并复用 `template/flake.nix` 的开发环境。`template/` 中的 flake 则让初始化后的项目能够独立使用。

修改共享配置和示例时，编辑 `template/` 中的文件。体验修改后的模板时，在另一个空目录中执行：

```bash
nix flake init --template path:/absolute/path/to/markdown-docx#markdown-docx
```

路径应指向此仓库的根目录。随后按新项目的 README 验证导出，保持 `template/` 目录只包含需要分发的文件。

在仓库根目录更新依赖，并同步新项目使用的锁文件：

```bash
nix flake update
cp flake.lock template/flake.lock
```

两个 flake 使用相同的 Nixpkgs 输入，更新后应一并提交两个锁文件。其他系统如需使用 Nix 开发环境，需要先调整 `template/flake.nix` 中的 `systems` 并验证。

## 相关文档

- [Pandoc 用户手册](https://pandoc.org/MANUAL.html)
- [pandoc-crossref 使用说明](https://lierdakil.github.io/pandoc-crossref/)
