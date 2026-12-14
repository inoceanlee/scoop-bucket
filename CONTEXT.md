# 自用 Scoop 清单仓库 — 上下文

## 项目目标

维护四个软件的 Scoop 清单。输入是上游发版。经过 GitHub Actions 定时跟版。判断是哈希是否命中。结果是本机按名安装升级。

## 用户约束

- 改完就推送到 GitHub 远端 `inoceanlee/scoop-bucket`，推送属于交付，不再另行确认。（来源：用户明确，校验：2026-12-14）
- 个人维护的仓库，按 skills 默认统一使用 LF 换行。（来源：用户明确，校验：2026-12-14）

## 关键决策

- 公开独立仓库，不用本地目录。目标是换机复用，本地目录满足不了。
- 首批只收绿色发版类。Kazumi 用便携 zip。MoeKoe 用安装包内解包法，不跑安装程序。Arke 从上游复制归自己维护。
- MoeKoe 跨仓库挂载脚本不抄。用户数据留在 `%APPDATA%\moekoemusic`，更新卸载不受影响。

## 当前状态

- 远端 `inoceanlee/scoop-bucket`，分支 `main`，本地加仓名为 `my-bucket`。
- 四个清单：arke 0.13.0、kazumi 2.5.0、moekoemusic 1.7.3、roomy 0.1.8。roomy 跟版检查通过，本机已从 `my-bucket` 安装成功。
- 本机 arke 已用 `my-bucket/arke` 重装到 0.13.0，`scoop status` 显示正常。（来源：本次校验，校验：2026-12-14）
- 跟版任务每小时 20 分跑一次，见 `.github/workflows/excavator.yml`。

## 可复用踩坑

- `#/dl.7z` 后缀让 Scoop 只解包不运行安装程序，MoeKoe 靠它装。
- 地址带 `#` 片段时 `checkver` 推不出仓库，要显式写仓库地址。
- 清单哈希先抄可信仓库再对官方接口，两处一致才用。
- 便携版自带更新要关掉，用 Scoop 接管，否则两边打架。
- 新清单 push 后本机 bucket 缓存不会自动更新，要先 `scoop update my-bucket` 才能安装。
- 安装记录仓名与实际仓不一致时 `scoop status` 显示 Manifest removed，用 `scoop install <bucket>/<app>` 重装修复。

## 文件入口

| 文件或目录 | 说明 |

|---|---|

| `bucket/arke.json` | Arke 清单，上游复制 |

| `bucket/kazumi.json` | Kazumi 清单 |

| `bucket/moekoemusic.json` | MoeKoe Music 清单 |

| `bucket/roomy.json` | Roomy 清单 |

| `.github/workflows/excavator.yml` | 每小时跟版任务 |

| `bin/auto-pr.ps1` | 跟版推仓脚本，上游已指向本仓库 |

---

_最后核对：2026-12-14_
