# scoop-bucket

自用 Scoop 清单仓库。当前收录四个软件。Arke 从上游复制归自己维护。Kazumi 跟随 Predidit/Kazumi 发版。MoeKoe Music 跟随 MoeKoeMusic/MoeKoeMusic 发版。Roomy 跟随 krezio/roomy 发版。

## 使用

```pwsh
scoop bucket add io https://github.com/inoceanlee/scoop-bucket
scoop install io/arke io/kazumi io/moekoemusic io/roomy
scoop update *
```

## 维护

清单在 `bucket` 目录，一个软件一个文件。跟版靠 `checkver` 加 `autoupdate`。定时任务见 `.github/workflows/excavator.yml`。
