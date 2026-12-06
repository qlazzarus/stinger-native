# EXP-20261206-15 — 해외 내비게이션 JNI 구현 보유 범위

1. **작업 ID:** EXP-20261206-15 `COMPLETED_WITH_LIMITATIONS`, 사용자 리뷰 전.
2. **목적:** 해외 APK의 `nativeGetCarInfo` 연결·구현 보유 여부와 서비스 접근에 관한 정적 증거 범위를 확인한다.
3. **수행:** 기존 JADX·Smali 로더·서비스 결과, APK 내 라이브러리 목록, Mac과 BC250 기존 파일명을 검토하고 보유 ELF 동적 심볼을 읽었다. AES·업데이트 경로 재분석, 대상 바이너리 실행 및 실차 시험은 하지 않았다.
4. **변경:** 본 보고서, 인계 문서 및 Git 제외 질문 초안. 원본과 기존 증거는 변경하지 않았다.
5. **명령:** `rg --files`, `rg`, `find`, `unzip -l`, 기존 소스 읽기 및 Python `struct` ELF32 동적 심볼 선택 조회. 로컬 llvm-readelf 시도는 완료되지 않아 중단했으며 그 결과를 사용하지 않았다. `git diff --check`와 링크·Git 제외 검사를 수행했다.
6. **검증:** APK 내 제공되는 두 ELF 중 `libUSBEncdecjni.so`의 동적 심볼 378개와 `libgnustl_shared.so`의 4,252개를 열거했다. 두 파일 모두 `Java_com_mnsoft_navi_NativeCall_nativeGetCarInfo` 이름의 동적 심볼은 관찰되지 않았다. 전자는 `JNI_OnLoad` 심볼을 가진다. 이는 동적 등록이나 타 라이브러리에서의 구현 부재를 증명하지 않는다. 로컬 및 BC250의 점검 대상 디렉터리에서 `libExSLAndroidJNI.so`·`libExSLNavi.so` 평문 파일명을 발견하지 못했다. 다른 위치·암호화 자료 내부까지의 부재 증명은 아니다.
7. **확인된 사실:**
   - Java/Smali의 `nativeGetCarInfo()[D` 선언 및 호출은 [EXP-14](EXP-20261206-14_NAVIGATION_IPC_VERIFICATION.md)에서 확인됐다. `NaviLoading`은 다른 두 이름의 라이브러리 로딩·요청 경로를 포함하나 특정 native 메서드의 연결이나 로딩 성공을 증명하지 않는다. 해당 구현 본체·반환 배열의 의미·의존 서비스는 `UNKNOWN`이다.
   - service의 `exported=true`, 서비스·application 수준의 permission 속성 미관찰과 선택 메서드의 명시적 caller 권한 검사 미관찰은 APK 사본에서의 정적 범위다. `Parcel.enforceInterface`는 Binder 토큰 검사다. 간접 검사·다른 코드·OEM 시스템 정책·실제 호출은 평가하지 못해 일반 앱의 접근 허용을 확정하지 않는다.
8. **추론:** 로더가 참조하는 미확보 라이브러리들이 추가 분석 후보이나 `nativeGetCarInfo`를 구현한다고 추정하지 않는다. 해외 MOBIS APK 결과는 국내 LGE 구현이 아니다.
9. **미검증:** JNI 연결·native 구현·차량 정보 필드와 실제 전달, OEM 서비스 권한, 국내 설치·서명·런처, 독립 복구. 연구자 자료의 비공개 세부는 본문에 넣지 않는다.
10. **위험·제약:** 앱·ELF를 실행하지 않았으며 실차 설치·ADB·Root·펌웨어 변경과 CAN 송신은 NO_GO다. `JNI_OnLoad` 존재나 심볼 미관찰만으로 런타임 연결 여부를 결론내리지 않는다.
11. **완료:** 현재 보유 파일과 선택 심볼 범위에서 native 본체 미확보·JNI 연결 미확인을 확인했다. `MOBIS_NAVIGATION_IPC_STATIC_RESEARCH: CLOSED_WITH_LIMITATIONS` 및 `MOBIS_NAVIGATION_JNI_RESEARCH: CLOSED_WITH_LIMITATIONS`를 제안한다. 새 라이브러리나 구체적인 새 질문이 생기면 재평가할 수 있다. K3 텍스트 협력은 `AVAILABLE_REPORTED`, 국내 앱 설치 연구·독립 복구는 미검증 유지.
12. **다음 작업:** 사용자가 연구자에게 전달할 수 있도록 Git 제외 질문 초안을 정리했다. 추가 바이너리·인증 정보·키·우회 방법·신규 실차 시험이나 추출은 요청하지 않았고 외부 연락도 하지 않았다.
