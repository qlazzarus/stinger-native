# EXP-20261206-16 — 보유 자산 감사 및 제한 정적 분석

1. **작업 ID:** EXP-20261206-16, `COMPLETED_WITH_LIMITATIONS` (검토 전).
2. **목적:** 보유 자산의 분석 범위를 감사하고 Root 없는 국내 APK 실행에 기여할 수 있는 미분석 후보를 최대 3개까지 검토한다.
3. **수행:** 기존 manifest·보고서·보관 경로를 대조했다. 두 후보만 선정해 국내 SD 복제본의 소형 GPS 구성 파일 3개와 C457 비교 커널의 Binder·ashmem 구현을 정적으로 읽었다. LGK/ENC/AES·기존 로그 및 QEMU 분석은 반복하지 않았다.
4. **변경:** 이 보고서와 인계 문서. 국내 구성 파일의 새 작업 사본 3개는 Git 제외 `analysis/EXP-20261206-16/`에 보관. 원본 RAW·소스·기존 산출물은 변경하지 않았다.
5. **명령:** `rg`, `find`, 기존 JSON manifest 읽기, 기존 `ImageSource`/FAT32 읽기 전용 API의 세 파일 지정 읽기, `sha256`, `file`, 선택 코드 `sed`, `git diff --check` 및 링크 검사. 물리 SD·실차에 접근하지 않았다.
6. **검증:** 세 파일은 과거 국내 manifest의 각 SHA-256과 일치했다. 국내 `dev_gps.bin` 및 `drv_ext_gps.bin`은 확보된 유럽 EUR 비교 파일과 각각 바이트 동일하며, `device_manager.bin`은 다르다. 이 비교는 이번 선택 파일에만 해당한다. 대용량 RAW·전체 펌웨어는 재해시하지 않았다.
7. **자산 감사 및 결과:**

| 자산 또는 질문 | 상태 | 범위·한계 |
|---|---|---|
| 국내 SD RAW·manifest | `PARTIALLY_ANALYZED` | 기존 manifest 458개 파일. RAW 사본 보유; LGK 내부와 다수 내비 자원은 내용 미확인. 파일 목록은 구현 분석이 아니다. 과거 추출 디렉터리는 이번 Mac 지정 경로에서 `NOT_LOCATED`; RAW 안의 파일 부재를 뜻하지 않는다. |
| 국내 `dev_gps.bin` 등 3개 | `PARTIALLY_ANALYZED` | `ConB` 표기와 UTF-16LE로 읽히는 이름·항목을 관찰했다. GPS 구성 파일에는 복수 드라이버 이름, 관리 파일에는 장치 이름이 포함된다. 구성 참조 후보이지 파싱 규격·선택 조건·기기 활성화·APK 인터페이스를 증명하지 않는다. |
| 국내 LGK·ENC·SIGN | `CLOSED_WITH_LIMITATIONS` | 기존 형식·검증·국내 구현 공백 유지. 새 통계·암호 분석 없음. |
| 국내 OEM 시스템 APK/ODEX·Framework | `BLOCKED_BY_MISSING_ARTIFACT` | APK 최초 설치·서명·런처 정책의 직접 판단 자료 미확보. K3 원본 공유 거절, 텍스트 협력만 보고. |
| 미국 CK19 V140 | `PARTIALLY_ANALYZED` | 기존 manifest 2,206개. userdata와 Navigation APK/JNI의 선택 범위 분석; 업데이트 ZIP 내부는 접근하지 못했다. 분석 범위 밖 자료 부재 주장 아님. |
| 유럽 TLFL V140 | `PARTIALLY_ANALYZED` | 기존 manifest 1,452개. 이번 GPS 구성 파일은 비교 대상. 별도 TTS ELF 파일 존재와 ARM EABI5 형태만 `file`로 확인; 앱 설치 목표 기여도가 낮아 구현 분석은 제외했다. |
| 해외 Navigation IPC 및 JNI | `CLOSED_WITH_LIMITATIONS` | 선택 DEX·ELF 분석 완료. `nativeGetCarInfo` 본체·직접 연결 미확인. 새로운 직접 자료 없이는 반복하지 않는다. |
| C457 TCC893x 커널 | `PARTIALLY_ANALYZED` | 기존 SoC·메모리·USB·부트 연구를 재사용. Binder/ashmem 후보만 아래처럼 추가 확인. 국내 커널과 동일성 `UNVERIFIED`. |
| 국내 Kernel Log·DropBox | `CLOSED_WITH_LIMITATIONS` | 기존 관측만 재사용. 로그 재검색 없음. |
| 실차 시험·CAN·펌웨어 변경 | `OUT_OF_SCOPE` | `NO_GO`. |

**선정 1 — 국내 내비 장치 구성:** RAW의 `BIN/Config/PRM6/KOR/` 중 `dev_gps.bin`(2,284 B, SHA-256 `8167ef8aedf6f23ebe1a2206626aca9dd865fbab480a912210967aa52c3b7b61`), `drv_ext_gps.bin`(436 B, `67061dccd3306e8f03756f391d02dcf2dbc9f703e154133ac31bbf31cd2d592e`), `device_manager.bin`(1,736 B, `476fc719419d35890c4799de23577da34c5ebccfef536d8726fb6d9c5ce61860`)을 기존 검증 리더로 읽었다. 각 파일에 대응되는 이름과 선택 필드 문자열을 확인했지만 데이터 규격 전체는 분석하지 않았다. GPS 처리 구조를 조사할 후보를 좁힌 간접 성과이며 앱 설치 정책의 직접 근거는 아니다.

**선정 2 — C457 Binder/ashmem 구현:** `drivers/staging/android/binder.c`는 misc device 등록과 open/mmap/ioctl을 연결하며 `binder_ioctl`의 `BINDER_WRITE_READ`는 사용자 버퍼 크기·복사 확인 후 thread write/read를 호출한다. `mm/ashmem.c`는 별도 misc device 등록과 open/mmap/ioctl, 메모리 회수 구조를 구현한다. 이는 실제 **비교 소스**의 구현이며 기능 설정 선언만이 아니다. 국내 해당 빌드의 기능 활성·device 권한·서비스 정책을 입증하지 않는다. 기존 보고의 ashmem 코드 경로 UNKNOWN은 **C457 소스 한정** `mm/ashmem.c`로 구체화하되 국내 활성 상태에는 영향이 없다.
8. **추론:** 두 구성 파일의 지역 간 동일 바이트와 C457 Binder 구조는 비교 계열의 구성 가설을 뒷받침한다. 지역별 바이너리·기기 정책 동일성이나 root 없는 설치를 추론하지 않는다.
9. **미검증:** ConB 필드 전체 의미·실행 시 사용; 국내 OEM package installer·서명·launcher; 국내 C457 소스 동일성; system/Recovery 및 독립 복구. 해외 ZIP 내부 및 추가 평문 리소스의 포괄적 검사는 수행하지 않았다.
10. **위험·제약:** OEM 구성은 정적 입력으로만 취급. 보호조치 우회, 차량·SD 접근, ADB·Root·앱 설치·펌웨어 변경 및 CAN 송신은 수행하지 않았다. 제3자 비공개 정보는 포함하지 않았다.
11. **완료:** 자산별 제한 감사와 2개 선택 연구를 완료했다. 미국·유럽 자료는 확보 범위만, 미분석 영역 전체 목록은 아님. 앱 설치·실행 목표는 `NOT_ACHIEVED`; 이번 성과는 플랫폼 이해에 간접 기여.
12. **다음 작업:** 실제 질문에 필요한 경우 검증 가능한 ConB 레코드·참조를 제한적으로 조사할 수 있으나 포맷 판독 가설을 확인할 구현 자료가 필요하다. 국내 설치 정책은 별도의 동일 빌드 OEM 구성요소 또는 직접적 공개 근거가 필요하다. TTS ELF, 기존 AES·LGK 통계, 일반 ODEX/QEMU 반복은 우선순위에서 제외한다.
