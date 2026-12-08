# 星汇广场 · 楼层导览（GitHub Pages）

**在线预览：** https://123kaige.github.io/mall-floor-guide/  
**仓库：** https://github.com/123kaige/mall-floor-guide

这是给 **单文件 HTML 楼层导览页** 准备的最小 GitHub Pages 仓库。

- `index.html`：楼层导览工具（纯 HTML/CSS/JS，无外部依赖）
- `.github/workflows/deploy-pages.yml`：推送到 GitHub 后自动发布 Pages
- `publish.sh`：把新生成的 HTML 换成 `index.html`，自动 commit + push

![Deploy](https://github.com/123kaige/mall-floor-guide/actions/workflows/deploy-pages.yml/badge.svg)

## 一、第一次发布

### 方式 A：VS Code（最简单）

1. 用 VS Code 打开这个文件夹：
   `/Users/kaikai/Downloads/mall-floor-guide-pages`
2. 左侧「源代码管理」→ **Publish to GitHub**
3. 选择 **Public**（免费 GitHub Pages 需要公开仓库）
4. 仓库名例如 `mall-floor-guide`
5. 发布后打开仓库 → **Settings → Pages**
6. 把 **Build and deployment → Source** 设为 **GitHub Actions**
7. 打开 **Actions**，选择 **Deploy mall floor guide to GitHub Pages**，点 **Run workflow** 或等下一次 push

> 首次必须在 Settings → Pages 里把 Source 设为 **GitHub Actions**。之后每次 push 都会自动部署，无需再设置。

### 方式 B：命令行

先在 GitHub 网页新建一个 **Public** 仓库（不要勾选 README），然后：

```bash
cd /Users/kaikai/Downloads/mall-floor-guide-pages
git remote add origin https://github.com/你的用户名/你的仓库名.git
git push -u origin main
```

## 二、自动部署地址

稳定预览地址：

```text
https://你的用户名.github.io/你的仓库名/
```

每次 push 到 `main`，Actions 会自动：

1. 扫描仓库根目录的 HTML
2. 优先使用 `index.html`
3. 如果新上传了别的 HTML，会选**最近一次提交的 HTML**作为首页
4. 上传 Pages artifact
5. 部署并更新预览链接

打开仓库的 **Actions → Deploy mall floor guide to GitHub Pages** 可看到每次部署的预览地址和日志。

## 三、以后怎么更新

### 方法 1：一条命令

```bash
cd /Users/kaikai/Downloads/mall-floor-guide-pages

# 传新生成的 HTML（会复制成 index.html、commit、push）
./publish.sh /path/to/新导览页.html
```

### 方法 2：直接替换

把新 HTML 命名为 `index.html` 覆盖仓库里的文件，然后 commit + push 即可。

### 方法 3：GitHub 网页上传

在 GitHub 仓库页面 **Add file → Upload files**，上传新的 HTML 并 Commit；  
workflow 会自动选择最近提交的 HTML 作为首页并重新部署。

## 四、注意事项

- GitHub Pages 是**静态托管**：这个导览页的编辑数据保存在浏览器 `localStorage`，不会上传到 GitHub。
- 需要多人共享同一份布局时，用页面里的「导出布局」生成 JSON，再在目标浏览器导入/维护。
- 免费账户的 Pages 通常要求仓库为 **Public**。如果楼层图属于敏感资料，请勿发布到公开 Pages，建议改用内网服务器（见 LECD 项目的 `docs/DEPLOY.md`）。
- 自定义域名：Settings → Pages → Custom domain。
- 如果 Actions 报 `Pages is not enabled` / `Get Pages site failed`，去 Settings → Pages 把 Source 设为 **GitHub Actions** 后重新运行 workflow。

## 五、文件结构

```text
mall-floor-guide-pages/
├── index.html
├── publish.sh
├── .nojekyll
├── README.md
└── .github/
    └── workflows/
        └── deploy-pages.yml
```
