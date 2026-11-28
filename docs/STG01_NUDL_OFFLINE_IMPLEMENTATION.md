# STG01-NUDL-02A 오프라인 구현 및 Updater 로컬 조사

## 1. 작업 ID
STG01-NUDL-02A, 2026-11-28 KST. NUDL-01 정적 결과는 사용자 승인. **오프라인 모듈 시험은 수행했으나 전체 CLI 빌드·통합 안전 검증은 미완료**다. 기존 국내 자료 반복 분석 PAUSED, 외부 자료 WAITING_FOR_EVIDENCE, 실제 제조사 서버 조회 보류, 실차 ADB·Root NO_GO, Milestone 1 미달성 유지.

## 2. 작업 목적
공식 Updater 로컬 자료에서 국내 파일별 manifest를 확보할 수 있는지 재평가하고, 불가능한 범위에 대해 nudl 연구 사본의 메타데이터 전용 경로와 로컬 모의 시험을 준비한다.

## 3. 수행한 작업
기존 [Updater 조사](STG03_05A_REPORT.md) 및 [환경 조사](NAVIGATION_UPDATER_RESEARCH.md)를 우선 읽고, 앱·설정 디렉터리와 로컬 로그 경로의 존재를 확인했다. 로그의 인증·세션·개인정보 내용을 수집하거나 출력하지 않았고 Updater를 실행하지 않았다. 고정 v1.3.0 소스의 별도 연구 사본을 만들고 `manifest` CLI와 독립 모의 시험을 작성했다. 제조사 서버나 펌웨어 파일을 대상으로 어떤 요청도 하지 않았다.

## 4. 변경 파일
이 보고서와 Git 제외 `analysis/stg01-nudl/research/`의 `src/main.rs`, `src/cli.rs`, 신규 `src/manifest.rs`, `tests/fixtures/manifest_expected.json`; 변경 비교는 `analysis/stg01-nudl/main.patch`, `cli.patch`. 원본 `upstream/nudl/`은 `2a0e31a0e562941e23fcd4b7f94f9907c0ac776f`를 유지하고 변경하지 않았다. 사본의 `src/client.rs`, `src/download.rs`, `Cargo.toml`, `Cargo.lock`은 원본과 바이트 동일. 시스템 전역 설치 없음.

## 5. 명령 및 재현
기존 보고서 `cat`·`rg`, 앱/로그 위치 `ls`·제한된 `find`, `git archive v1.3.0`으로 별도 사본 생성, 파일별 해시 비교. 표준 Rust 모듈 모의 시험은 연구 사본에서 다음 명령으로 수행했다.

```sh
rustc --edition=2021 --test src/manifest.rs -o /private/tmp/stinger-nudl-manifest-tests-v2
/private/tmp/stinger-nudl-manifest-tests-v2
```

기본 샌드박스에서는 링커가 장시간 완료되지 않아 중단했다(종료 130). 이후 권한 심사를 통과한 로컬 실행에서 종료 0. 해당 시험 모듈은 표준 라이브러리와 메모리 mock만 쓰며 네트워크 인터페이스가 없다. 전체 프로그램은 `CARGO_HOME=/private/tmp/stinger-nudl-cargo CARGO_TARGET_DIR=/private/tmp/stinger-nudl-target cargo check --offline --locked`로 시도했고 Git 의존성 `zipunsplitlib` 캐시 부재로 종료 101. `--offline`이라 의존성·제조사 서버 요청은 하지 않았다. 추가 설치 없이 확인된 Homebrew `rustc`/`cargo`는 1.87.0, 프로젝트 최소 버전은 1.88.0이다.

## 6. 테스트 결과
독립 `manifest.rs` 모의 시험 **6개 통과**: 정상 JSON fixture 및 빈 목록, 알 수 없는 배포 ID, 모의 네트워크 오류 및 메타데이터 실패, 잘못된 경로 및 출력 writer 실패, 별도 빈 임시 디렉터리에서 펌웨어 파일 미생성, 가짜 다운로드 계수기의 동작 확인. 성공·오류 경로에서 mock 계수 0을 확인했고 이 모듈의 `MetadataSource` trait에는 다운로드 API 자체가 없다. 이는 **해당 모의 모듈의 증거**다. 실제 `NuClient` adapter·CLI dispatch·HTTP 파싱과 기존 `Downloader`를 계측하는 통합 실행 시험은 아니다. 잘못된 서버 JSON·수치 변환, 실제 요청 횟수·응답 상한, 연결/읽기 제한시간 및 프로세스 종료 코드는 전체 빌드 미완료로 실행 검증하지 못했다. `rustc`는 public async trait 관련 경고 2개를 냈다.

원본 `upstream/nudl` 작업 트리는 깨끗했고 고정 커밋을 유지했다. `src/main.rs`·`src/cli.rs`만 사본에서 변경했다. 시험은 제조사 클라이언트가 아닌 모의 모듈만 실행했으며 제조사 요청 0; 별도 패킷 캡처 수준의 독립 계측은 하지 않았다.

## 7. 확인된 사실

### 공식 Updater 로컬 자료
`/Applications/Navigation Updater.app`과 사용자 Application Support 설정·차량 이미지 캐시 및 과거 4개 세션 로그가 존재한다. 기존 STG03-05A는 제한된 로그·설정·캐시에서 지정 키워드를 검사했고, 당시 국내 Stinger 화면에는 파일별 manifest·CRC가 표시되지 않았다고 기록한다. 이번 파일명 기반 조회에서도 해당 경로 아래 별도 `manifest`·`.ver`·history 파일을 확인하지 못했다. 기존 EU 다운로드 자료는 있으나 국내 대상의 서버 manifest가 아니다. 로그의 전체 내용, 다른 숨김 위치·DB·인코딩은 조사하지 않아 존재 자체를 부정하지 않는다. 이미 수행한 로그 문자열 스캔은 반복하지 않았다. 로컬 자료만으로 국내 대상 파일 목록이 확보됐다고 판단할 수 없다.

### 연구 사본의 구현 범위
고정 소스와 별도인 연구 사본에 `manifest` subcommand를 추가했다. 명시적 `-r`, 배포 ID `-m`, 서버 목록에 실제 존재하는 SW `-v`를 요구한다. 모델 ID는 화면 `CKCS.S5ALC.KR`과 같은 값이라고 가정하지 않는다. `prepare_client` → 차종 목록 → 정확히 하나의 ID·버전 선택 → `get_firmware_info` → `manifest::run`의 stdout JSON 출력으로 설계했고 다운로드 경로는 호출하지 않는다. 출력은 배포 ID·서버가 반환한 차종명·선택 지역·선택 SW·각 출력 경로·크기·CRC32만 포함한다. 지도 버전·차량 모델 코드·SHA-256은 임의 생성하지 않는다. 입력 파일 경로가 절대경로, 상위 경로, 제어문자, 역슬래시 또는 콜론을 포함하면 오류로 종료하도록 작성했다. 민감 URL·GUID는 JSON에 포함하지 않고 manifest 경로에서는 tracing을 끄도록 작성했다. TLS 검증 비활성화 옵션은 manifest에 노출하지 않는다.

이 구현은 **빌드되지 않은 연구 초안**이다. 전체 의존성의 빌드 스크립트 감사, Rust 1.88+와 오프라인 의존성 준비, adapter/CLI 통합 및 다운로드 호출 계측, malformed JSON/숫자, 예외·출력 실패 시 종료 코드, 네트워크 제한시간 및 응답 크기·요청 제한의 검증이 남아 있다. `prepare_client`의 원본 HTTP client 설정에는 명시적인 제한시간을 확인하지 못했다. 시험 결과를 실제 프로그램 전체의 안전성으로 확장하지 않는다. 실제 조회·실사용 금지 상태로 둔다.

## 8. 추론 및 가설
기존 API 구조와 독립 mock은 다운로드 기능을 호출하지 않는 manifest 처리의 설계 가능성을 보여 준다. 다만 실제 CLI가 컴파일되고 adapter가 동일 경로로 동작한다는 것은 아직 검증되지 않았다. 연구 사본의 소스 작성 자체는 제조사 서버 이용 허용의 증거가 아니다.

## 9. 미검증 사항
공식 Updater 로컬 DB/로그 내부에 국내 manifest가 있는지, 정확한 국내 배포 ID·서버 응답, 공식 비회원 API 이용조건, 실제 제조사 데이터와 SD의 경로·크기·CRC 대조, system/Recovery/APK 포함 여부는 UNKNOWN. 서버 제공 CRC와 SD SHA-256은 서로 다른 알고리즘이며 동일 경로·크기만으로 내용 동일성을 확정할 수 없다.

## 10. 위험 및 제약
이용조건의 불명확성은 금지 또는 위법의 판단이 아니다. 현재 소스에는 네트워크 구현이 포함돼 있으므로 실시간 조회 전 빌드·통합 시험과 요청 범위·안전장치 검토, 이용조건 확인 및 사용자 승인 절차가 필요하다. 펌웨어 다운로드, 서버 요청, SD·차량·CAN·ECU 접근, 프로그램 실행·설정 변경, 외부 게시 없음. 별도 로컬 모의 시험 실행과 원격 소프트웨어 실행을 혼동하지 않는다.

## 11. 완료 조건 충족 여부
기존 Updater 자료와 연구 사본·fixture 작성, 독립 모듈의 6개 mock 테스트 및 원본 보호는 수행했다. **전체 프로그램 빌드와 실제 CLI/adapter의 다운로드 미호출·무파일 생성·오류 종료·잘못된 서버 JSON 검증이 미완료이므로 STG01-NUDL-02A 전체는 미완료다.** 실시간 조회 및 사용자 승인 없이 실제 배포 서버에 접근하지 않는다.

## 12. 향후 실시간 조회 준비 및 다음 작업
먼저 신뢰할 수 있는 독립 Rust 1.88+와 고정 의존성을 작업 경로에 확보하고 빌드 스크립트를 검토한 뒤, 외부 네트워크가 차단된 통합 환경에서 CLI 전체의 mock을 실행한다. 배포 ID 미존재·중복, 빈 목록, 손상 JSON·크기·CRC, 네트워크/서버 오류, 출력 실패, 다운로드 호출 횟수 0 및 파일 생성 0을 계측하고 정상·실패 종료 코드를 검증한다. 타임아웃·응답 크기 상한과 민감 정보 비노출도 보강한다.

이후 별도로 서비스의 비회원 이용 범위를 확인하고 사용자 승인을 받은 경우에만 `KR`·`kia`로 공식 제공 차종 목록을 조회해 **서버 배포 ID**와 국내 차량 모델·061 SW 대응을 검증한다. 현재 설계상 지역 검증·GUID·차종 목록의 3개 요청으로 ID를 확인하고 manifest 조회에 같은 3개와 파일 메타데이터 1개가 추가되어 최대 7개가 예상되지만 실제 리다이렉트·재시도와 실패 경로를 포함한 제한은 아직 미검증이다. 모델 ID를 추정해 입력하거나 암호/지역 제한을 우회하지 않는다. JSON 출력의 경로·크기·CRC를 기존 357개 선언과 458개 이미지 인벤토리에 대해 배포/추출 계층과 미선언 파일을 구분해 비교한다. 체크섬이 다르면 변경 후보이고 같더라도 CRC 충돌 가능성·인증 부재를 명시한다. 어떤 경우에도 실제 펌웨어 다운로드와 실차 작업은 수행하지 않는다.

## STG01-NUDL-02A-FIX 통합 검증 보완 — 2026-11-28

이 절은 위 02A 당시의 빌드 미완료 기록을 후속 결과로 보완한다. **실제 서버 조회는 여전히 보류**다. 다음 판정은 사용자 리뷰 전 작업 결과이며 단계 승인 상태를 변경하지 않는다.

### 도구와 고정 의존성

upstream `2a0e31a0e562941e23fcd4b7f94f9907c0ac776f`의 작업 트리는 깨끗하다. 연구 사본과 upstream의 `Cargo.lock` SHA-256은 모두 `0cdf2b6ccdda3dcae8d19e4124db46928270233b87b2e6b81a791056a00d2d0a`이다. Rust 공식 배포 Rust 1.90.0 (`1159e78c4`), Cargo 1.90.0 (`840b83a10`)을 `/private/tmp/stinger-rust-toolchain`에 별도 설치했다. macOS x86_64 공식 배포 아카이브 SHA-256 `da1ddcec07101c533a4521f294b9da6f439b861f6eb2b7064c817128529ab84b`은 공식 제공 `.sha256`과 일치했다. 전역 Rust 설정을 변경하지 않았다. Cargo.lock에 고정된 crates.io 패키지와 `zipunsplit` Git tag v1.0.0 commit `ca8f56f167477c9e6733db46f2b329386b33f7fb`를 별도 Cargo 캐시에 가져왔다. 접근은 Rust 배포처·Cargo 의존성 출처에 한정했다.

캐시에 있는 build.rs 목록은 `analysis/stg01-nudl/dependency_build_scripts.txt`에 보존했다. 빌드 스크립트 목록과 네트워크·프로세스 실행 관련 문자열을 점검하고 대표적인 ring 및 cap 계열 스크립트의 컴파일러 실행을 확인했다. 이는 모든 의존성 및 매크로에 대한 완전한 보안 감사는 아니다. 이후 실제 빌드와 시험에 macOS `sandbox-exec` 정책 `(version 1) (allow default) (deny network*)`를 적용했고, 별도 연결 시도는 EPERM으로 차단됨을 확인했다. 네트워크 차단은 빌드 스크립트도 포함한다. 기본 실행 권한에서 중첩 샌드박스가 거부되어 권한 심사를 거쳐 해당 네트워크 차단 명령을 실행했다.

### 재현 및 결과

연구 사본에서 다음과 같이 실행했다. `/private/tmp`의 도구 체인·캐시·실행 파일은 임시 자료이므로 삭제되면 고정 출처에서 다시 확보해야 한다.

```sh
cd analysis/stg01-nudl/research
sandbox-exec -p '(version 1) (allow default) (deny network*)' \
  /usr/bin/env PATH=/private/tmp/stinger-rust-toolchain/bin:/usr/bin:/bin:/usr/sbin:/sbin \
  CARGO_HOME=/private/tmp/stinger-nudl-cargo \
  CARGO_TARGET_DIR=/private/tmp/stinger-nudl-target CARGO_BUILD_JOBS=2 \
  cargo check --offline --locked
# 같은 sandbox 및 환경으로 차례로 실행:
# cargo build --offline --locked
# cargo test --offline --locked -- --test-threads=1
```

세 명령 모두 종료 0. 각각 `analysis/stg01-nudl/check-final.log`, `build.log`, `test.log`에 기록했다. 전체 CLI 시험 **13개 통과**, 기존 독립 모듈의 `rustc --edition=2021 --test src/manifest.rs` 시험도 별도 6개 통과(`standalone.log`). check/build의 dead-code 경고 1개와 시험용 다운로드 차단 코드에 따른 unreachable/unused 경고 5개가 있다. 연구용 debug 실행 파일 `/private/tmp/stinger-nudl-target/debug/nudl`의 SHA-256은 `39ac7190b5b852162d256232e3ed66a6dabe0139dc9c99aa8747b794d346ea45`이다. 이 해시는 이번 환경의 산출물 식별용이며 재빌드의 재현 가능한 동일 바이트를 보장하지 않는다.

### 통합 시험의 범위와 증거

연구 사본의 `src/main.rs`, `src/client.rs` 및 기존 `src/manifest.rs`에 시험과 제한을 두었다. `main`이 호출하는 동일한 dispatch와 실제 argument parser, manifest adapter, `NuClient`의 모델·파일 메타데이터 변환 및 JSON 역직렬화를 시험용 합성 전송과 연결했다. 고정 fixture 및 실행 가능한 시험 코드는 `research/`에 있다. 배포 ID는 합성값이며 실제 국내 ID로 간주하지 않는다.

정상·빈 목록, 미존재 ID, 잘못된 JSON, 필수 필드 누락, 경로 오류, 모의 HTTP·네트워크 오류, 모의 시간 초과, 8 MiB 초과, 출력 writer 오류를 시험했다. 네 가지 정상·오류 상황은 별도 시험 프로세스에서 종료 코드 0 또는 1과 빈 작업 디렉터리를 확인했다. 시험 프로세스는 운영 실행 파일의 `main` 전체를 실행하는 것이 아니라 같은 dispatch를 호출하는 테스트 헬퍼이다. 기존 list/download/verify 인자 파싱과 분기 enum을 확인했고, download에 미존재 ID를 전달해 모의 메타데이터 3회 뒤 오류로 종료되는 분기도 확인했다. 기존 명령 전체 동작의 회귀 시험은 아니다.

시험용 전송은 허용된 메타데이터 경로 4개 이외를 즉시 실패시키며 요청 수와 예기치 않은 경로를 계측한다. 각 manifest 정상 및 오류 사례에서 `NuClient::download` 실제 진입점 계수 0, 허용 외 요청 0을 단언했고, 이 진입점을 직접 호출하는 양성 대조는 차단과 계수 1을 확인했다. 따라서 이 시험 경로에서 펌웨어 본문 요청은 없다. 별도 프로세스 네 사례의 작업 디렉터리는 비어 있었다. 이는 연구 사본의 통제된 전송 시험 결과이지 제조사 서비스에서의 패킷 관측은 아니다.

manifest 전용 client는 리다이렉트를 끄고 요청 제한시간 10초, 응답 상한 8 MiB를 적용한다. 기존 upstream에는 확인된 명시 상한이 없어 과도한 응답을 제한하기 위한 잠정 연구값이며 제조사의 실제 응답 크기에 맞는지는 미검증이다. Mock의 시간 초과는 시험 시간을 줄이기 위해 50ms로 시험했으며 실제 HTTP의 10초 제한과 chunk별 8 MiB 제한을 실제 소켓 응답으로 시험한 것은 아니다. HTTP 오류와 네트워크 오류도 합성 오류다. 실제 reqwest HTTP 전송, 운영 바이너리의 전체 프로세스 종료, 기존 다운로드 명령의 end-to-end 회귀를 증명하지 않으므로 이 부분은 잔여 검증으로 둔다. 원본 `download.rs`와 Cargo.lock은 변경하지 않았다. 사본 변경 비교 `main.patch`, `cli.patch`, `client.patch`는 연구 디렉터리에 있다.

### 결론 및 남은 조건

Rust 요구사항·고정 의존성·오프라인 전체 빌드 및 위 통제 시험은 충족했다. 다만 실제 운영 바이너리의 HTTP 전송을 통제 서버에 연결한 전체 프로세스 시험과 기존 download 명령의 성공 경로 전체 회귀는 수행하지 않아 **통합 안전성 완료 조건은 부분 충족**으로 기록한다. 제조사 서버 요청·펌웨어 다운로드·실차/SD 접근은 없었다. 외부 네트워크 차단을 유지하면서 운영 바이너리 전송 경로를 주입하는 추가 시험 설계가 가능할 때 검토할 수 있으나, 실제 조회는 이용조건 검토와 별도 사용자 승인 이후에만 한다. 기존 국내 자료 반복 분석 PAUSED, 외부 자료 WAITING_FOR_EVIDENCE, 실차 ADB·Root NO_GO, Milestone 1 미달성을 유지한다.

## STG01-NUDL-02A-FINAL 최종 오프라인 검증 — 2026-11-28

### 시험 수와 보존

이전 `test.log`의 13개 안에 `manifest::tests` 6개가 들어 있다. `standalone.log`의 6개는 같은 `src/manifest.rs` 시험을 독립 바이너리에서 다시 실행한 결과이므로 19개의 서로 다른 시험으로 합산하지 않는다.

연구 소스·Cargo.lock·fixture·시험 코드·로그와 패치는 기존 `analysis/stg01-nudl/`에 유지한다. 이 경로는 Git 제외 대상이므로 Git만 복제해서는 복원되지 않는다. 임시 디렉터리가 지워져도 남도록 다음 macOS x86_64 debug 파일을 별도로 보존했다(두 파일 합계 약 45 MiB).

- `artifacts/nudl-research-x86_64`: 이전에 빌드한 연구용 CLI, SHA-256 `39ac7190b5b852162d256232e3ed66a6dabe0139dc9c99aa8747b794d346ea45`.
- `artifacts/nudl-loopback-test-x86_64`: 아래의 loopback 전용 시험 빌드, SHA-256 `9ac7050eb8a7bd9980f2dff16f21cb2670d0c1748cf481b167e5aeb814b80111`.
- `reproduce-offline.sh`: 네트워크 전체 차단 상태의 잠금 의존성 check/build/test. `reproduce-loopback.sh`: 별도 임시 복사본에 `loopback-client.patch`를 적용하고 네트워크 차단 빌드. 스크립트 구문은 `sh -n`으로 확인했다.
- `loopback_test.py`, `loopback-test.log`, `local-http-build.log`: 합성 HTTP 서버·시험 및 결과. 실행 파일은 재빌드 바이트 동일성이 보장되지 않는다.

Rust 1.90.0/Cargo 1.90.0 및 고정 출처·아카이브 해시는 위 FIX 절 참조. 재확보 시 공식 `https://static.rust-lang.org/dist/rust-1.90.0-x86_64-apple-darwin.tar.xz`와 동명의 `.sha256`을 받아 해시 `da1ddcec07101c533a4521f294b9da6f439b861f6eb2b7064c817128529ab84b` 및 공식 해시가 일치하는지 확인하고 아카이브 경로·설치 스크립트를 검토한 뒤 별도 prefix에 rustc/rust-std/cargo를 설치한다. 별도 `CARGO_HOME`에서 연구 사본의 `cargo fetch --locked`로 Cargo.lock의 crates.io 및 고정 Git 의존성을 확보한다. 이 확보 단계는 네트워크가 필요하며 제조사 서버 조회가 아니다. 그 후 스크립트의 `STINGER_RUST_BIN`, `STINGER_CARGO_HOME`, `STINGER_CARGO_TARGET`을 지정하고 실행한다. 전체 툴체인과 캐시는 복제하지 않았다. upstream은 `2a0e31a0e562941e23fcd4b7f94f9907c0ac776f`이고 깨끗하며 두 Cargo.lock SHA-256은 `0cdf2b6ccdda3dcae8d19e4124db46928270233b87b2e6b81a791056a00d2d0a`로 일치한다.

### 실제 HTTP 전송의 loopback 시험

원래 실행 파일의 API 주소는 컴파일 시 HTTPS 상수로 고정되어 있다. 원본 실행 파일에 대한 주소 주입 기능이 없고 TLS 검증을 낮추지 않는 조건에서, 원래 바이너리를 로컬 서버로 보내는 방식은 확인하지 못했다. 따라서 **별도 연구 사본에서 KOR 기본 API 상수 한 곳만 `http://127.0.0.1:18765/api/v3`로 바꾼 다음** 운영 빌드와 동일한 `cfg(not(test))` CLI·adapter·reqwest 전송 코드를 빌드했다. 변경은 `loopback-client.patch`에 있다. 로컬은 HTTP이므로 TLS 연결을 시험한 것이 아니며 인증서 검증을 비활성화하지 않았다. 이 시험은 **원래 보존된 실행 파일 자체**를 대상으로 한 증거는 아니다.

시험은 다음 정책으로 외부 네트워크를 차단하고 loopback만 허용하여 실행했다. 실제로 loopback 연결은 성공, 외부 IP 연결은 errno 1(EPERM)이었다. 합성 서버는 허용 목록 밖 요청을 기록하고 시험을 실패시킨다. 제조사 서버 요청은 없었다.

```sh
sandbox-exec -p '(version 1) (allow default) (deny network*) (allow network-inbound (local ip "localhost:*")) (allow network-outbound (remote ip "localhost:*"))' \
  /usr/bin/python3 analysis/stg01-nudl/loopback_test.py
```

Manifest 정상·빈 목록은 종료 0, 잘못된 JSON·필수 필드 누락·HTTP 503·실제 10초 요청 초과·302 redirect·닫힌 출력 파이프·미존재 배포 ID는 0이 아닌 종료를 확인했다. 각 Manifest 사례의 예기치 않은 요청은 0, 펌웨어 본문 요청 0, 작업 디렉터리 파일 0이었다. 정상 및 대부분 오류는 메타데이터 4회, 미존재 ID는 3회였다. redirect 목적지는 호출되지 않았다. 양자택일 비교를 위해 Content-Length 없는 chunked 전송에 유효한 JSON 앞 공백을 붙였다. 127×65,536바이트에 JSON을 더한 응답은 성공했고, 129×65,536바이트에 JSON을 더한 응답은 실패했다. 이것은 Content-Length만이 아니라 실제 수신 중 8 MiB 상한이 적용되는 증거다. 상한은 서버의 실제 데이터 크기에 맞는지 미검증이다.

기존 통제 전송 시험의 실제 `NuClient::download` 진입점 계수 0과 직접 호출 양성 대조(계수 1/차단)는 유지된다. loopback 운영 빌드 자체에는 해당 시험 계측이 컴파일되지 않으므로 HTTP 경로의 **함수 진입 0회**를 직접 계측한 것으로 주장하지 않는다. 해당 빌드에서는 본문 요청 0 및 파일 0을 관측했다.

### 최소 다운로드 회귀 및 상태

`src/download.rs`는 upstream과 SHA-256 `cb8eb8bcb6aa8ac5b228fb3bbad3cb0c31b2b2adcbe270378af4a9fca044e9fe`로 동일하다. 기존 list/download/verify 인자·분기 시험과 download 미존재 ID 시험을 유지한다. 추가로 loopback 서버에서 12바이트 합성 데이터를 HTTP 206으로 제공하여 실제 download 명령이 종료 0, 합성 파일의 내용과 CRC 처리를 통과함을 확인했다. 이는 재시도·중단 재개·분할 ZIP 등 전체 다운로드 동작을 검증한 것이 아니다. 사용자 데이터나 실제 펌웨어가 아니다.

- **BUILD_VERIFIED:** 예. 고정 잠금 의존성의 check/build/test 성공.
- **MOCK_VERIFIED:** 예. 이전 13개 시험과 다운로드 진입점 양성 대조.
- **HTTP_INTEGRATION_VERIFIED:** 부분. 주소만 치환한 별도 운영 구성 실행 파일의 loopback HTTP 경로를 확인했으나 원래 보존 바이너리 자체 및 TLS 통신은 미검증이다.
- **LIVE_QUERY_READY:** 아니요. 서비스 이용 범위, 정확한 대상 배포 ID·실제 응답, 사용자 승인 및 원래 바이너리의 위 제한이 남아 있다.
- **WAITING_FOR_AUTHORIZATION:** 실제 서버 조회는 이용조건 검토와 별도 사용자 승인 대기. 기존 국내 자료 반복 분석 PAUSED, 외부 자료 WAITING_FOR_EVIDENCE, 실차 ADB·Root NO_GO, Milestone 1 미달성.

실시간 조회가 승인된 경우에만 `KR`/`kia`로 지역 검증·GUID·차종 목록 3회, 공식 목록에서 배포 ID와 SW 확인 후 파일 메타데이터 1회가 설계상 필요하다. 목록 조회와 별도 재실행하면 합계 최대 7회가 예상되며 실제 응답·서버 정책은 미검증이다. 실패·예기치 않은 redirect 시 중단하고 펌웨어를 다운로드하지 않는다. 이번 작업 이후 NUDL 추가 개발을 자동으로 시작하지 않는다.

## 사용자 리뷰에 따른 오프라인 연구 종료 — 2026-11-28

사용자는 STG01-NUDL-02A-FINAL의 **제한적 연구 종료**를 승인했다. 종료가 전체 HTTP 통합 안전성 검증이나 실시간 조회를 승인한다는 뜻은 아니다.

| 상태 | 판정 |
|---|---|
| BUILD_VERIFIED | YES |
| MOCK_VERIFIED | YES |
| HTTP_INTEGRATION_VERIFIED | PARTIAL |
| OFFLINE_RESEARCH | CLOSED_WITH_LIMITATIONS |
| LIVE_QUERY_READY | NO |
| LIVE_QUERY | WAITING_FOR_AUTHORIZATION |

기존 국내 자료 반복 분석 PAUSED, 외부 자료 확보 WAITING_FOR_EVIDENCE, 실차 ADB·Root NO_GO, Milestone 1 미달성을 유지한다. 별도 loopback 빌드의 결과를 기존 보존 실행 파일 전체의 검증으로 확대하지 않는다. 기존 실행 파일 자체의 HTTP 경로, 실제 TLS 및 제조사 응답 호환성, HTTP 시험 빌드에서의 다운로드 함수 직접 계측, 기존 다운로드 기능 전체 회귀, 전체 의존성 보안 감사, 국내 배포 Manifest 및 시스템 펌웨어 구성은 미검증이다.

**복구 및 백업:** 2026-11-28 확인 시 위에 기록된 commit, Rust/Cargo 버전, Cargo.lock과 SHA-256, 연구 사본, `main.patch`·`cli.patch`·`client.patch`, `loopback-client.patch`, 두 재현 스크립트, fixture, 시험 코드·로그 및 두 실행 파일과 해시가 로컬에 있다. 연구 사본에는 별도 신규 파일 `src/manifest.rs`가 있으므로 기존 세 patch만으로 전체 사본이 복원된다고 가정하지 않는다. loopback 빌드와 기존 소스의 차이는 `loopback-client.patch`에 기록돼 있다. upstream은 고정 commit을 통해 출처에서 다시 확보할 수 있으나 향후 해당 출처의 가용성은 보장되지 않는다.

`analysis/stg01-nudl/`과 `upstream/`은 각각 `.gitignore`의 제외 대상이다. 현재 `docs/`도 Git에서 아직 추적되지 않는 상태다. 따라서 Git 이력만으로 이 산출물과 보고서를 복원할 수 없다. 권장 백업 대상은 **`analysis/stg01-nudl/` 전체와 이 보고서를 포함한 프로젝트 문서**, 오프라인 원본이 필요하다면 **`upstream/nudl/`**이다. 툴체인·Cargo 캐시는 위 재확보 절차와 고정 출처가 남아 있지만, 출처가 사라질 경우 재확보 가능성은 보장되지 않는다. 이번 확인에서 외부 전송이나 Git 추가는 하지 않았다.

NUDL 추가 연구는 공식 허용 메타데이터 경로 확인, 이용조건 검토와 별도 사용자 승인, 국내 배포 자료의 신규 연구 가치, 실제 조회 준비에 필요한 구체적 기술 결함, 또는 사용자의 명시적 추가 요청 중 하나가 있을 때만 검토한다. 실제 조회를 결정할 경우 보존 실행 파일의 미검증 사항을 재평가하고 필요한 최소 안전성 검증을 선행한다. 새 작업을 자동 생성하지 않는다.
