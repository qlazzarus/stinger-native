# 연구 로드맵

이 문서는 목표·마일스톤과 우선순위를 관리한다. 연구 수행 규칙은 AGENTS.md를 따른다. 2026-11-28 및 11-29 승인 이력은 보존한다. [인계 문서](docs/STINGER_NATIVE_RESEARCH_HANDOFF.md)는 설명과 근거를 제공한다. 과거 보고서의 당시 상태는 역사적 기록이다.

현재 최우선 목표는 국내 순정 AVN에서 Root 권한 없이 자체 APK를 실행하는 것이다. Root는 필수 선행 조건이 아닌 후순위 검토 수단이다. 실차 설치·ADB·Root·펌웨어 변경은 NO_GO를 유지한다.

2026-12-07 K3 비교 이미지 Phase D의 `EXP-20261207-01~03`과 Phase E의 `EXP-20261207-05~06`은 `APPROVED_WITH_LIMITATIONS`, 두 Phase는 `CLOSED_WITH_LIMITATIONS`다. Kernel·ramdisk·Recovery 정적 연구 `EXP-20261207-04`는 `APPROVED_WITH_LIMITATIONS`, Phase F는 `COMPLETED_WITH_LIMITATIONS`다. 승인된 Phase G의 `EXP-20261207-07: COMPLETED_WITH_LIMITATIONS / 사용자 리뷰 대기`에서 K3 BOOT·snapshot의 제한된 구조와 QuickBoot 초기화 코드 일부를 비교했으며, K3 이미지 1차 연구의 제한부 종결을 제안한다. 일반 앱 접근 권한·실데이터 수신, 국내 최초 설치·실행과 독립 복구는 여전히 미확인이다. 상세 근거와 분석 산출물은 비공개 위치 기록을 따른다.

| 단계 | 목적 | 상태 |
|---|---|---|
| STG00 | 실차 AVN 모델 및 기준 버전 특정 | 완료 (사용자 제공 실차 확인) |
| STG01 | 기존 Gen5 루팅 사례 및 오픈소스 분석 | 공개 증거·Engineering Mode 역추적·LGE 플랫폼 계보 연구 최종 승인(`APPROVED / COMPLETED_WITH_LIMITATIONS`); 구현 분석 BLOCKED, 외부 신규 증거 대기 |
| STG02 | 동일 버전 순정 펌웨어 확보 및 무결성 확인 | 기존 수행 범위 승인; 추가 자료 필요 |
| STG03 | 펌웨어 복호화, 추출 및 정적 분석 | 기존 수행 범위 승인 |
| STG04 | 기존 루팅 방법과 현재 펌웨어 비교 | 기존 수행 범위 승인 |
| STG05 | 백업, 복구 방법 및 실차 적용 위험 분석 | A~E 조사 완료 승인; 실제 복구 수단 미확보 |
| STG06 | ADB 및 Root Shell 접근 검증 | PREP 문서 준비 승인; 실차 ADB·Root 본 작업 NO_GO·미착수 |
| STG07 | 네이티브 테스트 애플리케이션 실행 | 실차 실행 검증 미착수. 최소 APK 빌드 완료 보고 |
| STG08 | 순정 기능과 커스텀 앱 공존 검증 | 미착수 |
| STG09 | CarPlay 및 Android Auto HUD 연동 연구 | 미착수 |
| STG10 | 커스텀 런처 및 차량용 UI 개발 | 미착수 |
| STG11 | 홈 서버 및 외부 서비스 연동 | 미착수 |
| STG12 | 안정화, 자동 실행 및 유지보수 | 미착수 |

STP00~STP07은 보류, CROSS-01·02와 STG01 공개 증거·Engineering Mode 역추적 보완은 최종 완료 승인이다. Veloster N 및 i30 PD는 비교 연구 대상으로 유지하며 과거 P0·P1 분류는 현재 우선순위보다 후순위다. 미국형 HKMC_Navi_GEN5_MOBIS_ExSL.apk의 JADX 산출물에서 EngineeringMode 객체 생성·호출과 SW 정보 component/intent 참조를 확인했다. 국내 동일 구현, 클래스 본체와 순정 최초 진입 UI·인증 구현은 미확보다. 2026-11-29 사용자 실차 보고로 국내 Engineering Mode 진입은 CONFIRMED_ON_VEHICLE, 최초 진입 방법은 USER_VERIFIED_PRIVATE다. 진입 절차·비밀번호·커뮤니티 원문·실차 사진은 비공개 민감 자료다. ADB 메뉴는 NOT_FOUND_IN_INSPECTED_MENUS, 국내 ADB 숨김 정책은 UNVERIFIED_KR이다. 진입 성공은 구현 분석 BLOCKED, 기존 국내 자료 분석 PAUSED, 국내 Root 적용성 UNVERIFIED/BLOCKED, 실차 ADB·Root NO_GO를 해제하지 않는다. K5 JF PE 국내형을 우선 비교 대상으로 추가한다. 2026-11-29 승인된 LGE 플랫폼 계보 연구에서 국내 Stinger Platform metadata는 `STD5-LGE`, K5 JF PE는 `STD5-LGE`, 유럽 Tucson은 `STD5-MOBIS`로 확인됐다(증거 수준 `OEM_BINARY_STRING`). `ECN-LGE`가 국내 Stinger 또는 Tucson 공통 플랫폼이라는 가설은 철회했고 `koecn`과의 관계는 UNKNOWN이다. 유럽 Tucson은 차이점 비교 대상으로만 유지하고 추가 분석은 보류한다. 국내 Stinger 동일 빌드 시스템 자료는 여전히 INCOMPLETE다. NUDL은 CLOSED_WITH_LIMITATIONS이며 외부 신규 증거는 WAITING_FOR_NEW_EVIDENCE다.

| 마일스톤 | 상태 |
|---|---|
| M1: 국내 동일 빌드 시스템 자료 확보 및 PC 정적 분석 | 부분 진전, 미달성 (Engineering Mode 실차 진입 확인) |
| M2: 실차 ADB 및 Root Shell 검증 | NO_GO |
| M3: Hello, Stinger! 네이티브 앱 실행 | 실차 실행 검증 미착수. 최소 APK 빌드 COMPLETED_REPORTED, PC·실차 실행 미검증 |

각 단계 완료는 사용자와 ChatGPT 리뷰 및 승인 후 확정한다. 기존 수행 범위의 승인은 목표 달성이나 실차 승인이 아니다. L0 오프라인 자율 승인은 유지하며 신규 증거 또는 구체적 신규 연구 질문 없이 반복하지 않는다. 자료 확보와 분석의 자율 범위는 AGENTS.md를 따른다. 2026-11-29 국내 Engineering Mode 성공 사례가 사용자 실차 증거로 확인됐다. 신규 증거는 실차 NO_GO를 해제하지 않는다. 상세 P0·P1과 출처·버전·해시 확인 항목은 인계 문서에 통합한다.

## 현재 연구 우선순위

2026-12-06 사용자 지시 기준이다. 국내 순정 AVN에서 자체 Android APK 설치·실행이 최우선이며 Root는 필요한 경우 검토한다. 실차 시험 전 안전성과 복구 가능성 검증이 필요하다.

| 순위 | 항목 |
|---|---|
| P0 | 국내 자체 APK 설치·실행 경로, K3 GT의 텍스트 기반 기술 비교 및 국내 동일 빌드 자료, OEM 설치·서명·런처·ADB 정책 정적 연구 |
| P1 | 독립적인 백업·복구 가능성, 신규 LGE Gen5 보안 연구·기술 근거, OEM 보안 아키텍처 비교 |
| P2 | OEM Framework 및 읽기 전용 데이터 연동 |
| P3 | HUD, 커스텀 런처와 장기 확장 |

QEMU 및 범용 Android 에뮬레이터는 별도 보존 트랙이며 APK 설치 연구의 필수 선행 조건이 아니다. APP00~09와 AM1~6의 확인된 정의·상태는 [인계 문서](docs/STINGER_NATIVE_RESEARCH_HANDOFF.md)를 따른다. APP02는 K3 GT 비교 이미지의 수령·인벤토리와 대표 ODEX 표본을 검토했다. 과거 개별 파일 공유 거절과 후속 이미지의 제한된 제공을 구분하며, 실제 설치 정책 분석은 별도 승인을 기다린다. 해외 최초 설치의 기존 조사는 신규 증거까지 보류한다.

### APP 마일스톤

2026-12-06 사용자 승인 기준이며 기존 STG·M1~3·VM5를 유지한다.

| 마일스톤 | 정의 | 상태 |
|---|---|---|
| AM1 | Root 없는 국내 APK 설치 경로 평가 | `NOT_ACHIEVED` |
| AM2 | API 17 최소 APK 제작 | `COMPLETED_REPORTED` |
| AM3 | PC 격리 환경에서 APK 실행 | **`COMPLETED`** (2026-12-10, 범위 제한) |
| AM4 | 국내 순정 AVN 자체 APK 실행 | `NOT_ACHIEVED` — 최우선 |
| AM5 | OEM Framework 읽기 전용 연동 | `NOT_STARTED` |
| AM6 | 순정 HUD 연동 | `NOT_STARTED` |

AM3 완료는 AM4 연구의 필수 선행 조건이 아니다. AM3는 2026-12-10 EXP-20261210-37 run 2에서 최초 자체 APK 실행(설치·등록·기동·프로세스·UID 10040)을 확인해 `RUNTIME_VALIDATED_WITH_VISUAL_LIMITATIONS`로 갱신했다. 화면 출력·UI 조작은 `UNVERIFIED`이며 실제 화면·조작 검증 이후 최종 완료 여부를 평가한다. 2026-12-10 EXP-20261210-38 T-G에서 `-skin 800x480` 명시 지정으로 Guest 유효 디스플레이가 320×480에서 **800×480으로 교체됨**을 5개 독립 소스로 확인했으나, 화면은 여전히 전면 단색 흑색이었다. 따라서 **해상도는 흑색 화면의 원인이 아님이 확정**됐고 `GRAPHICS_ROOT_CAUSE=UNKNOWN`을 유지한다. 2026-12-10 EXP-20261210-39 T-A에서 framebuffer **전체 1,536,000 B(2 페이지)** 를 최초로 판독·보존한 결과 **바이트 전부 `0x00`, 두 페이지 해시 동일, 3회 스냅샷 동일**(`626db8be…`)이었다. 이로써 흑색은 `screencap` 캡처 경로 문제가 아니라 **합성된 framebuffer 자체가 비어 있음**이 확인됐다(`FRAMEBUFFER_PIXEL_CONTENT=ALL_ZERO`, `FRAMEBUFFER_SCREENCAP_RELATION=일치`). 다만 `xoffset`/`yoffset` sysfs 노드가 없어 **어느 페이지가 활성인지 미확정**(`ACTIVE_FRAMEBUFFER_PAGE=UNKNOWN`)이므로 합성 실패로 단정하지 않는다. 같은 실행에서 `goldfish_fb_pan_display: timeout`, `hwcomposer module not found`, SF `EGLSurface 8-8-8-0`(32bpp) 대 fb **16bpp** 불일치, SF `OpenGL ES-CM 1.1`, `ro.sf.lcd_density` 미정의가 처음 관측됐다. 호스트 EmuGL은 800×480에서 초기화 성공했으나 동일 로그에 **8건의 vertex attribute out-of-bounds 오류**가 있어 `HOST_GL_RENDERING=UNVERIFIED`로 둔다. AM3 상태는 변경하지 않는다.

**EXP-20261210-40 T-B (2026-12-10)**: 동일 환경에서 GPU 모드만 `swiftshader` → `off`로 바꾼 단일 변수 시험에서 **화면이 정상 렌더링됐다**. 기록적 전환이며 원인 사슬이 실측으로 특정됐다.

| 항목 | T-A (`swiftshader`) | T-B (`off`) |
|---|---|---|
| `qemu.gles` | 1 | **0** |
| SF renderer | Google SwiftShader 3.3.0.0 | **Android PixelFlinger 1.4** |
| SF GL version | ES-CM 1.1 | ES-CM 1.0 |
| EGLSurface | `8-8-8-0` (32bpp) | **`5-6-5-0`** (RGB565) |
| fb ↔ surface 포맷 | 16bpp ↔ 32bpp **불일치** | 16bpp ↔ **RGB565 일치** |
| framebuffer 내용 | ALL ZERO (distinct=1) | **415색, 비영 픽셀 9.87 %** |
| screencap | 단색 흑색 | **실제 UI 9,237 B** |

판정: `EFFECTIVE_GPU_MODE=off`, `GUEST_DISPLAY_RESOLUTION=800×480/160dpi`, `GLES_RENDERER=Android PixelFlinger 1.4`, `APP_VISUAL_OUTPUT=UI_RENDERED_CONFIRMED` — "Hello, Stinger!" 제목·본문·회색 버튼·상태바(4G/배터리/8:05)를 framebuffer 재구성 PNG와 `screencap` PNG 양쪽에서 **시각 식별**했다. `APP_UI_INTERACTION=UNVERIFIED` 유지(탭이 APK 설치 이전에 실행됨, `input tap` 1136행 < F블록 1216행).

**실측으로 반증된 가설**: `pan_display timeout`은 T-B에서 **881건**(T-A 1건) 발생했는데도 정상 렌더링됐고, `hwcomposer module not found`도 동일하게 발생(1건)했다. 따라서 두 항목 모두 **단독 근본 원인이 아니다**. 표면↔fb 포맷 불일치(32bpp vs 16bpp)가 결과 차이와 동시 관측됐으나 인과 확정은 하지 않는다. `GRAPHICS_ROOT_CAUSE`는 `SWIFTSHADER_PATH_FALSIFIED_GPU_OFF_RENDERS`로 갱신하되, 포맷 변환 실패의 **기전 자체는 `UNVERIFIED`** 로 남긴다.

AM3는 `RUNTIME_VALIDATED_WITH_VISUAL_LIMITATIONS`를 유지한다 — 화면 출력은 확인됐으나 **UI 조작 검증이 미완**이기 때문이다. 실차 `NO_GO` 유지. Generic Android 실행 성공을 OEM AVN 실행 성공으로 일반화하지 않는다. APP06은 실차 적용 전 안전성·백업·복구 검증으로 `NOT_ACHIEVED`이며 허용된 PC 정적 연구가 가능하다. APP07은 국내 순정 AVN APK 설치·실행 검증으로 `NO_GO`다. APP 설치 연구 보류는 기존 조사와 동일 분석의 반복에 적용하며 신규 증거 기반 정적 연구는 AGENTS.md를 따른다.

**EXP-20261210-40 T-F (2026-12-10)**: T-B의 입력 순서 결함을 정정해 **앱 전면화 이후 실제 UI 조작을 검증**했다. `APP_UI_INTERACTION=CONFIRMED`.

T-B의 탭은 APK 설치 **80행 이전**(observer 1136행 < 1216행)에서 실행돼 부팅 애니메이션에 떨어졌고, 탭 시점 포커스는 `mCurrentFocus=null`이었다. 따라서 T-B의 `D_INPUT_EFFECT=PIXEL_CHANGE_OBSERVED`는 앱 효과가 아니다. T-F는 그 ONE 탭을 `am start -W` 이후로 옮겼다(`OBS_TAP_IN_F=1`, 기본값 0은 v11.5 동작 보존).

| 항목 | 결과 |
|---|---|
| 하네스 | `v11.6` = `766a8f97…` (Mac=BC250). `v11.5`=`e80bcd4a…` 동결 유지 |
| 입력 대상 | `MainActivity.java:25-33` `Button "종료"` → **`finish()`**, T-B PNG 픽셀 측정 좌표 **(400,293)** |
| 탭 시점 포커스 | `mCurrentFocus=Window{41675a28 …/.MainActivity}` (**앱이 전면**) |
| 입력 전 화면 | `shot-ui-before.png` 9,186 B — `Hello, Stinger!` + 회색 버튼 밴드 |
| 입력 후 화면 | `shot-ui-after.png` 77,234 B — **Android 런처 홈** |
| Activity 전 → 후 | `…/.MainActivity` → `com.android.launcher/…Launcher` |
| `UI_INPUT_DELIVERED` / `UI_EXPECTED_ACTION_OBSERVED` | **YES / YES** |
| `APP_UI_INTERACTION` | **CONFIRMED** |
| 프로세스 | 탭 후 `ps` 상태 **`S`** — **커널 태스크 상태(sleeping)**이며 AMS 캐시 판정이 **아니다**. 탭 후 AMS 프로세스 조회는 미실행 → **`PROCESS_STATE_AFTER_TAP`는 미계측** |

판정 규율(승인 §7): PNG 해시 변화·`rc=0`·MotionEvent만으로 성공을 선언하지 않는다. `F33=CONFIRMED`는 **입력 전달(F29) AND 의도 동작(F31)** 둘 다일 때만 성립하도록 구현했다. 스텁 시나리오로 오판 불가를 확인했고, 이 과정에서 음성 대조군이 **실제 결함 2건**(입력 미전달에도 `F31=YES` 가능, `NOT_REQUESTED` 중복 출력)과 **환경 전달 결함 1건**(`OBS_TAP_IN_F`가 bwrap 경계 미통과)을 남은 Guest 실행 **이전에** 잡아 수정했다. **Guest 실행 1회**(누적 10회), 증거 75/75(Mac=BC250), 동결 증거 전부 무결(EXP-37 44/44, run-tg1 54/54, run-ta1 71/71, run-tb1 73/73), 잔류 0.

증거 패키지 무결성 구분(승인 §2): **최초 실행 증거**(`logs/*` 68개 + `work/*` 6개 = 74개)와 **개정된 README**(1개)를 구분한다. 75개 중 README 1개만 정정되었고 나머지 74개는 실행 직후 값이다. **MANIFEST 자체는 개정 이력 절이 추가되어** `4c7716c2…`이며, 파일 목록 75개와 검증 결과(75/75 OK)는 불변이다. MANIFEST는 자기 해시를 기재하지 않으므로 **순환하지 않는다**. 개정 사유는 `MANIFEST.sha256` 말미에 기록했다.

**검증 범위의 명시적 한계** (최종 승인 §2): 탭 후 **AMS cached 판정은 미계측**이다 — 탭 후에는 `ps`만 실행했고, `ps`의 `S`는 커널 태스크 상태이지 AMS 판정이 아니다. 버튼 **라벨(`종료`)은 렌더되지 않았다**(밴드 내 색 7종 전부 구조색, 글리프 0 px). 따라서 **`KOREAN_TEXT_RENDERING=UNVERIFIED`** 이며, 이는 **버튼 동작 판정을 무효화하지 않는다**(좌표는 위젯 기하에서 산출, 종료 동작은 실증됨).

**AM3 최종 완료 (2026-12-10, EXP-20261210-40 T-F 승인)**: 화면 출력과 UI 조작이 모두 실측됐으므로 AM3를 **`COMPLETED`**로 갱신한다. 완료 범위는 **Generic Android API17 ARM 기반 PC 개발 환경에서의 자체 APK 설치·실행·실제 화면 출력·일반 UI 조작 검증**으로 제한한다.

유지 판정:

| 항목 | 판정 |
|---|---|
| `APP_VISUAL_OUTPUT` | `UI_RENDERED_CONFIRMED` |
| `APP_UI_INTERACTION` | `CONFIRMED` |
| `GRAPHICS_WORKAROUND` | `VALIDATED` (`-gpu off` → PixelFlinger 1.4) |
| `GRAPHICS_ROOT_CAUSE` | `UNKNOWN` (기전 `UNVERIFIED`) |
| `INSTALL_UNDER_ROOT_SHELL` | `YES` |
| `OEM_AVN_COMPATIBILITY` | `UNVERIFIED` |
| `KOREAN_TEXT_RENDERING` | `UNVERIFIED` (버튼 라벨 `종료` 미렌더) |

AM3 완료는 **OEM AVN 실행 성공을 의미하지 않는다**. 국내 순정 AVN의 설치 경로·서명 신뢰 정책·접근 정책 판정은 변경하지 않으며 AM4·AM5·AM6 및 실차 관련 마일스톤은 완료 처리하지 않는다. 실차 `NO_GO` 유지.

Generic Android 환경 구축 연구는 **`COMPLETED_WITH_KNOWN_LIMITATIONS`**로 정리하고 아래를 **성공 기준선으로 동결**한다: `v11.6` 하네스(`766a8f97…`), 기존 `emulator64-arm`(`3cb37877…`), Cortex-A8, 공식 API17 ARM 이미지, 기존 `kernel-qemu`(`c0fb84b0…`), `-skin 800x480`, `-gpu off`, PixelFlinger 1.4, `-no-window`, 기존 `hello-clean.apk`(`a275a90d…`), 기존 격리·자원 제한. 기존 SwiftShader 환경 및 비교 증거는 보존한다. **GPU guest, SwiftShader 근본 원인 분석, 활성 framebuffer 페이지 추가 확인은 필수 연구에서 제외**하며 신규 필요성이 확인되기 전까지 동일 환경에서 반복 시험하지 않는다. 재현 절차는 [성공 기준선](api17-graphics-tb-20261210/SUCCESS_BASELINE.md) 참조.

## K3 GT OEM 정적 호환성 평가 (2026-12-10)

**승인 §3**에 따라 후속 연구 **B를 A보다 우선** 수행했다. `private-research/EXP-20261210-41_K3_GT_OEM_STATIC_COMPATIBILITY.md` (15절, 568행). 신규 Guest 실행 **0회**, 신규 도구 **0건**.

결과 요약:

| 항목 | 판정 |
|---|---|
| K3 GT 자료 상태 | **이미 확보** — `SYST_stock.img` 93 APK/92 ODEX, Phase A~G 정적 분석 완료 |
| Generic↔K3 공통 | ARMv7 `armeabi-v7a`, API17, Binder/ashmem/ext4, BOOTCLASSPATH 13개(순서까지), ext4, 해상도 800×480 |
| OEM 전용 | `com.lge.ivi`/`auto`/`btserver` 등 JAR 9종, OEM 런처 고정 메뉴(`AppDataEnum`+DB), eMMC 19파티션 |
| 하드웨어 의존 | Mali v600 GPU 경로, `MMC_TCC893X_SDHC`, USB Gadget(모듈), TCC 오디오/코덱 HAL, Cortex-M3 MCU |
| 미검증 | Bionic 심볼 대조, APK 런타임 호환, `/system/fonts`, `lib/hw`·`vendor/lib`, SYST e2fsck 오류 영향 |

**Bluetooth PAN 후보 기록(승인 §6)**: K3 이미지에 `Bluetooth.apk`/`.odex`, `BTServer`, `BTPhone`, `BTMedia`, `BTSetup`, `VBTProvider`, `com.lge.btserver.jar`/`.odex`, `libbluetooth_jni.so`, `/etc/bluetooth`, 그리고 `netd`/`dhcpcd`/`pppd`/`wpa_supplicant`가 **파일로 존재**함을 확인했다. **PAN/BNEP 클래스 존재는 `UNKNOWN`**(미분석), **연결 시험·권한 변경·도구 개발 0건**, Gen5W 사례 전이 없음.

**최소 후속 제안(실행 미승인)**: §8.2의 **B-3 확장 4단계**(`lib/hw`·`vendor/lib`·`/system/fonts` 목록, `Bluetooth.odex` PAN 클래스 확인, 런처 표시 경로 재확인) — **0원, Guest 0회**. 단 `debugfs`가 BC250에만 있고 **이번 세션에서 BC250 접근을 확인하지 못해** 1~3단계는 접근 복구에 의존한다.

`OEM_AVN_COMPATIBILITY=UNVERIFIED`, AM4 미달성, 실차 `NO_GO` 유지. **정적 유사성을 실행 호환성으로 일반화하지 않았다.**

## 과거 진행 기록

STG03-07 결과 승인, 08A~D 착수. APK의 `.enc`→`.so` JNI 데이터 흐름 및 Native 파일 AES-CBC 호출을 정적으로 확인했으며 국내 ENC 연관성은 SUPPORTED_HYPOTHESIS다. 독립 디컴파일 및 심층 함수 분석은 도구 설치 승인 대기이므로 08은 미완료다. [보고서](docs/STG03_08_REPORT.md). 09와 04 미착수, Milestone 1 미달성.

### STG03-08 수행 결과 — 리뷰 대기

승인된 JADX와 Ghidra를 설치해 미국 APK의 실제 ENC 대상 이름과 mode 1, 후속 SIGN 검증 호출 경로를 정적으로 확인했다. Ghidra Mac ARM 디컴파일러 부재로 Native 의사코드는 미확보이며 LLVM과 Ghidra 명령 참조를 대조했다. 국내 ENC는 SUPPORTED_HYPOTHESIS, 실제 복호화·LGK 관계는 미검증이다. [보고서](docs/STG03_08_REPORT.md). STG03-09·STG04 미착수, Milestone 1 미달성.

### STG03-09 연구 자료 조사 — 리뷰 대기 (2026-11-28)

STG03-08 완료 승인. 목표는 국내형 Root 및 네이티브 앱이며 직접 근거 전 ENC/snapshot 반복 분석을 보류한다. Tucson V126 문서·TEST 예제는 확보했으나 Stinger 성공 중동 버전, system/Recovery 및 업데이트·Engineering APK 본체는 미확인이다. ANALYSIS_HOST Ghidra 설치는 별도 승인 대상이다. [09 보고서](docs/STG03_09_REPORT.md). STG04 미착수, Milestone 1 미달성.

### STG03-09 ANALYSIS_HOST 도구 후속

승인된 Ghidra 12.2는 연구 경로에 설치했으나 기존 Java가 JRE라 headless 시작이 실패했다. 독립 JDK 설치·재시험은 승인 대기다. [상세](docs/STG03_09_REPORT.md). STG04 미착수.

### STG03-09 ANALYSIS_HOST headless 재시험 성공

승인받은 독립 Temurin JDK 설치 후 Ghidra headless에서 기존 라이브러리 사본의 7개 대상 함수에 의사코드를 생성했다. 입력 해시는 유지됐고 실제 펌웨어 실행·복호화는 하지 않았다. 상세는 [09 보고서](docs/STG03_09_REPORT.md). STG04 미착수.

### STG03-10 연구 정리 — 리뷰 대기 (2026-11-28)

STG03-09 완료 승인. 기존 Ghidra 의사코드·DEX·LLVM을 대조했고 ANALYSIS_HOST 제한 자원을 측정했다. 국내 ENC는 SUPPORTED_HYPOTHESIS, LGK 및 실제 복호화·서명은 미검증이다. 문의는 [초안](docs/STG03_10_RESEARCHER_DRAFT.md)만 작성했고 다음 다운로드 후보는 공식 EU Tucson TLe FL V140을 추천한다. [보고서](docs/STG03_10_REPORT.md). 새로운 직접 근거 전 동일 라이브러리·ENC·snapshot 반복 분석 보류; 추가 다운로드·STG04 미착수, Milestone 1 미달성.

### STG03-11 Tucson 확보 — 저장 공간 조건 미충족 (2026-11-28)

STG03-10 완료 승인, 11 착수. ANALYSIS_HOST을 기본 저장소·정적 분석 서버로 사용한다. 유럽 Tucson TLe FL Gen5의 Updater 필요 공간 49 GB·데이터 25 GB에 비해 Mac 가용 약 40.7 GB로 운영 여유 10 GiB까지 부족하며 기존 ANALYSIS_HOST 네트워크 마운트가 없다. 미국형 ANALYSIS_HOST·Mac 사본 전수 검증은 통과했다. 사용자 승인 없는 파일 삭제 없이 다운로드를 시작하지 않았고 11C/D는 미수행이다. [보고서](docs/STG03_11_REPORT.md). STG04 미착수, Milestone 1 미달성.

### STG03-11 유럽형 Tucson 확보·분석 — 결과 리뷰 대기

사용자 직접 공간 확보 후 EU Tucson TLe FL `TLFL.EUR.SOP.V140.251023.STD_M`을 공식 Updater로 확보했다. Mac 1,452개 파일 인벤토리 및 ANALYSIS_HOST 전수 SHA-256 검증 성공. ZIP 내부는 암호화돼 system/Recovery 및 시스템 앱 본체 미확보; userdata 등록 흔적 확인. EU·미국의 `libExSL*.enc`는 파일별 해시 동일하며 국내형 관계는 SUPPORTED_HYPOTHESIS다. [보고서](docs/STG03_11_REPORT.md). 결과 리뷰 대기, STG04 미착수, Milestone 1 미달성.

### STG03-12 통합 및 STG04 예비 평가 — 리뷰 대기

STG03-01~11 완료 승인, 12 조사 수행. [통합 결과](docs/STG03_FINAL_REPORT.md), [백로그](docs/STG03_RESEARCH_BACKLOG.md), [STG04 예비 평가](docs/STG04_PRELIMINARY_ASSESSMENT.md) 및 [작업 초안](docs/tasks/STG04.md)을 작성했다. STG03 전체 완료는 리뷰·승인 대기, STG04 본 작업과 STG05 이후 미착수. Milestone 1 미달성. 새로운 직접 근거 전 동일 ENC·ZIP·LGK 단순 스캔·snapshot 및 최신 해외 추가 다운로드는 보류한다.

### STG04 국내형 적용 가능성 평가 (2026-11-28)

STG03 전체 승인 후 STG04A~D를 수행했다. 국내형 Root·ADB·복구는 미확인이고 SD RAW는 내장 저장소 백업이 아니다. [보고서](docs/STG04_REPORT.md), [근거](docs/STG04_EVIDENCE_MATRIX.md), [접근 경로](docs/STG04_ACCESS_PATH_ASSESSMENT.md), [STG05 요구사항](docs/STG05_RECOVERY_REQUIREMENTS.md). STG04 결과는 리뷰 대기, STG05 이후 미착수, Milestone 1 미달성이다. 위의 이전 진행 기록은 당시 상태를 보존한다.

### STG05 백업·복구 평가 (2026-11-28)

STG04 완료 승인. [STG05 보고서](docs/STG05_REPORT.md): SD RAW는 내장 저장소 백업이 아니며 해당 Baseline의 부팅 불능 복구 수단은 확보·검증되지 않았다. L0 GO, L1 CONDITIONAL_GO, L2~L5 NO_GO; 전체 STG06 실차 시험 NO_GO다. 판정은 실제 접근 승인과 다르다. STG05 리뷰 대기, STG06 이후 미착수, Milestone 1 미달성.

### STG06 제한적 사전 준비 (2026-11-28)

STG05 조사 완료 승인, 실제 복구 수단 미확보. L0 GO, L1 CONDITIONAL_GO, L2~L5 NO_GO. [L1 관찰 계획](docs/STG06_L1_OBSERVATION_PLAN.md)은 별도 검토·명시 승인 전 실차 접근을 허용하지 않는다. 새 직접 근거가 없으면 반복 분석을 보류하며 이번 작업 후 추가 조사를 자동 시작하지 않는다. STG06 ADB·Root 본 작업과 STG07 이후 미착수, Milestone 1 미달성.

### STG06 기술 근거 확보 방향 (2026-11-28)

PREP01~03 완료 승인. L1 관찰은 필수 선행에서 제외하고 공식 매뉴얼과 새 기술 근거를 우선한다. [신규 근거 보고](docs/STG06_TECHNICAL_EVIDENCE_REPORT.md): 모비스 공식 소스 검색 목록에 STINGER (CK)가 있으나 동적 상세 검색을 확인하지 못해 실제 소스는 미확보. ADB·Root 실차 접근 NO_GO, Milestone 1 미달성.

### STG01 보완 조사 — 외부 증거 대기 (2026-11-28)

STG01-SUPP A~C 완료 승인, 보완 조사 전체 부분 완료. 기존 국내 자료 반복 분석 **PAUSED**, 외부 자료 확보 **WAITING_FOR_EVIDENCE**. 성과·미검증·자료 우선순위·재개 승인 순서는 [STG01 연구 현황](docs/STG01_RESEARCH.md)에 정리했다. 기존 STG03·04 및 STG05 조사 승인 유지, 실차 ADB·Root NO_GO, Milestone 1 미달성. 신규 외부 증거 전 추가 분석을 시작하지 않는다.

### 2026-11-29 국내 Engineering Mode 진입 증거 — 문서·상태 갱신
사용자가 국내형 2020 Stinger 실차에서 Engineering Mode 진입 성공을 보고했다. 진입 성공은 `CONFIRMED_ON_VEHICLE`, 최초 진입 방법은 `USER_VERIFIED_PRIVATE`이며 절차·비밀번호·커뮤니티 원문·실차 사진은 비공개 자료로 분류한다. 확인 메뉴는 Navigation, Screen Capture, Log, Factory Reset, Telematics Server Setting, DMB EWS Test이며 Navigation 하위 GPS/DR/MM, Route, Debug, Config, Version과 추가 옵션을 확인했다. 메뉴 존재와 실제 기능·권한은 구분한다. ADB 메뉴는 `NOT_FOUND_IN_INSPECTED_MENUS`이고 국내 ADB 숨김 정책은 `UNVERIFIED_KR`이다. Engineering Mode 구현 분석은 `BLOCKED`, 국내 Root 적용성은 `UNVERIFIED/BLOCKED`, 실차 ADB·Root는 `NO_GO`, M1은 부분 진전·미달성, M2는 NO_GO다. 신규 바이너리 분석·도구 개발·설정 변경은 부대 범위가 아니다. [인계 문서](docs/STINGER_NATIVE_RESEARCH_HANDOFF.md).

### 2026-11-29 국내 실차 Kernel Log·DropBox 증거 — 최종 정정 완료 (별도 상태)

[국내 로그 증거 보고서](docs/STG01_KR_VEHICLE_LOG_EVIDENCE_REPORT.md)의 기존 Kernel Log·DropBox 추가 분석이 `APPROVED_WITH_MINOR_CORRECTIONS`에 따라 필수 정정·확인을 반영하고 `COMPLETED_WITH_LIMITATIONS`로 종료됐다. 신규 작업 ID 없음. `bits_per_pixel:32`를 Kernel Log 직접 기록으로 정정했고, Android 4.2.2·API 17·JDQ39·`LGE/koecn/koecn`·`TCC893X_EVM`·`user/release-keys`·2025-01-14 빌드 반영 여부를 확인했다. DropBox 커버리지는 전체 1,115 / 분석 성공 1,000 / 초과 접근 84 / 실패 2 / 미지원 21로 명시했다. `setSystem` 103건과 태그 71건은 오탐으로 유지한다. Engineering Mode 관찰 구성요소, Recovery 10개 비교, OEM 업데이터 문맥, p1~p23 매핑 출처를 로그 근거로 정리했다. 기존 STG01 승인 상태와 별도로 신규 증거 분석 상태를 관리하며, 실차 ADB·Root NO_GO, M1 미달성, M2 NO_GO, M3 미착수를 유지한다.

### STG01 공개 증거 보완 — 수행 범위 승인 (2026-11-29)

[공개 근거 심층 보고서](docs/STG01_PUBLIC_EVIDENCE_REPORT.md)의 공개 자료 조사·정적 비교 수행 범위가 ACCEPTED다. 이는 기술적 수행 범위의 승인이며 국내 Stinger Root 적용성 입증이나 Milestone 1 달성을 뜻하지 않는다. Veloster N Dashboard를 P0 비교 대상, i30 PD Dashboard를 P1 이식 구조 비교 대상으로 추가했다. `amossu`는 factory helper 호출과 실제 권한 정책·root shell 증거를 분리해 유지한다. 국내 Gen5 시스템 패키지 확보 사례를 기록했으나 국내 Stinger 동일 빌드 시스템 자료는 여전히 미확보다. 해외 Issue #37 답변 대기와 국내 신규 공개 증거는 별도로 관리한다. 기존 승인 이력과 연구 결과는 삭제·덮어쓰기 하지 않는다. 실차 ADB·Root NO_GO, Milestone 1 미달성 유지.

### STG03-13~15 L0 오프라인 연구 — 종결 (2026-11-28)

STG03-13/FU, STG03-14, STG03-15 모두 **APPROVED / COMPLETED_WITH_LIMITATIONS**. [STG03-15 보고서](docs/STG03_15_REPORT.md): US Navi APK의 상위 호출 체인, SD `.enc`→내부 앱 데이터 저장소 `.so` 복원, `.so`를 SD `.sign`으로 검증하는 구조, `System.load()` 로딩을 확인. SIGN 8건 해시 불일치 원인 미확정, updater/Engineering 직접 연결 근거 미발견. 국내 시스템 자료 **INCOMPLETE**, 외부 자료 **WAITING_FOR_EVIDENCE**, 국내 Root **UNVERIFIED/BLOCKED**, 국내 ENC/LGK **UNRESOLVED**, 국내외 네이티브 로딩 동일성 **UNVERIFIED**, **M1 미달성, M2 및 실차 ADB/Root NO_GO, M3 미착수**. L0 자율 승인 유지, 신규 질문·증거 없는 반복 금지. P0/P1 자료 우선순위와 재개 조건은 [인계 문서](docs/STINGER_NATIVE_RESEARCH_HANDOFF.md) 기준.

