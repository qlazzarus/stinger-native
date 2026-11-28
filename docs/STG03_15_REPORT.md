# STG03-15 — 해외 Navi 앱의 라이브러리 로딩 경로

> APPROVED / COMPLETED_WITH_LIMITATIONS. 구현 세부 사항은 로컬 전용 보존 기록에 남겼다. Detailed supporting evidence is retained locally and is not distributed with this repository. 공개 범위 조정은 연구 결과의 철회가 아니다.

해외 US Navi APK `HKMC_Navi_GEN5_MOBIS_ExSL.apk`는 939,572 bytes이고 기존 SHA-256 기록은 `0b99fc50219e7b1a97c972bd03f37ccc4d58a2f3e2a2adb9521c7967589a8a4f`다. Package는 `com.mnsoft.navi`, versionCode는 1, versionName은 `1505201417`이다. 정확한 US SW 버전, sharedUserId, 권한 목록, 시스템 앱 설치 상태, 실제 UID/GID와 SELinux 도메인은 UNKNOWN이다. UNKNOWN은 선언이나 권한의 부재를 뜻하지 않는다.

기존 DEX/JADX 및 네이티브 정적 자료를 대조한 결과, 해외 앱은 SD의 ENC 파일을 앱 데이터 저장소의 SO로 복원하고 그 SO에 대한 SIGN 검증의 성공 조건을 요구한 다음 `System.load()`를 호출하는 흐름으로 분류됐다. SIGN 검증 대상의 기능적 종류는 복원된 SO다. 검증이 실제로 성공했다는 증거는 없으며 기존 8건 해시 불일치의 원인도 미확정이다.

이 흐름은 내비게이션 앱 라이브러리 복원·로딩 경로다. 조사 범위에서 updater 또는 Engineering APK와의 직접 연결 근거는 발견되지 않았다. 국내 Navi APK가 없어 국내형에 동일 구조가 존재하는지, 국내 ENC/LGK가 어떻게 처리되는지, Root에 적용되는지는 미검증이다. 실제 런타임 실행, 복호화, 서명 검증 성공이나 차량 접근은 수행하지 않았다.
