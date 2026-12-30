# 薄荷星糖 · Mint Spark

一套带粉色四角星的 Windows 鼠标指针。日间版用深青描边，适合浅色界面。夜间版用浅薄荷描边，适合深色界面。

**[下载 Windows 指针包](https://github.com/GuyueHermit/MintSpark/releases/latest/download/MintSpark-Windows.zip)**　·　[下载离线试用页](https://github.com/GuyueHermit/MintSpark/releases/latest/download/MintSpark-Try.html)　·　[查看所有版本](https://github.com/GuyueHermit/MintSpark/releases)

![两种配色的主箭头、链接手形、后台运行和忙碌动画等指针](Preview.gif)

## 安装

1. 下载 `MintSpark-Windows.zip`，全部解压后打开 `MintSpark` 文件夹。
2. 双击 [Install.cmd](Install.cmd)。它只为当前用户添加两套方案，保留当前选中的指针。
3. 在 **鼠标属性 → 指针 → 方案** 中选择 **Mint Spark - Day** 或 **Mint Spark - Night**，点 **应用**。

如果窗口没有自动打开，按 `Win + R`，输入 `main.cpl` 并回车，再切换到“指针”选项卡。两套配色可以在这里手动切换。

**只换主箭头**也可以。把 [Day](Day) 或 [Night](Night) 文件夹保存到固定位置，在“指针”选项卡中选中“正常选择”，点“浏览”，选择 `01-Normal.cur`。喜欢双星或素色版本，可以改选 `Extras` 里的 `18-Stars.cur` 或 `19-Simple.cur`。

## 指针一览

每套含 17 个 Windows 标准状态。下图每组最下方的 8 款是备选样式，供手动替换或在支持自定义指针的应用中使用。

![薄荷星糖全套指针，日间版在上，夜间版在下](Preview.png)

| 内容 | 使用方式 |
| --- | --- |
| 动画 | “后台运行”和“忙”各有 36 帧，每 1.2 秒循环一次。需要静态版时选用对应配色的 `Static` 文件夹里的同编号指针。 |
| 尺寸 | 每个指针内含 32、40、48、56、64、80、96、128 像素共 8 档图像。 |
| 试用 | 用浏览器打开下载的 HTML 文件或包内的 `Try.html`，可切换底色与尺寸、点击标记落点、用铅笔试画。试用页离线运行，不会更改系统设置。 |
| 图稿 | [Artwork](Artwork) 提供 SVG 与 128 × 128 透明 PNG，动画附首帧图稿。[文件索引](Artwork/Index.csv) 列出了 32 像素下的点击位置。 |

## 恢复与卸载

在“鼠标属性 → 指针”中选回原来的方案并点“应用”。如果用过安装脚本，再双击 [Uninstall.cmd](Uninstall.cmd) 移除两套方案及其文件。手动安装的用户可在切换方案后删除自定义方案和对应文件。

脚本将文件复制到 `%LOCALAPPDATA%\MintSpark\Pointers`，并在 `HKEY_CURRENT_USER\Control Panel\Cursors\Schemes` 中添加两个方案。详见[使用说明](使用说明.txt)。
