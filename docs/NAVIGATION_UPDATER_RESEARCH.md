# Navigation Updater 환경 조사

조사일 2026-11-27. 사용자 제공 사실: 설치 완료. 본 세션에서 설치 프로그램이나 앱은 실행하지 않았다.

- 공식 경로: [기아 국내 업데이트 사이트](https://update.kia.com/KR/KO/Main) → 인포테인먼트 이용 안내 → 내 차 맞춤 업데이트 조회. [공식 안내](https://update.kia.com/KR/KO/updateGuide/OsC7sO)는 운영체제용 프로그램과 사용자 저장 위치 선택을 설명한다. 한국 페이지의 설치 파일 직접 URL은 확인하지 못했다. 다른 지역의 [공식 설치 안내](https://update.kia.com/RU/KO/updateGuide/01)는 For Mac을 표시하나 국내 배포 파일과 동일한지는 UNKNOWN.
- 설치된 `/Applications/Navigation Updater.app`: 버전 `261.119.0.217`, bundle `com.hyundai.update`, Mach-O `x86_64` 전용. Apple silicon에서 Intel 앱은 [Rosetta](https://support.apple.com/en-us/102527)가 필요하다. Rosetta 설치 영수증 `com.apple.pkg.RosettaUpdateAuto` 및 시스템 디렉터리를 확인했으나 실제 앱 동작은 검증하지 않았다. macOS 26.5.2 ARM64에서 정상 구동 및 제조사의 해당 조합 공식 지원은 UNKNOWN.
- 권한 확장 환경의 `codesign --verify --deep --strict`는 앱 번들 종료 0. `codesign -dv`의 인증서 이름은 `Developer ID Application: Hyundai Autoever Corp. (T3GEGFELBD)`. 서명 유효성은 코드 서명 무결성 결과이며 안전성 또는 다운로드 경로의 출처를 독립 증명하지 않는다. 최초 샌드박스의 동일 앱 검증은 실패(1, Authority unavailable); 권한 확장 후 통과했으며 초기 오류의 정확한 원인은 UNKNOWN이다.
- 최초 조회 때 `LOCAL_BACKUP_DIR/NavigationUpdaterInstaller_013.zip` 크기 194,461,664 bytes(약 185.5 MiB), 옆 설치 앱 버전 2.2.6.7, x86_64, 동일 발급자 서명 및 deep strict 검사 0을 확인했다. 나중 조회에서는 둘이 해당 경로에 보이지 않아 현재 위치는 UNKNOWN이며 삭제·이동은 하지 않았다. 이 ZIP의 실제 다운로드 URL 및 이것이 현재 공식 최신 파일인지 검증하지 못했다.
- 프로그램 관리 디렉터리는 `LOCAL_ARTIFACT_DIR/Navigation Updater/`, 설정은 `LOCAL_ARTIFACT_DIR/Updater-settings/`. `nau.ini`의 `storagefolder`는 조회 당시 `LOCAL_BACKUP_DIR`, 폴더는 존재하지 않았다. 이것이 현재 설치 설정값이라는 사실만 확인했으며 향후 GUI에서의 실제 출력·임시·캐시·로그 위치는 UNKNOWN. 기존 인증정보 값은 수집하지 않았다. 설치 관리 로그 `LOCAL_ARTIFACT_DIR/Navigation Updater/InstallationLog.txt`는 존재하나 내용 미검토. 사용자 데이터 및 로그를 변경하지 않았다.
- 공식 가이드는 저장 위치 선택을 안내한다. 임의 로컬 경로 또는 네트워크 경로 허용 여부, 압축 원본·추출본·임시 파일의 실제 위치와 최대 용량, 모델별 낱개 파일 다운로드는 미확인이다. 향후 GUI에서는 원본 SD를 연결하지 않고 모델 선택 후 **다운로드 시작 전** 크기·대상·선택 가능한 경로·자동 진행 여부를 확인한다. 프로그램 실행에 따른 일반 설정·로그 및 네트워크 접근이 가능하므로 사전 승인 필요. 자동 업데이트·포맷·삭제·대용량 다운로드 화면이 나타나면 중단한다.
