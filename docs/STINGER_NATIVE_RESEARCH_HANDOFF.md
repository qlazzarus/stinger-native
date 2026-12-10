# Stinger Native 연구 성과와 현재 상태 — LLM 전달용

2026-12-07 연구 기록 대조 기준. 연구 규칙은 [AGENTS.md](../AGENTS.md), 목표·마일스톤과 우선순위는 [로드맵](../ROADMAP.md)을 따른다. 아래 요약과 17절은 최근 승인 및 시험 결과를 반영한다. 비공개 보고서는 작업 ID로만 참조하며 원자료와 실험 결과의 독립 재검증은 이번 갱신 범위 밖이다.

## Executive Summary

### 연구 범위 개정 (2026-12-06 사용자 지시)

본인 소유 국내 Stinger 순정 AVN의 자체 개발 앱 실행을 최우선으로 한다. 공식·비공식 공개 연구와 기존 Root 성공 사례, Android·Linux 취약점 영향 및 패치 상태, OEM 바이너리·시스템 이미지, 펌웨어 형식·서명·암호화 및 Bootloader·Recovery·QuickBoot를 정적으로 연구할 수 있다. 정당하게 확보한 복제본을 사용하며 기존 근거와 신규 증거를 구분한다. Root 획득은 필요성에 따라 검토한다.

PC 정적 분석, 격리 환경 실험, 벤치 시험, 실차 시험은 별도 범위로 관리한다. 실제 접근 통제·플랫폼 보안 제한 우회 및 권한 상승 실행은 허용되지 않는다. 실차 ADB·Root·APK 설치는 `NO_GO`이며 실차 펌웨어 수정·설치는 복구 가능성 검증 전 금지한다. 순정 SD 보호, MICOM·ECU·차량 안전 기능 변경 금지, 임의 CAN 송신 금지와 제3자 무단 접근 금지를 유지한다. 제조사 서버 접근·외부 연락·비용 발생은 별도 승인이 필요하다. 제조사 공식 지원 여부, 기술적 가능성, 법적 허용 여부와 실차 안전성은 각각 별도로 평가한다.

신규 직접 증거를 우선하며 APK 반복 빌드와 기존 TCC893x 전용 QEMU 연구는 보류한다. 사용자가 별도로 승인한 범용 Android 격리 시험은 2026-12-07에 진행했다. 기존 절의 이전 승인 대기·연구 보류 표현은 해당 시점의 기록이며 현재 범위는 최신 사용자 지시 및 [프로젝트 지침](../AGENTS.md)을 따른다.

**최근 시험:** 공식 API 17 ARM 이미지와 기존 보유본의 주요 파일 7개가 일치했다. stock QEMU 후속 단일 시험에서 Android init/PID 1, 세 ext4 파일시스템 마운트와 셸 출력을 관측했다. EXP-24 대화형 읽기 전용 진단에서 기존 `console`(mksh) 셸로 vda=system(ro)/vdb=cache/vdc=data 백엔드 매핑을 sector·용량·마운트로 직접 확정했으나, `system_server`·`surfaceflinger`·`/dev/log` 미기동으로 Android 프레임워크는 부분 상태다. EXP-25는 이를 재분석하고 하네스 위생 결함(watchdog 좀비 판정·정리 순서)을 수정·독립 검증(양 호스트 16/16)한 뒤 단일 읽기 전용 진단을 수행했다. 정적 분석으로 `/dev/log` 부재는 실패 원인이 아니라 관측 장애이며 liblog는 logd 이전 `/dev/log/*` 문자장치를 사용함을 확인했고, BOOTCLASSPATH/odex는 완비되어 있었으며 `libdvm`이 `/data/dalvik-cache`를 요구함을 확인했다. EXP-26은 하네스 v3(전문 게이팅·Host 시계 기준 시계열, 양 호스트 20/20)로 T+0/10/30/60/120초 단일 진단을 수행해, `post-fs-data` 실제 수행·`/data`=`system:system 0771`·`/data/dalvik-cache` 존재 확인, zygote(app_process)가 4스레드·VmLib 28 MB에서 정체하며 125초 48회 재시작됨을 시계열로 직접 입증했다. `system_init.startsurfaceflinger=0`인데 `init.svc.surfaceflinger=restarting`이고 커널 부팅 로그에 fb/graphics/DRM/goldfish 디스플레이 초기화가 전무해, 최초 실패 지점을 **SurfaceFlinger(graphics/gralloc/EGL) 초기화**로 특정했다(causal chain은 가설). 셸 유틸은 Toybox가 아니라 Toolbox임을 정정했다. Native 서비스의 정상 초기화는 여전히 미검증이며, 동일 구성 반복 진단은 중단한다. **EXP-27(신규 Guest 0회, 정적 전용)**은 EXP-26 결론을 재검증해 일부를 정정하고(`48회 재시작`→직접 확인 5건+미확인 43건, `4스레드 정체` 철회 — zygote는 fork 기반이라 스레드 수가 늘지 않음, `startsurfaceflinger=0`은 오류값이 아니라 init 기동 지시), 그래픽 의존 사슬을 정적으로 확정했다: `surfaceflinger → libsurfaceflinger → libEGL → egl.cfg(0 0 emulation) → libEGL_emulation → libOpenglSystemCommon → /dev/goldfish_pipe`. 이미지에는 `gralloc.default.so`(fb 기반)가 있으나 **소프트웨어 EGL(`libEGL_android.so`)이 없고**, `hwcomposer.*` HAL도 없으며, kernel-ranchu는 `CONFIG_FB_GOLDFISH=y`·`CONFIG_GOLDFISH_PIPE=y`이나 **`CONFIG_DRM` 미설정**·`CONFIG_GOLDFISH_SYNC` 미설정이고, stock QEMU 11.1.3에는 **goldfish 머신·goldfish fb/pipe 장치가 존재하지 않는다**(`virt`는 `ramfb`/`bochs-display`/`virtio-gpu`만이며, `virt.c`에 `simple-framebuffer` 문자열이 없고 `ramfb.c`에 FDT 통합이 없어 **QEMU 옵션만으로 fb를 얻을 수 없다**). 따라서 **Kernel도 QEMU도 변경하지 않는 해결 경로는 현 보유 자료로 존재하지 않는다**(정적 판정). 남은 실질 경로는 **(a) QEMU 재빌드로 goldfish fb/pipe 장치 추가(Kernel 무변경, `CONFIG_FB_GOLDFISH`/`CONFIG_GOLDFISH_PIPE` 이미 `=y`)** 또는 (b) `CONFIG_DRM` Kernel 재빌드(Android 4.2.2에 DRM gralloc/HWC가 없어 비권장)이며 **(a)를 제안**한다. Binder 13개도 귀속을 확정했다(`sensorservice`=Native, `entropy`·`display`·`power`·`scheduling_policy`·`telephony.registry`·`usagestats`·`batteryinfo`=SystemServer Java, 5개=mediaserver/drmserver). **EXP-28(신규 Guest 0회, 정적 전용)**은 "기존 오픈소스 재활용 최소 비용 경로"를 조사해 **EXP-27의 두 판정을 정정**하고, **세 조각(커널·QEMU·guest 스택)이 이미 로컬에 존재**함을 확인했다. 정정: ① **소프트웨어 EGL은 실재**한다 — `/lib/egl/libGLES_android.so`(83 KB)가 `eglInitialize`·`eglCreateWindowSurface`·`eglMakeCurrent`·`eglSwapBuffers` 등 **EGL API 전체를 export**하고 `libpixelflinger`에 링크한다. EXP-27의 "`libEGL_android.so` 부재 → SW EGL 없음"은 **파일명 오류**였다. ② `libEGL.so` 로더 템플릿은 **`lib%s_%s.so` 단일**이며 `(kind, tag)` 2필드이므로 `tag=android`는 `libGLES_android.so`로 해석된다. 또한 `hwcomposer` 부재도 과대평가였다 — `libsurfaceflinger`는 `!mHwc` 분기에서 `framebuffer_open()`으로 후퇴하며(`ERROR: failed to open framebuffer, aborting`), 필요한 것은 **fb 노드 하나**다. 결정적 발견: 커널 `kernel-qemu`(Linux 3.4.67)에 **`goldfish_fb`·`goldfish_pipe` 내장**, `tools/android-legacy-25.2.5/tools/qemu/linux-x86_64/qemu-system-armel`(QEMU 2.2.0)에 **`generic,goldfish-fb` + goldfish pipe + `OpenglEsPipe`/`renderControl`/GLES encoder 세트**가 내장되어 Host 그래픽 처리까지 완비되어 있다(`gles_swiftshader/`·`gles_mesa/` renderer도 보유). 즉 **Kernel도 QEMU도 새로 빌드하지 않는 경로가 존재**한다(수정 0줄). 단 **세대 불일치**가 확인됐다 — guest(2018-07-04 빌드)는 `ANDROID_EMU_gles_max_version_*`·`goldfish_dma_*`를 쓰지만 host(2016-12-13)에는 없고, 서비스명 `opengles`만 일치한다(영향은 UNKNOWN, 리스크로 명시). 현대 emulator 37.4.2.0은 **ARM 미지원**(`CPU Architecture 'arm' is not supported by the QEMU2 emulator`)이라 legacy 25.2.5가 유일 경로이며, 2026-11-30 부팅 실패는 **SDK 디렉터리 이중 중첩**(`<abi>/<abi>/`)이 원인이었고 **그래픽 계층은 한 번도 검증되지 않았다**. QEMU 재빌드 최소 범위는 이 저장소의 TCC893x 실적(**3파일/155줄**)을 실측 기준선으로 산정했고, goldfish A·B·C는 "머신 프로파일 세트" 단위 이식이라 그 수 배~수십 배로 추정된다(미측정). 권장 = **대안 1(legacy 25.2.5 재활용) 2단계** — ① 설정 교정 후 **단일 부팅 관측**(fb/pipe/SF 4항목), ② 결과 분기. **장치 노드 생성이 Framework 정상화를 의미하지 않음**을 명시하며, 신규 Guest 실행·정정 커널·`egl.cfg` 변경은 모두 별도 승인 대상이다. 상세는 EXP-28 보고서를 따른다. 이는 범용 격리 환경의 결과로 국내 AVN에서의 설치·실행 가능성을 증명하지 않는다. 상세는 17절을 따른다.

**EXP-29(P0 정정 + 단일 Guest 부팅 1회)**는 EXP-28 승인 지시대로 **과거 실패 이력을 정정**하고 legacy 재활용을 실제로 시험했다. 정정: ① 2026-11-30 실패는 **SDK 디렉터리 이중 중첩**이며 그래픽 계층에 도달조차 하지 못했다(기술적 한계 아님). ② **EXP-11은 그래픽을 시험한 실행이 아니었다** — `-gpu off`/`qemu.gles=0`으로 실행됐다. ③ EXP-11의 SIGSEGV는 커널 저널상 `QThread[225448] segfault at d750 error 6`(=`0b110` = not-present+WRITE+USER)로, **Qt 스레드가 NULL 기반 오프셋(`0xd750`)에 쓰다 실패**한 것이다. ④ 그 원인으로 **호스트 Qt ABI 불일치**가 유력하다 — EXP-11은 `LD_LIBRARY_PATH`를 설정하지 않아 번들 **Qt 5.5.0** 바이너리가 시스템 **Qt 5.15.17**에 링크됐다(11-30 시도는 설정했으나 경로 단계에서 실패). ⑤ **EXP-28의 바이너리 귀속을 자체 정정**한다 — goldfish 장치(`goldfish_bus`·`goldfish_device_set_irq`·`goldfish_pipe`·`goldfish_fb` + `./android-qemu1-glue/`)를 내장한 것은 **`emulator64-arm`**(EXP-11이 실제 실행한 바이너리)이며 `qemu-system-armel`과는 **별개 파일**이다(단 "0줄의 신규 C" 결론은 유효). 사전점검에서 `-gpu` **5모드**(host/guest/mesa/swiftshader/angle)와 `QT_QPA_PLATFORM=offscreen|minimal|linuxfb` 플러그인 실재를 확인하고, **mock 선검증**(하네스 결함 2건 발견·수정)을 거쳐 **780초 단일 부팅 1회**를 수행했다. 결과: **A PASS** — `GPU emulation enabled using 'swiftshader' mode`, `Initializing hardware OpenGLES emulation support`, `Starting QEMU main loop` 통과, `qemu.gles=1`·`ro.opengles.version=131072` 게스트 전달, **SIGSEGV 0건·coredump 0건**, 상한까지 생존(`rc=124`). 이는 EXP-11이 즉시 충돌한 **동일 지점을 통과한 뒤 780초간 무충돌**이라는 점에서 결정적 차이다. 그러나 **B 커널은 NOT_OBSERVED** — `-no-accel`(TCG)에서 zImage 압축 해제가 456,732회 반복됐으나 780초 내 완료되지 않아 `Linux version`/`start_kernel`/`goldfish_fb`/`goldfish_pipe` 어느 것도 관측되지 않았다(**속도 한계이지 호환성 실패가 아님**). C는 host EGL만 OBSERVED이고 `fb0`·`goldfish_pipe`·SurfaceFlinger는 NOT_OBSERVED, D·E도 NOT_OBSERVED다. 무결성은 입력 7종 **7/7 MATCH**, 잔여 프로세스·마운트 0, `llama-server` inactive 유지. **장치 노드·Framework 정상화는 여전히 미검증**이며 권장 다음 단계는 ① TCG 속도 병목 분리(커널 메시지 도달 한정 단축 시험) ② 커널 호환성 정적 검증(Level 0 자율 가능)이다. APK 설치·실행·실차 접근은 계속 `NO_GO`다.

**현재 앱 연구의 1차 목표는 국내 순정 AVN에서 Root 권한 없이 자체 Android APK를 실행하는 것이다.** Root는 필수 선행 조건이 아닌 후순위 검토 수단이다. APP00~02에서 비교 사례, 앱 설계 가능성, 국내 설치 경로의 근거를 조사했다. 국내 실차에서 확인된 진척은 Engineering Mode 진입과 기존 로그 관찰까지다.

| 항목 | 2026-12-07 인계 상태 |
|---|---|
| M1 · 국내 동일 빌드 시스템 자료 | **부분 진전·미달성.** K3 비교 시스템 이미지와 OEM 구성요소는 확보했으나 국내 Stinger 동일 빌드·바이너리 일치는 미검증이다. |
| M2 · 실차 ADB·Root | **NO_GO.** 부팅 불능 상태에서 내장 저장소를 복구할 독립 수단이 미검증이다. |
| M3 · 네이티브 앱 실행 | **실차 실행 검증 미착수.** 최소 APK 빌드는 완료 보고됐고 PC 실행도 미검증이다. 해외 Ceed CD에는 비Root 앱 실행 보고가 있다. 국내 APK 설치 경로와 서명 신뢰 정책, 설치 후 앱을 여는 경로는 미확인이다. |
| VM5 · 비교 커널의 최소 Linux 부팅 | **Legacy goldfish 경로 달성 / stock QEMU 경로 미달성.** EXP-31 T-1(`-qemu -cpu cortex-a8`, 격리 에뮬레이터 1회)에서 `Linux version` 출력, `goldfish_fb` 초기화, EXT4 3개 파티션 마운트, **Linux PID 1(init) 실행**, Zygote/SystemServer 기동, `Boot is finished`까지 관측했다. 단 `BOOT_COMPLETED` 방송과 입력·오디오 기능은 미검증이다. stock QEMU(`virt`) 경로는 종전과 같이 미달성이다. |

단계별 승인 범위와 비교 증거는 [로드맵](../ROADMAP.md), [Ceed CD 비교](STG01_LGE_PLATFORM_RESEARCH_REPORT.md), [QEMU 실행 기록 대조](EXP-20261203-01_REPORT.md) 및 아래 16~17절을 따른다.

### 상태와 출처 표기

`OBSERVED`: 원 기록의 직접 관찰; `VERIFIED`: 명시된 범위에서 검증; `VERIFIED_REPORTED` / `PASS_REPORTED`: 후속 보고 요약상 검증/통과이나 이번에 원문 미확인; `VERIFIED_STATIC`: 정적 근거만 확인; `SUPPORTED_HYPOTHESIS`: 근거 있는 가설; `RESEARCHER_REPORTED`: 외부 연구자 주장; `COMPARISON_ONLY`: 비교 전용; `UNVERIFIED`: 검증 안 됨; `UNKNOWN`: 알 수 없음; `NOT_OBSERVED`: 관측되지 않음; `NOT_ACQUIRED`: 확보 안 됨; `NOT_FOUND_IN_SEARCH_SCOPE`: 조사 범위 내 미발견; `BLOCKED_BY_MISSING_BINARY` / `BLOCKED_BY_MISSING_EVIDENCE`: 자료 부족으로 차단; `NOT_ACCESSIBLE`: 접근 실패이며 부재와 다름; `PAUSED`: 보류; `NO_GO`: 금지 또는 승인되지 않음. `LOCAL_ONLY`, `BC250_ONLY`, `PRIVATE_RESTRICTED`, `NOT_AVAILABLE_IN_PUBLIC_REPOSITORY`는 접근 범위이며, `USER_SUPPLIED_REPORT_SUMMARY`는 원문이 아닌 사용자 제공 요약이다. 자체 해시는 바이트 식별이지 제조사 진본 인증이 아니다. 기존 보고의 검증을 이번 작업에서 독립 재현한 것으로 주장하지 않는다.

### 목차

[목표](#1-프로젝트-목표와-현재-결론) · [Baseline](#2-대상-차량과-신뢰-범위) · [SD](#3-국내-sd-이미지와-메타데이터-연구-성과) · [해외 비교](#4-해외-펌웨어내비게이션-코드-비교-성과) · [Root](#5-gen5gen5w-및-해외-root-연구-성과) · [NUDL](#6-nudl-오프라인-연구-성과와-한계) · [한계](#7-지금까지-해결하지-못한-핵심-문제) · [자료](#8-다음에-필요한-최소-증거) · [승인](#9-외부-문의와-과거-승인-이력) · [LLM 조건](#10-다른-llm이-지켜야-할-조건) · [보존](#11-환경-자료-보존-및-역할) · [재개](#12-재개-조건과-최소-후속-작업) · [타임라인](#13-연구-타임라인과-실차-로그) · [플랫폼](#14-lge-플랫폼과-비교-커널) · [QEMU](#15-bc250-qemu-관측과-후속-정정) · [가상환경 및 VM5](#16-linuxandroid와-vm5) · [현재 상태](#17-현재-상태와-연구-백로그) · [공개 출처](#18-공개-근거-목록) · [인계](#19-최종-인계-조건)

## 1. 프로젝트 목표와 현재 결론

2020년형 국내 Kia Stinger 3.3 GT RWD 순정 Gen5 Standard AVN에서 순정 기능을 보존하며 자체 개발 Android APK를 설치·실행한다. Root Shell은 필요할 때 검토하며 HUD 연동은 장기 목표다. 초기 추가 투자 비용은 0원이다. Raspberry Pi CarPlay 송신과 루팅 스마트폰 활용은 후순위이며 Gen5W 컨버전과 추가 장비 구매는 보류한다.

**연구 성과는 있다.** 국내 지도 SD 이미지의 구조와 메타데이터를 검증하고, 해외 펌웨어와 내비게이션 코드의 공통점·차이를 좁혔으며, 해외 Root 성공 사례의 전제와 국내 적용을 막는 근거 부족을 구체화했다. 자료 확보를 위한 공개 연구 문의와 오프라인 분석 기반도 마련했다.

**국내 순정 AVN에서 자체 APK 설치·실행은 아직 달성하지 못했다.** 최초 설치 경로와 서명 정책, 실행 진입점, 동일 빌드 시스템 자료와 독립 복구 수단이 미확인이다. Root는 필요성이 확인될 때 검토한다.

## 2. 대상 차량과 신뢰 범위

| 항목 | 기준값 |
|---|---|
| 차량 | 2020 Kia Stinger 3.3 GT RWD |
| AVN | 국내형 순정 8인치 Gen5 Standard, 순정 HUD |
| 모델 | `CKCS.S5ALC.KR` |
| SW | `CK_20MY.KOR.SOP.061.250114.STD_H` |
| MICOM | `CK_20MY.KOR.0.4.531.230209.MICOM` |
| Navigation App | `STD5L.KOR.KIA.251021.0fed0ad` |
| 지도 | `KOR.18.49.69.000.201.0` |
| MON | `01.30` |
| 화면상 업데이트 날짜 | 2025.05.16 |
| 실차 확인일 | 2026-11-24 |

출처: [BASELINE.md](BASELINE.md)의 사용자 실차 확인값. SD 카드와 내장 시스템 전체의 버전 일치는 확인되지 않았다. 2026-11-29 사용자 실차 증거로 Engineering Mode 진입은 `CONFIRMED_ON_VEHICLE`, 최초 진입 방법은 `USER_VERIFIED_PRIVATE`다. 진입 방법·비밀번호·커뮤니티 원문·사진은 비공개 민감 자료이며 임의 복원하지 않고 사용자 제공 대기 상태로 기록한다. 비교 후보 K5 JF PE 국내형은 `JFES.S5ALC.KR`, `JF_PE.KOR.SOP.061.250114.STD_H`, `JF_PE.KOR.0.4.531.230209.MICOM`이며 SW 계열·빌드 식별자·MICOM 버전이 일치하지만 바이너리 동일성은 **UNVERIFIED**다. 2026-11-29 승인된 LGE 플랫폼 계보 연구에서 국내 SD의 `oem_variant_resource.npkg` `CAR_LIST` Platform 필드가 `STD5-LGE`(`CK`/`CK19`)로 확인됐다. `JFPE`도 `STD5-LGE`, 유럽 Tucson `TLFL`은 `STD5-MOBIS`, `ECN-LGE`는 별도 5개 VehicleCode다. 증거 수준은 `OEM_BINARY_STRING`이며 매핑표 적용 범위·실제 장착 AVN 대응·명칭 공식 정의는 별도 검증 대상이다. `ECN-LGE`가 국내 Stinger 값이라는 가설과 Tucson 공통 플랫폼 가설은 철회했고, `koecn`·`ECN-LGE`·`STD5-LGE`의 관계는 **UNKNOWN**이다. 국내·유럽 컨테이너의 공통 payload는 독립 2증거로 계산하지 않는다. 실제 차량의 Bootloader, 정확한 SoC 서브모델, 물리 RAM 확정값, Recovery 접근 및 복구 성공은 직접 증거가 없어 **UNKNOWN**이다. 2026-11-29 Kernel Log/DropBox로 일부 플랫폼 값이 확인됐으나 제조사 진본 인증이나 전체 구성 확정은 아니다. 다른 차량의 사양을 국내 baseline으로 대입하지 않는다.

## 3. 국내 SD 이미지와 메타데이터 연구 성과

1. **SD 보존:** 과거 국내 SD RAW의 Mac·ANALYSIS_HOST 사본은 각 31,104,958,464 bytes이고, 과거 검증 기록의 SHA-256은 `d60f6847ac0af52d7c473ab004d153d5ded69d974acaea888df03cc50a9a232b`이다. 당시 원본은 쓰기 가능으로 마운트된 이력이 있으며 장치 수준 쓰기 차단 미확인 상태에서 승인된 예외 절차로 수집됐다. 이 해시는 해당 검증 시점에 한정되며 물리 SD의 현재 상태를 뜻하지 않는다. **SD 이미지는 AVN 내장 저장소 백업이 아니다.** [STG05 보고서](STG05_REPORT.md).
2. **파일 목록:** 국내 `.ver`의 선언 파일 357개와 기존 이미지 파일시스템 인벤토리 기록의 경로·크기가 일치했다. 인벤토리 전체는 458개이고 `.ver`에 선언되지 않은 파일은 101개다. 정확한 중복 및 NFC·대소문자 정규화 충돌은 0건이다. 당시 기록상 인벤토리는 `.ver`와 독립적으로 파일시스템을 순회했으나 **최초 생성 코드를 독립적으로 재실행하지 못했다**. 경로·크기 일치는 바이트 내용과 무결성의 증명이 아니다. [보완 B](STG01_SUPPLEMENT_2026-11-28_B.md).
3. **Gen5W `.ver` 파서:** [gen5w-utils](https://github.com/Helloyunho/gen5w-utils) commit `c8d6bc476dd983c1fbf7c311f201e6f0d4aed47f`의 실제 소스를 검토하고 국내 `.ver` 사본이 `parse_ver.py`의 문법으로 파싱됨을 확인했다. 357개 경로 비교는 도구가 생략하는 상위 경로를 원본에서 별도로 읽어 수행했다. 이는 **목록 문법 호환성**이며 ENC 복호화, 업데이트 컨테이너, 전체 펌웨어 또는 실차 호환성을 뜻하지 않는다. [보완 A](STG01_SUPPLEMENT_2026-11-28_A.md).
4. **CRC 표본:** 5개 사본의 `.ver` 선언값은 전체 파일의 표준 CRC32 계산과 일치했다. 이 중 3개 음수는 signed 32-bit 표현을 unsigned로 변환해 일치시켰다. 0바이트 표본 하나는 경계 사례로 알고리즘 식별 증거가 제한적이다. 이 결과를 나머지 전체 파일이나 AVN의 실제 무결성·서명 검증 정책으로 일반화할 수 없다. [보완 C](STG01_SUPPLEMENT_2026-11-28_C.md).
5. **미선언 파일 분류:** 101개를 기존 증거에 따라 분류했다. 이 중 OS·파일시스템 메타데이터 후보 99개의 실제 내부 내용과 생성 주체는 확인하지 못했다. `.ver` 미선언을 검증·서명 대상에서 제외됐다는 뜻으로 해석하지 않는다. [보완 C](STG01_SUPPLEMENT_2026-11-28_C.md).
6. **무결성:** A~C 각 작업에서 보고된 범위의 원본·분석 사본 해시를 확인했고, C에서는 이미지 사본 전체의 작업 직전·직후 SHA-256 일치를 기록했다. 모든 과거 작업이나 물리 SD에 일괄 적용할 수는 없다. [연구 현황](STG01_RESEARCH.md).

## 4. 해외 펌웨어·내비게이션 코드 비교 성과

- **비교 자료 확보:** 미국 Stinger `CK19.USA.SOP.V140.250506.STD_H`와 유럽 Tucson `TLFL.EUR.SOP.V140.251023.STD_M` 자료 및 인벤토리가 있다. 기록상 US 2,206개 파일, EU 1,452개 파일이 각 시점의 manifest로 검증됐다. 유럽 V140은 원 저자가 분석한 Tucson V126과 다른 버전이다. 두 자료가 해외 Stinger Root 성공 당시 펌웨어와 동일한지는 모른다. [STG03-11](STG03_11_REPORT.md).
- **시스템 앱 본체와 등록의 구분:** US와 EU의 배포 userdata 기록에서 `HKMC_EngineerMode.apk` 및 `HKMC_SwUpdate.apk` 등록 단서를 찾았다. 해당 사실은 APK 본체, 시스템 파티션, 실제 차량의 앱 설치 상태 또는 Recovery 확보를 의미하지 않는다. [STG03-06](STG03_06_REPORT.md), [STG03-11](STG03_11_REPORT.md).
- **ENC 비교:** EU와 US에서 대응하는 두 내비게이션 ENC 파일은 각각 SHA-256이 같았고, 국내 대응 ENC 두 종류는 각각 이 해외 파일들과 달랐다. 파일 단위 바이트 비교이지 복호화 가능성이나 기능 차이를 증명하지 않는다. [STG03-11](STG03_11_REPORT.md).
- **미국형 JNI 정적 흐름:** 기존 US APK/라이브러리 분석에서 내비게이션 파일의 복호화 호출과 `.so`/`.sign` 관련 RSA 검증 호출 경로를 추적했다. 해당 JNI의 AES-CBC 설정 호출에서는 **256비트 키 설정**이 보였고, 별도 Gen5W `decrypt_navi.py`는 **AES-128-CBC**를 사용한다. 입력 파일과 처리 계층이 같은지 미확인이다. AES 설정 호출이나 함수명만으로 국내 ENC의 실제 알고리즘 또는 전체 OTA 검증 방식을 확정하지 않는다. [STG03-10](STG03_10_REPORT.md), [보완 A](STG01_SUPPLEMENT_2026-11-28_A.md).
- **국내 `upgrade.lgk`:** 기존에 확보한 컨테이너의 내부 구조와 실제 처리 경로는 미해결이다. 새 처리 코드나 형식 근거 없이 복호화·무작위 키 탐색을 진행하지 않는다. 내비 ENC와 LGK가 같은 포맷이라는 증거도 없다.

## 5. Gen5·Gen5W 및 해외 Root 연구 성과

- [원 연구자 후속 글](https://xakcop.com/post/hyundai-hack-2/)은 해외 2020 Stinger에서 ADB 연결 및 전체 Root 과정 성공을 보고한다. [gen5fw 고정 README](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/README.md)는 원래 캐나다 펌웨어 차량에 중동 펌웨어를 사용한 사례를 기술한다. 이는 연구자·협력자의 **보고**이며 현재 국내 차량에서의 직접 검증은 아니다.
- 공개 기록에 사례가 나타나는 시점은 2023-01-17까지 확인했다. 정확한 실차 성공 날짜, 성공한 중동 SW 버전·파일 해시·AVN 부품번호는 미확인이다. 중동 펌웨어를 사용한 이유와 Root의 필수 조건 여부, 캐나다 순정에서도 같은 방식이 통하는지는 알 수 없다.
- 연구자가 기술한 Gen5 접근은 특정 Recovery·이미지 처리 경로, Engineering 기능과 ADB, stock setuid `amossu` 및 기기별 권한 정책 등에 의존한다. ADB 연결과 Root 획득은 별개다. 국내 기기에 `amossu`가 존재하는지와 소유자·권한·SELinux·mount 정책은 UNKNOWN이다. 실제 차량 적용 절차는 승인되지 않았다. [비교 연구](STG01_CROSS_PLATFORM_ROOT_RESEARCH.md).
- 2026-11-29 공개 증거 보완에 따라 당시 Veloster N Dashboard는 P0 비교 연구 대상, i30 PD Dashboard는 P1 이식 구조 비교 대상으로 추가했다. 현재 우선순위는 ROADMAP을 따른다. 두 프로젝트의 공통 `com.veloster.*` 계승과 차이(`com.hkmc.software.ium`, `MiscManager.setSystem`, Engineering Factory Test/`MicomFactoryService`, 서명·신호 가정)는 비교 근거이지 국내 Stinger 이식성의 증명이 아니다. [공개 근거 보고서](STG01_PUBLIC_EVIDENCE_REPORT.md). 같은 날 최종 승인으로 STG01 국내 Gen5 공개 증거·Engineering Mode 진입 구현 역추적 보완을 종료했다. 미국형 내비 APK HKMC_Navi_GEN5_MOBIS_ExSL.apk의 JADX 산출물에서 EngineeringMode 객체 생성·호출과 SW 정보 component/intent 참조를 확인했다. 국내 동일 구현 여부, 클래스 본체와 순정 최초 진입 UI·인증 구현은 미확보다. 2026-11-29 사용자 실차 확인으로 진입 자체는 `CONFIRMED_ON_VEHICLE`이고 최초 진입 방법은 `USER_VERIFIED_PRIVATE`로 분류한다. 확인된 메뉴는 Navigation, Screen Capture, Log, Factory Reset, Telematics Server Setting, DMB EWS Test, Navigation 하위 GPS/DR/MM·Route·Debug·Config·Version, VCRM Standard Log, Hafmma : CopyToNavi, Shortcut Mode, DTC Check, AR View Test, Show Debug Text, Show Debug Menu List, Use ScreenCapture, Show RG Prompt, Show ISLA Data다. 메뉴 존재와 실제 기능·권한은 구분한다. ADB 메뉴는 `NOT_FOUND_IN_INSPECTED_MENUS`, 국내 ADB 숨김 정책은 `UNVERIFIED_KR`이다. 구현 분석은 BLOCKED, 기존 국내 자료 분석은 PAUSED다.
- 같은 보완에서 소스 코드의 `/system/bin/amossu` 호출은 `VERIFIED_SOURCE`, setuid/root 동작은 `RESEARCHER_REPORTED`, 국내 Stinger 존재는 `UNKNOWN`으로 분리했다. 2026-11-29 기존 gen5fw README와 연구자 후속 글을 대조한 `Module Info`, `mDispAdb`, `ADB_HIDE_FEATURE`, `com.hkmc.software.engineermode.adb_hide.xml`, Engineering APK, `amossu`는 해외 연구 결과이거나 국내 미확인 항목이다. 국내 확인 메뉴에 `Module Info`와 ADB 메뉴는 없었다. 일반 APK 표시는 root를 요구하지 않지만 ABI·API·설치 경로·신뢰 서명·OEM 공유 라이브러리·런치 진입점·복원 정책은 국내 Stinger에서 대부분 UNKNOWN이다. 백업 스크립트나 제거 가이드는 내부 저장소·부팅 실패 복구 성공을 입증하지 않는다.
- Gen5W의 [NEMESIS](https://github.com/xwtk/hmg_nemesis)는 Android 기반 특정 Gen5W를 대상으로 하며, 최초 권한 획득 경로와 설치 후 실행 환경을 구분해 검토했다. 공개 사례별로 SoC·업데이트 구조 및 Android/Linux 계열 차이가 있어 Gen5W를 단순한 화면·Wi-Fi 차이로만 가정할 수 없다. 국내 Gen5의 동일 구성이나 취약점은 확인되지 않았다. CROSS-01에서 읽은 NEMESIS `main`의 정확한 HEAD commit은 고정하지 못해 재현성에 제한이 있다.

## 6. NUDL 오프라인 연구 성과와 한계

공개 nudl v1.3.0 commit `2a0e31a0e562941e23fcd4b7f94f9907c0ac776f`을 확보해 메타데이터 조회와 펌웨어 다운로드 호출 경로를 조사했다. 별도 연구 사본에 manifest-only 명령을 작성하고 고정 Rust·Cargo 의존성을 갖춘 네트워크 차단 환경에서 빌드했다.

- 전체 CLI 시험 13개와 별도 실행한 기존 모듈 시험 6개가 통과했다. **6개는 13개에 포함되는 동일 시험**이므로 독립 시험 19개로 합산하지 않는다.
- 통제된 mock에서 다운로드 진입점 미호출을 계측하고 직접 호출하는 양성 대조를 확인했다. 별도 loopback 시험 빌드는 실제 HTTP 오류·timeout·redirect·출력 실패 및 분할 수신의 8 MiB 제한을 검사했다. 12바이트 합성 파일을 이용한 로컬 다운로드 회귀도 수행했다.
- loopback은 서버 주소만 치환한 **별도 빌드**다. 원래 보존 실행 파일 자체의 HTTP 경로, 실제 TLS·제조사 응답 호환성, HTTP 시험 빌드의 다운로드 함수 직접 계측과 다운로드 기능 전체 회귀는 미검증이다. 국내 공식 배포 manifest나 시스템 펌웨어는 확보하지 않았다. [NUDL 오프라인 보고서](STG01_NUDL_OFFLINE_IMPLEMENTATION.md).
- 상태는 **CLOSED_WITH_LIMITATIONS**, HTTP 통합 검증 PARTIAL, 실시간 조회 보류다. 이 결과는 제조사 서비스 이용조건이나 실시간 조회 승인이 아니다.

## 7. 지금까지 해결하지 못한 핵심 문제

1. 국내 자체 APK 최초 설치 경로.
2. 국내 APK 서명 신뢰 정책 및 설치 후 실행 진입점.
3. 국내 동일 빌드 OEM 시스템 구성요소.
4. 독립적인 내장 저장소 백업·복구 수단.
5. LGK·ENC·SIGN과 updater 구현.
6. Engineering Mode 내부 구현과 ADB 정책. 실차 진입은 CONFIRMED_ON_VEHICLE이다.
7. Root 필요성 및 국내 적용성.
8. 그 밖의 플랫폼·부트 체인·해외 비교 증거.

실차 APK 설치·ADB·Root·펌웨어 변경은 NO_GO다.

## 8. 다음에 필요한 최소 증거

**과거 자료 우선순위 (2026-11-29, 현재 우선순위는 17절):** 국내 동일 빌드의 `HKMC_SwUpdate.apk/.odex` 대응 파일, `HKMC_EngineerMode.apk/.odex` 대응 파일, 관련 framework/resource, 그리고 위 파일의 출처·빌드·무결성 정보. 파일명은 비교 플랫폼 기반 후보이며 국내 Stinger의 실제 파일명으로 확정하지 않는다. 2026-11-29 승인 기준 P0는 국내 Stinger 동일 빌드, K5 JF PE `STD5-LGE`, 국내 Engineering APK/ODEX 및 LGE Framework, LG전자 공식 공개 소스 확보 후보다. P1은 기타 `STD5-LGE` VehicleCode 대응 차량, 국내 LGE AVN 포렌식 논문 사례, 해외 Stinger Root 성공 사례, Veloster N 및 i30 PD APK 설치 구현이다. 유럽 Tucson(`STD5-MOBIS`)은 동일 플랫폼 비교 대상이 아닌 차이점 비교 대상으로만 유지하고 추가 분석은 보류한다. 논문에 등장하는 K5·니로 EV의 정확한 Platform 라벨은 `UNKNOWN`이다. K5 JF PE 국내형을 우선 비교 대상으로 추가하고, Veloster N Dashboard는 P0, i30 PD Dashboard는 P1 비교 대상으로 유지한다. 국내 Engineering Mode는 실차 진입이 확인됐지만 구현 본체와 ADB 숨김 정책은 미확인이므로 `com.hkmc.software.engineermode.adb_hide.xml`, `Module Info`, `mDispAdb`, `ADB_HIDE_FEATURE` 대응 여부를 기존 자료 대조 범위에서 구분한다. 개별 파일이나 이미 존재하는 비민감 속성 기록이 있으면 전체 펌웨어 없이도 일부 질문을 정적 검토할 수 있다. 진입 절차와 비밀번호는 공개 질의나 외부 AI에 전달하지 않는다.

**과거 P0 추가 후보 (2026-12-04):** 실차 로그에 `/system/vendor/bin/fastboot_suspend` 및 `fastboot_resume` 서비스 실행 기록이 있다(`[FASTBOOT] Run … service`). QuickBoot **userspace 계층** 분석을 위한 P0 확보 후보로 **추가**한다. 위에 열거된 기존 P0 항목을 삭제하거나 대체하지 않으며, 상대 우선순위는 기존 항목과 동일선상에서 별도 결정한다. **바이너리 실물 미확보 상태이며 정체·패키지 소속·호출 관계·실행 권한·구현은 전부 `UNKNOWN`이다.** 로그에 경로가 있다는 사실은 파일이 현재 시스템에 존재한다는 증거가 아니다.

**과거 P1:** `build.prop`, `packages.xml`, 관련 시스템 서비스, 국내 Stinger `amossu` 존재·소유자·mode·권한 정책 증거, 검증 가능한 백업·복구 자료. i30 PD 차량별 이식 구조, 제조사 API·Framework 비교, 최소 일반 APK 실행 선행 조건, 성공 당시 중동형 원본 및 캐나다형 비교 자료, OS/시스템 구성, 내장 파티션·Recovery도 비교 대상으로 유지한다. 다른 차량·지역·버전은 비교 대상으로만 사용한다. 중동형은 PC 정적 비교용이며 국내 차량에 설치하지 않는다.

**출처·버전·해시 확인 항목:** 자료를 받으면 원문·제공자·차량·지역·모델·SW·파일 크기·SHA-256·제공된 서명·수신 날짜·URL을 기록하고, APK/ODEX 짝과 framework/resource가 같은 빌드인지 확인한다. build metadata와 packages 등록 경로는 파일 본체 확보로 승격하지 않는다. 자체 해시 일치와 제조사 진본 인증은 다르다. 자료 확보와 정적 분석은 최신 AGENTS.md의 범위를 따른다. 구체적인 출처 후보·공백 및 미발송 문의는 [자료 확보 보고서](STG01_CROSS_EVIDENCE_ACQUISITION.md)와 [기존 요청서](STG01_SUPPLEMENT_2026-11-28_C_REQUESTS.md)를 참고한다.

**과거 P2:** Gen5 QEMU 공개 근거, 커스텀 대시보드·런처, 순정 물리 HUD 연동. C457 비교 커널과 QEMU 연구 결과는 13~16절을 따른다. 국내 순정 커널 동일성은 `UNVERIFIED`다. Gen5W/NEMESIS는 별도 플랫폼으로만 비교한다.

위 출처·버전·해시 확인 항목을 적용하고 기존 자료와 중복을 확인한다. 허용된 범위의 후속 정적 분석은 AGENTS.md를 따른다.

## 9. 외부 문의와 과거 승인 이력

이 절의 단계별 승인·우선순위·보류는 당시 이력이며 현재 연구 규칙은 AGENTS.md, 현재 우선순위는 17절과 ROADMAP.md를 따른다.

[gen5fw Issue #37](https://github.com/rgerganov/gen5fw/issues/37)은 **프로젝트 사용자가 ChatGPT의 도움을 받아 직접 작성한 공식 외부 연구 문의**다. 기록상 `SUBMITTED / WAITING_FOR_RESPONSE`. ChatGPT의 신규 답변 모니터링은 사용자가 등록했다고 확인했다: `REGISTERED (USER_CONFIRMED)`. 이 문서는 답변을 새로 조회하지 않았으며 답변 상태를 실시간으로 보장하지 않는다. 중복 게시·새 Issue·사용자 승인 없는 연락은 하지 않는다.

- STG00 완료; STG01 부분 완료 및 보완 A~C 승인; STG02 기존 범위 승인·추가 자료 필요; STG03·04 기존 수행 범위 승인. STG05는 **조사 완료 승인**, 실제 백업·복구 수단과 성공은 미검증.
- STG06-PREP01~03 완료 승인; 실차 ADB·Root 본 작업은 NO_GO·미착수. STG07 이후 미착수, STP00~07 보류.
- STG01 보완 A~C, CROSS-01·02 완료 승인. 2026-11-29 공개 증거 및 Engineering Mode 진입 구현 역추적 보완은 최종 ACCEPTED로 종료; 신규 작업 ID 없음. 같은 날 사용자 실차 증거로 Engineering Mode 진입 `CONFIRMED_ON_VEHICLE`, 최초 진입 방법 `USER_VERIFIED_PRIVATE`, ADB 메뉴 `NOT_FOUND_IN_INSPECTED_MENUS`, 국내 ADB 숨김 정책 `UNVERIFIED_KR`을 기록했다. 구현 분석 BLOCKED, 기존 국내 자료 분석 PAUSED, 신규 시스템 자료 INCOMPLETE, 외부 신규 증거 WAITING_FOR_NEW_EVIDENCE. 국내 Stinger Root 적용성 입증이나 Milestone 1 달성이 아니며 M1은 부분 진전·미달성, M2는 NO_GO다.
- 2026-11-29 사용자 제공 Kernel Log·DropBox 추가 분석은 `APPROVED_WITH_MINOR_CORRECTIONS` 정정 후 `COMPLETED_WITH_LIMITATIONS`로 종료하며 기존 STG01 승인 상태와 별도 관리한다. `bits_per_pixel:32`는 Kernel Log 직접 기록으로 정정했고 Android 4.2.2·API 17·JDQ39·`LGE/koecn/koecn`·`TCC893X_EVM`·`user/release-keys`·2025-01-14 빌드 반영을 확인했다. DropBox 커버리지는 전체 1,115 / 성공 1,000 / 초과 접근 84 / 실패 2 / 미지원 21이다. `setSystem` 103건과 태그 71건은 오탐 유지, Engineering Mode 관찰 구성요소·Recovery 10개·OEM 업데이터 문맥·파티션 매핑 출처를 정리했다. 실차 ADB·Root NO_GO, M1 미달성, M2 NO_GO, M3 미착수 유지.

- ENC/SIGN 및 해외 네이티브 라이브러리 처리 구조 연구 **COMPLETED_WITH_LIMITATIONS 종결**: STG03-13/FU·14·15 모두 APPROVED. 국내 시스템 자료 **INCOMPLETE**, 외부 자료 **WAITING_FOR_EVIDENCE**, 국내 Root **UNVERIFIED/BLOCKED**, 국내 ENC/LGK **UNRESOLVED**, 국내외 네이티브 로딩 동일성 **UNVERIFIED**, **M1 미달성, M2 및 실차 ADB/Root NO_GO, M3 미착수**. SIGN은 해외 코드상 내부 앱 데이터 저장소의 `.so`를 대상으로 하나 실제 검증 성공과 불일치 원인은 미확정. updater/Engineering 직접 연결 근거 미발견. L0 자율 승인 유지, 신규 질문·증거 없는 반복 금지.
- 병목 구분: 국내 Stinger는 **동일 빌드 시스템 패키지 및 구현 파일 확보 문제**다. 해외 비교 펌웨어는 **확보한 외부 패키지에서 내부 시스템 구성 요소를 확보하지 못한 문제**다. Tucson V126과 V140의 동일 경로 및 외부 컨테이너 형식은 내부 구조, 암호화 정책 또는 호환성의 동일성을 의미하지 않는다. 2026-11-29 Tucson V126 교차 검토는 기존 범위 내 문서 정정으로 종료하며 신규 작업 ID를 만들지 않는다.
- 신규 자료 우선순위 **P0**: K5 JF PE 국내형 우선 비교 자료, 해외 Root 성공 당시 중동형 SW·AVN 모델, 중동 펌웨어 사용 이유와 필수 조건, 국내 동일 빌드 Navi APK·네이티브 라이브러리, 국내 Engineering APK·ODEX·Framework, 국내 순정 updater, 국내 amossu 존재·권한 정책. **P1**: 국내 build.prop·OS/하드웨어 정보, 내장 파티션·Recovery, 검증 가능한 백업·복구 사례, 해외 성공 당시 펌웨어 원본, 국내 시스템 펌웨어 전체. Engineering Mode 진입 절차와 비밀번호는 우선순위 질의에 포함하지 않는다.
- 보류: AES/RSA 내부 구현 상세, OTP 드라이버·ioctl, PRNM·지도 콘텐츠 상세, MPD 인증, UPGRADE.LGK 처리, 기존 ENC/SIGN 반복, 기존 국내 자료 반복 분석, NUDL 추가 개발, 신규 바이너리 분석·도구 개발. 재개 조건 중 국내 Stinger Engineering Mode 성공 사례는 2026-11-29 사용자 실차 증거로 확인됐다. 이 증거로 기존 자료 대조와 문서 갱신 범위만 처리하며, 검증 가능한 백업·복구 사례나 별도 안전 승인 없이 실차 NO_GO를 해제하지 않는다.
- **M1 부분 진전·미달성, M2 NO_GO, M3 미착수.** 신규 자료나 외부 답변만으로 실차 NO_GO가 자동 해제되지는 않는다.
- **ODEX 분석 범위 구분 (2026-12-04 정정)**: 이전 판본의 "framework classpath 없이는 ODEX 분석 불가"는 **과잉 일반화**였다. 도구 usage 기준으로 **부분 분석은 classpath 없이 가능**하다 — `list dependencies`·`list strings/classes/methods/fields`·`dump`는 classpath 옵션이 요구되지 않고, `deodex`만 `-b`/`-d`(classpath)를 조건부로 요구한다. 다만 **`list dependencies`로 확인되는 것은 해당 ODEX 파일에 기록된 의존성 목록이며, 실제 기기 시스템의 전체 `BOOTCLASSPATH`와 동일하지 않다**. ODEX의 checksum 기반 의존성 검사 때문에 의존성 전부 충족·완전 deodex 성공을 보장하지 않는다. 국내 순정 ODEX 실물 미확보이므로 `ODEX_ANALYSIS_API17: UNVERIFIED`, `ANALYSIS_ENVIRONMENT: PARTIALLY_READY`를 유지한다. 대규모 classpath 선수집은 선행 조건으로 확정하지 않는다.

## 10. 다른 LLM이 지켜야 할 조건

연구 수행 규칙과 승인 범위는 [AGENTS.md](../AGENTS.md)를 단일 기준으로 따른다. 국내 기기, 비교 기기, 직접 관측, 제3자 보고와 가설을 구분한다. Git 제외 자료와 민감 자료의 보존·공개 범위를 지킨다.

## 11. 환경, 자료 보존 및 역할

문서의 기준 역할은 다음과 같다. [AGENTS.md](../AGENTS.md)는 연구 수행 규칙, [ROADMAP.md](../ROADMAP.md)는 목표·마일스톤·우선순위, [BASELINE.md](BASELINE.md)는 차량 기준 정보, 이 문서는 현재 상태·성과·증거 공백·인계 조건, [DECISIONS.md](DECISIONS.md)는 사용자 승인과 주요 결정 이력이다. STG·EXP 보고서는 상세 연구 결과와 작성 당시 상태를 보존한다.

MacBook은 개발·Git·문서 관리 및 Navigation Updater 환경이고 ANALYSIS_HOST은 `LOCAL_ARTIFACT_DIR/`의 연구 저장소·정적 분석 서버다. 국내 SD RAW 사본의 과거 보존 위치와 검증 범위는 [백업 인벤토리](STG05_BACKUP_INVENTORY.md), 해외 자료의 인벤토리·검증 기록은 [STG03 최종 보고서](STG03_FINAL_REPORT.md)를 따른다. RAW와 자료는 Git 제외일 수 있고 Git만으로 복원할 수 없다. 현재 파일 상태나 해시를 이번 문서 정비에서 재검증하지 않았다. 자체 SHA-256은 제조사 진본 인증이 아니다. 보유 장비의 추가 상세 사양은 확인된 기록 없이 추정하지 않는다.

사용자는 방향·위험 및 단계 승인을 결정한다. ChatGPT는 연구 리뷰와 사용자가 확인한 모니터링을 담당하고 연구 수행자와 도구는 승인 범위의 문서·오프라인 작업과 근거 기록을 담당한다. 기존 기록에는 Codex와 DeepSeek의 작업 결과가 함께 포함된다. ChatGPT의 Issue 답변 및 매월 24일 Gen5 동향 모니터링은 사용자 확인 상태이며 Codex가 최신 답변이나 예약 실행을 확인한 것은 아니다. 별도 모니터링 프로그램을 만들지 않는다.

## 12. 재개 조건과 최소 후속 작업

해외 최초 설치 사례와 APP 설치 경로의 기존 조사는 신규 증거까지 보류한다. 신규 자료는 출처·차량·빌드·파일 크기·SHA-256·공유 범위를 확인한 뒤 해결 가능한 질문을 식별한다. 연구 수행과 승인 범위는 [AGENTS.md](../AGENTS.md)를 따른다. 실차 적용은 안전성과 복구 가능성 검증 및 별도 승인이 필요하다.

## 13. 연구 타임라인과 실차 로그

| 시점 | 사건 및 근거 |
|---|---|
| 2026-11-24 | STG00 실차 Baseline 확인. [기준](BASELINE.md) |
| 11-28 | STG01 공개 Root, STG02 SD 확보, STG03 포맷·정적 분석, STG04 적용성, STG05 복구, STG06 준비 조사. [증거 인덱스](RESEARCH_EVIDENCE_INDEX.md), [STG02](STG02_FINAL_REPORT.md), [STG03](STG03_FINAL_REPORT.md), [STG04](STG04_REPORT.md), [STG05](STG05_REPORT.md), [STG06](STG06_READINESS_ASSESSMENT.md) |
| 11-28~29 | [CROSS](STG01_CROSS_PLATFORM_ROOT_RESEARCH.md), [NUDL](STG01_NUDL_OFFLINE_IMPLEMENTATION.md), 사용자 보고 국내 Engineering Mode 진입. [실차 로그](STG01_KR_VEHICLE_LOG_EVIDENCE_REPORT.md), [LGE 플랫폼](STG01_LGE_PLATFORM_RESEARCH_REPORT.md), [공개 증거](STG01_PUBLIC_EVIDENCE_REPORT.md) |
| 11-29~30 | [STD5-LGE OSS 조사](STG02_STD5_LGE_OSS_DISCOVERY_REPORT.md), C457 소스와 BC250 빌드·QEMU 연구. [타당성 및 실행 기록](STG02_TCC893X_QEMU_FEASIBILITY_REPORT.md) |
| 12-01 | BSS RAM 범위와 두 실행 기록, 기존 자료 검토. [EXP-20261201-01](EXP-20261201-01_REPORT.md), [EXP-20261201-02](EXP-20261201-02_REPORT.md) |
| 12-02 | 원격 접근 실패 당시 한계와 미국 JNI 정적 분석. [EXP-20261202-01](EXP-20261202-01_REPORT.md) |
| 12-03 | 원격 기존 증거 읽기 전용 검증 및 후속 설계. [EXP-20261203-01](EXP-20261203-01_REPORT.md). 별도의 후속 보고 원문은 이 저장소에서 확인하지 못했으며 사용자 제공 요약만 15절에 표시한다. |
| 12-04 | VM5 완료 기준과 연구 우선순위 확정. 실행 커널 빌드 번호는 `#1`(2025-01-14), 비교 헤더는 `#273`(2014-11-11)로 출처를 구분했다. [실차 로그 보고](STG01_KR_VEHICLE_LOG_EVIDENCE_REPORT.md) |
| 12-05 | 국내 LGK와 해외 QuickBoot 비교 조사 정리. 비Root 앱 실행 가능성 조사 APP00·APP01을 제한부 완료했다. |
| 12-06 | APP02 국내 APK 설치 경로 조사 제한부 완료. 결과와 남은 증거 공백은 17절에 정리했다. |

국내 Kernel Log는 `tcc893x`, Linux `3.1.10-tcc`, ARMv7 32-bit, CPU 2개, L2 512 KiB, 커널 보고 1699 MB, framebuffer 800×480 및 32 bits per pixel을 기록한다. CPU ID 기반 Cortex-A9는 **로그 기반 도출**이며 로그의 명시적 문자열이 아니다. 물리 RAM 용량과 정확한 SoC는 `UNKNOWN`. Recovery 속성 덤프에 Android 4.2.2/API 17/JDQ39, `LGE/koecn/koecn`, `TCC893X_EVM`, `user/release-keys`가 있으나 정상 부팅 전체의 확정값이 아니다. [로그 보고](STG01_KR_VEHICLE_LOG_EVIDENCE_REPORT.md).

내장 eMMC는 로그상 7.28 GiB, p1~p23 열거, p2 `/system`, p3 `/data`, p5 `/cache`, p11 `/snapshot` 등의 매핑이 나온다. **2026-12-04 정정**: 이 매핑의 출처는 **Recovery 세션 로그의 `recovery.emmc.fstab` 테이블 단일 건**이며, 이전에 병기했던 "Kernel fstab"은 존재하지 않는다(Kernel Log에 `fstab_name`·`/boot emmc`·마운트경로+`by-num/pN` 결합 행 **0건**). 테이블은 22행 = eMMC 19행 + 비-eMMC 3행(`/tmp`, `/sdcard`=`mmcblk1` 외장 SD, `/usb`=`sda1`)이다. **선언과 마운트 관측은 별개 계층**으로, 마운트가 관측된 것은 p2·p3·p5·p15·p16·p18·p19·p20·p21·p22이고 p1·p6·p8·p9·p11·p12·p13·p14·p17은 **선언만** 존재한다. raw 파티션에 마운트 기록이 없다는 사실을 장애·미사용·손상의 근거로 사용하지 않는다. 외장 SD는 별도다. Recovery 로그 10건과 updater 호출 단서는 Recovery 진입·복구 성공이 아니다. `LGUInitDecrypt`와 검증 호출·성공 표기는 로그 문맥의 관측이며 알고리즘과 실행 파일은 `UNKNOWN`. USB gadget 설정·Host 드라이버 기록은 ADB 활성화 또는 물리 포트 역할의 증명이 아니다. FASTBOOT 로그는 OEM hibernation 문맥이며 Android bootloader fastboot와 동일시하지 않는다. **2026-12-04 보정**: 이 로그의 `PM_*`·`[FASTBOOT]` 줄은 `<12>`/`<11>` priority(facility 1 = `LOG_USER`)이며 커널 `printk`는 facility 1을 만들 수 없다 → `QUICKBOOT_LOG_FACILITY: OBSERVED_REPORTED`, `QUICKBOOT_USERSPACE_LOGGING: SUPPORTED_HYPOTHESIS`, `QUICKBOOT_LOG_WRITER: UNKNOWN`(OEM 수정 커널 예외와 수집·변환 경로 개입 미배제). 이 계층 차이는 구현 차이의 증거가 아니므로 `QUICKBOOT_IMPLEMENTATION_DIFFERENCE: HYPOTHESIS`. C457에는 `PM_HIBERNATION_PREPARE` **식별자가 존재**하며(`suspend.h:272`, `hibernate.c:1373`) 문자열로 출력하는 코드만 미발견이다 — 식별자 부재와 출력 문자열 미발견을 구분하고, 절대 출력하지 않는다고 확정하지 않는다. `setSystem` 검색 결과는 오탐이다. Engineering Activity 및 `com.lge.ivi.engineermode` 관련 로그는 구현 본체 확보나 ADB 가능성을 뜻하지 않는다. Factory Mode와 ADB는 확인한 메뉴 범위에서 미발견이며 기능의 절대 부재가 아니다. 민감한 로그 원문과 진입 정보는 `PRIVATE_RESTRICTED`다.

국내 `upgrade.lgk`는 1,741,294,433 bytes, SHA-256 `7ebbbec95e31492ad84b4e4e575ee78d6b430a21b81373e2bbb28ce73e1b76b1`로 RAW 내 사본과 기존 기록이 일치했으나 진본 인증 및 내부 형식은 `UNKNOWN`. `SIGNATURE.mpd`는 12,209 bytes이며 지도 관련 자료로 조사되었고, 내부 파일 검증·불일치 원인은 미해결이다. `.npkg` 플랫폼 필드는 구조화 문자열이다. 미국형 JNI에서 확인한 AES/RSA 및 SHA 경로는 `VERIFIED_STATIC`이나 국내 구현이나 런타임 강제의 근거가 아니다. 일부 과거 보고의 CRC 전체 미검증 표현은 3절의 **5개 표본** 일치와 구분한다. LGK 내부 또는 eMMC에 앱이 반드시 존재한다는 과거 추정은 입증되지 않았다. [EXP-20261201-02](EXP-20261201-02_REPORT.md), [EXP-20261202-01](EXP-20261202-01_REPORT.md). **2026-12-04 신규 출처**: 2018년 LG `LAN6000`/`LAN6200`/`IAH8434UMNG`(Telechips `TCC8931`, Android 4.2.2)의 `upgrade.lgk` 연구 기록이 4PDA에 보고되었으나 **원문 HTTP 403으로 `NOT_ACCESSIBLE`**이며 작성자·날짜·플랫폼·첨부는 **보고된 메타데이터**일 뿐이다. **중복 판정: `upgrade_parser`는 기존 4개 문서에서 이미 추적 중**이고 신규 출처는 같은 이름을 다른 계열에서 재보고한 것이므로 **연구 질문은 기존 범위와 중복, 대상·플랫폼 식별자만 신규**다. 국내 Stinger LGK 활용 가능성과 `STINGER_LGK_SYSTEM_EXTRACTION_FEASIBILITY`는 **`UNVERIFIED`**, K3 GT 자료 확보 경로는 **`K3GT_LGK_BASED_SYSTEM_ACQUISITION: RESEARCHER_REPORTED` / `K3GT_ANALYSIS_TOOL: ANTIGRAVITY_RESEARCHER_REPORTED` / `K3GT_INITIAL_ANALYSIS_REFERENCE: UNKNOWN`으로 세분화**한다. 신규 작업 ID·ROADMAP 변경 없음. 상세는 [외부 연구 호환성](UPSTREAM_COMPATIBILITY.md).

## 14. LGE 플랫폼과 비교 커널

국내 SD `CAR_LIST`의 CK/CK19는 `STD5-LGE`, 비교 K5 JF PE도 `STD5-LGE`, Tucson TLFL은 `STD5-MOBIS`로 기록된다. `ECN-LGE`를 국내 Stinger나 Tucson의 공통 값으로 본 초기 가설은 철회했다. K5 JF PE 버전 계열 유사성은 바이너리 동일성이 아니다. K5·Niro 포렌식, Optima·Ceed 판매자 자료, 공식 인증 목록, 공개 기기 목록, OSS와 수리업체 자료는 비교 근거다. 같은 판매 사이트의 항목 및 동일 원본 가능성이 있는 기기 목록은 독립 증거로 합산하지 않는다. [플랫폼 보고](STG01_LGE_PLATFORM_RESEARCH_REPORT.md), [외부 증거](STG01_STD5_LGE_EXTERNAL_EVIDENCE_REPORT.md).

**Ceed CD 비교 보완:** [Costantino·Matteucci 논문](https://doi.org/10.1007/s11416-022-00430-5)(2022-05-25, §3.1.3·4.1·4.2.1)은 유럽 Ceed CD의 Android 4.2.2 Gen5 iAVN에서 `com.lge.ivi.jar`, `ConfigurationManager`·`CarInfoManager`, 비시스템 앱의 OEM 인터페이스 접근과 연구진 앱 실행을 보고하며, 연구진 접근은 비Root였다. 이는 기존 Ceed JD 자료와 다른 차량·빌드다. `CEED_NON_ROOT_APP_EXECUTION: SUCCESS_REPORTED`, `K3_GT_NON_ROOT_APP_EXECUTION: UNKNOWN`, `STINGER_NON_ROOT_APP_EXECUTION: UNVERIFIED`, `STINGER_ROOT_REQUIRED_FOR_NATIVE_APP: UNKNOWN`. 개별 API 권한과 국내 적용성은 미검증이다. 비Root 앱과 Root 연구를 분리하는 것은 향후 설계 후보이며 기존 마일스톤은 변하지 않는다. [상세](STG01_LGE_PLATFORM_RESEARCH_REPORT.md).

Sportage QL `IA88613QLNG` 및 Sorento UM 계열 모델은 `COMPARISON_ONLY`; Sportage USB 회로 수리는 부팅 불능 복구가 아니다. Carnival KA4 후석 RSE의 QuickBoot는 국내 Stinger AVN 근거에서 제외한다.

`LGE_KOECN_COMMON_PLATFORM: SUPPORTED_HYPOTHESIS`; `KOECN_OFFICIAL_PLATFORM_DEFINITION: UNKNOWN`; `LGE_SOFTWARE_LINEAGE: UNKNOWN`; `KR_STINGER_PHYSICAL_MODEL: UNVERIFIED`; `KR_STINGER_SYSTEM_BINARY_IDENTITY: UNVERIFIED`. `IAH8502CKNG`, `IAH8503CKNG`, `LAN6120EKJF`, `LAN6002EKJD`, 부품번호 `96560-J5470FHV` 및 `96560-J5451FHV`는 공개 자료의 후보이지 국내 실물 식별이 아니다.

[C457 커널](https://github.com/C457/android_kernel_kia_tcc893x) 기준 commit `85915ecabdc7dc619f4d3033fd24f8de6990e12f`, tree `84fed3ffde378fca9d634e554b5b2808203ee3fc`, Linux 3.1.10, TCC893X/DAUDIO 소스다. 최초 commit 제목과 실제 출처는 구분한다. 기존 SDK와 소스 차이는 [타당성 보고](STG02_TCC893X_QEMU_FEASIBILITY_REPORT.md)에 기록됐다. Mac APFS 대소문자 충돌로 작업 트리 무결성을 가정하지 않았으며 BC250 case-sensitive 트리에서 25,549 파일 일치, mismatch 0으로 보고했다. GCC `arm-eabi 4.6`을 이용한 독립 in-tree 빌드가 성공했다. 연구 커널과 국내 순정 커널의 동일성은 `UNVERIFIED`다.

| BC250_ONLY 산출물 | 기록된 크기 | SHA-256 또는 근거 |
|---|---:|---|
| zImage | 3,578,476 B | `51176de79b6c1984e571fa6cedebe57856ea7698a22a935ebe4278bdea1d18b4` |
| vmlinux | 95,897,885 B | `916a51992418d618e3dd2bd80f16a97d3a65f69f7950d7cd440d65d8eaa05f86` |
| Image | 8,894,420 B | `b7ecee5a…f83` (보고서 축약) |
| System.map | 기록 참조 | [빌드와 보존 manifest](STG02_TCC893X_QEMU_FEASIBILITY_REPORT.md), `analysis/B1B_ARCHIVE_SHA256_20261130.txt` (`BC250_ONLY`) |

## 15. BC250 QEMU 관측과 후속 정정

BC250 격리 환경에서 QEMU 11.1.3 ARM TCG와 연구용 machine을 이용했다. 기존 내장 machine의 ARM guest smoke, boot protocol과 ATAG 경로에서 연구 machine으로 발전했다. 압축 해제, page table 초기화, MMU 활성화와 가상 주소 실행, 출력 Image 일치가 기존 로그에 기록됐다. `0x10008000`은 연구 빌드 압축 해제 목적지이고 `0xc0008000`은 가상 entry다. 이 주소를 실차 물리 배치로 일반화하지 않는다. [QEMU 연구](STG02_TCC893X_QEMU_FEASIBILITY_REPORT.md), [12월 1일 관측](EXP-20261201-01_REPORT.md).

초기 BSS 쓰기에서 Data Abort (`DFAR 0xc0884000`, `DFSR 0x808`)가 기록됐다. 연구용 압축 해제 출력 RAM 범위를 `0x87c000`에서 `0xa76000`으로 확장한 기존 실행의 `run_01`, `repeat_02`는 PASS, 동일 마일스톤을 보고한다. `bss_loop_exit` `0xc067a088`과 `start_kernel` breakpoint `0xc067a4d8`에 도달했고 controller는 `planned_terminal_stop`으로 종료했다. 이 breakpoint는 본문 실행이 아니다. BSS 전 바이트 zero-fill은 검증되지 않았다. r4로 추정한 범위도 확정하지 않는다. SCTLR의 raw byte열과 endian을 적용한 정수 해석은 별개이며, 불확실한 값은 추정하지 않는다.

[12월 3일 보고](EXP-20261203-01_REPORT.md)는 기존 `BSS_RAM_RANGE_RUN_20261201` manifest 27/27 OK, 두 실행의 14/14 마일스톤 일치 및 `guest_exception` 미관측을 보고했다. 기존 산출물의 읽기 전용 검증이지 신규 실행은 아니다. 이 보고는 220행 research 사본을 근거로 UART가 전무하다고 기술했으나 실행 바이너리와 소스의 대응이 쟁점이다.

**사용자 제공 후속 보고 요약 (`USER_SUPPLIED_REPORT_SUMMARY`, 원문 미확인)**: 실제 실행 바이너리 대응 machine 소스는 332행이며 220행 research 사본과 다르다. UART byte-sink shim 구현과 실제 출력 관측이 보고됐다. 이는 실제 TCC UART 모델이 아니다. GIC, Timer, PL310 및 실제 TCC UART 모델은 구현되지 않았다고 보고됐다. 후속 요약은 기존 보고의 장치 부재 일반화 및 UART 우선 구현 제안에 정정을 제시한다. 사용자 최종 승인 여부를 확인할 독립 기록은 찾지 못해 승인 상태는 UNKNOWN이다. 실제 `start_kernel` 이후 병목은 관측되지 않았으므로 특정 장치의 필수성이나 첫 정지 지점을 확정하지 않는다. 후속 원문과 바이너리 대응을 이번 작업에서 독립 검증하지 않았다.

| 항목 | 상태 |
|---|---|
| MACHINE_SOURCE_PROVENANCE | VERIFIED_REPORTED |
| UART_SHIM | IMPLEMENTED_AND_OBSERVED_REPORTED |
| BSS_LOOP_COMPLETION | VERIFIED_REPORTED |
| BSS_FULL_ZERO_FILL | NOT_VERIFIED |
| START_KERNEL_BREAKPOINT | VERIFIED_REPORTED |
| START_KERNEL_BODY_EXECUTION | NOT_OBSERVED |
| POST_START_KERNEL_BLOCKER | UNKNOWN |

## 16. Linux/Android와 VM5

범용 Android 4.2.2/API 17 ARM 이미지 `system.img` 576,716,800 B 및 `ramdisk.img` 184,266 B는 기존 기록상 BC250에 있다. 이는 LGE OEM 이미지가 아니다. 기존 emulator는 경로 오류 후 `BOOT_EXIT=139`로 실패했다. SIGSEGV 원인은 `UNVERIFIED`; 호스트 호환성은 가설이다. 최소 Linux initramfs와 PID 1, Linux Shell, Android userspace, `Hello, Stinger!`, 이후 LGE OEM framework 및 순정 UI 연구는 목표이지 실현 결과가 아니다. OEM 이미지와 의존성이 없어 UI 재현은 차단된다. [12월 3일 보고](EXP-20261203-01_REPORT.md).

공식 로드맵은 M1 동일 빌드 자료·PC 정적 분석 부분 진전, M2 실차 ADB/Root `NO_GO`, M3 실차 앱 실행 검증은 미착수이며 최소 APK 제작은 완료 보고됐다. STG00 완료, STG01~06 기존 수행 범위 상태와 STG07 실차 실행과 STG08~12 미착수는 [ROADMAP](../ROADMAP.md)을 따른다. VM5 공식 완료 조건은 기존 문서에서 발견되지 않았고, **2026-12-04 사용자 승인으로 연구 기준을 신규 확정**했다(아래). 과거 `NOT_ACHIEVED`와 `ACHIEVEMENT_UNVERIFIED`는 정의 부재 및 관측 범위가 다른 기록이며, 확정된 정의 적용 이후에는 아래 정의를 단일 기준으로 쓴다. 이전 보고서(`EXP-20261202-01`, `EXP-20261203-01`)의 해당 표기는 **작성 당시 기록으로 보존**하며, 현재 상태는 아래 표와 §17 상태 요약을 따른다.

**이전 승인 대기 제안(2026-12-03) → 2026-12-04 승인 완료**: “C457 Kernel이 QEMU Research Machine에서 Linux userspace PID 1의 실제 실행에 도달”이라는 제안이 아래와 같이 체크포인트 정의로 확정되었다.

**VM5 정의 — 2026-12-04 사용자 승인으로 확정**

이 정의는 **기존 문서에서 발견된 공식 정의가 아니며**, 이번 사용자 승인으로 새로 확정한 **연구 기준**이다.

> VM5 = **비교 커널(C457) 기반 최소 Linux userspace 부팅 검증 단계**

| # | 체크포인트 | 상태 |
|---|---|---|
| 1 | 커널 압축 해제 및 Image 일치 | **`VERIFIED_REPORTED`** |
| 2 | MMU 활성화 및 가상 주소 실행 | **`VERIFIED_REPORTED`** |
| 3 | BSS 루프 종료 지점 도달 | **`VERIFIED_REPORTED`** |
| 4 | `start_kernel` breakpoint 도달 | **`VERIFIED_REPORTED`** |
| 5 | Linux 플랫폼 초기화 | **`NOT_OBSERVED`** |
| 6 | Linux userspace PID 1 실제 실행 | **`NOT_OBSERVED`** |

- **VM5 완료 조건 = 체크포인트 6(Linux userspace PID 1의 실제 실행 확인)**.
- `BSS 전체 zero-fill`: **`NOT_VERIFIED`**. `start_kernel` 본문 실행: **`NOT_OBSERVED`**.
- **최소 Shell 동작**은 완료 조건이 아닌 **추가 검증 지표**로 관리한다.
- **Android userspace 및 OEM UI는 VM5 완료 조건에 포함하지 않는다**(별도 단계).

| 항목 | 상태 |
|---|---|
| `VM5_DEFINITION` | **`APPROVED`** |
| `VM5` | **`NOT_ACHIEVED`** |
| `QEMU_RESEARCH` | **`PRESERVED` / `PAUSED`** |
| `POST_START_KERNEL_BOTTLENECK` | `UNKNOWN` |

위 `PAUSED`는 기존 C457/TCC893x 연구 machine 트랙을 뜻한다. 별도의 stock QEMU 범용 ARM Linux 및 Android init 실험은 후속 사용자 승인으로 수행했으며 그 결과는 17절에 기록한다. VM5의 C457 완료 조건은 바뀌지 않는다.

## 17. 현재 상태와 연구 백로그

### 12월 5~6일 후속 보고

2026-12-06 [Android 패키지 구조 후속 분석](EXP-20261206-09_ANDROID_PACKAGE_ARCHITECTURE.md)은 AOSP 4.2.2의 부팅 스캔·패키지 등록·컨테이너 서비스·설치 데몬·Activity 권한을 정적으로 확인했다. 별도 설치 UI의 파일명 미발견은 패키지 관리 전체 부재를 확정하지 않는다. K3·국내 OEM의 실제 구현과 활성 상태는 미확인이다. LGK 내부 형식은 신규 직접 근거 부족으로 기존 제한부 종결을 유지한다.

EXP-20261206-09 사용자 판정은 `APPROVED_WITH_LIMITATIONS`다. [독립 후속 연구](EXP-20261206-10_INDEPENDENT_RESEARCH.md)는 범용 API 17 ODEX의 실제 정적 분석과 의존성 처리를 부분 검증했다. 이는 국내 OEM 정책이나 APK 실행 성공의 증거가 아니다. LGK 결론과 실차 NO_GO는 유지하며 독립적 신규 증거 연구는 계속 가능하다.

EXP-20261206-10은 `APPROVED_WITH_LIMITATIONS`다. [후속 표본 검증](EXP-20261206-11_ODEX_PIPELINE_AND_EVIDENCE.md)은 범용 API 17의 소형 및 시스템 ODEX를 DEX와 Java 형태로 변환해 일부 AOSP 호출과 대조했다. 일부 메서드는 JADX 복원에 실패했으며 OEM 정책·실차 실행은 여전히 미확인이다.

EXP-20261206-11은 `APPROVED_WITH_LIMITATIONS`, 범용 API 17 ODEX 환경은 `CLOSED_WITH_LIMITATIONS`다. JADX 출력은 복원된 분석 자료이며 OEM 원본 Java 소스가 아니다. K5 JF PE 러시아 판매 목록은 기존 후보의 재확인이다. 신규 공개 파일 조사에서 국내 OEM 바이너리나 독립 복구 직접 증거는 확보하지 못했으며, 독립 자료의 추가 탐색은 허용 범위에서 가능하다.

독립 자료 탐색에서 [해외 IONIQ 포럼 색인](https://forums.automobile-propre.com/topic/logs-dune-ioniq-ev-hcking-8809/)의 2018년 게시 내용은 `koecn`·TCC893x·Android 4.2.2 비교 로그와 SD상의 APK에 대한 질문을 제시한다. 직접 원문 열람은 도구 오류로 실패했고 검색 색인만 확인했다. 차종·지역·빌드와 설치 성공은 검증되지 않았으며 실행 가능한 파일이나 국내 설치 정책의 증거가 아니다. 기존 논문 및 K5 판매 목록은 신규 독립 사례로 다시 집계하지 않는다.

직전 독립 시스템 자료 확보 조사는 `APPROVED_WITH_LIMITATIONS`다. 후속 LGK 병목 재평가에서 기존 K3 자료는 시스템 이미지 확보에 관한 연구자 보고이고, 국내 동일 형식·바이너리의 독립 검증은 아니라는 점을 재확인했다. 국내 LGK의 확인된 말미 표시는 내부 형식 전체를 증명하지 않는다. 사용한 비교 도구의 입력 조건 불일치는 모든 도구에 대한 불가능 판정이 아니다. 내부 형식·updater 구현과 동일 빌드 시스템 구성요소의 부족이 핵심이며 LGK `CLOSED_WITH_LIMITATIONS`는 유지한다.

[제품 모델 후속 조사](EXP-20261206-12_MODEL_EVIDENCE_REVIEW.md)에서 제3자 수리 목록의 Stinger `IAH7102CKNG`·부품번호 연결을 새 비교 후보로 확인했다. 국내 실물 장착·동일 빌드와 해당 기기의 복구 성공은 미검증이다. 공식 OSS·OEM 바이너리는 새로 확보하지 못했다.

EXP-20261206-12는 사용자 판정 `APPROVED_WITH_LIMITATIONS`다. 2026-12-06 보유 자산 점검은 `APPROVED_WITH_LIMITATIONS / COMPLETED_WITH_LIMITATIONS`다. BC250의 `stinger-native-data/reference/`에 미국 CK19 V140과 유럽 TLFL V140 보관 디렉터리, `analysis/stg03-06-usa/`·`stg03-11-tucson-eu/`에 분석 산출물, `manifest/`에 양쪽 인벤토리가 존재함을 확인했다. Mac의 유럽 보관본과 미국 Navi APK·JNI 사본도 확인했으며 두 작은 미국형 파일은 양쪽 SHA-256이 기존 값과 일치했다. Mac 미국 전체 펌웨어 사본은 `NOT_LOCATED`이며 삭제 또는 부재를 뜻하지 않는다. 해외 userdata의 updater·Engineering 등록은 APK 본체 확보가 아니다. 이번 목록 범위에서 신규 시스템 APK/ODEX는 발견하지 못했으며 암호화된 내용과 미조사 영역의 부재를 뜻하지 않는다. 전체 대용량 자산은 이번에 재해시하지 않아 현재 전체 무결성은 재검증하지 않았다.

범용 API 17 ODEX 환경, 기존 AOSP 패키지 관리 구조, 국내 진단 로그 및 LGK의 기존 분석은 각각 `CLOSED_WITH_LIMITATIONS`다. 동일 분석은 신규 증거 없이 반복하지 않으며 새 자료의 허용된 정적 분석은 가능하다. 이 시점의 K3 시스템 파일 `NOT_ACQUIRED`는 이후 비교 이미지 수령으로 갱신됐으며 신규 증거가 실차 시험 승인을 뜻하지 않는다.

K3 연구자는 바이너리와 관련 자료의 공유가 어렵다고 알렸다. 개별 바이너리의 실제 추출·보존 여부는 미검증이며, 도구의 제한과 실제 기술적 추출 가능성은 별개다. 추가 바이너리·키·우회 방법이나 차량 시험·추출을 요청하지 않고 자발적으로 가능한 텍스트 기반 기존 분석의 교차 확인을 중심으로 협력한다. 국내 구현 및 실차 적용은 여전히 미검증이다. 별도로 정당하게 확보한 신규 자료가 있다면 출처·공유 범위·차량/빌드·원경로·크기·해시 및 의존성을 확인한 후 허용된 정적 분석을 한다.

K3 협력 방향 변경은 사용자에게 `APPROVED`됐다. [해외 내비 인터페이스 정적 조사](EXP-20261206-13_NAVIGATION_INTERFACE_STATIC.md)는 기존 미국 MOBIS APK의 Binder·native 선언·차량 계기판 및 GPS broadcast 호출과 국내 구성표의 선택 필드를 검토했다. 국내 LGE 동일 구현·앱 접근 권한·HUD 동작이나 APK 설치 성공의 증거는 아니다.

추가 K3 인계 문서 4종은 사용자 제공 비공개 자료로 보존하고 버전별 보고·계획·정정을 구분해 내부 검토했다. 시스템 바이너리는 포함되지 않았으며 공유 제한과 독립 미검증 상태는 유지한다. 국내 LGK·설치 경로·독립 복구 및 실차 NO_GO 판정은 변경하지 않는다.

EXP-20261206-13과 K3 문서 비교는 `APPROVED_WITH_LIMITATIONS`다. [Manifest·DEX 선택 검증](EXP-20261206-14_NAVIGATION_IPC_VERIFICATION.md)은 해외 APK 사본의 서비스 선언과 Binder→native 선언 호출을 보강했으며, native 본체·국내 OEM 동일성·일반 앱의 실제 접근은 여전히 미검증이다. K3 문서의 기술적 세부 사항은 공개하지 않고 연구자 보고로만 내부 관리한다.

EXP-20261206-14는 `APPROVED_WITH_LIMITATIONS`다. [JNI 보유 범위 후속 확인](EXP-20261206-15_JNI_SCOPE.md)은 현재 점검한 해외 ELF의 선택 동적 심볼 및 로더 참조를 구분했다. 대상 native 구현 본체와 직접 JNI 연결은 확인되지 않았다. 해외 IPC/JNI 연구는 제한부 종결을 제안하며, 국내 APK 목표 및 K3 텍스트 협력은 유지한다.

EXP-20261206-15는 `APPROVED_WITH_LIMITATIONS`, 해외 Navigation IPC 및 JNI 정적 연구는 각각 `CLOSED_WITH_LIMITATIONS`다. K3 추가 질문은 보류하며 비공개 초안을 보존한다. [보유 자산 감사 및 선택 분석](EXP-20261206-16_ASSET_AUDIT.md)은 국내 복제본 내비 구성 3개와 C457 비교 Binder·ashmem 구현을 살폈다. 이는 국내 설치 정책이나 실차 기능 활성화의 근거가 아니다.

`EXP-20261206-17 / COMPLETED_WITH_LIMITATIONS`: 사용자가 K3 비교 이미지 자료를 제공하여 비공개 보존 및 Phase A–C 정적 분석을 수행했다. 시스템 이미지의 ext4 구조와 일부 구성요소를 확인했고 대표 ODEX의 복원 파이프라인을 표본 검증했다. 읽기 전용 파일시스템 검사에서 오류가 보고되어 무손상으로 판정하지 않는다. 이미지의 순정성·제조사 진본·국내 Stinger 동일성과 설치·실행 정책은 미검증이다. Phase D 이후 분석은 아래 후속 기록을 따른다. 과거 개별 바이너리 공유 거절 이력과 이번 제한된 이미지 제공은 구분한다.

EXP-20261206-17은 `APPROVED_WITH_LIMITATIONS`다. 대용량 비교 이미지·선택 시스템 파일 및 파생물은 BC250 우선 보관한다. 사용자 승인에 따라 국내 SD RAW의 Mac 사본은 양쪽 해시 대조 후 제거했으며, 별도 물리 장치의 독립 백업은 미확인이다. 실제 경로·해시·Mac 사본 상태는 Git 제외 `private-research/RESEARCH_ASSET_LOCATIONS.md`를 따른다. SYST 오류와 실차 NO_GO는 유지한다.

**2026-12-07 K3 Phase D:** `EXP-20261207-01 / APPROVED_WITH_LIMITATIONS`. 사용자 승인으로 K3 비교 이미지에서 PMS·AMS, 설정 및 두 런처를 정적 분석했다. 네 ODEX의 Smali·DEX 변환과 선택 클래스 출력을 확인했고, 패키지 설치·삭제 권한 검사, 서명 비교 및 별도의 Activity 접근 검사에 대한 직접 근거를 확보했다. K3 런처 두 종류의 Manifest 구성 차이도 확인했다. K3 결과를 국내 Stinger 정책이나 런타임 성공으로 일반화하지 않는다. 상세는 Git 제외 `private-research/EXP-20261207-01_K3_PHASE_D.md`.

**Phase D 보완:** `EXP-20261207-02 / APPROVED_WITH_LIMITATIONS`. K3의 최상위 APK 93개 Manifest를 정적으로 인벤토리화하고 OEM 메뉴와 Framework 의존 관계 일부를 추적했다. 조사한 Manifest에서 표준 APK 설치 MIME·설치/삭제 Activity 선언은 찾지 못했으나 모든 설치 인터페이스의 부재를 증명하지 않는다. OEM 전체 메뉴의 사전 정의 항목 구성은 직접 코드 근거가 있지만 일반 앱의 실제 표시 정책은 미검증이다. 비공개 상세: `private-research/EXP-20261207-02_K3_PHASE_D_SUPPLEMENT.md`.

**Phase D 최종 보완:** `EXP-20261207-03 / APPROVED_WITH_LIMITATIONS`; 사용자 승인으로 Phase D `CLOSED_WITH_LIMITATIONS`. 기존 코드에서 메뉴 항목과 리소스 ID, 차량·옵션 조건 및 메뉴 DB 사용 관계를 추가 확인했다. 앱 관리 후보와 PMS·AMS 디컴파일 실패의 영향도 제한적으로 검토했다. 국내 최초 설치·서명·실행과 독립 복구는 미확인이다. 비공개 상세: `private-research/EXP-20261207-03_K3_PHASE_D_FINAL.md`.

**K3 Phase F:** `EXP-20261207-04 / APPROVED_WITH_LIMITATIONS`, Phase F `COMPLETED_WITH_LIMITATIONS`. 사용자 승인된 두 비교 이미지의 전후 해시와 boot 헤더 경계를 확인하고, ramdisk 설정 및 커널 내장 빌드 설정을 읽기 전용 분석했다. 두 K3 이미지의 커널 영역은 동일하다. K3 Recovery fstab의 19개 eMMC 선언은 국내 Recovery 로그 표의 번호·마운트 지점·형식과 일치하지만 내용이나 복구 가능성을 증명하지 않는다. 일반 부팅 init에는 기존 Setting ODEX 의존성과 순서가 일치하는 classpath가 선언돼 있다. 국내 바이너리 동일성·실제 설정 적용·독립 복구는 미검증이다. 비공개 상세: `private-research/EXP-20261207-04_K3_PHASE_F.md`.

**K3 Phase E:** `EXP-20261207-05 / APPROVED_WITH_LIMITATIONS`. K3 Framework의 선택된 차량 정보·제품 구성 조회 API와 Binder 서비스 본문, 이벤트 수신 등록 구조를 정적으로 확인했다. 조회값의 단위·유효성과 일반 앱의 권한·실제 데이터 수신, 국내 Stinger 동일 구현은 미검증이다. 비공개 상세: `private-research/EXP-20261207-05_K3_PHASE_E.md`.

**Phase E 최종 보완:** `EXP-20261207-06 / APPROVED_WITH_LIMITATIONS`; Phase E `CLOSED_WITH_LIMITATIONS`. 표준 위치 권한 선언과 선택 내비게이션 상태 서버, 차량 정보 캐시 초기화·일부 갱신 구조를 확인했다. 일반 앱의 OEM 서비스 접근, 선택 데이터의 실제 갱신·유효성 및 국내 적용은 미확인이다. 실제 서비스 호출·차량 제어는 하지 않았다. 비공개 상세: `private-research/EXP-20261207-06_K3_PHASE_E_FINAL.md`.

**K3 Phase G:** `EXP-20261207-07 / COMPLETED_WITH_LIMITATIONS / 사용자 리뷰 대기`. BOOT·스냅샷 관련 네 입력의 전후 해시를 확인하고 비민감 표지·선택 초기화 코드를 정적 비교했다. 기존 120 MiB 사본의 원본 prefix 및 zero 패딩 관계를 재검증했지만 Bootloader 형식, 스냅샷의 완전한 구조, 장애 원인 및 독립 복구는 미확인이다. K3 1차 이미지 연구의 제한부 종결을 제안하며 국내 APK 목표 달성과 구분한다. 실차 NO_GO 유지. 비공개 상세: `private-research/EXP-20261207-07_K3_PHASE_G.md`.

### 12월 7일 보안 및 범용 Android 후속 연구

- **EXP-20261207-08 및 보완:** 사용자 승인 `APPROVED_WITH_LIMITATIONS`. K3 비교 구현에서 공개 보안 수정과 관련된 특정 검사 부재를 확인했으나 전체 CVE 패치 부재나 취약 상태의 증거는 아니다. OpenSSL·미디어·커널 패치 상태와 국내 적용성은 미확인이다. Heartbleed 수정 이력의 후속 정정도 승인됐다.
- **EXP-20261207-09~15:** 가상화 타당성 조사 후 범용 ARM 및 x86 Android Emulator는 각각 SIGSEGV로 실패했다. 각각의 정확한 원인과 공통 원인 여부는 `UNKNOWN`이다. 스마트폰 포팅은 외부 연구자 보고이며 재현 가능성은 미검증이다. 사용자 지시에 따라 TCC893x 전체 에뮬레이션은 후순위로 두고 BC250 stock QEMU의 범용 ARM 경로를 검토했다.
- **EXP-20261207-16~18:** stock QEMU의 표준 ARM 머신에서 범용 Linux 사용자 공간을 관측했다. 해당 Linux 시험의 PID 1은 직접 관측하지 못했다. 별도 범용 Android API 17 ramdisk 시험에서는 Android init/PID 1을 직접 관측했다. 이는 전체 Android 부팅이나 기존 C457 VM5 달성이 아니다. 각 결과의 사용자 판정은 `APPROVED_WITH_LIMITATIONS`다.
- **EXP-20261207-19~21:** Native 서비스 후속 시험은 당시 이미지 출처·SDK 이용 조건 확인이 부족해 `PREFLIGHT_BLOCKED`였다. 이는 기술적 부팅 실패가 아니다. 사용자 리뷰는 각각 `APPROVED_WITH_LIMITATIONS`이며 후속 사용자 직접 약관 수락 및 공식 설치로 기존 차단 조건을 다시 평가했다.
- **EXP-20261207-22 / APPROVED_WITH_LIMITATIONS:** 사용자가 SDK 약관을 직접 검토·수락했고, 프로젝트 전용 SDK의 라이선스 기록과 공식 API 17 ARM r6 설치를 확인했다. 기존 이미지와 공식 설치본의 주요 파일 7개는 SHA-256이 일치한다. 별도 이미지 ZIP의 체크섬 검증은 수행하지 않았다. 격리된 stock QEMU 단일 시험에서 Android init/PID 1과 가상 블록 장치를 관측했으나 `/system` 마운트 실패 후 중단했다. Native ELF·servicemanager·Zygote·SystemServer·PackageManager는 관측하지 못했다.

**EXP-20261207-23 / 사용자 리뷰 대기:** 기존 QEMU 소스에서 virtio 버스 배정과 guest 열거 순서가 다를 수 있음을 확인했다. 기존 ext4 오류는 비교 커널의 동일 문구와 작업 이미지의 기능 비트를 근거로 장치 순서·구형 커널 호환성의 복합 문제로 추정하지만 당시 실제 매핑과 원인은 미확정이다. 신규 폐기용 이미지를 구형 기능 구성으로 만들고 virtio 버스를 명시한 단일 범용 시험에서 세 ext4 마운트와 Android 셸 출력을 관측했다. fstab과 결과는 의도한 system/cache/data 매핑을 뒷받침하나 백엔드별 guest 식별은 직접 확인하지 못했다. Binder 사용, servicemanager·Zygote·SystemServer·PackageManager 정상 초기화는 미관측이다. 입력 4개의 실행 전후 해시는 일치했다. 비공개 보고서·로그·실제 자료 위치는 Git 제외 자료 위치 기록을 따른다. OEM 이미지·APK·실차는 실행하지 않았다.

**K3 GT 연구자 보고** — 사용자가 기존 시스템 구성 및 후속 분석 결과를 전달했다. 기존 이미지의 작성자·발신 이력은 미검증이며 원본은 사용자 요청으로 삭제했다. 기술적 세부 내용은 Git 제외 내부 자료에서 `RESEARCHER_REPORTED`로 관리한다. 공유 제한과 검증 수준은 위의 최신 기록을 따른다. APP02는 텍스트 증거를 평가했으나 국내 최초 설치 경로·서명·앱 실행 정책과 실차 `NO_GO`는 변하지 않는다.

**2026-12-06 EXP-07 당시 사용자 승인 이력** — `EXP-20261206-07: APPROVED_WITH_LIMITATIONS / COMPLETED_WITH_LIMITATIONS`, `OVERSEAS_FIRST_INSTALL_EVIDENCE_RESEARCH: COMPLETED_WITH_LIMITATIONS`, 당시 `APP_INSTALL_RESEARCH: PAUSED_PENDING_NEW_EVIDENCE`. Veloster 설치·일반 앱 UID 실행 및 i30 설치·USB 갱신은 `RESEARCHER_REPORTED`다. Veloster의 root 없는 최초 설치는 `UNVERIFIED`, i30 USB 갱신의 실제 실행 분기는 `UNKNOWN`이다. 앱 UID는 설치 주체의 권한, OEM 정책, 개발자 서명 허용 또는 국내 적용성을 확정하지 않는다. 국내 최초 설치·앱 실행 경로는 `NOT_CONFIRMED`, 서명·ADB 정책과 커널 CVE 패치 상태는 `UNKNOWN`, 독립 복구는 `UNVERIFIED`다. `HELLO_STINGER_APK_BUILD: COMPLETED_REPORTED`, 당시 `K3_SYSTEM_ARTIFACTS: WAITING_FOR_EVIDENCE`, 실차 앱 설치·ADB·Root·펌웨어 변경은 `NO_GO`다. 현재 K3 증거 검토와 파일 수령 상태는 위 후속 기록 및 상태표를 따른다.

제공 가능한 텍스트의 출처·대상 빌드·분석 범위를 확인하되 목록이나 연구자 설명만으로 독립 구현 분석을 주장하지 않는다. 실제 바이너리 동일성과 빌드 계열 비교를 구분하며 추가 실차 시험이나 추출은 요청하지 않는다. 해외 최초 설치 사례, 기존 AOSP 설치기·국내 로그·LGK 통계는 신규 증거 전 반복하지 않는다. 이 보류는 최신 [AGENTS.md](../AGENTS.md)의 정적 보안 연구 자율 범위를 제한하지 않는다.

`EXP-20261206-06`은 사용자 리뷰로 `APPROVED_WITH_LIMITATIONS / COMPLETED_WITH_LIMITATIONS`다. [최초 설치 후속 평가](EXP-20261206-07_FIRST_INSTALL_EVIDENCE.md)는 Veloster의 2026-10-22 일반 앱 UID 실행 보고와 i30의 3개 빌드 설치·동작 보고를 초기 공개 이력과 대조했다. i30 저장소에 복사된 Veloster 문서는 i30 독립 실차 증거가 아니다. i30 USB 앱 갱신은 기존 Hub 설치가 선행되며 실차 사용 분기는 `UNKNOWN`이다. 국내 최초 설치·실행 경로는 미확인이고 해당 사례 반복 연구는 신규 증거까지 보류한다.

2026-12-06 `EXP-20261206-04`는 `APPROVED_WITH_LIMITATIONS`로 승인됐다. 별도의 EXP-20261206-05 공개 웹 조사에서 새 LGE Gen5 자체 APK 설치·실행 사례는 확인되지 않았고, AOSP 4.2.2 PackageManager의 설치·서명·삭제 검사 일부를 직접 확인했다. 당시 PackageInstaller 동버전 원문은 접근 실패였으며 후속 [EXP-20261206-06](EXP-20261206-06_APK_INSTALL_RESEARCH.md)에서 원문을 확보·분석했다. [공개 근거 조사](EXP-20261206-05_PUBLIC_APK_EVIDENCE.md). 당시 자료 확보 계획은 위의 최신 K3 협력 상태로 대체한다.

2026-12-06 사용자는 설치 제한 구조·개발자 접근 정책의 PC 정적 연구를 허용했다. 기존 API 17 스텁과 C457 비교 커널 소스의 관찰, K3 GT 자료 우선순위 및 CVE 판단 한계는 [설치 정책 연구](EXP-20261206-04_INSTALL_SECURITY_ARCHITECTURE.md)를 따른다. 국내 서명·ADB 정책과 설치 경로는 여전히 미확인이다.

2026-12-06 사용자 리뷰로 `EXP-20261206-02`는 `COMPLETED_WITH_LIMITATIONS`, 최소 APK 빌드·DEX 035·V1 서명은 보고된 통과로 승인됐다. APK의 가상 실행은 미검증이다. 당시 에뮬레이터·QEMU 연구 보류 이후 별도 승인된 범용 시험은 위 최신 기록을 따른다. **국내 APK 설치·실행 경로가 최우선**이다. 설치·자체 서명·일반 앱 실행·삭제는 미확인이며 사용자 승인 없는 실차 접근과 설치는 금지한다. 최신 증거 대조와 최소 추가 자료는 [APP02 후속 조사](EXP-20261206-03_APP_INSTALL_EVIDENCE.md)를 따른다.

2026-12-06 추가 검토에서 APP02의 ADB 설치에 화면용 PackageInstaller가 필수라는 주장과 시스템 이미지만으로 모든 설치 정책을 확인할 수 있다는 주장은 근거 부족으로 정리했다. 당시 후속 순서는 [앱 실행 연구](EXP-20261206-01_APP_RESEARCH.md)에 보존하며 현재 우선순위는 ROADMAP을 따른다.

| 작업 | 확인한 범위 | 남은 질문 |
|---|---|---|
| EXP-20261205-05·06 · 국내 시스템 자료 | 국내 LGK 통계 분석과 기존 공개 도구의 직접 포맷 비교를 제한부 종결했다. 기존 보유 자료에서 국내 동일 빌드 시스템 구성요소를 확보할 경로는 찾지 못했다. | LGK 내부 형식·암호화 여부·시스템 구성요소 포함 여부는 미확인이다. M1 반복 조사는 신규 증거까지 보류한다. |
| EXP-20261205-05·06 · 복구 | 유럽 비교 자료의 snapshot을 ext4로 분류했던 초기 판정을 정정했다. 해당 snapshot은 파일시스템이 아니며 내부 배치 일부만 식별했다. 국내외 QuickBoot 비교 근거가 늘었다. | 두 지역의 구현 동일성과 국내 독립 복구 가능성은 미검증이다. |
| APP00·APP01 · 앱 설계 | 두 조사 모두 제한부 완료. 국내 OEM Framework 없이 표준 Android API만 쓰는 최소 앱은 설계 가능하다고 평가했다. | 국내 빌드와의 호환성 및 실제 실행은 미검증이다. |
| APP02 · 앱 설치 | 제한부 완료. 기존 국내 로그에서 USB 저장장치와 SD 마운트는 확인했으나 조사 범위에서 APK 설치 시도나 패키지 설치 UI의 근거를 찾지 못했다. | 국내 설치 경로는 `NOT_CONFIRMED`다. 설치 구성요소의 실제 존재, 서명 신뢰 정책, 설치 후 실행 진입점은 `UNKNOWN`이다. 실차 앱 설치는 `NO_GO`다. |

위 작업 ID는 Git에서 제외된 로컬 보고서를 가리킨다. 공개 저장소에서 확인할 수 있는 비교 근거는 [플랫폼 보고서](STG01_LGE_PLATFORM_RESEARCH_REPORT.md)와 [복구 평가](STG05_REPORT.md)에 있다. 후속 앱 설계와 국내 설치 경로 검증은 별도로 추적한다. 설치 경로 판정을 바꾸려면 국내 동일 빌드의 패키지 구성이나 실제 설치를 뒷받침하는 출처가 확인된 기록이 필요하다.

| 항목 | 상태 및 미해결 사유 | 근거 |
|---|---|---|
| 국내 Baseline | OBSERVED; 정확한 물리 모델·RAM 미확정 | [기준](BASELINE.md), [로그](STG01_KR_VEHICLE_LOG_EVIDENCE_REPORT.md) |
| SD | VERIFIED 기존 사본 범위; 내장 백업 아님 | [STG05](STG05_REPORT.md) |
| 국내 시스템 이미지, Engineering APK, OEM Framework | NOT_ACQUIRED / BLOCKED_BY_MISSING_BINARY | [공개 근거](STG01_PUBLIC_EVIDENCE_REPORT.md) |
| LGK/ENC/SIGN 및 국내 updater | 부분 관측·VERIFIED_STATIC 비교; 국내 내부 형식·구현 UNKNOWN. **2026-12-04**: 국내 `upgrade.lgk` 말미 2,052 B(0x804) 구조 영역의 `TER` 매직·위치 확인(`VERIFIED_STATIC`, 자체 hexdump 재계산). 트레일러 레이아웃 `PARTIALLY_IDENTIFIED`, 트레일러 전체 평문·키 유도·본문 암호 `UNVERIFIED`. 형식 `UNKNOWN` 유지 | [정적 분석 §1.3.1](EXP-20261201-02_REPORT.md), [로그](STG01_KR_VEHICLE_LOG_EVIDENCE_REPORT.md) |
| 국내 Root 적용성, 백업·복구 | UNVERIFIED / BLOCKED_BY_MISSING_EVIDENCE. **2026-12-04**: cmdline `bootparts`(hib 120 MiB / swp 136 MiB / 합 256 MiB)·`sys.quickboot.force.disable=1` 확인(`LOG_REFERENCE`). 실제 예약 이행·스냅샷 사용량·여유 공간·적용 시점 `UNVERIFIED`. 부팅 이후 스크립트 우회는 부팅 불능 시 작동하지 않으므로 독립 복구 수단 아님 | [STG04](STG04_REPORT.md), [STG05](STG05_REPORT.md), [복구 매트릭스](STG05_RECOVERY_MATRIX.md) |
| C457 빌드 | VERIFIED 기록; 국내 순정 동일성 UNVERIFIED | [빌드](STG02_TCC893X_QEMU_FEASIBILITY_REPORT.md) |
| 압축 해제, MMU | OBSERVED 기존 연구 | [QEMU](STG02_TCC893X_QEMU_FEASIBILITY_REPORT.md) |
| BSS 루프, start_kernel breakpoint | VERIFIED_REPORTED; 전체 zero-fill·본문 실행 미확인 | [12월 1일](EXP-20261201-01_REPORT.md), 15절 |
| C457 연구 machine의 Linux userspace·Android·OEM UI | NOT_OBSERVED; 별도 stock QEMU 범용 환경에서의 Linux userspace 및 Android init 관측과 구분 | [12월 3일](EXP-20261203-01_REPORT.md), 17절 |
| VM5 | 정의 **`APPROVED`**(16절, 2026-12-04 사용자 확정) / 달성 **`NOT_ACHIEVED`** | 16절 |
| M1 / M2 / M3 | 부분 진전 미달성 / NO_GO / 실차 실행 미착수, APK 빌드 완료 보고 | [ROADMAP](../ROADMAP.md) |
| 실차 ADB/Root | NO_GO | [안전 평가](STG05_REPORT.md) |

현재 우선순위는 [ROADMAP](../ROADMAP.md)의 P0~P3을 따른다. QEMU와 범용 에뮬레이터는 별도 트랙으로 보존하며 국내 앱 설치의 필수 선행 조건이 아니다. APP_INSTALL_RESEARCH의 보류는 기존 조사와 동일 분석의 반복에 한정한다. 신규 증거 기반 정적 연구는 AGENTS.md의 허용 범위를 따른다.

**상태 요약 (2026-12-07 문서 대조 기준)**

| 항목 | 상태 |
|---|---|
| `PROJECT_PRIMARY_GOAL` | `NATIVE_APPLICATION_EXECUTION` |
| `ENGINEERING_MODE_ENTRY` | `CONFIRMED_ON_VEHICLE` |
| `HELLO_STINGER_APK_BUILD` | `COMPLETED_REPORTED` |
| `KR_INITIAL_APK_INSTALL_PATH` | `NOT_CONFIRMED` |
| `KR_SIGNATURE_TRUST_POLICY` | `UNKNOWN` |
| `KR_ADB_ACCESS_POLICY` | `UNKNOWN` |
| `KR_APPLICATION_LAUNCH_PATH` | `NOT_CONFIRMED` |
| `KR_INDEPENDENT_RECOVERY` | `UNVERIFIED` |
| `K3_SYSTEM_ARTIFACTS` | `ARTIFACT_ACQUIRED` — 사용자 제공 비교 이미지, 제조사 진본 미검증 |
| `K3_INDIVIDUAL_BINARY_EXTRACTION` | 당사 선택 추출 `STATICALLY_VERIFIED`; 연구자 기존 개별 보존 `UNVERIFIED` |
| `K3_BINARY_SHARING` | 과거 개별 파일 `DECLINED`; 이번 이미지 `IMAGES_SUPPLIED_LIMITED` |
| `K3_IMAGE_PROVENANCE` | `USER_SUPPLIED_RESEARCHER_REPORTED / AUTHENTICITY_UNKNOWN` |
| `K3_SYST_FILESYSTEM` | `EXT4_READABLE_E2FSCK_ERRORS` |
| `K3_OEM_ODEX_ANALYSIS` | `REPRESENTATIVE_PIPELINE_PARTIALLY_VERIFIED` |
| `K3_APK_INSTALL_POLICY` | `UNVERIFIED` |
| `K3_TEXT_BASED_COLLABORATION` | `AVAILABLE_REPORTED` |
| `K3_APK_RUNTIME_VALIDATION` | `NOT_PERFORMED_REPORTED` |
| `OVERSEAS_FIRST_INSTALL_EVIDENCE_RESEARCH` | `COMPLETED_WITH_LIMITATIONS` |
| `APP_INSTALL_RESEARCH` | `REOPENED_FOR_EVIDENCE_REVIEW` — K3 Phase D 선택 정적 분석 완료(제한 있음), 국내 정책·실행 미확인 |
| `VEHICLE_APP_INSTALLATION` | `NO_GO` |
| `VEHICLE_FIRMWARE_MODIFICATION` | `NO_GO` |
| `K3_GT_EVIDENCE_REVIEW` | `COMPLETED_WITH_LIMITATIONS` |
| `LGK_TRAILER_LAYOUT` | `PARTIALLY_IDENTIFIED` |
| `LGK_BODY_CIPHER` | `UNVERIFIED` |
| `SOP_MENU_FILTERING` | `SUPPORTED_HYPOTHESIS` |
| `STINGER_ACTIVE_ENG_MODE` | `UNKNOWN` — 기존 증거 인덱스의 활성 모드 상태. 정확한 내부 변수·판정 정의 미확인, 실차 진입 성공과 별개 |
| `KR_STOCK_KERNEL_IDENTITY` | `UNVERIFIED` |
| `OEM_SYSTEM_MATERIALS` | `INCOMPLETE` |
| `INDEPENDENT_RECOVERY` | `UNVERIFIED` |
| `QEMU_RESEARCH` | 기존 C457/TCC893x 트랙 `PRESERVED / PAUSED`; stock QEMU 범용 시험은 별도 |
| `GENERIC_ARM_LINUX_USERSPACE` | `OBSERVED`; 해당 Linux 시험의 PID 1 직접 관측은 `NOT_OBSERVED` |
| `GENERIC_ANDROID_INIT` | `ANDROID_INIT_OBSERVED`; 전체 Android 부팅은 미검증 |
| `GENERIC_ANDROID_SYSTEM_MOUNT` | EXP-22 `FAILED`; 후속 EXP-23 fstab과 vda ext4 로그에서 `ANDROID_SYSTEM_MOUNTED` 관측, 실제 백엔드 매핑은 `SUPPORTED` |
| `GENERIC_ANDROID_NATIVE_SERVICES` | EXP-23 셸 출력과 rild 관련 커널 메시지 관측; EXP-24에서 `/dev/binder`·`/dev/ashmem` 존재, servicemanager·media/DRM 5개 서비스 확인이나 `system_server`·`surfaceflinger`·`/dev/log` 미기동으로 Binder 사용·프레임워크 정상 초기화는 `NOT_OBSERVED`; EXP-25에서 동일 5개 서비스 재현, `/dev/log` 부재 재확인(logger는 실패 원인 아닌 관측 장애), zygote 시작되나 정상 초기화 `NOT_OBSERVED` 유지; EXP-26 시계열에서 zygote(app_process) 실제 실행·4스레드/VmLib 28 MB 정체·125초 48회 재시작 `OBSERVED`(아래 EXP-27에서 **부분 정정**), 부트스트랩 Binder 5→13 `OBSERVED`, `system_server`/`surfaceflinger` 프로세스 `OBSERVED_ABSENT`, 최초 실패 지점=SurfaceFlinger(graphics/gralloc/EGL) `HYPOTHESIS`(system_init.startsurfaceflinger=0 vs surfaceflinger=restarting + 커널 fb/DRM 부재); EXP-27 정적 재분석으로 위 수치를 정정 — 48건 중 zygote/app_process 직접 확인은 **5건**, 나머지 43건 대상 `UNKNOWN`; "4스레드 정체" 판정 **철회**(zygote는 fork 기반이라 스레드 수 미증가, PPID=1·자식 `servicemanager` 단일로 정상 루프와 양립); `startsurfaceflinger=0`은 오류값이 아니라 **init `class_start main` 기동 지시**(소비자는 `libsystem_server.so`)이며 SF/zygote는 동일 `class main`이라 **순차 인과 `HYPOTHESIS`로 강등**. 그래픽 사슬 `VERIFIED_STATIC`: `libEGL → egl.cfg(0 0 emulation) → libEGL_emulation → libOpenglSystemCommon → /dev/goldfish_pipe`; `libEGL_android.so`(SW EGL) **부재**, `hwcomposer.*` **부재**, kernel-ranchu `CONFIG_DRM`·`CONFIG_GOLDFISH_SYNC` **미설정**, stock QEMU goldfish 머신·goldfish fb/pipe 장치 **부재** → Kernel/QEMU 무변경 해결 경로 **없음** |
| `GENERIC_ANDROID_APK_EXECUTION` | `NOT_PERFORMED` |
| `EXP-20261207-22` | `APPROVED_WITH_LIMITATIONS`; 당시 `ANDROID_INIT_OBSERVED` |
| `EXP-20261207-23` | 단일 시험 수행, `ANDROID_SYSTEM_MOUNTED`; 사용자 리뷰 대기 |
| `EXP-20261207-24` | 대화형 읽기 전용 진단 단일 실행; vda=system/vdb=cache/vdc=data 매핑 `CONFIRMED`; `system_server`·`surfaceflinger`·`/dev/log` 미기동으로 프레임워크 부분 상태, 사용자 리뷰 대기 |
| `EXP-20261207-25` | EXP-24 승인 반영 + 재분석 + 하네스 위생 수정·독립 검증(양 호스트 16/16) + 단일 읽기 전용 진단; logger는 실패 원인 아닌 관측 장애, BOOTCLASSPATH/odex 완비, `libdvm`→`/data/dalvik-cache` 의존 확인; zygote 시작·정상 초기화 UNKNOWN 유지, 사용자 리뷰 대기 |
| `EXP-20261207-26` | EXP-25 승인 반영 + 하네스 v3(전문 게이팅·Host 시계 시계열, 양 호스트 20/20) + T+0/10/30/60/120초 단일 진단; 셸=Toolbox 정정, post-fs-data 수행·`/data/dalvik-cache` 존재(0771)·`/data`=system:system 0771 확인, zygote 4스레드/VmLib 28 MB 정체·125초 48회 재시작·system_server/surfaceflinger 부재, 부트스트랩 Binder 5→13, 최초 실패 지점=SurfaceFlinger(graphics/gralloc/EGL)(가설), logger=관측 장애 재확인; 동일 구성 반복 진단 중단, 사용자 리뷰 대기 |
| `EXP-20261208-28` | **신규 Guest 0회 정적 전용** — 그래픽 백엔드 복원 타당성(기존 오픈소스 재활용 최소 비용 경로): **EXP-27 정정 2건**(① 소프트웨어 EGL은 `/lib/egl/libGLES_android.so`로 **실재** — EGL API 전체 export + `libpixelflinger`, "`libEGL_android.so` 부재 → SW 경로 불가" 판정 철회, ② `libEGL.so` 로더 템플릿은 `lib%s_%s.so` 단일 `(kind,tag)` 구조 → `tag=android`에서 `libGLES_android.so`로 해석). **결정적 발견: 세 조각이 이미 로컬에 존재** — ① 커널 `kernel-qemu`(Linux 3.4.67)에 `goldfish_fb`·`goldfish_pipe` **내장**, ② `tools/android-legacy-25.2.5/tools/qemu/linux-x86_64/qemu-system-armel`(QEMU 2.2.0)에 `generic,goldfish-fb`+goldfish pipe+**`OpenglEsPipe`+`renderControl`+GLES encoder 세트**(Host 그래픽 처리 완비), ③ host renderer `gles_swiftshader/`·`gles_mesa/` 보유. → §5A~C(fb/pipe/IRQ·DT 이식)·§5D·§5E 중 D·E는 **수정 0줄**. `gralloc.default.so`는 fbdev만 요구(그래픽 lib NEEDED 0), `libsurfaceflinger`는 HWC 부재 시 `framebuffer_open()` 후퇴(`ERROR: failed to open framebuffer, aborting`) → **HWC 부재는 치명적이지 않음**. 현대 emulator 37.4.2.0은 **ARM 불가**(`CPU Architecture 'arm' is not supported by the QEMU2 emulator`), legacy 25.2.5는 기동 성공. **세대 불일치 발견**: guest(2018-07-04)는 `ANDROID_EMU_gles_max_version_*`·`goldfish_dma_*` 사용, host(2016-12-13)에 **부재**(서비스명 `opengles`는 일치) → 영향 UNKNOWN, 리스크 명시. 11/30 legacy 부팅 실패는 **SDK 디렉터리 이중 중첩**이 원인(그래픽 계층 미도달). QEMU 재빌드 최소 범위는 이 저장소 TCC893x 실적(**3파일/155줄**)을 실측 기준선으로 산정. 권장 = **대안 1 legacy 재활용 2단계**(설정 교정 후 단일 부팅 관측). 완료조건 **7/7**; 사용자 리뷰 대기 |
| `EXP-20261208-27` | EXP-26 승인 반영 + **신규 Guest 0회 정적 전용**: EXP-26 결론 재검증·6항목 정정(48회 중 직접 확인 5건/미확인 43건, 4스레드 정체 철회, startsurfaceflinger=0은 기동 지시, SF→zygote 순차 인과 가설 강등), Binder 13개 Native/Java 귀속 확정, 그래픽 의존 사슬 `VERIFIED_STATIC`(`egl.cfg 0 0 emulation`→`libEGL_emulation`→`libOpenglSystemCommon`→`/dev/goldfish_pipe`), `libEGL_android.so`·`hwcomposer` 부재, kernel-ranchu `CONFIG_FB_GOLDFISH/GOLDFISH_PIPE=y` 대비 `CONFIG_DRM`/`CONFIG_GOLDFISH_SYNC` 미설정, stock QEMU goldfish 머신·fb/pipe 장치 부재 및 **`virt`+`ramfb`로도 fb 노드 미생성**(evidence 20) 확인, x86 대조로 SW EGL 부재가 공통 설계임을 확인, 대안 A~E 비교(구현 없음)·Kernel/QEMU 최소 1개 변경 필요 판정 및 **QEMU 재빌드(goldfish 장치 추가) 권장**, Galaxy A32 9항목 계획 + `hello-clean.apk`(minSdk 17, 순수 Java) 정적 호환성 확인; **EXP-28에서 2건 정정됨** — `libEGL_android.so`·`hwcomposer` 부재 판정은 파일명 오류/과대평가였고 SW EGL은 `libGLES_android.so`로 실재 |
| `EXP-20261208-29` | EXP-28 승인 후 **P0 실패 이력 정정 + 단일 Guest 부팅 1회**: **EXP-11 SIGSEGV 원인 특정** — `QThread[225448] segfault at d750 error 6`(=`0b110` = not-present+WRITE+USER) → **Qt 스레드의 NULL 기반 오프셋 쓰기**. EXP-11은 `LD_LIBRARY_PATH`·`DISPLAY`·`QT_QPA_PLATFORM` **모두 미설정**이라 번들 **Qt5.5.0**(2016-12-13) 바이너리가 시스템 **Qt 5.15.17**(`qt5-qtbase-5.15.17-5.fc43`)에 링크됐다(11-30 시도는 설정했고 경로 단계에서 실패). **D3**: EXP-11은 `-gpu off`/`qemu.gles=0` → **그래픽을 시험한 실행이 아니었다**. **EXP-28 귀속 오류 자체 정정**: goldfish 장치(`goldfish_bus` 3·`goldfish_device_set_irq` 1·`goldfish_pipe` 1·`goldfish_fb` 5 + `./android-qemu1-glue/`)를 내장한 것은 **`emulator64-arm`**(EXP-11이 실제 실행한 바이너리, inode 254201)이며 `qemu-system-armel`(inode 254283)과는 **별개 파일**. 세대차 약 19개월(guest 2018-07-04/host 2016-12-13), `ANDROID_EMU_gles_max_version_*`·`goldfish_dma_*` 양쪽 0건. **`-gpu` 5모드**(host/guest/mesa/swiftshader/angle) + `QT_QPA_PLATFORM` offscreen/minimal/linuxfb 플러그인 실재. `PREFLIGHT_PASSED`(6조건 충족) → **780초 단일 부팅 1회**: **A PASS**(`GPU emulation enabled using 'swiftshader' mode`, `Initializing hardware OpenGLES emulation support`, `Starting QEMU main loop`, `qemu.gles=1`, `ro.opengles.version=131072`, **SIGSEGV 0건·coredump 0건**, 상한까지 생존 `rc=124`), **B NOT_OBSERVED**(zImage 압축 해제 456,732회 루프, `Linux version`/`start_kernel` 0건 — **[EXP-30 정정] "TCG 속도 한계"로 확정하지 않음: 456,732는 문자열 출현 횟수이고 반복 재진입이며, EXP-18이 180초에 더 큰 커널을 부팅했으므로 성능 가설 불충분**), **C 부분**(host EGL OBSERVED / `fb0`·`goldfish_pipe` NOT_OBSERVED), **D·E NOT_OBSERVED**. 무결성 입력 7종 **7/7 MATCH**, 잔여 프로세스·마운트 0, `llama-server` inactive 유지. mock 선검증에서 하네스 결함 2건(`/bin/bash`→`/usr/bin/bash`, 2 GiB userdata FUSE 복사 79초→제거) 발견·수정. 완료조건 **9/9**. 권장 다음 = **TCG 속도 병목 분리**(커널 메시지 도달 한정 단축 시험) + **커널 호환성 정적 검증**(Level 0 자율 가능) |
| `EXP-20261208-30` | EXP-29 승인 후 **신규 Guest 실행 0회 정적 전용** — Legacy Emulator Kernel 부팅 병목 재분석. **EXP-29 과대 해석 3건 정정**: ① **456,732는 압축 해제 루프 횟수가 아니라 host.log 내 `Uncompressing Linux` 문자열 출현 횟수** — 그중 **456,731회가 마지막 170번째 줄(10,048,079 B = 전체의 99.9%) 하나에 순수 반복**이며 `22×456,730+19 = 10,048,079`가 **바이트 단위 일치**, 토큰 제거 후 잔여 바이트는 `'.'`뿐(다른 출력 0 B). 꼬리가 `...` 없이 잘려 SIGTERM 순간까지 출력 중 → **456,731회 반복 재진입**이며 물리량 산술상 매회 완주 불가(780 s ÷ 456,731 = 1.708 ms/회). `done, booting the kernel`·`decompressor returned an error`·`Linux version` **모두 0건** = inflate 오류 보고 지점에도 미도달. ② **`TCG_PERFORMANCE_BOTTLENECK` → INSUFFICIENT_EVIDENCE**: 동일 BC250·동일 TCG(무가속)에서 **EXP-18이 180초에 `kernel-ranchu`(2,832,936 B, 더 큼)를 압축 해제하고 Android init(PID1)까지 도달**했으나 EXP-29는 **780초(4.33배)**에도 `kernel-qemu`(2,407,928 B, 더 작음)의 커널 배너를 못 냈다 → **순수 성능 부족으로 설명 불가**. ③ **`hw.cpu.model=arm1136j-s`는 무효값**: `strings emulator64-arm`에 `arm1136j-s` **0건**(`arm1136`·`arm1136-r2`만), 유효 configuration 에코(host.log 35–85)에 **키 자체 없음** → 실제 CPU 모델 **UNKNOWN**(ARM1136=ARMv6 vs `CONFIG_CPU_V7`=ARMv7 ISA 불일치는 **가설**). **zImage `start=0x00000000`은 결함 아님**(`kernel-ranchu` 동일, 이 세대 정상 규약, `end`=파일크기 정확 → **무결**). `serial.log` 0 B는 `>/host.log 2>&1` 라우팅 때문이며 **serial 누락 증거 아님**. `emulator64-arm`에 `gdb` 문자열 0건(gdbstub 없음), `-d exec`/`in_asm`/`out_asm`/`-qemu args...` 존재. **T-4 정적 분석 완료**(`scripts/t4-static-inflate.py`): zImage 무결(`eof=True`, `end`=2,407,928 파일크기 일치), inflate **4,880,904 B**(EXP-28과 일치), head/gzip 경계 **15,919 B**, **`Uncompressing Linux`(offset 15,251)와 `done, booting the kernel`이 head(stub)에만 있고 payload 0건 → payload 미도달 확정**, 중첩량 2,407,880 B이나 ARM zImage의 in-place 역방향 해제는 정상 설계로 **중첩 가설 기각**. **QT_LIBRARY_MISMATCH=CONFIRMED / QT_MISMATCH_CAUSALITY=SUPPORTED_HYPOTHESIS / EXACT_CRASH_ROOT_CAUSE=UNKNOWN**(D1·D2·D3 동시 변경으로 단일 변인 귀속 불가). 완료조건 **8/8**. 산출물 `analysis/api17-legacy-kernel-bottleneck-20261208/`(evidence 5 + script 2, MANIFEST 7/7 OK). 다음 = **T-2(`-qemu -d exec` 30~60 s) → T-1(CPU 모델 대조 300 s) → T-3(serial 분리 90 s)**, **실행 미승인**. ROADMAP·실차 NO_GO 유지 |
| `EXP-20261209-33` | 2026-12-09 승인 §4 반영 **Generic Android 기능 검증, 단일 Guest 1/1** (`run-t8`, 추적 **OFF**, `-cpu cortex-a8`, 300/270초). **결함 21 발견·수정**: `EXTRA_QEMU_ARGS`가 `-qemu` 없이 **에뮬레이터 argv**에 붙어 `unknown option: -cpu`로 **게스트 미시작**. T-1이 통과한 것은 CPU 전달이 옳아서가 아니라 **추적이 켜져 있어 `-qemu -d`가 우연히 컨테이너를 만들었기 때문** — 추적을 끄면 CPU 지정이 **조용히 무효화**되는 숨은 결합이었다. `QEMU_TAIL` 배열로 `-qemu` 컨테이너를 명시 생성하도록 수정(v7 `f8c42f48…`, 765행), **exit 43**(`EMULATOR_ARGV_REJECTED`)으로 `rc=0` 위장 차단. **A 부팅 재현 8/8 REPRODUCED**: MIDR `410fc080`, `Linux version`, `init (1)`, `EXT4-fs` 5, Zygote, SystemServer, SurfaceFlinger, **Launcher pid 595**. **`Boot is finished` 45,300 ms**(T-1 105,341 ms = 2.3배 단축 → T-1의 105초는 **부팅 난이도가 아니라 추적 부하**였음, 보조 관측). **B**: `sys.boot_completed` **NOT_OBSERVED**, `BOOT_COMPLETED` **NOT_OBSERVED**, `Boot animation finished` **OBSERVED**, PackageManager·ActivityManager **동작 중**. **미도달 원인 = `CryptKeeper` 기동 + `preboot mode` 3회** → data 파티션 미초기화로 **잠금 해제 대기 정지**, **시간 연장 무효**(270초 전부 소진). **C 독립 판정**: 화면 합성 증거 OBSERVED(EGL 8-8-8-0, SwiftShader 3.3.0.0)이나 **실제 화면 출력 NOT_OBSERVED**(`-no-window`+offscreen), fb **PARTIAL**(`goldfish_fb` 등록 O / `pan_display timeout` 1회 → 내용 **UNKNOWN**, `fb0` 0), 입력 **등록 OBSERVED**(`qwerty2`→`input0`)/**동작 UNKNOWN**. 승인 §5 단서 준수: **SF 프로세스 ≠ 화면**, **등록 ≠ 입력 성공** 5항목 분리. **D CPU 적용 3중**: 게스트 MIDR + **에뮬레이터 원본 argv에 `-cpu cortex-a8` 직접 포함**(신규 직접 증거) + runmeta. **E APK 준비**: 병목은 APK가 아니라 **data 초기화 + 화면 관측 수단 부재**; **U6 종료** — hello-clean.apk 정적 확인(`minSdk`/`target` **17** 일치, LAUNCHER, v1+v2+v3 서명, `CN=StingerResearch` 자체서명, **인증서 만료 2027-01-05 = 27일 남음**, `debuggable` 속성 없음). **실행 원장**: 승인 1회 / 실제 **1회**; `run-t7`은 **게스트 미시작 → 예산 미소모**; 사고 `run-v5j`의 "10초"는 **전체 작업 13초 / Guest 2초**로 분리 정정. **`GUEST_RUN_ACK` ≠ 승인** 명시. 잔류물 **0**, 원본 7/7 MATCH, **MANIFEST 17/17**(evidence 10) + 신규 `analysis/api17-generic-functional-20261209/`(**24/24**, `README` 매핑 추가). ROADMAP·실차 NO_GO 유지. **→ [EXP-34 정정] 아래 B 판정은 철회됨** |
| `EXP-20261209-34` | **사용자 공간 초기화·화면 관측 수단 정적 평가 (Guest 실행 0회)**. 승인 §2 판정 보완 요구에 따라 **EXP-33 해석 3건 정정**: ① `preboot mode`는 암호화 신호가 아니라 `!mProcessesReady` 구간의 **공통 로그**(AMS `:4156`, `isAllowedWhileBooting()`은 `FLAG_PERSISTENT`만 허용), ② `/data`(`mtdblock2`)는 `e2fsck` 통과 후 **정상 EXT4 마운트**(console `:322-324`), 마운트 실패는 **SD카드** `goldfish_mmc.0*`뿐(`:325-326`), ③ **`BOOT_COMPLETED`는 실제 발송됨** — 전용 리시버 4개 기동(`AlarmInitReceiver` `:2408`, `CallLogReceiver` `:2430`, `EmailBroadcastReceiver` `:2495`, `MmsSystemEventReceiver` `:2509`). **결정적 근거**: `System now ready`(`:2041` = `mProcessesReady=true`)가 `CryptKeeper`(`:2122`) **앞서므로** "부팅 정지" 전제가 성립하지 않고, `Activity idle timeout`(`:2428`) → `activityIdleInternal(fromTimeout)` → `mBooted=true` → `finishBooting()` → `sys.boot_completed=1`+`BOOT_COMPLETED` 사슬이 완성됨(`ActivityStack:350/3537/3607`, AMS `:4411`), `Displayed ... Launcher +17s826ms`(`:2545`)로 **창 합성 완료** 확인. **`sys.boot_completed` 문자열 0회는 로그 부재이지 미설정 증거가 아님**(`SystemProperties.set()`은 로그 없음) — 실제 값은 **UNKNOWN** 유지(in-guest `getprop` 필요). **`userdata.img` 정적**: 2 GiB, ext4 `0xEF53`, 상태 **clean**, `Last write 1970`, **`Mount count 0`** → **템플릿 이미지**(`-initdata` 원본 + `-data` 매회 새 사본)이며 **data 초기화 실패 가설 기각**. **화면 관측 4후보 비교**: A(창 출력, `-no-window` 제거)=실현 가능하나 **호스트 GUI/Xvfb 필요**, B(`screenshot2` 번들 존재, **adb 바이너리 부재**)=조건부, C(offscreen)=**불가**(픽셀 폐기), D(원격/가상 디스플레이)=부적합 → **이번 승인 범위 내 화면 관측 불가 확정**. `pan_display` timeout은 **초기 1회성**(`:263`)이며 `-no-window`로 fb 소비자 부재의 결과. **APK 서명**: RSA 2048 `sha384WithRSAEncryption`, `CN=StingerResearch`, `notBefore` 2026-12-06 / **`notAfter` 2027-01-05**, serial `40DB51F0E22A7A2E`; **만료가 설치·실패를 의미한다고 확정하지 않음**(플랫폼은 `notAfter` 미강제, 영향은 **업데이트 호환성**), `.jks`/`.keystore` **저장소 내 미발견**, 개인키 **UNKNOWN**. **하네스 v7 동결** 유지(수정 **0건**), `run-t7` 원장 보존, **에뮬레이터 종료 ≠ Guest 실행 ≠ 목표 달성** 3단 구분 명시. 다음 시험 최소 범위 제안(`-no-window` 제거 + Xvfb, 300초)은 **승인 확장 필요**로 실행하지 않음. 정적 P0 2건(`sys.boot_completed` 확정 경로, `screenshot2` 콘솔 경로)은 **승인 범위 내 가능**. **[2026-12-09 승인 §2·§4 후속]** 최종 판정 11건 확정(`ANDROID_BOOT_COMPLETION`/`BOOT_COMPLETED_BROADCAST` = `STRONGLY_SUPPORTED`, `SYS_BOOT_COMPLETED_VALUE`/`INPUT_FUNCTIONAL` = `UNKNOWN`, `DISPLAY_PRESENT` = `NOT_OBSERVED`, `APK_RUNTIME_COMPATIBILITY` = `UNVERIFIED`). P0 조사로 **§7.3 "adb 부재" 판정 철회**: adb는 번들 밖 `tools/platform-tools/adb`(**1.0.41**)에 존재하고, `EmulatorQtWindow::screenshot`→`ScreenCapturer::pullScreencap`→**게스트 `/bin/screencap`**(inode 248, 9,484 B) 경로이므로 **호스트 DISPLAY·Xvfb 불필요**. bwrap `--unshare-all` 내 **loopback UP·egress `Network is unreachable`** 실증 → **격리 유지한 채 캡처 가능**. 따라서 최소 시험은 **argv 변경 0 / 하네스 수정 0 / 패키지 0**이며 Xvfb는 **후순위**(미설치 확인, 3패키지·913 KiB·2 MiB 조건만 보고). **Guest 실행 0회, 승인 §6 선행조건 미충족으로 화면·입력 시험 미실행.** 상세는 `private-research/EXP-20261209-34_USERSPACE_INIT_AND_DISPLAY_STATIC.md` 참조. ROADMAP·실차 NO_GO 유지 |
| `EXP-20261209-35` | **격리 구조 실측 및 화면·입력 시험 실행 전 중단 (Guest 실행 0회)**. 승인 §4 후단 조항에 따른 중단. **§4 전단 점검 6항목 전부 통과** — 하네스 `f8c42f48…` 로컬=BC250, 입력 5종 해시 확보, `GUEST_RUN_ACK` 게이트 확인·**미사용**, Guest 예산 **0/1 소비**, adb 존재(`7c804237…`), egress `Network is unreachable` 유지, 프로브 잔류 **0**. **중단 사유 = 에뮬레이터와 관측 프로세스가 같은 격리 환경을 공유할 수 없음**. 하네스 `:595-616`과 동일 계층(`systemd-run --user --scope` → `bwrap --unshare-all`)을 재현해 실측: bwrap 내부 `net:[4026532631]`/`user:[4026532706]`/`pid:[4026532629]` vs host `4026531833`/`4026531837`/`4026531836` — **전부 상이**. 내부는 `lo` 1개·route **0개**. 진입 시도 `nsenter -n` → **`Operation not permitted`**, `-U -n` → `Invalid argument`(bwrap **비-setuid** 755, uid 1000에 `CAP_SYS_ADMIN` 없음). **결정적 실험**: 내부 `0.0.0.0:15432` listener에 host에서 접속 → **`ConnectionRefusedError [Errno 111]`**, host `ss` 가시성 **0건** — 승인 §4가 경고한 "독립 net namespace의 loopback은 서로 연결되지 않는다"의 **직접 실증**. **게스트 측 전제 배제**: `system.img`에 `adbd`가 없어 오진 가능성이 있었으나 **ramdisk 검사로 해소** — `sbin/adbd` 161,812 B `ELF 32-bit ARM static`, `init.rc:398 service adbd /sbin/adbd`, **`:404-406 "adbd on at boot in emulator" → `start adbd`**, `default.prop:6 ro.debuggable=1`. **실패 원인은 게스트 구성이 아니라 호스트측 namespace 단절**. **§5 A~E 판정**: A **NOT_ATTEMPTED**(중단), B `sys.boot_completed` **UNKNOWN 유지**, C **NOT_OBSERVED 유지**(PNG 미생성 — 가짜 이미지 만들지 않음), D **UNKNOWN 유지**, E **PARTIAL**(§8 정적). **"미시도"와 "실패"를 구분**하고 `UNKNOWN`을 확정으로 승격하지 않음. **§2 구분 확정 2건**: adb 서버 기동 O/**Guest 연결 불가**, `screencap` 존재 O/**캡처 미시도** — `screencap` 존재를 캡처 성공으로 합치지 않음. **E 정적**: `hello-clean.apk` 무변경, 서명·`minSdk` 17·`notAfter` 2027-01-05 유지, 설치·실행 경로 **미확립**. **남은 경로 3개**: P-a(관측을 에뮬레이터와 **같은 bwrap 안**에서 실행 — **유일하게 격리 유지**, 대가는 하네스 수정), P-b(파일 채널 경유, 캡처 수단 미확립), P-c(격리 약화 — 승인 §7 금지로 **제안하지 않음**). 증거 `analysis/api17-display-input-20261209/evidence/preflight-namespace/` **9/9 OK**(`preflight_ns.sh` v1 결함 이력 보존 + `preflight_ns2` 교정 + listener 실험 + ramdisk 검사, 전부 `MODE=STRUCTURE_ONLY`). BC250 동기화 MD5 일치(`68dc3071…`). ROADMAP·실차 NO_GO 유지 | **P0 결정적 발견 3건**: ① `-d`는 **`-D`(파일 지정) 옵션이 없고**(`strings` `-D` 0·`-fsize` 0) 실제로 **stderr**로 출력된다(`/tmp/qemu.log` 문자열은 무관한 코드 경로 — EXP-30의 파일 경로 가정 **철회**), ② **`hw.cpu.model`은 무효값이 아니라 "미전달"** — 유효 config 에코에서 **조용히 삭제**되고 QEMU argv에 **`-cpu` 자체가 없음**(EXP-30 evidence 04의 원인 서술 정정), ③ **serial 슬롯 2/2 포화**(`-serial android-kmsg`+`-serial stdio`) → T-3은 승인서 §5 단서 조항으로 **제외**. **T-2 실행(1회, 3초 조기종료, 207회 재현)**: 추적 `exec,in_asm,cpu_reset,guest_errors` **8,673 IN 블록 / 고유 PC 270 / PC 범위 `0x0`~`0x4b2c84`** 확보. **핵심 정정 5건**: ① **`DECOMPRESSOR_REENTRY` → VERIFIED(확정)** — 재배치 사이클 **`0x4b0208` 376회(하한)** 실행, 사이클마다 `0x4b2c84`에서 **리셋 벡터(`0x04`)로 분기**해 재시작. 최초 로드 주소(`0x0`/`0x10000`/`0x10030`)만 세면 1회로 보여 오판하므로 **사이클 시작 주소로 세야 한다**, ② **`VM_RESET_LOOP` → REJECTED** — `CPU Reset` **1회**뿐, ③ **`CPU_ISA_MISMATCH` → REJECTED** — `undefined instruction` **0**·`Unhandled exception` **0**·`Unimplemented cp15` **0**, ④ **`EXACT_LOOP_MECHANISM` IDENTIFIED** — 반복은 (a) 헤드 stub의 **메모리 클리어 루프 2개**(`0x4b02c8–e4`, `0x4b02f4–0308`, 각 752회 누적 = 376×2)와 (b) 사이클 종료 후 **리셋 벡터 분기**의 조합이며, `Uncompressing` 다발 출력은 putstr(`0x4b09a0`)이 **개행을 CR로 치환**(종료는 NUL)해 여러 출력이 **한 물리적 줄**에 누적된 결과다, ⑤ **로드 베이스 `0x00010000` 바이트 단위 확정**(trace `0x00010030: e1a07001` = `head[0x30]`). **`SELF_RELOCATION_TARGET` = `0x4b01a0` 확정**(헤드 15,919 B 복사; `0x4b0208`→head`0x68`, `0x4b02c8`→`0x128`, `0x4b02f4`→`0x154`, `0x4b09a8`→`0x808`, `0x4b2c84`→`0x2ae4` 전부 일치). **`EXECUTED_CODE_REGION` = 재배치된 헤드 stub**: hot 루프 패턴(`e4820004×4`, `e48b1004`)·`Uncompressing Linux`·`done, booting the kernel`이 **헤드에만 있고 payload 0건**, payload 끝 `0x4b7a08`(=base+4,880,904) 안의 `0x4b02f4`는 실측 바이트가 **0 채움 데이터** → **payload 기록 미개시 = 압축 해제 미완료**. `Linux version`/`done, booting the kernel`/`decompressor returned an error` **모두 0** → `KERNEL_BOOT` NOT_OBSERVED 유지. **`TCG_PERFORMANCE_BOTTLENECK` = INSUFFICIENT_EVIDENCE 유지** — 376 사이클 길이가 220~287 라인으로 **거의 일정 = 진행이 아니라 순환**이므로 시간 연장 무효(EXP-18 모순은 이 설명과 일치). **T-1 당시 보류**(승인서 §7 조건 1·3 미충족) → 이후 evidence 05 + 승인으로 **실행**, 결과는 아래 **[T-1 실행 완료]**. **하네스 결함 4건 자체 발견·수정**: `strings\|grep -q`가 `pipefail` 하 SIGPIPE 오탐, `grep -c`가 `\r` 누적 시 항상 1 반환(→`grep -o\|wc -l`), `printf %q` 중첩 인용으로 생성 스크립트 손상(→파일 생성 방식), **`ulimit -f` 전역 적용이 게스트를 SIGXFSZ로 사망**시킴(550 MiB userdata 생성 중). mock 5/5 통과. 입력 해시 **7/7 MATCH**(before/after 동일 `326e98bf…`). 완료조건 **9/9**. 산출물 `analysis/api17-legacy-boot-trace-20261208/`(evidence 9 + script 1, **MANIFEST 10/10 OK**, `04-exec-log-format.md`에서 `exec` 로그가 `IN:` 블록임을 확정 — `Trace` 문자열 부재·`-D` 옵션 부재·`OUT:` 0건은 `out_asm` 미지정이므로 정상). `IN:`은 번역 시점 로그이므로 사이클 376은 **하한값**이다. 다음 = **T-6(`-S -gdb`로 레지스터 직접 열람)**이 정보량 최대, **T-5(`hw.ramSize` 1024→256 MiB 통제 실험)** 병행 후보, **실행 미승인**. ROADMAP·실차 NO_GO 유지 **→ [T-1 실행 완료, evidence 08]** 승인 후 **T-1(`EXTRA_QEMU_ARGS="-cpu cortex-a8"`, Guest 1회, 270초)** 수행. **`CPU_ISA_MISMATCH` → CONFIRMED_BY_INTERVENTION**: 게스트 커널이 **MIDR `0x410fc080`**(Implementer `0x41` ARM, Arch `0xF` = **확장 CPUID 식별 방식**, **PartNumber `0xC08` = Cortex-A8**)을 직접 출력 → CPU 모델 적용이 argv echo가 아니라 **게스트 상태 변화**로 입증. **`0x4b0208` 376→1, `0x4b2c84` 375→1, `0x04` 벡터 2→1, `Uncompressing` 207→1, `Linux version` 0→1, `undefined instruction` 0**. **인과 사슬 확정**: 동일 바이너리·동일 주소에서 TB 구성이 **T-2 `0x4b2c84` 1명령(절단)** → **T-1 `movw`+`bl` 2명령**으로 바뀌고, T-2에서 **0회**였던 `0x4b0ad0`(alloc)·`0x4b2c8c`(복귀)·`0x4b2c90`(작업 버퍼 저장)이 **각 1회** 실행. **부팅 심도 A/B/C 전부 REACHED**: A `done, booting the kernel` 1, B `Machine: Goldfish`+`goldfish_fb`+**EXT4 마운트 3**, C Zygote·SurfaceFlinger·SystemServer + logcat **1,110행**, **`SurfaceFlinger: Boot is finished (105341 ms)`** + **Launcher Activity 기동(pid 652)**. 미확정: **`BOOT_COMPLETED` 방송 NOT_OBSERVED**(270초 창 소진), **입력·오디오 기능 NOT_ESTABLISHED**, **T-2 기본 CPU의 이름 UNKNOWN**(MIDR 미출력 — 등급 재하향), 런타임 CPSR UNKNOWN. **`UNDEFINED_INSTRUCTION_EXCEPTION` CONFIRMED→SUPPORTED_BY_CONTRAST**(간접 관측 유지). **하네스 v4: 결함 5건 추가 발견·전부 수정**(13 추적 기본 ON이 256 MiB 소진 → `TRACE_ITEMS` 기본 빈 값, 14 `rc=124`를 비정상 라벨 → **exit 10**, 15 `console-text.txt` 산출, 16 `dd` 2개 FIFO 재개방 → writer SIGPIPE → 단일 subshell `head -c`+`cat`, 17 SIGTERM 후 `fuse2fs` 잔류 → 5회 재시도+lazy+pkill). **누적 17건**. v4 MOCK 회귀 **7/7 PASS**(상한 정확히 2,097,152 B·exit 42, rc=124→10, 비정상 knob 3/3 exit 40, SIGTERM 잔류 0, 해시 MATCH). MANIFEST **16/16 OK**. **Guest 예산 2/2 소진** — 추가 실행은 새 승인 필요. 다음 = **Framework/그래픽 관측(추적 OFF 고정, 300초)**. **2026-12-09 승인 = APPROVED_WITH_LIMITATIONS**, 정정 3건(MIDR `0xF`=확장 CPUID 식별 방식·판별 근거는 PartNumber `C08` / T-2·T-1 조건 대조표 추가, 시간·종료 차이는 하류 효과 / **부팅 완료 ≠ 기능 사용 가능** 4분할). **하네스 v6**: 승인 §3 반영 — `pkill -f` **완전 제거** → `/proc` 정밀 매칭(argv[0]=`fuse2fs` **AND** 우리 이미지 경로가 argv 원소로 정확 일치), 추적 PID 1순위, 정리 **재조회 검증**(`workspace unmounted (verified)`·`no fuse2fs process holds this image (verified)`). **결함 19**: 마운트 미가시 시 즉시 return → 마운트 3+고아 `fuse2fs` 3(ppid 1) 누수(개별 TERM 정리). **결함 20**: `fuse2fs`가 **데몬화**해 `$!` 무효(실측: `$!`=317495 즉사, 실제 데몬=317503 ppid 1) → 마운트 후 `/proc`에서 PID 해석. **MOCK 회귀 10/10 PASS**. **사고 1건 기록**: `run-v5j`에서 `MOCK=1` 누락으로 **실제 Guest 10초 실행**(`-cpu` 미전달=기본 CPU, `Uncompressing` **772회**, 잔류물 0) → **승인된 Guest 1회 소모**, P0 §2 시험 미수행. 재발 방지: `runmeta.txt`+`MODE=` 로그, **`GUEST_RUN_ACK=1` 없으면 exit 40**(시험 확인, 에뮬레이터 0). 부수 관측: 세 번째 실행에서도 기본 CPU는 반복, `cortex-a8`은 1회 → T-1 결론 **보강**(보조 증거). ROADMAP·실차 NO_GO 유지 |
| `EXP-20261209-36` | **P-a 하네스 최소 변경 + Guest 관측 시험 (Guest 실행 총 3회 — 본 실행 1 + P-a′ 1 + P-b 1, 잔여 0)**. EXP-35의 유일한 격리 보존 경로였던 P-a를 **실제 구현·검증·실행**했다. **하네스 v7 동결 보존**(`run-boot-trace.v7-frozen.sh` = `f8c42f48…`, 765행), **v8** = `ecc3c8e0…`(994행) — **6건 전부 가산적**(`OBSERVE` 기본 0 = v7 동일 동작, 관측 예산 노브·수치 검증·`OBS_WORST>CAP_GUEST` 가드, `OBSERVE=1`일 때만 adb 존재 검증, adb `--ro-bind`, `/work/obs` 복사 + 생성 스크립트 원문 보존, OBSERVE 우선 분기). **리팩터링 0건**, 기존 게이트·격리·자원 제한 무수정. **§4 검증 7/7 PASS** — `GUEST_RUN_ACK` 게이트 `:132-137` 그대로, MOCK 3회 실제 Guest 미실행, observer 단독 bwrap 격리, **`EGRESS_BLOCKED`**(`/dev/tcp/1.1.1.1/443` → `Network is unreachable`, `lo` 1·route 0), `MemoryMax`/`CPUQuota=200%`/`timeout` 유지, 잔류 0, **v7↔v8 MOCK 회귀 동일**(exit 0·동일 stop 사유·`obs/` 미생성). **검증 중 자체 결함 2건 발견·수정**: **D-36-1** MOCK 분기가 OBSERVE보다 **앞**에 있어 관측 배선을 MOCK으로 검증할 수 없었음(분기 순서 교체 — MOCK은 이제 **에뮬레이터 명령만** 대체), **D-36-2** 샌드박스에 **`/bin/bash` 없음**(`/usr`·`/lib64`만 bind) → `/usr/bin/bash`. D-36-2는 **사전 검증이 통과했는데도 실제 실행에서만** 드러났다(사전 검증의 한계 기록). **Guest 1회 실행**(18:54:39 KST, `EXTRA_QEMU_ARGS` **미전달**) → `EARLY_STOP_REPEATS n=738`, 약 **2초**, 커널 마커 **0회**(`Linux version`/`init (`/Zygote`/`SurfaceFlinger` 전부 0). **원인 2건**: ① **`runmeta.txt`의 `EXTRA_QEMU_ARGS=`가 공백** — EXP-33 `run-t8`은 `-cpu cortex-a8`(MIDR `410fc080`)로 Framework 도달, `-cpu` 미전달 시 ARMv7 커널이 진행하지 못함(**결정적**, 실제 적용 CPU 모델은 **UNKNOWN**), ② `EARLY_STOP_REPEATS` 워치독(`:874-878`)이 그 병리를 **정확히 감지**. **P-a 전제는 긍정으로 실증**: 에뮬레이터가 **`ADB on port 5555`**·`emulator-5554` 발급, **같은 샌드박스 안의 adb가 정상 기동**(`uid=1000`, `start-server` rc=0, `daemon started successfully`), 관측 산출물 **3건이 호스트로 복사** — EXP-35의 \"호스트에서 도달 불가\"와 **정확히 대칭**. **A~E**: A **PARTIAL**(서버측 성립/트랜스포트 연결 미확립 `NO_DEVICE`), B **NO_BOOT**, C **NOT_PERFORMED**(PNG **미생성**, 가짜 이미지 0), D **UNKNOWN**, E **NOT_EVALUATED**. **`adb start-server` rc=0 ≠ 연결 성공** 명시. **스킨 자동설정 발견**: `-skin HVGA` → **실효 해상도 320×480**(`hw.lcd.width=800`이 덮임) → 후속 기대값 정정. 원본 **7/7 `INPUT_HASHES_MATCH`**, 잔류 0. 증거 `analysis/api17-display-input-20261209/evidence/exp36-guest-run/`(25파일 + `MANIFEST.sha256` **25/25 OK** + `README`), 보고서 `private-research/EXP-20261209-36_PA_HARNESS_AND_GUEST_OBSERVATION.md`(15절). **APPROVED_WITH_LIMITATIONS**(2026-12-09). 완료조건 **7/10 충족**, 5는 부분, 7·8 미시도(부분 충족을 충족으로 세지 않음). **승인 §2 정정**: `EARLY_STOP_REPEATS`는 실패 원인이 아니라 **정상 보호 동작**이며, 기본 CPU 모델은 **UNKNOWN**(`hw.cpu.model=arm1136j-s`는 선언값일 뿐, P0-4가 그 키의 무시를 확립). **P-a′ 실행 전 §4 대조에서 신규 차단 결함 D-36-3 발견**: `OBS_WAIT_DEVICE`/`OBS_BOOT_POLL`/`OBS_TAP_*`가 하네스 `:96-99`에서 **export 없이** 대입되고 bwrap `--setenv` 목록에도 없어, 승인 문구대로 실행하면 샌드박스 내부에서 **빈 값** → `[: : integer expected` → 대기 루프 **0회전** → A가 **즉시 NO_DEVICE**. MOCK 2회 대조로 확정(T-A 기본값 `waited_seconds=0` / T-B export `waited_seconds=5`, **Guest 예산 0 소모**). **하네스 무수정**(승인 §3), 호출 시 `export OBS_*`로 회피 가능함을 실증. 증거 `analysis/api17-display-input-20261209/evidence/exp36-d36-3-preflight/`(10파일, `MANIFEST.sha256` **10/10 OK**). **P-a′는 미실행**(§4 조건 불일치로 중단, 예산 미소모). **[2026-12-10 P-a′ 실행 완료 — 선택지 (a) 승인]**: §3 사전 8항목 전부 통과(하네스 `ecc3c8e0…` 일치, `run-emu.sh.used`에 `-qemu -cpu cortex-a8` **실제 반영**, `OBS_*` **export**, 게이트 `:132-137`, `--unshare-all` 변경 0, `CPUQuota=200%`/`hw.ramSize=1024`/`CAP_GUEST=270`, 원본 **7/7 일치** `INPUT_HASHES_MATCH`) 후 **Guest 1회 실행**(09:12:18–09:16:52 KST, `stop-reason=TIME_CAP_REACHED_BY_TIMEOUT` = 270초 정상 소진, 조기 정지 없음). **A~E 최종 판정**: **A `DEVICE_ACCEPTED`** — `adb devices` → `emulator-5554 device`, `waited_seconds=19`(D-36-3 회피가 유효했음을 실증, 본 실행의 `NO_DEVICE` **재현 안 됨**), `sdk=17`; **B `sys.boot_completed=1`** — `dev.bootcomplete=1`, `Boot is finished (49459 ms)` = **49.5초**, `System now ready`, `mCurrentFocus=com.android.launcher2.Launcher` (프로젝트 **최초 부팅 완료 실측**); **C `FAILED`** — `screencap_rc=255`, `error: closed`, PNG **0바이트**; **D `UNDETERMINED`** — 입력 주입은 **성공**(`injectMotionEvent` ACTION_DOWN/UP @160,240, `input-tap.txt` 0바이트)했으나 픽셀 비교 불가; **E `READY_STATIC`** — `pm list packages` **54개**, `am`(134)/`pm`(224)/`input`(186)/`screencap`(248) 존재. **`-cpu cortex-a8` 실효 확인**: 게스트가 `CPU: ARMv7 Processor [410fc080]`(Cortex-A8 MIDR) 보고, `EARLY_STOP_REPEATS` **미발동**(`uncompressing_hits=1`) → R4 표면화 안 됨. **디스플레이 320×480** 실측(`DisplayDeviceInfo`). **신규 결함 2건**: **D-36-5**(C 실패 원인) — 게스트 `adbd`(161,812 B, ramdisk `/sbin/adbd`)의 서비스 문자열에 **`exec:`가 없음**(`shell:`/`sync:`/`framebuffer:`/`reboot:` 등 24종만), 즉 `adb exec-out`이 **구조적으로 불가능**하고 `error: closed`의 정체가 이것. `screencap -p` 자체는 **정상 지원**(`usage: %s [-hp] [-d display-id]`)이므로 게스트·에뮬레이터 문제가 **아님**을 확정. 대안 = `screencap 파일 저장` + **`adb pull`**(`sync:` 사용). **D-36-4**(D 오판) — `observer-result.txt`의 `NO_PIXEL_CHANGE`는 **오판**: 두 PNG **0바이트**이고 기록된 `e3b0c442…`는 **빈 문자열의 SHA-256**이며, 관측기 가드(`observer.sh.used:97`)가 해시 문자열의 비어있음만 검사하고 **파일 크기 0을 검사하지 않아** 두 실패가 "동일 해시"로 접혔다 → 올바른 판정은 **`UNDETERMINED`**. 캡처 PNG는 **존재하지 않으며 합성하지 않았다**. **하네스 수정 0건**(P-a′에서도). 증거 `analysis/api17-display-input-20261209/evidence/exp36-pa-prime/`(33파일 + README, `MANIFEST.sha256` **33/33 OK**, BC250 동일 경로 **33/33 OK**; 샌드박스 생성 개인키 `adbkey`/`adbkey.pub`는 **미보존**). **P-b 실행 완료 (2026-12-10 10:01:45–10:06:25 KST, Guest 1회)**: 하네스 **v9**(`209e9d3644026d00…`, 1111행), **v8 동결 보존**(`run-boot-trace.v8-frozen.sh` = `ecc3c8e0…`, 994행). 변경은 **관측기 내부 한정**: ①`adb exec-out` → `adb shell screencap -p <guest>` + **`adb pull`**(`sync:`) ②`is_png()` 신설(크기→magic→IHDR) ③`NO_PIXEL_CHANGE`는 **두 프레임 모두 유효**할 때만 ④`pick_guest_dir()`(쓰기 가능 경로 실측 선택) ⑤Guest 임시파일 정리 ⑥전 과정 `*.src.txt` 기록. **§4 MOCK 검증 30/30 PASS**(함수를 하네스 원문에서 추출해 스텁 adb로 시험 — 드리프트 불가; 두 0바이트 프레임이 `NO_PIXEL_CHANGE`가 되는 경로 **부재** 확인). 승인 게이트 `GUEST_RUN_ACK` 없이 **`PREFLIGHT_FAIL`(exit 40) 거부** 재확인. **A~D**: A **`DEVICE_ACCEPTED`**(`waited_seconds=19`), B **`sys.boot_completed=1`**(`Boot is finished (49476 ms)`) — **A·B 재현**, C **`FILE_CHANNEL_OK / PIXELS_BLACK`** — `screencap_rc=0`/`ls_rc=0`/`pull_rc=0`/`guest_cleanup_rc=0`, `1 file pulled (541 bytes)`로 **전송 계층 해결**(D-36-5 종국 확인), D **`UNDETERMINED (PIXELS_BLACK)`**. **신규 결함 D-36-6**: 두 PNG 모두 **320×480 전 픽셀 순수 흑색**(`distinct_colors=1`, `000000`×153,600, SHA-256 `fd597ced…` 양자 동일)인데 `mCurrentFocus`는 **`null` → `Launcher`로 실제 변경** → 동일 해시는 "화면 정지"가 아니라 **"렌더 결과가 fb에 게시되지 않음"**. 원인 지목: `goldfish_fb_pan_display: timeout wating for base update`, `E/SurfaceFlinger: hwcomposer module not found`, `W/: power module not found`(GL 자체는 `Google SwiftShader 3.3.0.0`, `EGLSurface: 8-8-8-0`로 정상, Launcher는 `Displayed … +17s912ms`로 그려짐). **H4 반증**(`-no-window`에서 `screencap` 픽셀 무효), **H5 검증**(`sync:` 전송 성공). 증거 `analysis/api17-display-input-20261209/evidence/exp36-pb-capture/`(34파일 + README, **PNG 원본 2장 보존**, `png-decode.txt`, `MANIFEST.sha256` **33/33 OK**, BC250 동일 **33/33 OK**; `adbkey`/`adbkey.pub` 미보존). 예산 **3/3 소진, 잔여 0**. **다음 = P-c**(`screencap` 대신 게스트 `/dev/graphics/fb0` 직접 판독으로 흑색 원인 분리, **Guest 1회 추가 승인 필요**). ROADMAP·실차 NO_GO 유지. **P-c 실행 완료 (2026-12-10 10:54:27–10:59:08 KST, Guest 1회)**: 하네스 **v10**(`3b2280dc…`, **1172행**), **v9 동결 보존**(`run-boot-trace.v9-frozen.sh` = `209e9d36…`, 1111행), v8·v7 동결 유지. 변경은 **관측기 내부 704–764행 단일 C′ 블록, v9 대비 순수 추가 61행·삭제 0행**(`diff` 검증) — 기존 A/B/C/D/E **한 줄도 무수정**, 신규 함수 0, 리팩터링 0. **§4 사전 검증 18/18 PASS** — C′ 블록을 **하네스 원문에서 `sed`로 추출**해 스텁 adb로 시험(fb0 거부/허용 2시나리오, bpp·stride 누출 0 확인). 검증 중 **D-36-7 발견·수정**: `/dev/fb1`의 "No such file"이 fb0의 거부 사유로 오보고됨(`grep` 전체 스캔 → fb0 직접 질의 + 3분류 `EACCES_PERMISSION_DENIED`/`ENOENT_NO_DEVICE_NODE`/`UNCLASSIFIED`). MOCK 회귀 없음(`EXIT=0`), 승인 게이트 유지(`PREFLIGHT_FAIL` exit 40). **판정(승인 §6 항목별 독립)**: ① 부팅 **CONFIRMED_REPRODUCED**(`sys.boot_completed=1`, `dev.bootcomplete=1`, uptime 51.89 s) ② screencap **BLACK 재현**(541 B, `fd597ced…` — **P-b와 SHA-256 완전 동일**) ③ **framebuffer 관측 가능 여부 = YES**(신규) ④ **framebuffer 픽셀 내용 = UNKNOWN** ⑤ 두 경로 차이 **기하 불일치 확인 / 내용 비교 불가** ⑥ 원인 후보 **UNKNOWN** ⑦ APK 준비 **READY_WITH_CAVEAT**. **신규 확정 사실 F32–F36**: **F32 이 AVD의 adb 셸은 root**(`uid=0(root)`, ramdisk `default.prop`의 `ro.secure=0`·`ro.debuggable=1`) — P-b의 "`/dev/graphics/*` 0660 root:graphics → uid 2000 EACCES" 가정이 이 이미지에서 **틀렸음**을 실증, **F33 `/dev/graphics/fb0` 직접 판독 성공**(`dd` rc=0, 2048000 B/s), **F34 fb0 = 320×960 / stride 640 / bpp 16**(sysfs), **F35 SF 표시 = 320×480**(`DisplayDeviceInfo "Built-in Screen": 320 x 480`), **F36 `E/emuglGLESv2_enc: Out of bounds vertex attribute` 2회** + `E/SurfaceFlinger: GL error 0x0502` + `[StatusBar] clearing GL error: 0x502`. F34+F35는 **이중 버퍼(yres_virtual = 2×yres)** 구조를 뜻하며 `goldfish_fb_pan_display: timeout wating for base update`(1회)와 정합. **원인 후보는 모두 가설**: G1(pan_display 실패로 page 1 offset 307200 미갱신) / G2(GLES 정점 범위 오류로 그리기 무효화) / G3(screencap 버퍼 ≠ fb 표시 버퍼). 승인 §2에 따라 `hwcomposer module not found`를 **직접 원인으로 확정하지 않음**(EXP-28 ev-08 `FramebufferSurface` 후퇴 경로 존재). **신규 결함 D-36-8(관측기 설계 한계)**: fb0를 "읽을 수 있는가"만 검사하고 **내용을 저장하지 않았다** — `dd bs=4096 count=1`(stride 640 기준 **6.4행**) 후 즉시 `rm`, fb 전체는 **614,400 B**. fb용 analogous `is_png` 가드(D-36-4) 부재. **Guest 실패가 아니며 예산 소진으로 재실행하지 않았다.** **입력**: `input tap 160 240` rc=0, 콘솔에 `injectMotionEvent ACTION_DOWN/UP` 기록 → **주입 도달 확인**, `mCurrentFocus` before/after 모두 `Launcher`(P-b의 null→Launcher 전이와 다름), 두 프레임 모두 유효해 `D_INPUT_EFFECT=NO_PIXEL_CHANGE` 산출됐으나 **양쪽이 균일 흑색**이므로 "입력 무효"로 읽지 않음 — **`INPUT_FUNCTIONAL=UNDETERMINED` 유지**. 증거 `analysis/api17-display-input-20261209/evidence/exp36-pc-graphics/`(**35파일** + `framebuffer.txt` + `README.md` + `png-decode.txt`/`png-decode.py`, `MANIFEST.sha256` **35/35 OK**, BC250 미러 **35/35 OK**; PNG 원본 2장 보존, `adbkey` 미보존). `INPUT_HASHES_MATCH`, 잔류 `emulator`/`fuse2fs` 0. **예산 4회 누적 소진, 잔여 0**. 보고서 §11.8 신설(§11.7.4에 fb 접근 성공에 따른 **분류 정정 주석** 추가). **다음 = 옵션 A: P-d**(fb0 614,400 B **전체** 판독·보존, offset 0과 307,200 각각 히스토그램 → G1 반증) **또는 옵션 B**: 그래픽 추적 중단 후 `hello-clean.apk` 설치·실행 시험(`dumpsys`/logcat 기반). **둘 다 Guest 1회 별도 승인 필요**(이번 승인은 APK 설치·실행 미포함). ROADMAP·실차 NO_GO 유지 |


| `EXP-20261208-31` | EXP-30 승인 후 **P0 정적 점검 + T-2 실행 추적 Guest 1회** — Legacy Emulator 압축 해제 미완료 원인 규명. **P0 결정적 발견 3건**: ① `-d`는 **`-D`(파일 지정) 옵션이 없고**(`strings` `-D` 0·`-fsize` 0) 실제로 **stderr**로 출력된다(`/tmp/qemu.log` 문자열은 무관한 코드 경로 — EXP-30의 파일 경로 가정 **철회**), ② **`hw.cpu.model`은 무효값이 아니라 "미전달"** — 유효 config 에코에서 **조용히 삭제**되고 QEMU argv에 **`-cpu` 자체가 없음**(EXP-30 evidence 04의 원인 서술 정정), ③ **serial 슬롯 2/2 포화**(`-serial android-kmsg`+`-serial stdio`) → T-3은 승인서 §5 단서 조항으로 **제외**. **T-2 실행(1회, 3초 조기종료, 207회 재현)**: 추적 `exec,in_asm,cpu_reset,guest_errors` **8,673 IN 블록 / 고유 PC 270 / PC 범위 `0x0`~`0x4b2c84`** 확보. **핵심 정정 5건**: ① **`DECOMPRESSOR_REENTRY` → VERIFIED(확정)** — 재배치 사이클 **`0x4b0208` 376회(하한)** 실행, 사이클마다 `0x4b2c84`에서 **리셋 벡터(`0x04`)로 분기**해 재시작. 최초 로드 주소(`0x0`/`0x10000`/`0x10030`)만 세면 1회로 보여 오판하므로 **사이클 시작 주소로 세야 한다**, ② **`VM_RESET_LOOP` → REJECTED** — `CPU Reset` **1회**뿐, ③ **`CPU_ISA_MISMATCH` → REJECTED** — `undefined instruction` **0**·`Unhandled exception` **0**·`Unimplemented cp15` **0**, ④ **`EXACT_LOOP_MECHANISM` IDENTIFIED** — 반복은 (a) 헤드 stub의 **메모리 클리어 루프 2개**(`0x4b02c8–e4`, `0x4b02f4–0308`, 각 752회 누적 = 376×2)와 (b) 사이클 종료 후 **리셋 벡터 분기**의 조합이며, `Uncompressing` 다발 출력은 putstr(`0x4b09a0`)이 **개행을 CR로 치환**(종료는 NUL)해 여러 출력이 **한 물리적 줄**에 누적된 결과다, ⑤ **로드 베이스 `0x00010000` 바이트 단위 확정**(trace `0x00010030: e1a07001` = `head[0x30]`). **`SELF_RELOCATION_TARGET` = `0x4b01a0` 확정**(헤드 15,919 B 복사; `0x4b0208`→head`0x68`, `0x4b02c8`→`0x128`, `0x4b02f4`→`0x154`, `0x4b09a8`→`0x808`, `0x4b2c84`→`0x2ae4` 전부 일치). **`EXECUTED_CODE_REGION` = 재배치된 헤드 stub**: hot 루프 패턴(`e4820004×4`, `e48b1004`)·`Uncompressing Linux`·`done, booting the kernel`이 **헤드에만 있고 payload 0건**, payload 끝 `0x4b7a08`(=base+4,880,904) 안의 `0x4b02f4`는 실측 바이트가 **0 채움 데이터** → **payload 기록 미개시 = 압축 해제 미완료**. `Linux version`/`done, booting the kernel`/`decompressor returned an error` **모두 0** → `KERNEL_BOOT` NOT_OBSERVED 유지. **`TCG_PERFORMANCE_BOTTLENECK` = INSUFFICIENT_EVIDENCE 유지** — 376 사이클 길이가 220~287 라인으로 **거의 일정 = 진행이 아니라 순환**이므로 시간 연장 무효(EXP-18 모순은 이 설명과 일치). **T-1 당시 보류**(승인서 §7 조건 1·3 미충족) → 이후 evidence 05 + 승인으로 **실행**, 결과는 아래 **[T-1 실행 완료]**. **하네스 결함 4건 자체 발견·수정**: `strings\|grep -q`가 `pipefail` 하 SIGPIPE 오탐, `grep -c`가 `\r` 누적 시 항상 1 반환(→`grep -o\|wc -l`), `printf %q` 중첩 인용으로 생성 스크립트 손상(→파일 생성 방식), **`ulimit -f` 전역 적용이 게스트를 SIGXFSZ로 사망**시킴(550 MiB userdata 생성 중). mock 5/5 통과. 입력 해시 **7/7 MATCH**(before/after 동일 `326e98bf…`). 완료조건 **9/9**. 산출물 `analysis/api17-legacy-boot-trace-20261208/`(evidence 9 + script 1, **MANIFEST 10/10 OK**, `04-exec-log-format.md`에서 `exec` 로그가 `IN:` 블록임을 확정 — `Trace` 문자열 부재·`-D` 옵션 부재·`OUT:` 0건은 `out_asm` 미지정이므로 정상). `IN:`은 번역 시점 로그이므로 사이클 376은 **하한값**이다. 다음 = **T-6(`-S -gdb`로 레지스터 직접 열람)**이 정보량 최대, **T-5(`hw.ramSize` 1024→256 MiB 통제 실험)** 병행 후보, **실행 미승인**. ROADMAP·실차 NO_GO 유지 **→ [T-1 실행 완료, evidence 08]** 승인 후 **T-1(`EXTRA_QEMU_ARGS="-cpu cortex-a8"`, Guest 1회, 270초)** 수행. **`CPU_ISA_MISMATCH` → CONFIRMED_BY_INTERVENTION**: 게스트 커널이 **MIDR `0x410fc080`**(Implementer `0x41` ARM, Arch `0xF` = **확장 CPUID 식별 방식**, **PartNumber `0xC08` = Cortex-A8**)을 직접 출력 → CPU 모델 적용이 argv echo가 아니라 **게스트 상태 변화**로 입증. **`0x4b0208` 376→1, `0x4b2c84` 375→1, `0x04` 벡터 2→1, `Uncompressing` 207→1, `Linux version` 0→1, `undefined instruction` 0**. **인과 사슬 확정**: 동일 바이너리·동일 주소에서 TB 구성이 **T-2 `0x4b2c84` 1명령(절단)** → **T-1 `movw`+`bl` 2명령**으로 바뀌고, T-2에서 **0회**였던 `0x4b0ad0`(alloc)·`0x4b2c8c`(복귀)·`0x4b2c90`(작업 버퍼 저장)이 **각 1회** 실행. **부팅 심도 A/B/C 전부 REACHED**: A `done, booting the kernel` 1, B `Machine: Goldfish`+`goldfish_fb`+**EXT4 마운트 3**, C Zygote·SurfaceFlinger·SystemServer + logcat **1,110행**, **`SurfaceFlinger: Boot is finished (105341 ms)`** + **Launcher Activity 기동(pid 652)**. 미확정: **`BOOT_COMPLETED` 방송 NOT_OBSERVED**(270초 창 소진), **입력·오디오 기능 NOT_ESTABLISHED**, **T-2 기본 CPU의 이름 UNKNOWN**(MIDR 미출력 — 등급 재하향), 런타임 CPSR UNKNOWN. **`UNDEFINED_INSTRUCTION_EXCEPTION` CONFIRMED→SUPPORTED_BY_CONTRAST**(간접 관측 유지). **하네스 v4: 결함 5건 추가 발견·전부 수정**(13 추적 기본 ON이 256 MiB 소진 → `TRACE_ITEMS` 기본 빈 값, 14 `rc=124`를 비정상 라벨 → **exit 10**, 15 `console-text.txt` 산출, 16 `dd` 2개 FIFO 재개방 → writer SIGPIPE → 단일 subshell `head -c`+`cat`, 17 SIGTERM 후 `fuse2fs` 잔류 → 5회 재시도+lazy+pkill). **누적 17건**. v4 MOCK 회귀 **7/7 PASS**(상한 정확히 2,097,152 B·exit 42, rc=124→10, 비정상 knob 3/3 exit 40, SIGTERM 잔류 0, 해시 MATCH). MANIFEST **16/16 OK**. **Guest 예산 2/2 소진** — 추가 실행은 새 승인 필요. 다음 = **Framework/그래픽 관측(추적 OFF 고정, 300초)**. **2026-12-09 승인 = APPROVED_WITH_LIMITATIONS**, 정정 3건(MIDR `0xF`=확장 CPUID 식별 방식·판별 근거는 PartNumber `C08` / T-2·T-1 조건 대조표 추가, 시간·종료 차이는 하류 효과 / **부팅 완료 ≠ 기능 사용 가능** 4분할). **하네스 v6**: 승인 §3 반영 — `pkill -f` **완전 제거** → `/proc` 정밀 매칭(argv[0]=`fuse2fs` **AND** 우리 이미지 경로가 argv 원소로 정확 일치), 추적 PID 1순위, 정리 **재조회 검증**(`workspace unmounted (verified)`·`no fuse2fs process holds this image (verified)`). **결함 19**: 마운트 미가시 시 즉시 return → 마운트 3+고아 `fuse2fs` 3(ppid 1) 누수(개별 TERM 정리). **결함 20**: `fuse2fs`가 **데몬화**해 `$!` 무효(실측: `$!`=317495 즉사, 실제 데몬=317503 ppid 1) → 마운트 후 `/proc`에서 PID 해석. **MOCK 회귀 10/10 PASS**. **사고 1건 기록**: `run-v5j`에서 `MOCK=1` 누락으로 **실제 Guest 10초 실행**(`-cpu` 미전달=기본 CPU, `Uncompressing` **772회**, 잔류물 0) → **승인된 Guest 1회 소모**, P0 §2 시험 미수행. 재발 방지: `runmeta.txt`+`MODE=` 로그, **`GUEST_RUN_ACK=1` 없으면 exit 40**(시험 확인, 에뮬레이터 0). 부수 관측: 세 번째 실행에서도 기본 CPU는 반복, `cortex-a8`은 1회 → T-1 결론 **보강**(보조 증거). ROADMAP·실차 NO_GO 유지 |


| `QUICKBOOT_LOG_FACILITY` | `OBSERVED_REPORTED` |
| `QUICKBOOT_USERSPACE_LOGGING` | `SUPPORTED_HYPOTHESIS` |
| `QUICKBOOT_LOG_WRITER` | `UNKNOWN` |
| `QUICKBOOT_LOG_MARKER_DIFFERENCE` | `OBSERVED_REPORTED` |
| `QUICKBOOT_IMPLEMENTATION_DIFFERENCE` | `HYPOTHESIS` |
| `STINGER_QUICKBOOT_IMPLEMENTATION_IDENTITY` | `UNVERIFIED` |
| `ANALYSIS_ENVIRONMENT` | `PARTIALLY_READY` |
| `ODEX_ANALYSIS_API17` | 범용 표본 `CLOSED_WITH_LIMITATIONS`; K3 비교 OEM 선택 ODEX 정적 분석 수행, 국내 Stinger 동일 구현 `UNVERIFIED` |
| `VM5_DEFINITION` | `APPROVED` |
| `VM5` | `NOT_ACHIEVED` |
| M1 / M2 / M3 | `NOT_ACHIEVED` / `NO_GO` / 실차 실행 미착수, APK 빌드 완료 보고 |
| `VEHICLE_ADB_ROOT` | `NO_GO` |
| `NUDL` | `CLOSED_WITH_LIMITATIONS` |

### APP 연구 트랙과 AM 마일스톤

APP00~02의 제한부 완료는 조사 수행 범위의 상태다. APP03·04의 빌드 기록은 국내 기기 실행 검증과 구분한다. APP 트랙은 STG00~12와 M1~3을 대체하지 않는다.

| 작업 | 정의 및 상태 |
|---|---|
| APP00 | 비Root 앱 실행 사례 조사 — `COMPLETED_WITH_LIMITATIONS` |
| APP01 | 국내 앱 실행 환경 식별 — `COMPLETED_WITH_LIMITATIONS` |
| APP02 | APK 설치 경로 조사 — `COMPLETED_WITH_LIMITATIONS`, K3 비교 정책의 선택 정적 분석 완료; 국내 경로 미확인 |
| APP03 | API 17 빌드 환경 — `PARTIALLY_VERIFIED` |
| APP04 | 최소 앱 제작 — `BUILD_COMPLETED`, 실차·PC 실행 미검증 |
| APP05 | 범용 에뮬레이터 검증 — `DEFERRED`, 실행 미검증 |
| APP06 | 실차 적용 전 안전성·백업·복구 검증 — `NOT_ACHIEVED`. 허용된 PC 정적 연구 가능 |
| APP07 | 국내 순정 AVN 자체 APK 설치·실행 검증 — `NO_GO` |
| APP08 | OEM Framework·차량 데이터 연동 — 미착수 |
| APP09 | 순정 HUD 연동 — 미착수 |

| 마일스톤 | 정의 및 상태 |
|---|---|
| AM1 | Root 없는 국내 APK 설치 경로 평가 — NOT_ACHIEVED |
| AM2 | API 17 최소 APK 제작 — COMPLETED_REPORTED |
| AM3 | PC 격리 환경에서 APK 실행 — **`COMPLETED`** (2026-12-10, 범위 제한) |
| AM4 | 국내 순정 AVN 자체 APK 실행 — NOT_ACHIEVED, 프로젝트 최우선 |
| AM5 | OEM Framework 읽기 전용 연동 — NOT_STARTED |
| AM6 | 순정 HUD 연동 — NOT_STARTED |

2026-12-06 사용자 승인 정의다. AM2의 빌드와 PC·실차 실행을 구분한다. AM3 완료는 AM4 연구의 필수 선행 조건이 아니다. [APP 연구](EXP-20261206-02_APP_BUILD_REPORT.md), [설치 경로](EXP-20261206-03_APP_INSTALL_EVIDENCE.md).

### AM3 완료 및 Generic Android 기준선 동결 (2026-12-10)

**AM3 = `COMPLETED`** (EXP-20261210-40 T-F 승인). 완료 범위는 **Generic Android API17 ARM 기반 PC 개발 환경에서의 자체 APK 설치·실행·실제 화면 출력·일반 UI 조작 검증**으로 제한한다.

| 검증 항목 | 결과 | 근거 |
|---|---|---|
| APK 설치·등록 | `INSTALLED` / `REGISTERED` | `F_install_output=SUCCESS`, `/data/app/…-1.apk` |
| Activity 기동 | `STARTED` | `am start -W Status: ok`, `Displayed +1s161ms` |
| 프로세스·UID | `RUNNING` / `10040` | `adj=fore`, `top-activity`, `u0_a40` |
| 화면 출력 | **`UI_RENDERED_CONFIRMED`** | `shot-ui-before.png` 9,186 B |
| UI 입력 전달 | `YES` | `input tap 400 293` rc=0, 탭 시점 포커스 = 앱 |
| 의도 동작 | `YES` | 탭 후 `MainActivity` → `com.android.launcher/…Launcher` |
| **`APP_UI_INTERACTION`** | **`CONFIRMED`** | `F33_ui_basis=delivered=YES action=YES` |

**유지 판정**: `GRAPHICS_WORKAROUND=VALIDATED`(`-gpu off` → PixelFlinger 1.4), `GRAPHICS_ROOT_CAUSE=UNKNOWN`(기전 `UNVERIFIED`), `INSTALL_UNDER_ROOT_SHELL=YES`, `OEM_AVN_COMPATIBILITY=UNVERIFIED`, `KOREAN_TEXT_RENDERING=UNVERIFIED`.

**성공 기준선 동결** (`COMPLETED_WITH_KNOWN_LIMITATIONS`): `v11.6`(`766a8f97…`), 기존 `emulator64-arm`(`3cb37877…`), Cortex-A8, 공식 API17 ARM 이미지, 기존 `kernel-qemu`(`c0fb84b0…`), `-skin 800x480`, `-gpu off`, PixelFlinger 1.4, `-no-window`, `hello-clean.apk`(`a275a90d…`), 기존 격리·자원 제한. 재현 절차와 알려진 제약은 [성공 기준선](../analysis/api17-graphics-tb-20261210/SUCCESS_BASELINE.md)에 정리했다. 기존 SwiftShader 환경과 비교 증거는 보존하며, **GPU guest·SwiftShader 근본 원인 분석·활성 framebuffer 페이지 추가 확인은 필수 연구에서 제외**한다.

**주요 정정 사항** (승인 §2):

- **버튼 동작 검증과 라벨 렌더링 검증을 구분**한다. 버튼 라벨 `종료`는 렌더되지 않았다(밴드 내 색 7종 전부 구조색, 글리프 0 px). 한글 글꼴 지원은 **`UNVERIFIED`** 로 유지한다. Latin 텍스트(`Hello, Stinger!`)는 렌더 확인됨.
- **탭 후 프로세스 상태**: `ps`의 `S`는 **커널 프로세스 상태**이며 AMS cached 판정이 아니다. 탭 후 `dumpsys activity processes`를 실행하지 않았으므로 `PROCESS_STATE_AFTER_TAP=CACHED`를 주장하지 않는다(`PROCESS_STILL_PRESENT_AFTER_TAP=YES`까지만 확인).
- **v11.6 실측**: `+153 / −4, 8 hunk`, 1705 → **1854행**, 신규 함수 **0개**(정의 11 → 11, 함수명 집합 동일).
- **회귀 방지**: `OBS_TAP_IN_F` 전달 누락(D5 유형)을 `--setenv` + `TAPINF:` 수신 증명 + `WANT` 사후 게이트로 차단했고, 음성 대조군이 `F31`이 입력 전달을 전제하지 않던 결함(D-TF-2)과 `NOT_REQUESTED` 중복 출력(D-TF-1)을 실행 전에 검출했다.

AM3 완료는 **OEM AVN 실행 성공을 의미하지 않는다**. 국내 순정 AVN의 설치 경로·서명 신뢰 정책·접근 정책 판정은 변경하지 않으며 AM4·AM5·AM6는 완료 처리하지 않는다. 실차 `NO_GO` 유지.

**한글 판정 5분류 (승인 §2, 2026-12-10)**: 기존 PNG 관측 범위로만 제한하며 신규 시험 없이 다음과 같이 구분한다.

| 판정 | 값 |
|---|---|
| `LATIN_TEXT_RENDERING` | `CONFIRMED` |
| `KOREAN_BUTTON_LABEL_RENDERING` | `NOT_RENDERED` |
| `KOREAN_TEXT_RENDERING_GENERAL` | `UNVERIFIED` |
| `KOREAN_FONT_AVAILABILITY` | `UNKNOWN` |
| `KOREAN_RENDERING_ROOT_CAUSE` | `UNKNOWN` |

**증거 패키지 무결성 구분 (승인 §2)**: **최초 실행 증거**와 **개정 README**를 구분한다. `run-tf1` 75개 항목 구성은 `logs/*` 68개 + `work/*` 6개 + `README.md` 1개이며, **README 1개만 개정**되고 나머지 74개는 실행 직후 값이다. README가 참조하던 "MANIFEST 이력" 절이 실제로 없었으므로 이번에 `MANIFEST.sha256` 말미에 **개정 이력 절을 추가**했다(파일 목록 75개·검증 75/75 OK **불변**). MANIFEST 자체 해시는 이력 절 추가로 `4c7716c2…`이며, **MANIFEST는 자기 해시를 기재하지 않으므로** 더 이상 순환하지 않는다. README는 `140881fc…`로 불변이다.

### K3 GT OEM 정적 호환성 평가 (2026-12-10, 후속 연구 B)

**승인 §3**에 따라 **B를 A보다 우선** 수행했다. 상세는 `private-research/EXP-20261210-41_K3_GT_OEM_STATIC_COMPATIBILITY.md` (15절). **신규 Guest 실행 0회, 신규 도구 0건, 다운로드 0건.**

| 분류 | 항목 |
|---|---|
| `COMMON_COMPONENT` | ARMv7 `armeabi-v7a`, API17/4.2.2, Binder·ashmem·ext4, BOOTCLASSPATH 13개(**순서까지 일치**), ext4, 해상도 800×480 |
| `OEM_SPECIFIC_COMPONENT` | `com.lge.ivi`(4.1 MB)·`auto`·`btserver`·`carplay.protocol`·`iap2.protocol`·`mirrorlink`·`phonebridge`·`external` 등 JAR 9종, OEM 런처 고정 메뉴(`AppDataEnum`+`DB`), eMMC 19파티션·OEM 마운트 7종 |
| `HARDWARE_DEPENDENT_COMPONENT` | Mali v600 GPU 경로, `MMC_TCC893X_SDHC`, USB Gadget(모듈), TCC 오디오/코덱 HAL, `libMz*`, Cortex-M3 MCU |
| `COMPATIBILITY_UNVERIFIED` | Bionic 개별 `.so` 심볼·의존 그래프, APK 런타임 호환, 코어 특화 코드(A8 vs A9) |
| `INSUFFICIENT_EVIDENCE` | `/system/fonts`, `lib/hw`·`vendor/lib` 하위, PAN/BNEP 클래스 |

**정적 평가의 핵심**: K3 GT(`BD.KOR.SOP.061.250114.STD_H`)와 국내 CK(`CK_20MY.KOR.SOP.061.250114.STD_H`)는 **SW 계열이 일치**하나 **바이너리 동일성은 `UNVERIFIED`**다. 커널 배너 시각이 11:01:57 vs 11:02:41로 **44초 달라 별도 빌드**임을 시사한다. **순정 런처는 OEM 고정 메뉴 구조**이며 일반 앱 표시 경로가 확인되지 않았다 — **AM4의 실제 장벽은 그래픽이 아니라 설치·표시 경로**라는 가설의 근거다(미검증).

**Bluetooth PAN 후보 기록 (승인 §6)** — 후보 기록이며 연구 결과가 아니다: K3 이미지에 `Bluetooth.apk`/`.odex`, `BTServer`, `BTPhone`, `BTMedia`, `BTSetup`, `VBTProvider`, `com.lge.btserver.jar`/`.odex`, `libbluetooth_jni.so`, `/etc/bluetooth`, `netd`/`dhcpcd`/`pppd`/`wpa_supplicant`가 **파일로 존재**한다. **PAN/BNEP 클래스 존재와 권한 부여는 `UNKNOWN`**이며, Gen5W 선행 사례(`iphone-bluetooth-pan-nemesis`)의 **다운로드·소스 분석·연결 시험을 수행하지 않았다**.

**다음 단계**: §8.2의 **B-3 확장 4단계**(0원, Guest 0회)를 최소 비용안으로 제안하되 **실행은 별도 승인**이다. `debugfs`가 BC250에만 있고 이번 세션에서 **BC250 접근을 확인하지 못해** 1~3단계는 접근 복구에 의존한다. **A(BC250 원격 Generic AVN 환경)는 승인 §3에 따라 보류**한다.

`OEM_AVN_COMPATIBILITY=UNVERIFIED` 유지, AM4 미달성, 실차 `NO_GO` 유지. **정적 유사성을 실행 호환성으로 일반화하지 않았다.**

## 18. 공개 근거 목록

E01~E23은 기존 보고서 또는 사용자 제공 목록이며 E24~E27은 12월 6일 공개 소스 분석에 사용한 고정 commit이며 E28~E29는 기존 보고서에서 사용한 별도 근거다. 이번 문서 작업에서는 외부에 접속하지 않았으므로 접근 가능성·현재 내용·최신 응답은 `UNVERIFIED`다. 확인일이 별도 표시되지 않은 항목은 2026-12-03 이전 기존 기록의 조사 시점이며 정확한 공개일·버전은 `UNKNOWN`. 각 항목의 국내 적용성은 별도 명시하지 않으면 `COMPARISON_ONLY / UNVERIFIED`다. 아래의 내부 보고서는 자료별 상세 검토·실패 기록의 기준이다.

| Evidence ID / 출처·기관 | URL | 대상·뒷받침하는 주장 및 한계 |
|---|---|---|
| E01 gen5fw / rgerganov | [고정 README](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/README.md) | 해외 Gen5, commit 고정; 캐나다 차량·중동 firmware 사례, 국내 적용 미검증. [CROSS](STG01_CROSS_PLATFORM_ROOT_RESEARCH.md) |
| E02 Hyundai Hack 2 / rgerganov | [연구 글](https://xakcop.com/post/hyundai-hack-2/) | 해외 2020 Stinger Root `RESEARCHER_REPORTED`, 동일 국내 빌드 아님 |
| E03 Issue 37 / gen5fw | [공개 문의](https://github.com/rgerganov/gen5fw/issues/37) | 성공 조건 질의; 최신 답변 미조회 |
| E04 igas firmware tools / atawi44 | [저장소](https://github.com/atawi44/hyundai-igas-firmware-tools) | 해외 펌웨어 도구 비교; 국내 LGK 호환성 미검증 |
| E05 Veloster dashboard / reikop | [저장소](https://github.com/reikop/veloster-n-dashboard) | 해외 앱·OEM API 비교; 국내 이식성 미검증 |
| E06 i30 dashboard / sung9155 | [저장소](https://github.com/sung9155/i30-pd-dashboard) | 이식 구조 비교; 국내 실행 미검증. [공개 보고](STG01_PUBLIC_EVIDENCE_REPORT.md) |
| E07 C457 | [커널 고정 commit](https://github.com/C457/android_kernel_kia_tcc893x/tree/85915ecabdc7dc619f4d3033fd24f8de6990e12f) | TCC893X 비교 소스; 국내 순정 동일성 미검증 |
| E08 cvetaevvitaliy | [TCC893X SDK](https://github.com/cvetaevvitaliy/tcc893x) | 공개 SDK 비교; 동일 제품 소스 아님 |
| E09 QEMU | [소스](https://github.com/qemu/qemu), [공식 사이트](https://www.qemu.org/) | QEMU 일반 플랫폼; 연구 빌드 11.1.3, 실차 재현 증거 아님 |
| E10 JaredReabow | [IONIQ 5 연구](https://github.com/JaredReabow/ioniq-5-Reverse-Engineering) | 별도 차량 비교; 직접 호환 미검증 |
| E11 yamori813 | [Cortex-A9 주변장치](https://qiita.com/yamori813/items/6e05f2cc425a793fcacc) | 2025-03-13, 갱신 03-26; 주소 비교, TCC QEMU 부팅 증거 아님 |
| E12 연구 논문 / MDPI | [AVN 포렌식 논문](https://www.mdpi.com/2076-3417/13/10/6176), [DOI](https://doi.org/10.3390/app13106176) | K5·Niro LGE 비교; 플랫폼 라벨 및 국내 Stinger 동일성 UNKNOWN. [플랫폼 보고](STG01_LGE_PLATFORM_RESEARCH_REPORT.md) |
| E13 LG OSS / LG전자 | [제품 검색](https://opensource.lge.com/product), [제품 목록](https://opensource.lge.com/product/list?ctgr=024&subCtgr=051), [GitHub](https://github.com/lge-oss) | 공식 소스 탐색; 국내 동일 빌드 구현 확보 의미 아님. [OSS 보고](STG02_STD5_LGE_OSS_DISCOVERY_REPORT.md) |
| E14 Kia | [오픈소스](https://worldwide.kia.com/ko/opensource), [업데이트 공지](https://update.kia.com/KR/KO/updateNoticeView/li1Ysq) | 공식 자료 조사; 현재 설치 승인 아님 |
| E15 NHTSA / Kia | [2022 기술문서](https://static.nhtsa.gov/odi/tsbs/2022/MC-10224805-0001.pdf), [2017 Niro USB 문서](https://static.nhtsa.gov/odi/tsbs/2017/MC-10116107-9999.pdf) | 해외 차량의 공식 비교 자료; PS506은 2017-06 Niro USB/AUX. 국내 인증·절차 근거 아님. [외부 보고](STG01_STD5_LGE_EXTERNAL_EVIDENCE_REPORT.md) |
| E16 ANRCETI | [2025-07 목록](https://ro.anrceti.md/files/doc/lista_produselor_oc/Lista%20Web_01.07.2025.pdf), [2025-05 목록](https://ro.anrceti.md/files/doc/lista_produselor_oc/Lista%20Web_01.05.2025.pdf) | 공식 제품 인증 목록의 IAH/LAN 후보; 실제 국내 장착 및 현재 인증 효력 미확인 |
| E17 SeNa | [Optima](https://bazadampov.ru/dampy-shtatnyh-golovnyh-ustrojstv/lan6120ekjf-aruskp5-96560-d4785wk-kia-optima), [Ceed JD](https://bazadampov.ru/dampy-shtatnyh-golovnyh-ustrojstv/lan6002ekjd-kia-ceed-aeu1k-kia-ceed-jd) | 제3자 판매 본문; koecn 비교, 덤프 미확보·진위 미검증. 같은 사이트라 독립 검증 아님 |
| E18 Meisterhand Service | [Stinger 수리](https://meisterhand-service.de/radio-cd-navigation-infotainment/reparatur-defekter-kia-stinger-navigationssysteme/) | 해외 수리업체 모델·부품번호 주장; 국내 장착·복구 성공 미검증 |
| E19 기기 목록 | [제3자 PDF](https://www.fortressofsolitude.co.za/wp-content/uploads/2016/01/Google-Play-Supported-Devices-Sheet-1.pdf), [kristate 목록](https://github.com/kristate/krackinfo/blob/master/ANDROID_H.md) | `koecn`/`TCC893X_EVM` 비교; 동일 원본 가능성, 독립 증거 아님. 원본 날짜·제조사·차량 불명 |
| E20 NEMESIS / xwtk | [Gen5W](https://github.com/xwtk/hmg_nemesis) | 별도 Gen5W 플랫폼; CROSS 조사 당시 HEAD 미고정, 국내 Gen5 적용 미검증 |
| E21 cantcs / Chunwol / Helloyunho | [Gen5W 연구](https://github.com/cantcs/HKG_Gen5W_ReverseEngineer), [한국 Gen5W](https://github.com/Chunwol/gen5w-kr), [유틸리티](https://github.com/Helloyunho/gen5w-utils) | 비교만; 유틸리티 commit `c8d6bc476dd983c1fbf7c311f201e6f0d4aed47f`의 `.ver` 문법과 국내 목록 비교는 포맷 전체 호환성 아님 |
| E22 chenxiaolong | [nudl](https://github.com/chenxiaolong/nudl) | v1.3.0 commit `2a0e31a0e562941e23fcd4b7f94f9907c0ac776f`; 오프라인 mock 연구, 국내 manifest 미확보 |
| E23 cfraz89 / prototux | [carjack](https://github.com/cfraz89/carjack), [AARE](https://github.com/prototux/AARE) | 후순위 공개 비교; 국내 실행·호환성 미검증 |
| E24 AOSP 설치기 | [commit 8c61b89](https://github.com/aosp-mirror/platform_packages_apps_packageinstaller/tree/8c61b898160c77798d72840fb990476ccfcb9eaf) | Android 4.2.2 설치기 실제 구현. 12-06 EXP-20261206-05 접근 실패 후 같은 날 EXP-20261206-06에서 [직접 분석](EXP-20261206-06_APK_INSTALL_RESEARCH.md). 국내 OEM 동일성 미검증 |
| E25 Veloster N 최신 비교 | [commit a04c469](https://github.com/reikop/veloster-n-dashboard/tree/a04c46927cb509a1e41e06518fc6528703564f0c) | 소스와 연구자 보고. 초기 설치·일반 UID 실행의 한계는 [후속 보고](EXP-20261206-07_FIRST_INSTALL_EVIDENCE.md) |
| E26 i30 PD 최신 비교 | [commit e190459](https://github.com/sung9155/i30-pd-dashboard/tree/e190459fda0438ab736db946a0c30366a4dcc08f) | USB 앱 갱신 실차 보고. 최초 설치와 사용된 설치 분기는 별도. [분석](EXP-20261206-06_APK_INSTALL_RESEARCH.md) |
| E27 iGAS 도구 | [commit 6396e8b](https://github.com/atawi44/hyundai-igas-firmware-tools/tree/6396e8b8ea512533cf2b6c43587c89fb2a3c4982) | 업데이트 ZIP 도구. 국내 LGK 적용 미검증 |
| E28 Ceed CD 논문 | [Costantino·Matteucci 논문](https://doi.org/10.1007/s11416-022-00430-5) | 유럽 Ceed CD 비Root 앱·OEM Framework 관련 연구자 보고. 국내 적용성 미검증. [기존 보고](STG01_LGE_PLATFORM_RESEARCH_REPORT.md) |
| E29 AOSP PackageManager | [Android 4.2.2_r1 소스](https://android.googlesource.com/platform/frameworks/base.git/%2B/android-4.2.2_r1/services/java/com/android/server/pm/PackageManagerService.java) | 설치·삭제 권한 및 서명 검사 구현. 국내 OEM 동일성 미검증. [EXP-20261206-05](EXP-20261206-05_PUBLIC_APK_EVIDENCE.md) |

일부 외부 자료는 원문 접근 실패·변경 가능성이 있다. 특히 기존 보고의 IONIQ EV 포럼 접근 실패는 `NOT_ACCESSIBLE`이지 자료 부재가 아니다. `analysis/`, `upstream/`, `references/`, BC250 산출물은 `LOCAL_ONLY` 또는 `BC250_ONLY` / `NOT_AVAILABLE_IN_PUBLIC_REPOSITORY`이며 Git만으로 복원된다고 가정하지 않는다. [증거 인덱스](RESEARCH_EVIDENCE_INDEX.md), [재현성](REPRODUCIBILITY.md).

**공개 목록에서 제외한 자료 (2026-12-04)**: 외부 연구자 보고서 1건을 내부 검토 전용으로 접수했다. `PUBLICATION_PERMISSION: UNKNOWN`이므로 **원문·URL·보호 정책·비공개 기술 상세는 본 공개 목록과 `docs/`에 기록하지 않으며**, 위 표에도 Evidence ID를 부여하지 않는다. 해당 자료에서 유래한 주장은 `RESEARCHER_REPORTED / COMPARISON_ONLY`이며 독립 재현하지 않았다. 이번 반영은 **우리 자체 증거로 확인된 항목**(LGK 말미 구조 영역, cmdline `bootparts`)에 한정한다.

## 19. 최종 인계 조건

새 연구자는 자체 개발 APK의 국내 순정 AVN 설치·실행을 우선한다. Root는 필요할 때 검토한다. 연구 규칙과 승인 체계는 [AGENTS.md](../AGENTS.md)를 따른다. 비교 플랫폼과 국내 근거, 직접 관측과 보고·가설을 구분한다. 기존 근거와 Git 제외 자료를 보존하고, 비공개 자료를 외부에 전달하지 않는다. 현재 보류된 조사는 신규 증거 없이 반복하지 않는다.
