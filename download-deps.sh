#!/bin/zsh
# 一键下载第三方依赖（three.js / MediaPipe / 手势模型 / 字体），Mac/Linux 用
# 用法：在项目目录里执行  zsh download-deps.sh
# 已存在的文件会跳过，重复运行不会重复下载。

set -u
cd "$(dirname "$0")"

three='https://cdn.jsdelivr.net/npm/three@0.160.0'
mp='https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@0.10.14'

dl() { # $1=目标相对路径 $2=下载地址
  if [ -f "$1" ]; then
    echo "跳过（已存在）: $1"
  else
    mkdir -p "$(dirname "$1")"
    echo "下载: $1"
    curl -fL --retry 2 -o "$1" "$2" || { echo "  失败: $1（检查网络后重跑本脚本即可）"; rm -f "$1"; }
  fi
}

dl 'lib/three/three.module.js'                                   "$three/build/three.module.js"
dl 'lib/three/examples/jsm/postprocessing/EffectComposer.js'     "$three/examples/jsm/postprocessing/EffectComposer.js"
dl 'lib/three/examples/jsm/postprocessing/RenderPass.js'         "$three/examples/jsm/postprocessing/RenderPass.js"
dl 'lib/three/examples/jsm/postprocessing/ShaderPass.js'         "$three/examples/jsm/postprocessing/ShaderPass.js"
dl 'lib/three/examples/jsm/postprocessing/MaskPass.js'           "$three/examples/jsm/postprocessing/MaskPass.js"
dl 'lib/three/examples/jsm/postprocessing/Pass.js'               "$three/examples/jsm/postprocessing/Pass.js"
dl 'lib/three/examples/jsm/postprocessing/UnrealBloomPass.js'    "$three/examples/jsm/postprocessing/UnrealBloomPass.js"
dl 'lib/three/examples/jsm/postprocessing/OutputPass.js'         "$three/examples/jsm/postprocessing/OutputPass.js"
dl 'lib/three/examples/jsm/shaders/CopyShader.js'                "$three/examples/jsm/shaders/CopyShader.js"
dl 'lib/three/examples/jsm/shaders/LuminosityHighPassShader.js'  "$three/examples/jsm/shaders/LuminosityHighPassShader.js"
dl 'lib/three/examples/jsm/shaders/OutputShader.js'              "$three/examples/jsm/shaders/OutputShader.js"
dl 'lib/three/examples/jsm/environments/RoomEnvironment.js'      "$three/examples/jsm/environments/RoomEnvironment.js"
dl 'lib/three/examples/jsm/geometries/RoundedBoxGeometry.js'     "$three/examples/jsm/geometries/RoundedBoxGeometry.js"
dl 'lib/three/examples/jsm/utils/BufferGeometryUtils.js'         "$three/examples/jsm/utils/BufferGeometryUtils.js"
dl 'lib/mediapipe/vision_bundle.mjs'                             "$mp/vision_bundle.mjs"
dl 'lib/mediapipe/wasm/vision_wasm_internal.js'                  "$mp/wasm/vision_wasm_internal.js"
dl 'lib/mediapipe/wasm/vision_wasm_internal.wasm'                "$mp/wasm/vision_wasm_internal.wasm"
dl 'lib/mediapipe/wasm/vision_wasm_nosimd_internal.js'           "$mp/wasm/vision_wasm_nosimd_internal.js"
dl 'lib/mediapipe/wasm/vision_wasm_nosimd_internal.wasm'         "$mp/wasm/vision_wasm_nosimd_internal.wasm"
dl 'models/hand_landmarker.task'                                 'https://storage.googleapis.com/mediapipe-models/hand_landmarker/hand_landmarker/float16/1/hand_landmarker.task'
dl 'fonts/CormorantGaramond.woff2'                               'https://fonts.gstatic.com/s/cormorantgaramond/v21/co3bmX5slCNuHLi8bLeY9MK7whWMhyjYqXtK.woff2'
dl 'fonts/CormorantGaramond-Italic.woff2'                        'https://fonts.gstatic.com/s/cormorantgaramond/v21/co3ZmX5slCNuHLi8bLeY9MK7whWMhyjYrEtImSo.woff2'

echo ''
echo '完成。接下来运行  node server.js  然后打开  http://127.0.0.1:8983/index.html'
