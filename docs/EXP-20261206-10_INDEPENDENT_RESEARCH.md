# EXP-20261206-10 — 독립 자료 및 API 17 ODEX 연구

1. **작업 ID:** EXP-20261206-10. 상태 `COMPLETED_WITH_LIMITATIONS`; 사용자 리뷰 전. EXP-20261206-09는 사용자 지시에 따라 `APPROVED_WITH_LIMITATIONS`다.
2. **목적:** K3 GT 바이너리 없이 국내 APK 실행 연구의 자료 공백과 분석 준비도를 줄인다.
3. **수행:** 기존 분석 범위와 국내 진단 아카이브의 제외 멤버를 확인하고, 공개 비교 자료를 검토했다. 기존 범용 API 17 이미지에서 분석 사본을 얻어 실제 ODEX를 분석했다. 국내 LGK 동일 통계·문자열 검색은 반복하지 않았다.
4. **변경:** 이 보고서와 인계 문서. Git 제외 `analysis/EXP-20261206-10/`에는 범용 이미지의 표본·의존성과 도구 출력이 있다. 기존 증거 원본은 변경하지 않았다.
5. **명령:** `rg`, `find`, Python `tarfile`·`gzip`·`zipfile`, `file`, `xxd`, `shasum -a 256`, 읽기 전용 `debugfs -R` 및 SSH 전송, `java ... org.jf.baksmali.Main disassemble/deodex`, JADX, `git diff --check`. 원격 추출은 새 임시 디렉터리를 사용한 후 삭제했고 기존 이미지에는 쓰지 않았다.
6. **시험:**
   - 기존 격리 환경 이미지의 `build.prop`: Android 4.2.2, API 17, `generic/sdk/generic:4.2.2/JB_MR1.1/4875371:eng/test-keys`. 이는 OEM 차량 이미지가 아니다. 기존 이미지의 출처와 경로는 [이전 기록](EXP-20261203-01_REPORT.md)에 있다. 이번에 원 다운로드 파일의 배포 라이선스 및 해시는 독립 재검증하지 않았다.
   - `am.odex` 45,472 bytes, SHA-256 `a10d0df8d4a6ddc24b25240a74dd9f764b6f0a2499e5e12901085a577a67a316`, `dey\n036` 형식. baksmali 2.5.2/API 17 disassemble로 6개 클래스와 메서드를 추출했으나 quick 명령은 미해결 상태로 남았다. 의존성 없는 deodex는 `core-junit.odex` 누락으로 실패했다. 표본에 기록된 10개 boot classpath ODEX를 동일 이미지에서 갖춘 뒤 deodex 종료 코드 0, 6개 클래스 출력 및 한 `Bundle.getString` 호출 복원을 확인했다. 일부 사례 확인이지 모든 명령의 의미·정확성이나 OEM 분석 성공 검증은 아니다. 전체 입력 해시는 Git 제외 작업 디렉터리에서 재계산 가능하다.
   - JADX 1.5.7은 기존 호스트 설정 경로 생성이 샌드박스에서 거부되어 격리 `user.home`으로 재시도했으나 ODEX에 대해 `No classes for decompile`을 반환했다. 이 버전·표본에서의 결과이며 JADX 일반의 모든 ODEX 지원 여부는 뜻하지 않는다. Ghidra 디컴파일은 이번에 시험하지 않았다.
   - 진단 tar 제외 항목 21개는 음성 PCM 10개, 회전 로그 7개, ZIP 1개, 확장자 없는 파일 3개다. ZIP은 무결성 검사를 통과하고 79바이트 설정 변경 기록 한 개만 포함했으며 설치 구성요소는 아니다. 회전 로그의 추가 내용은 미분석으로 남으며 설치 정책 관련성은 미확인이다. 기존 문서의 압축 실패 2건과 현재 보존된 `final_metrics.json`/`deep_scan_report.json`의 실패 카운트 부재는 일치하지 않는다. 512 KiB 이하 gzip 후보 재검사에서도 실패를 재현하지 못했으므로 과거 2건의 원인이나 해소를 단정하지 않는다.
7. **확인된 사실:**
   - [LGE Ceed JD 장치 판매 자료](https://bazadampov.ru/dampy-shtatnyh-golovnyh-ustrojstv/lan6002ekjd-kia-ceed-aeu1k-kia-ceed-jd)는 LAN6002EKJD의 TCC8931, Android 4.2.2, `koecn`, `TCC893X_EVM`, JDQ39 및 eMMC 이미지를 기재한다. 판매자는 기록된 칩을 다른 장치에 설치해 확인했다고 주장한다. `THIRD_PARTY_REPORTED`; 독립 검증, 정확한 복구 범위, 라이선스 및 국내 Stinger 동등성은 미확인. 유료 자료는 확보하지 않았다.
   - [Sportage LAN5000EKQL 보고](https://remont-aud.net/forum/11-125327-1)는 Windows CE/i.MX6 부트 로그를 제시한다. 차종이나 LG 표기만으로 Android TCC893x Gen5 비교군으로 분류할 수 없다.
   - [Gen5W 제3자 연구](https://github.com/cantcs/HKG_Gen5W_ReverseEngineer)는 그 연구 대상의 업데이트 구조를 기술한다. Gen5W와 국내 STD5-LGE LGK의 포맷 동일성 근거는 아니다. 국내 LGK 파서나 처리기 구현의 새 직접 근거는 확보하지 못했다. `CLOSED_WITH_LIMITATIONS` 유지.
8. **추론:** 동일 이미지 의존성을 보유하면 API 17 OEM ODEX 정적 분석의 출발점은 마련된다. K3 목록상의 파일명은 자료 존재에 대한 보고이며, 권한·코드·국내 동일성을 뜻하지 않는다. 공개 eMMC 판매 주장은 비교 장치의 복원 가능성에 관한 제한적 간접 근거다.
9. **미검증:** 국내 OEM 설치·서명·런처·ADB, 국내 APK 최초 설치와 실행, LGK 내부 형식 및 독립 복구. K3 바이너리와 동일 빌드 Stinger 자료는 미확보. 21개 제외 항목 가운데 회전 로그 내용과 과거 압축 실패 이력은 해결되지 않았다.
10. **위험·제약:** 비교 자료의 지역·세대·SW 차이 및 상업적 이해관계. 기존 OEM 자료와 차량에 손대지 않았으며 실차 설치·ADB·Root·펌웨어 변경은 NO_GO다. 제조사 서버 접근, 구매, 외부 연락도 하지 않았다.
11. **완료 조건:** 독립적 신규 표본 분석과 공개 비교 근거 확인은 완료, OEM 설치 경로·동일 빌드 자료·독립 복구 검증은 미충족. 공개 비교 시스템 파일은 확보하지 못했다. 일반 이미지 표본 라이선스의 정확한 원문과 재배포 권한도 미확인이다.
12. **다음 작업:** 신규 공개 증거를 독립적으로 계속 찾되 기존 분석을 반복하지 않는다. 실제 K3 자료가 합법적으로 수령되면 출처·공유 범위·빌드·원경로·크기·SHA-256 확인 후 대상 APK/ODEX 짝, 동일 빌드 boot classpath, framework 및 OEM 의존성을 우선 확인한다. 국내 정책 확정에는 국내 동일 빌드 구성요소 또는 직접적인 동등 증거가 필요하다.
