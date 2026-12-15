# gesture christmas tree - local static server (pure PowerShell, multi-threaded)
$root = $PSScriptRoot
$port = 8983
$mime = @{
  '.html' = 'text/html; charset=utf-8'; '.js' = 'text/javascript; charset=utf-8'
  '.mjs' = 'text/javascript; charset=utf-8'; '.css' = 'text/css; charset=utf-8'
  '.json' = 'application/json; charset=utf-8'; '.png' = 'image/png'
  '.jpg' = 'image/jpeg'; '.jpeg' = 'image/jpeg'; '.webp' = 'image/webp'
  '.gif' = 'image/gif'; '.bmp' = 'image/bmp'; '.woff2' = 'font/woff2'
  '.woff' = 'font/woff'; '.task' = 'application/octet-stream'; '.mp4' = 'video/mp4'
  '.mp3' = 'audio/mpeg'; '.wav' = 'audio/wav'; '.ogg' = 'audio/ogg'; '.m4a' = 'audio/mp4'
  '.flac' = 'audio/flac'; '.wasm' = 'application/wasm'
}

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://127.0.0.1:$port/")
try { $listener.Start() } catch { exit 0 }  # already running: just exit
Write-Host "christmas tree server: http://127.0.0.1:$port/index.html"
Write-Host "keep this window open (minimize is fine); close it to stop"

# each request runs in its own PowerShell from a runspace pool, so one
# stalled browser connection can never freeze the whole server
$pool = [runspacefactory]::CreateRunspacePool(1, 8)
$pool.Open()
$jobs = New-Object System.Collections.ArrayList

$workerSource = @'
param($ctx, $root, $mime)
try {
  $url = [System.Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath)
  if ($url -eq '/') { $url = '/index.html' }
  $local = Join-Path $root ($url.TrimStart('/') -replace '/', '\')
  if (-not $local.StartsWith($root)) {
    $ctx.Response.StatusCode = 403
  } elseif (Test-Path $local -PathType Container) {
    if (-not $url.EndsWith('/')) {
      $ctx.Response.Redirect($url + '/')
    } else {
      # python http.server style listing, so index.html can find photos
      $links = (Get-ChildItem $local | Sort-Object Name | ForEach-Object {
        $n = $_.Name
        if ($_.PSIsContainer) { "<a href=`"$([uri]::EscapeDataString($n))/`">$n/</a>" }
        else { "<a href=`"$([uri]::EscapeDataString($n))`">$n</a>" }
      }) -join '<br>'
      $html = [System.Text.Encoding]::UTF8.GetBytes("<html><body>$links</body></html>")
      $ctx.Response.ContentType = 'text/html; charset=utf-8'
      $ctx.Response.OutputStream.Write($html, 0, $html.Length)
    }
  } elseif (Test-Path $local -PathType Leaf) {
    $ext = [System.IO.Path]::GetExtension($local).ToLower()
    if ($mime.ContainsKey($ext)) { $ctx.Response.ContentType = $mime[$ext] } else { $ctx.Response.ContentType = 'application/octet-stream' }
    $ctx.Response.Headers['Cache-Control'] = 'no-store'
    $bytes = [System.IO.File]::ReadAllBytes($local)
    $ctx.Response.ContentLength64 = $bytes.Length
    $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
  } else {
    $ctx.Response.StatusCode = 404
  }
} catch { }
try { $ctx.Response.OutputStream.Close() } catch { }
try { $ctx.Response.Close() } catch { }
'@

while ($listener.IsListening) {
  try { $ctx = $listener.GetContext() } catch { Start-Sleep -Milliseconds 200; continue }
  $ps = [powershell]::Create()
  $ps.RunspacePool = $pool
  [void]$ps.AddScript($workerSource).AddArgument($ctx).AddArgument($root).AddArgument($mime)
  $handle = $ps.BeginInvoke()
  [void]$jobs.Add(@{ ps = $ps; handle = $handle })
  # dispose finished workers so memory does not grow forever
  if ($jobs.Count -gt 40) {
    $done = @($jobs | Where-Object { $_.handle.IsCompleted })
    foreach ($j in $done) { try { $j.ps.EndInvoke($j.handle) } catch { }; $j.ps.Dispose(); [void]$jobs.Remove($j) }
  }
}
