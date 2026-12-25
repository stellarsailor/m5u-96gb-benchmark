> 🌐 [English](../../README.md) · [한국어](../ko/README.md) · **日本語**

# project-benchmark

Mac Studio (M5 Ultra, 96GB) + oMLX 環境で運用しているローカルLLMの記録日記・ベンチマークログです。

本リポジトリは **英語（English・基準ルート）／韓国語（`docs/ko/`）／日本語（`docs/ja/`）の3言語をデフォルトサポート**しています。`track.sh`・`bench.sh`・`accuracy.sh`・`report.py` を実行するたびに、すべての履歴・ベンチマークレポートが3言語で自動同期生成されます。

oMLXは頻繁にアップデートされ、ディスク上のモデル構成も変化し続けます。バージョン更新やモデル追加・削除のたびに `track.sh` でランタイムスタック・グローバル設定・モデル一覧をスナップショットし、`bench.sh` / `accuracy.sh` で標準プリセットを実行してバージョン間の性能変化を追跡します。

## 目的

本リポジトリは、単一の96GB Mac Studio上でローカルモデル候補を評価し、用途別の最適モデルを選定するためのベンチマーク記録です。バージョンごとのスタック・量子化・スループット・タスク精度を再現可能な形で記録し、モデル選定の根拠として使用します。

| 用途 | 評価項目 | 現在の範囲 | 予定 |
|---|---|---|---|
| **コーディング** | コード生成・修正、長いコード文脈 | `accuracy.sh` で `livecodebench`（サンドボックス pass@1）、`humaneval`、`mbpp` に対応。新規Splashモデルと現行候補のLiveCodeBenchは待機中 | 候補モデルで LiveCodeBench:100 を実行、外部ハーネスによる SWE-bench / Terminal-Bench 系エージェントコーディング |
| **チャット・推論** | 知識、数学、科学、常識、真実性 | `kmmlu`, `gsm8k`, `arc_challenge`, `hellaswag`, `truthfulqa`, `winogrande` を既定50問および0.8.9詳細（KMMLU 500、GSM8K 300、ARC/HellaSwag/WinoGrande 400、TruthfulQA 300、現行チャットモデル9件すべて）、3回反復スループット（中央値/IQR/95% CI）で計測 | 3言語レポートの維持、thinking on/off 比較、`model_notes.json` への役割別メモ |
| **エージェント** | ツール呼び出し、多段階タスク | スループットと一般精度のみ。oMLXに組み込みのエージェント評価なし | 外部エージェントハーネス（ツール呼び出しテスト、Terminal-Bench / SWE-bench）の結果をレポートとともに記録 |
| **ビジョン** | 画像QA、OCR、文書理解 | VLMのスループット行のみ。精度スイートはテキスト専用 | 外部VLM評価（MMMU、OCR・文書タスク）を追加し、VLMプロンプトを別管理 |
| **ファイル分類・埋め込み** | 埋め込み品質、リランカー・分類精度 | 未カバー | ラベル付きローカルファイル分類・検索テストセットと埋め込み/リランカーモデルの記録 |

用途別の結論はモデルメモ、`results/flash-next-oq4e-vs-oq4h.md`、自動生成レポートに記録し、予定欄は未測定の範囲です。

## Mac Studio 96GB 購入検討用の指標

このセクションは oMLX 0.8.6 時点の歴史資料です。最新の 0.8.9 結果とディープ精度は `results/latest.md` を参照してください。以下の数値は Mac Studio M5 Ultra 96GB 環境での測定値です。

| ワークロード例 | 重み | 実測ピークRAM | 測定コンテキスト | スループット PP / TG (tok/s) |
|---|---:|---:|---|---|
| NemoChonk 95B-A7B (oQ4e, 1M ctx) | 57.1 GB | 56.5〜59.3 GB | 1k〜128k | 3,634〜4,971 / 117〜164 |
| Qwen3.8-Flash-Next (oQ4e, 192k ctx, PLE SSD オフロード) | 105.3 GB | 71.9〜77.7 GB | 1k〜128k | 1,985〜5,200 / 102〜155 |
| Qwen4-35B-A3B (oQ8e, PLE SSD オフロード) | 60.7 GB | 39.7 GB | 1k〜32k | 1,770〜7,003 / 124〜223 |
| Qwen3.6-35B-A3B (oQ8e, RAM常駐) | 37.8 GB | 38.6 GB | 1k〜32k | 1,370〜6,867 / 215〜302 |

96GB 購入判断に役立つ知見:

- **大きなモデル1つは問題なく動きます。** 57GB モデルは 128k コンテキストでピーク約 59GB、105GB モデルは PLE SSD オフロードで 128k コンテキスト時にピーク約 72〜78GB です。
- **大きなモデル2つは同時常駐が難しいです。** NemoChonk（57GB）と Qwen4-35B（60.7GB）だけで重みが約 118GB になります。大きなモデルは排他スロット1つとして運用し、隣には小さなモデルだけを置くのが現実的です。
- **実質的なメモリ上限は 96GB ではなく約 87GB です。** GPU wired 上限は 91.2GiB で、oMLX のアグレッシブなプリフィルガードでは Flash-Next oQ4h の 128k が必要 87.65GB 対 許容 87.34GB と 0.31GB 差で拒否されました。Flash-Next oQ4e はピーク 77.7GB で 128k を通過します。
- **長文コンテキストにはコストがあります。** NemoChonk の 1M コンテキスト設定は有効ですが実測 1M プリフィルは未測定で、Flash-Next はこのマシンで 192k 上限です。
- **本リポジトリで未測定の項目:** 64GB/128GB/256GB 構成の比較、持続電力・騒音、画像入力の品質、エージェントのツール呼び出し、埋め込み・リランカー処理。これらは購入根拠ではなく追加検証項目です。

**まとめ:** 96GB は 105GB 級モデル1つを SSD オフロードで動かす用途、または 57GB 級モデル1つを長文コンテキストで動かす用途に適しています。大きなモデルを複数同時常駐させたい場合や、最大級モデルで 128〜192k 超のコンテキストを積極的に使いたい場合、96GB は実質的な上限です。購入前に大容量構成を別途検証するのが安全です。

## 記録内容

| ファイル | 内容 |
|---|---|
| [history.md](history.md) / `history.jsonl` | 日付別スナップショット日記：oMLXバージョン・ビルド、macOS/MLXスタック、非機密グローバル性能設定、デフォルトモデル、モデル一覧、自動差分、任意 `--note` |
| [models.md](models.md) + `model_notes.json` | 導入モデル一覧（量子化、サイズ GB、実コンテキスト長、加速フラグ）＋多言語（`en`/`ko`/`ja`）役割・使用感メモを自動マージ |
| [hosts.md](hosts.md) | マシン仕様、バンドルランタイムスタック、oMLXグローバル性能設定 |
| `results.jsonl` | 追記専用（append-only）のベンチマーク元データ（スループット＋精度、スタック、フラグ、`tpot_ms`、`system_metrics`）。API生レスポンスはローカル `results/raw/` に保管（gitignored） |
| [results/latest.md](results/latest.md) | 最新oMLXバージョンのリーダーボード（モデル × コンテキスト長ピボット表＋精度サマリー＋詳細メトリクス） |
| [results/by-model.md](results/by-model.md) | モデル別の時系列スループット推移 |
| [results/diff.md](results/diff.md) | 直前バージョンとの自動 Δ% 比較表（PP / TG / Peak GB） |
| [results/accuracy.md](results/accuracy.md) | 精度ベンチマークのリーダーボードおよび実行履歴（`kmmlu`, `gsm8k` など、`accuracy.sh`） |
| [results/flash-next-oq4e-vs-oq4h.md](results/flash-next-oq4e-vs-oq4h.md) | Qwen3.8-Flash-Next oQ4e vs oQ4h の速度・精度の比較 |
| [results/coding-comparison.md](results/coding-comparison.md) | インストール済み6モデルのコーディング評価（LiveCodeBench + スループット） |

## 使い方

```bash
# 1. oMLXバージョン、MLXスタック、グローバル設定、導入モデルをスナップショット記録（任意メモ付き）
./track.sh --note "oMLXをアップグレードし新規量子化モデルを追加"

# 2. 導入済みの全チャット/VLMモデルを一括ベンチマーク（デフォルト: profiles/baseline.json + profiles/novel-ko.json）
./bench.sh --all

# 3. 単一モデルまたはカスタムプリセットでベンチマーク
./bench.sh --model Qwen3.8-Flash-Next-oQ4e-mtp
./bench.sh --model Qwen3.8-Flash-Next-oQ4e-mtp --profile profiles/long-ctx.json
./bench.sh --model Qwen4-35B-A3B-oQ8e-mtp --profile profiles/batch.json --note "並列処理確認"

# 4. 精度ベンチマーク実行（例：量子化間の品質比較）
./accuracy.sh --model Qwen3.8-Flash-Next-UD-IQ4_XS --benchmarks kmmlu:50,gsm8k:50 --batch-size 8

# 5. results.jsonl から EN/KO/JA の全Markdownレポートを再生成
python3 report.py

# 6. エージェントハーネス: Harbor(Docker) + OpenCode で Terminal-Bench を実行
./agentbench.sh --target local --model Qwen3.8-Flash-Next-oQ4e-mtp --tasks 1 --dry-run
./agentbench.sh --target local --model NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp --tasks 1
./agentbench.sh --target cloud --model deepseek-v4.1-flash
```

エージェント実行には Docker と `harbor`（`uv tool install harbor`）が必要です。Docker VM には最小 8 GB のメモリが必要で、Terminal-Bench のイメージが amd64 のため colima は `--vz-rosetta --memory 8 --cpu 4 --disk 60` で起動します。結果は `jobs/`（gitignore）に保存され、`harbor view -o jobs` で確認できます。`--target local` は Studio の oMLX ゲートウェイ（Tailscale）を指し、API キーは実行時に SSH 経由で読み取ります。`--target cloud` は OpenCode Go を使用し、キーは `~/.pi/agent/auth.json` から読み込みます。デフォルトは 1 タスク・1 サンプルのスモーク実行で、全体の Terminal-Bench は `--tasks 89 --samples 5` を指定します。

`track.sh` および `bench.sh` は SSH（`STUDIO_SSH`、デフォルトエイリアス `mac-studio`）経由で Mac Studio に接続します。
スループット測定は常に ローカルゲートウェイ（`127.0.0.1:8000/v1/bench`）を経由し、排他FIFO実行と常駐モデルの事前解放を保証します。
APIキーはリモートStudioシェル内でのみ消費され、本リポジトリには一切保存されません（[ACCESS.md](../../ACCESS.md) 参照）。

## 記録ルーティン

- oMLXアップグレードやモデル追加・削除後：`./track.sh --note "..."`
- oMLXアップグレードや主要モデル・設定変更後：`./bench.sh --all` を実行し、[results/latest.md](results/latest.md) と [results/diff.md](results/diff.md) を確認してコミット
