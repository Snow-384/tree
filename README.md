# 一树星光 · 手势交互圣诞树（Pages 部署版）

> 对着摄像头握拳，圣诞树在掌心聚拢；张开手，散成漫天星尘。
> 四套配色：鎏金 / 星夜 / 经典 / 冰雪。

这个目录是 [wangxj26/starlit-christmas-tree](https://github.com/wangxj26/starlit-christmas-tree)
重新整理过的版本，改动只有三点：

1. 原来跑在 `site/` 子目录里的内容提到仓库根目录，Pages 打开就是版本选择页，不用再多跳一层；
2. 内置的 GitHub Actions 工作流 `path` 从 `./site` 改成 `.`；
3. 补了这份说明。

运行代码本身没有做任何修改。

---

## 一、在 Windows 上本地跑（最快，不用装任何东西）

双击 **`start.bat`**。

它会用 Windows 自带的 PowerShell 起一个本地服务器（不依赖 Python / Node），
然后自动打开浏览器到 `http://127.0.0.1:8777/`。关掉那个黑色窗口服务器就停了。

想直接进某一个配色，双击对应的 `start-gold.bat` / `start-dream.bat` /
`start-classic.bat` / `start-ice.bat` 也行。

> **不要直接双击 html 文件。** `file://` 协议下 ES Module 会被浏览器拦截，
> 摄像头也不能用。页面会给你一句提示，但那棵树是出不来的。

如果 8777 端口被占用，命令行里执行：

```
powershell -NoProfile -ExecutionPolicy Bypass -File serve.ps1 -Port 9000
```

## 二、部署到 GitHub Pages

纯静态站点，没有构建步骤，两种方式任选。

### 方式 A：交给分支（最简单，推荐）

1. 在 GitHub 新建一个仓库，比如 `xmas-tree`，**不要**勾选自动生成 README；
2. 把本目录里的**所有内容**上传上去（网页上传或 `git push` 都可以）；
3. 进仓库 **Settings → Pages**，`Source` 选 **Deploy from a branch**，
   分支选 `main`，目录选 **`/ (root)`**，保存；
4. 等 1～2 分钟，访问：

   ```
   https://你的用户名.github.io/xmas-tree/
   ```

### 方式 B：用内置的 Actions 工作流

仓库里已经有 `.github/workflows/deploy-pages.yml`。推上去之后去
**Settings → Pages → Source** 选 **GitHub Actions** 即可，
之后每次 push 到 `main` 都会自动重新部署。

两种方式别同时开，选一个就行。

### 部署完要注意的两件事

- **摄像头只有 `https://` 和 `localhost` 才能用。** 部署到 Pages 之后地址是 https，
  所以没问题；第一次进会弹出授权，点了允许才有手势控制。
  拒绝授权、或者没有摄像头，会自动降级成鼠标 / 触屏操作，树照常显示。
- **国内访问 `*.github.io` 经常不稳。** 如果发给别人打不开，可以把这个目录原样
  传到 Cloudflare Pages、Netlify、或者腾讯云静态网站托管，都是一样的纯静态文件，
  不需要改任何代码。

## 三、自定义

**换配色**：`index.html` 里有一个 `THEMES` 数组，首页四张卡片由它渲染。
复制一个配色页面（比如 `dream-gold.html`），改里面的色板和光晕参数，
再往 `THEMES` 里加一条记录，刷新首页就有新卡片，编号自动顺延。

**调粒子/镜头**：每个配色 html 的 `<script type="module">` 顶部有参数区，
粒子数、相机距离、聚散速度都在那儿。

**填祝福语 / 传照片**：进任意一个配色页面后，在 `setup-screen` 那个初始化页里填，
三项都可以跳过直接进。注意这些内容只存在当前这次打开的页面内存里，
刷新或换设备就要重新传一次——项目没有做持久化，所以别人打开你的链接看到的还是默认画面。

## 四、操作速查

| 手势 | 效果 |
| --- | --- |
| ✊ 握拳 | 粒子聚合成圣诞树 |
| 🖐 张开五指 | 散开成星尘 |
| 👋 移动手掌 | 散开状态下旋转 / 俯仰视角 |
| 👌 拇指食指捏合 | 抓取一张照片放大，张手退出 |
| `H` | 隐藏 / 显示全部界面 |
| `D` | 显示 / 隐藏手势诊断面板 |

手势不灵敏多半是取景问题：手抬到胸口高度、距镜头 40～70cm、掌心正对摄像头，
光线别太暗。按 `D` 能看到实时识别状态。

## 五、许可

Apache License 2.0，见 [LICENSE](LICENSE)。
本项目派生自 [echoezy9527/christmas-tree-generated-by-gemini-3](https://github.com/echoezy9527/christmas-tree-generated-by-gemini-3)，
上游归属与二次开发说明见 [NOTICE](NOTICE)。**转发或改成自己的版本时请保留这两个文件**，
这是 Apache-2.0 的要求。

第三方组件：three.js（MIT）、@mediapipe/tasks-vision（Apache-2.0）、
Cinzel 字体（SIL Open Font License 1.1），都已放在 `vendor/` 里，断网也能跑。
