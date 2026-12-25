> 🌐 [English](../../README.md) · **한국어** · [日本語](../ja/README.md)

# project-benchmark

Mac Studio (M5 Ultra, 96GB) + oMLX 기반 로컬 LLM 환경의 운영 일기 및 벤치마크 기록 저장소입니다.

이 저장소는 **영어(English, 기준 루트) · 한국어(`docs/ko/`) · 일본어(`docs/ja/`) 3개국어를 기본 지원**합니다. `track.sh`, `bench.sh`, `accuracy.sh`, `report.py`를 실행할 때마다 모든 일기·벤치마크 리포트가 3개 언어로 자동 동시 갱신됩니다.

oMLX는 빠르게 업데이트되고 디스크에 유지하는 모델도 계속 바뀝니다. 버전 업그레이드나 모델 추가/제거 시점마다 `track.sh`로 런타임 스택·전역 설정·모델 카탈로그를 스냅샷으로 남기고, `bench.sh` / `accuracy.sh`로 표준 처리량·정확도 프리셋을 측정해 버전 간 변화(개선/회귀)를 추적합니다.

## 목적

이 저장소는 단일 96GB Mac Studio에서 로컬 모델 후보들을 평가하고 용도별 최적 모델을 선정하기 위한 벤치마크 기록입니다. 버전별 스택·양자화·처리량·과제 정확도를 재현 가능하게 기록해 모델 선택의 근거로 사용합니다.

| 작업 부하 | 평가 항목 | 현재 범위 | 예정 |
|---|---|---|---|
| **코딩** | 코드 생성·수정, 긴 코드 컨텍스트 | `accuracy.sh`에서 `livecodebench`(샌드박스 pass@1), `humaneval`, `mbpp` 지원. 신규 Splash 모델과 현재 후보의 LiveCodeBench는 아직 대기 중 | 후보 모델 대상 LiveCodeBench:100 실행, 외부 하네스 기반 SWE-bench / Terminal-Bench 에이전트 코딩 |
| **대화·추론** | 지식, 수학, 과학, 상식, 진실성 | `kmmlu`, `gsm8k`, `arc_challenge`, `hellaswag`, `truthfulqa`, `winogrande` 기본 50문항 및 0.8.9 심화(KMMLU 500, GSM8K 300, ARC/HellaSwag/WinoGrande 400, TruthfulQA 300, 현재 채팅 모델 9개 전체), 3회 반복 처리량(중앙값/IQR/95% CI) | 3개 언어 리포트 유지, thinking on/off 비교, `model_notes.json` 역할별 메모 |
| **에이전트** | 도구 호출, 다단계 작업 수행 | 처리량·일반 정확도만 있고 oMLX 내장 에이전트 벤치마크 없음 | 외부 에이전트 하네스(도구 호출 테스트, Terminal-Bench / SWE-bench) 결과를 리포트와 함께 기록 |
| **비전** | 이미지 QA, OCR, 문서 이해 | VLM 처리량 행만 있고 정확도 스위트는 텍스트 전용 | 외부 VLM 평가(MMMU, OCR·문서 과제) 추가 및 VLM 프롬프트 별도 관리 |
| **파일 분류·임베딩** | 임베딩 품질, 리랭커·분류 정확도 | 아직 미커버 | 라벨링된 로컬 파일 분류·검색 테스트셋과 임베딩/리랭커 모델 기록 |

용도별 결론은 모델 메모, `results/flash-next-oq4e-vs-oq4h.md`, 자동 생성 리포트에 기록하며, 예정 항목은 아직 측정하지 않은 범위입니다.

## Mac Studio 96GB 구매 참고 지표

이 섹션은 oMLX 0.8.6 시점의 역사 자료예요. 최신 0.8.9 결과와 심층 정확도는 `results/latest.md`에서 확인하세요. 아래 수치는 Mac Studio M5 Ultra 96GB 환경에서 측정한 값입니다.

| 작업 예시 | 가중치 | 실측 피크 RAM | 측정 컨텍스트 | 처리량 PP / TG (tok/s) |
|---|---:|---:|---|---|
| NemoChonk 95B-A7B (oQ4e, 1M ctx) | 57.1 GB | 56.5~59.3 GB | 1k~128k | 3,634~4,971 / 117~164 |
| Qwen3.8-Flash-Next (oQ4e, 192k ctx, PLE SSD 오프로드) | 105.3 GB | 71.9~77.7 GB | 1k~128k | 1,985~5,200 / 102~155 |
| Qwen4-35B-A3B (oQ8e, PLE SSD 오프로드) | 60.7 GB | 39.7 GB | 1k~32k | 1,770~7,003 / 124~223 |
| Qwen3.6-35B-A3B (oQ8e, RAM 상주) | 37.8 GB | 38.6 GB | 1k~32k | 1,370~6,867 / 215~302 |

96GB 구매 판단에 유용한 결론:

- **큰 모델 하나는 무리 없이 돌아갑니다.** 57GB 모델은 128k 컨텍스트에서 피크 약 59GB, 105GB 모델은 PLE SSD 오프로드로 128k 컨텍스트에서 피크 약 72~78GB를 씁니다.
- **큰 모델 두 개는 동시 상주가 어렵습니다.** NemoChonk(57GB)와 Qwen4-35B(60.7GB)만 합쳐도 가중치가 약 118GB예요. 큰 모델은 독점 슬롯 하나로 쓰고, 옆에는 작은 모델만 두는 운용이 현실적입니다.
- **실질 메모리 상한은 96GB가 아니라 약 87GB입니다.** GPU wired 한도는 91.2GiB이고 oMLX 공격적 프리필 가드에서 Flash-Next oQ4h 128k가 필요 87.65GB 대 허용 87.34GB로 0.31GB 차이로 거절됐어요. Flash-Next oQ4e는 77.7GB 피크로 128k를 통과합니다.
- **장문 컨텍스트는 비용이 있습니다.** NemoChonk의 1M 컨텍스트 설정은 열려 있지만 실제 1M 프리필은 아직 미측정이고, Flash-Next는 이 기기에서 192k 상한입니다.
- **이 저장소에서 아직 측정하지 않은 것:** 64GB/128GB/256GB 구성 비교, 지속 전력·소음, 이미지 입력 품질, 에이전트 도구 호출, 임베딩·리랭커 작업. 이 항목들은 구매 근거라기보다 추가 검증 대상입니다.

**정리:** 96GB는 105GB급 모델 하나를 SSD 오프로드로 돌리거나 57GB급 모델 하나를 장문 컨텍스트로 돌리기에는 적합합니다. 큰 모델 여러 개를 동시 상주시키거나 가장 큰 모델에서 128~192k 이상 컨텍스트를 공격적으로 쓰려면 96GB가 사실상 상한이니, 더 큰 메모리 구성을 별도로 검증한 뒤 결정하는 게 안전합니다.

## 기록 구성

| 파일 | 내용 |
|---|---|
| [history.md](history.md) / `history.jsonl` | 날짜별 스냅샷 일기: oMLX 버전·빌드, macOS/MLX 스택, 비비밀 전역 성능 설정, 기본 모델, 전체 모델 목록, 자동 변경 diff, 선택 `--note` |
| [models.md](models.md) + `model_notes.json` | 설치된 모델 카탈로그(양자화, 크기 GB, 실제 ctx, 가속 플래그) + 다국어(`en`/`ko`/`ja`) 역할/체감 메모 병합 |
| [hosts.md](hosts.md) | 머신 하드웨어 사양, 번들 런타임 스택, oMLX 전역 성능 설정 기준 |
| `results.jsonl` | 누적(append-only) 벤치마크 원천 데이터(처리량 + 정확도, 스택, 가속 플래그, `tpot_ms`, `system_metrics`). API 원본 JSON은 로컬 `results/raw/`에 보관(gitignored) |
| [results/latest.md](results/latest.md) | 최신 oMLX 버전 리더보드(모델 × 컨텍스트 피벗 표 + 정확도 요약 + 상세 메트릭) |
| [results/by-model.md](results/by-model.md) | 모델별 버전 간 시계열 성능 추이 |
| [results/diff.md](results/diff.md) | 직전 버전 대비 자동 Δ% 비교표 (PP / TG / Peak GB) |
| [results/accuracy.md](results/accuracy.md) | 정확도 벤치마크 리더보드 및 전체 실행 이력 (`kmmlu`, `gsm8k` 등, `accuracy.sh`) |
| [results/flash-next-oq4e-vs-oq4h.md](results/flash-next-oq4e-vs-oq4h.md) | Qwen3.8-Flash-Next oQ4e vs oQ4h 속도·정확도 나란히 비교 |
| [results/coding-comparison.md](results/coding-comparison.md) | 설치 모델 6종 코딩 평가(LiveCodeBench + 처리량) |

## 사용법

```bash
# 1. oMLX 버전, MLX 스택, 전역 설정, 설치 모델 스냅샷 기록 (+ 선택 일기 메모)
./track.sh --note "oMLX 업그레이드 및 신규 양자화 모델 추가"

# 2. 설치된 모든 채팅/VLM 모델 일괄 벤치마크 (기본값: profiles/baseline.json + profiles/novel-ko.json)
./bench.sh --all

# 3. 단일 모델 또는 커스텀 프리셋 벤치마크
./bench.sh --model Qwen3.8-Flash-Next-oQ4e-mtp
./bench.sh --model Qwen3.8-Flash-Next-oQ4e-mtp --profile profiles/long-ctx.json
./bench.sh --model Qwen4-35B-A3B-oQ8e-mtp --profile profiles/batch.json --note "동시성 확인"

# 4. 정확도 벤치마크 실행 (예: 양자화 간 품질 비교)
./accuracy.sh --model Qwen3.8-Flash-Next-UD-IQ4_XS --benchmarks kmmlu:50,gsm8k:50 --batch-size 8

# 5. results.jsonl에서 EN/KO/JA 마크다운 리포트 전체 재생성
python3 report.py

# 6. 에이전트 하네스: Harbor(Docker) + OpenCode로 Terminal-Bench 실행
./agentbench.sh --target local --model Qwen3.8-Flash-Next-oQ4e-mtp --tasks 1 --dry-run
./agentbench.sh --target local --model NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp --tasks 1
./agentbench.sh --target cloud --model deepseek-v4.1-flash
```

에이전트 실행에는 Docker와 `harbor`(`uv tool install harbor`)가 필요합니다. Docker VM은 최소 8GB 메모리가 필요하고, Terminal-Bench 이미지가 amd64라서 colima는 `--vz-rosetta --memory 8 --cpu 4 --disk 60`으로 시작해야 해요. 결과는 `jobs/`(gitignore)에 저장되고 `harbor view -o jobs`로 볼 수 있어요. `--target local`은 Studio의 oMLX 게이트웨이(Tailscale)를 가리키며 API 키는 실행 시 SSH로 원격에서 읽어옵니다. `--target cloud`는 OpenCode Go를 사용하며 키는 `~/.pi/agent/auth.json`에서 읽어요. 기본값은 1태스크·1샘플 스모크 실행이고, 전체 Terminal-Bench는 `--tasks 89 --samples 5`를 넘기면 돼요.

`track.sh`와 `bench.sh`는 SSH(`STUDIO_SSH`, 기본 별칭 `mac-studio`)로 Mac Studio에 접속합니다.
처리량 벤치마크는 항상 로컬 게이트웨이(`127.0.0.1:8000/v1/bench`)를 경유해 배타적 FIFO 실행과 상주 모델 사전 정리를 보장합니다.
API 키는 원격 Studio 셸 내부에서만 소비되며 이 저장소에는 절대 저장되지 않습니다([ACCESS.md](../../ACCESS.md) 참고).

## 기록 루틴

- oMLX 업그레이드 또는 모델 추가/삭제 후: `./track.sh --note "..."`
- oMLX 업그레이드 또는 주요 모델·설정 변경 후: `./bench.sh --all` 실행 → [results/latest.md](results/latest.md)와 [results/diff.md](results/diff.md) 확인 후 커밋
