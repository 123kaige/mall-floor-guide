#!/bin/sh
# 把新的单文件 HTML 复制为 index.html，提交并推送到 GitHub。
# 推送后 Actions 会自动部署 Pages，无需手动构建。
#
# 用法：
#   ./publish.sh /path/to/mall-floor-guide.html
#   ./publish.sh            # 默认使用 LECD 项目里的导览页
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$ROOT"

SRC="${1:-/Users/kaikai/Downloads/lec-risk-system/public/mall-floor-guide.html}"

if [ ! -f "$SRC" ]; then
  echo "找不到 HTML：$SRC"
  exit 1
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  echo "还没有配置 GitHub remote。"
  echo "请先在 VS Code 里 Publish to GitHub，或执行："
  echo "  git remote add origin https://github.com/你的用户名/你的仓库.git"
  echo "  git push -u origin main"
  exit 1
fi

SRC_ABS=$(CDPATH= cd -- "$(dirname -- "$SRC")" && pwd)/$(basename -- "$SRC")
if [ "$SRC_ABS" != "$ROOT/index.html" ]; then
  cp "$SRC" "$ROOT/index.html"
fi

git add index.html
if git diff --cached --quiet; then
  echo "index.html 没有变化，无需提交。"
  exit 0
fi

git commit -m "Update floor guide ($(date '+%Y-%m-%d %H:%M'))"
git push origin main

echo ""
echo "已推送。GitHub Actions 会自动部署，预览地址在："
echo "  https://$(git remote get-url origin | sed -E 's#.*github.com[:/]([^/]+)/([^/.]+).*#\\1.github.io/\\2/#')"
