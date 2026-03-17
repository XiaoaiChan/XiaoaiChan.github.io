#!/bin/bash
# 一键部署到 GitHub Pages（通过 aimy SOCKS5 代理）
# 用法：./deploy.sh [commit message]

MSG="${1:-🌸 更新}"
DIR="$(cd "$(dirname "$0")" && pwd)"

echo "📦 部署: $MSG"

# 确保 SOCKS5 代理在跑（通过 aimy）
if ! ss -tlnp | grep -q ':1080'; then
    echo "🔌 启动 aimy SOCKS5 代理..."
    ssh -fN -D 1080 "${AIMY_HOST:-aimy@your-server}"
    sleep 1
fi

cd "$DIR"
git config http.proxy "socks5h://127.0.0.1:1080"
git config user.email "85795404+XiaoaiChan@users.noreply.github.com"
git config user.name "XiaoaiChan"

git add -A
git commit -m "$MSG" 2>&1 || echo "（无新更改）"
git push origin main 2>&1

echo "✅ 完成！访问 https://xiaoaichan.github.io"
