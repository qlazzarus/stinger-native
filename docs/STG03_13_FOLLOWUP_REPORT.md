# STG03-13 후속 검증 — 부분 승인 대응

## 1. 작업 ID
STG03-13-FU (후속 검증), 2026-11-28. 사용자의 부분 승인에 따라 기존 L0 자율 범위에서 수행했다. 신규 작업 ID는 생성하지 않았다. 실차·ADB·Root·펌웨어 수정·다운로드·Git 커밋은 하지 않았다.

## 2. 작업 목적
최종 완료를 유보한 6개 영역(OTP, SIGN, ENC, 인벤토리, 재현성, 결론 표현)을 증거 수준에 맞게 재검증하고 과장된 결론을 수정한다.

## 3. 수행한 작업
신규 검증 스크립트 3개(`sign_verify_strict.py`, `otp_string_refs.py`, `inventory_reconcile.py`, `reproducibility_audit.py`)를 작성·실행했다. 기존 37개 스크립트의 인자 요구 여부와 실제 실행 여부를 감사했다.

## 4. 변경 파일
`analysis/stg03-13/` 아래 검증 스크립트 4개와 JSON 산출물, 이 보고서. `docs/STG03_13_REPORT.md` 및 상태 문서는 아래 결론에 맞춰 정정한다.

## 5. 실행한 명령
`python3 analysis/stg03-13/sign_verify_strict.py`, `python3 analysis/stg03-13/otp_string_refs.py`, `python3 analysis/stg03-13/inventory_reconcile.py`, `python3 analysis/stg03-13/reproducibility_audit.py`, `shasum -a 256`, `file`, `grep`.

## 6. 테스트 결과
SIGN 8건( KR 4 + EU 4 ) 직접 검증 완료. 인벤토리 `.ver` 357개 경로 전부 크기 일치, FAT walk 458개, 신규 인덱스 442개. OTP 문자열 참조 검사 완료.

## 7. 기존 주장별 검증 결과

| 기존 주장 | 판정 | 근거 |
|---|---|---|
| `.sign` 4건 검증 성공 | **INCORRECT** | EM/DigestInfo 복원은 8건 성공하나 **실제 파일 해시와 불일치**(KR 4, EU 4 모두 `matches_enc_payload=False`, `matches_us_plaintext_so=False`). `verify_sign.py`는 .enc 해시만 사용하고 2건만 처리했으며 복원된 digest와의 비교가 없었다. |
| OTP에 AES 키가 저장된다 | **UNSUPPORTED** | 해외 US APK 유래 `libUSBEncdecjni.so`(SHA-256 `2e2af9ba…`)에 `/dev/tcc-otp`(file offset 0xCDA8)와 관련 심볼이 있으나, **리터럴 포인터 0건**, overall disasm은 <unknown>·svc 오류로 디코딩 실패. 실제 호출·키 저장 관계 미확인. |
| SD에 키가 없다 | **PARTIAL** | 기존 스캔은 APK·SO의 리터럴 16/24/32바이트 후보 0건. 그러나 OTP 호출이 확인되지 않았으므로 "키가 OTP에 있다"도 "SD에 절대 없다"도 확정 불가. |
| ENC 공통 32B는 IV가 아니다 | **UNSUPPORTED → 가설** | 4개 KR + 2개 EU `.enc`의 0~31바이트가 동일하고 본문 재등장이 없는 것은 확인. 그러나 형식 문서·처리 코드가 없어 "IV 아님"은 가설로 강등. CBC 추론은 미국 JNI의 `AES_cbc_encrypt`·`AES_set_decrypt_key` PLT 및 `cipher_set_key`/`cipher_set_vector` 심볼에 근거한 **연결 가능성**일 뿐 국내 ENC에 대한 직접 증거는 아니다. |
| FAT32 인벤토리 458개 | **VERIFIED** | 신규 reader의 전체 walk는 458개로 기존 기록과 일치. 442개는 16개 `.Spotlight-V100` 숨김 파일 제외 결과(대소문자 무시 경로 비교에서 walk-only 16개가 전부 Spotlight). `.ver` 357개 선언 경로는 size 불일치 0. |
| compileall = 실행 검증 | **INCORRECT** | compileall은 문법 검증일 뿐. 인자 필요 스크립트는 단독 실행 불가. |

### 재현성 감사 상세
`python3 analysis/stg03-13/*.py`는 실제 실행 명령이 아니었다. 감사 결과 37개 중 29개가 무인자, 8개(`dump_npkg_headers`, `inspect_npkg`, `prnm_layout`, `prnm_plaintext`, `prnm_probe`, `prnm_records`, `prnm_records_interpret`, `prnm_tags`)는 위치 인자가 필요하다. 무인자 29개 중 28개는 종료 0, `scan_free_space.py`만 60초 제한을 초과했다(전체 이미지 스캔 특성상 예상 범위). compileall 성공은 문법 검증으로만 분류한다.

## 8. 새롭게 확인한 기술적 사실
- SIGN: 공개키 3개(RSA-2048, e=65537), 키 fingerprint `1d787309…`, `9b20d65d…`, `c47540e9…`. 서명 256 B, PKCS#1 v1.5 패딩 0xFF 202 B, DigestInfo SHA-256 복원까지는 성공. **그러나 복원 digest는 KR/EU `.enc`, 미국 평문 `.so` 어느 해시와도 불일치.** 즉 서명 대상이 아직 미확정이다.
- OTP 문자열은 해외 US APK의 SO에만 있다. 국내 SD의 KR ENC와 직접 연결된 증거는 없다. 문자열 오프셋: `/dev/tcc-otp` 0xCDA8, `/dev/cipher` 0xC7DC, `read_aes_key` 0x2C37.

## 9. 기존 결론 수정
- "SD는 콘텐츠 전용 매체" → **현재 분석에서 시스템 업데이트 구성 요소 미식별**. `.ver` 선언은 지도·스킨·음성·ENC이며 system/boot/recovery는 없지만 LGK 내부 형식 미확정이므로 단정하지 않는다.
- "OTP에 키 존재" → **해외 라이브러리에 OTP 접근 문자열·심볼 존재, 실제 호출 및 키 저장 관계 미검증**.
- "ENC 공통 상수는 IV가 아님" → **가설**. 직접 형식 근거 없음.
- "LGK는 암호화 블롭" → **고엔트로피 블롭(5개 창 7.9998 bit/byte), 실제 형식 미확정**.
- "개인키 부재로 위조 불가" → **개인키 미확보, 실제 AVN 검증 정책 미확인**.
- "보존 SD만으로 Root 불가" → **현재 자료로 Root 적용성 입증 불가**.

국내 Root 적용성 **UNVERIFIED/BLOCKED**, M1 미달성, 실차 **NO_GO** 유지.

## 10. 남은 기술적 차단 요소
1. 서명 대상 파일이 미확정이다(복원 digest가 모든 가용 후보와 불일치). 따라서 서명 체계의 범위를 확정할 수 없다.
2. OTP 호출 관계와 키 저장 위치가 확인되지 않았다. 리터럴 포인터가 없어 PC-relative 참조 분석이 필요한데, 기존 overall disasm은 디코딩 오류가 많아 신뢰할 수 없다.
3. LGK·ENC 형식 문서가 없어 키 유도·IV·패딩을 확인할 수 없다.
4. 기존 458개 manifest 원본은 ANALYSIS_HOST에만 있어 경로 단위 완전 비교는 로컬에서 수행하지 못했다(대리 검증으로 `.ver` 357개 + walk 458개 비교 수행).

## 11. 추가 연구 가능 경로 (우선순위 순)
1. **OTP 증거 검증**: Thumb 모드 정확한 disassembly 확보 후 `/dev/tcc-otp` 문자열의 PC-relative 참조와 `tcc_otp_*` 함수 호출 그래프를 복원한다.
2. **SIGN 대상 식별**: 복원 digest와 비교할 후보를 확장한다(미국 ZIP, system 이미지 후보, 로컬에서 구할 수 있는 평문). 성공 시 서명 대상 경로를 확정한다.
3. **ENC 처리 코드 연결**: 신뢰할 수 있는 disasm/decompile로 `_fsDecryptAes`의 키 인자 출처를 확인한다.
4. **인벤토리/재현성**: ANALYSIS_HOST manifest 사본 확보 시 458개 경로·해시 직접 비교를 수행한다.
5. **MPD 인증 체계 Root 관련성 평가**: 앞선 결과가 나온 뒤에만 수행한다.

PRNM 서브아카이브 경계, KR/EU 지도 레코드 상세, macOS 타임스탬프는 직접 연관성이 확인될 때까지 보류한다. UPGRADE.LGK는 형식 미확정으로 기록하되 영구 제외하지 않는다.

## 12. 재현 정보
- `python3 analysis/stg03-13/sign_verify_strict.py` → `sign_verify_strict.json`: 8건 digest 일치 판정
- `python3 analysis/stg03-13/otp_string_refs.py` → `otp_string_refs.json`: 문자열·포인터 오프셋
- `python3 analysis/stg03-13/inventory_reconcile.py` → `inventory_reconcile.json`: 357/458/442 경로 비교
- `python3 analysis/stg03-13/reproducibility_audit.py` → `reproducibility_audit.json`: 스크립트 실행 감사
- 원본 RAW SHA-256 `d60f6847ac0af52d7c473ab004d153d5ded69d974acaea888df03cc50a9a232b` 전후 동일.

- 호출 관련: `_checkTccAES128`에서 `open@plt`/`read@plt` 호출과 JNI `Java_..._checktccAES128` → `_fsDecryptAes` → `fs_decrypt_aes` 경로는 **신뢰할 수 있는 Thumb disasm으로 확인**. 그러나 OTP 함수 직접 호출은 확인되지 않았다.
- 인벤토리: 기존 458개 = 신규 walk와 일치. 442개 인덱스는 Spotlight 16개만 제외. `.ver` 357행 + 헤더 1행 = 358행.
