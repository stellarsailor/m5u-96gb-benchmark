> 🌐 [English](../../README.md) · **한국어** · [日本語](../ja/README.md)

# project-benchmark

Mac Studio (M5 Ultra, 96GB) + oMLX 기반 로컬 LLM 환경의 운영 일기 및 벤치마크 기록 저장소입니다.

이 저장소는 **영어(English, 기준 루트) · 한국어(`docs/ko/`) · 일본어(`docs/ja/`) 3개국어를 기본 지원**합니다. `track.sh`, `bench.sh`, `accuracy.sh`, `report.py`를 실행할 때마다 모든 일기·벤치마크 리포트가 3개 언어로 자동 동시 갱신됩니다.

oMLX는 빠르게 업데이트되고 디스크에 유지하는 모델도 계속 바뀝니다. 버전 업그레이드나 모델 추가/제거 시점마다 `track.sh`로 런타임 스택·전역 설정·모델 카탈로그를 스냅샷으로 남기고, `bench.sh` / `accuracy.sh`로 표준 처리량·정확도 프리셋을 측정해 버전 간 변화(개선/회귀)를 추적합니다.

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
./accuracy.sh --model Qwen4-35B-A3B-oQ6e-mtp --benchmarks kmmlu:50,gsm8k:50 --batch-size 8

# 5. results.jsonl에서 EN/KO/JA 마크다운 리포트 전체 재생성
python3 report.py
```

`track.sh`와 `bench.sh`는 SSH(`STUDIO_SSH`, 기본 별칭 `mac-studio`)로 Mac Studio에 접속합니다.
처리량 벤치마크는 항상 로컬 게이트웨이(`127.0.0.1:8000/v1/bench`)를 경유해 배타적 FIFO 실행과 상주 모델 사전 정리를 보장합니다.
API 키는 원격 Studio 셸 내부에서만 소비되며 이 저장소에는 절대 저장되지 않습니다([ACCESS.md](../../ACCESS.md) 참고).

## 기록 루틴

- oMLX 업그레이드 또는 모델 추가/삭제 후: `./track.sh --note "..."`
- oMLX 업그레이드 또는 주요 모델·설정 변경 후: `./bench.sh --all` 실행 → [results/latest.md](results/latest.md)와 [results/diff.md](results/diff.md) 확인 후 커밋
