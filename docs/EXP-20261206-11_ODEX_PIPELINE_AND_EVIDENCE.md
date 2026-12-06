# EXP-20261206-11 — API 17 ODEX 변환 및 독립 자료 조사

1. **작업 ID:** EXP-20261206-11, `COMPLETED_WITH_LIMITATIONS`, 사용자 리뷰 전. EXP-20261206-10은 `APPROVED_WITH_LIMITATIONS`.
2. **목적:** 범용 API 17에서 ODEX→smali→DEX→Java 분석 경로와 복잡한 시스템 서비스 표본을 실제 검증하고, 미분석 진단 자료와 독립 비교 자료의 기여도를 평가한다.
3. **수행:** 기존 Git 제외 API 17 표본과 도구를 재사용했다. 기존 진단 아카이브의 제외 항목에 한정해 확인했다. 공개 제3자 비교 자료를 조사했다. 신규 실차 시험, 접근 제어 우회, APK 빌드 및 에뮬레이터 실행은 없다.
4. **변경:** 이 보고서, 인계 문서. 새 분석 사본과 결과는 Git 제외 `analysis/EXP-20261206-11/`에 보존했다. 원본 표본은 변경하지 않았다.
5. **명령:** `java ... org.jf.baksmali.Main deodex -a 17 -d <fixture> -o <smali> services.odex`; `java -cp <jadx-all.jar> com.android.tools.smali.smali.Main assemble --api 17 --output <dex> <smali>`; 격리 `user.home`의 `jadx --no-res`와 `--single-class`; `file`, `shasum`, `rg`, Python `tarfile`, `debugfs -R stat`, `git diff --check`. `analysis/EXP-20261206-11/SHA256SUMS.txt`에 11개 입력 ODEX와 2개 출력 DEX의 해시를 기록했다.
6. **시험 결과:**
   - 기존 `am.odex` deodex 결과를 JADX 1.5.7에 포함된 smali assembler로 DEX 035로 조립했고 JADX가 Java 형태를 출력했다. `Am.InstrumentationWatcher.instrumentationFinished`의 `Bundle.getString` 호출을 확인했다. 직접 ODEX를 JADX에 넣어 실패한 EXP-10 결과와 별개의 경로다.
   - 범용 이미지에서 `services`, `framework`, `android.policy`의 JAR 및 ODEX 존재를 읽기 전용으로 확인했다. `services.odex`는 baksmali 2.5.2/API 17로 deodex하여 884개 smali 클래스가 나왔고, DEX 035로 조립한 후 JADX 단일 클래스 모드로 `PackageManagerService` Java 형태를 얻었다. `installPackage`, `deletePackage`와 설치 권한 검사 호출이 출력된다. 다만 해당 Java 출력의 3개 메서드는 JADX가 복원하지 못했다고 명시했다. 종료 코드 0은 모든 메서드의 정확성 보증이 아니다.
   - smali `ServerThread`의 `ActivityManagerService.main`과 `PackageManagerService.main` 호출, 각 서비스의 주요 메서드 명칭을 기존 AOSP 4.2.2 소스와 대조했다. 설치 검사도 소스의 `INSTALL_PACKAGES` 검사와 대응한다. 이는 선택 표본 비교이며 전체 의미 동등성이나 OEM 동작 검증은 아니다.
   - 핵심 SHA-256: 입력 `am.odex` `a10d0df8d4a6ddc24b25240a74dd9f764b6f0a2499e5e12901085a577a67a316`, 입력 `services.odex` `99c52075fa5535007caf443e1a22efe44554aba90c4459114cd9fcc253faac69`; 출력 `am.dex` `af27203967e445b739290c2112a5428637ffd3a8a1a0d871e309df2a81ba0234`, `services.dex` `26a417012f4f223fcc9036a8cc3c1b041245b2fdd3d6e8435ef699d0dc0dfc03`.
   - 종전 `core-junit.odex` 누락 실패와 동일 이미지 의존성 제공 후 성공을 구분한다. OEM에는 해당 빌드의 APK/JAR·ODEX 짝, 정확한 boot classpath 및 OEM 확장 프레임워크가 추가로 필요할 수 있다. 의존성 이름이 같아도 버전·순서가 다르면 올바른 복원은 보장되지 않는다.
7. **확인된 사실:**
   - 기존 범용 이미지의 SDK 메타데이터는 Android SDK Platform 4.2.2, API 17, revision 6, `armeabi-v7a`다. 원 다운로드 경로, 이미지 원본의 배포 라이선스 및 재배포 권한은 별도 확인되지 않았다. 사본과 파생물은 Git 제외 상태다.
   - 종전 제외 항목 중 회전 `trace_log` 4개는 기존 APP02에서 이미 조사했다. 나머지 `mofgen2` 회전 로그 3개만 패키지·APK·ODEX·framework·launcher 등 넓은 분류 기준으로 선별했고 관련 항목은 나오지 않았다. 이것은 제한된 범위의 부재 관측이지 시스템 전체의 부재 증거가 아니다. 종전 작은 ZIP은 EXP-10에서 이미 확인했고 PCM은 관련성이 낮아 재분석하지 않았다. 과거 압축 실패 2건은 `NOT_REPRODUCED`; 원인은 추정하지 않는다.
   - [제3자 판매 목록](https://bazadampov.ru/dampy-shtatnyh-golovnyh-ustrojstv/lan6120ekjf-aruskp5-96560-d4785wk-kia-optima)은 러시아형 K5 JF PE의 `LAN6120EKJF`, `JF_PE_RUS.SOP.003.10.180205.STD_M`, LGE·TCC8931·Android 4.2.2 및 eMMC 덤프를 보고한다. **정정:** [기존 조사](STG02_STD5_LGE_OSS_DISCOVERY_REPORT.md)에서 이미 확인한 비교 후보의 재확인이며 신규 발견이 아니다. `THIRD_PARTY_REPORTED`: 유료 목록 존재만 확인했으며 파일, 진본성, 공유·분석 권리, 국내 동일성은 확인하지 않았다. 구매·연락은 하지 않았다.
   - [AVN 포렌식 논문](https://www.mdpi.com/2076-3417/13/10/6176)은 비교 시스템과 분석 과정을 공개하지만 이번 조사에서 재사용 가능한 OEM 시스템 이미지나 Framework 배포는 확인하지 못했다. LGK 공개 포맷·파서·직접 구현의 새로운 근거도 확보하지 못해 기존 판정 유지.
8. **추론 및 가설:** 샘플 변환의 성공은 향후 적법하게 수령한 OEM 파일에 대한 최소 분석 경로가 준비됐다는 증거다. 같은 경로가 모든 OEM ODEX에 성공하거나 결과가 완전하다는 뜻은 아니다. 러시아형 JF PE는 독립 비교 후보이지만 국내 Stinger와의 호환성은 불명이다.
9. **미검증:** 국내 APK 설치·서명·런처·ADB, OEM 구현 및 실제 차량 실행; OEM 파일 전체의 deodex 성공률; 모든 바이트코드·Java의 의미 정확성; 국내 독립 복구와 LGK 형식. 이미지의 정확한 원 배포 라이선스도 미확인이다.
10. **위험 및 제약:** 소스·DEX 변환본은 실행 시험을 하지 않았다. 사용자 데이터와 원본은 보존했고 비공개 자료는 공개하지 않았다. 실차 설치·ADB·Root·펌웨어 변경은 NO_GO이며 제조사 서버 접근, 외부 연락, 유료 구매도 하지 않았다.
11. **완료 조건:** 범용 소형 및 시스템 ODEX의 DEX·Java 변환은 표본 수준 성공; OEM 및 실제 설치·실행 여부는 미충족. 신규 국내 설치 정책 증거는 없고 LGE 시스템 파일 확보도 없다. 독립 비교 자료의 존재만 확인했다.
12. **다음 작업:** 신규 공개 구현이나 적법하게 공유된 비교 파일이 생기면 출처·권리·빌드·원경로·크기·해시를 확인하고 OEM 의존성과 정책을 정적 분석한다. 독립 공개 자료 탐색은 계속 가능하되 같은 표본의 도구 시험이나 기존 로그 검색은 신규 질문 없이 반복하지 않는다. 국내 결론에는 동일 빌드 구성요소 또는 직접적으로 동등성을 입증하는 자료가 필요하다.
