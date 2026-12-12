# 项目里程碑汇报

本仓库保存“面向国产硬件的软硬协同训推关键技术与系统”项目的汇报源码和演示稿。可直接查看 [PDF](项目里程碑汇报-模板控件.pdf) 或下载 [PowerPoint](项目里程碑汇报-模板控件.pptx)。

## 1. 在命令行编译 PDF

安装 Typst CLI 后，在仓库根目录执行以下命令。本项目已用 Typst 0.15.1 验证。[Typst 安装说明](https://github.com/typst/typst#installation)

```sh
typst compile "项目里程碑汇报-模板控件.typ"
```

生成的 `项目里程碑汇报-模板控件.pdf` 位于同一目录。首次编译需要联网下载模板引用的 Typst 包，后续会复用本地缓存。

## 2. 在 VS Code 中边改边看

1. 在 VS Code 的扩展面板搜索并安装 **Tinymist Typst**，扩展 ID 为 `myriad-dreamin.tinymist`。[扩展商店](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist)
2. 通过「文件 → 打开文件夹」打开仓库根目录，再打开主文件 [项目里程碑汇报-模板控件.typ](项目里程碑汇报-模板控件.typ)。
3. 光标放在主文件中，按 `F1` 打开命令面板，搜索 `Typst Preview`，选择在编辑器内以幻灯片模式预览当前文件的命令。
4. 在左侧修改标题或正文，右侧预览会随输入更新。定稿后运行第 1 节的命令，即可更新仓库中的 PDF。[Tinymist 预览说明](https://myriad-dreamin.github.io/tinymist/frontend/vscode.html#preview-command)
