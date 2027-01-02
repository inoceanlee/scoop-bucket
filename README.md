# scoop-bucket

自用 Scoop 清单仓库。当前收录十个软件。Arke 从上游复制归自己维护。Argus 跟随 Ray-lea/Argus 发版，使用官方免安装版。ego lite 跟随 citrolabs/ego-lite 发版，安装时从官方更新服务下载浏览器包并解包。Kazumi 跟随 Predidit/Kazumi 发版。Locksmith 跟随 wangfu91/locksmith 发版，使用官方 GitHub Release 可执行文件。MoeKoe Music 跟随 MoeKoeMusic/MoeKoeMusic 发版。QQNT 跟随腾讯官网配置发版，安装时通过官网接口获取临时签名链接。Roomy 跟随 krezio/roomy 发版。说吧跟随 henjicc/say-it 发版。Win11Debloat 跟随 Raphire/Win11Debloat 发版，使用官方发行压缩包。

## 使用

```pwsh
scoop bucket add io https://github.com/inoceanlee/scoop-bucket
scoop install io/arke io/argus io/ego-lite io/kazumi io/locksmith io/moekoemusic io/qq-nt io/roomy io/say-it io/win11debloat
scoop update *
```

## 维护

清单在 `bucket` 目录，一个软件一个文件。跟版靠 `checkver` 加 `autoupdate`。定时任务见 `.github/workflows/excavator.yml`。
