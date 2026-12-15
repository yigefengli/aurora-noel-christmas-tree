# Aurora Noël · 手势圣诞树相册（音乐增强版）

一个用手势控制的 3D 粒子圣诞树网页：对着摄像头张开手掌，圣诞树炸开成满天星河；握拳收回成树；捏合手指，离手最近的照片翻转着飞到眼前。

本仓库是 [boss-chang2026/gesture-christmas-tree](https://github.com/boss-chang2026/gesture-christmas-tree) 的二次创作，在原版基础上加了音乐与剧情彩蛋，并把全部第三方依赖本地化（断网也能跑）。

## 效果图

![圣诞树](docs/screenshots/01-tree.jpg)

| 张开手掌：绽放 | 捏合：照片翻转飞到眼前 |
| --- | --- |
| ![绽放](docs/screenshots/02-bloom.jpg) | ![选中照片](docs/screenshots/04-pick.jpg) |

## 这个版本新增了什么

- 🎵 **双曲目背景音乐**：平时循环一首；点右上角落下的木牌，圣诞老人驾驯鹿雪橇划过夜空，同时切换成第二首从头唱，之后一直保持（附开屏门——浏览器拦截自动播放时，点一下门即可带音乐进入）
- 🛷 **木牌 · 雪橇 · 读信**：树绽放 5 秒后木牌从画面顶部落下；点木牌触发雪橇飞行，随后一封信落到面前，拖动可以"擦开"信纸上的霜
- 📦 **依赖全本地化**：three.js、MediaPipe、手势模型、字体全部走本地 `lib/`，不再依赖 CDN，国内网络直接用
- 🚀 **一键启动**：Windows 双击 `打开圣诞树.bat`（自动放开音乐自动播放限制），macOS 双击 `打开圣诞树.command`

## 快速开始

```bash
# 1. 下载第三方依赖（约 28MB，只需一次；已存在会自动跳过）
#    Windows：
powershell -ExecutionPolicy Bypass -File 下载依赖.ps1
#    macOS / Linux：
zsh download-deps.sh

# 2. 启动本地服务（摄像头和读取照片文件夹必须通过 http 访问，双击 HTML 不行）
node server.js        # 任何装了 Node 的系统都行，无需安装依赖
#    或 Windows：直接双击  打开圣诞树.bat

# 3. 打开 http://127.0.0.1:8983/index.html ，允许使用摄像头
```

> 摄像头画面只在本机做手势识别，不显示、不上传。

## 玩法

| 操作 | 效果 |
| --- | --- |
| 🖐 张开手掌 | 圣诞树绽放成粒子星河 |
| ✊ 握拳 | 收回成树 |
| 🤏 捏合 | 选中离手最近的照片，翻转放大；松开放回 |
| 🪵 点木牌 | 雪橇划过 + 切换音乐 + 读信 |
| 鼠标 | 拖动旋转 · 滚轮缩放 · 按住绽放 · 点照片查看 |
| 键盘 | S 绽放 · T 合树 · 空格按住绽放 · M 音乐开关 · R / L 切换左右手 |

**只认一只手**：右下角可以选"左手 / 右手"，默认右手。另一只手出现在画面里也不会抢走控制。

## 放你自己的照片

- 把照片放进 `照片/` 文件夹（可再放一层子文件夹），刷新页面按文件名顺序装进相框；
- 或直接把照片拖进页面，或点右侧"回忆相册"。

`照片/` 已加入 `.gitignore`，你的照片不会被提交。

## 换音乐

歌曲文件有版权，**不随仓库分发**。把你喜欢的歌放进 `音乐/` 文件夹并对上文件名即可，详见 [音乐/README.md](音乐/README.md)。

## 改祝福名字

点"编辑名字"就能改，浏览器会记住。也可以在网址后面带上名字：`index.html?name=小明`。

## 技术

- [Three.js](https://threejs.org/) r160：粒子着色器、泛光后期、环境反射的银色相框（本地化在 `lib/three/`）
- [MediaPipe Hand Landmarker](https://ai.google.dev/edge/mediapipe/solutions/vision/hand_landmarker)：双手检测、左右手位置锁定（本地化在 `lib/mediapipe/`）
- 背景全部程序生成：夜空、弯月、极光、低多边形雪山、松林、雪地、飘雪
- `server.js`：Node 内置模块写的零依赖静态服务器；`server.ps1`：PowerShell 版

## 许可与致谢

- 本仓库代码采用 [MIT](LICENSE) 许可；原作者 **boss-chang2026**，原仓库 [gesture-christmas-tree](https://github.com/boss-chang2026/gesture-christmas-tree)，感谢开源。
- 字体 Cormorant Garamond 采用 SIL Open Font License，见 [fonts/OFL.txt](fonts/OFL.txt)。
- 手势模型来自 Google MediaPipe（Apache-2.0），不随仓库分发。
- 背景音乐由使用者自备，请使用你有权使用的歌曲。
