# STG02 TCC893x/QEMU 타당성 통합 보고서

작성일: 2026-11-30
최종 갱신: 2026-11-30 (B2-A/B2-B/B3-A1 승인 반영, §22–§30 추가)

## 1. 작업 ID

`STG02` 보완 통합. 신규 작업 ID를 생성하지 않았다.

## 2. 목적

기존 TCC893x BSP 연구, 공개 `C457/android_kernel_kia_tcc893x` 커널 연구, QEMU 지원 조사, IONIQ 5 비교 연구와 이번 기술적 정정을 한 문서로 통합한다. 국내 순정 커널 확보나 동일 빌드 확인으로 승격하지 않는다.

## 3. 범위와 전제

- 공개 웹 정적 열람과 기존 승인 자료의 재활용만 사용했다. 이번 문서 작성 턴에서 신규 외부 조회는 하지 않았다.
- 전체 clone, 소스 다운로드, 빌드, QEMU 실행, 미검토 코드 실행, 실차 접근, ADB/Root, 설정 변경은 하지 않았다.
- 원본 실차 로그의 반복 분석은 하지 않고 승인 보고서의 확인값만 재활용했다.
- 공개 커널 트리의 값은 공개 증거이며 실차 직접 확인값이 아니다.

## 4. 기술적 정정

이번 갱신은 `APPROVED_WITH_CORRECTIONS / COMPLETED_WITH_LIMITATIONS` 범위에서 필요한 항목만 재확인했다. 전체 커널 분석과 기존 무결성 검증은 반복하지 않았고, 신규 작업 ID는 만들지 않았다. 공개 웹 조사 결과와 BC250 검증 working tree의 로컬 정적 분석 결과를 아래에서 구분한다.

### 4.1 승인된 정정 10개

| 번호 | 정정 | 이번 확인 결과 |
|---|---|---|
| 1 | L2 Cache 512 KiB는 l2x0 초기화와 소스 근거를 분리해 판단한다. | Baseline과 승인된 실차 log 관찰값은 512 KiB다. 원본 로그는 재분석하지 않았다. C457 소스에는 `arch/arm/mach-tcc893x/io.c:146-149`에서 `CONFIG_CACHE_L2X0` 조건부 `l2x0_init(0xFB000000, 0x70150001, ~0x022A0000)`가 있고, 직전 주석은 `Way size = 32KB, Associativity = 16Way, Total = 512KB`다. 다만 `arch/arm/mm/cache-l2x0.c:391-394`의 일반 해석식으로는 AUX 값 `0x70150001`의 way size 필드가 4 KiB로 읽혀 8 way 기준 32 KiB, 16 way 기준 64 KiB가 된다. 따라서 512 KiB는 실차 log와 소스 주석의 근거로만 확인되고, 현재 커밋의 AUX 해석만으로 512 KiB를 산출할 수 없다. `ARCH_TCC893X`는 `arch/arm/mm/Kconfig:819-828`에서 `CACHE_L2X0`을 default y로 선택한다. |
| 2 | `TCC893X_EVM`과 Kernel Machine 식별자는 다른 계층이므로 직접 일치 판정하지 않는다. | `docs/BASELINE.md`의 DropBox 속성값 `TCC893X_EVM`은 사용자 공간 로그 문자열이고, `arch/arm/tools/mach-types:1138-1140`의 `TCC893X=4010`, `TCC8930ST=4011`, `M805_893X=4012`는 커널 machine ID다. 직접 동일성 판정은 하지 않는다. |
| 3 | `PHYS_OFFSET 0x80000000`의 정의 위치와 적용 조건을 구분한다. | `arch/arm/mach-tcc893x/include/mach/memory.h:41`에 `#define PHYS_OFFSET UL(0x80000000)`이 있다. 범용 `arch/arm/include/asm/memory.h:107-108`은 `PHYS_OFFSET`가 없을 때 `CONFIG_DRAM_BASE`를 쓰고, `:116`, `:123`에서 `PAGE_OFFSET`/`MODULES_VADDR`를 파생한다. 즉 C457의 `0x80000000`은 플랫폼 헤더 값이며 모든 ARM 빌드의 보편값이 아니다. |
| 4 | `Makefile.boot`의 zreladdr/params/initrd와 `PHYS_OFFSET`의 관계를 구분한다. | `arch/arm/mach-tcc893x/Makefile.boot:1-3`은 `zreladdr-y=0x10008000`, `params_phys-y=0x10000100`, `initrd_phys-y=0x10800000`다. 반면 `arch/arm/mach-tcc893x/board-tcc8930.c:902-910`의 `MACHINE_START(TCC893X, "tcc893x")`는 `.boot_params = PHYS_OFFSET + 0x00000100`을 사용한다. `Makefile.boot`의 params 값과 `board`의 boot_params 값은 서로 다른 주소 계층/설정 경로로 보이며, 실제 부팅에서 어느 값이 우선하는지는 빌드/부트로더 확인 전까지 `UNKNOWN`이다. |
| 5 | 숫자 machine ID를 공식 table 값으로 기록한다. | `arch/arm/tools/mach-types`: `tcc893x MACH_TCC893X TCC893X 4010`, `tcc8930st MACH_TCC8930ST TCC8930ST 4011`, `m805_893x MACH_M805_893X M805_893X 4012`. `MACHINE_START`는 각각 `board-tcc8930.c:902`, `board-tcc8930st.c:666`, `board-m805_893x.c:652`에 있다. |
| 6 | vmalloc 가상 공간과 물리 메모리 carveout을 구분한다. | `CONFIG_CMDLINE="vmalloc=256M"`은 `arch/arm/configs/daudio_common_defconfig:50-51`에 있다. `arch/arm/mm/mmu.c:744-772`의 `early_vmalloc()`은 `vmalloc=size`를 `VMALLOC_END - reserve`로 바꾸는 가상 주소 예약이다. 물리 carveout은 별개로 `board-tcc8930.c:895-905`의 `.reserve = tcc8930_mem_reserve` → `tcc_reserve_sdram()` 경로와 `CONFIG_ANDROID_RAM_CONSOLE`용 `arch/arm/mach-tcc893x/devices.c:38-50,1252-1254`가 있다. 1699MB와 2048MB 차이를 vmalloc으로 설명하지 않는다. |
| 7 | 국내향 defconfig의 LGIT modem 관련 설정과 연결 구조를 기록한다. | `arch/arm/configs/daudio_kr_defconfig:3,7,10`에 `CONFIG_USB_LGIT_GOBIUSBNET=y`, `CONFIG_USB_SERIAL_KT_LGIT_MODEM=y`, DMB 주석이 있다. 대응 코드는 `drivers/net/usb/Kconfig:130-134`, `drivers/net/usb/Makefile:24`, `drivers/net/usb/GobiUSBNet/GobiUSBNet.c:66-67`, `drivers/usb/serial/Kconfig:382-385`, `drivers/usb/serial/generic.c:35-38,113-121`에서 확인된다. `defconfig_info:12,22,26,29`에도 유사 항목이 있으나 실제 제품 빌드 적용은 `UNKNOWN`이다. |
| 8 | `ft1000.img`, `ft3000.img`의 형식·출처·라이선스 제한을 보수적으로 기록한다. | BC250에서 `drivers/staging/ft1000/ft1000-pcmcia/ft1000.img`는 305770 bytes, `drivers/staging/ft1000/ft1000-usb/ft3000.img`는 280414 bytes, mode 644, `file` 결과는 둘 다 `data`다. 첫 16 bytes는 각각 `06 00 00 00 00 00 00 00 cc 62 dd 46 04 a9 04 00`, `06 00 00 00 00 00 00 00 2a 84 2d 48 f8 45 04 00`다. FT1000 드라이버 헤더에는 Flarion Technologies 저작권과 `MODULE_LICENSE("GPL")`이 있으나 이미지 자체의 라이선스·출처는 이 파일들만으로 확정되지 않는다. 따라서 독점 바이너리 단정도, 자유 이용 가능 단정도 하지 않는다. |
| 9 | B 경로의 ADB/APK 실행 가능성은 `UNKNOWN`이다. | C457 working tree에는 `drivers/usb/gadget/android.c`, `f_adb.c`, `CONFIG_USB_G_ANDROID_ADB=y`가 있으나 이는 kernel-side evidence다. 실차 ADB 메뉴 미발견, userspace `adbd` 정책, OEM framework, 서명/권한, 실제 실행 환경은 미검증이므로 B 경로 ADB/APK 실행 가능성은 `UNKNOWN`으로 유지한다. |
| 10 | 기존 국내 실차 로그의 GCC 4.6.x 단서를 재활용하되 정확한 toolchain은 `UNKNOWN`이다. | 원본 실차 로그를 재분석하지 않고 기존 승인 근거의 GCC 4.6.x 단서만 재활용했다. C457 소스 자체에는 확정적 toolchain 버전이 없고 BC250에도 ARM cross toolchain이 설치되어 있지 않다. 정확한 compiler, binutils, 빌드 옵션은 `UNKNOWN`이다. |
| 11 | 기존 8개 정정도 유지한다. | `TCC893X_EVM`과 `MACH_TCC893X` 분리, `LOCALVERSION` 가설 삭제, `CONFIG_USB_G_NCM`과 내부 NCM function 계층 분리, pmem/ION `UNKNOWN`, defconfig 병합 스크립트 부재 단정 금지, `USB_G_ANDROID_ADB=y`의 실차 일치 여부 `UNKNOWN`, QEMU 실행 미검증, 개인·민감 정보 제거를 계속 유지한다. |

### 4.2 공개 웹 조사와 로컬 소스 분석의 구분

- 공개 웹 조사: 기존 승인 자료에 정리된 BSP 버전, QEMU upstream 검색 범위, IONIQ 5 비교, 공개 저장소 메타데이터를 재활용했다. 이번 턴에서 신규 외부 조회는 하지 않았다.
- 로컬 소스 분석: BC250의 검증된 `/home/yeppyshiba/stinger-native-analysis/upstream/android_kernel_kia_tcc893x/` working tree만 읽기 전용으로 확인했다.
- 조건부 설정 혼동 방지: `CONFIG_CACHE_L2X0`, `CONFIG_USB_G_ANDROID_ADB`, `CONFIG_USB_LGIT_GOBIUSBNET`, `CONFIG_USB_SERIAL_KT_LGIT_MODEM`는 소스/config 존재일 뿐 실제 제품 빌드 적용을 뜻하지 않는다.
- 버전 혼동 방지: 공개 BSP의 Linux 3.4.35 관찰값, C457의 Linux 3.1.10-tcc 계열 값, 국내 실차 로그의 Linux 3.1.10-tcc 관찰값을 서로 대체하지 않는다.

## 5. 확인된 사실

### 5.1 국내 Baseline

`docs/BASELINE.md`에 따라 차량은 2020 Kia Stinger 3.3 GT RWD, 국내형 순정 8인치 Gen5 Standard AVN이다. SW는 `CK_20MY.KOR.SOP.061.250114.STD_H`, 플랫폼 메타데이터는 `STD5-LGE`다.

승인된 실차 로그 분석에서 다음 값이 확인됐다.

| 항목 | 확인값 |
|---|---|
| Kernel | `Linux 3.1.10-tcc` |
| SoC | `tcc893x` |
| CPU | ARMv7 32-bit, 2 CPU |
| L2 | 512 KiB |
| Kernel 보고 RAM | 1699MB |
| Framebuffer | 800x480, `bits_per_pixel:32` |
| Android | 4.2.2, JDQ39, API 17 |
| DropBox build | `LGE/koecn/koecn`, `TCC893X_EVM`, `user/release-keys` |
| Kernel build date | 2025-01-14 |

이 값들은 로그가 직접 제공한 값이며 제조사 진본 인증, 정상 부팅 시스템 전체 구성, ADB 또는 Root 가능성 확정이 아니다.

### 5.2 기존 공개 TCC893x BSP

기존 공개 BSP는 공개 웹에서 열람한 자료이며 로컬에서 확보한 소스가 아니다. 고정 커밋의 `Makefile`은 Linux `3.4.35`를 보고한다. Android 플랫폼 상수는 `4.4.2 / API 19`이나 실제 빌드와 실행은 검증되지 않았다.

`kernel/COPYING`의 GPLv2 존재와 일부 개별 파일의 라이선스 헤더는 확인됐지만 저장소 전체의 출처와 라이선스는 검증되지 않았다. `kernel/.config`의 `3.0.8` 표기와 `Makefile`의 `3.4.35` 불일치 원인은 `UNKNOWN`이다.

해당 BSP에서 관찰된 machine ID, ATAG, MMIO, timer, UART, SDHC 값은 공개 BSP 관찰값이다. 국내 실차에서 직접 확인한 값이 아니다.

### 5.3 공개 C457 커널

| 항목 | 확인값 |
|---|---|
| 저장소 | `C457/android_kernel_kia_tcc893x` |
| Branch | `jb` |
| 고정 HEAD | `85915ecabdc7dc619f4d3033fd24f8de6990e12f` |
| 최초 커밋 | `bccd8997b899265b89e6d4865e6730458cc4ca3c` |
| 최초 커밋 제목 | `Initial Commit from Hyundai Mobis AVN4_1812` |
| 커밋 수 | 3 |
| Kernel | `VERSION 3`, `PATCHLEVEL 1`, `SUBLEVEL 10`, `EXTRAVERSION` 빔 |
| 이름 | `Divemaster Edition` |
| README | 업스트림 Linux 3.x 일반 문서. OEM 배포 문서 아님 |
| Releases | 없음 |

커밋 범위는 다음과 같다.

| 커밋 | 제목 | 변경 범위 |
|---|---|---|
| `bccd899` | `Initial Commit from Hyundai Mobis AVN4_1812` | HTML이 너무 커서 전체 변경 파일 목록은 미확인 |
| `672efd1` | `timeconst.pl: Eliminate Perl warning` | `kernel/timeconst.pl` 1개 파일, 추가 2행, 삭제 4행 |
| `85915ec` | `net: Fix netfilter driver` | netfilter 헤더와 소스 19개 파일, 추가 857행, 삭제 278행 |

`AVN4_1812`, `Hyundai Mobis`, `Cleinsoft` 문자열은 커밋 제목, 커밋 본문 또는 소스 주석에서 관찰된다. 공식 OSS 배포문서, Release, 빌드 스크립트는 확인되지 않았다. 저장소 이름과 커밋 제목만으로 제조사 공식 배포나 국내 AVN 동일성을 확정하지 않는다.

### 5.4 공개 C457 커널의 핵심 설정

`arch/arm/configs/`에서 다음 파일을 확인했다.

| 파일 | 크기 |
|---|---:|
| `daudio_common_defconfig` | 15370 bytes |
| `daudio_kr_defconfig` | 236 bytes |
| `daudio_cn_defconfig` | 220 bytes |
| `daudio_na_defconfig` | 50 bytes |
| `daudio_YG_defconfig` | 79 bytes |
| `defconfig_info` | 2133 bytes |

공통 설정의 핵심은 다음과 같다.

| 항목 | 설정 |
|---|---|
| 아키텍처 | `ARCH_TCC=y`, `ARCH_TCC893X=y`, `MACH_TCC893X=y`, `DAUDIO=y`, `DRAM_DDR3=y` |
| CPU | `SMP=y`, `NR_CPUS=2`, `PREEMPT=y`, `HIGHMEM=y` |
| cmdline | `vmalloc=256M`, `CONFIG_CMDLINE_EXTEND=y` |
| Android | `ANDROID=y`, `ANDROID_BINDER_IPC=y`, `ANDROID_LOGGER=y`, `ANDROID_RAM_CONSOLE=y`, `ANDROID_LOW_MEMORY_KILLER=y` |
| ashmem | `CONFIG_ASHMEM=y` |
| pmem / ION | `UNKNOWN` |
| USB gadget | `USB_G_ANDROID=m`, `USB_G_ANDROID_ADB=y`, mass storage, MTP, RNDIS, accessory |
| USB NCM 설정 | `# CONFIG_USB_G_NCM is not set` |
| MMC | `MMC_TCC893X_SDHC=y`, `MMC_TCC_SUPPORT_EMMC=y`, `MMC_TCC_DDR_MODE=y`, SDHC0/1/2 |
| Filesystem | `EXT4_FS=y`, `YAFFS_FS=y`, `VFAT_FS=y`, `EFI_PARTITION=y` |
| Hibernation | `HIBERNATION=y`, `SNAPSHOT_BOOT=y` |
| Quick Boot | `QUICK_BOOT_LOGO=y`, `FB_QUICKBOOT_LOGO_FILE=y` |
| Debug | `PRINTK_TIME=y`, `MAGIC_SYSRQ=y`, `DEBUG_INFO=y`, `DEBUG_FS=y`, ftrace 다수 |

지역 설정은 다음과 같다.

| 지역 | RAM | DDR | 모뎀과 방송 |
|---|---|---|---|
| kr | `TCC_MEM_2048MB` | `DDR3_MT41K512M8` | LGIT Gosnet 계열, KT LGIT 모뎀, DMB |
| cn | `TCC_MEM_1024MB` | `DDR3_H5TQ4G83AFR_PBC` | PIO LGIT 모뎀, CMMB |
| na | `TCC_MEM_2048MB` | `DDR3_MT41K512M8` | 없음 |
| YG | `TCC_MEM_2048MB` | `DDR3_MT41K512M8` | `DISASSEMBLED_MONITOR=y` |

설정 파일 존재는 실제 제품 빌드 적용을 뜻하지 않는다. 병합 스크립트는 조사 범위에서 발견되지 않았다.

### 5.5 실차 로그와 공개 커널의 관계

비교 결과는 다음과 같이 분리한다.

| 수준 | 결과 |
|---|---|
| 문자열 일치 | `Linux 3.1.10`, `tcc893x`, iAP2, LGIT 계열 문자열 |
| 구조 일치 | 2 CPU, framebuffer, Android gadget, hibernation, snapshot, eMMC 스택 |
| 설정 일치 | `NR_CPUS=2`, `HIBERNATION`, ADB kernel 설정 파일 존재 |
| 설정 불일치 가능 | `CONFIG_USB_G_NCM` 설정과 로그상 NCM 문자열 |
| 빌드 동일성 | 확정 불가 |

`TCC893X_EVM`과 `MACH_TCC893X`는 직접 비교하지 않는다. 전자는 실차 DropBox 문자열이고 후자는 공개 커널의 machine 식별자다.

로그상 1699MB와 공개 설정의 2048MB 차이는 메모리 예약으로 설명 가능하지만 계산 입력값이 부족해 `UNKNOWN`이다.

### 5.6 Root 및 복구 관련 커널 구조

공개 커널에서 다음 구조를 확인했다.

| 영역 | 확인 |
|---|---|
| Android USB Gadget | `drivers/usb/gadget/android.c`에 composite function 구조 |
| ADB function | `drivers/usb/gadget/f_adb.c` 존재, `/dev/android_adb` 노출 구조 |
| USB mode 전환 | `daudio_usb_mode.c`, `daudio_usb_mode.h`, `DAUDIO_USE_USB_MODE` 설정 |
| Binder | `drivers/staging/android/binder.c`, `ANDROID_BINDER_IPC=y` |
| ashmem | 설정에 `CONFIG_ASHMEM=y`, 코드 경로는 `UNKNOWN` |
| pmem / ION | `UNKNOWN` |
| eMMC와 파티션 | `MMC_TCC_SUPPORT_EMMC`, `PARTITION_ADVANCED`, `EFI_PARTITION`, `YAFFS_FS`, `EXT4_FS` |
| Hibernation과 Snapshot | `HIBERNATION=y`, `SNAPSHOT_BOOT=y`, `kernel/power/snapshot.c` |
| Quick Boot | `QUICK_BOOT_LOGO`, `FB_QUICKBOOT_LOGO_FILE` |
| OEM 드라이버 | `daudio_settings.c`, `daudio_ie_lut.c`, `tcc_ecid.c`, `cm3_lock.c`, CM3, Sirius, D-Audio pin control, CMMB 등 |

Kernel 지원 여부와 Android 사용자 공간 접근 정책은 별개다. `adbd`, Engineering APK, Framework, Factory helper, Root 정책은 커널 설정만으로 추정하지 않는다. 접근 명령, 우회 코드, Root 실행 절차는 작성하지 않았다.

### 5.7 QEMU 지원 조사와 IONIQ 5 비교

QEMU upstream 및 공개 저장소 조사 범위는 `COMPLETED_WITH_LIMITATIONS`다. 검토 범위에서 Telechips 또는 TCC893x machine 등록은 발견되지 않았다. 이는 `NOT_FOUND_IN_SEARCH_SCOPE`이며 세상에 어떠한 구현도 없다는 뜻이 아니다.

QEMU 직접 kernel 부팅과 순정 bootloader 경유 부팅은 구분한다. 순정 bootloader의 서명 검증이 모든 QEMU 경로에서 필수라고 가정하지 않는다. 신규 커널은 QEMU 전용 커널이 아니다.

IONIQ 5 연구에서 DRM 지원 커널은 업스트림 기반 대체 커널로 확인됐다. 순정 vendor kernel의 게스트 RAM 호환 처리와 대체 kernel은 별개다. 제어된 실행에서 AppHomeScreen 렌더링 실패가 확인됐다. 커널 부팅 성공은 HMI 렌더링 성공을 뜻하지 않는다. 공개 스냅샷 단독 재현 실패와 독립 재현 미수행은 다른 사실이다.

Mali IRQ 정의만으로 GPU 필수 여부를 확정하지 않는다. Mali kernel driver의 존재, 라이선스, 필수성은 `UNKNOWN`이다. Mali kernel driver와 userspace GPU library의 라이선스도 구분한다. OEM 바이너리가 없는 상태에서 최대 기술적 병목을 확정하지 않는다.

## 6. Track A와 Track B의 목적·의존성·완료 조건

가상 환경에서 `Hello, Stinger!` APK를 실행하는 일은 실차 M3와 별개의 연구 목표다. Track A와 Track B는 목적과 완료 조건을 공유하지 않는다.

| 구분 | Track A — 범용 Android APK 테스트 환경 | Track B — C457 Kernel 최소 부팅 명세 |
|---|---|---|
| 목적 | BC250에서 Android 4.2.2 / API 17 호환 ARMv7 환경에 자체 APK를 설치·실행 | C457 kernel console 출력까지의 정적 명세와 단계 설계 |
| C457 kernel 의존성 | 없음. 범용 kernel/system image로 충분 | 있음. BC250 검증 working tree가 기준 |
| 이번 범위 | 설치 상태와 후보만 읽기 전용 확인 | 최소 부팅 관련 소스만 좁게 재확인 |
| 완료 조건 | 후보별 확보 버전, ABI, 호환성, 요구사항, 라이선스, 저장 공간, 난이도, 제한 정리 | 항목별 commit, 파일, 함수/매크로, 행, 값, 조건, 순서, QEMU 구현 필요성, 미검증 정리 |
| 이번 미수행 | 설치, 다운로드, 실행, APK 개발 | kernel 수정, 빌드, QEMU 설치·실행 |
| 성공해도 의미하지 않는 것 | 국내 AVN framework 호환성, 실차 ADB/Root 가능성 | Android 사용자 공간 실행, 실차 boot 동일성 |

Track A는 Track B의 선행 조건이 아니다. Track B의 B5 평가에서 Android 사용자 공간 요구사항을 다시 사용하지만, Track A의 결과를 C457 가상보드 호환 증거로 승격하지 않는다.

### 6.1 Track A 구축 후보 비교

BC250 설치 상태는 읽기 전용으로만 확인했다. `qemu-system-arm`, `qemu-arm`, `adb`, `sdkmanager`, `emulator`, `fastboot`, `javac`는 `ABSENT`, `java`는 `/usr/bin/java`, `python3`와 `git`는 설치되어 있다. `Android SDK`, `platform-tools`, `system-images`, ARM cross toolchain 디렉터리는 검색 범위에서 발견되지 않았다. 아래 표의 저장 공간과 정확한 이미지 버전은 실제 확보 전까지 `UNKNOWN`이다.

| 후보 | 확보 가능 Android 버전 | CPU ABI | BC250 Fedora 호환성 | 요구사항 | TCG | system image | 공식 배포·라이선스 | 예상 저장 공간 | 구현 난도 | ADB/APK 범위 | OEM framework 제한 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 기존 Android Emulator ARM system image | Android 4.2.2 / API 17 후보는 확인 필요. 설치 상태만 보면 미보유 | `armeabi-v7a` 후보 | Fedora에서 emulator SDK 설치 필요. 호환성 미검증 | Android SDK tools, platform-tools, API 17 ARM image, Java JDK | 에뮬레이터 구현에 따름. TCG 여부는 별도 확인 | 필요 | Google SDK 배포·라이선스는 확보 문서 확인 전 `UNKNOWN` | 정확한 값 `UNKNOWN`, 수 GB급 가능 | 중간 | 자체 APK 설치·실행, ADB 연결 가능성 높으나 실행 확인 전 `UNKNOWN` | 순정 OEM framework 없음. AVN 동작·권한 추론 불가 |
| 범용 QEMU ARM Android 환경 | 버전은 확보 image에 따름. C457과 무관 | ARMv7 / `armeabi-v7a` | `qemu-system-arm` 미설치. Fedora 패키지 또는 별도 빌드 필요 | QEMU ARM machine, Android kernel, ramdisk/system image | software emulation이므로 TCG 사용 가능성 높음. machine support 확인 필요 | 필요 | kernel은 GPL 등 개별, user image는 배포별 약관 확인 | 정확한 값 `UNKNOWN` | 높음 | ADB/APK는 image와 kernel gadget 설정에 의존 | OEM APK, HAL, framework 없음 |
| AOSP 기반 가상 환경 | Android 4.2.2 소스/빌드 가능성은 있으나 버전 고정 확인 필요 | ARMv7 | 대용량 빌드 환경과 toolchain 필요. 호환성 미검증 | AOSP source, repo, JDK, 빌드 toolchain, QEMU 또는 emulator | 가상화 방식에 따름 | 빌드 산출물로 확보 | AOSP는 프로젝트 라이선스 준수. 개별 바이너리 blob 별도 | 정확한 값 `UNKNOWN`, 매우 큰 용량 가능 | 매우 높음 | ADB/APK 실행 가능하나 검증 전 `UNKNOWN` | OEM framework, 서명 키, OEM APK 없음 |

실제 확인되지 않은 이미지나 다운로드 URL은 만들지 않는다. 추가 공개 웹 조사, 이미지 확보, toolchain 설치가 필요하면 대상과 이유를 별도 승인 요청에 명시한다.

### 6.2 Track B 최소 console 부팅 명세

기준 commit은 `85915ecabdc7dc619f4d3033fd24f8de6990e12f`다. 아래 값은 BC250 working tree의 정적 확인값이며 실제 부팅 검증값이 아니다.

| 항목 | 파일·기호 | 값·조건 | QEMU 구현 필요성 | 미검증 |
|---|---|---|---|---|
| CPU / machine | `arch/arm/tools/mach-types:1138`, `board-tcc8930.c:902` | ARMv7, `MACH_TCC893X` 4010, `MACHINE_START(TCC893X, "tcc893x")` | machine ID와 board 등록 경로 필요 | 국내 실차가 이 machine을 쓰는지 |
| ATAG | `board-tcc8930.c:904`, `arch/arm/kernel/setup.c:797,880-916`, `arch/arm/mm/init.c:56-74` | `boot_params = PHYS_OFFSET + 0x100`; `setup_machine_tags()`, ATAG_INITRD/INITRD2 parser | ATAG 메모리 tags와 cmdline 전달 필요 | bootloader가 실제 전달하는 tag 목록 |
| boot_params 주소 불일치 | `Makefile.boot:1-3`, `board-tcc8930.c:904` | `params_phys=0x10000100` 대 `.boot_params=0x80000100` | 두 주소 경로를 구분해 모델링 | 어느 경로가 최종 사용되는지 |
| PHYS_OFFSET | `include/mach/memory.h:41`, `arch/arm/include/asm/memory.h:107-123` | 플랫폼 `0x80000000`, `PAGE_OFFSET=PHYS_OFFSET` | 1:1 저메모리 매핑 모델 필요 | product config 변경 여부 |
| kernel load address | `Makefile.boot:1` | `zreladdr=0x10008000` | decompression/entry 주소 설정 | 부트로더 실제 load 주소 |
| RAM 배치 | `Makefile.boot:2-3`, `board-tcc8930.c:895-905`, `devices.c:38-50,1252-1254` | initrd 후보 `0x10800000`, `tcc_reserve_sdram()`, ram console resource | memblock/reserve 재현 필요 | 실제 RAM 크기, 예약량, initrd 사용 여부 |
| 초기 MMIO | `io.c:44,110,148`, `reg_physical.h:244-252,969` | L2 `0xFB000000`, UART0~7 `0x76370000`~`0x763E0000`, GIC `0x77200100` | physical→virtual map과 MMIO access 필요 | QEMU 주소 창 호환성, 보안 모드 접근 |
| GIC / IRQ | `irq.c:363`, `gic.c:670-683`, `pm.c:133-134` | `gic_init(0,29,dist,cpu)`, PM 상수 CPU `0xF8200100`, dist `0xF8201000` | ARM GIC device model 재활용 후보 | `HwARMPERI_INT_DIST_BASE` 최종 physical 값, irq offset 일치 |
| Timer / clock | `include/mach/timex.h:33`, `timer.c:246-301` | `CLOCK_TICK_RATE=12000000`, `timerz`, clocksource `timer0`, clockevent `timer1` | 전용 timer 모델 또는 기존 ARM timer 변형 필요 | 실제 레지스터 동작, clock framework 의존 |
| UART / early console | `board-tcc8930-uart.c:23-32`, `reg_physical.h:244-252` | UART map, DEBUG/BT/Micom/Sirius/FM 경로. early printk 활성화는 config 확인 필요 | minimal UART 드라이버와 console 등록 필요 | debug UART 번호, early console 설정 |
| init 순서 | `init/main.c:472-645`, `arch/arm/kernel/setup.c:880-916`, `irq.c:128` | `start_kernel → setup_arch → parse_early_param → paging_init → init_IRQ → time_init → console_init → rest_init` | 순서 자체는 범용 ARM kernel 경로 | OEM init 호출로 인한 조기 중단 여부 |
| initramfs | `arch/arm/mm/init.c:40-80,338-362`, `devices.c:38-50` | `initrd=` parser, ATAG parser, ram console resource | 최소 cpio/ramdisk 전달 경로 필요 | initramfs 내용, rootfs, Android userspace 여부 |

QEMU에서 재활용 후보는 범용 ARM GIC, PL310/L2x0 유사 모델, UART, timer 골격이다. 신규 구현 후보는 TCC893X board/memory map, clock/TCC timer 레지스터, SDHC, framebuffer, OEM pin/I/O다. Framebuffer, Mali, USB gadget emulation, MICOM, HUD는 최소 console 이후로 보류한다. OEM 드라이버가 초기 부팅에 미치는 영향은 `tcc893x_init_devices()`에서 확인되지만, 실제 실행 전까지 필수 여부를 확정하지 않는다.

## 7. 이미 완료된 자료 확보와 무결성

이미 승인된 확보 결과는 다음과 같다. 이번에는 clone/download를 반복하지 않았다.

| 항목 | 값 |
|---|---|
| 저장소 | `https://github.com/C457/android_kernel_kia_tcc893x` |
| Branch | `jb` |
| 고정 HEAD | `85915ecabdc7dc619f4d3033fd24f8de6990e12f` |
| 최초 커밋 | `bccd8997b899265b89e6d4865e6730458cc4ca3c` |
| Git obj 무결성 | Mac/BC250 모두 `git fsck --full --no-dangling` exit 0 |
| Mac bundle | `c457_android_kernel_kia_tcc893x_jb_full.bundle`, SHA-256 `076e52795244a2acb1c58b3573776348cf398ec8c6529d8fe1fc11b6470f151a` |
| BC250 working tree | bundle에서 재구성, 25,549 files 일치, content/missing/mode mismatch 0, `git status` clean |

아래는 이미 완료된 확보 방법과 무결성 검증 결과를 기록한 절이며, 다시 실행하지 않는다.

### 7.1 전체 Git 이력 보존 방법

- 별도 승인 후 분석용 작업 디렉터리를 만든다.
- 관리 대상은 Git 제외 경로에 둔다. 기본 위치는 `upstream/`이며 Mac 사본은 별도 지정 경로에 둔다.
- 고정 HEAD까지의 전체 이력을 한 번에 확보하고 모든 ref를 보존한다.
- 원본 복제본은 읽기 전용으로 취급하고 분석은 복제본의 또 다른 사본에서 수행한다.
- 작업 사본과 원본 사본을 분리하고 각 단계의 커밋 해시를 기록한다.

### 7.2 최초 커밋과 최신 커밋 비교 방법

- `bccd899`와 `85915ec`의 tree를 비교해 변경 파일 목록, 추가와 삭제 행 수를 기록한다.
- 각 커밋의 메타데이터와 변경 범위를 별도 표로 정리한다.
- 전체 patch 덤프는 대용량일 수 있으므로 필요한 경로만 좁게 비교한다.
- 최초 커밋 제목과 실제 tree 내용을 구분하고 제목만으로 출처를 확정하지 않는다.

### 7.3 예상 저장 공간과 다운로드 크기

- 정확한 값은 아직 `UNKNOWN`이다.
- 공개 웹에서 확인한 개별 파일 크기는 `Makefile` 54191 bytes, `README` 17459 bytes, `daudio_common_defconfig` 15370 bytes, `snapshot.c` 61875 bytes, `devices.c` 32641 bytes, `tccfb.c` 98096 bytes, `reg_physical.h` 73044 bytes다.
- 전체 저장소의 파일 수와 압축 전 크기는 clone 없이 확인하지 않았으므로 `UNKNOWN`이다.
- 승인 후 여유 공간을 먼저 측정하고 기준 이하이면 확보를 중단한다.

### 7.4 출처와 라이선스 검증 계획

- 루트 `COPYING`, 개별 파일의 라이선스 헤더, README, 커밋 메타데이터를 분리해 기록한다.
- GPLv2, BSD 계열 헤더, 출처 미표기 파일을 구분한다.
- 저장소 전체를 단일 라이선스로 단정하지 않는다.
- 공식 OSS 배포 여부는 Release, 배포문서, 패키지 메타데이터로만 판단한다.
- 커밋 제목이나 저장소 이름은 공식 배포 증거로 사용하지 않는다.

### 7.5 기존 upstream 관리 정책

- `upstream/`는 `.gitignore`에 따라 Git 추적 제외다.
- 기존 upstream 자료를 덮어쓰지 않는다.
- 새로운 사본은 목적별 하위 디렉터리를 사용하고 기존 분석 결과와 혼합하지 않는다.
- 외부 소스는 신뢰하지 않는 입력으로 취급하고 MacBook에서 실행하지 않는다.

### 7.6 Mac과 BC250 사본 관리 계획

- Mac은 문서, Git 관리, 소규모 정적 조회 환경으로 사용한다.
- BC250은 대용량 보존과 정적 분석 후보 환경으로만 사용한다.
- 양쪽 사본의 파일 목록과 SHA-256을 대조한다.
- 기존 ANALYSIS_HOST 운영 서비스와 사용자 파일은 변경하지 않는다.
- 전송 과정에서 원본 사본을 수정하지 않는다.

### 7.7 Git 추적 제외 확인

현재 확인 결과는 다음과 같다.

| 경로 | 추적 여부 | ignore 규칙 |
|---|---|---|
| `references/` | 추적 파일 없음 | `.gitignore:63:/references/` |
| `upstream/` | 추적 파일 없음 | `.gitignore:3:/upstream/` |

신규 확보 자료는 Git 제외 경로에 두고 `git status`로 추적 여부를 재확인한다.

### 7.8 원본 무결성 검증 방법

- 확보 직후 원본 복제본의 디렉터리 크기, 파일 수, 커밋 해시를 기록한다.
- 전체 파일의 SHA-256 목록을 생성해 Mac과 BC250 사본에서 각각 대조한다.
- 분석 사본은 원본과 분리하고 분석 과정에서 원본을 수정하지 않는다.
- 미확보 자료에 대한 해시는 생성하지 않는다.
- 해시 불일치가 발생하면 분석을 중단하고 원인을 기록한다.

### 7.9 로컬 정적 분석 계획

승인 후 다음 순서로 수행한다.

1. 커밋 이력과 변경 범위 확인.
2. `arch/arm/configs/`의 모든 `daudio_*` 설정과 병합 관련 파일 확인.
3. `mach-tcc893x`의 machine 등록, ATAG, IRQ, timer, UART, SDHC, framebuffer 관련 코드 확인.
4. binder, logger, ram console, ashmem, pmem, ION 경로 확인.
5. hibernation, snapshot, quick boot, USB mode 전환 코드 확인.
6. 드라이버 이름과 로그 문자열의 교차 확인.
7. 출처와 라이선스 표 정리.
8. 확인되지 않은 항목은 `UNKNOWN`으로 유지.


## 8. B0~B5 단계 설계

아래는 향후 별도 승인 후에만 진행할 단계다. 이번에는 설계만 한다.

| 단계 | 목표 | 입력 자료 | 예상 산출물 | 완료 조건 | 중단 조건 |
|---|---|---|---|---|---|
| B0. Toolchain 확보 및 검증 | GCC 4.6.x 단서와 호환 ARM cross toolchain 후보 확인 | 기존 승인 로그의 GCC 4.6.x 단서, BC250 현재 toolchain 미설치 상태 | 후보 toolchain 목록, 버전/라이선스/무결성 기록 | 정확한 버전과 확인된 출처를 기록할 때 | 제조사 서버 접근, 미검토 바이너리 실행, 전역 설치, 승인 없는 다운로드 발생 시 |
| B1. C457 Kernel 빌드 재현성 검증 | working tree를 수정하지 않고 빌드 가능성 확인 | BC250 clean working tree, 고정 HEAD, B0 toolchain | 빌드 로그, 사용 config, object hash, diff 없음 확인 | clean tree 유지, 재현 가능한 config와 결과 확보 | kernel/source 수정, 실차 펌웨어 생성, 서명/배포 시도 |
| B2. ARMv7 가상 Machine 최소 구현 | 정적 명세를 QEMU machine 정의로 옮기기 | 6.2 table, QEMU 기존 GIC/UART/timer 모델 | machine 소스 설계, 메모리 맵 표, 미구현 목록 | machine ID, ATAG, PHYS_OFFSET, load 주소가 명세와 일치 | framebuffer/Mali/USB/MICOM/HUD를 조기에 포함할 때 |
| B3. Kernel 초기 console 출력 | 커널 초기 로그 관찰 | B1 kernel image, B2 machine, boot params | console 로그, 실패 지점 기록 | early/init console에 커널 초기 메시지 확인 | 실제 실행 권한 없이 실행, 외부 커널 설치, 실차 연결 |
| B4. 최소 initramfs 실행 | 사용자 공간 진입 여부 확인 | B3, 최소 cpio/ramdisk 설계 | init 실행 로그, root mount 결과 | initramfs가 kernel에서 인식되고 최소 프로세스 실행 | rootfs/OEM image 확보·수정, 보안 우회 시도 |
| B5. Android 사용자 공간 가능성 평가 | Android 4.2.2/API17 요구사항 대조 | B4 결과, Track A에서 얻은 일반 Android 지식, binder/ashmem 설정 | 호환성 평가, 필요 드라이버/바이너리 목록 | 커널-사용자공간 계약을 근거로 GO/NO_GO/UNKNOWN 구분 | 범용 Android 성공을 국내 AVN 호환으로 확정할 때 |

B0~B5는 순서 의존적이지만 각 단계는 별도 승인이 필요하다. B3부터는 실행이 포함되므로 현재 승인 범위에서는 설계만 유효하다.

## 9. 중단 조건

- 신규 증거 없이 기존 자료를 반복 분석할 때.
- 승인 없이 clone, download, build, QEMU 실행을 시작할 때.
- 공개 커널 설정을 국내 실차 설정으로 확정할 때.
- `NOT_FOUND_IN_SEARCH_SCOPE`를 구현 부재로 단정할 때.
- OEM 바이너리 없이 호환성이나 병목을 확정할 때.
- 실차 연결, ADB, Root, 설정 변경, CAN, ECU 작업을 시작할 때.
- 추가 공개 웹 조사, 이미지 다운로드, toolchain 설치, APK 개발을 승인 없이 시작할 때.

## 10. 미검증 사항

- 국내 순정 커널 이미지와 공개 커널의 동일성.
- 정확한 toolchain 버전과 빌드 명령.
- defconfig 실제 병합 방식.
- 1699MB와 2048MB의 정확한 메모리 예약 산식.
- `pmem`, `ION`, ashmem 코드 경로의 실제 사용 여부.
- Mali kernel driver와 userspace GPU library의 존재, 라이선스, 필수성.
- 초기 커밋의 전체 변경 파일 목록.
- 공식 OSS 원본 배포 경로.
- QEMU에서 최소 kernel console 실행 가능성.
- B 경로의 ADB/APK 실행 가능성과 실차 ADB 메뉴 은닉 정책.
- `ft1000.img`, `ft3000.img`의 정확한 출처와 라이선스.

## 11. 상태

| 항목 | 상태 |
|---|---|
| C457 Kernel | ACQUIRED_AND_INTEGRITY_CHECKED |
| Mac Git Object Archive | VERIFIED |
| Mac Working Tree | CASEFOLD_CONFLICT_CONFIRMED |
| BC250 Working Tree | VERIFIED_CLEAN |
| BC250 Analysis Environment | READY |
| Kernel Static Analysis | COMPLETED_WITH_LIMITATIONS |
| QEMU Boot | UNVERIFIED |
| Track A 실제 구축 | 승인 대기 |
| Track B B0~B5 실제 수행 | 승인 대기 |
| M1 | 미달성 |
| M2 | NO_GO |
| M3 | 미착수 |
| 국내 순정 커널 동일성 | UNVERIFIED |
| 국내 Root 적용성 | UNVERIFIED / BLOCKED |
| 실차 ADB/Root | NO_GO |
| 기존 국내 원본 자료 분석 | PAUSED |

## 12. 완료 기준 충족 여부

| 항목 | 결과 |
|---|---|
| 기술적 정정 10개 반영 | 충족 |
| 기존 조사 결과와 로컬 소스 비교 | 충족 |
| Track A 구축 후보 및 필요 자료 정리 | 충족 |
| Track B 최소 부팅 하드웨어 명세 정리 | 충족 |
| B0~B5 단계별 완료 조건 작성 | 충족 |
| 기존 통합 보고서 업데이트 | 충족, 다른 승인 문서는 미변경 |
| BC250 working tree clean 확인 | 충족, `git status` 출력 없음 |
| 다른 승인 문서와 원본 자료 미변경 확인 | 보호 해시 5개 중 대상 보고서만 변경, 나머지 4개 동일 |
| 확인되지 않은 항목 UNKNOWN 유지 | 충족 |
| 설치·다운로드·실행·APK 개발 미수행 | 충족 |
| commit/push 미수행 | 충족 |

## 13. 다음 단계

결과 제출 후 Track A 실제 환경 구축과 Track B Kernel 빌드 준비에 대한 별도 승인을 기다린다. 승인 없이 toolchain 설치, kernel 빌드, QEMU 설치·실행, Android image 다운로드, APK 개발, 실차 접근, ADB/Root, CAN/ECU, 펌웨어 작업을 시작하지 않는다.

---

## 14. 승인된 후속 검증 결과 요약 (B0~B1, VM4)

이번 갱신은 사용자 승인 범위에서 기존 B0/B1/VM4 결과와 신규 정적 검증만 반영했다. 신규 작업 ID를 만들지 않았고, 기존 Kernel 전체 분석이나 빌드를 반복하지 않았다.

| 항목 | 결과 |
|---|---|
| B0 Toolchain Verification | COMPLETED (`arm-eabi-4.6`) |
| B1-A Out-of-tree 무패치 재시도 | VIOC 통과 후 Mali OEM 스크립트의 `pwd`/source-tree 가정에서 실패 |
| B1-B 독립 복사본 In-tree Build | BUILD_SUCCESS, `BUILD_EXIT=0` |
| Research config 검증 | 완료. 국내 순정 config와 동일성은 주장하지 않음 |
| VM4 | COMPLETED |
| 기존 실행 격리 | 소급 인증하지 않음. namespace/container 격리 NOT_PERFORMED, Guest network block NOT_VERIFIED |

B1 root cause는 `vioc/` 상대 object path와 `O=` 출력 트리의 `vioc/Makefile` 부재였다. B1-A에서 `vioc/`를 미리 생성하자 VIOC를 통과했고, Mali OEM 빌드 스크립트의 작업 경로 의존성에서 실패했다. 원본 C457 트리는 HEAD `85915ecabdc7dc619f4d3033fd24f8de6990e12f`, tree `84fed3ffde378fca9d634e554b5b2808203ee3fc`로 유지되고 source/Makefile은 수정되지 않았다.

## 15. C457 Kernel 산출물 보존

성공 빌드 경로는 `~/stinger-native-analysis/build/c457-b1-intree/`이고, 별도 보존 경로는 `~/stinger-native-analysis/artifacts/B1B_C457_20261130/`다. 기존 산출물을 덮어쓰지 않았고 전체 빌드 디렉터리를 중복 복사하지 않았다. 보존 파일은 96개이며 전체 SHA-256, byte size, 원본 경로를 `~/stinger-native-analysis/analysis/B1B_ARCHIVE_SHA256_20261130.txt`에 기록했다.

| 산출물 | 크기 (bytes) | SHA-256 | 출처 경로 |
|---|---:|---|---|
| `boot/zImage` | 3,578,476 | `51176de79b6c1984e571fa6cedebe57856ea7698a22a935ebe4278bdea1d18b4` | `arch/arm/boot/zImage` |
| `vmlinux/vmlinux` | 95,897,885 | `916a51992418d618e3dd2bd80f16a97d3a65f69f7950d7cd440d65d8eaa05f86` | `vmlinux` |
| `map/System.map` | 1,579,057 | `4fceb5a7d053543906539fc28f9ac0e1ef40be55d80ca70ea28dec04eef7c46e` | `System.map` |
| `config/.config` | 78,135 | `4106c4d42e1e8ff83b0c3dcab750a961a1d151fc5ca5d496412fd7c6e600f391` | `.config` |
| `boot/vmlinux.compressed` | 3,645,304 | `0b5c9eabb94d32e4b57cc5fec446df4bfa78e7014a874c04e212a941dbbab1bb` | `arch/arm/boot/compressed/vmlinux` |
| `kernel_release/kernel.release` | 8 | `0ad129ec47b55eaed0fb343ef261ecd35b052a71f825c80cd4a170f5ae400e32` | `include/config/kernel.release` |

Kernel release는 `3.1.10+`, ELF는 32-bit LSB ARM EABI5, vmlinux entry point는 `0xc0008000`다. `vmlinux` SHA-256 `916a5199…`는 이전 보고의 축약값과 일치한다.

빌드 복사본의 `git status`는 tracked 변경 1건(`drivers/gpu/mali/mali/arch` symlink)과 untracked 연구용 defconfig 1건뿐이다. symlink는 `arch -> arch-tcc-m400`이며 자동 생성/빌드 편의 항목으로 구분한다. `.cmd` 파일은 상위 6개, `arch/arm/mach-tcc893x` 43개, `vioc` 13개, `arch/arm/boot` 2개, `arch/arm/boot/compressed` 7개, Mali 1개 등 총 74개를 보존했다. log, BUILD_METADATA, inventory, toolchain version, 연구용 defconfig도 함께 보존했다. BC250 외부 전송은 하지 않았다.

연구용 config의 주요값은 `ARCH_TCC893X=y`, `MACH_TCC893X=y`, `DAUDIO=y`, `SMP=y`, `NR_CPUS=2`, `TCC_MEM_2048MB=y`, Android binder/logger/ashmem 활성, `HIBERNATION=y`, quick-boot 관련 옵션이다. 연구 config와 Kconfig의 차이는 549 symbol로 기록됐다. 이는 연구 빌드용이며 OEM-identical이 아니다.

## 16. Track A — SDK Tools 25.2.5 확보 및 Legacy Emulator 정적 검증

승인된 단일 URL `https://dl.google.com/android/repository/tools_r25.2.5-linux.zip`만 다운로드했다. 2026-11-30에 검증한 결과는 다음과 같다.

| 항목 | 값 |
|---|---|
| 실제 URL (TLS 인증서 기본 검증, redirect 0) | `https://dl.google.com/android/repository/tools_r25.2.5-linux.zip` |
| HTTP | 200 |
| Content-Length / 실제 크기 | 277,894,900 / 277,894,900 bytes |
| SHA-256 | `577516819c8b5fae680f049d39014ff1ba4af870b687cab10595783e6f22d33e` |
| SHA-1 | `72df3aa1988c0a9003ccdfd7a13a7b8bd0f47fc1` |
| MD5 (참고용) | `267c249a70193c2036a66487bea3d7cb` |
| `unzip -t` | 통과 (`No errors detected`) |
| 공식 체크섬 | UNKNOWN |
| 무결성 해석 | 자체 기록 hash이며 제조사 인증값이 아님 |

Google 공식 HTTPS 배포 host, TLS 인증서 검증, 최종 redirect, 예상 크기는 확인했다. 공식 체크섬은 현재 XML index에서 확인되지 않아 UNKNOWN으로 유지한다. TLS 검증 우회는 하지 않았다. download log는 `LEGACY_DL_20261130.log`, header는 `LEGACY_DL_headers_20261130.txt`, archive 목록은 `LEGACY_ARCHIVE_CONTENTS_20261130.txt`, zip test는 `LEGACY_ZIP_TEST_20261130.txt`다.

아카이브는 2,817개 entry, 490개 directory다. 절대 경로 0, `..` traversal 0, drive-letter 경로 0, symlink 0, SUID/SGID 0이다. `~/stinger-native-analysis/tools/android-legacy-25.2.5/`에 별도 압축 해제했고 기존 최신 SDK/AVD는 변경하지 않았다.

Classic ARM engine 존재는 확인됐다.

| 파일 | 크기 | 정적 결과 |
|---|---:|---|
| `tools/emulator` | 549,936 | ELF64 x86-64 launcher, interpreter `/lib64/ld-linux-x86-64.so.2` |
| `tools/emulator64-arm` | 9,840,376 | ELF64 x86-64 Classic ARM binary, Qt5/X11 의존 |
| `tools/qemu/linux-x86_64/qemu-system-armel` | 14,854,552 | ELF64 x86-64 Classic QEMU ARMEL binary |

`emulator64-arm`의 ELF는 x86-64이며 `libQt5Widgets.so.5`, `libQt5Gui.so.5`, `libQt5Core.so.5`, `libX11.so.6`, `libstdc++.so.6`, `libm.so.6`, `libutil.so.1`, `librt.so.1`, `libpthread.so.0`, `libgcc_s.so.1`, `libc.so.6`, `libdl.so.2`를 필요로 한다. RPATH/RUNPATH는 관측되지 않았다. `qemu-system-armel`은 Qt5/X11 외에 `libpulse.so.0`도 필요로 한다. ELF32 host binary는 없고, 32-bit host library 요구 근거는 관측되지 않았다. 모든 DT_NEEDED 라이브러리의 `/lib64` 경로는 존재하고 Fedora 43, glibc 2.42, Qt5 5.15.17 package가 설치되어 있다. 다만 실행 가능성은 실행하지 않았으므로 UNVERIFIED다.

License/notice는 `tools/NOTICE.txt`, `tools/ant/NOTICE`, `tools/proguard/license.html`, 다수의 `license.html`이 확인됐다. 적용되는 SDK license의 전체 사용자 동의는 NOT_PERFORMED다. API17 ARMv7 system image의 재활용 가능성은 classic engine 존재와 이미지 보유 근거로 후보 판단만 하며 실제 부팅 검증은 하지 않았다.

## 17. 실행 전 보안 조건 (실행 승인 없음)

이번 작업에서는 Legacy Emulator를 실행하지 않았다. 읽기 전용 확인 결과 `bwrap`, `unshare`, `systemd-run`, `prlimit`, `timeout`이 존재하고, `unshare -Urn true`, `unshare -Ur -m true`, `bwrap --unshare-all --dev-bind / / true`, `bwrap --unshare-net --dev-bind / / true`, `bwrap --unshare-all --ro-bind / / --dev /dev --proc /proc true`가 사용자 권한으로 성공했다. `max_user_namespaces=29709`이고 `CapEff=0000000000000000`다. 반면 `unshare -n true`는 Operation not permitted였다. namespace/container 격리는 이번 검증에서 사용 가능성만 확인했고 실제 실행 적용은 NOT_PERFORMED다.

향후 실행 계획의 조건은 다음과 같다. SDK license 확인 및 필요한 사용자 동의, AI server data 및 SSH key 접근 제한, Guest 외부 network 차단, emulator host process 외부 통신 제한, ADB loopback 제한, 기존 방화벽/시스템 설정 미변경, 사용자 권한 실행, 자원 제한 및 시간 제한. 현재 `ss -ltn` 관측에서는 `0.0.0.0:22`, `[::]:22`가 존재하고 방화벽 상태 확인은 권한 부족으로 실패했다. 설정 변경은 하지 않았다. 격리 기능 없음으로 차단하지는 않았지만, 승인 없이는 실행 자체가 승인 대기다.

## 18. 실제 빌드 산출물 기반 부팅 주소 분석

성공 빌드의 `.config`에서 `CONFIG_AUTO_ZRELADDR`는 미설정, `CONFIG_USE_OF`는 미설정, `CONFIG_PAGE_OFFSET=0xC0000000`, `CONFIG_VMSPLIT_3G=y`, `CONFIG_HIGHMEM=y`, `CONFIG_TCC_MEM_2048MB=y`, `CONFIG_BLK_DEV_INITRD=y`, `CONFIG_INITRAMFS_SOURCE=""`다. `CONFIG_ARM_PATCH_PHYS_VIRT`는 미설정이다.

`arch/arm/mach-tcc893x/Makefile.boot`는 `zreladdr-y=0x10008000`, `params_phys-y=0x10000100`, `initrd_phys-y=0x10800000`다. `arch/arm/boot/compressed/.vmlinux.cmd`에는 `arm-eabi-ld ... --defsym zreladdr=0x10008000 ...`이 실제로 기록되어 있다. 따라서 압축 해제기에서 `CONFIG_AUTO_ZRELADDR` 분기가 아닌 `ldr r4, =zreladdr` 분기가 사용되고, decompression 목적지는 build 기준 `0x10008000`다. `arch/arm/boot/.zImage.cmd`는 compressed vmlinux를 `arm-eabi-objcopy -O binary`로 zImage를 생성했다.

| 구분 | 값/판정 | 근거 |
|---|---|---|
| zImage 자체 로드 주소 | UNKNOWN | bootloader가 결정. zImage linking base는 0이지만 실행 위치와 다를 수 있음 |
| 압축 해제 목적지 | VERIFIED_FROM_BUILD: `0x10008000` | `--defsym zreladdr=0x10008000`, `CONFIG_AUTO_ZRELADDR` 미설정 |
| Kernel 물리 시작 주소 | `UNKNOWN / CONFLICT_PENDING`: build는 `0x10008000`, platform header `PHYS_OFFSET=0x80000000` | `arch/arm/mach-tcc893x/include/mach/memory.h:41` |
| Kernel 가상 시작 주소 | VERIFIED_FROM_BUILD: `0xC0008000` | `PAGE_OFFSET + TEXT_OFFSET`, `_text`/`stext` in System.map |
| ELF entry point | VERIFIED_FROM_BUILD: `0xC0008000` | vmlinux ELF header |
| compressed vmlinux ELF entry | VERIFIED_FROM_BUILD: `0x0` | `readelf -h` |
| ATAG (`params_phys-y`) | VERIFIED_FROM_MAKEFILE_BOOT: `0x10000100` | `Makefile.boot` |
| board `.boot_params` | VERIFIED_FROM_SOURCE: `PHYS_OFFSET + 0x100 = 0x80000100` | `MACHINE_START(TCC893X)` |
| initrd phys candidate | VERIFIED_FROM_MAKEFILE_BOOT: `0x10800000` | 실제 initramfs source는 비어 있음 |
| zImage magic | VERIFIED_FROM_BUILD: offset 36에 little-endian `0x016f2818` | `od` 확인 |

ELF entry point `0xC0008000`는 가상 주소이며 물리 로드 주소로 취급하지 않는다. `0x10008000`과 `0x80000000`의 관계는 build artifact와 platform header가 서로 다른 주소 계층/설정 경로를 가리키므로 확정하지 않고 UNKNOWN으로 유지한다. `TEXT_OFFSET=0x00008000`, compressed vmlinux load segment는 `VirtAddr=PhysAddr=0x0`다.

## 19. QEMU 최소 Machine 설계 및 향후 구현 계획

최초 목표는 Android가 아니라 kernel console 출력이다. 아래 항목은 설계이며 이번 작업에서 QEMU download/install/source modification/build/run은 하지 않았다.

| 항목 | 분류 | 값/판단 |
|---|---|---|
| CPU | VERIFIED_FROM_CONFIG / INFERRED | `CONFIG_CPU_V7=y`; Cortex-A9 후보는 BSP/SoC 추론, QEMU model 재활용 후보 |
| 초기 CPU 수 | VERIFIED_FROM_CONFIG | `CONFIG_SMP=y`, `NR_CPUS=2` |
| Machine ID 후보 | VERIFIED_FROM_SOURCE | `MACH_TCC893X=4010`, `MACH_TCC8930ST=4011`, `MACH_M805_893X=4012` (우선 후보 4010) |
| 물리 RAM 시작 | VERIFIED_FROM_SOURCE / UNKNOWN | `PHYS_OFFSET=0x80000000`, 실제 QEMU RAM mapping은 미확정 |
| RAM 크기 | VERIFIED_FROM_CONFIG / REPORTED_FROM_VEHICLE_LOG | research config 2048MB, vehicle log 1699MB, 결정 금지 |
| zImage load 위치 | UNKNOWN | decompressed destination `0x10008000`와 별개 |
| ATAG | VERIFIED_FROM_MAKEFILE_BOOT / VERIFIED_FROM_SOURCE | `0x10000100` vs `0x80000100` 둘 다 기록, 실제 우선 경로 UNKNOWN |
| 초기 MMIO | VERIFIED_FROM_SOURCE | UART `0x76370000`~`0x763F0000`, ARM private timer `0x77200600`, global timer `0x77200200` |
| GIC | PARTIAL / UNKNOWN | `GIC_SPI_OFFSET=32`와 GIC 이름은 확인, distributor/cpu interface base는 이번 범위에서 미확정 |
| Timer | VERIFIED_FROM_SOURCE | ARM private/global timer base 확인 |
| UART | VERIFIED_FROM_SOURCE | `SERIAL_TCC`, `HwUART0_BASE=0x76370000`, console enabled |
| clock/reset | UNKNOWN | 초기 console 이전에 차단 가능성은 있으나 이번 설계에서 구현 확정하지 않음 |
| 최소 initramfs | UNKNOWN | `CONFIG_INITRAMFS_SOURCE=""`. 별도 최소 initramfs 설계 필요 |

QEMU 기존 ARM device model 재활용 후보는 ARM CPU, TCC UART 전용 가능성, ARM private/global timer, GIC 후보다. TCC893x 전용 구현 필요 후보는 machine descriptor, TCC UART register semantics, clock/reset, board reserve/mem reserve다. 기존 ARM machine에 kernel을 그대로 넣으면 부팅된다고 가정하지 않는다. MMIO read/write에 임의 값을 반환하는 방식은 구현 계획으로 확정하지 않는다. Framebuffer, Mali, SDHC, USB gadget, MICOM, HUD는 초기 console 이후로 보류하되 초기화 중 부팅 차단 가능성은 기록한다.

향후 별도 승인 범위:

| 단계 | 범위 | 완료 조건 | 중단 조건 |
|---|---|---|---|
| B2-A | QEMU version/source 선정 | 버전, 출처, hash, license 기록 | 공식/신뢰 출처 불명 |
| B2-B | 최소 TCC893x machine 설계 구현 | machine ID, RAM, ATAG, UART, timer, CPU 정의 | 임의 MMIO 값 회피 불가 |
| B3-A | zImage 진입/압축해제 검증 | decompressor output 관측 | 물리 주소 불일치 해소 불가 |
| B3-B | kernel 초기 console 출력 | UART output 관측 | 초기화 fault 원인 불명 |
| B4 | 최소 initramfs 실행 | init을 통한 userspace 진입 관측 | initramfs/config 미지원 또는 block |

각 단계는 입력 자료, 예상 변경 파일, 필요 도구, 저장 공간, 구현 범위, 위험, 별도 승인 필요 사항을 사전에 명시한다. 이번 작업에서는 해당 구현을 하지 않았다.

## 20. 이번 갱신의 격리·라이선스·시스템 변경 제한

사용자 로컬 prefix 설치는 process security isolation이 아니다. namespace/container 격리는 이번에 도구 가용성만 확인했고 실제 실행 적용은 NOT_PERFORMED다. Guest network block은 실행하지 않았으므로 NOT_VERIFIED다. SDK license 수락은 NOT_PERFORMED, SSH host key 독립 신뢰 검증은 NOT_PERFORMED다. AI service 정상 동작은 관측 표본만으로 확정할 수 없으며, 기존 서비스/설정 변경 여부와 실제 정상 동작 여부를 구분한다. 기존 실행을 소급하여 안전했다고 인증하지 않는다.

`sudo -n true`는 password 요구로 실패했고 global install, container install, system setting change, firewall/SSH change는 하지 않았다. commit/push도 하지 않았다. 변경한 로컬 문서는 이 통합 보고서 한 파일뿐이다.

## 21. 이번 갱신 완료 조건

| 항목 | 결과 |
|---|---|
| 성공 Kernel 산출물 보존 | 충족 |
| 전체 SHA-256 및 build metadata 기록 | 충족 |
| 원본 소스 및 빌드 복사본 보존 | 충족 |
| SDK Tools 25.2.5 확보 | 충족 (공식 checksum UNKNOWN 명시) |
| Classic ARM Engine 존재 판정 | 충족 (`emulator64-arm`, `qemu-system-armel`) |
| Legacy Emulator 실행 의존성 분석 | 충족 (readelf 기반, 미실행) |
| 실행 격리 및 라이선스 요구사항 정리 | 충족 |
| 실제 빌드 산출물 기반 부팅 주소 분석 | 충족, 불확실 관계는 UNKNOWN 유지 |
| QEMU 최소 Machine 설계 | 충족 |
| 기존 통합 보고서 갱신 | 충족 |
| 기존 AI 서비스 및 시스템 설정 미변경 확인 | 충족 |

B0 COMPLETED, B1 BUILD_SUCCESS / COMPLETED_WITH_LIMITATIONS, VM4 COMPLETED를 유지한다. QEMU Boot UNVERIFIED, 국내 순정 Kernel 동일성 UNVERIFIED, 국내 Root UNVERIFIED / BLOCKED, 실차 ADB/Root NO_GO, 기존 국내 원본 자료 분석 PAUSED, M1 미달성, M2 NO_GO, M3 미착수를 변경하지 않는다. Legacy Emulator 실행 및 QEMU PoC 구현은 별도 승인을 기다린다.

## 22. B2-A / B2-B / B3-A1 승인 결과 (신규 작업 ID 없음)

이 절은 승인된 완료 결과를 기록한다. 신규 작업 ID를 만들지 않았고, 기존 성공 산출물을 재빌드하거나 재실행하지 않았다.

| 게이트 / 단계 | 결과 | 범위 한정 |
|---|---|---|
| FDT 개발 의존성 | `PASS_OFFICIAL_RPM_HOST_RUNTIME_MATCH` | system `libfdt` 경로만 사용, 내장 dtc 미사용 |
| Offline Python 환경 | `PASS_FOR_CURRENT_CONFIGURATION` | QEMU 11.1.3 configure/meson 요구 범위 |
| Native Dependency Gate | `PASS_FOR_CURRENT_CONFIGURATION` | user-local sysroot, 전역 설치 없음 |
| Sandbox Gate | `PASS_FOR_CURRENT_RESEARCH_SCOPE` | 이 연구 워크플로 한정. 전체 위협 모델 일반화 아님 |
| B2-A stock build | `COMPLETED` | `arm-softmmu`, TCG |
| B2-B research machine | `COMPLETED` | machine 등록 및 `-machine help` 노출까지 |
| B3-A1 self-authored ARM test | `COMPLETED` | ELF 진입, 레지스터/RAM/MMIO 경로만 |

위 완료는 **QEMU ARM Machine 구현** 계층이다. Telechips TCC893x SoC 재현도, 국내 Stinger AVN 재현도 아니다. 완료 표시는 이 계층과 이 연구 범위에만 한정한다.

### 22.1 이전 실패 이력 보존

`QEMU_FINAL_VERIFY_20261130.txt`에 기록된 초기 실패는 삭제하지 않고 그대로 둔다. 해당 기록에는 `configure_status=ERROR: Dependency "glib-2.0" not found (tried pkg-config)`, `qemu_system_arm=`(빈 값), `research_copy=ABSENT`, `kernel_boot_performed=NO`가 남아 있다. 이후 `sandbox/qemu-b2-allowlist-20261130-v2-final/` 구성에서 의존성 해결 후 별도 빌드를 수행해 성공했다. 즉 **초기 실패 기록과 최종 성공 산출물을 서로 다른 시점의 사실로 구분**하며, 초기 실패를 성공으로 소급 수정하지 않는다.

## 23. User-local 개발 환경 및 의존성 해결

### 23.1 Fedora 개발 의존성 (RPM, user-local sysroot)

| 항목 | 값 |
|---|---|
| 제공자 | Fedora 43 `Everything` / `updates` 공식 저장소 |
| 설치 방식 | RPM payload를 user-local sysroot로 추출. `dnf install`, `rpm -i` 실행 안 함 |
| scriptlet | 실행하지 않음 (payload 안전성 검토 결과 scriptlet 없음) |
| FDT 핵심 패키지 | `libfdt-devel-1.7.2-7.fc43.x86_64` |
| Host runtime 일치 | Host `libfdt-1.7.2-7.fc43.x86_64`와 version-release 일치 |
| link shim | 연구 전용 `libfdt.so.1` 심볼릭 링크만 추가 |

확보 패키지 SHA-256:

| 패키지 | SHA-256 |
|---|---|
| `glib2-devel-2.86.0-2.fc43` | `fa2695df8f71a403a8e1a2758dc55fa89e3b2566e750ede40c28d3b21076ee60` |
| `libblkid-devel-2.41.1-17.fc43` | `1d1d1c83381ed24b7cf94eec77cb98c5464e53d8d51a845525609f8161ed4636` |
| `libfdt-devel-1.7.2-7.fc43` | `dd7b5e1c3792cfb1fde230f10cc667c234b9016c82da100226eb15fb7e43c31a` |
| `libffi-devel-3.5.1-2.fc43` | `e5d3fa3871450bd4fe86cff5c6c84e63c948515dc5ea1609b402298b5f90ffe4` |
| `libmount-devel-2.41.1-17.fc43` | `d716c9ed85d9d43702cb9ec0bf27272d4bfee1ec0fb16183ae654a6b27edb8d3` |
| `libselinux-devel-3.9-5.fc43` | `b15b03212fa85effe941f4feec9bbc052f93552fa976eaa517f02778e69eef33` |
| `libsepol-devel-3.9-2.fc43` | `0f0870cb93c245318a5a7b90f4f4873d42707a1580f6e4da1ded3ec31ce830f4` |
| `pcre2-devel-10.47-1.fc43` | `3448f14eba2127b6537cb5ef880d3c95d4045b1c195146e78fec833b7c95ec14` |
| `pixman-devel-0.46.2-2.fc43` | `c4835ee26700f0df2827c5f8f0317a695f011d3441a22ca3753a9705f07e98a1` |
| `sysprof-capture-devel-49.0-1.fc43` | `54b019bce8b951a50d97d26d8ba4f3695ec6bb9b1e75755f6f7bc58428abcb3e` |

전역 패키지 상태는 변경하지 않았다. `QEMU_HOST_RPM_POST_20261130.txt`와 `QEMU_DEPS_UNCHANGED_20261130.txt`가 Host RPM 상태 미변경을 기록한다.

### 23.2 Python wheel 문제 해결

| 항목 | 값 |
|---|---|
| Python | `/usr/bin/python3`, 3.14.0 |
| 해결 방식 | PyPI 접근 없이 공식 RPM wheel + vendored wheelhouse 사용 |
| `python3-wheel` | `0.45.1-20.fc43`, SHA-256 `83c19c6c261ae5a8c0ff1228aaaed57fe986b43bc5997c9d0f2a2e4682549b53` |
| `meson` | `1.11.1`, SHA-256 `9b3a023657e393dbc5335b95c561337d49b7a458f5541e47ec44f2cc566e0d80` |
| `pycotap` | `1.3.1`, SHA-256 `1c3a25b3ff89e48f4e00f1f71dbbc1642b4f65c65d416524d07e73492fff25ea` |
| `qemu_qmp` | `0.0.6`, SHA-256 `5d7c5af0e9de427696e3bf72e333965c3a697929f77f6b7ddc30c989fc7b539b` |

`PYTHONPATH`는 연구 전용 site 디렉터리(`site/usr/lib/python3.14/site-packages`)로 한정했다. 온라인 install은 수행하지 않았다.

### 23.3 FDT 문제 해결

QEMU 11.1.3의 `arm-softmmu`는 FDT를 필수로 요구하며 system `libfdt` 사용 경로를 지원한다. 최소 요구 version은 1.5.1이다. `wrap_mode=nodownload`에서는 내장 dtc subproject 다운로드 경로를 쓸 수 없으므로, system 경로를 선택했다.

| 확인 항목 | 결과 |
|---|---|
| configure 옵션 | `--enable-fdt=system` |
| Meson 옵션 | `fdt=system`, `wrap_mode=nodownload` |
| `dtc.wrap` 활성화 | 하지 않음 |
| 라이브러리 검출 | `Library fdt found: YES` |
| FDT C Smoke Test | `FDT_SMOKE_OK version=17 size=119 compat=qemu,fdt-smoke` |

### 23.4 Sandbox 최종 검증

| 검증 항목 | 관측 결과 |
|---|---|
| 격리 도구 | `bwrap --unshare-all` |
| namespace | PID/net/mount 독립 (`NSpid` 별도, `/proc/self/fd` 재구성) |
| 네트워크 | `lo`만 존재, route 없음, DNS 조회 차단(`DNS_BLOCKED`) |
| `/src` | read-only (`SRC_WRITE_BLOCKED`) |
| `/deps` | read-only (`DEPS_WRITE_BLOCKED`) |
| `/pydeps` | read-only (`PYDEPS_WRITE_BLOCKED`) |
| `/build`, `/work`, `/tmp` | writable |
| Host listener | 검증 전후 변화 없음 (`0.0.0.0:22`, `[::]:22`, `127.0.0.53:53`, `127.0.0.54:53`) |
| 권한 | `CapEff=0000000000000000`, 사용자 권한 실행 |

이 PASS는 이 연구 워크플로 구성에 대한 판정이다. 모든 위협 모델에 대한 일반 보증이 아니며, Host 자체의 격리를 의미하지 않는다.

## 24. B2-A — Stock QEMU 11.1.3 `arm-softmmu` 빌드

| 항목 | 확인값 |
|---|---|
| QEMU version | 11.1.3 (`VERSION` 파일 확인) |
| Target | `arm-softmmu` 단일 |
| 가속 | TCG (KVM 미사용) |
| 산출물 | `qemu-system-arm` |
| 크기 | 92,325,192 bytes |
| SHA-256 | `d08af0f00a1fd497bbca56c6eb9fa86b86a515d7e6f57949f2d187ef098e8293` |
| Configure | `--target-list=arm-softmmu --without-default-features --enable-fdt=system --disable-docs --disable-download` |
| Meson | `auto_features=disabled`, `fdt=system`, `wrap_mode=nodownload`, native file `config-meson.cross` |

Archive와 서명 검증 결과는 다음과 같다. 서명 검증, payload SHA-256, scriptlet 부재를 확인했고 전역 설치는 수행하지 않았다.

| 항목 | 값 |
|---|---|
| Tarball SHA-256 | `5a8289c7940dc77d3873c81a6c29ba3afe1446fc9d36e77fa1658cdbecb84b22` |
| 크기 | 141,819,712 bytes |
| 서명 파일 SHA-256 | `362dc9aacb38575aea217380b55065416843dc84cbaf0dd58aab5a5e44d41c8f` |
| GPG 검증 | 성공 (`QEMU_GPG_VERIFY_20261130.txt`) |

### 24.1 Cortex-A9 smoke 및 `virt` CPU 제한

Stock 빌드 확인은 다음 두 단계로 수행했다.

| 단계 | 명령 구성 | 결과 |
|---|---|---|
| CPU model 노출 확인 | `-machine help`, `-cpu help` | Cortex-A9 항목 확인 |
| 실행 smoke | `-M vexpress-a9 -cpu cortex-a9` | 성공 |
| `virt` 시도 | `-M virt -cpu cortex-a9` | `qemu-system-arm: Invalid CPU model: cortex-a9` |

`hw/arm/virt.c`의 이 버전 구현은 TCG 기본 CPU를 `cortex-a15`로 두고, 사용 가능 CPU 목록에 `cortex-a7`, `cortex-a15`, `cortex-a35`, `cortex-a55`, `cortex-a72` 등을 추가한다. 따라서 **이번에 사용한 QEMU 11.1.3 및 실행 구성에서** `virt`가 Cortex-A9을 거부한 것은 사실이다. 이를 "모든 QEMU `virt` 구성이 Cortex-A7/A15만 지원한다"로 일반화하지 않는다. `vexpress-a9`를 대체 smoke 대상으로 사용한 이유도 이 제한 때문이며, 이는 TCC893x와 무관한 QEMU 내장 machine이다.

## 25. B2-B — `tcc893x-stinger-research` Research Machine

### 25.1 구현 범위

Research 전용 source copy를 별도 디렉터리에 보존했고, symlink를 유지했으며 upstream 원본은 수정하지 않았다. 추가·변경 대상은 다음 3개뿐이다.

| 파일 | 변경 내용 |
|---|---|
| `hw/arm/tcc893x_stinger_research.c` | 신규 작성, 5,082 bytes |
| `hw/arm/Kconfig` | `config TCC893X_STINGER_RESEARCH` 추가 (`depends on TCG && ARM`, `default y`) |
| `hw/arm/meson.build` | `CONFIG_TCC893X_STINGER_RESEARCH` 조건으로 source 등록 1행 |

변경 후 hash: `Kconfig` `df74018bfe0d3385e54d1a8228d0038586fa3a0d35531a9edde661a7bf613b09`, `meson.build` `76c36a0054504a433d1aab1bb112e589e0bed7abdc8afaf34f89d006a20f3ff3`, machine source `ce255b6214a6bc884626ad44b84928cc413bec807a5740bee01a9dc0e0f7c3ed`.

Upstream 대비 diff는 `QEMU_B2B_SOURCE_DIFF_20261130.txt`(1,577 bytes, SHA-256 `1cda7dce2b8e8115aaaa41ff8a1ed59f6c2dc2473159553267c5f22f86393add`)에 보존했다. `diff_exit=2`는 dangling symlink 때문에 발생한 것이며, 의도된 코드 변경은 위 3개 항목으로 모두 포착됐다.

### 25.2 Machine 정의값 (모두 연구용 선택값)

| 항목 | 값 | 지위 |
|---|---|---|
| Machine name | `tcc893x-stinger-research` | 연구용 명칭 |
| CPU | `cortex-a9` 고정 (`-cpu cortex-a9` 아니면 `error_report` 후 종료) | 연구 선택 |
| `max_cpus` | 1 | 연구 선택 |
| RAM base | `0x60000000` | **연구용 설정, 실제 SoC 아님** |
| RAM size | 64 MiB (`default_ram_size`) | **연구용 설정, 차량 로그 1699MB와 무관** |
| MMIO base | `0x70000000`, size `0x1000` | **연구용 설정** |
| MMIO offset `0x00` | exit code write → `qemu_system_shutdown_request` | controlled exit |
| MMIO offset `0x04` | marker write → `qemu_log_mask(LOG_GUEST_ERROR, ...)` | 관측용 |
| `boot_info.loader_start` | `TCC893X_RESEARCH_RAM_BASE` | ELF/raw 로드 기준 |
| `boot_info.board_id` | `0` | 연구용, 실제 machine ID 아님 |
| `boot_info.skip_dtb_autoload` | `true` | DTB 자동 생성 비활성 |
| `has_el3` | `false` (property 존재 시) | 비보안 부팅 |

### 25.3 보고서 표현 정정 (필수 구분)

세 계층을 명확히 구분한다.

| 계층 | 현재 상태 |
|---|---|
| QEMU ARM Machine 구현 | **COMPLETED** (이번 승인 범위) |
| Telechips TCC893x SoC 재현 | **NOT_ACHIEVED** — UART/GIC/timer/clock/L2/DRAM 컨트롤러 없음 |
| 국내 Stinger AVN 재현 | **NOT_ACHIEVED** — MICOM, framebuffer, eMMC, 오디오, CAN 등 없음 |

`RAM base 0x60000000`, `64 MiB`, `MMIO base 0x70000000`은 연구용 설정이며 실차 값이 아니다. 다만 기존 C457 소스에서 `0x70000000`이 실제 물리 주소로 등장한다는 점은 기록해 둔다.

| 소스 | 내용 |
|---|---|
| `arch/arm/mach-tcc893x/include/mach/io.h:54` | `#define IO_PHYS 0x70000000` |
| `arch/arm/mach-tcc893x/include/mach/reg_physical.h:146` | `#define HwGPU_BASE (0x70000000)` |
| `arch/arm/mach-tcc893x/io.c:51` | `.pfn = __phys_to_pfn(0x70000000), //Graphic Bus` |
| `drivers/gpu/mali/mali/platform/tcc-m400/mali_platform.c:65,67` | `MALI_GPU_RESOURCES_*` base `0x70000000` |

따라서 향후 실제 SoC mapping을 구현할 때 연구용 test MMIO `0x70000000`이 Graphic/GPU 영역과 **충돌할 가능성**을 사전 고려해야 한다. 이번 성공은 연구 전용 주소 선택에 대한 것이며, 주소가 실차와 일치한다는 근거가 아니다.

## 26. B3-A1 — 자체 ARM 코드 실행 증거

### 26.1 산출물

| 파일 | 크기 | SHA-256 |
|---|---:|---|
| `smoke.S` | 809 | `7ac2e9191c529f5bbb756e2c41a843448c1ff7e2eb7ebd7209b8752f0630d100` |
| `smoke.ld` | 172 | `2a59f5b78a919b868bc9e4b96584630371d3ac46564036046b23bd4bcd186d24` |
| `smoke.o` | 762 | `edf39dccf3270d5ad1ddb08cbf2f75be34cc80a2b9862fcbbe69915989ed6b7b` |
| `smoke.elf` | 33,254 | `c37dcd9877641924e7843ce55f4a61bd824a5a09457a238348552888f5eb8c88` |
| `smoke.bin` | 88 | `2c1d2c0586cd0b5f0f245cc1af42aa064e9ca21e0690ed2f11d9297c3fb3b35d` |

`smoke.elf`는 `elf32-littlearm`, `Type: EXEC`, `Entry point address: 0x60000000`이다. Linker script는 `. = 0x60000000;`에서 시작하고 `.comment`/`.ARM.attributes`를 discard한다. Toolchain은 `arm-eabi-gcc 4.6.x-google 20120106`, `GNU ld (GNU Binutils) 2.21`이다.

### 26.2 실행 결과

```
tcc893x-stinger-research: marker=0x0000c0de
tcc893x-stinger-research: exit=0x00000000
qemu_exit=0
wrapper_exit=0
```

Disassembly는 `60000000: mov r0, #90`부터 시작하며, `str`/`ldr` 비교 → `0x70000004` marker write → `0x70000000` exit write 순서가 기대와 일치한다.

### 26.3 성공 marker와 검증 순서

성공 marker write는 두 검증 이후에만 도달한다.

| 순서 | 동작 | 실패 시 |
|---|---|---|
| 1 | `mov r0, #0x5a`, `add r1, r0, #1` | — |
| 2 | `cmp r1, #0x5b` (register 검증) | `fail`로 분기 |
| 3 | `str r1, [0x60000100]`, `ldr r3, [r2]`, `cmp r3, #0x5b` (RAM write/read 검증) | `fail`로 분기 |
| 4 | `str 0x0000c0de → 0x70000004` (성공 marker) | — |
| 5 | `str 0 → 0x70000000` (controlled exit) | — |
| F | `fail`: `str 1 → 0x70000000` 후 spin | exit code 1 |

즉 register 검증과 RAM read-back 비교가 모두 통과해야 marker가 출력된다. 실패 경로도 존재하며 exit code `1`로 구분된다.

### 26.4 이 성공이 검증하지 **않은** 항목 (중요 제한)

B3-A1 성공은 다음 항목을 검증하지 않았다. 코드와 로그를 근거로 명시한다.

| 항목 | 상태 | 근거 |
|---|---|---|
| CPU 초기화 및 reset 동작 | 부분 검증 | Cortex-A9 QEMU model의 reset 이후 실행만 확인. 실제 TCC893x reset sequence 아님 |
| 실제 CPU core 수 | 미검증 | `max_cpus=1` 연구 설정. 실차는 `NR_CPUS=2` |
| r0/r1/r2 전달 | **미검증** | 26.5 참조 |
| ATAG 전달 및 배치 | **미검증** | 26.5 참조 |
| MMU/캐시 초기 상태 | 미검증 | 코드가 MMU를 켜지 않으며 상태를 관측하지 않음 |
| Stack 초기 상태 | 미검증 | `smoke.S`가 stack을 사용하지 않음 |
| 초기 PC 위치 | 검증 | ELF entry `0x60000000`에서 시작함을 disassembly/실행 로그로 확인 |
| 실행 시간 상한 | **미기록** | 정확한 command와 timeout 값이 로그로 남지 않음 |

### 26.5 ELF 로드 시 r0/r1/r2 및 ATAG 미전달

QEMU 11.1.3 `hw/arm/boot.c` 동작을 확인한 결과는 다음과 같다.

| 코드 위치 | 동작 |
|---|---|
| `boot.c` `arm_setup_direct_kernel_boot()` 주석 | `/* Assume that raw images are linux kernels, and ELF images are not. */` |
| `arm_load_elf()` 성공 시 | `is_linux`는 0으로 유지 |
| `info->entry = entry;` | ELF entry를 그대로 사용 |
| `if (is_linux) { ... }` 블록 | `is_linux`일 때만 `FIXUP_BOARDID`, `FIXUP_ARGPTR_LO/HI`, bootloader stub, ATAGS/DTB 배치 수행 |
| `do_cpu_reset()` | `if (!info->is_linux) { ... cpu_set_pc(cs, entry); }` — PC만 설정 |

따라서 ELF 경로에서는 Linux boot protocol stub이 기록되지 않고 r0/r1/r2 초기화와 ATAG 구성이 발생하지 않는다. `smoke.bin` raw 로드 시도는 `could not load kernel '/work/b3a1/smoke.bin'`으로 실패했고(`QEMU_B3A1_RUN_20261130.txt`), 성공 실행은 ELF 경로였다.

**결론:** B3-A1은 연구 machine의 CPU·RAM·MMIO 실행 경로만 검증했다. ARM Linux boot protocol(r0/r1/r2, ATAG) 검증은 되어 있지 않으며, C457 kernel boot와도 무관하다. 이 항목은 후속 후보 A로 분리한다.

### 26.6 실행 명령 증거의 한계

성공 실행의 정확한 `qemu-system-arm` 인자와 timeout 값이 로그 파일로 보존되지 않았다. 남아 있는 것은 실행 출력(`QEMU_B3A1_RUN_FINAL_20261130.txt`)과 빌드/disassembly(`QEMU_B3A1_BUILD_20261130.txt` 계열)이며, 실패한 raw 시도 로그(`QEMU_B3A1_RUN_20261130.txt`)만 명령 흔적을 남긴다. 이 사실을 artifact manifest의 제한사항으로 함께 기록했다. 명령 재구성은 추정이 되므로 확정값으로 쓰지 않는다.

## 27. Artifact manifest

성공 상태 식별용 manifest를 BC250 연구 디렉터리에 작성했다. 전체 build directory 복제는 하지 않았고, 기존 원본을 이동·삭제하지 않았으며, 외부 업로드도 하지 않았다.

| 항목 | 값 |
|---|---|
| 경로 | `analysis/QEMU_B2/QEMU_B2_ARTIFACT_MANIFEST_20261130.txt` |
| 크기 | 8,370 bytes |
| SHA-256 | `a143afd6f79e2c84c017b88b98c15ad8aea11e6749c1006aa6f4fe11c14f4ddf` |

Manifest에 포함된 항목군은 다음과 같다. 각 항목은 용도, 절대 경로, 크기, SHA-256 형식으로 기록했다.

| 구분 | 포함 항목 |
|---|---|
| 배포 원본 | 공식 QEMU tarball, `.sig`, source `VERSION` |
| 빌드 산출물 | Stock `qemu-system-arm`, Research `qemu-system-arm` |
| 연구 소스 | machine source, `Kconfig`, `meson.build`, upstream 대비 diff |
| 빌드 구성 | configure log, Meson build configuration(`build.ninja`) |
| 의존성 | Native RPM 목록, FDT 패키지 metadata, Python dependency 목록 |
| 격리 | Sandbox namespace evidence |
| ARM test | `smoke.S`, `smoke.ld`, `smoke.o`, `smoke.elf`, `smoke.bin` |
| 실행 증거 | disassembly/build trace, 실행 출력, 실패한 raw 로드 시도 로그 |
| 해시 목록 | RPM SHA-256 전체, Python wheelhouse SHA-256 전체 |
| 요약 | configure 옵션, Meson 옵션, Native/Python 요약, Sandbox 요약, Toolchain 정보 |
| 제한사항 | 실행 명령 미보존, ELF 경로로 인한 r0/r1/r2·ATAG 미검증, 잔여 UNKNOWN |

## 28. 현재 한계 (누적)

| 영역 | 한계 | 상태 |
|---|---|---|
| Machine 계층 | UART/GIC/timer/clock/reset/L2/DRAM 구현 없음 | 미구현 |
| Boot protocol | r0/r1/r2, ATAG, machine ID 전달 미검증 | UNVERIFIED |
| RAM mapping | 실차 `PHYS_OFFSET=0x80000000`, 연구 RAM `0x60000000` 불일치 | UNKNOWN |
| C457 kernel | QEMU 부팅 미수행 | UNVERIFIED |
| Kernel 동일성 | 국내 순정 kernel과 C457 동일성 | UNVERIFIED |
| Root 적용성 | 국내 차량 적용 | UNVERIFIED / BLOCKED |
| Track A | `BOOT_FAILED_SIGSEGV` | PAUSED |
| 실차 | ADB/Root | NO_GO |
| 마일스톤 | M1 미달성, M2 NO_GO, M3 미착수 | 유지 |

실패 경로가 코드에 존재한다는 사실(26.3)과, 검증 항목이 일부 누락되었다는 사실(26.4~26.6)은 모두 제한사항으로 기록했다. 누락을 성공으로 승격하지 않는다.

## 29. 다음 Kernel Boot 연구 설계 (설계만, 실행 없음)

이 절은 설계다. C457 kernel을 실행하지 않았고, research machine을 수정하지 않았으며, C457을 재빌드·패치하지 않았다. 기존 분석 결과와 빌드 산출물만 재사용했다.

### 29.1 주소 관계 (확정 사실과 미검증 가설 분리)

| 항목 | 값 | 근거 | 지위 |
|---|---|---|---|
| `params_phys-y` | `0x10000100` | `arch/arm/mach-tcc893x/Makefile.boot:2` | VERIFIED_FROM_SOURCE |
| `zreladdr-y` | `0x10008000` | `Makefile.boot:1`, `compressed/.vmlinux.cmd`의 `--defsym zreladdr=0x10008000` | VERIFIED_FROM_BUILD_ARTIFACT |
| `initrd_phys-y` | `0x10800000` | `Makefile.boot:3` | VERIFIED_FROM_SOURCE |
| `PHYS_OFFSET` | `0x80000000` | `mach-tcc893x/include/mach/memory.h:41` | VERIFIED_FROM_SOURCE |
| Board `boot_params` | `PHYS_OFFSET + 0x100` = `0x80000100` | `board-tcc8930.c:904`, `board-tcc8930st.c:668`, `board-m805_893x.c:654` | VERIFIED_FROM_SOURCE |
| 예상 물리 kernel 시작 | `0x80008000` | `PHYS_OFFSET + TEXT_OFFSET(0x8000)` | **INFERRED**, 부트로더 확인 전 UNKNOWN |
| `vmlinux` virtual entry | `0xC0008000` | ELF readelf, `CONFIG_PAGE_OFFSET=0xC0000000`, `TEXT_OFFSET=0x8000` | VERIFIED_FROM_BUILD_ARTIFACT |

`CONFIG_AUTO_ZRELADDR`는 미설정이므로 compressed `head.S`는 `ldr r4, =zreladdr` 경로를 탄다. `0x10008000`과 `0x80000000`의 관계는 build artifact와 platform header가 서로 다른 주소 계층을 가리키므로 여전히 **UNKNOWN**이다. 두 물리 영역을 alias로 단정하지 않는다.

`0xC0008000`은 virtual 주소이며 물리 로드 주소가 아니다. `TEXT_OFFSET`은 `0x00008000`이고 compressed vmlinux load segment는 `VirtAddr=PhysAddr=0x0`다.

### 29.2 구분해야 하는 주소 계층

| 계층 | 의미 | 현재 확정 여부 |
|---|---|---|
| zImage load address | 부트로더가 zImage를 두는 위치 | UNKNOWN |
| decompressor execution address | zImage가 실행되는 물리 위치 | UNKNOWN (relocatable decompressor) |
| decompression destination | 압축 해제된 kernel이 놓이는 물리 위치 | `0x10008000` (link-time) |
| physical kernel address | 실제 실행 물리 주소 | UNKNOWN |
| virtual kernel address | MMU on 이후 `0xC0008000` | VERIFIED (link-time) |
| ATAG address | r2가 가리키는 위치 | UNKNOWN (`0x10000100` vs `0x80000100`) |
| initramfs address | initrd 물리 위치 | `0x10800000` (link-time) 또는 QEMU 계산값 |
| bootloader remap | SRAM/DRAM 상위 remap | UNKNOWN |
| SRAM/DRAM alias | `0x10000000` SRAM ↔ `0xF0000000` remap 등 | UNKNOWN |

C457 소스에는 `pm.c:1482,2876,2944`의 `RMIR : remap for top area : 0xF0000000 <- sram(0x10000000)`과 `tcc_ddr.c:330,510`의 `remap 0xF000000 to SRAM/DRAM` 주석이 존재한다. 이는 remap 메커니즘이 **존재한다**는 근거이며, `0x10008000`이 실차에서 어떤 물리 영역에 대응하는지의 증거는 아니다.

### 29.3 ARM boot protocol 검증 설계 (자체 ARM 코드)

C457을 실행하기 전에 자체 ARM 코드로 다음을 검증한다.

| 검증 항목 | 방법 | 합격 기준 |
|---|---|---|
| 초기 CPU execution state | 진입 시 CPSR mode/IRQ/FIQ 마스크를 RAM에 dump | SVC mode, IRQ/FIQ masked 확인 |
| r0 전달 | 진입 즉시 `str r0` | `r0 == 0` |
| r1 (machine ID) | 진입 즉시 `str r1` | 값 기록(후보 4010), 확정 아님 |
| r2 (ATAG pointer) | 진입 즉시 `str r2` | 정렬된 RAM 주소 |
| ATAG_CORE | `r2`에서 `size`,`tag` read 후 dump | `size==2`(또는 5), `tag==0x54410001` |
| ATAG_MEM | 순회 후 dump | `0x54410002`, size/start 기록 |
| ATAG_CMDLINE | 순회 후 dump | `0x54410009`, 문자열 기록 |
| ATAG_NONE | 순회 종료 확인 | `0x00000000` |
| RAM mapping | `0x80000000` 영역 write/read | read-back 일치 |
| 초기 PC | 진입 주소 기록 | 기대값과 일치 |
| Stack | stack 영역 write/read | read-back 일치 |
| MMU 초기 상태 | `mrc p15, 0, rX, c1, c0, 0` dump | SCTLR.M 값 기록(추정 금지) |

Machine ID `4010`은 `arch/arm/tools/mach-types:1138`(`tcc893x MACH_TCC893X TCC893X 4010`)에서 온 **공개 소스 후보**다. 국내 차량 확정값이 아니며, 실차 bootloader가 실제로 전달하는 값은 UNKNOWN이다.

또한 C457의 `head.S` `stext`는 `r1=machine no`, `r2=atags or dtb`를 전제하고 `__vet_atags`(`head-common.S:46-68`)에서 정렬 검사 → OF magic → `ATAG_CORE_SIZE`/`ATAG_CORE` 순으로 검증한 뒤 실패 시 `r2=0`으로 만든다. 이는 **표준 ARM Linux boot protocol**이며, C457 OEM bootloader 자체의 ATAG 생성 코드와는 별개다. 두 계층을 혼동하지 않는다.

### 29.4 최소 주변장치 구현 우선순위

| 구성 요소 | 기존 C457 근거 | 우선순위 분류 |
|---|---|---|
| Telechips UART | `SERIAL_TCC`, `HwUART0_BASE=0x76370000`, console enabled | **Early console 출력에 필요** |
| ARM private timer | `0x77200600` | start_kernel 진행에 필요 |
| ARM global timer | `0x77200200` | start_kernel 진행, SMP 시간 기준 |
| ARM GIC | `GIC_SPI_OFFSET=32`, distributor/CPU interface base 미확정 | Interrupt 초기화에 필요 |
| TCC timer | BSP `tcc893x_timer` | 후순위 (private/global timer로 대체 가능성) |
| Clock/reset | `tcc_clk_init()` in `init_early` | **Kernel 진입 전 필수 가능성, UNKNOWN** |
| L2 cache controller | `l2x0_init(0xFB000000, ...)` | start_kernel 이전 필수 아님, 성능/정합성 영향 |
| 기타 초기 MMIO | 다수 | 후순위 |

미구현 MMIO 접근에 무조건 0을 반환하는 방식은 기본 전략으로 선택하지 않는다. 대신 다음 구조를 검토한다.

| 요구 사항 | 설계 방향 |
|---|---|
| 접근 추적 | unassigned MMIO region에 read/write handler를 두고 offset, PC, size, 방향을 log |
| 제어된 중단 | 추적 횟수 상한 또는 특정 offset 도달 시 `qemu_system_shutdown_request`로 종료 |
| 오판 방지 | 0 반환을 "정상"으로 간주하지 않고 log에 UNIMP으로 명시 |
| 재현성 | log를 artifact로 보존 |

현재 Machine에 대한 실제 구현 변경은 하지 않았다.

### 29.5 후속 실행 후보 비교

| 항목 | **A. RAM/ATAG 전달 검증** | **B. 최소 UART + early output** | **C. C457 zImage 최초 실행/trace** |
|---|---|---|---|
| 연구 목적 | B3-A1이 검증하지 못한 r0/r1/r2·ATAG·RAM mapping을 자체 코드로 확인 | kernel이 실제로 console까지 도달하는지 관측 경로 확보 | C457이 어디서 멈추는지 최초 명령 수준에서 파악 |
| 필요한 변경 | machine: raw image Linux 경로(`is_linux`) 사용 또는 boot stub 기록, ATAG 생성 hook. smoke 코드 확장 | machine: UART MMIO region + TCC UART register model. kernel build 변경 없음 | machine: 위 A+B 선행 필요. kernel 수정·재빌드 불필요(zImage 기존 산출물) |
| 기존 증거 | `Makefile.boot`, `board-tcc8930.c:904`, `memory.h:41`, `head.S`/`head-common.S` ATAG 검증 | `HwUART0_BASE`, `SERIAL_TCC`, console enabled | B1 build 산출물, `compressed/.vmlinux.cmd`, `QEMU_BOOT_*` 증거 |
| 미검증 가설 | `0x10008000`↔`0x80000000` 관계, machine ID 실차값 | UART register semantics, clock 의존성 | 부팅 차단 지점, remap, RAM 크기 |
| 완료 조건 | r0/r1/r2 dump 값이 기대와 일치, ATAG_CORE/MEM/CMDLINE/NONE 순회 성공, RAM read-back 일치 | kernel 문자열 일부가 UART로 출력 | 초기 N개 명령 trace 확보 + 정지 지점 특정 |
| 실패 시 중단 | ATAG가 생성되지 않거나 r2가 0으로 소거됨 | UART write가 전혀 관측되지 않음 | trace가 즉시 fault/무한 loop이며 원인 특정 불가 |
| 예상 작업량 | 소~중 (machine 1파일 + smoke 확장) | 중 (UART model + 등록) | 대 (A+B 선행 + trace 도구) |
| 기존 성공 상태 영향 | 없음(추가 경로만) | 없음 | 없음 |
| 승인 필요 | 필요 | 필요 | **별도 승인 필수** |

### 29.6 권고

**후보 A를 1순위로 권고한다.** 이유는 다음과 같다.

1. B3-A1의 실제 공백(r0/r1/r2, ATAG, RAM mapping)을 직접 메운다. 26.4~26.5에서 확인한 미검증 항목과 정확히 일치한다.
2. 변경 범위가 research machine 1파일과 smoke 코드로 한정되며, 기존 성공 산출물을 건드리지 않는다.
3. 후보 B와 C의 전제 조건(부팅 파라미터가 올바로 전달되는지)을 먼저 확정해 준다. ATAG가 틀린 상태에서 UART를 붙이면 실패 원인을 분리할 수 없다.
4. C457 kernel 실행 없이 증거 가치가 높다. 금지 사항을 위반하지 않는다.

후보 C는 A와 B 완료 후에도 **별도 사용자 승인**을 받아야 한다.

## 30. 이번 갱신 완료 조건

| 항목 | 결과 |
|---|---|
| 성공 산출물 보존 (재빌드·재실행 없음) | 충족 |
| Artifact manifest 작성 (경로·크기·SHA-256·목적) | 충족 |
| Build directory 전체 복제 금지 | 충족 (복제 안 함) |
| 원본 이동·삭제 금지 | 충족 |
| 외부 업로드 금지 | 충족 |
| 승인된 통합 보고서만 갱신 | 충족 (이 파일 1개) |
| 이전 실패 이력 보존 | 충족 (22.1) |
| 계층 구분 정정 (QEMU / SoC / AVN) | 충족 (§25.3) |
| `0x70000000` Graphic 충돌 가능성 기록 | 충족 (§25.3) |
| `virt` CPU 제한 범위 한정 | 충족 (§24.1) |
| Machine 구조·실행 증거·한계 기록 | 충족 (§25, §26) |
| 성공 marker가 검증 이후 출력됨을 확인 | 충족 (§26.3) |
| 검증 실패 경로/미검증 항목 한계 기록 | 충족 (§26.3~26.6) |
| 다음 Kernel Boot 설계 (주소·boot protocol·주변장치) | 충족 (§29) |
| 후보 A/B/C 비교 및 추천 | 충족 (§29.5~29.6) |
| C457 재빌드·패치·부팅 금지 | 충족 (미수행) |
| Research machine 수정 금지 | 충족 (미수정) |
| 추가 ARM smoke 실행 금지 | 충족 (미실행) |
| BASELINE/ROADMAP/HANDOFF 등 보호 문서 미변경 | 충족 |
| sudo·전역 패키지 변경 금지 | 충족 |
| commit/push 금지 | 충족 |

상태 표기는 변경하지 않는다.

| 항목 | 상태 |
|---|---|
| C457 Kernel | `ACQUIRED_AND_INTEGRITY_CHECKED` |
| B0/B1/VM4 | `COMPLETED` |
| Python Dependency Gate | `PASS_FOR_CURRENT_CONFIGURATION` |
| Native Dependency Gate | `PASS_FOR_CURRENT_CONFIGURATION` |
| Sandbox Gate | `PASS_FOR_CURRENT_RESEARCH_SCOPE` |
| B2-A / B2-B / B3-A1 | `COMPLETED` (현재 연구 범위 한정) |
| C457 QEMU Boot | `UNVERIFIED` |
| VM5 | `NOT_ACHIEVED` |
| 국내 순정 Kernel 동일성 | `UNVERIFIED` |
| 국내 Root 적용성 | `UNVERIFIED / BLOCKED` |
| Track A | `PAUSED / BOOT_FAILED_SIGSEGV` |
| VM1/VM2/VM3 | `NOT_ACHIEVED` |
| 실차 ADB/Root | `NO_GO` |
| M1 / M2 / M3 | 미달성 / `NO_GO` / 미착수 |

후속 구현 및 C457 Kernel 실행은 결과 리뷰와 사용자 승인 이후에만 진행한다.


