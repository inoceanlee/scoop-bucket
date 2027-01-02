# 自用 Scoop 清单仓库 — 上下文

## 项目目标

维护自用软件的 Scoop 清单。输入是上游发版和官网配置。经过 GitHub Actions 定时跟版。判断是上游版本是否更新。结果是本机按名安装升级。

## 用户约束

- 改完就推送到 GitHub 远端 `inoceanlee/scoop-bucket`，推送属于交付，不再另行确认。（来源：用户明确，校验：2026-12-14）
- 个人维护的仓库，统一使用 LF 换行。（来源：用户明确，校验：2026-12-14）
- 清单写完推送即可，本机下载安装更新由用户自己来。（来源：用户明确，校验：2026-12-14）
- 仓库为公开仓库，安装包不纳入仓库存储，只维护下载链接和必要脚本。（来源：用户明确 / 本次校验，校验：2026-12-23）
- 项目代码遵守 code-rules，诊断设施不适用。（来源：用户明确，校验：2027-01-02）
- 任务完成后必须自动按 project-context 同步 CONTEXT.md，无需用户提醒。（来源：用户明确，校验：2027-01-02）
- 清单 `notes` 只写 Scoop 接管相关注意事项，不写软件用法。（来源：用户明确，校验：2027-01-02）

## 关键决策

- 公开独立仓库，换机可复用。
- 优先收绿色发版类。无便携包时解包安装，不跑安装程序：MoeKoe、SayIt、Win11Debloat、QQNT、ego lite。
- 用户数据不放进 persist，留在用户目录，更新卸载不受影响。
- Argus 用官方免安装版，只按标准权限使用；需要特权功能时用官方安装版。
- QQNT 安装包不加哈希，避免配置更新导致清单漂移。
- ego lite 解包法避开官方安装器的 EgoUpdater 服务与 UAC，只写入浏览器判定更新所需的已安装版本登记。
- 公共下载和解包清理放在 `scripts/`，清单 hook 通过 `$scoopdir\buckets\$bucket\scripts\...` 加载；清单必须通过 bucket 安装。

## 当前状态

- 远端 `inoceanlee/scoop-bucket`，分支 `main`，本地加仓名为 `my-bucket`。
- 十个清单：arke、argus、ego-lite、kazumi、locksmith、moekoemusic、qq-nt、roomy、say-it、win11debloat。
- 十个清单均已通过 `my-bucket` 安装，本机桶已同步共享脚本。（来源：用户明确 / 本次校验，校验：2027-01-02）
- ego lite 已按本桶重装，卸载脚本与 `post_install` 均正常执行，更新登记 `pv` 与已装版本 `0.6.6.32` 一致。（来源：本次校验，校验：2027-01-02）
- 跟版任务每小时 20 分跑一次，见 `.github/workflows/excavator.yml`。

## 可复用踩坑

- `#/dl.7z` 后缀让 Scoop 只解包不运行安装程序。
- 地址带 `#` 片段时 `checkver` 推不出仓库，要显式写仓库地址。
- 清单哈希至少两处独立来源一致才用，来源包括可信仓库、官方校验文件与 GitHub Release 摘要。
- GitHub Release 提供 `SHA256SUMS.txt` 时，`autoupdate` 可按架构写 `hash.url` 与 `regex`。
- 可用 `checkver.ps1 -ForceUpdate` 在临时副本验证自动更新，生成的清单应与原清单一致。
- 便携版自带更新要关掉，用 Scoop 接管。Argus 免安装版不支持应用内更新。
- Scoop 目录当前用户可写；需要特权功能时用官方安装版，避免免安装 exe 借管理员授权提权。
- 新清单 push 后先 `scoop update my-bucket` 才能安装。
- 本地运行 `test/test.ps1` 前清除 `CI` 环境变量。`CI=true` 时按 Git 变更筛选，未提交的新清单选不中测试。
- 安装记录仓名与实际仓不一致时显示 Manifest removed，用 `scoop install <bucket>/<app>` 重装修复。
- Scoop 给 `.ps1` 生成的 shim 优先调用 pwsh；只支持 Windows PowerShell 5.1 的脚本要用 `.cmd` 包装。
- QQNT 裸下载链接返回 403，必须先调用 `GetSign` 获取临时签名链接。
- QQNT 清单的 `url` 指 `windowsConfig.js`，不加哈希；`autoupdate` 不写 `url`。
- 不含 `hash` 的清单不要让 `autoupdate` 写 `url`。
- ego lite 更新接口请求必须带 `version` 与 `os.version`，否则返回旧版本号；载荷 SHA256 在 `out.sha256`；版本取安装器头与更新接口较高者。
- ego lite 解包安装不写官方更新登记时，Chromium 会把读不到已安装版本当成有更新，界面显示“重新启动即可更新”；安装时写 `HKCU\Software\Citro Labs\Update\Clients\{A1C510F7-9F72-4268-BFF2-1483F1902A8B}` 的 `pv`，卸载时只清理与当前版本一致的 `pv`。
- ego lite 升级需修复 `~/.local/share/ego/active_version_dir` 链接；卸载只清理指向本桶的链接，不移除 PATH 项。

## 文件入口

| 文件或目录 | 说明 |
|---|---|
| `bucket/` | 十个软件的清单 |
| `scripts/download.ps1` | 公共下载函数，继承 Scoop 的 aria2 配置并回退 curl 和 Invoke-WebRequest |
| `scripts/extraction.ps1` | 公共解包残留清理函数 |
| `test/test.ps1` | CI 清单校验入口 |
| `Scoop-Bucket.Tests.ps1` | 清单校验用例 |
| `.github/workflows/excavator.yml` | 每小时跟版任务 |

---

_最后核对：2027-01-02_
