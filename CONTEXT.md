# 自用 Scoop 清单仓库 — 上下文

## 项目目标

维护六个软件的 Scoop 清单。输入是上游发版。经过 GitHub Actions 定时跟版。判断是哈希是否命中。结果是本机按名安装升级。

## 用户约束

- 改完就推送到 GitHub 远端 `inoceanlee/scoop-bucket`，推送属于交付，不再另行确认。（来源：用户明确，校验：2026-12-14）
- 个人维护的仓库，按 skills 默认统一使用 LF 换行。（来源：用户明确，校验：2026-12-14）
- 清单写完推送即可，本机下载安装更新由用户自己来。（来源：用户明确，校验：2026-12-14）

## 关键决策

- 公开独立仓库，不用本地目录。目标是换机复用，本地目录满足不了。
- 首批只收绿色发版类。Kazumi 用便携 zip。MoeKoe 用安装包内解包法，不跑安装程序。Arke 从上游复制归自己维护。SayIt 无便携包，走安装包解包路线，不跑安装程序，理由是解包后主程序可独立运行。Argus 用官方免安装单文件 exe，只按标准权限使用；特权服务、内核传感器与任务管理器替换需要官方安装版，理由见可复用踩坑。
- MoeKoe 跨仓库挂载脚本不抄。用户数据留在 `%APPDATA%\moekoemusic`，更新卸载不受影响。
- SayIt 设置模型插件留在 `%LOCALAPPDATA%\com.henjicc.sayit`，不做 persist，更新卸载不受影响。

## 当前状态

- 远端 `inoceanlee/scoop-bucket`，分支 `main`，本地加仓名为 `my-bucket`。
- 六个清单：arke 0.13.2、argus 0.8.0、kazumi 2.5.0、moekoemusic 1.7.3、roomy 0.1.8、say-it 2.1.0。
- argus 清单已推送，checkver 确认 0.8.0 为最新，尚未在本机安装。（来源：本次校验，校验：2026-12-16）
- say-it 清单已推送，checkver 确认 2.1.0 为最新，待用户本机 `scoop update my-bucket` 后安装。
- arke 清单由跟版任务更新到 0.13.2，待用户自行升级。（来源：本次校验，校验：2026-12-16）
- 本机 arke 已用 `my-bucket/arke` 重装到 0.13.0，`scoop status` 显示正常。（来源：本次校验，校验：2026-12-14）
- 本机 `C:\Users\Inoceanlee\apps\say-it` 手动安装已卸载，目录已清理，用户数据保留，待用户从 `my-bucket` 安装 say-it。（来源：本次校验，校验：2026-12-14）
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

## 文件入口

| 文件或目录 | 说明 |
|---|---|
| `bucket/arke.json` | Arke 清单，上游复制 |
| `bucket/argus.json` | Argus 清单，官方免安装版 |
| `bucket/kazumi.json` | Kazumi 清单 |
| `bucket/moekoemusic.json` | MoeKoe Music 清单 |
| `bucket/roomy.json` | Roomy 清单 |
| `bucket/say-it.json` | 说吧清单，安装包解包 |
| `.github/workflows/excavator.yml` | 每小时跟版任务 |
| `bin/auto-pr.ps1` | 跟版推仓脚本，上游已指向本仓库 |

---

_最后核对：2026-12-16_
