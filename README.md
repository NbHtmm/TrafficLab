# TrafficLab

複数の対向模擬ノードと単体のTrafficNodeを使う試験ツール。

[取扱説明書](docs/user/README.md) · [電文仕様](shared/docs/PROTOCOL-JSON.md) · [ノード制御API](src/TrafficLab/NODE-CONTROL.md)

## ビルドと試験

Windows x64、.NET 10 SDK、PowerShell 7 が必要です。TrafficLabとTrafficNodeは自己完結型として配布します。

```powershell
git submodule update --init
pwsh -File tests/Run-Tests.ps1
pwsh -File tool/build-trafficlab.ps1 -OutputDirectory build/publish
```

出力先には未作成のフォルダーを指定してください。他アプリのリポジトリは不要です。共通コードは `shared` の固定コミットを使用します。
