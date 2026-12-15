# 一键下载第三方依赖（three.js / MediaPipe / 手势模型 / 字体）
# 用法：右键“用 PowerShell 运行”，或在项目目录里执行  powershell -ExecutionPolicy Bypass -File 下载依赖.ps1
# 已存在的文件会跳过，重复运行不会重复下载。

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root

$three = 'https://cdn.jsdelivr.net/npm/three@0.160.0'
$mp    = 'https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@0.10.14'

# 目标相对路径 = 下载地址
$files = [ordered]@{
  'lib/three/three.module.js'                                      = "$three/build/three.module.js"
  'lib/three/examples/jsm/postprocessing/EffectComposer.js'        = "$three/examples/jsm/postprocessing/EffectComposer.js"
  'lib/three/examples/jsm/postprocessing/RenderPass.js'            = "$three/examples/jsm/postprocessing/RenderPass.js"
  'lib/three/examples/jsm/postprocessing/ShaderPass.js'            = "$three/examples/jsm/postprocessing/ShaderPass.js"
  'lib/three/examples/jsm/postprocessing/MaskPass.js'              = "$three/examples/jsm/postprocessing/MaskPass.js"
  'lib/three/examples/jsm/postprocessing/Pass.js'                  = "$three/examples/jsm/postprocessing/Pass.js"
  'lib/three/examples/jsm/postprocessing/UnrealBloomPass.js'       = "$three/examples/jsm/postprocessing/UnrealBloomPass.js"
  'lib/three/examples/jsm/postprocessing/OutputPass.js'            = "$three/examples/jsm/postprocessing/OutputPass.js"
  'lib/three/examples/jsm/shaders/CopyShader.js'                   = "$three/examples/jsm/shaders/CopyShader.js"
  'lib/three/examples/jsm/shaders/LuminosityHighPassShader.js'     = "$three/examples/jsm/shaders/LuminosityHighPassShader.js"
  'lib/three/examples/jsm/shaders/OutputShader.js'                 = "$three/examples/jsm/shaders/OutputShader.js"
  'lib/three/examples/jsm/environments/RoomEnvironment.js'         = "$three/examples/jsm/environments/RoomEnvironment.js"
  'lib/three/examples/jsm/geometries/RoundedBoxGeometry.js'        = "$three/examples/jsm/geometries/RoundedBoxGeometry.js"
  'lib/three/examples/jsm/utils/BufferGeometryUtils.js'            = "$three/examples/jsm/utils/BufferGeometryUtils.js"
  'lib/mediapipe/vision_bundle.mjs'                                = "$mp/vision_bundle.mjs"
  'lib/mediapipe/wasm/vision_wasm_internal.js'                     = "$mp/wasm/vision_wasm_internal.js"
  'lib/mediapipe/wasm/vision_wasm_internal.wasm'                   = "$mp/wasm/vision_wasm_internal.wasm"
  'lib/mediapipe/wasm/vision_wasm_nosimd_internal.js'              = "$mp/wasm/vision_wasm_nosimd_internal.js"
  'lib/mediapipe/wasm/vision_wasm_nosimd_internal.wasm'            = "$mp/wasm/vision_wasm_nosimd_internal.wasm"
  'models/hand_landmarker.task'                                    = 'https://storage.googleapis.com/mediapipe-models/hand_landmarker/hand_landmarker/float16/1/hand_landmarker.task'
  'fonts/CormorantGaramond.woff2'                                  = 'https://fonts.gstatic.com/s/cormorantgaramond/v21/co3bmX5slCNuHLi8bLeY9MK7whWMhyjYqXtK.woff2'
  'fonts/CormorantGaramond-Italic.woff2'                           = 'https://fonts.gstatic.com/s/cormorantgaramond/v21/co3ZmX5slCNuHLi8bLeY9MK7whWMhyjYrEtImSo.woff2'
}

$ok = 0; $skip = 0; $fail = 0
foreach ($rel in $files.Keys) {
  $dest = Join-Path $root ($rel -replace '/', [IO.Path]::DirectorySeparatorChar)
  if (Test-Path $dest) { Write-Host "跳过（已存在）: $rel"; $skip++; continue }
  New-Item -ItemType Directory -Force -Path (Split-Path $dest) | Out-Null
  Write-Host "下载: $rel"
  try {
    Invoke-WebRequest -Uri $files[$rel] -OutFile $dest -UseBasicParsing -TimeoutSec 120
    $ok++
  } catch {
    Write-Host "  失败: $($_.Exception.Message)" -ForegroundColor Red
    if (Test-Path $dest) { Remove-Item $dest -Force }
    $fail++
  }
}
Write-Host ""
Write-Host "完成：新下载 $ok 个，跳过 $skip 个，失败 $fail 个"
if ($fail -gt 0) { Write-Host '有失败的文件，检查网络后重新运行本脚本即可（已下载的会自动跳过）' -ForegroundColor Yellow }
