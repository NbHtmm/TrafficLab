# TrafficLab
独立版通信模擬アプリと、ノード実行用の TrafficNode をビルドできます。
通信定義とコーデックは shared サブモジュールの固定コミットを利用します。

    git submodule update --init
    dotnet build src/TrafficLab/src/Desktop/TrafficLab.csproj -c Release
    pwsh -File tool/build-trafficlab.ps1 -OutputDirectory build/publish

利用手順は src/TrafficLab/README.md を参照してください。
