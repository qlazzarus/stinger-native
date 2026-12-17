# Stinger Native 연구 성과와 현재 상태 — LLM 전달용

> **2026-12-15 상태 포인터**: NAV-1은 사용자 승인으로 **`CLOSED_WITH_LIMITATIONS`** 종료됐다(추가 정정·재측정 요구 없음).
> 연구 중심은 K3 개별 APK 분석에서 **Gen5 플랫폼 계보·차량별 아키텍처 비교**로 전환됐다.
> 산출물: `handoff/PLATFORM-1-RESULT.md`, `handoff/SYSTEM-1-RESULT.md`, `handoff/CROSS-REVIEW-RESULT.md`.
> 핵심: **`BD`(K3)와 `CK`/`CK19`(Stinger)는 같은 `STD5-LGE` 라벨**이나 **코드 수준 자료는 K3에만** 있고
> **Stinger 시스템 바이너리는 여전히 `NOT_ACQUIRED`**다. → `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` **유지**.
> 순정 상태 비Root APK 성공 사례는 **Avante AD·i30 PD 2건(모두 HKMC 계열)** 이며 **Stinger는 0건**이다.
> `AUTO_RESUME=NOT_AUTHORIZED` — 다음 연구 자동 착수 금지, 사용자 리뷰 대기.

2026-12-07 연구 기록 대조 기준. 연구 규칙은 [AGENTS.md](../AGENTS.md), 목표·마일스톤과 우선순위는 [로드맵](../ROADMAP.md)을 따른다. 아래 요약과 17절은 최근 승인 및 시험 결과를 반영한다. 비공개 보고서는 작업 ID로만 참조하며 원자료와 실험 결과의 독립 재검증은 이번 갱신 범위 밖이다.

## Executive Summary

### 연구 범위 개정 (2026-12-06 사용자 지시)

본인 소유 국내 Stinger 순정 AVN의 자체 개발 앱 실행을 최우선으로 한다. 공식·비공식 공개 연구와 기존 Root 성공 사례, Android·Linux 취약점 영향 및 패치 상태, OEM 바이너리·시스템 이미지, 펌웨어 형식·서명·암호화 및 Bootloader·Recovery·QuickBoot를 정적으로 연구할 수 있다. 정당하게 확보한 복제본을 사용하며 기존 근거와 신규 증거를 구분한다. Root 획득은 필요성에 따라 검토한다.

PC 정적 분석, 격리 환경 실험, 벤치 시험, 실차 시험은 별도 범위로 관리한다. 실제 접근 통제·플랫폼 보안 제한 우회 및 권한 상승 실행은 허용되지 않는다. 실차 ADB·Root·APK 설치는 `NO_GO`이며 실차 펌웨어 수정·설치는 복구 가능성 검증 전 금지한다. 순정 SD 보호, MICOM·ECU·차량 안전 기능 변경 금지, 임의 CAN 송신 금지와 제3자 무단 접근 금지를 유지한다. 제조사 서버 접근·외부 연락·비용 발생은 별도 승인이 필요하다. 제조사 공식 지원 여부, 기술적 가능성, 법적 허용 여부와 실차 안전성은 각각 별도로 평가한다.

신규 직접 증거를 우선하며 APK 반복 빌드와 기존 TCC893x 전용 QEMU 연구는 보류한다. 사용자가 별도로 승인한 범용 Android 격리 시험은 2026-12-07에 진행했다. 기존 절의 이전 승인 대기·연구 보류 표현은 해당 시점의 기록이며 현재 범위는 최신 사용자 지시 및 [프로젝트 지침](../AGENTS.md)을 따른다.

**최근 시험 (2026-12-12, B-MIN-2):** K3 OEM SYST를 Generic API17 kernel/ramdisk와 혼합한 환경에서 **zygote가 실제로 기동·실행됨**을 확인했다. `init.svc.zygote=running`, `ps`에 `zygote` 생존(pid 721, RSS 4,472 KiB), `/dev/socket/zygote` 생성 확인. **B-MIN-1의 "zygote 미기동" 판정은 관측 공백에 근거한 오판이었다** — `service zygote`에 `console` 플래그가 없어 stdout이 `/dev/null`로 가고, `loglevel 3`이 시작 메시지를 억제하며, emulator `-logcat`도 `/system/bin/qemud` 부재로 불능이었다. **37 JAR 주장도 철회**한다(OEM 실제 선언은 **13개**, OEM `service zygote` 행은 Generic과 **바이트 동일**). Framework는 여전히 `NOT_DEMONSTRATED`이며, **최초 실패 지점은 `surfaceflinger` 초기화(SIGSEGV 120회)**다 — `onrestart restart zygote`가 발동해 zygote가 강제 재시작되지만 **zygote 자체는 SIGSEGV로 죽지 않았다**. `system_server`·PMS 미도달은 zygote 실패가 아닌 **연쇄 효과**다. 상세는 §17 `B-MIN-2` 절 참조.

**이전 시험:** 공식 API 17 ARM 이미지와 기존 보유본의 주요 파일 7개가 일치했다. stock QEMU 후속 단일 시험에서 Android init/PID 1, 세 ext4 파일시스템 마운트와 셸 출력을 관측했다. EXP-24 대화형 읽기 전용 진단에서 기존 `console`(mksh) 셸로 vda=system(ro)/vdb=cache/vdc=data 백엔드 매핑을 sector·용량·마운트로 직접 확정했으나, `system_server`·`surfaceflinger`·`/dev/log` 미기동으로 Android 프레임워크는 부분 상태다. EXP-25는 이를 재분석하고 하네스 위생 결함(watchdog 좀비 판정·정리 순서)을 수정·독립 검증(양 호스트 16/16)한 뒤 단일 읽기 전용 진단을 수행했다. 정적 분석으로 `/dev/log` 부재는 실패 원인이 아니라 관측 장애이며 liblog는 logd 이전 `/dev/log/*` 문자장치를 사용함을 확인했고, BOOTCLASSPATH/odex는 완비되어 있었으며 `libdvm`이 `/data/dalvik-cache`를 요구함을 확인했다. EXP-26은 하네스 v3(전문 게이팅·Host 시계 기준 시계열, 양 호스트 20/20)로 T+0/10/30/60/120초 단일 진단을 수행해, `post-fs-data` 실제 수행·`/data`=`system:system 0771`·`/data/dalvik-cache` 존재 확인, zygote(app_process)가 4스레드·VmLib 28 MB에서 정체하며 125초 48회 재시작됨을 시계열로 직접 입증했다. `system_init.startsurfaceflinger=0`인데 `init.svc.surfaceflinger=restarting`이고 커널 부팅 로그에 fb/graphics/DRM/goldfish 디스플레이 초기화가 전무해, 최초 실패 지점을 **SurfaceFlinger(graphics/gralloc/EGL) 초기화**로 특정했다(causal chain은 가설). 셸 유틸은 Toybox가 아니라 Toolbox임을 정정했다. Native 서비스의 정상 초기화는 여전히 미검증이며, 동일 구성 반복 진단은 중단한다. **EXP-27(신규 Guest 0회, 정적 전용)**은 EXP-26 결론을 재검증해 일부를 정정하고(`48회 재시작`→직접 확인 5건+미확인 43건, `4스레드 정체` 철회 — zygote는 fork 기반이라 스레드 수가 늘지 않음, `startsurfaceflinger=0`은 오류값이 아니라 init 기동 지시), 그래픽 의존 사슬을 정적으로 확정했다: `surfaceflinger → libsurfaceflinger → libEGL → egl.cfg(0 0 emulation) → libEGL_emulation → libOpenglSystemCommon → /dev/goldfish_pipe`. 이미지에는 `gralloc.default.so`(fb 기반)가 있으나 **소프트웨어 EGL(`libEGL_android.so`)이 없고**, `hwcomposer.*` HAL도 없으며, kernel-ranchu는 `CONFIG_FB_GOLDFISH=y`·`CONFIG_GOLDFISH_PIPE=y`이나 **`CONFIG_DRM` 미설정**·`CONFIG_GOLDFISH_SYNC` 미설정이고, stock QEMU 11.1.3에는 **goldfish 머신·goldfish fb/pipe 장치가 존재하지 않는다**(`virt`는 `ramfb`/`bochs-display`/`virtio-gpu`만이며, `virt.c`에 `simple-framebuffer` 문자열이 없고 `ramfb.c`에 FDT 통합이 없어 **QEMU 옵션만으로 fb를 얻을 수 없다**). 따라서 **Kernel도 QEMU도 변경하지 않는 해결 경로는 현 보유 자료로 존재하지 않는다**(정적 판정). 남은 실질 경로는 **(a) QEMU 재빌드로 goldfish fb/pipe 장치 추가(Kernel 무변경, `CONFIG_FB_GOLDFISH`/`CONFIG_GOLDFISH_PIPE` 이미 `=y`)** 또는 (b) `CONFIG_DRM` Kernel 재빌드(Android 4.2.2에 DRM gralloc/HWC가 없어 비권장)이며 **(a)를 제안**한다. Binder 13개도 귀속을 확정했다(`sensorservice`=Native, `entropy`·`display`·`power`·`scheduling_policy`·`telephony.registry`·`usagestats`·`batteryinfo`=SystemServer Java, 5개=mediaserver/drmserver). **EXP-28(신규 Guest 0회, 정적 전용)**은 "기존 오픈소스 재활용 최소 비용 경로"를 조사해 **EXP-27의 두 판정을 정정**하고, **세 조각(커널·QEMU·guest 스택)이 이미 로컬에 존재**함을 확인했다. 정정: ① **소프트웨어 EGL은 실재**한다 — `/lib/egl/libGLES_android.so`(83 KB)가 `eglInitialize`·`eglCreateWindowSurface`·`eglMakeCurrent`·`eglSwapBuffers` 등 **EGL API 전체를 export**하고 `libpixelflinger`에 링크한다. EXP-27의 "`libEGL_android.so` 부재 → SW EGL 없음"은 **파일명 오류**였다. ② `libEGL.so` 로더 템플릿은 **`lib%s_%s.so` 단일**이며 `(kind, tag)` 2필드이므로 `tag=android`는 `libGLES_android.so`로 해석된다. 또한 `hwcomposer` 부재도 과대평가였다 — `libsurfaceflinger`는 `!mHwc` 분기에서 `framebuffer_open()`으로 후퇴하며(`ERROR: failed to open framebuffer, aborting`), 필요한 것은 **fb 노드 하나**다. 결정적 발견: 커널 `kernel-qemu`(Linux 3.4.67)에 **`goldfish_fb`·`goldfish_pipe` 내장**, `tools/android-legacy-25.2.5/tools/qemu/linux-x86_64/qemu-system-armel`(QEMU 2.2.0)에 **`generic,goldfish-fb` + goldfish pipe + `OpenglEsPipe`/`renderControl`/GLES encoder 세트**가 내장되어 Host 그래픽 처리까지 완비되어 있다(`gles_swiftshader/`·`gles_mesa/` renderer도 보유). 즉 **Kernel도 QEMU도 새로 빌드하지 않는 경로가 존재**한다(수정 0줄). 단 **세대 불일치**가 확인됐다 — guest(2018-07-04 빌드)는 `ANDROID_EMU_gles_max_version_*`·`goldfish_dma_*`를 쓰지만 host(2016-12-13)에는 없고, 서비스명 `opengles`만 일치한다(영향은 UNKNOWN, 리스크로 명시). 현대 emulator 37.4.2.0은 **ARM 미지원**(`CPU Architecture 'arm' is not supported by the QEMU2 emulator`)이라 legacy 25.2.5가 유일 경로이며, 2026-11-30 부팅 실패는 **SDK 디렉터리 이중 중첩**(`<abi>/<abi>/`)이 원인이었고 **그래픽 계층은 한 번도 검증되지 않았다**. QEMU 재빌드 최소 범위는 이 저장소의 TCC893x 실적(**3파일/155줄**)을 실측 기준선으로 산정했고, goldfish A·B·C는 "머신 프로파일 세트" 단위 이식이라 그 수 배~수십 배로 추정된다(미측정). 권장 = **대안 1(legacy 25.2.5 재활용) 2단계** — ① 설정 교정 후 **단일 부팅 관측**(fb/pipe/SF 4항목), ② 결과 분기. **장치 노드 생성이 Framework 정상화를 의미하지 않음**을 명시하며, 신규 Guest 실행·정정 커널·`egl.cfg` 변경은 모두 별도 승인 대상이다. 상세는 EXP-28 보고서를 따른다. 이는 범용 격리 환경의 결과로 국내 AVN에서의 설치·실행 가능성을 증명하지 않는다. 상세는 17절을 따른다.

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

**K3 OEM PackageManagerService 비교 (2026-12-11)** — `COMPLETED_WITH_LIMITATIONS`. 연구 질문: LGE Gen5 OEM `PackageManagerService`가 일반 Android API17 대비 APK 설치 정책을 변경했는가. 기존 Phase D 자산과 Generic API17 기준선(`EXP-20261206-11`)을 재사용했고 **신규 작업 ID 0건, 신규 도구 0건, 다운로드 0건, Guest 0회**.

**B-MIN-4 정적 호환성 분석 (2026-12-12)** — `COMPLETED_WITH_LIMITATIONS`. 연구 질문: K3 OEM userspace와 Generic ARM kernel 사이의 SurfaceFlinger·Media 장애 원인을 **정적으로** 좁힐 수 있는가. 기존 B-MIN-2·B-MIN-3 산출물과 K3 `SYST_stock.img`를 **읽기 전용**(`debugfs`, mode 0400)으로만 사용했고 **신규 Guest 0회**, 신규 도구 0건, 다운로드 0건, 비용 0원이다.

**B-MIN-3의 두 가설이 소거됐다.** ① OEM `libEGL.so`는 `/system/lib/egl/lib%s_%s.so`와 `/vendor/lib/egl/lib%s_%s.so`를 **모두 지원**하므로, `egl.cfg`의 `mali` 항목과 `/vendor/lib/egl/libGLES_mali.so` 조합은 **정상 구조**이지 경로 불일치가 아니다(`MALI_PATH_MISMATCH_AS_ERROR=REFUTED`). ② `hwcomposer`는 **부재가 아니다** — `/vendor/lib/hw/hwcomposer.tcc893x.so`가 존재한다(`HWC_MODULE_PRESENCE=PRESENT_VENDOR_TCC893X`). B-MIN-3는 `/system/lib/hw`만 조회한 범위 누락이었다.

**실제 HAL 선택이 정정됐다.** `libhardware.so`는 `/vendor/lib/hw` → `/system/lib/hw` 순으로 **variant(`%s.%s.so`)를 default(`%s.default.so`)보다 먼저** 시도한다. `ro.board.platform=tcc893x`가 설정돼 있으므로 gralloc·hwcomposer 모두 **`tcc893x` variant가 선택**된다. `gralloc.default.so`는 **fallback 후보**일 뿐 실제 사용 대상이 아니다.

**병목이 커널 계층으로 좁혀졌다.** HAL 파일은 모두 존재하지만 `gralloc.tcc893x.so`는 **`libUMP`를 필수 의존**하고, `hwcomposer.tcc893x.so`는 **`/dev/tmem`·`/dev/overlay`·`/dev/overlay1`·`/dev/scaler`·`/dev/viqe`** 를 요구한다. Generic kernel은 **`goldfish_*` 13종 + `smc91x`만** 등록했고 `ueventd.rc`(80행)에 `ump`/`mali`/`tmem` 규칙은 **0건**이다(`UMP_KERNEL_INTERFACE_ABSENT=CONFIRMED`). 반면 `goldfish_fb`는 커널 등록·노드(`/dev/graphics/fb0`)·권한(`0660 root:graphics`)·**읽기(320×960, stride 640, bpp 16)까지 정상**이므로, 문제는 fb0가 아니라 **그 위 HAL 계층**이다.

**Media는 OEM 전용 모듈을 강제 의존한다.** `mediaserver`(5,316 B, thin binary)의 `DT_NEEDED`에 **`librearcameraservice.so`(66,700 B, OEM 전용)** 가 직접 포함된다. 모든 `DT_NEEDED`가 파일로 존재하므로 **라이브러리 누락 실패는 아니다**(`MEDIA_DEPS_RESOLVABLE=CONFIRMED`). 다만 그 HAL(`camera.tcc893x`·`rearcamera.tcc893x`)은 `/dev/video0`·`/dev/vpu_*`·`/dev/tcc_cm3_ctrl` 등 TCC 전용 노드를 요구하며 전부 부재다. `libgui.so`→`libEGL.so` 공유는 확인되지만 **공유만으로 공통 원인을 확정하지 않는다**(`COMMON_NATIVE_CRASH_CAUSE=UNVERIFIED` 유지).

**Zygote 인과는 한 단계 후퇴시켰다.** `service surfaceflinger` 블록의 `onrestart restart zygote` 선언과 zygote SIGKILL 120/120의 **부합**은 확정이지만, `service zygote` 블록의 `onrestart restart media`·`onrestart restart netd`는 실행 흔적이 없다(`netd` 1회 기동·종료 0회). 따라서 선언된 `onrestart` 명령이 실제 실행됐다고 단정하지 않는다(`ZYGOTE_ONRESTART_EXECUTION=NOT_ESTABLISHED`).

**`debuggerd`는 기동했으나 개입 흔적이 없다.** `service debuggerd`(init.rc 429–430행)는 `class main`만 선언하고 **`socket debuggerd`가 없다**. 콘솔 `starting 'debuggerd'`는 1회이나 tombstone·backtrace 문자열은 **0건**이며, 소켓 미생성인지 관측 경로 밖인지 **정적으로 구분 불가**다(`DEBUGGERD_PATH=UNVERIFIED`).

**가설 판정**: G1(gralloc→`/dev/ump`)·G2(hwcomposer→`/dev/tmem`)·G4(media 카메라 HAL)·G5(media 오디오 HAL) = **`PLAUSIBLE`**, G3(EGL mali)는 impl 0 = `android`이므로 **`WEAK`**, G6(공통 원인)·G7(servicemanager 순서)·G8(debuggerd) = **`UNVERIFIED`**. `SURFACEFLINGER_CRASH_CAUSE`·`MEDIA_CRASH_CAUSE`는 **`UNVERIFIED`** 유지.

**다음 최소 후보(모두 `NOT_APPROVED`)**: `T-D`(init.rc 사본에 `socket debuggerd` 1행 추가 + Guest 1회, 90초·512 MB, G1/G2/G4/G5 동시 판별), `T-3`(hwcomposer variant 제거 — G2 분리), `T-2`(SF 정지 상태 media 단독 재현 — G4/G5 분리), 정적 잔여 `libpmap.so`·`libsync.so` 심층(Guest 0회, `RECOMMENDED`). **권장 순서: 정적 잔여 → `T-D`.**

동결 자산(`SYST_stock.img` `a3af1865…`, `userdata.img` `18d49ca8…`, inode 213275, mtime 2018-07-04)은 **불변**이며, OEM 바이너리는 **실행·적재 없이 정적 판독만** 했다. **실차 `NO_GO` 유지**, `B_L2_REACHABILITY=LOW` 유지. 상세는 Git 제외 `handoff/B-MIN-4-RESULT.md`(D1–D7 정정 목록 포함).

**→ 후속 정정 (B-MIN-4 §6-f.9)**: 이 절의 이전 `surfaceflinger` 실패 원인 서술 중 "그래픽 백엔드 부재"와
"`hwcomposer` 부재"는 **HAL 조회 범위 누락**에 근거했다. 실제로는 HAL 파일이 존재하고 `tcc893x` variant가
선택되며, 병목은 **TCC 전용 커널 노드 부재**다. 과거 관측 기록은 보존한다.

**B-MIN-5 Native 장애 진단 준비 (2026-12-12)** — `COMPLETED_WITH_LIMITATIONS`. 연구 질문: 실제 Native 장애의 **fault address·PC·모듈·backtrace**를 확보하려면 어떤 **최소 진단 구성**이 필요한가. B-MIN-4 판정에 대한 승인(§1 필수 정정 4건)을 반영하고, **Guest 0회**, 신규 도구 0건, 비용 0원으로 정적 조사만 수행했다.

**정정 1 — `debuggerd`는 소켓을 스스로 만든다.** `debuggerd`(21,752 B)는 `socket_local_server`를 직접 import하고 `android:debuggerd` 문자열을 가진다 — **추상 네임스페이스 소켓**이며 `/dev/socket/` 파일 노드가 아니다. 콘솔 `Created socket` 131건에 `debuggerd`는 **없고 그것이 정상**이다. 따라서 **B-MIN-4의 `T-D`(init.rc에 `socket debuggerd` 1행 추가) 계획은 기각**한다(`INIT_SOCKET_DECL_REQUIRED=NO`).

**정정 2 — 크래시 핸들러는 `libc`가 아니라 `linker`다.** `Fatal signal %d (%s) at 0x%08x (code=%d), thread %d (%s)`는 `/system/bin/linker`에만 있고 `libc.so`·`libdl.so`·`libcorkscrew.so`에는 0건이다. `libc.so`의 `android:debuggerd`도 0건이다(`CRASH_HANDLER_OWNER=LINKER`, `CRASH_HANDLER_IN_LIBC=REFUTED`, `FAULT_ADDR_KNOWN_TO_HANDLER=CONFIRMED`). **linker는 fault address와 `si_code`를 이미 알고 있었다.**

**정정 3 — `/data/tombstones`는 생성됐고 비어 있다.** B-MIN-2 Guest가 쓴 `run1/workspace.ext4:/home/userdata-qemu.img`를 읽기 전용 판독했다. 원본 `userdata.img`에 없던 `/data/tombstones`(`0700`, `1000:1000`)가 사용 후 이미지에 존재한다. `init.rc`·`ueventd.rc`·`init.goldfish.rc`에 `tombstones` 문자열은 0건이므로 **debuggerd가 직접 `mkdir`** 한 것이다(`DEBUGGERD_STARTED=CONFIRMED`, `DEBUGGERD_INITIALIZED=CONFIRMED`, `DEBUGGERD_HANDLED_ANY_CRASH=REFUTED`). **"tombstone이 관측 경로 밖"이라는 해석은 소거된다** — 없는 것이 아니라 **만들어지지 않았다**.

**정정 4 — 관측 공백의 원인은 로그 소비자 사망이다.** 콘솔 605행 `starting 'goldfish-logcat'` → **658행 exited** → **662행 첫 SIGSEGV**(`status=0000000b`). 수집기가 **크래시 5행 전에 rc=1로 종료**했고 출력은 `read: unexpected length. Expected 38, got 30`(`logcat` 자신의 문자열)이다. 서비스 정의는 `logcat -Q`다(`LOGCAT_SERVICE_EXITED=CONFIRMED`, `LOG_TRANSPORT_ALIVE_AT_CRASH=NO`, `LOGCAT_FAILURE_REASON=UNVERIFIED`).

**정정 5 — `320×960`은 `virtual_size`다.** 관측 스크립트가 읽은 sysfs는 `virtual_size`·`stride`·`bits_per_pixel`·`name` 4개다. 따라서 `xres_virtual`·`yres_virtual`이며 **가시 해상도 `xres`/`yres`는 미판독**이다. `/dev/fb0`은 없고 `/dev/graphics/fb0`만 있다(`FB_VISIBLE_GEOMETRY=NOT_OBSERVED`, `FB_ABI_COMPATIBILITY=UNVERIFIED`, **`FB_OVERALL_HEALTH=UNVERIFIED`** — "완전 정상" 표현 철회).

**정정 6 — 노드 부재를 드라이버 미구현으로 확정하지 않는다.** `UMP_KERNEL_INTERFACE_ABSENT`를 **`DEVICE_NODE_ABSENT_IN_OBSERVED_SCOPE`** 로 한정하고, `OEM_DRIVER_IMPLEMENTED`·`UMP_IOCTL_COMPATIBILITY`는 `UNVERIFIED`, 커널 호환성은 **`STRONG_CANDIDATE`** 로 표현한다.

**P1 — `libpmap.so`·`libsync.so`.** `libpmap`(5,160 B)은 `/proc/pmap`만 쓰고 SF/Media 직접 의존이 없어 **`NO_NEW_EVIDENCE`**(확대 중단). `libsync`(5,160 B)는 `sw_sync_*`·`sync_wait` 8개 FUNC를 export하고 **`/dev/sw_sync`** 를 요구한다. **`libgui.so`·`libui.so`가 `libsync.so`를 직접 `DT_NEEDED`** 로 가지므로 SF 경로에 상시 링크되나, Generic kernel의 `sw_sync` 심볼은 0건이고 실패 반환값 처리는 stripped로 미확인 → **G9 `PLAUSIBLE`** 신설, 원인 확정 아님.

**가설 갱신**: G1·G2·G4·G5 = `PLAUSIBLE` 유지, G3·G7 = `WEAK` 유지, G6 = **`WEAKENED`**, **G8 = `REFUTED_AS_SOCKET_GAP_ONLY`**(B-MIN-6에서 **소켓 공백 한정으로 축소** — "debuggerd는 정상"이라는 광범위 판정은 **철회**), **G9 = `PLAUSIBLE`**(신설), **G10 = `STRONG`**(로그 전송 단절, 신설).

**다음 최소 시험 B안(모두 `NOT_APPROVED`, Guest 1회)**: `T-D` 원안 대신 ramdisk **사본**의 `init.goldfish.rc`에서 `goldfish-logcat`의 `-Q` 제거 **1줄**. 조건은 Guest 1회·vCPU 1·**RAM 1024 MiB(512로 줄이지 않음)**·MemoryMax 2560 MiB·CPUQuota 200%·90초·디스크 상한 2 GiB(1초 간격 `du -sb` 샘플러로 피크 기록·초과 시 kill)·실행 전후 해시 검증·자동 재시도 금지. **성공 기준은 부팅이 아니라 `Fatal signal 11 (SIGSEGV) at 0x… (code=…)` 1건 이상 확보**다. 모든 가설을 1회로 판별한다고 보장하지 않는다.

> **후속 정정 (B-MIN-6, 2026-12-12)**: 위 **B안(`-Q` 제거)은 `REFUTED`** 됐다. B-MIN-2가 같은 run에서
> `adb shell logcat -d`(**`-Q` 없음**)를 실행해 **동일한** `Expected 38, got 30`을 받았고, `-Q` 제거는
> 출력 경로도 바꾸지 않는다(`-f` 부재). 디스크 상한 2 GiB도 **집행 수단이 검증되지 않았다**(`NONE_VALIDATED`).
> **B-MIN-9 최종 승인 §2(2026-12-13)**: 2 GiB **강제 상한을 운영상 중단 기준으로 전환**하는 방안이
> **채택 후보로 확정**됐다(`PENDING_USER_FINAL_APPROVAL`). 권장 조건 = 운영상 제한 2 GiB · **실제 할당
> 블록 기준** · 1초 주기 · 관측 최대 사용량 기록 · 도달 시 종료 · 호스트 최소 가용 50 GiB ·
> **신규 파일시스템·quota 구축 금지** · 기존 연구 자료 삭제 금지. **샘플링은 엄격한 상한을 보장하지
> 않는다**(관측 사이 급증 누락 가능) → 결과는 "관측된 최대 사용량"이며 피크 증명이 아니다.
> **243.5 MiB(사후 집계) / 실제 신규 할당량 / 실행 중 피크를 혼동하지 않는다.**
> B-MIN-6은 **Phase A에서 차단**(Guest **0회**)됐다. 아래 §B-MIN-6 항목 참조.

동결 자산(`SYST_stock.img` `a3af1865…` `0400`, `userdata.img` `18d49ca8…` inode 213275, `ramdisk.img`, `kernel-qemu`)은 **불변**이며, OEM 바이너리는 **실행·적재 없이 정적 판독만** 했다. 스크래치 `/tmp/bm5`는 제거했다. **실차 `NO_GO` 유지**, `B_L2_REACHABILITY=LOW` 유지. 상세는 Git 제외 `handoff/B-MIN-5-RESULT.md`.

**B-MIN-6 Native 장애 진단 시험 (2026-12-12)** — `BLOCKED_BY_PREFLIGHT`(표기 정정: `BLOCKED_AT_PHASE_A`가 아니라 **사전 검증 단계 차단**; A2는 통과, A1·A3만 실패). 승인 `APPROVED_WITH_REQUIRED_CORRECTIONS`에 따라 **사전 검증만** 수행했다. **Guest 0회**, ramdisk 사본 0건, 신규 도구 0건, 비용 0원.

**A1 `FAILED` — B안(`goldfish-logcat`의 `-Q` 제거)은 반증됐다.** B-MIN-2가 **같은 run**에서 `adb shell logcat -d`(**`-Q` 없음**)를 실행했고 `logs/obs/zygote-logcat.txt`가 **동일한** `Expected 38, got 30`을 남겼다. 서로 다른 argv·uid·출력 대상에서 **같은 수치**로 실패 → **`A1_Q_REMOVAL_FIXES_OBSERVED_FAILURE=REFUTED`**, `B_PLAN_AS_DESIGNED=WITHDRAWN_AFTER_PREFLIGHT`. 단 이는 **B-MIN-2 단일 run 안의 2지점** 관측이며 "2회 재현"이 아니다. `-Q`의 의미는 ramdisk 주석(`init.goldfish.rc` 88–93)에 **명시**되나(**에뮬레이터 확인 후 `ttyS1` 리다이렉트**), **`-Q` 동작 자체는 `UNVERIFIED`**(`A1_Q_BEHAVIOR=UNVERIFIED`, `A1_Q_DISASSEMBLY_CONFIRMED=NO`). `goldfish-logcat`에는 `-f`가 없어 **`-Q` 제거가 출력 경로를 바꾸지 않는다**(`A1_LOG_RECOVERY_PATH_AFTER_CHANGE=NONE_NEW`). 콘솔 290–293행 `logger: created 256K log` 4건은 **버퍼 등록**의 증거이며 **쓰기/읽기 성공의 증거가 아니다** — `LOGGER_DRIVER_REGISTERED_4_BUFFERS=CONFIRMED` / `LOGGER_BUFFER_WRITE_PATH=NOT_ESTABLISHED` / `LOGGER_BUFFER_READ_PATH=BROKEN`.

**A2 `PASSED`.** 기준은 B-MIN-2 `ramdisk.img` **`930b3ebfea529441…`**(184,917 B, `0444`, ino 1177301). B-MIN-1 `083839999806d2b0…`(184,266 B)은 **미사용**. `loglevel 7`·`BOOTCLASSPATH` 13항목·QEMU 35토큰 무변경, 동결 자산 전후 해시 **불변**. **`system.img`는 `SYST_stock.img`의 하드링크**(동일 inode `1007561`, `links=2`)임을 확인 → `-system` 경로는 동결 원본을 직접 읽는다.

**A3 `FAILED` — 2 GiB 상한 집행 수단 없음.** `du -sb`는 **apparent size**이고 실측 `run1` **6,444,058,747 B** vs 할당 **108,228,608 B**(**59.5배**). `workspace.ext4` sparse(6 GiB apparent / 101.6 MiB 할당, `st_blocks=207984`). 기존 `TMP_CAP_BYTES=134217728`은 **`work/tmp` 전용**이며 `ulimit -f`는 B-MIN-2에서 **`SIGXFSZ`로 Guest를 죽였다**. cgroup v2 `io`는 **대역폭** 제한이며 누적 바이트 상한이 아니다 → **`A3_CAP_ENFORCEMENT_MECHANISM=NONE_VALIDATED`**.

**승인 §1 정정 반영.** `DEBUGGERD_SOCKET_CREATED_AT_RUNTIME`·`CRASH_HANDLER_INVOKED_AT_CRASH`·`FAULT_ADDR_RECORDED_IN_B_MIN_2`·`TOMBSTONE_ABSENCE_CAUSE`·`TOMBSTONES_DIR_CREATOR`·`TOMBSTONE_WRITE_PERMISSION`·`DEBUGGERD_ALIVE_AT_CRASH`를 **모두 `UNVERIFIED`/`NOT_RECORDED`**로 기록했다. **G8은 `REFUTED_AS_SOCKET_GAP_ONLY`로 축소**하고 *"debuggerd는 정상"* 이라는 광범위 판정을 **철회**했다. `ps` 35행 `root 51 1 2060 1664 R /system/bin/debuggerd`는 **크래시들을 넘겨 생존**한 증거이나 **관측 시점(≈94초)이며 장애 시점이 아니다**.

**B-MIN-7 — `logcat` read 실패의 원인을 정적 확정 (2026-12-13, Guest 0회·비용 0원).** B-MIN-6의 `LOGCAT_FAILURE_REASON=UNVERIFIED`를 **해소**했다. 원인은 **레코드 헤더 크기 가정 불일치**다: OEM `logcat`은 **28 B**를 가정(`sub.w r3,r0,#0x1c` @ `0x1f7c`)하고 게스트 커널은 **20 B**(v1 `user_logger_entry_compat`)를 반환한다. 차이가 **8 = 38 − 30** 과 **정확히 일치**한다. `ret=58=20+38`, OEM 기대 `ret−28=30`, `len` 필드 `38`, `38−30 = 28−20 = 8`. ~~writer도 일관된다~~ — **B-MIN-8 정정**: `liblog.so`의 `adds r2,#0x1c`/`#0x14`는 `android_log_processLogBuffer` 내부의 **읽기 버퍼 파서**이며 기기 쓰기 포맷이 아니다(`WRITE_PATH=NOT_ESTABLISHED` 유지, 커널 `logger_aio_write`는 헤더를 스스로 생성). 양쪽 `logcat` 모두 ioctl **`0xAE01`·`0xAE02`·`0xAE04`만** 쓰고 **`0xAE05`(GET_VER)·`0xAE06`(SET_VER)는 부재**해 **버전 협상 경로가 없다** — OEM은 `len`(offset 0)만 읽고 `hdr_size`(offset 2)를 읽지 않아 **컴파일 상수 28로 하드코딩**되어 있다. 인쇄 주체는 **OEM `logcat`**(`9c62ebec…115c`, B-MIN-6 §9.3 해시 일치, `setupOutput` 문자열 OEM 전용). 구조체: v1 20 B / v2 24 B / v3(`lid`) **28 B**. **한계**: goldfish 3.4 `logger` 소스·바이너리 **미확보**(`20`은 산술+GEN 상수로 도출), Kia 트리 `logger.h`는 **v2(24 B)** 로 OEM userspace **28 B** 와 **불일치**(열람 스냅샷이 생산 커널과 다름), `read()=58`은 역산, `-Q` 분기 미해독. 상세는 Git 제외 `handoff/B-MIN-7-RESULT.md`.

**B-MIN-8 — 기존 Native 진단 경로 정적 평가 (2026-12-13, Guest 0회·비용 0원·실행·적재 0건).** 승인 §3·§4 범위에서 **기존 진단 수단의 활용 가능성만** 평가했다. **(1) 쓰기/읽기 비대칭**: Kia 트리 `logger_aio_write`는 `header.len`·`hdr_size`를 **커널이 생성**하고 iov는 payload로만 쓰므로 **로그 기록은 사용자 헤더 크기와 무관**하다. `get_user_hdr_len`은 `{20,24}`만 반환하고 `logger_set_version`은 1..2만 허용 → **커널이 28 B를 반환하는 경로가 없다.** 즉 `Fatal signal`은 **/dev/log에 정상 기록**되며 막힌 것은 **읽기뿐**이다. **독립 논거**: `got 30`은 `ret−28`로만 재현되고, `r_ver=2`(24)라면 `24+38−28=34≠30`이므로 **관측값 자체가 `r_ver=1`(20 B)을 지지**한다. **(2) B-MIN-7 writer 주장 오귀속 정정**: 그 `#0x1c`/`#0x14`는 `android_log_processLogBuffer` 내부의 **파서**다(위 정정). **(3) linker는 stderr를 쓰지 않는다**: OEM `linker`는 **static-pie·stripped·`DT_NEEDED=0**이며 자체 **ARM-mode `svc #0` 45개**(write=r7:4, writev=r7:146)를 쓰고, `/dev/tty`·`ttyS*`·`stdout`·`stderr`·`/dev/kmsg` 문자열이 **전무**하며 sink는 `/dev/log/{main,radio,events,tms,avn}`이다(`tms`·`avn`은 OEM 추가). 따라서 **`console` 플래그는 linker 경로에 무효**(`CONSOLE_FLAG_FOR_LINKER=INEFFECTIVE`)이며, B-MIN-7의 *"콘솔이 유일한 무비용 경로"* 표현을 **철회**한다. SF/media **자체** stderr 사용은 미검증(`CONSOLE_FLAG_FOR_SF=UNVERIFIED`). **(4) 후속 최소 후보 = ① Generic `logcat` 재사용(20 B 리더)**: GEN logcat의 `sub.w r3,r0,#0x14`는 커널 `r_ver=1`(20)과 **ABI 정합**이고, 필요한 liblog 심볼은 OEM `liblog.so`가 **전부 제공**(`android_log_printLogLine` @0x1ea0 포함)한다. **유일 차단점**은 `__isthreaded`·`__sF`·`__memcpy_chk` 등 **libc 심볼**이며 **OEM `libc.so` 미확보**로 미확인(`GEN_LOGCAT_DEPENDENCY_CLOSURE=UNVERIFIED`). **`TECHNICAL_IMPOSSIBILITY=NOT_ESTABLISHED` 유지** — 20 B 리더로 우회 가능하므로 '해결 불가'가 아니다. 상세는 Git 제외 `handoff/B-MIN-8-RESULT.md`. **이력**: `B-MIN-6-RESULT.md`·`B-MIN-7-RESULT.md` **원문이 직접 수정됐고**, `handoff/`는 Git 미추적·`archive/`에는 B-MIN-2만 있어 **`B_MIN_6_ORIGINAL=NOT_RECOVERABLE`** 이다(임의 복원 안 함). **이후 RESULT 원문은 수정하지 않고** 정정은 신규 결과·장기 문서에만 기록한다. `llvm-objdump`는 **기존 Xcode CLT 설치본 발견**(Apple LLVM 21.0.0, mtime 2026-05-22)이며 신규 설치가 아니다.

**다음 후보(모두 `NOT_APPROVED`, B-MIN-8 §6 갱신 — 후보 ①은 아래 B-MIN-9에서 재정의됨)**: ① **기존 Generic `logcat`(20 B 리더) 재사용** — 읽기 ABI가 커널 `r_ver=1`과 정합하므로 read 경로를 우회해 `Fatal signal`을 회수할 수 있는 **유일한 정적 근거를 가진 경로**(선행 조건: OEM `libc.so` 심볼 폐포 확인), ② **2 GiB 상한 집행 수단** 확정(사용자 결정 필요 — 별도 파일시스템은 환경 변경), ③ `console` 플래그 — **linker 증거에는 무효**(B-MIN-8), SF/media 자체 stderr만 미검증. `-Q` 역어셈블은 **종료**. *B-MIN-7의 "콘솔이 유일한 무비용 경로" 표현은 **철회**됐다.*

**B-MIN-9 — OEM `libc.so` 심볼 폐포 및 정적 호환성 평가 (2026-12-13, Guest 0회·비용 0원·실행·적재·수정 0건).** 승인 §2·§3 범위에서 **정적 호환성만** 평가했다. **(1) "OEM `libc.so` 미확보"는 부정확했다**: `SYST_stock.img:/lib/libc.so`는 **297,564 B, inode 2589**로 **동결 이미지에 계속 존재**했다. B-MIN-5는 이 파일에서 `strings`만 보고 **심볼 테이블을 조사하지 않았다** — 미확보였던 것은 *파일*이 아니라 *추출·심볼 판독*이다. **(2) 심볼 폐포 해소**: OEM `libc.so` export **1,238**, `libstdc++.so` 28, `libdl.so` 9를 대조하면 B-MIN-8 잔여 6종(`__isthreaded`·`__memcpy_chk`·`fclose`·`fileno`·`fopen`·`strchr`)이 **전부 PRESENT**이고, 필요 심볼(GEN `logcat` 단독 68 / GEN `liblog` 동반 77)에 대해 **미해소 0**이다 → `GEN_LOGCAT_DEPENDENCY_CLOSURE=RESOLVED`, **`LIBC_DEPENDENCY_IS_SOLE_BLOCKER=REFUTED`**. **(3) 실제 차단점은 parse-layer ABI(신규)**: `android_log_processLogBuffer` payload 기준이 GEN `#0x14`(20 B) / OEM `#0x1c`(28 B)로 다르므로, GEN `logcat`이 `DT_NEEDED liblog.so`로 **OEM `liblog.so`(28 B 파서)** 를 해석하면 **20 B로 읽고 28 B로 파싱 = 8 B 어긋남**이다. 후보 ①은 **`GEN liblog.so` 동반 배치**를 전제로 재정의해야 하며, **심볼 존재는 런타임 호환을 의미하지 않는다**(`GEN_LOGCAT_SYMBOL_COMPATIBILITY=YES` / `GEN_LOGCAT_RUNTIME_COMPATIBILITY=UNVERIFIED` / `PARSE_LAYER_ABI_PAIRING=BLOCKING`). **(4) 링커 fd 2 경로(문자열이 아니라 숫자)**: OEM `linker`에 `movs r0,#0x2`+`write` **5사이트**가 있고 `CANNOT LINK EXECUTABLE\n`, `ERROR: {malloc,free,realloc,calloc} called from the dynamic linker!\n`을 쓴다 → `LINKER_STDERR_PATH=PARTIAL`(B-MIN-8 `ABSENT` 정정). 단 `Fatal signal … at 0x%08x (code=%d)` @`0xc68d`의 **출력 fd는 미특정**(`FATAL_SIGNAL_SINK=UNSPECIFIED`). **필수 정정**: Kia `logger.c`(`e1215e8f…`)를 **실행 커널로 일반화하지 않는다** — 실행 커널은 generic `kernel-qemu`(`c0fb84b0…`, 2,407,928 B, 2018-07-04)이다(`LOGGER_SOURCE_TO_EXECUTING_KERNEL_MAPPING=NOT_ESTABLISHED`). `WRITE_PATH=NOT_ESTABLISHED`·`FAULT_ADDR_RECORDED_IN_B_MIN_2=UNVERIFIED` **유지**, `{20,24}` 비교는 **동일 관측에 대한 경쟁 가설**(`HEADER_HYPOTHESIS_STATUS=COMPETING_NOT_INDEPENDENT`), `console` **보류**, `B_MIN_6_ORIGINAL=NOT_RECOVERABLE` **유지**, 기존 RESULT 원문 **추가 수정 0건**. 동결 `SYST_stock.img` 전후 `a3af1865…f4c0c8` **불변**. 상세는 Git 제외 `handoff/B-MIN-9-RESULT.md`.

**B-MIN-9 리뷰 판정 — `APPROVED` 최종 종료 (2026-12-13).** B-MIN-9는 **`COMPLETED_WITH_LIMITATIONS`** 로 종료됐다. 위 §17 결과에 다음 5항의 명확화가 적용됐다. **(1)** `GEN_LOGCAT_DEPENDENCY_CLOSURE=RESOLVED_STATIC_SYMBOL_SCOPE_ONLY` — **정적 심볼 검사 범위로 한정**하며 전체 런타임 호환성은 **`GEN_LOGCAT_RUNTIME_COMPATIBILITY=UNVERIFIED` 유지**. **(2)** `PARSE_LAYER_ABI_PAIRING=BLOCKING_STATIC_SELECTION_ONLY` — **정적 근거에 따른 후보 선정 차단 조건**이며 **실제 실행 장애 관측을 의미하지 않는다**. **(3)** `LINKER_STDERR_PATH=PARTIAL`의 확인 범위는 **`CANNOT LINK EXECUTABLE`·alloc 오류 2종 문자열에 한정**된다. **(4)** **실제 crash handler의 stderr 출력은 근거 부족으로 `CRASH_HANDLER_STDERR_OUTPUT=UNVERIFIED` 유지**. **(5)** **`TECHNICAL_IMPOSSIBILITY=NOT_ESTABLISHED` 유지**. **정적 심볼 의존성 해결과 런타임 호환성은 구분**한다. 이와 함께 **추가 정적 분석(B-MIN-3~9 반복)은 종료**됐고 신규 연구 ID·호환 계층·Kernel·HAL·QEMU 구현은 **시작하지 않았다**. 장문·압축본 모두 보존하며 **최종** 압축본 SHA-256 `da285f50…e83435`(100행/9,038 B)·장문본 `679d979b…ba6bcc5`(172행/9,554 B)·`NEXT.md` `f230da26…4e9ba61`(369행, 시점 스냅샷)을 **별도 검증 기록 `handoff/B-MIN-9-SHA256.txt`** 에 남겼다. 기존 RESULT 원문은 **추가 수정 0건**이다.

**다음 후보(모두 `NOT_APPROVED`, B-MIN-9 §8 갱신)**: ①' **GEN `logcat` + GEN `liblog` 동반 배치**(20/20 정합) — `RECOMMENDED`, 심볼 폐포 0 미해소. ② `console`(SF/media 자체 stderr) — **보류**. ③ 현행 유지(증거 0). ④ Kernel/QEMU/HAL/호환계층 신규 — **자동 등록 안 함**. **사용자 최종 승인 대기 2건**: **(a)** **디스크 운영 제한 전환** — 2 GiB **강제 상한을 운영상 중단 기준으로 전환**하는 방안이 **채택 후보로 확정**(`PENDING_USER_FINAL_APPROVAL`, 권장 조건 8항: 운영상 2 GiB · **실제 할당 블록 기준** · 1초 주기 · **관측 최대 사용량 기록** · 도달 시 종료 · 호스트 최소 가용 50 GiB · **신규 FS·quota 구축 금지** · 기존 자료 삭제 금지). **샘플링은 엄격한 상한을 보장하지 않는다** → 결과는 "관측된 최대 사용량"이며 피크 증명이 아니고, **`243.5 MiB`(사후 집계)·실제 신규 할당량·실행 중 피크를 혼동하지 않는다**. **(b)** ①' 실행 승인(**Guest 최대 1회 / 최대 90초 / vCPU 1 / RAM 1024 MiB / MemoryMax 2560 MiB / CPUQuota 200% / 네트워크 격리 / OEM System 읽기 전용 / 독립 userdata·cache / 자동 재시도 금지 / 비용 0원**). **(a)가 (b)의 선행 조건**이다. **이 승인은 신규 Guest 실행 승인이 아니며 실차 `NO_GO` 유지.**

**B-MIN-10 — 제한적 Native 장애 진단 시험 (2026-12-13, Guest 1회·비용 0원·`COMPLETED_WITH_LIMITATIONS`).** 위 (a)(b)가 **승인**되어 후보 ①′(GEN `logcat` + GEN `liblog` 동반 배치)을 **Guest 1회** 실행했다. 진단 구성 요소는 기존 API17 `system.img`에서 `debugfs dump`로 추출(`logcat` 13,680 B `421a56c0…`, `liblog.so` 13,484 B `72c3b253…`)했고 **다운로드·도구 설치·OEM 수정 0건**이다. **결과: S1~S4 전부 `NOT_ATTEMPTED`.** 실행 변수 **`EXTRA_QEMU_ARGS=-cpu cortex-a8`이 누락**되어(최종 argv에 `-qemu` 절 없음) 커널 **압축 해제 루프가 재현**됐고(`"Uncompressing Linux"` **967회**, B-MIN-2는 1회) 하네스가 **`EARLY_STOP_REPEATS n=927`**로 약 **3초** 만에 조기 종료했다(`CAP_GUEST=90` 미도달). **→ 기준선 재현 실패이며 원인은 하네스 결함이 아니라 실행 변수 누락**이고, `EARLY_STOP_REPEATS`는 정상 작동(EXP-30 알려진 병리의 재현)이다. **`-cpu cortex-a8`의 유무가 두 회차의 유일한 관련 차이**이나 **인과는 미확정**(단일 변수 시험 미실시). **자원·보존**: 관측 디스크 최대 **18,165,760 B(≈17.3 MiB, 3샘플, 피크 증명 아님)** · `INPUT_HASHES_MATCH` · 잔류 프로세스 **0** · FUSE 마운트 **0** · 동결 `SYST_stock.img` 전후 SHA **동일**(`a3af1865…`) · **commit/push 0건**. **판정 유지**: `GEN_LOGCAT_RUNTIME_COMPATIBILITY=UNVERIFIED` · `CALLSITE_REACHABILITY=NOT_ESTABLISHED` · `FATAL_SIGNAL_SINK=UNSPECIFIED` · `CRASH_HANDLER_STDERR_OUTPUT=UNVERIFIED`, `VEHICLE_APP_INSTALLATION=NO_GO`/`REAL_VEHICLE=NO_GO`. **S2/S3 미달성은 Android Framework 정상 부팅이나 국내 스팅어 적용 가능성을 의미하지 않는다.** **후속 결정 대기(둘 다 `PENDING_USER_APPROVAL`)**: **ⓐ** `EXTRA_QEMU_ARGS=-cpu cortex-a8` 복원 후 S1~S4 재시도(Guest 최대 1회 추가 승인 필요) / **ⓑ** Hybrid 연구 보류, `GEN_LOGCAT_RUNTIME_COMPATIBILITY=UNVERIFIED` 동결. **추가 시험·신규 연구 ID 자동 생성 0건.** 상세는 Git 제외 `handoff/B-MIN-10-RESULT.md`(99행).

**B-MIN-10 필수 정정 (B-MIN-11 §1, 2026-12-14).** 위 B-MIN-10 문단의 **「실행 전 확인 8항목 전부 통과」·「하네스 결함 0건」은 철회**한다. 판정: `BASELINE_REPRODUCTION=FAILED` · `CPU_ARGUMENT_OMISSION=CONFIRMED` · `OTHER_RELEVANT_DIFFERENCES=NOT_ESTABLISHED` · `CPU_OMISSION_CRASH_CAUSALITY=UNVERIFIED` · `DIAGNOSTIC_CANDIDATE_TEST=NOT_ATTEMPTED` · `BASELINE_ARGUMENT_PREFLIGHT=FAILED` · `PREFLIGHT_GAP_CONFIRMED` · `HARNESS_VALIDATION=PARTIALLY_VALIDATED`. **MOCK에서 검증된 범위**(6항목)와 **실제 실행에서 드러난 검증 절차의 결손**(인자 대조·이미지 세트 대조 게이트 부재)을 **구분**한다. **`"Uncompressing Linux"` 967회 반복은 Kernel 재진입이 아니라 decompressor 경로 순환**이며 `start_kernel` 재진입 증거는 없다. **17.3 MiB는 약 3초 시험 중 관측 최대값**으로, 전체 90초 시험의 디스크 사용량도 실제 피크도 **아니다**(일반화 금지). **S1~S4 = `NOT_ATTEMPTED` 유지.**

**B-MIN-11 — 제한적 기준선 복원 재시험 (2026-12-14, Guest 1회·비용 0원·`COMPLETED_WITH_LIMITATIONS`).** B-MIN-10 §9 결정 ⓐ에 따라 **기준선 재현 여부와 승인된 진단 시험의 수행 가능성**만 평가했고 **신규 방향 확대·추가 정적 분석 0건**이다. 실행 전 검증은 **기존 기록과 MOCK만** 사용했고 **기준선 확인용 Guest는 실행하지 않았다**. **결과: S1~S4 전부 `NOT_ATTEMPTED`, `BASELINE_REPRODUCED=NO`.** **CPU 인자 누락은 재발하지 않았다** — `-cpu cortex-a8` 전달을 `BASELINE_PREFLIGHT=OK`·`BASELINE_ARGV_CHECK=YES`·`qemu_tail`로 확인했고 MOCK 3/3(정상·공백·`cortex a8` 오타)과 **`REAL_GUEST` 거부 자기시험(`exit 40`)** 이 통과했다. 그러나 **B-MIN-10에서 확인된 "게이트 부재" 결손이 다른 축에서 재발**했다: `IMG_DIR` 미설정으로 **AOSP API17 기본 이미지가 대체 실행**되어 `system.img`(`dad810f0…`≠`a3af1865…`)·`ramdisk.img`(`08383999…`≠`930b3ebf…`)·`systemPartition`(`550m`≠`650m`)·`target_product`(`sdk`≠`koecn`)가 기준선과 **불일치**했다(`BASELINE_MISMATCH_CLASS=IMAGE_SET`). 준비한 패치 6개 중 **4개만 splice**되어 **이미지 세트 게이트는 설계만 하고 실행 하네스에 없었다** — 이 사실을 숨기지 않는다. **진단 시험은 미성립**했다: 구성 요소 push 실패로 `./gen-logcat: not found`가 됐는데 하네스는 `S1_COMPONENT_EXECUTED=YES`로 **오기록**했고 **`NO_STAGING_FAILED`로 정정**한다(41 B = 셸의 "not found"; `G5_staged`·`G6_guest_sha_lines`·`push` 반환값 가려짐이 **같은 계열 결손 D2~D5**). 부수 확정: 이 이미지 게스트 toolbox에 **`timeout`·`pidof`·`sha256sum`이 없다**. **장애 귀속은 승인 §5대로 분리**했다 — 관측자 `logcat`에 debuggerd **완전 덤프(7프레임 backtrace)** 가 포착됐으나 프로세스는 **`getprop`(pid 411) SIGPIPE**로 **대상 서비스(SF/media)가 아니며**, 장애 주소는 **`--------`(미기록)**, 실행 PC는 `00016d6c libc.so (write+12)`, 모듈은 `/system/lib/libc.so`다. → **`DEBUGGERD_LOG_CHANNEL=OBSERVED_WORKING`(generic sdk 이미지 한정)** 이나 `FATAL_SIGNAL_SINK=UNSPECIFIED`·`CRASH_HANDLER_STDERR_OUTPUT=UNVERIFIED`는 **유지**한다(로그 채널 동작 ≠ stderr 출력 경로). **자원·보존**: Guest **1회**(자동 재시도 0)·**약 91초**·`TIME_CAP_REACHED_BY_TIMEOUT`(`rc=124`) · 관측 디스크 최대 **31,490,048 B(≈30.0 MiB, 90샘플, 2 GiB의 1.47%, 피크 증명 아님)** · `INPUT_HASHES_MATCH` · 동결 자산 before≡after **`IDENTICAL`** · 잔류 프로세스 **0** · `fuse2fs` **0** · **commit/push 0건**. **판정 유지**: `GEN_LOGCAT_RUNTIME_COMPATIBILITY=UNVERIFIED` · `CALLSITE_REACHABILITY=NOT_ESTABLISHED` · `VEHICLE_APP_INSTALLATION=NO_GO`/`REAL_VEHICLE=NO_GO`. **run1이 `system_server`·`pm` 54개·`screencap`(320x480)까지 도달한 것은 "다른 이미지"의 결과**이며 OEM 기준선의 SF SIGSEGV를 **회피**한 것이지 해결한 것이 아니다(`B_sys_boot_completed`는 **공백**). **승인 §9에 따라 Hybrid 연구 보류를 우선 권고**한다. **신규 연구 ID 생성 0건 · 추가 시험·추가 Guest 0건.** **국내 동일 빌드 시스템 자료 미확보 · 실차 복구 미검증 유지.** 상세는 Git 제외 `handoff/B-MIN-11-RESULT.md`.

**B-MIN-11 리뷰 필수 정정 (2026-12-14, `APPROVED_WITH_REQUIRED_CORRECTIONS` → `COMPLETED_WITH_LIMITATIONS`).** 위 B-MIN-11 문단에 다음을 **정정 반영**한다.

- **`IMAGE_SET_PREFLIGHT=NOT_IMPLEMENTED`**(이전 `NOT_APPLIED` 대체) · **`HARNESS_PATCH_COMPLETENESS=FAILED`**(준비 6개 중 4개만 splice) · **`PREFLIGHT_GAP_RECURRENCE=CONFIRMED`** · **`CPU_ARGUMENT_PREFLIGHT=PASSED`** · **`HARNESS_VALIDATION=PARTIALLY_VALIDATED`** · **`BASELINE_REPRODUCTION=FAILED`** · **`DIAGNOSTIC_CANDIDATE_TEST=NOT_ATTEMPTED`** · **`GEN_LOGCAT_RUNTIME_COMPATIBILITY=UNVERIFIED`** · **`TECHNICAL_IMPOSSIBILITY=NOT_ESTABLISHED`**.
- **유효 후보 ①′ 실행 시험 = 0회.** B-MIN-10·B-MIN-11의 Guest 실행은 **각각 1회**였으나 두 회차 모두 **준비 결손으로 시험 자체가 성립하지 않았다.** 따라서 **후보 ①′의 기술적 실패나 기술적 불가능성이 입증된 것으로 표현하지 않는다.**
- **`GUEST_TIME_CAP_COMPLIANCE=UNVERIFIED`** — 약 91초는 **Guest 생존 시간과 전체 하네스 경과 시간을 구분할 수 없다.** `CAP_GUEST=90` 도달과 `rc=124`만 확정이며 **90초 상한 준수를 증명하지 않는다.** **추가 실행을 통한 검증은 금지**한다.
- **`getprop` SIGPIPE의 debuggerd 덤프(7프레임)는 일반 AOSP 환경의 관측 결과**로 분류한다. **OEM Native 장애 원인 특정이나 대상 서비스의 backtrace 확보 성과로 포함하지 않는다.** `FATAL_SIGNAL_SINK=UNSPECIFIED` · `CRASH_HANDLER_STDERR_OUTPUT=UNVERIFIED` **유지**.
- **디스크 30.0 MiB(31,490,048 B)는 90개 샘플의 관측 최대값**이며 **실제 피크 증명이 아니다.**

**→ 후속 선택지 ⓐ 채택: Hybrid 연구 `PAUSED_WITH_LIMITATIONS` 전환, 신규 Guest 시험 미승인.** 보류 사유는 **반복된 기준선 재현 실패 · 시험 준비 결손 · 연구 효율성 저하**다. `B_MIN_12=NOT_AUTHORIZED` · `DOMESTIC_SYSTEM_ACQUISITION=WAITING_FOR_EVIDENCE` · **신규 연구 ID 0건 · 추가 Guest 0건 · 하네스 추가 개발 0건 · 추가 정적 분석 0건 · commit/push 0건.** 이번 시험에 한해 승인했던 **디스크 운영 제한 변경은 종료**하며 **향후 시험에 자동 승계하지 않는다.** **실차 `NO_GO` 유지.** 재개는 **국내 동일 빌드 시스템 자료 확보 / 기존 결론을 변경할 유의미한 외부 증거 / 검증 가능한 백업·복구 자료 / 사용자 승인**이 있을 때만 검토한다. 원문은 `handoff/B-MIN-11-RESULT.md`(214행, **무수정**, SHA-256 `handoff/B-MIN-11-SHA256.txt`).

동결 자산(`SYST_stock.img` `a3af1865…` `0400`, `userdata.img` `18d49ca8…` inode 213275, `ramdisk.img` `930b3ebf…`, `kernel-qemu` `c0fb84b0…`)은 **불변**이며, OEM 바이너리는 **실행·적재 없이 정적 판독만** 했다. 스크래치 `/tmp/bm6a`·`/tmp/bm6v`는 제거했고 `emu`/`fuse`/`loop` **0건**이다. **실차 `NO_GO` 유지**, `B_L2_REACHABILITY=LOW` 유지.

**Phase A (BC250 실물 검증)** — 접속 `RESTORED`. `SYST_stock.img` **676,331,520 B / `a3af1865…f4c0c8`**, Tier 1 8종(`services.odex` 2,838,296 B `5e0adc11…cc42b2`, `services.jar` 313 B, `framework.odex` 11,150,560 B, `framework.jar` 16,492 B, `core.jar` 3,126 B, `core.odex` 3,475,832 B, `ext.jar` 807,603 B, `ext.odex` 1,641,232 B) **SHA-256 전량 기록 일치**. `selected/framework/` 71항목, `selected/app/` 10항목. 원본 무변경, 전체 이미지 복사 0건.

**Phase B·C (기존 자산 우선, 신규 역분해 없음)** — `phase-d-20261207/services-smali`(974 파일, PMS smali 41,166행)와 `jadx-services-…PackageManagerService`(7,986행)를 그대로 사용했다.

| 항목 | 결과 |
|---|---|
| 메서드 집합 | K3 **264** vs Generic **257** → **+7, 제거 0** (`LC_ALL=C comm`) |
| 추가 7종 | `applyAdoptPermissionLI`·`applyPermissionLI`·`restoreSysPermissionsLI`·`updatePermissionsWithSdkVersionLP`·`reloadPackageInfo`·`restorePackagesInfo`·`onFBResume` |
| 설치·스캔 경로 | 7개 메서드 **전부 `IDENTICAL`** — `installPackageWithVerificationAndEncryption`(50)·`installPackageLI`(302)·`verifySignaturesLP`(73)·`compareSignatures`(50)·`scanDirLI`(61)·`scanPackageLI(File)`(428)·`grantPermissionsLPw`(552) |
| 권한 검사 | 양쪽 동일 `INSTALL_PACKAGES` + `Binder.getCallingUid()` |
| OEM 허용목록·전용 인증서 | **양쪽 0건** |
| `server/pm` 내 `com/lge` | **0건** — LGE는 `am`·`location`·`usb` + `com.lge.ivi.*` 22 클래스 |
| 삽입 클래스 | `com.android.server.FastbootManager` (LGE QuickBoot, `com.lge.ivi.action.*`·`fbhelper`, Generic **부재**) → `onFBResume` → `systemReady()` |

**판정**: `K3_OEM_PMS_COMPARISON=COMPLETED_WITH_LIMITATIONS`, `K3_OEM_PMS_REVIEW=APPROVED_WITH_MINOR_CORRECTIONS`, `K3_PMS_SELECTED_METHODS_IDENTICAL=7_OF_7`, `COMPARISON_BASELINE=GENERIC_API17`, `K3_PMS_FULL_IMPLEMENTATION_IDENTITY=NOT_ESTABLISHED`, `OEM_INSTALL_POLICY_MODIFICATION=NOT_FOUND_IN_SCOPE`, `OEM_ALLOWLIST_OR_CERT_POLICY=NOT_FOUND_IN_SCOPE`, `OEM_POST_INSTALL_PERMISSION_IMPACT=UNVERIFIED`, `OEM_QUICKBOOT_APP_PERSISTENCE_IMPACT=UNVERIFIED`, `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED`, `SELF_SIGNED_APK_INSTALLABILITY=NOT_DETERMINED`.

> **표현 정밀화 (사용자 리뷰 §2)**: ① 비교 기준은 **Generic API17 Smali**이며 **공식 AOSP 원본 소스 직접 비교가 아니다**.
> ② 일치는 **선택한 7개 메서드 한정**(`7_OF_7`)이며 **264 메서드 전체·클래스 구조·필드·상수 동일성은 미확립**(`K3_PMS_FULL_IMPLEMENTATION_IDENTITY=NOT_ESTABLISHED`).
> ③ Smali는 **디컴파일 텍스트**이므로 **Smali 텍스트 동일 ≠ 원본 DEX/ODEX 바이너리 동일**(바이너리 동일성 **미측정**).
> ④ 7개 추가 메서드가 설치 후 권한 유지·재부팅 후 앱 지속성에 미치는 영향은 **미검증**(`OEM_POST_INSTALL_PERMISSION_IMPACT`·`OEM_QUICKBOOT_APP_PERSISTENCE_IMPACT`).
> ⑤ **인벤토리 정정**: `selected/framework/` **71항목**이 정확하며, 이전 81 표기는 `selected-sha256.txt` 총계(71+10) 오기였다(기존 인벤토리로만 확인).

> **일반화 금지**: ① K3는 `BD.KOR`, 국내는 `CK_20MY` — **비교 계층 증거**이며 국내 설치 정책 확정이 아니다.
> ② **OEM 제한 미발견 ≠ 설치 가능** — 요청자 UID·실제 권한 부여, `PackageParser`/`CertInstaller`, 런타임 정책은 미검증.
> ③ `FastbootManager`는 `com.lge` 패키지가 아니라 **AOSP 네임스페이스 삽입**이므로 "`com/lge` 0건"만으로 무개입을 단정하지 않는다.
> 상세: ROADMAP §6-d.

**K3 OEM 정상 APK 설치 진입점 조사 (2026-12-11)** — `COMPLETED_WITH_LIMITATIONS`. 기존 Phase D·보완 자산만 재사용, **신규 도구 0건, Guest 0회**. `PackageManagerService` 재분석 없음.

| 대상 | 설치 기능 판정 | 근거 |
|---|---|---|
| **Engineermode** (`android.uid.system`, v2.8.5) | **`NOT_FOUND_IN_SCOPE`** | `INSTALL_PACKAGES` 미선언, 리소스 `apk`/`install`/`package` **0건**, `MAIN` 액션만. **ODEX 파일은 BC250에 실재**(`03e804e2…`)하나 **deodex·분석 미수행** — 2026-12-14 정정 |
| Engineermode `Upgrade` 계열 문자열 | **`TARGET_SYSTEM_FIRMWARE_IMAGE`** | "Insert the update memory and press the [OK] button to start the update", Car Type·HW 버전 검사 → **펌웨어 이미지 업그레이드이며 APK 설치 아님** |
| **Setting** (`android.uid.system`, v1.02.61) | **`NOT_FOUND_IN_SCOPE`** | Smali **862파일 전량**에서 `PackageInstaller`·`installPackage`·`ACTION_INSTALL_PACKAGE`·`package-archive`·`uninstall` **각 0건**. `INSTALL_PACKAGES`/`DELETE_PACKAGES` **0건** |
| **DefaultContainerService** | `AOSP_COPY_BACKEND_NO_UI` | `coreApp=true`, `ASEC_*` 계열. `copyApk` 백엔드, UI 진입점 아님 |
| **Launcher** / **Launcher2** | `LAUNCHER_APP_ENUMERATION=NONE_FOUND` / `ENABLED_FALSE` | Launcher는 `getInstalledApplications`·`getInstalledPackages` **0건** |

**Launcher 앱 노출 정책 신규 사실** — LGE Launcher `MainActivity`는 `getLaunchIntentForPackage` **7회**로 **고정 3개 패키지**만 호출한다(`com.lge.ivi.infomation`, `com.lge.ivi.allmenus`, `com.lge.ivi.mymenu`). `queryIntentActivities` 유일 사용처는 `CheckIntent.isIntentAvailable()`(Intent 존재 확인)이다. → **일반 3rd-party 앱의 LGE HOME 노출 경로는 확인되지 않음**(`THIRD_PARTY_APP_LAUNCHER_EXPOSURE=NOT_FOUND_IN_SCOPE`). 단 실제 홈 렌더링·AllMenus 내부 DB 경로는 미검증.

**판정**: `OEM_APK_INSTALL_ENTRY_POINT=NOT_FOUND_IN_SCOPE`, `INSTALL_PERMISSION_DECLARED_IN_OEM_APPS=NONE`, `INSTALL_PERMISSION_ACTUALLY_GRANTED=UNVERIFIED`, `USER_ACCESSIBLE_INSTALL_PATH=NOT_FOUND_IN_SCOPE`, `ACTUAL_INSTALL_SUCCESS=NOT_DETERMINED`.

> **구분 유지**: `NOT_FOUND_IN_SCOPE`는 **부재 증명이 아니다.** Engineermode는 코드가 **미복원**이므로 "기능 없음"이 아니라 "복원 범위에서 미확인"이다.
> `sharedUserId=android.uid.system`은 **선언**일 뿐 `INSTALL_PACKAGES` 부여 확인이 아니다. `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` 유지
> (K3 `BD.KOR` vs 국내 `CK_20MY`; 국내는 Engineering Mode 진입 성공·ADB/Factory Mode 미노출 기록만 있음).

**Track B 재개 타당성 — Generic Kernel + K3 OEM 사용자 공간 (2026-12-12)** — `COMPLETED_WITH_LIMITATIONS`. **읽기 전용 정적 검토만.** Guest 0회, OEM 바이너리 실행 0회, 이미지·Kernel·QEMU 수정 0회, 다운로드 0건, 비용 0원.

| 신규 확인 사실 | 실측값 |
|---|---|
| **부팅 자산 실물** | **6/6 전부 확인** — `SYST` 676,331,520 · `BIMG` 12,724,224 · `RECO` 13,279,232 · `BOOT` 154,584 · `SNAP` 116,174,848 · `SSNP` 116,375,552 B |
| **`BOOT_stock.img` 정체** | **LK 부트로더**(`data`, ARM branch `0xea000027`, `Ver:LB__`/`V7 893X`) |
| **BIMG 내부 OEM 커널** | **실물 존재** — 8,508,844 B, **무압축 ARM `Image`**(zImage magic 0건), `Linux 3.1.10-tcc` `gcc 4.6.x-google` |
| **커널 로드 주소** | `kernel_addr=0x80008000`, `tags_addr=0x80000100`, `ramdisk_addr=0x81000000` — **LK `KERNEL_ADDR`/`TAGS_ADDR`와 일치** |
| **OEM 커널 QEMU 지원** | **`UNVERIFIED`** — `GENERIC_PLATFORM_DRIVER_STRINGS=NOT_FOUND_IN_SCOPE`(goldfish/virtio/vexpress 문자열 0건), IKCONFIG 미내장. **단 문자열 미발견을 드라이버 부재·QEMU 기동 불가 증거로 사용하지 않는다**(§2 정정). `OEM_KERNEL_BOOT_ON_EXISTING_QEMU=NOT_DEMONSTRATED`, `TECHNICAL_IMPOSSIBILITY_PROVEN=NONE_FOUND` |
| **OEM ramdisk goldfish 분기** | **존재** — `init.goldfish.rc`(`qemud`/`goldfish-setup`), `ueventd.goldfish.rc` |
| **OEM ramdisk의 실제 선택** | `ro.hardware=tcc893x` → `init.tcc893x.rc` import, `symlink tcc-sdhc0.0 → bdm` |
| **`/system` 마운트 의존** | `fstab.tcc893x`: `/dev/block/platform/bdm/by-num/p2` → **OEM ramdisk 한정 TCC 전용 block driver 의존**. `OEM_RAMDISK_STORAGE_PATH_DEPENDENCY=CONFIRMED` |
| **빌드 성격** | `ro.build.type=user`(SDK17/4.2.2), `ro.board.platform=tcc893x`, `ro.product.device=koecn` |
| **`ro.debuggable` 불일치** | ramdisk `default.prop=1` vs SYST `ro.build.type=user` → **유효값 `UNVERIFIED`** |
| **USB config 불일치** | **K3 내부 비교 한정** — ramdisk `mtp,adb` vs SYST `iap2,ncm`. 국내 로그는 `iap2,ncm` 단일·국내 ramdisk 미확보 → **`KR_USB_CONFIG_DISCREPANCY=NOT_ESTABLISHED`** (EXT-EVAL-2 정정) |
| **빌드 타입 계층 분리** | `KR_RECOVERY_BUILD_TYPE=USER`(리커버리 속성 덤프 실측) ≠ `KR_NORMAL_BOOT_BUILD_TYPE=UNVERIFIED` (EXT-EVAL-2) |
| **Engineermode 버전 일치** | `ENGINEERMODE_VERSION_PARITY=2.8.5` — K3 정적 ↔ 국내 런타임 `v185/2.8.5`. **바이너리 동일성 아님**(`ENGINEERMODE_BINARY_IDENTITY=UNVERIFIED`) |
| **eng 빌드 사례 한정** | `DOCUMENTED_ENG_CASES=VELOSTER_N,I30_PD` · `AVANTE_AD_INSTALL_BUILD_TYPE=UNKNOWN` · `ENG_BUILD_INSTALL_REQUIREMENT=NOT_ESTABLISHED` — **"eng 전제"로 일반화 금지** |
| **정비·서비스 계층** | `GDS_SERVICE_PATH_RESEARCH=NOT_PERFORMED` — 기존 조사 범위의 **미조사 영역**(부재 판정 아님). `DEALER_TECH_PORTAL_ACCESS=NOT_ACCESSIBLE_AT_SURVEY_TIME` ← P-D |


**`B-MIN-1` 실행 완료 (2026-12-12)** — `Guest 1회`, `rc=124`(승인 상한 600 s 도달), 자동 재시도 0회. 하네스 **변경 2건(diff 11행)**, 원본 해시 불변.

| 단계 | 결과 | 실측 증거 |
|---|---|---|
| QEMU 실행·CPU | **성공** | `-cpu cortex-a8` → `CPU: ARMv7`, `kernel-qemu` 3.4.67 |
| Kernel 배너 | **성공** | `Linux version 3.4.67-01422-gd3ffcc7-dirty`, `Uncompressing Linux` **1회만** |
| init PID1 | **성공** | init 초기화 진행(`/initlogo.rle` 부재 경고만) |
| **K3 `/system` 마운트** | **성공** | `EXT4-fs (mtdblock0): mounted filesystem` |
| OEM 시스템 파일 접근 | **성공** | `/system/bin/e2fsck` 실행, `dumpsys`·`busybox`·`mksh` 조회 |
| **`/system/bin/sh` 실행** | **성공** | `shell@android:/ $` 프롬프트, `sh: wc/od/head: not found`(mksh 실제 fork/exec) |
| **OEM `/data` 쓰기** | **성공(예상 밖)** | `C_guest_writable_dir=/data/local/tmp`, `C_guest_dir_probe=WRITABLE` |
| **adb 개발 인터페이스** | **성공(예상 밖)** | `A_DEVELOPMENT_INTERFACE=DEVICE_ACCEPTED`, `target_product=koecn`, `target_model=TCC893X_EVM`, `target_sdk=17` |
| **Framework 기동** | **`NOT_DEMONSTRATED`** | `B_sys_boot_completed=<empty>`, `zygote`/`app_process`/`dalvikvm` 로그 **전무** |

> **최초 실패 지점 = ramdisk↔system 런타임 계약 불일치**(`/system` 마운트 아님).
> Generic ramdisk `init.rc`는 `BOOTCLASSPATH`를 **10개 JAR**로 export하나 K3 `/system/framework`는 **37개 JAR**(`com.lge.ivi.jar`, `framework2.jar` 포함)을 요구한다.
> 또한 K3 `/system/bin`에 **`zygote` 바이너리가 없고** `app_process`만 있어, Generic `init.rc`의 `--zygote --start-system-server` 인자 계약과 맞지 않는다(추론, 미검증).

**방법 A/B/C 비교**

| | A. TCC893x 전체 HW | B. Generic Kernel + K3 사용자 공간 | C. 제한적 네이티브 런타임 |
|---|---|---|---|
| 차단 | 신규 SoC 모델 다수(clock에서 정지 가능) | **ramdisk↔system 런타임 계약(BOOTCLASSPATH·zygote) 불일치** | `libbinder` 심볼 1개 |
| 실행 기록 | CPU `ACHIEVED`, boot protocol `NOT_ACHIEVED` | **L1 `ACHIEVED`**(`/system` 마운트·`sh`·`/data` 쓰기) · Framework `NOT_DEMONSTRATED` | **0회** |
| 승인 | 미승인 | **승인·실행 완료** | **N-5B·N-6 `NOT_APPROVED`** |
| 판정 | **`VERY_LOW`** | **`CONDITIONALLY_WORTH_ONE_MINIMAL_ATTEMPT`** (1회 시험 완료) | **`NOT_APPROVED`** |

**L0~L6 도달 가능성**: L0 `ACHIEVED` · **L1 `ACHIEVED`**(실측) · L2 `LOW`(zygote 미기동에서 정지) · L3 `VERY_LOW` · L4~L6 `NOT_ASSESSABLE`.

> **사전 예상 정정**: `/system` 마운트(TCC `bdm`)에서 정지한다는 예상은 **B1 방식에서는 발생하지 않았다**.
> Generic ramdisk의 `fstab.goldfish`가 `-system` 이미지를 `nand_add_dev(readonly)` → `mtdblock0`으로 그대로 사용하기 때문이다.
> 실패 지점은 **한 단계 위(런타임 계약)** 로 이동했다.
> **N-5B/N-6과 중복 아님** — 목적·시스템 이미지·ramdisk가 모두 다르다. Kernel 재사용만 동일.

> **일반화 금지**: 방법 B 성공은 **Generic Kernel 혼합 환경**이며 순정 AVN 실행이 아니다(`K3_QEMU_SUCCESS ≠ DOMESTIC_AVN_SUCCESS`).
> **L1 성공을 "OEM Android 부팅 가능"으로 확대 해석하지 않는다** — Framework는 기동하지 않았다.
> `SELF_SIGNED_APK_INSTALLABILITY=NOT_DETERMINED`, `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` 유지.
> 기존 성공 기준선(`d351dead…`/`aa815485…`)은 **변경하지 않았다**.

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
| `HARDWARE_DEPENDENT_COMPONENT` | `MMC_TCC893X_SDHC`, USB Gadget(모듈), TCC 오디오/코덱 HAL, `libMz*`, Cortex-M3 MCU. **K3 GPU 구성은 `UNKNOWN`** (Mali v600 문자열은 CK 로그 소속 — EXP-42 §6.5 정정) |
| `COMPATIBILITY_UNVERIFIED` | Bionic 개별 `.so` 심볼·의존 그래프, APK 런타임 호환, 코어 특화 코드(A8 vs A9) |
| `INSUFFICIENT_EVIDENCE` | `/system/fonts`, `lib/hw`·`vendor/lib` 하위, PAN/BNEP 클래스 |

**정적 평가의 핵심**: K3 GT(`BD.KOR.SOP.061.250114.STD_H`)와 국내 CK(`CK_20MY.KOR.SOP.061.250114.STD_H`)는 **SW 계열이 일치**하나 **바이너리 동일성은 `UNVERIFIED`**다. 커널 배너 시각이 11:01:57 vs 11:02:41로 **44초 달라 별도 빌드**임을 시사한다. **순정 런처는 OEM 고정 메뉴 구조**이며 일반 앱 표시 경로가 확인되지 않았다 — **AM4의 실제 장벽은 그래픽이 아니라 설치·표시 경로**라는 가설의 근거다(미검증).

**Bluetooth PAN 후보 기록 (승인 §6)** — 후보 기록이며 연구 결과가 아니다: K3 이미지에 `Bluetooth.apk`/`.odex`, `BTServer`, `BTPhone`, `BTMedia`, `BTSetup`, `VBTProvider`, `com.lge.btserver.jar`/`.odex`, `libbluetooth_jni.so`, `/etc/bluetooth`, `netd`/`dhcpcd`/`pppd`/`wpa_supplicant`가 **파일로 존재**한다. **PAN/BNEP 클래스 존재와 권한 부여는 `UNKNOWN`**이며, Gen5W 선행 사례(`iphone-bluetooth-pan-nemesis`)의 **다운로드·소스 분석·연결 시험을 수행하지 않았다**.

**다음 단계**: **B-3 확장(EXP-42)은 2차 승인으로 완료**됐고, 이후 신규 연구는 **`BLOCKED_PENDING_BC250_ACCESS`**다. `debugfs`가 BC250에만 있어 `/system/lib/hw`·`lib/egl`·`vendor/lib`·`/system/fonts` 내용 확인이 **접근 복구에 의존**한다. 복구 및 별도 승인 전까지 **신규 분석을 시작하지 않는다**. **A(BC250 원격 Generic AVN 환경)는 `REMOTE_AVN_ENVIRONMENT=DEFERRED`**로 보류한다.

`OEM_AVN_COMPATIBILITY=UNVERIFIED` 유지, AM4 미달성, 실차 `NO_GO` 유지. **정적 유사성을 실행 호환성으로 일반화하지 않았다.**

### B-3 확장 — OEM 의존성 정적 평가 (2026-12-10, EXP-20261210-42)

EXP-41 `APPROVED_WITH_MINOR_CORRECTIONS` 후 **B-3 확장(승인 §4·§5)** 을 수행하고, 이어 **2차 승인(`APPROVED_WITH_LIMITATIONS`)** 으로 판정을 정정했다. 상세는 `private-research/EXP-20261210-42_B3_OEM_DEPENDENCY_EXTENSION.md` (18절). **신규 Guest 실행 0회, 신규 도구 0건, 다운로드 0건.**

| 항목 | 결과 |
|---|---|
| **BC250 접근** | **`BLOCKED_PENDING_BC250_ACCESS`** — 승인 §5에 따라 **접속 방법 개발·네트워크 변경·반복 시험 미수행**, Mac 자료로만 진행. **복구는 사용자 수행** |
| `lib/hw`·`lib/egl`·`vendor/lib`·`/system/fonts` **내용** | **`NOT_AVAILABLE_LOCAL`** — 인벤토리가 최상위 1단계이고 이미지는 BC250 전용 |
| 확인된 것 | `lib/{hw,egl,drm,modules,soundfx,ssl,pem,valgrind}` **8개 디렉터리 존재**, `vendor/{bin,firmware,lib}` **3개만** |
| HAL·그래픽 | `libhardware.so` 5,216 B, `libpixelflinger.so` 129,392 B **존재**(`OEM_PIXELFLINGER_PRESENT=YES`). `libEGL.so` 269,188 B(Generic과 68 B 차 — **실행 호환성 아님**), `libGLESv2.so` 21,444 B **역할 `UNVERIFIED`**(초안 "stub" 단정 **철회**) |
| 입력 | `/system/bin/input` **201 B**(symlink 7 B와 구분, 실체 `UNKNOWN`), `InputDevices.apk`·`DomesticIviKeyboard.apk` 존재 |
| 폰트 | `etc/system_fonts.xml`·`fallback_fonts.xml` **존재**(`OEM_FONT_CONFIG_PRESENT=YES`), **`/system/fonts` 인벤토리 부재**, `OEM_KOREAN_FONT_AVAILABILITY=UNKNOWN`, `OEM_KOREAN_RENDERING=UNVERIFIED` |
| Bluetooth | `AOSP_BLUETOOTH_COMPONENTS=PRESENT` + `LGE_BLUETOOTH_COMPONENTS=PRESENT`, **`BLUETOOTH_RUNTIME_ARCHITECTURE=UNVERIFIED`**. `BNEP_FILENAME=NOT_FOUND_IN_INVENTORY`(**파일명 한정, 기능 부재 아님**), `BT_PAN_SUPPORT=UNKNOWN` |
| **최초 OEM 시험 대상** | **`NO_SUITABLE_CANDIDATE`** — **`InputDevices.apk` 미확정**(2차 승인 §7). 7개 조건 중 4개가 **로컬 판정 불가** |

**판정 정정 6건 (2차 승인 §2·§3·§4)**: ① **"K3 GPU = Mali v600"은 CK 실차 로그 소속**이며 K3 1차 증거가 아니다 → `OEM_GRAPHICS_COMPATIBILITY=UNVERIFIED` 복원. ② "AM4 장벽 = 설치·표시 경로"는 **가설(H1)**로만 유지. ③ "BT PAN 병목 = 권한·설정"은 **가설**로만 유지(`BT_PAN_BOTTLENECK=UNKNOWN`). ④ **"`libGLESv2.so`는 stub"** → `OEM_LIBGLESV2_STUB_STATUS=UNVERIFIED`. ⑤ **"PAN/BNEP 부재 확인"** → `BNEP_FILENAME=NOT_FOUND_IN_INVENTORY`로 한정. ⑥ **"Bluetooth 이중 구조(두 스택)"** → `BLUETOOTH_RUNTIME_ARCHITECTURE=UNVERIFIED`.

**최소 후속 계획(실행 미승인)**: **ⓐ 축소안** — §10.2a 스크리닝으로 후보 확정 후 ① **실제 ELF 객체 존재 확인**(`unzip -l`) → ② **ELF가 있을 때만** `DT_NEEDED`를 Generic `libc`/`libbinder` 심볼과 대조 → ③ 서명 인증서 확인(**Guest 0회, 기존 도구만**). **APK는 ELF가 아니므로 APK 자체 `DT_NEEDED` 판독은 범주 오류**였다(2차 승인 §7). 4단계(설치 1회)는 **별도 승인**. **선행 조건: BC250 복구**.

### B-4 — BC250 복구 후 OEM 최소 정적 확인 (2026-12-10, EXP-20261210-43)

**BC250 접근이 복구**되어(`BC250_ACCESS=RESTORED`) B-3의 **8개 미확인 항목을 읽기 전용으로 확인**하고 **OEM 시험 후보 평가를 완료**했다. 상세는 `private-research/EXP-20261210-43_B4_BC250_RESUMED_STATIC_MINIMUM.md`. **신규 Guest 실행 0회, 신규 도구 0건, 다운로드 0건, commit 0건.**

| 항목 | B-3 | **B-4 결과** |
|---|---|---|
| **BC250 접근** | `BLOCKED_PENDING_BC250_ACCESS` | **`RESTORED`** — 지정 명령 접속 성공. **서버 장애가 아니었다** |
| `lib/hw` | `NOT_AVAILABLE_LOCAL` | **18종** — `tcc893x` + `default` 혼재, **`gralloc.default.so` 존재** |
| `lib/egl` | `NOT_AVAILABLE_LOCAL` | `egl.cfg` = **`0 0 android`** / `0 1 mali`, `libGLES_android.so` 83,196 B |
| `vendor/lib` | `NOT_AVAILABLE_LOCAL` | `libGLES_mali.so` 1,091,864 B(376 export) + TCC 12종 |
| **`libEGL_mali.so`** | (미확인) | **`NOT_FOUND`** — `egl.cfg`의 `mali` 선언과 **실물 불일치** |
| `libGLESv2.so` | `UNVERIFIED` | **`NOT_A_STUB`** — 263 GL 심볼 export + `NEEDED libEGL`. 단 **`FUNCTION_BODY_COMPLETENESS=THIN_DISPATCH_ONLY`**(평균 24.4 B) |
| PAN/BNEP | `UNKNOWN` | **`BT_PAN_SUPPORT=IMPLEMENTED_IN_HAL`** — `btpan_tap_open`(`FUNC GLOBAL` 524 B `.text`), `TRC_BNEP=5`. **`BT_PANU_SUPPORT=UNVERIFIED`**(하향) |
| `/system/fonts` | 인벤토리 부재 | **48개** — `NewHDR_AVN.ttf` charset **`ac00-d7a3`**(한글 전체, cmap 실측) |
| 폰트 설정 | 내용 미판독 | **첫 family = `hyundai`**(한글 폰트 기본). `NanumGothic.ttf`는 **실물 부재** |
| `/system/bin/input` | 실체 `UNKNOWN` | **셸 스크립트 확정** — ELF 아님 |
| **최초 OEM 시험 대상** | `NO_SUITABLE_CANDIDATE` | **`OEM_SELF_CONTAINED_CANDIDATE=NONE_IDENTIFIED`** |

**결정적 발견**: **44개** 앱이 화면 Activity를 보유하나, **93개 APK 중 92개가 `classes.dex` 부재**(`/app/*.odex` 92개와 정확 대응). 유일한 dex 보유 `Soundhound.apk`는 **`sharedUserId=android.uid.system`**. → **`OEM_DEX_LESS_APK_COUNT=92`·`OEM_DEX_BEARING_APK_COUNT=1`·`OEM_STANDALONE_CODE_AVAILABILITY=LIMITED`·`OEM_SELF_CONTAINED_CANDIDATE=NONE_IDENTIFIED`**. `classes.dex` 부재를 **설치 불가로 동일시하지 않는다**(설치/코드/실행/기능은 **별개 단계**). **`SOUNDHOUND_SIGNATURE_COMPATIBILITY=UNVERIFIED`**. **`InputDevices.apk`는 최초 시험 대상이 아니다.**


**Generic 정합성**: API 17·`armeabi-v7a`·**`-gpu off`→PixelFlinger 1.4/RGB565** vs K3 **`0 0 android`** — **정합**. Bionic 이름 계열 **동일**. 차이는 **서명 신뢰(LGE self-signed)** 와 **코드 분리**뿐이며 **산출물 차이**지 플랫폼 제약이 아니다.

**다음 최소 계획**: **A-0·A-1은 2026-12-11 승인으로 보류**(OEM 설치 시험을 필수 목표로 삼지 않음). ⓑ(OEM system 부팅)는 **우선순위 하향**. **R-3 가상 AVN 개발 환경 설계**를 우선한다(EXP-43 §16).

### B-4 후속 — 가상 AVN 개발 환경 설계 (2026-12-11 승인)

| 항목 | 내용 |
|---|---|
| **승인 결과** | EXP-43 `APPROVED_WITH_CORRECTIONS`, **B-4 = `COMPLETED_WITH_LIMITATIONS`** |
| **신규 증거 4종** | 263 export / `0 0 android` / `ac00-d7a3` / `btpan_tap_open` — **원본 출력 보존** `analysis/api17-oem-static-20261210/evidence/exp43-provenance/` (**7/7 OK**) |
| **판정 조정** | `THIN_DISPATCH_ONLY` · `EGL_RUNTIME_IMPL_SELECTION=UNVERIFIED` · `FONT_GLYPH_OUTLINE_RENDERED=UNVERIFIED` · **`BT_PANU_SUPPORT=UNVERIFIED`** |
| **기록 신뢰성** | `E-43-3` = **기록 신뢰성 결함**(수치 오류와 분리). 발생하지 않은 이력 서술 금지 |
| **R-3 핵심 결정** | **800×480 / 160 dpi**, **레이아웃 `dp` 우선 · 글자 `sp` 우선**(승인 §4), API17 Java(`javac -source 8`→`dx`), `View`만 사용 |
| **한글** | Generic `DroidSansFallback.ttf`는 **`ac00-d7a3` 미포함** → 앱 `assets/` 폰트 + `Typeface` 직접 지정(시스템 무수정) |
| **차량 데이터** | `VehicleDataService` 인터페이스 **1곳** 교체로 실제 연동 대비. **Mock ≠ OEM 검증** |
| **원격 개발** | 샌드박스 **net namespace 단절**(EXP-35 실측) → BC250 빌드+1회 실행+**파일 채널 캡처 회수**, MacBook은 **열람만** |
| **다음 단계** | **V-0 착수·완료 (2026-12-11, EXP-20261211-44)** — `apps/avn-shell/` 신설, **Guest 실행 0회** → **V-1 실패(EXP-47) → V-1R 성공(EXP-48)** → **원격 개발 환경 설계(§562 이하)** |
| **선행 확인** | R-3용 **공개 한글 폰트** 라이선스 확인(다운로드 수반 → 별도 승인) |

**V-0 실행 결과 (EXP-20261211-44, 2026-12-11)**

| 항목 | 결과 |
|---|---|
| 프로젝트 | `apps/avn-shell/` — `org.stingerresearch.avn`, API17, 의존성 **0** |
| 레이아웃 | 승인 §4에 따라 **`dp`/`sp` 우선**으로 전환. `28 + 396 + 56 = 480`, 콘텐츠는 `layout_weight` |
| 빌드 | **R(BC250) → A(Mac) → B(BC250)** 3단계. `dex\n035` / **27 classes** / minSdk·targetSdk **17** |
| 실측 제약 | BC250에 **`javac` 없음**(JRE 25만) → 컴파일은 Mac. **`d8` 2.1.7-r1이 JDK 25에서 NPE** → 같은 패키지 **`dx.jar`로 대체** |
| 서명 | **1건 미완** — 기존 `debug.jks` **비밀번호 UNKNOWN**(8종 시도 실패). 파이프라인은 일회용 키로 **v1/v2/v3 PASS** |
| 신규 Guest 실행 | **0회** · 신규 도구 **0건** · 비용 **0원** · commit/push **미수행** |

**V-1 / V-1R 실행 결과 (EXP-20261211-47·48, 2026-12-11)**

| 항목 | V-1 | V-1R |
|---|---|---|
| 결과 | **실패** — `FATAL EXCEPTION` at `Activity.onCreate` | **성공** — 첫 정상 실행 |
| 원인 / 수정 | `styles.xml` `CardLabel`/`CardValue` layout 속성 부재 (**18곳**) | `wrap_content` 2쌍 (**유일한 소스 변경**) |
| `Displayed` | 없음 (`am start -W` 정지) | **`+1s147ms`** |
| 렌더링 / 전환 | 미확인 / 미시험 | 색상 **5종 실측** / **`CONFIRMED`** |
| Mock | 미확인 | `MOCK`·`MOCK_DEFAULT`·`20261211` **글리프 판독** |

| 항목 | 값 |
|---|---|
| 최종 APK | `903fe541…` (29,510 B) |
| 개발 인증서 | `751c3e5f…` (**V-1과 동일 — 신규 키 없음**) |
| 하네스 | v11.7 `627f67d1…` (**무변경**) |
| 증거 | `run-v1r-1/` **75 파일, 75/75 OK** (`67bbde37…`) |
| Guest 예산 | **V-1R 1/1 소진** (V-1과 별도) |
| **성공 기준선** | **`analysis/api17-avn-shell-v1-20261211/AVN_SHELL_SUCCESS_BASELINE.md`** 신규 동결 (Hello Stinger 기준선과 **별개**, 기존 문서 무변경) |

**정정 5건**: ① 결함 17 → **18곳** ② `TIME_CAP_ROOT_CAUSE=UNKNOWN` (TCG 속도는 `UNVERIFIED` 가설, **확정 원인 아님**) ③ 전환 근거는 **동일 PNG 파생 보완 3종** (독립 채널 과장 금지) ④ `MOCK_CONFIGURATION_DISPLAY=CONFIRMED` / `MOCK_VEHICLE_DATA_DISPLAY=PARTIAL` **분리** (실시간 갱신 `NOT_OBSERVED`) ⑤ APK 비교는 **바이트 해시** 기준 — `resources.arsc` 1건 콘텐츠 변경 + `META-INF/` 3건 **재서명 파생**, 나머지 8건 동일.

**현재 상태**: `OEM_STATIC_COMPATIBILITY=ADVANCED`, `OEM_CANDIDATE_EVALUATION=COMPLETED`, **`OEM_TEST_CANDIDATE=UNDETERMINED`**, **`OEM_SELF_CONTAINED_CANDIDATE=NONE_IDENTIFIED`**, **`OEM_NEXT_STEP=AVN_REMOTE_DEV_ENV`**, **`V0_STATUS=COMPLETED_WITH_LIMITATIONS`**, **`V1R_STATUS=COMPLETED_WITH_LIMITATIONS`**, **`AVN_SHELL_BUILD=VALIDATED`**, **`AVN_SHELL_PROJECT_SIGNING_KEY=VALIDATED`**, **`AVN_SHELL_APK_SIGNING=VALIDATED`**, **`AVN_SHELL_RUNTIME=RUNNING`**, **`ACTIVITY_STARTUP=SUCCESS`**, **`APP_LAYOUT_INFLATION=SUCCESS`**, **`APP_VISUAL_OUTPUT=RENDERED`**, **`APP_SCREEN_TRANSITION=CONFIRMED`**, **`APP_UI_INTERACTION=CONFIRMED`**, **`MOCK_CONFIGURATION_DISPLAY=CONFIRMED`**, **`MOCK_VEHICLE_DATA_DISPLAY=PARTIAL`**, **`GUEST_CLEANUP=CLEAN`**, **`GUEST_RUN_BUDGET_V1R=1/1`(소진)**, `AM3=COMPLETED`, `AM4=NOT_ACHIEVED`, `DX_BUILD_WORKAROUND=VALIDATED`, `D8_FAILURE_ROOT_CAUSE=UNKNOWN`, `D8_JDK25_COMPATIBILITY_HYPOTHESIS=UNVERIFIED`, `OEM_RUNTIME_COMPATIBILITY=UNVERIFIED`(유지), `VEHICLE_APP_INSTALLATION=NO_GO`, `B3_STATUS=COMPLETED_WITH_LIMITATIONS`(이력 보존).

> `AVN_SHELL_RUNTIME=RUNNING`은 **해당 시험에서 정상 실행이 관측됐다는 판정**이며,
> 현재 Guest가 계속 실행 중이라는 의미가 아니다. **추가 Guest 실행은 별도 승인** 대상이다.
> **AM4는 미달성**이며 실차 `NO_GO`를 유지한다.

**원격 개발 환경 설계 정정 (EXP-20261211-49 승인 §2·§3, 2026-12-11)**

| 항목 | 판정 |
|---|---|
| `HOST_FILESYSTEM_SOCKET_CREATION` | `CONFIRMED_REPORTED` (host tmpfs에서만) |
| `SANDBOX_SOCKET_LISTEN` / `SHARED_FILESYSTEM_SOCKET_SUPPORT` / `HOST_SANDBOX_COMMUNICATION` | **`UNVERIFIED`** |
| `REMOTE_ADB_COMPATIBILITY` / `REMOTE_DISPLAY` / `REMOTE_INPUT` | **`UNVERIFIED`** |
| `PERFORMANCE` | `UNMEASURED` |
| `REMOTE_DEV_ENV_IMPLEMENTATION` | `NOT_STARTED` |
| **`SIMPLEST_VALID_CONFIG`** | **파일 교환 방식** — 소켓 불필요, 기존 성공 경로(`screencap`→FUSE→`cp`) 재사용 |

**철회한 서술**: "AF_UNIX는 netns에 격리되지 않는다"는 **과잉 일반화**였다.
**Filesystem socket**(경로 기반, 저장 FS가 소켓 노드를 지원해야 함)과 **Abstract socket**
(netns 귀속)을 구분한다. 최초 시험은 **host tmpfs에서 filesystem socket 1건 생성**에
그쳤으며, **FUSE 소켓 지원·sandbox 경계 통신·원격 adb는 모두 미검증**이다.
공유 경로는 2개뿐이다 — `/work`(**fuse2fs**)와 `/tmp`(**btrfs**).

**현재 상태 (원격 개발)**: `REMOTE_DEV_ENV_DESIGN=FEASIBLE_WITH_LIMITATIONS`,
`REMOTE_DEV_ENV_IMPLEMENTATION=MINIMAL_COMPLETE`, `FILE_EXCHANGE_INTEGRATION=PASS`,
`GUEST_RUN_BUDGET_RD3=1/1`(소진), `EXPERIMENTAL_SANDBOX_MODIFIED=NO`, `SSH_POLICY_CHANGED=NO`,
`NEW_TOOLS=0`, `COST=0`.
설계·전제 검토 전문은 저장소 외부 `private-research/EXP-20261211-49_REMOTE_DEV_ENV_DESIGN.md`
§17~§19에 있다. **실차 `NO_GO` 유지.**

**RD-2 최소 구현 완료 (2026-12-11)**

| 항목 | 판정 |
|---|---|
| `REMOTE_DEV_ENV_SELECTED_APPROACH` | **`FILE_EXCHANGE`** (소켓 미사용) |
| `REMOTE_DEV_ENV_IMPLEMENTATION` | **`MINIMAL_COMPLETE`** |
| `FILE_EXCHANGE_COMPONENTS` | `PARTIALLY_VALIDATED` (각 요소는 기존 실행에서 검증됨) |
| `FILE_EXCHANGE_INTEGRATION` | **`UNVERIFIED`** — RD-3 대상 |
| `UNIX_SOCKET_APPROACH` | `DEFERRED` |
| `PERFORMANCE` | `UNMEASURED` |
| `RD3_GUEST_RUN_BUDGET` | **요청 2회 / 전체 660 s** (미승인) |

**구현물**: `dev-env/bin/dev-session.v1.sh` — v11.7을 **호출만** 한다(수정 금지 준수).
`dev-env/README.md`(사용·fail-closed 표), `dev-env/RD3_INTEGRATION_PLAN.md`(RD-3 계획).

**RD-2 검증 실측**

| 항목 | 결과 |
|---|---|
| 실행 전 점검 | **23/23 PASS** (동결 해시·APK 해시/크기/444·잔류 0·격리 전제) |
| MOCK 세션 | **rc=0 × 2회**, Guest 실행 **0회** |
| observer env | `OBS_ENV_VERIFY=MATCH`, APPID/DST/ACT 전달 확인 |
| `APK_TRIAL_RESOLVED` | **1** (해시 `903fe541…` 일치) |
| 정리 | `cleanup` rc=0, workspace 6.4 GB 제거, 캡처·로그 보존 |
| 잔류물 | emulator=0, fuse2fs=0, mount=0 |
| 동결 자산 | v11.7 `627f67d1…` 무변경, 증거 75/75 유지 |

**RD-2가 잡은 실질 결함 3건** (MOCK·doctor 검출):
1. `pgrep -c` 실패 시 `"0\n0"` 출력 → 정수 비교 오류
2. `pgrep -f 'emulator64-arm'` **자기 매치 오탐** → 잔류 0을 1로 오보
3. **`OBS_APPID`/`OBS_DST`/`OBS_ACTIVITY` 누락** → 실제 실행 시 observer F 블록이
   앱을 실행하지 못했을 결함 (V-1R은 3개를 명시 전달했음)

> **문서 해시 전사 오류 (정정 완료)**: `AVN_SHELL_SUCCESS_BASELINE.md`의 v11.7 해시가
> **63자**였다(`...a6ba37838f...`에서 `a` 1자 누락, 정확값은 `...a6baa37838f...`).
> RD-2 승인 §2에 따라 **정정했고** 이력은 문서 부록 A에 있다. 이 문서는 어떤
> `MANIFEST.sha256`에도 포함되지 않아 **MANIFEST 검증 영향 0**이다.

**RD-3 통합 검증 완료 (2026-12-11)** — [보고서](private-research/EXP-20261211-50_RD3_INTEGRATION_RUN.md)

| 항목 | 판정 |
|---|---|
| `FILE_EXCHANGE_INTEGRATION` | **`PASS`** — 핵심 신규 판정 |
| `DEV_SESSION_START` / `APK_INSTALLATION` / `ACTIVITY_STARTUP` | `PASS` / `PASS` / `PASS` |
| `APP_VISUAL_OUTPUT` / `APP_SCREEN_TRANSITION` / `MOCK_CONFIGURATION_DISPLAY` | `PASS` / `PASS` / `PASS` |
| `HOST_SCREEN_FILE_RECOVERY` / `MACBOOK_SCREEN_FILE_DELIVERY` / `SCREEN_FILE_INTEGRITY` | `PASS` / `PASS` / `PASS` |
| `GUEST_TERMINATION` / `GUEST_CLEANUP` | `PASS` / `PASS` |
| Guest 실행 | **1회** — 승인 상한 소진, 추가 실행 없음 |
| `LIVE_REMOTE_DISPLAY` / `INTERACTIVE_REMOTE_INPUT` / `APK_HOT_REINSTALL` | `UNVERIFIED` 유지 |
| `PERSISTENT_DEV_SESSION` | **`NOT_AVAILABLE`** (RD-4A — 구조적 불가 판정) |


실측: 세션 `20261211-162806-rd3-1`, `MODE=REAL_GUEST`, `OBS_ENV_VERIFY=MATCH`,
`F block reach=REACHED`, APK 설치 **`Success`**, `Status: ok` (956 ms), `screencap_rc=0`,
PNG **5개** BC250→MacBook **SHA-256 5/5 일치**, `cleanup` **rc=0**, 잔류 **0**
(`/proc/*/exe` 독립 스캔으로 emulator/fuse2fs 0, mount 0, scope 0).

**타임아웃 종료는 회귀가 아니다 — 종료 코드 3계층 구분**: Guest **`rc=124`**(상한 도달) →
하네스 **`RD2_HARNESS_RC=10`**(`TIME_CAP`) → **`cleanup` rc=0**(정리 성공). V-1R도 동일하게 `rc=124`.
`TIME_CAP_REGRESSION=NOT_OBSERVED`, **`TIME_CAP_ROOT_CAUSE=UNKNOWN`**. 두 실행이 모두 271 s인 것은
`CAP_GUEST=270` **상한 포화** 결과이므로 **성능 동일성 근거로 쓰지 않는다.**
(컨텍스트 요약의 "V-1R rc=0" 기재는 **오기**였고 V-1R `harness.log` 실측은 `rc=124`.)

**Activity 전환 판정 한계**: observer 원본(`F31=NO`, `F32=PIXEL_CHANGE_OBSERVED`,
`F33=UNVERIFIED`)은 **그대로 보존**한다. `F31`은 `mResumedActivity` 교체만 관측하므로
**단일 Activity 내부 View 전환**에는 부적합하다. 이는 **이 앱 구조에 대한 지표 부적합**이며
**모든 자동 UI 검증이 불가능하다는 뜻이 아니다.** Activity를 실제로 교체하는 앱에는 `F31`이 유효하다.
사람이 PNG를 열어 확인해 `APP_VIEW_TRANSITION=CONFIRMED_REPORTED`로 판정했고
(픽셀 변경 **58.91%**, `MOCK_DEFAULT`/`20261211`/`V-0`/`R-4`), **새 자동 판정 도구는 개발하지 않았다.**
`shot-after`는 순정 OEM 런처가 아니라 **Generic Android 기본 Launcher**다(원본 PNG·파일명 무변경).
기어 **`P`** 표시 확인, **`R`/`N`/`D` 및 실시간 갱신은 미검증**, Mock 표시는 **실차 데이터 검증이 아니다**.

**남은 미검증**: `LIVE_REMOTE_DISPLAY`, `INTERACTIVE_REMOTE_INPUT`, `PERSISTENT_DEV_SESSION`,
`APK_HOT_REINSTALL`, `OEM_RUNTIME_COMPATIBILITY`. 실시간 화면·직접 입력·세션 지속·재설치 반복은
별도 설계와 승인이 필요하다. **실차 `NO_GO` 유지.**

**문서 해시 정정 이력**: `analysis/api17-avn-shell-v1-20261211/AVN_SHELL_SUCCESS_BASELINE.md`
§5의 v11.7 해시 63자 전사 오류를 승인 §2에 따라 **정정 완료**(`...a6ba3...` → `...a6baa3...`).
이력은 해당 문서 **부록 A**에 있고, 이 문서는 어떤 `MANIFEST.sha256`에도 포함되지 않아
**검증 영향 0**이다.

**호스트 부작용 (기록만, 미조치)**: `~/.android/adbkey`, `~/.android/adbkey.pub`는 RD-1 조사 중
`adb start-server`가 자동 생성한 것이며 **이번 RD-3에서 변경·삭제하지 않았다**. 연구 sandbox는
`$OUT/home/.android/adbkey`를 별도 사용하므로 영향이 없다.

**RD-3 이후 남은 방향**: 실시간 원격 화면, 직접 원격 입력, 세션 지속성, APK 재설치 반복 개발 루프는
모두 **별도 승인 대상**이다. `apps`/`about` 화면 시험, 한국어 폰트 포함(라이선스 선행), 정밀 기어
`P/R/N/D` 표시, UNIX 소켓 방식은 **착수하지 않았다**. **실차 `NO_GO`, `AM4=NOT_ACHIEVED`,
`OEM_RUNTIME_COMPATIBILITY=UNVERIFIED` 유지. commit/push 없음.**

**Host ADB 키 종결 (승인 §3)**: `~/.android/adbkey`, `~/.android/adbkey.pub`는 **삭제·변경하지 않고
기록된 상태로 종결**한다. 추가 조사·시험은 수행하지 않는다.

**RD-4 설계안 제출 (2026-12-11)** — [설계안](private-research/EXP-20261211-51_RD4_PERSISTENT_SESSION_DESIGN.md)

Guest **0회**, 신규 도구 **0건**, 다운로드 **0건**, 비용 **0원**. **구현·실행은 별도 승인 대상.**

RD-3 구조가 세션 지속성을 확보하지 못하는 **직접 원인 4개**(실측 확인):

| # | 원인 | 근거 |
|---|---|---|
| 1 | `timeout -k 5 "$CAP_GUEST"`가 **emulator 수명을 강제 결정** | `GUEST_EXITED rc=124` |
| 2 | observer가 **선형 원샷** 스크립트(F0→F17 후 `adb kill-server`) | `observer.sh` 787줄 |
| 3 | `bwrap --die-with-parent` → **상위 종료 시 샌드박스 전체 종료** | EXP-35 `nsenter -n` 불가 |
| 4 | `CAP_TOTAL` 루프 탈출 시 **즉시 `cleanup`** → FUSE 해제 | `teardown_mount` |

최소 구성안: `boot` / `req` / `stop` **3분리** + supervisor 1개(`CAP_SESSION=1800` 후보),
요청은 **파일 기반**(UNIX Socket 미사용) + action **화이트리스트**(임의 명령 채널 아님).
`--unshare-all`/`--ro-bind`/`--die-with-parent` **유지** = **격리 경계 불변**.
신규 파일: `dev-session.v2.sh`, `ACTIONS.md`, `RD4_TEST_PLAN.md`, README 보강.
**v1 스크립트·v11.6/v11.7·APK·증거는 변경하지 않아 복귀 경로가 항상 확보된다.**
최소 성공 조건: **부팅 후 300 s 세션 유지** + **동일 Guest에서 복수 요청**(`pid`/`boot_id` 동일).
예상 Guest 부팅: 최초 **1회**, 승인 요청 **2회**. 5개 미검증 항목은 **구현 단계 측정 대상**이다.
**실시간 영상 스트리밍은 목표가 아니다**(`LIVE_REMOTE_DISPLAY` 계속 `UNVERIFIED`).
`PERSISTENT_DEV_SESSION`은 **여전히 `UNVERIFIED`**이며 설계안은 미검증 제안이다.

**RD-4A 구현 완료 (2026-12-11)** — [ACTIONS](dev-env/ACTIONS.md) / [시험 계획](dev-env/RD4_TEST_PLAN.md)

승인 §2("부모 프로세스 교체를 통한 수명 제한 변경 연구는 제외")를 적용해 재검토한 결과,
**세션 지속성은 이 조합에서 성립하지 않는다**로 판정했다. v11.7 의 `INNER_TARGET` 은 하드코딩되어
있고(line 1536), 이를 고치지 않는 유일한 우회로(부모 교체)가 승인에서 제외되었기 때문이다.

| 항목 | 결과 |
|---|---|
| `RD4_IMPLEMENTATION` | **COMPLETED** — `dev-env/bin/dev-session.v2.sh` (714줄) |
| `PERSISTENT_DEV_SESSION` | **`NOT_AVAILABLE`** — `UNVERIFIED` 아님 (구조적 불가) |
| `RD4B_GUEST_TRIAL` | **NOT_RUN** — 별도 승인 필요 |
| v2 `doctor` | **PASS** 28/28, FAIL 0 (BC250 실측) — 검사 개수는 코드 `chk` 호출 28개 실측값 |
| v2 MOCK 세션 | **PASS** — Guest 0회, 잔류 0, workspace 6.4 GB 회수 |
| RD-4A Guest 실행 | **0회** |
| v11.6/v11.7/v1/APK 해시 | **무변경** (`766a8f97…`/`627f67d1…`/`fff2b87e…`/`903fe541…`) |
| 증거 디렉터리 | 무변경 (`sha256sum -c` 75건 OK) |
| Host ADB 키 | 무변경 (mtime `15:07` 유지) |

v2 는 **정책·수명·게이트 계층**이다. 실측 확인된 게이트: 미허용 action rc=1, ACK 없는 `--guest` rc=40,
부팅 예산 소진 rc=40, 중복 실행 rc=1, 라벨 경로 탈출 rc=1, `shot --extract` 내부 경로 rc=1.
**화이트리스트 검사가 다른 모든 조건보다 먼저** 수행된다(구조로 임의 명령 차단).
프로세스 정리는 argv 에 세션 경로를 담은 것만 대상으로 하며 정규식·이름 전역 sweep 을 쓰지 않는다.
**종료·정리 책임은 계속 v11.7 하네스 소유**이며 v2 는 신호 전달과 검증만 한다.

**RD-4B(승인 대기)**: Guest **1회**, `CAP_SESSION=600` 후보.
단 이 계획이 답할 수 있는 것은 **Q1(동일 Guest 가 300 s 를 넘겨 생존하는가)** 뿐이다.
**동일 부팅 복수 요청은 답할 수 없다** — 요청 계층이 미구현이므로 `CAP 600` 은 관측 창을 넓힐 뿐이다.
동일 Guest 판정은 `pid` 단일 일치로 확정하지 않고 경과 시간·observer 종료 시각을 함께 본다
(API17 `boot_id` 사용 가능 여부는 **미검증**).


**Host ADB 키 부작용 (기록만, 미조치)**: `~/.android/adbkey`, `~/.android/adbkey.pub`
(`birth=2026-12-11 15:07:34`). RD-1 조사 중 `adb start-server`가 자동 생성. 기존 파일
수정·삭제는 없었고, 연구 sandbox는 `$OUT/home/.android/adbkey`를 별도 사용하므로 영향 없음.
**ADB 인증 키(전송 채널 인증)와 APK 서명 키(배포 서명)는 별개**이며, 서명 키는 무변경.
향후 개발 세션은 `HOME`을 전용으로 두어 host 홈 변경을 피한다(스크립트는 host `adb`를 쓰지 않음).

**차단 해소**: RD-3 통합 검증이 완료되어 `FILE_EXCHANGE_INTEGRATION=PASS`로 전환됐다.
Guest 실행 예산은 **1회 소진**(승인 상한)이었고 추가 실행은 하지 않았다. **실차 `NO_GO` 유지.**


**Git 사실 정정**: 세션 중 commit 3건은 **사용자 직접 수행**으로 확인됐다. `COMMIT_ORIGIN=USER_PERFORMED`, `AGENT_UNAUTHORIZED_COMMIT/PUSH=NOT_OBSERVED`, `GIT_RELATED_RESEARCH_BLOCKER=CLEARED`. **향후 에이전트 commit/push 금지 원칙은 유지**한다.

`OEM_APP_INSTALLATION=UNVERIFIED`, AM4 미달성, 실차 `NO_GO` 유지.

**RD-4A 부분 승인 및 원격 개발 환경 보류 (2026-12-11 사용자 판정)**

EXP-20261211-51 RD-4A를 **`PARTIALLY_APPROVED`** 로 판정했다.
정책·승인 게이트·세션 관리·MOCK 검증 성과는 **인정**하되,
**지속 개발 환경 구현 목표는 미달성**으로 기록한다.

| 항목 | 판정 |
|---|---|
| `RD4A_STATUS` | **`COMPLETED_WITH_LIMITATIONS`** |
| `RD4_PERSISTENCE_OBJECTIVE` | **`NOT_ACHIEVED`** |
| `V11_7_WRAPPER_PERSISTENCE` | **`NOT_AVAILABLE`** |
| `INDEPENDENT_DEV_ENV_PERSISTENCE` | **`UNVERIFIED`** |
| `SCREEN_ARTIFACT_INSPECTION` | **`IMPLEMENTED`** — 기존 증거 조회 기능 |
| `TAP_RESULT_INSPECTION` | **`IMPLEMENTED`** — 기존 증거 조회 기능 |
| `ON_DEMAND_SCREEN_CAPTURE` | **`NOT_IMPLEMENTED`** |
| `INTERACTIVE_REMOTE_INPUT` | **`NOT_IMPLEMENTED`** |
| `APK_HOT_REINSTALL` | **`NOT_IMPLEMENTED`** |
| `RD4B_STATUS` / `RD5_STATUS` | **`DEFERRED`** / **`DEFERRED`** |
| `REMOTE_DEV_ENV_RESEARCH` | **`PAUSED_WITH_LIMITATIONS`** |

**기록 정정 3건**

1. **발견 결함 수 3건 → 5건**으로 정정한다 — `ACTIONS` 배열 소실, `usage()` 헤더 소실,
   `sessions_outside_home` 오탐 FAIL, v11.6 경로 오기, GNU 전용 `stat -c`.
2. **`shot`·`tap`은 기존 증거 조회 기능**이다. 새 화면을 만들지 않고
   (`ON_DEMAND_SCREEN_CAPTURE=NOT_IMPLEMENTED`), 좌표 입력 통로도 없다
   (`INTERACTIVE_REMOTE_INPUT=NOT_IMPLEMENTED`).
3. **`stop`·`cleanup`의 MOCK 검증과 실제 Guest 검증을 구분**한다 — RD-4A에서 확인된 것은
   **MOCK 세션 기준**이며 실제 Guest 종료·정리는 **`UNVERIFIED`**다.

**v2는 제한적 구현 결과로 보존**하고 **RD-3 환경(`dev-session.v1.sh`)을 대체하지 않는다.**
추가 원격 개발 환경 구현 및 Guest 반복 시험은 **수행하지 않는다.**

## 17-b. K3 GT OEM 가상 테스트벤치로의 방향 전환 (2026-12-11)

**최우선 목표는 2020 국내 Stinger Gen5 Standard 순정 AVN에서 자체 APK 설치·실행**이다.
Root 확보는 필수 목표가 아니다. **Generic Android 에뮬레이터 구축은 중간 단계**이며,
독립적 에뮬레이터 개발이나 원격 개발 플랫폼 구축이 최종 목적이 아니다.
이제부터 BC250의 연구 목적은 **실제 OEM AVN 환경의 재현 및 자체 APK 호환성 평가**다.

> 아래는 **EXP-41·42·43**(K3 GT 정적 분석)과 **STG02**(TCC893x/QEMU) **기존 보고서만** 종합한 판정이다.
> **신규 Guest 0회, 신규 도구 0건, 다운로드 0건, 비용 0원.** 신규 분석 명령을 실행하지 않았다.

### 확보 자산

| 자산 | 값 | 상태 |
|---|---|---|
| `SYST_stock.img` | 676,331,520 B, mode `400` | **확보** (BC250 `research/k3-images-20261206/`) |
| `BIMG` / `RECO` / `BOOT` | 12,724,224 / 13,279,232 / 154,584 B | **확보** |
| `SNAP` / `SSNP` / `SNAP_120MiB` | 116,174,848 / 116,375,552 / 125,829,120 B | **확보** (구조만 확인) |
| K3 사용자 공간 | 93 APK / 92 ODEX, `/lib/hw` 18종, `/fonts` 48개 | **확보** |
| C457 커널 | Linux 3.1.10, commit `85915ec`, 25,549 files clean | **확보** |
| QEMU 11.1.3 | `qemu-system-arm` 92,325,192 B, GPG 검증 | **빌드 완료** |
| 국내 Stinger 순정 이미지 | `SYST`/`BIMG`/`RECO` | **`INCOMPLETE`** |
| TCC893x SoC 모델 | UART/GIC/timer/clock/DRAM 컨트롤러 | **`NOT_ACHIEVED`** |

### Q1 — OEM 전체 시스템 재현: **`VERY_LOW_FEASIBILITY`**

**CPU 명령어 호환성과 SoC·주변장치 호환성을 구분한다.**

| 계층 | 상태 |
|---|---|
| **CPU 명령어 호환성** | **`ACHIEVED`** — ARMv7 Cortex-A9, `smoke.elf` ELF 진입 `0x60000000` 실행 성공 |
| **QEMU machine 등록** | **`ACHIEVED`** — 단 `RAM 0x60000000`/64 MiB/MMIO `0x70000000`은 **연구용 값(실차 아님)** |
| **Linux boot protocol (r0/r1/r2/ATAG)** | **`NOT_ACHIEVED`** — ELF 경로는 `is_linux=0`이라 boot stub 미기록 |
| **TCC893x 커널 로딩 형식** | **`UNKNOWN`** — 추출 zImage가 표준 magic 위치에 없음 |
| **SoC 주변장치** | **`REQUIRED_NOT_IMPLEMENTED`** — TCC UART/GIC/timer/clock 레지스터 의미 미구현 |
| **주소 계층** | **`UNRESOLVED`** — `zreladdr 0x10008000` vs `PHYS_OFFSET 0x80000000` |
| **RAM 크기** | **`UNRESOLVED`** — 연구 config 2048 MB vs 실차 로그 1699 MB |
| **Mali/hwcomposer/eMMC/오디오/CAN** | **`REQUIRED_NOT_IMPLEMENTED`** |

> **CPU는 되고 SoC는 안 된다.** 남은 차단 요인은 **TCC893x 전용 machine 모델**과 **boot protocol
> 전달 경로**이며 **신규 QEMU 개발**을 요구한다. QEMU upstream에 Telechips machine 등록은
> **검토 범위에서 발견되지 않았다**(`NOT_FOUND_IN_SEARCH_SCOPE` — 부재 단정 아님).
> `B3-A1` 성공은 **연구 machine의 CPU·RAM·MMIO 경로만** 검증하며 **C457 커널 부팅·국내 AVN 재현과 무관**하다.

### Q2 — OEM 사용자 공간 재현: **`PARTIAL`**

Generic Android를 **비교 대상**으로 쓰는 것은 가능하나 **그 위에서 OEM 사용자 공간을 실행하는 것은 별개**다.

| 구성 요소 | 판정 |
|---|---|
| Bionic / ELF ABI | 이름 수준 **`SUPPORTED`** / 심볼·레이아웃 **`UNVERIFIED`** |
| init / Ramdisk | BIMG init 13 JAR 선언 확인 / 런타임 **`UNVERIFIED`** |
| Android Framework | 구조 **`CONFIRMED_REPORTED`** / 바이너리 동일성 **`UNVERIFIED`** |
| BOOTCLASSPATH | **13개, 순서까지 일치** — 가장 강한 공통점 |
| APK / ODEX | 포맷 계열 호환(DEX 035 ↔ ODEX 036) / 런타임 적재 **`UNVERIFIED`** |
| PackageManager | 설치 정책 **`UNKNOWN`** |
| LG IVI Framework | **OEM 전용** — `com.lge.ivi` 등 JAR 9종, Generic에 **부재** |
| OEM HAL | `/lib/hw` 18종(`tcc893x` + `default`) — **이름 공통, 구현 상이** |
| 그래픽 | `egl.cfg` `0 0 android` + `libGLES_android.so` **구성 정합** / 로딩 **`UNVERIFIED`** |
| 차량 하드웨어 | `libMzVrm`·Cortex-M3 MCU·eMMC 19파티션 — **`HARDWARE_DEPENDENT`** |

> **라이브러리 존재·파일 크기 유사성을 실행 호환성으로 일반화하지 않는다.**
> `libEGL.so` 269,188 B vs Generic 269,256 B의 68 B 차이는 근거가 아니다.
> `egl.cfg`의 `0 1 mali` 선언에도 **`libEGL_mali.so`는 부재** — `OEM_GPU_EMULATION_REQUIRED=UNKNOWN` 유지.

### Q3 — 자체 APK 설치·실행 최소 구성: **4단계 분리**

① 설치(`pm install`) — 서명 신뢰 정책 **`UNKNOWN`**
② 패키지 등록(PMS) — **`UNVERIFIED`**
③ Activity 실행(`am start`) — **`UNVERIFIED`**
④ Launcher 표시 — **`UNVERIFIED`** (순정 런처는 `AppDataEnum`+DB 고정 메뉴)
⑤ OEM 서비스 접근 — caller 권한 **`UNKNOWN`**

**정상 허용 설치 경로만** 연구한다(우회·서명 무력화 금지).

> **구조적 사실**: K3 앱 **92/93이 `classes.dex` 부재**(코드는 `/app/*.odex`),
> 유일한 dex 보유 앱 `Soundhound.apk`는 **`sharedUserId=android.uid.system`**.
> → `OEM_SELF_CONTAINED_CANDIDATE=NONE_IDENTIFIED`.
> **이는 자체 APK 목표의 장애가 아니다** — 자체 APK는 정상적으로 dex를 포함하며,
> 위 구조는 **OEM 빌드 산출물의 특성**이지 플랫폼 제약이 아니다(EXP-43 §6.5).
> `classes.dex` 부재를 **"설치 불가"로 단정하지 않는다.**

### Q4 — Stinger 적용성: **`CONDITIONAL`**

| 전이 가능 (비교 근거) | 전이 불가 |
|---|---|
| SW 계열·빌드 날짜·`STD_H` 일치 (`061.250114.STD_H`) | **K3 ↔ CK 바이너리 동일성 `UNVERIFIED`** — 배너 시각 **44초 차이** = 별도 빌드 |
| ARMv7 `armeabi-v7a`·API17·Android 4.2.2 | K3 정적 결과 → **Stinger 실행 호환성** |
| Linux `3.1.10-tcc`, GCC `4.6.x-google` | K3 설치 정책 → **Stinger 설치 정책**(`KR_*=UNKNOWN`) |
| Binder/ashmem/ext4, fstab **19/19** | K3 그래픽 구성 → **Stinger 그래픽**(`libEGL_mali` 부재) |
| 800×480 | K3 폰트 자산 → **Stinger 한글 렌더링**(별개 문제) |

> **SW 계열 일치는 비교 근거이지 이식성 근거가 아니다.** fstab 19/19는 **선언(파일)** vs
> **관측(런타임 로그)** 으로 증거 계층이 다르다.

### 접근 방식 비교와 권장안

| | A. 전체 에뮬레이션 | B. 사용자 공간 평가 | C. 구성 요소 정적 평가 |
|---|---|---|---|
| 난이도 | **매우 높음** | 높음 | **낮음** |
| 신규 도구 | **필요** | 불필요 | 불필요 |
| APK 목표 기여 | **간접**(필요조건 아님) | 중간 | **직접·최대** |
| 차단 요인 | SoC 모델 전무, 주소 계층 미해결 | HAL 부재 시 SF 실패, 실행 승인 필요 | 실행 판정 불가 |

**권장: `C_STATIC_FIRST`** — C를 주축으로, C가 막히는 지점에서만 B를 축소 착수.
**A는 독립 목표로 확대하지 않는다**(자체 APK 목표의 필요조건이 아니다).

### 다음 최소 검증 작업 (승인 요청, 실행 미승인)

| # | 작업 | Guest | 비용 |
|---|---|---|---|
| **N-1** | `aapt dump badging` — K3 APK의 `minSdk`/`targetSdk`/리소스 한정자 API17 해석 확인 | **0회** | **0원** |
| **N-2** | Bionic/ELF **심볼 수준** 대조 (BOOTCLASSPATH 13 JAR + 대표 `.so`) | **0회** | **0원** |
| **N-3** | 순정 런처 앱 표시 경로 정적 재확인 (`AllMenus` DB·`queryIntentActivities`) | **0회** | **0원** |
| **N-4** | PMS 설치 정책 정적 확인 (`services.odex` 서명 비교 경로) | **0회** | **0원** |
| **N-5** | (조건부) B 축소 — K3 `SYST` 부팅 가능성만 관측 | 1회 | 0원 — **별도 승인** |

> N-1~N-4는 **읽기 전용·기존 도구·Guest 0회·0원**이며, **기존 분석 반복이 아니라 특정 미확인 항목을
> 겨냥한 신규 분석**이다. **실행 승인은 하지 않는다.** 전제는 **BC250 접근 유지**.

### N-1~N-4 수행 결과 (2026-12-11, EXP-20261211-53 · `APPROVED_WITH_CORRECTIONS`)

| # | 결과 | 판정 (2차 정정 반영) |
|---|---|---|
| **N-1** | 대표 **3종(3/93)**(`Launcher2`·`Engineermode`·`Setting`) 모두 `sdkVersion 17`/`targetSdkVersion 17`, `Setting.apk`에 `mdpi-8inch` 43개 | **`API17_CONFIRMED`** (표본 한정) |
| **N-2** | **정의 심볼 이름 커버리지 2829/2830 = 99.96%**. `libc` 1220/1220 · `libm` 213/213 · `liblog` 24/24 · `libutils` 644/644 · `libbinder` 728/729. ABI 헤더 ELF32/ARM/EABI5/`0x5000000` 일치 | **`BIONIC_SYMBOL_COMPATIBILITY=STRONGLY_SUPPORTED`** |
| **N-3** | `BLOCKED`는 **BC250만 조회한 범위 오류**. `jadx-1.5.7`·`baksmali 2.5.2` 및 K3 Smali 자산 **보유 확인**. 해당 분석은 EXP-02·03·05에서 **이미 수행** | **`N-3_ANALYSIS_ASSETS=AVAILABLE`** (미실행) |
| **N-4** | **`PackageInstaller.apk` 0/93**, `INSTALL_PACKAGE` 처리자 0건. `pm`·`installd`·`DefaultContainerService`는 존재 | **`STANDARD_INSTALLER_UI=NOT_FOUND_IN_INSPECTED_SCOPE`** |

**N-2 결손 심볼(유일)**: `_ZN7android6Parcel14writeByteArrayEjPKh` — `Parcel::writeByteArray(uint, uchar const*)`.
**K3 `libc` 전용 15개**는 `tcc_memset16`·`getdents_avn`·`opendir2`/`readdir2`/`closedir2`·`SHA256_*` 5종·
`swapon`/`swapoff`·`amos_fork_handler` 계열로 **전부 추가이지 대체 아님**.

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

> **결론**: **`BIONIC_RUNTIME_BLOCKER=NOT_ESTABLISHED`** — Bionic이 차단 요인으로 확립되지 않았다.
> 단 **`NATIVE_RUNTIME_ABI_COMPATIBILITY=UNVERIFIED`** — 런타임 호환은 미검증이다.
> **정의 심볼 일치를 ABI 호환으로 일반화하지 않는다.**
> 남은 차단은 **SoC 모델(B-1)·HAL 18종(B-4)·`libEGL_mali.so` 부재(B-7)·설치 UI 부재(B-6)**.

### 다음 작업 (EXP-54 결과 반영)

| # | 작업 | Guest | 비용 | 승인 |
|---|---|---|---|---|
| ~~**N-7**~~ | ~~B-3 주소 계층(`zreladdr`·`PHYS_OFFSET`) 정적 조사~~ | — | — | **`CLOSED_DUPLICATE`** — EXP-54 §2 |
| ~~**N-11**~~ | ~~TCC893x TRM·데이터시트 자료 조사~~ | — | — | **`COMPLETED`** — EXP-54 §3 |
| ~~**N-12**~~ | ~~공개 TCC893x 트리 주소 계층 확인~~ — **읽기 전용** | **0회** | **0원** | **`COMPLETED`** / **`APPROVED_WITH_REQUIRED_CORRECTIONS`** |
| **N-12R** | **LK 적재·진입 ↔ ARM 압축 해제 경로 주소 불일치 확인** — **읽기 전용** | **0회** | **0원** | **`COMPLETED_WITH_LIMITATIONS`** / **`APPROVED_WITH_MINOR_CORRECTIONS`** — 위 「N-12R 승인 결과」절 |
| **N-12S** | `0x10008000` 물리 귀속 확정 — **읽기 전용** | **0회** | **0원** | **`DEFERRED`** — 기술적 불가 판정 아님 |
| **APK-1** | 국내 동일 빌드 자료 → **APK 설치 판정 전용 최소 파일 집합** 명세화 — 문서 작업 | **0회** | **0원** | **`COMPLETED_WITH_LIMITATIONS`** — 아래 「APK-1 결과」절 |
| **APK-2** | Tier 1 부분집합(`build.prop` + `permissions/*.xml`) 확보·검증 절차 명세화 — 문서 작업 | **0회** | **0원** | **`NOT_APPROVED`** — **사용자 승인 대기** |
| **N-9** | 국내 Stinger 동일 빌드 이미지 확보 — **별도 축(B)** | **0회** | **0원** | **별도 승인** |
| **N-5B** | B′ — **제한적 네이티브 런타임 호환성 시험** | **1~2회** | **0원** | **`NOT_APPROVED`** |
| **N-6** | B′용 `system.img` 사본 생성·`/lib` 5종 교체 | 0회 | 0원 | **`NOT_APPROVED`** |
| ~~N-8~~ | N-3 재개용 도구 확보 | — | — | **철회** — 이미 보유 |
| ~~N-5~~ | 구 K3 `SYST` 부팅 관측 | — | — | **`BLOCKED`** (승인 범위 밖) |

> **N-7은 중복으로 종료됐다.** STG02 §18·§29가 **동일 C457 소스**
> (`upstream/android_kernel_kia_tcc893x`, origin `C457/…`, 초기 커밋 `Initial Commit from Hyundai Mobis AVN4_1812`)로
> 주소 계층을 이미 분석했다. EXP-54의 추가 읽기 전용 확인(`io.c:45`에서 `0x10000000`=**Internal SRAM 1MB**,
> `zreladdr=0x10008000`이 그 창 **내부**, 커널 소스에 `0x10000000←DRAM` remap **없음**)도 결론을 변경하지 못했다.
> **N-12의 SRAM 해석도 리뷰에서 철회됐다**(§2 정정 참조). → **`KR_KERNEL_ADDRESS_LAYER=UNKNOWN` 유지**
> (`KERNEL_ADDRESS_DISCREPANCY=UNRESOLVED`). 참조 EVM 확인 사실은 **국내 AVN에 일반화할 수 없다**.
>
> **N-11 결과:** QEMU 공식 ARM machine 목록에 TCC **없음**, mainline Linux `mach-tcc8k` **부재**(v3.10~master),
> GitHub `qemu telechips` **0건**. 공개 TRM은 검색 범위 내 **부재**. TCC893x = **Cortex-A9 Dual**.
> 단, **공개 TCC893x Android SDK 트리 1건** 발견
> (`cvetaevvitaliy/tcc893x`, 3.07GB, **라이선스 없음**) — `EXISTS_UNVERIFIED`, clone·다운로드 안 함.
>
> **N-12 정정(EXP-54 사실 오류 2건):** ① 부트로더는 **U-Boot이 아니라 LK(Little Kernel)**다
> (`bootable/bootloader/lk`). ② 플랫폼은 **Android 4.4.2 / API 19**다. ③ 커널은 **Linux 3.4.35**
> (C457 로컬 트리는 **3.1.10**)로 **다른 릴리스 트레인**이다.
>
> **N-12 주소 계층 결과 (리뷰 정정 반영):** LK `target/tcc893x_evm/rules.mk`의
> **`BASE_ADDR=0x80000000`**, **`KERNEL_ADDR=0x80008000`**, **`TAGS_ADDR=0x80000100`**과
> `atags.c`의 ATAG_MEM base **`0x80000000`**은 **확인된 사실**이다
> → **`REFERENCE_LK_KERNEL_LOAD_ADDRESS=DOCUMENTED`**, **`REFERENCE_LK_ATAG_ADDRESS=DOCUMENTED`**(참조 EVM 한정).
> 커널 `Makefile.boot`의 **`zreladdr-y=0x10008000`**·**`params_phys-y=0x10000100`**도 확인된 사실이며,
> `CONFIG_AUTO_ZRELADDR`는 defconfig에 부재하다. **단 이는 소스 기재 상태일 뿐 제품 빌드 적용 증거가 아니다**
> (`CONFIG_AUTO_ZRELADDR_PRODUCT_BUILD=UNVERIFIED`).
> `zreladdr=0x10008000`과 `SRAM_DATA_BASE` 물리 대응값의 **수치 일치는 `CONFIRMED`**이나,
> **수치 일치는 기능적 동일성을 증명하지 않는다.** 일반적인 ARM Linux에서 `ZRELADDR`는 **압축 해제된 커널의
> 물리 배치 주소**를 뜻한다. **N-12의 "SRAM 스크래치 별칭" 해석은 철회**한다.
> **`KERNEL_ADDRESS_DISCREPANCY=UNRESOLVED`**, **`KERNEL_DECOMPRESSION_PATH=UNVERIFIED`**.
> LK 설정값·실제 이미지 적재 주소·실제 커널 진입 주소·압축 해제 목적지·최종 실행 주소는 **각각 별개 계층**이며
> 미확인이다. `BOARD_KERNEL_BASE`+`textofs-y`=`PHYS_OFFSET`+`TEXT_OFFSET` 일치는 **참조 SDK 내부 정합**이며,
> C457과의 상수 일치는 **공통 Telechips BSP 계통을 시사하는 증거**이지 **동일 소스 계통 확정이 아니다**.
> 대상 보드는 전부 **`*_evm` 참조보드**이며 **국내 AVN 보드 구성은 부재**하다
> → **`KR_KERNEL_ADDRESS_LAYER=UNKNOWN`** (상향 철회).
>
> **A는 현재 승인 범위에서 실행할 수 없다** — 신규 SoC 모델·boot protocol·HAL 대응이 **미승인**이다.
> **이것은 기술적 불가능의 입증이 아니며, 기술적 실행 가능성은 `미검증`이다**(3차 승인 §2).
>
> **B′는 제한적 네이티브 런타임 호환성 시험이다** — **전체 ABI 호환·OEM 정책·런처·IVI·부팅·
> 실차 설치를 검증하지 않는다.**
>
> **A/B 두 축은 독립·병행 가능하다.** **N-9는 A의 선행 조건이 아니며,
> N-9 확보로 SoC·HAL·부팅 문제가 해결되지 않는다.**
> **`NEXT_STEP_TYPE = READ_ONLY_SOURCE_REVIEW`** — 실행이 아니라 읽기 전용 소스 확인.
> → **정정(2026-12-11, N-12R 리뷰 §5):** 위 값은 **당시 스냅샷**이다. 현재 값은
> **`NEXT_STEP_TYPE = APK_INSTALL_PATH_PRIORITY`**, **`RECOMMENDED_NEXT_TASK = APK-1`**(미승인),
> **`TCC893X_BOOT_CHAIN_RESEARCH = PAUSED`**다. 위 「N-12R 승인 결과」절 참조.
> → **갱신(2026-12-11, APK-1 완료):** **`APK-1 = COMPLETED_WITH_LIMITATIONS`**,
> **`RECOMMENDED_NEXT_TASK = APK-2`**(`NOT_APPROVED`, 사용자 승인 대기). 아래 「APK-1 결과」절 참조.

### N-12 리뷰 정정 및 N-12R 재정의 (2026-12-11, `APPROVED_WITH_REQUIRED_CORRECTIONS`)

**승인된 결과** — 공개 SDK의 Android **4.4.2/API 19**, Linux **3.4.35**, 부트로더 **LK**(기존 U-Boot 표기 정정),
Telechips **EVM 참조보드** 식별, C457과의 **공통 BSP 상수**, LK의 커널 적재·ATAG 설정값, 출처·구성 요소별 라이선스,
EXP-54 사실 오류 정정, 안전 제한 준수.

**정정 요구 — 다음 N-12 결론은 승인되지 않았다.**

| # | 철회한 N-12 결론 | 정정 후 |
|---|---|---|
| 1 | `zreladdr=0x10008000`이 SRAM 스크래치 영역을 의미 | **철회.** `ZRELADDR`는 일반적으로 **압축 해제된 커널의 물리 배치 주소** |
| 2 | `ZRELADDR` ↔ `KERNEL_ADDR` 주소 불일치가 해결됨 | **철회.** `KERNEL_ADDRESS_DISCREPANCY=UNRESOLVED` |
| 3 | 이를 근거로 `KR_KERNEL_ADDRESS_LAYER` 상향 | **철회.** `KR_KERNEL_ADDRESS_LAYER=UNKNOWN` |

> **확인된 사실과 증명되지 않은 것의 구분:**
> `SRAM_DATA_BASE` 물리 대응 주소와 `ZRELADDR`의 **수치 일치는 확인된 사실**이나,
> 두 값의 **기능적 동일성을 증명하지 않는다**(`ZRELADDR_SRAM_NUMERIC_OVERLAP=CONFIRMED`).
>
> **구분해야 하는 5개 계층** — ① LK 설정값 ② 실제 이미지 적재 주소 ③ 실제 커널 진입 주소
> ④ 압축 해제 목적지 ⑤ 최종 커널 실행 주소. 현재 **①만 참조 EVM 소스로 확인**되었고 ②~⑤는 **미확인**이다.
>
> `CONFIG_AUTO_ZRELADDR`의 **실제 제품 빌드 적용 여부도 `UNVERIFIED`**로 유지한다
> (defconfig 부재는 SDK 소스에 기재된 상태일 뿐이다).
>
> **공통 상수 일치의 의미 한정:** C457과 참조 SDK의 상수 일치는 **공통 Telechips BSP 계통을 시사하는 증거**이며
> **동일 소스 계통의 확정 근거가 아니다**(`BSP_LINEAGE_RELATION=COMMON_TELECHIPS_BSP_SUGGESTED`).

**N-12R — 재정의된 범위 (2026-12-11 실행 완료 · `COMPLETED_WITH_LIMITATIONS` · `APPROVED_WITH_MINOR_CORRECTIONS`)**

- **목적:** 공개 Telechips 참조 SDK의 **LK 커널 적재·진입 경로**와 **ARM 커널 압축 해제 경로** 사이의
  주소 불일치를 설명할 수 있는지 확인한다.
- **조사 대상 7항:** ① `boot_linux_from_storage()` 및 실제 호출 함수 ② boot image header의
  `kernel_addr`·`tags_addr` 처리 ③ 커널 이미지 복사 및 실제 진입 주소 ④ r0/r1/r2·machine type 전달 경로
  ⑤ `arch/arm/boot/compressed/head.S`의 `ZRELADDR` 사용 경로 ⑥ Telechips 전용 압축 해제 코드·주소 재정의 존재 여부
  ⑦ 실제 빌드 설정에서 `AUTO_ZRELADDR`·주소 관련 설정 변경 여부.
- **제약:** **공개 소스 읽기 전용 조회 한정**. 참조 SDK 사실을 **국내 AVN에 일반화하지 않는다**.
  불일치가 해결되지 않으면 **`UNRESOLVED` 유지**, 추정으로 결론을 채우지 않는다.
- **실행 결과 (2026-12-11):** 7항 전부 소스 원문 확인. `m805_893x_defconfig`에 `CONFIG_AUTO_ZRELADDR`
  **부재**(→ `Makefile.boot`의 `zreladdr-y=0x10008000` 사용 경로), LK `force=0` 경로가 `hdr->kernel_addr`
  (`0x80008000`)를 그대로 사용함을 확인. **불일치는 `UNRESOLVED` 유지.**
  상세·정정은 위 「N-12R 승인 결과」절 및 `private-research/EXP-20261211-55_…md` §10·§11.
- **이후:** **N-12R 이후 QEMU 구현 연구는 자동으로 진행하지 않는다.** `N12S=DEFERRED`,
  `TCC893X_BOOT_CHAIN_RESEARCH=PAUSED`, `NEW_QEMU_IMPLEMENTATION=NOT_APPROVED`.

**프로젝트 우선순위 재확인 (리뷰 §5)**

최종 목표는 **2020년식 국내 Stinger Gen5 Standard 순정 AVN에서 자체 제작 APK를 설치·실행**하는 것이다.
**Root·LK·QEMU·커널 분석·SoC 에뮬레이션은 수단이며 독립적 최종 목표가 아니다.**
Root 없이 설치 가능한 경로가 확인되면 **해당 경로를 우선**한다.
**국내 동일 빌드 시스템 자료·OEM PackageManager·설치 권한·APK 서명 정책·기존 Gen5 설치 성공 사례**를
**높은 우선순위로 유지**한다.

### N-12R 승인 결과 및 APK 설치 경로 우선순위 전환 (2026-12-11, `APPROVED_WITH_MINOR_CORRECTIONS`)

**N12R_RESULT=`COMPLETED_WITH_LIMITATIONS` / N12R_REVIEW=`APPROVED_WITH_MINOR_CORRECTIONS`.**
공개 Telechips 참조 SDK의 LK 진입 경로(`force=0` → `r0=0`/`r1=machtype`/`r2=tags_phys`),
boot image header 처리(`hdr->kernel_addr` 그대로 사용), ARM boot protocol,
`compressed/head.S`의 ZRELADDR 경로, `AUTO_ZRELADDR` 부재를 **소스 원문으로 확인**했고 승인됐다.
**주소 불일치를 `UNRESOLVED`로 유지한 판단도 승인**됐다.
감사 기록: `private-research/EXP-20261211-55_N12R_LK_KERNEL_ADDRESS_PATH.md` §10·§11 (Git 제외).

**필수 정정 5건 (A~E)** — 아래는 §17 N-12R 재정의 절과 §17 앞 주소 계층 주석에 **우선 적용**한다.

| # | 정정 전 | 정정 후 |
|---|---|---|
| **A** | ①LK 설정값·②적재 경로·③진입 경로의 정합을 **주소 확정**으로 서술 | **소스 수준 정합만 확인.** 실제 제품 이미지·실행 증거가 없으므로 **실제 적재·진입 주소를 확정하지 않는다.** boot image header **기본값 ≠ 제품 이미지 헤더 값**. `PA()` 변환·`force` 분기는 **소스 경로 확인**이지 실기기 확인 아님 |
| **B** | ⑥ `NOT_FOUND (부재 확인)` | **`TELECHIPS_DECOMPRESSOR_OVERRIDE=NOT_FOUND_IN_SCOPE`** — 문자열·제한 소스 확인만으로 벤더 수정·간접 오버라이드 **부재를 입증하지 않는다** |
| **C** | `io.c` **1MB 매핑**과 `SRAM_TOTAL_SIZE` **64KB**를 혼용 | **구분한다.** 두 값만으로 **실제 물리 SRAM 용량·부팅 시 주소 귀속을 확정하지 않는다** |
| **D** | "DRAM alias 또는 runtime remap이 **반드시 존재**" | **철회.** **`DRAM_ALIAS_OR_REMAP=UNVERIFIED`**, **`REFERENCE_SDK_BOOTABILITY=UNVERIFIED`** |
| **E** | "국내 `boot.img` 헤더 1개로 **실제 적재·진입 주소를 직접 확인**" | **정정.** 헤더로는 **선언된 커널·RAMDisk·ATAGS 주소**까지만 확인 가능 |

**N-12S 및 에뮬레이션 연구 보류** — 기술적 불가능 판정이 아니다(`TECHNICAL_IMPOSSIBILITY_PROVEN=NONE_FOUND` 유지).

```
N12S=DEFERRED
TCC893X_BOOT_CHAIN_RESEARCH=PAUSED
NEW_QEMU_IMPLEMENTATION=NOT_APPROVED
```

재개 검토 조건: 신규 국내 `boot.img`·부트로더·실제 제품 빌드 설정·검증 가능한 하드웨어 명세,
또는 기존 결론을 변경할 신규 증거 확보 시에만.

**APK 설치 경로 우선순위 전환 — 기존 문서 대조 점검 (신규 조회 0건)**

최우선 축을 **APK 설치 경로 확보**로 전환한다. 부트 체인·QEMU·커널 분석은 **수단**이며 독립 목표가 아니다.
이번 점검은 기존 문서·자료 **대조에 한정**했고, 신규 다운로드·외부 조회·코드 구현·Guest 실행·신규 작업 ID는 **전부 0**이다.
이미 완료한 정적 분석은 **반복하지 않았다**. 상태값은 **변경하지 않았다**(기존 기재 그대로).

| 점검 항목 | 기존 기재 상태 |
|---|---|
| 국내 동일 빌드 시스템 자료 | **`INCOMPLETE`** — `SYST`/`BIMG`/`RECO` 원본 미확보 (ROADMAP `:467`) |
| OEM PackageManager·PackageInstaller | `STANDARD_INSTALLER_UI=NOT_FOUND_IN_INSPECTED_SCOPE`, `PackageInstaller.apk` **0/93**, `INSTALL_PACKAGE` 처리자 **0건**, PMS 런타임 `UNVERIFIED` |
| 설치 권한·서명 신뢰 정책 | `KR_SIGNATURE_TRUST_POLICY=UNKNOWN`; K3 **LGE self-signed**(AOSP testkey 불일치); `K3_APK_INSTALL_POLICY=UNVERIFIED` |
| Gen5 Engineering Mode·설치 사례 | Engineering Mode `CONFIRMED_ON_VEHICLE`; **국내 APK 설치 성공 사례 `NOT_CONFIRMED`**; Veloster 최초 설치 `UNVERIFIED`; i30는 USB **갱신**(최초 설치 아님) |
| K3 ↔ 국내 비교 가능성 | `K3_GT_USERSPACE_STATIC_COMPARISON=PARTIAL`, `K3_GT_OEM_FULL_REPRODUCTION=VERY_LOW_FEASIBILITY`; 바이너리 동일성 `UNVERIFIED`(배너 44초 차이 = 별도 빌드); 공유 플랫폼은 **가설** |
| OEM 호환성 최소 자료 | `BIONIC_SYMBOL_COMPATIBILITY=STRONGLY_SUPPORTED`(99.96%, 2829/2830), 결손 `libbinder` 1건; `OEM_RUNTIME_COMPATIBILITY=UNVERIFIED` |
| Root 없는 설치 경로 | **`NOT_CONFIRMED`** — `AM1=NOT_ACHIEVED`, `AUTHORIZED_APK_INSTALLATION_PATH=UNVERIFIED` |

**미해결 8항 — 기존 자료로 해결 가능 / 신규 증거 필요**

| 구분 | 항목 |
|---|---|
| **기존 자료로 일부 해결 가능** (재분석은 **별도 승인**) | ① K3 `Setting`/`EngineerMode`의 설치 진입점·권한 선언 대조 (`N-3_ANALYSIS_ASSETS=AVAILABLE`) ② `mdpi-8inch` 비표준 한정자 여부 ③ 국내 로그의 설치 시도 흔적 재대조(신규 로그 없이는 한계) |
| **신규 증거 필요** | ④ 국내 `KR_SIGNATURE_TRUST_POLICY` 실값 ⑤ 국내 최초 설치 경로 실재 ⑥ 국내 `KR_ADB_ACCESS_POLICY` ⑦ 설치 후 실행 진입점(`KR_APPLICATION_LAUNCH_PATH=NOT_CONFIRMED`) ⑧ `libbinder` 결손 심볼 런타임 영향(`N-5B=NOT_APPROVED`) |

> **핵심 판단:** ⑦·⑧을 제외한 대부분의 미해결 항목이 **"국내 동일 빌드 시스템 자료" 1건에 수렴**한다.
> APK 설치 축의 실질 병목은 **기술 난이도가 아니라 국내 자료 확보**이며, 부트 체인 연구(`PAUSED`)와 **독립**이다.

**APK-1 결과 (2026-12-11, `COMPLETED_WITH_LIMITATIONS` / REVISION #1 반영)**

문서 작업. **신규 조회 0 · 다운로드 0 · 역분해 0 · 도구 0 · Guest 0 · 비용 0원.**
감사 기록: `private-research/APK-1_MINIMUM_EVIDENCE_SPEC.md` (Git 제외, 704줄).

> **⚠ REVISION #1 (2026-12-11 사용자 리뷰) — 아래 표의 원 판정 2건이 정정됐다.**
> ① ~~"시스템 파티션 계열 12종 **전부** `NOT_ACQUIRED`"~~ → **KR 한정**이다.
> **K3 GT에는 Tier 1 5종이 실재**했고 **SHA-256까지 기록**됐으며 **로컬 Mac에서 제거**됐다(원본은 BC250).
> ② ~~"Tier 1 5종 상호 분리 불가"~~ → **`services.odex` 완전 deodex 전제에 한정**된다.
> 개별 파일 확보·정적 분석은 `PARTIAL_FILE_ACQUISITION=VALID` / `PARTIAL_STATIC_ANALYSIS=VALID`다.
> ③ `upgrade.lgk`는 **외부 `ACQUIRED` / 내부 페이로드 `UNVERIFIED`**로 분리한다(부재 단정 철회).
> ④ **`APK-2 = NOT_APPROVED`** — 승인 전 착수 금지, **신규 확보 절차 문서 미작성**.

| 점검 | 결과 |
|---|---|
| 승인 §4 후보 12종 중복 | **9종은 기존 문서에 이미 존재** → 새 목록을 만들지 않고 8항목 판정 기준·Tier·매핑만 부여 |
| 신규 기여 | `/system/etc/permissions/` **독립 항목화**, `installd` **요청 목록 편입**, `adbd` **Tier 3 편입** |
| **보유 자산 실태 (정정)** | **KR**: 시스템 파티션 계열 12종 **전부 `NOT_ACQUIRED`**. **K3 GT**: `SYST_stock.img` 676,331,520 B(`a3af1865…`)·`selected/framework/` 81항목 **실재, BC250 원본 보관, 로컬 제거**(102항목·1,807,711,635 B). `manifest/*_inventory.json`은 **SD 업데이트 패키지** 인벤토리(`.sgt/.mpdz/.scr/.bin`), `firmware/` **실물 0개**, `EXP-20261206-11` 884 smali는 **Generic API17** 표본 |
| Tier 1 최소 집합 | `build.prop` + `permissions/*.xml` + `services.jar`+`.odex` + `framework.jar`+`.odex` + `core/ext.jar`+`.odex` — **5종 묶음 1건**. **완전 deodex에는 상호 필요**하나 **개별 확보·분석은 유효** |
| **파일로 닫히지 않는 항목** | **⑦ 앱 실행 진입점 · ⑧ `libbinder` 런타임 영향** → **실행 검증 전용**. 「시스템 이미지 하나로 모든 문제 해결」 단정 금지 |

**다음 작업 — `APK-2 = NOT_APPROVED` (보류, 미착수)**

Tier 1 부분집합(`build.prop` + `/system/etc/permissions/*.xml`) 확보·검증 절차 명세화는 **후보로만 유지**한다.
**승인 §6에 따라 신규 자료 확보 절차 문서를 작성하지 않았다.** 확보 용이성과 **설치 정책 판정 기여도는 별개**이며,
이 2종은 **선언 계층만** 열고 **구현 계층(②⑥)은 열지 않는다**. **자동 착수하지 않는다.**

### B-MIN-2 — zygote 기동 확인 (2026-12-12, 실측 Guest 1회)

B-MIN-1의 **관측 공백**을 제거하고 zygote 기동 여부만 확인한 최소 시험. **Phase A(정적, Guest 0회)** 조건 충족 후 **Guest 1회**(600 s, `rc=124` 상한) 실행. 재시도 없음.

**§2 정정 확정 (B-MIN-1 주장 반증)**

| 항목 | B-MIN-1 주장 | B-MIN-2 실측 |
|---|---|---|
| OEM `BOOTCLASSPATH` | 37 JAR | **13 JAR** (10 + `com.lge.ivi.jar`·`framework2.jar`·`javax.obex.jar`) — **철회** |
| `service zygote` 계약 | 불일치 | Generic/OEM **바이트 동일** — **불일치 없음** |
| `zygote` 바이너리 부재 | OEM 결함 | **양쪽 모두 부재** = API17 정상 구조(`app_process --zygote`) |
| zygote 로그 0건 | 미기동 증거 | **관측 채널 부재**(`console` 플래그 없음 + `loglevel 3` + `qemud` 부재로 `-logcat` 불능) |
| 실패 원인 | 런타임 계약 불일치 | **`UNVERIFIED` → zygote 실패 아님** |

**userdata 원본 보존**: inode `213275`, `links=3`, mtime **2018-07-04 불변**. `-initdata`(RO seed) + `-data`(workspace 사본) 구조 → 동결 원본 무기록. `INPUT_HASHES_MATCH` + `INPUTS_IDENTICAL`(7 파일, userdata 포함).

**최소 변경 2건** — `ramdisk/init.rc:40` BOOTCLASSPATH 10→13(OEM 선언 근거), `ramdisk/init.rc:28` `loglevel 3`→`7`(§6 관측 최소 설정). 하네스는 **순수 추가 53줄**(Z 관측 블록), QEMU argv·격리·cgroup·watchdog **바이트 동일**.

**관측 결과 — zygote는 실제로 기동·실행된다**

| 항목 | 값 |
|---|---|
| `init.svc.zygote` | **`running`** |
| `ps` zygote | **생존** (`pid 721`, VSIZE 11,204 KiB / RSS 4,472 KiB) |
| `starting 'zygote'` | **121회**, `/dev/socket/zygote` 생성 **121회** |
| `system_server` / `sys.boot_completed` | **미기동 / 비어 있음** |

**반복 종료와 재시작의 관측 관계**: `SIGSEGV(0x0b)` **240** = `surfaceflinger` 120 + `media` 120, `SIGKILL(0x09)` **120** = zygote.
`surfaceflinger`가 120회 SIGSEGV로 종료된 것이 관측됐고, 같은 구간에서 init `onrestart restart zygote`가 발동해 zygote가 강제 재시작됐다. **zygote에서 SIGSEGV가 발생한 관측은 없다.**
단, 두 서비스의 **신호 종류·횟수가 같다는 사실은 공통 원인의 증거가 아니다**.

**관측된 최초 실패 지점**: **`surfaceflinger` 초기화 SIGSEGV(120회)** — zygote 프로세스 기동 이후 단계.
**`surfaceflinger`가 `system_server` 미기동의 유일한 원인이라고 확정하지 않는다.**

| 상태 | 값 |
|---|---|
| `B_MIN_2` | **`COMPLETED_WITH_LIMITATIONS`** |
| `B_MIN_2_REVIEW` | **`APPROVED_WITH_REQUIRED_CORRECTIONS`** |
| `B_MIN_2_EXECUTED` | **`YES`** (Guest 1회, `rc=124`) |
| `B_MIN_2_ZYGOTE_SERVICE` | **`RUNNING`** |
| `B_MIN_2_ZYGOTE_PROCESS` | **`ALIVE`** |
| `B_MIN_2_ZYGOTE_PROCESS_EXECUTION` | **`ACHIEVED`** |
| `B_MIN_2_ZYGOTE_SOCKET` | **`CREATED`** |
| `B_MIN_2_SYSTEM_SERVER` | **`NOT_STARTED`** |
| `B_MIN_2_FRAMEWORK_BOOT` | **`NOT_DEMONSTRATED`** |
| `B_MIN_2_FIRST_FAILURE` | **`SURFACEFLINGER_SIGSEGV`** |
| `B_MIN_1_ZYGOTE_RUNTIME_STATE` | **`UNKNOWN`** |
| `B_MIN_1_OBSERVABILITY_LIMITATION` | **`CONFIRMED`** |
| `ZYGOTE_SERVICE_DECLARATION_MISMATCH` | **`REFUTED`** |
| `ZYGOTE_STARTUP_FAILURE_CAUSE` | **`REFUTED_BY_B_MIN_2`** |
| `BOOTCLASSPATH_CHANGE_RUNTIME_IMPACT` | **`UNVERIFIED`** |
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
| `B_L2_REACHABILITY` | **`LOW`** (유지 — zygote 단독 기동은 L2 완료 아님) |
| `SELF_SIGNED_APK_INSTALLABILITY` | **`NOT_DETERMINED`** (유지) |
| `TRACK_B_TO_DOMESTIC_APPLICABILITY` | **`UNVERIFIED`** (유지) |
| `OEM_INSTALL_POLICY_RUNTIME` | **`UNVERIFIED`** |

**디스크 사용량 검토 (리뷰 §3)**: 논리 **21 GiB** vs 실할당 **2.9 GiB** vs **신규 할당 243.5 MiB**(`links=1` 고유 inode). `userdata.img`(2 GiB, `links=3`)·`system.img`(645 MiB, `links=2`)·`kernel-qemu`(`links=2`)는 **동결 원본과 동일 inode의 하드링크**이므로 신규 할당이 아니다. 임시 상한 `TMP_CAP_BYTES=134217728`(128 MiB)는 초과 중단 로직이며 **실행 중 피크 사용량은 `UNKNOWN`**. **상한(2 GiB) 초과는 확인되지 않았고 위반 기록도 없다.** 원본·증거 삭제로 사용량을 맞추지 않았다.

> **일반화 금지**: ① **zygote 기동 ≠ OEM Framework 부팅**(`system_server`·PMS 미기동). ② 여전히 **Generic Kernel + K3 SYST 혼합**이며 순정 AVN 실행이 아니다. ③ **설치 정책·서명 검사 미검증**. ④ `surfaceflinger` 실패 원인은 B-MIN-2 범위 밖 `UNVERIFIED`. ⑤ Guest ADB 응답(`koecn`/`TCC893X_EVM`)은 **혼합 환경 관측값**이며 TCC893x 하드웨어 에뮬레이션 성공이 아니다. ⑥ **zygote 소켓 생성 ≠ Dalvik VM 초기화 완료**. ⑦ 두 서비스의 **동일 신호/횟수를 공통 원인으로 해석하지 않는다**. ⑧ `surfaceflinger`를 `system_server` 미기동의 **유일 원인으로 확정하지 않는다**. ⑨ **BOOTCLASSPATH 변경 기여도 미확정**(`loglevel` 동시 변경).

**다음 최소 시험 후보 (미실행, 승인 대기)**: `B-MIN-3` — `surfaceflinger`·`media` SIGSEGV 원인 조사. 기존 B-MIN-2 산출물(`dmesg`·tombstone) **정적 분석 우선**, 신규 Guest 필요 시 별도 승인.

### 동결 유지

`SUCCESS_BASELINE.md`, `AVN_SHELL_SUCCESS_BASELINE.md`, `v11.6`/`v11.7`,
`dev-session.v1.sh`/`v2.sh`, Hello Stinger APK, AVN Shell APK, 개발 서명 키, Host ADB 키,
기존 실행 증거·MANIFEST — **전부 동결**. **기존 QEMU·하네스 수정 0줄.**

| 항목 | 값 |
|---|---|
| `GENERIC_ARM_CPU_EMULATION` | **`VALIDATED`** (유지) |
| `TCC893X_KERNEL_EARLY_EXECUTION` | **`PARTIAL`** (유지) |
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
| `AM3` / `AM4` | **`COMPLETED`** / **`NOT_ACHIEVED`** (유지) |
| `OEM_RUNTIME_COMPATIBILITY` | **`UNVERIFIED`** (유지 — 실행 0회) |
| `K3_GT_OEM_FULL_REPRODUCTION` | **`VERY_LOW_FEASIBILITY`** |
| `K3_GT_USERSPACE_STATIC_COMPARISON` | **`PARTIAL`** |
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
| **`N7_RESULT`** | **`CLOSED_DUPLICATE`** ← EXP-54 |
| **`N12_RESULT`** | **`COMPLETED`** ← N-12 |
| **`N12_REVIEW`** | **`APPROVED_WITH_REQUIRED_CORRECTIONS`** ← 리뷰 |
| **`N12R_RESULT`** | **`COMPLETED_WITH_LIMITATIONS`** ← N-12R 리뷰 §3 |
| **`N12R_REVIEW`** | **`APPROVED_WITH_MINOR_CORRECTIONS`** ← N-12R 리뷰 §1 |
| **`N12S`** | **`DEFERRED`** — 기술적 불가 판정 아님 ← N-12R 리뷰 §4 |
| **`TCC893X_BOOT_CHAIN_RESEARCH`** | **`PAUSED`** ← N-12R 리뷰 §4 |
| **`NEW_QEMU_IMPLEMENTATION`** | **`NOT_APPROVED`** ← N-12R 리뷰 §4 |
| **`REFERENCE_LK_KERNEL_LOAD_ADDRESS`** | **`DOCUMENTED`** — `KERNEL_ADDR=0x80008000` (참조 EVM **소스** 한정) ← N-12R §10.1 |
| **`REFERENCE_LK_ATAG_ADDRESS`** | **`DOCUMENTED`** — `TAGS_ADDR=0x80000100` / ATAG_MEM base `0x80000000` ← N-12R §10.1 |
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
| **`CONFIG_AUTO_ZRELADDR_PRODUCT_BUILD`** | **`UNVERIFIED`** — defconfig 부재는 소스 기재 상태일 뿐 ← 리뷰 §2 |
| **`KR_KERNEL_ADDRESS_LAYER`** | **`UNKNOWN`** — N-12 `PARTIALLY_RESOLVED` 상향 **철회** ← 리뷰 §3 |
| **`BSP_LINEAGE_RELATION`** | **`COMMON_TELECHIPS_BSP_SUGGESTED`** — 상수 일치는 시사 증거, **동일 소스 확정 아님** ← 리뷰 §1 |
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
| **`TCC893X_TRM_PUBLIC`** | **`NOT_FOUND_IN_SCOPE`** ← EXP-54 |
| `VEHICLE_*` | **`NO_GO`** (유지) |
| `EXP-54` Guest / 도구 / 다운로드 / 비용 | **0회 / 0건 / 0건 / 0원** |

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
| E08 cvetaevvitaliy | [TCC893X SDK](https://github.com/cvetaevvitaliy/tcc893x) | 공개 SDK 비교; **동일 제품 소스 아님**. **N-12 확인: 부트로더는 LK(MIT)**, SDK는 **Android 4.4.2/API 19**, 커널 **3.4.35**, 보드는 **`*_evm` 참조보드 전용**. repo `license: null`(구성 요소별 LK MIT / kernel·device GPL-2.0·Apache-2.0). **리뷰 정정: `zreladdr`의 SRAM 해석 철회, `KERNEL_ADDRESS_DISCREPANCY=UNRESOLVED`**. 출처 진위·커밋 `f0134504`(2022-08-14 `"upload"`)만 확인, 원저작자 계보 `UNKNOWN` |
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

**N-12 재현 정보 (E08, 2026-12-11)** — **로컬 사본 없음.** clone·다운로드·빌드·실행 **0건**이며, 모든 확인은 웹 API·원문 텍스트 조회로만 이루어졌다. 따라서 **N-12 결과는 로컬 아티팩트로 재현되지 않는다.**

| 항목 | 값 |
|---|---|
| 저장소 | `https://github.com/cvetaevvitaliy/tcc893x` |
| 고정 커밋 | **`f0134504`** — 2022-08-14, 메시지 **`"upload"`**, `verified: false` |
| 브랜치 | **`master` 단일** |
| 크기 / 라이선스 | `3076607` KB (≈3.07 GB) / repo `license: null` |
| 확인 경로 | `api.github.com/repos/cvetaevvitaliy/tcc893x`(+`/commits`, `/branches`, `/contents/…`), `raw.githubusercontent.com/…/master/…` |
| 확인한 소스 | `build/core/version_defaults.mk`, `kernel/Makefile`, `kernel/arch/arm/mach-tcc893x/{Makefile.boot,io.c,include/mach/{memory.h,sram_map.h}}`, `bootable/bootloader/lk/{target/tcc893x_evm/{rules.mk,atags.c},LICENSE}`, `device/telechips/{m805_893x/*,tcc893x-common/BoardConfigCommon.mk}` |
| 미확인 | 원저작자 계보, 원본 배포처, 제3자 재업로드 여부 → **`SOURCE_PROVENANCE_AUTHENTICITY=UNKNOWN`** |

**공개 목록에서 제외한 자료 (2026-12-04)**: 외부 연구자 보고서 1건을 내부 검토 전용으로 접수했다. `PUBLICATION_PERMISSION: UNKNOWN`이므로 **원문·URL·보호 정책·비공개 기술 상세는 본 공개 목록과 `docs/`에 기록하지 않으며**, 위 표에도 Evidence ID를 부여하지 않는다. 해당 자료에서 유래한 주장은 `RESEARCHER_REPORTED / COMPARISON_ONLY`이며 독립 재현하지 않았다. 이번 반영은 **우리 자체 증거로 확인된 항목**(LGK 말미 구조 영역, cmdline `bootparts`)에 한정한다.

## 19. 최종 인계 조건

새 연구자는 자체 개발 APK의 국내 순정 AVN 설치·실행을 우선한다. Root는 필요할 때 검토한다. 연구 규칙과 승인 체계는 [AGENTS.md](../AGENTS.md)를 따른다. 비교 플랫폼과 국내 근거, 직접 관측과 보고·가설을 구분한다. 기존 근거와 Git 제외 자료를 보존하고, 비공개 자료를 외부에 전달하지 않는다. 현재 보류된 조사는 신규 증거 없이 반복하지 않는다.

### 신규 세션 시작 지시 (2026-12-11 기준)

1. **이 문서를 먼저 읽는다.** `ROADMAP.md` §6·§8과 이 문서 §17이 **동일 상태값**을 담고 있는지 대조한다. 모순이 있으면 이 문서(리뷰 정정 반영본)를 기준으로 ROADMAP을 정정한다.
2. **최우선 축은 APK 설치 경로다** — 국내 동일 빌드 시스템 자료, OEM PackageManager 동작, 설치 권한, APK 서명 정책, 기존 Gen5 설치 성공 사례. Root·LK·QEMU·커널 분석은 **수단**이며 독립 목표가 아니다.
3. **최우선 축은 APK 설치 경로다** — 국내 동일 빌드 시스템 자료, OEM PackageManager 동작, 설치 권한, APK 서명 정책, 기존 Gen5 설치 성공 사례. Root·LK·QEMU·커널 분석은 **수단**이며 독립 목표가 아니다.
4. **`KERNEL_ADDRESS_DISCREPANCY`는 `UNRESOLVED` / `KR_KERNEL_ADDRESS_LAYER`는 `UNKNOWN`으로 유지한다.** 이를 **추정으로 채우지 않는다.** N-12R은 **2026-12-11 완료**됐고(`COMPLETED_WITH_LIMITATIONS` / `APPROVED_WITH_MINOR_CORRECTIONS`) 결론을 변경하지 못했다.
5. **`N12S=DEFERRED`, `TCC893X_BOOT_CHAIN_RESEARCH=PAUSED`, `NEW_QEMU_IMPLEMENTATION=NOT_APPROVED`.** 기술적 불가능 판정이 아니다. 재개는 신규 국내 `boot.img`·부트로더·제품 빌드 설정·검증 가능한 하드웨어 명세·기존 결론을 변경할 신규 증거 확보 시에만 검토한다. **QEMU 구현 연구로 자동 진행하지 않는다.**
6. **국내 동일 빌드 이미지 확보(N-9)는 별도 축·별도 승인**이다. 부트 체인 연구의 선행 조건이 아니며, 확보해도 SoC·HAL·부팅 문제가 해결되지 않는다.
7. **동결 자산을 건드리지 않는다** — `SUCCESS_BASELINE.md`, `AVN_SHELL_SUCCESS_BASELINE.md`, `v11.6`/`v11.7`, `dev-session.*.sh`, Hello Stinger APK, AVN Shell APK, 서명 키, 기존 실행 증거·MANIFEST.
8. **`EXP-20261211-54`·`EXP-20261211-55`는 Git 제외(`private-research/`) 상태**이며 로컬 감사 추적용이다. Git만으로 복원된다고 가정하지 않는다.

**미해결 사항 요약**

```
KERNEL_ADDRESS_DISCREPANCY        = UNRESOLVED
KERNEL_DECOMPRESSION_PATH         = UNVERIFIED
KR_KERNEL_ADDRESS_LAYER           = UNKNOWN
CONFIG_AUTO_ZRELADDR_PRODUCT_BUILD= UNVERIFIED
TELECHIPS_DECOMPRESSOR_OVERRIDE   = NOT_FOUND_IN_SCOPE   (부재 입증 아님)
DRAM_ALIAS_OR_REMAP               = UNVERIFIED
REFERENCE_ACTUAL_KERNEL_LOAD_ADDRESS  = UNVERIFIED
REFERENCE_ACTUAL_KERNEL_ENTRY_ADDRESS = UNVERIFIED
REFERENCE_SDK_BOOTABILITY         = UNVERIFIED
TCC893X_MAINLINE_DRIVER_SUPPORT   = UNVERIFIED
DOMESTIC_AVN_BOARD_VS_EVM          = UNVERIFIED   (관계 미확인)
SOURCE_PROVENANCE_AUTHENTICITY     = UNKNOWN      (제3자 재업로드)
OEM_RUNTIME_COMPATIBILITY          = UNVERIFIED
N-5B / N-6                         = NOT_APPROVED
N-12R                              = COMPLETED_WITH_LIMITATIONS / APPROVED_WITH_MINOR_CORRECTIONS
N-12S                              = DEFERRED
TCC893X_BOOT_CHAIN_RESEARCH        = PAUSED
NEW_QEMU_IMPLEMENTATION            = NOT_APPROVED
NEXT_AXIS                         = APK_INSTALL_PATH_PRIORITY
APK-1                             = COMPLETED_WITH_LIMITATIONS
APK_1_REVISION                    = REVISION_1_APPLIED  (2026-12-11 사용자 리뷰, 원 기록 보존)
APK_1_MINIMUM_SET_DEFINED         = YES   (Tier 1 = 5종 묶음)
APK_1_ITEMS_NOT_CLOSABLE_BY_FILES  = ⑦⑧  (앱 실행 진입점 / libbinder 런타임 = 실행 검증 전용)
APK_1_DUPLICATE_REMOVAL           = 9/12 PRE_EXISTING
APK_1_OWNED_ASSET_CONTAINS_TIER1  = LOCAL_MAC=NO / K3_BC250=YES
K3_SYSTEM_ARTIFACT_STATUS         = PREVIOUSLY_ACQUIRED_NOW_MISSING (로컬)
                                    ACQUIRED_BUT_CURRENTLY_UNVERIFIED (BC250 원본, 미접속)
K3_TIER1_STATUS                   = PRESENT_IN_BACKUP (services/framework/core/ext + .odex, SHA-256 완비)
K3_LOCAL_REMOVAL_SCALE            = 102 ITEMS / 1,807,711,635 B
K3_IMAGE_SHA256                   = a3af1865798f56787266336d5e9225cfd4040d7e31160f75896635c89c4fc0c8
KR_SYSTEM_ARTIFACT_ACQUISITION    = INCOMPLETE  (KR 한정, 시스템 파티션 12종 전부 NOT_ACQUIRED)
US_EU_SYSTEM_ARTIFACT_ACQUISITION = NOT_ACQUIRED
KR_UPGRADE_LGK_OUTER_FILE         = ACQUIRED
KR_UPGRADE_LGK_PAYLOAD_CONTENTS   = UNVERIFIED
TIER1_FILES_IN_VISIBLE_INVENTORY  = NOT_FOUND
TIER1_FILES_IN_LGK_PAYLOAD        = UNKNOWN   (부재 증명 아님)
PARTIAL_FILE_ACQUISITION          = VALID
PARTIAL_STATIC_ANALYSIS           = VALID
COMPLETE_ODEX_ANALYSIS_DEPENDENCIES = TARGET_SPECIFIC
MINIMUM_COMPLETE_DEODEX_BUNDLE    = UNVERIFIED
MINIMUM_EVIDENCE_TOTAL_SIZE       = UNKNOWN
MINIMUM_EVIDENCE_SUFFICIENCY      = UNVERIFIED
RECOMMENDED_NEXT_TASK             = APK-2   (NOT_APPROVED, 사용자 승인 대기, 신규 확보 문서 미작성)
```

**APK-1 자원·Git**

```
신규 외부 조회/다운로드/역분해/도구/Guest = 0
비용                                      = 0원
생성 문서(private-research, git 제외)      = APK-1_MINIMUM_EVIDENCE_SPEC.md (704줄)
수정 문서(미커밋)                          = ROADMAP.md, docs/STINGER_NATIVE_RESEARCH_HANDOFF.md
HEAD                                      = 99049bb (commit/push 없음)
동결 자산                                  = 미접촉
```

### EXT-EVAL-2 재평가 및 P-D 조사 (2026-12-14, `APPROVED_WITH_REQUIRED_CORRECTIONS`)

읽기 전용 재평가 + 공개 자료 조사. **Guest 0 · 빌드 0 · 다운로드 0 · 신규 도구 0 · 비용 0원 · 외부 연락 0 · commit 0.**
상세 원문(무수정 보존): `handoff/EXT-EVAL-2-RESULT.md`(374행) · `handoff/EXT-EVAL-2-SHA256.txt`.

**필수 정정 반영 (승인 §1)**

```
DOCUMENTED_ENG_CASES            = VELOSTER_N,I30_PD        (사례 2건 한정)
AVANTE_AD_INSTALL_BUILD_TYPE    = UNKNOWN
ENG_BUILD_INSTALL_REQUIREMENT   = NOT_ESTABLISHED          ("eng 전제" 일반화 금지)
KR_RECOVERY_BUILD_TYPE          = USER                     (리커버리 PROPERTY_DUMP)
KR_NORMAL_BOOT_BUILD_TYPE       = UNVERIFIED
KR_USB_CONFIG_DISCREPANCY       = NOT_ESTABLISHED          (K3 내부 비교로 귀속 정정)
ENGINEERMODE_VERSION_PARITY     = 2.8.5                    (패키지명·versionName 일치)
ENGINEERMODE_BINARY_IDENTITY    = UNVERIFIED               (versionCode·해시·서명·구현·설정 미확정)
GDS_SERVICE_PATH_RESEARCH       = PARTIAL_PUBLIC_SCOPE_ONLY (기존 미조사 영역)
```

**BC250 복구 및 자산 확인 (2026-12-14)** — 접속 **성공**(기존 경로·기존 인증 유지). **읽기 전용 확인만**, 신규 해시 계산 0·복제 0·재분석 0.

| 자산 | 확인 결과 |
|---|---|
| K3 시스템 자료 | `k3-images-20261206/SYST_stock.img` **676,331,520 B** 실재 |
| K3 선별 자산 | `selected/` 실측 **84파일**(framework 71 + app 10 + bin 3), 해시 기록 **81행**(`bin/` 3종 미기록) |
| `Engineermode` 코드 | `Engineermode.apk` `b9789b53…` + **`Engineermode.odex` `03e804e2…`** → **ODEX 파일 실재**. 기존 "미복원" 서술 **정정** |
| Generic API17 | `research/api17-*` 19종 · `virtual-avd/api17_armv7_stg04` · `tools/emulator`·`tools/system-images` |
| 동결 기준선 | `b-min-11-20261213/pre-run-frozen.sha256`·`post-run-frozen.sha256` |
| 기존 정적 분석 | `data/analysis/STG02`·`STG03_01~05A`·`stg03-09-ghidra` |
| 기존 B-MIN 증거 | `research/b-min-1/2/10/11-2026*` |

**P-D 정비·서비스 공개 자료 조사** — 공개 채널은 **차량 SW·지도 업데이트 전용**임을 확인.
`update.kia.com/KR`에 **앱 관리·설치 기능 서술 0건**. 단말 제조사 창구는 **LG전자 1588-7386**으로 공식 표기.
딜러 기술 포털(`kiatechinfo.com`)은 **조사 시점(2026-12-14) 접근 실패(503/오류)** → `DEALER_TECH_PORTAL_ACCESS=NOT_ACCESSIBLE_AT_SURVEY_TIME`.
**상시 비공개로 단정하지 않는다** — 인증 필요 여부 자체가 미확인이다.

### EM-1 — K3 Engineering Mode 정적 분석 (2026-12-14, `COMPLETED_WITH_LIMITATIONS`)

PC 읽기 전용 정적 분석. **Guest 0 · 신규 도구 0 · 다운로드 0 · 실차 0 · 비용 0원 · commit 0.**
상세 원문: `handoff/EM-1-RESULT.md`(276행). **B-MIN·Hybrid 재개 아님**(`B_MIN_12=NOT_AUTHORIZED` 유지).

| 신규 증거 | 등급 |
|---|---|
| **`ADBConnectTypeActivity`** + `get/setADBConnectType` + `radio_adb_connect_off/usb/wifi`(Off/USB/**WiFi**) | `STATICALLY_SUPPORTED` |
| `com.lge.ivi.action.diagnosis` · `eur_diagnosis`(지역 분기) · `EXTERNAL_DIAG_MODE` | `STATICALLY_SUPPORTED` |
| `selected/` 실측 **84파일** vs 해시 **81행** — `bin/` 3종 미기록(`am`·`pm`은 ASCII 스텁, `installd`만 ELF) | `SOURCE_CONFIRMED` |
| `Engineermode.apk` **`classes.dex` 0건** → 코드는 `.odex` 전용 | `SOURCE_CONFIRMED` |
| ODEX 문자열에서도 설치 API **0** → 기존 "미발견" 판정 **강화** | `STATICALLY_SUPPORTED` |

**제약(최대 한계):** `classes.dex` 부재 + **baksmali/smali jar 실물 0건** → **deodex 불가**. 분석은 **`strings` 수준**이며
**코드 로직 판정이 아니다**. `K3_ENGINEERMODE_DEODEX=NOT_PERFORMED` 유지.

> **EM-2에서 해소됨**: 도구를 확보하여 **deodex 성공(643/643)**. 위 제약은 **EM-1 시점 기록**으로 보존한다.
> 아래 EM-2 절 참조.

**차량별 비교(A=K3 / B=AvanteAD-public V141 / C=Stinger)** — 3자 어디에도 **차량 내 공식 앱 관리 기능 없음**.
B(`AUTHOR_REPORTED`)의 경로는 **Engineering Mode → Diagnosis → Factory Test로 USB 디버깅 활성화 후 PC에서 `adb install`**이며
**차량 UI 설치가 아니다**. A↔B 화면 동치는 `B_TO_A_SCREEN_EQUIVALENCE=UNVERIFIED`(`FactoryTest` 정확 문자열 부재).
**A(D 엔지니어링) vs C(미관측) 차이는 "기능 부재"가 아니라 "관측 범위 차이"**(`INFERRED`).

> **EM-2/승인 §1 정정**: "3자 어디에도 앱 관리 없음"은 **`WITHDRAWN`**.
> K3·AvanteAD = `NOT_FOUND_IN_SCOPE`(조사 범위 내 미발견, **부재 증명 아님**), **Stinger = `UNVERIFIED`**.
> A↔C 차이 원인은 **`K3_STINGER_FUNCTION_DIFFERENCE_CAUSE=UNDETERMINED`**(관측 범위 차이로 단정하지 않는다).

### EM-2 — K3 Engineering 코드 수준 분석 (2026-12-14, `COMPLETED`)

PC 읽기 전용 정적 분석. **Guest 0 · 실차 0 · 외부연락 0 · 비용 0원 · commit 0.**
신규 도구: **Maven Central 공개 jar 6종**(무료, BSD/Apache-2.0) — `handoff/EM-2-TOOL-PROVENANCE.md`.
상세 원문: `handoff/EM-2-RESULT.md`. **B-MIN·Hybrid 재개 아님**(`B_MIN_12=NOT_AUTHORIZED` 유지).

| 신규 증거 | 등급 |
|---|---|
| **ODEX 전체 deodex 성공** — `dey\n036`(dexOff 40 / dexLen 715,804, `716,616+107,416=824,032` 정합) → **643/643 오류 0**, 미해석 invoke **0** | `STATICALLY_SUPPORTED` |
| `com.lge.ivi.odex` deodex **2,815 클래스** | `STATICALLY_SUPPORTED` |
| **11종 표기 Engineering Mode 등급** (`ENGINEER`0 … `SOP`11) 실측 — **EM-3에서 `12종`으로 정정** | `STATICALLY_SUPPORTED` |
| **`sEngBuildMode = "eng".equals(getprop("ro.build.type"))`** → `false`면 ADB 영역 `GONE` | `STATICALLY_SUPPORTED` |
| ADB 3지 선택 실제 값 = **`null` / `usb_host`("Ethernet") / `usb_device`("USB")** — **"WiFi" 아님(E-1 정정)** | `STATICALLY_SUPPORTED` |
| 등급은 **외부 `Intent extra "EngineeringStartMode"`** 주입 — 앱 내부 판정 없음 | `STATICALLY_SUPPORTED` |
| IPC = **`IEngineerManager` Binder `TRANSACTION 0x5`**, `EngineerManager`는 프록시 래퍼 | `STATICALLY_SUPPORTED` |
| **앱 설치/삭제 API 0건**(643 클래스) — "All Applications"=실행 전용, "Application Resource"=리소스 복사 | `STATICALLY_SUPPORTED` |
| `Diagnosis` → `getCarOption(0x67)==2` ? `eur_diagnosis` : `diagnosis` | `STATICALLY_SUPPORTED` |

**미해결:** `IEngineerManager` **서비스 측 구현** 미분석(`ENGINEERMODE_ADB_RUNTIME_FUNCTION=UNVERIFIED`),
`Setting.apk`(등급 주입자) 미분석, 등급×메뉴 완전 매트릭스 `PARTIAL`, Stinger `PARTIAL_OBSERVATION`.

> **EM-3에서 부분 해소**: `Setting.apk`/`.odex` deodex 및 진입 구조 분석 완료.
> 아래 EM-3 절 참조. **`ENGINEERMODE_ADB_RUNTIME_FUNCTION=UNVERIFIED`는 유지**(서비스 구현체가 자산 범위 밖임을 확인).

### EM-3 — K3 Setting·Framework 일반 구조 및 차량별 차이 (2026-12-14, `COMPLETED`)

PC 읽기 전용 정적 분석. **Guest 0 · 실차 0 · 외부연락 0 · 비용 0원 · commit 0 · 신규 도구 0**(EM-2 재사용).
상세 원문: `handoff/EM-3-RESULT.md`. **B-MIN·Hybrid 재개 아님**(`B_MIN_12=NOT_AUTHORIZED` 유지).

**EM-2 판정 1건 정정 — 등급 상수는 12종(값 0~11)이다.**
`Common.smali`의 `.field public static ENG_MODE_*` 실측 **12개**, `<clinit>`의 `sput` **12건**.
EM-2의 "11종"은 **값의 최댓값(11)을 개수로 오독**한 것이다. EM-2 원문은 보존하고 본 문서에서 정정한다.

| 신규 증거 | 등급 |
|---|---|
| `Setting.odex` deodex **862 클래스** 오류 0 — `dey\n036`, `971,768+140,936=1,112,704` = 파일 크기 정합 | `STATICALLY_SUPPORTED` |
| **진입 주체 = `Setting`**: `getLaunchIntentForPackage("com.lge.ivi.engineermode")` + `putExtra("EngineeringStartMode")` | `STATICALLY_SUPPORTED` |
| **SOP 게이트**: `getSWVersion().indexOf("SOP") != -1` → 제한. **`t()`는 예외 없음**, `u()`는 `2/3/6`, 키패드 `s()`는 `11/6` 예외 | `STATICALLY_SUPPORTED` |
| **AV모드·볼륨 게이트**: `s(I)` 내 `getAvMode()==1 && getVolume(0)==2` 불충족 시 진입 안 함 | `STATICALLY_SUPPORTED` |
| **터치 트리거 2계통**: `0xc80`(`mSecretCountByLGBasic`>4)→`s()` 직접 / `0xc81`(`mSecretCountByHMCDealer`>5)→`u(3)` 키패드. **8초 창** 내 누적 | `STATICALLY_SUPPORTED` |
| **진입 경로 3계통**: P-1 직접(`arg1`=200/201 → `t()`가 `1` BASIC 강제) · P-2 키패드(`open_pre_secret_mode`=p1 무가공) · P-3 broadcast `com.lge.ivi.action.engineeringmode` | `STATICALLY_SUPPORTED` |
| **서비스 취득**: `ServiceManager.getService("com.lge.ivi.engineer.EngineerManager")` / `"…diagnosis.DiagnosisManager"` — **시스템 서버 등록** | `STATICALLY_SUPPORTED` |
| **서비스 구현체는 선택 자산 84개에 없음** — `*EngineerService*` 0건, `services.odex` 문자열 0건 | `SOURCE_CONFIRMED` |
| `com.lge.ivi.odex` **2,815 클래스** 패키지 구성 — message 1,876 / **diagnosis 42** / **engineer 31** / config 23 | `STATICALLY_SUPPORTED` |
| **진단 API 계층 42 클래스** — `DiagnosisManager`·`DTCCode`·`ForceDiagnosisManager`·AIDL | `STATICALLY_SUPPORTED` |
| `Setting` 직접 설치·삭제 API **0건** → `INSTALL_API_ABSENCE_SCOPE=DIRECT_ONLY` | `SOURCE_CONFIRMED` |

**신뢰 범위(질문 1):** 바이트코드 구조·API 호출 관계·상수 값 = **높음**.
**원본 소스 의미 복원 = 없음**(`DEODEX_MEANING_RESTORATION=COMPLETENESS_UNVERIFIED` — EM-3 기록 `NOT_RECOVERED`는 **EM-4에서 승격**, 승인 §1-4).
**미해석 invoke 0건은 심볼 해석 성공을 뜻하며 코드 정확성의 증명이 아니다**(`INVOKE_RESOLUTION_CODE_CORRECTNESS=NOT_EQUIVALENT`).
**UI 갱신과 시스템 서비스 처리 성공도 별개**다(`ADB_UI_UPDATE_SERVICE_SUCCESS=NOT_EQUIVALENT`).

**차량별 차이:** A(K3)의 진입 메커니즘(SOP·AV·터치·경로 3계통)을 **코드로 확정**했으나,
C(Stinger)의 `getSWVersion()` 값·`getAvMode()` 상태·진입 등급을 모르므로
**`K3_STINGER_FUNCTION_DIFFERENCE_CAUSE=UNDETERMINED` 유지**. **메커니즘 확인 ≠ 원인 확정.**

> **판정 변경 없음** — `VEHICLE_APP_INSTALLATION=NO_GO` · `KR_APK_INSTALL_PATH=NOT_CONFIRMED` ·
> `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` · `ENGINEERMODE_BINARY_IDENTITY=UNVERIFIED` ·
> `K3_ENGINEERMODE_MENU_AVAILABILITY=UNVERIFIED` · `ENGINEERMODE_ADB_RUNTIME_FUNCTION=UNVERIFIED` 유지.

**국내 적용성 병목(질문 5):** ① 국내 `getSWVersion()` 실제 값 ② 국내 `Setting`/`Engineermode` 바이너리 1쌍
③ `IEngineerManager` 서비스 구현체 소재 ④ 정상 부팅 `ro.build.type`.
**①·④는 실차 접근 없이 확보 불가**(`VEHICLE_ADB_ROOT=NO_GO`), **②·③은 자료 확보 승인 필요**.
현재 승인 범위(PC 정적 분석 + 기존 자산) 내 신규 증거는 **소진**됐다.


> **판정 변경 없음** — `VEHICLE_APP_INSTALLATION=NO_GO` · `KR_APK_INSTALL_PATH=NOT_CONFIRMED` ·
> `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` · `ENGINEERMODE_BINARY_IDENTITY=UNVERIFIED` 유지.

`GDS_SERVICE_PATH_RESEARCH`는 **"조사했으나 공개 범위에 없음"**이며 **부재 증명이 아니다**.

### EM-4 — 전체 이미지 vs 선별 범위 · OEM Framework·서비스 구성 (2026-12-14, `COMPLETED`)

상세 원문: `handoff/EM-4-RESULT.md`. **B-MIN·Hybrid 재개 아님**(`B_MIN_12=NOT_AUTHORIZED` 유지).

**EM-3 필수 정정(승인 §1) 반영:** 등급 **12종(0~11)** 유지 · Setting ODEX **862 클래스 복원 승인** ·
도구 처리 성공 ≠ 의미 복원 · **`DEODEX_MEANING_RESTORATION=COMPLETENESS_UNVERIFIED`**(EM-3 원문 보존, 판정 키만 승격) ·
**서비스 구현체는 "선별 자산 84개에서 미발견"으로 한정** · **클래스명 0건은 부재 증명 아님** ·
**선별 범위 소진 ≠ 전체 자료 연구 가능성 소진**.

**선별 범위 정량화:** `84` = app 10 + framework 71 + `/bin` 3(`am`/`pm`/`installd`).
선별 84파일 **70,441,161 B = 이미지의 10.41%**. **`/framework` 100% / `/app` 5.4%(175개 미추출) / `/lib`·`/etc` 0%**.
인벤토리 7종이 **`/build.prop`·`/splash`·`/vendor/*`·`/media`·`/tts`·`/usr`·`/fonts`를 다루지 않음**.

**신규 증거 3건:**
① **`/etc/permissions/` XML 13개**(기존 인벤토리는 디렉터리 엔트리만). `platform.xml`을 **공식 API17과 diff** →
**본문 차이 단 1행**(`WRITE_EXTERNAL_STORAGE`에 `<group gid="media_rw"/>`).
**`INSTALL_PACKAGES`/`DELETE_PACKAGES`의 `uid=shell` 부여는 AOSP 표준**(OEM 추가 아님).
`adb shell` 세션 전제이므로 **`KR_ADB_ACCESS_POLICY=UNKNOWN` 유지** — "ADB 없이 설치 가능" 아님.
② **`IEngineerManager` 구현체 실재** — `IviServer.apk`의 `H extends IEngineerManager$Stub`,
`ServiceManager.addService("com.lge.ivi.engineer.EngineerManager", …)`. EM-3 3계층의 **최종 단계 확정**.
③ **`getSWVersion()`은 `getConfigValue(["5","2"])` 첫 원소를 가공 없이 반환**(실패 시 `"SW"`).
K3 `build.prop`의 `ro.lge.sw_version=XX.KOR.SOP.00.061`·`ro.lge.fw_version=XX.KOR.SOP.00.250114`가
**둘 다 `SOP` 포함** → SOP 게이트 성립 형태 보유. **국내 반환값은 `UNVERIFIED`**.

**K3 `build.prop` ↔ 국내 로그:** SDK 17·4.2.2·JDQ39·release-keys·`koecn`·`TCC893X_EVM`·host·빌드일 **일치**.
**커널 배너 44초 차 = 별도 빌드** → **`K3_BUILD_PROP_VS_KR_LOG_IDENTITY=BUILD_SYSTEM_MATCH_BINARY_UNVERIFIED`**.

**Baseline(승인 §2) 재활용 확정:** 7개 필드 전부 `USER_VERIFIED`, `docs/BASELINE.md`와 일치.
`KR_DISPLAYED_SW_VERSION=USER_VERIFIED` · `KR_GET_SW_VERSION_RETURN_VALUE=UNVERIFIED` ·
`KR_NORMAL_BOOT_BUILD_TYPE=UNVERIFIED`. **"Baseline 활용 불가" 결론은 성립하지 않는다.**

**국내 적용성 병목 갱신:** EM-3의 4개 중 **③ 서비스 구현체 소재는 K3에서 해소**(국내 동일 구현은 여전히 미확인).
남은 병목 ① 국내 `getSWVersion()` 반환값 ② 국내 `Setting`/`Engineermode`/`IviServer` 바이너리 ③ 정상 부팅 `ro.build.type`.

> **판정 변경 없음** — `VEHICLE_APP_INSTALLATION=NO_GO` · `VEHICLE_ADB_ROOT=NO_GO` ·
> `VEHICLE_FIRMWARE_MODIFICATION=NO_GO` · `KR_APK_INSTALL_PATH=NOT_CONFIRMED` ·
> `ENGINEERMODE_ADB_RUNTIME_FUNCTION=UNVERIFIED` · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` 유지.

**리뷰 필수 정정 9건(2026-12-14) 반영 — EM-4 원문은 수정하지 않는다.** 해석 범위만 한정한다.

| # | 정정 | 확정 해석 |
|---|---|---|
| 1 | 용량 비율 ≠ 연구 완료율 | **10.41% = 파일 용량 확보율**. 연구 완료율 지표는 **정의된 바 없음** → `K3_RESEARCH_COMPLETION_PERCENT=NOT_DEFINED` |
| 2 | 파일 확보 ≠ 코드 분석 | 확보(`K3_FILE_ACQUISITION_SCOPE`)와 분석(`K3_CODE_ANALYSIS_SCOPE=ACQUIRED_SUBSET_DEODEXED_ONLY`) **분리** |
| 3 | `/app` 미선별 ≠ 미분석 | **175는 전부 '미선별'**(추출 0) → `K3_APP_SCOPE_CLASSIFICATION=UNSELECTED_NOT_ANALYZED_NOT_FAILED` |
| 4 | API17 기준 이미지 출처 | **Google 공식 SDK Manager API17(4.2.2) `default/armeabi-v7a` `system.img`**. **자체 SHA-256 미기록** → `AOSP_API17_REFERENCE_SHA256=NOT_RECORDED_IN_EM4` |
| 5 | platform.xml 결론 한정 | **그 두 파일 비교 한정** → `PLATFORM_XML_COMPARISON_SCOPE=THOSE_TWO_FILES_ONLY` (다른 API17 변형·국내 CK 미적용) |
| 6 | 커널 배너 차 ≠ 전체 시스템 차 | 배너 44초 차 = **별도 빌드 실행**만 확정 → `FULL_SYSTEM_BINARY_DIFF=UNVERIFIED` |
| 7 | Java 구현체 ≠ JNI 동작 | `ENGINEERMODE_SERVICE_IMPL=JAVA_LAYER_CONFIRMED` / `ENGINEERMODE_JNI_BEHAVIOR=UNVERIFIED` |
| 8 | K3↔CK 계층 구분 | `K3_CK_MATCH_LAYER=BUILD_SYSTEM_AND_FRAMEWORK_LAYOUT` / `K3_CK_BINARY_IDENTITY=UNVERIFIED` |
| 9 | 증거 5건 vs 핵심 3건 | **5 = 전체**, **3 = 최종 목표 직결**(권한 13 XML·`IviServer` 구현체·`getSWVersion`) → `EM4_EVIDENCE_COUNT_TOTAL=5` / `EM4_EVIDENCE_COUNT_CORE=3` |

**EM-4 상태**: `COMPLETED_WAITING_FOR_USER_REVIEW` → **`APPROVED_WITH_REQUIRED_CORRECTIONS`**(2026-12-14).


```
OFFICIAL_INSTALL_PATH_CONFIRMED = NONE      (유지)
PUBLIC_OFFICIAL_CHANNEL_SCOPE   = SW_UPDATE_ONLY
OFFICIAL_APP_MANAGEMENT_FUNC    = NOT_FOUND_IN_SCOPE  (공개 자료 한정)
PART_NUMBER_PUBLIC_LOOKUP       = NOT_ACCESSIBLE
EXT_EVAL_1_REPORT_FILE          = NOT_LOCATED         (Mac·BC250 양측 검색 0건)
APK-3_STAGE_1_2                 = NOT_STARTED         (최소 체크리스트만 승인·대기)
```

> **판정 변경 없음:** `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
> `VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` · `KR_APK_INSTALL_PATH=NOT_CONFIRMED`.

---

### APK-4 — 자체 APK 실행 가능성: K3 미분석 자산·호환성·공존 조건 (2026-12-14, `COMPLETED`)

상세 원문: `handoff/APK-4-RESULT.md`. **EM-1~EM-4 원문·해시 미수정.**
**신규 deodex 0 · 재추출 0 · Guest 0 · 실차 0 · 비용 0원 · commit 0** — 기존 `deodex` 산출물 재열람과 `debugfs` 읽기만.

**§5-A 4분리:** `/framework` 71/71 **확보**이나 **deodex·판독은 부분집합**(`K3_CODE_ANALYSIS_SCOPE=ACQUIRED_SUBSET_DEODEXED_ONLY`).
`/app` **미선별 175** = **'미선별'**(분석 실패 아님) → `K3_APP_SCOPE_CLASSIFICATION=UNSELECTED_NOT_ANALYZED_NOT_FAILED`.

**① 자체 앱 호환성의 결정 표면 = `tablet_core_hardware.xml`(활성 feature 6개).**
location · bluetooth · touchscreen · multitouch · multitouch.distinct · **screen.landscape**만 선언.
`wifi`·`microphone`·`camera`·`screen.portrait`·`telephony`·`sensors`는 **미선언** →
`<uses-feature required="true">` 앱은 **설치 필터링 대상**, **`required=false` 또는 선언 0건이면 통과**(`avn-shell`은 0건).

**② 순정 Home·AllMenus의 일반 앱 열거 호출 = 0건.**
`Launcher`의 `queryIntentActivities` 1건은 `CheckIntent.isIntentAvailable` **정의부뿐, 호출자 0**.
`AllMenus`는 세 열거 API 전부 **0** → **설치만으로 아이콘이 생기지 않는다**(정적 근거 확정).

**③ `MenuAddCheck`는 제3자 앱 차단 장치가 아니다.**
`Utils.MenuAddCheck`는 **두 오버로드**(13인자·16인자)의 OEM 패키지/액션 문자열 `equals` 체인(**고유 20종 / 비교 41회**)이며,
불일치 시 기본 흐름 통과 → `K3_MENU_GATE_PURPOSE=OEM_OPTION_FILTER_NOT_THIRD_PARTY_BLOCK` / `ARBITRARY_PACKAGE_MENU_INSERTION=NOT_BLOCKED_BY_MENUADDCHECK`.
**막는 것은 "열거 부재"이지 "필터"가 아니다.**

**④ 수동 삽입 경로 실재.** `home_all_menu`에 **`listPackage TEXT`**, DB는 `homelcn.db`(**`/data` 미확보**).
`MyMenu.apk`(2,585,858 B) Activity **5종**(`MyMenuActivity`·**`MymenuAddActivity`**·`MyMenuMoveActivity`·`MyMenuDeleteActivity`·`WebManualActivity`) →
`MYMENU_MENU_EDIT_PATH=Activity_5종_PRESENT` / **`MYMENU_CODE_ANALYSIS=NOT_DEOEXED_UNANALYZED`**.

**⑤ `platform.xml`은 `protectionLevel`을 담지 않는다(APK-1 전제 정정).**
`/etc/permissions` **15종** 전문 판독 결과 protectionLevel **0건**(`assign-permission` 65·`<library>` 2만).
**정의는 `framework-res.apk` 소관** → `APK1_PERMISSIONS_XML_PROTECTIONLEVEL_PREMISE=CORRECTED`,
APK-3 §2 **S1 입력에 `framework-res.apk` 추가 필요**.

**호환성 실측:** `lcd_density=160`(mdpi) · `opengles=131072`(GLES2) · `heapsize=256m` · `ko_KR` ·
`persist.sys.usb.config=`**`iap2,ncm`**(ADB 미포함) · `/lib/hw` **18항목**.
`OEM_LIBRARY_DECLARATION=COMPLETE(8종)` / **`OEM_LIBRARY_LINK_RUNTIME=UNVERIFIED`**(JAR **313 B 스텁 29개**).
`uses-library` 실사용 = **LGE 26/93 · 비LGE만 2/93 · 미선언 65/93** → 자체 APK는 **OEM 라이브러리 선언 불필요**.
`tablet_core_hardware.xml`의 `<feature>`는 **11행 중 활성 6 / 주석 5**(`wifi`·`camera`·`telephony`·`sensor` 계열 **파일 자체 없음**).

**공존 조건:** **자동 노출 없음 · 수동 경로만.** ① `MyMenu`로 DB 항목 추가(후보 원천 미분석)
② `am start` 직접 실행 ③ `uses-feature required=false` ④ mdpi·landscape·800×480 UI 전제.

**국내 자료 없이 불가:** ① 서명 신뢰 정책(`framework-res.apk` 필요) ② 설치 경로 ③ 실행 경로
④ 국내 `lcd_density` ⑤ 국내 feature 표면 ⑥ ADB 유효 정책 ⑦ 실행 성공 자체.

> **판정 변경 없음** — `VEHICLE_APP_INSTALLATION=NO_GO` · `VEHICLE_ADB_ROOT=NO_GO` ·
> `VEHICLE_FIRMWARE_MODIFICATION=NO_GO` · `KR_APK_INSTALL_PATH=NOT_CONFIRMED` · `KR_ADB_ACCESS_POLICY=UNKNOWN` ·
> `KR_APPLICATION_LAUNCH_PATH=NOT_CONFIRMED` · `OEM_RUNTIME_COMPATIBILITY=UNVERIFIED` ·
> `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` 유지. `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED`.
**APK-4 상태**: `APPROVED_WITH_REQUIRED_CORRECTIONS` (2026-12-14). 자체 정정 10건·필수 한정 10건은
`handoff/APK-4-CORRECTIONS.md`에 분리 기록(**APK-4 원문·해시 무수정**).

---

### EM-5 — Engineering Mode 메뉴 구조·진단 경로·3차종 비교 (2026-12-14, `COMPLETED`)

상세 원문: `handoff/EM-5-RESULT.md`. **EM-2·EM-3·EM-4·APK-4 원문 미수정.**

**메뉴 라우팅(EM-5A):** `Engineering.smali`의 `onItemClick` → **`W()/X()/Y()/Z()` 4개 디스패처**
+ `U()` 메뉴 구성. **메뉴 항목 30개** 전수 매핑. `Diagnosis`만 **Activity가 아니라 broadcast**
(`com.lge.ivi.action.diagnosis` / `eur_diagnosis`). `Android Setting`은
**`getLaunchIntentForPackage("com.android.settings")`** 로 외부 앱 실행.
메뉴는 **모드 12종(0~11)** 으로 게이트되며, **`ENG_MODE_EU_DEALER`(6)만 리소스 ID 8개**로 구성
(`title_diagnostics`=`Diagnostics`는 **EU_DEALER 전용**).

**진단 계층 분리(EM-5B):** ① `Engineermode` = 메뉴·broadcast **발신**
② `Diagnosis.apk`(`com.lge.ivi.diagnosis` **32클래스**) = **표시**(`Diagnosis` GridView / `Diagnosis_EUR` 파일 저장)
③ `ForcedDiagnosis.apk`(`com/lge/ivi/forceddiagnosis` **13클래스**, `receiver/ForcedDiagnosisReceiver`) = **USB 강제**(`EXTERNAL_DIAG_MODE`)
④ **framework**(**42클래스**) = **`DTCCode$Internal` 62코드 + `DiagnosisManager` Binder 4경로**
(`readRequest`/`readDealerRequest`/`EngDealerReadRequest`/`ForceReadRequest`).
**동일 패키지명 `com.lge.ivi.diagnosis`가 APK와 framework 양쪽에 존재**한다.

**DTC 62개 = AVN 하드웨어 자가진단**(B28 24 + B29 16 + B39 22 — 스피커/안테나/AMP/CAN/전원/팬).
**차량 ECU DTC와 별개 체계**이며 MICOM/ECU 금지 원칙과 충돌하지 않는다
→ `DTC_SCOPE=AVN_HARDWARE_SELF_TEST_ONLY`.

**`Dealer DTC`:** `title_dealer_dtc`(`0x7f070024`)는 **정의만, 코드 사용 0건**, `dtc_*` 14개도 미사용.
그러나 **framework에 `readDealerRequest` 경로 실재** → **"기능 부재"가 아니라 "국내 UI 미노출"**
→ `DEALER_DTC_FUNCTIONAL_CHAIN=PRESENT_IN_FRAMEWORK` / `DEALER_DTC_UI_EXPOSURE_KR=NOT_FOUND_IN_OBSERVED_SCOPE`.

**3차종 비교(EM-5C):** **K3만 `CODE_CONFIRMED`**. AvanteAD=`NOT_FOUND_IN_OBSERVED_SCOPE`,
Stinger=`UNVERIFIED` → `THREE_VEHICLE_FULL_COMPARISON=NOT_ACHIEVABLE_WITH_OBSERVED_ASSETS`.
**`MENU_NAME_EQUALITY_IMPLIES_BINARY_IDENTITY=FALSE`** — 이름 유사 ≠ 동일 바이너리.

**EM-5 상태**: `COMPLETED_WAITING_FOR_USER_REVIEW`.

---

### APK-5 — MyMenu 정적 분석·권한 모델·93 APK 집계 (2026-12-14, `COMPLETED`)

상세 원문: `handoff/APK-5-RESULT.md`.

**MyMenu(APK-5A):** `MyMenu.odex` 661,640 B → dex 582,468 B → **494클래스**
(`com.lge.ivi.mymenu` **180** + `android.support.v4` 140). 오류 140건은 **전부 support.v4**
(`MYMENU_DEODEX_ERRORS=140_ALL_IN_SUPPORT_V4`) — `ivi.mymenu` 180클래스는 **정상 산출**.

**MyMenu는 일반 런처가 아니다:** ① 앱 소스 = **고정 `DataEnum` 52리터럴**
(`com.lge.*` 45 · `com.lgcar.*` 1 · `com.hkmc.*` 1 · 내비탭 5) — **제3자 0건**
② 앱 열거 API(`getInstalledApplications`/`queryIntentActivities`/`getInstalledPackages`) **0건**
③ DB는 **빈 테이블 생성**(`DBHelper.onCreate` INSERT 0건) + **코드 상수 시드**
④ `insertMenuItem` **3곳 전부 DB read→편집→재기록** ⑤ `exported=true` **0건** · `sharedUserId` **없음**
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

> **판정 변경 없음** — `VEHICLE_APP_INSTALLATION=NO_GO` · `VEHICLE_ADB_ROOT=NO_GO` ·
> `VEHICLE_FIRMWARE_MODIFICATION=NO_GO` · `KR_APK_INSTALL_PATH=NOT_CONFIRMED` · `KR_ADB_ACCESS_POLICY=UNKNOWN` ·
> `KR_APPLICATION_LAUNCH_PATH=NOT_CONFIRMED` · `OEM_RUNTIME_COMPATIBILITY=UNVERIFIED` ·
> `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` 유지. `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED`.
**APK-5 상태**: `APPROVED_WITH_REQUIRED_CORRECTIONS` (2026-12-14) → 정정 11건 완료
(`handoff/EM-5-APK-5-REVIEW-CORRECTIONS.md`, **원문·해시 무수정**).

---

### EM-5 / APK-5 리뷰 필수 정정 (2026-12-14, `COMPLETED`)

상세: `handoff/EM-5-APK-5-REVIEW-CORRECTIONS.md` · 무결성: `handoff/APK-5-SHA256.txt`.
**EM-5·APK-5·APK-4-CORRECTIONS 원문과 해시 전부 무수정**(재측정 일치).

**판정이 실제로 바뀐 4건**

| # | 정정 | 기존 → 정정 |
|---|---|---|
| **RC-03** | `Dealer DTC` 국내 UI 미노출 | `NOT_FOUND_IN_OBSERVED_SCOPE` → **`UNVERIFIED`** (판정 **철회**) |
| **RC-06** | MyMenu `exported` | "명시 0건 = 노출 최소" → **암묵 exported=true 8개 / false 4개** |
| **RC-07** | deodex 오류 귀속 | "140 전부 support.v4" → **mymenu 110 + support 30, 66메서드 본문 치환** |
| **RC-11** | `/etc/permissions/` | "내용 미추출" → **APK-4 15종 전문 판독 재사용** |

**나머지 정정**: RC-01 메뉴 30개는 **단일 dex 기준 전수** · RC-02 진단 4산출물 **식별 완료이나
구현 완전성 미달(5건 미확인)** · RC-04 **L1~L4 4계층 분리** · RC-05 MyMenu 등록 불가 **`NOT_ESTABLISHED`** ·
RC-08 `e1.err` **1,048행 = 44건** · RC-09 OEM 권한 **조사한 2개 표면 한정** ·
RC-10 3차종 **관측 비교만 부분 가능**.

**DTC Check / Diagnosis**: `DTC_CHECK_DIAGNOSIS_EQUIVALENCE = UNVERIFIED` **유지**.
K3에 `DTC` 문자열 **0건**, `dtc_*` **13개는 `R$string` 필드명**. 양방향 확정 금지 —
`MENU_NAME_DIFFERENCE_IMPLIES_FUNCTIONAL_DIFFERENCE = FALSE` 신규 명시.

**macOS 대소문자 충돌**: `ivi.mymenu` 180 → 159(**21 손실**)는 **하위 트리 한정**,
**전체 트리는 494 → 162(332 손실)**. BC250 `/tmp`에 원본 존재하나 **보존 디렉터리 미생성**,
**입력 odex가 `research/`에 있어 재생성 가능**. 관리 원칙 AGENTS.md §10 최소 반영.

**APK 연구 상태 6항목 분리**: ①설치 호환성 `FAVORABLE_SURFACE` ②설치 권한 `REQUIRES_SIGNATURE_OR_SYSTEM`
③런처 자동 노출 `NOT_ESTABLISHED` ④Activity 실행 `PARTIALLY_FAVORABLE`
⑤OEM Framework `AVAILABLE_IF_DECLARED` ⑥국내 적용성 `UNVERIFIED`. **서로 독립 조건**.

> **판정 변경 없음** — `VEHICLE_APP_INSTALLATION=NO_GO` · `VEHICLE_ADB_ROOT=NO_GO` ·
> `VEHICLE_FIRMWARE_MODIFICATION=NO_GO` · `KR_*` 키 유지.
> `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED`.
**리뷰 정정 상태**: `APPROVED_WITH_MINOR_CORRECTIONS` (2026-12-14).

### EM-5 / APK-5 최종 판정 정정 및 산출물 보존 — `COMPLETED` (2026-12-14)

상세 `handoff/EM-5-APK-5-FINAL-CORRECTIONS.md` · 무결성 `handoff/APK-5-SHA256.txt` §6.
**신규 연구 ID 없음** · 신규 대규모 복원 0 · 전체 이미지 재분석 0 · 신규 deodex 0 · commit 0.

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

**DTC Check**: 미발견은 **Engineermode 코드 범위 한정**이며 **K3 전체 시스템 부재를 뜻하지 않는다**.
K3 `/system/app`에 내비 APK `HKMC_Navi_GEN5_LGE_ExSL.apk`(998,715 B + `.odex` 4,503,552 B)가 실재하고
매니페스트가 `ACTION_NAVI_ENGINEERING`·`com.android.Eng.LogSetting`을 수신(`NaviBroadcastRecevier`)하므로
내비 소속 가능성은 **`INFERRED`**. 내비 내부 `DTC` 구현 **미조사**, 사진 원본 **미검증**.
"확정"·"증명"·"동일 기능" 표현 **금지**.

**MyMenu deodex `PARTIAL`**: 치환 마커 2,812회 / **57 files** / **140 methods**
(com/lge 108 + support 32). `throw v0` 치환 메서드는 동작 판단 불가 → 완전성 `UNVERIFIED`.
이전 "66 methods / 39 files" 및 "mymenu 110 + support 30"은 **계측 오류로 대체**.

**`exported` 4계층**: L1 명시 0 · L2 기본값 true 8 / false 4 · L3 Activity 5 + Receiver 7 = 12 · L4 **미검증**.

**보존**: `analysis/k3-mymenu-diagnosis-20261214/` **1,666파일**, `SHA256SUMS.txt` `e7f288c2…`,
**1,666/1,666 일치·불일치 0** · `/tmp` 원본 불변. **Mac 사본 ≠ BC250 산출물**,
`494 → 162` 차이는 **`UNDETERMINED`**(대소문자 충돌 단정 금지).

---

### NAV-1 — K3 내비 APK 정적 분석 (DTC Check / Diagnosis 관계) — `COMPLETED` (2026-12-14)

상세 `handoff/NAV-1-RESULT.md` · 무결성 `handoff/NAV-1-SHA256.txt`.
PC 읽기전용 정적 분석. **실차 0 · 인증정보 0 · 우회 0 · 다운로드 0 · 비용 0원 · commit 0 · 신규 도구 0**.

**자료 확보**: `research/k3-images-20261206/selected/app`에 내비 APK **실물 부재**였다(이전 세션의
`NOT_FOUND` 확인). 원본 이미지 `SYST_stock.img`(`-r--------`, ext4)에서 `debugfs -R "dump"`
**읽기전용 추출**로 확보. 이미지 쓰기 0.

**복원**: ODEX 036 `dexOff=40` / `dexLen=4,369,524` → `dex\n035` → baksmali 2.5.2 `--api 17`
**3,034 smali, stderr 0줄, `Replaced unresolvable` 0건**. APK 내 `classes*.dex` **0개**(코드 전량 ODEX).
`Diagnosis.odex` 재추출 = `4955c932…` — 기존 분석본과 **바이트 일치**(재현성 확인).

**핵심 발견 8건 (`CODE_CONFIRMED`)**

| # | 발견 |
|---|---|
| 1 | `com/lge` **2,818개 중 2,815개(99.9%)가 framework `com.lge.ivi.odex`(2,815클래스) 사본** |
| 2 | 내비 고유 코드는 `com/mnsoft` **190개**뿐, **그 안에 `DTC` 참조 0건** |
| 3 | `com/lge/ivi/diagnosis` **42클래스가 내비 APK에 그대로 포함** — 클래스 집합은 framework와 동일(**교집합 42/42**). **바이트 동일 32 / 미확립 10**. 미확립 10건은 **행수·명령 수가 양측 동일**하고 차이는 `invoke-virtual` 대상 클래스 표기(`Binder->attachInterface`, `HashMap->put`)에 국한된 디스어셈블러 해석 차이. `#disallowed odex opcode` 잔재 **양측 0건**. ※ 종전 "6/36"은 framework 트리 오지정 오측정 |
| 4 | **진단 패키지에 UI 클래스 0개** — `diag/` 16(ExtDiag 10 + Message 6) · Manager 6 · DTCCode 5 · 인터페이스 15 = **42**, **Activity/View/Service 없음** |
| 5 | `onReqNaviMenu(I)` sparse-switch `0x8` → `access$700(0x8)` **"Navi Engineering is requested!"**(`:sswitch_c2`, **지역 게이트 없음**) |
| 6 | `0x61` → DealerMode: **`KR(0x64)` → `0x6a` `DealerMode_simple`** / `EU(0x67)`·`AU(0x6a)` → **`0x69` `DealerMode`** |
| 7 | `ACTION_NAVI_ENGINEERING` 매니페스트 **선언만**(`NaviBroadcastRecevier` L288), **코드 문자열 0건**. 실제 처리되는 `com.android.Eng.LogSetting`은 `intArray[0xE]` 0/1 → `setLogPrint_State` **로그 레벨만** |
| 8 | `uses-library` **0건**, 네이티브 2개(`libUSBEncdecjni`/`libgnustl_shared`)뿐, **`/lib`(297 .so)에 내비 엔진 `.so` 없음**(`debugfs` 재측정: 312 − 하위dir 13 − dot 2) |

**`DTC Check` 라벨: 코드 0건 + `resources.arsc` 0건**(문자열 풀 748건 직접 파싱, `DTC`/`DIAG`/`DEALER`/`ENGINEER` 0).
반면 **DTC 표는 완비** — `$Internal` **62코드**(B28 24 + B29 16 + B39 22, 배열 `0x3e`),
`$External` **20코드**, `$DealerMode` **38상수 / 52매핑**. 스피커·안테나·AMP·CAN·전원·팬 계열 →
`DTC_SCOPE = AVN_HARDWARE_SELF_TEST_ONLY` 유지.

**확정 상태 키**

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
K3_DIAG_UI_OWNER                  = Diagnosis.apk / Diagnosis Activity
K3_DIAG_UI_ADAPTER                = GrideViewAdapter : BaseAdapter
NAV_OWN_DTC_REFERENCES            = 0
NAV_DIAG_UI_CLASSES               = 0
NAV_ENGINEERING_VIEW_ID           = 0x08 / 0x69 / 0x6a    (요청만, 렌더링 미확인)
ACTION_NAVI_ENGINEERING           = DECLARED_NOT_HANDLED_IN_APK
NAV_REGION_VALUES                 = KR 0x64 / EU 0x67 / AU 0x6a / MES 0x69
```

**해석 경계**: 내비 APK의 진단 표면은 **앱 자체 진단이 아니라 AVN 하드웨어 공통 진단**이며 42클래스는
framework API **사본**이다. `Diagnosis.apk`(`com.lge.ivi.diagnosis` **32클래스**, GridView UI)와 **공통 파일 0 = 상호 보완 계층**
(IPC/API ↔ UI). 일반 진단 화면의 UI 주체는 **`Diagnosis.apk`의 `Diagnosis` Activity + `GrideViewAdapter`(`BaseAdapter`)** 로
확인됐다(2026-12-15, ODEX `class_defs` 343 / pkg 32). 내비 APK에는 **렌더링 코드·리소스 0**.
`0x69/0x6a` DealerMode 뷰가 DTC 목록을 그릴 **가능성**은 남지만, 그 주체는 **내비 APK가 아니다**.
→ Stinger `DTC Check` 소속은 **`INFERRED` 유지**. "확정"·"증명"·"동일 기능" 표현 **금지**.

**정정 부기 우선**: NAV-1 수치·비교 기준은 `handoff/NAV-1-CORRECTIONS.md`(§3, §9)가 우선한다.
과거 기록의 `B28xx 38 + B39xx 24`, `32 클래스`, `9단위`, `13 dirs` 표기는 **정정 이전 값**이다.
`바이트 동일 32`는 **재측정 결과 재현**되어 **원 표기가 유지**된다(미확립 10건은 invoke 표기 차이).
승인 원본(`EM-5-RESULT.md` 등)은 **무수정 보존**하며, 최신 판정은 정정 부기를 따른다.

**미검증**: `0x69/0x6a` 뷰 렌더링 주체(framework 측) · Stinger 실기 빌드·지역값 ·
엔지니어링 메뉴 `GPS/DR/MM`·`Route`·`Debug`·`Config`·`Version` 라벨 소유자 · `DTC Check` 라벨 실제 소유자 ·
`PHOTO_ORIGINAL_VERIFICATION=NOT_PERFORMED` 유지.

**보존(BC250)**: `analysis/k3-navi-diagnosis-20261214/` **59 evidence 파일 / 15 MB**,
`SHA256SUMS.txt` `347eb1f7…`, `smali-navi-diagnosis/` 42 smali + `notes/` 5종.

**상태 변경 없음:** `VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` ·
`VEHICLE_FIRMWARE_MODIFICATION=NO_GO` · `KR_*` 키 유지 · `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` ·
`B_MIN_12=NOT_AUTHORIZED` · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED`.

## 2026-12-15 — ACQ-1~5 후속 상태 포인터

> **`handoff/ACQ-1-RESULT.md`** · **`ACQ-2-RESULT.md`**(§5 ACQ-4 · §6 ACQ-5 수록) · **`ACQ-3-RESULT.md`** · **`ACQ-SHA256.txt`**.
> PLATFORM-1/SYSTEM-1/CROSS-REVIEW 판정 정정은 **`handoff/PLATFORM-1-CORRECTIONS.md`**(부기 우선, 원본 무변경).

| 항목 | 검증된 결과 |
|---|---|
| K3 자료 출처 | **사용자 경유 K3 GT 연구자** · 2026-12-06 · 공개 URL **없음** · `upgrade.lgk` 파생물 · 6종 해시 **기록 일치** |
| 공개 Stinger 시스템 바이너리 | **`NOT_FOUND_IN_SCOPE`** (`STD5_LGE_PUBLIC_SYSTEM_IMAGE_COUNT=0`) — **부재 증명 아님** |
| 국내 AVN 하드웨어 | **`tcc893x` · 2 core · ~1,699 MB · 800×480×32bpp · `mmcblk0boot0` · Cortex-M3** (실차 로그, 등급 A) |
| 국내 파티션 구조 | `/system`=`p2` · **안전 슬롯 4종**(p12~p14·p17) · **`/ivibackup`=`p15`** · `/ivilog`=`p16` — **fstab 실측** |
| 시스템 파티션 수집 경로 | **확인된 경로 0** — 5후보 중 **로그 내보내기 1건만 `VERIFIED_ON_VEHICLE`** |
| LGK 경로 | `.ver` **시스템 토큰 0** → `NOT_FOUND_IN_SCOPE`. **키 탐색·복호화 시도 0** |

**중요 분리**: 차량측 `upgrade.log`가 `LGUInitDecrypt`(217)·`part_id 2`(=system)를 기록하나,
이는 **차량이 복호화·기록한다는 사실**이며 **PC측 이미지 추출 경로가 아니다**. 안전 슬롯 4종의
**내용·부팅 가능성은 `UNVERIFIED`** — 구조 존재는 복구 가능성의 증거가 아니다.

**APK-3 재개 조건**: ACQ-3로 확보 가능한 IN-1~IN-8 = **0 full / 1 partial / 7 none** →
**`APK_3_ENTRY_CONDITION_VIA_ACQ3=NOT_SATISFIED`**, `WAITING_FOR_EVIDENCE` 유지.

**상태 변경 없음:** `VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` ·
`VEHICLE_FIRMWARE_MODIFICATION=NO_GO` · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` ·
`KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
`NAV_1_STATUS=CLOSED_WITH_LIMITATIONS` · **`AUTO_RESUME=NOT_AUTHORIZED`**.

## 2026-12-15 (우선) — ACQ-1 출처 판정 정정

> **본 절이 위 ACQ 절보다 우선한다.** 상세: **`handoff/ACQ-1-CORRECTIONS.md`**.

사용자 확인: K3 이미지 6종은 **공동 연구 중 다른 연구자**가 전달한 자료이며,
제공자 설명 원문은 **"부팅에 필요한 img emmc 수리에 추정되는 파일"** 이다.
사용자는 **"upgrade.lgk에서 추출됐다"는 확인을 제시한 바 없다**.

| 근거 범주 | 실제 상태 |
|---|---|
| 제공자 직접 설명 | **LGK·추출 언급 없음** |
| 기존 보고서 기록 | Phase A가 *"생성 절차·원본성 `UNKNOWN`"* 이라 **이미 기록** |
| 원본 LGK 존재 | **K3 GT LGK 미보유** |
| 실제 추출 기록 | **없음**(스크립트는 동봉물, 실행 기록 0) |
| 파일명·구조 추론 | README 서술 + 오프셋 표 + 크기 정합 = **추론** |

```
K3_IMAGE_PROVIDER           = COLLABORATING_RESEARCHER
K3_IMAGE_ACQUISITION        = VIA_USER
K3_IMAGE_INTENDED_PURPOSE   = BOOT_EMMC_REPAIR_SUSPECTED
K3_IMAGE_ORIGINAL_GENERATION_METHOD = UNKNOWN
K3_IMAGE_LGK_DERIVATION     = UNVERIFIED
K3_IMAGE_EMMC_DUMP_ORIGIN   = UNVERIFIED
K3_IMAGE_OEM_AUTHENTICITY   = UNVERIFIED
```

**이미지 내부 정적 분석 결과는 전부 유지**된다(ext4·`build.prop`·공유 커널·파일 인벤토리·SHA-256).
출처 정정은 **생성 방식**에 관한 것이며 **내용 관측**을 무효화하지 않는다.
단 **진본성 주장 금지**, **`SYST_mod_safe.img`는 제공자 수정본으로 신뢰 불가**.

**우선순위**: **LGK-1(이미지 최초 생성 방식 확인) = 최우선** · PART-1/LOG-1 기존 계획대로 ·
LGU-1 비교 연구 유지 · **LGK-2는 LGK 파생 관계를 전제하지 않고** 수행.
**ACQ-2 §6A** 신규 6항목 조사 → Stinger eMMC 수리·`STD5-LGE` 복구·LGE 전장 수리 자료 **전부 `NOT_FOUND_IN_SCOPE`**.

**상태 변경 없음:** `VEHICLE_*` 전부 `NO_GO` · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` ·
`KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `AUTO_RESUME=NOT_AUTHORIZED`.

---

## 2026-12-15 후속 — ACQ-1 최종 정정 · PART-1 · LOG-1 · LGU-1 · LGK-2 · BACKUP-1

**앞 절의 `K3_STINGER_PARTITION_LAYOUT_IDENTICAL=FALSE` 와 `LGE_SPECIFIC_LIKELY`/`LGE_SPECIFIC` 판정은 본 절이 대체한다.**

| 항목 | 정정 |
|---|---|
| 파티션 동일성 | **`NOT_ESTABLISHED`** — K3 오프셋 표(컨테이너 계층) ↔ fstab(런타임 마운트 계층)은 **다른 계층** |
| 명칭 고유성 | **`UNVERIFIED`** — 공개 표준 목록 미발견 ≠ LGE 전속. 안전 슬롯은 **1기기 관측** |
| ACQ-1 LGK 파생 | `CLAIM=README_DOCUMENTED` / `VERIFICATION=UNVERIFIED` / `METHOD=UNKNOWN` / `AUTHENTICITY=UNVERIFIED` |
| 추출 수행 | `PERFORMED_BY_PROJECT=FALSE` · `REPRODUCED=FALSE` |
| K3 GT LGK 보유 | `NOT_FOUND_IN_SEARCHED_SCOPE` (전역 부재 아님) |

### 신규 확정 증거 (이번 세션 최초 확인)

| 항목 | 원문 | 판정 |
|---|---|---|
| **SoC** | 커널 `Machine: tcc893x` | **Telechips TCC893x** `CONFIRMED` |
| 커널 | `Linux 3.1.10-tcc ... 2025-01-14` | `CONFIRMED` |
| CPU | MIDR `0xC09` | **Cortex-A9** `CONFIRMED` |
| eMMC | `R1J55A 7.28 GiB` + `boot0/boot1 8.00 MiB` | `CONFIRMED` |
| 외부 SD | `HDMNS 28.9 GiB` SDHC | `CONFIRMED` |
| **업데이트 경로** | `LGUInitDecrypt(/sdcard/upgrade.lgk) [0]` | **`CONFIRMED`** |
| **복호화 함수 호출** | `LGUInitDecrypt` | **호출 사실만 `CONFIRMED`, 키·구조 `UNVERIFIED`** |
| Recovery 제어 | `set_bootloader_message_block ... (boot-recovery)` on **p9** | `CONFIRMED` |
| `/misc` 이중 용도 | `load_misc_properties_from_partition: misc.lge.log.*` | `CONFIRMED` |
| 안전 관련 함수 | `miscsafety_get_fail_part()` | `OBSERVED` (복구 수행 증거 아님) |
| fstab | 마운트 **20개** + 비마운트 4행 | `CONFIRMED` |

### LGU-1 — 대상 플랫폼 상이 확정 (형식 호환·적용성은 UNVERIFIED)

> **[정정]** `ACQ-1-CORRECTIONS-FINAL.md` §8.3: `LGU_TARGET_PLATFORM_DISTINCT=TRUE`,
> `LGU_VS_LGK_FORMAT_COMPATIBILITY=UNVERIFIED`, `LGU_DIRECT_TOOL_APPLICABILITY=NOT_ESTABLISHED`.

`lgu-manager`(Python, 라이선스 **미선언**) / `hybootloader`(**MIT**) 모두
**NXP i.MX6 · Windows CE 7 · `.lgu`(EU20) · Hyundai i20 GB** 대상.
국내 Stinger는 **TCC893x · Android 4.2.2 · `.lgk`**. → **`LGU_VS_LGK_COMPATIBILITY=NOT_ESTABLISHED`**.
**형식·키·오프셋을 국내에 이식할 근거 없음.** 방법론(형식 재현 ≠ 실기 안전, bench 우선)만 참고 가치.

### LGK-2 / BACKUP-1

- **LGK-2 `NOT_FOUND_IN_SCOPE`** — **K3 원본 LGK 미보유로 직접 바이너리 비교 불가**.
  국내 LGK: ext4 magic 26,748 · sparse magic 2 · EOCD/CD 0 (ZIP 아님) · **4 KiB 비정렬**.
  K3 이미지: 6/8이 4 KiB 정렬, `BIMG`=2 KiB 정렬, **`BOOT`=154,584 B `ANOMALY`** → **32 B 꼬리 모델 미확증·미반증**.
- **BACKUP-1** — 안전 슬롯 4종·`/ivibackup`: **마운트만 확인**, 사본·복구 용도 **`UNVERIFIED`**.

### 문서 무결성 자기 정정 (중요)

**이전 "승인 원본 무수정" 서술은 ACQ-1/ACQ-2에 대해 부정확했다.**

```
ACQ_1_MODIFIED_20261215         = TRUE
ACQ_2_MODIFIED_20261215         = TRUE
ACQ_1_PRE_EDIT_COPY_EXISTS      = FALSE   (AGENTS §10.1 미이행)
ACQ_2_PRE_EDIT_COPY_EXISTS      = FALSE
ACQ_PRE_EDIT_SHA256             = NOT_RECORDED  (초안 기재치는 실측 아님 → 폐기)
OTHER_APPROVED_ORIGINALS_INTACT = TRUE  (3/3 해시 일치)
THIS_SESSION_COMMITS            = 0
HEAD                            = 95f5063 (사용자 커밋 14:57:24)
```

**상태 변경 없음:** `VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` ·
`VEHICLE_FIRMWARE_MODIFICATION=NO_GO` · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` ·
`KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `STINGER_SYSTEM_BINARIES=NOT_ACQUIRED` ·
`HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
`NAV_1_STATUS=CLOSED_WITH_LIMITATIONS` · `AUTO_RESUME=NOT_AUTHORIZED`.

**다음:** 사용자 리뷰 대기. **LGK-1 = `CLOSED_WITH_LIMITATIONS`** (원본 LGK·추출 기록·제공자 신규 설명 확보 시 재개 검토).

---

## 2026-12-15 (후속2) — ACQ §3~§7 정정: 통계 하향 · 인벤토리 · Baseline 검증 · K3 업데이트 평가

**사용자 `APPROVED_WITH_MINOR_CORRECTIONS` §3~§7 반영.** 상세: `handoff/ACQ-1-CORRECTIONS-FINAL.md` §8 ·
`handoff/INV-1-RESULT.md` · `handoff/BASE-1-RESULT.md` · `handoff/UPD-1-RESULT.md`.

### §3 하향 판정

| 항목 | 정정 | 근거 |
|---|---|---|
| `KR_LGK_CONTAINS_EXT4_IMAGES` | **`UNVERIFIED`** (기존 `STRONG_INDICATOR`) | 기대 26,570.04 / 관측 26,748 / σ 163.00 / **z=+1.09** — 랜덤과 구분 불가 |
| `KR_LGK_CONTAINS_ANDROID_SPARSE` | **`UNVERIFIED`** | λ=0.4054, **P(X≥2)=6.30%**, 오프셋 4 KiB 비정렬 |
| `KR_LGK_ENCRYPTION_STATUS` | **`UNVERIFIED`** | — |
| `LGU_TARGET_PLATFORM_DISTINCT` | **`TRUE`** | 대상 상이 확정 |
| `LGU_VS_LGK_FORMAT_COMPATIBILITY` | **`UNVERIFIED`** | 형식 대조 미수행 |
| `LGU_DIRECT_TOOL_APPLICABILITY` | **`NOT_ESTABLISHED`** | — |
| `LOG_1_UPDATER_IDS_MATCH_FSTAB` / `LOG_1_SAFE_SLOTS_ARE_UPDATE_TARGETS` | **`UNVERIFIED`** | 숫자 일치 ≠ 대응 |

### 신규 확정 증거 — 원문 재확인

| 항목 | 원문 | 판정 |
|---|---|---|
| **2 CPU** | `Brought up 2 CPUs` | `CONFIRMED` — **커널이 기동한 CPU 수의 직접 증거**. 전체 물리 코어 수는 별도 근거 없이 확정 안 함 |
| **boot0/boot1 각 8.00 MiB** | `mmcblk0boot0 ... partition 1 8.00 MiB` / `boot1 ... partition 2 8.00 MiB` | **개별 8 MiB (합계 16 MiB)** |
| framebuffer | `framebuffer_800x480_32bpp` | `CONFIRMED` |
| SoC/CPU/커널 | `tcc893x` / MIDR `0xC09`(Cortex-A9) / `Linux 3.1.10-tcc` 2025-01-14 | `CONFIRMED` |
| 커널 보고 메모리 | `Memory: 32MB 1667MB = 1699MB total` | `CONFIRMED` (물리 RAM 아님) |

**미확정**: 물리 RAM · SoC 서브모델 · CPU ABI · 정상 부팅 런타임 Android 버전. AVD/QEMU 설정값
(`800×480`/`cortex-a9`)은 실차 근거가 아니며 **커널 로그 원문 라인만** 인용한다.

### INV-1 인벤토리

- 국내 updater 바이너리 **`NOT_ACQUIRED`**; `HKMC_SwUpdate` count **0**(`scan48_component_identifiers.json`).
- K3 `TelechipsSystemUpdater` 12,017 B / `UpgradeCheckBox.apk` 234,211 B = **`INVENTORY_CONFIRMED`**(목록만, 실제 바이너리 미확인; 기능·역할 `UNVERIFIED`).
- K3 인벤토리 추가 존재: `upgrade_parser` 83,312 B · `confirm_upgrade` 98 B · `updatesplash` 9,464 B · `recovery-resource.dat` 1,390,187 B = **`INVENTORY_CONFIRMED`**.
- `upstream/android_kernel_kia_tcc893x` = Linux 3.1.10(소스 트리; 바이너리 동일성 아님).
- `upstream/hyundai-igas-firmware-tools/hyundai_crack.py` = **키 복구 공격 도구 — 존재만 기록, 분석·실행 금지**.

### UPD-1 (§6·§7)

- K3 자산 **로컬 부재**(`stock_raw/` 0 B, `selected/`·`deodex-container/`·`jadx-container/` 파일 0건,
  `modded_fixed/` = `SNAP_zero_8k.bin` 8,192 B), `mac-removal-log.json`은 원격 검증 후 로컬 제거 기록.
  `K3_LOCAL_AVAILABILITY=REMOTE_ONLY`(BC250), `~/.ssh/config`에 `bc250` 별칭 없음.
- **§6 = `BLOCKED_BY_REMOTE_ACCESS`** (`K3_SYSTEM_IMAGE_PREVIOUSLY_ACQUIRED=TRUE`, `LOCAL_COPY=REMOVED`,
  `REMOTE_CURRENT_STATUS=UNVERIFIED`, `BC250_ACCESS=UNRESOLVED_FROM_CURRENT_ENV`, `UPD_1_INVENTORY_STATUS=COMPLETED`,
  `UPD_1_BINARY_ANALYSIS_STATUS=NOT_PERFORMED`, `TECHNICAL_IMPOSSIBILITY=NOT_ESTABLISHED`).
- **§7 동일성 6계층**: 동일 이름 `TRUE` · 유사 역할 `UNVERIFIED` · 동일 구현 `UNVERIFIED` ·
  동일 바이너리 `NOT_ESTABLISHED` · 플랫폼 계열 관측 일치 `TRUE` · 국내 적용성 `UNVERIFIED`.
- **LGK-3B 비교 입력 목록** 작성(UPD-1 §4) — **착수 안 함**.

**상태 변경 없음**: `VEHICLE_ADB_ROOT=NO_GO` · `VEHICLE_APP_INSTALLATION=NO_GO` ·
`VEHICLE_FIRMWARE_MODIFICATION=NO_GO` · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` ·
`KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `STINGER_SYSTEM_BINARIES=NOT_ACQUIRED` ·
`HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · `B_MIN_12=NOT_AUTHORIZED` ·
`LGK_1_STATUS=CLOSED_WITH_LIMITATIONS` · `LGU_1_STATUS=CLOSED_WITH_LIMITATIONS` ·
**`AUTO_RESUME=NOT_AUTHORIZED`**.

### ACQ 후속 승인 리뷰 정정 (2026-12-15, APPROVED_WITH_MINOR_CORRECTIONS)

상세는 `handoff/BASE-1-RESULT.md` §7, `handoff/INV-1-RESULT.md` §8, `handoff/UPD-1-RESULT.md` §4.2 참조.

- `Brought up 2 CPUs` = **커널이 기동한 CPU 수의 직접 증거**(전체 물리 코어 수 확정 안 함). `L2 512 KiB = PREVIOUSLY_DOCUMENTED_NOT_REVERIFIED`.
- 6개 updater 구성 요소(`TelechipsSystemUpdater`·`UpgradeCheckBox`·`upgrade_parser`·`confirm_upgrade`·`updatesplash`·`recovery-resource.dat`) = **`INVENTORY_CONFIRMED`**(실제 바이너리 미확인). 파일명만으로 기능·LGK 처리 역할 확정 안 함.
- `K3_SYSTEM_IMAGE_PREVIOUSLY_ACQUIRED=TRUE` · `LOCAL_COPY=REMOVED` · `REMOTE_CURRENT_STATUS=UNVERIFIED` · `BC250_ACCESS=UNRESOLVED_FROM_CURRENT_ENV` · `UPD_1_INVENTORY_STATUS=COMPLETED` · `UPD_1_BINARY_ANALYSIS_STATUS=NOT_PERFORMED` · `UPD_1_STATUS=BLOCKED_BY_REMOTE_ACCESS` · `TECHNICAL_IMPOSSIBILITY=NOT_ESTABLISHED`.
- **Codex `LGK-RESEARCH-AUDIT` 결과 확보 전 UPD-1 추가 분석 보류**. BC250 접속 설정 임의 변경 안 함.

### LGK-3B — K3 공식 패키지 출처 비교·UPD-1 재개 (2026-12-15)

상세: `handoff/LGK-3B-RESULT.md`(승인 §11 질문 8/8) · 해시: `handoff/LGK-3B-SHA256.txt`.

- **확보 경위**: 공식 Navigation Updater 261.124.0.217(KR/KM)로 2026-12-15 22:20:39~22:23:56 KST에
  `BD.KOR.SOP.061.250114.STD_H`(map 24147, mcode 1422) 다운로드 완료(`SCENE_UPDATE_DOWNLOAD_COMPLETE`).
  1,811,654,349 B / SHA-256 `98fdf141…c984fd`.
- **동일성 수준**: 연구자 v5 기록과 **크기·CRC32·MD5 3종 동시 일치** → 강한 보조 증거.
  `K3_LGK_ORIGINAL_IDENTITY=UNVERIFIED` 유지(자체 계산 ≠ 제조사 진본 인증).
- **Stinger 대조**: SHA-256 `7ebbbec9…e1b76b1` / CRC 292743048 / `.ver` 2행이 모두 자체 계산과 일치.
  양측 `size−0x804`에 `TER`, 동일 `.ver` 문법 → **구조 계열 일치 관측**, 내부 형식 동일성 `UNVERIFIED`.
- **K3 이미지 관계**: 6종 **전부** 해시 재계산·기록값 일치(5종 `stock_raw/`, `SYST`는 상위 경로 사본에서 `a3af1865…4fc0c8` 재확인).
  신규 LGK 내 이미지 해시 평문 0건(음성). 독립 추출 기록 없음 → `K3_IMAGE_LGK_DERIVATION_VERIFICATION=UNVERIFIED`.
- **UPD-1 재개**: `BC250_ACCESS=CONFIRMED_USABLE_VIA_EXISTING_KEY` · 6종 구성요소 읽기 전용 추출·일반 정적 분석 ·
  `UPD_1_STATUS=REOPENED_AND_SECTION6_ANALYZED_LIMITED` · `K3_UPDATER_INTERNAL_ARCHITECTURE=PARTIALLY_EVALUATED`.
  `K3_SYSTEM_IMAGE_LOCAL_COPY=REMOVED` 유지(Mac 사본 여전히 없음).
- **정정**: UPD-1 §3의 "`LGUInitDecrypt`가 K3 README에 존재"는 오기. README에 LGU 문자열 없음.
  K3측 근거는 `upgrade_parser`의 `LGUDecryptData`·`LGUCheckHash`·`LGUReleaseDecrypt`이며
  정확한 토큰 `LGUInitDecrypt`는 K3 바이너리 5종 0건 → `K3_UPDATE_SAME_NAME_OVERLAP=PARTIAL`.
  `K3_UPDATE_SAME_ROLE`·`SAME_IMPLEMENTATION`=`UNVERIFIED`, `SAME_BINARY`=`NOT_ESTABLISHED` 유지.
- **상태 유지**: `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` · `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` ·
  `STINGER_SYSTEM_BINARIES=NOT_ACQUIRED` · 실차 3종 `NO_GO` · `LGK_1=LGU_1=CLOSED_WITH_LIMITATIONS` ·
  `B_MIN_12=NOT_AUTHORIZED` · **`AUTO_RESUME=NOT_AUTHORIZED`**.

## 2026-12-16 후속 — UPD-1 §2·§4·§5 재개 (MD5 전제 확정 · LGU 명칭 등급 분리 · updater 아키텍처)

상세: `handoff/UPD-1-RESULT.md` §9(추가 판정, §1~§8 원문 보존) · 해시: `handoff/LGK-3B-SHA256.txt` §6.1.

- **§2 전제 PROVEN**: 연구자 기록 MD5 `a6c4b58cb6ae970578d868d74260e0ec` = **`upgrade.lgk` 전체 파일** MD5.
  좁은 후보(`.ver` `4d27c866…`, body `1c9058c0…`, trailer `6aba1c93…`)는 **불일치**.
  `K3_LGK_MD5_TARGET=WHOLE_FILE` · `K3_LGK_MD5_SCOPE_AMBIGUITY=RESOLVED`.
  v5가 `.ver` CRC32 행에 MD5를 병기해 생긴 모호성은 **계산으로 해소**됐다(`.ver`에 MD5 필드 없음, v4 스크립트는 CRC32/FNV-1a만).
- **동일성 5판정 변경 없음**: `K3_LGK_ORIGINAL_IDENTITY=STRONGLY_SUPPORTED` · `BYTEWISE=UNVERIFIED` ·
  `IMAGE_LGK_DERIVATION=UNVERIFIED` · `EXTRACTION_INDEPENDENTLY_REPRODUCED=FALSE` · `APPLICABILITY=UNVERIFIED`.
- **§4 명칭 등급 분리**: `upgrade_parser`는 **stripped**(`.symtab`/`.dynsym`에 `LGU`·`lpr1_*` **0건**).
  K3측 `LGUDecryptData`·`LGUFileSeek`·`LGUReleaseDecrypt`·`LGUCheckHash`는 `posixfs_*`/`lpr1_*` **로그용 문자열 리터럴**이며
  정의 심볼도 외부 참조 심볼도 아니다 → `K3_LGU_NAME_EVIDENCE_CLASS=STRING_LITERAL`.
  국내측 `LGUInitDecrypt`는 **로그 관측**에 한정. **명칭 공통성 ≠ 동일 구현**.
  `K3_UPDATE_SAME_NAME_OVERLAP=PARTIAL`(§8.3 정정 유지) · `K3_UPDATE_SAME_LGU_SYMBOL=FALSE`.
- **★ §5 신규 — 진단 함수 계열 일치**: 국내 `upgrade.log`의 `miscpartition_refresh`·`miscpartition_getfilename`·
  `lpr1_makefilepath`가 K3 `upgrade_parser`에 **동일 철자로 존재**하고, 로그 규약 `[함수명][소스행번호]`도 공통이다.
  `KR_K3_SHARED_FUNCTION_FAMILY=STRONG` · `KR_K3_SHARED_LOG_CONVENTION=VERIFIED` ·
  **`KR_K3_SHARED_IMPLEMENTATION=UNVERIFIED`**(바이트·제어흐름 동일성 증거 없음).
- **범위 축소 발견**: `TER`·`UPGRADET`·`0x804`가 5종 바이너리 **전부 0건**
  (`UpgradeCheckBox.odex` 1건은 `UPDATE_CENTER_RESPONSE` 내부 부분문자열 **오탐**) →
  **LGK 컨테이너 말미 파싱은 `upgrade_parser`에 없다.** "파티션 이미지 파서" 판정은 유지되고 범위만 좁아졌다.
- **CRC 필드 확정**: `.ver` = `dir|file|index|crc|size|flag`, 4번째 열은 **스트리밍 CRC32 signed 32-bit**(4/4 MATCH).
  355항목 전원 디스크 크기 일치, `HKMC_Navi_LCN.apk`의 크기 0은 **설계상 0바이트**(손상 아님).
- **상태**: `UPD_1_STATUS=IN_PROGRESS` · `BC250_ACCESS=AVAILABLE_VERIFIED` · `UPD_1_REMOTE_ACCESS_BLOCKER=RESOLVED` ·
  `UPD_1_INVENTORY_STATUS=COMPLETED` · `UPD_1_BINARY_ANALYSIS_STATUS=PARTIALLY_COMPLETED`.
- **제약·유지**: ARM 디스어셈블러 부재(`objdump` ARM 미지원·`eu-objdump` 실패·`capstone` 없음) →
  **명령어 수준 분석 미수행**. TSU·UCB 핵심 클래스 2종 baksmali 실패(14 중 12) → 메서드·문자열 근거 한정.
  `K3_SYSTEM_IMAGE_LOCAL_COPY=REMOVED` 유지(BC250 임시 추출만, Mac 보존 0). 실차 3종 `NO_GO` ·
  `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` · `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `AUTO_RESUME=NOT_AUTHORIZED` **유지**.

## 2026-12-16 UPD-1 §9 정정 + ARM 정적 분석 (리뷰 반영, EXP-20261216-UPD1-S9)

상세: `handoff/UPD-1-RESULT.md` **§9A**(부기, §1~§9 원문 보존). 핵심 상태만 기록한다.

- **정정 1 — 말미 처리 철회**: 직전 회차의 "LGK 말미 파싱은 `upgrade_parser`에 없다"를 **철회**.
  `TER`/`UPGRADET`/`0x804` **표현 미발견 ≠ 기능 부재**(크기 산술·시크 오프셋으로도 처리 가능).
  `UPGRADE_PARSER_TRAILER_HANDLING=UNVERIFIED` · `LGK_TRAILER_HANDLER=UNKNOWN` · `ALTERNATIVE_TRAILER_HANDLER=HYPOTHESIS`.
- **정정 2 — 함수 인벤토리**: `lpr1_` 고유 철자는 **34종**(직전 35는 오기). 이는 **로그 문자열 기반 계수**이며
  함수 개수가 아니다 → `UPGRADE_PARSER_LOG_FUNCTION_NAME_COUNT=34` · `ACTUAL_FUNCTION_COUNT=UNKNOWN`.
  Ghidra 자동 분할 `FUN_` **142개**는 **원본 함수 수가 아니다**.
- **정정 3 — 0바이트 APK**: 선언 0 = 디스크 0(**일치**)이나 **설계 의도는 미확정** →
  `ZERO_BYTE_APK_MANIFEST_SIZE_MATCH=TRUE` · `ZERO_BYTE_APK_DESIGN_INTENT=UNVERIFIED`(CRC 0이라 검증 불가).
- **정정 4 — 국내 적용성**: `K3_KR_UPDATER_LOG_TOKEN_OVERLAP=CONFIRMED` · `LOG_FORMAT_OVERLAP=CONFIRMED` ·
  `COMMON_CODE_LINEAGE=SUPPORTED`이나 **`IMPLEMENTATION_IDENTITY`·`BINARY_IDENTITY=UNVERIFIED`**.
  **국내 updater 확보에 실차 접근이 필수라는 결론은 적용하지 않는다**(별도 경로 가능성 미조사).
- **★ ARM 분석 환경 해소**: 기존 **Ghidra 12.2**(Mac·BC250, ARM `.sla` 16종) + **Temurin JDK 25**로
  ARMv7 headless 분석 성공. **신규 설치·다운로드 0** → `UPD_1_ARM_ANALYSIS_ENV=AVAILABLE` ·
  `UPD_1_ARM_TOOL_BLOCKER=RESOLVED`. (`objdump`는 BC250에서도 ARM 미지원 → Ghidra가 유일 경로)
- **`upgrade_parser` 구조(신규)**: **ELF32 ARM EABI5 PIE**, GCC `4.6.x-google`, **Full RELRO + BIND_NOW**, 비실행 스택.
  의존 **libc/libstdc++/libm** 3종, **`liblog.so` 없음** → logcat 아닌 자체 로그 경로.
  **stripped**(`lpr1_`·`miscpartition_`·`posixfs_`·`LGU` 심볼 **각 0건**). 문자열 2,137행 중 **코드 참조 805건**
  → 로그 리터럴은 죽은 문자열이 아니나, **같은 이름의 함수에 있다는 뜻은 아니다**.
- **★ 역할 분담 정정(신규)**: **`UpgradeCheckBox`(`com.lge.upgrade`)가 `upgrade.lgk`·`upgrade_parser`를 다루는 주체**
  (`Runtime.exec`/`getRuntime`/`waitFor` 보유)이며, **`TelechipsSystemUpdater`는 `update.zip`·`RecoverySystem.installPackage`
  계통**으로 **LGK 계열 문자열이 없다** → **두 파이프라인이 분리**되어 있다(직전 회차는 한 표에 병기했다).
  `confirm_upgrade`(98 B 셸) = `am broadcast -a com.lge.action.UPGRADE_STATE_CHANGED com.lge.upgrade`.
  TSU·UCB 모두 **`android.uid.system`** · 동일 빌드 문자열 · **minSdk/targetSdk 17/17**.
- **미달 1건(정직 기록)**: 디컴파일 C 의사코드는 **생성하지 않았다**(함수 경계·호출관계·문자열 참조까지).
  → `UPGRADE_PARSER_CONTROL_FLOW=PARTIALLY_RESOLVED`(VERIFIED 아님). 분기 조건·소스 함수 대응 **미확정**.
- **상태**: `UPD_1_STATUS=IN_PROGRESS` · `UPD_1_BINARY_ANALYSIS_STATUS=IMPROVED` ·
  `K3_UPDATER_INTERNAL_ARCHITECTURE=PARTIALLY_EVALUATED`.
- **유지**: `K3_SYSTEM_IMAGE_LOCAL_COPY=REMOVED`(BC250 임시만, Mac 보존 0) · `STINGER_SYSTEM_BINARIES=NOT_ACQUIRED` ·
  `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` · `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `B_MIN_12=NOT_AUTHORIZED` ·
  실차 3종 `NO_GO` · `AUTO_RESUME=NOT_AUTHORIZED` **변경 없음**. 복호화·키 추출·우회·수정 **0건**.

## 2026-12-16 UPD-1 §9B — DEX 메서드 수준 복원 + §2 정정 5건

상세: `handoff/UPD-1-RESULT.md` **§9B**(부기, §1~§9A 원문 보존). 해시: `handoff/LGK-3B-SHA256.txt` §6.3.

- **★ 차단 원인 정정**: `UpgradeCheckBox.apk`·`TelechipsSystemUpdater.apk`에 **`classes.dex`가 없다**.
  코드는 **짝 `.odex`** 에 있다 → §9A의 "baksmali 실패"는 **도구 문제가 아니라 입력 결손**이었다.
- **해소(신규 설치·다운로드 0)**: ODEX `dex_offset=0x28` 구간을 `dd`로 캐빙 → **Ghidra 12.2 내장 DEX 로더**
  (`Dalvik:LE:32:DEX_KitKat`). `.odex` 직접 import는 실패, 캐빙한 `.dex`는 성공.
- **★ 메서드 수준 복원**: UCB **클래스 40 / 메서드 288**, TSU **클래스 28 / 메서드 94**.
  `UpgradeChecker.onCreate/onBind/onDestroy`, `SystemUpdateService.rebootAndUpdate/getUpdateFileURL/
  getUpdateVersion/getInstallFile`을 **정의 수준에서 확인** → "메서드 수준 미확정" **해소**.
- **정정 §2.2**: `805`는 **정의된 문자열 데이터 항목 수**(`strAddrSet.size()`)이며 **XREF가 아니다**.
  `ptr_` 라벨은 **17종**뿐 → `STRING_CODE_REFERENCES=RESTATED`, 런타임 도달성은 여전히 `UNVERIFIED`.
- **정정 §2.3**: 양방향 배타 확인(UCB: `upgrade.lgk` 1 / `update.zip` 0 · TSU: `upgrade.lgk` 0 /
  `update.zip` 6 + `RecoverySystem.installPackage`) → `UPDATE_PIPELINE_COMPLETE_INDEPENDENCE=SUPPORTED`.
- **정정 §2.4**: `android.uid.system`은 **선언**이며 **실제 UID·서명 적합성·런타임 부여는 `UNVERIFIED`**.
- **정정 §2.1**: 로그 경로 실체 **`/ivibackup/recovery/upgrade.log`**(`UPGRADE_LOGFILE`).
- **정정 §2.5**: **미달 1건(디컴파일) 유지** — 헤드리스 안전 내장 스크립트 미확정 → `NOT_PERFORMED`.
- **하향**: UCB `Runtime.exec` 참조는 있으나 **경로 문자열 부재** → "파서 exec"는 `HYPOTHESIS`.
- **유지**: `RUNTIME_REACHABILITY=UNVERIFIED` · `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` ·
  `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` · `K3_SYSTEM_IMAGE_LOCAL_COPY=REMOVED` · 실차 3종 `NO_GO` ·
  `AUTO_RESUME=NOT_AUTHORIZED` **변경 없음**. 복호화·키 추출·우회·수정·실행 **0건**.

## 2026-12-16 UPD-1 §9C — 리뷰 반영 필수 정정 + 종료 제안

상세: `handoff/UPD-1-RESULT.md` **§9C**(부기, §1~§9B 원문 보존).

- **§2.1 하향**: `PREVIOUS_BAKSMALI_FAILURE_CAUSE=UNVERIFIED`. 원 실행 명령·오류 로그가 남아 있지 않아
  §9B의 "입력 결손이 원인"은 **철회**. `classes.dex` 부재는 **사실로 유지**하되 **실패 원인과 분리**한다.
- **§2.2 하향**: `805`=`DEFINED_STRING_DATA_COUNT` · `17`=`PTR_LABEL_COUNT` ·
  **`TOTAL_CODE_XREF_COUNT=UNVERIFIED`**. 805를 XREF로 쓴 **5개 지점을 열거**하고 §9C.2로 대체.
- **§2.3 하향**: 계통별 연관은 `STATICALLY_SUPPORTED`이나 **`UPDATE_PIPELINE_MUTUAL_EXCLUSIVITY=UNVERIFIED`**
  (문자열 0건은 동적 조립·공용 헬퍼·위임을 배제하지 못함).
- **§2.4 분리**: 로그 경로는 **리터럴만 `VERIFIED`**, 코드 참조·런타임 기록은 `UNVERIFIED`.
  **국내 동일 동작 미확정**(`K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED`).
- **§3 파서**: `dxclass.py` **보존**하되 **개별 승인 없이 생성**됐음을 명시하고, 출력은
  **`PARSER_DERIVED`**(완전한 의미 분석 아님)로 등급 하향. 추가 파서·Ghidra 스크립트 개발 **중단**.
- **§4 제한적 연구(기존 산출물 재집계만, 신규 실행 0)**: UCB=매체 이벤트 구동+브로드캐스트(16 액션),
  TSU=바인더+Activity 4종+`ISystemUpdateCallback`. `UpgradeStateManager`·`IviFastbootManager.closeBootLogo`·
  `ro.lge.sw_version`/`misc.version.*` vs 원격 응답 · UCB 백업/복구 어휘 존재(TSU 0건) · **UCB `com.lge.ivi.*` 5종 의존**.
- **§5 종료 제안**: **`UPD-1 = CLOSED_WITH_LIMITATIONS`**. 5문항은 전건 응답했으나 **핵심 목표
  (`KR_APK_INSTALL_PATH`·`KR_SIGNATURE_TRUST_POLICY`·`KR_ADB_ACCESS_POLICY`·`KR_APPLICATION_LAUNCH_PATH`)** 에
  **기여 없음**이고, 남은 미확정은 **디컴파일·재캐빙**을 요구하는데 둘 다 **미승인**이다.
- **유지**: `STINGER_SYSTEM_BINARIES=NOT_ACQUIRED` · `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` ·
  `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` · `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · 실차 3종 `NO_GO` ·
  `AUTO_RESUME=NOT_AUTHORIZED` **변경 없음**. 신규 다운로드·설치·개발·추출·복호화·실행·commit **0건**.

## 2026-12-16 연구 방향 전환 — UPD-1 종료 · QEMU/K3 GT 재개

상세: `handoff/QEMU-RESUME-PLAN.md`. `UPD_1_STATUS=CLOSED_WITH_LIMITATIONS` **확정**(§9D 미수행).

- **UPD-1 종료**: §9C 승인으로 종료. **추가 분석·§9D 미수행**. 프로젝트 전체는 **계속**.
- **B-MIN-10/11 재평가(핵심)**: 두 회차 실패는 **K3 구동 불가의 근거가 아니다**.
  - B-MIN-10 = **`EXTRA_QEMU_ARGS` 누락** → `-cpu cortex-a8` 절 부재 → `Uncompressing Linux` **967회** 루프.
  - B-MIN-11 = **`IMG_DIR` 미설정** → AOSP `default/armeabi-v7a`로 **대체 실행**
    (`system.img`·`ramdisk`·`partition size`·`target_product` 전부 불일치 → **B-MIN-2와 비교 불가**).
  - 두 회차 모두 **설정·하네스 축**이며 기술적 불가가 아니다.
- **기술적 불가로 입증된 것(좁다)**: QEMU 공식 ARM machine에 TCC893x **없음**(N-11) ·
  mainline `mach-tcc8k` **부재** · TCG **속도 한계**(Guest 270 s 필요).
  **그 외 항목은 "불가"로 입증되지 않았다.**
- **두 기준선 구분**: AM3/V-1R(Generic API17, `system_server` **정상**) ↔
  B-MIN-2(Hybrid K3 OEM `SYST`, **zygote까지**·`system_server` **미기동**). 서로 대체하지 않는다.
- **Track A 우선**: 병목은 **VM2**(`system_server`)이며 원인은 `surfaceflinger` SIGSEGV(pid 53).
  `SURFACEFLINGER_CRASH_CAUSE=UNVERIFIED` — **그래픽 백엔드 부재 가설은 반증 방향**(B-MIN-3).
- **Track B 종료(평가만)**: `qemu-11.1.3-tcc893x`의 `hw/arm/tcc893x_stinger_research.c`는
  **155줄 연구용 스텁**(Cortex-A9/64 MiB/MMIO marker·exit), **미빌드** → **Android 부팅 불가**.
  `NEW_QEMU_IMPLEMENTATION=NOT_APPROVED` **유지**.
- **★ 원본 보호**: B-MIN-2 `images/system.img` = `SYST_stock.img` **hardlink**(inode `1007561`, mode 400)
  → **in-place 쓰기 시 동결 원본 손상**. 실행마다 **사본 필수**.
- **`SYST_mod_safe.img`(`35f086f5…`) 사용 금지** — 서명 검증 우회(`compareSignatures`)·Engineering Mode·
  ADB 활성 패치 포함 → §7 금지 항목. 분석 대상으로도 쓰지 않는다.
- **하네스 결손 7건**(D1~D5 + `BASELINE_IMG_PREFLIGHT` 부재) 미수정 → **거짓 양성 재발 위험**.
- **보존 확인**: K3 원본 6종 전부 · 하네스 v11.6 `766a8f97…`/v11.7 `627f67d1…` **실물 해시 일치** ·
  emulator 25.2.5.0 `3cb37877…`. BC250 여유 **303 GiB**, 1회 작업 **≈2.8 GiB**.
- **승인 요청**: **A-1**(하네스 보수 + VM1 재현, Guest 1회) · A-2(OEM 파일 사본 편집) · A-3(하네스 수정).
- **유지**: `STINGER_SYSTEM_BINARIES=NOT_ACQUIRED` · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED` ·
  `KR_SIGNATURE_TRUST_POLICY=UNKNOWN` · `HYBRID_RESEARCH=PAUSED_WITH_LIMITATIONS` · 실차 3종 `NO_GO` ·
  `AUTO_RESUME=NOT_AUTHORIZED`. **Guest 0회** · 다운로드 0 · 비용 0 · commit 0.

### B-MIN-12 — VM1 재현 실행 (2026-12-16, Guest 1회·A-1 승인)

**VM1 = SUCCESS.** 승인 §7 정의(실제 K3 `/system` 마운트 **AND** Guest Shell 접근)를 충족.
`VM1_SYSTEM_MOUNTED=YES` · `VM1_GUEST_SHELL=RESPONSIVE` · `VM1_RESULT=SUCCESS`.
마운트 `/dev/block/mtdblock0 /system ext4 ro,relatime,data=ordered` · shell `uid=0(root)`.

- **실제 K3 이미지 사용 확인**: `system.img` `a3af1865…` (676,331,520 B) · nand `size=0x28500000` ·
  fingerprint `LGE/koecn/koecn:4.2.2/JDQ39/user.kim.eungyeong.20250114.112917:user/release-keys` ·
  `ls /system/app`에서 `AutoTool.apk` 등 OEM 앱 확인. **AOSP 기본 이미지 대체 아님.**
- **게이트 4/4 실제 검증 PASS** — `BASELINE_IMG_PREFLIGHT=PASS`, `BASELINE_ARGV_CHECK=YES`,
  `ORIGINAL_IMAGE_PROTECTION=PASS`, `GUEST_ISOLATION_PREFLIGHT=PASS`.
  **부정 시험 4건**(IMG_DIR 미설정 / 위조 system.img / EXTRA_QEMU_ARGS 미설정 / hardlink) 모두
  **rc=40으로 Guest 실행 전 차단**됨을 사전에 증명했다.
- **A-3 실질 내역**: 이 계보(b-min-2)에는 **D1(`record_pid`)·D3(`G5_staged`)·D4(`G6_guest_sha_lines`)·D5(S1)가
  존재하지 않았고** D2는 이미 수정되어 있었다 → 신규 구현은 **G1(`BASELINE_IMG_PREFLIGHT`)과 `IMG_DIR` AOSP
  폴백 제거(L73)** 뿐이다. 계획서의 "결손 7건" 계상은 **정정**한다. 추가로 VM1 증거 블록
  (`/system` 마운트 출처·OEM 식별자)을 **D 블록 앞에** 삽입했다(D 블록은 SF crash loop에서 멈춘다).
- **실패는 동일 재현(결정론적)**: SF 54회·media 54회 crash, **0.20회/초 = B-MIN-2와 완전 일치**.
  `waitpid status = 0x0000000b` → **SF와 media의 SIGSEGV가 실측으로 확정**되었다(기존 추정 → 실측).
  두 프로세스가 **항상 1:1로 동반 사망**. `system_server=0`, `Zygote running`,
  `B_sys_boot_completed=<empty>`. logcat은 3줄에서 `read: unexpected length. Expected 38, got 30`으로 끊겨
  **프레임워크 내부 로그는 획득 불가**.
- **자원·보존**: 실사용 **2.8 GiB**(4 GiB 상한 목표 준수, 샘플링 감시) · run1 100 MiB ·
  BC250 171G 사용/303G 여유 **실행 전후 동일** · 잔존 프로세스/마운트 **0** ·
  동결 원본 6종 SHA-256 **before≡after** · `stock_mode_after=400` · `INPUT_HASHES_MATCH` ·
  `TIME_CAP_REACHED_BY_TIMEOUT`(rc=10) · **자동 재시도 0** · **commit/push 0** · 다운로드/비용 0.
- **자체 결손 1건(정직 기록)**: 최초 보고에서 `VM1_OEM_PRODUCT=NO`가 출력되었으나 이는 **게이트 awk의
  파싱 오류**(`getprop`는 값을 값만 출력)였다. 원 증거는 정상이며 **VM1 판정에는 영향 없음**
  (성공 조건은 마운트 + shell). 파서는 **미수정** — 차기 실행에서 고칠 필요가 있다.
- **미검증 유지**: `SURFACEFLINGER_CRASH_CAUSE=UNVERIFIED` · `SYSTEM_SERVER_FAILURE_CAUSE=UNVERIFIED` ·
  Hybrid `system_server` 실현성 · OEM toolbox 구성 · `K3_TO_DOMESTIC_APPLICABILITY=UNVERIFIED`.
  `TECHNICAL_IMPOSSIBILITY=NOT_ESTABLISHED` · `TCC893X_NATIVE_EMULATION=NOT_IMPLEMENTED`.
- **유지**: `VEHICLE_ADB_ROOT`/`APP_INSTALLATION`/`FIRMWARE_MODIFICATION=NO_GO` ·
  `TRACK_B_IMPLEMENTATION=NOT_APPROVED` · `UPD_1_STATUS=CLOSED_WITH_LIMITATIONS` ·
  `AUTO_RESUME=NOT_AUTHORIZED` · `SYST_mod_safe.img` **미사용** · 서명검증 무력화·인증정보 추출 **0건**.
- **다음**: A-2 승인 요청(SF 단일 원인 격리, `egl.cfg`/EGL 레이아웃) → SF 원인 확정 후 VM2.
  상세는 Git 제외 `handoff/B-MIN12-RESULT.md`.

### B-MIN-13 — SF 초기화 크래시 원인 규명 (2026-12-16, Guest 0회·정적 전용)

**Guest 실행 0회.** 이미지 사본 편집은 A-2 대상이므로 **실행하지 않았다.**
상세는 Git 제외 `handoff/B-MIN-13-RESULT.md`.

**⚠ 먼저 정정 — 인수인계된 톰스톤은 B-MIN-12 산출물이다**

`tombstones/tombstone_0*` 10종은 md5가 `/tmp/a2tomb.V9vc5H/tb/*` 및 `/tmp/ud12/h.img`(`/data`)와
**전부 동일**하고, 이미지 내부 타임스탬프 `19:25~19:27`이 **B-MIN-12 실행 구간**과 일치하며,
콘솔의 `pid 812 … status = 0000000b`가 톰스톤 `pid: 812`와 일치한다.
`b-min-13-20261216/run1/`은 **비어 있고**, `run-boot-trace.b-min-13.sh` SHA-256은
**B-MIN-12 판본과 동일**(`469b071d…`)하다. → **B-MIN-13은 실행된 적이 없다.**
출처 혼동 방지를 위해 `tombstones/PROVENANCE.md`를 추가했다.

**원인 — 명령어 수준 확정** (`SURFACEFLINGER_CRASH_CAUSE` `UNVERIFIED` → **`IDENTIFIED_STATIC`**)

- `libui.so` `0x70ee`의 `ldr r7, [r0, #64]`, `r0`=`mAllocDev`=**NULL**, fault addr **`0x40`**
  (`hw_device_t` 64 B + `alloc` offset 0x40). 구형 `libui`는 **NULL 검사를 하지 않는다.**
- 선택 경로는 `ro.board.platform=tcc893x` 매칭 → **`/system/vendor/lib/hw/gralloc.tcc893x.so`**
  (inode 3158, 13,468 B). 톰스톤 메모리 맵이 **이 경로와 `libUMP.so`를 실제 매핑**한다.
  → **"gralloc 모듈 부재·로드 실패" 가설 기각.** **모듈 로드 ≠ 디바이스 open 성공.**
- `alloc_device_open`이 `ump_open` 호출 → `libUMP.so`의 디바이스는 **`/dev/ump` 단일** →
  goldfish 커널에 **부재** → **-1 반환** → `mAllocDev` NULL 유지 → 할당 시 `0x40` 크래시.

| 가설 | 기존 (B-MIN-4 §6-f.8) | **B-MIN-13 정정** |
|---|---|---|
| G1 `gralloc.tcc893x` → `/dev/ump` 부재 | `PLAUSIBLE` | **`CONFIRMED_BY_DISASSEMBLY`** (런타임 전 `CONFIRMED` 아님) |
| G6 SF·media **공통 원인** | `UNVERIFIED` (지지 안 함) | **`REFUTED`** — media는 `audio.primary.tcc893x.so` `reset_mixer_state+15`, fault **`0x4`** 로 **별개 지점** |

**수정 후보 검증** — `gralloc.default.so`의 module `open`은 `strcmp(id,"gpu0")` 분기에서
`alloc_device_t` 104 B를 할당하고 **`str r0,[r4,#64]`로 alloc(0x40) 슬롯을 채운다**
(`alloc_device_open` 심볼은 export하지 않지만 **인라인 보유**). → NULL 역참조 해소 **예상**(실행 미확인).

**산출물** — `stage_derived_system.py`(생성/검증 + `proof_version=1` 발행, 원본 read-only) ·
`patch_derived_image_gate.py`(**opt-in** `DERIVED_IMG_GATE`, 기본 비활성) ·
`mock_gate_test.sh`(9케이스) · 증거 10종.
파생 이미지: 파일 **3,174→3,173**(정확히 1개 삭제) · `e2fsck -fn` **clean** ·
**신규 inode(`links=1`)** · `system.img` `034edaa3…`.

- **게이트 = 화이트리스트(완화 아님)**: `system.img` **1개만** 차이 허용, 그 조건도
  `removed_paths` 정확히 1개 · `added/content_diff=<none>` · `e2fsck_clean=YES` · `verify_status=PASS` ·
  `derived_sha256` 일치 · `baseline_sha256`=동결 원본. **kernel/ramdisk/userdata는 proof와 무관하게 기준선 일치 필수.**
  기존 `EXPECT_SYSTEM=a3af1865…` 기준선 게이트를 **우회·완화하지 않았다.**
- **MOCK 검증 9건**: 정상 proof **rc=0**(5게이트 PASS, `MOCK MODE` 도달) / 나머지 **8건 rc=40 차단**
  (proof 미설정·`removed_paths` 위조·`derived_sha256` 위조·`content_diff` 주장·`added_paths` 주장·
  proof 부재·kernel 변조·타 이미지 대조).
- **원본 보호**: 동결 원본 6종 **무수정**(`a3af1865…` before≡after, `mode=400`, `inputs-before≡after`).
- **(A-2 이전 판정 — A-2로 대체됨)**: `FIX_EFFECT=UNVERIFIED` · `SYSTEM_SERVER_FAILURE_CAUSE=UNVERIFIED` ·
  `GRAPHICS_BACKEND_USABLE=UNVERIFIED` · `HWC_TMEM_IMPACT=UNEVALUATED`.
  (A-2 이전) 잔여 병목 경고: SF가 살아나도 `hwcomposer.tcc893x`의 `/dev/tmem`·`/dev/overlay` 부재로
  `system_server` 기동에 도달하지 못할 가능성이 높다고 보았다 → **A-2에서 `system_server` 기동 확인(예측 빗나감)**.
- **(A-2 이전) 승인 요청 = A-2 단일 항목**: 파생 `system.img` + `DERIVED_IMG_PROOF`로 Guest 1회.
  **→ 승인 후 1회 실행 완료(2026-12-17, 1/1 소비). 상세 = `handoff/B-MIN-13-RESULT.md` 부록 A-2.**

**A-2 실행 결과 (2026-12-17, Guest 1/1 소비)**

```
FIX_EFFECT                  = CONFIRMED        (SF 크래시 실제 제거 — 54회 → 0회)
SURFACEFLINGER_CRASH_CAUSE  = CONFIRMED        (제거 시 소멸 = 인과 확정)
VM2                         = PARTIAL          (5개 기준 중 3개 달성)
SYSTEM_SERVER_STARTUP       = ACHIEVED         (pid 256 생존, PMS 패키지 94개 응답)
SYSTEM_SERVER_FAILURE_CAUSE = SUPERSEDED       (기동 실패 아님 → 부팅 미완료 문제)
BOOT_COMPLETED              = NOT_OBSERVED     (`sys.boot_completed` empty, bootanim running)
FRAMEBUFFER_RENDER          = NOT_OBSERVED     (614,400 B 전면 0, screencap before≡after)
GRAPHICS_BACKEND_USABLE     = PARTIAL          (display 등록 ok / 출력 없음)
HWC_TMEM_IMPACT             = NOT_EVIDENCED    (SF 사망 요인 아님)
MEDIA_CRASH_SITE            = CONFIRMED        (reset_mixer_state+15, `ldr r2,[r0,#4]`, r0=NULL)
MEDIA_CRASH_ROOT_CAUSE      = PLAUSIBLE        (mixer_open 실패 ← Guest 커널 ALSA 카드 부재, 정적)
LOGCAT_RUNTIME              = BROKEN           (Logger ABI 불일치 지속)
```

- **병목 이동**: SF → `media`(audio HAL NULL mixer) + 렌더 경로. **Guest 환경(커널 사운드 장치 부재)** 문제,
  실차 AVN 오디오와 무관. **승인 소비 완료** — 추가 Guest는 신규 승인 필요.
- **다음 후보(모두 `NOT_APPROVED`)**: A-3(`audio.primary.tcc893x.so` 1개 제거 파생 이미지 Guest 1회) ·
  A-4(`boot_completed` 후에도 fb 0이면 `hwcomposer.tcc893x` 1개 분리).

**A-3 / A-3R 실행 결과 (2026-12-17~18 · 상세 = `handoff/B-MIN-13-RESULT.md` 부록 A-3·A-3R)**

```text
A-3  MF3_MEDIA_SIGSEGV      = RESOLVED      (audio.primary.tcc893x.so 제거 → media 시작 54→1, 종료 54→0)
A-3  MF1_SF_STABILITY       = MAINTAINED    (SF 종료 0회 유지)
A-3  OBSERVATION_CHANNEL    = DEGRADED      (observer 15행 정지 · obs 5파일 · INNER_OBSERVER_RC 없음)
A-3R OBSERVATION_CHANNEL    = RESTORED      (207행 · 29전사 · INNER_OBSERVER_RC=0)
A-3R MF2_SYSTEM_SERVER      = ACHIEVED      (pid 259, 76.2 s 생존)           [A-3: UNKNOWN]
A-3R MF4_PACKAGEMANAGER     = ACHIEVED      (PMS 94개 응답)                  [A-3: UNKNOWN]
A-3R AUDIO_HAL_RUNTIME_SELECTION = CONFIRMED (audio.primary.default.so 매핑) [A-3: UNVERIFIED]
     VM2                    = PARTIAL       (4/5 — ⑤ Activity/렌더 미달)
     BOOT_COMPLETED         = NOT_OBSERVED  (빈 값, bootanim running)
     GRAPHICS_RENDER        = NOT_OBSERVED  (fb 614,400 B 전면 0)
     DEBUGGERD_CRASH_CAUSE  = UNVERIFIED    (재현 확인, 원인 미확인)
     DEBUGGERD_OBSERVER_CAUSALITY = REFUTED (같은 크래시에서 관측 완주)
```

- **A-3R은 A-3 이미지(`eacee6cb…`)를 그대로 사용**했다(HAL·이미지 편집 0건). 변경은 **관측기 내부**뿐:
  개별 명령 상한 5 s(`adb_s`/`adb_pull`/`adb_push`/`adb_raw`) + R 블록 48 s + 전역 마감 258 s ≤ 270 s.
- **관측 실패 원인(확정)**: 개별 명령 시간 상한 부재. `props.txt`의 한 명령이 반환되지 않아 잔여 약 192 s 전부 소모.
- **남은 병목 = 렌더/부팅 완료 축 하나**: `mAllDisplayBlankStateFromPowerManager=2` · `bootanim` 미종료 · fb 전면 0.
  → **A-4에서 HWC 축은 `REFUTED`로 종결**(부록 A-4). 남은 축은 **"게시는 되는데(flips=8) 표시 내용이 왜 0인가"**다.
- **유지**: `VEHICLE_ADB_ROOT`/`APP_INSTALLATION`/`FIRMWARE_MODIFICATION=NO_GO` ·
  `TRACK_B_IMPLEMENTATION=NOT_APPROVED` · `UPD_1_STATUS=CLOSED_WITH_LIMITATIONS` ·
  `AUTO_RESUME=NOT_AUTHORIZED` · `SYST_mod_safe.img` **미사용** · 서명검증 무력화·인증정보 추출 **0건** ·
  **A-2/A-3/A-3R/A-4 Guest 각 1회(1/1 소비, 재시도 0)** · 다운로드 0 · 비용 0 · commit/push **0건**.

**A-4 실행 결과 (2026-12-18 · 상세 = `handoff/B-MIN-13-RESULT.md` 부록 A-4)**

```text
A-4  SINGLE_VARIABLE        = /vendor/lib/hw/hwcomposer.tcc893x.so  (A-3 대비 1개, 파생 b12aec94…)
A-4  VARIABLE_EFFECTIVE     = YES    (SF 라이브 맵 hwcomposer 0건 · gralloc.default.so 5건)
A-4  COMPOSITION_PATH       = FBDEV_GRALLOC_DEFAULT  ("h/w composer not present and enabled")
A-4  DISPLAY_OUTPUT         = NOT_ACHIEVED (fb md5 6f3ec34d… · screencap fd597ced… = A-3R과 동일)
A-4  PARTIAL_IMPROVEMENT    = NONE
A-4  REGRESSION             = NONE   (SF·media·system_server·PMS·Audio HAL 전부 유지)
     HWC_BLOCKER            = REFUTED   ← A-3R의 PLAUSIBLE을 실측으로 종결
     VM2                    = PARTIAL (4/5 — ⑤ 렌더 미달, A-3R과 동일)
     BOOT_COMPLETED         = NOT_OBSERVED (빈 값, bootanim running)
     FLIPS_VS_FB_ZERO_DISCREPANCY = UNVERIFIED (flips=8 게시 ↔ fb 표시 내용 0 — 신규 미해결 질문)
```

- **A-4는 A-3R 하네스(`a83460f9…`)와 A-3 이미지(`eacee6cb…`)를 그대로** 쓰고 **HWC 모듈 1개만** 추가 제거했다.
  게이트는 **정확집합 1행 추가** + `EXPECT_DERIVED_SET` 신설(MOCK 7케이스 전건 통과). **패턴 완화 0건**.
- **결정적 결과**: HWC를 제거하니 SF가 `gralloc.default.so` + `fbdev` 폴백으로 **실제 전환**됐으나
  **픽셀은 1바이트도 변하지 않았다**(fb·screencap 해시가 A-3R과 완전 동일) → **HWC는 병목이 아니었다**.
- **신규 관측**: `flips=8`(게시 8회) · `last eglSwapBuffers() time: 0.000000 us`(GLES 경로 미사용 =
  fbdev `fbPost` 추정) · visible layer `BootAnimation` 1개(+Dim 2) · `mHasContent=false` · VSYNC disabled.
  남은 축은 **"게시는 되는데 표시 내용이 왜 0인가"**다(`FLIPS_VS_FB_ZERO_DISCREPANCY=UNVERIFIED`).
- **자체 결함 기록**: A-4 추가 probe(`R_hw_vendor`/`R_hw_system`)가 Guest 경로를 잘못 썼다
  (`/vendor/lib/hw`, `/lib/hw` — 실제 `/system/vendor/lib/hw`, `/system/lib/hw`). 판정은 SF 라이브 맵과
  `dumpsys`의 독립 증거로 확보했고 **정정만을 위한 Guest 재실행은 하지 않았다**(승인 §2).
  ★ 빈 파일 반환으로 **부재 판정이 vacuous** → `A4_HWC_MODULE_ABSENT_VERIFIED=NO`(미검증 강등).
  `A4_COMPOSITION_PATH`는 3개 독립 증거로 **유지**(부록 A-4.8).
- **유지**: 위 항목 전부 불변. **A-4 Guest 1/1 소비 — 추가 Guest는 신규 승인 필요.**
