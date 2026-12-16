# scoop-bucket

自用 Scoop 清单仓库。当前收录八个软件。Arke 从上游复制归自己维护。Kazumi 跟随 Predidit/Kazumi 发版。MoeKoe Music 跟随 MoeKoeMusic/MoeKoeMusic 发版。Roomy 跟随 krezio/roomy 发版。说吧跟随 henjicc/say-it 发版。Argus 跟随 Ray-lea/Argus 发版，使用官方免安装版。Win11Debloat 跟随 Raphire/Win11Debloat 发版，使用官方发行压缩包。GenOffice 跟随 genspark-ai/genoffice 发版，使用官方安装包解包，并暴露 genoffice 命令行入口。

## 使用

```pwsh
scoop bucket add io https://github.com/inoceanlee/scoop-bucket
scoop install io/arke io/argus io/genoffice io/kazumi io/moekoemusic io/roomy io/say-it io/win11debloat
scoop update *
```

## 维护

清单在 `bucket` 目录，一个软件一个文件。跟版靠 `checkver` 加 `autoupdate`。定时任务见 `.github/workflows/excavator.yml`。
