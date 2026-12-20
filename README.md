# Anke Wang 的个人学术主页（as-folio）

基于 [Astro 6](https://astro.build) 与 [as-folio v2.0.1](https://github.com/dadangnh/as-folio) 的个人学术网站，已配置部署到 GitHub Pages：

**站点地址：<https://anke-w-res.github.io>**

> **内容状态**：姓名 `Anke Wang`、研究方向与首页简介已根据原线上主页整理；邮箱、头像、完整 CV、论文和项目尚待补充；教学页已放入可编辑的课程模板。当前页面不会展示 `your-email@example.com` 等无效邮箱。

## 当前已完成

- **模板与依赖**：as-folio v2.0.1，Astro 6、Tailwind CSS v4、TypeScript strict；依赖已安装，`yarn.lock` 保留。
- **可复现的 Yarn**：Yarn 4.13.0 固定在 `.yarn/releases/yarn-4.13.0.cjs`，由 `./scripts/yarn.sh` 调用，不依赖全局 Yarn 或 Corepack。Yarn 缓存位于项目内 `.yarn/global/`。
- **站点身份**：`src/config/site.ts` 已设置 Anke Wang、Robotics and Artificial Intelligence 方向、GitHub 账号 `anke-w-res`、导航和基础功能；演示人物 Albert Einstein、Linus Torvalds、Dadang NH 的内容已移除。
- **学术简介**：`src/data/about.mdx` 已写入机器人、机器学习、多机器人系统、世界模型与表征学习、智能控制等现有公开信息，以及 HITsz 本科与 NTU 硕士教育经历。
- **学术模块**：已保留并挂到导航的首页、论文、项目、教学、博客、简历；书单、成员、GitHub 仓库页面仍可用，但尚未放入导航。
- **基础内容**：欢迎文章、首条动态、课程模板、占位 CV（RenderCV YAML 与 JSONResume 两种格式）、空论文库均已准备好，且没有任何虚构的论文、项目或履历。
- **基础功能**：暗色模式、Pagefind 站内搜索、RSS、站点地图、Open Graph 默认分享图、Markdown/MDX、KaTeX 数学公式。评论、统计、订阅邮件、Google Calendar 均未启用。
- **部署配置**：`.env` 与 GitHub Pages 工作流均指向 `https://anke-w-res.github.io`（根路径）；工作流放在 `.github/workflows/deploy.yml`，推送到 `main` 后自动构建并发布。
- **品牌素材**：默认分享图与 favicon 已更新为 Anke Wang 版本；头像目前是通用人物剪影占位图，`.env`、构建产物和 Yarn 缓存已加入 `.gitignore`。
- **已修复的模板问题**：RSS 社交图标改指向实际存在的 `/rss.xml`；补上模板缺失的 `favicon.ico`；GitHub Pages 不再使用模板作者的域名或 `/as-folio` 子路径；GitHub Pages 构建不再尝试自动提交 citation 文件。

## 快速开始

要求 **Node.js 24 或更高版本**（本项目已在 Node 26 与 Yarn 4.13.0 下验证）。

```bash
# 安装锁定版本的依赖
./scripts/yarn.sh install --immutable

# 本地开发（默认 http://localhost:4321）
./scripts/yarn.sh dev --host 127.0.0.1

# 生产构建（含 Pagefind 搜索索引）
./scripts/yarn.sh build

# 本地预览构建结果
./scripts/yarn.sh preview --host 127.0.0.1

# 代码检查与测试
./scripts/yarn.sh test:types
./scripts/yarn.sh lint:ci
./scripts/yarn.sh test
```

本机 Node 26 没有全局 `corepack`/`yarn`，所以请使用 `./scripts/yarn.sh`；它等价于运行 `node .yarn/releases/yarn-4.13.0.cjs`，并默认关闭 Astro 遥测。

## 后续完善清单

1. **邮箱与社交链接** — 编辑 [`src/config/site.ts`](src/config/site.ts)，目前 `author.email` 为空、`socials.email` 为 `undefined`，为避免展示占位邮箱而隐藏。按需补充 `scholar_userid`、`orcid_id` 等；GitHub 已设置为 `anke-w-res`。
2. **个人简介与单位** — 在 [`src/data/about.mdx`](src/data/about.mdx) 确认或补充所在单位、职位、教育经历、招生/合作信息等；目前已有 HITsz 本科与 NTU 硕士信息。
3. **头像** — 用正方形头像替换 [`public/assets/img/prof_pic.svg`](public/assets/img/prof_pic.svg)（建议至少 400×400）。如果改用了其他文件名或扩展名，同时更新 `author.avatar` 和 `ProfilePhoto` 的 fallback 路径。
4. **论文** — 在 [`src/data/papers.bib`](src/data/papers.bib) 中按 BibTeX 添加条目；`selected = {true}` 的条目会显示在首页。合作者链接在 [`src/data/coauthors.yml`](src/data/coauthors.yml)，期刊缩写映射在 [`src/data/venues.yml`](src/data/venues.yml)，论文引用数由 [`scripts/update-citations.ts`](scripts/update-citations.ts) 自动获取。支持的展示字段见 [`CUSTOMIZE.md`](CUSTOMIZE.md)。
5. **简历** — 默认读取 [`src/data/cv.yml`](src/data/cv.yml)（RenderCV 格式）；目前只有姓名、方向与摘要，教育/工作经历为空。若想使用 JSONResume，编辑 [`src/data/resume.json`](src/data/resume.json) 并把 `site.cv.format` 改成 `'jsonresume'`。如需下载 PDF，把文件放到 `public/assets/pdf/`，设置 `site.cv.pdfPath` 和 `site.socials.cv_pdf`。
6. **教学** — 教学页已有一份可编辑的示例：[`src/content/teaching/course-template.md`](src/content/teaching/course-template.md)。改写标题、课程代码、学期、单位和正文，或复制为多份 `.md` 文件即可新增课程；发布前记得删除 Template 提示文字。
7. **文章与其他内容** — 分别放在 `src/content/posts/`、`src/content/projects/`、`src/content/books/`、`src/content/people/`、`src/content/announcements/`。书单、成员、GitHub 仓库要出现在导航里，请编辑 `site.navbar.items`；GitHub 仓库还要在 [`src/data/repositories.yml`](src/data/repositories.yml) 填用户名/仓库并打开对应开关。
8. **品牌素材（可选）** — 若更换姓名，请同步更新 [`public/favicon.svg`](public/favicon.svg)、[`public/assets/img/og-default.svg`](public/assets/img/og-default.svg) 并重新生成 `favicon.ico` 与 `og-default.png`。当前分享图与 favicon 已是 Anke Wang 版本。
9. **可选集成** — `site.ts` 内已预留 Giscus、Disqus、GA4、Pirsch、OpenPanel、Cronitor、Loops 新闻邮件等配置，默认全部关闭。

### 内容文件速查

| 想改什么                                   | 文件                                                                  |
| ------------------------------------------ | --------------------------------------------------------------------- |
| 标题、简介、社交链接、导航、主题、功能开关 | `src/config/site.ts`                                                  |
| 首页个人简介                               | `src/data/about.mdx`                                                  |
| 头像 / 默认分享图                          | `public/assets/img/prof_pic.svg` / `public/assets/img/og-default.png` |
| 论文与合作者                               | `src/data/papers.bib` / `src/data/coauthors.yml`                      |
| 简历（默认 / 备选）                        | `src/data/cv.yml` / `src/data/resume.json`                            |
| 博客、项目、教学、动态                     | `src/content/posts/`、`projects/`、`teaching/`、`announcements/`      |
| 书单、成员                                 | `src/content/books/`、`src/content/people/`                           |
| 部署 URL / 子路径                          | `.env`（本地）或 GitHub Actions 变量                                  |
| GitHub Pages 工作流                        | `.github/workflows/deploy.yml`                                        |

## 部署到 GitHub Pages

- **仓库**：<https://github.com/anke-w-res/anke-w-res.github.io>
- **站点**：<https://anke-w-res.github.io>
- **发布方式**：GitHub Actions（`main` 分支推送触发）

仓库名是 `<owner>.github.io`，因此工作流会自动得到 `ASTRO_SITE=https://anke-w-res.github.io`、根路径 `/`。`.env` 也设置为同一地址，所以本地执行 `build` 得到的 canonical、RSS、sitemap 与分享图 URL 都是线上地址。

日常发布只需：

```bash
./scripts/yarn.sh test:types
./scripts/yarn.sh lint:ci
./scripts/yarn.sh test
./scripts/yarn.sh build
git add .
git commit -m "feat: update academic homepage"
git push
```

也可以在 GitHub 仓库的 **Actions → Deploy to GitHub Pages → Run workflow** 手动触发。无需在仓库设置里手动改 `ASTRO_SITE` / `ASTRO_BASE`。

如果以后改用自定义域名，请在 **Settings → Secrets and variables → Actions → Variables** 设置 `ASTRO_SITE` / `ASTRO_BASE`，并在 Pages 设置里配置域名。`ASTRO_SITE` 只写协议 + 域名（不带末尾 `/` 或仓库路径）。常见组合：

- 自定义域名部署在根路径（例如 `https://example.org`）：`ASTRO_SITE=https://example.org`，`ASTRO_BASE=/`。这里要明确设为 `/`，不能留空；留空时工作流会按普通项目仓库推导成 `/<repo-name>`。
- 自定义域名部署在子路径（例如 `https://example.org/site`）：`ASTRO_SITE=https://example.org`，`ASTRO_BASE=/site`。

其他平台（Netlify、Vercel、GitLab Pages）的配置文件已保留并改用本地 Yarn 脚本，但需要在对应平台设置真实的 `ASTRO_SITE` / `ASTRO_BASE`；GitLab 配置里的 URL 目前是示例值。

## 验证记录

```text
./scripts/yarn.sh test:types → 0 errors（上游模板的 329 个 hints）
./scripts/yarn.sh lint:ci    → 通过
./scripts/yarn.sh test       → 6 个测试文件，80 个用例通过
./scripts/yarn.sh build      → 16 个页面，Pagefind 索引 16 页
./scripts/yarn.sh preview    → 主要页面与资源返回 200，未知路径返回 404
```

已用 Chrome 无头浏览器检查桌面端/移动端布局、暗色模式切换、移动菜单与 Pagefind 搜索。

项目、教学、书单、成员集合目前为空。构建时 Astro 的 glob loader 会打印 `No files found` / `collection ... is empty` 诊断；这是空集合提示，不影响构建退出码，添加第一项内容后会消失。

## 上游文档与许可

- [`CUSTOMIZE.md`](CUSTOMIZE.md)：完整的 as-folio 自定义说明（内容字段、评论、统计、主题等）。
- [`QUICKSTART.md`](QUICKSTART.md)：上游五分钟快速开始；其中命令请用本目录的 `./scripts/yarn.sh` 代替 `yarn`。
- [`LICENSE`](LICENSE)：MIT，版权归 as-folio 作者 Dadang NH。
- 上游项目：[dadangnh/as-folio](https://github.com/dadangnh/as-folio)，当前模板版本 v2.0.1。
