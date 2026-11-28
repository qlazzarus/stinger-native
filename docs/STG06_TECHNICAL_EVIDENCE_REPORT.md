# STG06 기술 근거 확보 결과

조회 2026-11-28. 대상은 2020 국내 Stinger `CKCS.S5ALC.KR`, `CK_20MY.KOR.SOP.061.250114.STD_H`. 자료의 대상과 실제 차량을 동일시하지 않는다. STG06-PREP 완료 승인, ADB·Root 실차 접근 NO_GO, Milestone 1 미달성이다.

## 새롭게 확인한 근거

| 자료·버전·출처 | 새 정보와 기존 연구 대비 변화 | 현재 대상의 관련성 및 분석 가능 여부 |
|---|---|---|
| [현대모비스 공식 오픈소스 검색](https://www.mobis.com/kr/tech/rnd.do) | 공식 차종 목록에 **STINGER (CK)**와 별도 **STINGER ME (CK)**가 있다. 소스·라이선스 파일을 표시하는 표와 문의 기능도 제공한다. 이는 기존의 막연한 공급사 경로보다 구체적인 공식 검색 진입점이다. | 차종 목록에 있다는 사실만으로 각 항목에 Gen5 AVN 소스가 존재하거나 현재 SW와 일치함을 뜻하지 않는다. 현재 조회 수단은 모델 선택 후 동적 표를 표시하지 못했고 브라우저 호스트도 사용할 수 없어 실제 패키지·릴리스·크기·해시를 확인하거나 확보하지 못했다. 모델 목록 및 빈 초기 표만으로 소스 부재라고 판단하지 않는다. |
| [현대자동차 공식 오픈소스 공지](https://www.hyundai.com/worldwide/ko/opensource) | 모델별 소스·고지 검색 인터페이스가 존재한다. | 현재 렌더링된 검색 결과로 CKCS 버전의 소스를 확인하지 못했다. |
| [2017 Stinger 표준 5세대 UVO 사례](https://www.clien.net/service/board/cm_car/17522599), 2022-08-30 사용자 게시 | 국내 Stinger로 표기한 단일 사용자 사례는 Dealer Mode와 초기화 실행을 보고하며, 작성자는 Engineering Mode와 기능이 다르다고 설명했다. 국내 동일 차종 계열의 추가 정황이며 기존 해외 사례보다 국내와 가깝다. | 정확한 모델 코드·SW·내장 앱·진입 부작용·독립 재현 근거가 없다. 2017 사례를 2020 Baseline에 적용할 수 없으며 ADB·Root 성공 근거도 아니다. 접근 방법·초기화는 실행하지 않는다. |
| [2019 Stinger 중고 AVN 매물](https://m.bunjang.co.kr/products/234461205), 판매자 표기 `96560-J5070 FHV` | 판매자는 2019 Stinger, 분리형 모니터 및 별도 AVN을 설명하며 실물 사진을 게시한다. 부품번호의 구체적 조사 후보를 확보했다. | 판매자 주장으로서 제조사 공식 카탈로그가 아니고 국내 2020 차량과의 품번·지역·Gen5·SW 동일성 UNKNOWN. 사진 존재와 라벨·커넥터 핀 식별은 다르며 이미지 상세는 검증하지 못했다. 구매·접촉 없음. |
| [미국 2020 Stinger 부품 카탈로그](https://www.kiapartsnow.com/parts-list/2020-kia-stinger/electrical/information_system.html), `96560-J5750FHV` | 북미 부품 판매 카탈로그에 19~21MY AVN 부품 예가 제시된다. | 미국 사양이고 국내 OEM 부품번호가 아니다. 두 품번의 차이만으로 지역 하드웨어 차이를 확정할 수 없다. |

공급사·하드웨어 모델·현 차량의 Kia OEM 번호·제품 라벨·후면 핀아웃·내부 사진 기반 SoC·eMMC는 **UNKNOWN**이다. `gen5fw`의 Mobis·Telechips 관련 기술은 해당 해외 연구 대상의 근거로 유지하며 국내 제품 라벨을 확인한 결과로 취급하지 않는다. 국내 Gen5용 Linux kernel, Android 소스, Telechips BSP, USB·저장장치·파일시스템 드라이버 및 빌드 설정의 **실제 릴리스와 소스 파일은 이번에 확보하지 못했다**. 따라서 코드 분석·해시 및 ANALYSIS_HOST 전송 대상이 없다. 공개 여부 전체를 부정하는 것은 아니다. 구 Telechips 공식 소스 URL은 조회 시 404였고 [Telechips 3.0.8 공개 미러](https://github.com/OT-dm/telechips-linux)는 다른 기기용으로 현재 Baseline 관련성이 없어 확보·분석 대상으로 삼지 않았다.

## L1 항목의 공식 자료 대체

[국내 표준형 5세대 공식 설명서](https://ownersmanual.kia.com/ivi/STD_GEN5/AVNT/KOR/Korean/index.html)는 실차·사양에 따라 차이가 있을 수 있다고 명시한다. 메뉴 기능의 문서상 존재와 현재 차량의 화면 상태를 구분한다.

| 기존 항목 | 분류·근거 | 실차 확인 필요성 |
|---|---|---|
| SW·모델·버전 정보와 일반 설정 | 공식 매뉴얼로 확인 가능: [일반 설정](https://ownersmanual.kia.com/ivi/STD_GEN5/AVNT/KOR/Korean/general.html)은 버전 표시 항목과 일반 설정을 기술 | 표시 기능 설명은 문서로 충분; 실제 현재 값만 필요 시 별도 승인 후 확인. STG00 기록은 과거 사용자 값. |
| 일반 메뉴 진단 | 공식 매뉴얼로 확인 가능: [UVO 서비스](https://ownersmanual.kia.com/ivi/STD_GEN5/AVNT/KOR/Korean/introductionofuvoservice.html)의 차량 진단 설명 | 실제 서비스 가입·진단 상태 및 연결/전송 영향은 실차·계약별 UNKNOWN. 진단 실행이나 실차 확인을 전제하지 않는다. AVN 백업/ADB 의미 아님. |
| 연결 정보 | 공식 매뉴얼로 관련 기능 설명 확인 가능: [설명서 목차](https://ownersmanual.kia.com/ivi/STD_GEN5/AVNT/KOR/Korean/index.html)의 전화·설정 항목 | 현재 연결 상태·기기 식별 정보는 실차 확인 필요하나 Root 연구에 직접 필요하지 않으므로 수집하지 않는다. |
| 내비게이션 일반 기능 | 공식 매뉴얼로 확인 가능: [내비게이션](https://ownersmanual.kia.com/ivi/STD_GEN5/AVNT/KOR/Korean/navigation.html) | 세부 실제 값은 Root 연구의 필수 선행 조건이 아니다. |
| HUD 설정·현재 옵션 | 차종별 자료 또는 실제 사양 확인 필요; 현 Gen5 Standard에서 동일한 항목을 뒷받침하는 CK 전용 공식 자료는 이번에 확보하지 못함 | 현재 Root 연구와 직접 관련 없음; 일반 관찰을 선행하지 않는다. 다른 Gen5W·ccNC를 대용하지 않는다. |
| 물리 버튼 구성 | [Gen5 각 부 명칭](https://ownersmanual.kia.com/ivi/STD_GEN5/AVNT/KOR/Korean/fuctionofeachcomponent.html) 예시, 차종별 자료 필요 | 장치별 정확한 배열은 차종·사양별 실차 확인이 필요할 수 있지만 현재 Root 연구의 필수 선행 조건이 아니다. |

따라서 이번에 **필수 실차 관찰 항목은 없다**. 추후 정확한 현재 버전 등 구체적인 질문에 실차 값이 필요해질 때만 별도 검토·승인을 받는다.

## 남은 장애물과 다음 작업

1. 공식 모비스 사이트의 `STINGER (CK)` 검색 결과에서 플랫폼·모델·릴리스·파일 및 라이선스의 실제 표시를 확인해야 한다. 현재 도구의 브라우저 호스트가 없어 선택을 완료하지 못했다. 별도 사용자 조작이나 정상 브라우저 환경을 통한 확인이 유력한 후속 경로다. 로그인·제한을 우회하거나 OSS 문의를 자동 전송하지 않는다.
2. 현재 국내 하드웨어 품번·라벨과 공개 소스의 정확한 대응, Engineering 앱 본체 및 기능, ADB 인증과 복구 수단이 미확보다. 현재 자료로 Root 가능성은 UNKNOWN이다.
3. 새로운 직접 자료를 얻은 후에만 ANALYSIS_HOST에서 출처·해시·버전 검증 후 정적 분석한다. 반복 ENC/LGK 엔트로피/ZIP 분석·해외 최신 펌웨어 수집은 재개하지 않는다. 실차 접근과 설정 변경은 수행하지 않았다.

## USB·무선 접근 표면 오프라인 조사 (2026-11-28)

대상은 `CKCS.S5ALC.KR`, `CK_20MY.KOR.SOP.061.250114.STD_H`. 아래는 문헌 대조이지 취약성 검사 결과가 아니다. 국내 Android·kernel·블루투스 스택·서비스·패치 상태와 포트 기능은 UNKNOWN이며, 업데이트 SW 문자열의 날짜는 Android 보안 패치 수준을 증명하지 않는다. 실차 무선 패킷 전송·스캔·페어링 및 USB/ADB 연결, 취약점 실행을 하지 않았다.

| 후보 | 공개 근거 및 실제 전제 | 국내 Baseline 판정 및 필요한 증거 |
|---|---|---|
| Bluetooth BlueBorne `CVE-2017-0781`, `CVE-2017-0782` | [Google 2017-09 보안 공지](https://source.android.com/docs/security/bulletin/2017-09-01)에서 근거리 RCE 및 수정된 AOSP 버전 4.4.4~8.0을 열거한다. 이것은 Google이 업데이트를 제공한 버전 목록이지 모든 다른 버전의 안전·취약 판정이 아니다. 실제 활성 프로파일·제조사 변경 및 패치가 중요하다. 프로세스 권한의 코드 실행은 자동으로 Root가 아니다. | **UNKNOWN**. 국내 Bluetooth 스택과 라이브러리, build fingerprint·패치·활성 profile, 프로세스 UID/권한·격리 및 취약 코드 존재가 필요하다. |
| Bluetooth BlueFrag `CVE-2020-0022` | [Google 2020-02 공지](https://source.android.com/docs/security/bulletin/2020-02-01)는 Android 8.0·8.1·9에서 RCE, 10에서 DoS로 구분한다. | **UNKNOWN**, 버전 자체도 확인되지 않았다. 다른 Gen5 연구의 Android 버전을 이 차량에 대입하지 않는다. |
| Bluetooth PerfektBlue `CVE-2024-45431`, `CVE-2024-45432`, `CVE-2024-45433`, `CVE-2024-45434` | [발견자 2025 권고](https://pcacybersecurity.com/resources/advisory/perfekt-blue): OpenSynergy BlueSDK 취약점 조합을 차량 IVI에서 조사. 연구 장치에서는 페어링이 필요했고 다른 구현의 조건은 다를 수 있다. 연구자는 VW ID.4·Skoda 사례를 명시한다. | **UNKNOWN**. 국내 Stinger에서 BlueSDK 사용 근거가 없고 제품 존재만으로 특정 구현·패치·권한을 알 수 없다. 동일 라이브러리·버전·설정의 독립 근거가 필요하다. |
| Wi-Fi·네트워크 | [Gen5W_L 연구](https://link.springer.com/article/10.1007/s11416-024-00522-4)의 `CVE-2023-26243`은 특정 유럽 Gen5W_L 펌웨어의 복호화 프로그램 정보 유출 및 변경된 펌웨어 설치 이후 네트워크 접근을 기술한다. Wi-Fi 자체를 초기 진입점으로 확인한 사례가 아니다. | **UNKNOWN**. 국내 무선 하드웨어·드라이버·데몬·열린 서비스와 버전 확인 필요. 현재 자료에서 독립 Wi-Fi-to-Root 경로는 확인되지 않았다. |
| USB 파일·미디어 처리 | [Android 2019-09 공지](https://source.android.com/docs/security/bulletin/2019-09-01)는 특정 미디어 프레임워크의 특수 제작 파일에 의한 코드 실행 가능성을 기술한다. 일반 Android 사례이며 이 공지는 차량에서 해당 파일이 USB를 통해 처리됨을 입증하지 않는다. | **UNKNOWN**. 국내 미디어 스캐너·코덱·USB 마운트 및 자동 처리, 버전·권한·해당 패치 확인 필요. 권한 상승은 별도 검증. |
| USB/SD 업데이트·NEMESIS | [NEMESIS 원 저장소](https://github.com/xwtk/hmg_nemesis)는 Android Gen5W `S5W_M`과 특정 최신 SW를 대상으로 하며, OTA 경로 외 OTA에 의존하지 않는 별도 설치 경로도 기술한다. 어느 경로도 국내 Gen5 Standard 지원의 증거가 아니다. | **UNKNOWN**. 국내 LGK 파서·검증/설치 앱과 사용자 매체 경로, 서명 및 복구 자료가 필요하다. 펌웨어 생성·설치 금지. |
| USB ADB | 일반 USB 포트의 존재와 Android ADB 노출은 별개다. 기존 해외 userdata 등록 기록은 해당 실차의 서비스 활성이나 국내 상태를 증명하지 않는다. | **UNKNOWN**. 국내 `adbd`, USB gadget 설정, 디버그 정책·인증 및 포트 역할에 관한 버전별 자료가 필요하다. |
| 기존 Gen5 취약점 `CVE-2020-8539` | [Kia CEED 연구](https://link.springer.com/article/10.1007/s11416-022-00430-5)는 특정 구형 유럽 Gen5 SW와 앱 설치 후 **비 Root 셸**을 설명한다. 이 CVE는 `micomd` 관련 명령 실행이며 USB 진입 또는 Root 자체의 증거가 아니다. 연구에 포함된 MICOM/CAN 조작은 본 프로젝트 금지 범위다. | **UNKNOWN**. 국내 동일 바이너리·SW 및 진입 조건을 확인하지 못했고 MICOM/ECU 변경·CAN 송신을 연구·시험하지 않는다. |

### 실질적인 다음 자료와 우선순위

1. **국내형 system·공식 소스 식별:** 모비스 STINGER (CK) 공식 소스 상세 목록에서 Gen5/CKCS 관련 릴리스·출처·해시를 찾는다. 확보된다면 kernel 구성, Bluetooth/USB/Wi-Fi 드라이버와 빌드 설정을 읽기 전용 대조한다. 소스의 차종·SW 연결이 확인돼야 한다.
2. **정확한 Bluetooth 구성 확보:** 국내 system의 스택 바이너리·라이브러리와 설정, 보안 패치 및 프로세스 권한을 확인하고 BlueBorne/BlueFrag/BlueSDK의 수정 코드와 대조한다. 차종이 다른 해외 APK에 Bluetooth 권한이 있다는 사실은 국내 스택과 취약점의 증거가 아니다.
3. **USB·업데이트 앱 확보:** HKMC_SwUpdate 및 실제 USB 미디어 처리 코드가 신뢰 가능한 출처에서 확보되면 파일 입력·권한 경계를 정적으로 평가한다. 기존 LGK의 반복 스캔은 재개하지 않는다.
4. 해당 구성요소가 새로 확인되면 필요한 경우 Android 권한 상승 가능성도 별도 문헌 대조한다. 예를 들어 [Google의 `CVE-2019-2215` 공지](https://source.android.com/docs/security/bulletin/2019-10-01)는 Binder의 권한 상승 취약점을 기술하지만 **기존 코드 실행과 영향을 받는 kernel 구현이 필요한 별개의 문제**다. 차량에서의 존재·Root 성공을 뜻하지 않는다.

결론: **공개된 국내 Baseline 일치 USB·Wi-Fi·Bluetooth-to-Root 체인은 찾지 못했다.** 어느 접근 표면도 무관하다고 확정할 수 없으며 국내 구성요소 확보가 공통 병목이다. NEMESIS에 관해 과거 답변에서 OTA 지원을 전체 설치 경로의 필수 조건처럼 표현한 것은 현재 원 저장소에 두 경로가 있으므로 정정한다. Gen5W라는 대상 제한은 유지된다. 현재 L1 별도 승인 전 금지, 실차 ADB/Root NO_GO 및 Milestone 1 미달성은 그대로다.
