# EXP-20261206-14 — 미국 내비게이션 IPC 선언 및 DEX 대조

1. **작업 ID:** EXP-20261206-14, `COMPLETED_WITH_LIMITATIONS`, 사용자 리뷰 전.
2. **목적:** EXP-13의 해외 앱 IPC 호출이 Manifest와 원본 DEX 명령에서 지지되는지 검토하고 국내 목표와 구분한다.
3. **수행:** 기존 APK의 Manifest만 JADX로 디코드하고 baksmali로 DEX를 읽어 선택한 메서드를 확인했다. K3 비공개 보고와 기존 QuickBoot·LGK 연구를 내부에서 대조했다. APK 실행·재빌드, 기존 AES 분석, 실차 접근은 하지 않았다.
4. **변경:** 이 문서 및 인계·로드맵. 파생물은 Git 제외 `analysis/EXP-20261206-14/`; 비공개 교차 비교와 질문 초안은 `private-research/`에 보존했다.
5. **명령:** JADX `--no-src`, baksmali `disassemble -a 17`, `rg`, `sed`, `shasum -a 256`, `git diff --check` 및 링크·Git 제외 확인. 입력 APK SHA-256은 [EXP-13](EXP-20261206-13_NAVIGATION_INTERFACE_STATIC.md) 참조.
6. **검증:** 복원 Manifest SHA-256 `230c245bcb0b7e5bc77badc07e93c9d5b4e264d833672b919f01cd0083c81f8d`; 선택 smali SHA-256 `93fe532f066e9414c1ace6bc9f02004cd691093ac1a53c6bd2a028c62bda7776`. 변환 출력은 제조사 진본 인증이 아니며 입력은 해외 디버그 재서명 사본이다. Smali는 입력 DEX에 대한 disassembly이지 독립 실차 검증이 아니다.
7. **확인된 사실 (범위별):**
   - **Manifest 선언:** 해외 APK의 `InterfaceService`는 `android:exported="true"`가 명시되어 있어 기본값에 의존하지 않는다. service 및 application 요소에서 `android:permission` 속성은 관찰되지 않았다. APK가 요청하는 `uses-permission`은 앱이 요구하는 권한이며 서비스 호출자에 적용되는 permission 선언과 다르다. `minSdkVersion=10`, target SDK는 Manifest에서 명시를 관찰하지 않았다. 해외 APK 사본의 선언일 뿐 OEM 프레임워크 정책·설치 가능성·실제 제3자 바인딩 성공은 미확인.
   - **Binder와 native 호출:** 입력 DEX의 Smali에서 `InterfaceService.onBind`가 stub을 반환하고, `IInterfaceService.Stub`이 `getCarInfo()[D`를 dispatch하며, `InterfaceService$1.getCarInfo()`가 상태 분기 후 `NativeCall.nativeGetCarInfo()[D`를 호출함을 확인했다. native 메서드 선언은 있지만 해당 메서드에 연결된 native 구현 라이브러리·등록·본체는 확인하지 못했다. Binder `enforceInterface`는 인터페이스 토큰 검사이며 caller 권한 검사로 취급하지 않는다. 이 메서드의 선택된 본문에서 명시적 caller 권한 검사 호출은 관측하지 못했으나 코드 전반이나 OEM 정책의 부재 증명은 아니다.
   - **OEM·GPS:** 입력 DEX의 `com.hkmc.cluster.NavigationCluster` 호출과 GPS 정보 broadcast 구성 코드의 선택 지점을 확인했다. 이들은 `CALL_SITE`이며 수신자, 접근 권한, 실제 데이터 수신 및 HUD 표시의 증거가 아니다. 기존 Ceed CD의 LGE 인터페이스 사용은 연구자 보고이고, K3 LGE 인터페이스 세부는 비공개 연구자 보고이며 어느 쪽도 국내 Stinger의 동일 권한·구현을 증명하지 않는다.
   - **증거 수준:** Manifest 속성과 서비스·Binder 본문은 분석 사본의 `IMPLEMENTATION_BODY`; native 선언과 외부 OEM 클래스는 `SIMPLE_REFERENCE`, 호출 명령은 `CALL_SITE`; K3 주장 `RESEARCHER_REPORTED`. 런타임 `UNVERIFIED`.
8. **추론:** 미국 MOBIS에서 명시적 service export는 일반 앱 바인딩 가능성의 정적 단서다. 앱 설치·활성, 명시적 대상 지정, 기기 정책, 외부 라이브러리, native 로딩 및 실차 조건을 포함한 실제 성공은 별도다. Stinger의 root 없는 설치·실행을 증명하지 않는다.
9. **미검증:** K3의 설치 UI·추가 정책·런처 및 모드별 실제 권한, 국내 동일 구현·서명 정책·최초 설치·앱 실행, HUD API와 안전한 독립 복구. LGK 내부 형식도 `CLOSED_WITH_LIMITATIONS`를 유지한다.
10. **위험·제약:** 차량과 IPC를 실행하지 않았고 K3 원문·기술 상세는 공개하지 않았다. 신규 증거가 실차 승인으로 이어지지 않는다. 실차 설치·ADB·Root·펌웨어 변경 및 CAN 송신은 NO_GO.
11. **완료:** 해외 APK의 Manifest·선택 DEX 대응을 보완하고 K3 보고는 내부적으로 증거 축을 분리했다. OEM native 본체·국내 설치 및 실제 실행의 직접 근거는 없다.
12. **다음 작업:** 기존 보유 자료에서 선택적으로 권한 전달·다른 native 라이브러리의 실제 보유 여부를 확인할 여지는 있으나, 국내 정책은 동일 빌드 직접 증거가 필요하다. 연구자 텍스트 교차 질문은 사용자 검토용 비공개 초안으로 준비했으며 전송하지 않았다.
