> 🌐 [English](../../README.md) · [한국어](../ko/README.md) · **日本語**

# project-benchmark

Mac Studio (M5 Ultra, 96GB) + oMLX 環境で運用しているローカルLLMの記録日記・ベンチマークログです。

本リポジトリは **英語（English・基準ルート）／韓国語（`docs/ko/`）／日本語（`docs/ja/`）の3言語をデフォルトサポート**しています。`track.sh`・`bench.sh`・`accuracy.sh`・`report.py` を実行するたびに、すべての履歴・ベンチマークレポートが3言語で自動同期生成されます。

oMLXは頻繁にアップデートされ、ディスク上のモデル構成も変化し続けます。バージョン更新やモデル追加・削除のたびに `track.sh` でランタイムスタック・グローバル設定・モデル一覧をスナップショットし、`bench.sh` / `accuracy.sh` で標準プリセットを実行してバージョン間の性能変化を追跡します。

## 目的：最適モデルを探す旅

このリポジトリは、1台の96GB Mac Studioで用途別に最適なローカルモデルを探し続ける記録です。単なる順位表ではなく、バージョン更新・量子化変更・ベンチマークのたびに各役割の答えを絞り込む過程です。

| 役割 | 測定項目 | 現在のカバレッジ | 次のステップ |
|---|---|---|---|
| **コーディング** | コード生成・修正、長いコード文脈 | `accuracy.sh` で `livecodebench`（サンドボックス pass@1）、`humaneval`、`mbpp` に対応。Flash-Next oQ4e/oQ4h・NemoChonk の LiveCodeBench 比較は待機中 | 候補モデルに LiveCodeBench:100 を実行、外部ハーネスで SWE-bench / Terminal-Bench 系のエージェントコーディングを追加 |
| **チャット・推論** | 知識、数学、科学、常識、真実性 | `kmmlu`, `gsm8k`, `arc_challenge`, `hellaswag`, `truthfulqa`, `winogrande` を既定50問、詳細2,300問、thinkingモードで計測 | 3言語の詳細レポートを維持、thinking on/off を比較、`model_notes.json` に役割別の結論を記録 |
| **エージェント** | ツール呼び出し、多段階タスク | スループットと一般精度のみ。oMLXに組み込みのエージェント評価なし | 外部エージェントハーネス（ツール呼び出しテスト、Terminal-Bench / SWE-bench）を追加して記録 |
| **ビジョン** | 画像QA、OCR、文書理解 | VLMのスループット行のみ。精度スイートはテキスト専用 | 外部VLM評価（MMMU、OCR・文書タスクなど）を追加し、VLMプロンプトを別管理 |
| **ファイル分類・埋め込み** | 埋め込み品質、リランカー・分類精度 | 未カバー | ローカルファイル分類・検索用のラベル付きテストセットを作り、埋め込み/リランカーモデルを記録 |

現在の役割別の結論はモデルメモ、`results/flash-next-oq4e-vs-oq4h.md`、自動生成レポートに蓄積され、上の空欄はこれから埋めるロードマップです。未測定を測定済みと書かないよう、カバレッジを分けて記載しています。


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
./accuracy.sh --model Qwen4-35B-A3B-oQ6e-mtp --benchmarks kmmlu:50,gsm8k:50 --batch-size 8

# 5. results.jsonl から EN/KO/JA の全Markdownレポートを再生成
python3 report.py
```

`track.sh` および `bench.sh` は SSH（`STUDIO_SSH`、デフォルトエイリアス `mac-studio`）経由で Mac Studio に接続します。
スループット測定は常に ローカルゲートウェイ（`127.0.0.1:8000/v1/bench`）を経由し、排他FIFO実行と常駐モデルの事前解放を保証します。
APIキーはリモートStudioシェル内でのみ消費され、本リポジトリには一切保存されません（[ACCESS.md](../../ACCESS.md) 参照）。

## 記録ルーティン

- oMLXアップグレードやモデル追加・削除後：`./track.sh --note "..."`
- oMLXアップグレードや主要モデル・設定変更後：`./bench.sh --all` を実行し、[results/latest.md](results/latest.md) と [results/diff.md](results/diff.md) を確認してコミット
