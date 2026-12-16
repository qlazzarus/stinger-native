# 차량 Baseline

2026-11-24 사용자 실차 확인값. SD 카드나 바이너리로 검증한 값은 아니다.

| 항목 | 값 |
|---|---|
| 차량 | 2020 Kia Stinger 3.3 GT RWD |
| AVN | 국내형 순정 8인치 Gen5 Standard, 순정 HUD |
| 모델 | CKCS.S5ALC.KR |
| SW | CK_20MY.KOR.SOP.061.250114.STD_H |
| MICOM | CK_20MY.KOR.0.4.531.230209.MICOM |
| Navigation App | STD5L.KOR.KIA.251021.0fed0ad |
| Map | KOR.18.49.69.000.201.0 |
| MON | 01.30 |
| 화면상 업데이트 날짜 | 2025.05.16 |

2026-11-29 사용자 보고에 따라 국내 Engineering Mode 진입 성공을 `CONFIRMED_ON_VEHICLE`, 최초 진입 방법을 `USER_VERIFIED_PRIVATE`로 기록한다. 진입 절차와 비밀번호는 공개 Baseline에 기록하지 않고 비공개 자료로 분류한다. 진입 성공은 ADB 메뉴 발견, ADB 연결, Root 또는 설정 변경 권한을 뜻하지 않는다.

비교 대상 후보 K5 JF PE 국내형: 모델 `JFES.S5ALC.KR`, SW `JF_PE.KOR.SOP.061.250114.STD_H`, MICOM `JF_PE.KOR.0.4.531.230209.MICOM`. Stinger Baseline과 SW 계열·빌드 식별자·MICOM 버전이 일치하지만 바이너리 동일성은 미검증이며 다른 차량 자료를 Stinger 확정값으로 사용하지 않는다.

일반 AVN 및 지도 업데이트는 루팅 가능성 보존을 위해 보류한다. SD 카드의 버전과 AVN 내부 eMMC 전체 백업 여부는 미확인이다.

2026-11-29 사용자 제공 Kernel Log/DropBox 정적 분석에서 국내 AVN 플랫폼 일부가 직접 확인됐다. Kernel Log 기준 `tcc893x`, `Linux 3.1.10-tcc`, ARMv7 32-bit, 2 CPU, L2 512 KiB, 커널 보고 `1699MB`, 800×480 / `bits_per_pixel:32` framebuffer, 2025-01-14 커널 빌드를 기록한다. DropBox `SYSTEM_RECOVERY_LOG` 속성 덤프에서 Android 4.2.2, JDQ39, SDK 17, `LGE/koecn/koecn`, `TCC893X_EVM`, `user/release-keys`를 확인했다. 이는 로그가 직접 제공한 값이며 제조사 진본 인증, 정상 부팅 시스템 전체 구성, ADB/Root 가능성 확정이 아니다. 부트로더, 정확한 SoC 서브모델, 물리 RAM, Recovery 접근 및 백업 복구 성공은 여전히 UNKNOWN이다.

2026-11-29 승인된 LGE 플랫폼 계보 연구에서 국내 동일 빌드 SD의 `oem_variant_resource.npkg` `CAR_LIST` Platform 필드가 `STD5-LGE`로 확인됐다(`CK`/`CK19`). 이는 제조사 원본 컨테이너의 구조화 필드 값(`OEM_BINARY_STRING`)이며, 실제 장착 AVN 대응·플랫폼 명칭의 공식 정의·적용 범위는 별도 검증 대상이다. `ECN-LGE`는 국내 Stinger에 배정된 값이 아니며, `koecn`·`ECN-LGE`·`STD5-LGE` 사이의 정확한 관계는 UNKNOWN이다.

국내 실차의 Bootloader, 정확한 SoC 서브모델, 물리 RAM 확정값, Recovery 접근 및 백업 복구 성공은 **UNKNOWN**이다. 해외 차량의 사양을 국내형 확정값으로 사용하지 않는다. 현재 승인 상태는 [로드맵](../ROADMAP.md)을 따른다.

2026-12-15 사용자 승인 §4에 따라 기존 2026-11-29 로그 원문을 재검증했다(신규 수집 0). Kernel Log 원문에서 `Brought up 2 CPUs`(2 CPU), `framebuffer_800x480_32bpp`, `Machine: tcc893x`, MIDR `0xC09`(Cortex-A9), `Linux 3.1.10-tcc`(`Tue Jan 14 11:02:41 KST 2025`), `mmcblk0 ... R1J55A 7.28 GiB`, `Memory: 32MB 1667MB = 1699MB total`를 직접 확인했다. **`mmcblk0boot0`·`mmcblk0boot1`은 각각 8.00 MiB(개별, 합계 16 MiB)** 이며 `boot0/boot1` 개별 크기는 기존 Baseline에 없던 신규 확정 항목이다. 커널 보고 `1699MB`는 가용/보고값으로 **물리 RAM 확정이 아니다**. **정확한 SoC 서브모델 · 물리 RAM · 사용자공간 CPU ABI · 정상 부팅 런타임 Android 버전은 `UNVERIFIED`** 로 남긴다. `4.2.2 / JDQ39 / koecn / TCC893X_EVM`은 `[FASTBOOT] CHK:` 라인과 Recovery DropBox 속성 덤프에서 확인된 **기록값**이며 정상 부팅 `getprop` 덤프가 아니다. `800×480`·`cortex-a9`는 AVD/QEMU 실험 설정에도 등장하므로 **커널 로그 원문 라인만** 근거로 인용한다(**`L2 512 KiB`는 `PREVIOUSLY_DOCUMENTED_NOT_REVERIFIED`**). 상세: `handoff/BASE-1-RESULT.md`.
