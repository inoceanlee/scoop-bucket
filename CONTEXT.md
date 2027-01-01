# 自用 Scoop 清单仓库 — 上下文

## 项目目标

维护自用软件的 Scoop 清单。输入是上游发版和官网配置。经过 GitHub Actions 定时跟版。判断是上游版本是否更新。结果是本机按名安装升级。

## 用户约束

- 改完就推送到 GitHub 远端 `inoceanlee/scoop-bucket`，推送属于交付，不再另行确认。（来源：用户明确，校验：2026-12-14）
- 个人维护的仓库，按 skills 默认统一使用 LF 换行。（来源：用户明确，校验：2026-12-14）
- 清单写完推送即可，本机下载安装更新由用户自己来。（来源：用户明确，校验：2026-12-14）
- 仓库为公开仓库。安装包不纳入仓库存储，只维护下载链接和必要脚本。（来源：用户明确 / 本次校验，校验：2026-12-23）
- 项目代码遵守 code-rules，诊断设施不适用。（来源：用户明确，校验：2027-01-02）

## 关键决策

- 公开独立仓库，不用本地目录。目标是换机复用，本地目录满足不了。
- 首批只收绿色发版类。Kazumi 用便携 zip。MoeKoe 用安装包内解包法，不跑安装程序。Arke 从上游复制归自己维护。SayIt 无便携包，走安装包解包路线，不跑安装程序，理由是解包后主程序可独立运行。Argus 用官方免安装单文件 exe，只按标准权限使用；特权服务、内核传感器与任务管理器替换需要官方安装版，理由见可复用踩坑。
- MoeKoe 跨仓库挂载脚本不抄。用户数据留在 `%APPDATA%\moekoemusic`，更新卸载不受影响。
- SayIt 设置模型插件留在 `%LOCALAPPDATA%\com.henjicc.sayit`，不做 persist，更新卸载不受影响。
- Win11Debloat 使用官方发行压缩包，命令行入口由 Windows PowerShell 5.1 启动，运行时自行请求管理员权限。设置、日志和备份留在 `%LOCALAPPDATA%\Win11Debloat`，不做 persist，更新卸载不受影响。
- QQNT 不保存安装包，也不依赖自建签名服务。清单下载官网 `windowsConfig.js`，`pre_install` 调用官网 `GetSign` 获取临时签名链接并下载最新 x64 安装包。`aria2c` 是可选加速器，缺失时回退 `curl.exe`，再回退 `Invoke-WebRequest`。安装包不加哈希，避免配置更新导致清单漂移。
- ego lite 用解包法，不运行官方安装器。安装时向官方更新服务查询下载地址，下载约 382 MB 的 CRX3 浏览器包并校验 SHA256，再解出 `ego.exe` 与版本目录内的 `ego-browser.exe`。由此避开 EgoUpdater 更新服务、注册表和 UAC，版本由 Scoop 接管。清单版本取安装器响应头与更新服务版本中的较高者。

## 当前状态

- 远端 `inoceanlee/scoop-bucket`，分支 `main`，本地加仓名为 `my-bucket`。
- 九个清单：arke 0.15.2、argus 0.10.1、ego-lite 0.6.6.32、kazumi 2.5.2、moekoemusic 1.7.4、qq-nt 9.9.35.260902、roomy 0.1.10、say-it 2.2.12、win11debloat 2026.12.28。（来源：本次校验，校验：2027-01-02）
- 2026-12-23 核对 `scoop list`：原有八个清单均已通过 `my-bucket` 安装，版本与当前清单一致；`qq-nt` 签名下载、解包与快捷方式创建成功。ego-lite 清单在 2027-01-01 新增，本机安装由用户执行。（来源：本次校验 / 用户明确，校验：2027-01-01）
- 2026-12-23 核对官方桶最新索引：八个清单均未被官方正常收录；`qq-nt` 仅在 Extras 的 `deprecated` 目录，Main 的 `sayit` 属于另一个项目。用户决定暂时保留全部清单继续自维护。（来源：用户明确 / 本次校验，校验：2026-12-23）
- 2027-01-01 检索官方桶与 GitHub：Main 与 Extras 未收录 ego-lite，社区存在两个第三方桶清单。（来源：本次校验，校验：2027-01-01）
- 跟版任务每小时 20 分跑一次，见 `.github/workflows/excavator.yml`。

## 可复用踩坑

- `#/dl.7z` 后缀让 Scoop 只解包不运行安装程序，MoeKoe 靠它装。
- 地址带 `#` 片段时 `checkver` 推不出仓库，要显式写仓库地址。
- 清单哈希先抄可信仓库再对官方接口，两处一致才用。
- GitHub Release 提供 `SHA256SUMS.txt` 时，`autoupdate` 可按架构写 `hash.url` 与带捕获组的 `regex`，避免多架构取到同一条哈希。
- Scoop 目录当前用户可写。官方免安装版放在这里时不要启用特权服务、内核传感器、替换系统任务管理器或管理员自提权功能，需要时用官方安装版，避免本地程序替换 exe 后借管理员授权提权。
- 便携版自带更新要关掉，用 Scoop 接管，否则两边打架。Argus 免安装版不支持应用内更新，用 `scoop update argus` 升级。
- 新清单 push 后本机 bucket 缓存不会自动更新，要先 `scoop update my-bucket` 才能安装。
- 安装记录仓名与实际仓不一致时 `scoop status` 显示 Manifest removed，用 `scoop install <bucket>/<app>` 重装修复。
- Tauri NSIS 安装包同样可用 `#/dl.7z` 解包，运行库在 `target\release` 下，`pre_install` 搬到根目录再清掉安装残留，SayIt 靠它装。
- 官方桶同名 `sayit` 是另一个项目，与 henjicc 说吧无关，检索时注意区分。
- Scoop 给 `.ps1` 生成的 shim 优先调用 pwsh。只支持 Windows PowerShell 5.1 的脚本要用 `.cmd` 包装调用 system32 的 powershell.exe，并在 `pre_install` 生成。
- 腾讯 QQNT 官方 `windowsConfig.js` 里的 `ntDownloadX64Url` 是裸链接，直接请求返回 403。必须调用 `trpc.qqntv2.urlsign.UrlSign/GetSign` 取得临时签名链接再下载。
- QQNT 清单的 `url` 指向 `windowsConfig.js`，Scoop 会把它下载到 `$dir\windowsConfig.js`。`pre_install` 解包后删除该文件，`Expand-7zipArchive -ExtractDir 'Files'` 得到 `QQ.exe` 在应用根目录。
- Scoop 允许清单省略 `hash`，只在安装时打印警告。`windowsConfig.js` 内容会随腾讯发版变化，不加哈希可避免配置变动导致安装失败。
- 不含 `hash` 的清单不要让 `autoupdate` 写 `url`。Scoop 更新 `url` 时会自动追加 `hash` 更新，并在空 `architecture` 上报错。`autoupdate` 只保留 `notes` 时，`checkver -Update` 仍会更新 `version`。
- ego lite 官方 `egoliteSetup.exe` 是约 17.7 MB 的 Omaha 更新器，浏览器本体要从 `https://update.citrolabs.ai/service/update2` 查询。请求必须带 `version` 与 `os.version`，否则返回旧版本号（实测 0.6.6.28）。载荷为 CRX3，去掉 12 字节头和头部长度后就是 zip，内含 `mini_installer_uncompressed.exe`，再用 `Expand-7zipArchive -ExtractDir 'Chrome-bin'` 得到 `ego.exe` 和版本目录。
- ego lite 载荷的 SHA256 在更新响应的 `operations[].out.sha256`，下载后必须校验。安装器响应头 `x-amz-meta-omaha-version` 与更新服务的 `nextversion` 可能不一致，`checkver` 取较高者。`autoupdate` 只写安装器 URL，Scoop 会自动重算哈希。
- ego lite 首次启动会创建 `~/.local/share/ego/active_version_dir` 与 `ego-skills` 链接并写入用户 PATH。升级后 `post_install` 修复 `active_version_dir` 指向新版本目录，卸载时只删除指向本桶应用的链接，不移除 PATH 项。
- ego lite 官方安装器默认要 UAC、写注册表并注册 EgoUpdater 服务；WinGet 已有 `CitroLabs.EgoLite` 清单。Scoop 清单用解包法避开这些。

## 文件入口

| 文件或目录 | 说明 |
|---|---|
| `bucket/arke.json` | Arke 清单，上游复制 |
| `bucket/argus.json` | Argus 清单，官方免安装版 |
| `bucket/ego-lite.json` | ego lite 清单，官方更新服务解包 |
| `bucket/kazumi.json` | Kazumi 清单 |
| `bucket/moekoemusic.json` | MoeKoe Music 清单 |
| `bucket/qq-nt.json` | QQNT 清单，官网配置与临时签名下载 |
| `bucket/roomy.json` | Roomy 清单 |
| `bucket/say-it.json` | 说吧清单，安装包解包 |
| `bucket/win11debloat.json` | Win11Debloat 清单，官方发行压缩包 |
| `.github/workflows/excavator.yml` | 每小时跟版任务 |
| `bin/auto-pr.ps1` | 跟版推仓脚本，上游已指向本仓库 |

---

_最后核对：2027-01-02_
