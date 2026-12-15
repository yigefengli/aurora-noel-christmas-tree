# 手势模型

页面会先找本目录下的 `hand_landmarker.task`，找不到再去 Google 的地址在线加载。
国内网络访问 Google 不稳定，建议先下载到本目录：

```bash
curl -L -o models/hand_landmarker.task https://storage.googleapis.com/mediapipe-models/hand_landmarker/hand_landmarker/float16/1/hand_landmarker.task
```

模型来自 Google MediaPipe（Apache-2.0）。
