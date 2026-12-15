// 手势圣诞树相册 · 本地静态服务器（Node 内置模块，无需安装依赖）
// 用法: node server.js  然后打开 http://127.0.0.1:8983/index.html
const http = require('http');
const fs = require('fs');
const path = require('path');

const PORT = 8983;
const ROOT = __dirname;
const MIME = {
  '.html': 'text/html; charset=utf-8',
  '.js': 'text/javascript; charset=utf-8',
  '.mjs': 'text/javascript; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.png': 'image/png', '.jpg': 'image/jpeg', '.jpeg': 'image/jpeg',
  '.webp': 'image/webp', '.gif': 'image/gif', '.bmp': 'image/bmp',
  '.woff2': 'font/woff2', '.woff': 'font/woff',
  '.task': 'application/octet-stream',
  '.wasm': 'application/wasm',
  '.mp4': 'video/mp4',
  '.flac': 'audio/flac', '.mp3': 'audio/mpeg', '.wav': 'audio/wav', '.m4a': 'audio/mp4'
};

http.createServer((req, res) => {
  const url = decodeURIComponent(req.url.split('?')[0]);
  let file = path.join(ROOT, url === '/' ? 'index.html' : url);
  if (!file.startsWith(ROOT)) { res.writeHead(403); res.end('forbidden'); return; }

  let stat = null;
  try { stat = fs.statSync(file); } catch { }
  if (stat && stat.isDirectory()) {
    // 目录列表：模拟 python -m http.server 的 HTML 输出格式，供页面解析照片文件
    if (!url.endsWith('/')) { res.writeHead(301, { Location: url + '/' }); res.end(); return; }
    let items = [];
    try { items = fs.readdirSync(stat ? file : ROOT, { withFileTypes: true }); } catch { }
    const links = items.sort((a, b) => a.name.localeCompare(b.name)).map(it =>
      it.isDirectory() ? `<a href="${encodeURIComponent(it.name)}/">${it.name}/</a>` : `<a href="${encodeURIComponent(it.name)}">${it.name}</a>`
    );
    res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
    res.end('<html><body>' + links.join('<br>') + '</body></html>');
    return;
  }

  fs.readFile(file, (err, data) => {
    if (err) {
      res.writeHead(404, { 'Content-Type': 'text/plain; charset=utf-8' });
      res.end('404 not found');
      return;
    }
    res.writeHead(200, { 'Content-Type': MIME[path.extname(file).toLowerCase()] || 'application/octet-stream', 'Cache-Control': 'no-store' });
    res.end(data);
  });
}).on('error', (e) => {
  if (e.code === 'EADDRINUSE') { console.log('服务器已在运行，无需重复启动'); process.exit(0); }
  console.error(e); process.exit(1);
}).listen(PORT, '127.0.0.1', () => {
  console.log(`圣诞树已启动: http://127.0.0.1:${PORT}/index.html`);
  console.log('这个窗口关掉了圣诞树就停止，可以最小化不用管');
});
