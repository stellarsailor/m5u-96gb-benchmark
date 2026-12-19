> 🌐 [English](../../../results/coding-comparison.md) · [한국어](../../ko/results/coding-comparison.md) · **日本語**

# コーディングモデル評価 — oMLX 0.8.6

インストール済み6モデルのコーディング能力比較です。2026-12-18/19、Mac Studio M5 Ultra 96GB + oMLX 0.8.6で測定しました。

すべてのLiveCodeBenchは `livecodebench:100`、batch 8、deterministic（thinkingオフ）で実行し、汚染された実行（`valid: false`）は除外しました。スループットは最もクリーンな4k `code_python` 単一リクエストの `PP / TG` tok/s 値です。

| モデル | 量子化 | LiveCodeBench (100) | LCB時間 | 4k PP / TG | 32k PP / TG | 128k PP / TG | 4kピークGB |
|---|---|---:|---:|---|---|---|---:|
| `Qwen3.8-Flash-Next-oQ4h-mtp` | oQ4h-mtp | **89.0%** (89/100) | 17.6分 | 3131.9 / 116.1 | 4166.2 / 125.5 | 拒否 | 73.1 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | oQ4e-mtp | **87.0%** (87/100) | 26.4分 | 4666.6 / 129.7 | 4970.9 / 134.7 | 4723.5 / 164.4 | 57.8 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | **86.0%** (86/100) | 15.8分 | 3643.5 / 142.1 | 4981.6 / 143.9 | 5199.5 / 102.4 | 72.3 |
| `Qwen3.8-27B-oQ8e-mtp` | oQ8e-mtp | **85.0%** (85/100) | 28.2分 | 1980.1 / 68.5 | 1698.0 / 129.8 | - | 31.3 |
| `Inkling-2-Mini-oQ4e-mtp` | oQ4e-mtp | 73.0% (73/100) | 57.9分 | 3406.8 / 131.2 | 4257.4 / 138.0 | - | 19.7 |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 63.0% (63/100) | 5.7分 | 5168.1 / 163.5 | 7003.3 / 223.1 | - | 39.7 |

## 上位4モデルの解釈

上位4モデルは85〜89%で4問差以内に収まりました。100問では95%信頼区間が約±6〜7%pのため、順位は統計的に区別できません。

- **Flash-Next oQ4e** がコーディングの既定推奨です。上位のスコアで上位4モデル中最速（15.8分）、192kコンテキスト、A8 prefillを使用します。
- **NemoChonk oQ4e** は長文コンテキストの代替です。上位のスコアで1Mコンテキスト、重み約57GB、ピークRAM約58〜59GBですが、コード生成は約1.7倍時間がかかります。
- **Flash-Next oQ4h** は今回の測定でoQ4eより3問上回りましたが、既存のスループット測定では10〜18%遅く、メモリも大きく、128kはプリフィルガードで拒否されます。既定値としては推奨しません。
- **Qwen3.8-27B oQ8e** は85%と健闘しますが、はるかに遅くコンテキストは256kに制限されます。

下位2モデルは一段下です。**Qwen4-35B-oQ8e** は5.7分と非常に速いですが63%で補助向け、**Inkling-2-Mini-oQ4e** は73%で57.9分と遅いためコーディング向けには推奨しません。

## 関連レポート

- [latest.md](latest.md) · [accuracy.md](accuracy.md) · [by-model.md](by-model.md) · [diff.md](diff.md)
- [flash-next-oq4e-vs-oq4h.md](flash-next-oq4e-vs-oq4h.md) — oQ4e vs oQ4h の詳細比較

注: LiveCodeBenchはサンドボックス実行ベースのコード生成評価で、リポジトリ編集やツール使用などのエージェントコーディングは未測定です。
