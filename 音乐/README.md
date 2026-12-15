# 放你自己的音乐

页面默认配了两首圣诞歌，但歌曲文件有版权，**不随仓库分发**。把你喜欢的歌放进这个文件夹，文件名保持一致即可：

| 文件名 | 什么时候播放 |
| --- | --- |
| `Jingle Bell Rock.flac` | 平时循环的背景音乐（页面一打开那首） |
| `Mariah Carey - All I Want for Christmas Is You.flac` | 点了右上角木牌之后，从头播放并一直保持 |

支持 `.flac` / `.mp3` / `.wav` / `.m4a`，用 mp3 也行——把代码里两行 `new Audio('音乐/...')` 的文件名改成你的就行（在 `index.html` 里搜 `new Audio`）。

音量在 `index.html` 里 `bgm.volume = .45` 这一行调。
