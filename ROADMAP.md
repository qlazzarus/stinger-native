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

**2026-12-11 방향 전환 기준**이다. 최우선 목표는 국내 순정 AVN에서 자체 APK 설치·실행이며,
**BC250의 연구 목적을 실제 OEM AVN 환경의 재현 및 자체 APK 호환성 평가로 전환**한다.
Generic Android 에뮬레이터 구축은 이를 위한 중간 단계이며 독립적인 최종 목적이 아니다.

| 순위 | 항목 |
|---|---|
| P0 | **K3 GT OEM Android 환경의 BC250 재현 가능성 평가**, OEM PackageManager 및 일반 APK 설치 정책 연구, 국내 Stinger 동일 빌드 시스템 이미지 확보 가능성 |
| P1 | OEM Framework 및 시스템 서비스 호환성, OEM 그래픽 및 HAL 의존성, 자체 APK의 OEM 환경 호환성 |
| 보류 | 지속적인 원격 개발 환경, 실시간 화면 스트리밍, 자체 앱 UI 확장, 한글 폰트 개선, Bluetooth 연동, 실제 차량 데이터 및 HUD 연동 |

구(舊) P0의 "국내 자체 APK 설치·실행 경로"와 "OEM 설치·서명·런처·ADB 정책 정적 연구"는
위 P0/P1에 **흡수**되어 유지된다. 구 P2(OEM Framework 읽기 전용 연동)·P3(HUD·커스텀 런처)는
**보류**로 내린다. 상세 근거는 아래 「K3 GT OEM 가상 테스트벤치 방향 전환」절을 따른다.

QEMU 및 범용 Android 에뮬레이터는 **성공 기준선으로 동결 보존**하며, APK 설치 연구의 필수 선행 조건이 아니다. APP00~09와 AM1~6의 확인된 정의·상태는 [인계 문서](docs/STINGER_NATIVE_RESEARCH_HANDOFF.md)를 따른다. APP02는 K3 GT 비교 이미지의 수령·인벤토리와 대표 ODEX 표본을 검토했다. 과거 개별 파일 공유 거절과 후속 이미지의 제한된 제공을 구분하며, 실제 설치 정책 분석은 별도 승인을 기다린다. 해외 최초 설치의 기존 조사는 신규 증거까지 보류한다.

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
| 하드웨어 의존 | `MMC_TCC893X_SDHC`, USB Gadget(모듈), TCC 오디오/코덱 HAL, Cortex-M3 MCU. **K3 GPU 구성 `UNKNOWN`**(Mali v600 문자열은 CK 로그 소속, EXP-42 §6.5 정정) |
| 미검증 | Bionic 심볼 대조, APK 런타임 호환, `/system/fonts`, `lib/hw`·`vendor/lib`, SYST e2fsck 오류 영향 |

**Bluetooth PAN 후보 기록(승인 §6)**: K3 이미지에 `Bluetooth.apk`/`.odex`, `BTServer`, `BTPhone`, `BTMedia`, `BTSetup`, `VBTProvider`, `com.lge.btserver.jar`/`.odex`, `libbluetooth_jni.so`, `/etc/bluetooth`, 그리고 `netd`/`dhcpcd`/`pppd`/`wpa_supplicant`가 **파일로 존재**함을 확인했다. **PAN/BNEP 클래스 존재는 `UNKNOWN`**(미분석), **연결 시험·권한 변경·도구 개발 0건**, Gen5W 사례 전이 없음.

**후속 상태**: **B-3 확장(EXP-42)은 2차 승인으로 완료**됐다(`B3_STATUS=COMPLETED_WITH_LIMITATIONS`). 남은 확인 항목(`lib/hw`·`lib/egl`·`vendor/lib`·`/system/fonts` 목록, 대표 ELF `DT_NEEDED`, `Bluetooth.odex` PAN 클래스, `/system/bin/input` 형식) — **0원, Guest 0회**. 단 `debugfs`가 BC250에만 있고 **BC250 접근이 `BLOCKED_PENDING_BC250_ACCESS`**여서 **접근 복구 후 별도 승인**이 필요하다.

`OEM_AVN_COMPATIBILITY=UNVERIFIED`, AM4 미달성, 실차 `NO_GO` 유지. **정적 유사성을 실행 호환성으로 일반화하지 않았다.**

## B-3 확장 — OEM 의존성 정적 평가 (2026-12-10, EXP-20261210-42)

EXP-41 사용자 승인(`APPROVED_WITH_MINOR_CORRECTIONS`) 후 **B-3 확장**을 수행하고, 이어 **2차 승인(`APPROVED_WITH_LIMITATIONS`)** 으로 판정을 정정했다. `private-research/EXP-20261210-42_B3_OEM_DEPENDENCY_EXTENSION.md` (18절). **신규 Guest 실행 0회, 신규 도구 0건, 다운로드 0건.**

| 항목 | 결과 |
|---|---|
| **BC250 접근** | **`BLOCKED_PENDING_BC250_ACCESS`** — 호스트명 미해석·IP 타임아웃. 승인 §5에 따라 **접속 방법 개발·네트워크 변경·반복 시험 미수행**. **복구는 사용자 수행** |
| `lib/hw`·`lib/egl`·`vendor/lib`·`/system/fonts` **내용** | **`NOT_AVAILABLE_LOCAL`** — 인벤토리가 최상위 1단계, 이미지는 BC250 전용 |
| 확인된 것 | `lib/hw`·`lib/egl`·`lib/drm`·`lib/modules`·`lib/soundfx`·`lib/ssl`·`lib/pem`·`lib/valgrind` **8개 디렉터리 존재** |
| `vendor/` | `bin`·`firmware`·`lib` **3개 디렉터리만**, 최상위 일반 파일 0개 |
| HAL 로더 | `libhardware.so` **5,216 B 존재** |
| SW 래스터라이저 | `libpixelflinger.so` **129,392 B 존재** → `OEM_PIXELFLINGER_PRESENT=YES`, `OEM_SOFTWARE_RENDERING_COMPONENT_PRESENT=YES`. **경로·호환성은 `UNVERIFIED`** |
| `libEGL.so` | **269,188 B** — Generic(269,256 B)와 **68 B 차이**. **파일 크기 유사성을 실행 호환성으로 일반화하지 않음** |
| `libGLESv2.so` | **21,444 B, 역할 `UNVERIFIED`** — 초안 "stub" 단정 **철회**(`OEM_LIBGLESV2_STUB_STATUS=UNVERIFIED`) |
| `/system/bin/input` | **201 B** — symlink(7 B)와 구분되나 **독립 바이너리로 보기 어려움**, 실체 `UNKNOWN` |
| 폰트 | `etc/system_fonts.xml`(3,833 B)·`fallback_fonts.xml`(4,293 B) **존재** → `OEM_FONT_CONFIG_PRESENT=YES`. **`/system/fonts` 인벤토리 부재**, `OEM_KOREAN_FONT_AVAILABILITY=UNKNOWN`, `OEM_KOREAN_RENDERING=UNVERIFIED` |
| Bluetooth | `AOSP_BLUETOOTH_COMPONENTS=PRESENT` + `LGE_BLUETOOTH_COMPONENTS=PRESENT`, **`BLUETOOTH_RUNTIME_ARCHITECTURE=UNVERIFIED`**. `BNEP_FILENAME=NOT_FOUND_IN_INVENTORY`(**파일명 한정, 기능 부재 아님**), `BT_PAN_SUPPORT=UNKNOWN` |
| **최초 OEM 시험 대상** | **`NO_SUITABLE_CANDIDATE`** — **`InputDevices.apk` 미확정**(2차 승인 §7). 7개 조건 중 4개가 **로컬 판정 불가** |

**판정 정정 6건 (2차 승인 §2·§3·§4)**

① "K3 GPU = Mali v600"은 **CK 실차 로그 소속**이며 K3 1차 증거가 아니다 → `OEM_GRAPHICS_COMPATIBILITY=UNVERIFIED`. ② "AM4 장벽 = 설치·표시 경로"는 **가설(H1)**로만 유지. ③ "BT PAN 병목 = 권한·설정"은 **가설**로만 유지(`BT_PAN_BOTTLENECK=UNKNOWN`). ④ **"`libGLESv2.so`는 stub"** → `OEM_LIBGLESV2_STUB_STATUS=UNVERIFIED`(파일 크기만으로 역할 단정 금지). ⑤ **"PAN/BNEP 부재 확인"** → `BNEP_FILENAME=NOT_FOUND_IN_INVENTORY`로 한정(파일명 검색을 기능 부재 근거로 쓰지 않음). ⑥ **"Bluetooth 이중 구조(두 스택)"** → `BLUETOOTH_RUNTIME_ARCHITECTURE=UNVERIFIED`(구성 요소 **공존만** 확인).

**최소 후속 계획(실행 미승인)**: **ⓐ 축소안** — §10.2a 스크리닝으로 후보 확정 후, ① **실제 ELF 객체 존재 확인**(`unzip -l`) → ② **ELF가 있을 때만** `DT_NEEDED`를 Generic 심볼과 대조 → ③ 서명 인증서 확인(**Guest 0회, 기존 도구만**). **APK는 ELF가 아니므로 APK 자체에 `DT_NEEDED` 판독은 범주 오류**였다(2차 승인 §7). 4단계(설치 1회)는 **별도 승인**. **선행 조건은 BC250 복구.**

## B-4 — BC250 복구 후 OEM 최소 정적 확인 (2026-12-10, EXP-20261210-43)

**BC250 접근이 복구**되어(`BC250_ACCESS=RESTORED`) B-3가 미확인으로 남긴 **8개 항목을 읽기 전용으로 확인**하고 **OEM 시험 후보 평가를 완료**했다. `private-research/EXP-20261210-43_B4_BC250_RESUMED_STATIC_MINIMUM.md`. **신규 Guest 실행 0회, 신규 도구 0건, 다운로드 0건, commit 0건.**

| 항목 | B-3 | **B-4 결과** |
|---|---|---|
| **BC250 접근** | `BLOCKED_PENDING_BC250_ACCESS` | **`RESTORED`** — 지정 명령으로 접속 성공. 서버 장애가 아니었다 |
| `lib/hw` | `NOT_AVAILABLE_LOCAL` | **18종 명세** — `tcc893x` 접미사 + `default` 폴백 혼재. **`gralloc.default.so` 존재**(드라이버 비의존) |
| `lib/egl` | `NOT_AVAILABLE_LOCAL` | `egl.cfg` = **`0 0 android`** / `0 1 mali`, **`libGLES_android.so` 83,196 B** |
| `vendor/lib` | `NOT_AVAILABLE_LOCAL` | `libGLES_mali.so` 1,091,864 B(376 export) + TCC 멀티미디어 12종, `{egl,hw}` |
| **`libEGL_mali.so`** | (미확인) | **`NOT_FOUND`** — `egl.cfg`의 `0 1 mali` 선언과 **실물 불일치** |
| ELF `DT_NEEDED` | `UNVERIFIED` | **7개 객체 판독** — Bionic **표준 AOSP 계열 이름** |
| `libGLESv2.so` | "stub" 단정 철회 → `UNVERIFIED` | **`NOT_A_STUB`** — 263 GL 심볼 export + `NEEDED libEGL`. 단 **`FUNCTION_BODY_COMPLETENESS=THIN_DISPATCH_ONLY`**(평균 24.4 B, `.text` 6,536 B) — 심볼 존재 ≠ 기능 구현 |
| PAN/BNEP | `UNKNOWN` / `NOT_FOUND_IN_INVENTORY` | **`BT_PAN_SUPPORT=IMPLEMENTED_IN_HAL`** — `BNEP_*`·`btif_pan_*`·**`btpan_tap_open`**(`FUNC GLOBAL` 524 B `.text`) 실재, `bt_stack.conf` `TRC_BNEP=5`. **`BT_PANU_SUPPORT=UNVERIFIED`**(하향) |
| `/system/fonts` | 인벤토리 부재 | **48개 파일 존재** — `NewHDR/HDB_AVN.ttf` charset **`ac00-d7a3`** (한글 음절 전체) |
| 폰트 설정 | 내용 미판독 | `system_fonts.xml` **첫 family = `hyundai`**(한글 폰트가 기본). `fallback_fonts.xml`의 `NanumGothic.ttf`는 **실물 부재**(XML-파일 불일치) |
| `/system/bin/input` | 201 B, 실체 `UNKNOWN` | **셸 스크립트 확정** — ELF 아님. `app_process` + `input.jar` |
| **최초 OEM 시험 대상** | `NO_SUITABLE_CANDIDATE` | **`OEM_SELF_CONTAINED_CANDIDATE=NONE_IDENTIFIED`** |

### 결정적 발견 — 자기완결 OEM APK 미식별

| 실측 | 값 |
|---|---|
| MAIN/LAUNCHER Activity 보유 앱 | **44개** |
| **`classes.dex` 보유 APK** | **1개** (`Soundhound.apk`) |
| **`classes.dex` 부재 APK** | **92개** — `/app/*.odex` **92개**와 정확히 대응 |
| `HandWriting3.apk` (권한 0) | **dex 0개** |
| `Soundhound.apk` (유일 dex 보유) | **`sharedUserId=android.uid.system`** + LGE self-signed |

> **`OEM_DEX_LESS_APK_COUNT=92`·`OEM_DEX_BEARING_APK_COUNT=1`·`OEM_STANDALONE_CODE_AVAILABILITY=LIMITED`.**
> **`OEM_SELF_CONTAINED_CANDIDATE=NONE_IDENTIFIED`** — "APK 단독으로 설치·실행 가능한 후보를
> 이번 정적 평가에서 식별하지 못했다"는 뜻이며, **"후보가 없다"거나 "설치 불가"라는 판정이 아니다.**
> `classes.dex` 부재와 설치 가능성을 **동일시하지 않는다**(APK 설치 / 코드 존재 / Activity 실행 /
> 기능 동작은 **별개 단계**). `SOUNDHOUND_SIGNATURE_COMPATIBILITY=UNVERIFIED`.
> 원인은 **코드 분리(92/93)** 와 **시스템 UID 선언**이라는 **산출물 구조**이며, **플랫폼 제약이 아니다.**
> `InputDevices.apk`는 **최초 시험 대상이 아니다**(승인 §4-C).


### Generic 기준선과의 정합성

| 요소 | Generic AM3 | K3 GT | 판정 |
|---|---|---|---|
| API / ABI | 17 / `armeabi-v7a` | **동일** | **정합** |
| 그래픽 | `-gpu off` → **PixelFlinger 1.4, RGB565** | `egl.cfg` **`0 0 android`**, `libpixelflinger.so` 존재 | **정합** |
| Bionic 이름 | 표준 | `libc`·`libm`·`liblog`·`libcutils`·`libutils`·`libstdc++` **동일 계열** | **정합** |
| 서명 신뢰 | AOSP testkey | **LGE self-signed** | **불일치** |

**최소 후속 계획(실행 미승인)**: **A-0 정적 `aapt dump badging`(Guest 0회, 비용 0)** → **A-1 `pm install` 1회(별도 승인)**. 목적은 **"OEM 앱 실행"이 아니라 "OEM 산출물 형식 호환성"** 이다. **2026-12-11 승인으로 A-0·A-1은 보류**(OEM 설치 시험을 필수 목표로 삼지 않음).

**우선순위 제안**: ⓑ(OEM system 부팅)를 **B-3의 2순위에서 하향**. AM4 목표에는 **K3 GUI·리소스·폰트 자산의 정적 재사용**이 더 직접적이다.

### B-4 후속 — 가상 AVN 개발 환경 설계 (2026-12-11 승인)

| 항목 | 내용 |
|---|---|
| **승인 결과** | EXP-43 `APPROVED_WITH_CORRECTIONS`, **B-4 = `COMPLETED_WITH_LIMITATIONS`** |
| **신규 증거 4종** | `libGLESv2` 263 export / `egl.cfg` `0 0 android` / `ac00-d7a3` / `btpan_tap_open` — **원본 출력 보존**(`analysis/api17-oem-static-20261210/evidence/exp43-provenance/`, **7/7 OK**) |
| **판정 조정** | `THIN_DISPATCH_ONLY`·`EGL_RUNTIME_IMPL_SELECTION=UNVERIFIED`·`FONT_GLYPH_OUTLINE_RENDERED=UNVERIFIED`·**`BT_PANU_SUPPORT=UNVERIFIED`(하향)** |
| **기록 신뢰성** | `E-43-3`을 **수치 오류와 분리된 기록 신뢰성 결함**으로 명시. 발생하지 않은 이력 서술 금지 |
| **신규 방향** | **R-3 가상 AVN 개발 환경 설계**(EXP-43 §16) — 800×480/160dpi, API17 Java, Mock 차량 데이터, BC250 실행+MacBook 열람 |
| **다음 단계** | **V-0 착수·완료 (2026-12-11, EXP-20261211-44)** — `apps/avn-shell/` 신설, **Guest 실행 0회** → **V-1 실패(EXP-47) → V-1R 성공(EXP-48)** |
| **선행 확인** | R-3용 **공개 한글 폰트** 라이선스 확인(다운로드 수반 → 별도 승인) |

**V-0 실행 결과 (EXP-20261211-44, 2026-12-11)**

| 항목 | 결과 |
|---|---|
| 프로젝트 | `apps/avn-shell/` — `org.stingerresearch.avn`, API17, 의존성 **0** |
| 레이아웃 | `dp`/`sp` 전환(승인 §4), `28 + 396 + 56 = 480`, 콘텐츠는 `layout_weight` |
| 빌드 | **R(BC250) → A(Mac) → B(BC250)** 3단계. `dex\n035` / 27 classes / minSdk·targetSdk **17** |
| 실측 제약 | BC250에 **`javac` 없음** → 컴파일 Mac. **`d8` 2.1.7-r1이 JDK 25에서 NPE** → `dx.jar` 대체 |
| 서명 | **1건 미완** — 기존 `debug.jks` **비밀번호 UNKNOWN**. 파이프라인은 일회용 키로 **v1/v2/v3 PASS** |
| 신규 Guest 실행 | **0회** · 신규 도구 **0건** · 비용 **0원** · commit/push **미수행** |

**V-1 / V-1R 실행 결과 (EXP-20261211-47·48, 2026-12-11)**

| 항목 | V-1 | V-1R |
|---|---|---|
| 결과 | **실패** — `FATAL EXCEPTION` at `Activity.onCreate` | **성공** — 첫 정상 실행 |
| 원인 / 수정 | `styles.xml` `CardLabel`/`CardValue`에 layout 속성 부재 (18곳) | `wrap_content` 2쌍 추가 (**유일한 소스 변경**) |
| `Displayed` | 없음 (`am start -W` 정지) | **`+1s147ms`** |
| 화면 렌더링 | 미확인 | 앱 고유 색상 **5종 실측** |
| 화면 전환 | 미시험 | **`CONFIRMED`** (설정 화면) |
| Mock 표시 | 미확인 | `MOCK`·`MOCK_DEFAULT`·`20261211` **글리프 판독** |
| 증거 | `run-v1-1/` (보존) | `run-v1r-1/` **75 파일, 75/75 OK** |

| 항목 | 값 |
|---|---|
| 최종 APK | `903fe541…` (29,510 B) |
| 개발 인증서 | `751c3e5f…` (**V-1과 동일 — 신규 키 없음**) |
| 하네스 | v11.7 `627f67d1…` (**무변경**) |
| 신규 Guest 실행 | **V-1R 1/1 소진** (V-1과 별도 예산) |
| 성공 기준선 | **`analysis/api17-avn-shell-v1-20261211/AVN_SHELL_SUCCESS_BASELINE.md`** 신규 동결 |

**정정 기록**: ① 결함 17 → **18곳** ② `rc=10`의 `TIME_CAP_ROOT_CAUSE=UNKNOWN`(TCG 속도는
`UNVERIFIED` 가설) ③ 화면 전환 근거는 **동일 PNG 파생 보완 3종**(독립 채널 아님)
④ `MOCK_CONFIGURATION_DISPLAY=CONFIRMED` / `MOCK_VEHICLE_DATA_DISPLAY=PARTIAL` **분리**
⑤ APK 비교는 크기가 아닌 **바이트 해시** 기준 — `resources.arsc` 1건 콘텐츠 변경 +
`META-INF/` 3건 **재서명 파생**, 나머지 8건 동일.

**현재 상태**: `OEM_STATIC_COMPATIBILITY=ADVANCED`, `OEM_CANDIDATE_EVALUATION=COMPLETED`, `OEM_TEST_CANDIDATE=UNDETERMINED`, `OEM_SELF_CONTAINED_CANDIDATE=NONE_IDENTIFIED`, **`OEM_NEXT_STEP=AVN_REMOTE_DEV_ENV`**, **`V0_STATUS=COMPLETED_WITH_LIMITATIONS`**, **`V1R_STATUS=COMPLETED_WITH_LIMITATIONS`**, **`AVN_SHELL_BUILD=VALIDATED`**, **`AVN_SHELL_PROJECT_SIGNING_KEY=VALIDATED`**, **`AVN_SHELL_APK_SIGNING=VALIDATED`**, **`AVN_SHELL_RUNTIME=RUNNING`**, **`ACTIVITY_STARTUP=SUCCESS`**, **`APP_LAYOUT_INFLATION=SUCCESS`**, **`APP_VISUAL_OUTPUT=RENDERED`**, **`APP_SCREEN_TRANSITION=CONFIRMED`**, **`APP_UI_INTERACTION=CONFIRMED`**, **`MOCK_CONFIGURATION_DISPLAY=CONFIRMED`**, **`MOCK_VEHICLE_DATA_DISPLAY=PARTIAL`**, **`GUEST_CLEANUP=CLEAN`**, **`GUEST_RUN_BUDGET_V1R=1/1`(소진)**, `AM3=COMPLETED`, `AM4=NOT_ACHIEVED`, `DX_BUILD_WORKAROUND=VALIDATED`, `D8_FAILURE_ROOT_CAUSE=UNKNOWN`, `OEM_RUNTIME_COMPATIBILITY=UNVERIFIED`, `VEHICLE_APP_INSTALLATION=NO_GO`, `B3_STATUS=COMPLETED_WITH_LIMITATIONS`(이력 보존).

> `AVN_SHELL_RUNTIME=RUNNING`은 **해당 시험에서 정상 실행이 관측됐다는 판정**이며,
> 현재 Guest가 계속 실행 중이라는 의미가 아니다. **추가 Guest 실행은 별도 승인** 대상이다.

**원격 개발 환경 설계 정정 (EXP-20261211-49 승인 §2·§3, 2026-12-11)**

| 항목 | 판정 |
|---|---|
| `HOST_FILESYSTEM_SOCKET_CREATION` | `CONFIRMED_REPORTED` (host tmpfs에서만) |
| `SANDBOX_SOCKET_LISTEN` / `SHARED_FILESYSTEM_SOCKET_SUPPORT` / `HOST_SANDBOX_COMMUNICATION` | **`UNVERIFIED`** |
| `REMOTE_ADB_COMPATIBILITY` / `REMOTE_DISPLAY` / `REMOTE_INPUT` | **`UNVERIFIED`** |
| `PERFORMANCE` | `UNMEASURED` |
| `REMOTE_DEV_ENV_IMPLEMENTATION` | `NOT_STARTED` |
| **`SIMPLEST_VALID_CONFIG`** | **파일 교환 방식** (소켓 불필요, 기존 성공 경로 재사용) |

**정정 사항**: "AF_UNIX는 netns에 격리되지 않는다"는 **과잉 일반화를 철회**했다.
Filesystem socket과 Abstract socket을 구분하며, 최초 시험은 **host tmpfs에서 filesystem
socket 1건**을 생성한 것뿐이다. FUSE 소켓 지원·경계 통신은 **미검증**이다.
상세: `private-research/EXP-20261211-49_REMOTE_DEV_ENV_DESIGN.md` §17~§19.

**현재 상태 (원격 개발)**: `REMOTE_DEV_ENV_DESIGN=FEASIBLE_WITH_LIMITATIONS`,
`REMOTE_DEV_ENV_IMPLEMENTATION=MINIMAL_COMPLETE`, `FILE_EXCHANGE_INTEGRATION=PASS`,
`GUEST_RUN_BUDGET_RD3=1/1`(소진), `EXPERIMENTAL_SANDBOX_MODIFIED=NO`, `SSH_POLICY_CHANGED=NO`.
**실차 `NO_GO` 유지.**

**RD-2 최소 구현 완료 (2026-12-11)**

| 항목 | 판정 |
|---|---|
| `RD0_STATUS` / `RD1_STATUS` | `COMPLETED` / `COMPLETED_WITH_LIMITATIONS` |
| `REMOTE_DEV_ENV_SELECTED_APPROACH` | **`FILE_EXCHANGE`** |
| `REMOTE_DEV_ENV_IMPLEMENTATION` | **`MINIMAL_COMPLETE`** |
| `FILE_EXCHANGE_COMPONENTS` | `PARTIALLY_VALIDATED` |
| `FILE_EXCHANGE_INTEGRATION` | **`UNVERIFIED`** (RD-3 대상) |
| `UNIX_SOCKET_APPROACH` | `DEFERRED` |
| `PERFORMANCE` | `UNMEASURED` |
| `RD3_GUEST_RUN_BUDGET` | **요청 2회** (미승인) |

구현물: `dev-env/bin/dev-session.v1.sh` (v11.7 **호출만**, 무수정).
실행 전 점검 **23/23 PASS**, MOCK 세션 **rc=0 × 2**, 잔류 **0**, **Guest 실행 0회**.

RD-2가 MOCK·doctor 로 잡은 **실질 결함 3건**: `pgrep -c` 개행 오염,
`pgrep -f` 자기 매치 오탐, **`OBS_APPID`/`DST`/`ACTIVITY` 누락**(실행 시 앱 미실행으로 이어졌을 결함).

> **문서 해시 전사 오류 (정정 완료)**: `AVN_SHELL_SUCCESS_BASELINE.md`에 기재된
> v11.7 해시가 63자(`a` 1자 누락)였고, RD-2 승인 §2에 따라 **정정**했다
> (`...a6ba37838f...` → `...a6baa37838f...`). 정정 이력은 문서 부록 A에 기록.
> 이 문서는 어떤 `MANIFEST.sha256`에도 포함되지 않아 **검증 영향 0**.

**RD-3 통합 검증 완료 (2026-12-11)** — [보고서](private-research/EXP-20261211-50_RD3_INTEGRATION_RUN.md)

| 항목 | 판정 |
|---|---|
| `FILE_EXCHANGE_INTEGRATION` | **`PASS`** (핵심 신규 판정) |
| `DEV_SESSION_START` / `APK_INSTALLATION` / `ACTIVITY_STARTUP` | `PASS` / `PASS` / `PASS` |
| `APP_VISUAL_OUTPUT` / `APP_SCREEN_TRANSITION` / `MOCK_CONFIGURATION_DISPLAY` | `PASS` / `PASS` / `PASS` |
| `HOST_SCREEN_FILE_RECOVERY` / `MACBOOK_SCREEN_FILE_DELIVERY` / `SCREEN_FILE_INTEGRITY` | `PASS` / `PASS` / `PASS` (5/5 SHA 일치) |
| `GUEST_TERMINATION` / `GUEST_CLEANUP` | `PASS` / `PASS` (잔류 0) |
| Guest 실행 | **1회** (승인 상한 소진, 추가 실행 없음) |
| `LIVE_REMOTE_DISPLAY` / `INTERACTIVE_REMOTE_INPUT` / `APK_HOT_REINSTALL` / `OEM_RUNTIME_COMPATIBILITY` | `UNVERIFIED` 유지 |
| `PERSISTENT_DEV_SESSION` | **`NOT_AVAILABLE`** (RD-4A 판정 — 구조적 불가) |


**단일 세션 전 구간 완주**: 앱 설치 `Success` → Activity `Status: ok` (956 ms) →
`screencap_rc=0` (PNG 5개) → BC250 회수 → MacBook `scp` 도달 → `cleanup` rc=0.

**종료 코드 3계층 구분**: Guest **`rc=124`**(상한 도달) → 하네스 **`RD2_HARNESS_RC=10`**
(`TIME_CAP`) → **`cleanup` rc=0**(정리 성공). V-1R도 `rc=124`로 **동일**.
`TIME_CAP_REGRESSION=NOT_OBSERVED`, **`TIME_CAP_ROOT_CAUSE=UNKNOWN`** (원인 미확정, 추측 금지).
두 실행 모두 271 s인 것은 `CAP_GUEST=270` **상한 포화**이므로 **성능 동일성 근거로 쓰지 않는다.**

**Activity 전환 판정 한계**: observer 원본은 `F31=NO` / `F32=PIXEL_CHANGE_OBSERVED` /
`F33=UNVERIFIED`로 **그대로 보존**한다. `F31`은 `mResumedActivity` 교체만 보므로
**단일 Activity 내부 View 전환**에는 부적합하다. 이는 **이 앱 구조에 대한 지표 부적합**이며
**모든 자동 UI 검증이 불가능하다는 뜻이 아니다**(Activity를 실제로 교체하는 앱에는 유효).
사람이 PNG를 직접 열어 확인해 `APP_VIEW_TRANSITION=CONFIRMED_REPORTED`로 판정했고
(픽셀 변경 **58.91%**, `MOCK_DEFAULT`/`20261211`/`V-0`/`R-4`), **새 자동 판정 도구는 개발하지 않았다.**

**용어 정정**: `shot-after`는 순정 OEM 런처가 아니라 **Generic Android 기본 Launcher**다
(원본 PNG·파일명 무변경). 기어 **`P`** 표시는 확인, **`R`/`N`/`D` 및 실시간 갱신은 미검증**이며
Mock 표시는 **실차 데이터 검증이 아니다**.

**RD-3 승인 상태 (2026-12-11)**: `RD3_STATUS=COMPLETED_WITH_LIMITATIONS`,
`DEV_SESSION_WRAPPER=VALIDATED`, `FILE_EXCHANGE_INTEGRATION=PASS`, `GUEST_CLEANUP=CLEAN`.
**Guest 실행 예산 1/1 소진.** `LIVE_REMOTE_DISPLAY` / `INTERACTIVE_REMOTE_INPUT` /
`PERSISTENT_DEV_SESSION` / `APK_HOT_REINSTALL` / `OEM_RUNTIME_COMPATIBILITY` = `UNVERIFIED`.
**Host ADB 키(`~/.android/adbkey*`)는 승인 §3에 따라 삭제·변경하지 않고 기록 상태로 종결.**
추가 조사·시험 없음.

**RD-4 설계안 제출 (2026-12-11)** — [설계안](private-research/EXP-20261211-51_RD4_PERSISTENT_SESSION_DESIGN.md)

Guest **0회**, 신규 도구 **0건**, 다운로드 **0건**, 비용 **0원**. **구현·실행은 별도 승인 대상.**

| 항목 | 내용 |
|---|---|
| 세션 지속성 불가 직접 원인 | ① `timeout $CAP_GUEST`가 Guest 수명을 강제 ② observer 원샷(`adb kill-server`로 종료) ③ `bwrap --die-with-parent` 수명 결합 ④ 루프 종료 즉시 `cleanup`(FUSE 해제) |
| 최소 구성 | `boot` / `req` / `stop` **3분리** + supervisor 1개 (`CAP_SESSION=1800` 후보) |
| 신규 파일 | `dev-session.v2.sh`, `ACTIONS.md`, `RD4_TEST_PLAN.md`, README 보강 |
| 변경 금지 | v11.6/v11.7, APK, 증거, **v1 스크립트** (복귀 경로로 보존) |
| 요청 방식 | **파일 기반**(UNIX Socket 미사용), action **화이트리스트** (임의 명령 채널 아님) |
| 격리 경계 | **불변** (`--unshare-all`/`--ro-bind`/`--die-with-parent` 유지) |
| 최소 성공 조건 | **부팅 후 300 s 세션 유지** + **동일 Guest에서 복수 요청** (`pid`/`boot_id` 동일) |
| 예상 Guest 부팅 | 최초 시험 **1회**, 승인 요청 **2회**(재시도 여유) |
| 복귀 | v1 그대로 재사용 (`doctor` 23/23 → `start --guest`) |

세션 지속성(`PERSISTENT_DEV_SESSION`)은 **여전히 `UNVERIFIED`**이며 설계안은 미검증 제안이다.
설계안의 5개 미검증 항목(`--die-with-parent` 부모 교체 가능성, FUSE 폴링 경합,
API17 `boot_id` 확인법, 1800 s 안정성, API17 `pm install -r`)은 **구현 단계 측정 대상**이다.
**실시간 영상 스트리밍은 목표가 아니다** (`LIVE_REMOTE_DISPLAY` 계속 `UNVERIFIED`).
**실차 `NO_GO`, AM4 `NOT_ACHIEVED` 유지.**

**RD-4A 구현 완료 (2026-12-11)** — [ACTIONS](dev-env/ACTIONS.md) / [시험 계획](dev-env/RD4_TEST_PLAN.md)

승인 §2 재검토 결과 **세션 지속성은 이 조합에서 성립하지 않는다**로 판정했다.
`INNER_TARGET` 은 v11.7 에 하드코딩되어 있고, 이를 바꾸지 않는 유일한 대안(부모 프로세스 교체)은
승인 §2 에서 **명시적으로 제외**되었다. 따라서 **정책·수명·게이트 계층만** 구현했다.

| 항목 | 결과 |
|---|---|
| `RD4_IMPLEMENTATION` | **COMPLETED** (`dev-env/bin/dev-session.v2.sh`, 714줄) |
| `PERSISTENT_DEV_SESSION` | **`NOT_AVAILABLE`** — `UNVERIFIED` 아님. 구조적 불가 판정 |
| `RD4B_GUEST_TRIAL` | **NOT_RUN** — 별도 승인 필요 |
| v2 `doctor` | **PASS** (28/28, FAIL 0) — BC250 실측. 검사 개수는 코드 `chk` 호출 28개 실측값 |
| v2 MOCK 세션 | **PASS** — 게스트 0회, 잔류 0, workspace 6.4 GB 회수 |
| Guest 실행 횟수 (RD-4A) | **0회** |
| v11.6 / v11.7 / v1 / APK 해시 | **전부 무변경** (`766a8f97…` / `627f67d1…` / `fff2b87e…` / `903fe541…`) |
| 증거 디렉터리 | **무변경** (run-v1r-1 `sha256sum -c` 75건 OK) |
| Host ADB 키 | **무변경** (mtime `2026-12-11T15:07` 유지) |

**v2 실측 게이트** — 미허용 action(`key`/`install`/`shell`/`exec`) rc=1, ACK 없는 `--guest` rc=40,
부팅 예산 소진 rc=40, 중복 실행 rc=1, 라벨 경로 탈출 rc=1, `shot --extract` 내부 경로 rc=1,
doctor 실패 rc=40. **화이트리스트 검사가 모든 조건보다 먼저** 수행된다.

**RD-4A 부분 승인 및 원격 개발 환경 보류 (2026-12-11 사용자 판정)**

EXP-20261211-51 RD-4A를 **`PARTIALLY_APPROVED`** 로 판정했다.
정책·승인 게이트·세션 관리·MOCK 검증 성과는 **인정**하되,
**지속 개발 환경 구현 목표는 미달성**으로 기록한다.

| 항목 | 판정 |
|---|---|
| `RD4A_STATUS` | **`COMPLETED_WITH_LIMITATIONS`** (RD-4A 구현 완료. 지속성 목표 미달) |
| `RD4_PERSISTENCE_OBJECTIVE` | **`NOT_ACHIEVED`** |
| `V11_7_WRAPPER_PERSISTENCE` | **`NOT_AVAILABLE`** |
| `INDEPENDENT_DEV_ENV_PERSISTENCE` | **`UNVERIFIED`** |
| `SCREEN_ARTIFACT_INSPECTION` | **`IMPLEMENTED`** — 기존 증거 조회 기능 |
| `TAP_RESULT_INSPECTION` | **`IMPLEMENTED`** — 기존 증거 조회 기능 |
| `ON_DEMAND_SCREEN_CAPTURE` | **`NOT_IMPLEMENTED`** |
| `INTERACTIVE_REMOTE_INPUT` | **`NOT_IMPLEMENTED`** |
| `APK_HOT_REINSTALL` | **`NOT_IMPLEMENTED`** |
| `RD4B_STATUS` | **`DEFERRED`** |
| `RD5_STATUS` | **`DEFERRED`** |
| `REMOTE_DEV_ENV_RESEARCH` | **`PAUSED_WITH_LIMITATIONS`** |

**기록 정정 3건**

1. 보고서의 **발견 결함 수를 3건 → 5건**으로 정정한다.
   (`ACTIONS` 배열 소실, `usage()` 헤더 소실, `sessions_outside_home` 오탐 FAIL,
   v11.6 경로 오기, GNU 전용 `stat -c`)
2. **`shot`·`tap`은 기존 증거 조회 기능**임을 명시한다.
   새 화면을 만들지 않으며(`ON_DEMAND_SCREEN_CAPTURE=NOT_IMPLEMENTED`),
   좌표 입력 통로도 없다(`INTERACTIVE_REMOTE_INPUT=NOT_IMPLEMENTED`).
3. **`stop`·`cleanup`의 MOCK 검증과 실제 Guest 검증을 구분**한다.
   RD-4A에서 확인된 것은 **MOCK 세션 기준**이며, 실제 Guest에 대한 종료·정리 동작은
   **`UNVERIFIED`**다.

**v2는 제한적인 구현 결과로 보존**하며, **기존 RD-3 환경(`dev-session.v1.sh`)을 대체하지 않는다.**
추가적인 원격 개발 환경 구현 및 Guest 반복 시험은 **수행하지 않는다**.

**RD-4B(승인 대기 → 보류)** — Guest **1회**, `CAP_SESSION=600` 후보. 단 **Q1(300 s 초과 생존)** 만 답할 수 있고
**"동일 부팅 복수 요청"은 이 계획으로 답할 수 없다** (요청 계층 미구현). `CAP 600` 은 관측 창을
넓힐 뿐 복수 요청 처리를 만들지 않는다. 자동 재시험 금지.



## K3 GT OEM 가상 테스트벤치 방향 전환 (2026-12-11)

**승인 범위**: 기존 자료 검토·연구 결과 종합·최소 읽기 전용 정적 확인·후속 계획 제출에 한정.
**신규 OEM 이미지 실행·수정 0건, 신규 에뮬레이터/하네스 구현 0건, 신규 도구 0건, 다운로드 0건, 비용 0원.**

> 아래 판정은 **EXP-41(정적 호환성)·EXP-42(B-3 의존성)·EXP-43(B-4 실측)·STG02(TCC893x/QEMU)**
> 기존 보고서를 종합한 것이다. **신규 분석 명령으로 새로운 사실을 만들지 않았다.**
> 이번에 실행한 명령은 파일 존재·크기 조회와 기존 문서 열람뿐이다.

### 1. 현재 확보 자산과 미확보 자산

| 구분 | 자산 | 상태 |
|---|---|---|
| **K3 GT 이미지 6종** | `SYST_stock.img` 676,331,520 B · `BIMG` 12,724,224 B · `RECO` 13,279,232 B · `BOOT` 154,584 B · `SNAP` 116,174,848 B · `SSNP` 116,375,552 B (+`SNAP_stock_120MiB`) | **확보** (BC250, mode `400`, 읽기 전용) |
| **K3 사용자 공간 정적 분석** | 93 APK / 92 ODEX, `/lib/hw` 18종, `/lib/egl`·`/vendor/lib/egl`, `/fonts` 48개, `build.prop`, `system_fonts.xml` | **확보** (EXP-41·42·43) |
| **C457 공개 커널** | Linux 3.1.10, commit `85915ec` 고정, BC250 clean tree 25,549 files | **확보·무결성 검증** (STG02) |
| **QEMU 11.1.3 `arm-softmmu`** | `qemu-system-arm` 92,325,192 B, GPG 서명 검증 완료 | **빌드 완료** (STG02 B2-A) |
| **연구용 machine 등록** | `tcc893x-stinger-research` — `-machine help` 노출까지 | **완료** (B2-B) |
| **자체 ARM 코드 실행** | `smoke.elf` ELF 진입 `0x60000000`, register/RAM/MMIO 검증 통과 | **완료** (B3-A1) |
| **Generic Android API17 기준선** | AM3 `COMPLETED`, `v11.6`/`v11.7`, run-v1r-1 75/75 | **동결 보존** |
| **국내 Stinger 이미지** | `SYST`/`BIMG`/`RECO` 등 **동일 빌드 원본 미확보** | **`INCOMPLETE`** |
| **TCC893x SoC 모델** | UART/GIC/timer/clock/L2/DRAM 컨트롤러 **QEMU 구현 없음** | **`NOT_ACHIEVED`** |

### 2. 핵심 연구 질문별 판정

**Q1. OEM 전체 시스템 재현 가능성 — `VERY_LOW`, 신규 SoC 모델 개발 필수**

TCC893x 커널 연구가 도달한 지점과 남은 차단 요인을 **명확히 구분**한다.

| 계층 | 상태 | 근거 |
|---|---|---|
| **CPU 명령어 호환성** | **`ACHIEVED`** — ARMv7 Cortex-A9은 QEMU 기존 model로 실행됨 | B3-A1 `smoke.elf` 실행 성공 |
| **QEMU machine 등록** | **`ACHIEVED`** — 단 연구용 주소(`RAM 0x60000000`, 64 MiB, MMIO `0x70000000`) | B2-B (`0x60000000`·64 MiB는 **실차 값 아님**) |
| **Linux boot protocol (r0/r1/r2/ATAG)** | **`NOT_ACHIEVED`** — ELF 경로는 `is_linux=0`이라 stub 미기록 | STG02 §26.5 코드 확인 |
| **TCC893x 커널 로딩 형식** | **`UNKNOWN`** — 추출 zImage가 표준 magic 위치에 없음 | EXP-20261207-09 |
| **SoC 주변장치 (UART/GIC/timer/clock)** | **`REQUIRED_NOT_IMPLEMENTED`** — TCC 전용 레지스터 의미 미구현 | STG02 §25.2·§19 |
| **MMIO 주소 계층** | **`UNRESOLVED`** — `zreladdr 0x10008000` vs `PHYS_OFFSET 0x80000000` 충돌 | STG02 §18 |
| **RAM 크기** | **`UNRESOLVED`** — 연구 config 2048 MB vs 실차 로그 1699 MB | STG02 §19 |
| **Mali/hwcomposer/eMMC/오디오/CAN** | **`REQUIRED_NOT_IMPLEMENTED`** | STG02 §25.3 |

> **판정**: **CPU 명령어 호환성은 달성됐고, SoC·주변장치 호환성은 달성되지 않았다.**
> 두 계층을 혼동하지 않는다. 남은 차단 요인은 **TCC893x 전용 machine 모델(UART·GIC·timer·clock·
> DRAM 컨트롤러)** 과 **boot protocol 전달 경로**이며, 이는 **신규 QEMU 개발**을 요구한다.
> QEMU upstream에 Telechips machine 등록은 **검토 범위에서 발견되지 않았다**
> (`NOT_FOUND_IN_SEARCH_SCOPE` — "세계에 구현이 없다"는 뜻이 아니다).
> `B3-A1` 성공은 **연구 machine의 CPU·RAM·MMIO 실행 경로만** 검증했으며
> **C457 커널 부팅이나 국내 AVN 재현과 무관**하다(STG02 §22·§26.4).

**Q2. OEM 사용자 공간 재현 가능성 — `PARTIAL`, 정적 평가까지만 가능**

Generic Android 환경을 **기술적 비교 대상**으로 쓰는 것은 가능하나, **OEM 사용자 공간을 그 위에서
실행하는 것은 별개**다. 기존 정적 분석 결과를 종합한다.

| 구성 요소 | Generic 기준선 | K3 GT | 정적 판정 |
|---|---|---|---|
| Bionic 및 ELF ABI | 표준 AOSP | `libc`·`libm`·`libdl`·`liblog`·`libcutils`·`libutils`·`libstdc++` **이름 동일 계열** | **이름 수준 `SUPPORTED`** / 심볼·레이아웃 **`UNVERIFIED`** |
| init 및 Ramdisk | AOSP ramdisk | BIMG init — 13 JAR BOOTCLASSPATH, Android+OEM 서비스 선언 | **선언 확인**, 런타임 **`UNVERIFIED`** |
| Android Framework | `framework`·`services`·`android.policy`·`am` | 동일 배치 + `core`·`content`·`bouncycastle`·`apache-xml` | **구조 `CONFIRMED_REPORTED`** / **바이너리 동일성 `UNVERIFIED`** |
| BOOTCLASSPATH | 13개 | **13개, 순서까지 일치** | **가장 강한 공통점** |
| APK 및 ODEX | DEX 035 | **ODEX 036**, 92/93 APK가 코드 분리 | **포맷 계열 호환**, 런타임 적재 **`UNVERIFIED`** |
| PackageManager | AOSP 표준 | `services.odex` 표준 구조 유지(`RESEARCHER_REPORTED`) | 설치 정책 **`UNKNOWN`** |
| LG IVI Framework | **없음** | `com.lge.ivi`(4,128,904 B) 등 **OEM JAR 9종** | **`OEM_SPECIFIC`** — Generic에 부재 |
| OEM HAL | `gralloc.{default,ranchu,goldfish}` | `/lib/hw` **18종** — `tcc893x` + `default` 혼재 | **이름 공통, 구현 상이** |
| 그래픽 라이브러리 | `-gpu off` → PixelFlinger 1.4 | `egl.cfg` **`0 0 android`** + `libGLES_android.so` 83,196 B | **구성 정합**, 로딩 **`UNVERIFIED`** |
| 차량 하드웨어 의존성 | 없음 | `libMzVrm`(9,310,280 B)·`libTCCsubtitle`·Cortex-M3 MCU·eMMC 19파티션 | **`HARDWARE_DEPENDENT`** |

> **판정**: **정적 호환성 추론은 부분적으로 가능**하다. 그러나 **실제 실행 가능성은 `UNVERIFIED`**다.
> `OEM_ELF_ABI_COMPATIBILITY` = 이름 수준 `SUPPORTED` / **심볼·구조체 레이아웃 `UNVERIFIED`**
> (Generic `libc.so`와 개별 심볼 대조는 **미수행**).
> **라이브러리 존재·파일 크기 유사성을 실행 호환성으로 일반화하지 않는다** —
> `libEGL.so` 269,188 B vs Generic 269,256 B의 **68 B 차이는 호환성 근거가 아니다**(EXP-41 §16.5).
> `libGLESv2.so`는 `NOT_A_STUB`(263 export + `NEEDED libEGL`)이나
> **`THIN_DISPATCH_ONLY`**(평균 24.4 B, `.text` 6,536 B) — **심볼 존재 ≠ 기능 구현**.
> `egl.cfg`의 `0 1 mali` 선언에도 **`libEGL_mali.so`는 부재**하다(`NOT_FOUND`) —
> 이는 "Mali 경로가 선택된다"는 증거가 아니며 **`OEM_GPU_EMULATION_REQUIRED=UNKNOWN`** 유지.

**Q3. 자체 APK 설치·실행에 필요한 최소 구성 — `설치/등록/실행/표시` 4단계 분리 필요**

기존 OEM PackageManager 연구를 재사용해 **단계를 분리**한다.

| 단계 | 요구 조건 | 현재 판정 |
|---|---|---|
| ① **APK 설치** (`pm install`) | 서명 신뢰 정책, `PackageInstaller` 경로 | **`UNKNOWN`** — 개발자 서명 최초 설치 허용 여부 미확인 |
| ② **패키지 등록** (PackageManager) | `services.odex` 정상 초기화 | **`UNVERIFIED`** — 런타임 PMS 동작 미관측 |
| ③ **Activity 실행** (`am start`) | `ActivityManagerService`·`BOOTCLASSPATH` 정상 적재 | **`UNVERIFIED`** |
| ④ **Launcher 표시** | 앱 목록 조회 경로 | **`UNVERIFIED`** — 순정 런처는 `AppDataEnum`+DB 고정 메뉴 구조 |
| ⑤ **OEM 서비스 접근** | `com.lge.ivi` caller 권한 | **`UNKNOWN`** — 선택 getter에 명시적 검사 미관측, 전체 정책 미확인 |

**정상적으로 허용되는 앱 설치 경로만 연구 대상**으로 한다(우회·서명 검증 무력화는 범위 외).

> **중요 구조적 사실**: K3 순정 앱 **92/93이 `classes.dex`를 포함하지 않는다**(코드는 `/app/*.odex`).
> 유일한 dex 보유 앱 `Soundhound.apk`는 **`sharedUserId=android.uid.system`** 이다.
> → `OEM_DEX_LESS_APK_COUNT=92`, `OEM_DEX_BEARING_APK_COUNT=1`,
> `OEM_STANDALONE_CODE_AVAILABILITY=LIMITED`, `OEM_SELF_CONTAINED_CANDIDATE=NONE_IDENTIFIED`.
>
> **이 사실은 자체 APK 목표에 장애가 아니다.** 자체 APK는 정상적으로 `classes.dex`를 포함하며,
> 위 구조는 **OEM 빌드 산출물의 특성**이지 **플랫폼 제약이 아니다**(EXP-43 §6.5).
> `classes.dex` 부재를 **"APK 설치 불가"로 단정하지 않는다** — 설치·등록·실행은 **별개 단계**다.

**Q4. Stinger 적용성 — `CONDITIONAL`, 생성 근거와 전이 불가 근거의 구분**

| 구분 | 항목 | 근거 |
|---|---|---|
| **공통 근거로 쓸 수 있다** | SW 계열·빌드 날짜·`STD_H` 접미 일치 (`BD.KOR.SOP.061.250114.STD_H` ↔ `CK_20MY.KOR.SOP.061.250114.STD_H`) | 두 문자열 직접 비교 |
| | ARMv7 `armeabi-v7a`·API 17·Android 4.2.2 | 커널 설정·`build.prop`·DropBox |
| | Linux `3.1.10-tcc`, GCC `4.6.x-google 20120106` | 커널 배너·내장 설정 |
| | Binder/ashmem/ext4, fstab **19/19** 일치 | K3 파일 vs CK 런타임 로그 |
| | 800×480 디스플레이 | K3 fstab·CK `bits_per_pixel:32` |
| **전이할 수 없다** | **K3 ↔ CK 바이너리 동일성** | **`UNVERIFIED`** — 배너 시각 **44초 차이**(11:01:57 vs 11:02:41) = **별도 빌드** |
| | K3 정적 결과 → **Stinger 실행 호환성** | `OEM_RUNTIME_COMPATIBILITY=UNVERIFIED` |
| | K3 설치 정책 → **Stinger 설치 정책** | 국내 `KR_SIGNATURE_TRUST_POLICY=UNKNOWN`, `KR_ADB_ACCESS_POLICY=UNKNOWN` |
| | K3 그래픽 구성 → **Stinger 그래픽** | `libEGL_mali.so` **부재**(`egl.cfg`의 `0 1 mali`와 실물 불일치) |
| | K3 폰트 자산 → **Stinger 한글 렌더링** | K3 cmap `ac00-d7a3`는 K3 자산 사실. Generic 한글 미렌더와 **별개 문제** |

> **SW 계열 일치는 비교 근거이지 이식성 근거가 아니다.** fstab 19/19 일치는 **선언(파일)** vs
> **관측(런타임 로그)** 으로 **증거 계층이 다르다**. K3 `WRS#04` 스냅샷 표지와 CK 스냅샷 경로 로그는
> **서로 다른 증거**이며 직접 바이트 비교가 아니다.
> `K3_CK_SHARED_PLATFORM_HYPOTHESIS=STRONGLY_SUPPORTED`는 **가설**이며
> `K3_CK_RUNTIME_COMPATIBILITY=UNVERIFIED`를 대체하지 않는다.

### 3. 세 가지 접근 방식 비교

| 항목 | **A. OEM 전체 시스템 에뮬레이션** | **B. OEM 사용자 공간 호환성 평가** | **C. OEM 구성 요소 중심 정적 평가** |
|---|---|---|---|
| **현재 확보 근거** | CPU 실행 `ACHIEVED`, machine 등록, C457 소스 | `/lib/hw` 18종, `/fonts` 48개, `build.prop`, BOOTCLASSPATH 13 | EXP-41·42·43 전체, Phase A~G, 인벤토리 7종 |
| **재사용 가능 자산** | QEMU 11.1.3, C457 tree, `smoke.elf` | Generic API17 기준선(AM3), v11.6/v11.7 | 보고서·인벤토리·`manifest-inventory.json` |
| **미확보 자료** | TCC893x SoC 모델, boot protocol 경로, RAM 확정값 | 실행 가능한 OEM system 이미지 조합, `lib/hw` 로딩 결과 | 개별 `.so` 심볼 대조, 런타임 로그 |
| **기술적 차단 요인** | **UART/GIC/timer/clock/DRAM 컨트롤러 신규 구현**, 주소 계층 충돌 미해결 | **HAL 부재로 SurfaceFlinger 실패 가능**, `libEGL_mali` 부재 | **정적 분석의 한계** — 실행 판정 불가 |
| **예상 난이도** | **매우 높음** — 수주~수개월, 실패 가능 | **높음** — 수일~수주 | **낮음** — 시간 단위 |
| **신규 도구·다운로드** | **필요** (QEMU machine 소스 확장) | **불필요** (기존 도구) | **불필요** (기존 도구) |
| **자체 APK 목표 기여도** | **간접** — 필요조건이 아니다 | **제한적** — `NATIVE_RUNTIME_ABI_COMPATIBILITY` 단일 미지수만 해소 | **직접·최대** — 설치 정책·런처 표시·서명 경로 |
| **다음 최소 검증** | 없음 — **승인 범위 밖**(기술적 미검증, 불가 입증 아님) | **B′ = `NOT_APPROVED`** (N-5B·N-6 미승인) | N-1·N-2·N-4 **완료**, N-3 **자산 보유**(재분석 금지) |

### 4. 권장 접근 — **정적 조사·자료 확보, 두 축 병행 (3차 승인 §2·§3 반영)**

> **2026-12-11 3차 정정**: 승인 범위 제한과 기술적 불가능을 **구분**한다.
> **"신규 에뮬레이터 구현 금지"를 기술적 불가능의 근거로 사용하지 않는다.**
> **국내 Stinger 이미지는 K3 실행 연구의 필수 선행 조건이 아니다.**

**권장: `READ_ONLY_SOURCE_REVIEW` — 두 축 병행. 실행이 아니다.**

1. **A는 현재 승인 범위에서 실행할 수 없다.** 필요한 것은 **신규 SoC 모델·boot protocol·HAL 대응**이며
   **승인되지 않았다**. **이것은 기술적 불가능의 입증이 아니다** — 금지를 불가의 근거로 쓰지 않는다.
2. **C가 이미 답한 것**: `BIONIC_SYMBOL_COMPATIBILITY=STRONGLY_SUPPORTED`(99.96%),
   `NATIVE_RUNTIME_ABI_COMPATIBILITY=UNVERIFIED`, `STANDARD_INSTALLER_UI=NOT_FOUND_IN_INSPECTED_SCOPE`,
   `AUTHORIZED_APK_INSTALLATION_PATH=UNVERIFIED`.
   **정의 심볼 일치는 ABI 호환의 증명이 아니다.**
3. **N-3은 `BLOCKED`가 아니었다.** 도구(`jadx-1.5.7`·`baksmali 2.5.2`)와 K3 Smali 자산은
   **이미 보유**했고, **BC250만 조회한 범위 오류**로 미실행이었다. 다만 해당 분석은
   **EXP-02·03·05에서 이미 수행**되어 **재분석은 금지**다. **H1은 여전히 미검증**이다.
4. **B′는 제한적 네이티브 런타임 호환성 시험이다.** 확정하는 것은
   **`/lib` 5종의 런타임 계약** 하나이며, **전체 ABI 호환·OEM 정책·런처·IVI·부팅·실차 설치는
   검증하지 않는다.** **"직접 기여"라는 근거는 부족하다.**
5. **두 축은 독립·병행 가능하다**(승인 §3). **국내 Stinger 이미지는 A의 필수 선행 조건이 아니다.**
   다만 **Stinger 이미지를 확보해도 SoC·HAL·부팅 문제는 자동 해결되지 않는다** — 그 층은
   **이미지 내용과 무관**하다. **`C_STATIC_FIRST`는 임무를 완수했다** — 동일 정적 분석을 반복하지 않는다.

**A를 독립적인 연구 목표로 확대하지 않는다.** A의 하위 단계(B2-B·B3-A1)는 **이미 달성된 범위까지만**
기록으로 보존하고, 추가 machine 개발은 **자체 APK 호환성 평가에 직접 기여한다는 근거가 생길 때만** 재검토한다.

### 5. N-1~N-4 수행 결과 (2026-12-11, [EXP-53](private-research/EXP-20261211-53_OEM_EXECUTABILITY_PREFLIGHT.md) · `APPROVED_WITH_CORRECTIONS`)

| # | 작업 | 결과 | 판정 (2차 정정 반영) |
|---|---|---|---|
| **N-1** | APK `aapt dump badging` | 대표 **3종(3/93)** 모두 `sdkVersion 17`/`targetSdkVersion 17`, `Setting.apk`에 `mdpi-8inch` 43개 | **`API17_CONFIRMED`** (표본 한정, 전체 일반화 금지) |
| **N-2** | Bionic/ELF 심볼 대조 | **정의 심볼 이름 커버리지 2829/2830 = 99.96%**, 결손은 `libbinder` 1개 | **`BIONIC_SYMBOL_COMPATIBILITY=STRONGLY_SUPPORTED`** |
| **N-3** | 런처 표시 경로 | **`BLOCKED`는 BC250만 조회한 범위 오류.** 도구(`jadx-1.5.7`·`baksmali 2.5.2`)와 K3 Smali 자산은 **보유 확인** | **`N-3_ANALYSIS_ASSETS=AVAILABLE`** (미실행, 재분석 금지) |
| **N-4** | PMS 설치 정책 | **`PackageInstaller.apk` 0/93**, `INSTALL_PACKAGE` 처리자 0건 | **`STANDARD_INSTALLER_UI=NOT_FOUND_IN_INSPECTED_SCOPE`** |

**승인 §2 지정 상태값 (정정 반영)**

```
ELF_HEADER_COMPATIBILITY                = MATCH_REPORTED
DEFINED_SYMBOL_NAME_COVERAGE            = 99.96_PERCENT  (2829/2830)
BIONIC_SYMBOL_COMPATIBILITY             = STRONGLY_SUPPORTED
NATIVE_RUNTIME_ABI_COMPATIBILITY        = UNVERIFIED
BIONIC_RUNTIME_BLOCKER                  = NOT_ESTABLISHED
LIBBINDER_MISSING_SYMBOL_RUNTIME_IMPACT = UNKNOWN
STANDARD_INSTALLER_UI                   = NOT_FOUND_IN_INSPECTED_SCOPE
AUTHORIZED_APK_INSTALLATION_PATH        = UNVERIFIED
```

> **정의 심볼 집합 일치를 실제 ABI 호환성으로 일반화하지 않는다.**
> `libbinder`에 Generic 전용 심볼이 있으므로 **5종 전체를 "완전한 superset"으로 표현하지 않는다.**
> **대표 3종의 API17 확인을 93개 전체 APK로 일반화하지 않는다.**
> **`mdpi-8inch`를 표준 Android 리소스 한정자로 확정하지 않는다.**
> **`pm` 존재를 정상적인 APK 설치 경로 확보로 판단하지 않는다.**

**N-2 상세 — 신규 확정 사실**

| 라이브러리 | K3 | Generic | 공통 | K3 전용 | **Generic 전용** |
|---|---:|---:|---:|---:|---:|
| `libc.so` | 1235 | 1220 | **1220** | 15 | **0** |
| `libm.so` | 213 | 213 | **213** | 0 | **0** |
| `liblog.so` | 26 | 24 | **24** | 2 | **0** |
| `libutils.so` | 644 | 644 | **644** | 0 | **0** |
| `libbinder.so` | 729 | 729 | **728** | 1 | **1** |

- **유일 결손**: `_ZN7android6Parcel14writeByteArrayEjPKh` (`Parcel::writeByteArray(uint, uchar const*)`)
- **ABI 헤더**: ELF32 / ARM / EABI5 / `0x5000000` — **`ELF_HEADER_COMPATIBILITY=MATCH_REPORTED`**
- **K3 `libc` 전용 15개**: `tcc_memset16`, `getdents_avn`/`opendir2`/`readdir2`/`closedir2`, `SHA256_*` 5종, `swapon`/`swapoff`, `amos_fork_handler` 계열 — **전부 추가이지 대체 아님**
- **귀결**: **`BIONIC_RUNTIME_BLOCKER=NOT_ESTABLISHED`** — Bionic이 차단 요인으로 **확립되지 않았다**.
  단 **`NATIVE_RUNTIME_ABI_COMPATIBILITY=UNVERIFIED`** — 런타임 호환은 **미검증**이다.

### 6. 다음 작업 (EXP-54 결과 반영)

| # | 작업 | 목적 | Guest | 비용 | 승인 |
|---|---|---|---|---|---|
| ~~**N-7**~~ | ~~B-3 주소 계층 정적 조사~~ | — | — | — | **`CLOSED_DUPLICATE`** — EXP-54 §2 |
| ~~**N-11**~~ | ~~TCC893x TRM·데이터시트 자료 조사~~ | — | — | — | **`COMPLETED`** — EXP-54 §3 |
| ~~**N-12**~~ | ~~공개 TCC893x 트리 주소 계층 확인~~ — **읽기 전용** | — | **0회** | **0원** | **`COMPLETED`** / **`N12_REVIEW=APPROVED_WITH_REQUIRED_CORRECTIONS`** |
| **N-12R** | **LK 적재·진입 경로 ↔ ARM 압축 해제 경로 주소 불일치 확인** — **읽기 전용** | 주소 불일치 설명 | **0회** | **0원** | **`COMPLETED_WITH_LIMITATIONS`** / **`N12R_REVIEW=APPROVED_WITH_MINOR_CORRECTIONS`** — §6-b |
| **N-12S** | `0x10008000` 물리 귀속 확정 — **읽기 전용** | `ZRELADDR` 기능적 해석 | **0회** | **0원** | **`DEFERRED`** — 기술적 불가 판정 아님, 신규 증거 대기 |
| **APK-1** | 국내 동일 빌드 자료 → **APK 설치 판정 전용 최소 파일 집합** 명세화 — 문서 작업 | APK 설치 축 병목 축소 | **0회** | **0원** | **`COMPLETED_WITH_LIMITATIONS`** (REVISION #1 반영) — §6-c. Tier 1 = 5종 묶음, 12종 중 9종 기존 중복. **정정: K3에는 Tier 1 실재(BC250 원본), KR은 0건** |
| **APK-2** | Tier 1 부분집합(`build.prop` + `permissions/*.xml`) 확보·검증 절차 명세화 — 문서 작업 | **가장 효율적 다음 작업** | **0회** | **0원** | **`NOT_APPROVED`** — **사용자 승인 대기** |
| **N-9** | **국내 Stinger 동일 빌드 이미지 확보** — **별도 축(B)** | OEM 정책 계층 판정 | **0회** | **0원** | **별도 승인** |
| **N-5B** | B′ — **제한적 네이티브 런타임 호환성 시험** | `NATIVE_RUNTIME_ABI_COMPATIBILITY` **단일 미지수** | **1~2회** | **0원** | **`NOT_APPROVED`** |
| **N-6** | B′용 `system.img` 사본 생성·`/lib` 5종 교체 | N-5B 전제 | 0회 | 0원 | **`NOT_APPROVED`** |
| ~~N-8~~ | N-3 재개용 도구 확보 | — | — | — | **철회** — 이미 보유 |
| ~~N-5~~ | 구 K3 `SYST` 부팅 관측 | — | — | — | **`BLOCKED`** — 승인 범위 밖 |

> **N-7은 중복으로 종료됐다.** STG02 §18·§29가 동일 C457 소스로 주소 계층을 이미 분석했고,
> EXP-54의 추가 읽기 전용 확인도 결론을 변경하지 못했다. N-12도 **결론을 변경하지 못했다** — 아래 정정 참조.
>
> **N-11 결과:** QEMU 공식 ARM machine 목록에 TCC 없음, mainline Linux `mach-tcc8k` 부재,
> GitHub `qemu telechips` **0건**. 공개 TRM은 검색 범위 내 **부재**.
> 단, **공개 TCC893x Android SDK 트리 1건**을 발견(`EXISTS_UNVERIFIED`, 라이선스 없음).
>
> **N-12 정정(EXP-54 사실 오류 2건):** ① 부트로더는 **U-Boot이 아니라 LK(Little Kernel)**다
> (`bootable/bootloader/lk`, MIT, Travis Geiselbrecht). 저장소 설명란의 "U-boot"은 오기다.
> ② 플랫폼은 **Android 4.4.2 / API 19**다(`build/core/version_defaults.mk`). 설명란의 "4.2.2"도 오기다.
> ③ 커널은 **Linux 3.4.35**(C457 로컬 트리는 **3.1.10**)로 **다른 릴리스 트레인**이다.
>
> **A는 현재 승인 범위에서 실행할 수 없다.** 필요한 것은 **신규 SoC 모델·boot protocol·HAL 대응**이며
> **승인되지 않았다.** **이것은 기술적 불가능의 입증이 아니며, 기술적 실행 가능성은 `미검증`이다.**
>
> **N-12 주소 계층 결과 — 리뷰 정정 반영 (`APPROVED_WITH_REQUIRED_CORRECTIONS`):**
> ① LK `target/tcc893x_evm/rules.mk`는 **`BASE_ADDR=0x80000000`**, **`KERNEL_ADDR=0x80008000`**,
> **`TAGS_ADDR=0x80000100`**을 정의하고, LK `atags.c`는 DRAM base **`0x80000000`**을 ATAG_MEM으로 커널에 전달한다.
> → **`REFERENCE_LK_KERNEL_LOAD_ADDRESS=DOCUMENTED`**, **`REFERENCE_LK_ATAG_ADDRESS=DOCUMENTED`** (참조 EVM 한정).
> ② 커널 `Makefile.boot`는 **`zreladdr-y=0x10008000`**, **`params_phys-y=0x10000100`**이다.
> `CONFIG_AUTO_ZRELADDR`는 `m805_893x_defconfig`에 **부재**하고 `arch/arm/Kconfig`에 **기본값 선언이 없다**.
> 단 이는 **SDK 소스에 기재된 설정 상태**이며, **실제 제품 빌드에 적용되었다는 증거가 아니다** →
> **`CONFIG_AUTO_ZRELADDR` 제품 적용 여부 = `UNVERIFIED`**.
> ③ `zreladdr=0x10008000`과 `sram_map.h`의 `SRAM_DATA_BASE` 물리 대응값 **수치 일치는 확인된 사실**이다
> → **`ZRELADDR_SRAM_NUMERIC_OVERLAP=CONFIRMED`**.
> 그러나 **수치 일치는 두 값의 기능적 동일성을 증명하지 않는다.** 일반적인 ARM Linux에서 `ZRELADDR`는
> **압축 해제된 커널의 물리 배치 주소**를 의미한다. 이를 **SRAM 스크래치 영역으로 해석한 N-12 판정은 철회**한다.
> ④ **`KERNEL_ADDRESS_DISCREPANCY=UNRESOLVED`** — LK 설정값(`0x80008000`), 실제 이미지 적재 주소,
> 실제 커널 진입 주소, 압축 해제 목적지, 최종 커널 실행 주소는 **각각 별개 계층**이며 현재 **미확인**이다.
> **`KERNEL_DECOMPRESSION_PATH=UNVERIFIED`**. 추정으로 결론을 채우지 않는다.
> ⑤ `BOARD_KERNEL_BASE=0x80000000` + `textofs-y=0x00008000` = `0x80008000` = `PHYS_OFFSET`+`TEXT_OFFSET`은
> **참조 SDK 내부 상수 정합**일 뿐이며, C457 트리와의 상수 일치는 **공통 Telechips BSP 계통을 시사하는 증거**다.
> **동일 소스 계통의 확정 근거가 아니다.**
> ⑥ 대상 보드는 전부 **`*_evm`(Telechips M805S 참조보드)**이며 **국내 AVN 보드 구성은 부재**하다.
> 참조 SDK 확인 사실을 **국내 AVN에 일반화하지 않는다** →
> **`KR_KERNEL_ADDRESS_LAYER=UNKNOWN`** (상향 철회).
>
> **N-12R 리뷰 정정 (2026-12-11, `APPROVED_WITH_MINOR_CORRECTIONS`) — 위 ①~⑥ 중 다음 3건은 한정 해석한다.**
> **(a)** ①·②·③의 정합은 **소스 수준**이며 **실제 제품 이미지·실행 증거로 확정된 값이 아니다**
> (`REFERENCE_ACTUAL_KERNEL_LOAD_ADDRESS=UNVERIFIED`, `REFERENCE_ACTUAL_KERNEL_ENTRY_ADDRESS=UNVERIFIED`).
> boot image header **기본값 ≠ 제품 이미지 헤더 값**.
> **(b)** ③의 "수치 일치"는 유지하되, **`io.c` 1MB 매핑 범위와 `SRAM_TOTAL_SIZE` 64KB 정의를 구분**하며
> 두 값으로 **실제 SRAM 용량·부팅 시 주소 귀속을 확정하지 않는다**.
> **(c)** 대응 관계를 설명하기 위해 **DRAM alias/runtime remap이 반드시 존재한다고 단정하지 않는다**
> (`DRAM_ALIAS_OR_REMAP=UNVERIFIED`, `REFERENCE_SDK_BOOTABILITY=UNVERIFIED`).
> Telechips 전용 압축 해제 오버라이드는 **`TELECHIPS_DECOMPRESSOR_OVERRIDE=NOT_FOUND_IN_SCOPE`** 이며
> **부재가 입증된 것이 아니다**. 상세는 §6-b 및 `private-research/EXP-20261211-55_…md` §10.
>
> **B′는 제한적 네이티브 런타임 호환성 시험이다** — OEM 전체 환경 재현이 아니며,
> **전체 ABI 호환·OEM Framework·PMS 정책·Launcher·LG IVI·전체 부팅·실차 설치를 검증하지 않는다.**
>
> **A/B 두 축은 독립·병행 가능하다**(승인 §3). **N-9는 A의 필수 선행 조건이 아니며,
> N-9 확보로 SoC·HAL·부팅 문제가 해결되지도 않는다.**
> **`NEXT_STEP_TYPE = READ_ONLY_SOURCE_REVIEW`**(실행 아님).
> → **정정(2026-12-11, N-12R 리뷰 §5):** 위 값은 **당시 스냅샷**이다. 현재 값은
> **`NEXT_STEP_TYPE = APK_INSTALL_PATH_PRIORITY`**, **`RECOMMENDED_NEXT_TASK = APK-1`**(미승인)이며,
> 부트 체인 연구는 **`TCC893X_BOOT_CHAIN_RESEARCH=PAUSED`**다. §6-b·§8 참조.

### 6-b. N-12R 승인 및 APK 설치 경로 우선순위 전환 (2026-12-11, `APPROVED_WITH_MINOR_CORRECTIONS`)

**N-12R 판정:** `N12R_RESULT=COMPLETED_WITH_LIMITATIONS` / `N12R_REVIEW=APPROVED_WITH_MINOR_CORRECTIONS`.
공개 Telechips 참조 SDK의 LK 진입 경로·boot image header 처리·ARM boot protocol·ZRELADDR 사용 경로·
`AUTO_ZRELADDR` 정적 분석이 승인됐다. **주소 불일치의 `UNRESOLVED` 유지 판단도 승인**됐다.
감사 기록: `private-research/EXP-20261211-55_N12R_LK_KERNEL_ADDRESS_PATH.md` §10·§11 (Git 제외).

**필수 정정 5건 (A~E) — 요약**

| # | 정정 대상 | 정정 후 |
|---|---|---|
| **A** | ①LK 설정값·②적재 경로·③진입 경로의 **소스 수준 정합**은 확인 | **실제 제품 이미지·실행 증거가 없으므로 실제 적재·진입 주소를 확정하지 않는다.** boot image header **기본값 ≠ 제품 이미지 헤더 값**. `PA()` 변환·`force` 분기도 **소스 경로 확인 ≠ 실기기 확인** |
| **B** | ⑥ Telechips 전용 오버라이드 `NOT_FOUND (부재 확인)` | **`TELECHIPS_DECOMPRESSOR_OVERRIDE=NOT_FOUND_IN_SCOPE`** — 문자열·제한 소스 확인만으로 벤더 수정·간접 오버라이드 **부재를 입증하지 않는다** |
| **C** | `io.c` **1MB 매핑 범위** vs `SRAM_TOTAL_SIZE` **64KB 정의** | **구분한다.** 두 값만으로 **실제 물리 SRAM 용량·부팅 시 주소 귀속을 확정하지 않는다** |
| **D** | "DRAM alias 또는 runtime remap이 **반드시 존재**" | **철회.** **`DRAM_ALIAS_OR_REMAP=UNVERIFIED`**, **`REFERENCE_SDK_BOOTABILITY=UNVERIFIED`** |
| **E** | "국내 `boot.img` 헤더 1개로 **실제 적재·진입 주소를 직접 확인**" | **정정.** 헤더로는 **선언된 커널·RAMDisk·ATAGS 주소**까지만 확인 가능 |

**N-12S 및 에뮬레이션 연구 보류**

```
N12S=DEFERRED
TCC893X_BOOT_CHAIN_RESEARCH=PAUSED
NEW_QEMU_IMPLEMENTATION=NOT_APPROVED
```

**기술적 불가능으로 판정하지 않는다**(`TECHNICAL_IMPOSSIBILITY_PROVEN=NONE_FOUND` 유지).
재개 검토 조건: **신규 국내 `boot.img`·부트로더·실제 제품 빌드 설정·검증 가능한 하드웨어 명세,
또는 기존 결론을 변경할 신규 증거** 확보 시에만.

**우선순위 전환** — 최우선 축을 **APK 설치 경로 확보**로 전환한다. 부트 체인·QEMU·커널 분석은
**수단**이며 독립 목표가 아니다. 이번 점검은 **기존 문서·자료 대조에 한정**했고,
신규 다운로드·외부 조회·코드 구현·Guest 실행·신규 작업 ID는 **전부 0**이다.

| 점검 항목 | 기존 기재 상태 (변경 없음) |
|---|---|
| 국내 동일 빌드 시스템 자료 | **`INCOMPLETE`** — `SYST`/`BIMG`/`RECO` 원본 미확보 |
| OEM PM·PackageInstaller | `STANDARD_INSTALLER_UI=NOT_FOUND_IN_INSPECTED_SCOPE`, `PackageInstaller.apk` **0/93**, PMS 런타임 `UNVERIFIED` |
| 설치 권한·서명 신뢰 | `KR_SIGNATURE_TRUST_POLICY=UNKNOWN`, K3 **LGE self-signed**(AOSP testkey 불일치) |
| Gen5 Engineering Mode·설치 사례 | Engineering Mode `CONFIRMED_ON_VEHICLE` / **국내 APK 설치 성공 사례 `NOT_CONFIRMED`** |
| K3 ↔ 국내 비교 가능성 | `K3_GT_USERSPACE_STATIC_COMPARISON=PARTIAL`, 바이너리 동일성 `UNVERIFIED`(별도 빌드) |
| OEM 호환성 최소 자료 | `BIONIC_SYMBOL_COMPATIBILITY=STRONGLY_SUPPORTED`(99.96%), `OEM_RUNTIME_COMPATIBILITY=UNVERIFIED` |
| Root 없는 설치 경로 | **`NOT_CONFIRMED`** — `AM1=NOT_ACHIEVED`, `AUTHORIZED_APK_INSTALLATION_PATH=UNVERIFIED` |

> **APK 설치 축의 실질 병목은 기술 난이도가 아니라 국내 자료 확보**이며, 부트 체인 연구(`PAUSED`)와 **독립**이다.
> 미해결 8항 중 ①②③은 **기존 자료로** 일부 해소 가능(단 재분석은 별도 승인), ④~⑧은 **신규 증거 필요**.

### 6-c. APK-1 결과 — 최소 필수 자료 집합 명세 (2026-12-11, `COMPLETED_WITH_LIMITATIONS`)

**작업 성격:** 문서 작업. **신규 조회 0 · 다운로드 0 · 역분해 0 · 도구 0 · Guest 0 · 비용 0원.**
감사 기록: `private-research/APK-1_MINIMUM_EVIDENCE_SPEC.md` (Git 제외, 704줄).

**① 기존 목록 대비 중복 제거 결과 — 12종 중 9종은 이미 기존 문서에 존재**

> **⚠ REVISION #1 (2026-12-11) — 이 절의 §②③④와 다음 두 문장은 정정됐다.**
> - ~~"보유 자산 중 Tier 1 포함 0건"~~ → **로컬 Mac 기준으로만 성립**. K3 GT에는 실재(BC250).
> - ~~"Tier 1 5종 분리 불가 → 부분 확보 사실상 불가능"~~ → **`services.odex` deodex 전제에 한정**. 개별 파일 확보·정적 분석은 `VALID`.
> - ~~"`upgrade.lgk`는 Tier 1 미포함"~~ → 외부 `ACQUIRED` / 내부 페이로드 `UNVERIFIED` / 인벤토리 `NOT_FOUND` / LGK 내부 `UNKNOWN`.
> - **국내(KR)는 전 항목 `NOT_ACQUIRED` 유지**, **K3·US·EU와 분리**해 판정한다.
> 상세: `private-research/APK-1_MINIMUM_EVIDENCE_SPEC.md` §1.2 · §3.4 · §5.1 · §7.1

| 구분 | 결과 |
|---|---|
| 이미 존재 | `services.jar`+ODEX, `framework.jar`+ODEX, Engineering Mode, Settings, PackageInstaller, `packages.xml`, `build.prop`, Launcher, init 설정, Framework 의존성 → `STG01_CROSS` §3 · `EXP-20261206-03` §최소자료 · `EXP-20261206-04` §K3 우선순위 |
| 신규 기여 | `/system/etc/permissions/` **독립 항목화**, `installd` **요청 목록 편입**, `adbd` **Tier 3 편입** |
| 신규 목록 남발 금지 | 준수 — **새 목록을 만들지 않고** 8항목 판정 기준·Tier·매핑만 부여 |

**② 확보 자산 실태 — 정정: K3 Tier 1 실재 / KR 0건 (REVISION #1)**

> **정정 (2026-12-11):** 아래 표의 "보유 자산 중 Tier 1 포함 0건"은 **로컬 Mac 기준**으로만 성립한다.
> **K3 GT `SYST_stock.img`(676,331,520 B)와 `selected/framework/` 81항목이 BC250에 실재**하며
> Tier 1 5종의 **SHA-256까지 기록**돼 있다. 로컬에서는 **102항목·1,807,711,635 B가 제거**됐다.
> 국내(KR)는 여전히 **전 항목 `NOT_ACQUIRED`**다. 상세: `APK-1_MINIMUM_EVIDENCE_SPEC.md` §1.2·§5.1

| 자산 | 실체 | 등급 |
|---|---|---|
| `analysis/lgk-work/upgrade.lgk` | 1,741,294,433 B, SHA-256 `7ebbbec9…b76b1` **기록값 일치** | **KR 실물**, 형식 `UNKNOWN` |
| `manifest/*_inventory.json` ×3 | **SD 업데이트 패키지** 인벤토리(`.sgt/.mpdz/.scr/.bin` 등). `services.jar/odex`·`framework.jar/odex`·`build.prop`·`packages.xml`·`permissions/`·`installd`·`init.rc`·Launcher·PackageInstaller **전부 0건** | **비시스템** |
| `firmware/` | **실물 파일 0개** (`find firmware -type f` = 0) — Tucson `update/system` **빈 디렉터리** | **부재** |
| `EXP-20261206-11` services/framework 표본 | **Generic API17**(ODEX `99c52075…`, 884 smali) | **표본·OEM 아님** |
| `stg03-08-inputs/HKMC_Navi_GEN5_MOBIS_ExSL.apk` | 939,572 B **미국형** | **US 비교전용** |
| KR 로그 tar 102.7 MB + kernel log | 국내 실차 로그 | **KR 실물(로그)** |

→ **시스템 파티션 계열 12종 전부 `NOT_ACQUIRED`.** 국내뿐 아니라 **K3·US·EU 어떤 빌드로도 확보돼 있지 않다.**

**③ 최소 필수 집합 (Tier 1 = 5종 묶음 1건, 상호 분리 불가)**

| Tier | 구성 | 판정 기여 |
|---|---|---|
| **1** | `build.prop` + `/system/etc/permissions/*.xml` + `services.jar`+`.odex` + `framework.jar`+`.odex` + `core/ext.jar`+`.odex` | **판정의 70%**. `core/ext` 없으면 `services` ODEX **deodex 불가**(`EXP-20261206-11` 실측: `core-junit.odex` 누락 시 실패) |
| **2** | `packages.xml`, PackageInstaller, Launcher, Settings, `installd`+`init.rc`, Engineering Mode | 판정 확장. **Tier 1 없이는 무의미** |
| **3** | `adbd`, `init.tcc893x.rc` | **APK 설치 필수 경로 아님**(`ROOT_REQUIREMENT=OPTIONAL`) |

**자료 유형 구분:** 시스템 이미지(최선) / userdata(`packages.xml`, 부팅 후 스냅샷) / boot image(**APK 판정 불필요** — N-12R 영역) / 업데이트 패키지(`upgrade.lgk`, **시스템 파티션 미포함**).

**④ 파일로 닫히지 않는 항목 (승인 §5·§6 명시 요구)**

| 항목 | 닫힘 여부 | 이유 |
|---|---|---|
| ① 등록·권한 상태 | 부분 | `packages.xml`은 **시점 스냅샷** |
| ② 서명 신뢰 정책 | 부분 | 코드는 **분기 존재**만. **실제 통과 인증서**는 런타임 |
| ③ 설치 요청 수신자 | 대부분 | **미발견 ≠ 부재**(승인 §2) |
| ④ 런처 표시 | 대부분 | 정책 코드 ≠ **실제 표시 결과** |
| ⑤ ADB 정책 | 부분 | 물리 포트 활성·인증 통과는 **Level 2/3** |
| ⑥ 권한 검사 구현 | 대부분 | ODEX **deodex 성공 전제** |
| **⑦ 앱 실행 진입점** | **거의 불가** | **`am start` 실제 실행 성공은 실행 검증 전용** |
| **⑧ `libbinder` 런타임 영향** | **불가** | **IPC 트랜잭션 정합은 정적 분석으로 확정 불가** |

> **"시스템 이미지 하나로 모든 문제가 해결된다"고 단정하지 않는다**(승인 §6). ⑦·⑧은 **자료가 아니라 실행 검증 계층**이며,
> `NEW_QEMU_IMPLEMENTATION=NOT_APPROVED` 상태에서 **평가 보류가 정당**하다.

**⑤ 가장 효율적인 다음 작업 1건 (제안 — 미승인)**

> **`APK-2`** — Tier 1 **부분집합**(`build.prop` + `/system/etc/permissions/*.xml`) 확보·검증 절차 명세화.
> 근거: **수 KB·개인정보 위험 최소**로 가장 먼저 실현 가능하며, 판정 **②·⑤·⑧의 선언 계층**을 즉시 연다.
> 기존 `STG01_CROSS` §5 문의 초안을 **"이 2종만"** 으로 좁혀 재사용. **외부 발송은 별도 승인.**

**APK-1 상태 키**

```
APK-1=COMPLETED_WITH_LIMITATIONS
APK-1_SCOPE=DOCUMENTS_ONLY / READ_ONLY_VERIFICATION
APK_1_MINIMUM_SET_DEFINED=YES
APK_1_UNRESOLVED_ITEM_TO_FILE_MAPPING=YES
APK_1_ITEMS_NOT_CLOSABLE_BY_FILES=⑦⑧ (EXEC_VERIFICATION_ONLY)
APK_1_DUPLICATE_REMOVAL=9/12 PRE_EXISTING
APK_1_OWNED_ASSET_CONTAINS_TIER1=NO
APK_1_OWNED_ASSET_SCOPE_CORRECTION=SD_PACKAGE_NOT_SYSTEM_PARTITION
APK-2=NOT_APPROVED (AWAITING_USER)
KR_SYSTEM_ARTIFACT_ACQUISITION=INCOMPLETE
```


### 6-d. K3 OEM PackageManagerService 비교 (2026-12-11)

연구 질문: **"LGE Gen5 OEM `PackageManagerService`가 일반 Android API17 대비 APK 설치 정책을 변경했는가?"**
기존 자산 재사용(`EXP-20261207-01` Phase D, `EXP-20261206-11` Generic 기준선). **신규 작업 ID 0건**, 신규 도구 0건, 다운로드 0건, Guest 0회.

| 항목 | 결과 |
|---|---|
| BC250 접근 | **`RESTORED`** — 기존 키·포트로 읽기 전용 접속 |
| **Phase A 실물 검증** | `SYST_stock.img` **676,331,520 B** SHA-256 `a3af1865…f4c0c8` **기록 일치**; `selected/framework/` **71항목**, `selected/app/` **10항목** |
| **Phase A 해시 대조** | Tier 1 8종 **전부 일치** — `services.odex` 2,838,296 B `5e0adc11…cc42b2`, `services.jar` 313 B, `framework.odex` 11,150,560 B, `framework.jar` 16,492 B, `core.jar` 3,126 B, `core.odex` 3,475,832 B, `ext.jar` 807,603 B, `ext.odex` 1,641,232 B |
| **비교 기준선** | Generic API17 AOSP deodex PMS **257 메서드** (39,940행) — `analysis/EXP-20261206-11/deodex-services/` |
| **K3 PMS 규모** | **264 메서드**, smali 41,166행 / jadx 7,986행 |
| **메서드 집합 diff** | **K3 = Generic + 7, 제거 0** (`LC_ALL=C comm` 실측) |
| **추가 7종** | `applyAdoptPermissionLI`, `applyPermissionLI`, `restoreSysPermissionsLI`, `updatePermissionsWithSdkVersionLP`, `reloadPackageInfo`, `restorePackagesInfo`, `onFBResume` |
| **설치·스캔 경로 본문 대조** | `installPackageWithVerificationAndEncryption`(50) · `installPackageLI`(302) · `verifySignaturesLP`(73) · `compareSignatures`(50) · `scanDirLI`(61) · `scanPackageLI(File)`(428) · `grantPermissionsLPw`(552) — **7종 전부 `IDENTICAL`** |
| **설치 권한 검사** | 양쪽 동일 `enforceCallingOrSelfPermission("android.permission.INSTALL_PACKAGES")` + `Binder.getCallingUid()` |
| **OEM 허용목록·전용 인증서** | **양쪽 모두 0건** (`allowList`·`whiteList`·`mTrusted`·`trustedSig`·`lgeSign`·`carrierId`·`mOem`·`SIGNATURE_OR_SYSTEM`) |
| **`com/android/server/pm/` 내 `com/lge` 참조** | **0건** |
| **LGE 코드 실제 위치** | `server/am`·`location`·`usb` + `com.lge.ivi.*` **22 클래스** — **패키지 관리 경로 밖** |
| **`onFBResume` 호출자** | `com.android.server.FastbootManager` (**LGE 전용 QuickBoot**, `com.lge.ivi.action.*`·`fbhelper` 소켓, Generic **부재**). `onFBResume` → `systemReady()` → `restorePackagesInfo()`/`reloadPackageInfo()` 체인 |

**판정**

```
K3_OEM_PMS_COMPARISON=COMPLETED_WITH_LIMITATIONS
K3_OEM_PMS_REVIEW=APPROVED_WITH_MINOR_CORRECTIONS
K3_PMS_SELECTED_METHODS_IDENTICAL=7_OF_7
COMPARISON_BASELINE=GENERIC_API17
K3_PMS_FULL_IMPLEMENTATION_IDENTITY=NOT_ESTABLISHED
OEM_INSTALL_POLICY_MODIFICATION=NOT_FOUND_IN_SCOPE
OEM_ALLOWLIST_OR_CERT_POLICY=NOT_FOUND_IN_SCOPE
OEM_POST_INSTALL_PERMISSION_IMPACT=UNVERIFIED
OEM_QUICKBOOT_APP_PERSISTENCE_IMPACT=UNVERIFIED
K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED
SELF_SIGNED_APK_INSTALLABILITY=NOT_DETERMINED
```

**표현 정밀화 (REVISION #1, 사용자 리뷰 §2)**

| 항목 | 유지해야 할 구분 |
|---|---|
| 비교 기준의 성질 | **`COMPARISON_BASELINE=GENERIC_API17`** — 비교 대상은 **Generic API17 **Smali**이며 **공식 AOSP 원본 소스 직접 비교가 아니다**. 두 계층의 일치는 AOSP 일치를 뜻하지 않는다 |
| 동일성 범위 | **`K3_PMS_SELECTED_METHODS_IDENTICAL=7_OF_7`** — **선택한 7개 메서드 한정**. **`K3_PMS_FULL_IMPLEMENTATION_IDENTITY=NOT_ESTABLISHED`** (264 메서드 전체·클래스 구조·필드·상수 동일성 미확립) |
| 텍스트 vs 바이너리 | Smali는 **디컴파일 텍스트**다. **Smali 텍스트 동일 ≠ 원본 DEX/ODEX 바이너리 동일**. 바이너리 동일성은 **미측정** |
| 권한·지속성 영향 | **`OEM_POST_INSTALL_PERMISSION_IMPACT=UNVERIFIED`**, **`OEM_QUICKBOOT_APP_PERSISTENCE_IMPACT=UNVERIFIED`** — 7개 추가 메서드가 설치 후 권한 유지·재부팅 후 앱 지속성에 미치는 영향은 **미검증** |

> **인벤토리 카운트 정정**: `selected/framework/` **71항목**이 정확하다. 이전 81 표기는 `selected-sha256.txt` 총계(71 framework + 10 app) 오기였다.
> `inventory-framework.txt` 72행 = 실제 파일 71 + 빈 줄 1, 이름 집합 **차집합 0**. 별도 연구 없이 기존 인벤토리로만 확인했다.

> **일반화 금지 2건**: ① **K3는 `BD.KOR`**, 국내는 **`CK_20MY`** — K3 결과는 **비교 계층 증거**이며 국내 설치 정책 확정이 아니다.
> ② **OEM 제한 미발견 ≠ 설치 가능** — 요청자 UID·권한 부여 실태, `PackageParser`/`CertInstaller`, 런타임 정책은 **미검증**이다.
> 추가 7종은 **설치 승인 로직이 아니라** 권한 재부여(`apply*PermissionLI`·`restoreSysPermissionsLI`·`updatePermissionsWithSdkVersionLP`)와
> **QuickBoot 패키지 상태 복원**(`onFBResume`·`reloadPackageInfo`·`restorePackagesInfo`)이다.
> `server/pm` 밖에 LGE 코드가 있다는 사실은 **패키지 관리 경로 미개입의 근거이지 OEM 무개입의 증명이 아니다.**
> **주의**: `FastbootManager`는 `com.lge` 패키지가 **아니라** AOSP 네임스페이스(`com.android.server`)에 LGE가 **삽입한** 클래스다
> (`com.lge.ivi.action.*` 상수·`fbhelper` 소켓 사용, Generic **부재**). 따라서 "`com/lge` 참조 0건"만으로
> OEM 미개입을 단정하지 않는다 — **클래스 단위 삽입**은 별도 계층이다. 이번 비교에서 확인된 삽입은
> **PMS 7개 메서드 + FastbootManager 클래스**이며, **설치 승인 판정 로직은 불변이었다.**

### 6-e. K3 OEM 정상 APK 설치 진입점 조사 (2026-12-11)

연구 질문: **K3 OEM 시스템 앱에 제조사가 제공한 정상적인 APK 설치 진입점 또는 설치 요청 기능이 존재하는가.**
`PackageManagerService` 자체는 재분석하지 않았다. 기존 Phase D·보완·B-4 자산만 재사용. **신규 작업 ID 0건, 신규 도구 0건, 다운로드 0건, Guest 0회.**

**재활용 범위** — `phase-d-supplement-20261207/manifests/*.xml` 93종, `phase-d-20261207/{Setting-smali(862), Launcher-smali(461), Launcher2-smali, Engineermode-manifest(리소스 162 XML), jadx-Setting-*, jadx-Launcher-*}`. **Engineermode는 당시 ODEX·DEX·Smali 미분석**(Manifest·리소스만 사용)이라 코드 수준 판정은 불가했다. ※ 2026-12-14 정정: ODEX **파일 자체는 BC250에 실재**(`selected/app/Engineermode.odex` `03e804e2…`)하나 **deodex·분석은 미수행**이다 — 아래 §6-e 보정 참조.

| 대상 | Manifest | 코드 자산 | 설치 관련 판정 |
|---|---|---|---|
| **Engineermode** `com.lge.ivi.engineermode` v2.8.5, `sharedUserId=android.uid.system` | `INSTALL_PACKAGES` **미선언**, 권한 11종(전부 진단·저장소·BT·프레임버퍼 계열) | **ODEX/Smali 미복원** | **`NOT_FOUND_IN_SCOPE`** |
| **Setting** `com.lge.ivi.setting` v1.02.61, `sharedUserId=android.uid.system` | `INSTALL_PACKAGES`·`DELETE_PACKAGES` **0건** | Smali **862파일** 전량 | **`NOT_FOUND_IN_SCOPE`** — `PackageInstaller`·`installPackage`·`ACTION_INSTALL_PACKAGE`·`package-archive`·`uninstall` **각 0건**. `ApplicationInfo` 1건은 `android/support/v4/app/ShareCompat$IntentReader`(서드파티 라이브러리) |
| **DefaultContainerService** `com.android.defcontainer`, `coreApp=true` | `ASEC_*`·`ACCESS_CACHE_FILESYSTEM` 등 9종, `INSTALL_PACKAGES` 없음 | — | **AOSP 표준 컨테이너 서비스**. `copyApk` 백엔드이며 UI 진입점 아님 |
| **Launcher** `com.lge.ivi.launcher` (`enabled` 기본, `debuggable=false`) | 활성 | Smali 461파일 | **일반 앱 열거 API 0건** — `getInstalledApplications`·`getInstalledPackages` **0**, `queryIntentActivities` 1건은 `CheckIntent.isIntentAvailable()`의 **Intent 존재 확인**일 뿐 앱 목록 아님 |
| **Launcher2** `com.android.launcher` | `android:enabled="false"` | Smali | AOSP 계열 `queryIntentActivities` 4건 있으나 **비활성** |

**Engineermode 리소스에서 확인된 것 (설치 기능 아님)**

`TestAppsActivity`·`AllPackageList`·`AllPackageVersionList`·`AppResourceActivity` Activity가 **선언**돼 있으나
`android:exported` 명시 **2건뿐**(둘 다 receiver/provider 측), 이들 Activity는 **exported 미선언** → 기본 **비공개**.
리소스 문자열에 `apk`·`package`·`install`·`uninstall` **0건**. 대신 `Upgrade` 계열 문자열이 존재하나 실체는:

| 문자열 | 실측 의미 |
|---|---|
| `dialog_system_message1` | **"Insert the update memory and press the [OK] button to start the update."** |
| `upgrade_cartype_check` / `hw_not_matched` / `cartype_not_matched` | **펌웨어 이미지** Car Type·HW 버전 검사 |
| `upgrade_upgrade_enable` / `upgrade_downgrade_enable` / `upgrade_usbupgrade_enable` | 펌웨어 Upgrade/Downgrade/USB Upgrade 토글 |

→ **Engineermode의 Upgrade는 펌웨어 이미지(시스템 소프트웨어) 업그레이드이며 APK 패키지 설치가 아니다.** `MAIN` 액션만 선언.

**판정**

```
K3_OEM_INSTALL_ENTRY_RESEARCH       = COMPLETED_WITH_LIMITATIONS
K3_OEM_INSTALL_ENTRY_REVIEW         = APPROVED_WITH_MINOR_CORRECTIONS
K3_OEM_INSTALL_ENTRY                = NOT_FOUND_IN_SCOPE
K3_ENGINEERMODE_MANIFEST_REVIEW     = COMPLETED
K3_ENGINEERMODE_RESOURCE_REVIEW     = COMPLETED
K3_ENGINEERMODE_CODE_REVIEW         = NOT_COMPLETED
K3_ENGINEERMODE_INTERNAL_INSTALL_FUNCTION = UNVERIFIED
K3_OEM_ACTUAL_INSTALL_PERMISSION    = UNVERIFIED
K3_THIRD_PARTY_HOME_EXPOSURE        = NOT_FOUND_IN_SCOPE
K3_ALLMENUS_INTERNAL_APP_POLICY     = UNVERIFIED
INSTALL_PERMISSION_DECLARED_IN_OEM_APPS = NONE
SETTING_APK_INSTALL_FUNCTION        = NOT_FOUND_IN_SCOPE
DEFAULT_CONTAINER_SERVICE_ROLE      = AOSP_COPY_BACKEND_NO_UI
LAUNCHER_APP_ENUMERATION            = NONE_FOUND
LAUNCHER2_USE_STATE                 = ENABLED_FALSE
LAUNCHER_VISIBLE_TARGETS            = 3_HARDCODED_LGE_PACKAGES
USER_ACCESSIBLE_INSTALL_PATH        = NOT_FOUND_IN_SCOPE
FUNCTION_REACHABILITY               = NOT_ESTABLISHED
ACTUAL_INSTALL_SUCCESS              = NOT_DETERMINED
K3_TO_DOMESTIC_APPLICABILITY        = UNVERIFIED
SELF_SIGNED_APK_INSTALLABILITY      = NOT_DETERMINED
VEHICLE_APP_INSTALLATION            = NO_GO
```

> **표현 정밀화 (사용자 리뷰 §2, 2026-12-12 적용)**
> ① **`K3_ENGINEERMODE_CODE_REVIEW=NOT_COMPLETED`** — Engineermode의 ODEX·DEX·Smali 분석은 **수행되지 않았다**(2026-12-14 기준 ODEX 파일은 BC250에 **실재**, deodex만 미수행).
> Manifest·리소스 문자열 미발견을 **내부 설치 기능 부재로 확대하지 않는다** → `K3_ENGINEERMODE_INTERNAL_INSTALL_FUNCTION=UNVERIFIED`.
> ② **`android:exported` 미선언은 부재 판정 근거가 아니다.** 미선언은 **Intent Filter 존재 시 기본값이 true**(API17 미만 타깃)일 수 있으므로,
> 실제 판정은 **Action·Category·targetSdkVersion 조합**으로 해야 한다. 본 조사는 **선언 문자열 확인까지만** 수행했다.
> ③ **`INSTALL_PACKAGES` 미선언 ≠ 실제 설치 권한 부재.** `sharedUserId="android.uid.system"` + **시스템 UID 검사**
> (`checkUidPermission`/`Binder.getCallingUid()` 특례)와 **실제 부여 상태(`packages.xml`)** 는 **미확인**이다 → `K3_OEM_ACTUAL_INSTALL_PERMISSION=UNVERIFIED`.
> ④ **Launcher의 고정 3개 패키지 호출은 AllMenus 내부 앱 관리 구조와 별개다.** `com.lge.ivi.allmenus` 내부의 앱 목록 DB·정책은 **미분석**(`K3_ALLMENUS_INTERNAL_APP_POLICY=UNVERIFIED`).
> ⑤ **국내 APK 리소스 문자열 대조는 설치 UI 후보 탐색에만 쓸 수 있다.** 실제 설치 기능·접근 가능성의 **확정 증거가 아니다**.

> **재분석 금지 항목**: Engineermode ODEX 부재는 **자료 결손**이지 기능 부재의 증거가 아니다. 확보 시 `K3_ENGINEERMODE_CODE_REVIEW`를 재판정한다.
>
> **[2026-12-14 EXT-EVAL-2 / BC250 존재 확인 정정]** 위 "ODEX 부재" 서술은 **부정확**하다.
> BC250 `k3-images-20261206/selected/app/`에 **`Engineermode.apk`(`b9789b53…`)와 `Engineermode.odex`(`03e804e2…`)가 실재**하며
> `selected-sha256.txt`에 해시가 기록되어 있다(총 81행 = framework 71 + app 10). 즉 상태는 **"파일 부재"가 아니라 "미분석"**이다.
> `ENGINEERMODE_CODE_ASSET=ODEX_FILE_PRESENT_UNANALYZED`로 정정하고, `K3_ENGINEERMODE_CODE_REVIEW=NOT_COMPLETED`(분석 미수행)는 **유지**한다.
> ODEX는 **deodex 선행(bootclasspath 짝) 필요**하므로 "파일 존재 ≠ 코드 판정 가능"(APK-1 §7.1).

**Launcher 앱 노출 정책 신규 사실** — LGE Launcher는 앱 목록을 **고정 3개 패키지**로만 호출한다
(`com.lge.ivi.infomation`, `com.lge.ivi.allmenus`, `com.lge.ivi.mymenu`; `MainActivity` 내 `getLaunchIntentForPackage` **7회**).
`getInstalledApplications`·`getInstalledPackages` **0건**. 따라서 **일반 3rd-party 앱이 LGE HOME에 노출되는 경로는 확인되지 않았다**
(`THIRD_PARTY_APP_LAUNCHER_EXPOSURE=NOT_FOUND_IN_SCOPE`) — 단, 실제 홈 화면 렌더링·AllMenus 내부 DB 경로는 **미검증**.

**국내 Stinger 적용성** — K3는 `BD.KOR`, 국내는 `CK_20MY`. 국내는 **Engineering Mode 진입 성공**이 과거 관측됐으나
**ADB·Factory Mode 미노출** 기록이 있다. 국내 동일 빌드 APK·ODEX가 없어 **동일 기능 존재를 확정하지 않는다**(`K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED`).
필요 자료: 국내 `Engineermode.apk`/`.odex`, 국내 `Setting.apk`/`.odex`, 국내 `packages.xml`(실제 권한 부여 확인).

**가장 효율적인 다음 연구 1건** — **국내 `CK_20MY`의 `Setting.apk` + `Engineermode.apk` Manifest·리소스 문자열 대조**(PC 정적, 0원, Guest 0회).
K3의 `setting`/`engineermode` 리소스 문자열 집합이 이미 확보돼 있으므로, 국내 동일 앱의 리소스만 확보되면 **문자열 수준 대조로 설치 UI 존재 여부를 즉시 판정**할 수 있다. 국내 앱 확보는 **별도 승인** 필요.

### 6-f. Track B 재개 타당성 — Generic Kernel + K3 OEM 사용자 공간 (2026-12-12)

연구 질문: **기존 보유 자산만으로 K3 OEM Android 사용자 공간을 PC 격리 환경에서 기동할 수 있는가.**
**읽기 전용 정적 검토만 수행. 신규 Guest 실행 0회, OEM 바이너리 실행 0회, 이미지·Kernel·QEMU 수정 0회, 다운로드 0건, 비용 0원.**

#### 6-f.1 부팅 자산 실물 확인 (기록 vs 실물 구분)

| 자산 | 기록 | **실물 실측 (2026-12-12)** | 경로 |
|---|---|---|---|
| `SYST_stock.img` | 676,331,520 B | **확인** — ext4 `rev 1.0`, `a3af1865…f4c0c8` (기존 검증 재활용) | `research/k3-images-20261206/` |
| `BIMG_stock.img` | 12,724,224 B | **확인** — Android bootimg | `transfer_20261206/K3_Gen5_Binaries/stock_raw/` |
| `RECO_stock.img` | 13,279,232 B | **확인** — Android bootimg | 동일 |
| `BOOT_stock.img` | 154,584 B | **확인** — `data`, ARM branch `0xea000027`, `Ver:LB__`/`V7 893X` = **LK 부트로더** | 동일 |
| `SNAP_stock.img` / `SSNP_stock.img` | 116,174,848 / 116,375,552 B | **확인** | 동일 |
| `SNAP_stock_120MiB.img` | 125,829,120 B | **확인** | 동일 |
| C457 Kernel | — | **`build/c457-b1-intree/arch/arm/boot/zImage` 3,578,476 B** (TCC893X, `CONFIG_ARCH_TCC893X=y`) | `stinger-native-analysis/build/` |
| QEMU 11.1.3 TCC | 빌드 완료 | **`qemu-system-arm` 92,365,256 B** (`sandbox/qemu-b2-allowlist-…/qemu-11.1.3-tcc893x-research`), stock 92,325,192 B | `sandbox/`·`analysis/` |
| Generic API17 | — | **`system.img` 576,716,800 / `ramdisk.img` 184,266 / `kernel-qemu` 2,407,928 / `kernel-ranchu` 2,832,936 B** | `tools/system-images/android-17/…/armeabi-v7a/` |
| Hello APK / avn-shell | — | `hello-clean.apk` `a275a90d…`, `AVN_SHELL_SUCCESS_BASELINE.md` `aa815485…` | `analysis/` |
#### 6-f.2 신규 핵심 사실 — 방법 B의 전제가 실측으로 바뀌었다

**(a) BIMG 내부 커널 = OEM 커널 실물 (신규)**

| 항목 | 실측값 |
|---|---|
| 형식 | Android bootimg (`ANDROID!`), page 2048, `second=0` |
| `kernel_size` / `kernel_addr` | **8,508,844 B** / **`0x80008000`** |
| `ramdisk_size` / `ramdisk_addr` | **4,211,291 B** / **`0x81000000`** |
| `tags_addr` | **`0x80000100`** |
| 커널 유형 | **무압축 ARM `Image`** — zImage magic(`18 28 6f 01`) **0건**. offset 56 = `04 80 a0 e1` |
| 배너 | `Linux version 3.1.10-tcc (kim.eungyeong@LGEAVCAVN04V) (gcc version 4.6.x-google 20120106) #1 SMP PREEMPT Tue Jan 14 11:01:57 KST 2025` |

→ **`kernel_addr`·`tags_addr`가 LK `KERNEL_ADDR=0x80008000` / `TAGS_ADDR=0x80000100`와 일치**한다(N-12R 기록과 정합).

**(b) OEM 커널은 QEMU 가상 하드웨어를 전혀 갖지 않는다 (신규, 결정적)**

전체 8.5 MB 커널 문자열 스캔: `goldfish` **0**, `virtio` **0**, `vexpress` **0**, `smc91x` **0**. IKCONFIG **미내장**.

> **함의**: 방법 B에서 **OEM 커널을 쓰는 경로는 QEMU에서 기동 불가**다.
> 반대로 **Generic `kernel-qemu`를 쓰면 TCC893x 드라이버가 없어 `/lib/hw` 18종·eMMC·UART가 동작하지 않는다.**
> **이것이 방법 B의 핵심 상충(trade-off)이며, 자료만으로는 해소되지 않는다.**

**(c) OEM ramdisk fork — 진입점은 있어도 종착점이 없다 (신규)**

| 파일 | 상태 |
|---|---|
| `init.goldfish.rc` | **존재** — `qemud`·`goldfish-logcat`·`goldfish-setup` start, `qemu=1` 계열 |
| `ueventd.goldfish.rc` | **존재** |
| `init.tcc893x.rc` | **존재** — `import init.${ro.hardware}.${ro.bootmode}.rc` → `emmc/nand` 분기 |
| `init.tcc893x.emmc.rc` | `symlink /dev/block/platform/tcc-sdhc0.0 → /dev/block/platform/bdm` |
| `fstab.tcc893x` | `/dev/block/platform/bdm/by-num/p2`→`/system`(ro), `p3`→`/data`(encryptable), `p5`→`/cache` |
| `sbin/` | `adbd`, `ueventd`, `watchdogd`, `exchg_modem.sh`, `tmodem.sh`, `tsdcard.sh`, `sdpwr_ctrl.sh` |

> **goldfish 분기는 존재하나, `ro.hardware=tcc893x`가 실제로 선택된다.**
> `tcc-sdhc0.0` → `bdm` 심볼릭 링크는 **TCC 전용 block device 드라이버**를 요구하므로,
> goldfish 머신에서는 `/system` 마운트가 **성립하지 않는다**. → **L1 후반부에서 정지 예상**.

**(d) 빌드 성격 — 순정이지만 개발 지향 (신규)**

| 항목 | 값 |
|---|---|
| `ro.build.type` / `ro.build.version.sdk` | **`user`** / **17** (Android 4.2.2) |
| `ro.board.platform` / `ro.product.device` | **`tcc893x`** / `koecn` |
| `ro.build.fingerprint` | `LGE/koecn/koecn:4.2.2/JDQ39/user.kim.eungyeong.20250114.112917:user/release-keys` |
| **ramdisk `default.prop`** | **`ro.debuggable=1`**, `ro.secure=1`, `persist.sys.usb.config=mtp,adb` |
| SYST `build.prop` | `ro.sf.lcd_density=160`, `persist.sys.usb.config=iap2,ncm` |
| BOOTCLASSPATH | **13 JAR** — `com.lge.ivi.jar`·`framework2.jar` 포함 |

> **주의**: `default.prop`의 `ro.debuggable=1`은 **ramdisk 기본값**이며, SYST `build.prop`의 `ro.build.type=user`가
> 실제 `ro.debuggable`을 **덮어쓸 수 있다**. 실제 유효값은 **런타임 `getprop`으로만 확정**된다 → **`UNVERIFIED`**.
> `persist.sys.usb.config`도 ramdisk(`mtp,adb`) vs SYST(`iap2,ncm`)로 **불일치** → 어느 쪽이 유효한지 **미검증**.
>
> **[2026-12-14 EXT-EVAL-2 정정]** 위 "USB config 불일치"는 **K3 자산 내부 비교(ramdisk ↔ SYST)** 이며
> **국내 실차 로그와의 비교가 아니다.** 국내 로그는 `sys.usb.config` 6회·`persist.sys.usb.config` 3회 **전부 `iap2,ncm`** 이고
> **국내 ramdisk는 미확보**이므로 → `KR_USB_CONFIG_DISCREPANCY=NOT_ESTABLISHED`.
> 빌드 타입도 계층을 분리한다: `KR_RECOVERY_BUILD_TYPE=USER`(속성 덤프 실측) ≠ `KR_NORMAL_BOOT_BUILD_TYPE=UNVERIFIED`.
> 위 표의 `ro.build.type=user`는 **K3 SYST `build.prop` 파일 근거**이며 국내 정상 부팅 값의 증거가 아니다.

#### 6-f.3 방법 A/B/C 비교

| 항목 | **A. TCC893x 전체 HW 에뮬레이션** | **B. Generic Kernel + K3 사용자 공간** | **C. 제한적 네이티브 런타임 시험** |
|---|---|---|---|
| 요구 구현 | UART·GIC·timer·clock·DRAM·L2·Mali 신규 모델 | kernel 재사용 + **block device 심(shim)** | `/lib` 5종 교체만 |
| 확보 자산 | QEMU TCC 빌드, C457 소스, `smoke.elf` | **위 전부 실물 확인** | Generic AM3 + K3 `/lib` |
| 기술적 차단 | **신규 device model 다수**(콘솔 이전 clock에서 정지 가능) | **OEM 커널 부재 HW ↔ Generic 커널 부재 TCC 드라이버 상충** | `libbinder` 정의 심볼 1개 결손 |
| 실행 도달 기록 | CPU 실행 `ACHIEVED`, **boot protocol `NOT_ACHIEVED`** | **0회** (미시도) | **0회** |
| 승인 상태 | **미승인**(SoC 모델) | **미승인** | **N-5B·N-6 `NOT_APPROVED`** |
#### 6-f.4 L0~L6 도달 가능성 (정적 평가)

| 단계 | 내용 | 평가 | 근거 |
|---|---|---|---|
| **L0** | 자산·환경 확인 | **`ACHIEVED`** | 본 절 실측 |
| **L1** | Kernel 기동 + OEM 시스템 마운트 | **`ACHIEVED`** | **§6-f.6 실측**: Generic `kernel-qemu` 기동 + **K3 SYST가 `/system`(mtdblock0) 마운트** + `/system/bin/sh` 실행 + **OEM `/data` 쓰기 가능** + adb가 `koecn`으로 응답 |
| **L2** | init·필수 서비스 | **`LOW`** | init은 기동했으나 **zygote/`app_process`/`dalvikvm` 로그 전무** — `BOOTCLASSPATH` 10 vs 37 JAR, OEM `app_process`가 Generic `--zygote` 계약과 불일치(추론) |
| **L3** | Zygote·system_server·PMS | **`VERY_LOW`** | **L2 미도달**. `com.lge.ivi.jar`·37 JAR은 **SYST에 실물 존재**하나 프로세스 기동 미검증 |
| **L4~L6** | APK 설치·Launcher·공존 | **`NOT_ASSESSABLE`** | L3 미도달 |

> **방법 B 판정: `CONDITIONALLY_WORTH_ONE_MINIMAL_ATTEMPT` → 1회 시험 완료.**
> **L1은 `ACHIEVED`** — 사전 예상(`/system` 마운트에서 정지)은 **B1 방식에서는 발생하지 않았다**(Generic ramdisk의 `fstab.goldfish`가 `mtdblock0`을 그대로 사용).
> **L2에서 정지** — 실패 지점이 `/system` 마운트가 아니라 **ramdisk↔system 런타임 계약(BOOTCLASSPATH·zygote 정의)** 으로 이동했다.
> **`L3 도달 = 순정 설치 정책 검증`이 아니다.** Generic Kernel 혼합 환경이며 `OEM_INSTALL_POLICY_VERIFICATION`에 **미포함**이다.

#### 6-f.5 N-5B/N-6과의 중복 여부

| 항목 | N-5B/N-6 (기존) | 본 검토(방법 B) | 판정 |
|---|---|---|---|
| 목적 | `/lib` 5종 **런타임 계약** 1개 확인 | **OEM Framework 기동** | **다름** |
| 시스템 이미지 | **Generic** `system.img` + K3 `/lib` 교체 | **K3 `SYST_stock.img` 전체** | **다름** |
| Kernel | Generic (변경 없음) | Generic (재사용) — **동일** | 부분 중복 |
| ramdisk | Generic | **K3 OEM ramdisk** | **다름** |
| 결과 해석 | 혼합 ABI 계약 | OEM 사용자 공간 도달 여부 | **다름** |

> **중복 아님.** 단 **Kernel 재사용은 동일**하므로, 방법 B의 L1 결과는 **N-5B의 사전 정보다**(역은 성립하지 않음).
> **N-5B·N-6 승인 상태는 변경하지 않는다**(`NOT_APPROVED` 유지).

#### 6-f.6 `B-MIN-1` 실행 결과 (EXP-20261212, Guest 1회 — **실행 완료**)

**실행 방식 정정**: 승인 §5의 B1/B2 비교 결과 **B1(Generic Kernel + Generic ramdisk + K3 SYST)** 을 선택했다.
OEM ramdisk 재포장(B2)은 불필요했다 — Phase A에서 AM3 성공 환경이 `-system` 이미지를
`nand_add_dev(...,readonly)` → **`/dev/block/mtdblock0`** 으로 노출하고, **Generic `fstab.goldfish`가 그 경로를 그대로 `/system`에 마운트**함을 실측 확인했기 때문이다.
B2는 `fstab.tcc893x` + `bdm` symlink 때문에 다중 수정이 필요해 "최소 변경" 원칙에 반했다.

| 항목 | 내용 |
|---|---|
| **명칭** | `B-MIN-1` — Generic Kernel + Generic ramdisk + **K3 SYST** L1 도달 시험 |
| **재사용** | `kernel-qemu`(`c0fb84b0…`), `ramdisk.img`(`0838399a…`), `run-boot-trace.v11.6.sh`(`766a8f97…`), bwrap/systemd-run 격리 |
| **변경 2건** | ① `I=` → `IMG_DIR` override ② `disk.systemPartition.size` 550m → **650m**(K3 SYST 676,331,520 B = 645 MiB > 550m, `nand_add_dev` 절단 방지). **diff 11행, 그 외 0줄** |
| **입력 사본** | `images/system.img` = `SYST_stock.img` 사본(`a3af1865…` 일치 확인), `userdata.img`는 **하드링크**(inode 213275) |
| **원본 보존** | `SYST_stock.img` **무변경**(실행 전/후 `a3af1865…` 동일). `BIMG_stock.img` 미사용 |
| **자원 준수** | Guest **1회**, 600 s(`rc=124` = 승인된 상한 도달), vCPU **1**(Classic QEMU가 `hw.cpu.ncore` 무시 실측), RAM 1024 MiB, MemoryMax 2560M, 임시 623 MiB(< 2 GiB) |
| **격리** | bwrap `--unshare-all`, egress 차단(adbd 외 없음), Host USB·차량 인터페이스 전달 0, `/dev/kvm` 부재 |

**단계별 관측 결과** (각 단계 독립 기록):

| # | 단계 | 결과 | 증거 |
|---|---|---|---|
| 1 | QEMU 실행·CPU 확인 | **성공** | `-cpu cortex-a8` → `CPU: ARMv7`, `kernel-qemu` 3.4.67 |
| 2 | Kernel 배너 | **성공** | `Linux version 3.4.67-01422-gd3ffcc7-dirty`, `Uncompressing Linux` **1회만** |
| 3 | init PID1 | **성공** | `init: cannot open '/initlogo.rle'` 등 init 초기화 진행 |
| 4 | K3 `/system` 마운트 | **성공** | `EXT4-fs (mtdblock0): mounted filesystem` → `/system` |
| 5 | OEM 시스템 파일 접근 | **성공** | `/system/bin/e2fsck` 실행, `dumpsys`·`busybox`·`mksh` 조회 성공 |
| 6 | `/system/bin/sh` 실제 실행 | **성공** | `shell@android:/ $` 프롬프트, `sh: wc/od/head: not found`(**mksh가 실제 fork/exec**), `C_guest_dir_probe=WRITABLE`(`/data/local/tmp`) |

**추가 성과(예상 밖)**: K3 `/data`(userdata)도 마운트되어 **쓰기 가능**했고, **adb 개발 인터페이스가 `target_product=koecn`·`target_device=koecn`·`target_model=TCC893X_EVM`·`target_sdk=17`로 응답**했다.

> **정정 (B-MIN-2 실측, §6-f.7)**: 아래 원인 서술은 **관측 공백에 근거한 오판**이었다.
> `zygote`·`app_process` 로그 "전무"는 **미기동 증거가 아니었다** — `service zygote`에 `console` 플래그가 없어
> stdout이 `/dev/null`로 가고, `init`의 `loglevel 3`이 서비스 시작 메시지를 억제하며, emulator `-logcat` 채널도
> `/system/bin/qemud` 부재로 **작동 불능**이었다. `loglevel 7`로 재관측한 B-MIN-2에서 **zygote는 실제로 기동되어
> 계속 실행**되었다(`init.svc.zygote=running`, `ps`에 `zygote` 생존). 또한 **37개 JAR 주장은 오류**이며 OEM 실제
> 선언은 **13개**이고, OEM `service zygote` 행은 Generic과 **바이트 동일**하다. `zygote` 바이너리 부재는 API17의
> 정상 구조(`app_process --zygote`)다.

**최초 실패 지점(성공 범위 밖, B-MIN-1 관측 한계)**:

| 항목 | B-MIN-1 관측값 | B-MIN-2 정정 결과 |
|---|---|---|
| Framework boot | `B_sys_boot_completed=<empty>` | 동일(미달) — 단 원인은 별개 |
| zygote 로그 | 0건 | **기동·실행 중**(관측 채널 부재가 원인) |
| 판정 | "zygote 초기화 실패" | **`UNVERIFIED` → `STARTED_AND_RUNNING`** |

#### 6-f.7 B-MIN-2 — zygote 기동 확인 (실측, Guest 1회)

B-MIN-1의 관측 공백을 제거하고 zygote 기동 여부만 확인하는 최소 시험. **Phase A(정적, Guest 0회)** 로 조건을 모두 충족한 뒤 **Guest 1회**를 실행했다.

**Phase A 결과 — §2 정정 3건 확정**

| # | 확인 항목 | 실측값 | B-MIN-1 주장 |
|---|---|---|---|
| 1 | Generic `BOOTCLASSPATH` | **10 JAR** (`init.rc:40`) | 10 |
| 2 | OEM `BOOTCLASSPATH` | **13 JAR** = 10 + `com.lge.ivi.jar`·`framework2.jar`·`javax.obex.jar` | ~~37~~ **오류** |
| 3 | `service zygote` 선언 | Generic/OEM **바이트 동일** (`class main`, `--zygote --start-system-server`) | ~~계약 불일치~~ **없음** |
| 4 | `zygote` 바이너리 | **부재**(양쪽 모두) — API17 정상 구조(`app_process --zygote`) | ~~OEM 고유 결함~~ **오류** |
| 5 | OEM `app_process` | ELF32 ARM PIE, interp `/system/bin/linker`, DT_NEEDED 8종 **모두 K3 `/lib`에 존재** | — |
| 6 | 부트클래스 odex | OEM 13/13, Generic 10/10 **모두 `.odex` 동반** | — |
| 7 | `preloaded-classes` | 양쪽 **모두 부재**(대칭) | — |
| 8 | 관측 도구 | K3 SYST에 `ps`·`logcat`·`getprop`·`dmesg` **존재** | — |

**userdata 원본 보존 확인(§2 요구)**: inode `213275`, `links=3`, mtime **2018-07-04 불변**. `-initdata`(읽기 전용 seed) + `-data /work/home/userdata-qemu.img`(workspace 내부 사본) 구조 — **동결 원본은 쓰기 대상이 아님**. `INPUT_HASHES_MATCH`(userdata 포함 7 파일) + `INPUTS_IDENTICAL`.

**최소 변경 2건** (그 외 전부 B1과 동일, QEMU argv·격리·cgroup·watchdog 바이트 동일)

| # | 파일 | 변경 | 근거 |
|---|---|---|---|
| 1 | `ramdisk/init.rc:40` | `BOOTCLASSPATH` 10 → **13 JAR** | OEM `init.rc:40` 실제 선언 |
| 2 | `ramdisk/init.rc:28` | `loglevel 3` → **7** | §6 "관측에 필요한 최소 로그 수집" — B1 관측 불가의 직접 원인 |

하네스는 **순수 추가 53줄**(단일 hunk `815a816,868`, Z 관측 블록), 기존 파라미터 전부 동일.

**실행 결과 — zygote 기동 확인**

| 관측 항목 | 결과 |
|---|---|
| Guest 실행 | **1회**, 600 s 상한 도달(`rc=124`) — 재시도 없음 |
| `init.svc.zygote` | **`running`** |
| `ps` zygote 프로세스 | **생존** (`root 721 … zygote`, VSIZE 11,204 KiB / RSS 4,472 KiB) |
| `starting 'zygote'` | **121회**, 소켓 생성 **121회** |
| `/dev/socket/zygote` | **생성 확인** (`mode 660, user 0, group 1000`) |
| `app_process` in `ps` | 0 — **정상**(`--zygote` 시 `prctl`로 `zygote`로 개명) |
| `system_server` | **미기동** |
| `sys.boot_completed` | **비어 있음** |

**zygote 재시작의 관측된 연쇄 관계 (zygote 자체 크래시 아님)**

신호 집계: `SIGSEGV(0x0b)` **240** = `surfaceflinger` **120** + `media` **120**, `SIGKILL(0x09)` **120** = zygote.

- `surfaceflinger`가 **SIGSEGV로 120회 종료**된 것이 관측됐고, 같은 구간에서 init `onrestart restart zygote`가 발동해 zygote가 강제 종료·재시작됐다.
- 즉 **zygote에서 SIGSEGV가 발생한 관측은 없다**. 재시작은 `surfaceflinger` 종료의 **연쇄 효과**다.
- 이 연쇄는 **관측 사실**로 기록한다. 다만 `surfaceflinger`·`media`의 **신호 종류와 횟수가 같다**는 사실은
  **공통 원인의 증거가 아니다**(`COMMON_NATIVE_CRASH_CAUSE=UNVERIFIED`).
- zygote 소켓 생성은 **프로세스 기동의 증거**이며 **Dalvik VM 초기화 완료의 증거가 아니다** — 둘을 구분한다.

**관측된 최초 실패 지점**: **`surfaceflinger` 초기화 SIGSEGV(120회)**. zygote 프로세스 기동 이후 단계다.

**그러나 다음은 확정하지 않는다**:

| 미확정 항목 | 상태 | 이유 |
|---|---|---|
| `DALVIK_VM_INITIALIZATION` | **`UNVERIFIED`** | 소켓 생성은 Dalvik 초기화 완료 증거가 아니다(zygote 소켓은 fork 이전에 열린다). VM 로그는 `logcat` 장치 부재로 수집되지 않았다 |
| `SYSTEM_SERVER_FAILURE_SOLE_CAUSE` | **`NOT_ESTABLISHED`** | `surfaceflinger` 크래시가 `system_server` 미기동의 **유일한** 원인이라는 증거가 없다 |
| `MEDIA_CRASH_CAUSE` | **`UNVERIFIED`** | `media` SIGSEGV의 직접 원인 미확인 |
| `COMMON_NATIVE_CRASH_CAUSE` | **`UNVERIFIED`** | `surfaceflinger`·`media`의 **신호 종류와 횟수가 같다는 사실은 공통 원인의 증거가 아니다** |
| `SURFACEFLINGER_CRASH_CAUSE` | **`UNVERIFIED`** | 그래픽 백엔드 부재는 **가설**이며 B-MIN-2 관측 범위 밖. → **B-MIN-4 §6-f.9**: HAL 파일은 존재하고 variant 선택 확정, 병목은 **TCC 전용 커널 노드 부재** |

**디스크 사용량 검토 (리뷰 §3, 신규 Guest 0회 — 2026-12-12 원격 실측)**

| 항목 | 값 | 비고 |
|---|---|---|
| 전체 workspace **논리 크기** | **21 GiB** | `du -sh --apparent-size` |
| 전체 workspace **실할당** | **2.9 GiB** | `du -sh` — 하드링크 중복 계산분 포함 |
| 신규 할당 (`links=1` 고유 inode) | **243.5 MiB** (510,571,520 B) | 실제 디스크에 **새로 잡힌 양** |
| — `run1` | 103.2 MiB | `workspace.ext4` 6 GiB 희소 파일(실할당 104 MiB) + 로그 |
| — `mock1` / `mock2` | 69.9 / 70.1 MiB | MOCK 사전검증 산출물 |
| — `scripts` / `images` | 0.1 / 0.2 MiB | `init.rc` 사본·repack ramdisk |
| **하드링크 재사용(신규 할당 0)** | `userdata.img` 2 GiB(`links=3`), `system.img` 645 MiB(`links=2`), `kernel-qemu` 2.3 MiB(`links=2`) | 동결 원본과 **동일 inode** |
| 보존 로그 | ~1 MiB (`run1/logs` 1.0 MiB, `run1-console.log` 2.7 KiB) | 소형 |
| 임시 디렉터리 상한 | `TMP_CAP_BYTES=134217728` (128 MiB) | `runmeta.txt` 실측 |
| **실행 중 최대 임시 사용량** | **`UNKNOWN`** | 하네스는 상한만 강제하고 **피크 사용량을 기록하지 않음**. 초과 시 중단 로직은 존재하나 실제 피크값은 미기록 |

**판정**: 승인 상한 2 GiB와 비교 기준은 **신규 할당 243.5 MiB**이며 **상한 이내**다.
`2.9 GiB` 값은 `userdata.img` 2 GiB·`system.img` 645 MiB가 **동결 원본과 하드링크로 공유**되어
이미 존재하던 블록을 중복 계산한 것이다. **상한 초과는 확인되지 않았다**(위반 기록 없음).
원본·증거 삭제로 사용량을 맞추지 않았다.



| 키 | 값 |
|---|---|
| `B_MIN_2` | **`COMPLETED_WITH_LIMITATIONS`** |
| `B_MIN_2_REVIEW` | **`APPROVED_WITH_REQUIRED_CORRECTIONS`** |
| `B_MIN_1_ZYGOTE_RUNTIME_STATE` | **`UNKNOWN`** |
| `ZYGOTE_SERVICE_DECLARATION_MISMATCH` | **`REFUTED`** |
| `B_MIN_1_OBSERVABILITY_LIMITATION` | **`CONFIRMED`** |
| `BOOTCLASSPATH_CHANGE_RUNTIME_IMPACT` | **`UNVERIFIED`** |
| `B_MIN_2_ZYGOTE_PROCESS_EXECUTION` | **`ACHIEVED`** |
| `DALVIK_VM_INITIALIZATION` | **`UNVERIFIED`** |
| `SURFACEFLINGER_RUNTIME` | **`CRASH_LOOP`** |
| `MEDIA_RUNTIME` | **`CRASH_LOOP`** |
| `SURFACEFLINGER_CRASH_CAUSE` | **`UNVERIFIED`** |
| `MEDIA_CRASH_CAUSE` | **`UNVERIFIED`** |
| `COMMON_NATIVE_CRASH_CAUSE` | **`UNVERIFIED`** |
| `SYSTEM_SERVER_FAILURE_SOLE_CAUSE` | **`NOT_ESTABLISHED`** |
| `OEM_FRAMEWORK_RUNTIME` | **`NOT_ACHIEVED`** |
| `AM4` | **`NOT_ACHIEVED`** |
| `VEHICLE_APP_INSTALLATION` | **`NO_GO`** |

> **교란 변수 (필수 명시)**: B-MIN-2는 `BOOTCLASSPATH`와 `loglevel`을 **동시에** 변경했다.
> 따라서 ① **B-MIN-1 시점에 zygote가 이미 실행 중이었는지**(`B_MIN_1_ZYGOTE_RUNTIME_STATE=UNKNOWN`),
> ② **BOOTCLASSPATH 정정이 실행에 영향을 주었는지**(`BOOTCLASSPATH_CHANGE_RUNTIME_IMPACT=UNVERIFIED`)는
> **모두 확정하지 않는다**. 이번에 철회하는 것은 **`service zygote` 선언 불일치 가설 하나뿐**이다.

> **일반화 금지**: ① **zygote 기동 ≠ OEM Framework 부팅** — `system_server`·PMS는 미기동이다.
> ② 이 환경은 여전히 **Generic Kernel + K3 SYST 혼합**이며 순정 AVN 실행이 아니다.
> ③ **설치 정책·서명 검사·권한 검사는 검증되지 않았다** — `SELF_SIGNED_APK_INSTALLABILITY=NOT_DETERMINED` 유지.
> ④ `L2`는 **`NOT_ACHIEVED`** 유지(zygote 단독 기동으로 L2 완료 아님).
> ⑤ `surfaceflinger` 실패 원인(그래픽 백엔드 부재)은 **B-MIN-2의 관측 범위 밖**이며 `UNVERIFIED`.
> **→ B-MIN-4 §6-f.9 정정**: "그래픽 백엔드 부재"는 **구성 요소 부재만 반증**됐고,
> `hwcomposer`/`gralloc`은 **`tcc893x` variant가 선택**되며 **존재**한다.
> 실제 병목은 **TCC 전용 커널 노드(`/dev/ump`·`/dev/tmem`·`/dev/overlay`) 부재**다.

#### 6-f.8 판정

**§2 정정 적용 (사용자 승인 정정)**:

```
OEM_KERNEL_GENERIC_QEMU_SUPPORT       = UNVERIFIED
GENERIC_PLATFORM_DRIVER_STRINGS       = NOT_FOUND_IN_SCOPE
OEM_KERNEL_BOOT_ON_EXISTING_QEMU      = NOT_DEMONSTRATED
TECHNICAL_IMPOSSIBILITY_PROVEN        = NONE_FOUND
OEM_RAMDISK_STORAGE_PATH_DEPENDENCY   = CONFIRMED
GENERIC_STORAGE_ADAPTATION_FEASIBILITY= VERIFIED_BY_B_MIN_1   (§6-f.6 실측)
OEM_FRAMEWORK_BOOT_FEASIBILITY        = NOT_DEMONSTRATED      (§6-f.6 실측 정지)
```

> **EXP-29 정정**: CPU 모델 설정 오류는 확인됐으나 **실효 CPU 모델은 `UNKNOWN`**. 반복 로그 출력·
> decompressor 반복 재진입과 **직접적 실패 원인을 구분**한다. CPU 설정 오류를 실제 실패 원인으로 **확정하지 않는다**.
> **정상 Kernel 부팅 미달성 기록은 유지**한다.
> **부팅 주소 정정**: BIMG의 `kernel_addr`/`tags_addr`는 **선언값**이다. 실제 물리 적재·실행 주소로 일반화하지 않는다.
> **드라이버 부재 정정**: `goldfish`/`virtio`/`vexpress` 문자열 미발견을 **전체 드라이버 부재나 QEMU 기동 불가능의 증거로 사용하지 않는다**.
> **N12S 자동 재개 금지** 유지.

```
TRACK_B_RESEARCH                = COMPLETED_WITH_LIMITATIONS
TRACK_B_REVIEW                  = APPROVED_WITH_REQUIRED_CORRECTIONS  (정정 반영 완료)
BOOT_ASSET_PHYSICAL_PRESENCE    = CONFIRMED_6_OF_6  (SYST·BIMG·RECO·BOOT·SNAP·SSNP)
OEM_KERNEL_PHYSICAL_PRESENCE    = CONFIRMED  (BIMG 내부 8,508,844 B, 3.1.10-tcc)
OEM_KERNEL_FORMAT               = RAW_ARM_IMAGE  (zImage 아님)
OEM_RAMDISK_GOLDFISH_BRANCH     = PRESENT  (init.goldfish.rc·ueventd.goldfish.rc)
OEM_RAMDISK_TCC893X_BRANCH      = SELECTED_BY_RO_HARDWARE
OEM_SYSTEM_MOUNT_DEPENDENCY     = TCC_BDM_BLOCK_DEVICE  (OEM ramdisk 한정)
OEM_EFFECTIVE_DEBUGGABLE        = UNVERIFIED  (ramdisk 1 vs build.prop user)
GENERIC_KERNEL_BOOT_EVIDENCE    = AM3_CONFIRMED
METHOD_A_FEASIBILITY            = VERY_LOW  (신규 SoC 모델 다수, 미승인)
METHOD_B_FEASIBILITY            = CONDITIONALLY_WORTH_ONE_MINIMAL_ATTEMPT
METHOD_C_FEASIBILITY            = NOT_APPROVED  (N-5B·N-6 유지)
B_L0_REACHABILITY               = ACHIEVED
B_L1_REACHABILITY               = ACHIEVED         ← §6-f.6 실측 (기존 PARTIAL_FEASIBLE 대체)
B_L2_REACHABILITY               = LOW              ← Framework 기동 미달
B_L3_REACHABILITY               = VERY_LOW
B_L4_L6_REACHABILITY            = NOT_ASSESSABLE
B_MIN_1_EXECUTED                = YES  (Guest 1회, rc=124 상한 도달)
B_MIN_1_SYSTEM_MOUNT            = SUCCESS
B_MIN_1_SH_EXECUTION            = SUCCESS
B_MIN_1_OEM_DATA_WRITABLE       = SUCCESS
B_MIN_1_FRAMEWORK_BOOT          = NOT_DEMONSTRATED
B_MIN_1_ZYGOTE_LOG              = ABSENT  (관측 채널 부재 — 미기동 증거 아님, §6-f.7 정정)
B_MIN_1_ZYGOTE_RUNTIME_STATE    = UNKNOWN  (리뷰 §2 — zygote·loglevel 동시 변경으로 미확정)
B_MIN_1_OBSERVABILITY_LIMITATION= CONFIRMED  (리뷰 §2)
B_MIN_2                        = COMPLETED_WITH_LIMITATIONS  (리뷰 §1)
B_MIN_2_REVIEW                 = APPROVED_WITH_REQUIRED_CORRECTIONS  (리뷰 §2)
B_MIN_2_EXECUTED                = YES  (Guest 1회, rc=124 상한 도달)
B_MIN_2_ZYGOTE_SERVICE          = RUNNING        (init.svc.zygote=running)
B_MIN_2_ZYGOTE_PROCESS          = ALIVE          (ps pid 721, RSS 4,472 KiB)
B_MIN_2_ZYGOTE_SOCKET           = CREATED        (/dev/socket/zygote, 660 root system)
B_MIN_2_ZYGOTE_PROCESS_EXECUTION= ACHIEVED  (리뷰 §2)
B_MIN_2_SYSTEM_SERVER           = NOT_STARTED
B_MIN_2_FRAMEWORK_BOOT          = NOT_DEMONSTRATED
B_MIN_2_FIRST_FAILURE           = SURFACEFLINGER_SIGSEGV (120회)
ZYGOTE_STARTUP_FAILURE_CAUSE    = REFUTED_BY_B_MIN_2  (zygote SIGSEGV 관측 없음)
ZYGOTE_SERVICE_DECLARATION_MISMATCH = REFUTED  (리뷰 §2 — 철회 대상은 이 가설 하나)
BOOTCLASSPATH_CHANGE_RUNTIME_IMPACT = UNVERIFIED  (리뷰 §2 — loglevel과 동시 변경)
DALVIK_VM_INITIALIZATION        = UNVERIFIED  (리뷰 §2 — 소켓 생성 ≠ VM 초기화)
SURFACEFLINGER_RUNTIME          = CRASH_LOOP  (리뷰 §2)
MEDIA_RUNTIME                   = CRASH_LOOP  (리뷰 §2)
SURFACEFLINGER_CRASH_CAUSE      = UNVERIFIED  (리뷰 §2)
MEDIA_CRASH_CAUSE               = UNVERIFIED  (리뷰 §2)
COMMON_NATIVE_CRASH_CAUSE       = UNVERIFIED  (리뷰 §2 — 동일 신호/횟수는 공통 원인 증거 아님)
SYSTEM_SERVER_FAILURE_SOLE_CAUSE= NOT_ESTABLISHED  (리뷰 §2)
OEM_FRAMEWORK_RUNTIME           = NOT_ACHIEVED  (리뷰 §2)
AM4                             = NOT_ACHIEVED  (리뷰 §2)
VEHICLE_APP_INSTALLATION        = NO_GO  (리뷰 §2)
BOOTCLASSPATH_JAR_COUNT         = GENERIC_10 / OEM_13  (37개 주장 철회)
OEM_ZYGOTE_SERVICE_DECL         = IDENTICAL_TO_GENERIC  (계약 불일치 없음)
TRACK_B_TO_DOMESTIC_APPLICABILITY = UNVERIFIED
NEW_QEMU_IMPLEMENTATION         = NOT_APPROVED
N12S                            = DEFERRED
```

> **일반화 금지 (B-MIN-2 추가)**: ① **zygote 기동 ≠ OEM Framework 부팅** — `system_server`·PMS 미기동.
> ② `B_MIN_2_ZYGOTE_SERVICE=RUNNING`은 **혼합 환경(Generic Kernel + K3 SYST)** 관측값이다.
> ③ **`B_L2_REACHABILITY`는 `LOW` 유지** — zygote 단독 기동으로 L2 완료가 아니다.
> ④ **설치 정책·서명 검사는 여전히 미검증** — `SELF_SIGNED_APK_INSTALLABILITY=NOT_DETERMINED` 유지.
> ⑤ `surfaceflinger` 실패 원인은 B-MIN-2 범위 밖이며 **`UNVERIFIED`**.
> ⑥ **zygote 소켓 생성 ≠ Dalvik VM 초기화 완료** — `DALVIK_VM_INITIALIZATION=UNVERIFIED`.
> ⑦ `surfaceflinger`·`media`의 **동일 신호/횟수를 공통 원인으로 해석하지 않는다**.
> ⑧ `surfaceflinger` 크래시를 **`system_server` 미기동의 유일한 원인으로 확정하지 않는다**.
> ⑨ **BOOTCLASSPATH 변경의 실행 기여도는 미확정** — `loglevel`과 동시 변경됐다.

> **일반화 금지**: ① 방법 B 성공은 **Generic Kernel 혼합 환경**이며 **순정 AVN 실행이 아니다**(`K3_QEMU_SUCCESS ≠ DOMESTIC_AVN_SUCCESS`).
> ② **L1 도달은 OEM 설치 정책·서명 검사·권한 검사 검증이 아니다** — `/system` 마운트와 `sh` 실행이 확인된 것뿐이다.
> ③ `B-MIN-1` 성공으로 **`SELF_SIGNED_APK_INSTALLABILITY`가 결정되지 않는다**(`NOT_DETERMINED` 유지).
> ④ K3는 `BD.KOR`, 국내는 `CK_20MY` — **`K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED`** 유지.
> ⑤ **L1 성공을 "OEM Android 부팅 가능"으로 확대 해석하지 않는다** — Framework는 기동하지 않았다.

#### 6-f.9 B-MIN-4 — 정적 호환성 분석 (실측, Guest 0회)

> **후속 정정 기록이다.** §6-f.7(B-MIN-2)·B-MIN-3 판정 중 아래 항목이 B-MIN-4에서 **정정**됐다.
> 과거 관측 결과는 **삭제하지 않고** 유지하며, 정정 사실만 병기한다.

**수행 조건**: 기존 B-MIN-2·B-MIN-3 산출물 + K3 `SYST_stock.img` **읽기 전용**(`debugfs`, mode 0400).
**신규 Guest 0회**, 신규 도구 0건, 다운로드 0건, 비용 0원. OEM 바이너리 **실행·적재 0건**.

**정정 1 — `hwcomposer`는 부재가 아니다**

B-MIN-3는 `/lib/hw`(=Guest `/system/lib/hw`)만 조회해 "`hwcomposer.*` 부재"로 기록했다.
**`/vendor/lib/hw/hwcomposer.tcc893x.so`가 존재**한다. 조회 범위 누락이었다.
→ `HWC_MODULE_PRESENCE = PRESENT_VENDOR_TCC893X`.

**정정 2 — EGL 경로 불일치는 오류가 아니다**

OEM `libEGL.so`(269,188 B)의 문자열에 **`/system/lib/egl/lib%s_%s.so`와 `/vendor/lib/egl/lib%s_%s.so`가
모두** 있다. `egl.cfg`(`0 0 android` / `0 1 mali`)의 `mali`는 **`/vendor/lib/egl/libGLES_mali.so`로
정상 해석**된다. `libGLES_android.so`도 `/system/lib/egl`에 있다.
→ `MALI_PATH_MISMATCH_AS_ERROR = REFUTED`.

**정정 3 — 실제 HAL 선택은 `tcc893x` variant다**

`libhardware.so`는 **`/vendor/lib/hw` → `/system/lib/hw`** 순으로, **`%s.%s.so`(variant)를
`%s.default.so`보다 먼저** 시도한다. `ro.board.platform=tcc893x`가 설정돼 있으므로
(`ro.hardware`는 미정의), gralloc·hwcomposer 모두 **`tcc893x` variant가 선택**된다.
`gralloc.default.so`는 **fallback 후보**이며 실제 사용 대상이 아니다.
→ `GRALLOC_SELECTED_IMPLEMENTATION = TCC893X_VARIANT`.

**정정 4 — "구성 요소 존재"와 "백엔드 사용 가능"은 별개다**

| 계층 | 판정 |
|---|---|
| HAL 파일 존재 (`gralloc.tcc893x`, `hwcomposer.tcc893x`) | **`CONFIRMED`** |
| `goldfish_fb` 커널 등록 / `/dev/graphics/fb0` 노드 / 권한 / **읽기 성공** | **`CONFIRMED`** (320×960, stride 640, bpp 16) |
| HAL이 요구하는 TCC 전용 커널 노드 | **전부 부재** |

`gralloc.tcc893x.so`는 **`libUMP`를 필수 의존**하고 `gralloc_alloc_buffer`가
`ump_open`/`ump_map`을 호출한다. `hwcomposer.tcc893x.so`는 **`/dev/tmem`·`/dev/overlay`·
`/dev/overlay1`·`/dev/scaler`·`/dev/viqe`** 를 요구한다. 커널은 **`goldfish_*` 13종 + `smc91x`만**
등록했고 `ueventd.rc`(80행)에 `ump`/`mali`/`tmem` 규칙은 **0건**이다.
→ `UMP_KERNEL_INTERFACE_ABSENT = CONFIRMED`, `GRAPHICS_BACKEND_USABLE = UNVERIFIED`.

**정정 5 — Media는 OEM 전용 모듈을 강제 의존한다**

`mediaserver`(5,316 B, interpreter `/system/bin/linker`)의 `DT_NEEDED`에
**`librearcameraservice.so`(OEM 전용, 66,700 B)** 가 직접 포함된다. 모든 `DT_NEEDED`는
파일로 존재하므로 **라이브러리 누락 실패는 아니다**(`MEDIA_DEPS_RESOLVABLE=CONFIRMED`).
다만 그 HAL(`camera.tcc893x`, `rearcamera.tcc893x`)은 `/dev/video0`·`/dev/vpu_*`·`/dev/scaler`·
`/dev/tcc_cm3_ctrl` 등 **TCC 전용 노드**를 요구하며 전부 부재다.

**정정 6 — `onrestart` 선언과 관측의 부합은 "실행 증거"가 아니다**

`service surfaceflinger` 블록(init.rc 439–443행)에 `onrestart restart zygote`가 **선언**돼 있고,
zygote 종료 신호는 **전부 SIGKILL(120/120)** 로 이와 **부합**한다. 그러나 `service zygote`
블록(450–451행)의 `onrestart restart media`·`onrestart restart netd`는 **실행 흔적이 없다**
(`netd`는 1회 기동 후 종료 0회). 따라서 zygote 재시작이 **선언된 `onrestart` 명령의 실행**이었다고
단정하지 않는다. → `SF_ONRESTART_DECLARED_IN_BLOCK=CONFIRMED`,
`ZYGOTE_SIGKILL_MATCHES_DECL=CONFIRMED`, **`ZYGOTE_ONRESTART_EXECUTION=NOT_ESTABLISHED`**.

**정정 7 — `debuggerd`의 크래시 개입 흔적이 없다**

`service debuggerd`(init.rc 429–430행)는 `class main`만 선언하고 **`socket debuggerd`가 없다**.
콘솔에 `starting 'debuggerd'`는 1회 있으나 **tombstone·backtrace 문자열은 0건**이다.
`socket` 미선언으로 파이프가 없었는지, tombstone이 관측 경로 밖이었는지 **정적으로 구분 불가**.
→ `DEBUGGERD_PATH = UNVERIFIED`.

> **→ 후속 정정 (B-MIN-5 §6-f.10)**: 이 문단의 `T-D` 계획은 **기각**됐다. `debuggerd`는
> `socket_local_server`로 **추상 소켓 `android:debuggerd`를 스스로 생성**하며 `init.rc`의
> `socket` 선언이 **필요 없다**(`INIT_SOCKET_DECL_REQUIRED=NO`). `service debuggerd` 블록의
> `class main` 단독은 **정상 구성**이다. 실제 관측 공백 원인은 `goldfish-logcat`의 조기 종료이며,
> `debuggerd`는 `/data/tombstones`(0700 system)를 **실제로 생성**했다. 상세는 §6-f.10.

**가설 비교 (요약)**

| # | 가설 | 판정 |
|---|---|---|
| G1 | `gralloc.tcc893x` → `/dev/ump` 부재 실패 | **`PLAUSIBLE`** |
| G2 | `hwcomposer.tcc893x` → `/dev/tmem` 부재 실패 | **`PLAUSIBLE`** |
| G3 | EGL 로더 `mali` 선택 실패 | **`WEAK`** (impl 0 = `android`) |
| G4 | `media` 카메라 HAL 노드 부재 | **`PLAUSIBLE`** |
| G5 | `media` 오디오 HAL(`/dev/snd`) 부재 | **`PLAUSIBLE`** (필수 경로) |
| G6 | 두 서비스 공통 원인 | **`UNVERIFIED`** (지지하지 않음) |
| G7 | `servicemanager` 초기화 순서 | **`WEAK`** |
| G8 | `debuggerd` 미개입 | **`UNVERIFIED`** (진단 공백 후보) |
> **→ 후속 정정 (B-MIN-13, 2026-12-16)**: 위 표의 **G1**은 `PLAUSIBLE` → **`CONFIRMED_BY_DISASSEMBLY`** 로 상향한다.
> `libui.so` `0x70ee`의 `ldr r7,[r0,#64]`(fault `0x40`)가 `mAllocDev == NULL`을 지시하고,
> `gralloc.tcc893x.so`(inode 3158)의 `alloc_device_open`이 `ump_open` 실패 시 **-1을 반환**하며
> `/dev/ump`는 goldfish 커널에 없다. **모듈은 정상 로드**되었으므로(톰스톤 메모리 맵)
> "모듈 부재·로드 실패" 해석은 **틀렸다** — 실패는 **디바이스 open**이다.
> **G6(SF·media 공통 원인)은 `REFUTED`** — media는 `audio.primary.tcc893x.so` `reset_mixer_state+15`,
> fault `0x4`로 **별개 지점**이다. **G2는 `PLAUSIBLE` 유지**(미평가).
> 런타임 확인 전이므로 `SURFACEFLINGER_CRASH_CAUSE = IDENTIFIED_STATIC`(=`CONFIRMED` 아님)이다.
> 상세는 `handoff/B-MIN-13-RESULT.md`.

**다음 최소 후보 (`NOT_APPROVED` — 자동 실행 아님)**

1. **`T-D`**: `init.rc` 사본에 `socket debuggerd` **1행 추가** 후 **Guest 1회**.
   G1/G2/G4/G5를 **한 번에 판별**. 90초·512 MB·`TMP_CAP_BYTES` 유지.
2. `T-3`: `hwcomposer` variant 제거 사본 — G2 단독 분리 (**Guest 1회**).
3. `T-2`: SF 정지 상태 media 단독 재현 — G4/G5 분리 (**Guest 1회**).
4. 정적 잔여: `libpmap.so`·`libsync.so` 심볼 심층 (**Guest 0회**, `RECOMMENDED`).

**판정 키**

```
GRAPHICS_COMPONENT_PRESENCE      = CONFIRMED
GRAPHICS_BACKEND_USABLE          = UNVERIFIED
EGL_LOADER_PATH_STRUCTURE        = SYSTEM_AND_VENDOR_BOTH_SUPPORTED
MALI_PATH_MISMATCH_AS_ERROR      = REFUTED
GRALLOC_SELECTED_IMPLEMENTATION  = TCC893X_VARIANT
UMP_KERNEL_INTERFACE_ABSENT      = CONFIRMED
HWC_MODULE_PRESENCE              = PRESENT_VENDOR_TCC893X
HWC_FALLBACK_TO_FB_RUNTIME       = UNVERIFIED
MEDIA_OEM_DEPENDENCY_PRESENT     = CONFIRMED
MEDIA_DEPS_RESOLVABLE            = CONFIRMED
ZYGOTE_ONRESTART_EXECUTION       = NOT_ESTABLISHED
DEBUGGERD_PATH                   = UNVERIFIED
SURFACEFLINGER_CRASH_CAUSE       = UNVERIFIED  (유지)
MEDIA_CRASH_CAUSE                = UNVERIFIED  (유지)
COMMON_NATIVE_CRASH_CAUSE        = UNVERIFIED  (유지)
B_L2_REACHABILITY                = LOW         (유지)
```

> **일반화 금지**: ① **HAL 파일 존재 ≠ 런타임 동작**. ② `gralloc.default.so` 존재를
> "사용 중"으로 읽지 않는다. ③ `egl.cfg`의 `mali`를 결함으로 읽지 않는다(경로 양쪽 지원).
> ④ `/system/lib/hw`만 조회해 `hwcomposer` 부재를 단정하지 않는다. ⑤ 라이브러리 공유를
> 공통 원인으로 해석하지 않는다. ⑥ `onrestart` 선언과 관측의 부합을 **명령 실행 증거**로
> 쓰지 않는다. ⑦ **실차 `NO_GO` 유지**.

#### 6-f.10 B-MIN-5 — Native 장애 진단 준비 (정적, Guest 0회)

> **이 절은 §6-f.9의 `debuggerd` 관련 판정을 정정한다.** 과거 서술은 삭제하지 않는다.

**수행 조건**: 기존 B-MIN-2 산출물 + K3 `SYST_stock.img` 읽기 전용(`debugfs`, 0400).
**신규 Guest 0회**, 신규 도구 0건, 다운로드 0건, 비용 0원. OEM 바이너리 실행·적재 0건.

**정정 1 — `debuggerd`는 소켓을 스스로 만든다 (`T-D` 전제 반증)**

`debuggerd`(21,752 B)는 `socket_local_server`를 **직접 import**하고 **`android:debuggerd`**
문자열을 가진다 — **추상(abstract) 네임스페이스 소켓**이며 `/dev/socket/` **파일 노드가 아니다**.
콘솔의 `Created socket` 131건에 `debuggerd`는 **없고**, 그것이 **정상**이다.
→ `DEBUGGERD_SOCKET_OWNER=SELF`, `DEBUGGERD_SOCKET_NAME="android:debuggerd"(ABSTRACT)`,
`INIT_SOCKET_DECL_REQUIRED=NO`. **§6-f.9의 `T-D`(init.rc에 `socket debuggerd` 1행 추가) 계획은 기각**한다
— 이름이 다른 미사용 파일 소켓을 만들 뿐이다.

**정정 2 — 크래시 핸들러는 `libc`가 아니라 `linker`다**

`Fatal signal %d (%s) at 0x%08x (code=%d), thread %d (%s)` 문자열은 **`/system/bin/linker`** 에만 있고
`libc.so`·`libdl.so`·`libcorkscrew.so`에는 **0건**이다. `libc.so`의 `android:debuggerd`도 **0건**이다.
→ `CRASH_HANDLER_OWNER=LINKER`, `CRASH_HANDLER_IN_LIBC=REFUTED`,
`FAULT_ADDR_KNOWN_TO_HANDLER=CONFIRMED` — **linker는 fault address와 `si_code`를 이미 알고 있다**.

**정정 3 — `/data/tombstones`는 실제로 생성됐고, 비어 있다**

B-MIN-2 Guest가 쓴 `run1/workspace.ext4:/home/userdata-qemu.img`를 읽기 전용 판독했다.
원본 `userdata.img`에 **없던** `/data/tombstones`(`mode 0700`, `uid/gid 1000=system`)가
사용 후 이미지에 **존재**한다. `init.rc`·`ueventd.rc`·`init.goldfish.rc`에 `tombstones` 문자열은 **0건**이므로
**debuggerd가 `mkdir`로 직접 생성**한 것이다(`debuggerd`가 `mkdir`·`chown`을 import).
→ `DEBUGGERD_STARTED=CONFIRMED`, `DEBUGGERD_INITIALIZED=CONFIRMED`, `DEBUGGERD_HANDLED_ANY_CRASH=REFUTED`.
**"tombstone이 관측 경로 밖에 있었다"는 §6-f.9의 해석 ②는 소거된다** — 파일이 **없는 것이 아니라
만들어지지 않았다**(= 크래시 요청이 **도달하지 않았다**).

**정정 4 — 관측 공백의 원인은 로그 소비자 사망이다**

콘솔 605행 `starting 'goldfish-logcat'` → **658행 `goldfish-logcat` exited** →
**662행 첫 SIGSEGV**(`waitpid ... status = 0000000b`). 로그 수집기가 **크래시 5행 전에** 죽었고
(`status=00000100` = rc 1), 그 출력은 `read: unexpected length. Expected 38, got 30`
(`logcat` 바이너리 자신의 문자열)이다. 서비스 정의는 `logcat -Q`다.
→ `LOGCAT_SERVICE_EXITED=CONFIRMED`, `LOG_TRANSPORT_ALIVE_AT_CRASH=NO`(정황),
`FATAL_SIGNAL_LINE_OBSERVED=0`, `LOGCAT_FAILURE_REASON=UNVERIFIED`("38 vs 30"의 원인은 확정하지 않음).

**정정 5 — Framebuffer: 관측된 `320×960`은 `virtual_size`다**

관측 스크립트가 읽은 sysfs는 `virtual_size`·`stride`·`bits_per_pixel`·`name` **4개**다(원문 확인).
따라서 `320×960` = **`xres_virtual`·`yres_virtual`** 이며 **가시 해상도 `xres`/`yres`는 미판독**이다.
`/dev/fb0`은 **없고** `/dev/graphics/fb0`만 있다.
→ `FB_VIRTUAL_GEOMETRY=CONFIRMED`, `FB_VISIBLE_GEOMETRY=NOT_OBSERVED`,
`FB_ABI_COMPATIBILITY=UNVERIFIED`, **`FB_OVERALL_HEALTH=UNVERIFIED`** ("완전 정상" 표현 **철회**).

**정정 6 — 커널 인터페이스: 노드 부재를 드라이버 미구현으로 확정하지 않는다**

`UMP_KERNEL_INTERFACE_ABSENT` → **`DEVICE_NODE_ABSENT_IN_OBSERVED_SCOPE`** 로 한정한다.
`ueventd.rc` 규칙 부재만으로 노드 생성 불가를 확정하지 않고(`devtmpfs` 자동 생성 경로 배제 불가),
`OEM_DRIVER_IMPLEMENTED=UNVERIFIED`, `UMP_IOCTL_COMPATIBILITY=UNVERIFIED`로 둔다.
커널 호환성은 **`STRONG_CANDIDATE`(유력 후보)** 수준으로 표현한다.

**P1 — `libpmap.so`·`libsync.so` 최소 정적 조사**

| 라이브러리 | `DT_NEEDED` | 장치 경로 | 판정 |
|---|---|---|---|
| `libpmap.so` (5,160 B) | `liblog`·`libc`·`libstdc++`·`libm` | **`/proc/pmap`** | **`NO_NEW_EVIDENCE`** — SF/Media 직접 의존 **없음**. 확대 중단 |
| `libsync.so` (5,160 B) | **동일** | **`/dev/sw_sync`** | **`PLAUSIBLE`(G9 신설)** |

`libsync.so`는 `sw_sync_timeline_create`·`sw_sync_fence_create`·`sync_wait` 등 **8개 FUNC**를
export하고 `/dev/sw_sync`·`ioctl`을 쓴다. **`libgui.so`·`libui.so`가 `libsync.so`를 직접 `DT_NEEDED`**로
가지므로 **SF의 `libgui` 경로에 상시 링크**된다. Generic kernel 문자열에서 `sw_sync`·`sync_timeline`
심볼은 **0건**, `ueventd.rc`·콘솔에도 **0건**이다. 다만 `sync_wait`의 실패 반환값 처리는
stripped로 확인 불가 → **크래시 원인으로 확정하지 않는다**.

**가설 판정 갱신**

| # | 가설 | §6-f.9 | **§6-f.10** |
|---|---|---|---|
| G1·G2·G4·G5 | UMP/tmem/카메라 HAL/오디오 HAL 노드 부재 | `PLAUSIBLE` | **`PLAUSIBLE` 유지** |
| G3 | EGL `mali` 선택 실패 | `WEAK` | **`WEAK` 유지** |
| G6 | 두 서비스 공통 원인 | `UNVERIFIED` | **`WEAKENED`** — tombstone 0개가 양쪽 동일. "공통 진단 불가"는 공통 원인의 증거가 아니다 |
| G7 | `servicemanager` 순서 | `WEAK` | **`WEAK` 유지** |
| **G8** | `debuggerd` 미개입 | `UNVERIFIED` | **`REFUTED_AS_SOCKET_GAP_ONLY`** ← **소켓 공백**은 반증. 전체 정상 판정은 철회(§6-f.11) |
| **G9** | `libsync` → `/dev/sw_sync` 부재 | — | **`PLAUSIBLE`** (신설) |
| **G10** | 로그 전송 단절로 fault addr 미확보(관측 한계) | — | **`STRONG`** (신설) |

**다음 최소 시험 — B안 (`NOT_APPROVED`, Guest 1회, 자동 실행 아님)**

`T-D` 원안은 **기각**됐다(정정 1). 대신 **ramdisk 사본의 `init.goldfish.rc`에서
`goldfish-logcat`의 `-Q`를 제거**하는 **1줄 변경**을 권장한다(§정정 4의 유일한 관측 단절 지점).
커널·HAL·OEM 바이너리·`egl.cfg`·`ueventd.rc`·`init.rc` **무변경**.
조건: **Guest 1회, vCPU 1, RAM 1024 MiB(512로 줄이지 않음), MemoryMax 2560 MiB, CPUQuota 200%,
90초, 디스크 상한 2 GiB(1초 간격 `du -sb` 샘플러로 피크 기록·초과 시 kill), 실행 전후 해시 검증, 자동 재시도 금지.**
**성공 기준은 Android 부팅이 아니라 `Fatal signal 11 (SIGSEGV) at 0x… (code=…)` 1건 이상 확보**다.
보조 성공: `/data/tombstones/tombstone_00` 존재, `Unable to open connection to debuggerd` 관측.
**모든 가설을 1회로 판별한다고 보장하지 않는다.**

**판정 키**

```
GRALLOC_SELECTED_IMPLEMENTATION    = STATIC_PRIORITY_ONLY   (§6-f.9 TCC893X_VARIANT 정정)
HAL_RUNTIME_SELECTION              = UNVERIFIED
DEVICE_NODE_ABSENT_IN_OBSERVED_SCOPE = CONFIRMED
OEM_DRIVER_IMPLEMENTED             = UNVERIFIED
KERNEL_COMPAT_AS_CAUSE             = STRONG_CANDIDATE
FB_VIRTUAL_GEOMETRY                = CONFIRMED   (320x960, stride 640, bpp 16)
FB_VISIBLE_GEOMETRY                = NOT_OBSERVED
FB_OVERALL_HEALTH                  = UNVERIFIED  ("완전 정상" 철회)
MEDIA_CAMERA_INIT_ATTEMPTED        = UNVERIFIED
DEBUGGERD_SOCKET_OWNER             = SELF (abstract "android:debuggerd")
INIT_SOCKET_DECL_REQUIRED          = NO          (T-D 전제 반증)
CRASH_HANDLER_OWNER                = LINKER
FAULT_ADDR_KNOWN_TO_HANDLER        = CONFIRMED
DEBUGGERD_INITIALIZED              = CONFIRMED   (/data/tombstones 0700 system 생성)
DEBUGGERD_HANDLED_ANY_CRASH        = REFUTED
LOGCAT_SERVICE_EXITED              = CONFIRMED   (rc=1, 첫 크래시 5행 전)
LOG_TRANSPORT_ALIVE_AT_CRASH       = NO (정황)
LOGCAT_READ_FAILURE_KIND           = STRUCTURAL_CONFIRMED  (B-MIN-7)
LOGCAT_FAILURE_REASON              = RESOLVED_BY_B_MIN_7   (28 vs 20 헤더)
LOGGER_DRIVER_REGISTERED_4_BUFFERS = CONFIRMED
LOGGER_BUFFER_WRITE_PATH           = NOT_ESTABLISHED
LOGGER_BUFFER_READ_PATH            = BROKEN
OEM_LOGCAT_ASSUMED_HDR_BYTES       = 28
GUEST_KERNEL_HDR_BYTES             = 20
HEADER_DELTA                       = 8   (== 38−30)
LOGGER_READ_HDR_SET                  = {20, 24}   (B-MIN-8: 28 은 커널 반환 불가)
KERNEL_WRITE_PATH_HDR_DEPENDENT      = NO          (B-MIN-8: 커널이 헤더 생성)
OBSERVED_30_PINS_R_VER               = 1 (20 B)    (B-MIN-8: read()=58과 독립 논거)
LIBLOG_0x1C_0x14_ATTRIBUTION         = PROCESS_LOGBUFFER_PARSER  (B-MIN-8 정정 — WRITER 아님)
LINKER_STDERR_PATH                   = PARTIAL     (B-MIN-9 정정: fd 2 write 5사이트 실재)
CONSOLE_FLAG_FOR_LINKER              = INEFFECTIVE (B-MIN-8)
CONSOLE_FLAG_FOR_SF                  = UNVERIFIED  (B-MIN-8·B-MIN-9 보류)
TECHNICAL_IMPOSSIBILITY              = NOT_ESTABLISHED  (B-MIN-8 유지 — 20 B 리더로 우회 가능)
GEN_LOGCAT_READER_ABI_MATCH          = YES         (B-MIN-8: 20 B = 커널 r_ver=1)
GEN_LOGCAT_DEPENDENCY_CLOSURE        = RESOLVED_STATIC_SYMBOL_SCOPE_ONLY  (B-MIN-9 리뷰 §1: 정적 심볼 검사 범위 한정)
LIBC_DEPENDENCY_IS_SOLE_BLOCKER      = REFUTED     (B-MIN-9)
PARSE_LAYER_ABI_PAIRING              = BLOCKING_STATIC_SELECTION_ONLY  (B-MIN-9: GEN 20 read ↔ OEM 28 parse / 후보 선정 차단 · 실행 장애 관측 아님)
CRASH_HANDLER_STDERR_OUTPUT          = UNVERIFIED  (B-MIN-9 리뷰 §1: 근거 부족)
FATAL_SIGNAL_SINK                    = UNSPECIFIED (B-MIN-9)
MINIMAL_DIAGNOSTIC_CANDIDATE         = GEN_LOGCAT_PLUS_GEN_LIBLOG  (B-MIN-9 ①', NOT_APPROVED)
G8_DEBUGGERD_INVOLVEMENT           = REFUTED_AS_SOCKET_GAP_ONLY  (B-MIN-6에서 축소)
G9_LIBSYNC_SW_SYNC                 = PLAUSIBLE
G10_LOG_TRANSPORT_DEAD             = STRONG
DEBUGGERD_PATH                     = UNVERIFIED  (유지)
SURFACEFLINGER_CRASH_CAUSE         = UNVERIFIED  (유지)
MEDIA_CRASH_CAUSE                  = UNVERIFIED  (유지)
COMMON_NATIVE_CRASH_CAUSE          = UNVERIFIED  (유지)
B_L2_REACHABILITY                  = LOW         (유지)
NEXT_CANDIDATE                     = B — **REFUTED (B-MIN-6)**
```

#### 6-f.11 B-MIN-6 — Native 장애 진단 시험 `BLOCKED_BY_PREFLIGHT` (2026-12-12)

승인 `APPROVED_WITH_REQUIRED_CORRECTIONS`에 따라 **사전 검증**만 수행했다.
**Guest 0회**, ramdisk 사본 0건, 신규 도구 0건, 비용 0원. **A1·A3가 실패**해 Phase B·C는 미수행이다.
상태 표기: `BLOCKED_AT_PHASE_A` → **`BLOCKED_BY_PREFLIGHT`**(A2는 통과했고 A1·A3만 실패).

**A1 `FAILED` — B안(`-Q` 제거)은 이미 반증됐다.**
B-MIN-2가 같은 run에서 `adb shell logcat -d`(**`-Q` 없음**)를 실행했고, 결과
`logs/obs/zygote-logcat.txt`가 **동일한** `Expected 38, got 30`을 남겼다. 서로 다른 argv·uid·출력
대상에서 **같은 수치**로 실패 → **`A1_Q_REMOVAL_FIXES_OBSERVED_FAILURE=REFUTED`,
`B_PLAN_AS_DESIGNED=WITHDRAWN_AFTER_PREFLIGHT`**. 단 이는 **B-MIN-2 단일 run 안의 2지점** 관측이며
"2회 재현"이 아니다. `-Q`의 의미는 ramdisk 주석(`init.goldfish.rc` 88–93)에 명시되나
(**에뮬레이터 확인 후 `ttyS1` 리다이렉트**), **`-Q` 동작 자체는 `UNVERIFIED`** 로 둔다
(`A1_Q_BEHAVIOR=UNVERIFIED`, `A1_Q_DISASSEMBLY_CONFIRMED=NO`). `goldfish-logcat`에는 `-f`가 없어
**`-Q` 제거가 출력 경로를 바꾸지 않는다**(`A1_LOG_RECOVERY_PATH_AFTER_CHANGE=NONE_NEW`).
한편 콘솔 290–293행 `logger: created 256K log` 4건은 **버퍼 등록(registration)** 의 증거이며
**쓰기/읽기 성공의 증거가 아니다** — 세 사실을 분리한다:
`LOGGER_DRIVER_REGISTERED_4_BUFFERS=CONFIRMED` / `LOGGER_BUFFER_WRITE_PATH=NOT_ESTABLISHED` /
`LOGGER_BUFFER_READ_PATH=BROKEN`.

**A2 `PASSED`.** 기준은 B-MIN-2 `ramdisk.img` **`930b3ebfea529441…`**(184,917 B, `0444`, ino 1177301).
B-MIN-1 `083839999806d2b0…`(184,266 B)은 **미사용**. `loglevel 7`·`BOOTCLASSPATH` 13항목·QEMU 35토큰
무변경. 동결 자산 전후 해시 **불변**. **`system.img`는 `SYST_stock.img`의 하드링크**(동일 inode
`1007561`)임을 inode로 확인 → `-system` 경로는 동결 원본을 직접 읽는다.

**A3 `FAILED` — 2 GiB 상한을 집행할 수단이 없다.** `du -sb`는 **apparent size**이며 실측
`run1` **6,444,058,747 B** vs 할당 **108,228,608 B**(**약 59.5배**). `workspace.ext4`는 sparse
(6 GiB apparent / 101.6 MiB 할당). 기존 `TMP_CAP_BYTES=134217728`은 **`work/tmp` 전용**이고,
`ulimit -f`는 B-MIN-2에서 **`SIGXFSZ`로 Guest를 죽였다**(`run-inner.sh.used` 원문). cgroup v2 `io`는
**대역폭** 제한이며 누적 바이트 상한이 아니다 → **`A3_CAP_ENFORCEMENT_MECHANISM=NONE_VALIDATED`**.

> **B-MIN-9 최종 승인 §2 (2026-12-13) — 채택 후보 확정, `PENDING_USER_FINAL_APPROVAL`.**
> 2 GiB **강제 상한을 운영상 중단 기준으로 전환**하는 방안이 **채택 후보로 확정**됐다.
> 권장 조건 8항: 운영상 제한 **2 GiB** · **실제 할당 블록 기준**(apparent 아님) · **1초 주기** 관측 ·
> **관측 최대 사용량 기록** · 제한 도달 시 **종료** · 호스트 최소 가용 **50 GiB** ·
> **신규 파일시스템·quota 구축 금지** · **기존 연구 자료 삭제 금지**.
> **샘플링은 엄격한 상한을 보장하지 않는다** — 관측 사이 급증은 누락될 수 있으므로 결과는
> "관측된 최대 사용량"이며 **실제 피크의 상한 증명이 아니다**.
> **`243.5 MiB`(사후 집계) · 실제 신규 할당량 · 실행 중 피크는 서로 다른 값**이며 혼용하지 않는다.
> 전환은 **사용자 최종 승인 후**에만 적용하며, 이 승인은 **Guest 실행 승인이 아니다**.
> BC250 가용 실측(2026-12-13 읽기 전용) = **325,229,674,496 B(≈302.9 GiB, 36%)** → 50 GiB 조건 **충족**.

#### 6-f.12 B-MIN-7 — `logcat` read 경로 ABI 불일치 **정적 확정** (2026-12-13)

`LOGCAT_FAILURE_REASON=UNVERIFIED`(구조 불일치 vs short read 미판별)를 **Guest 0회, 비용 0원**으로
해소했다. 기존 추출물만 사용했고 OEM 바이너리 **실행·적재 0건**이다.

**원인: 레코드 헤더 크기 가정 불일치.** OEM `logcat`은 헤더를 **28 B**로 가정하고
(`sub.w r3,r0,#0x1c` @ `0x1f7c`), 게스트 커널은 **20 B**(v1 `user_logger_entry_compat`)를 반환한다.
차이 **8 = 38 − 30** 이 **정확히** 일치한다. 같은 지점의 GEN `logcat`은 `#0x14`(**20**)를 쓴다.

```
ret = 58 = 20(실제 헤더) + 38(페이로드 len)
OEM 기대 = ret − 28 = 30   ← "got 30"      len 필드 = 38 ← "Expected 38"
38 − 30 = 8 = 28 − 20      ← 정확 일치
```

**writer 측은 B-MIN-8에서 정정됐다**(아래 §6-f.13): `liblog.so`의 `adds r2,#0x1c`/`#0x14`는
`android_log_processLogBuffer` 내부의 **읽기 버퍼 파서**이지 쓰기 포맷이 아니다. 커널은
`logger_aio_write`에서 헤더를 **스스로 생성**하므로 기록은 사용자 헤더 크기와 무관하다.
**버전 협상 부재**: 양쪽 `logcat` 모두 ioctl `0xAE01`·`0xAE02`·`0xAE04`만 쓰고
`0xAE05`(GET_VER)·`0xAE06`(SET_VER)는 **부재**하다. OEM `logcat`은 `ldrh r2,[r7]`로 `len`(offset 0)만
읽고 `hdr_size`(offset 2)를 **읽지 않는다** — 헤더 크기가 **컴파일 상수 28로 하드코딩**되어
런타임 적응 경로가 **없다**. Kia `logger.c`의 `logger_open`은 `reader->r_ver = 1`(→20 B)로 시작한다.

**인쇄 주체 = OEM `logcat`** (`9c62ebec…115c`, B-MIN-6 §9.3과 해시 일치, `setupOutput` 문자열이
OEM 전용). 구조체: v1 = 20 B, v2 = 24 B, v3(`lid`) = **28 B**.

**한계.** goldfish 3.4 `logger` 드라이버 소스/바이너리 **미확보** — `20`은 산술과 GEN 상수로 도출했다.
Kia 트리 `logger.h`는 **v2(24 B)** 인데 OEM userspace는 **28 B**로 **불일치**한다(열람 스냅샷이 생산
커널과 다름). `read()=58`은 역산이다. `-Q` 분기는 미해독이다.
상세는 Git 제외 `handoff/B-MIN-7-RESULT.md`.

> **일반화 금지**: ① `init.rc`에 `socket` 선언이 없다 ≠ 그 서비스가 소켓을 못 받는다(debuggerd는 자체 바인딩).
> ② `Fatal signal` 문자열 부재 ≠ fault address 미상 — linker는 **그 값을 담는 포맷을 가졌고** 출력 경로가 없었다.
> ③ tombstone 디렉터리 존재 ≠ tombstone 생성(초기화만으로 생긴다). ④ **관측되지 않음 ≠ 발생하지 않음**.
> ⑤ `virtual_size`를 가시 해상도로 읽지 않는다. ⑥ 정적 property 문자열 ≠ 런타임 HAL 선택.
> ⑦ **실차 `NO_GO` 유지**. ⑧ **argv 한 곳에서 본 실패를 옵션 1개 제거로 고칠 수 있다고 가정하지 않는다**
> (B-MIN-6 A1이 반증). ⑨ `du -sb`를 디스크 상한 판정 기준으로 쓰지 않는다(sparse에서 59배 과대).
> ⑩ **`logger: created` = 버퍼 등록이며 쓰기/읽기 성공이 아니다**(B-MIN-6/B-MIN-7).
> ⑪ **`liblog`가 28/20 B 버퍼를 만든다 ≠ 기기에 그 크기로 쓴다**(B-MIN-8: 그 코드는 파서다).
> ⑫ **`console` 플래그 ≠ 어떤 서비스든 출력이 콘솔로 온다** — stderr에 쓰는 프로세스에서만 유효하다.

#### 6-f.13 B-MIN-8 — 기존 Native 진단 경로 정적 평가 (2026-12-13)

승인 §3·§4에 따라 **Guest 0회, 비용 0원, 실행·적재 0건**으로 기존 진단 수단의 활용 가능성만 평가했다.

**핵심 발견 1 — 쓰기/읽기 비대칭(Kia 트리 소스).** `logger_aio_write`는 `header.len`·`hdr_size`를
**커널이 직접 생성**하고 iov는 payload로만 쓴다 → **로그 기록은 사용자 헤더 크기에 의존하지 않는다**.
`get_user_hdr_len`은 `{20,24}`만 반환하고 `logger_set_version`은 1..2만 허용한다 → **커널이 28 B를
반환하는 경로는 없다**. 즉 `Fatal signal`은 **/dev/log에 정상 기록**되며 막힌 것은 **읽기뿐**이다.
**독립 논거**: `got 30`은 `ret−28`로만 재현된다. `r_ver=2`(24)라면 `24+38−28=34≠30`이므로
**관측값 자체가 `r_ver=1`(20 B)을 지지**한다(`read()=58` 역산과 독립).

**핵심 발견 2 — B-MIN-7 writer 주장 오귀속 정정.** `liblog.so`의 `adds r2,#0x1c`(0x1a8a)와 GEN의
`#0x14`(0x19d2)는 **`android_log_processLogBuffer` 내부**다(OEM 0x1a08–0x1aa8 / GEN 0x1958–0x19f0).
`strb.w r5,[r12,#0x1c]`·`ldrb`·`str r2,[r1,#0x10]`는 msg 널종단·포인터 산출이며 **기기 쓰기 포맷이
아니다**. `WRITE_PATH=NOT_ESTABLISHED`는 유지되며, 나아가 **커널 쓰기 ABI와 무관**함이 확인됐다.

**핵심 발견 3 — ~~linker는 stderr를 쓰지 않는다~~.** *(B-MIN-9 정정: fd 2 write 5사이트 실재 → `LINKER_STDERR_PATH=PARTIAL`)* OEM `linker`는 **static-pie·stripped·`DT_NEEDED=0`**
이며 자체 **ARM-mode `svc #0` 45개**(write=r7:4, writev=r7:146)를 쓴다. `/dev/tty`·`ttyS*`·`stdout`·
`stderr`·`/dev/kmsg` 문자열이 **전무**하고 sink는 `/dev/log/{main,radio,events,tms,avn}`이다
(`tms`·`avn`은 OEM 추가 버퍼). 따라서 `Fatal signal`은 링커 자신의 fd 2로 나가지 않으며
**`console` 플래그는 linker 경로에 무효**다(`CONSOLE_FLAG_FOR_LINKER=INEFFECTIVE`).
*(B-MIN-9 정정: 링커에 fd 2 write 경로 자체는 **있다** — 다만 `CANNOT LINK EXECUTABLE`·alloc 오류용이며
`Fatal signal`의 sink는 여전히 미특정이다. `LINKER_STDERR_PATH=PARTIAL`, `FATAL_SIGNAL_SINK=UNSPECIFIED`.)* 단 SF/media
**자체**가 stderr에 쓰는지는 미검증이므로 `CONSOLE_FLAG_FOR_SF=UNVERIFIED`로 남긴다.

**후속 최소 후보 = ~~① Generic `logcat` 재사용(20 B 리더)~~** *(B-MIN-9: ①' = GEN `liblog` 동반 배치로 재정의)*. 기존 AM3/API-17 자산의 GEN `logcat`은
`sub.w r3,r0,#0x14`(20 B)로 커널 `r_ver=1`과 **ABI가 정합**하며, 필요한 liblog 심볼은 OEM
`liblog.so`가 **전부 제공**한다(`android_log_printLogLine` @0x1ea0 포함). **유일 차단점**은
`__isthreaded`·`__sF`·`__memcpy_chk` 등 **libc 심볼**인데 **OEM `libc.so` 미확보**로 미확인이다
(`GEN_LOGCAT_DEPENDENCY_CLOSURE=UNVERIFIED`). **`TECHNICAL_IMPOSSIBILITY=NOT_ESTABLISHED` 유지.**

> **정정 (B-MIN-9, 아래 §6-f.14)**: 위 "libc 심볼 = 유일 차단점"과 "linker는 stderr를 쓰지 않는다"는
> **B-MIN-9에서 정정됐다**. OEM `libc.so`는 동결 이미지에 **존재**했고 심볼 폐포는 **0 미해소로 해소**됐다
> (`LIBC_DEPENDENCY_IS_SOLE_BLOCKER=REFUTED`). 링커도 **fd 2 write 경로가 있다**
> (`LINKER_STDERR_PATH=PARTIAL`). 후보 ①의 실제 차단점은 **parse-layer ABI 불일치**다.

상세는 Git 제외 `handoff/B-MIN-8-RESULT.md`.

> **연구 이력**: `B-MIN-6-RESULT.md`는 B-MIN-6 리뷰 세션에서, `B-MIN-7-RESULT.md`는 B-MIN-7 세션에서
> **원문이 직접 수정됐다**(B-MIN-8 세션은 두 파일을 수정하지 않았다). `handoff/`는 Git 미추적이고
> `archive/`에는 B-MIN-2만 있어 **`B_MIN_6_ORIGINAL=NOT_RECOVERABLE`** 이다. 임의 복원하지 않는다.
> **이후 RESULT 원문은 수정하지 않고** 정정은 신규 결과·장기 문서에만 기록한다.
> **도구**: `llvm-objdump`는 **기존 Xcode CLT 설치본 발견**(Apple LLVM 21.0.0, mtime 2026-05-22)이며
> 신규 다운로드·설치가 아니다. B-MIN-6의 "도구 부재"는 **BC250 한정** 판정이다.

#### 6-f.14 B-MIN-9 — OEM `libc.so` 심볼 폐포 및 정적 호환성 평가 (2026-12-13)

승인 §2·§3에 따라 **Guest 0회, 비용 0원, 실행·적재·수정 0건**으로 정적 호환성만 평가했다.
동결 `SYST_stock.img`를 **읽기 전용** `debugfs dump`로 판독했고 전후 해시 `a3af1865…f4c0c8` **불변**이다.

**핵심 발견 1 — "OEM `libc.so` 미확보"는 부정확했다.** `SYST_stock.img:/lib/libc.so`는
**297,564 B, inode 2589**로 **동결 이미지에 계속 존재**했다. B-MIN-5는 이 파일에서 `strings`만
보고 **심볼 테이블을 조사하지 않았다**. 미확보였던 것은 *파일*이 아니라 *추출·심볼 판독*이다.

**핵심 발견 2 — 심볼 폐포는 해소된다.** OEM `libc.so` **export 1,238**, OEM `libstdc++.so` 28,
OEM `libdl.so` 9를 대조하면 B-MIN-8의 잔여 6종(`__isthreaded`·`__memcpy_chk`·`fclose`·`fileno`·
`fopen`·`strchr`)이 **전부 PRESENT**다. 필요 심볼(GEN `logcat` 단독 68 / GEN `liblog` 동반 77)에 대해
**미해소 0**. → **`GEN_LOGCAT_DEPENDENCY_CLOSURE=RESOLVED_STATIC_SYMBOL_SCOPE_ONLY`**, **`LIBC_DEPENDENCY_IS_SOLE_BLOCKER=REFUTED`**.

**핵심 발견 3 — 실제 차단점은 parse-layer ABI다(신규).** `android_log_processLogBuffer`의 payload
기준이 GEN은 `#0x14`(20 B), OEM은 `#0x1c`(28 B)다(msg base 각 0x15/0x1d). GEN `logcat`은
`DT_NEEDED liblog.so`이므로 시스템에서 **OEM `liblog.so`(28 B 파서)** 로 해석된다 →
**20 B로 읽고 28 B로 파싱 = 8 B 어긋남**. 따라서 후보 ①은 **`GEN liblog.so` 동반 배치**를 전제로
재정의해야 한다. **심볼 존재는 런타임 호환을 의미하지 않는다**
(`GEN_LOGCAT_SYMBOL_COMPATIBILITY=YES` / `GEN_LOGCAT_RUNTIME_COMPATIBILITY=UNVERIFIED`,
`PARSE_LAYER_ABI_PAIRING=BLOCKING_STATIC_SELECTION_ONLY`).

> **B-MIN-9 리뷰 §1 판정 명확화(2026-12-13)**: `GEN_LOGCAT_DEPENDENCY_CLOSURE`의 `RESOLVED`는
> **정적 심볼 검사 범위**로 한정한다(전체 런타임 호환성은 `UNVERIFIED` 유지). `PARSE_LAYER_ABI_PAIRING`
> 의 `BLOCKING`은 **정적 근거에 따른 후보 선정 차단 조건**이며 **실제 실행 장애 관측을 의미하지 않는다**.
> `LINKER_STDERR_PATH=PARTIAL`의 확인 범위는 **`CANNOT LINK EXECUTABLE`·alloc 오류 2종 문자열에 한정**된다.
> **실제 crash handler의 stderr 출력**은 근거가 부족하므로 `CRASH_HANDLER_STDERR_OUTPUT=UNVERIFIED`로 유지한다.
> **`TECHNICAL_IMPOSSIBILITY=NOT_ESTABLISHED` 유지**.

**핵심 발견 4 — 링커의 fd 2 경로(문자열이 아니라 숫자).** OEM `linker`에 `movs r0,#0x2` + `write`
**5사이트**가 있고 `CANNOT LINK EXECUTABLE\n`, `ERROR: {malloc,free,realloc,calloc} called from the
dynamic linker!\n`을 쓴다. 문자열 `stderr`가 없다고 fd 2 사용을 배제할 수 없다 →
**`LINKER_STDERR_PATH=PARTIAL`**(B-MIN-8 `ABSENT` 정정). 단 `Fatal signal %d (%s) at 0x%08x
(code=%d)` @`0xc68d`의 **출력 fd는 미특정**(`FATAL_SIGNAL_SINK=UNSPECIFIED`).

**필수 정정 반영**: Kia `logger.c`(`e1215e8f…`)를 **실행 커널로 일반화하지 않는다** — 실행 커널은
generic `kernel-qemu`(`c0fb84b0…`, 2,407,928 B, 2018-07-04)이다
(`LOGGER_SOURCE_TO_EXECUTING_KERNEL_MAPPING=NOT_ESTABLISHED`). `WRITE_PATH=NOT_ESTABLISHED`와
`FAULT_ADDR_RECORDED_IN_B_MIN_2=UNVERIFIED` **유지**(실제 기록 표현 철회). `{20,24}` 비교는
**동일 관측에 대한 경쟁 가설**이다(`HEADER_HYPOTHESIS_STATUS=COMPETING_NOT_INDEPENDENT`).
`console` 후보 **보류**, `B_MIN_6_ORIGINAL=NOT_RECOVERABLE` **유지**. 기존 RESULT 원문 **추가 수정 0건**.
상세는 Git 제외 `handoff/B-MIN-9-RESULT.md`.

#### 6-f.15 B-MIN-10 — 제한적 Native 장애 진단 시험 (2026-12-13, Guest 1회)

사용자 결정 (a)(b) 승인에 따라 **후보 ①′(GEN `logcat` + GEN `liblog` 동반 배치)** 을 **Guest 1회** 실행했다.
진단 구성 요소는 기존 API17 `system.img`에서 `debugfs dump`로 추출했고(`logcat` 13,680 B `421a56c0…`,
`liblog.so` 13,484 B `72c3b253…`), **다운로드·도구 설치·OEM 수정 0건**이다.

**결과: `COMPLETED_WITH_LIMITATIONS` · S1~S4 전부 `NOT_ATTEMPTED`.**

```
EXTRA_QEMU_ARGS:  B-MIN-2 = -cpu cortex-a8   |   B-MIN-10 = (비어 있음)
최종 argv -qemu:  B-MIN-2 = -qemu -cpu cortex-a8   |   B-MIN-10 = (절 없음)
"Uncompressing Linux": B-MIN-2 = 1회   |   B-MIN-10 = 967회 (압축 해제 루프)
종료: EARLY_STOP_REPEATS n=927 (약 3초, CAP_GUEST=90 미도달)
```

**→ 기준선 재현에 실패했다.** 원인은 하네스 결함이 아니라 **실행 변수 누락**이며,
`EARLY_STOP_REPEATS`는 정상 작동이다(EXP-30 알려진 병리의 재현). **`-cpu cortex-a8`의 유무가
두 회차의 유일한 관련 차이**이고, B-MIN-2 `runmeta.txt`·`launch-argv.txt` 모두 그 절을 가진다.
→ 인과는 **미확정**이다(단일 변수 시험 미실시).

**자원·보존**: 관측 디스크 최대 **18,165,760 B(≈17.3 MiB, 3샘플, 피크 증명 아님)** ·
`INPUT_HASHES_MATCH` · 잔류 프로세스 **0** · FUSE 마운트 **0** · 동결 자산
`SYST_stock.img` 전후 SHA **동일**(`a3af1865…`) · 비용 **0원** · **commit/push 0건**.

**판정 유지**: `GEN_LOGCAT_RUNTIME_COMPATIBILITY=UNVERIFIED`(20/20 페어링 런타임 미검증) ·
`CALLSITE_REACHABILITY=NOT_ESTABLISHED` · `FATAL_SIGNAL_SINK=UNSPECIFIED` ·
`CRASH_HANDLER_STDERR_OUTPUT=UNVERIFIED`. **S2/S3 미달성은 Android Framework 정상 부팅이나
국내 스팅어 적용 가능성을 의미하지 않는다.** `VEHICLE_APP_INSTALLATION=NO_GO` / `REAL_VEHICLE=NO_GO` **유지**.

**후속 결정 대기(둘 다 `PENDING_USER_APPROVAL`)**: **ⓐ** `EXTRA_QEMU_ARGS=-cpu cortex-a8` 복원 후
S1~S4 재시도(Guest 최대 1회 추가 승인 필요) / **ⓑ** Hybrid 연구 보류,
`GEN_LOGCAT_RUNTIME_COMPATIBILITY=UNVERIFIED` 동결. **추가 시험·신규 연구 ID 자동 생성 0건.**

**B-MIN-10 필수 정정 (B-MIN-11 §1, 2026-12-14)**: `BASELINE_REPRODUCTION=FAILED` ·
`CPU_ARGUMENT_OMISSION=CONFIRMED` · `OTHER_RELEVANT_DIFFERENCES=NOT_ESTABLISHED` ·
`CPU_OMISSION_CRASH_CAUSALITY=UNVERIFIED` · `DIAGNOSTIC_CANDIDATE_TEST=NOT_ATTEMPTED` ·
`BASELINE_ARGUMENT_PREFLIGHT=FAILED` · `PREFLIGHT_GAP_CONFIRMED` · `HARNESS_VALIDATION=PARTIALLY_VALIDATED`.
위 §6-f.15의 **「실행 전 확인 8항목 전부 통과 / 하네스 결함 0건」은 철회**하며, MOCK 검증 범위와
실제 실행에서 드러난 검증 절차 결손을 **구분**한다. **`"Uncompressing Linux"` 967회는 Kernel 재진입이
아니라 decompressor 경로 순환**이다. **17.3 MiB는 약 3초 시험 중 관측 최대값**이며 전체 90초 사용량이나
실제 피크가 **아니다**(일반화 금지). **S1~S4 = `NOT_ATTEMPTED` 유지.**

상세는 Git 제외 `handoff/B-MIN-10-RESULT.md`(99행, 원문 보존·무수정).

#### 6-f.16 B-MIN-11 — 제한적 기준선 복원 재시험 (2026-12-14, Guest 1회)

B-MIN-10 §9 결정 ⓐ에 따라 **기준선 복원 여부와 진단 시험 수행 가능성**만 평가했다.
**신규 연구 방향 확대·추가 정적 분석 0건.** 기존 기록과 MOCK만으로 실행 전 검증했고
**기준선 확인용 Guest는 실행하지 않았다.**

**결과: `COMPLETED_WITH_LIMITATIONS` · 리뷰 `APPROVED_WITH_REQUIRED_CORRECTIONS` 종료 · S1~S4 전부 `NOT_ATTEMPTED`.**

```
Guest 1회(자동 재시도 0) / rc=124 / 종료 TIME_CAP_REACHED_BY_TIMEOUT
  * 약 91초는 Guest 생존 시간과 전체 하네스 경과 시간을 구분할 수 없다
    → GUEST_TIME_CAP_COMPLIANCE = UNVERIFIED (추가 실행 검증 금지)
CPU 인자:        -cpu cortex-a8  전달 확인  → 누락 재발 0 (MOCK 3/3 + 거부 자기시험)
이미지 세트:     system.img dad810f0… ≠ a3af1865… / ramdisk 08383999… ≠ 930b3ebf…
                 systemPartition 550m ≠ 650m / target_product=sdk ≠ koecn
→ BASELINE_REPRODUCED = NO, BASELINE_MISMATCH_CLASS = IMAGE_SET
```

**→ 기준선 재현 실패.** 원인은 `IMG_DIR` 미설정으로 **AOSP API17 기본 이미지가 대체 실행**된 것이다.
**B-MIN-10의 CPU 인자 누락은 재발하지 않았으나, "게이트 부재" 결손이 다른 축에서 재발**했다
(`PREFLIGHT_GAP_RECURRENCE=CONFIRMED`) — 준비한 패치 6개 중 **4개만 splice**되어
**이미지 세트 게이트는 설계만 하고 실행 하네스에 없었다**(`IMAGE_SET_PREFLIGHT=NOT_IMPLEMENTED` ·
`HARNESS_PATCH_COMPLETENESS=FAILED`).

**진단 시험 미성립**: 구성 요소 push가 실패(`g-stage.txt`: `Unable to chmod … No such file`)해
`./gen-logcat: not found`가 됐고, 하네스는 이를 **`S1_COMPONENT_EXECUTED=YES`로 오기록**했다
(41 B = 셸의 "not found"). **`NO_STAGING_FAILED`로 정정**한다. 부수 확정: 이 이미지 게스트 toolbox에
**`timeout`·`pidof`·`sha256sum`이 없다.**

**장애 귀속 분리**: 관측자 `logcat`에 debuggerd **완전 덤프(7프레임 backtrace)**가 포착됐으나
프로세스는 **`getprop`(pid 411) SIGPIPE**이며 **대상 서비스(SF/media)가 아니다**. 장애 주소는
**`--------`(미기록)**, 실행 PC는 `00016d6c libc.so (write+12)`다. 이 덤프는 **일반 AOSP 환경의
관측 결과**로 분류하며 **OEM Native 장애나 대상 서비스의 backtrace 확보 성과로 포함하지 않는다**.
→ `FATAL_SIGNAL_SINK=UNSPECIFIED` · `CRASH_HANDLER_STDERR_OUTPUT=UNVERIFIED` **유지**.

**자원·보존**: 관측 디스크 최대 **31,490,048 B(≈30.0 MiB, 90샘플, 피크 증명 아님, 2 GiB의 1.47%)** ·
`INPUT_HASHES_MATCH` · 동결 자산 before≡after **`IDENTICAL`** · 잔류 프로세스 **0** · `fuse2fs` **0** ·
비용 **0원** · **commit/push 0건**.

**판정 (§1 필수 정정 반영)**: `BASELINE_REPRODUCTION=FAILED` · `CPU_ARGUMENT_PREFLIGHT=PASSED` ·
`IMAGE_SET_PREFLIGHT=NOT_IMPLEMENTED` · `HARNESS_PATCH_COMPLETENESS=FAILED` ·
`HARNESS_VALIDATION=PARTIALLY_VALIDATED` · `PREFLIGHT_GAP_RECURRENCE=CONFIRMED` ·
`DIAGNOSTIC_CANDIDATE_TEST=NOT_ATTEMPTED` · `GEN_LOGCAT_RUNTIME_COMPATIBILITY=UNVERIFIED` ·
`TECHNICAL_IMPOSSIBILITY=NOT_ESTABLISHED` · `GUEST_TIME_CAP_COMPLIANCE=UNVERIFIED`.

**유효 후보 ①′ 실행 시험 = 0회.** B-MIN-10·B-MIN-11의 Guest 실행은 각각 1회였으나 두 회차 모두
**준비 결손으로 시험 자체가 성립하지 않았다.** 따라서 **후보 ①′의 기술적 실패나 기술적 불가능성이
입증된 것으로 표현하지 않는다.**

**→ 후속 선택지 ⓐ 채택: Hybrid 연구를 `PAUSED_WITH_LIMITATIONS`로 전환하고 신규 Guest 시험을 승인하지 않는다.**
보류 사유는 **반복된 기준선 재현 실패 · 시험 준비 결손 · 연구 효율성 저하**다.
`B_MIN_12=NOT_AUTHORIZED` · **신규 연구 ID 0건 · 추가 시험·추가 Guest 0건 · 하네스 추가 개발 0건.**
**국내 동일 빌드 시스템 자료 미확보(`WAITING_FOR_EVIDENCE`) · 실차 복구 미검증 유지.**
상세는 Git 제외 `handoff/B-MIN-11-RESULT.md`(214행, **원문 무수정**, SHA-256은 `handoff/B-MIN-11-SHA256.txt`).

### 6-g. EXT-EVAL-2 재평가 및 P-D 정비·서비스 계층 조사 (2026-12-14)

**성격:** 읽기 전용 재평가 + 공개 자료 조사. **Guest 0 · 빌드 0 · 다운로드 0 · 신규 도구 0 · 비용 0원 · 외부 연락 0.**
상세는 Git 제외 `handoff/EXT-EVAL-2-RESULT.md`(374행, 원문 보존) 및 `handoff/EXT-EVAL-2-SHA256.txt`.

**① 승인 §1 필수 정정 적용 (반영 완료)**

| 정정 키 | 값 | 근거 |
|---|---|---|
| `DOCUMENTED_ENG_CASES` | **`VELOSTER_N,I30_PD`** | 공개 문서 확인 2건 한정 |
| `AVANTE_AD_INSTALL_BUILD_TYPE` | **`UNKNOWN`** | 사례에 빌드 타입 미기재 |
| `ENG_BUILD_INSTALL_REQUIREMENT` | **`NOT_ESTABLISHED`** | "eng여야 설치 가능"은 **미확립 추론** |
| `KR_RECOVERY_BUILD_TYPE` | **`USER`** | 리커버리 `PROPERTY_DUMP` `ro.build.type=user` |
| `KR_NORMAL_BOOT_BUILD_TYPE` | **`UNVERIFIED`** | 정상 부팅 유효 속성 미관측 |
| `KR_USB_CONFIG_DISCREPANCY` | **`NOT_ESTABLISHED`** | 국내 로그 `iap2,ncm` 단일 · 국내 ramdisk 미확보 |

> **일반화 금지 명시:** "모든 자체 APK 성공 사례가 eng 빌드"라는 서술은 **사례 2건 한정 사실**이며
> **설치 요건으로 확정되지 않는다**. 리커버리 속성과 정상 부팅 속성은 **계층을 분리**해 인용한다.

**② Engineermode 교차 비교 증거 (승인 §1 인정 범위)**

`ENGINEERMODE_VERSION_PARITY=2.8.5` — K3 정적 자산 ↔ 국내 런타임 로그(`v185/2.8.5`) **패키지명·versionName 일치**.
단 `ENGINEERMODE_BINARY_IDENTITY=UNVERIFIED` — **versionCode·APK/ODEX 해시·서명 인증서·내부 구현·차량별 설정 동일성은 확정하지 않는다.**

**③ BC250 읽기 전용 자산 존재 확인 (2026-12-14, 신규)**

| 자산 | 실측 | 상태 |
|---|---|---|
| K3 시스템 자료 | `research/k3-images-20261206/SYST_stock.img` **676,331,520 B** | **실재** |
| K3 선별 자산 | `selected/` 실측 **84파일** = framework **71** + app **10** + bin **3**. 해시 기록은 **81행**(framework 71 + app 10), **`bin/` 3종 미기록** | **실재** |
| `Engineermode` 코드 자산 | `selected/app/Engineermode.apk` `b9789b53…` · **`Engineermode.odex` `03e804e2…`** | **실재(미분석)** |
| Generic API17 시험 자산 | `research/api17-*` 19종 · `virtual-avd/api17_armv7_stg04` · `tools/emulator`·`tools/system-images` | **실재** |
| 동결 기준선 | `B-MIN-11` `pre-run-frozen.sha256`·`post-run-frozen.sha256` | **실재** |
| 기존 정적 분석 | `data/analysis/STG02/STG03_01~05A`·`stg03-09-ghidra` 등 | **실재** |
| 기존 B-MIN 증거 | `research/b-min-1/2/10/11-2026*` | **실재** |

> **신규 해시 재계산 0건 · 자료 복제 0건 · 기존 분석 재수행 0건.** 위 파일 크기·해시는 **기존 기록값 재사용 또는 `find`/`stat` 이름·개수 확인**만 수행했다.

**④ P-D 정비·서비스 계층 공개 자료 조사 결과**

| 조사 항목 | 결과 |
|---|---|
| 국내 공식 SW 업데이트 채널 | `update.kia.com/KR` — **차량 SW·지도 업데이트 전용**(USB/SD 수동, Kia Connect OTA). **앱 관리·설치 기능 언급 0건** |
| 인포테인먼트 SW 정보 경로 | 공식 안내: `[일반설정] → [SW정보] → 플랫폼 확인` (사용자 접근 가능) |
| 단말 제조사 지원 창구 | **LG전자 1588-7386** · 현대모비스 1588-7278 · HyundaiAutoEver 1577-5159 (공식 표기) |
| 딜러 기술 정보 포털 | `kiatechinfo.com` — **조사 시점(2026-12-14) 접근 실패(503/오류 페이지)**. 딜러 인증 필요 여부는 **미확인** → `DEALER_TECH_PORTAL_ACCESS=NOT_ACCESSIBLE_AT_SURVEY_TIME` |
| GDS 공식 AVN 지원 범위 | **공개 자료 미확보** — 접속 차단·로그인 게이트 |
| AVN 부품번호·HW 식별 | **공개 자료 미확보** (`parts.mobis.co.kr` 접속 실패) |
| 공식 SW 복구·교체 절차 | **공개 자료 미확보** |
| 공식 진단·시스템 식별 | `[SW정보]` 화면까지 확인. 진단 명령·DTC 절차는 **비공개** |
| 공식 앱 관리 기능 | **`NOT_FOUND_IN_SCOPE`** — 공개 채널 어디에도 앱 설치·관리 기능 서술 없음 |

```
GDS_SERVICE_PATH_RESEARCH   = NOT_PERFORMED  → 본 조사로 PARTIAL_PUBLIC_SCOPE_ONLY
OFFICIAL_APP_MANAGEMENT_FUNC= NOT_FOUND_IN_SCOPE   (공개 자료 범위 한정, 부재 증명 아님)
PUBLIC_OFFICIAL_CHANNEL_SCOPE= SW_UPDATE_ONLY
DEALER_TECH_PORTAL_ACCESS   = NOT_ACCESSIBLE_AT_SURVEY_TIME  (조사 시점 접근 실패, 인증 필요 여부 미확인)
PART_NUMBER_PUBLIC_LOOKUP   = NOT_ACCESSIBLE_AT_SURVEY_TIME
OFFICIAL_INSTALL_PATH_CONFIRMED = NONE   (유지)
PUBLIC_SURVEY_SCOPE         = 국내 Kia 공개 웹(update.kia.com / kia.com) 1회 조회. 딜러·제조사 서버 로그인 없음
NORMAL_BOOT_PROPERTY_PARTIAL_EVALUATION = POSSIBLE  (동일 빌드 시스템 자료 사용 시 부분 추정 가능, 런타임 확정 불가)
```

> **정비·서비스 계층은 "부재"가 아니라 "공개 자료로 확인 불가"**다. 딜러 인증 계층은 이번 조사 범위 밖이며
> **인증 우회·비공개 진단 명령·임시 진단 메시지 송신은 수행하지 않았다**(승인 §5).

**⑤ 판정 변경 없음 (유지)**

```
HYBRID_RESEARCH          = PAUSED_WITH_LIMITATIONS
B_MIN_12                 = NOT_AUTHORIZED
VEHICLE_ADB_ROOT         = NO_GO
VEHICLE_APP_INSTALLATION = NO_GO
KR_APK_INSTALL_PATH      = NOT_CONFIRMED
KR_SIGNATURE_TRUST_POLICY= UNKNOWN
FIRST_INSTALL_PATH       = UNKNOWN
TECHNICAL_IMPOSSIBILITY_PROVEN = NONE_FOUND
QEMU_PATH_EFFICIENCY     = LOW
```

### 7. 동결 유지 (변경 금지)

`SUCCESS_BASELINE.md`, `AVN_SHELL_SUCCESS_BASELINE.md`, `v11.6`/`v11.7`,
`dev-session.v1.sh`/`dev-session.v2.sh`, Hello Stinger APK, AVN Shell APK,
개발 서명 키, Host ADB 키, 기존 실행 증거·MANIFEST — **전부 동결 보존**.
Generic Android 환경은 **자체 APK 기본 동작 검증의 기준선**으로 유지한다.
**기존 QEMU·하네스 수정 0줄.**

### 8. 유지 판정

| 항목 | 값 |
|---|---|
| `GENERIC_ARM_CPU_EMULATION` | **`VALIDATED`** (유지) |
| `TCC893X_KERNEL_EARLY_EXECUTION` | **`PARTIAL`** (유지) |
| `START_KERNEL_ENTRY` | **`CONFIRMED_REPORTED`** (유지) |
| `OEM_KERNEL_INITIALIZATION` | **`NOT_ACHIEVED`** (유지) |
| `TCC893X_SOC_EMULATION` | **`NOT_ACHIEVED`** (유지) |
| `OEM_USERSPACE_EXECUTION` | **`NOT_ACHIEVED`** (유지) |
| **`ELF_HEADER_COMPATIBILITY`** | **`MATCH_REPORTED`** ← 정정 |
| **`DEFINED_SYMBOL_NAME_COVERAGE`** | **`99.96_PERCENT`** (2829/2830) ← 정정 |
| **`BIONIC_SYMBOL_COMPATIBILITY`** | **`STRONGLY_SUPPORTED`** ← 정정 |
| **`NATIVE_RUNTIME_ABI_COMPATIBILITY`** | **`UNVERIFIED`** ← 정정 |
| **`BIONIC_RUNTIME_BLOCKER`** | **`NOT_ESTABLISHED`** ← 정정 |
| **`LIBBINDER_MISSING_SYMBOL_RUNTIME_IMPACT`** | **`UNKNOWN`** ← 정정 |
| **`STANDARD_INSTALLER_UI`** | **`NOT_FOUND_IN_INSPECTED_SCOPE`** ← 정정 |
| **`AUTHORIZED_APK_INSTALLATION_PATH`** | **`UNVERIFIED`** ← 정정 |
| **`N-3_ANALYSIS_ASSETS`** | **`AVAILABLE`** ← 범위 오류 정정 |
| `AM3` | **`COMPLETED`** (유지) |
| `AM4` | **`NOT_ACHIEVED`** (유지) |
| `OEM_RUNTIME_COMPATIBILITY` | **`UNVERIFIED`** (유지 — 실행 0회) |
| `OEM_STATIC_COMPATIBILITY` | `ADVANCED` (유지) |
| `OEM_SELF_CONTAINED_CANDIDATE` | `NONE_IDENTIFIED` (유지) |
| `K3_GT_OEM_FULL_REPRODUCTION` | **`VERY_LOW_FEASIBILITY`** |
| `K3_GT_USERSPACE_STATIC_COMPARISON` | **`PARTIAL`** — 정적 추론까지 |
| **`DIRECTION_A_FULL_EMULATION`** | **`EXECUTION_OUTSIDE_APPROVED_SCOPE`** + `TECH_FEASIBILITY=UNVERIFIED` + `NEW_IMPLEMENTATION=NOT_APPROVED` |
| **`DIRECTION_B_PRIME`** | **`LIMITED_NATIVE_RUNTIME_COMPAT_TEST`** |
| **`DIRECTION_B_PRIME_STATUS`** | **`NOT_APPROVED`** (N-5B·N-6) |
| **`TECHNICAL_IMPOSSIBILITY_PROVEN`** | **`NONE_FOUND`** ← 3차 승인 §2 |
| **`RESEARCH_AXIS_A_K3_ENV`** | **`ACTIVE`** (Stinger 이미지 독립) |
| **`RESEARCH_AXIS_B_DOMESTIC_IMAGE`** | **`ACTIVE`** (병행, A의 선행 조건 아님) |
| **`DOMESTIC_IMAGE_RESOLVES_SOC_HAL`** | **`FALSE`** |
| **`NEXT_STEP_TYPE`** | **`APK_INSTALL_PATH_PRIORITY`** ← N-12R 리뷰 §5 (전환) |
| **`RECOMMENDED_NEXT_TASK`** | **`APK-2`** (Tier 1 부분집합 `build.prop`+`permissions/*.xml` 확보·검증 절차 명세화) — **문서 작업·0 Guest·0 조회·0원**, **`NOT_APPROVED`** ← APK-1 §7.3 |
| **`NEXT_TASK_PRIORITY_NOTE`** | **APK 설치 경로 축 최우선.** 부트 체인·QEMU·커널 분석은 **수단**이며 독립 목표 아님 ← N-12R 리뷰 §5 |
| **`APK-1`** | **`COMPLETED_WITH_LIMITATIONS`** — 문서 작업, 0 Guest/0 조회/0 다운로드/0원 ← APK-1 §11 |
| **`APK_1_MINIMUM_SET_DEFINED`** | **`YES`** — Tier 1 = 5종 묶음 1건 ← APK-1 §3.1 |
| **`APK_1_ITEMS_NOT_CLOSABLE_BY_FILES`** | **`⑦_⑧`** — 앱 실행 진입점·`libbinder` 런타임 영향은 **실행 검증 전용** ← APK-1 §4.3 |
| **`APK_1_DUPLICATE_REMOVAL`** | **`9/12_PRE_EXISTING`** — 승인 §4의 12종 중 9종은 기존 목록에 존재 ← APK-1 §5 |
| **`APK_1_REVISION`** | **`REVISION_1_APPLIED`** — 2026-12-11 사용자 리뷰 반영, 원 기록 보존 ← APK-1 §10 |
| **`APK_1_OWNED_ASSET_CONTAINS_TIER1`** | **`LOCAL_MAC=NO` / `K3_BC250=YES`** — 정정: K3 원본 `SYST_stock.img`·`selected/framework/` 81항목 실재 ← APK-1 §1.2·§5.1 |
| **`K3_SYSTEM_ARTIFACT_STATUS`** | **`PREVIOUSLY_ACQUIRED_NOW_MISSING`**(로컬) / **`ACQUIRED_BUT_CURRENTLY_UNVERIFIED`**(BC250 원본, 미접속) ← APK-1 §1.2 |
| **`K3_TIER1_STATUS`** | **`PRESENT_IN_BACKUP`** — `services/framework/core/ext` + `.odex` 전부, SHA-256 기록 완비 ← APK-1 §1.2 |
| **`K3_LOCAL_REMOVAL_SCALE`** | **`102_ITEMS / 1,807,711,635_B`** — 제거 전 원격 검증 `16 archive + 94 derived SHA-256` 통과 ← `mac-removal-log.json` |
| **`KR_SYSTEM_ARTIFACT_ACQUISITION`** | **`INCOMPLETE`** — 시스템 파티션 계열 12종 전부 `NOT_ACQUIRED` (**KR 한정**) ← APK-1 §5.1 |
| **`US_EU_SYSTEM_ARTIFACT_ACQUISITION`** | **`NOT_ACQUIRED`** — 전 항목 ← APK-1 §5.1 |
| **`SD_PACKAGE_INVENTORY_SCOPE`** | **`NOT_SYSTEM_PARTITION`** — `.sgt/.mpdz/.scr/.bin` 중심, `services.jar`·`build.prop`·`packages.xml` 등 **0건** ← APK-1 §1.1 |
| **`FIRMWARE_DIR_LOCAL_FILES`** | **`0`** — `find firmware -type f` = 0, Tucson `update/system` 빈 디렉터리 ← APK-1 §1.1 |
| **`EXP11_SAMPLE_LINEAGE`** | **`GENERIC_API17_NOT_OEM`** — 884 smali deodex 표본은 OEM 자료 아님 ← APK-1 §1.1 |
| **`KR_UPGRADE_LGK_OUTER_FILE`** | **`ACQUIRED`** — 1,741,294,433 B, SHA-256 `7ebbbec9…b76b1` ← APK-1 §3.4 |
| **`KR_UPGRADE_LGK_PAYLOAD_CONTENTS`** | **`UNVERIFIED`** — 내부 전체 구조 미검증 ← APK-1 §3.4 |
| **`TIER1_FILES_IN_VISIBLE_INVENTORY`** | **`NOT_FOUND`** — 인벤토리 3종 실측 ← APK-1 §3.4 |
| **`TIER1_FILES_IN_LGK_PAYLOAD`** | **`UNKNOWN`** — 내부 페이로드 미열람, **부재 증명 아님** ← APK-1 §3.4 |
| **`PARTIAL_FILE_ACQUISITION`** | **`VALID`** — 개별 파일 단독 확보·보관 유효 ← APK-1 §7.1 |
| **`PARTIAL_STATIC_ANALYSIS`** | **`VALID`** — `build.prop`·`permissions`·APK 단독 분석 가능 ← APK-1 §7.1 |
| **`COMPLETE_ODEX_ANALYSIS_DEPENDENCIES`** | **`TARGET_SPECIFIC`** — `services.odex` deodex에 bootclasspath 짝 필요 ← APK-1 §7.1 |
| **`MINIMUM_COMPLETE_DEODEX_BUNDLE`** | **`UNVERIFIED`** ← APK-1 §7.1 |
| **`MINIMUM_EVIDENCE_TOTAL_SIZE`** | **`UNKNOWN`** ← APK-1 §7.1 |
| **`MINIMUM_EVIDENCE_SUFFICIENCY`** | **`UNVERIFIED`** ← APK-1 §7.1 |
| **`APK-2`** | **`NOT_APPROVED`** — Tier 1 부분집합 확보·검증 절차 명세화, **사용자 승인 대기**, **신규 확보 문서 미작성** ← APK-1 §7.3 |
| **`K3_OEM_PMS_COMPARISON`** | **`COMPLETED_WITH_LIMITATIONS`** — K3 264 vs Generic 257 메서드, BC250 실물·해시 전량 일치 ← ROADMAP §6-d |
| **`OEM_INSTALL_POLICY_MODIFICATION`** | **`NOT_FOUND_IN_SCOPE`** — 설치·스캔 경로 7개 메서드 **`IDENTICAL`** ← ROADMAP §6-d |
| **`K3_PMS_SELECTED_METHODS_IDENTICAL`** | **`7_OF_7`** — 선택 7개 메서드의 **Smali 텍스트** 일치. **전체 구현·바이너리 동일성 아님** ← §6-d |
| **`COMPARISON_BASELINE`** | **`GENERIC_API17`** — Generic Smali 비교이며 **공식 AOSP 소스 직접 비교 아님** ← §6-d |
| **`K3_PMS_FULL_IMPLEMENTATION_IDENTITY`** | **`NOT_ESTABLISHED`** — 264 메서드 전체·필드·상수 동일성 미확립 ← §6-d |
| **`K3_PMS_SMALI_BINARY_IDENTITY`** | **`NOT_MEASURED`** — Smali 텍스트 동일 ≠ DEX/ODEX 바이너리 동일 ← §6-d |
| **`K3_OEM_PMS_REVIEW`** | **`APPROVED_WITH_MINOR_CORRECTIONS`** ← §6-d |
| **`OEM_POST_INSTALL_PERMISSION_IMPACT`** | **`UNVERIFIED`** — 7개 추가 메서드의 설치 후 권한 유지 영향 미검증 ← §6-d |
| **`OEM_QUICKBOOT_APP_PERSISTENCE_IMPACT`** | **`UNVERIFIED`** — 재부팅 후 앱 지속성 영향 미검증 ← §6-d |
| **`K3_FRAMEWORK_SELECTED_COUNT`** | **`71`** — 정정. `selected-sha256.txt` 81행은 framework 71 + app 10 총계 ← §6-d |
| **`OEM_APK_INSTALL_ENTRY_POINT`** | **`NOT_FOUND_IN_SCOPE`** — Engineermode·Setting·DCS·Launcher 전수 ← §6-e |
| **`ENGINEERMODE_APK_INSTALL_FUNCTION`** | **`NOT_FOUND_IN_SCOPE`** — `INSTALL_PACKAGES` 미선언, apk/install 문자열 0건 ← §6-e |
| **`ENGINEERMODE_UPGRADE_FUNCTION`** | **`TARGET_SYSTEM_FIRMWARE_IMAGE`** — "Insert the update memory", Car Type/HW 검사 ← §6-e |
| **`K3_SELECTED_ASSET_COUNT`** | **`84_FILES / 81_HASHED`** — 실측 `find` 84(framework 71 + app 10 + bin 3), 해시 기록 81(`bin/` 3종 미기록). `bin/am`·`bin/pm`은 ASCII 스텁, `bin/installd`만 ELF ← EM-1 |
| **`K3_ENGINEERMODE_DEODEX_AVAILABLE`** | **`UNVERIFIED`** — ODEX 존재하나 deodex 산출물·bootclasspath 짝 미확인 ← EXT-EVAL-2 |
| **`K3_ENGINEERMODE_DEODEX`** | **`PERFORMED_SUCCESS`** — **EM-2 정정.** `dey\n036` 표준 odex(`dexOffset=40`, `dexLength=715,804`, `716,616+107,416=824,032` 정합) → `dd` 추출 후 **baksmali 2.5.2 deodex 643/643 오류 0**, 미해석 invoke **0**. EM-1의 `NOT_PERFORMED`는 **"당시 도구 부재"의 기록으로 보존** ← EM-2 |
| **`ENGINEERMODE_APK_CLASSES_DEX`** | **`ABSENT`** — APK 191항목 중 `classes.dex` 0. 코드는 `.odex` 전용 ← EM-1 |
| **`ENGINEERMODE_ADB_CONNECT_UI`** | **`STATICALLY_SUPPORTED`** — `ADBConnectTypeActivity`·`get/setADBConnectType`·`radio_adb_connect_off/usb/wifi`(K3 한정) ← EM-1 |
| **`ENGINEERMODE_ADB_CONNECT_TYPE_VALUES`** | **`OFF / ETHERNET(usb_host) / USB(usb_device)`** — **EM-2 코드 정정.** `onClick` 실측: `null`→"OFF", `"usb_host"`→**"Ethernet"**, `"usb_device"`→"USB". **"WiFi" 아님** ← EM-2 |
| **`ENGINEERMODE_ADB_GATE`** | **`ro.build.type == "eng"`** — `Engineering.smali` 실측. `false`면 `ADBConnectTypeActivity`의 `0x7f0a000c` 레이아웃 `setVisibility(8)`(GONE). 국내 정상 부팅 값 `UNVERIFIED` ← EM-2 |
| **`ENGINEERMODE_MODE_GRADES`** | **`12`** — **EM-3 정정(EM-2의 `11`은 오류).** `.field public static ENG_MODE_*` 실측 **12개**, `<clinit>` `sput` **12건**, 값 범위 **0~11**. `ENGINEER(0)/BASIC(1)/HYUNDAI(2)/DEALER(3)/DQA(4)/CAPTURE(5)/EU_DEALER(6)/CAMERA_DEBUG(7)/USER_MODE(8)/MIRRORLINK(9)/TOUCH_TEST(10)/SOP(11)`. **"11종"은 값의 최댓값 11을 개수로 오독** ← EM-3 |
| **`ENGINEERMODE_MODE_INJECTION`** | **`Intent extra "EngineeringStartMode"`** — `Engineering.onCreate`에서 `sEngineerngMode`로 주입. **앱 내부 자체 판정 없음** ← EM-2 |
| **`ENGINEERMODE_IPC`** | **`IEngineerManager` Binder `TRANSACTION_setADBConnectType=0x5`** — `EngineerManager`는 AIDL 프록시 래퍼, 로직 없음 ← EM-2 |
| **`ENGINEERMODE_ADB_RUNTIME_FUNCTION`** | **`UNVERIFIED`** — 코드 경로 확인했으나 **Binder 서비스 측 구현 미분석**(시스템 서비스 소속) ← 승인 §1 |
| **`ENGINEERMODE_APK_MANAGE_FUNCTION`** | **`NOT_FOUND_IN_SCOPE`** — **코드 수준**: 643 클래스에서 설치/삭제 API **0건**. "All Applications"=`getLaunchIntentForPackage`+`startActivity`(실행 전용), "Application Resource"=`copyExtResFile()`(리소스 복사) ← EM-2 |
| **`ENGINEERMODE_DIAGNOSIS_ACTIONS`** | **`STATICALLY_SUPPORTED`** — `com.lge.ivi.action.diagnosis`·`eur_diagnosis`·`EXTERNAL_DIAG_MODE` ← EM-1 |
| **`ENGINEERMODE_FACTORY_TEST_STRING`** | **`NOT_FOUND_IN_SCOPE`** — `FactoryTest` 정확 일치 부재(`DramTestMode`·`auto_test_mode`만) ← EM-1 |
| **`ENGINEERMODE_CODE_ASSET`** | **`ODEX_FILE_PRESENT_STRING_ANALYZED`** — ODEX 실재 + 문자열 수준 분석 **수행**. **deodex 미수행** ← EM-1 |
| **`B_TO_A_SCREEN_EQUIVALENCE`** | **`UNVERIFIED`** — AvanteAD "Diagnosis→Factory Test" ↔ K3 `ADBConnectTypeActivity` 동치 미확인. **K3 코드에 `FactoryTest` 정확 문자열 없음** ← EM-1/EM-2 |
| **`APP_MANAGE_ALL_THREE_ABSENT`** | **`WITHDRAWN`** — **승인 §1 지시로 철회.** K3·AvanteAD는 **`NOT_FOUND_IN_SCOPE`**(조사 범위 내 미발견, 부재 증명 아님), **Stinger는 `UNVERIFIED`** ← EM-2 |
| **`K3_STINGER_FUNCTION_DIFFERENCE_CAUSE`** | **`UNDETERMINED`** — **EM-3에서 메커니즘은 코드로 확정**(SOP·AV볼륨·터치·경로 3계통)했으나 **원인 특정 불가**: C의 `getSWVersion()` 값·`getAvMode()` 상태·주입 등급 미확인. **메커니즘 확인 ≠ 원인 확정** ← 승인 §1 / EM-3 |
| **`STINGER_MENU_OBSERVATION_COVERAGE`** | **`PARTIAL_OBSERVATION`** — 기존 관측 사진에서 확인 가능한 메뉴만 비교. **미관측 ≠ 부재** ← EM-2 |
| **`SETTING_APK_INSTALL_FUNCTION`** | **`NOT_FOUND_IN_SCOPE`** — Smali 862파일 전량, 설치 API 0건 ← §6-e |
| **`DEFAULT_CONTAINER_SERVICE_ROLE`** | **`AOSP_COPY_BACKEND_NO_UI`** ← §6-e |
| **`LAUNCHER_APP_ENUMERATION`** | **`NONE_FOUND`** — `getInstalledApplications`/`getInstalledPackages` 0건 ← §6-e |
| **`LAUNCHER_VISIBLE_TARGETS`** | **`3_HARDCODED_LGE_PACKAGES`** — infomation/allmenus/mymenu, 7회 호출 ← §6-e |
| **`LAUNCHER2_USE_STATE`** | **`ENABLED_FALSE`** ← §6-e |
| **`K3_SETTING_DEODEX`** | **`SUCCESS_862_CLASSES_NO_ERROR`** — `Setting.odex` `dey\n036`, `dexOffset=40`/`dexLength=970,956`, `971,768+140,936=1,112,704` = 파일 크기 정합. APK 내 `classes.dex` **0건**. 추출 dex SHA-256 `3dffc28c…8de80979`. **기존 기록의 "Smali 862파일"과 교차 일치** ← EM-3 |
| **`DEODEX_MEANING_RESTORATION`** | **`COMPLETENESS_UNVERIFIED`** — deodex는 **바이트코드→smali 역변환**이며 **원본 소스 의미 복원 아님**. EM-3 기록값 `NOT_RECOVERED`는 **EM-4에서 승격**(승인 §1-4) |
| **`INVOKE_RESOLUTION_CODE_CORRECTNESS`** | **`NOT_EQUIVALENT`** — 미해석 invoke 0건은 **심볼 해석 성공**을 뜻하며 **코드 정확성의 증명이 아니다** ← EM-3 (승인 §1) |
| **`INSTALL_API_ABSENCE_SCOPE`** | **`DIRECT_ONLY`** — `Setting`·`Engineermode` 직접 설치·삭제 API 0건은 **직접 호출 부재**만 의미. **간접 경로(시스템 서비스·broadcast·content provider·셸) 부재 아님** ← EM-3 (승인 §1) |
| **`ADB_UI_UPDATE_SERVICE_SUCCESS`** | **`NOT_EQUIVALENT`** — UI 갱신과 **시스템 서비스 처리 성공은 별개**(`setADBConnectType` 반환값 미사용) ← EM-3 (승인 §1) |
| **`KR_NORMAL_BOOT_BUILD_TYPE_PARTIAL`** | **`NOT_AVAILABLE_IN_SCOPE`** — 동일 빌드 자료·기존 로그로 **부분 평가 가능**하나, 이번 범위에 **국내 정상 부팅 로그 없음** ← EM-3 (승인 §1) |
| **`ENGINEERMODE_ENTRY_OWNER`** | **`SETTING_APP`** — `getLaunchIntentForPackage("com.lge.ivi.engineermode")` + `putExtra("EngineeringStartMode")`. `Constants.ENTER_ENGINEER_MODE` 상수 선언 ← EM-3 |
| **`ENGINEERMODE_ENTRY_GATE_SOP`** | **`SWVersion.indexOf("SOP")!=-1 -> RESTRICT (exceptions 2,3,6,11)`** — `isSOPVersion()`가 `misSOPversion` 설정. 예외는 `u(I)`/키패드 `s(I)` 실측 ← EM-3 |
| **`ENGINEERMODE_ENTRY_GATE_AVMODE`** | **`s(I): getAvMode()==1 && getVolume(0)==2`** — 불충족 시 진입 안 함(`Slog.e("…start engineermode fail")`) ← EM-3 |
| **`ENGINEERMODE_ENTRY_GATE_TOUCH`** | **`0xc80 LGBasic>4 -> s() \| 0xc81 HMCDealer>5 -> u(3)`** — 8초(`0xbb8`) 창 내 누적, 초과 시 `-1` 리셋 ← EM-3 |
| **`ENGINEERMODE_ENTRY_PATHS`** | **`3`** — **P-1 직접**(`t()`: `arg1`=200/201 → `p1==8` 외 `1` 강제, **실질 `1` 단일**) · **P-2 키패드**(`SecretKeypadSettingActivity.s(p1)`: `open_pre_secret_mode`=p1 무가공) · **P-3 broadcast**(`com.lge.ivi.action.engineeringmode` + `Engineermode_Type`) ← EM-3 |
| **`ENGINEERMODE_GRADE_INJECTION_P1`** | **`arg1 {200,201} -> t() forces 1 (BASIC)`** — `arg1`은 등급이 아닌 매직 넘버. **`8`(USER_MODE)은 T-1 경로로 도달 불가** ← EM-3 |
| **`ENGINEERMODE_GRADE_INJECTION_P2P3`** | **`p1 passthrough (full set not enumerated)`** — 키패드·broadcast 경로는 가공 없음. **등급 집합 전수 미열거** ← EM-3 |
| **`ENGINEERMODE_SERVICE_LOOKUP`** | **`ServiceManager.getService("com.lge.ivi.engineer.EngineerManager")`** — `DiagnosisManager`도 동일 패턴(`"…diagnosis.DiagnosisManager"`). **시스템 서버 등록 서비스** ← EM-3 |
| **`ENGINEERMODE_SERVICE_IMPL_IN_ASSETS`** | **`NOT_PRESENT`** — `*EngineerService*` **0건**, `services.odex` 내 `EngineerManager`/`EngineerService` 문자열 **0건**. **"구현 없음"이 아니라 "선택 자산 84개에 없음"** ← EM-3 |
| **`DIAGNOSIS_SERVICE_CLASSES`** | **`42`** — `com.lge.ivi.diagnosis`: `DiagnosisManager`·`DTCCode`(+`DealerMode`/`External`/`Internal`)·`ForceDiagnosisManager`·`IDiagnosisManager`/`IDiagnosisListener` ← EM-3 |
| **`DIAGNOSIS_SERVICE_IMPL_IN_ASSETS`** | **`NOT_PRESENT`** — 진단 API 계층은 실재하나 **구현체는 자산 범위 밖**. 진단 **동작**은 `UNVERIFIED` ← EM-3 |
| **`OEM_FRAMEWORK_CLASS_LAYOUT`** | **`2,815`** — message 1,876 / navi 85 / greencar 75 / hvac 52 / dab 43 / **diagnosis 42** / auxcamera 35 / **engineer 31** / radio 30 / driveinfo 24 / config 23 ← EM-3 |
| **`INSTALL_PERMISSION_DECLARED_IN_OEM_APPS`** | **`NONE`** — `INSTALL_PACKAGES` 미선언 ← §6-e |
| **`INSTALL_PERMISSION_ACTUALLY_GRANTED`** | **`UNVERIFIED`** — `android.uid.system` 선언 ≠ 부여 확인 ← §6-e |
| **`USER_ACCESSIBLE_INSTALL_PATH`** | **`NOT_FOUND_IN_SCOPE`** ← §6-e |
| **`THIRD_PARTY_APP_LAUNCHER_EXPOSURE`** | **`NOT_FOUND_IN_SCOPE`** — 단 홈 렌더링·AllMenus DB 미검증 ← §6-e |
| **`ACTUAL_INSTALL_SUCCESS`** | **`NOT_DETERMINED`** ← §6-e |
| **`K3_OEM_INSTALL_ENTRY_RESEARCH`** | **`COMPLETED_WITH_LIMITATIONS`** ← §6-e |
| **`K3_OEM_INSTALL_ENTRY_REVIEW`** | **`APPROVED_WITH_MINOR_CORRECTIONS`** ← §6-e |
| **`K3_ENGINEERMODE_CODE_REVIEW`** | **`NOT_COMPLETED`** — ODEX/DEX/Smali 미분석 ← §6-e |
| **`K3_ENGINEERMODE_INTERNAL_INSTALL_FUNCTION`** | **`UNVERIFIED`** ← §6-e |
| **`K3_OEM_ACTUAL_INSTALL_PERMISSION`** | **`UNVERIFIED`** — 선언≠부여, packages.xml 미확인 ← §6-e |
| **`K3_ALLMENUS_INTERNAL_APP_POLICY`** | **`UNVERIFIED`** ← §6-e |
| **`BOOT_ASSET_PHYSICAL_PRESENCE`** | **`CONFIRMED_6_OF_6`** ← §6-f |
| **`OEM_KERNEL_PHYSICAL_PRESENCE`** | **`CONFIRMED`** — BIMG 내부 8,508,844 B ← §6-f |
| **`OEM_KERNEL_FORMAT`** | **`RAW_ARM_IMAGE`** ← §6-f |
| **`OEM_KERNEL_QEMU_VIRT_SUPPORT`** | **`UNVERIFIED`** — 문자열 미발견은 드라이버 부재의 증거가 아님(§2 정정) ← §6-f |
| **`GENERIC_PLATFORM_DRIVER_STRINGS`** | **`NOT_FOUND_IN_SCOPE`** ← §6-f |
| **`OEM_RAMDISK_GOLDFISH_BRANCH`** | **`PRESENT`** ← §6-f |
| **`OEM_SYSTEM_MOUNT_DEPENDENCY`** | **`TCC_BDM_BLOCK_DEVICE`** — OEM ramdisk 한정. Generic ramdisk에서는 `mtdblock0` 사용 ← §6-f |
| **`OEM_EFFECTIVE_DEBUGGABLE`** | **`UNVERIFIED`** ← §6-f |
| **`METHOD_B_FEASIBILITY`** | **`CONDITIONALLY_WORTH_ONE_MINIMAL_ATTEMPT`** — 1회 시험 **완료** ← §6-f |
| **`B_L1_REACHABILITY`** | **`ACHIEVED`** — `/system` 마운트·`sh` 실행·`/data` 쓰기 실측 ← §6-f.6 |
| **`B_L2_REACHABILITY`** / **`B_L3_REACHABILITY`** | **`LOW`** / **`VERY_LOW`** — zygote는 기동·실행(surfaceflinger SIGSEGV로 system_server 미도달) ← §6-f.7 |
| **`B_MIN_1_EXECUTED`** | **`YES`** — Guest 1회, `rc=124`(승인 상한) ← §6-f.6 |
| **`B_MIN_1_SYSTEM_MOUNT`** | **`SUCCESS`** — `EXT4-fs (mtdblock0)` ← §6-f.6 |
| **`B_MIN_1_SH_EXECUTION`** | **`SUCCESS`** — `shell@android:/ $`, mksh fork/exec ← §6-f.6 |
| **`B_MIN_1_OEM_DATA_WRITABLE`** | **`SUCCESS`** — `/data/local/tmp` `WRITABLE` ← §6-f.6 |
| **`B_MIN_1_FRAMEWORK_BOOT`** | **`NOT_DEMONSTRATED`** — `sys.boot_completed` empty ← §6-f.6 |
| **`B_MIN_1_FIRST_FAILURE`** | ~~`RUNTIME_CONTRACT_MISMATCH`~~ **`RETRACTED`** — 37 JAR·zygote 계약 불일치 **반증** ← §6-f.7 |
| **`B_MIN_2_EXECUTED`** | **`YES`** — Guest 1회, `rc=124`(승인 상한) ← §6-f.7 |
| **`B_MIN_2_ZYGOTE_SERVICE`** | **`RUNNING`** — `init.svc.zygote=running` ← §6-f.7 |
| **`B_MIN_2_ZYGOTE_PROCESS`** | **`ALIVE`** — `ps` pid 721, RSS 4,472 KiB ← §6-f.7 |
| **`B_MIN_2_ZYGOTE_SOCKET`** | **`CREATED`** — `/dev/socket/zygote` 660 root system ← §6-f.7 |
| **`B_MIN_2_SYSTEM_SERVER`** | **`NOT_STARTED`** ← §6-f.7 |
| **`B_MIN_2_FIRST_FAILURE`** | **`SURFACEFLINGER_SIGSEGV`** — 120회, `onrestart restart zygote` 연쇄 ← §6-f.7 |
| **`BOOTCLASSPATH_JAR_COUNT`** | **`GENERIC_10 / OEM_13`** — 37개 주장 **철회** ← §6-f.7 |
| **`OEM_ZYGOTE_SERVICE_DECL`** | **`IDENTICAL_TO_GENERIC`** ← §6-f.7 |
| **`TRACK_B_TO_DOMESTIC_APPLICABILITY`** | **`UNVERIFIED`** ← §6-f |
| **`OEM_INSTALL_PERMISSION_CHECK`** | **`UNCHANGED`** — `INSTALL_PACKAGES` + `getCallingUid()` 양쪽 동일 ← §6-d |
| **`OEM_ALLOWLIST_OR_CERT_POLICY`** | **`NOT_FOUND_IN_SCOPE`** — 허용목록·전용 인증서 검사 0건(양쪽 동일) ← §6-d |
| **`OEM_PERMISSION_MUTATION_SURFACE`** | **`PRESENT_NON_INSTALL`** — 7종 = 권한 재부여 + QuickBoot 복원 ← §6-d |
| **`K3_FASTBOOT_MANAGER_INJECTION`** | **`CONFIRMED`** — `com.android.server.FastbootManager` LGE 삽입, Generic 부재 ← §6-d |
| **`K3_TO_DOMESTIC_APPLICABILITY`** | **`UNVERIFIED`** — K3 `BD.KOR` vs 국내 `CK_20MY` ← §6-d |
| **`DOCUMENTED_ENG_CASES`** | **`VELOSTER_N,I30_PD`** — 공개 문서로 확인된 자체 APK 성공 사례 2건 ← EXT-EVAL-2 |
| **`AVANTE_AD_INSTALL_BUILD_TYPE`** | **`UNKNOWN`** — Avante AD 사례는 빌드 타입 미기재 ← EXT-EVAL-2 |
| **`ENG_BUILD_INSTALL_REQUIREMENT`** | **`NOT_ESTABLISHED`** — "eng 빌드여야 설치 가능"은 **미확립 추론**. 성공 사례 전부가 eng라는 사실만 확인 ← EXT-EVAL-2 |
| **`KR_RECOVERY_BUILD_TYPE`** | **`USER`** — 리커버리 `PROPERTY_DUMP` `ro.build.type=user` ← EXT-EVAL-2 |
| **`KR_NORMAL_BOOT_BUILD_TYPE`** | **`UNVERIFIED`** — 정상 부팅 유효 속성 미관측 ← EXT-EVAL-2 |
| **`KR_USB_CONFIG_DISCREPANCY`** | **`NOT_ESTABLISHED`** — 국내 로그 `iap2,ncm` 단일, 국내 ramdisk 미확보 ← EXT-EVAL-2 |
| **`ENGINEERMODE_VERSION_PARITY`** | **`2.8.5`** — K3 정적 ↔ 국내 런타임 로그 `v185/2.8.5` 일치 ← EXT-EVAL-2 |
| **`ENGINEERMODE_BINARY_IDENTITY`** | **`UNVERIFIED`** — versionCode·APK/ODEX 해시·서명·내부 구현·차량별 설정 동일성 **미확인** ← EXT-EVAL-2 |
| **`GDS_SERVICE_PATH_RESEARCH`** | **`NOT_PERFORMED`** — 기존 조사 범위에서 **미조사 영역**. 부재 판정 아님 ← EXT-EVAL-2·P-D |
| **`OFFICIAL_INSTALL_PATH_CONFIRMED`** | **`NONE`** — 공식 앱 설치 경로 확정 0건 ← EXT-EVAL-2 |
| **`PUBLIC_OFFICIAL_CHANNEL_SCOPE`** | **`SW_UPDATE_ONLY`** — `update.kia.com`은 차량 SW·지도 업데이트(펌웨어 계층) 채널. **앱 관리 기능 언급 없음** ← P-D |
| **`DEALER_TECH_PORTAL_ACCESS`** | **`NOT_ACCESSIBLE_AT_SURVEY_TIME`** — `kiatechinfo.com` 조사 시점 접근 실패(503/오류). **상시 비공개로 단정하지 않음** ← P-D |
| **`QEMU_PATH_EFFICIENCY`** | **`LOW`** — L1 도달·L3 미도달, SoC 모델·HAL 신규 구현 필요 ← EXT-EVAL-2 |

| **`SELF_SIGNED_APK_INSTALLABILITY`** | **`NOT_DETERMINED`** — OEM 제한 부재 ≠ 설치 가능 ← §6-d |
| **`K3_PHASE_A_HASH_MATCH`** | **`ALL_MATCH`** — `SYST_stock.img` + Tier 1 8종 전량 일치 ← §6-d |
| **`N7_RESULT`** | **`CLOSED_DUPLICATE`** ← EXP-54 |
| **`N12_RESULT`** | **`COMPLETED`** ← N-12 |
| **`N12_REVIEW`** | **`APPROVED_WITH_REQUIRED_CORRECTIONS`** ← 리뷰 |
| **`N12R_RESULT`** | **`COMPLETED_WITH_LIMITATIONS`** ← N-12R 리뷰 §3 |
| **`N12R_REVIEW`** | **`APPROVED_WITH_MINOR_CORRECTIONS`** ← N-12R 리뷰 §1 |
| **`N12S`** | **`DEFERRED`** — 기술적 불가 판정 아님 ← N-12R 리뷰 §4 |
| **`TCC893X_BOOT_CHAIN_RESEARCH`** | **`PAUSED`** ← N-12R 리뷰 §4 |
| **`NEW_QEMU_IMPLEMENTATION`** | **`NOT_APPROVED`** ← N-12R 리뷰 §4 |
| **`REFERENCE_LK_KERNEL_LOAD_ADDRESS`** | **`DOCUMENTED`** — `KERNEL_ADDR=0x80008000` (참조 EVM 소스 한정) ← N-12R §10.1 |
| **`REFERENCE_LK_ATAG_ADDRESS`** | **`DOCUMENTED`** — `TAGS_ADDR=0x80000100`, ATAG_MEM base `0x80000000` ← N-12R §10.1 |
| **`REFERENCE_LK_ENTRY_PATH`** | **`DOCUMENTED`** — `force=0` 경로 `r0=0/r1=machtype/r2=tags_phys` ← N-12R §10.1 |
| **`REFERENCE_ARM_BOOT_PROTOCOL`** | **`DOCUMENTED`** ← N-12R §10.1 |
| **`REFERENCE_ACTUAL_KERNEL_LOAD_ADDRESS`** | **`UNVERIFIED`** ← N-12R §10.1 |
| **`REFERENCE_ACTUAL_KERNEL_ENTRY_ADDRESS`** | **`UNVERIFIED`** ← N-12R §10.1 |
| **`REFERENCE_SDK_BOOTABILITY`** | **`UNVERIFIED`** ← N-12R §10.4 |
| **`TELECHIPS_DECOMPRESSOR_OVERRIDE`** | **`NOT_FOUND_IN_SCOPE`** — **부재 입증 아님** ← N-12R §10.2 |
| **`DRAM_ALIAS_OR_REMAP`** | **`UNVERIFIED`** — "반드시 존재" 단정 **철회** ← N-12R §10.4 |
| **`ZRELADDR_SRAM_NUMERIC_OVERLAP`** | **`CONFIRMED`** — 수치 일치 사실만. **기능적 동일성 아님** ← 리뷰 §2·§3 |
| **`KERNEL_DECOMPRESSION_PATH`** | **`UNVERIFIED`** ← 리뷰 §2·§3 |
| **`KERNEL_ADDRESS_DISCREPANCY`** | **`UNRESOLVED`** ← 리뷰 §2·§3 |
| **`CONFIG_AUTO_ZRELADDR_PRODUCT_BUILD`** | **`UNVERIFIED`** — defconfig 부재는 SDK 소스 기재 상태일 뿐 ← 리뷰 §2 |
| **`KR_KERNEL_ADDRESS_LAYER`** | **`UNKNOWN`** — N-12 상향 철회. 참조 EVM 사실은 국내 일반화 불가 ← 리뷰 §3 |
| **`BSP_LINEAGE_RELATION`** | **`COMMON_TELECHIPS_BSP_SUGGESTED`** — 공통 상수 일치는 시사 증거, **동일 소스 계통 확정 아님** ← 리뷰 §1 |
| **`TCC893X_MAINLINE_LINUX_SUPPORT`** | **`ABSENT`** ← EXP-54 |
| **`TCC893X_MAINLINE_PLATFORM_SUPPORT`** | **`NOT_FOUND_IN_SCOPE`** ← N-12 승인 §1 |
| **`TCC893X_MAINLINE_DRIVER_SUPPORT`** | **`UNVERIFIED`** ← N-12 승인 §1 |
| **`TCC893X_QEMU_MACHINE`** | **`ABSENT`** ← EXP-54 |
| **`TCC893X_QEMU_OFFICIAL_MACHINE`** | **`NOT_FOUND_IN_SCOPE`** ← N-12 승인 §1 |
| **`QEMU_TELECHIPS_REPOS`** | **`0`** ← EXP-54 |
| **`QEMU_TELECHIPS_SEARCH_RESULTS`** | **`0`** ← N-12 승인 §1 |
| **`PUBLIC_TCC893X_BOOTLOADER`** | **`LK_NOT_UBOOT`** (MIT) ← N-12 |
| **`PUBLIC_TCC893X_UBOOT_TREE`** | **`ABSENT`** — EXP-54 표기 오류 정정 ← N-12 |
| **`TCC893X_SDK_PLATFORM`** | **`ANDROID_4_4_2_API19`** ← N-12 |
| **`TCC893X_SDK_KERNEL`** | **`LINUX_3_4_35`** (≠ C457 `3.1.10`) ← N-12 |
| **`TCC893X_SDK_BOARD`** | **`EVM_REFERENCE_ONLY`** (`m805_893x_evm`) ← N-12 |
| **`TCC893X_SDK_LICENSE`** | **`SPLIT`** — LK MIT / kernel·device GPL-2.0·Apache-2.0 / repo `null` ← N-12 |
| **`TCC893X_TRM_PUBLIC`** | **`NOT_FOUND_IN_SCOPE`** ← EXP-54 |
| `VEHICLE_*` | **`NO_GO`** (유지) |
| `NEW_GUEST_RUNS` (EXP-54) | **0회** |
| `NEW_TOOLS` / `NEW_DOWNLOADS` / `COST` | **0건** / **0건** / **0원** |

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

### EM-3 K3 Setting·Framework 일반 구조 + 차량별 기능 차이 — `COMPLETED` (2026-12-14)

승인 §3~§8 범위. **PC 정적 분석만 · Guest 0 · 실차 0 · 외부연락 0 · 비용 0원 · 신규 도구 0(EM-2 재사용) · commit 0.**
상세 원문 `handoff/EM-3-RESULT.md` · 도구·무결성 `handoff/EM-3-SHA256.txt`.
**B-MIN·Hybrid 재개 아님**(`B_MIN_12=NOT_AUTHORIZED` 유지).

**EM-2 판정 1건 정정 — Engineering Mode 등급은 `12종`(값 0~11)이다.**
`Common.smali`의 `.field public static ENG_MODE_*` 실측 **12개**, `<clinit>` `sput` **12건**.
EM-2의 "11종"은 **값의 최댓값(11)을 개수로 오독**한 것이다. **EM-2 원문은 보존**하고 정정 키로 관리한다.

**EM-2 최대 미지점 해소 — 진입 주체를 코드로 확정했다.**
`Setting`이 `getLaunchIntentForPackage("com.lge.ivi.engineermode")` + `putExtra("EngineeringStartMode")`로 진입시킨다.
게이트 3종: **SOP 문자열**(`getSWVersion()`에 `"SOP"` 포함 시 일반 등급 제한, 예외 `2/3/6/11`) ·
**AV모드·볼륨**(`getAvMode()==1 && getVolume(0)==2`) · **터치 누적**(`0xc80`>4→직접 / `0xc81`>5→키패드, 8초 창).
진입 경로 **3계통**: 직접(`arg1`=200/201 → `t()`가 `1`(BASIC) 강제) · 키패드(`open_pre_secret_mode`로 `p1` 무가공) · broadcast(`com.lge.ivi.action.engineeringmode`).
**SOP 게이트는 `t()`(예외 없음) / `u()`(예외 `2/3/6`) / 키패드 `s()`(예외 `11/6`)로 강도가 다르다.**

**기능 분담 구조(3계층):** `Setting`(862, UI·진입) → `Engineermode`(643, 메뉴·기능) →
`com.lge.ivi.odex`(2,815, **API·AIDL 계층**) → **시스템 서버(구현체 미확보)**.
`EngineerManager`/`DiagnosisManager`는 `ServiceManager.getService(<문자열>)`로 취득하며,
**구현체는 선택 자산 84개에 없다**(`*EngineerService*` 0건, `services.odex` 문자열 0건).
따라서 **`ENGINEERMODE_ADB_RUNTIME_FUNCTION=UNVERIFIED` 유지** — "구현 없음"이 아니라 **"자산 범위 밖"**이다.

**정비·진단:** `com.lge.ivi.diagnosis` **42 클래스**(`DiagnosisManager`·`DTCCode`·`ForceDiagnosisManager`·AIDL) 실재.
**앱 관리:** `Setting` 직접 설치·삭제 API **0건** — 단 `INSTALL_API_ABSENCE_SCOPE=DIRECT_ONLY`(간접 경로 미검증).

**판정 계층 분리(승인 §1):** `DEODEX_MEANING_RESTORATION=COMPLETENESS_UNVERIFIED` ·
`INVOKE_RESOLUTION_CODE_CORRECTNESS=NOT_EQUIVALENT` · `ADB_UI_UPDATE_SERVICE_SUCCESS=NOT_EQUIVALENT` ·
`KR_NORMAL_BOOT_BUILD_TYPE_PARTIAL=NOT_AVAILABLE_IN_SCOPE`.

**국내 적용성 병목:** ① 국내 `getSWVersion()` 값 ② 국내 `Setting`/`Engineermode` 바이너리 1쌍
③ `IEngineerManager` 서비스 구현체 소재 ④ 정상 부팅 `ro.build.type`.
**①·④는 실차 접근 없이 확보 불가**, **②·③은 자료 확보 승인 필요** →
**현재 승인 범위(PC 정적 분석 + 기존 자산) 내 신규 증거는 소진**됐다(승인 §6에 따라 반복하지 않는다).

**상태 변경 없음:** `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
`VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` · `VEHICLE_FIRMWARE_MODIFICATION=NO_GO` ·
`KR_APK_INSTALL_PATH=NOT_CONFIRMED`. `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` ·
`ENGINEERMODE_BINARY_IDENTITY=UNVERIFIED` · `K3_ENGINEERMODE_MENU_AVAILABILITY=UNVERIFIED` 유지.



### EM-4 전체 이미지 vs 선별 범위 · OEM Framework·서비스 구성 — `COMPLETED` (2026-12-14)

승인 §1~§8 범위. **PC 정적 분석만(BC250 SSH 읽기 전용 · `debugfs` ro) · Guest 0 · QEMU/Hybrid 0 · 실차 0 · 외부연락 0 · 비용 0원 · 신규 다운로드 0 · commit 0 · 원본 무수정.**
상세 원문 `handoff/EM-4-RESULT.md` · 무결성 `handoff/EM-4-SHA256.txt`.

**선별 범위 정량화 — `/framework` 100%, `/app` 5.4%, `/lib`·`/etc` 0%.**
`84` = `selected/app 10 + selected/framework 71 + /bin의 am·pm·installd 3`.
선별 84파일 = **70,441,161 B(67.2 MiB) = 이미지의 10.41%**. `/app` 정규파일 185개 중 **175개 미추출**.
`inventory-{app,framework,bin,xbin,lib,vendor,etc}.txt`는 **`/build.prop`·`/splash`·`/vendor/*`·`/media`·`/tts`·`/usr`·`/fonts`를 다루지 않았다.**
따라서 **`K3_SELECTED_SCOPE_EXHAUSTED=YES_NOT_FULL_ASSET`** — **선별 범위의 소진이 전체 자산의 소진이 아니다**(승인 §1).

**신규 증거 ① — `/etc/permissions/` XML 13개(기존 인벤토리에 디렉터리 엔트리만).**
`platform.xml`(10,569 B)을 **보유 공식 API17 `system.img`와 직접 diff**: `<permission>` 16·`uid="shell"` assign 60·
`assign-permission` 65·`library` 2 **전부 동일**, **본문 차이는 단 1행**
(`WRITE_EXTERNAL_STORAGE`에 `<group gid="media_rw"/>` 추가). `com.lge.ivi.xml` 등 7종은 `<library>` 선언.
→ **`K3_PLATFORM_XML_VS_AOSP_API17=IDENTICAL_EXCEPT_1_LINE`**.

**중요 — `INSTALL_PACKAGES`/`DELETE_PACKAGES`의 `uid=shell` 부여는 AOSP 표준이며 K3 OEM 추가가 아니다**
(`K3_SHELL_INSTALL_PERMISSION_ORIGIN=AOSP_STANDARD_NOT_OEM`, AOSP L140/L143 ↔ K3 L141/L144).
이 값은 **`adb shell` 세션에서만 의미**가 있고 **ADB 활성·인증을 전제**한다 →
**`KR_ADB_ACCESS_POLICY=UNKNOWN` 변경 없음**. "ADB 없이 설치 가능"으로 승격하지 않는다(승인 §1 취지).

**신규 증거 ② — `IEngineerManager` 서비스 구현체 실재(EM-3 최대 미지점 해소).**
`IviServer.apk`의 **`H`가 `com.lge.ivi.engineer.IEngineerManager$Stub`을 상속**하며
`ServiceManager.addService("com.lge.ivi.engineer.EngineerManager", p0)`로 **Binder 서비스 등록**.
`EngineerModeJNI`·`DiagnosisJNI`를 인스턴스화. APK 신원 `sharedUserId="android.uid.system"` · SDK 17.
→ **`ENGINEERMODE_SERVICE_IMPL_LOCATION=IviServer.apk / com.lge.ivi.server.H`** 신규.
**EM-3의 `ENGINEERMODE_SERVICE_IMPL_IN_ASSETS=NOT_PRESENT`는 "선별 84개 한정"으로 유지**하며,
**클래스명 0건이 구현체 부재의 증명이 아니었음이 실증됐다**(승인 §1-5·§1-6).
`IEngineerManager$Stub`의 `enforceCallingPermission` 계열 **0건**은 **앱 계층 관찰**일 뿐이며
Binder 신원·SELinux·네이티브 검사는 **범위 밖** → **`ENGINEERMODE_ADB_RUNTIME_FUNCTION=UNVERIFIED` 유지**.
접근 통제 우회 절차는 **도출·기록하지 않는다**(AGENTS.md §11).

**신규 증거 ③ — `getSWVersion()`은 IPC 값을 그대로 반환한다.**
`ConfigurationManager.getSWVersion()`은 `IConfigurationManager.getConfigValue(["5","2"])`의
**첫 원소를 가공 없이 반환**하며, 실패 시 **`"SW"`**를 반환한다(`build.prop` 직접 읽기 아님).
K3 `build.prop`은 `ro.lge.sw_version=XX.KOR.SOP.00.061` · `ro.lge.fw_version=XX.KOR.SOP.00.250114`로
**둘 다 `SOP` 포함** — `isSOPVersion()`이 `true`가 되는 **문자열 형태를 실제 보유**한다.
단 **국내 반환값은 `UNVERIFIED`**(`KR_GET_SW_VERSION_RETURN_VALUE=UNVERIFIED`)이며
`config_caroption.db`의 `[5][2]` 키 대응은 **미확인**이다.

**K3 `build.prop` ↔ 국내 로그 교차 일치:** SDK 17 · 4.2.2 · JDQ39 · release-keys · `koecn` ·
`TCC893X_EVM` · host `LGEAVCAVN04V` · 빌드일 `20250114` **전부 일치**.
**단 커널 배너 11:01:57 vs 11:02:41(44초 차) = 별도 빌드** →
**`K3_BUILD_PROP_VS_KR_LOG_IDENTITY=BUILD_SYSTEM_MATCH_BINARY_UNVERIFIED`**.

**Baseline 재활용 확정(승인 §2):** 7개 필드 전부 `USER_VERIFIED`로 **재사용**. `docs/BASELINE.md`와 일치.
**"Baseline 활용 불가" 결론은 성립하지 않는다.** `KR_DISPLAYED_SW_VERSION=USER_VERIFIED` 신규.

**판정 키 승격(EM-3 원문 미수정):** `DEODEX_MEANING_RESTORATION`
`NOT_RECOVERED → COMPLETENESS_UNVERIFIED`(승인 §1-4). "복원 실패"가 아니라 **"완전성 미검증"**이며,
EM-4 §6이 그 실례(제어흐름은 복원, 반환값 내용은 IPC 의존).

**상태 변경 없음:** `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
`VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` · `VEHICLE_FIRMWARE_MODIFICATION=NO_GO` ·
`KR_APK_INSTALL_PATH=NOT_CONFIRMED` · `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `KR_ADB_ACCESS_POLICY=UNKNOWN` ·
`KR_NORMAL_BOOT_BUILD_TYPE=UNVERIFIED` · `ENGINEERMODE_BINARY_IDENTITY=UNVERIFIED` ·
`K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` 유지.

#### EM-4 리뷰 필수 정정 9건 (2026-12-14 `APPROVED_WITH_REQUIRED_CORRECTIONS`)

> **EM-4 RESULT 원문·`EM-4-SHA256.txt`는 수정하지 않는다.** 정정은 **장기 문서 해석 범위 한정**으로만 반영한다.

| # | 정정 | 반영된 해석 |
|---|---|---|
| **1** | 용량 비율 ≠ 연구 완료율 | **10.41%는 "파일 용량 확보율"일 뿐 연구 진행률이 아니다.** 연구 완료율은 **미정의**(정량 지표 없음) → `K3_RESEARCH_COMPLETION_PERCENT=NOT_DEFINED` |
| **2** | 파일 확보 ≠ 코드 분석 | `K3_FILE_ACQUISITION_SCOPE`(확보)와 `K3_CODE_ANALYSIS_SCOPE`(분석)를 **분리**. `/framework` 71/71 확보 ≠ 71개 전부 분석. 실제 **deodex·판독된 것은 일부**(Setting 862·AllMenus 544·Launcher 461·Launcher2 733·`com.lge.ivi` 2,815 등) |
| **3** | `/app` 미선별 ≠ 미분석 | **`K3_APP_UNSELECTED_COUNT=175`**(추출 안 됨) vs **`K3_APP_UNANALYZED_COUNT`**(추출됐으나 미분석). 175는 **전부 '미선별'**이며 '분석 시도 후 실패'와 다르다 → `K3_APP_SCOPE_CLASSIFICATION=UNSELECTED_NOT_ANALYZED_NOT_FAILED` |
| **4** | API17 대조 이미지 출처 명시 | 출처는 **BC250 `tools/system-images/android-17/default/armeabi-v7a/…/system.img`** — **Google 공식 SDK Manager 배포 API17(4.2.2) 시스템 이미지**. 무결성은 **자체 계산 SHA-256 미기록**(EM-4에서 재해시 미수행) → `AOSP_API17_REFERENCE_PROVENANCE=OFFICIAL_SDK_IMAGE / SHA256_NOT_RECORDED_IN_EM4` |
| **5** | platform.xml 비교 결론 한정 | 결론은 **"그 두 파일(10,569 B K3 vs 10,536 B AOSP API17 default/armeabi-v7a) 비교 범위"**에 한정. **다른 API17 변형(x86 등)·국내 CK `platform.xml`에는 적용되지 않는다** → `PLATFORM_XML_COMPARISON_SCOPE=THOSE_TWO_FILES_ONLY` |
| **6** | 커널 배너 차 ≠ 전체 시스템 차 | **배너 44초 차는 커널 빌드 시각 차이**이며, **전체 시스템 바이너리 상이의 증거가 아니다**. 확정된 것은 **별도 빌드 실행**뿐 → `KERNEL_BANNER_DELTA=SEPARATE_BUILD_CONFIRMED` / `FULL_SYSTEM_BINARY_DIFF=UNVERIFIED` |
| **7** | Java 구현체 ≠ JNI 동작 | `H extends IEngineerManager$Stub`는 **Java(Binder 서비스) 계층 확인**이다. `EngineerModeJNI`·`DiagnosisJNI`의 **네이티브 함수 본문·실제 동작은 미확인** → `ENGINEERMODE_SERVICE_IMPL=JAVA_LAYER_CONFIRMED` / `ENGINEERMODE_JNI_BEHAVIOR=UNVERIFIED` |
| **8** | K3↔CK 프레임워크 계층 구분 | `build.prop` 속성 일치는 **프레임워크/빌드 시스템 계층** 비교다. **JAR·ODEX 바이트 동일성은 미검증**(313 B 스텁 29개·코드는 `.odex`) → `K3_CK_MATCH_LAYER=BUILD_SYSTEM_AND_FRAMEWORK_LAYOUT` / `K3_CK_BINARY_IDENTITY=UNVERIFIED` |
| **9** | 신규 증거 5건 vs 핵심 3건 관계 | **5건 = 전체 발견 목록**, **3건 = 최종 목표(자체 APK 실행)에 직결되는 핵심**. 5건 중 `/etc/permissions` 13 XML → 핵심①, `IviServer` 구현체 → 핵심②, `getSWVersion()` → 핵심③이며, **`build.prop` 일치·`/vendor`·`/lib/modules`는 보조 증거**로 핵심에 포함되지 않는다 → `EM4_EVIDENCE_COUNT_TOTAL=5` / `EM4_EVIDENCE_COUNT_CORE=3` |

```
K3_RESEARCH_COMPLETION_PERCENT      = NOT_DEFINED
K3_FILE_ACQUISITION_SCOPE          = 84/744 정규파일(11.3%) · 용량 10.41%
K3_CODE_ANALYSIS_SCOPE             = ACQUIRED_SUBSET_DEODEXED_ONLY
K3_APP_UNSELECTED_COUNT            = 175
K3_APP_SCOPE_CLASSIFICATION        = UNSELECTED_NOT_ANALYZED_NOT_FAILED
AOSP_API17_REFERENCE_PROVENANCE    = OFFICIAL_SDK_IMAGE
AOSP_API17_REFERENCE_SHA256        = NOT_RECORDED_IN_EM4
PLATFORM_XML_COMPARISON_SCOPE      = THOSE_TWO_FILES_ONLY
KERNEL_BANNER_DELTA                = SEPARATE_BUILD_CONFIRMED
FULL_SYSTEM_BINARY_DIFF            = UNVERIFIED
ENGINEERMODE_SERVICE_IMPL          = JAVA_LAYER_CONFIRMED
ENGINEERMODE_JNI_BEHAVIOR          = UNVERIFIED
K3_CK_MATCH_LAYER                  = BUILD_SYSTEM_AND_FRAMEWORK_LAYOUT
K3_CK_BINARY_IDENTITY              = UNVERIFIED
EM4_EVIDENCE_COUNT_TOTAL           = 5
EM4_EVIDENCE_COUNT_CORE            = 3
```

---

### APK-4 자체 APK 실행 가능성 — K3 미분석 자산·호환성·공존 조건 — `COMPLETED` (2026-12-14)

승인 §3~§7 범위. **PC 읽기 전용 정적 분석만(BC250 SSH · `debugfs` ro) · 신규 deodex 0 · 재추출 0 · Guest 0 · QEMU/Hybrid 0 · 실차 0 · 외부연락 0 · 비용 0원 · 신규 다운로드 0 · commit 0 · 원본 무수정.**
상세 원문 `handoff/APK-4-RESULT.md` · 무결성 `handoff/APK-4-SHA256.txt`. **EM-1~EM-4 원문 미수정.**

**§5-A 4분리 확정** — `/framework` 71/71 **확보**이나 **deodex·판독은 부분집합**(`K3_CODE_ANALYSIS_SCOPE=ACQUIRED_SUBSET_DEODEXED_ONLY`).
`/app` **미선별 175**는 **'미선별'**이며 '분석 실패'가 아니다(`K3_APP_SCOPE_CLASSIFICATION=UNSELECTED_NOT_ANALYZED_NOT_FAILED`).
**용량 10.41%는 연구 완료율이 아니다**(`K3_RESEARCH_COMPLETION_PERCENT=NOT_DEFINED`).

**신규 증거 ① — 자체 앱 호환성의 결정 표면은 `tablet_core_hardware.xml`이다.**
활성 `<feature>`는 **6개뿐**: location · bluetooth · touchscreen · multitouch · multitouch.distinct · **screen.landscape**.
`wifi` · `microphone` · `camera` · `screen.portrait` · `telephony` · `sensors`는 **선언되지 않았다**(AOSP 기본 주석 유지).
→ **`<uses-feature android:required="true">`로 선언한 앱은 설치 필터링 대상**이며,
**`required="false"` 또는 `<uses-feature>` 0건이면 이 게이트를 통과**한다(`apps/avn-shell`은 0건).
`K3_FEATURE_SURFACE_ACTIVE=6`.

**신규 증거 ② — 순정 Home·AllMenus에는 일반 앱 열거 호출이 0건이다.**
`Launcher`(461 smali) `queryIntentActivities` **1건은 `CheckIntent.isIntentAvailable` 정의부뿐**이고 **호출자 0건**.
`AllMenus`(544 smali)는 `queryIntentActivities`·`getInstalledApplications`·`getInstalledPackages` **전부 0**.
→ **설치만으로 순정 런처에 아이콘이 생기지 않는다**는 판정을 **정적 근거로 확정**(`THIRD_PARTY_APP_LAUNCHER_EXPOSURE=NOT_FOUND_IN_SCOPE` 재확인).

**신규 증거 ③ — `MenuAddCheck`는 "제3자 앱 차단" 장치가 아니다.**
`Utils.MenuAddCheck`는 **두 오버로드**(13인자·16인자)로 이루어진 **OEM 패키지/액션 문자열 `equals` 체인**(**고유 20종 / 비교 41회**)이며,
불일치 시 기본 흐름으로 통과한다. 호출 지점은 `AppListItemModel`·`AppList` **2개 파일 7곳**이다.
즉 **`K3_MENU_GATE_PURPOSE=OEM_OPTION_FILTER_NOT_THIRD_PARTY_BLOCK`**,
**`ARBITRARY_PACKAGE_MENU_INSERTION=NOT_BLOCKED_BY_MENUADDCHECK`**.
**막는 것은 "열거 부재"이지 "필터"가 아니다.** 기존 "OEM 고정 메뉴" 판정의 **정확한 원인 규명**이다.

**신규 증거 ④ — 수동 삽입 경로는 실재한다.**
`DBHelper`의 `home_all_menu` 테이블에 **`listPackage TEXT` 컬럼** 존재, DB는 **`homelcn.db`**(**`/data`는 SYST에 없음 → 미확보**).
`MyMenu.apk`(**2,585,858 B**)의 Activity **5종**: `MyMenuActivity` · **`MymenuAddActivity`** · `MyMenuMoveActivity` · `MyMenuDeleteActivity` · `WebManualActivity`.
`sharedUserId` 없음, `uses-library` = `com.lge.btserver` 1건, `uses-permission` 18건(`STATUS_BAR` 계열 포함).
**`MYMENU_MENU_EDIT_PATH=Activity_5종_PRESENT`** / **`MYMENU_CODE_ANALYSIS=NOT_DEOEXED_UNANALYZED`**(후보 목록 원천 **미분석**).

**신규 증거 ⑤ — `platform.xml`은 `protectionLevel`을 담지 않는다 (APK-1 전제 정정).**
`/etc/permissions` **15종** 전문 판독 결과 **`<permission>` protectionLevel 0건**(`assign-permission` 65 · `<library>` 2만,
`tablet_core_hardware.xml`의 `<feature>`는 **11행 중 활성 6 / 주석 5**).
**protectionLevel 정의는 `framework-res.apk`의 `AndroidManifest.xml` 소관** →
**`APK1_PERMISSIONS_XML_PROTECTIONLEVEL_PREMISE=CORRECTED`**, APK-3 §2 **S1의 입력에 `framework-res.apk` 추가 필요**.

**호환성 표면 실측:** `ro.sf.lcd_density=160`(mdpi) · `ro.opengles.version=131072`(GLES2) ·
`dalvik.vm.heapsize=256m` · `locale=ko_KR` · `persist.sys.usb.config=`**`iap2,ncm`**(**ADB 미포함**) · `/lib/hw` **18항목**.
`OEM_LIBRARY_DECLARATION=COMPLETE(8종)` / **`OEM_LIBRARY_LINK_RUNTIME=UNVERIFIED`**(JAR는 **313 B 스텁 29개**, 코드는 `.odex`).
`uses-library` 실사용 = **LGE 26/93 · 비LGE만 2/93 · 미선언 65/93 · 다중 9/93** → **OEM 라이브러리는 선택 사항**, 자체 APK는 **선언 불필요**.

**공존 조건(질문 4 답):** **자동 노출 없음 · 수동 추가 경로만 존재.** ① `MyMenu`로 `home_all_menu` 항목 추가(후보 원천 미분석)
② `am start` 직접 실행(플랫폼 표준·런타임 미검증) ③ `uses-feature` `required=false` ④ mdpi·landscape·800×480 UI 전제.

**국내 자료 없이 불가(§5.3):** ① 서명 신뢰 정책(**`framework-res.apk` 필요**) ② 설치 경로 ③ 실행 경로 ④ 국내 `lcd_density`
⑤ 국내 feature 표면 ⑥ ADB 유효 정책 ⑦ 실행 성공 자체.

**상태 변경 없음:** `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
`VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` · `VEHICLE_FIRMWARE_MODIFICATION=NO_GO` ·
`KR_APK_INSTALL_PATH=NOT_CONFIRMED` · `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `KR_ADB_ACCESS_POLICY=UNKNOWN` ·
`KR_APPLICATION_LAUNCH_PATH=NOT_CONFIRMED` · `OEM_RUNTIME_COMPATIBILITY=UNVERIFIED` · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED`.
**APK-4 상태**: `APPROVED_WITH_REQUIRED_CORRECTIONS` (2026-12-14). 자체 정정 10건·필수 한정 10건은
`handoff/APK-4-CORRECTIONS.md`에 분리 기록(**APK-4 원문·해시 무수정**).

---

### EM-5 Engineering Mode 메뉴 구조·진단 경로·3차종 비교 — `COMPLETED` (2026-12-14)

상세 원문 `handoff/EM-5-RESULT.md` · 무결성 `handoff/EM-5-SHA256.txt`. **EM-2·EM-3·EM-4·APK-4 원문 미수정.**

**메뉴 라우팅 확정(EM-5A):** `Engineering.smali`의 `onItemClick` → **`W()`/`X()`/`Y()`/`Z()` 4개 디스패처**
+ `U()` 메뉴 구성. **메뉴 항목 30개** 전수 매핑. `Diagnosis`만 **Activity가 아니라 broadcast**
(`com.lge.ivi.action.diagnosis` / `eur_diagnosis`). `Android Setting`은
**`getLaunchIntentForPackage("com.android.settings")`** 로 외부 앱 실행.
메뉴 표시는 **모드 12종(0~11)** 으로 게이트되며, **`ENG_MODE_EU_DEALER`(6)만 리소스 ID 8개**로 구성.

**진단 계층 분리 확정(EM-5B):**
① `Engineermode` = 메뉴·broadcast **발신** ② `Diagnosis.apk`(`com.lge.ivi.diagnosis` **32클래스**) = **표시**
(`Diagnosis` GridView / `Diagnosis_EUR` 파일 저장) ③ `ForcedDiagnosis.apk`(`com/lge/ivi/forceddiagnosis` **13클래스**) = **USB 강제**
④ **framework**(42클래스) = **`DTCCode$Internal` 62코드 + `DiagnosisManager` Binder 4경로**.
**동일 패키지명 `com.lge.ivi.diagnosis`가 APK와 framework 양쪽에 존재**한다.

**DTC 62개 = AVN 하드웨어 자가진단**(B28 24 + B29 16 + B39 22 — 스피커/안테나/AMP/CAN/전원/팬).
**차량 ECU DTC와 별개 체계**이며 MICOM/ECU 금지 원칙과 충돌하지 않는다
→ `DTC_SCOPE=AVN_HARDWARE_SELF_TEST_ONLY`.

**`Dealer DTC` 판정:** `title_dealer_dtc`(`0x7f070024`)는 **정의만, 코드 사용 0건**.
`dtc_*` 14개도 미사용. 그러나 **framework에 `readDealerRequest` 경로 실재** →
**"기능 부재"가 아니라 "국내 UI 미노출"**
→ `DEALER_DTC_FUNCTIONAL_CHAIN=PRESENT_IN_FRAMEWORK` / `DEALER_DTC_UI_EXPOSURE_KR=NOT_FOUND_IN_OBSERVED_SCOPE`.

**3차종 비교(EM-5C):** **K3만 `CODE_CONFIRMED`**. AvanteAD=`NOT_FOUND_IN_OBSERVED_SCOPE`,
Stinger=`UNVERIFIED` → `THREE_VEHICLE_FULL_COMPARISON=NOT_ACHIEVABLE_WITH_OBSERVED_ASSETS`.
`MENU_NAME_EQUALITY_IMPLIES_BINARY_IDENTITY=FALSE` (이름 유사 ≠ 동일 바이너리).

**상태 변경 없음:** `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
`VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` · `VEHICLE_FIRMWARE_MODIFICATION=NO_GO` ·
`KR_*` 키 전부 유지.
**EM-5 상태**: `COMPLETED_WAITING_FOR_USER_REVIEW`.

---

### APK-5 MyMenu 정적 분석·권한 모델·93 APK 집계 — `COMPLETED` (2026-12-14)

상세 원문 `handoff/APK-5-RESULT.md` · 무결성 `handoff/EM-5-SHA256.txt`(공용).

**MyMenu(APK-5A):** `MyMenu.odex` 661,640 B → dex 582,468 B → **494클래스**
(`com.lge.ivi.mymenu` **180** + `android.support.v4` 140). 오류 140건은 **전부 support.v4**
(`MYMENU_DEODEX_ERRORS=140_ALL_IN_SUPPORT_V4`).

**MyMenu는 일반 런처가 아니다:**
① 앱 소스 = **고정 `DataEnum` 52리터럴**(`com.lge.*` 45 · `com.lgcar.*` 1 · `com.hkmc.*` 1 · 내비탭 5),
**제3자 0건** ② `getInstalledApplications`/`queryIntentActivities`/`getInstalledPackages` **0건**
③ DB는 **빈 테이블 생성**(`DBHelper.onCreate` INSERT 0건) + 코드 상수 시드
④ `insertMenuItem` **3곳 전부 DB read→편집→재기록** ⑤ `exported=true` **0건**, `sharedUserId` **없음**
→ `MYMENU_IS_GENERIC_LAUNCHER=FALSE` / `MYMENU_THIRD_PARTY_INSERT_PATH=NOT_FOUND_IN_OBSERVED_SCOPE`.

**권한 모델(APK-5B):** `framework-res.apk` AXML을 **자체 파서로 판독**(신규 다운로드 0) →
**`<permission>` 200건**. protectionLevel **NORMAL 29 · DANGEROUS 47 · SIGNATURE 62 ·
SIGNATURE_OR_SYSTEM 1 · SIG|SYS 51 · SIG|SYS|DEV 10**.
**`INSTALL_PACKAGES`·`DELETE_PACKAGES`=`0x12`(SIGNATURE|SYSTEM)** → **일반 앱 선언만으로 획득 불가**.
**`framework-res`에 `com.lge.*` 커스텀 권한 0건** → `OEM_CUSTOM_PERMISSION_LOCATION=UNVERIFIED`.
`avn-shell` = **권한 0 · 라이브러리 0 · API17/17**.

**93 APK 집계(APK-5C):** **`uses-library` 28/93**(미선언 **65/93**) · **`uses-feature` 6/93**.
`com.lge.btserver` **13 APK** 의존(Launcher·MyMenu 포함). feature 3종 =
`live_wallpaper` 3 · `camera` 2 · `glEsVersion 2.0` 1. **APK-4 수치(65/93·26/93·2/93) 재현 확인**.

**상태 변경 없음:** `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
`VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` · `VEHICLE_FIRMWARE_MODIFICATION=NO_GO` ·
`KR_*` 키 전부 유지.
**APK-5 상태**: `APPROVED_WITH_REQUIRED_CORRECTIONS` (2026-12-14) → 정정 11건 완료
(`handoff/EM-5-APK-5-REVIEW-CORRECTIONS.md`, **원문·해시 무수정**).

---

### EM-5 / APK-5 리뷰 필수 정정 — `COMPLETED` (2026-12-14)

상세 `handoff/EM-5-APK-5-REVIEW-CORRECTIONS.md` · 무결성 `handoff/APK-5-SHA256.txt`.
**EM-5·APK-5·APK-4-CORRECTIONS 원문과 해시 전부 무수정**(재측정 일치).

**주요 정정 4건** (판정이 실제로 바뀐 것)

| # | 정정 | 기존 → 정정 |
|---|---|---|
| **RC-03** | `Dealer DTC` 국내 UI 미노출 | `NOT_FOUND_IN_OBSERVED_SCOPE` → **`UNVERIFIED`** (판정 **철회**) |
| **RC-06** | MyMenu `exported` | "명시 0건 = 노출 최소" → **암묵 exported=true 8개 / false 4개** |
| **RC-07** | deodex 오류 귀속 | "140 전부 support.v4" → **mymenu 110 + support 30, 66메서드 본문 치환** |
| **RC-11** | `/etc/permissions/` | "내용 미추출" → **APK-4 15종 전문 판독 재사용** |

**나머지 정정**: RC-01 메뉴 30개는 **단일 dex 기준 전수**(교차 APK·런타임 제외) ·
RC-02 진단 4산출물 **식별 완료이나 구현 완전성 미달(5건 미확인)** ·
RC-04 **L1~L4 4계층 분리**(문자열/코드참조/UI구현/실제표시) ·
RC-05 MyMenu 등록 불가는 **`NOT_ESTABLISHED`** · RC-08 `e1.err` **1,048행 = 44건** ·
RC-09 OEM 권한은 **조사한 2개 표면 한정** · RC-10 3차종은 **관측 비교만 부분 가능**.

**DTC Check / Diagnosis**: `DTC_CHECK_DIAGNOSIS_EQUIVALENCE = UNVERIFIED` **유지**.
K3에 `DTC` 문자열 **0건**, `dtc_*` **13개는 `R$string` 필드명**(리터럴 0). 양방향 확정 금지 —
`MENU_NAME_DIFFERENCE_IMPLIES_FUNCTIONAL_DIFFERENCE = FALSE` 신규 명시.

**macOS 대소문자 충돌**: `ivi.mymenu` 180 → 159(**21 손실**)는 **하위 트리 한정**이며,
**전체 트리는 494 → 162(332 손실)**. BC250 `/tmp`에 원본 존재하고 **보존 디렉터리도 이후 생성 완료**
(`analysis/k3-mymenu-diagnosis-20261214/`, **1,666 파일** — 아래 "산출물 보존" 블록),
**입력 odex가 `research/`에 있어 재생성 가능**. 관리 원칙을 AGENTS.md §10에 **최소 반영**.

**APK 연구 상태 6항목 분리**: ①설치 호환성 `FAVORABLE_SURFACE` ②설치 권한 `REQUIRES_SIGNATURE_OR_SYSTEM`
③런처 자동 노출 `NOT_ESTABLISHED` ④Activity 실행 `PARTIALLY_FAVORABLE`
⑤OEM Framework `AVAILABLE_IF_DECLARED` ⑥국내 적용성 `UNVERIFIED`. **서로 독립 조건**.

**상태 변경 없음:** `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
`VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` · `VEHICLE_FIRMWARE_MODIFICATION=NO_GO` ·
`KR_*` 키 전부 유지. **신규 분석 착수 0** · commit/push 0.


### EM-5 / APK-5 최종 판정 정정 및 산출물 보존 — `COMPLETED` (2026-12-14)

상세 `handoff/EM-5-APK-5-FINAL-CORRECTIONS.md` · 무결성 `handoff/APK-5-SHA256.txt` §6.
사용자 승인 `APPROVED_WITH_MINOR_CORRECTIONS`. **신규 연구 ID 없음**.
신규 대규모 복원 **0** · 전체 이미지 재분석 **0** · 신규 deodex **0** · commit **0**.

**확정 상태 키**

```
DTC_CHECK_DIAGNOSIS_EQUIVALENCE   = UNVERIFIED
DTC_CHECK_IN_K3_SCOPE             = NOT_FOUND_IN_K3_ENGINEERMODE_SCOPE
DTC_CHECK_ABSENT_FROM_K3_SYSTEM   = NOT_ESTABLISHED
DTC_CHECK_NAVIGATION_AFFILIATION  = INFERRED
DTC_CHECK_MENU_LEVEL              = INFERRED
MYMENU_DEODEX                     = PARTIAL
MYMENU_CODE_COMPLETENESS          = UNVERIFIED
MYMENU_THIRD_PARTY_APP_SUPPORT    = NOT_ESTABLISHED
PHOTO_ORIGINAL_VERIFICATION       = NOT_PERFORMED
ACTIVITY_LAUNCH                   = RUNTIME_UNVERIFIED
CAUSE_OF_494_VS_162_DELTA         = UNDETERMINED
```

**DTC Check 판정 한정 (중요)**
- 미발견은 **Engineermode 코드 범위 한정**이며 **K3 전체 시스템 부재를 뜻하지 않는다**.
- 내비 APK `HKMC_Navi_GEN5_LGE_ExSL.apk`(998,715 B + `.odex` 4,503,552 B)가 K3 `/system/app`에 **실재**하고,
  매니페스트가 `com.hkmc.intent.action.ACTION_NAVI_ENGINEERING` · `com.android.Eng.LogSetting`을 **수신**한다
  (수신자 `.message.NaviBroadcastRecevier`). → 내비 소속 가능성 **`INFERRED`**.
- **한계**: 내비 APK 내부 `DTC` 구현 **미조사**, 사진 원본 검증 **미수행**, 관측 메뉴 계층은 **서술 순서 기반**.
- **금지 표현**: "확정" · "증명" · "동일 기능".

**MyMenu deodex `PARTIAL` — 계측 정정 (이전 수치 대체)**

| 측정 | 값 |
|---|---|
| `deodex.err` 메서드 레코드 | **140** |
| 치환 마커(`Replaced unresolvable`) | **2,812회** |
| 마커 보유 파일 | **57** |
| **치환된 메서드** | **140** (com/lge 108 + support 32) |

> 이전 기록의 "**66메서드 / 39파일**" 및 "mymenu 110 + support 30"은 **계측 방식 차이로 대체**한다.
> 보존본에서 메서드 단위로 재측정한 값이 위 표다. **본문이 `throw v0`로 대체된 140개 메서드는
> 동작·분기·반환값 판단 불가** → `MYMENU_DEODEX=PARTIAL`, `MYMENU_CODE_COMPLETENESS=UNVERIFIED`.

**`exported` 4계층 분리**: L1 명시 **0건** · L2 API17 기본값 true **8** / false **4** ·
L3 Activity 5 + Receiver 7 = **12** · L4 런타임 접근 **미검증**. **계층 혼용 금지.**

**산출물 보존 (BC250)**
```
경로 : analysis/k3-mymenu-diagnosis-20261214/
구성 : evidence/menu/smali-mymenu2(494) + diagnosis/smali-diagnosis(341) + smali-forced(323) + deodex(14)
총계 : 1,666 파일 / SHA256SUMS.txt = e7f288c23bfe5a04a72366e2eae923ef937f3fd5753af62106d39fc6ea2cebf2
대조 : 원본 → 보존본 1,666/1,666 일치 · 불일치 0 · 누락 0
원본 : /tmp mtime·size·파일수 불변 (18:42:51 / 18:50:07 / 18:50:08)
```
**Mac 사본 ≠ BC250 산출물.** 현재 로컬 트리에 `mymenu`/`diagnosis` smali **0개**이므로
**`494 → 162` 차이 원인은 `UNDETERMINED`** — **대소문자 충돌로 단정하지 않는다**
(`COPY_SCOPE_RECORDED=FALSE`, `CASE_COLLISION_IS_SOLE_CAUSE=NOT_ESTABLISHED`).

**상태 변경 없음:** `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
`VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` · `VEHICLE_FIRMWARE_MODIFICATION=NO_GO`.

### NAV-1 — K3 내비 APK 정적 분석 (DTC Check / Diagnosis 관계) — `COMPLETED` (2026-12-14)

상세 `handoff/NAV-1-RESULT.md` · 무결성 `handoff/NAV-1-SHA256.txt`.
PC 읽기전용 정적 분석. **실차 0 · 인증정보 0 · 우회 0 · 다운로드 0 · 비용 0원 · commit 0 · 신규 도구 0**.

**자료 확보**: `selected/app`에 내비 APK 실물 부재 → 원본 이미지 `SYST_stock.img`(`-r--------`)
`debugfs -R "dump"` **읽기전용 추출**. 이미지 쓰기 0.
**복원**: ODEX 036 `dexOff=40`/`dexLen=4,369,524` → `dex\n035` → baksmali 2.5.2 `--api 17`
**3,034 smali / stderr 0줄 / `Replaced unresolvable` 0건**. APK 내 `classes*.dex` **0개**.
`Diagnosis.odex` 재추출 `4955c932…` = 기존 분석본 **바이트 일치**.

**핵심 발견 (`CODE_CONFIRMED`)**
- `com/lge` **2,818개 중 2,815개(99.9%)가 framework `com.lge.ivi.odex`(2,815클래스) 사본**.
- 내비 고유 코드 `com/mnsoft` **190개**, **그 안에 `DTC` 참조 0건**.
- `com/lge/ivi/diagnosis` **42클래스 포함** — 클래스 집합은 framework와 동일(**교집합 42/42**),
  **바이트 동일 32 / 미확립 10**. 미확립 10건은 **행수·명령 수가 양측 동일**하고 차이는 `invoke-virtual`
  대상 클래스 표기(`Binder->attachInterface`, `HashMap->put`)에 국한된 **디스어셈블러 해석 차이**다.
  `#disallowed odex opcode` 잔재는 **양측 0건**. ※ 종전 "6/36" 부기는 framework 트리 오지정 오측정이었다.
- **진단 패키지 UI 클래스 0개**(Activity/View 없음) → `NAV_DIAG_UI_CLASSES=0`.
- `onReqNaviMenu(I)`: `0x8` → **"Navi Engineering is requested!"**(`:sswitch_c2`, **지역 게이트 없음**).
- `0x61` DealerMode: **`KR(0x64)` → `0x6a` `DealerMode_simple`** / `EU(0x67)`·`AU(0x6a)` → **`0x69`**.
- `ACTION_NAVI_ENGINEERING` 매니페스트 **선언만**, **코드 0건**. `com.android.Eng.LogSetting`은
  `intArray[0xE]` 0/1 → `setLogPrint_State` **로그 레벨만**.
- `uses-library` **0건**, 네이티브 2개뿐, **`/lib` 297 `.so`에 내비 엔진 없음**
  (`debugfs` 재측정: 310 엔트리 = dir **9** + 일반파일 301 = `.so` **297** + 비`.so` **4**).
- **`DTC Check` 라벨: 코드 0 + `resources.arsc` 0**(문자열 풀 748건 파싱, `DTC`/`DIAG`/`DEALER`/`ENGINEER` 0). DTC 표는 완비 —
  `$Internal` **62**(B28 24+B29 16+B39 22, 배열 `0x3e`) · `$External` **20** · `$DealerMode` **38상수/52매핑**.

```
DTC_CHECK_DIAGNOSIS_EQUIVALENCE   = UNVERIFIED            (유지)
DTC_CHECK_IN_K3_SCOPE             = NOT_FOUND_IN_K3_ENGINEERMODE_SCOPE (유지)
DTC_CHECK_NAVIGATION_AFFILIATION  = INFERRED              (유지 — 승격 근거 없음)
DTC_CHECK_LABEL_IN_NAV_APK        = NOT_FOUND_IN_SCOPE
NAV_DTC_INFRASTRUCTURE            = FRAMEWORK_COPY_PRESENT (클래스 집합 2,815/2,815)
NAV_FRAMEWORK_COPY_BASIS          = CLASS_SET_CONFIRMED
NAV_BYTE_IDENTICAL_32             = REPRODUCED        (동일 32 / 미확립 10)
NAV_DIAG_BYTE_UNRESOLVED_COUNT    = 10   (invoke 표기 차이 — 기능 차이 아님)
FRAMEWORK_BINARY_IDENTITY         = UNVERIFIED
FRAMEWORK_SEMANTIC_EQUIVALENCE    = UNVERIFIED
ODEX_RESIDUE_BIAS                 = NONE_OBSERVED
NAV_OWN_DTC_REFERENCES            = 0     /  NAV_DIAG_UI_CLASSES = 0
DTC_SCOPE                         = AVN_HARDWARE_SELF_TEST_ONLY
NAV_ENGINEERING_VIEW_ID           = 0x08 / 0x69 / 0x6a    (요청만, 렌더링 미확인)
ACTION_NAVI_ENGINEERING           = DECLARED_NOT_HANDLED_IN_APK
NAV_REGION_VALUES                 = KR 0x64 / EU 0x67 / AU 0x6a / MES 0x69
```

**해석 경계**: 내비 진단 표면은 **앱 자체 진단이 아니라 AVN 하드웨어 공통 진단**이며 42클래스는
framework API 사본. `Diagnosis.apk`(`com.lge.ivi.diagnosis` **32클래스**, GridView UI)와 **공통 파일 0 = 상호 보완 계층**.
일반 진단 화면의 UI 주체는 **`Diagnosis.apk`의 `Diagnosis` Activity + `GrideViewAdapter`(`BaseAdapter`)** 로 확인됐다
(2026-12-15, ODEX `class_defs` 343 / pkg 32). 내비 APK에는 **렌더링 코드·리소스 0**이다.
따라서 `0x69/0x6a` 뷰가 DTC를 그릴 **가능성**은 남지만, 그 주체는 **내비 APK가 아니다** →
`DTC_CHECK_NAVIGATION_AFFILIATION=INFERRED` 유지. "확정"·"증명"·"동일 기능" **금지**.

**정정 부기 우선**: NAV-1 수치·비교 기준은 `handoff/NAV-1-CORRECTIONS.md`(§3, §9)가 우선한다.
과거 문서에 남은 `B28xx 38 + B39xx 24`, `32 클래스`, `9단위`, `13 dirs` 표기는 **정정 이전 기록**이며,
최신 판정은 정정 부기를 따른다. `바이트 동일 32`는 **재측정 재현**되어 **원 표기 유지**다(미확립 10건은 invoke 표기 차이).
승인 원본(`EM-5-RESULT.md` 등)은 **무수정 보존**한다.

**보존(BC250)**: `analysis/k3-navi-diagnosis-20261214/` **59 파일 / 15 MB**, `SHA256SUMS.txt` `347eb1f7…`,
`smali-navi-diagnosis/` 42 + `notes/` 5.
**상태 변경 없음**: `VEHICLE_*` NO_GO · `KR_*` 유지 · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED`.


### PLATFORM-1 / SYSTEM-1 / CROSS-REVIEW — Gen5 플랫폼 비교 전환 — `COMPLETED_WITH_LIMITATIONS` (2026-12-15)

상세 `handoff/PLATFORM-1-RESULT.md` · `handoff/SYSTEM-1-RESULT.md` · `handoff/CROSS-REVIEW-RESULT.md` ·
무결성 `handoff/PLATFORM-1-SHA256.txt`.
**NAV-1은 사용자 승인으로 `CLOSED_WITH_LIMITATIONS` 종료**(추가 정정·재측정·반복 분석 요구 없음).
**Guest 0 · 빌드 0 · 다운로드 0 · 실차 0 · 외부 연락 0 · 인증정보 0 · 우회 0 · 비용 0원 · commit 0.**

**PLATFORM-1 핵심 — 22차종 매핑표 전수 재파싱 (`OEM_BINARY_STRING`)**

| Platform | 건수 | VehicleCode |
|---|---:|---|
| `STD5-LGE` | 9 | `BD`, `CK`, `CK19`, `JFPE`, `OSEV`, `QLPE`, `UM19MY`, `UMPE`, `YPPE` |
| `STD5-MOBIS` | 8 | `IK`, `JS`, `OS19`, `OSSE`, `PDEN`, `QX`, `TLFL`, `TM20` |
| `ECN-LGE` | 5 | `AEEV19`, `AEHEV18`, `AEPHEV19`, `PD`, `YB` |

- **`BD`(K3)와 `CK`/`CK19`(Stinger)는 같은 `STD5-LGE`** — 라벨 공유 확인.
  단 **`SAME_LABEL_IMPLIES_SAME_IMPLEMENTATION=FALSE`**: `CK`는 시스템 바이너리 **0건**, `BD`는 코드 수준 확보
  → **`CODE_CONFIRMED_PLATFORM_SAMPLE=K3_BD_ONLY`**.
- **`PD`=`ECN-LGE` / `PDEN`=`STD5-MOBIS`** — 접두부 유사성으로 동일 차종·플랫폼을 추론하지 않는다.
- **`YB`(Stonic)=`ECN-LGE`** — 국내 차종이라도 `STD5-LGE`가 아니다.

**신규 공개 자료 직접 확인 — `marcokimjk/AvanteAD-public`** (commit `7c967da9…`, 2026-12-13, 단일 커밋)
- 대상 `ADBS.S5AMC.KR / ADPE.KOR.SOP.V141.260114.STD_H`, API17, 800×480. 앱 `kr.ad.cluster` v0.1.24.
- **선언 권한 위치 2개만 · 공유 UID/시스템 서명 요청 없음** → `ADB_INSTALL_R_SAME_SIGNATURE`, root 불필요(선언 기준).
- OEM 계열은 **`com.hkmc.micom.system`(HKMC)** — **Stinger `com.lge.ivi`와 다른 계열**.
- 연구자 자기 진술: HSCAN 차속·RPM·문 신호만 부분 실차 확인, **"실제 AD 채집값 없음"**, SNS·가사 실차 미검증.
- `minSdk 17` / **`targetSdk 34`** → API17 설치 가능성 **`UNKNOWN`**(판정하지 않음).

**성공 사례 펌웨어 상태 분리 (승인 §3 요구)**

| 사례 | 펌웨어 | Root | 검증 범위 |
|---|---|---|---|
| Avante AD | 순정 추정 | 불필요 | 부분 실차 |
| i30 PD | 순정 + **AOSP platform test key** | 불필요 | `adb install` 기록 |
| Veloster N | 순정 | `amossu root` 차주 확인 | 실차 다수 |
| 해외 Stinger·Tucson | **수정 후** | 수정 이미지 + `amossu` | 연구자 보고 |

→ **순정 상태 비Root APK 성공은 `AVANTE_AD`·`I30_PD` 2건이며 둘 다 HKMC 계열**.
**순정 Stinger 성공 사례는 0건** (`STINGER_STOCK_APK_SUCCESS_CASES=0`).

**SYSTEM-1** — K3 6개 항목 평가: 항목 1(init)·4(OEM 서비스) **분석 완료**, 2·3·5·6 **부분**.
**신규 분석 0건** — 승인 §4 "신규 증거가 있을 때만" 조건 미충족. 최대 잔여 가치는 **항목 5(JNI `.so` 의존 그래프)** 이나
`K3_LOCAL_AVAILABILITY=REMOTE_ONLY`로 병목.
**CROSS-REVIEW** — 국내 SD 계층(내비 카드)과 K3 계층(`/system`)이 달라 **신규 대응 0건** → **`NOT_FOUND_IN_SCOPE` 종료**.

```
PLATFORM_1_STATUS                  = COMPLETED_WITH_LIMITATIONS
CK_BD_SHARE_PLATFORM_LABEL         = TRUE   /  SAME_LABEL_IMPLIES_SAME_IMPLEMENTATION = FALSE
CODE_CONFIRMED_PLATFORM_SAMPLE     = K3_BD_ONLY
STINGER_SYSTEM_BINARIES            = NOT_ACQUIRED
STINGER_NORMAL_BOOT_BUILD_TYPE     = UNVERIFIED
AVANTE_AD_INSTALL_BUILD_TYPE       = ENG_VMADMIN_REPORTED  (UNKNOWN → 상향, 연구자 build.prop 인용)
AVANTE_AD_OEM_FRAMEWORK_FAMILY     = HKMC_MICOM_SYSTEM
AVANTE_AD_INSTALL_PATH             = ADB_INSTALL_R_SAME_SIGNATURE
AVANTE_AD_ROOT_REQUIRED            = NOT_REQUIRED_DECLARED
NON_ROOT_APK_SUCCESS_CASES         = AVANTE_AD, I30_PD   (둘 다 HKMC 계열)
STINGER_STOCK_APK_SUCCESS_CASES    = 0
SYSTEM_1_STATUS                    = COMPLETED_WITH_LIMITATIONS / K3_NEW_ANALYSIS_PERFORMED = NONE
CROSS_REVIEW_TERMINATION           = NOT_FOUND_IN_SCOPE  (신규 대응 0건)
```

**상태 변경 없음**: `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` · `STINGER_NON_ROOT_APP_EXECUTION=UNVERIFIED` ·
`KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
`VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` · `VEHICLE_FIRMWARE_MODIFICATION=NO_GO`.
**`AUTO_RESUME=NOT_AUTHORIZED`** — 다음 연구 자동 착수 금지, 사용자 리뷰 대기.

## ACQ-1~5 — 2026-12-15 확보·존재·수집 경로 재평가 (검증 증거 한정)

산출물: `handoff/ACQ-1-RESULT.md` · `ACQ-2-RESULT.md` · `ACQ-3-RESULT.md` · `ACQ-SHA256.txt`,
정정 부기 `handoff/PLATFORM-1-CORRECTIONS.md`. **신규 다운로드 0 · 벤치/실차 0 · 빌드 0 · commit 0.**

| 항목 | 결과 |
|---|---|
| **ACQ-1** K3 6종 이미지 경위 | 출처 확인 — **사용자 경유 K3 GT 연구자**, 2026-12-06, **공개 URL 없음**, `upgrade.lgk` **파생물**. 6종 해시 **기록 일치**. 동일 출처의 다른 `STD5-LGE` 자료 **`NONE_FOUND`** |
| **ACQ-2** 공개 Stinger 시스템 이미지 | **`NOT_FOUND_IN_SCOPE`** — `STD5_LGE_PUBLIC_SYSTEM_IMAGE_COUNT=0`. Gen5 공개 3종은 **전부 Gen5W/IGAS**(세대 상이). GitHub **코드 검색 인증 필요**(`NOT_FOUND_IS_ABSENCE_PROOF=FALSE`) |
| **ACQ-3** 오프라인 수집 경로 | **fstab 20개 마운트 확보** — `/system`=`p2` ext4, **안전 슬롯 4종**, **`/ivibackup`=`p15`**, `/ivilog`=`p16`. 수집경로 **1/5만 `VERIFIED_ON_VEHICLE`** |
| **ACQ-4** LGK 재평가 | KR `.ver` 매니페스트 **시스템 토큰 0** → **`NOT_FOUND_IN_SCOPE`**. `KR_LGK_FORMAT_COMPATIBILITY=UNVERIFIED` **유지** |
| **ACQ-5** AVN 하드웨어 | **`tcc893x` · dual-core · ~1,699 MB · 800×480×32 · `mmcblk0boot0` · Cortex-M3** (사용자 실차 로그, 등급 A). **부품번호·LGE 모델명 `UNKNOWN`** |

**핵심 분리 기록**: `LogCopyActivity`(K3 코드 확인)와 `/ivibackup`·`/safesystem`의 **시스템 백업 능력은 별개**다
→ `LOG_COPY_IMPLIES_SYSTEM_BACKUP=FALSE`. `upgrade.log`에서 `LGUInitDecrypt` 217·`part_id 2`(=system) 관측은
**차량측 복호화·기록 사실**이며 **PC측 추출 경로가 아니다**(`UPGRADE_LOG_IS_EXTRACTION_PATH=FALSE`).

**APK-3 연계**: IN-1~IN-8 중 ACQ-3로 확보 가능한 입력 **0 full / 1 partial / 7 none**
→ **`APK_3_ENTRY_CONDITION_VIA_ACQ3=NOT_SATISFIED`**, `WAITING_FOR_EVIDENCE` **유지**.

### PLATFORM-1 판정 정정 (부기 우선)

| 키 | 최신값 |
|---|---|
| `AVANTE_AD_REFERENCE_BUILD_TYPE` | **`ENG_VMADMIN_REPORTED`** (참조용 인용) |
| `AVANTE_AD_INSTALL_BUILD_TYPE` | **`UNKNOWN`** ← 정정 |
| `AVANTE_AD_APK_INSTALL_SUCCESS` | **`AUTHOR_REPORTED`** |
| `AVANTE_AD_ROOTLESS_INSTALL` | **`NOT_ESTABLISHED`** |
| `AVANTE_AD_AVN_SUPPLIER` | **`UNVERIFIED`** |
| `ENG_BUILD_INSTALL_REQUIREMENT` | **`NOT_ESTABLISHED`** |
| `CROSS_REVIEW_TERMINATION` | `NOT_FOUND_IN_SCOPE` — **불가능성 증명 아님** |
| `KR_UPGRADE_LGK_ENCRYPTION` | **`UNVERIFIED`** ← '암호화 컨테이너' 확정 철회 |
| `K3_SYSTEM_IMAGE_CONTAINS_SAME_NPKG` | **`NOT_VERIFIED`** |

**상태 변경 없음**: `VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` · `VEHICLE_FIRMWARE_MODIFICATION=NO_GO` ·
`K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` · `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` ·
`B_MIN_12=NOT_AUTHORIZED` · `NAV_1_STATUS=CLOSED_WITH_LIMITATIONS`.
**`AUTO_RESUME=NOT_AUTHORIZED`** — ACQ 후속(복호화·벤치·외부 연락) 착수 금지, 사용자 리뷰 대기.

### ACQ-1 출처 판정 정정 — 2026-12-15 사용자 우선 지시 (§4 우선순위 조정 포함)

**지시 근거**: 사용자 신규 증거 및 우선 정정 지시(2026-12-15). **본 절이 위 ACQ 절보다 우선한다.**
상세: **`handoff/ACQ-1-CORRECTIONS.md`** · ACQ-2 §6A(신규 조사 6항목).

**정정 사유**: ACQ-1은 제공자 `README_BINARIES.txt`의 *"Extracted from ... upgrade.lgk"* 서술과
스크립트 구조를 **추론**으로 삼았으나, 이를 **검증된 추출로 승격**했다. 5범주 분해 결과:

| 근거 범주 | 실제 상태 |
|---|---|
| 제공자 직접 설명 | **"부팅에 필요한 img emmc 수리에 추정되는 파일"** — LGK 언급 **없음** |
| 기존 보고서 기록 | Phase A 원문이 *"최초 원본 생성 절차·원본성 `UNKNOWN`"* 이라 **이미 기록** |
| 원본 LGK 존재 | **K3 GT LGK 미보유** (보유분은 국내 Stinger용 1개뿐) |
| 실제 추출 기록 | **없음** — *"작성된 스크립트·명령은 실행하지 않았다"* |
| 파일명·구조 추론 | README 서술 + 오프셋 표 + 크기 정합 = **추론** |

```
K3_IMAGE_PROVIDER                     = COLLABORATING_RESEARCHER
K3_IMAGE_ACQUISITION                  = VIA_USER
K3_IMAGE_INTENDED_PURPOSE             = BOOT_EMMC_REPAIR_SUSPECTED
K3_IMAGE_ORIGINAL_GENERATION_METHOD   = UNKNOWN
K3_IMAGE_LGK_DERIVATION               = UNVERIFIED
K3_IMAGE_EMMC_DUMP_ORIGIN             = UNVERIFIED
K3_IMAGE_OEM_AUTHENTICITY             = UNVERIFIED
K3_GT_LGK_IN_POSSESSION               = FALSE
K3_EXTRACTION_PERFORMED_BY_PROJECT    = FALSE
K3_IMAGE_PROVENANCE_GRADE             = RESEARCHER_REPORTED
```

**유지**: 이미지 **내부** 정적 분석 결과 전부 — ext4 구조·`build.prop`(`koecn`/`TCC893X_EVM`/SDK 17)·
BIMG/RECO 공유 커널 `e60f95dc…`·`WRS#04` 표지·파일 인벤토리·6종 SHA-256.
출처 판정 변경은 **"어떻게 만들어졌는가"** 를 다루며 **"무엇이 들어 있는가"** 를 무효화하지 않는다.
단 **진본성 주장 금지** · **`SYST_mod_safe.img`는 제공자 수정본으로 신뢰 불가**(분석 대상 한정).

**ACQ-2 §6A 신규 조사**: Stinger eMMC 수리 사례 · `STD5-LGE` 복구 이미지 · LGE 전장 수리 자료
→ **전부 `NOT_FOUND_IN_SCOPE`**. 명칭 분석: `BOOT`/`recovery`/`system`은 **표준**, `BIMG`/`SNAP`/`SSNP`는
**`LGE_SPECIFIC_LIKELY`**, 안전 슬롯 계열은 **`LGE_SPECIFIC`**. `K3_STINGER_PARTITION_LAYOUT_IDENTICAL=FALSE`.

### 연구 우선순위 조정 (사용자 지시 §4)

| 연구 | 조정 |
|---|---|
| **LGK-1** | **이미지 최초 생성 방식 확인 = 최우선** |
| **PART-1** · **LOG-1** | 기존 계획대로 진행 |
| **LGU-1** | **비교 연구**로 유지 |
| **LGK-2** | **K3 이미지의 LGK 파생 관계를 전제하지 않고** 수행 |

**상태 변경 없음**: `VEHICLE_*` 전부 `NO_GO` · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` ·
`KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `STINGER_SYSTEM_BINARIES=NOT_ACQUIRED` · `AUTO_RESUME=NOT_AUTHORIZED`.

---

## ACQ-1 최종 정정 + PART-1·LOG-1·LGU-1·LGK-2·BACKUP-1 — 2026-12-15 (사용자 승인 후속)

**상단 ACQ 절의 다음 두 판정은 본 절이 대체한다** (원문 보존, 판정만 정정).

| 위치 | 기존 서술 | **정정** |
|---|---|---|
| ACQ-2 §6A.4 | `K3_STINGER_PARTITION_LAYOUT_IDENTICAL=FALSE` | **`NOT_ESTABLISHED`** — 컨테이너 오프셋 표(컨테이너 계층)와 fstab(런타임 마운트 계층)은 **다른 계층**이다. 번호 차이는 **구조 차이 증거가 아니다** |
| ACQ-2 §6A.2 | `BIMG`/`SNAP`/`SSNP`=`LGE_SPECIFIC_LIKELY`, 안전 슬롯=`LGE_SPECIFIC` | **`UNVERIFIED`** — "공개 표준 목록에서 미발견"일 뿐 **타 제조사 미조사**. 안전 슬롯은 `OBSERVED_IN_KR_STINGER_FSTAB`(1기기 관측) |

### ACQ-1 최종 판정 (검증 분리)

```
K3_IMAGE_LGK_DERIVATION_CLAIM            = README_DOCUMENTED   (파일명 추론과 구분)
K3_IMAGE_LGK_DERIVATION_VERIFICATION     = UNVERIFIED
K3_IMAGE_ORIGINAL_GENERATION_METHOD      = UNKNOWN
K3_IMAGE_OEM_AUTHENTICITY                = UNVERIFIED
K3_EXTRACTION_PERFORMED_BY_PROJECT       = FALSE
K3_EXTRACTION_INDEPENDENTLY_REPRODUCED   = FALSE
K3_GT_LGK_IN_PROJECT_TREE                = NOT_FOUND_IN_SEARCHED_SCOPE
K3_README_AUTHOR_IDENTITY                = UNVERIFIED
```

### 신규 확정 증거 (PART-1 · LOG-1)

| 증거 | 원문 근거 | 판정 |
|---|---|---|
| **SoC = Telechips TCC893x** | 커널 `Machine: tcc893x` | `CONFIRMED` |
| 커널 | `Linux version 3.1.10-tcc ... Tue Jan 14 11:02:41 KST 2025` | `CONFIRMED` |
| **CPU 코어 = Cortex-A9** | MIDR `0xC09` | `CONFIRMED` |
| eMMC 7.28 GiB + **boot0/boot1 각 8 MiB** | `mmcblk0 ... R1J55A 7.28 GiB` | `CONFIRMED` |
| 외부 SD SDHC 28.9 GiB | `mmcblk1 ... HDMNS 28.9 GiB` | `CONFIRMED` |
| **업데이트 입력 = `/sdcard/upgrade.lgk`** | `LGUInitDecrypt(/sdcard/upgrade.lgk) [0]` | `CONFIRMED` |
| 업데이트 매체 = `mmcblk1p1` | `miscpartition_refresh ... /dev/block/mmcblk1p1\|upgrade\|upgrade.lgk` | `CONFIRMED` |
| **Recovery 진입 = `misc`(p9) BCB** | `set_bootloader_message_block ... command:(boot-recovery)` | `CONFIRMED` |
| `/misc`가 LGE 속성 저장소 겸용 | `load_misc_properties_from_partition: misc.lge.log.*` | `CONFIRMED` |
| `miscsafety_*` 함수 계열 존재 | `miscsafety_get_fail_part()` | `OBSERVED` |
| Stinger fstab **마운트 20개** + 비마운트 4행 | `fstab` 원문 | `CONFIRMED` |

### ★ LGU-1 — 대상 플랫폼 상이 확정 (형식 호환·적용성은 UNVERIFIED)

> **[정정]** `ACQ-1-CORRECTIONS-FINAL.md` §8.3 반영: `LGU_TARGET_PLATFORM_DISTINCT=TRUE`,
> `LGU_VS_LGK_FORMAT_COMPATIBILITY=UNVERIFIED`, `LGU_DIRECT_TOOL_APPLICABILITY=NOT_ESTABLISHED`.
> 아래 `LGU_VS_LGK_COMPATIBILITY=NOT_ESTABLISHED`는 유지하며 "비호환 확정" 표현은 폐기한다.

| 축 | lgu-manager / hybootloader | 국내 Stinger | 일치 |
|---|---|---|---|
| SoC | **NXP i.MX6** | **TCC893x** | ✗ |
| OS | **Windows CE 7** | **Android 4.2.2** | ✗ |
| 형식 | **`.lgu` (EU20)** | **`.lgk`** | ✗ |
| 차량 | **Hyundai i20 GB** | Kia Stinger 3.3 GT | ✗ |
| FS | exFAT/FAT32 | ext4/emmc | ✗ |

→ **`LGU_VS_LGK_COMPATIBILITY = NOT_ESTABLISHED`**. 공통점은 LG 접두어와 SD 배포 성격뿐.

### LGK-2 · BACKUP-1

- **LGK-2 = `NOT_FOUND_IN_SCOPE`** — 신규 증거 없음. **K3 원본 LGK 미보유로 직접 바이너리 비교 불가**를 명시.
  기존 국내 LGK(1,741,294,433 B) 실측: **ext4 magic 26,748건**, **Android sparse magic 2건**, `PK\x01\x02`/`PK\x05\x06` **0건**(ZIP 아님), **4 KiB 정렬 아님**.
  K3 이미지 8종 정렬 재확인: `BIMG`=2 KiB 정렬, **`BOOT`=154,584 B(mod 512=472, `ANOMALY`)**, 나머지 6종 4 KiB 정렬.
  → **32 B 꼬리 모델은 K3 자료로 확증도 반증도 되지 않는다.**
- **BACKUP-1** — 안전 슬롯 4종·`/ivibackup`은 **마운트 사실만 확인**, **사본·복구 용도 `UNVERIFIED`**.
  `miscsafety_get_fail_part()` 관측은 **함수명 존재**일 뿐 복구 수행 증거가 아니다.

### 문서 무결성 자기 정정

```
ACQ_1_MODIFIED_20261215         = TRUE
ACQ_2_MODIFIED_20261215         = TRUE
ACQ_1_PRE_EDIT_COPY_EXISTS      = FALSE   (AGENTS §10.1 미이행 — 자기 보고)
ACQ_2_PRE_EDIT_COPY_EXISTS      = FALSE
ACQ_PRE_EDIT_SHA256             = NOT_RECORDED  (초안의 기재치는 실측 아님 → 폐기)
OTHER_APPROVED_ORIGINALS_INTACT = TRUE  (PLATFORM-1/SYSTEM-1/CROSS-REVIEW 3/3 일치)
THIS_SESSION_COMMITS            = 0
HEAD                            = 95f5063 (사용자 커밋, 2026-12-15 14:57:24)
```

> **이전 "승인 원본 무수정" 서술은 ACQ-1/ACQ-2에 대해 부정확했다.** 본 절이 정정한다.

**상태 변경 없음**: `VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` ·
`VEHICLE_FIRMWARE_MODIFICATION=NO_GO` · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` ·
`KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `STINGER_SYSTEM_BINARIES=NOT_ACQUIRED` ·
`HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` · `AUTO_RESUME=NOT_AUTHORIZED`.

**다음**: 사용자 리뷰 대기. LGK-1은 **CLOSED_WITH_LIMITATIONS**로 종료(§5 지시) — 재개 조건은
**원본 K3 LGK 확보 · 실제 추출 기록 · 제공자 신규 설명** 중 하나.

---

### ACQ 후속 §3~§7 결과 — 통계 판정 하향 · 인벤토리 · Baseline 검증 · K3 업데이트 평가 (2026-12-15)

**사용자 `APPROVED_WITH_MINOR_CORRECTIONS` §3~§7 반영.** 신규 증거와 하향 판정만 기록한다.

**상세 문서**: `handoff/ACQ-1-CORRECTIONS-FINAL.md` §8 · `handoff/INV-1-RESULT.md` ·
`handoff/BASE-1-RESULT.md` · `handoff/UPD-1-RESULT.md`

#### 하향 판정 (§3)

| 항목 | 기존 | **정정** | 근거 |
|---|---|---|---|
| `KR_LGK_CONTAINS_EXT4_IMAGES` | `STRONG_INDICATOR` | **`UNVERIFIED`** | 2-byte 매직 기대 26,570.04, 관측 26,748, σ 163.00, **z=+1.09** → 랜덤과 구분 불가 |
| `KR_LGK_CONTAINS_ANDROID_SPARSE` | `STRONG_INDICATOR` | **`UNVERIFIED`** | 4-byte 매직 λ=0.4054, **P(X≥2)=6.30%**; 오프셋 정렬도 4 KiB 불일치 |
| `KR_LGK_ENCRYPTION_STATUS` | — | **`UNVERIFIED`** | — |
| `LGU_TARGET_PLATFORM_DISTINCT` | `INCOMPATIBLE` 표현 | **`TRUE`** (대상 상이) | — |
| `LGU_VS_LGK_FORMAT_COMPATIBILITY` | — | **`UNVERIFIED`** | 형식 대조 미수행 |
| `LGU_DIRECT_TOOL_APPLICABILITY` | — | **`NOT_ESTABLISHED`** | — |
| `LOG_1_UPDATER_IDS_MATCH_FSTAB` | `TRUE` | **`UNVERIFIED`** | **숫자 일치 ≠ 대응 증명** |
| `LOG_1_SAFE_SLOTS_ARE_UPDATE_TARGETS` | `TRUE` | **`UNVERIFIED`** | 동일 |

> **매직 히트 수는 파일시스템·sparse·암호화 근거로 사용할 수 없다.** 재스캔은 하지 않았다(기존 수치 재해석).

#### 신규 확정 증거 — 원문 재확인 (BASE-1 §2)

| 항목 | 원문 | 판정 |
|---|---|---|
| **2 CPU** | **`Brought up 2 CPUs`** | `CONFIRMED` — **커널이 기동한 CPU 수의 직접 증거**. 전체 물리 코어 수는 별도 근거 없이 확정 안 함 |
| **boot0/boot1** | **`mmcblk0boot0 ... partition 1 8.00 MiB`** / **`boot1 ... partition 2 8.00 MiB`** | **각각 8 MiB (합계 16 MiB)** |
| framebuffer | **`framebuffer_800x480_32bpp`** | `CONFIRMED` |
| SoC · CPU · 커널 | `tcc893x` · MIDR `0xC09`(Cortex-A9) · `Linux 3.1.10-tcc` 2025-01-14 | `CONFIRMED` |
| 커널 보고 메모리 | `Memory: 32MB 1667MB = 1699MB total` | `CONFIRMED` — **물리 RAM 아님** |

**미확정(BASE-1 §3.1)**: 물리 RAM · 정확한 SoC 서브모델 · CPU ABI · **정상 부팅 런타임 Android 버전**
(`4.2.2`는 `[FASTBOOT] CHK:`·Recovery DropBox 기록값). `800×480`/`cortex-a9`는 AVD·QEMU 설정에도
등장하므로 **커널 로그 원문 라인만** 근거로 인용한다.

#### 인벤토리 (INV-1)

| 항목 | 판정 |
|---|---|
| 국내 updater 바이너리 | **`NOT_ACQUIRED`** |
| `HKMC_SwUpdate` | `scan48_component_identifiers.json` **count=0**, `com.hkmc.system.app.swupdate` **0** |
| K3 `TelechipsSystemUpdater` 12,017 B / `UpgradeCheckBox.apk` 234,211 B | **`INVENTORY_CONFIRMED`** (인벤토리 목록만, 실제 바이너리 미확인 — 기능·역할 `UNVERIFIED`) |
| K3 `upgrade_parser` 83,312 B · `confirm_upgrade` 98 B · `updatesplash` 9,464 B · `recovery-resource.dat` 1,390,187 B | **`INVENTORY_CONFIRMED`** — 파일명만으로 기능 확정 안 함 |
| `upstream/android_kernel_kia_tcc893x` = Linux 3.1.10 | `CONFIRMED` (소스 트리, 바이너리 동일성 아님) |
| `upstream/hyundai-igas-firmware-tools/hyundai_crack.py` | **키 복구 공격 도구 — 존재만 기록, 분석·실행 금지** |

#### K3 §6·§7 (UPD-1)

- **K3 이미지 로컬 부재**: `stock_raw/` **0 B**, `selected/`·`deodex-container/`·`jadx-container/` **파일 0건**,
  `modded_fixed/` = `SNAP_zero_8k.bin`(8,192 B) 1건. `mac-removal-log.json`은 원격 검증 후 **로컬 제거**를 기록.
  `K3_LOCAL_AVAILABILITY=REMOTE_ONLY`(BC250), `~/.ssh/config`에 `bc250` 별칭 없음.
- **§6 = `BLOCKED_BY_REMOTE_ACCESS`** — `K3_SYSTEM_IMAGE_PREVIOUSLY_ACQUIRED=TRUE`, `LOCAL_COPY=REMOVED`,
  `REMOTE_CURRENT_STATUS=UNVERIFIED`, `BC250_ACCESS=UNRESOLVED_FROM_CURRENT_ENV`, `UPD_1_INVENTORY_STATUS=COMPLETED`,
  `UPD_1_BINARY_ANALYSIS_STATUS=NOT_PERFORMED`, `TECHNICAL_IMPOSSIBILITY=NOT_ESTABLISHED`.
- **§7 동일성 분리**: 동일 이름 `TRUE`(`upgrade.lgk`, `LGUInitDecrypt`) · 유사 역할 `UNVERIFIED` ·
  동일 구현 `UNVERIFIED` · 동일 바이너리 `NOT_ESTABLISHED` · 플랫폼 계열 관측 일치 `TRUE`(SoC/OS/SDK/device) ·
  국내 적용성 `UNVERIFIED`.
- **LGK-3B 비교 입력 목록** 작성(UPD-1 §4) — **착수 안 함**. `LGK_3A_STATUS=PAUSED_BY_USER`,
  `LGK_3B_STATUS=WAITING_FOR_OFFICIAL_PACKAGE`.

**상태 변경 없음**: `VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` ·
`VEHICLE_FIRMWARE_MODIFICATION=NO_GO` · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` ·
`KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `STINGER_SYSTEM_BINARIES=NOT_ACQUIRED` ·
`HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
`LGK_1_STATUS=CLOSED_WITH_LIMITATIONS` · `LGU_1_STATUS=CLOSED_WITH_LIMITATIONS` ·
**`AUTO_RESUME=NOT_AUTHORIZED`**.

#### ACQ 후속 승인 리뷰 정정 (2026-12-15, APPROVED_WITH_MINOR_CORRECTIONS)

상세는 `handoff/BASE-1-RESULT.md` §7, `handoff/INV-1-RESULT.md` §8, `handoff/UPD-1-RESULT.md` §4.2 참조. 변경점만 기록한다.

- **BASELINE 증거 수준(§2)**: `Brought up 2 CPUs` = **커널이 기동한 CPU 수의 직접 증거**(전체 물리 코어 수는 확정 안 함). `L2 512 KiB = PREVIOUSLY_DOCUMENTED_NOT_REVERIFIED`.
- **INV-1 등급 정정(§3)**: `TelechipsSystemUpdater`·`UpgradeCheckBox`·`upgrade_parser`·`confirm_upgrade`·`updatesplash`·`recovery-resource.dat` = **`INVENTORY_CONFIRMED`**(실제 바이너리 미확인, `ACQUIRED_UNANALYZED` 아님). 파일명만으로 기능·LGK 처리 역할 확정 안 함.
- **UPD-1 차단 조건 정정(§4)**: `K3_SYSTEM_IMAGE_PREVIOUSLY_ACQUIRED=TRUE` · `K3_SYSTEM_IMAGE_LOCAL_COPY=REMOVED` · `K3_SYSTEM_IMAGE_REMOTE_CURRENT_STATUS=UNVERIFIED` · `BC250_ACCESS=UNRESOLVED_FROM_CURRENT_ENV` · `UPD_1_INVENTORY_STATUS=COMPLETED` · `UPD_1_BINARY_ANALYSIS_STATUS=NOT_PERFORMED` · `UPD_1_STATUS=BLOCKED_BY_REMOTE_ACCESS` · `TECHNICAL_IMPOSSIBILITY=NOT_ESTABLISHED`. 기존 자료 부재와 현재 환경 접근 실패를 구분한다.
- **Codex 병행 감사(§5)**: `LGK-RESEARCH-AUDIT` 결과 확보 전까지 UPD-1 추가 분석 보류. 기존 업데이터 연구 반복 안 함. BC250 접속 설정 임의 변경 안 함.
#### LGK-3B — K3 공식 패키지 출처 비교·UPD-1 재개 (2026-12-15)

상세는 `handoff/LGK-3B-RESULT.md`(§11 질문 8/8), 해시는 `handoff/LGK-3B-SHA256.txt` 참조. 핵심 증거만 기록한다.

- **확인된 것**: `BD.KOR.SOP.061.250114.STD_H`(map 24147, mcode 1422)가 공식 Navigation Updater
  261.124.0.217(KR/KM)로 2026-12-15 22:20:39~22:23:56 KST 다운로드됨(Log 618·625·7982행,
  `SCENE_UPDATE_DOWNLOAD_COMPLETE`). `LGK_3A_PACKAGE_ACQUISITION` = **`CONFIRMED_BY_LOCAL_APP_LOG`**.
  `LGK_3A_PROVENANCE_VERIFICATION` = **`PENDING`** 유지 — `swversion.info` 부재, 프로그램 버전은 로그로만 확인.
- **동일성 수준**: K3 `.ver`·연구자 v5 기록과 **크기·CRC32·MD5 3종 동시 일치**. 단 `K3_LGK_ORIGINAL_IDENTITY=UNVERIFIED`
  유지(자체 계산값 ≠ 제조사 진본 인증).
- **Stinger 대조**: SHA-256 `7ebbbec9…e1b76b1`(1,741,294,433 B) / CRC 292743048 / `.ver` 2행 모두 자체 계산과 일치.
  양측 `size−0x804`에서 `TER`, 동일 `.ver` 문법. **구조 계열 일치 관측**이며 내부 형식 동일성은 `UNVERIFIED`.
- **K3 이미지 관계**: 6종 **전부** 해시 재계산·기록값 일치(5종 `stock_raw/`, `SYST`는 상위 경로 사본에서 `a3af1865…4fc0c8` 재확인).
  신규 LGK에 이미지 해시 평문 0건(음성). **독립 추출 기록 없음** → `K3_IMAGE_LGK_DERIVATION_VERIFICATION=UNVERIFIED`.
- **UPD-1 재개**: BC250 접근 확보(기존 키), 6종 구성요소 읽기 전용 추출·일반 정적 분석 수행.
  `BC250_ACCESS=CONFIRMED_USABLE_VIA_EXISTING_KEY` · `UPD_1_STATUS=REOPENED_AND_SECTION6_ANALYZED_LIMITED` ·
  `K3_UPDATER_INTERNAL_ARCHITECTURE=PARTIALLY_EVALUATED`. **`K3_SYSTEM_IMAGE_LOCAL_COPY=REMOVED` 유지**.
- **정정**: UPD-1 §3의 "`LGUInitDecrypt`가 K3 README에 존재"는 **오기**. README에 LGU 문자열 없음.
  K3측 근거는 `upgrade_parser`의 `LGUDecryptData`·`LGUCheckHash`·`LGUReleaseDecrypt`이며
  정확한 토큰 `LGUInitDecrypt`는 K3 바이너리 5종 **0건** → `K3_UPDATE_SAME_NAME_OVERLAP=PARTIAL`.

**상태 변경 없음**: `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` · `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` ·
`STINGER_SYSTEM_BINARIES=NOT_ACQUIRED` · `VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` ·
`VEHICLE_FIRMWARE_MODIFICATION=NO_GO` · `LGK_1_STATUS=LGU_1_STATUS=CLOSED_WITH_LIMITATIONS` ·
`HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` · **`AUTO_RESUME=NOT_AUTHORIZED`**.

#### UPD-1 후속 (§2·§4·§5) — 2026-12-16

상세: `handoff/UPD-1-RESULT.md` §9(추가 판정, §1~§8 원문 보존). 상태줄만 기록한다.

- `UPD_1_STATUS=IN_PROGRESS` · `BC250_ACCESS=AVAILABLE_VERIFIED` · `UPD_1_REMOTE_ACCESS_BLOCKER=RESOLVED` ·
  `UPD_1_INVENTORY_STATUS=COMPLETED` · `UPD_1_BINARY_ANALYSIS_STATUS=PARTIALLY_COMPLETED`.
- **§2 전제 확정**: 연구자 기록 MD5 `a6c4b58c…` = **`upgrade.lgk` 전체 파일** MD5(PROVEN, 후보 4종 재계산 대조).
  `K3_LGK_MD5_TARGET=WHOLE_FILE` · `K3_LGK_MD5_SCOPE_AMBIGUITY=RESOLVED`.
  동일성 5판정은 **변경 없음**(`K3_LGK_ORIGINAL_IDENTITY=STRONGLY_SUPPORTED`, 나머지 `UNVERIFIED`/`FALSE`).
- **§4 명칭 등급 분리**: K3측 `LGU*`는 `.symtab`/`.dynsym` **0건**이며 `posixfs_*` 로그용 **문자열 리터럴**이다.
  `K3_LGU_NAME_EVIDENCE_CLASS=STRING_LITERAL` · `K3_LGU_SYMBOL_TABLE_PRESENT=FALSE`.
  `K3_UPDATE_SAME_NAME_OVERLAP=PARTIAL`(§8.3 정정 **유지**) · `K3_UPDATE_SAME_LGU_SYMBOL=FALSE`.
- **§5 신규**: 국내 `upgrade.log`와 K3 `upgrade_parser`가 진단 함수 계열(`lpr1_`·`miscpartition_`·`posixfs_`)과
  로그 규약 `[함수명][소스행번호]`을 **공유**한다 → `KR_K3_SHARED_FUNCTION_FAMILY=STRONG`,
  다만 `KR_K3_SHARED_IMPLEMENTATION=UNVERIFIED`(문자열 공통 ≠ 동일 코드).
  `TER`/`UPGRADET`/`0x804`는 5종 바이너리 **전부 0건** → LGK 말미 파싱은 `upgrade_parser`에 **없다**.
- CRC 필드 의미 확정: `.ver` `dir|file|index|crc|size|flag`, 4번째 열 = **스트리밍 CRC32 signed**(4/4 MATCH).
- **제약**: ARM 디스어셈블러 부재로 **명령어 수준 분석 미수행**(문자열·심볼 수준 한정).
  `K3_SYSTEM_IMAGE_LOCAL_COPY=REMOVED` **유지**(BC250 임시 추출만). 실차 3종 `NO_GO` **변경 없음**.
  `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` · `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `AUTO_RESUME=NOT_AUTHORIZED` **유지**.

#### UPD-1 §9 필수 정정 + ARM 정적 분석 — 2026-12-16 (리뷰 반영)

상세: `handoff/UPD-1-RESULT.md` **§9A**(부기, §1~§9 원문 보존). 핵심 상태 변경만 기록한다.

- **정정 1(말미 처리)**: 위 §5의 "LGK 말미 파싱은 `upgrade_parser`에 없다"는 **철회**.
  `TER`/`UPGRADET`/`0x804` **표현 미발견**은 기능 부재의 증거가 아니다(크기 산술·시크로 처리 가능).
  `UPGRADE_PARSER_TRAILER_HANDLING=UNVERIFIED` · `LGK_TRAILER_HANDLER=UNKNOWN` · `ALTERNATIVE_TRAILER_HANDLER=HYPOTHESIS`.
- **정정 2(함수 인벤토리)**: `lpr1_` 고유 철자는 **34종**(35는 오기). 이는 **로그 문자열 기반 계수**이며
  함수 개수가 아니다 → `UPGRADE_PARSER_LOG_FUNCTION_NAME_COUNT=34` · `ACTUAL_FUNCTION_COUNT=UNKNOWN`.
- **정정 3(0바이트 APK)**: 선언 0 = 디스크 0(일치)이나 **설계 의도 미확정** →
  `ZERO_BYTE_APK_MANIFEST_SIZE_MATCH=TRUE` · `ZERO_BYTE_APK_DESIGN_INTENT=UNVERIFIED`.
- **정정 4(국내 적용성)**: `K3_KR_UPDATER_LOG_TOKEN_OVERLAP=CONFIRMED` · `LOG_FORMAT_OVERLAP=CONFIRMED` ·
  `COMMON_CODE_LINEAGE=SUPPORTED`이나 `IMPLEMENTATION_IDENTITY`·`BINARY_IDENTITY=UNVERIFIED`.
  국내 updater 확보에 **실차 접근이 필수라는 결론은 적용하지 않는다**.
- **ARM 분석 환경 해소**: 기존 **Ghidra 12.2(Mac·BC250) + Temurin JDK 25**로 ARMv7 분석 성공.
  **신규 설치·다운로드 0** → `UPD_1_ARM_ANALYSIS_ENV=AVAILABLE` · `UPD_1_ARM_TOOL_BLOCKER=RESOLVED`.
- **`upgrade_parser` 구조(신규)**: ELF32 ARM EABI5 **PIE**, GCC `4.6.x-google`, **Full RELRO+BIND_NOW**, 비실행 스택,
  의존 **libc/libstdc++/libm**(`liblog.so` **없음**), **stripped**(`lpr1_`·`miscpartition_`·`posixfs_`·`LGU` 심볼 **각 0건**, `FUN_` 142).
  문자열 2,137행 중 **코드 참조 805건** → 로그 리터럴은 죽은 문자열이 아니다. `FUN_` 142는 **원본 함수 수가 아니다**.
- **역할 분담 정정(신규)**: **`UpgradeCheckBox`(`com.lge.upgrade`)가 `upgrade.lgk`+`upgrade_parser`를 다루는 주체**
  (`Runtime.exec`/`waitFor` 보유)이고, **`TelechipsSystemUpdater`는 `update.zip`+`RecoverySystem` 계통**이다.
  **두 파이프라인은 분리**되어 있다. `confirm_upgrade`(98 B 셸) = `am broadcast -a com.lge.action.UPGRADE_STATE_CHANGED com.lge.upgrade`.
  TSU·UCB 모두 `android.uid.system`·동일 빌드 문자열·**minSdk/targetSdk 17/17**.
- **미달 1건(정직 기록)**: 디컴파일 C 의사코드는 생성하지 않았다(함수 경계·호출관계·문자열 참조까지).
  → `UPGRADE_PARSER_CONTROL_FLOW=PARTIALLY_RESOLVED`(VERIFIED 아님).
- **유지**: `UPD_1_STATUS=IN_PROGRESS` · `K3_SYSTEM_IMAGE_LOCAL_COPY=REMOVED` · `STINGER_SYSTEM_BINARIES=NOT_ACQUIRED` ·
  `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` · `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `B_MIN_12=NOT_AUTHORIZED` ·
  실차 3종 `NO_GO` · `AUTO_RESUME=NOT_AUTHORIZED` **변경 없음**.

#### UPD-1 §9B — DEX 메서드 수준 복원 + §2 정정 5건 (2026-12-16)

상세: `handoff/UPD-1-RESULT.md` **§9B**(부기, §1~§9A 원문 보존). 핵심 상태 변경만 기록한다.

- **차단 원인 정정(신규)**: `UpgradeCheckBox.apk`·`TelechipsSystemUpdater.apk`에 **`classes.dex`·`resources.arsc`가 없다**
  (`unzip -l` 0건). 코드는 **짝 `.odex`** 에 있다 → §9A가 "baksmali 실패"로 남긴 것은 **도구 문제가 아니라 입력 결손**.
- **해소 방법(신규 도구 0)**: ODEX magic `dey\n036`(Dalvik 036 = Android 4.2.2) → `dex_offset=0x28`,
  `dd`로 내장 DEX(`dex\n035`)만 캐빙 → **Ghidra 12.2 내장 DEX 로더**(`Dalvik:LE:32:DEX_KitKat`)로 import 성공.
  **`.odex` 직접 import는 실패**하고 **캐빙 후 `.dex`는 성공**한다.
- **★ 메서드 수준 복원**: UCB **클래스 40 · 정의 메서드 288**, TSU **클래스 28 · 정의 메서드 94**.
  `UpgradeChecker`(`Service`)의 `onCreate`/`onBind`/`onDestroy`, `SystemUpdateService`의
  `rebootAndUpdate`/`getUpdateFileURL`/`getUpdateVersion`/`getInstallFile`을 **정의 수준에서 확인**.
  → §9A의 "메서드 수준 미확정" **해소**.
- **정정 §2.2**: `805`는 **`strAddrSet.size()` = 정의된 문자열 데이터 항목 수**이며 **XREF가 아니다**.
  만들어진 `ptr_` 간접참조 라벨은 **17종**(ElfComment/null 계열)뿐 → `STRING_CODE_REFERENCES=RESTATED`.
- **정정 §2.3**: 파이프라인 분리를 **양방향 클래스 수준**으로 확인 — UCB `upgrade.lgk` 1/`update.zip` 0,
  TSU `upgrade.lgk` **0**/`update.zip` 6/`RecoverySystem.installPackage` 확인. → `SUPPORTED`(런타임 배타성은 미검증).
- **정정 §2.4**: `android.uid.system`은 **매니페스트 선언**이며 **실제 UID·서명 적합성·런타임 권한 부여는 `UNVERIFIED`**.
- **정정 §2.1**: 로그 경로 실체 확인 — `/ivibackup/recovery/upgrade.log` · `UPGRADE_LOGFILE`.
- **정정 §2.5**: **미달 1건(디컴파일)은 유지**. 헤드리스 안전 내장 디컴파일러 스크립트 미확정 → `NOT_PERFORMED`.
- **서술 하향(신규)**: UCB의 `Runtime.exec` **메서드 참조는 확인**되나 **`/system/bin/upgrade_parser` 경로 문자열이
  없어** "UCB가 파서를 exec한다"는 `HYPOTHESIS`로 내린다.
- **유지**: `UPD_1_STATUS=IN_PROGRESS` · `RUNTIME_REACHABILITY=UNVERIFIED` · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` ·
  `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `K3_SYSTEM_IMAGE_LOCAL_COPY=REMOVED` · 실차 3종 `NO_GO` ·
  `AUTO_RESUME=NOT_AUTHORIZED` **변경 없음**. 복호화·키 추출·우회·수정·실행 **0건**.

#### UPD-1 §9C — 리뷰 반영 필수 정정 + 종료 제안 (2026-12-16)

상세: `handoff/UPD-1-RESULT.md` **§9C**(부기, §1~§9B 원문 보존).

- **정정 §2.1**: `PREVIOUS_BAKSMALI_FAILURE_CAUSE=UNVERIFIED` — 원 실행 명령·오류 로그 부재.
  §9B의 "입력 결손이 원인" 확정은 **철회**(추론이었음). `APK_EMBEDDED_CLASSES_DEX=ABSENT`는 **사실로 유지**.
- **정정 §2.2**: `DEFINED_STRING_DATA_COUNT=805` · `PTR_LABEL_COUNT=17` · `TOTAL_CODE_XREF_COUNT=UNVERIFIED`.
  UPD-1 본문 L560·L629·L633·L634·L792의 "코드 참조 805건" 서술은 **§9C.2가 대체**.
- **정정 §2.3**: `UCB_LGK_ASSOCIATION`·`TSU_UPDATE_ZIP_ASSOCIATION` = `STATICALLY_SUPPORTED`,
  **`UPDATE_PIPELINE_MUTUAL_EXCLUSIVITY=UNVERIFIED`**(문자열 부재만으로 배타성 확정 불가).
- **정정 §2.4**: 로그 경로는 **리터럴 `VERIFIED` / 코드 참조·런타임 기록 `UNVERIFIED`** 3층 분리.
- **§3 파서**: `dxclass.py` **보존**, **개별 승인 없었음**을 명시, 추가 파서·스크립트 개발 **중단**.
- **§4 제한적 연구(신규 — 기존 산출물 재집계만)**: UCB는 매체 이벤트 구동+브로드캐스트, TSU는 바인더+Activity 4종.
  `UpgradeStateManager`(무결성·`sendUpdateLock`·VCRM) · `IviFastbootManager.closeBootLogo` ·
  버전 소스 이원화(UCB=`ro.lge.sw_version`/`misc.version.*`, TSU=원격 응답) · UCB 백업/복구 어휘 존재(TSU 0건) ·
  **UCB는 `com.lge.ivi.*` 5종 의존**.
- **§5 종료 제안**: **`UPD-1 = CLOSED_WITH_LIMITATIONS`**(사용자 확정 대기). 근거 — 5문항 전건 응답,
  핵심 목표 기여 **없음**, 남은 미확정은 **디컴파일·재캐빙 필요**(둘 다 미승인).
- **유지**: `STINGER_SYSTEM_BINARIES=NOT_ACQUIRED` · `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` ·
  `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` · `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
  실차 3종 `NO_GO` · `AUTO_RESUME=NOT_AUTHORIZED` **변경 없음**. 신규 다운로드·설치·개발·추출·복호화·실행 **0건**.

#### 연구 방향 전환 — UPD-1 종료 · QEMU/K3 GT 동적 분석 재개 (2026-12-16)

상세: `handoff/QEMU-RESUME-PLAN.md`. `UPD_1_STATUS=CLOSED_WITH_LIMITATIONS` **확정**(§9D 미수행).

- **기존 실패 재평가**: B-MIN-10/11 실패는 **K3 구동 불가 근거가 아니다**.
  B-MIN-10 = `EXTRA_QEMU_ARGS` **누락**(`-cpu cortex-a8` 부재, `Uncompressing Linux` 967회 루프),
  B-MIN-11 = `IMG_DIR` **미설정** → AOSP 기본 이미지로 **대체 실행**(비교 대상 아님).
  둘 다 **수정 가능한 설정·하네스 축**이다.
- **기술적 불가로 입증된 것 3건**: QEMU 공식 ARM machine에 TCC893x **없음**,
  mainline `mach-tcc8k` **부재**, TCG **속도 한계**. **그 외는 입증 아님**(대부분 `UNVERIFIED`).
- **Track A(Hybrid) 우선** — 최고 도달점 `zygote running`(B-MIN-2). 병목은 **`system_server` 미기동**,
  원인은 `surfaceflinger` SIGSEGV(pid 53, `SURFACEFLINGER_CRASH_CAUSE=UNVERIFIED`).
- **Track B(Native)는 평가로 종료** — `qemu-11.1.3-tcc893x`의 보드 `tcc893x_stinger_research.c`는
  **155줄 연구용 스텁**(Cortex-A9/64 MiB/MMIO marker), **미빌드** → **Android 부팅 불가**.
  `NEW_QEMU_IMPLEMENTATION=NOT_APPROVED` **유지**.
- **★ 원본 보호 신규 확인**: B-MIN-2 `images/system.img`가 `SYST_stock.img`와 **hardlink**
  (동일 inode `1007561`, mode 400) → **in-place 쓰기 시 동결 원본 손상**. **사본 필수**.
- **`SYST_mod_safe.img`(`35f086f5…`) 사용 금지** — 서명 검증 우회(`compareSignatures`)·
  Engineering Mode·ADB 활성 패치 포함 → §7 금지 항목.
- **하네스 결손 7건**(D1~D5, G1) 미수정 상태 → **재실행 시 거짓 양성 재발 위험**.
- **승인 요청**: **A-1**(하네스 보수 + VM1 재현, Guest 1회) · A-2(OEM 파일 사본 편집) ·
  A-3(하네스 스크립트 수정). **Guest 실행 0회** · 다운로드 0 · 비용 0 · commit 0.
- **유지**: `STINGER_SYSTEM_BINARIES=NOT_ACQUIRED` · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` ·
  `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · 실차 3종 `NO_GO` ·
  `AUTO_RESUME=NOT_AUTHORIZED` **변경 없음**.

#### B-MIN-12 VM1 재현 실행 — **VM1 = SUCCESS** (2026-12-16, Guest 1회 · A-1 승인)

상세: `handoff/B-MIN12-RESULT.md`. `QEMU-RESUME-PLAN` **A-1 + A-3 승인**, A-2 및 신규 구현 **미승인**.

- **VM1 = SUCCESS** (승인 §7 정의: 실제 K3 `/system` 마운트 **YES** + Guest Shell **RESPONSIVE**).
  `VM1_SYSTEM_MOUNTED=YES` · `VM1_GUEST_SHELL=RESPONSIVE` · `VM1_RESULT=SUCCESS` ·
  `/dev/block/mtdblock0 /system ext4 ro,relatime,data=ordered` · shell `uid=0(root)`.
- **실제 K3 이미지 확인**: `system.img` `a3af1865…` · nand `size=0x28500000` ·
  fingerprint `LGE/koecn/koecn:4.2.2/JDQ39/user.kim.eungyeong.20250114.112917:user/release-keys` ·
  OEM 앱(`AutoTool.apk` 등) `ls /system/app`에서 확인. **AOSP 대체 아님**.
- **게이트 4/4 실제 검증 PASS** — `BASELINE_IMG_PREFLIGHT=PASS`(4종 해시 + K3 `com.lge.`),
  `BASELINE_ARGV_CHECK=YES`(`-qemu -cpu cortex-a8`), `ORIGINAL_IMAGE_PROTECTION=PASS`
  (4입력 `links=1`, stock inode 분리), `GUEST_ISOLATION_PREFLIGHT=PASS`(netns 상이·route NONE·kvm ABSENT).
  **부정 시험 4건으로 차단 능력 확인**(`IMG_DIR` 미설정·위조 이미지·CPU 인자 미설정·hardlink) → 각각 rc=40.
- **원본 보호**: 동결 원본 6종 실행 전후 SHA-256 **동일**, `stock_mode_after=400`.
  B-MIN-2 hardlink 위험은 **독립 inode(`links=1`)** 로 회피.
- **실패는 재현됨(결정론적)**: SF 54회·media 54회 crash(0.20/s = B-MIN-2 0.20/s **일치**),
  `waitpid status = 0x0000000b` → **SF/media SIGSEGV 확정**(추정 → 실측), `system_server=0`, `Zygote running`.
  `TIME_CAP_REACHED_BY_TIMEOUT`(rc=10, 승인된 정상 종료).
- **자원**: 실사용 **2.8 GiB**(4 GiB 상한 준수) · BC250 171G 사용/303G 여유 동일 · 잔존 프로세스 0.
- **D1~D5 재확인**: 이 계보(b-min-2)에는 **D1/D3/D4/D5 없음**, D2는 이미 수정됨 —
  신규 구현은 **G1 + AOSP 폴백 제거(L73)**. 계획서의 D1~D5 7건 계상은 **정정 기록**.
- **자체 결손 1건**: 최초 `VM1_OEM_PRODUCT=NO`는 **awk 파싱 오류**(getprop 출력형식)이며 근거는 정상.
  **판정 영향 없음**, 파서 **미수정** → 차기 실행에서 고칠 필요.
- **미검증 유지**: `SURFACEFLINGER_CRASH_CAUSE` · `SYSTEM_SERVER_FAILURE_CAUSE` · Hybrid `system_server`.
  `TECHNICAL_IMPOSSIBILITY=NOT_ESTABLISHED` · `TCC893X_NATIVE_EMULATION=NOT_IMPLEMENTED`.
- **유지**: `VEHICLE_ADB_ROOT`/`APP_INSTALLATION`/`FIRMWARE_MODIFICATION=NO_GO` ·
  `TRACK_B_IMPLEMENTATION=NOT_APPROVED` · `UPD_1_STATUS=CLOSED_WITH_LIMITATIONS` ·
  `AUTO_RESUME=NOT_AUTHORIZED` · `SYST_mod_safe.img` **미사용** · 서명 우회·인증정보 추출 **0건** ·
  commit/push **0건**.

#### B-MIN-13 정적 분석 — **SF `0x40` 원인 규명**(Guest 0회) · 단일 변수 이미지 **A-2 승인 대기** (2026-12-16)

상세: `handoff/B-MIN-13-RESULT.md`. **Guest 실행 0회** — 이미지 사본 편집은 A-2 대상이므로 실행하지 않았다.

**먼저 정정 — 인수인계 톰스톤의 출처**

| 항목 | 인수인계 전제 | **실측** |
|---|---|---|
| 톰스톤 출처 | B-MIN-13 산출물 | **B-MIN-12 산출물** |
| B-MIN-13 실행 여부 | 실행됨 | **미실행** |

근거: 톰스톤 10종 md5 ≡ `/tmp/a2tomb.V9vc5H/tb/*` ≡ `/tmp/ud12/h.img`(`/data`, 내부 타임스탬프
`19:25~19:27` = B-MIN-12 실행 구간 `19:25:44~19:30:14`) · B-MIN-12 콘솔의
`pid 812 … status = 0000000b` ≡ 톰스톤 `pid: 812` · `b-min-13-20261216/run1/` **비어 있음(로그 0건)** ·
`run-boot-trace.b-min-13.sh` SHA-256 ≡ B-MIN-12 판본 `469b071d…`.
→ `tombstones/PROVENANCE.md` 추가.

**원인 — 명령어 수준 확정 (`SURFACEFLINGER_CRASH_CAUSE` `UNVERIFIED` → `IDENTIFIED_STATIC`)**

```
tombstone_01  pid 812  signal 11 code 1 SEGV_MAPERR  fault addr 00000040
  libui.so 0x70ee:  ldr r7, [r0, #64]      ; r0 = mAllocDev = NULL
  (hw_device_t 64B + alloc_device_t::alloc offset 0x40 → 0 + 0x40 = 0x40)
```

- 선택 경로: `ro.board.platform=tcc893x`가 variant 탐색(3번째)에 매칭 →
  `/system/vendor/lib/hw/gralloc.tcc893x.so`(**실경로 확인**, inode 3158, 13,468 B).
- 톰스톤 메모리 맵이 **이 경로와 `libUMP.so`를 실제 매핑** → **모듈 로드는 정상**.
  즉 **"gralloc 모듈 부재·로드 실패" 가설은 기각**(모듈 로드 ≠ 디바이스 open 성공).
- `gralloc.tcc893x.so` `alloc_device_open`:`blx ump_open` → `cbz` 실패 분기 →
  `libUMP.so`의 디바이스는 **`/dev/ump` 단일** → goldfish 커널에 **부재** → **-1 반환** →
  `mAllocDev` **NULL 유지** → 할당 시 `0x40` 역참조(구형 `libui`는 NULL 검사 없음).

**정정 — G1 승격 및 미디어 원인 분리**

| 가설 | 기존 (B-MIN-4 §6-f.8) | **B-MIN-13** |
|---|---|---|
| G1 `gralloc.tcc893x` → `/dev/ump` 부재 실패 | `PLAUSIBLE` | **`CONFIRMED_BY_DISASSEMBLY`** (런타임 재현 전 `CONFIRMED` 아님) |
| G6 SF·media **공통 원인** | `UNVERIFIED` (지지하지 않음) | **`REFUTED`** — media는 `audio.primary.tcc893x.so` `reset_mixer_state+15`, fault `0x4`로 **별개 지점** |
| G2 `hwcomposer.tcc893x` → `/dev/tmem` 부재 | `PLAUSIBLE` | `PLAUSIBLE` **유지**(미평가) |

**수정 후보 검증 — `gralloc.default.so` 폴백의 타당성(디스어셈블)**

`HMI.methods.open`: `strcmp(id,"gpu0")` → alloc_device_t 104 B 할당 후
`str r1,[r4,#60]`(close)·**`str r0,[r4,#64]`(alloc = 0x40)**·`str r3,[r4,#68]`(free)·`*device=dev`.
→ `alloc_device_open`을 **export하지 않지만** module `open` 안에 **인라인 보유**하며
**크래시 지점과 동일한 0x40 슬롯을 채운다** → NULL 역참조 해소가 **예상**된다(실행 미확인).

**구현물 (프로젝트 로컬, 비용 0)**

| 파일 | 역할 |
|---|---|
| `analysis/b-min-13-20261216/scripts/stage_derived_system.py` | 파생 이미지 생성/검증 — 원본 **read-only**, `cp --reflink` 사본에서 1개 파일 삭제 → `e2fsck -fy` → **전 파일 SHA-256 전수 비교** → `proof_version=1` proof 발행 |
| `…/patch_derived_image_gate.py` | 하네스 사본에 **opt-in** `DERIVED_IMG_GATE` 삽입(기본 **비활성 = 기존 동작 동일**) |
| `…/mock_gate_test.sh` | 게이트 양방향 MOCK 검증 9케이스 |
| `…/impl-evidence/` (HOST) · `analysis/…/evidence/` (Mac) | proof·게이트·argv·원본보호 **증거 10종** |

- **게이트 원칙 = 화이트리스트(완화 아님)**: `system.img` **1개만** 차이 허용, 그 조건도
  `removed_paths` 정확히 `/vendor/lib/hw/gralloc.tcc893x.so` · `added/content_diff=<none>` ·
  `e2fsck_clean=YES` · `verify_status=PASS` · `derived_sha256` 일치 · `baseline_sha256`=동결 원본.
  **kernel/ramdisk/userdata는 proof와 무관하게 기준선 해시 일치 필수.**
- **파생 이미지**: `/system` 676,331,520 B(원본과 **크기 동일**, 해시만 상이) → 파일 **3,174 → 3,173**(정확히 1개 삭제) ·
  `e2fsck -fn` **clean** · 신규 inode(`links=1`, 하드링크 아님 → `ORIGINAL_IMAGE_PROTECTION` 통과) · `system.img` `034edaa3…`

**MOCK 검증 (Guest 0회)** — 정상 proof **rc=0**(5게이트 전부 PASS, `MOCK MODE` 도달),
그 외 **8건 rc=40 차단**: proof 미설정(`NOT_ARMED`) · `removed_paths` 위조 · `derived_sha256` 위조 ·
`content_diff` 주장 · `added_paths` 주장 · proof 부재 · kernel 변조 · 타 이미지 대조.
→ **기존 기준선 게이트(`EXPECT_SYSTEM=a3af1865…`)를 우회·완화하지 않고** 파생 이미지를 통과시키는 경로 확보.

**원본 보호**: 동결 원본 6종 **무수정** — `SYST_stock.img` `a3af1865…` before≡after, `mode=400`,
`inputs-before.sha256 ≡ inputs-after.sha256`, stock inode(`1007561`) 분리 유지.

**A-2 실행 전 판정(A-2 이전 시점 기록 — 아래 A-2 결과로 대체됨)**

```
FIX_EFFECT                        = UNVERIFIED              [SUPERSEDED → CONFIRMED]
SURFACEFLINGER_CRASH_CAUSE        = IDENTIFIED_STATIC       [SUPERSEDED → CONFIRMED]
SYSTEM_SERVER_FAILURE_CAUSE       = UNVERIFIED              [SUPERSEDED]
GRAPHICS_BACKEND_USABLE           = UNVERIFIED              [SUPERSEDED → PARTIAL]
HWC_TMEM_IMPACT                   = UNEVALUATED             [SUPERSEDED → NOT_EVIDENCED]
```

- **(A-2 이전 시점) 잔여 병목 경고**: SF가 살아나도 `hwcomposer.tcc893x.so`의 `/dev/tmem`·`/dev/overlay`
  부재로 `system_server` 기동에 도달하지 못할 가능성이 높다고 보았다. **A-2에서 이 예측은 빗나갔다** —
  `system_server`는 **기동했다**(다음 A-2 결과 참조).
- **(A-2 이전 시점) 승인 요청 = A-2 단일 항목**: `images-derived/system.img` + `DERIVED_IMG_PROOF` +
  `run-boot-trace.b-min-13-a2.sh`로 Guest 1회. **→ 승인 후 1회 실행 완료(2026-12-17).**

**A-2 실행 결과 (2026-12-17, Guest 1/1 소비, 상세 = `handoff/B-MIN-13-RESULT.md` 부록 A-2)**

```
FIX_EFFECT                  = CONFIRMED        (SF 크래시 실제 제거 — 54회 → 0회)
SURFACEFLINGER_CRASH_CAUSE  = CONFIRMED        (파생 이미지에서 소멸 = 인과 확정)
VM2                         = PARTIAL          (5개 기준 중 3개 달성)
SYSTEM_SERVER_STARTUP       = ACHIEVED         (pid 256 생존, PMS 패키지 94개 응답)
SYSTEM_SERVER_FAILURE_CAUSE = SUPERSEDED       (기동 실패 아님 → 부팅 미완료 문제로 이동)
BOOT_COMPLETED              = NOT_OBSERVED     (`sys.boot_completed` empty, bootanim running)
FRAMEBUFFER_RENDER          = NOT_OBSERVED     (614,400 B 전면 0, screencap before≡after)
GRAPHICS_BACKEND_USABLE     = PARTIAL          (display 등록 ok / 실제 출력 없음)
HWC_TMEM_IMPACT             = NOT_EVIDENCED    (SF 사망 요인 아님 — 예측 반증)
MEDIA_CRASH_SITE            = CONFIRMED        (reset_mixer_state+15, `ldr r2,[r0,#4]`, r0=NULL)
MEDIA_CRASH_ROOT_CAUSE      = PLAUSIBLE        (mixer_open 실패 ← Guest 커널 ALSA 카드 부재, 정적)
MEDIA_RESTART_LOOP          = 54회 / Guest 가동 270 s
LOGCAT_RUNTIME              = BROKEN           (Logger ABI 불일치 지속)
```

- **병목 이동**: SF → **`media`(audio HAL NULL mixer) + 렌더 경로**. 두 축 모두 **미해결**이며
  실차 AVN 오디오와 무관한 **Guest 환경(커널 사운드 장치 부재)** 문제다.
- **승인 소비 완료**: A-2 Guest **1/1 소비**(재시도 0). 추가 Guest는 **신규 승인** 필요.
- **다음 후보(모두 `NOT_APPROVED`)**: A-3(`audio.primary.tcc893x.so` 1개 제거 파생 이미지로 Guest 1회) ·
  A-4(`boot_completed` 후에도 fb 0이면 `hwcomposer.tcc893x` 1개 분리).

**A-3 / A-3R 실행 결과 (2026-12-17~18, Guest 각 1/1 소비 · 상세 = `handoff/B-MIN-13-RESULT.md` 부록 A-3·A-3R)**

```text
A-3  MF3_MEDIA_SIGSEGV     = RESOLVED      (audio.primary.tcc893x.so 제거 → media 시작 54→1, 종료 54→0)
A-3  MF1_SF_STABILITY      = MAINTAINED    (SF 종료 0회 — A-2 성과 유지)
A-3  OBSERVATION_CHANNEL   = DEGRADED      (observer 15행에서 정지 · obs 5파일 · RC 없음)
A-3R OBSERVATION_CHANNEL   = RESTORED      (207행 · 29전사 · INNER_OBSERVER_RC=0)
A-3R MF2_SYSTEM_SERVER     = ACHIEVED      (pid 259, 76.2 s 생존)          [A-3: UNKNOWN]
A-3R MF4_PACKAGEMANAGER    = ACHIEVED      (PMS 94개 응답)                 [A-3: UNKNOWN]
A-3R AUDIO_HAL_RUNTIME_SELECTION = CONFIRMED (audio.primary.default.so 매핑) [A-3: UNVERIFIED]
     VM2                   = PARTIAL       (4/5 — ⑤ Activity/렌더만 미달)
     BOOT_COMPLETED        = NOT_OBSERVED  (빈 값, bootanim running)
     GRAPHICS_RENDER       = NOT_OBSERVED  (fb 614,400 B 전면 0)
     DEBUGGERD_CRASH_CAUSE = UNVERIFIED    (재현 확인, 원인 미확인)
     DEBUGGERD_OBSERVER_CAUSALITY = REFUTED (같은 크래시에서 관측 완주)
```

- **A-3 단일 변수**: A-2 집합 + `/lib/hw/audio.primary.tcc893x.so` 1건 추가 제거 → **정확집합 화이트리스트**(`{A2, A3}`)로 게이트.
- **A-3R**: A-3 이미지 `eacee6cb…`를 **그대로** 사용(HAL·이미지 편집 0건)하고 **관측기만** 보완
  (개별 명령 상한 5 s + R 블록 48 s + 전역 마감 258 s ≤ 270 s). **A-3의 `UNKNOWN` 3건 전부 해소**.
- **관측 실패 원인(확정)**: 개별 명령 시간 상한 부재 → `props.txt`의 한 명령이 반환되지 않아 잔여 약 192 s를 전부 소모.
- **남은 병목 = 렌더/부팅 완료 축 하나**: `mAllDisplayBlankStateFromPowerManager=2` · `bootanim` 미종료 · fb 전면 0.
  → **A-4에서 HWC 축은 `REFUTED`로 종결**됐고(부록 A-4), 남은 축은 **"게시는 되는데(flips=8) 표시 내용이 왜 0인가"**로 좁혀졌다.
- **다음 후보(모두 `NOT_APPROVED`)**: A-4(렌더/blank 축 — `hwcomposer.tcc893x` 1개 분리 또는 blank 상태 확인, Guest 1회 필요).
- **유지(변경 없음)**: `VEHICLE_ADB_ROOT`/`APP_INSTALLATION`/`FIRMWARE_MODIFICATION=NO_GO` ·
  `TRACK_B_IMPLEMENTATION=NOT_APPROVED` · `AUTO_RESUME=NOT_AUTHORIZED` · `SYST_mod_safe.img` **미사용** ·
  서명검증 무력화·인증정보 추출 **0건** · 실차·벤치·MICOM·ECU·CAN·물리 USB **미접촉** · commit/push **0건**.

**A-4 실행 결과 (2026-12-18, Guest 1/1 소비 · 상세 = `handoff/B-MIN-13-RESULT.md` 부록 A-4)**

```text
A-4  SINGLE_VARIABLE        = /vendor/lib/hw/hwcomposer.tcc893x.so  (A-3 대비 1개, 파생 b12aec94…)
A-4  VARIABLE_EFFECTIVE     = YES    (SF 라이브 맵 hwcomposer 0건 / gralloc.default.so 5건)
A-4  COMPOSITION_PATH       = FBDEV_GRALLOC_DEFAULT  ("h/w composer not present and enabled")
A-4  DISPLAY_OUTPUT         = NOT_ACHIEVED (fb md5 6f3ec34d… · screencap fd597ced… = A-3R과 동일)
A-4  PARTIAL_IMPROVEMENT    = NONE
A-4  REGRESSION             = NONE   (SF·media·system_server·PMS·Audio HAL 전부 유지)
     HWC_BLOCKER            = REFUTED  ← A-3R의 PLAUSIBLE을 실측으로 종결
     VM2                    = PARTIAL (4/5 — ⑤ 렌더 미달, A-3R과 동일)
     BOOT_COMPLETED         = NOT_OBSERVED (빈 값, bootanim running)
     FLIPS_VS_FB_ZERO_DISCREPANCY = UNVERIFIED (flips=8 게시 ↔ fb 표시 내용 0 — 신규 미해결 질문)
```

- **A-4 단일 변수**: A-3 집합 + `/vendor/lib/hw/hwcomposer.tcc893x.so` 1건 추가 제거 →
  **정확집합 화이트리스트**(`{A2, A3, A4}`) 1행 추가 + **`EXPECT_DERIVED_SET`** 신설.
  MOCK 7케이스 전건 통과(A/F ADMIT, B/C/D/E/G BLOCK — G는 A-3 기준선 실행가능 유지 확인).
- **결정적 결과**: HWC를 제거하니 SF가 **`gralloc.default.so` + `fbdev` 폴백으로 실제 전환**됐으나
  **픽셀은 1바이트도 변하지 않았다**(fb md5·screencap sha가 A-3R과 완전 동일).
  → **HWC는 남은 병목이 아니었다.** 승인 §2의 `HWC_BLOCKER=PLAUSIBLE`을 **`REFUTED`**로 종결.
- **신규 관측**: `dumpsys SurfaceFlinger`가 `flips=8`(게시 8회) · `last eglSwapBuffers() time: 0.000000 us`
  (GLES 경로 미사용 = fbdev `fbPost` 추정) · visible layer는 `BootAnimation` 1개(+Dim 2) ·
  `mHasContent=false` · VSYNC disabled를 보였다. 남은 축은 **"게시는 되는데 표시 내용이 왜 0인가"**이며
  `FLIPS_VS_FB_ZERO_DISCREPANCY=UNVERIFIED`로 남긴다. **"한 프레임도 게시하지 않았다"는 해석은 성립하지 않는다.**
- **자체 결함 기록**: A-4가 추가한 `R_hw_vendor`/`R_hw_system` probe가 **Guest 경로를 잘못** 썼다
  (`/vendor/lib/hw`, `/lib/hw` — 실제는 `/system/vendor/lib/hw`, `/system/lib/hw`). 판정은 SF 라이브 맵과
  `dumpsys`의 독립 증거로 확보했고, **정정만을 위한 Guest 재실행은 하지 않았다**(승인 §2).
  ★ 두 probe가 빈 파일을 반환해 그 **부재 판정은 vacuous**였다 → `A4_HWC_MODULE_ABSENT_VERIFIED=NO`로
  **미검증 강등**. `A4_COMPOSITION_PATH`는 **라이브 맵 0건 + `gralloc.default.so` 매핑 + SF 자체 보고**의
  3개 독립 증거로 **유지**한다(부록 A-4.8).
- **다음 후보(모두 `NOT_APPROVED`)**: ① flip↔fb 0 모순 축 — 게시 내용이 왜 0인지 + `bootanim` 미종료
  확인(`ctl.stop bootanim` 1회 관측, Guest 1회 필요) ② blank 축 정적 확인(`mAllDisplayBlankState…=2` ↔
  `mBlanked=false` 모순, Guest 0회) ③ probe 경로 정정. **HWC 축은 재시험하지 않는다.**
