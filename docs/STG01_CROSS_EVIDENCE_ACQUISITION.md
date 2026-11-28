# STG01-CROSS-02 — 기존 Gen5 성공 조건 및 최소 자료 확보 경로

## 1. 작업 ID와 판정

STG01-CROSS-02, 2026-11-28 KST. STG01-CROSS-01은 사용자 완료 승인. 사용자가 이번 자료 확보 경로 조사의 완료를 승인했다 (APPROVED). 실제 신규 시스템 자료 확보는 INCOMPLETE다. **국내 기준 SW와 연결되는 P0 바이너리의 공개 개별 다운로드 또는 해외 Stinger 성공 버전은 찾지 못했다.** 기존 근거와 이미 공개된 질문을 재확인하고 파일별 후보·제약 및 미발송 문의를 정리했다. 자료 확보는 WAITING_FOR_EVIDENCE다. 검색은 완전한 존재 증명/부정이 아니다.

## 2. 해외 2020 Stinger 사례: 확인값과 공백

| 항목 | 확인 결과와 근거 |
|---|---|
| 차량·지역 | 2020 Stinger는 [저자 후속 글](https://xakcop.com/post/hyundai-hack-2/)의 협력자 사례. [고정 gen5fw README](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/README.md)는 원래 캐나다 펌웨어 차량과 사용한 중동 펌웨어를 설명. 원래 차량의 세부 모델·AVN 모델·부품번호는 UNKNOWN. |
| 성공 범위 | 저자는 ADB 연결과 전체 Root 과정 성공을 기술한다. 기존 CROSS-01처럼 **저자 보고**와 제3자의 실차 검증을 구분하고, 실행 로그나 동일 국내 차량의 독립 재현으로 보지 않는다. |
| 시점 | 원 저자 후속 글 발행은 **2023-01-17**. 로컬 고정 gen5fw의 `git log -S 'Canadian firmware' -- README.md`에서 지역 사례가 commit `93e63d3`(2023-01-17 09:53:17 +02:00)에 추가된 것을 확인했다. 이는 **늦어도 공개 당시 보고되었다는 시점**이지 정확한 실차 성공 시각이 아니다. |
| 성공 SW·펌웨어·Android·kernel | 중동형의 정확한 SW·이미지 해시·당시 수집 파일은 미확인. 글의 Linux 3.1.10 및 TCC893X는 저자의 Tucson 분석 맥락이므로 Stinger에 자동 적용하지 않는다. Android 버전·커널도 성공 기기 기준 UNKNOWN. |
| 당시 출처 | README는 공식 Navigation Updater에서 차종 펌웨어를 얻는 일반 방법을 설명한다. 성공 사례의 구체적인 다운로드 이력·원본 링크·파일 해시는 확인되지 않았다. 현재 구버전 접근 가능성도 UNKNOWN. 제조사 배포 서버에는 요청하지 않았다. |
| 보유 자료 관계 | 기존 US Stinger `CK19.USA.SOP.V140.250506.STD_H`, EU Tucson `TLFL.EUR.SOP.V140.251023.STD_M`은 모두 해당 사례의 성공 버전으로 확인되지 않았다. 저자의 Tucson 분석 V126 역시 별도 사례다. [STG03-06](STG03_06_REPORT.md), [STG03-11](STG03_11_REPORT.md). |
| CAN V133 단서 | gen5fw `checksum.py`의 `CK19.CAN.0000.V133.221006`은 build-property 예시다. [Stinger Forum](https://stingerforum.org/threads/older-software-versions-stinger-gt-2018.29222/)의 Grump는 별도 캐나다 `CK19.CAN.SOP.V133.221006.STD_H` 및 2.11 GB DAUDIOPLUS 보유를 주장한다. 사용자 보관 주장이지 공개 다운로드·성공 사례 동일 파일 또는 전체 펌웨어라는 근거가 아니다. 두 표기는 다른 필드이고 같은 빌드의 증명도 아니다. |

프로젝트 사용자 본인이 ChatGPT의 도움을 받아 작성한 공식 외부 연구 문의 [Issue #37](https://github.com/rgerganov/gen5fw/issues/37)에 이미 성공 지역·버전 및 자료 출처가 질문돼 있다 (SUBMITTED; 답변 WAITING_FOR_RESPONSE). 2026-11-28 공개 화면의 Activity에는 답변이 표시되지 않았다. 화면 상태는 이후 달라질 수 있고 숨겨진 정보의 부재를 입증하지 않는다. [Discussion #19](https://github.com/rgerganov/gen5fw/discussions/19)는 다른 사용자의 Engineering APK 등 파일 차이를 보고하지만 성공 차량의 빌드를 입증하지 않으며 바이너리의 제공 경로도 확인되지 않았다. 중복 이슈를 만들지 않는다.

## 3. 국내 P0/P1 자료별 경로

`동일`은 CKCS.S5ALC.KR의 `CK_20MY.KOR.SOP.061.250114.STD_H` 및 대응 빌드가 출처로 확인되는 경우를 말한다. **공개 확인 안 됨**은 이번에 확인한 범위의 상태이지 파일이나 다른 제공자의 부재를 뜻하지 않는다. 제공자에게 직접 새로 차량에 접근하거나 SD를 읽도록 요청하지 않는다. 이미 합법적으로 보존한 자료 또는 공개 문서만 후보로 삼는다.

| 우선·자료 | 개별 공개 경로 / 제공 후보 | 파일·크기·해시 및 연구 가치 |
|---|---|---|
| P0 Engineering APK | 동일 국내 파일의 공개 URL 미확인. 국내 연구자의 **기존 보존 사본**이나 정당한 제공 가능성 문의가 후보. 비교용 [Tucson V126 저자 글](https://xakcop.com/post/hyundai-hack/)은 `HKMC_EngineerMode.apk`을 열거한다. | EU Tucson 사례 크기 **2,124,079 bytes**, 제공 SHA-256 미확인, 본체 미확보. APK가 국내 파일이 아님. manifest·권한·활동 및 ADB 설정 조사. |
| P0 대응 ODEX | 동일 국내 공개 URL 미확인. 같은 제공자에게 **같은 빌드의 짝**과 필요 framework를 문의. 위 Tucson 글에 `HKMC_EngineerMode.odex`가 나온다. | Tucson 사례 **1,630,136 bytes**, 제공 SHA-256·개별 다운로드 미확인. APK 단독보다 실제 코드 분석에 유용하며 동일 파일명만으로 동일 빌드라 볼 수 없다. |
| P0 updater | 국내 `HKMC_SwUpdate.apk/.odex`, `ImageFileCopy` 또는 실제 updater 본체의 공개 URL 미확인. [iGAS 저자 보고](https://github.com/atawi44/hyundai-igas-firmware-tools/blob/6396e8b8ea512533cf2b6c43587c89fb2a3c4982/FIRMWARE_ANALYSIS.md)의 국내 그랜저 V141은 비교용 보유 후보이지 Stinger 공개 본체가 아니다. | 국내 그랜저 `HYUNDAID.KOR.0000.V141.260114` system.ext4 약 **453 MB**는 저자 보고; 개별 updater 크기·SHA·제공 여부 UNKNOWN. LGK 처리·호출·검증 관계를 정적으로 조사. 전체 이미지 다운로드는 이번 범위 밖. |
| P0 `amossu` | 동일 국내 파일 또는 속성 기록의 공개 URL 미확인. [해외 연구](https://xakcop.com/post/hyundai-hack-2/)는 파일 존재와 권한을 보고하나 국내 동일성은 미확인. 보유자에게 우선 파일 대신 **존재·소유자·mode·보안정책과 빌드 식별 정보**를 문의. | 해외 저자 표본 37,216 bytes, 제공 SHA-256 미확인. 국내 크기·해시 UNKNOWN. 속성 기록만으로 실차 동작·권한 상승을 확정할 수 없다. |
| P1 `build.prop`·Android/kernel | 국내 동일 빌드의 공개 개별 자료 미확인. iGAS 보고서와 Tucson의 [공개 TEST](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/zip_password_calculator/build.prop.TEST)는 **다른 차량**의 비교 자료. | TEST는 기존 사본 289 bytes·SHA-256 `10173639d6ad9e8ad2c9b72d80f258ad89a670a04fa077f1d294caf8126c7d6e`; 원본 추출 여부 미확인. 국내 OS·ABI는 UNKNOWN. |
| P1 하드웨어 모델·부품번호 | [모비스 공개 OSS 검색](https://www.mobis.com/kr/tech/rnd.do)에 `STINGER (CK)` 및 `STINGER ME (CK)` 목록이 있다. 상세 결과는 현재 조회 화면에서 확인되지 않았다. 기존 제조사 문서·기존 보유 서비스 문서의 정확한 부품 대응이 우선. | 개별 소스 파일·릴리스·크기·해시 UNKNOWN. 차량명 목록은 해당 버전 소스 존재나 부품번호의 증거가 아니다. OSS에는 독점 APK가 포함되지 않을 수 있다. |
| P1 partition·Recovery | 일치하는 국내 공식 서비스/기존 백업의 공개 자료 미확인. gen5fw `partition.dat` 4,096 bytes의 저장소 예제는 특정 기기 원본이 아니다. | [기존 기록](STG03_09_REPORT.md)의 예제 SHA-256 `50970bc11dca68ec751a5303e8fa2de57a10b2eb8d8348dde7a00d1455731c59`. 국내 layout이나 복구 가능성을 입증하지 않는다. |
| P1 framework·native library | 국내 P0 바이너리 제공 시 **동일 빌드**의 odex 의존 framework·JNI를 필요한 범위로 요청. 이름·크기·SHA UNKNOWN. 해외 기존 JNI 분석은 후술. | APK 클래스·JNI·의존 관계의 정적 비교 가능. 다른 지역·버전은 비교용이지 직접 대체가 아니다. |

모든 후보는 출처 URL/제공자, 차량·지역·AVN 모델·SW, 파일명·바이트 수, 제공된 원본 해시·서명과 수집 시점을 확보 시 먼저 기록한다. 제공 해시와 자체 SHA-256을 비교하되 단순 일치와 제조사 진본 인증을 구분한다. 이 보고서의 신규 공개 결과는 **문서·가능한 보유자/검색 경로**이며 일치하는 P0 파일 본체나 새 펌웨어가 아니다. 원본 파일 크기·해시·중복 여부를 모르는 항목은 UNKNOWN으로 둔다. 다운로드 크기·파일 구성이 확인되지 않은 대용량 자료는 구체화 후 별도 사용자 승인 전 다운로드하지 않는다.

## 4. 기존 자료 재활용

- US Stinger V140의 userdata `packages.xml`에 Engineering/SwUpdate APK **등록**이 있지만 해당 앱·`amossu`·`adbd`·`build.prop` 등 독립 본체는 인벤토리에서 확인되지 않았다. 다른 파티션 또는 암호화 컨테이너 내부 부재는 증명하지 않는다. [STG03-06](STG03_06_REPORT.md).
- EU Tucson V140도 같은 앱 등록이 있지만 userdata에 본체가 없고, 외부 ZIP 내부 system/Recovery는 미확인이다. V126의 연구자가 본 APK와 동일성도 알 수 없다. 기존 외부 패키지 및 인벤토리는 식별·중복 비교 기준으로 재사용 가능하다. [STG03-11](STG03_11_REPORT.md).
- 미국형 Navi APK/JNI는 기존 [STG03-10](STG03_10_REPORT.md)의 내비 로드·복호화·서명 호출 비교에 유용하나 updater·Engineering·국내 Root 체인을 대체하지 않는다. 국내 SD의 `.ver`와 인벤토리는 파일 목록 비교용이며 내부 system 본체를 제공하지 않는다.
- 국내 그랜저 V141 iGAS는 저자의 시스템 추출 **보고**와 로컬 공개 분석 문서만 있으며 Stinger 본체나 파일 무결성의 근거가 아니다. 보존된 자료만으로 새 국내 권한 경로를 확인할 수 없으므로 기존 ENC/LGK 및 대용량 이미지를 다시 스캔하지 않았다.

## 5. 외부 문의 초안 — 발송하지 않음

기존 [자료 요청서](STG01_SUPPLEMENT_2026-11-28_C_REQUESTS.md)를 유지한다. 아래는 실제 공백에 맞춘 보충 초안이다. 개인정보·VIN·계정·개인 로그·미검증 해시를 공개하지 않고, 제공자가 기존에 보관하며 공유할 권한이 있는 자료만 문의한다. 실제 게시·발송은 사용자 명시 지시 이후.

**gen5fw 개발자 — 기존 Issue #37에 대한 선택적 후속 초안; 중복 게시 금지**

> Thank you for the Gen5 work. If known, could you clarify the exact model/part number and original Canadian and successful Middle East firmware versions for the 2020 Stinger report, and whether any version-identified stock Engineering APK/ODEX, updater, or `amossu` file attributes can be shared or referenced with provenance? I am doing offline comparison and am not requesting vehicle access or installation steps.

**KIA/Hyundai Android Modd — 초안**

> Does anyone have an authorized, already-preserved source for Korean Stinger Gen5 Standard `CK_20MY.KOR.SOP.061.250114.STD_H` stock Engineering APK and matching ODEX/framework, updater, or `amossu` presence and file attributes? A different Korean Gen5 version would be useful only for comparison. Please include model, region, SW version and provenance; no vehicle access or personal data is requested.

**Stinger Forum — 초안**

> For offline research, does anyone have a version-identified, lawfully shareable stock system component or public documentation for Korean 2020 Stinger Gen5 Standard? In particular, Engineering APK/ODEX or updater identification and non-sensitive build information would help. For the separately reported Canadian Stinger/Middle East Gen5 root case, is the exact successful firmware version documented? I am not seeking flashing instructions.

**국내 스팅어·AVN 연구자 — 초안**

> 국내 2020 스팅어 Gen5 Standard `CKCS.S5ALC.KR`, SW `CK_20MY.KOR.SOP.061.250114.STD_H`의 오프라인 연구를 하고 있습니다. 이미 보유하고 적법하게 공유할 수 있는 순정 Engineering APK와 짝 ODEX, updater 파일 또는 `amossu` 존재·소유권·mode 정보가 있을까요? 차종·지역·정확한 빌드·출처를 함께 확인하고 싶습니다. 실차·SD 접근이나 설치 방법은 요청하지 않습니다.

**국내 Gen5W 연구자 — 초안**

> For an offline cross-generation comparison, do you know an authorized public source or researcher with already-preserved Korean **Gen5 Standard** stock Engineering/update components or build-identified documentation? Gen5W material is useful as comparison only; I do not assume compatibility or ask anyone to test a vehicle.

## 6. 사용자 행동과 다음 작업 하나

1. **우선:** 이미 존재하는 [Issue #37](https://github.com/rgerganov/gen5fw/issues/37)의 답변을 기다리거나 사용자가 직접 공개 화면을 확인한다. 바로 새 이슈를 만들 필요는 없다.
2. 사용자가 원하면 위 초안을 검토해 대상 연구자·커뮤니티에 직접 문의하거나, 별도의 명시적 발송 지시를 줄 수 있다. 소스/앱 보유 여부와 파일 제공 권한을 먼저 확인한다.
3. 모비스 OSS 페이지에서 `STINGER (CK)` 상세 목록을 **사용자가 일반 브라우저로** 확인할 수 있다. 플랫폼·모델·릴리스·파일명·크기·공식 해시만 기록하며, 상세 항목이 보이지 않아도 소스 부재로 판단하지 않는다. 문의 양식 제출은 별도 사용자 선택이다. 실차·물리 SD 접근은 필요하지 않다.

**단일 다음 우선순위:** 기존 Issue #37 또는 적법한 자료 보유자로부터 동일 국내 빌드의 Engineering APK/짝 ODEX 또는 updater의 **존재·출처·제공 가능 여부**에 대한 답을 확보한다. 다른 버전은 비교 대상으로 표기한다. 현재 추가 공개 다운로드나 새 국내 파일 확보 경로가 확인되지 않아 반복 연구를 중단하고 WAITING_FOR_EVIDENCE를 유지한다.

## 7. 명령·안전·상태

로컬 `rg`, `cat`, `git log -S`로 기존 보고서와 고정 원본의 이력을 읽었고, 공개 웹 검색으로 위 논문·Issue·Discussion·공식 OSS 페이지·포럼을 조회했다. 제조사 **배포 서버**를 요청하지 않았고 NUDL도 실행·개발하지 않았다. 새 파일·펌웨어·APK 다운로드, 외부 연락, 기존 이미지 재분석, 물리 SD·실차·CAN/ECU 조작은 없다. 새 바이너리가 없어 파일 전후 해시 시험은 적용 대상이 없다. 제시한 기존 해시와 과거 검증은 기록 시점 기준이며 이번 작업의 전후 해시가 아니다.

STG01-CROSS-01 완료 승인, NUDL CLOSED_WITH_LIMITATIONS, 기존 국내 자료 반복 분석 PAUSED, 외부 자료 WAITING_FOR_EVIDENCE, 국내 Root 적용성 UNVERIFIED/BLOCKED, 실차 ADB·Root NO_GO, Milestone 1 미달성을 유지한다. STG03~05의 기존 승인 상태를 변경하지 않는다. 이 보고는 추가 자료 경로 조사 및 초안 작성의 완료를 뜻하며 P0 파일 확보 또는 실차 안전성 검증 완료를 뜻하지 않는다.

## 8. 리뷰 승인 및 외부 증거 대기

STG01-CROSS-01과 STG01-CROSS-02는 **APPROVED**, 신규 시스템 자료 확보는 **INCOMPLETE**다. 해외 성공 사례는 원래 캐나다 펌웨어 차량에 중동 펌웨어를 사용한 ADB 및 전체 Root의 저자 보고이며 2023-01-17 공개 기록에 포함된다. 정확한 성공 날짜·SW 버전·펌웨어 해시·AVN 부품번호는 미확인이다. **중동 펌웨어가 Root에 필수였는지, 국내 순정 펌웨어에서 같은 방식이 동작하는지 확인된 증거가 없다.**

향후 질문은 중동 펌웨어 선택 이유와 필수성, 캐나다 순정에서의 검증 여부, 지역·버전 중 차이를 결정하는 요인, 성공 펌웨어와 기존 미국 Stinger·유럽 Tucson 자료의 공통점이다. 현재 답을 확정하지 않는다.

**P0:** 성공 당시 중동 SW·AVN 모델과 중동 펌웨어 사용 이유, 국내 동일 빌드 Engineering APK·대응 ODEX, 국내 순정 updater, 국내 amossu 존재·속성. **P1:** 성공 당시 중동 순정 원본과 캐나다 비교 펌웨어, 국내 build.prop·시스템 정보, Recovery 및 내장 저장소 복구 자료. 해외 펌웨어는 PC 정적 비교용이며 국내 차량에 설치하지 않는다.

[Issue #37](https://github.com/rgerganov/gen5fw/issues/37)은 프로젝트 사용자가 ChatGPT의 도움으로 직접 제출한 공식 연구 문의다. 상태는 **SUBMITTED / WAITING_FOR_RESPONSE**. 기존 질문을 반복 게시하거나 새 이슈를 만들지 않는다. 중동 펌웨어 사용 이유는 기존 문의에 포함되지 않은 후속 질문 후보로만 기록한다. 정기 답변 모니터링은 ChatGPT 측 담당 예정이며 등록 완료 여부는 확인되지 않았다. Codex는 모니터링 도구·polling・cron·예약 작업을 만들지 않고 사용자 승인 없는 외부 연락을 하지 않는다.

사용자가 외부 답변 또는 자료를 전달하면 ① 원문·작성자·날짜·URL 기록 ② 저자 직접 확인과 제3자 의견 구분 ③ 사실·추론·미검증 분리 ④ 기존 연구와 대조 ⑤ 국내 baseline 적용성 평가 ⑥ 기존 결론 변경 필요성 검토 ⑦ 자료 출처·지역·모델·SW·무결성 확인 ⑧ 해결할 질문 특정 ⑨ 최소 후속 작업·검증 조건 제안 ⑩ 사용자 리뷰·승인 후 작업 시작 순서로 처리한다. 답변이나 중동 성공 조건 확인만으로 실차 접근을 승인하지 않는다.

유의미한 Issue 답변, 성공 버전·중동 사용 이유·성공 조건, 국내 Engineering APK/ODEX·updater·amossu·시스템 자료, 동일 플랫폼의 검증 가능한 백업·복구 사례, 기존 결론을 변경할 신규 공개 연구 또는 사용자의 명시적 후속 요청이 있을 때 재개를 검토한다. 먼저 연구 가치를 평가하고 필요한 작업만 제안한다. 신규 근거 없이 반복 분석이나 작업 ID 생성을 하지 않는다.

상태: 외부 자료 확보 WAITING_FOR_EVIDENCE, NUDL CLOSED_WITH_LIMITATIONS, 기존 국내 자료 반복 분석 PAUSED, 국내 Root 적용 가능성 UNVERIFIED/BLOCKED, 실차 ADB·Root NO_GO, Milestone 1 미달성. STG03·STG04 완료 승인 및 STG05 조사 완료 승인을 유지하며 STG05의 실제 백업·복구 가능성은 미검증이다.
