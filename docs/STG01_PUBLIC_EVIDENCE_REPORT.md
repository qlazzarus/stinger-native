# STG01 공개 근거 심층 보고서 — Veloster N / i30 PD / Gen5W 교차 검토

작성일: 2026-11-29. 이 문서는 기존 `STG01` 보완 조사의 **공개 소스·정적 근거 정리**다. 새 작업 ID를 만들지 않으며, 실차 접근·제조사 서버 접근·다운로드·코드 실행·펌웨어 수정·설치 승인을 뜻하지 않는다.

근거 등급: `VERIFIED_SOURCE`=공개 저장소 원문에서 직접 확인, `VERIFIED_DOCUMENT`=공개 문서에서 직접 확인, `RESEARCHER_REPORTED`=연구자/차주 보고, `INFERRED`=검증된 사실의 제한적 추론, `UNVERIFIED`=주장이나 실차 확인 부족, `UNKNOWN`=공개 근거 없음, `CONTRADICTED`=기존 가설과 충돌.

## 1. 작업 ID

`STG01` 보완 조사 산출물(신규 ID 없음). 현재 승인 상태의 단일 기준은 `ROADMAP.md`다.

## 2. 작업 목적

2020 Kia Stinger 3.3 GT RWD 국내형 Gen5 Standard AVN의 Root Shell·네이티브 앱·HUD 연구와 관련해, Veloster N Dashboard, i30 PD Dashboard, 해외 Gen5/Gen5W 공개 자료가 **국내 Stinger에 무엇을 입증하고 무엇을 입증하지 못하는지**를 구분한다.

## 3. 수행한 작업

공개 GitHub 원문, 문서, 이슈/PR, 저장소 트리와 로컬 기준 문서를 읽었다. 실차·RAW 이미지·공식 서버·다운로드 파일·펌웨어 바이너리에 접근하지 않았다.

## 4. 변경 파일

`docs/STG01_PUBLIC_EVIDENCE_REPORT.md`만 추가했다.

## 5. 실행한 명령

공개 웹/API 조회와 로컬 읽기·검색만 사용했다. 디스크 이미지 생성, `sudo`, 전역 패키지 설치, 서비스/방화벽 변경, 네트워크 다운로드 실행은 하지 않았다.

## 6. 테스트 결과

코드 테스트는 수행하지 않았다. 문서 검증은 원문 대조와 트리/이슈/PR 상태 확인으로 제한한다.

## 7. 확인된 사실

- 국내 baseline은 `CKCS.S5ALC.KR`, `CK_20MY.KOR.SOP.061.250114.STD_H`, Navi `STD5L.KOR.KIA.251021.0fed0ad`이며 SoC·OS·부트·내장 파티션·Recovery는 `UNKNOWN`이다(`docs/BASELINE.md`, `VERIFIED_DOCUMENT`).
- Veloster N 프로젝트의 실차 대상은 `jsn_kr`, API 17, `eng.vmadmin.20250902.081552`, 차량 표시 `JSN.KOR.SOP.V141.250902.STD_H`다(`docs/STATUS.md`, `VERIFIED_DOCUMENT`).
- Veloster N 분석 펌웨어는 `JSN.KOR.SOP.V141.260114.STD_H`다. N Mode APK/ODEX는 실차와 일치했지만 비교한 framework 30개 파일은 달랐다(`docs/RESEARCH_ko.md`, `VERIFIED_DOCUMENT`).
- Veloster N의 USB 디버깅 앱 경로는 `MiscManager.setSystem(5/6)`이다(`UsbDebugControl.java`, `VERIFIED_SOURCE`). 설정 ON은 물리 ADB 연결 성공과 별개다(`docs/ADB.md`, `VERIFIED_DOCUMENT`).
- `amossu`는 `/system/bin/amossu`이며 앱은 `ProcessBuilder`로 이를 호출해 글꼴 관련 `/system` 작업을 수행한다(`FontManager.java`, `VERIFIED_SOURCE`). 문서는 이를 factory setuid root helper로 설명하고, 차주가 2026-11-25에 root를 확인했다고 기록한다(`RESEARCHER_REPORTED`; 앱 화면에서 적용·재부팅 후 표시는 실차 미확인).
- PR #23은 `amossu` 호출이 글꼴 변경 한 곳뿐임을 보안 정책 시험으로 고정하려는 **열린 PR**이다. 브랜치 `security-evidence`의 HEAD는 `b322ddee...`, base는 `908a5546...`, 병합되지 않았다(`VERIFIED_SOURCE`). 따라서 PR 본문의 재현빌드·attestation 주장은 아직 main 배포의 확정 증거로 취급하지 않는다.
- i30 PD Dashboard는 Veloster N 소스의 포크/포팅이며 대상은 D-Audio Plus `pd_kr`, `eng.vmadmin.20260114.084130` 등이다(`README.md`, `VERIFIED_DOCUMENT`).
- i30 PD는 `com.hkmc.software.ium` feature가 없어 `setSystem` 대신 Engineering Mode Factory Test `65 01`/`65 00`을 `MicomFactoryService` 경유로 사용한다(`UsbDebugControl.java`, `VERIFIED_SOURCE`).
- i30 PD의 `FontManager.java`는 Veloster N 코드를 계승하되 `refusal()`로 PD/알려진 `amossu`/`system_fonts.xml`만 허용하며, PD 실차에서 아직 시도하지 않았다고 명시한다(`VERIFIED_SOURCE`).
- `gen5fw` issue #37은 열려 있고 댓글 0건이며, 동일 차주가 작성한 질문에는 정확한 성공 버전·중동 펌웨어 이유·국내 자료 공개 근거가 아직 없다(`VERIFIED_SOURCE`).
- GitHub 검색 `Gen5 QEMU`, `tcc893x qemu`, `hyundai head unit qemu`는 모두 `total_count: 0`이다(`VERIFIED_SOURCE`). Veloster N/i30 PD 트리에도 qemu/kernel 경로가 확인되지 않았다.
- Veloster N `HudCluster.java`는 `android.graphics.Canvas`로 전투기 HUD를 그리는 가상 클러스터 화면이다. 물리 HUD 하드웨어 제어 API는 없다(`VERIFIED_SOURCE`).
- `Chunwol/gen5w-kr`은 한국 내수 Gen5W용이며 `V039.001.260902`, NEMESIS 1.16.7 이상, 실차 검증 중, 설치 주의를 명시한다(`README.md`, `VERIFIED_DOCUMENT`). Gen5 Standard 근거로 사용할 수 없다.

## 8. 추론 및 가설

- `amossu`는 **권한 획득 익스플로잇 그 자체라기보다 기존 setuid root helper**로 해석하는 것이 타당하다(`INFERRED`). 앱은 Helper를 호출할 뿐 root를 새로 얻는 코드를 포함하지 않는다.
- Veloster N/i30 PD의 성공은 **동일 dashboard 아키텍처가 특정 OEM API와 서명 정책 하에서 이식 가능함**을 보여 준다(`INFERRED`). 그러나 대상 platform, 빌드, feature flag, 서명 신뢰 정책이 달라 Stinger Gen5 Standard에 자동 이전되지 않는다.
- Gen5W HUD 길안내와 Veloster N 가상 HUD는 이름이 같아도 계층이 다르다(`INFERRED`). 전자는 Gen5W 순정 경로, 후자는 앱 내부 Canvas 렌더링이다.
- QEMU 관련 공개 근거가 없으므로 “Gen5 QEMU kernel 확보”는 가설도 아닌 `UNKNOWN`으로 둔다.

## 9. 미검증 사항

- 국내 Stinger의 `amossu` 존재 여부, 소유자/mode, 실제 setuid 동작, mount/Policy 제약.
- 국내 Stinger 실차 ADB 연결, Engineering Mode 진입, root 획득, 재부팅 후 유지, 백업·복구.
- Veloster N 차주 보고의 재현 가능한 명령 로그와 `amossu root` 성공 화면/출력 원문.
- PR #23 병합 여부와 v1.16.0+ release attestation의 실제 검증 결과.
- i30 PD에서 `amossu` 글꼴 변경 실제 동작.
- `gen5fw` issue #37 답변, 중동 펌웨어 정확한 버전·해시·필수 조건.
- 국내 Stinger 물리 HUD 제어 경로.

## 10. 위험 및 제약

Veloster N의 공개 성공 사례는 강력한 비교 자료지만 region/build/platform가 다르다. `amossu`를 root 획득 수단으로 오해하거나, ADB ON 설정을 연결 성공으로 착각하거나, Gen5W 성공을 Gen5 Standard에 대입하면 안전 판단이 왜곡된다. 국내 실차 적용은 검증된 백업·복구와 별도 승인 전 `NO_GO`다.

## 11. 완료 조건 충족 여부

공개 근거 수집·분류·차이 정리라는 본 문서의 기술적 목적은 충족했다. 그러나 Root/ADB/HUD 달성 조건은 충족하지 않았고, 최종 연구 목표 달성과 사용자 승인은 보류한다. `M1` 미달성, `M2` NO_GO, `M3` 미착수 상태는 변하지 않는다. 아래 22~33절은 사용자 지시로 같은 STG01 범위에서 추가한 보완 조사다.

## 12. 다음 작업 제안

가장 작은 즉시 과제는 `gen5fw` issue #37 답변이 도착했을 때 원문·작성자·날짜·URL만 기록하고 기존 baseline과 비교하는 것이다. 실차/다운로드/설치 작업은 제안하지 않는다.

## 13. 증거 등급 요약표

| 주장 | 등급 | Stinger 적용 |
|---|---|---|
| Veloster N build/JSN API17 | `VERIFIED_DOCUMENT` | 비교용 |
| 분석본 260114 ≠ 실차 250902 framework | `VERIFIED_DOCUMENT` | 직접 적용 불가 |
| `MiscManager.setSystem(5/6)` | `VERIFIED_SOURCE` | jsn_kr 한정 |
| `amossu` helper 호출 | `VERIFIED_SOURCE` | jsn_kr 한정 |
| 차주가 `amossu root` 확인 | `RESEARCHER_REPORTED` | 재현 로그 필요 |
| i30 PD Factory Test USB 경로 | `VERIFIED_SOURCE` | pd_kr 한정 |
| PR #23 보안/재현 근거 | `VERIFIED_SOURCE` | 열린 PR |
| Gen5W HUD/CarPlay | `VERIFIED_DOCUMENT` | Gen5W 한정 |
| Gen5 QEMU kernel | `UNKNOWN` | 사용 불가 |
| Stinger 물리 HUD 제어 | `UNKNOWN` | 사용 불가 |

## 14. RQ01 — Veloster N은 어떤 차 where/what?

국내 Veloster N JSN, `jsn_kr`, API 17, `eng.vmadmin.20250902.081552`, 차량 표시 `JSN.KOR.SOP.V141.250902.STD_H`. `VERIFIED_DOCUMENT`.

## 15. RQ02 — Veloster N에서 root가 확인됐나?

`setuid root` `amossu` 존재와 차주 확인은 `RESEARCHER_REPORTED`; 앱 코드의 `amossu` 호출은 `VERIFIED_SOURCE`. 재현 가능한 성공 로그와 부팅 후 지속성은 `UNVERIFIED`. 국내 Stinger root는 `UNVERIFIED/BLOCKED`.

## 16. RQ03 — `amossu`는 root exploit인가?

아니다. 공개 코드는 `FontManager.root(String...)`가 `/system/bin/amossu`를 `ProcessBuilder`로 실행할 뿐이다. PR #23은 외부 프로세스 실행이 글꼴 변경 한 곳뿐이라고 명시한다. `amossu`가 사전 존재하는 setuid helper라는 해석은 `INFERRED`, 국내 존재는 `UNKNOWN`.

## 17. RQ04 — ADB 근거는 어디까지인가?

Veloster N 문서는 ADB 성공, USB 열거, `adb devices`, `getprop` 확인을 기록한다. 앱의 `setSystem(5/6)`는 OEM 요청일 뿐이며 설정 ON ≠ 물리 연결. Stinger 실차 ADB는 `NO_GO`.

## 18. RQ05 — i30 PD는 무엇을 보여 주나?

Dashboard 아키텍처가 Veloster N → D-Audio Plus로 이식 가능함을 보여 준다. 동시에 `ium` feature 유무, `MicomFactoryService`, 서명 정책, 신호 해석이 플랫폼별로 달라짐을 보여 준다. Stinger Gen5 Standard 동일성은 입증하지 않는다.

## 19. RQ06 — Gen5W/NEMESIS를 Stinger에 쓸 수 있나?

아니다. Gen5W는 별도 플랫폼/펌웨어이며 `gen5w-kr`은 실차 검증 중이다. NEMESIS/Gen5W 근거는 교차 비교용 참고일 뿐 domestic Gen5 Standard 근거가 아니다.

## 20. RQ07~RQ10 — 요약 판정

| 질문 | 판정 |
|---|---|
| RQ07 QEMU kernel 확보? | `UNKNOWN`; 공개 저장소 검색 0건 |
| RQ08 Stinger native `Hello, Stinger!` 가능? | `UNVERIFIED`; platform key/signing, install 경로, ADB/root 선행 미확인 |
| RQ09 Stinger 물리 HUD 연동 가능? | `UNKNOWN`; Veloster N HUD는 가상 Canvas, Gen5W HUD는 별도 플랫폼 |
| RQ10 실차 적용 권고? | `NO_GO`; 새 증거도 자동 해제하지 않음 |

## 21. Codex 인계 지시

- 이 문서는 연구 근거 정리이며 실행 허가가 아니다.
- 새 작업 ID를 만들지 말고, 신규 증거가 오면 원문·작성자·날짜·URL·SHA/버전을 먼저 기록하라.
- `amossu`를 root exploit로 서술하지 말고, factory helper 호출과 차주 보고를 구분하라.
- ADB ON을 연결 성공으로 서술하지 말라.
- i30 PD/Gen5W 성공을 Stinger Gen5 Standard 성공으로 일반화하지 말라.
- QEMU/HUD/Stinger root는 각각 `UNKNOWN`/`UNVERIFIED`로 유지하라.
- 실차 연결, SD 쓰기, 다운로드, 펌웨어 수정·설치, MICOM/CAN, 외부 문의는 별도 승인까지 금지한다.

## 22. 보완 조사 범위와 출처 고정

사용자 지시에 따라 새 작업 ID 없이 기존 STG01 보완 범위에서 아래 항목만 추가했다: 펌웨어 확보 경로 차이, `amossu` 증거 단계 분리, Engineering Mode/ADB 구조, 일반 APK 실행 선행 조건, 백업·복구 근거, 완료 조건 6개에 대한 직접 답. 실차·제조사 서버·다운로드·코드 실행·외부 게시는 하지 않았다.

이번 조회에서 고정한 공개 출처는 다음과 같다.

| 출처 | 고정값 | 상태·한계 |
|---|---|---|
| `reikop/veloster-n-dashboard` `main` HEAD | commit `908a5546859a537683f97d637e2c216b251a576b`, tree `99784461be96c277484dbde661cb75559468d5d7`, 2026-11-28T01:30:29Z, "Release 1.15.0: USB update" | 조회 시점의 `main`; 이후 변경 가능. |
| `docs/RESEARCH_ko.md` | blob `22531bd4e1804368d792423a0c4c25d78fe3a8dc`, 12,248 bytes | Veloster N 연구자가 작성한 문서. |
| `docs/STATUS.md` | blob `4ceef94bdb79fd1286295853266d444a798d4e38`, 7,169 bytes | 확인 범위·미검증 항목을 명시. |
| `shared/src/com/veloster/vehicle/UsbDebugControl.java` | blob `e363ef84ad71e9739ca9e6b64994b28220195312`, 1,420 bytes | Veloster N의 OEM API 호출. |
| `shared/src/com/veloster/vehicle/FontManager.java` | blob `2593506b46eb5828e5b619dd3044018882d71840`, 18,092 bytes | `amossu` 호출 코드. |
| PR #23 | `https://github.com/reikop/veloster-n-dashboard/pull/23`; state `open`, `merged=false`, `draft=false`, head `b322ddee47681b043a2acd9002423067543bef4c`, base `908a5546...`, 1 commit, 12 files, +550/-8, mergeable_state `clean` | 열린 PR. 병합·배포·attestation 확정 아님. |
| `sung9155/i30-pd-dashboard` `main` HEAD | commit `ea824ebe3a7516f6b69b99fd90372e8650c70262`, tree `7a0026392280d972751044bd7b8ab1a16c8bb804`, 2026-11-27T12:21:41Z | 조회 시점의 `main`; 이후 변경 가능. |
| i30 PD `README.md` | blob `c97e9a613b553e500d39445521170e6a8340ffe4`, 11,007 bytes | Veloster N 소스의 포크 명시. |
| i30 PD `INSTALL.md` | blob `81fbc6ba52901da9b551df1101db5998611c56bd`, 22,410 bytes | 대상 빌드·설치·제거·복귀 조건. |
| i30 PD `UsbDebugControl.java` | blob `f9c603d4dc964ba9e6daa012b8c79360ceefd188`, 2,964 bytes | PD의 Factory Test 분기. |
| i30 PD `FontManager.java` | blob `a82b015dd00fa2a5b04aacbdf0b9a9d75c2b6a89`, 19,594 bytes | `refusal()` 계승 코드. |
| `rgerganov/gen5fw` issue #37 | `https://github.com/rgerganov/gen5fw/issues/37`; author `qlazzarus`, state `open`, comments 0, 2026-11-28T02:12:15Z | 답변 없음. 새 문의·댓글 없음. |
| 고정 `gen5fw` README | commit `8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27` | 캐나다 원차/중동 펌웨어 성공 보고와 Recovery·`amossu` 설명. |
| xakcop 후속 글 | `https://xakcop.com/post/hyundai-hack-2/`, 2023-01-17 11:55 | 저자 보고; 독립 재현 로그 아님. |

## 23. `amossu` 증거 단계 분리

| 단계 | Veloster N/i30 PD 공개 근거 | 판정 |
|---|---|---|
| 앱 소스에서 `/system/bin/amossu` 호출 | `FontManager.java`: `public static final String AMOSSU="/system/bin/amossu"`; `root(String... args)`가 `cmd[0]=AMOSSU` 후 `new ProcessBuilder(cmd).redirectErrorStream(true).start()` | `VERIFIED_SOURCE`. |
| 바이너리 존재 | `FONTS.md`는 `순정 루트 도구 /system/bin/amossu(차주 확인 2026-11-25)`라고 기록 | `RESEARCHER_REPORTED`; 파일 본체·SHA는 공개 저장소에 없음. |
| 파일 소유자·권한·setuid 비트 | `gen5fw` 고정 README와 xakcop 글은 `-rwsr-sr-x 1 root root 37216` 및 `setgid(0); setuid(0); execv("/system/bin/sh",__argv)`를 보고 | `RESEARCHER_REPORTED`; Veloster N 실차 파일의 독립 metadata/log는 없음. |
| root 명령 실행 성공 | Veloster N 문서는 "차주가 2026-11-25 기준 `amossu` root 확인", "이 화면에서 적용·재부팅 후 표시는 실차 미확인"이라고 명시 | `RESEARCHER_REPORTED`; 일반 root shell 세션 로그는 없음. |
| 실행 주체별 제한 | i30 PD `FontManager.java`는 `refusal()`로 PD·자기가 아는 `amossu`/`system_fonts.xml`만 허용하고 "not yet tried on a PD car"라고 명시 | `VERIFIED_SOURCE` + `UNVERIFIED` 실차. |
| 재부팅 이후 동작 | Veloster N 글꼴 적용은 재부팅 후 표시를 요구하나 차주 확인 범위는 미확인 | `UNVERIFIED`. |
| 국내 Stinger | 동일 파일·권한·정책·동작 증거 없음 | `UNKNOWN`; root 획득 수단으로 사용 불가. |

따라서 "앱이 amossu를 호출한다"는 사실과 "Stinger에서 root shell을 얻는다"는 주장은 증거 수준이 완전히 다르다. PR #23의 정책 시험은 외부 프로세스 실행이 글꼴 변경 한 곳뿐임을 **열린 PR에서** 검사한다. 이는 공개 앱의 최소 권한 설계 근거일 뿐 setuid helper의 실제 동작·국내 존재·Stinger 적용을 증명하지 않는다.

## 24. 시스템 펌웨어 확보 경로 차이

Veloster N 연구자는 `docs/RESEARCH_ko.md`에서 다음 경로와 값을 공개했다.

- 비공식 오픈소스 다운로더 `nudl`, GPL-3.0-only, 당시 보관 소스 commit `f278391851f52b7b79687317de7940b3e739c000`. 현재 배포 버전 동일성은 부정하지 않음.
- KR/Hyundai, 모델 `JSNAS.S5AMC.KR`, 표시 이름 "벨로스터 N [표준형 5세대 블루링크]", mcode `386`, 패키지 `Veloster_N_BlueLink`, 버전 `JSN.KOR.SOP.V141.260114.STD_H`, SD 카탈로그.
- 2026-10-13 보관 공개 목록에는 `260114`가 있었고 실차 이전 `250902`는 없었다. 현재 서버에서 동일 파일을 받을 수 있다는 보장은 없음.
- 원본 다운로드 폴더를 보존하고 복사본에서 분석. `.ver`의 모델·버전·크기·CRC와 별도 SHA-256 기록. `nudl verify`는 수정 OTA 서명 검증이나 실차 설치 호환성 검증과 다름.
- ZIP 해시: `DAUDIOPLUS/.../update_package.zip` 246,782,903 bytes, SHA-256 `0d0990ff2d553bcba5b9f93e2a8ca2a43b4c1c2b500def45ad94779e47245a77`; `STDGEN5/.../update_package.zip` 285,039,846 bytes, SHA-256 `f120aa8f67785ae90c8dd41e289484a999bed57729d5a851b71846942fdf27cf`.
- ZipCrypto, `bkcrack` 1.8.1, `update.zip`/`otacerts.zip`, 알려진 인증서 구조와 업데이터의 속성 기반 비밀번호 계산 교차 검증. 복호화 능력은 OTA 서명 권한이 아님.
- 내부 `system.ext4`, `boot.img`, `recovery.img`, sparse 이미지 식별 및 raw 변환 후 `debugfs` 읽기 전용으로 `build.prop`, `/app`, `/framework` 추출. Android 4.2.2/API 17, `tcc893x`; 동 패키지 Qualcomm MDM9607은 모뎀용으로 정정.
- N Mode APK/ODEX는 실차와 일치했지만 비교한 framework 30개는 달랐음. 전체 시스템 동일성 주장 불가.
- 공개 폴더에는 OEM 자동 복호화·추출 전체 도구, 복구한 아카이브 자료, 제조사 이미지가 포함되지 않음. 전체 다운로드의 동일 CLI 실행 로그가 보존됐다고 주장하지 않음.

Stinger Native의 대응은 다음과 같다. 국내 baseline `CKCS.S5ALC.KR`, `CK_20MY.KOR.SOP.061.250114.STD_H`, Navi `STD5L.KOR.KIA.251021.0fed0ad`에 대해 SD RAW, `.ver`, 357개 선언 경로·크기, 5개 CRC32 표본, 458개 파일 인벤토리만 확인했다. `upgrade.lgk`, ENC/SIGN 처리, `system.ext4`/`boot.img`/`recovery.img`, Engineering APK/ODEX/framework, 빌드 식별 정보는 미확보다. NUDL 오프라인 연구는 `CLOSED_WITH_LIMITATIONS`, 실시간 조회는 `WAITING_FOR_AUTHORIZATION`이다.

**차이의 직접 이유**는 공개 자료상 "Veloster N 연구자가 특정 버전의 KR 패키지를 식별·보존하고 그 복사본을 분석했기 때문"이다. 왜 그 연구자에게는 해당 패키지가 공개 목록에 남아 있었고 Stinger의 동일 빌드 시스템 자료는 남아 있지 않았는지는 `UNKNOWN`이다. 서버 배포 정책, 삭제 시점, 계정/권한, 패키지 구성 차이를 구분할 증거가 없다. 공개 자료에서 확인한 것은 **경로와 결과의 차이**이지, 차량별 정책의 원인이 아니다.

국내 Stinger 연구에서 빠진 분석 계층은 다음과 같다: (1) 동일 빌드에서 추출된 system/framework/build.prop 및 권한 metadata, (2) LGK 처리기·업데이터 본체, (3) ENC/SIGN 코드와 신뢰 체인, (4) Engineering APK/ODEX와 ADB feature/정책, (5) recovery/boot 이미지와 내장 저장소 백업 범위. 기존 자료를 반복 스캔하는 것으로 이 계층을 대체할 수 없다.

## 25. Engineering Mode·ADB 구조 비교

| 항목 | Veloster N (`jsn_kr`, API 17) | i30 PD (`pd_kr`) | Stinger Gen5 Standard |
|---|---|---|---|
| 물리 경로 | 설정 → SW 정보/업데이트 화면의 숨은 5회+1회, 분석 대상 빌드에서 장치 연도에 따라 선택되는 인증 후보 | 설치 문서도 초기 진입은 Engineering Mode/Factory Test 세 줄을 요구; 앱 설치 후에는 '내 앱' USB 디버깅 ON 가능 | 동일 메뉴·좌표·인증 구현·feature 존재 증거 없음; `UNKNOWN` |
| USB 요청 | `com.hkmc.misc.MiscManager.setSystem(enabled?5:6)`, `com.hkmc.software.ium` feature에 따라 `sys.usb.config`/`persist.sys.dipo.state` 읽기 | `com.hkmc.software.ium` 없으면 `intent.action.FACTORY_TEST` + `intent.extra.FACTORY_TEST`로 `0A 01`, `65 01/00`, `0A 02` 전송; 주석상 시스템 `MicomFactoryService`가 micom에 전달하여 포트 즉시 전환, 재시작 시 CarPlay 복귀 | 동일 API/feature/broadcast/service 존재 여부 `UNKNOWN` |
| 공통점 | 같은 패키지 `com.veloster.*` 소스 계승, Android 낮은 API/OEM `automotive` 라이브러리 의존, ADB 요청과 물리 연결 분리 | 동일 | 소스 수준 공통을 Stinger에 직접 대입할 근거 없음 |
| 차이 | 설정 ON은 요청 상태이며 USB 트리·`adb devices`·속성 확인 별도 | `setSystem`만으로는 다음 부팅까지 저장될 수 있어 Factory Test를 사용 | 적용 불가/가능 판정 불가 |
| Framework/서비스 | Veloster N 실차 build `eng.vmadmin.20250902.081552`, 분석본 `260114`, framework 30개 상이 | PD 확인 build 다수; 다른 빌드는 데이터 배치 경고 | 국내 framework·service 미확보 |

Veloster N 문서는 `adb devices -l`, USB 열거, `getprop`으로 `jsn_kr`/`17`/`eng.vmadmin.20250902.081552`를 확인한 성공 사례를 보고한다. 동시에 "설정 ON만으로 케이블 연결 성공을 뜻하지 않음", 케이블 조합마다 USB 역할이 다를 수 있음, 숨은 ADB 항목과 Wi-Fi broadcast가 최초 진입 방법이 아님을 명시한다. 따라서 **OEM API 설정 경로의 존재**와 **물리 ADB 연결 성공**은 별개 증거다. 국내 Stinger에서는 두 증거 모두 없으며, 실차 연결은 `NO_GO`다.

## 26. 일반 APK 실행 선행 조건

Veloster N `BUILD.md`에 따르면 공개 빌더는 Java 7 언어 수준, JDK 17, Python 3.9+, API 16/17 `android.jar`, AAPT2, D8/R8을 사용하고 **서명 전 APK**까지만 만든다. 실제 차량 설치에는 기기가 허용하는 서명과 Android 4.2 호환 V1/JAR 서명이 필요하며, 임의 로컬 키로 충분하지 않다. OEM `automotive` 라이브러리는 컴파일 선언에만 쓰이고 APK에 포함되지 않으며, 실제 실행에는 차량의 라이브러리가 필요하다. `INSTALL_FAILED_MISSING_SHARED_LIBRARY`가 그 실패 사례로 문서화돼 있다.

일반 앱 설치와 root는 별개다. Veloster N/i30 PD의 대시보드 설치는 `adb install`, 서명 확인, 대상 product/build 확인, 첫 실행과 바로가기 설정의 단계를 요구한다. 반면 글꼴 변경과 같은 `/system` 수정은 `amossu` root helper에 의존한다. HUD 가상 Canvas 렌더링은 root를 요구하지 않을 수 있으나, 차량 데이터 수신을 위한 OEM API/Binder/LocalSocket과 서명된 설치가 필요하다.

"Hello, Stinger!" 최소 앱을 가정하면 필요한 조건은 다음과 같다: (1) 대상 ABI/API와 호환되는 toolchain, (2) 설치 경로 또는 ADB 연결, (3) 차량이 신뢰하는 서명 키/V1 서명, (4) 필요한 경우 platform/OEM 공유 라이브러리 존재, (5) 실행 진입점(런처/메뉴/바로가기), (6) 재부팅·복원 정책. Root 자체는 단순 화면 표시 앱의 필수 조건이 아니다. 국내 Stinger에서는 (1)~(6)의 버전별 값이 대부분 `UNKNOWN`이므로 M1~M3의 전제로 사용할 수 없다. 실제 앱 개발·빌드는 이번 범위 밖이다.

## 27. 백업·복구 증거

Veloster N `INSTALL.md`은 실행마다 `private-backups/` 아래 새 폴더를 만들고 기존 백업을 덮어쓰지 않는다고 설명한다. 설치 도구는 기존 앱 APK를 백업하고 업로드·설치 후 readback 해시를 비교한다. 그러나 "APK 백업은 앱 설정·사용자 데이터 백업이 아니다", 두 앱은 `allowBackup=false`이며 게이지·그래프·앱 목록 설정까지 ADB로 복구한다고 보장하지 않는다. 앱 제거 시 저장한 설정이 지워질 수 있고, 낮은 버전으로의 자동 다운그레이드는 제공되지 않는다. 메뉴 수정은 별도 원본 APK/ODEX와 복구 절차가 필요하다. 글꼴 변경은 `/data/local/tmp/vn-fonts/original-system_fonts.xml`, `previous-system_fonts.xml`, `restore.sh`, 재부팅을 언급하지만 "이 화면에서의 적용·재부팅 후 표시는 실차 미확인"이다.

i30 PD `INSTALL.md`는 두 앱과 설정·바로가기 버튼·알림을 지우면 설치 전 상태라고 설명한다. 이 앱은 순정 시스템 파일을 바꾸지 않으므로 두 앱만 지우면 설치 전 상태이며, USB 디버깅은 시동을 다시 걸면 꺼진다고 적혀 있다. 반면 선택적 SystemUI 1초 기능은 순정 시스템 화면을 수정하므로 내비 업데이트 전에 반드시 원래대로 되돌리라고 경고한다. 재시동 복원은 "아직 확인 중"이다. 즉 **복구 스크립트·제거 경로의 존재**와 **부팅 불능/내장 저장소 손상에서 실제 복구 성공**은 다르다.

국내 Stinger는 SD RAW 두 사본과 추출본이 있으나 SD 이미지는 내장 저장소 백업이 아니다. 실제 설정 백업, system/userdata/recovery/bootloader 이미지, 공식 부팅 불능 복구 성공, 동일 하드웨어에서 복원 검증은 모두 미확보다. 신규 증거는 국내 적용 가능한 실제 복구 성공을 입증하지 못한다.

## 28. 완료 조건 6개에 대한 직접 답

1. **Veloster N과 Stinger의 시스템 펌웨어 확보 결과가 달랐던 이유?** 직접 확인된 이유는 Veloster N 연구자가 공개 목록에서 `JSNAS.S5AMC.KR` / `JSN.KOR.SOP.V141.260114.STD_H`를 식별해 `nudl`로 보존·분석한 반면, Stinger Native는 `CKCS.S5ALC.KR`의 동일 빌드 system/LGK/APK/recovery 자료를 확보하지 못했기 때문이다. 왜 공개 자료가 그렇게 남았는지는 `UNKNOWN`. Veloster N도 전체 다운로드 CLI 로그·복구 아카이브·제조사 이미지를 공개하지 않았다.
2. **국내 Stinger 연구에서 누락된 자료·분석 계층?** 동일 빌드 `build.prop`/framework/권한 metadata, LGK 처리기·updater, ENC/SIGN 대응 코드, Engineering APK/ODEX 및 ADB feature 정책, `system.ext4`/`boot.img`/`recovery.img`, 내장 저장소 백업·복구 범위. 기존 SD 인벤토리와 CRC는 대체물이 아니다.
3. **국내 Gen5 공통 구현을 입증하는 증거?** 부분적이다. 두 포크가 `com.veloster.*` 소스, OEM 호출 reflection, API 17/DEX 035, V1 서명 요구를 공유하는 것은 `VERIFIED_SOURCE`다. 그러나 `com.hkmc.software.ium` 유무, `MiscManager.setSystem`과 Factory Test/MicomFactoryService 분기, 서명 신뢰, 신호 해석이 달라 Stinger 동일성을 입증하지 않는다. 공통 구현의 **존재**와 Stinger 적용 가능성은 별개다.
4. **Root 없이 일반 APK를 실행하기 위한 선행 조건?** 호환 SDK/ABI/DEX, 서명된 APK, 설치 경로(ADB 또는 OEM), OEM 공유 라이브러리, 실행 진입점, 재부팅·복원 정책. Veloster N은 AOSP 테스트 키/V1 서명 사례를 보고하지만 Stinger 수용 여부는 `UNKNOWN`. Root는 단순 APK 실행의 필수 조건이 아니다.
5. **실제 복구 가능성을 입증하는 신규 증거?** 없다. Veloster N/i30 PD의 앱 백업·제거·글꼴 복원 지침은 연구자 문서이고, 일부는 미확인·설정 소실·시스템 수정 복귀 경고를 포함한다. 국내 Stinger 부팅 불능 복구 성공 증거는 없으므로 `UNVERIFIED`.
6. **현재 자료만으로 가능한 가장 작은 후속 연구?** 기존 문서·공개 원문의 출처/버전/코드 경로 대조를 문서로 고정하는 것이다. 구체적으로는 (a) PR #23 상태와 `FontManager.root()` 호출부 재검토, (b) Veloster N vs i30 PD `UsbDebugControl.java`의 feature 분기 비교, (c) Veloster N `RESEARCH_ko.md`의 펌웨어 확보·분석 계층과 국내 `STG01_NUDL_*`의 미확보 계층 비교, (d) `gen5fw` issue #37 답변 도착 시 원문·작성자·날짜·URL·버전만 기록. 모두 읽기 전용·무다운로드·무실차다.

## 29. 기존 결론 변경 여부

없음. 국내 Stinger Root 적용성은 `UNVERIFIED/BLOCKED`, 실차 ADB/Root는 `NO_GO`, Gen5 QEMU는 `UNKNOWN`, Gen5W/NEMESIS는 별도 플랫폼, HUD는 가상/물리 구분 유지, i30 PD 직접 전용 불가, NUDL은 `CLOSED_WITH_LIMITATIONS`, Milestone 1 미달성이다. Veloster N의 공개 성공 사례는 비교 가치를 높였지만 안전 조건 완화나 실차 승인 근거가 되지 않는다.

## 30. 미해결 질문과 최소 자료

| 미해결 질문 | 필요한 최소 자료 | 상태 |
|---|---|---|
| Veloster N의 KR `260114`가 왜 남아 있었나 | 공개 목록 스냅샷 날짜·배포 정책·삭제 이력 | `UNKNOWN` |
| Veloster N이 확보한 `system.ext4`의 실제 출처·원본 해시 | 원본 보존 기록, ZIP/SHA, 분석 사본 해시 | 문서에 일부 해시 있음, 원본 공개 없음 |
| Stinger `amossu` 존재·권한·정책·동작 | 동일 빌드 파일 metadata와 비민감 로그 | `UNKNOWN` |
| Stinger Engineering/ADB 구성 | 관련 APK/ODEX, feature/permission XML, framework, build.prop | `UNKNOWN` |
| Root 없이 Stinger에서 APK 설치·실행 | 서명 정책, 설치 경로, OEM shared library, ABI/API | `UNKNOWN` |
| 실제 복구 가능성 | 동일 하드웨어 백업·복구 절차와 성공 검증 | `UNVERIFIED` |
| QEMU kernel | 저장소/릴리스/커널 소스의 출처와 버전 | `UNKNOWN` |
| Issue #37 답변 | 원문·작성자·날짜·URL·성공 SW/버전·해시 | `WAITING_FOR_RESPONSE` |

## 31. 위험·제약·공개 정책

실차 연결·ADB·Root·Engineering 진입·설정 변경, 물리 SD 접근·쓰기, 펌웨어 다운로드·생성·수정·재패키징·설치, 해외 펌웨어 이식, MICOM/ECU와 CAN 송신, 외부 연락, NUDL 추가 개발, 무작위 키 탐색, 비용 발생 작업은 모두 금지 상태다. 이번 보완은 공개 저장소 문서·소스와 로컬 기존 보고서의 정적 대조만 수행했다.

공개 문서에는 제조사 독점 바이너리, 암호화 키, 개인정보, VIN, 계정, 로그, 서명 자료를 넣지 않는다. 이 문서에 인용한 해시는 공개 원문의 펌웨어 패키지 식별자이거나 기존 로컬 분석 산출물 식별자이며, 제공·설치·실행 권한을 뜻하지 않는다. `PUBLICATION_REVIEW.md`의 파일별 심사와 별도 최종 게시 승인이 필요하다.

## 32. 권고 판정

| 항목 | 판정 | 이유 |
|---|---|---|
| Veloster N 펌웨어 확보 경로 비교 | `DOCUMENTED` | 공개 문서에 버전·명령·해시·단계가 있음 |
| Veloster N root/ADB 성공 | `RESEARCHER_REPORTED` | 저자·차주 보고, 독립 로그 없음 |
| `amossu` app 호출 | `VERIFIED_SOURCE` | `FontManager.root()`가 helper를 호출 |
| `amossu` setuid/root 동작 | `RESEARCHER_REPORTED` | README/글 보고, 파일 미확보 |
| 국내 Stinger `amossu` | `UNKNOWN` | 직접 증거 없음 |
| i30 PD 공통 아키텍처 | `VERIFIED_SOURCE` | 포크·공통 코드 존재 |
| i30 PD 직접 이식 | `NOT_APPLICABLE_TO_STINGER` | feature/서명/신호 상이 |
| 일반 APK 실행 가능성 | `UNVERIFIED` | 설치·서명·ABI 조건 미확인 |
| 실제 복구 가능성 | `UNVERIFIED` | 성공 사례 없음 |
| QEMU kernel | `UNKNOWN` | 공개 근거 없음 |
| 실차 적용 | `NO_GO` | 복구·승인 부재 |

## 33. 최종 보고 상태

기술적 보완 조사는 완료했으나 연구 목표 달성이나 최종 승인을 뜻하지 않는다. 새 작업 ID를 만들지 않았고, 기존 단계 승인을 변경하지 않았다. 사용자는 이 보완 결과를 검토한 뒤 최종 승인 여부를 결정한다. 후속은 Issue #37 답변이나 동일 국내 빌드 자료 같은 신규 증거가 도착할 때만 인계 문서의 재개 절차에 따라 시작한다.

## 34. Engineering Mode 진입 구현 역추적 보완 — 범위와 출처

사용자 별도 지시로 같은 `STG01` 범위에서 아래를 추가했다. 공개 원문 열람과 기존 보유 자료의 정적 검색만 수행했고, 실차 재시험·ADB·Root·인증 코드 대입·설정 변경·다운로드·물리 SD·외부 연락·코드 실행·commit/push는 하지 않았다. 공개 원문의 일부 API 응답이 rate limit으로 비어 있어, 이번 보완에서 새로 인용하는 커밋 SHA와 issue/PR 상태는 이미 이 문서 22절에 고정된 값과 성공적으로 조회된 HTML/raw 문서에 한정했다. GitHub HTML에 표시된 짧은 SHA(`7584e9a` 등)는 전체 SHA가 확인되지 않았으므로 전체 SHA로 인용하지 않는다.

사용자 제공 실차 관찰은 다음과 같다. `USER_REPORTED`, 관찰일 2026-11-29. 대상은 `CKCS.S5ALC.KR`, `CK_20MY.KOR.SOP.061.250114.STD_H`, MICOM `CK_20MY.KOR.0.4.531.230209.MICOM`, Navi `STD5L.KOR.KIA.251021.0fed0ad`. 공개 설치 문서 `https://github.com/reikop/veloster-n-dashboard/blob/main/INSTALL.md`의 절차를 따라 국내 Stinger Gen5 Standard에서 Engineering Mode 진입을 시도했으나 실패했다. 실패 시점, 인증 화면 표시 여부, 기타 반응 여부는 제공되지 않았다. 한 번의 실패를 Engineering Mode 부재의 증거로 쓰지 않고, 실차 재시도도 승인하지 않는다.

## 35. Veloster N 연구자의 진입 구조 확인 근거

`docs/ADB.md`의 "무엇까지 확인했나" 표는 항목별 근거를 직접 구분한다. "숨은 메뉴·연도별 암호·Factory Test 명령"은 **다운로드본 260114의 코드 경로 분석**이며 모든 실차 버전에서 같은 화면·암호라고 확인한 것이 아니라고 적혀 있다. ADB 연결·앱 설치 성공은 JSN 국내 사양, API 17, `eng.vmadmin.20250902.081552`에서 확인된 별개 항목이다.

`docs/RESEARCH_ko.md`는 같은 사실을 연구 과정으로 설명한다. `nudl`로 `JSNAS.S5AMC.KR` / `JSN.KOR.SOP.V141.260114.STD_H`를 확보하고, ZIP 복호화 후 `system.ext4`, `boot.img`, `recovery.img`, sparse 이미지를 식별한 뒤 `debugfs`로 `build.prop`, `/app`, `/framework`를 읽었다. 이어 "APK만 보지 않고 짝인 ODEX와 같은 버전의 프레임워크를 모아 deodex하고 리소스·smali·서비스 구현을 함께 확인했다"고 기록한다. 연결 추적 항목에는 "엔지니어링 모드 → Factory Test → OEM USB 모드 요청"이 포함된다. 실차 대조에서는 N Mode APK/ODEX가 일치했지만 비교한 framework 30개 파일은 달랐고, 앱 한 쌍의 일치가 전체 시스템 동일성을 뜻하지 않는다고 명시한다.

진입 구현에 대해 `docs/ADB.md`는 다음을 코드상 근거로 제시한다.

- `SystemInfo`의 클릭 처리에서 `InputPasswordExt`를 열고, `getKeyString`이 `Calendar.YEAR`를 참조한다.
- 인증 값은 업데이트 파일 날짜가 아니라 장치 달력 연도에 따라 선택된다. 구체 후보 값은 공개 보고서에서 제외하고, 원본 출처와 분석 대상 빌드 및 개념적 선택 규칙만 유지한다.
- OEM 코드 원문은 배포하지 않는다. 암호 자체의 실차 성공을 별도 기록으로 확인한 것도 아니다.
- 터치 영역은 "코드상 양 끝 컨테이너 아래의 60×60dp 터치 뷰"이며 실차 픽셀 좌표는 미확정이다.
- `com.hkmc.software.engineermode.adb_hide` feature는 이더넷 ADB 탭을 숨기는 조건으로 설명되고, Wi-Fi ADB broadcast는 기기 내부 송신자가 필요하며 PC에서 최초 진입을 만드는 절차가 아니다.

따라서 Veloster N 연구자의 근거는 **순정 APK/ODEX와 framework·resource의 정적 분석을 중심으로 하고, 실차에서는 USB 열거와 속성 확인으로 대상을 제한한 사례**다. 커뮤니티 정보에서 출발했을 가능성은 배제하지 않지만, 공개 문서가 진입 조건의 근거로 제시하는 것은 위 code path 분석이다. README의 문서 목록도 "ADB, engineering mode and USB"를 같은 단계로 안내한다.

## 36. 순정 SW 정보 화면과 Engineering Mode 본체 구분

| 구분 | 확인된 구현·경로 | 근거 등급 | 한계 |
|---|---|---|---|
| 순정 SW 정보/업데이트 화면 |Veloster N `docs/ADB.md`는 설정의 **SW 정보/업데이트** 화면을 최초 진입 위치로 설명. 국내 Stinger 기존 추출 내비 DEX에는 `com.hkmc.system.app.swupdate/.UpdateModeActivity` component 확인 | `VERIFIED_DOCUMENT` + `VERIFIED_SOURCE` | Stinger DEX의 component 문자열은 호출/상태 조회 단서이며 화면 소유 앱 본체나 진입 처리 코드 확보는 아님 |
| SW 정보 화면 내부 시스템 정보 |국내 Stinger 추출 DEX에 `com.android.settings.deviceinfo.SystemInfoActivity`를 여는 intent와 `com.android.settings.SYSTEMINFO` action 확인 | `VERIFIED_SOURCE` | AOSP Settings 클래스명일 뿐 OEM 숨은 터치 구현 증거 아님 |
| Engineering Mode 앱 본체|Tucson V126 공개 저자는 `/app/HKMC_EngineerMode.apk` 2,124,079 bytes와 `.odex` 1,630,136 bytes를 열거하고 deodex 명령을 공개 | `VERIFIED_DOCUMENT` | 해외·구버전 Tucson 사례. 국내 Stinger 파일 아님 |
| Engineering Mode 진입 처리|Tucson V126은 `com.hkmc.system.app.engineering.ime.InputPasswordExt.getKeyString()`에서 연도 마지막 자리와 리소스를 조회. Veloster N도 같은 클래스명·연도 참조를 code path로 설명 | `VERIFIED_DOCUMENT` | Veloster N은 OEM 원문 미배포. Tucson 암호는 당해 차량에서 성공 보고 |
| 일반 Settings 앱|국내 Stinger 보유 자료에서 패키지명 단정 불가. `SecSettings` 같은 별도 패키지명은 이번 검색에서 확인되지 않음 | `UNKNOWN` | 시스템 파티션 미확보 |
| 업데이트 앱 본체|미국·유럽 userdata `packages.xml`에 `com.hkmc.system.app.swupdate` → `/system/app/HKMC_SwUpdate.apk` 등록 확인 | `VERIFIED_DOCUMENT` | 등록 경로일 뿐 APK 본체·코드 미확보. 국내 기록 아님 |
| OEM 연결 객체|국내 Stinger 추출 DEX에 `com.hkmc.device.EngineeringMode`, `NaviDeviceManager.getEngineeringMode()`, `onChangedMyDataButtonState()` 호출 확인 | `VERIFIED_SOURCE` | 내비가 engineering 기능을 참조한다는 단서. 최초 진입 UI나 권한 정책 증거 아님 |

결론적으로 **SW 정보 화면을 만드는 앱과 Engineering Mode 본체는 동일하다고 볼 근거가 없다**. Tucson 공개 사례에서는 `HKMC_SwUpdate.odex`를 별도로 deodex하고 `com.hkmc.system.app.swupdate.ImageFileCopy.getPassword()`를 분석했다. Veloster N 문서도 진입 UI(`SystemInfo`/`InputPasswordExt`)와 USB 요청(`Factory Test` 또는 이미 설치된 앱의 `MiscManager`)을 서로 다른 단계로 취급한다. 국내 Stinger에서는 SWUpdate component 문자열과 EngineeringMode 참조가 보이지만 두 APK/ODEX 본체가 없어 패키지 동일성·별개성을 판정할 수 없다.


## 37. 기존 보유 자료의 관련 구성요소 존재 여부

| 구성요소 | 국내 SD RAW/추출·국내 DEX | 미국 Stinger V140 | 유럽 Tucson V140 | Tucson V126 공개 글 |
|---|---|---|---|---|
| 순정 설정 앱 본체 | `UNKNOWN`; 시스템 파티션 미확보 | `UNKNOWN` | `UNKNOWN` | 언급 없음 |
| SW 정보/업데이트 화면 | `NaviConfig.getUpdateModeState()`의 `com.hkmc.system.app.swupdate/.UpdateModeActivity` component 확인; `SystemInfoActivity` intent 확인 | userdata 등록 `HKMC_SwUpdate.apk` 경로만 | userdata 등록 경로만 | `HKMC_SwUpdate.odex` deodex 및 `ImageFileCopy.getPassword()` 분석 |
| Engineering Mode 앱 | `UNKNOWN`; DEX의 `com.hkmc.device.EngineeringMode` 참조만 | userdata 등록 `HKMC_EngineerMode.apk` 경로만 | userdata 등록 경로만 | APK/ODEX 크기 공개, deodex 성공 |
| ODEX | 국내 추출 DEX는 JADX 소스로 보존; Engineering ODEX 미확보 | 미확보 | 미확보 | `HKMC_EngineerMode.odex`, `HKMC_SwUpdate.odex` |
| Framework JAR/ODEX | 국내 same-build framework 미확보 | 미확보 | 미확보 | `/tmp/car/framework`를 deodex `-d` 인자로 사용 |
| AndroidManifest | 내비 APK의 제한형 AXML 파싱 기록 있음; Engineering manifest 없음 | 업데이트/Engineering APK 본체 없음 | 동일 | 공개 글에 전체 manifest 미게시 |
| UI 리소스 | 국내 `InputPasswordExt` 리소스 미확보 | 미확보 | 미확보 | 저자가 연도별 비밀번호 리소스 이미지로 제시 |
| 제조사 시스템 서비스 |`NaviDeviceManager`가 `EngineeringMode`, `FactoryManager`, `MicomFactoryListener`, `DATCManager` 등을 참조 | userdata 흔적 이상 | userdata 흔적 이상 | OEM Manager/Listener 분석 언급 |
| JNI 라이브러리 | 국내 `libExSLAndroidJNI.enc`, `libExSLNavi.enc` 보유; Engineering 연관 JNI는 `UNKNOWN` | US JNI 정적 흐름 보유 | EU/US 동일 ENC 대응 파일 보유 | 언급 없음 |
| updater/LGK | 국내 `upgrade.lgk` 존재·크기 기록, 내부 처리 미확보 | 외부 `update_package.zip` 이름·암호화 구조만 | 외부 ZIP 이름·암호화 구조만 | `update_package.zip` 복호화 및 내부 분석 |
| build.prop | 국내 동일 빌드 build.prop 미확보 | 이미지 내부 미확보 | 이미지 내부 미확보 | `system.ext4`에서 읽음 |

여기서 "이름만 등장한 미확보 파일"은 `HKMC_EngineerMode.apk/.odex`, `HKMC_SwUpdate.apk/.odex`, `framework/*`, `build.prop`, `init.rc`, `adbd`, `amossu` 등이다. 반대로 "실제 보유 파일"은 국내 SD RAW/`.ver`/인벤토리, 국내 DEX JADX 소스, 미국·유럽 외부 ZIP·sparse·userdata 추출 사본, TUCSON 공개 HTML 사본이다. 등록 경로와 문자열은 파일 확보로 승격하지 않는다.

## 38. 최초 진입과 후속 호출의 분리

| 계층 | Veloster N | i30 PD | 국내 Stinger |
|---|---|---|---|
| A. 순정 SW 정보 화면 | 설정 → SW 정보/업데이트, 숨은 5+1 터치 code path | 설치 문서도 초기 진입 요구; 구체 화면은 PD 문서에 따름 | component/intent 단서만; 숨은 터치 존재 `UNKNOWN` |
| B. 최초 진입 처리 | `SystemInfo` click → `InputPasswordExt`, `Calendar.YEAR` | `UNKNOWN`; 동일 계승 여부 미검증 | OEM 원문 미확보, `UNKNOWN` |
| C. 인증·접근 정책 | 분석 대상 빌드에서 연도 기반 후보를 선택; 구체 값은 공개 범위에서 제외 | 실차 성공 별도 기록 없음 | `UNKNOWN`; 무작위 대입 금지 |
| D. Engineering Activity/Service | `com.hkmc.system.app.engineering...` 계열 클래스명 공개 | `UNKNOWN` | `com.hkmc.device.EngineeringMode` 참조만 |
| E. Factory Test | Diagnosis → Factory Test, `0A 01` → `65 01/00` → `0A 02` | `MicomFactoryService` 경유로 같은 세 줄 사용 | `MicomFactoryService`, feature, broadcast 존재 여부 `UNKNOWN` |
| F. USB 디버깅/ADB | `MiscManager.setSystem(5/6)`, 이후 물리 열거 확인 | `com.hkmc.software.ium`(feature) 분기 | feature/API/정책 미확보 |
| G. Root helper | `amossu` 호출은 글꼴 변경 한 곳; helper 자체 별개 | `refusal()`로 제한, 실차 미시도 | 존재·권한·정책 `UNKNOWN` |

"이미 설치된 앱에서 USB 디버깅을 켤 수 있다"는 후속 호출이다. 이는 초기에 Engineering Mode 진입 가능성을 입증하지 않는다. `docs/ADB.md`도 "처음 앱을 설치하기 전에는 이 버튼을 사용할 수 없다"고 명시한다. 설치된 앱이 OEM API를 호출하는 사실과 순정 상태에서 그 API를 호출할 수 있는 권한·진입 경로는 별개다.

## 39. 플랫폼별 적용성 비교

| 플랫폼 | 설정/SWUpdate | Engineering | USB/ADB | 판정 |
|---|---|---|---|---|
| 국내 Stinger Gen5 Standard | component/intent 단서, 화면 본체 미확보 | `EngineeringMode` 참조, 본체 미확보 | feature/service 미확보 | 모든 구현 확인 `UNKNOWN` |
| 국내 Veloster N Gen5 Standard | 설정 → SW 정보/업데이트 code path | 분석본 260114의 `SystemInfo`/`InputPasswordExt`; 실차 빌드 250902 | Factory Test → `MiscManager`; 물리 연결 별도 확인 | 해당 빌드 한정 `VERIFIED_DOCUMENT`, Stinger 이전 불가 |
| 국내 i30 PD D-Audio Plus | 설치 문서상 비슷한 초기 진입 요구 | 본체 미확보 | `ium` feature 없음 → Factory Test/MicomFactoryService | 포트 구조 비교용 P1, Stinger 적용 불가 |
| 미국 Stinger Gen5 Standard | userdata 등록만 | userdata 등록만 | `adb_enabled` 키 이름 수준 | 등록 흔적만, 호환성 미검증 |
| 유럽 Tucson Gen5 Standard V140 | userdata 등록만 | userdata 등록만 | 외부 ZIP 암호화 | V126 분석본과 버전 상이, 직접 근거 아님 |
| 유럽 Tucson V126 공개 사례 | `HKMC_SwUpdate.odex` 분석 | `HKMC_EngineerMode.apk/.odex` deodex, 연도 암호 성공 | 별도 ADB 성공 보고 없음 | 해외·구버전 참고 |

지역·차량·빌드·feature flag·서명 정책이 서로 달라 해외 Stinger 구현을 국내 Stinger에 그대로 적용하지 않는다. Veloster N도 실차 `250902`와 분석본 `260114`의 framework 30개가 달랐다. 미국·유럽 V140은 등록 흔적과 외부 컨테이너 구조만 확인됐다.

## 40. 실패 원인 가설

| 가설 | 지지 근거 | 반대·한계 | 필요한 최소 자료 | 상태 |
|---|---|---|---|---|
| UI 레이아웃/좌표 차이 | Veloster N 문서도 60×60dp와 실차 픽셀 좌표 미확정, 화면이 다르면 좌표 추측 금지 | 실패 화면/터치 위치 미보고 | 국내 해당 빌드 SW 정보 화면 리소스·view 계층 | `UNKNOWN` |
| 화면 구현 패키지 차이 | 국내 DEX에 `swupdate/.UpdateModeActivity`, `SystemInfoActivity` 단서; Veloster/OEM 원문과 동일하다는 증거 없음 | component 이름만으로 UI 구현 차이 확정 불가 | 양 빌드의 APK/ODEX, manifest, 리소스 | `UNKNOWN` |
| SW 빌드 차이 | 실차 `250114`/Navi `251021` vs Veloster 분석본 `260114`, 실차 `250902`; 분석본과 실차 framework도 상이 | 다른 빌드라고 기능 부재를 뜻하지 않음 | 동일 빌드 build.prop/framework/앱 해시 | `UNKNOWN` |
| feature flag 차이 | i30 PD가 `com.hkmc.software.ium` 유무로 다른 USB 경로 사용 | Engineering 진입 flag와 동일하다는 근거 없음 | `com.hkmc.software.engineermode.*` 및 관련 feature 값 | `UNKNOWN` |
| 접근 정책 차이 | i30 PD `refusal()`, Veloster N 서명 신뢰 사례에서 플랫폼별 정책 차이 관찰 | 실차 인증 화면 여부 미보고 | 인증 클래스, policy XML, signature/trust 정보 | `UNKNOWN` |
| 기능 비활성·제거 | 실패 관찰은 존재함과 양립 | 한 번의 실패는 부재 증거가 아님 | 동일 빌드 앱 본체와 resource | `UNKNOWN` |
| 사용자 조작 불확실성 | 5+1 터치·10초·길게 누르기 아님·연도 선택 등 조건이 많음 | 사용자 보고에 세부 시점 없음 | 별도 승인된 정차 관찰 기록, 현재는 추가 시험 금지 | `UNKNOWN` |

Veloster N 진입 절차가 실패한 **원인을 설명할 수 없다**. 확인된 것은 적용 실패 사례와 플랫폼·빌드·구현 단서의 불일치 가능성뿐이다.

## 41. 최소 필요 시스템 파일 집합

전체 펌웨어 확보를 가정하지 않고, Engineering Mode 구현 확인에 필요한 최소 집합을 역할별로 도출한다. 모든 항목은 동일 `CKCS.S5ALC.KR` / `CK_20MY.KOR.SOP.061.250114.STD_H` / Navi `STD5L.KOR.KIA.251021.0fed0ad` 빌드 일치를 요구한다. 다른 버전은 차이 탐색용이며 현재 빌드 증거가 아니다.

| 우선순위 | 파일명 또는 역할 | 예상 위치 | 필요한 이유 | 의존 | 현재 확보 | 합법적 공개 경로·한계 |
|---|---|---|---|---|---|---|
| P0 | `HKMC_EngineerMode.apk` 및 짝 ODEX | `/system/app/` | 인증 클래스·Activity·권한·feature 직접 확인 | 같은 빌드 framework/resource | `UNKNOWN`; 해외 등록 경로만 | 동일 빌드의 출처 확인된 공개 사본 또는 보유 사본. 공식 OSS에 있다면 버전·해시 확인 후 정적 분석 |
| P0 | `HKMC_SwUpdate.apk` 및 짝 ODEX | `/system/app/` | SW 정보 화면과 진입 처리가 같은 앱인지 확인 | framework/resource | `UNKNOWN`; component 문자열만 | 동일 |
| P0 | `framework` JAR/ODEX와 `InputPasswordExt` 리소스 | `/system/framework/`, 앱 resource | `getKeyString`, touch view, feature 조건 해석 | APK/ODEX 짝 | `UNKNOWN` | OEM 원문 배포 여부 자체가 `UNKNOWN`; 공개 문서 원문 인용만 가능 |
| P0 | `build.prop`, `default.prop`, `packages.xml` | `/`, `/data/system/` | 빌드·SDK·패키지 버전·권한 대조 | 이미지 사본 | 국내 same-build 미확보; 해외 userdata 등록만 | 개인정보 제거·출처 확인된 동일 빌드 사본만 |
| P1 | `amossu` 파일 metadata와 정책 | `/system/bin/` | helper 존재·권한·실행 제한 확인; root 주장 분리 | system image | `UNKNOWN` | 공개 문서/정당한 사본의 비민감 metadata; 실행·권한 탐색 금지 |
| P1 | `adbd`, USB gadget/init configurations | `/system/bin/`, `/init*.rc`, property | ADB 가능성과 포트 역할 확인 | system/build | `UNKNOWN` | 공개 소스 또는 동일 빌드 설정 사본; 실차 연결 금지 |
| P1 | `MicomFactoryService`, `com.hkmc.software.ium`, `engineermode.adb_hide` feature | system/framework/services | USB 경로 분기와 접근 정책 확인 | framework | `UNKNOWN` | 공개 소스/사본; MICOM 변경·CAN 송신 금지 |
| P2 | `upgrade.lgk` 처리기, updater 본체, ENC/SIGN 코드 | 업데이트 경로 | 펌웨어 구현과 서명 신뢰 체인 확인 | 원본 LGK/앱 | 국내 LGK 파일 존재, 처리기 미확보 | 기존 정적 분석 재활용; 암호 추측·재패키징·설치 금지 |
| P2 | `system.ext4`, `boot.img`, `recovery.img` 사본 | 내부 저장소 | 부팅·복구·시스템 전체 확인 | 검증된 백업 | `UNKNOWN` | 공식/출처 확인 사본; SD RAW는 대체물 아님 |

단일 APK로 충분한 경우가 있다. 예를 들어 진입 인증 클래스와 리소스만 확인하는 목적이라면 `HKMC_EngineerMode.apk`와 짝 ODEX, 해당 resource, 최소 framework set이 전체 펌웨어보다 우선한다. 반면 권한 정책·USB 전환·재부팅 지속성을 확인하려면 `build.prop`, `packages.xml`, `adbd`, init/property 자료가 추가로 필요하다. 국내 연구자에게 보낼 기술 질문은 "동일 빌드의 앱/framework/metadata 사본과 출처·해시를 정당하게 제공할 수 있는가"로 한정하며, 실제 연락은 하지 않는다.

## 42. 완료 조건 직접 답과 재개 판정

1. **Veloster N 연구자는 어떤 자료를 분석했는가?** 다운로드본 `JSN.KOR.SOP.V141.260114.STD_H`의 `system.ext4`/`/app`/`/framework`에서 APK/ODEX, framework, resource, smali/service를 함께 분석했다. 진입 구체 근거는 `docs/ADB.md`의 `SystemInfo` click → `InputPasswordExt`, `Calendar.YEAR` code path다. OEM 원문은 비공개, 암호의 실차 성공 별도 기록 없음. `VERIFIED_DOCUMENT` + `RESEARCHER_REPORTED`.

2. **순정 SW 정보 화면과 Engineering Mode는 어떤 APK/서비스에 있는가?** Tucson V126 공개 사례에서는 SWUpdate가 `HKMC_SwUpdate.odex`/`com.hkmc.system.app.swupdate.ImageFileCopy`, Engineering이 `HKMC_EngineerMode.apk/.odex`/`com.hkmc.system.app.engineering...`로 확인됐다. Veloster N은 진입 UI와 USB 요청을 별개 단계로 문서화했다. 국내 Stinger는 양 구현 본체 미확보로 `UNKNOWN`.

3. **미국 Stinger·유럽 Tucson 자료에 관련 구현이 있는가?** 등록 흔적은 있다. 미국·유럽 V140 userdata `packages.xml`에 `HKMC_EngineerMode.apk`, `HKMC_SwUpdate.apk` 경로가 보인다. 그러나 APK/ODEX 본체는 없고 외부 ZIP은 암호화돼 내부 system/Recovery도 미확보다. 구현 존재 확인은 `UNKNOWN`.

4. **국내 Stinger 보유 자료에서 관련 구현을 확인할 수 있는가?** 부분 단서만 확인했다. `com.hkmc.device.EngineeringMode`, `NaviDeviceManager.getEngineeringMode()`, `com.hkmc.system.app.swupdate/.UpdateModeActivity`, `SystemInfoActivity` 호출/intent가 있다. 최초 진입 처리, 인증 정책, Activity/Service 본체는 `UNKNOWN`.

5. **Veloster N 절차 실패 이유를 설명할 수 있는가?** 아니다. UI·패키지·빌드·feature·정책·비활성화·조작 불확실성 가설만 정리되며 단일 원인은 `UNKNOWN`.

6. **전체 국내 시스템 펌웨어 없이 부분 파일만으로 연구 가능한가?** 부분적으로 가능하다. P0 앱/ODEX/framework/resource만으로 진입 클래스와 인증 조건을 확인할 수 있다. 다만 권한·USB·지속성·복구 확인에는 추가 파일이 필요하다. 현재는 그 부분 파일도 미확보다.

7. **추가로 확보해야 할 최소 파일 집합은 무엇인가?** 41절 P0 4항목(`HKMC_EngineerMode.apk`+ODEX, `HKMC_SwUpdate.apk`+ODEX, 해당 framework/resource, same-build `build.prop`/`default.prop`/`packages.xml`)이 최소다. root/ADB 정책까지 보려면 P1을 추가한다.

8. **연구를 재개할 유의미한 근거가 있는가?** 새로운 실행 권한은 없다. 다만 사용자 실패 관찰과 플랫폼별 구현 차이가 확인돼, **동일 빌드의 작은 파일 집합**을 정당한 경로로 확보할 수 있다면 정적 비교를 재개할 기술적 근거는 있다. 현재 그 자료가 없고 사용자 승인도 없으므로 실제 재개는 `WAITING_FOR_NEW_EVIDENCE`다. Issue #37도 답변 대기 상태를 유지한다.

## 43. 기존 결론 변경과 가장 작은 다음 작업

기존 결론은 변경되지 않는다. 국내 Stinger Root 적용성 `UNVERIFIED/BLOCKED`, 실차 ADB/Root `NO_GO`, Engineering Mode 재시험 금지, Gen5 QEMU `UNKNOWN`, Gen5W/NEMESIS 별도 플랫폼, NUDL `CLOSED_WITH_LIMITATIONS`, Milestone 1 미달성, Issue #37 대기 상태를 모두 유지한다. Engineering Mode의 존재 여부도 이번 보완으로 확인되지 않았다.

가장 작은 다음 연구 작업은 동일 빌드의 `HKMC_EngineerMode.apk`/ODEX와 해당 framework resource의 **출처·버전·해시 확인만 문서로 준비**하는 것이다. 실제 획득·다운로드·연락·실차 확인·코드 실행은 포함하지 않는다. 새 근거가 도착하면 원문·작성자·날짜·URL·버전·해시를 먼저 기록하고 기존 baseline과만 비교한다. commit/push와 최종 공개는 사용자 승인 전까지 하지 않는다.

## 44. 승인 범위 재확인과 우선순위 변경

사용자는 34~43절 보완 결과를 수행 범위 기준 `ACCEPTED`로 승인했다. 이 승인은 문서 보완 범위에 한정되며 실차 재시험, 다운로드, 외부 연락, 코드 실행, commit/push, 최종 공개 승인을 뜻하지 않는다. 국내 Stinger Engineering Mode 진입 실패 원인은 `UNKNOWN`, 국내 Root 적용성은 `UNVERIFIED/BLOCKED`, 실차는 `NO_GO`, Milestone 1은 미달성으로 유지한다. 신규 작업 ID는 만들지 않는다.

연구 병목은 Engineering Mode 내부 기능이 아니라 **순정 상태에서의 최초 진입**이다. 따라서 41절의 후보 우선순위를 다음과 같이 재확인한다. `HKMC_SwUpdate.apk`, `HKMC_SwUpdate.odex`, 관련 framework/resource, `HKMC_EngineerMode.apk`, `HKMC_EngineerMode.odex`. 이 이름은 비교 플랫폼에서 확인된 후보이며 국내 Stinger의 실제 파일명·경로로 확정하지 않는다.

## 45. 기존 국내 DEX 식별자 증거 등급

기존 `analysis/stg03-08-jadx` 산출물과 기존 보고서만 재활용했다. 새 DEX/ODEX 분석, 도구 개발, 외부 자료 획득은 하지 않았다.

| 식별자 | 단순 문자열 | 클래스 참조 | 메서드 참조 | 클래스 정의 | 메서드 구현 본체 | 외부 Framework 의존 | 실제 구현 파일 | 최종 판정 |
|---|---|---|---|---|---|---|---|---|
| `com.hkmc.device.EngineeringMode` | 아님 | 예, `NaviDeviceManager.java`와 `NaviConfig.java`의 import | 해당 없음 | 아니오, 국내 DEX 산출물에 해당 클래스 정의 미확인 | 아니오 | 예, `com.hkmc.*` OEM API 경로 | 아니오 | 외부 참조만 확인 |
| `NaviDeviceManager.getEngineeringMode()` | 아님 | 예 | 예, `NaviDeviceManager.java`에 정의 및 `NativeCall.java`에서 호출 | 해당 없음 | 예, `new EngineeringMode(getContext())` 반환 부분까지 확인 | 예 | 해당 없음 | 메서드 참조·제한적 구현 확인; `EngineeringMode` 본체는 미확보 |
| `com.hkmc.system.app.swupdate` / `UpdateModeActivity` | 예, `ComponentName.unflattenFromString` 문자열 | 해당 없음 | 예, `NaviConfig.getUpdateModeState()`가 component 상태 조회 | 아니오 | 아니오 | 예, Android `ComponentName`/PackageManager | 아니오 | 문자열·component 상태 조회 참조만 확인 |
| `SystemInfoActivity` | 예, intent action/class 문자열 | 아니오 | 아니오 | 아니오 | 아니오 | 예, `com.android.settings.*` AOSP/OEM Settings | 아니오 | intent 대상 문자열만 확인; 숨은 터치 구현 증거 아님 |
| 외부 Framework 의존 | 해당 없음 | `ComponentName`, `Intent`, PackageManager, OEM `com.hkmc.*` | 해당 없음 | 해당 없음 | 해당 없음 | 예 | 아니오 | 국내 DEX만으로 구현 완결성 판정 불가 |

`EngineeringMode`는 국내 DEX에서 import·생성 호출이 보이지만 클래스 정의와 메서드 구현 본체가 있는 파일은 확보되지 않았다. `getEngineeringMode()` 자체는 제한적 구현 골격이 확인되나, 반환 객체의 실제 동작은 외부 클래스에 있다. `SystemInfoActivity`는 AOSP/Open-source Settings 계열 클래스명을 여는 intent이며, Veloster N 문서가 말한 OEM 숨은 터치 처리와 동일하다고 입증하지 않는다. 따라서 추가 분석은 41절의 P0 파일 확보 전까지 실질적 가치가 낮다.

## 46. 최소 필요 파일 확정과 공개 적합성

SW 정보 화면 구현 확인의 최소 파일은 `HKMC_SwUpdate.apk`와 짝 ODEX, 해당 resource, 최소 framework set이다. Engineering Mode 구현 확인의 최소 파일은 `HKMC_EngineerMode.apk`와 짝 ODEX, 인증 리소스, 최소 framework set이다. DEX/ODEX 분석 의존 파일은 같은 빌드의 `framework` JAR/ODEX, `build.prop`, `default.prop`, `packages.xml`, manifest, resource table이다. 현재 보유 자료로 확인 가능한 범위는 국내 DEX의 참조·intent·component 상태 조회, 외부 userdata `packages.xml` 등록 흔적, Veloster N/Tucson 문서의 code path 보고다. 신규 자료 없이 해결할 수 없는 범위는 최초 진입 UI 구현, 인증 처리, 권한/feature 정책, OEM 서비스 구현, APK/ODEX 짝 analysis, resource/view 계층이다.

전체 펌웨어가 반드시 필요한 것은 아니다. 진입 클래스와 인증 조건만 보려면 부분 파일 집합으로 충분할 수 있다. 권한 정책, USB 전환, 재부팅 지속성, 복구까지 보려면 system/framework/build metadata와 이미지 사본이 추가 필요하다. 그 부분 파일도 현재는 미확보이므로 상태는 `BLOCKED`다.

공개 적합성은 untracked 파일 자체에 대해 별도 점검했다. 이번 수정으로 로컬 절대경로 2곳을 상대경로로 바꿨고, `git diff --no-index --check`의 whitespace 경고가 없음을 확인했다. `/dev/null`과의 `--no-index` 비교가 종료코드 1인 것은 파일 내용 차이를 뜻하며 검사 실패가 아니다. 타 차량의 구체 인증 후보 값은 최종 연구 결론에 필수적이지 않아 공개 대상 문서에서 제외했다. 유지한 정보는 원본 출처, 분석 대상 빌드, 연도 기반 선택이라는 개념적 인증 정책, 실차 검증 여부, Stinger 적용성 미확인이다. 기존 연구 증거와 승인 이력은 임의로 삭제하지 않고 공개 범위 조정 사실만 기록했다. 공개 문서에는 개인정보, VIN, 계정, 실제 인증 성공 값, 제조사 독점 바이너리, 키, 서명 자료가 없었다. 다만 `PUBLICATION_REVIEW.md`의 `REVIEW_REQUIRED` 분류와 별도 최종 게시 승인은 유지한다. untracked 파일은 일반 `git diff --check` 대상이 아니므로 `--no-index` 결과를 별도 검증으로 기록한다.

### 완료 조건 직접 답

1. **국내 DEX에 Engineering Mode 관련 구현 본체가 존재하는가?** 아니다. `com.hkmc.device.EngineeringMode`와 `getEngineeringMode()` 참조·제한적 골격만 있고, 외부 클래스 정의와 메서드 구현 본체가 있는 실제 파일은 미확보다.
2. **기존 자료에서 SW 정보 화면 구현을 확인할 수 있는가?** 부분적으로만 가능하다. `com.hkmc.system.app.swupdate/.UpdateModeActivity` component 상태 조회와 `SystemInfoActivity` intent를 확인했으나 화면 본체, 숨은 터치 처리, resource/view 계층은 확인할 수 없다.
3. **추가로 필요한 최소 파일은 무엇인가?** 같은 빌드의 `HKMC_SwUpdate.apk`/ODEX, `HKMC_EngineerMode.apk`/ODEX, 관련 framework/resource, `build.prop`/`default.prop`/`packages.xml`다. 파일명은 비교 플랫폼 후보이며 국내 실제 경로는 확정 전이다.
4. **기존 자료의 분석을 계속할 실질적인 가치가 있는가?** 제한적이다. 확인된 참조를 재분류하는 수준에서는 가치가 낮고, 동일 빌드 앱/ODEX와 framework가 확보될 때 비교 기준으로 유용하다. 현재는 반복 분석을 종료한다.
5. **신규 자료 없이는 진행할 수 없는 정확한 기술적 병목은 무엇인가?** 순정 최초 진입 UI/인증/권한/feature/OEM 서비스 구현을 담은 APK/ODEX, resource, framework, build metadata의 부재다. 이를 대체하는 문자열·등록 흔적·타 차량 문서가 없으므로 상태는 `BLOCKED`다.

## 47. 최종 승인과 종료 상태

사용자는 44~46절 보완 결과를 수행 범위 기준 `ACCEPTED`로 승인했고, STG01 국내 Gen5 공개 증거 및 Engineering Mode 진입 구현 역추적 보완 조사를 종료했다. 신규 작업 ID는 생성하지 않는다. 이번 승인은 문서 정리와 상태 반영 범위이며 새 분석, 자료 확보, 실차 작업, 게시, commit/push 승인이 아니다.

최종 기술 결론은 다음과 같다. 국내 DEX에서 `EngineeringMode` 관련 객체 생성 및 호출 코드를 확인했으나 클래스 구현 본체는 미확보다. SW 정보 화면 관련 component와 intent 참조를 확인했으나 순정 최초 진입 UI와 인증 구현은 미확보다. 국내 Stinger Engineering Mode 진입 실패 원인은 `UNKNOWN`이다. 기존 보유 자료만으로 최초 진입 구현을 완결할 수 없고 반복 분석의 기술적 가치가 제한적이므로 기존 국내 자료 분석은 `PAUSED`로 종료한다. 동일 빌드의 부분 시스템 파일이 확보되면 재개를 검토할 수 있다.

상태는 다음과 같다. STG01 공개 증거 보완 조사 `ACCEPTED`, Engineering Mode 구현 분석 `BLOCKED`, 기존 국내 자료 분석 `PAUSED`, 신규 시스템 자료 `INCOMPLETE`, 외부 신규 증거 `WAITING_FOR_NEW_EVIDENCE`, 국내 Root 적용성 `UNVERIFIED/BLOCKED`, 실차 ADB 및 Root `NO_GO`, NUDL `CLOSED_WITH_LIMITATIONS`, Gen5 QEMU kernel `UNKNOWN`, Milestone 1 미달성, Milestone 2 `NO_GO`, Milestone 3 미착수.

신규 자료 우선순위 P0는 국내 동일 빌드의 `HKMC_SwUpdate.apk/.odex` 대응 파일, `HKMC_EngineerMode.apk/.odex` 대응 파일, 관련 framework/resource, 그리고 위 파일의 출처·빌드·무결성 정보다. P1은 `build.prop`, `packages.xml`, 관련 시스템 서비스, `amossu` 존재 및 권한 정책 증거, 검증 가능한 백업·복구 자료다. 파일명은 비교 플랫폼 기반 후보이며 국내 Stinger에서 확인된 실제 파일명으로 확정하지 않는다.

재개는 다음 중 유의미한 신규 증거가 확보된 경우에만 검토한다: 국내 동일 빌드 시스템 파일, 국내 연구자의 기술적 답변, `gen5fw` Issue #37의 유의미한 답변, 국내 Stinger Engineering Mode 성공 사례, 검증 가능한 백업·복구 사례, 기존 결론을 변경할 신규 공개 연구. 신규 증거 확보 자체는 실차 `NO_GO` 해제를 의미하지 않는다.

## 48. Tucson V126 원문 재확인과 기존 자료 교차 검토

같은 `STG01` 범위에서 `https://xakcop.com/post/hyundai-hack/` 원문을 기존 보유 스냅샷 `analysis/stg03-09-public/tucson-research.html`, `STG03-06/09/10/11`, `STG01-CROSS-01`, 인계 문서와 대조했다. 원문 게시일은 2022-08-12다. 이번 작업은 신규 다운로드, 암호 추측, 키 탐색, 접근 제한 우회, 펌웨어 수정, 도구 개발, 실차 접근, 외부 연락, commit/push가 아니다. 구체 인증·ZIP 암호 값은 공개 범위에서 옮기지 않고, 출처·대상 빌드·개념적 처리 구조만 기록한다.

원문에서 확인된 V126 대상은 `TLFL.EUR.SOP.V126.220421.STD_M`, `2018_20_Tucson_EU`, `DAUDIOPLUS_M/eur/tlfl/update/system/update_package.zip` 227,494,562 bytes다. 저자는 Navigation Updater로 약 23 GB를 받고, ZipCrypto/store 구조의 내부 `update.zip`과 `otacerts.zip`을 알려진 평문 공격으로 복호화한 뒤 `system.ext4` 목록, `/app`, `/framework`, `build.prop`, `HKMC_EngineerMode.apk/.odex`, `HKMC_SwUpdate.odex`, `ImageFileCopy.getKeyString()/getPassword()`를 설명했다. Engineering Mode는 연도 기반 비밀번호를 실제 차량에서 시도해 성공했다고 보고한다. ADB 연결이나 root shell 성공은 이 글에서 확인되지 않고, 후속 글의 별도 Stinger 보고와 구분한다. 이상은 저자 보고이며 독립 재현 로그나 제공 바이너리는 아니다.

| 확인 항목 | 교차 검토 결과 |
|---|---|
| V126 `update_package.zip`이 V140 인벤토리에도 존재하는가 | 존재한다. 기존 보유 EU Tucson V140 `TLFL.EUR.SOP.V140.251023.STD_M` 인벤토리의 `DAUDIOPLUS_M/eur/tlfl/update/system/update_package.zip`은 220,392,886 bytes, SHA-256 `d03a53059264ff849b49d9383bd053b8a80304e5eaeacdcf46d1acb418962c08`다. V126 원문의 227,494,562 bytes와 크기가 다르고 동일 해시 비교도 불가하다. 따라서 **동일 파일이 아니라 동일 경로·같은 종류의 외부 컨테이너 구조**다. |
| DAUDIOPLUS_M 및 system 구조 차이 | V126 원문은 `DAUDIOPLUS_M/eur/tlfl/update/system/` 아래 `qb_data.sparse.img`, `snapshot.sparse.img`, `update_package.zip`, `vr.inf`, `vr.md5`, `vr.sha`를 나열한다. V140 보유 인벤토리도 같은 상위 경로에 `update_package.zip`, sparse 이미지, vr 메타데이터가 있다. 차이는 버전 문자열, ZIP 크기, sparse 크기·해시이며 내부 system/Recovery는 양쪽 모두 외부 컨테이너 안에 있어 독립 확보되지 않았다. |
| 구성 요소 증거 등급 | `ImageFileCopy`: V126 저자 보고의 메서드 분석 `VERIFIED_DOCUMENT`, V140 본체는 미확보. `HKMC_SwUpdate`: V126 ODEX 분석 보고 `VERIFIED_DOCUMENT`, V140/V140 US는 packages 등록 흔적만, 국내는 component 단서만. `HKMC_EngineerMode`: V126 APK/ODEX 크기·deodex 보고 `VERIFIED_DOCUMENT`, V140/V140 US는 등록 흔적만, 국내는 객체 참조만. `system.ext4`: V126 저자이 나열·마운트해 분석했다는 보고 `VERIFIED_DOCUMENT`, V140/V140 US/국내 독립 파일 미확보. `update.zip`, `otacerts.zip`: V126은 저자 decompress 보고, US V140과 EU V140은 외부 ZIP 헤더 구조만 확인 `VERIFIED_STATIC`, 국내는 해당 구조 없음. `build.prop`: V126 저자 system 목록 및 공개 TEST 예제 `VERIFIED_DOCUMENT`, V140/V140 US/국내 same-build 본체 미확보. |
| V126과 V140의 시스템 패키지 형식 차이 | 두 외부 ZIP 모두 store 방식의 암호화 항목 구조가 관찰되나, V126은 저자가 실제 복호화에 성공해 내부 이름과 system 파일을 확인한 사례다. V140은 암호화 외부 헤더만 확인했고 CRC·암호 추측 없이 내부 미확보다. 따라서 V140에 V126과 동일한 내부 파일이나 키 호환성이 있다고 단정할 수 없다. |
| 국내 ENC/LGK/SIGN과 Tucson ZIP 계층 | Tucson의 `update_package.zip`은 업데이트 패키지 외부 컨테이너와 OTA 인증서 계층이다. 국내 ENC/LGK/SIGN은 내비 데이터·업데이트 검증 경로에 관한 별도 계층으로, 기존 STG03-06/10/11/15에서 관련성은 `SUPPORTED_HYPOTHESIS` 또는 `UNKNOWN`으로 유지했다. 이번 V126 원문은 Tucson ZIP 처리의 성공 사례를 다시 보여 주지만 국내 ENC/LGK가 같은 포맷·같은 키·같은 검증 체인이라는 직접 근거가 아니다. |
| Veloster N 260114와 V126의 확보 방식 | 공통점은 특정 빌드를 식별하고 업데이트 다운로드 산출물을 보존한 뒤 암호화된 외부 ZIP과 `/app`·`/framework`·리소스를 함께 정적 분석했다는 점이다. 차이는 V126이 `bkcrack` 알려진 평문 공격으로 `update.zip`/`otacerts.zip`을 열고 system 목록을 확인한 저자 보고인 반면, Veloster N은 `nudl`로 확보한 `JSN.KOR.SOP.V141.260114.STD_H`의 `system.ext4`/sparse/`debugfs` 경로를 문서화했고 framework 30개가 실차와 달랐다. 양쪽 모두 특정 사례이고 국내 Stinger 동일 빌드 자료는 아니다. |

결론: Tucson V140에도 V126과 **같은 경로·같은 종류**의 `update_package.zip`이 있지만 **동일 시스템 패키지라고 볼 근거는 없다**. 기존 확보 자료 및 인벤토리의 검토 범위에서는 추가 시스템 패키지가 식별되지 않았다. 현재 확보한 증거로는 Tucson 연구의 국내 ENC 분석 직접 적용 가능성을 입증할 수 없다. 미확인 내부 구성 요소의 존재 가능성이나 향후 기술적 적용 가능성까지 배제하지 않는다. V126 원문은 이미 STG03-09에서 확보·인용된 자료와 실질적으로 동일하다. 따라서 기존 결론을 변경할 신규 증거는 없으며 상태는 `BLOCKED`, 기존 국내 자료 분석은 `PAUSED`, 외부 신규 증거는 `WAITING_FOR_NEW_EVIDENCE`로 유지한다. 48절의 교차 검토 결과는 수행 범위 기준 `ACCEPTED`다.

## 49. 신규 국내 Gen5 ADB 성공 사례 재검토 — Veloster N Dashboard

사용자 지시로 같은 `STG01` 범위에서 `reikop/veloster-n-dashboard`의 README, `INSTALL.md`, `docs/ADB.md`, `docs/STATUS.md`, `docs/BUILD.md`, 공개 소스, 커밋/PR API, i30 PD 포크 소스를 다시 확인하고 기존 로컬 DEX/JNI/XML 산출물과 대조했다. PC 정적 조회만 수행했고 저장소 복제, 파일 다운로드, 코드 실행, 실차 연결, ADB 활성화, Factory Test 명령 입력, OEM 차량 제어 호출, 펌웨어 수정, 외부 연락, 신규 작업 ID 생성은 하지 않았다. 비공개 Engineering Mode 진입 절차·비밀번호·실차 사진은 이 절에 옮기지 않고 외부 조회에도 전달하지 않았다.

이번 조회에서 재고정한 공개 출처는 다음과 같다.

| 출처 | 고정값 | 확인 범위 |
|---|---|---|
| `reikop/veloster-n-dashboard` `main` HEAD | commit `908a5546859a537683f97d637e2c216b251a576b`, tree `99784461be96c277484dbde661cb75559468d5d7`, 2026-11-28T01:30:29Z, "Release 1.15.0: USB update" | README, INSTALL, docs, 트리, 커밋 조회 시점 |
| `shared/src/com/veloster/vehicle/UsbDebugControl.java` | blob `e363ef84ad71e9739ca9e6b64994b28220195312`, 1,420 bytes | `MiscManager.setSystem` reflection, feature/property 확인 |
| `shared/src/com/veloster/vehicle/FontManager.java` | blob `2593506b46eb5828e5b619dd3044018882d71840`, 18,092 bytes | `/system/bin/amossu` 호출, REBOOT 권한 확인 포함 |
| `apps/hub/AndroidManifest.xml` | blob `f9e207eeee192890cbbb13e9696b89068ab939c3`, 3,654 bytes | My Apps 매니페스트 존재 확인; 전체 권한은 별도 심사 필요 |
| `sung9155/i30-pd-dashboard` `main` HEAD | commit `30b7add48b731577c76440dd4b7aaa67e31f2ab7`, 2026-11-28T15:22:42Z 작성, 2026-11-29T01:37:43Z 커밋 | 포크의 현재 main; 이전 보고의 `ea824ebe...`는 조회 시점 값 |
| PR #23 | state `open`, `merged=false`, head `b322ddee47681b043a2acd9002423067543bef4c`, base `908a5546...`, 1 commit, 12 files, +550/-8 | 보안 근거/reproducible build 주장은 main 확정 증거가 아님 |

이 절에서 “로컬 DEX/JADX 산출물”은 2020 국내 Stinger 실차에서 추출한 DEX가 아니라 **미국형 `HKMC_Navi_GEN5_MOBIS_ExSL.apk`(939,572 bytes, SHA-256 `0b99fc...8a4f`)**를 STG03-08에서 JADX로 디컴파일한 `analysis/stg03-08-jadx/sources`다. 입력 식별과 해시는 `docs/STG03_08_REPORT.md` 6항·`docs/STG03_15_REPORT.md` 및 `manifest/usa_stinger_2019_21_CK19_V140_inventory.json` 38~41행에 있다. 아래 “국내 공통 참조 가능” 판정은 이 미국형 앱 산출물에 대한 정적 확인이며 국내 Stinger APK/ODEX 본체 확보를 뜻하지 않는다. 신규 역분석 없이 기존 산출물의 식별자·라인만 재인용한다.

확인 수준은 다음과 같이 구분한다. `SIMPLE_REFERENCE`는 import·문자열·component 상태 조회처럼 식별자가 나타나는 수준, `CALL_SITE`는 객체 생성과 메서드 호출 지점이 있는 수준, `IMPLEMENTATION_BODY`는 해당 클래스/메서드의 실제 구현 본체를 확보한 수준이다. 이 절에서 `IMPLEMENTATION_BODY`로 확정된 OEM 항목은 없다.

### 49.1 Diagnosis/Factory Test 구조와 표시 조건

`docs/ADB.md`는 최초 진입 위치를 **Settings → SW 정보/업데이트** 화면으로 설명한다. 숨은 5+1 터치와 연도 선택 규칙은 **다운로드본 `260114`의 코드 경로 분석**이며, 모든 실차 버전의 같은 화면·인증 값을 확인한 것으로 제시하지 않는다. 진입 처리 개념은 `SystemInfo` click → `InputPasswordExt` → `Calendar.YEAR` 참조다. 구체 인증 값은 이 문서에 옮기지 않는다.

USB 디버깅 단계는 **Diagnosis → Factory Test**이며 `DTC for developer`와 다르다. 분석본의 `sendCmd` 입력 형식은 `0A 01` → `65 01` → `0A 02` 세 줄이고, `65` 처리는 factory mode 상태를 요구하며 종료 처리에 USB 상태 복구 코드가 없다고 문서는 설명한다. OFF는 가운데 줄을 `65 00`으로 바꾼다. 이 명령은 Stinger 실차에 입력하지 않는다. `INSTALL.md`도 같은 순서를 차 화면 수동 조작으로 안내하면서, 화면 반응이 없어도 노트북 측 변화로 나타날 수 있다고 적는다.

Veloster N의 Engineering Mode 진입 성공 근거는 순정 APK/ODEX와 framework/resource의 code path 분석이다. Stinger의 2026-11-29 실차 Engineering Mode 진입은 `CONFIRMED_ON_VEHICLE`이지만 확인 메뉴에 `Module Info`와 ADB 메뉴가 없었고(`NOT_FOUND_IN_INSPECTED_MENUS`) 국내 ADB 숨김 정책은 `UNVERIFIED_KR`이다. 진입 성공은 Factory Test 존재, ADB 표시, 권한, 안전한 설정 변경을 뜻하지 않는다.

### 49.2 `MiscManager.setSystem()`과 `sendCmd` 호출 경로

Veloster N `UsbDebugControl.java`는 `com.hkmc.misc.MiscManager`를 reflection으로 생성하고 `setSystem(int)`에 `5`(ON) 또는 `6`(OFF)을 전달한다. 상태 확인은 `com.hkmc.Feature.hasFeature("com.hkmc.software.ium")` 분기로 `sys.usb.config` 또는 `persist.sys.dipo.state`를 읽는다. `ium`일 때 ON은 `adb`, OFF는 `host`; 비(非)`ium`일 때 ON은 `debug`, OFF는 `carplay` 문자열을 상태로 해석한다.

i30 PD 포크는 `ium` feature가 없으면 `intent.action.FACTORY_TEST` + `intent.extra.FACTORY_TEST` broadcast로 `{0x0A,0x01}`, `{0x65,0x01/0x00}`, `{0x0A,0x02}`를 800ms 간격으로 보낸다. 주석은 시스템 `MicomFactoryService`가 micom에 전달해 포트를 즉시 전환하고, 재시작 시 CarPlay로 돌아간다고 설명한다. 이는 **PD 포크 소스의 구현 주석**이지 Stinger의 service 존재나 동작 증거가 아니다. `sendCmd` 메서드 자체는 이번 공개 소스 조회에서 별도 클래스로 열지 못했고, Factory Test 문자열 경로는 `docs/ADB.md`의 분석본 보고와 i30 broadcast 코드로만 확인했다.

기존 미국형 JADX 산출물(`analysis/stg03-08-jadx/sources`)에서 확인된 `MiscManager` 근거는 다음과 같다.

- `com/mnsoft/navi/NativeCall.java` 36행: `import com.hkmc.misc.MiscManager;` — `SIMPLE_REFERENCE`.
- `com/mnsoft/navi/NativeCall.java` 3172~3173행: `new MiscManager(getCurrentContext())` 후 `getLCDTemperature()` 호출 — `CALL_SITE`.
- `com/mnsoft/navi/NativeCall.java` 3186~3187행: `new MiscManager(...)` 후 `getLCDInfo()` 호출 — `CALL_SITE`.
- `com/mnsoft/navi/util/NaviConfig.java` 1378~1379행: `new MiscManager(...)` 후 `setNavigationForeground(state)` 호출 — `CALL_SITE`.
- `MiscManager` 자체의 선언 또는 구현 본체 파일은 확보되지 않아 `IMPLEMENTATION_BODY`는 `UNKNOWN`이다.

위 지정 범위에서 `setSystem(5/6)`, `com.hkmc.software.ium`, `FACTORY_TEST` broadcast, `MicomFactoryService`, `sendCmd`, `InputPasswordExt`는 확인되지 않았다. 따라서 `MiscManager` 객체 자체는 공통 참조 가능하지만 **USB 디버깅 호출 경로의 동일성은 UNKNOWN**이다. 추가로 Factory Test 미발견은 `NOT_FOUND_IN_INSPECTED_MENUS`로 유지하며 기능 부재를 뜻하지 않는다.

### 49.3 Engineering Activity와 패키지 식별자

Veloster N 문서가 말하는 진입 UI는 `SystemInfo`/`InputPasswordExt` code path이고, OEM 코드 원문은 배포하지 않는다. `docs/BUILD.md`는 빌드 전용 OEM 선언이 APK에 포함되지 않으며 실제 실행에는 차량의 `automotive` 라이브러리가 필요하다고 명시한다. i30 PD도 같은 패키지 계승을 보이지만 feature 분기가 다르다.

기존 미국형 JADX 산출물에서는 다음만 확인했다.

- `com/mnsoft/navi/NaviDeviceManager.java` 23행: `import com.hkmc.device.EngineeringMode;` — `SIMPLE_REFERENCE`; 580~583행: `getEngineeringMode()`가 `new EngineeringMode(getContext())`를 반환 — `CALL_SITE`.
- `com/mnsoft/navi/util/NaviConfig.java` 1244~1248행: `ComponentName.unflattenFromString("com.hkmc.system.app.swupdate/.UpdateModeActivity")`로 component enabled 상태를 조회 — `SIMPLE_REFERENCE` + 상태 조회; 2265~2269행: `com.android.settings.deviceinfo.SystemInfoActivity` intent를 설정하고 launch — `CALL_SITE`.
- `com/mnsoft/navi/util/NaviConfig.java` 2375~2376행: `new EngineeringMode(...)` 후 `requestVersion(19)` 호출 — `CALL_SITE`.
- 기존 46절의 `NativeCall.java` 판독은 `getEngineeringMode().onChangedMyDataButtonState(...)` 참조를 기록하지만 이번 지정 범위 재검색에서는 해당 라인을 다시 열지 않았다.

이는 참조·component 상태 조회·제한적 객체 생성 호출 골격이며 `IMPLEMENTATION_BODY`가 아니다. `HKMC_EngineerMode.apk/.odex`, `InputPasswordExt` 리소스, manifest, 권한 정책, 실제 Activity/Service 구현 본체는 확보되지 않았다. Stinger 확인 메뉴에 `Module Info`가 없었으므로 Veloster N의 `ADB_HIDE_FEATURE` 표시 조건을 Stinger에 대입할 수 없다. Factory Test 미발견을 근거로 기능 부재를 단정하지 않으며 차량별 구성, 지역 설정, Feature Flag, SW 빌드 차이, 별도 진단 메뉴, 기능 제거 가능성은 모두 미검증 가설로 유지한다.

### 49.4 gen5fw ADB 숨김 정책과의 차이

`upstream/gen5fw/README.md`와 `analysis/stg03-09-public/gen5-followup.html`은 해외 펌웨어에서 `/etc/permissions/com.hkmc.software.engineermode.adb_hide.xml`의 `com.hkmc.software.engineermode.adb_hide` feature를 제거하거나 `mDispAdb`를 바꾸는 방식으로 ADB 항목을 노출한 사례를 보고한다. `ADB_HIDE_FEATURE`가 있으면 `mDispAdb`와 무관하게 visibility를 `GONE`(8)으로 만든다는 설명도 해외 정적 분석에 속한다.

Veloster N은 이더넷 ADB 탭 숨김 feature를 code path로 설명하지만 Wi-Fi ADB broadcast를 PC 최초 진입 수단으로 제시하지 않는다. 국내 Stinger에서는 ADB 메뉴가 관찰 메뉴에 없고 feature XML 본체도 없으므로, 국내 정책을 `ADB_HIDE_FEATURE`로 설명할 수 없다. 세 사례는 모두 별개다: (A) gen5fw 해외 펌웨어 수정·재패키징 보고, (B) Veloster N 순정 code path 분석 및 해당 기기 ADB 성공 보고, (C) 국내 Stinger 진입 성공 관찰과 ADB 메뉴 미발견.

### 49.5 기존 JNI/DEX/XML 자료의 식별자 존재 여부

| 식별자 | 기존 확인 위치 | 판정 |
|---|---|---|
| `MiscManager`, `setNavigationForeground`, `getLCDTemperature`, `getLCDInfo` | 미국형 JADX `NativeCall.java` 36·3172~3173·3186~3187행, `NaviConfig.java` 1378~1379행 | `SIMPLE_REFERENCE` + `CALL_SITE`; `IMPLEMENTATION_BODY`와 USB `setSystem(5/6)`는 미확인 |
| `com.hkmc.software.ium`, `FACTORY_TEST`, `MicomFactoryService`, `sendCmd`, `InputPasswordExt` | 지정한 기존 JADX 산출물에서 미확인 | `UNKNOWN`; 공개 PD 소스 문맥에만 존재 |
| `EngineeringMode`, `getEngineeringMode`, `requestVersion(19)` | 미국형 JADX `NaviDeviceManager.java` 23·580~583행, `NaviConfig.java` 2375~2376행 | `SIMPLE_REFERENCE` + `CALL_SITE`; `IMPLEMENTATION_BODY` 미확보 |
| `UpdateModeActivity`, `SystemInfoActivity` | 미국형 JADX `NaviConfig.java` 1244~1248·2265~2269행 | `SIMPLE_REFERENCE` + component 상태 조회/intent launch; 화면·Activity 본체 미확보 |
| `adb_hide`, `mDispAdb`, `ADB_HIDE_FEATURE`, `com.hkmc.software.engineermode.adb_hide.xml` | 해외 HTML 344~349행/upstream README 69~74행 | `OVERSEAS_STATIC`; 국내 `UNKNOWN` |
| `/system/bin/amossu` | Veloster N 공개 소스에 존재 | `VERIFIED_SOURCE`(Veloster N); 국내 존재 `UNKNOWN`, 소유자 `UNKNOWN`, 권한 `UNKNOWN`, setuid 적용 `UNKNOWN`, 호출 정책 `UNKNOWN`, Root Shell 확보 가능성 `UNKNOWN` |
| `18d1:d00d`, `Telechips / DiPO`, `jsn_kr`, `eng.vmadmin.20250902.081552` | Veloster N 문서에만 존재 | `VERIFIED_DOCUMENT`(Veloster N); Stinger USB 열거 증거 없음 |

`analysis/stg03-14-objdump-*.txt`의 `d00d`는 우연한 ARM/Thumb 명령 값이며 USB PID `0xd00d`의 증거가 아니다.

### 49.6 USB VID/PID와 연결 구조

Veloster N `docs/ADB.md`의 성공 사례 USB 이름은 `Telechips / DiPO`, VID `0x18d1`, PID `0xd00d`다. 대상 확인은 `adb devices -l`, `adb shell getprop ro.product.name`, `ro.build.version.sdk`, `ro.build.version.incremental`로 `jsn_kr`, `17`, `eng.vmadmin.20250902.081552`를 확인한다. 문서는 데이터 케이블, 케이블 교체 이력, A-A/OTG 조합의 USB 역할 차이, 두 호스트 전원 직접 연결 금지를 별도로 설명한다. 설정 ON은 물리 열거 성공이 아니다.

국내 Stinger에서는 USB VID/PID, gadget 설정, port host/device 역할, `adbd` 존재, 커넥터 조합, 물리 열거 로그가 모두 `UNKNOWN`이다. 실차 USB 연결은 `NO_GO`이고 USB Host 포트 간 직접 연결도 금지한다.

### 49.7 일반 ADB shell, APK 설치, Root 권한의 검증 수준 구분

| 수준 | Veloster N/i30 PD 공개 근거 | 국내 Stinger 판정 |
|---|---|---|
| OEM USB 디버깅 요청 | `UsbDebugControl.java` 소스와 문서에 존재 | `UNKNOWN`; feature/service 본체 없음 |
| 물리 USB 열거 | Veloster N 문서가 `adb devices -l`, USB 이름/VID/PID 보고 | `UNKNOWN`; 로그 없음, 실차 NO_GO |
| ADB shell | `adb shell getprop` 성공 보고; 구형 adbd에서 `adb shell -T` 실패 언급 | `UNKNOWN`; shell 세션 증거 없음 |
| 일반 APK 설치 | `adb install -r N-Dashboard-API17.apk`, `My-Apps-API17.apk` Success 보고; 서명 및 V1/JAR 요구 | `UNVERIFIED`; ABI/API/서명/설치 경로 미확인 |
| My Apps 실행 | `adb shell am start -n com.veloster.carplayhub/.HubActivity`, 바로가기/알림 경로 | `UNVERIFIED`; 실행 진입점과 서명 신뢰 미확인 |
| Root helper 호출 | `FontManager.root()`가 `/system/bin/amossu`를 `ProcessBuilder`로 실행 | `UNKNOWN`; Stinger에 파일/권한 증거 없음 |
| Root shell 획득 | Veloster N 차주가 `amossu root`를 확인했다는 `RESEARCHER_REPORTED` | `UNVERIFIED/BLOCKED`; 독립 로그와 국내 적용성 없음 |
| 시스템 수정 지속성 | 글꼴 적용은 재부팅 후 표시를 요구하나 실차 확인 범위 미보고 | `UNVERIFIED`; 복구 수단도 미검증 |

요청한 OEM USB 디버깅 검증 수준을 항목별로 분리하면 다음과 같다.

| 검증 항목 | Veloster N | i30 PD | 국내 Stinger |
|---|---|---|---|
| 공개 소스 구현 존재 | `UsbDebugControl.java`에 OEM reflection 구현 존재 | 포크에 feature 부재 시 Factory Test broadcast 구현 존재 | 해당 호출 경로 `UNKNOWN`; 기존 미국형 JADX에도 `setSystem(5/6)` 없음 |
| 개발자 실차 성공 보고 | README/INSTALL/ADB 문서에 특정 차주 성공 보고 존재 | 별도 실차 성공 보고를 이번 조회에서 확정하지 않음 | 해당 보고 없음 |
| 독립 재현 여부 | 이번 문서 재검토만 수행; 독립 재현 아님 | 코드 존재만으로 독립 실차 성공 확정 불가 | `NOT_REPRODUCED`; 실차 NO_GO |
| ADB Shell 확보 | `adb shell getprop` 성공 보고 존재 | 미확인 | `UNKNOWN`; shell 세션 증거 없음 |
| APK 설치 성공 | Dashboard와 My Apps의 `adb install -r` Success 보고 존재 | 미확인 | `UNVERIFIED`; ABI/API/서명/경로 미확인 |
| Root Shell 확보 | `amossu root`는 연구자 보고 수준 | 미확인 | `UNVERIFIED/BLOCKED` |
| 재부팅 지속성 | 글꼴 표시 요구는 있으나 실차 확인 범위 미보고 | 미확인 | `UNVERIFIED`; 백업·복구도 미검증 |

따라서 “국내 Gen5 ADB 성공 사례”는 **Veloster N JSN 차량과 i30 PD 포크 맥락의 성공/보고**다. i30 PD의 코드 존재는 독립적인 실차 성공 확정 근거가 아니다. ADB 연결, APK 설치, root shell은 서로 다른 검증 단계이며 그 어느 것도 2020 Stinger 국내형에서 재현되지 않았다.

### 49.8 i30 PD와의 공통점과 차이

공통점은 `com.veloster.*` 패키지 계승, Java 7/API 17/DEX 035, 낮은 Android API, OEM `automotive` 컴파일 의존, reflection 기반 OEM 호출, ADB 요청과 물리 연결의 분리다. 차이는 Stinger/Veloster N의 `com.hkmc.software.ium` feature 분기와 `MiscManager.setSystem(5/6)` 경로에 비해 i30 PD는 feature 부재 시 Factory Test broadcast와 `MicomFactoryService` 주석 경로를 사용한다는 점이다. 서명 신호 해석과 차량별 데이터도 포크마다 다르다. 이번 조회에서 i30 PD HEAD는 `30b7add4...`로 이전 문서의 `ea824ebe...`와 달라, 포크는 가변 소스로만 취급한다.

이 공통점은 “Dashboard 아키텍처가 두 플랫폼에 이식됐다”는 근거이지 “Stinger Gen5 Standard에 같은 OEM API/feature/서명/USB 경로가 있다”는 증명이 아니다.

### 49.9 초기 APK 설치 이후 My Apps의 OEM 기능 호출 구조

설치 전에는 순정 SW 정보 화면의 최초 진입과 Factory Test가 필요하고, 설치 후에는 이미 설치된 앱에서 `MiscManager.setSystem()` 또는 PD Factory Test broadcast로 USB 디버깅을 요청할 수 있다. `docs/ADB.md`는 “처음 앱을 설치하기 전에는 이 버튼을 사용할 수 없다”고 명시한다. 즉 **설치 후 호출 경로의 존재는 초기 진입 가능성의 근거가 아니다**.

Veloster N 1.11.0은 N Dashboard 설정 → 정보 → USB 디버깅을 추가했고, My Apps는 `com.veloster.carplayhub/.HubActivity`를 launch 한다. 앱은 `UsbDebugControl`, `FontManager`, OEM shared library를 사용하지만 공개 빌드는 서명 전 APK까지만 만들며 AOSP platform test key 서명 사례와 V1/JAR 요구가 문서화돼 있다. 실제 Stinger에서는 서명 신뢰, install 경로, OEM 공유 라이브러리, ABI/API, 런치 진입점, 재부팅/복원 정책이 대부분 `UNKNOWN`이므로 My Apps 구조를 그대로 전용할 수 없다.

### 49.10 완료 조건 직접 답과 기존 연구 차이

1. **기존 연구와 신규 연구의 기술적 차이:** 기존 gen5fw/xakcop 계열은 해외 펌웨어 수정과 Recovery/`adb_hide`/`amossu` 보고다. Veloster N은 순정 APK/ODEX·framework code path 분석과 특정 JSN 실차에서 ADB/APK 설치 성공을 문서화한다. i30 PD는 같은 앱 계승이지만 Factory Test/Micom 분기가 다르다. 국내 Stinger는 Engineering Mode 진입만 확인됐고 구현·ADB·root는 미확인이다.
2. **국내 Stinger 적용 가능성:** 부분 비교 가치만 있다. `MiscManager` 참조는 기존 미국형 JADX 산출물에 있지만 국내 Stinger APK/ODEX 본체, USB `setSystem`, feature, service, 권한, ADB, root helper, 백업·복구 증거가 없어 적용 가능성은 `UNVERIFIED/BLOCKED`다.
3. **관련 식별자와 근거 파일:** 위 49.5 표와 22·35~46절 참조. 핵심 로컬 파일은 `analysis/stg03-08-jadx/sources/com/mnsoft/navi/util/NaviConfig.java`, `NaviDeviceManager.java`, `NativeCall.java`, `analysis/stg03-09-public/gen5-followup.html`, `upstream/gen5fw/README.md`다.
4. **ADB/Root 구분:** OEM 요청, 물리 열거, shell, APK 설치, root helper 호출, root shell을 별개로 기록했다. ADB 연결은 root를 뜻하지 않고, 앱 설치는 시스템 수정 권한을 뜻하지 않는다.
5. **추가 확보가 필요한 시스템 구성 요소:** 같은 빌드의 `HKMC_EngineerMode.apk/.odex`, `HKMC_SwUpdate.apk/.odex`, framework/resource, `build.prop`/`default.prop`/`packages.xml`, `adbd`, USB gadget/init 설정, `MicomFactoryService`, `com.hkmc.software.ium`, `adb_hide` feature, `amossu` owner/mode/정책, 검증 가능한 백업·복구 자료.
6. **안전한 최소 후속 범위:** K5 JF PE와 Stinger의 공개 버전/빌드/메뉴 구조를 기존 문서로 비교하고, 위 식별자를 기존 비민감 자료에서만 대조한다. 새 다운로드, 바이너리 분석, 도구 개발, 실차 연결, 설정 변경, 펌웨어 작업은 포함하지 않는다.
7. **기존 결론 변경:** 없다. 실차 ADB/Root `NO_GO`, M1 부분 진전·미달성, M2 `NO_GO`, M3 미착수, Engineering 구현 분석 `BLOCKED`, 기존 국내 자료 분석 `PAUSED`를 유지한다.
8. **공개 정책:** 비공개 진입 절차·인증 값·실차 사진은 기록하지 않았고 외부 검색 질의에 전달하지 않았다. Veloster N 공개 문서의 구체 인증 값도 재인용하지 않았다. 공개 프로젝트의 인증 값도 핵심 근거에 필요하지 않으므로 출력하지 않았다. 민감 자료가 포함된 경로는 외부 AI 컨텍스트와 검색 범위에서 제외했고, 기존 검사 결과는 이 절의 지정 범위 검사로 한정한다. PR #23은 열린 PR이므로 attestation/재현 빌드 주장을 main 확정 증거로 쓰지 않는다.

9. **최종 상태:** 이 최소 보완은 `COMPLETED_WITH_LIMITATIONS`다. 실차 ADB/Root는 `NO_GO`를 유지하고 신규 작업 ID, 신규 펌웨어 다운로드, 신규 바이너리 분석, 도구 개발, 실차 연결, 설정 변경, Factory Test 명령 입력, OEM API 실행, ADB/Root 시험, 승인 없는 commit/push는 수행하지 않았다.