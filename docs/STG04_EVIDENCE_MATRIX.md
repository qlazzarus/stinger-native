# STG04 근거 매트릭스 — 국내 Baseline 적용성

2026-11-28 기준. 대상은 사용자 제공 2020 Stinger `CKCS.S5ALC.KR`, `CK_20MY.KOR.SOP.061.250114.STD_H`; [전체 Baseline](BASELINE.md). 원본 SD와 실차 내장 시스템의 동일성은 미확인이다. 상태는 **각 행의 주장에 한정**한다: CONFIRMED=명시한 출처·관찰 범위에서 확인; SUPPORTED_HYPOTHESIS=근거 있으나 연결 미검증; NO_EVIDENCE=기록된 검색 범위 내 직접 근거 미발견; CONTRADICTED=명시한 동일성 주장과 증거가 충돌; UNKNOWN=판단할 자료 부족. 부재를 전역 부정으로 취급하지 않는다.

| 전제·주장 | 상태 | 근거와 적용 한계 | 필요한 추가 증거 |
|---|---|---|---|
| 사용자 제공 국내 모델·SW·Gen5 Standard 표기 | CONFIRMED | [Baseline](BASELINE.md)은 사용자의 이전 실차 화면 확인값. 현재 차량·SD와 독립 재검증은 하지 않음. | 현 상태를 확인할 별도 승인된 자료 |
| 국내 실차의 Android·Linux/ABI가 해외 연구와 동일 | UNKNOWN | US APK는 ARM ELF·Android DEX, EU/US userdata는 EXT4로 분석. 국내 내장 system 미확보. | 국내 system/build 정보·바이너리 및 출처 |
| 확보된 국내·해외 주요 독립 컨테이너의 이름과 형식이 동일 | CONTRADICTED | 국내 보존 SD에 독립 `upgrade.lgk`, US/EU 외부에는 `update_package.zip`. 내부 구현이 절대 같지 않다는 뜻은 아님. [통합](STG03_FINAL_REPORT.md) | 국내 LGK 처리 코드 및 컨테이너 내부 자료 |
| EU V140이 공개 Tucson V126 연구와 같은 펌웨어 | CONTRADICTED | 확보 `TLFL.EUR.SOP.V140.251023.STD_M`, [저자 분석](https://xakcop.com/post/hyundai-hack/)은 `TLFL.EUR.SOP.V126.220421.STD_M`. 개별 동일 바이너리의 부재를 뜻하지 않음. | 해당 V126 원본 및 해시 |
| gen5fw가 국내 LGK를 직접 처리 | NO_EVIDENCE | 고정 커밋의 검토된 소스에서 LGK 직접 입력 경로 미발견. 미국 **PARTIALLY_COMPATIBLE은 외부 ZIP/항목명 수준**, EU도 유사 외부 구조만 확인. [호환성](UPSTREAM_COMPATIBILITY.md) | 버전 식별 LGK 파서·제조사 코드 |
| 국내 업데이트의 서명·인증·무결성 검사 | UNKNOWN | Tucson 저자는 자기 샘플의 OTA 서명 검사를 기술, US/EU 내부 암호화·미확보. | 국내 업데이트 코드, 인증 체인, 버전 식별 자료 |
| 국내 ENC와 US 처리 경로 관련 | SUPPORTED_HYPOTHESIS | KR·US prefix 공통, US/EU 각 대응 파일 SHA-256 동일, KR 대응 파일은 다름. US APK에 `.enc`→`.so` 경로. 국내 앱 미확보. | 국내 앱·Native 코드와 인자·형식 검증 |
| 국내 Engineering Mode 앱·기능 | UNKNOWN | US/EU userdata `packages.xml` 등록 기록은 각 패키지 내부 자료이지 국내 실차 앱 본체가 아님. | 국내 버전의 APK/ODEX 및 인증·기능 근거 |
| Engineering과 Dealer 명칭의 구분 | CONFIRMED | [기아 2019 K900 서비스 공지](https://static.nhtsa.gov/odi/tsbs/2019/MC-10160619-0001.pdf)는 Dealer Mode 절차를 말하지만 화면에는 Engineering Mode 표기도 나온다. 특정 예시가 용어·권한의 보편적 관계를 정의하지 않음. | 대상 국내 SW의 공식 매뉴얼·메뉴 기능 |
| 국내 ADB 지원·인증·상태 | UNKNOWN | US userdata에 `adb_enabled` 키 이름만 있으며 값은 미조회. 타차종 성공 사례는 수정 전후 차이·국내 동일성 미확인. | 국내 해당 버전의 system·adbd·설정·인증 자료 |
| 국내 Recovery·부팅 불능 복구 | UNKNOWN | 공개 해외 연구자는 다른 장치의 recovery 경로를 서술. 국내 이미지·재현·성공 기록 없음. | 국내 모델·SW별 공식 절차와 실제 동등 환경 검증 |
| SD RAW가 eMMC 전체 백업 | CONTRADICTED | RAW는 SD 장치 이미지이며 별도 내장 eMMC 전체를 확보했다는 기록 없음. 내장 저장 영역을 포함한다고 볼 수 없다. | 별도 내장 저장소 영역 정의와 검증된 백업 |
| Stinger 성공 SW가 `CK19.CAN.0000.V133.221006` | NO_EVIDENCE | 이 문자열은 gen5fw `checksum.py` 주석의 예제이며 성공 버전이라고 확인되지 않음. [03-09](STG03_09_REPORT.md) | 연구자 답변 또는 버전·해시가 있는 직접 기록 |
| Stinger 2020 해외 사례의 ADB/Root 연구 성공 보고 | CONFIRMED | [연구자 글](https://xakcop.com/post/hyundai-hack-2/) 및 [gen5fw](https://github.com/rgerganov/gen5fw)는 다른 지역 펌웨어·수정 과정 이후 결과를 보고. 독립 재현·국내 성공은 아님. | 정확한 성공 기기·SW·이미지·전제 |
| 공식 진단에서 AVN 전체 덤프·복구 제공 | UNKNOWN | [기아 Auto Q](https://members.kia.com/kr/view/qnet/asn_prct/qnet_asn_prct_index.do)는 정비 접점만 확인. [표준형 Gen5 UVO 설명서](https://ownersmanual.kia.com/ivi/STD_GEN5/AVNT/KOR/Korean/introductionofuvoservice.html)의 차량 진단은 주로 엔진·변속 경고 1차 진단이며 AVN 덤프를 의미하지 않음. | 대상 SW·고장 상태별 서비스 답변, 비용, 쓰기·업데이트 범위 |

## 선행 문서 출처 정정
STG03-03에서 기아의 Dealer/Engineering 별도 화면 예시로 표기한 [NHTSA 문서](https://static.nhtsa.gov/odi/tsbs/2022/MC-10210122-0001.pdf)는 **미쓰비시 Outlander** 서비스 공지다. 국내 기아 근거가 아니며 오류를 원 문서에도 정정했다. 기아 K900 공지는 다른 차종·연식이고 해당 국내 Stinger 적용을 입증하지 않는다. 어떤 메뉴 진입 동작도 수행하거나 제안하지 않는다.
