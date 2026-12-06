# EXP-20261206-13 — 해외 Navigation IPC와 국내 구성표 정적 분석

1. **작업 ID:** EXP-20261206-13, `COMPLETED_WITH_LIMITATIONS` (검토 전).
2. **목적:** 기존 해외 Navigation APK의 미검토 IPC·차량정보 연동 및 국내 구성 데이터의 앱 실행 목표 관련성을 살핀다.
3. **수행:** 기존 JADX 복원 결과와 국내 SD 복제본에서 과거 생성한 variant JSON을 읽었다. 기존 AES·LGK 통계·국내 로그 분석을 반복하지 않았다. 실제 실행, 메시지 송신, 접근제어 우회는 하지 않았다.
4. **변경:** 이 보고서 및 인계 문서. 입력 APK·복원 결과·JSON은 수정하지 않았다. K3 민감 기술 상세는 공개하지 않는다.
5. **명령:** 기존 보고와 복원 Java에 대한 `rg`, `sed`, `find`, `unzip -l`, Python JSON 선택 필드 읽기, `shasum -a 256`, `git diff --check`. 자료 출처는 [기존 미국 APK 분석](STG03_07_REPORT.md)과 [구성표 분석](STG01_LGE_PLATFORM_RESEARCH_REPORT.md) 참조.
6. **검증:** 미국형 APK `HKMC_Navi_GEN5_MOBIS_ExSL.apk` SHA-256 `0b99fc50219e7b1a97c972bd03f37ccc4d58a2f3e2a2adb9521c7967589a8a4f`; 기존 국내 `variant_kr.json` SHA-256 `73dbafb7ccc73c41a402005f3156c656c488c010d03cc254e900435690512036`. 자체 해시와 JADX 산출물은 원본 서명·제조사 진본 인증이 아니다. 이 APK는 이전 연구에서 디버그 키로 재서명된 사본으로 기록됐으며 국내 순정 APK가 아니다. 기존 JADX 출력은 복원 코드이므로 선택 관계의 정적 관찰이지 원본 소스 또는 완전한 정확성 검증이 아니다.
7. **확인된 사실:**
   - **Binder → JNI 선언:** `InterfaceService.java:222-232,623-625`에서 `onBind`는 `IInterfaceService.Stub`을 반환하고 `getCarInfo()`는 로딩·종료·SD 상태에 따라 null을 반환하거나 `NativeCall.nativeGetCarInfo()`를 호출한다. `IInterfaceService.java:16,52,168`은 Binder 인터페이스와 dispatch를, `NativeCall.java:217`은 반환형 `double[]`의 native 선언을 보여준다. 반환 배열 의미·native 본체·일반 앱의 서비스 접근 권한·실제 호출은 미확인이다.
   - **차량 기능 의존성:** `NaviClusterParser.java:48-58`은 `com.hkmc.cluster.NavigationCluster`를 생성하고 `NaviClusterManager.java:26` 이하는 주행 안내용 cluster 호출을 분기한다. `NativeCall.java:4229-4230`에는 Java 수준 전달 호출이 있다. 이 복원 출력에서 해당 외부 클래스 본체는 찾지 못했다. 라이브러리의 정체·권한·실행 여부는 미확인이다. cluster 관련 호출만으로 HUD 출력 또는 CAN 동작을 주장하지 않는다.
   - **GPS IPC:** `NativeCall.java:1777-1778`의 Java 메서드는 `IntentFactory.java:460`의 메서드를 호출하고, 후자는 위치·방향 등 필드를 가진 Intent를 생성해 broadcast하도록 구현한다. 실제 송신, 수신자·수신 권한 및 국내 동일성은 미확인이다. 위치·차량 데이터의 안전한 활용 여부를 판단하기 전 실제 송신하거나 수신 시험하지 않는다.
   - **국내 구성 데이터:** 기존 `variant_kr.json`의 CK·CK19는 `Platform=STD5-LGE`, `ClusterType=New`, `VehicleSpeedType=GPS/DR`, `ClusterAdvancedTBTSupport=No`, `ClusterWeatherSupport=No`로 표기된다. 모델 매핑표의 데이터이며 사용 중 실제 차량 설정·기능 활성 상태는 아니다. 각 행에 이름이 HUD인 필드는 발견되지 않았으나 표 전체 또는 기기에 HUD 기능이 없다는 증거는 아니다.
8. **추론:** 향후 자체 앱은 실행 진입점뿐 아니라 OEM 서비스의 바인딩 가능성·호출자 권한·Framework 제공 여부가 필요할 수 있다. 해외 MOBIS `com.hkmc` 구조와 국내 LGE의 `com.lge` 구조는 직접 대체할 수 있다고 가정하지 않는다. 현재 신규 근거는 목표에 간접 기여한다.
9. **미검증:** 국내 대응 구현·서명·IPC 권한, native `getCarInfo` 구현·반환 데이터, 실제 GPS 전달, HUD API 및 데이터 표시, 실차 앱 설치·실행. 표에 특정 기능 라벨이 있다는 사실과 기능 동작은 별개다.
10. **위험·제약:** GPS 및 차량 정보는 민감하고 OEM 메시지는 다른 시스템에 영향을 줄 수 있으므로 정적 관찰에 한정했다. 실차 접근·APK 설치·ADB·Root·펌웨어 변경 및 CAN 송신은 NO_GO다. 해외 APK의 서명·차종·지역 차이를 국내 정책과 혼동하지 않는다.
11. **완료:** 기존과 다른 Java IPC 및 국내 구성표 필드의 선택 분석은 완료. 추가 JNI 네이티브 본체, HUD 구현 및 국내 설치 경로는 확보하지 못했다.
12. **다음 작업:** 사용자가 원할 경우 K3 연구자의 기존 텍스트 분석 범위에서만 (a) 일반 앱에 공개된 읽기 전용 차량정보 서비스와 호출 권한이 문서화됐는지, (b) 런처가 설치된 일반 앱 Activity를 열거·실행하는 정책이 확인됐는지, (c) HUD와 계기판 연동이 서로 구분되는 인터페이스인지 교차 확인할 수 있다. 바이너리·키·우회 방법 또는 추가 실차 시험·추출은 요청하지 않는다.
