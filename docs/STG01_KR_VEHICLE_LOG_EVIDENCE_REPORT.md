# STG01 국내 실차 Kernel Log 및 DropBox 신규 증거 분석

2026-11-29 기준. 사용자 제공 국내 2020 Kia Stinger 3.3 GT 순정 Gen5 Standard AVN Engineering Mode 로그를 PC 정적 범위에서만 분석했다. 신규 작업 ID는 생성하지 않았고, 기존 `PAUSED` 상태를 전체 해제하지 않았다.

## 1. 작업 ID

기존 `STG01` 범위의 신규 증거 최소 분석. 신규 작업 ID 없음.

## 2. 작업 목적

국내 실차에서 직접 확보한 Kernel Log와 DropBox 자료의 파일 무결성, 비민감 기술 정보, Engineering Mode/Factory Test/ADB 관련 식별자를 확인하고 기존 해외·국내 타 차량 사례와 구분해 기록한다.

## 3. 수행한 작업

- 프로젝트 루트에 있던 원본 2개를 로컬 스크립트로 Git 제외 `private/stg01_kr_vehicle_log_20261129/originals/`에 보존했다.
- 로컬 Python 표준 라이브러리로 파일 크기, SHA-256, Magic Bytes, mtime, 인코딩, 개행/NUL, tar 멤버 구조와 경로 안전성을 확인했다.
- 원문 라인을 외부 모델 컨텍스트에 넣지 않고, 민감 정규식과 식별자 카운트를 로컬 `analysis/` 산출물에만 기록했다.
- 1차 스캔 후 누락된 Kernel Log 증거(`armv7`, `Booting`/CPU, L2 Cache, RAM, 커널 날짜, fingerprint, Board Revision, Mali, Framebuffer, Cortex-M3, p1~p23, Fastboot/Hibernation, OEM update)를 재확인하는 심층 로컬 스캐너를 추가 작성·실행했다.
- DropBox는 512 KiB 상한 스캔(1,000개)과 별도로, 상한 초과 80개 멤버를 1 MiB 청크 스트리밍으로 추가 스캔해 커버리지 공백을 줄였다.
- 멤버별 출처 추적 스크립트로 `EngineeringMode`, `SystemInfoActivity`, `setSystem`, `ro.*` 식별자의 실제 출처 멤버와 라인을 확인했다.
- 4.9 MiB `upgrade.log`를 스트리밍으로 별도 분석해 OEM 업데이터 처리 경로를 확인했다.
- 마스킹 규칙을 보강(시리얼/MAC/`ro.boot.*`/빌드 계정·호스트)하고 산출물 전체에 대해 잔여 민감 패턴 0건을 재검증했다.
- 기존 문서와 기존 JADX 산출물만 교차 비교했고 외부 조회, 다운로드, 저장소 복제는 하지 않았다.

## 4. 변경 파일

- `docs/STG01_KR_VEHICLE_LOG_EVIDENCE_REPORT.md` — 본 보고서 보완 갱신.
- `analysis/stg01_kr_vehicle_log_local_scan.py` — 1차 스캐너. 마스킹 규칙 보강.
- `analysis/stg01_kr_vehicle_log_deep_scan.py` — Kernel Log 항목별 라인 근거 + DropBox 커버리지 스캐너.
- `analysis/stg01_kr_vehicle_log_member_origin.py` — 식별자별 출처 멤버/라인 추적.
- `analysis/stg01_kr_vehicle_log_large_member_scan.py` — `upgrade.log` 스트리밍 분석.
- `analysis/stg01_kr_vehicle_log_consolidate.py` — EXT4 마운트·fstab·업데이터 집계.
- `analysis/stg01_kr_vehicle_log_final_metrics.py` — 커버리지/태그 실체 확정 지표.
- `analysis/stg01_kr_vehicle_log_overflow_scan.py` — 상한 초과 멤버 스트리밍 스캔.
- `analysis/stg01_kr_vehicle_log_20261129/*.json` — Git 제외 무결성·익명화 증거 산출물.
- `private/stg01_kr_vehicle_log_20261129/originals/*` — Git 제외 원본 보존.

위 스크립트와 `analysis/`, `private/` 자료는 모두 Git 제외 경로다. `BASELINE.md`, `ROADMAP.md`, `STINGER_NATIVE_RESEARCH_HANDOFF.md`는 이번 보고서 리뷰와 사용자 승인 전까지 변경하지 않았다.

## 5. 실행한 명령

- `python3 analysis/stg01_kr_vehicle_log_local_scan.py` — 원본 이동, 무결성 Manifest, 민감 카운트, 익명화 증거 생성.
- `python3 analysis/stg01_kr_vehicle_log_deep_scan.py` — Kernel Log 37개 패턴 라인 근거 + DropBox 커버리지.
- `python3 analysis/stg01_kr_vehicle_log_member_origin.py` — 식별자 출처 멤버 추적.
- `python3 analysis/stg01_kr_vehicle_log_large_member_scan.py` — `upgrade.log` 스트리밍 카운트.
- `python3 analysis/stg01_kr_vehicle_log_consolidate.py` — EXT4/fstab/업데이터 통합 집계.
- `python3 analysis/stg01_kr_vehicle_log_final_metrics.py` — 커버리지·태그 실체 확정.
- `python3 analysis/stg01_kr_vehicle_log_overflow_scan.py` — 상한 초과 80개 멤버 스트리밍 스캔.
- `shasum -a 256`으로 원본 2개 해시 재확인. `git check-ignore -v`, `git ls-files`, `git log --all --name-only -- private private-research analysis`, `git diff --check`로 Git 노출·무결성 확인.
- 모든 스크립트는 `[REDACTED]` 대체 후 라인 번호·카운트만 출력하며, 원문 라인은 stdout에 출력하지 않는다.

## 6. 테스트 결과

- 원본 2개는 `private/` 이동 후 SHA-256이 최초 확인값과 동일했다(`4eab…ba10`, `a2d4…f231c`). 이동 전 원본 해시는 별도 기록이 없어 "이동 후 재계산값 = 최초 확인값"까지만 보증한다.
- `git check-ignore -v`로 `private/`, `analysis/` 경로가 `.gitignore` 규칙에 실제 매칭됨을 확인했다.
- `git ls-files 'private/*' 'private-research/*' 'analysis/*'`는 비어 있고, `git log --all --name-only -- private private-research analysis`도 0건이었다. 즉 현재 로컬 Git 이력에 해당 경로 커밋이 없다.
- 7개 로컬 스크립트 모두 `python3 -m py_compile` 통과, 재실행 시 결정적(deterministic) 카운트를 반복 확인했다.
- 산출물 JSON 10개 전체에 대해 시리얼/MAC/빌드 계정/장문 숫자 패턴 잔여 0건을 확인했다.
- tar 멤버 경로 안전성 검사에서 절대 경로 또는 `..` 포함 경로는 0건이었다.
- `git diff --check`는 오류 없이 통과했다.

## 7. 확인된 사실

### 7.1 신규 로그 인벤토리 및 무결성

| 항목 | Kernel Log | DropBox |
|---|---|---|
| 원본 파일명 | `kernel_log_20261129.154756.txt` | `dropbox_20261129.154756.tar` |
| 비공개 상대 경로 | `private/stg01_kr_vehicle_log_20261129/originals/kernel_log_20261129.154756.txt` | `private/stg01_kr_vehicle_log_20261129/originals/dropbox_20261129.154756.tar` |
| 수량 | 1 | 1 |
| 크기 | 50,900 bytes | 102,723,584 bytes |
| SHA-256 | `4eab3d5a83521f48ddd6fbb1a17a2d52d3402e3571d1729a90fbbe91e00fba10` | `a2d431ac9d55a05ace22694c6086a26caffa5bfe304016c079db71e8a29f231c` |
| Magic | `3c363e5b20202020302e303030303030` (`<6>[     0.000000`) | `6976696c6f672f64726f70626f782f00` (`ivilog/dropbox/\0`) |
| 파일시스템 mtime | 2026-11-29T15:49:34.603968 | 2026-11-29T15:49:34.543440 |
| 텍스트 인코딩 | UTF-8, LF 769, CRLF 8, NUL 0 | binary/unknown, LF 508,039, CRLF 5,259, NUL 1,215,940 |
| 압축 | 없음 | tar 컨테이너, 내부 `.gz` 706개, `.txt` 369개 등 |
| 중복 | 동일 해시 중복 없음 | 동일 해시 중복 없음 |

파일명의 `154756`과 mtime은 로그 생성/복사 시각을 암시하지만, 이 값만으로 실제 이벤트 발생 시각을 확정하지 않는다. Kernel Log 내부에는 `<n>[ uptime ]` 형식의 커널 타임스탬프가 있다. 자체 SHA-256은 확보 이후 무결성 검증이며 제조사 진본 인증이 아니다.

### 7.2 민감 정보 취급

| 지표 | 탐지 카운트(보강 스캔) | 조치 |
|---|---:|---|
| VIN 패턴 | 586 | 원문 비공개 유지, 공개 보고서에 값 미기재 |
| 좌표형 숫자 | 551,615 | 원문 비공개 유지, 값 미기재 |
| MAC 패턴(콜론 표기) | 5,431 | 원문 비공개 유지, 값 미기재 |
| MAC/주소 키-값(`wifimac`, `btaddr` 등) | 532 | 마스킹 규칙 추가 적용 |
| 시리얼 키-값(`androidboot.serialno` 등) | 531 | 마스킹 규칙 추가 적용 |
| IP 패턴 | 17,011 | 원문 비공개 유지, 값 미기재 |
| 이메일 패턴 | 2,210 | 원문 비공개 유지, 값 미기재 |
| 빌드 계정/호스트 토큰 | 2,715 | 공개 문서에서 마스킹, 카운트만 기록 |
| `user.*` 형태 빌드 경로 토큰 | 1,322 | 공개 문서에서 마스킹 |
| 장문 숫자열(12자리 이상) | 12,212 | 부분 마스킹, 공개 문서 값 미기재 |
| 인증 관련 키워드 | 593 | 원문 비공개 유지, 값 미기재 |
| SSID/Wi-Fi 키워드 | 1,620 | 원문 비공개 유지, 값 미기재 |
| 전화번호 패턴 | 0 | 탐지 없음 |

정규식 탐지 카운트는 실제 민감 정보의 총량을 보장하지 않는다. 따라서 로그 전체를 잠재적 민감 자료로 계속 취급한다. 공개 문서에는 위 카운트와 비민감 식별자만 기재하고, 실제 값·빌드 담당자 계정·호스트명·시리얼·MAC·IP는 기재하지 않는다.

### 7.3 Kernel Log — 하드웨어, CPU, 빌드 (보완)

| 항목 | 확인 결과 | 출처 라인 | 검증 수준 |
|---|---|---|---|
| Telechips TCC893x | `Machine: tcc893x`, `ro.board.platform=tcc893x`, `ro.hardware=tcc893x` | L5, L384, DropBox `SYSTEM_RECOVERY_LOG` L80/L113 | `LOG_REFERENCE` |
| Linux version | `Linux version 3.1.10-tcc` | L2 | `LOG_REFERENCE` |
| 빌드 일자(커널) | `Tue Jan 14 11:02:41 KST 2025`, 드라이버 빌드 문자열 다수 `Jan 14 2025` | L2, L130, L143, L144, L167, L363 | `LOG_REFERENCE` |
| 이전 커널 헤더 | `Built against headers 3.1.10-tcc #273 SMP PREEMPT Tue Nov 11 16:34:39 KST 2014` | L362 | `LOG_REFERENCE` |
| **커널 빌드 번호** | **`#1 SMP PREEMPT`** — **실행 커널의 빌드 번호는 `#1`** | L2, L363 | `LOG_REFERENCE` |
| **Toolchain** | `gcc version 4.6.x-google 20120106 (prerelease) (GCC)` | L2 | `LOG_REFERENCE` |
| **`#273` 출처 구분** | `#273`은 **실행 커널의 빌드 번호가 아니다.** L362의 *userspace 바이너리가 빌드 당시 대조한 커널 헤더* 문자열이며, 빌드 시각 `2014-11-11`도 헤더 기준 시점이다. 실행 커널은 별도로 `#1 … 2025-01-14`(L2·L363)로 보고된다. 두 번호를 혼용하지 않는다 | L362 vs L2/L363 | `LOG_REFERENCE` / `DERIVED_FROM_LOG` |
| CPU 코어 | `ARMv7 Processor [412fc09c] revision 12`, `Brought up 2 CPUs`, `SMP: Total of 2 processors activated` | L3, L74, L75 | `LOG_REFERENCE` |
| CPU 아키텍처 | 32-bit ARM/ARMv7 (`armv7l`), ARM64 아님 | L3, L363 | `LOG_REFERENCE` |
| Cortex-A9 식별자 | `[412fc09c]`는 Cortex-A9 계열 MP Core ID로 알려진 값이나 로그에 "Cortex-A9" 문자열은 없음 | L3 | `DERIVED_FROM_LOG` |
| L2 Cache 512 KiB | `l2x0: 16 ways, CACHE_ID 0x410000c6, AUX_CTRL 0x70550001, Cache size: 524288 B` | L11 | `LOG_REFERENCE` |
| 듀얼코어 부팅 | secondary CPU wake 로그, `Brought up 2 CPUs` | L71, L74, L451 | `LOG_REFERENCE` |
| 커널 보고 메모리 | `Memory: 32MB 1667MB = 1699MB total` | L41 | `LOG_REFERENCE` |
| 물리 RAM 2 GiB | 1,699 MB에 커널 예약 영역이 포함된 구조로 보이나 "2 GiB" 문자열 없음 | L8, L41 | `ESTIMATE_NOT_LOGGED` |
| Android 버전 | `ro.build.fingerprint=LGE/koecn/koecn:4.2.2/JDQ39/…:user/release-keys` | L385 | `LOG_REFERENCE` |
| Android 4.2.2 / API 17 | `ro.build.version.release=4.2.2`, `ro.build.version.sdk=17` | DropBox `SYSTEM_RECOVERY_LOG@0000200001_…` 속성 덤프 L93/L95 | `PROPERTY_DUMP` (Kernel Log 아님) |
| 빌드 조합 | `ro.build.id=JDQ39`, `ro.build.tags=release-keys`, `ro.build.type=user` | DropBox `SYSTEM_RECOVERY_LOG@0000200001_…` L90~L101 | `PROPERTY_DUMP` |
| 제품/보드명 | `ro.product.model=TCC893X_EVM`, `ro.product.board=tcc893x_evm_emmc` | L384, `SYSTEM_RECOVERY_LOG` L102/L106 | `LOG_REFERENCE` |
| Build Fingerprint | 위 fingerprint 문자열로 직접 확인. 기존 `UNKNOWN`을 정정한다. 빌드 담당자 계정은 공개 문서에서 마스킹 | L385 | `LOG_REFERENCE` |
| Board Revision | `Board Revision : 03.02`, cmdline `lk.hw.major=03`, `lk.hw.minor=02` | L487, L37 | `LOG_REFERENCE` |
| Mali GPU 드라이버 | `Mali: Inserting Mali v600 device driver.`, `Driver revision: r5p0-01rel0` | L166~L169 | `LOG_REFERENCE` |
| GPU 모델명 | 드라이버는 v600 계열이나 실제 GPU 코어 모델명은 로그에 없음 | L166 | `DRIVER_VERSION_ONLY / UNKNOWN_MODEL` |
| Framebuffer 해상도 | `xres:800`, `yres:480`, `LCD panel is LG LGE LA070WV-SL01 800 x 480`, `screen_width=800, screen_height=480` | L147~L158 | `LOG_REFERENCE` |
| Framebuffer 색상 깊이 | `line_length:3200`, `bits_per_pixel:32` — 800×480, 32 bits per pixel | L148~L158 | `LOG_REFERENCE` |
| 물리 LCD 색상 표현 능력 | 패널/색심도 하드웨어 성능은 로그에 없음 | — | `UNKNOWN` |
| Cortex-M3 | `cortex-m3 : clk_get_rate 100000000` | L681 | `LOG_REFERENCE` |
| Cortex-M3 클럭 | `100000000` = 100 MHz | L681 | `LOG_REFERENCE` |
| SoC 세부 모델 | `tcc893x` 계열까지만 확인. `tcc8930`/`tcc892X` 표기 혼재 | L78, L144 | `PARTIAL / UNKNOWN` |
| Android ABI 목록 | `ro.product.cpu.abi=armeabi-v7a`, `abi2=armeabi` | `SYSTEM_RECOVERY_LOG` L107~L108 | `LOG_REFERENCE` (Kernel Log 아님) |

`L2 Cache`, `RAM`, `Framebuffer 해상도`는 Kernel Log가 직접 제공한다. 반면 `Android API 17`, `ABI 목록`, `ro.debuggable` 등은 시스템 속성 덤프(DropBox 내 `SYSTEM_RECOVERY_LOG`)에서 확인된 값이다. 두 출처를 같은 `LOG_REFERENCE`로 뭉뚱그리지 않는다.

### 7.3.1 Kernel Log — 내장 저장소 및 파티션 구조 (보완)

| 항목 | 확인 결과 | 출처 라인 | 검증 수준 |
|---|---|---|---|
| eMMC 전체 | `mmcblk0: mmc0:0001 R1J55A 7.28 GiB` | L250 | `LOG_REFERENCE` |
| boot 파티션 | `mmcblk0boot0 … partition 1 8.00 MiB`, `mmcblk0boot1 … partition 2 8.00 MiB`, 둘 다 `unknown partition table` | L251, L252, L254, L255 | `LOG_REFERENCE` |
| 파티션 열거 | `mmcblk0: p1 p2 p3 p4 < p5 p6 … p23 >` — p1~p23 전체 열거 | L253 | `LOG_REFERENCE` |
| 외장 SD 구분 | `mmcblk1: mmc1:5048 HDMNS 28.9 GiB`, `mmcblk1: p1` — 내장 `mmcblk0`와 별개 장치 | L573, L576 | `LOG_REFERENCE` |
| p2 | `EXT4-fs (mmcblk0p2)` 마운트, Recovery fstab상 `/system` | L311, Recovery fstab L19 | `LOG_REFERENCE` |
| p3 | `EXT4-fs (mmcblk0p3)` 마운트, Recovery fstab상 `/data` | L314, L315, Recovery fstab L15 | `LOG_REFERENCE` |
| p5 | `EXT4-fs (mmcblk0p5)` 마운트, Recovery fstab상 `/cache` | L312, L313, Recovery fstab L14 | `LOG_REFERENCE` |
| p15 | `EXT4-fs (mmcblk0p15)`, `[/ivibackup:…/p15]` | L316, L317, L418, Recovery fstab L25 | `LOG_REFERENCE` |
| p16 | `EXT4-fs (mmcblk0p16)`, `[/ivilog:…/p16]` | L318, L319, L417, Recovery fstab L26 | `LOG_REFERENCE` |
| p18 | `EXT4-fs (mmcblk0p18)`, `[/ivimymusic:…/p18]` | L320, L321, L416, Recovery fstab L28 | `LOG_REFERENCE` |
| p19 | `EXT4-fs (mmcblk0p19)`, `[/ivivr:…/p19]` | L322, L323, L415, Recovery fstab L29 | `LOG_REFERENCE` |
| p20 | `EXT4-fs (mmcblk0p20)`, `[/ivivrwork:…/p20]` | L324, L325, L414, Recovery fstab L30 | `LOG_REFERENCE` |
| p21 | `EXT4-fs (mmcblk0p21)`, `[/ivitmslog:…/p21]` | L326, L327, L413, Recovery fstab L31 | `LOG_REFERENCE` |
| p22 | `EXT4-fs (mmcblk0p22)`, `[/ivivmemo:…/p22]` | L328, L329, L412, Recovery fstab L32 | `LOG_REFERENCE` |
| p11 | Recovery fstab `/snapshot`, cmdline `wrs_ss_sbdev=/dev/block/mmcblk0p11` — Hibernation/Fastboot 스냅샷 저장 | L37, Recovery fstab L21 | `LOG_REFERENCE` |
| Hibernation 관련 | `/safeboot`=p12, `/safesystem`=p13, `/saferecovery`=p14, `/safesnapshot`=p17 | Recovery fstab L22~L27 | `LOG_REFERENCE` |
| /ivibackup | 실제 마운트·저장·복원 로그(`save partition`, `FSCK`, `restore mount`) | L418, L493, L507 | `LOG_REFERENCE` |
| EXT4 마운트 파티션 | p2, p3, p5, p15, p16, p18, p19, p20, p21, p22 (10개) | `consolidated.json` | `LOG_REFERENCE` |

파티션 **용량**은 p2/p3/p5 등에 대해 로그에 개별 크기로 기록되지 않았고, fstab의 size 컬럼은 전부 `0`(미지정)이다. 용도가 확인된 것은 fstab과 `PM:FS` 경로까지이며, p4/p6/p7/p8/p9/p10/p13/p14/p17/p23의 용도는 `UNKNOWN`이다. `/ivibackup`의 **내용과 복구 가능성**은 이 로그로 판정하지 않는다.

### 7.3.2 Kernel Log — Fastboot 및 Hibernation 구조 (보완)

| 식별자 | 확인 문맥 | 출처 라인 | 검증 수준 |
|---|---|---|---|
| `fastboot_suspend` | `[FASTBOOT] Run /system/vendor/bin/fastboot_suspend service` | L376 | `LOG_REFERENCE` |
| `fastboot_resume` | `[FASTBOOT] Run /system/vendor/bin/fastboot_resume service` | L529 | `LOG_REFERENCE` |
| `wrs_ss_data0.tar.gz` | `[FASTBOOT] /mnt/secure/wrs_ss_data0.tar.gz size: (1284 KB)` | L394 | `LOG_REFERENCE` |
| `wrs_ss_data.tar.gz` | `PM_POST_FREEZE_PROCESS: /mnt/secure/wrs_ss_data.tar.gz size: (1284 KB)` | L405 | `LOG_REFERENCE` |
| `wrs_ss_sbdev` | cmdline `wrs_ss_sbdev=/dev/block/mmcblk0p11` | L37 | `LOG_REFERENCE` |
| `PM_HIBERNATION_PREPARE` | `PM_HIBERNATION_PREPARE: PM_HIBERNATION_PREPARE` | L397 | `LOG_REFERENCE` |
| `PM_POST_HIBERNATION` | `PM_POST_HIBERNATION: PM_POST_HIBERNATION` | L528 | `LOG_REFERENCE` |
| `/data` 압축 | `PM_POST_FREEZE_PROCESS: start to compress '/data'`, `compress RESULT: '0'` | L403, L404 | `LOG_REFERENCE` |
| keystore 이동 | `PM:FS: move task [keystore] … to /dev/wrs_ss_safe/` | L411 | `LOG_REFERENCE` |
| `/mnt/secure/data` | `delete /mnt/secure/data` | L396, L407 | `LOG_REFERENCE` |

**2026-12-04 보정 — 로그 계층(facility) 구분**

위 표의 `PM_*`·`[FASTBOOT]` 태그는 **Kernel Log 파일에 들어 있으나, 모두 커널 `printk` 출력으로 단정할 수 없다.** 원본 `kernel_log_20261129.154756.txt`의 각 줄은 `<N>` priority 접두를 가지며, 집계 결과는 다음과 같다.

| 접두 | 줄 수 | 최상위 토큰 | facility / level 해석 |
|---|---:|---|---|
| `<12>` | 59 | `[FASTBOOT]` 27, `PM_THAW_PROCESS_PREPARE:` 8, `PM_POST_FREEZE_PROCESS:` 6, 기타 `start`·`insmod`·`end` 등 | `N>>3 = 1` = **`LOG_USER`**, level 4 = `LOG_WARNING` |
| `<11>` | 50 | `init:` 50 | `N>>3 = 1` = **`LOG_USER`**, level 3 = `LOG_ERR` |
| `<4>`~`<6>` | — | 커널 기동 메시지, `PM:FS:` 25 포함 | facility 0 = `LOG_KERN` |

커널 `printk`의 `KERN_*` 접두는 `<0>`~`<7>`이며 **facility는 항상 0(LOG_KERN)**이다. 따라서 `<12>`/`<11>` 줄은 **커널 printk가 생성할 수 없다**. 이 줄들은 facility 1로 `/dev/kmsg`에 기록된 것이며, 작성 주체는 커널 밖 계층이다.

**그러나 다음은 확정하지 않는다.**

| 항목 | 상태 |
|---|---|
| priority/facility 값 자체의 관측 | **`QUICKBOOT_LOG_FACILITY: OBSERVED_REPORTED`** |
| 커널 밖(userspace) 계층이 기록했다는 해석 | **`QUICKBOOT_USERSPACE_LOGGING: SUPPORTED_HYPOTHESIS`** |
| 실제 기록 프로세스의 신원 | **`QUICKBOOT_LOG_WRITER: UNKNOWN`** |

미검증 사유를 명시한다. 이 우려는 **OEM 수정 커널에서의 예외**와 **로그 수집·변환 경로의 개입** 두 가지이며, 둘 다 배제되지 않았다.
- OEM 수정 커널이 `printk`가 아닌 경로로 facility 1을 쓰는지 미확인이다.
- 로그를 수집·전송·변환하는 과정에서 priority 접두가 재작성·정규화됐을 가능성을 배제하지 않는다.
- 반대 방향 추론은 성립하지 않는다. `<6>` 줄도 userspace가 쓸 수 있으므로 **`<6>`은 커널 기원의 증명이 아니다**.

**결과적으로 이 계층 차이는 QuickBoot 구현 차이의 증거가 아니다.** 로그 문자열 대조만으로 커널 대 커널을 판별할 수 없다.
- `QUICKBOOT_LOG_MARKER_DIFFERENCE: OBSERVED_REPORTED`
- `QUICKBOOT_IMPLEMENTATION_DIFFERENCE: HYPOTHESIS`

**`PM_HIBERNATION_PREPARE` 식별자 — C457 소스 대조 정정**

이전 판본은 `PM_HIBERNATION_PREPARE`를 C457 소스에서 "0건"으로 적었다. 이는 **출력 문자열만** 찾은 협소한 검색의 결과이며 오기다.

| 확인 대상 | 결과 | 판정 |
|---|---|---|
| 식별자 정의 | `include/linux/suspend.h:272` — `#define PM_HIBERNATION_PREPARE 0x0001` | **존재** |
| 호출 지점 | `kernel/power/hibernate.c:1373` — `pm_notifier_call_chain(PM_HIBERNATION_PREPARE)` | **존재** |
| 출력 문자열 리터럴 | 소스 전체 `"PM_HIBERNATION_PREPARE` **0건** | **출력 문자열 미발견** |

**식별자 부재와 출력 문자열 미발견은 다른 사실이다.** 정확한 진술은 "C457에 식별자가 존재하며, 이 이름을 문자열로 출력하는 코드는 조사 범위에서 발견되지 않았다"이다. 나아가 **C457이 해당 이름을 절대 출력하지 않는다고 확정하지 않는다** — 조사 범위 한정이며, 주석·동적 조립·범위 밖 파일 가능성이 남는다. `PM_POST_FREEZE_PROCESS`·`PM_THAW_PROCESS_PREPARE`는 mainline notifier 목록에 없어 OEM 명칭으로 보이나, 이 역시 구현 차이의 증거가 아니다.

**2026-12-04 보정 — cmdline 예약 영역 및 QuickBoot 제어 변수**

`bootparts`·`sys.quickboot.force.disable`는 **cmdline(L37)에 존재하나 위 표에 누락**되어 있었다. 아래는 로그 원문 근거이며, **의미 해석은 별도 절(§7.3.4)**에서 분리 기록한다.

| 식별자 | 로그 원문 | 출처 | 검증 수준 |
|---|---|---|---|
| `bootparts` (hib) | `bootparts=0x7800000@0x0(hib)` → 125,829,120 B = **120 MiB** | L37 | `LOG_REFERENCE` |
| `bootparts` (swp) | `0x8800000@0x7800000(swp)` → 142,606,336 B = **136 MiB** | L37 | `LOG_REFERENCE` |
| `bootparts` 합계 | `0x8800000` + `0x7800000` = `0x10000000` = **256 MiB** | L37 | `LOG_REFERENCE` |
| `sys.quickboot.force.disable` | `sys.quickboot.force.disable=1` | L37 | `LOG_REFERENCE` |
| **`console`** | **`console=null`** — cmdline에 **존재한다** | L37 | `LOG_REFERENCE` |
| `wrs_ss_sbdev` (재확인) | `wrs_ss_sbdev=/dev/block/mmcblk0p11` | L37 | `LOG_REFERENCE` |
| `androidboot.mode` | `androidboot.mode=emmc` | L37 | `LOG_REFERENCE` |
| `androidboot.memtype` | `androidboot.memtype=2` | L37 | `LOG_REFERENCE` |

**USB 모드 정책 (Hibernation 인접)** — 동일 블록이 부팅 중 **3회** 반복 관측된다.

| 식별자 | 값 | 출처 | 검증 수준 |
|---|---|---|---|
| `persist.sys.usb.config` | `iap2,ncm` | L381, L533, L592 | `LOG_REFERENCE` |
| `sys.usb.config` | `iap2,ncm` | L382, L534, L593 | `LOG_REFERENCE` |
| `sys.usb.mode` | `usb_host` | L383, L536, L594 | `LOG_REFERENCE` |

**차량 구성 식별자 (정책 분기 근거)**

| 식별자 | 값 | 출처 | 검증 수준 |
|---|---|---|---|
| `misc.configuration.carType` | `CK` | L390 | `LOG_REFERENCE` |
| `ro.lge.ivimodel` | `1` | L387 | `LOG_REFERENCE` |
| `misc.configuration.ivimodel` | `2` | L391 | `LOG_REFERENCE` |
| `ro.lge.sw_version` | `XX.KOR.SOP.00.061` | L386 | `LOG_REFERENCE` |
| `ro.build.fingerprint` | `LGE/koecn/koecn:4.2.2/JDQ39/…:user/release-keys` (**사용자명 구간 마스킹**) | L385 | `LOG_REFERENCE` |

> `carType=CK`는 **차량별 정책 분기의 직접 근거**다. 다른 차종(`BD` 등)의 진입·메뉴 정책 관측값을 본 차량에 그대로 적용하지 않는다.
> `ro.lge.ivimodel`이 **비어 있지 않음**에도 하이버네이션이 정상 완료된 점은, IVI 모델 변수만으로 resume 분기가 결정된다는 설명을 **지지하지 않는다**. 인과는 `UNVERIFIED`다.

일반 Android Bootloader의 `fastboot` 프로토콜(USB 다운로드 모드)과 이 로그의 `[FASTBOOT]` 태그는 **다른 계층**이다. 여기서 확인된 것은 OEM Hibernation/스냅샷 계열 동작으로, `/system/vendor/bin/fastboot_suspend`·`fastboot_resume` 서비스 실행과 `/data` 압축, 스냅샷 파티션(p11) 사용이 기록된 것이다. `fastboot` 문자열만으로 부트로더 fastboot 모드 진입 가능성을 주장하지 않는다.

APK 설치 지속성, 재부팅 후 데이터 보존, 스냅샷 복원 성공 여부는 **연구 질문**으로만 기록하며 실제 동작을 확정하지 않는다.

### 7.3.4 Kernel Log — `bootparts` 의미의 읽기 전용 소스 검토 (2026-12-04)

**범위 구분**: 아래 소스는 **해외 비교용 C457 커널(`upstream/android_kernel_kia_tcc893x`)** 이며, **국내 순정 커널 구현이 아니다**. `KR_STOCK_KERNEL_IDENTITY: UNVERIFIED`를 유지한다. 검토는 **읽기 전용**이며 빌드·실행·수정을 수행하지 않았다.

**검토 결과**

| 확인 항목 | 소스 근거 | 판정 |
|---|---|---|
| `bootparts` 파싱 코드 | C457 소스 전체 `bootparts` **0건** | **`ABSENT_IN_C457_SOURCE`** |
| `hib`/`swp` 영역명 | C457 소스에 해당 영역명 **0건** | **`ABSENT_IN_C457_SOURCE`** |
| 커널 SD RAM 예약 경로 | `tcc8930_mem_reserve()` → `tcc_reserve_sdram()` (`arch/arm/mach-tcc893x/io.c:117`) → `pmap_get_info("total")` + `memblock_remove()` | `OBSERVED_IN_C457_SOURCE` |
| 예약 테이블 공급원 | ATAG `0x5443436d` (`TCCm`) → `parse_tag_tcc_pmap()` (`arch/arm/plat-tcc/pmap.c:47`) | `OBSERVED_IN_C457_SOURCE` |
| `pmap_t` 정의 | `{ char name[16]; __u32 base; __u32 size; }` (`arch/arm/plat-tcc/include/plat/pmap.h:20-24`) | `OBSERVED_IN_C457_SOURCE` |
| `pmap` 런타임 조회 | `/proc/pmap` (`pmap.c:91`) | `OBSERVED_IN_C457_SOURCE` |
| SNAPSHOT_BOOT 설정 | `kernel/power/Kconfig:170` `config SNAPSHOT_BOOT depends on PM && SWAP && ARCH_HIBERNATION_POSSIBLE` | `OBSERVED_IN_C457_SOURCE` |

**해석 (가설 — 확정 아님)**

- **확인된 사실**: 국내 실차 커널 cmdline에 `bootparts`가 **존재한다**(L37). 그리고 **조사한 C457 비교 커널 소스 범위에서는** 이를 직접 파싱하는 구현을 **발견하지 못했다**(`ABSENT_IN_C457_SOURCE`).
- **부재 ≠ 배제**: 소스 검색 범위에서 발견되지 않았다는 사실은 C457 커널에 해당 처리가 없다는 증거가 아니며, 국내 순정 커널의 처리 여부는 더욱 `UNKNOWN`이다.
- **별도 경로 확인**: 커널 측 SD RAM 캐러브아웃은 **ATAG `TCCm`(`pmap`)** 경로로 전달된다. 이 경로가 실재한다는 사실만 확인됐다.
- **관계 `UNKNOWN`**: `bootparts`와 ATAG `TCCm` 예약 테이블의 **관계는 `UNKNOWN`**이다. 양자가 동일 정보를 중복 전달하는지, 상호 변환되는지, 무관한지 확인되지 않았다.
- **소비 주체 `UNKNOWN`**: `bootparts`의 **실제 소비 주체는 `UNKNOWN`**이다. lk(부트로더) 또는 OEM userspace가 소비할 **가능성은 가설로만 유지**한다 → `SUPPORTED_HYPOTHESIS`. 확정하지 않는다.
- 하이버네이션 이미지 저장 위치는 cmdline `wrs_ss_sbdev=/dev/block/mmcblk0p11`로 **별도 지정**된다. `hib` 예약 영역(RAM)과 `p11`(eMMC)은 **서로 다른 계층**이다 → 혼동 금지.

**미검증으로 유지하는 항목 (승인 조건 §2)**

| 항목 | 상태 |
|---|---|
| `bootparts` 선언이 실제 물리 RAM 예약으로 이행되는지 | **`UNVERIFIED`** |
| `hib`/`swp`와 eMMC 영역의 정확한 대응 | **`UNVERIFIED`** |
| `p11` `/snapshot` 내부 배치 | **`UNVERIFIED`** |
| 실제 스냅샷 사용량 | **`UNVERIFIED`** |
| 실제 저장 공간 여유 | **`UNVERIFIED`** |
| `bootparts`의 **실제 소비 주체** | **`UNKNOWN`** |
| `bootparts`와 ATAG `TCCm` 예약 테이블의 **관계** | **`UNKNOWN`** |
| `sys.quickboot.force.disable`의 적용 시점·효과 | **`UNVERIFIED`** |

**로그 측 보조 관측 (해석 아님)**

- `Memory: 1710844k/1710844k available, 386304k reserved` (L42) — 총 예약량은 확인되나 **`bootparts` 합계(256 MiB = 262,144 KiB)와 일치하지 않는다**(386,304 KiB). 예약 항목이 복수이므로 **단순 비교 불가**.
- `Total reserved memory: base=…, size=…` (`tcc_reserve_sdram()`의 `printk(KERN_DEBUG)`)는 로그에 **없다**. **부재 원인은 `UNKNOWN`**이다. **정정(2026-12-04)**: `console=null`은 **cmdline(L37)에 실제로 존재하는 값**이다. 이전 판본이 이를 "가능한 설명 중 하나"로만 기술한 것은 cmdline 원문 대조 없이 작성된 오기이며, **원문 우선 원칙**에 따라 정정한다. 다만 **`console=null`의 존재만으로 `KERN_DEBUG` 출력 억제가 확정되지는 않는다** — 실제 loglevel·`misc.log.hiddenconsole=on`(L305·L581) 등 별도 변수와의 인과는 `UNVERIFIED`다. **로그 부재를 근거로 어떤 주장도 하지 않는다.**
- `bootparts`를 **QEMU 물리 RAM 설계 입력으로 확정하지 않는다.** machine 메모리 맵 후보로만 취급한다.



| 식별자 | Kernel Log 문맥 | 출처 라인 | 검증 수준 |
|---|---|---|---|
| `upgrade.lgk` | `misc.upgrade.blk=/dev/block/mmcblk1p1 /storage/sdcard1/upgrade.lgk`, USB는 `/dev/block/sda1 /storage/usb0/upgrade.lgk` | L582, L732 | `PATH_REFERENCE` |
| `misc.upgrade.blk` | 초기값 공백 → SD 삽입 후 경로 설정 | L308, L582, L667~L669 | `PATH_REFERENCE` |
| `misc.usb.path` | `none` → `/dev/block/sda1 /storage/usb0/upgrade.lgk` | L730~L733 | `PATH_REFERENCE` |
| `misc.upgrade.mode` | `none` | L712, L713 | `PATH_REFERENCE` |
| `misc.upgrade.startid` | `0` | L714 | `PATH_REFERENCE` |
| `load_misc_properties_from_partition` | 20회, misc 파티션 속성 로드 | L301~L308 등 | `LOG_REFERENCE` |
| `write_btsi_property` | 13회, `misc.*` 속성 기록 | L666~L733 | `LOG_REFERENCE` |

구분 기준은 다음과 같다.

- **파일 경로 참조**: 외장 SD(`mmcblk1p1`)와 USB(`sda1`)의 `upgrade.lgk` 경로가 실제 기록된다.
- **상태 관리**: `misc.upgrade.mode=none`, `misc.upgrade.startid=0` 값 기록은 확인되나 상태 전이 규칙은 미확인.
- **실제 처리 구현**: Kernel Log에는 없다. DropBox `upgrade.log`에서 업데이터 실행 흔적이 확인된다(7.6.4).
- **암호화·서명 검증**: Kernel Log에는 없다. `upgrade.log`의 `LGUInitDecrypt`/`verify_upgradeimage`/`verifyok`는 리커버리 업데이터의 **실행 로그**이며, 알고리즘·키 관리·검증 구현 본체는 `UNKNOWN`이다.

STG03의 `upgrade.lgk` 정적 분석(구조 불투명, ENC 복호화 미확인)과 이 로그는 서로 다른 층위다. 로그는 "업데이터가 해당 파일을 열어 복호화·검증 루틴을 호출했다"는 실행 흔적을 보여 주지만, 암호 체계 자체를 규명하지 않는다.


| 식별자 | 카운트 | 문맥 구분 | 판정 |
|---|---:|---|---|
| `android_usb` | 11 | 드라이버 init/ready 및 `already disabled` 로그, FASTBOOT CHK 문맥 | `LOG_REFERENCE` |
| `gadget` | 5 | Mass Storage Function, LUN 2, random ethernet address | `LOG_REFERENCE` |
| `sys.usb.config` | 6 | `[FASTBOOT] CHK:` 설정 문자열, 예 값 `iap2,ncm` | `LOG_REFERENCE / SETTING_STRING` |
| `persist.sys.usb.config` | 3 | `[FASTBOOT] CHK:` 설정 문자열 | `LOG_REFERENCE / SETTING_STRING` |
| `cdc_ncm`, `cdc_ether`, `usbhid` | 각 1~2 | USB 네트워크/HID 드라이버 등록 | `LOG_REFERENCE` |
| `ehci_hcd`, `tcc-xhci` | 1 / 3 | USB Host 컨트롤러 등록 | `LOG_REFERENCE` |
| `adbd` | 0 | Kernel Log 지정 스캔에서 미확인 | `NOT_FOUND_IN_SCOPED_SCAN` |
| `configfs`, `FunctionFS` | 0 | Kernel Log 지정 스캔에서 미확인 | `NOT_FOUND_IN_SCOPED_SCAN` |
| `ro.debuggable`, `ro.secure` | 0 | Kernel Log 지정 스캔에서 미확인 | `NOT_FOUND_IN_SCOPED_SCAN` |
| USB VID/PID | — | 물리 열거 VID/PID 로그 미확인 | `NOT_FOUND_IN_SCOPED_SCAN` |

Kernel Log의 USB Mass Storage/NCM 문맥은 USB gadget/driver 초기화 또는 설정 확인이지 ADB 활성화, adbd 실행, 물리 ADB 연결을 뜻하지 않는다. `ehci_hcd`/`tcc-xhci`는 Host 컨트롤러 등록이며, 기기 자체의 USB Device(gadget) 역할 가능성과 Host/Device 역할 확정은 별개다.

### 7.5 DropBox 구조 및 분석 커버리지

| 항목 | 확인 결과 |
|---|---|
| 컨테이너 | tar, 멤버 1,115개, 정규 파일 1,101개, 디렉터리/링크 14개 |
| 내부 크기 합 | 101,846,497 bytes, 최대 멤버 9,246,201 bytes |
| 접두확장자 | `.gz` 706, `.txt` 369, `.pcm` 10, `.log` 5, `.zip` 1 등 |
| 경로 안전성 | 절대 경로/`..` 포함 0건 |

분석 커버리지는 다음과 같다.

| 구분 | 수량 | 처리 |
|---|---:|---|
| 전체 tar 멤버 | 1,115 | — |
| 정규 파일 | 1,101 | — |
| 비정규(디렉터리/링크) | 14 | 분석 제외 |
| 미지원 형식(확장자 기준, 본 스캔 제외) | 21 | 제외 |

전체 1,115개 중 정규 파일 1,101개, 비정규 14개다. 분석 성공 1,000개, 초과분 스트리밍 접근 84개, 압축 해제 실패 2개, 미지원 형식 21개다. 범주는 겹칠 수 있다. 정규 파일 1,101개 중 84개는 512 KiB를 초과해 스트리밍으로 접근했고, 1,000개는 상한 내 본 스캔으로 접근했다. 압축 해제 실패 2건은 내용을 확인하지 못했으므로 `UNSCANNED`로 남긴다.

DropBox라는 명칭만으로 Android DropBoxManager 산출물이라고 단정하지 않는다. 다만 `SYSTEM_RECOVERY_LOG`, `SYSTEM_BOOT`, `SYSTEM_LAST_KMSG`, `SYSTEM_TOMBSTONE`, `system_app_crash`, `system_app_anr` 태그가 실제 파일명과 내용에 확인돼 Android DropBox 계열 산출물과 정합적인 구조를 보인다. 파일명 자체에 `ivilog/dropbox/` 문맥이 있다.

태그별 실제 파일 수는 다음과 같다(파일명 접두 기준).

| 태그 | 파일 수 | 성격 |
|---|---:|---|
| `SYSTEM_BOOT` | 150 | 부팅 로그 |
| `SYSTEM_TOMBSTONE` | 111 | 네이티브 크래시 덤프 |
| `system_app_crash` | 16 | 앱 크래시 |
| `SYSTEM_RECOVERY_LOG` | 10 | **리커버리 세션 로그 + 속성 덤프** |
| `SYSTEM_LAST_KMSG` | 1 | 이전 커널 로그 |
| `system_app_anr` | 2 | ANR |

`SYSTEM_BOOT` 150개는 파일명 세션 접두가 모두 서로 다르고(`distinct=150`), 파일명 타임스탬프가 약 40일 범위에 분포한다. 즉 단일 세션의 중복 사본이 아니라 **여러 부팅 세션의 로그**로 보인다. 다만 이는 파일명 기준 추정이며, 각 세션의 실제 부팅 성공/실패 여부는 개별 내용 검증이 필요하다.

### 7.5.1 태그 문자열 71건의 실체 (중요 정정)

이전 초안의 "`SYSTEM_LAST_KMSG` 76건" 등은 실제 이벤트 건수가 아니다. 재확인 결과 5개 태그 문자열은 **동일한 71개 멤버**에서 각각 1회씩 나타나며, 문맥은 모두 파일 부재 통보 로그다.

```
D InfoBigDataService: SYSTEM_LAST_KMSG's file is null or not exist
D InfoBigDataService: SYSTEM_TOMBSTONE's file is null or not exist
D InfoBigDataService: system_app_crash's file is null or not exist
D InfoBigDataService: system_app_anr's file is null or not exist
D InfoBigDataService: system_server_crash's file is null or not exist
```

출처는 `telemetics_log@*.txt` 계열이고, 토큰 5종의 멤버 집합이 완전히 동일하다(`same_set=True`). 따라서 이 71건은 **크래시/커널 이벤트 증거가 아니라 수집기가 파일을 찾지 못했다는 로그**다. 태그 존재 여부는 위 7.5 표의 실제 파일명 기준으로만 판단해야 한다.

### 7.6 DropBox 식별자 — 출처와 검증 수준

| 식별자 | 원 Occurrence | 출처 멤버 | 검증 수준 | 판정 |
|---|---:|---|---|---|
| `EngineeringMode` | 129 / 14 members | `system_app_crash@*.txt.gz` 계열 | `LOG_REFERENCE` | 네이티브 `HNavigationEngineeringAdaptor::setEngineeringMode(std::string)` 로그 참조 |
| `SystemInfoActivity` | 69 / 1 member | `system_app_crash@0539200001_…txt` | `CALL_SITE` | `com.lge.ivi.engineermode/.SystemInfoActivity` **실제 Activity 실행 기록** |
| `setSystem` | 103 / 103 members | `ivitmslog/vcrm/syslog/telemetics_log@*.txt` | **`FALSE_POSITIVE`** | 실체는 `SystemLogVcrmService: [setSystemLogRunningStatus]`의 부분 문자열 |
| `ro.debuggable` | 1 / 1 member | `SYSTEM_RECOVERY_LOG@0000200001_…txt.gz` | `PROPERTY_DUMP` | `ro.debuggable=1` (리커버리 이미지 속성 덤프) |
| `ro.secure` | 1 / 1 member | `SYSTEM_RECOVERY_LOG@0000200001_…txt.gz` | `PROPERTY_DUMP` | `ro.secure=1` |
| `ro.build.version.sdk` | 1 / 1 member | `SYSTEM_RECOVERY_LOG@0000200001_…txt.gz` | `PROPERTY_DUMP` | `ro.build.version.sdk=17` |
| `adbd` | 0 | — | `NOT_FOUND_IN_SCOPED_SCAN` | 84개 초과 멤버 스트리밍에서도 0 |
| `MiscManager`, `MicomFactoryService`, `InputPasswordExt`, `adb_hide`, `ADB_HIDE_FEATURE`, `mDispAdb`, `Module Info`, `sendCmd`, `amossu`, `FactoryTest`, `FACTORY_TEST`, `HKMC_EngineerMode`, `com.hkmc.misc`, `com.hkmc.software.ium` | 0 | — | `NOT_FOUND_IN_SCOPED_SCAN` | 부재 확정 아님 |

### 7.6.1 `setSystem` — 새로운 정정 (중요)

이전 초안은 `setSystem`을 "96개 멤버에서 문자열 발견"으로 기록했다. 재확인 결과 이는 **부분 문자열 오탐**이다. 실제 문맥은 전부 다음 형태다.

```
I SystemLogVcrmService: [setSystemLogRunningStatus] isSystemLogActivated -> false, isSystemLogRunning -> false
```

- 출처는 `ivitmslog/vcrm/syslog/telemetics_log@*.txt`(103개 멤버)이며, 이는 VCRM 시스템 로그 서비스의 상태 로그다.
- `setSystem` 뒤에 항상 `LogRunningStatus`가 이어진다. `setSystem(`, `setSystem `, `setSystem=`, `setSystem"` 등 **호출/구현 형태는 0건**이다.
- 따라서 이 발견은 Veloster N의 OEM USB 디버깅 API `setSystem`과 **무관**하다. 동일하다고 가정하지 않는다.
- 국내 실차에서 `setSystem` API의 호출, 인자, 구현 본체는 여전히 `UNKNOWN`이다.

### 7.6.2 `EngineeringMode` — 네이티브 로그 참조

- 129회 / 14개 `system_app_crash` 멤버.
- 문맥은 `[JsonCppLogger] Function[std::string HNavigationEngineeringAdaptor::setEngineeringMode(std::string)] Line[557]` 형태의 **C++ 함수 이름 로그**다.
- 이는 `setEngineeringMode` 함수가 존재하고 호출됐다는 `LOG_REFERENCE`/`CALL_SITE` 수준 증거다.
- 그러나 `HKMC_EngineerMode`, 인증 절차, 비밀번호 검증, ADB 메뉴 노출 로직은 이 문자열에 없다. 구현 본체는 `UNKNOWN`이다.

### 7.6.3 `SystemInfoActivity` — 실제 Activity 실행 기록

- 69회 / 1개 멤버(`system_app_crash@0539200001_…txt`).
- 문맥은 `I/am_activity_launch_time: [0,…,com.lge.ivi.engineermode/.SystemInfoActivity,201,201]`, `I/ActivityManager: Displayed com.lge.ivi.engineermode/.SystemInfoActivity: +201ms`다.
- 패키지 `com.lge.ivi.engineermode`(v185 / 2.8.5)가 크래시 로그의 `Process:`/`Package:`로도 확인된다.
- 이는 해당 Activity가 **실제로 실행되어 화면에 표시됐다**는 `CALL_SITE` 수준 증거다. 다만 이 멤버의 크래시 원인은 `ClassCastException`(LayoutParams)으로, 엔지니어모드 UI 렌더링 결함이다. 정상 동작이나 ADB 메뉴 존재를 뜻하지 않는다.

### 7.6.4 `upgrade.log` — OEM 업데이터 실행 흔적

4.9 MiB / 102,824줄 멤버를 스트리밍 분석한 결과다.

| 항목 | 카운트 | 의미 |
|---|---:|---|
| `LGUInitDecrypt` | 217 | `LGUInitDecrypt(/sdcard/upgrade.lgk)` 형태로 **LGK 복호화 초기화 호출** |
| `LGUReleaseDecrypt` | 197 | 복호화 핸들 해제 |
| `misc.lock.state is [inupgrade]` | 27 | 업그레이드 잠금 상태 |
| `sendMainUpgradeStart` | 102 | 메인 업그레이드 시작 메시지 |
| `verify_upgradeimage` | 36 | `partition verifying start : part_id=…` |
| `verifyok` | 18 | 파티션/부트로더 검증 성공 표기 |
| `partition upgrade complete` | 36 | 파티션 업그레이드 완료 |
| `PROP_KEY_UPGRADE_FAIL_PART` | 75 | 실패 파티션 속성 기록 |
| 검증 대상 `part_id` | 1, 2, 6, 11, 12, 13, 14, 17 | 부트/시스템/회복/스냅샷 파티션 계열(`verify_upgradeimage`) |
| `safety_set_next_stopped_part` 인덱스 | 100, 101, 112, 123, 126, 127 | 안전부팅/safeboot 인덱스. mmcblk 파티션 번호와 동일하지 않음 |

핵심 해석은 다음과 같다.

- `LGUInitDecrypt`는 **LGK 복호화 루틴이 실제 호출됐다**는 실행 증거다. STG03의 정적 "ENC 복호화 미확인"을 **실행 로그 수준에서 보완**한다.
- `verify_upgradeimage` + `verifyok`는 **파티션 검증 단계가 존재하고 성공 표기가 기록됐다**는 증거다.
- 그러나 로그에는 암호 알고리즘, 키, 서명 검증 방식, 실패 시 롤백 정책이 없다. 따라서 **암호화·서명 체계의 구현 본체는 `UNKNOWN`**이다. `verifyok`는 "검증 루틴이 성공을 반환했다"는 로그일 뿐, 검증 강도나 위조 불가능성을 증명하지 않는다.
- `PROP_KEY_UPGRADE_FAIL_PART` 75건은 실패한 파티션 기록이며, 성공 카운트와 별개다. 실패 원인과 복구 결과는 이 로그만으로 판정하지 않는다.
### 7.7 국내 Engineering Mode 구성요소 증거 목록

로컬 DropBox의 실제 crash/log 기록에서 관찰된 구성요소만 정리한다. 전체 Activity 목록을 확보하지 못했으므로 **관찰된 구성요소 목록**으로 한정한다.

| 구성요소 | 문맥 | 출처 | 검증 수준 |
|---|---|---|---|
| `com.lge.ivi.engineermode` | `Process:`/`Package:` 값, `Start proc ... uid=1000`, `am_proc_bound` | `system_app_crash@03056…`, `03063…`, `03057…`, `05392…` | `LOG_REFERENCE` |
| `.receiver.VRReceiver` | `Start proc com.lge.ivi.engineermode for broadcast .../receiver.VRReceiver` | crash 로그 3개 멤버 | `LOG_REFERENCE` |
| `.SystemInfoActivity` | `am_activity_launch_time`, `Displayed`, `onWindowVisibilityChanged` | `system_app_crash@0539200001_…` | `CALL_SITE` |
| `.Engineering` | InputDispatcher channel, 시스템 Activity 창으로 관찰 | 동일 멤버 | `LOG_REFERENCE` |
| `.SystemErrorHandlingHistory` | `activityResume info=ActivityInfo{...}`, `Launching: ComponentInfo{...}`, `am_on_resume_called` | 동일 멤버 | `CALL_SITE` |
| `SystemInfoActivity` Java stack | `java.lang.ClassCastException: LinearLayout$LayoutParams cannot be cast to RelativeLayout$LayoutParams`, `am_crash` | 동일 멤버 | `CALL_TRACE` |
| `HNavigationEngineeringAdaptor::setEngineeringMode(std::string)` | `[JsonCppLogger] Function[...] Line[557]` C++ 함수 로그 | `system_app_crash` 14개 멤버 | `LOG_REFERENCE` |
| OEM Framework | `android.content.pm.IPackageManager`, `ActivityManager`, `PowerStateService`, `ModeService`, `ActivityThread`, `InputDispatcher` | crash/log 문맥 | `FRAMEWORK_REFERENCE` |
| 참조 경로/라이브러리 | 로그에 확인된 앱 내부 파일 경로는 있으나 APK/ODEX/공유 라이브러리 설치 경로는 미확인 | — | `NOT_FOUND_IN_SCOPED_SCAN` |

`FactoryTest`, `MicomFactoryService`, `InputPasswordExt`, `HKMC_EngineerMode`, `com.hkmc.misc`, `com.hkmc.software.ium`, `ADB_HIDE_FEATURE`, `amossu`, `adbd`는 84개 초과 멤버 스트리밍을 포함한 지정 스캔에서 `NOT_FOUND_IN_SCOPED_SCAN`이다. 이는 부재 확정이 아니며, Factory Test/Diagnosis 구현은 `UNKNOWN`을 유지한다.

### 7.8 Recovery 로그 10개 비교

`SYSTEM_RECOVERY_LOG` 10개 중 1개(`@0000200001_…txt.gz`, 412줄)는 속성 덤프와 recovery 문맥을 포함하고, 나머지 9개는 각각 65줄의 세션 로그다. 10개 모두 해시가 달라 단순 중복 사본은 아니며, 확인된 속성 덤프는 하나다.

| 비교 항목 | 결과 | 검증 수준 |
|---|---|---|
| Recovery Build Fingerprint | `LGE/koecn/koecn:4.2.2/JDQ39/…:user/release-keys` 1건, 빌드 계정 마스킹 | `PROPERTY_DUMP` |
| Android / Kernel | `release=4.2.2`, `sdk=17`, `id=JDQ39`, `hardware=tcc893x` | `PROPERTY_DUMP` |
| 빌드 날짜 | 속성 덤프에 `ro.build.date=2020. 03. 24. … KST`; 커널 빌드 `2025-01-14`와 다름 | `PROPERTY_DUMP` / `LOG_REFERENCE` |
| 정상 부팅과 Recovery 구분 | 9개 65줄 로그는 recovery 세션, 1개는 recovery 이미지 속성 덤프. 정상 부팅 시스템 속성과 동일시하지 않음 | `LOG_REFERENCE` / `PROPERTY_DUMP` |
| `ro.debuggable` / `ro.secure` | `ro.debuggable=1`, `ro.secure=1` 모두 recovery 이미지 속성 덤프에만 확인 | `PROPERTY_DUMP` |
| Recovery 식별자 | `recovery` 문자열 139회, `ro.boot.mode=emmc`, `ro.factorytest=0` | `LOG_REFERENCE` |
| fstab / 파티션 | Recovery 세션 로그 1건의 `recovery.emmc.fstab` 테이블 **22행 = eMMC 19행 + 비-eMMC 3행**. `by-num/pN` 라인 220회는 별도 계수. 7.10 참조 | `LOG_REFERENCE` |
| Mount Point | `/boot`, `/cache`, `/data`, `/misc`, `/recovery`, `/sdcard`, `/system`, `/splash`, `/snapshot`, `/safeboot`, `/safesystem`, `/saferecovery`, `/ivibackup`, `/ivilog`, `/safesnapshot`, `/ivimymusic`, `/ivivr`, `/ivivrwork`, `/ivitmslog`, `/ivivmemo` | `LOG_REFERENCE` |
| 업데이트 검증 | `upgrade` 36회, `verify` 18회. `upgrade.log` 실행 로그와 별개 | `LOG_REFERENCE` |
| Recovery 오류/복구 결과 | 실제 recovery 진입 성공, 오류, factory reset, 복구 성공 여부는 미확인 | `UNKNOWN` |
| `adbd` | 10개에서 0건 | `NOT_FOUND_IN_SCOPED_SCAN` |
| 중복/다른 빌드 | 10개 해시 모두 다름. 속성 덤프는 1건이며 다른 빌드 fingerprint는 미확인 | `LOG_REFERENCE` |

Recovery 로그 존재만으로 실제 Recovery 접근, ADB, Root 또는 복구 성공 가능성을 확정하지 않는다. `ro.debuggable=1`은 정상 Android 속성으로 해석하지 않는다.

### 7.9 OEM 업데이터 로그 확정 문맥

| 식별자 | 출현 | 실제 문맥 | 판정 |
|---|---:|---|---|
| `upgrade.lgk` | 726 | `miscpartition_refresh/getfilename/lpr1_makefilepath` 경로 구성 + `LGUInitDecrypt(/sdcard/upgrade.lgk)` | `LOG_REFERENCE` |
| `LGUInitDecrypt` | 217 | `[posixfs_open][215]LGUInitDecrypt(/sdcard/upgrade.lgk) [0]` | `CALL_SITE` |
| `verify_upgradeimage` | 36 | `[verify_upgradeimage][372]partition verifying start : part_id=…, size=…` | `CALL_SITE` |
| `verifyok` | 18 | `[recovery_log][305]emergency Boot status: verifyok`, `[mainupdate_simulate_bootloader_verification][445]updatebootloader result = verifyok` | `LOG_REFERENCE` |

문자열 출현 횟수와 실행/성공 횟수는 다르다. `upgrade.lgk` 726회는 경로·파일명 문맥을 포함하고, `LGUInitDecrypt` 217회는 복호화 초기화 호출로 읽는다. `verify_upgradeimage` 36회는 검증 호출, `verifyok` 18회는 성공 표기다. 관련 프로세스/패키지명, 실행 파일 또는 라이브러리명, 알고리즘, 키, 서명 구조는 로그에 없어 `UNKNOWN`이다. 암호화 우회나 업데이트 실행은 하지 않았다.



### 7.10 파티션 매핑 출처별 정리

**2026-12-04 정정 — 출처 표기 오류.** 이전 판본은 p1~p23 매핑의 출처를 "Kernel fstab"과 "Recovery fstab" 두 개로 적었다. 원본 재대조 결과 **"Kernel fstab"이라는 출처는 존재하지 않는다**. Kernel Log에는 `fstab_name` 0건, `/boot emmc` 0건, `/system ext4` 0건이며, 마운트 경로와 `by-num/pN` 장치가 같은 줄에 결합된 행도 0건이다(`by-num/pN`은 전부 `PM:FS` 문맥의 단독 표기). 아래 표의 모든 매핑은 **Recovery 세션 로그 1건의 `recovery.emmc.fstab` 테이블**에서 나온 단일 출처다. 따라서 "두 출처를 임의로 합치지 않는다"는 이전 전제는 성립하지 않는다.

**Provenance (단일 출처)**

| 항목 | 값 |
|---|---|
| 출처 위치 | Kernel Log **아님**. DropBox tar 내 `SYSTEM_RECOVERY_LOG@*…txt.gz` 멤버 (파일명은 마스킹) |
| 멤버 규모 | 412줄. 속성 덤프 + recovery 문맥 + fstab 테이블 혼재 |
| 테이블 헤더 | `recovery filesystem fstab_name : /etc/recovery.emmc.fstab` |
| 테이블 번호 행 | **22행** (index 0~21) |
| 인용 줄번호 규칙 | **멤버 줄번호 = 테이블 index + 12** (전 22행에서 delta=12 일정, 검증 완료) |
| 적용 대상 | 위 `SYSTEM_RECOVERY_LOG@*…txt.gz` 멤버 1건에만 적용. 다른 9개 세션 로그·Kernel Log에는 적용하지 않는다 |

**행 수 정합 — 20행과 19개 파티션의 차이**

테이블 index 1~20은 **20행**이나, 그중 eMMC 파티션(`by-num/pN`)을 가리키는 행은 **19행**이다. 차이 1행의 성격은 확인됐다.

| 구분 | index | 마운트 | 장치 | 판정 |
|---|---|---|---|---|
| 차이 1행 | 6 | `/sdcard` | `/dev/block/mmcblk1` / `mmcblk1p1` | **외장 SD**. `mmcblk0`(eMMC)의 파티션이 아니므로 `pN` 매핑에서 제외되는 것이 정상 |
| (참고) 테이블 선두 | 0 | `/tmp` | `ramdisk` | eMMC 아님 |
| (참고) 테이블 말미 | 21 | `/usb` | `/dev/block/sda1` / `sda` | USB 저장장치. eMMC 아님 |

즉 **22행 = eMMC 19행 + 비-eMMC 3행(`/tmp`, `/sdcard`, `/usb`)**이다. 미확인으로 남는 행은 없다.

**선언 / 마운트 관측 / 파티션 존재 구분**

| 구분 | 해당 파티션 | 의미 |
|---|---|---|
| **선언 + 마운트 관측** | p2, p3, p5, p15, p16, p18, p19, p20, p21, p22 | Recovery 테이블 선언과 `EXT4-fs (mmcblk0pN)` 관측이 모두 존재 |
| **선언만** (마운트 관측 없음) | p1, p6, p8, p9, p11, p12, p13, p14, p17 | Recovery 이미지가 **가정한** 항목. 정상 부팅에서의 마운트는 관측되지 않음 |
| **선언·관측 모두 없음** | p4, p7, p10, p23 | 커널 파티션 열거에만 존재. 용도 `UNKNOWN` |

p1~p23 열거(`mmcblk0: p1 p2 … p23`)는 커널 로그의 **파티션 존재** 사실이며, 위 표의 **선언**과 **마운트 관측**과 각각 별개 계층이다. 선언이 있다고 마운트가 있었던 것은 아니고, 마운트 기록이 없다고 파티션이 없거나 장애가 있었던 것도 아니다. **raw 파티션에 파일시스템 마운트 기록이 없다는 사실을 장애·미사용·손상의 근거로 사용하지 않는다.**

| 파티션 | 매핑/파일시스템 | 출처 | 검증 수준 |
|---|---|---|---|
| p1 | `/boot` emmc | Recovery fstab | `LOG_REFERENCE` |
| p2 | `/system` ext4 | Recovery fstab + `EXT4-fs (mmcblk0p2)` | `LOG_REFERENCE` |
| p3 | `/data` ext4 | Recovery fstab + `EXT4-fs (mmcblk0p3)` | `LOG_REFERENCE` |
| p4 | 미확인 | — | `UNKNOWN` |
| p5 | `/cache` ext4 | Recovery fstab + `EXT4-fs` | `LOG_REFERENCE` |
| p6 | `/recovery` emmc | Recovery fstab | `LOG_REFERENCE` |
| p7 | 미확인 | — | `UNKNOWN` |
| p8 | `/splash` emmc | Recovery fstab | `LOG_REFERENCE` |
| p9 | `/misc` emmc | Recovery fstab + `get/set_bootloader_message_block` | `LOG_REFERENCE` |
| p10 | 미확인 | — | `UNKNOWN` |
| p11 | `/snapshot` emmc, `wrs_ss_sbdev` | Recovery fstab + cmdline | `LOG_REFERENCE` |
| p12 | `/safeboot` emmc | Recovery fstab | `LOG_REFERENCE` |
| p13 | `/safesystem` ext4 | Recovery fstab | `LOG_REFERENCE` |
| p14 | `/saferecovery` emmc | Recovery fstab | `LOG_REFERENCE` |
| p15 | `/ivibackup` ext4, 실제 마운트 | Recovery fstab + `EXT4-fs` | `LOG_REFERENCE` |
| p16 | `/ivilog` ext4, 실제 마운트 | Recovery fstab + `EXT4-fs` | `LOG_REFERENCE` |
| p17 | `/safesnapshot` emmc | Recovery fstab | `LOG_REFERENCE` |
| p18 | `/ivimymusic` ext4, 실제 마운트 | Recovery fstab + `EXT4-fs` | `LOG_REFERENCE` |
| p19 | `/ivivr` ext4, 실제 마운트 | Recovery fstab + `EXT4-fs` | `LOG_REFERENCE` |
| p20 | `/ivivrwork` ext4, 실제 마운트 | Recovery fstab + `EXT4-fs` | `LOG_REFERENCE` |
| p21 | `/ivitmslog` ext4, 실제 마운트 | Recovery fstab + `EXT4-fs` | `LOG_REFERENCE` |
| p22 | `/ivivmemo` ext4, 실제 마운트 | Recovery fstab + `EXT4-fs` | `LOG_REFERENCE` |
| p23 | 미확인 | — | `UNKNOWN` |

`p2=/system` 근거는 Recovery fstab의 `/system ext4 /dev/block/platform/bdm/by-num/p2`와 Kernel Log의 `EXT4-fs (mmcblk0p2)`다. `p11=/snapshot` 근거는 Recovery fstab의 `/snapshot emmc .../p11`과 cmdline `wrs_ss_sbdev=/dev/block/mmcblk0p11`이다. Recovery fstab은 Recovery 이미지 관찰값이며 현재 정상 시스템 구성을 보증하지 않는다. `/ivibackup` 존재와 실제 백업 복구 가능성은 구분한다.

## 8. 추론 및 가설

- Kernel Log의 `tcc893x`, `ARMv7`, `Brought up 2 CPUs`, `l2x0 … 524288 B`, `Memory: … 1699MB total`, `Linux 3.1.10-tcc`, `xres:800/yres:480`, `bits_per_pixel:32`는 기존에 UNKNOWN이던 국내 AVN 하드웨어 플랫폼 정보를 **직접 확인**한 신규 사실이다.
- `[412fc09c]`는 Cortex-A9 계열 MP Core ID로 알려져 있으나 로그에 "Cortex-A9" 문자열은 없다. 따라서 "Cortex-A9"는 `DERIVED_FROM_LOG`이며 `LOG_REFERENCE`로 승격하지 않는다.
- `Memory: 32MB 1667MB = 1699MB total`은 물리 RAM 2 GiB 구성과 정합적이지만, 로그에 "2 GiB"가 없으므로 **추정**으로만 기록한다.
- `sys.usb.config=iap2,ncm`은 FASTBOOT CHK 문맥의 설정 문자열이며, ADB ON/OFF나 OEM USB 디버깅 성공을 뜻하지 않는다.
- `system_app_crash`의 `HNavigationEngineeringAdaptor::setEngineeringMode(std::string)`는 엔지니어링 모드 상태 설정 C++ 함수가 **호출됐다**는 증거다. 다만 인증·권한·화면 흐름은 별개이며 구현 본체는 여전히 `UNKNOWN`이다.
- `com.lge.ivi.engineermode/.SystemInfoActivity` 실행 기록은 해당 Activity가 실제로 표시됐다는 `CALL_SITE` 증거다. 크래시 원인이 LayoutParams `ClassCastException`이므로 "정상 동작"이 아니라 "실행 중 UI 결함"으로 해석해야 한다.
- `setSystem` 103건은 `[setSystemLogRunningStatus]` 부분 문자열 오탐이다. Veloster N OEM USB 디버깅 API와의 동일성은 **어떤 수준으로도** 지지되지 않는다.
- `ro.debuggable=1`은 `SYSTEM_RECOVERY_LOG`(리커버리 이미지 속성 덤프)에서 확인됐다. 이는 **리커버리 이미지 속성**이며, 정상 부팅 시스템의 `ro.debuggable` 값이나 adbd 실행을 직접 증명하지 않는다. `ro.secure=1`이 동시에 존재하므로 "디버거블이지만 secure"라는 조합의 실제 의미는 추가 검증이 필요하다.
- `upgrade.log`의 `LGUInitDecrypt(/sdcard/upgrade.lgk)` 217회는 **LGK 복호화 루틴의 실제 호출**을 보여 준다. 이는 STG03 정적 분석의 "ENC 복호화 미확인"을 실행 로그 수준에서 보완하지만, 알고리즘·키·서명 검증 본체는 `UNKNOWN`으로 남는다.
- `verify_upgradeimage` 36회 + `verifyok` 18회는 검증 단계의 존재와 성공 표기를 보여 준다. `verifyok`는 검증 루틴의 반환값일 뿐, 검증 강도나 위조 불가능성을 증명하지 않는다.
- `wrs_ss_sbdev=/dev/block/mmcblk0p11`과 `PM_HIBERNATION_PREPARE`/`PM_POST_HIBERNATION`은 OEM Hibernation/스냅샷 계열 동작이다. 일반 부트로더 fastboot 모드와 동일시하지 않는다.
- `FactoryTest`, `MicomFactoryService`, `InputPasswordExt`, `HKMC_EngineerMode`, `MiscManager`, `com.hkmc.software.ium`, `adb_hide`, `amossu`, `adbd` 미발견은 스캔 범위 내 미발견일 뿐 시스템 부재를 뜻하지 않는다.

## 9. 미검증 사항

- 정확한 SoC 서브모델(TCC8930/TCC8935 등), GPU 코어 모델명, 물리 RAM 2 GiB의 확정, 물리 LCD 색상 표현 능력.
- p4/p6/p7/p8/p9/p10/p13/p14/p17/p23의 용도와 전체 파티션 실제 크기.
- `/ivibackup`, `/snapshot`, `/safeboot`, `/safesystem`의 실제 내용과 복구 성공 가능성.
- Hibernation 스냅샷 복원 성공률, APK 설치 지속성, 재부팅 후 데이터 보존 동작.
- `bootparts` 선언(hib 120 MiB / swp 136 MiB)이 **실제 물리 RAM 예약으로 이행되는지**, eMMC 영역과의 정확한 대응, `p11` `/snapshot` 내부 배치, 실제 스냅샷 사용량, 실제 저장 공간 여유. C457 소스에 `bootparts` 파싱 코드가 없다는 사실만 확인됐다(§7.3.4).
- `sys.quickboot.force.disable=1`의 **적용 시점과 효과**. cmdline 존재만 확인됐다.
- `EngineeringMode`의 인증 절차, 비밀번호 검증, ADB 메뉴 노출 조건, `HKMC_EngineerMode` 구현.
- `SystemInfoActivity` 외 엔지니어모드 Activity/Service 목록과 권한.
- `ro.debuggable=1`의 정상 부팅 시스템 적용 여부, adbd 실행 여부, USB VID/PID, configfs/FunctionFS, USB Host/Device 역할, 물리 열거 로그.
- `setSystem` API의 국내 실차 존재 여부·호출 인자·구현 본체.
- OEM 업데이터의 암호 알고리즘, 키 관리, 서명 검증 구현, 실패 시 롤백 정책. `PROP_KEY_UPGRADE_FAIL_PART` 75건의 실패 원인과 복구 결과.
- 압축 해제 실패 2개 멤버의 내용.
- 백업·복구 가능성 전반.

## 10. 위험 및 제약

- 원본 로그 전체를 잠재적 민감 자료로 취급해 `private/`에만 보존했다.
- 외부 AI API, 웹 검색, GitHub, 외부 서버에 원문이나 민감 문자열을 전송하지 않았다.
- 스캐너 stdout에는 원문 라인을 출력하지 않고 `[REDACTED]` 대체본만 사용했다. 초기 점검 중 마스킹 누락(시리얼 키-값)을 발견해 규칙을 보강하고 산출물을 재생성했으며, 지정된 검사 범위(시리얼/MAC/IPv4/VIN/전화번호/빌드 계정·호스트/장문 숫자열/이메일 패턴)에서 잔여 민감 패턴 0건을 확인했다. 지도 버전 문자열과 `log@…txt` 파일명은 패턴 오탐으로 분류했다. 누락된 값은 이후 응답·문서에 인용하지 않았다.
- Factory Test 명령, OEM API, ADB 연결, Root 시험, 실차 추가 연결, 설정 변경, Recovery/Factory Reset, 펌웨어 작업을 하지 않았다.
- `upgrade.log` 분석은 **읽기 전용 로그 파싱**이며, 업데이터 실행·펌웨어 적용·설치를 수행하지 않았다.
- 신규 다운로드, 제조사 서버 접근, 저장소 복제, 승인 없는 commit/push를 하지 않았다.
- 실차 ADB/Root는 `NO_GO`를 유지한다.
- `ro.debuggable=1`은 리커버리 이미지 속성 덤프 값이며, 이를 근거로 ADB 활성화 시도나 설정 변경을 정당화하지 않는다.

## 11. 완료 조건 충족 여부

| 완료 조건 | 결과 |
|---|---|
| 기존 Kernel Log 보고서 누락 증거 보완 | 충족 (7.3, 7.3.1~7.3.4) |
| 확인된 사실, 도출값, 추정 및 UNKNOWN 구분 | 충족 (`LOG_REFERENCE`/`DERIVED_FROM_LOG`/`ESTIMATE_NOT_LOGGED`/`UNKNOWN`) |
| DropBox 분석 커버리지 정량화 | 충족 (7.5, 전체 1,115 / 성공 1,000 / 초과 접근 84 / 실패 2 / 미지원 21) |
| 국내 Engineering Mode 구성요소 증거 | 충족 (7.7, 관찰된 구성요소로 한정) |
| Recovery 10개 비교 | 충족 (7.8) |
| OEM 업데이터 신규 증거 | 충족 (7.9, 출현·호출·성공 표기 구분) |
| 파티션 매핑 출처 및 검증 수준 | 충족 (7.10) |
| 핵심 식별자 문맥 분석 결과 정리 | 충족 (7.6, `SIMPLE_REFERENCE`/`CALL_SITE`/`PROPERTY_DUMP`/`FALSE_POSITIVE`) |
| 기존 해외 연구와 국내 실차 증거 구분 | 충족 (7.3.3, 7.6.1) |
| 민감 정보 비노출 검증 | 충족 (7.2, 잔여 0건). **범위 한계**: 위 검증은 **검사 대상 파일과 검색 패턴 범위 내에서 미발견**을 뜻한다. 저장소 전체, 전체 Git 이력, 미검사 파일의 안전성을 인증하는 판정이 아니다 |
| 기존 보고서 갱신 및 변경 범위 요약 | 충족 (4, 13) |
| 실차 ADB/Root NO_GO 유지 | 충족 |

최종 상태는 `COMPLETED_WITH_LIMITATIONS`다. 기존 Kernel Log·DropBox 분석은 `APPROVED_WITH_MINOR_CORRECTIONS`에 따라 필수 정정·확인을 반영해 종료하고, 이번 신규 증거 분석은 별도 상태로 `COMPLETED_WITH_LIMITATIONS`다. M1 미달성, M2 NO_GO, M3 미착수를 유지한다. commit/push는 사용자 승인 전까지 하지 않는다.

## 12. 다음 작업 제안

- 사용자 최종 리뷰 후 BASELINE/ROADMAP/HANDOFF에 확정된 KR 플랫폼 사실과 `PROPERTY_DUMP`/`FALSE_POSITIVE` 정정만 최소 반영한다.
- 승인 시, `com.lge.ivi.engineermode` 패키지의 다른 크래시/부팅 로그를 로컬에서 좁혀 Activity 목록과 권한을 확인한다(문자열 수준 유지).
- 승인 시, `SYSTEM_RECOVERY_LOG` 10개 멤버의 리커버리 fstab/명령 이력을 비교해 `/ivibackup`, `/safeboot` 계열의 실제 사용 흔적만 정리한다.
- 승인 시, 압축 해제 실패 2개 멤버의 형식을 확인한다.
- 실차 연결, ADB/Root, Factory Test 명령, OEM API 실행, 업데이터 실행은 별도 안전 검토와 명시적 승인 전까지 하지 않는다.

## 13. 기존 결론 변경 요약

| 기존 항목 | 기존 상태 | 이번 보완으로 변경되는 범위 | 유지되는 제한 |
|---|---|---|---|
| 국내 AVN SoC/커널 | UNKNOWN | `tcc893x`, ARMv7 32-bit, 듀얼코어, L2 512 KiB, `Linux 3.1.10-tcc`, 2025-01-14 빌드 확인 | SoC 서브모델, GPU 모델명, 물리 RAM 확정은 UNKNOWN |
| RAM | UNKNOWN | 커널 보고 1,699 MB 확인 | 물리 2 GiB는 추정, 로그 미기재 |
| GPU/디스플레이 | UNKNOWN | Mali v600 드라이버 r5p0, 800×480 LCD 패널, `line_length:3200`, `bits_per_pixel:32` 확인 | 물리 LCD 색상 표현 능력은 UNKNOWN |
| Build Fingerprint | UNKNOWN | `LGE/koecn/koecn:4.2.2/JDQ39/…:user/release-keys` 직접 확인 | 빌드 담당자 계정은 마스킹, 진본 인증 아님 |
| Android 버전/API | UNKNOWN | 4.2.2 / JDQ39 / SDK 17 확인(속성 덤프) | 정상 부팅 시스템 적용 여부는 별도 |
| 내장 저장소/파티션 | 부분 UNKNOWN | eMMC 7.28 GiB, boot0/1 8 MiB, p1~p23 열거, EXT4 10개 마운트, fstab 매핑 | 파티션 크기·잔여 파티션 용도 UNKNOWN |
| Fastboot/Hibernation | UNKNOWN | `wrs_ss_sbdev=p11`, `PM_HIBERNATION_PREPARE/POST`, suspend/resume 서비스 확인. 2026-12-04 보정: cmdline `bootparts=0x7800000@0x0(hib),0x8800000@0x7800000(swp)`(120/136/256 MiB), `sys.quickboot.force.disable=1`, `iap2,ncm`+`usb_host` 3회 반복 확인 | 부트로더 fastboot 모드, 복원 성공 여부, `bootparts`의 실제 예약 이행·eMMC 대응·적용 시점 UNKNOWN |
| OEM 업데이트 | 정적 분석만 | `LGUInitDecrypt` 217회, `verify_upgradeimage` 36회, `verifyok` 18회 실행 흔적 | 암호 알고리즘·키·서명 검증 본체 UNKNOWN |
| EngineeringMode | 국내 구현 UNKNOWN | `setEngineeringMode(std::string)` 네이티브 로그 참조 확인 | 인증·권한·ADB 메뉴·구현 본체 UNKNOWN |
| SystemInfoActivity | 국내 미확인 | 패키지 `com.lge.ivi.engineermode`의 Activity 실행·표시 기록 확인 | 정상 동작 아님(UI 크래시), ADB 메뉴 미확인 |
| setSystem | 국내 미확인(문자열 발견) | **오탐 정정**: `setSystemLogRunningStatus` 부분 문자열 | Veloster N API 동일성·구현 본체 UNKNOWN |
| ro.debuggable/ro.secure | UNKNOWN | 리커버리 속성 덤프에서 `ro.debuggable=1`, `ro.secure=1` 확인 | 정상 부팅 적용·adbd 실행 UNKNOWN |
| DropBox 태그 건수 | 76건 등 | **오탐 정정**: 71건은 `InfoBigDataService` 파일 부재 로그 | 실제 파일 수는 7.5 표 기준 |
| Factory Test/Micom/adb_hide/amossu/adbd | NOT_FOUND/UNKNOWN | 변경 없음(84개 초과 멤버 스트리밍에서도 0) | `NOT_FOUND_IN_SCOPED_SCAN` 유지, 부재 확정 아님 |
| 실차 ADB/Root | NO_GO | 변경 없음 | NO_GO 유지, M1/M2 미선언 |
