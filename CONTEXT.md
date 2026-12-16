# 自用 Scoop 清单仓库 — 上下文

## 项目目标

维护自用软件的 Scoop 清单。输入是上游发版。经过 GitHub Actions 定时跟版。判断是哈希是否命中。结果是本机按名安装升级。

## 用户约束

- 改完就推送到 GitHub 远端 `inoceanlee/scoop-bucket`，推送属于交付，不再另行确认。（来源：用户明确，校验：2026-12-14）
- 个人维护的仓库，按 skills 默认统一使用 LF 换行。（来源：用户明确，校验：2026-12-14）
- 清单写完推送即可，本机下载安装更新由用户自己来。（来源：用户明确，校验：2026-12-14）

## 关键决策

- 公开独立仓库，不用本地目录。目标是换机复用，本地目录满足不了。
- 首批只收绿色发版类。Kazumi 用便携 zip。MoeKoe 用安装包内解包法，不跑安装程序。Arke 从上游复制归自己维护。SayIt 无便携包，走安装包解包路线，不跑安装程序，理由是解包后主程序可独立运行。Argus 用官方免安装单文件 exe，只按标准权限使用；特权服务、内核传感器与任务管理器替换需要官方安装版，理由见可复用踩坑。
- MoeKoe 跨仓库挂载脚本不抄。用户数据留在 `%APPDATA%\moekoemusic`，更新卸载不受影响。
- SayIt 设置模型插件留在 `%LOCALAPPDATA%\com.henjicc.sayit`，不做 persist，更新卸载不受影响。
- Win11Debloat 使用官方发行压缩包，命令行入口由 Windows PowerShell 5.1 启动，运行时自行请求管理员权限。设置、日志和备份留在 `%LOCALAPPDATA%\Win11Debloat`，不做 persist，更新卸载不受影响。
- GenOffice 使用官方 GitHub 安装包解包，不运行安装程序，首版只收 Windows x64。自带 `resources\cli\genoffice.cmd` 暴露为 `genoffice` 命令。用户数据沿用应用默认位置，不做 persist，更新卸载不受影响。

## 当前状态

- 远端 `inoceanlee/scoop-bucket`，分支 `main`，本地加仓名为 `my-bucket`。
- 八个清单：arke 0.13.2、argus 0.8.0、genoffice 0.14.953、kazumi 2.5.0、moekoemusic 1.7.3、roomy 0.1.8、say-it 2.1.0、win11debloat 2026.12.09。
- 本机已通过 `my-bucket` 安装原有六个软件（不含 win11debloat 与 genoffice），版本与清单一致，`scoop status` 显示正常。（来源：印证，校验：2026-12-16）
- 跟版任务每小时 20 分跑一次，见 `.github/workflows/excavator.yml`。

## 可复用踩坑

- `#/dl.7z` 后缀让 Scoop 只解包不运行安装程序，MoeKoe 与 GenOffice 靠它装。
- Electron Builder 的 NSIS 安装包可用 `#/dl.7z` 解包，`pre_install` 解出 `$PLUGINSDIR\app-64.7z` 后清掉 `$` 开头的安装残留。GenOffice 用此方式，并暴露 `resources\cli\genoffice.cmd`。
- 地址带 `#` 片段时 `checkver` 推不出仓库，要显式写仓库地址。
- 清单哈希先抄可信仓库再对官方接口，两处一致才用。
- GitHub Release 提供 `SHA256SUMS.txt` 时，`autoupdate` 可按架构写 `hash.url` 与带捕获组的 `regex`，避免多架构取到同一条哈希。
- Scoop 目录当前用户可写。官方免安装版放在这里时不要启用特权服务、内核传感器、替换系统任务管理器或管理员自提权功能，需要时用官方安装版，避免本地程序替换 exe 后借管理员授权提权。
- 便携版自带更新要关掉，用 Scoop 接管，否则两边打架。Argus 免安装版不支持应用内更新，用 `scoop update argus` 升级。GenOffice 安装后关闭自动检查更新，用 `scoop update genoffice` 升级。
- 新清单 push 后本机 bucket 缓存不会自动更新，要先 `scoop update my-bucket` 才能安装。
- 安装记录仓名与实际仓不一致时 `scoop status` 显示 Manifest removed，用 `scoop install <bucket>/<app>` 重装修复。
- Tauri NSIS 安装包同样可用 `#/dl.7z` 解包，运行库在 `target\release` 下，`pre_install` 搬到根目录再清掉安装残留，SayIt 靠它装。
- 官方桶同名 `sayit` 是另一个项目，与 henjicc 说吧无关，检索时注意区分。
- Scoop 给 `.ps1` 生成的 shim 优先调用 pwsh。只支持 Windows PowerShell 5.1 的脚本要用 `.cmd` 包装调用 system32 的 powershell.exe，并在 `pre_install` 生成。

## 文件入口

| 文件或目录 | 说明 |
|---|---|
| `bucket/arke.json` | Arke 清单，上游复制 |
| `bucket/argus.json` | Argus 清单，官方免安装版 |
| `bucket/genoffice.json` | GenOffice 清单，安装包解包，带命令行入口 |
| `bucket/kazumi.json` | Kazumi 清单 |
| `bucket/moekoemusic.json` | MoeKoe Music 清单 |
| `bucket/roomy.json` | Roomy 清单 |
| `bucket/say-it.json` | 说吧清单，安装包解包 |
| `bucket/win11debloat.json` | Win11Debloat 清单，官方发行压缩包 |
| `.github/workflows/excavator.yml` | 每小时跟版任务 |
| `bin/auto-pr.ps1` | 跟版推仓脚本，上游已指向本仓库 |

---

_最后核对：2026-12-16_
