# Stinger Native

An offline static research project for the Korean 2020 Kia Stinger Standard Gen5 AVN. **This is not a successful Korean Gen5 root project.** We study native-library handling in an overseas Gen5 navigation application; applicability to the Korean unit is unverified. No vehicle modification or in-vehicle root validation has been performed. Manufacturer firmware and proprietary binaries are not distributed here.

한국어 연구 인계: [연구 성과와 현재 상태](docs/STINGER_NATIVE_RESEARCH_HANDOFF.md). Current approvals and milestones: [ROADMAP](ROADMAP.md). Historical reports preserve their original context; later corrections take precedence.

## Research objectives

Preserve stock functionality while investigating root shell access, native applications and HUD integration as long-term goals. “Hello, Stinger!”, a custom launcher and HUD integration are future goals, not available features. Raspberry Pi CarPlay transmission is lower priority.

## Target vehicle and AVN baseline

| Field | User-verified value |
|---|---|
| Vehicle / region | 2020 Kia Stinger 3.3 GT RWD / Korea |
| AVN / model | Standard Gen5, 8-inch / CKCS.S5ALC.KR |
| SW | CK_20MY.KOR.SOP.061.250114.STD_H |
| MICOM | CK_20MY.KOR.0.4.531.230209.MICOM |
| Navigation app | STD5L.KOR.KIA.251021.0fed0ad |
| Map / MON | KOR.18.49.69.000.201.0 / 01.30 |
| Displayed update date / baseline verification | 2025-05-16 / 2026-11-24 |

The Korean unit's SoC, CPU ABI, RAM, OS, Android and kernel versions, bootloader, internal partitions and recovery are **UNKNOWN**. See [baseline](docs/BASELINE.md).

## Current research status

STG03-13, its follow-up, STG03-14 and STG03-15 are APPROVED / COMPLETED_WITH_LIMITATIONS. STG01 public-evidence and Engineering Mode entry-path supplementation is final ACCEPTED. On 2026-11-29 the user reported successful Engineering Mode entry on the Korean vehicle (`CONFIRMED_ON_VEHICLE`); the entry method is private and not published here. Engineering Mode implementation analysis remains BLOCKED and repeated analysis of existing domestic material is PAUSED. The ADB menu was `NOT_FOUND_IN_INSPECTED_MENUS`, and the Korean ADB hide policy is `UNVERIFIED_KR`. Veloster N Dashboard is a P0 comparison subject and i30 PD Dashboard is a P1 port-structure comparison subject; K5 JF PE is an additional priority Korean comparison candidate. These do not prove Korean Stinger root applicability. Domestic system evidence is INCOMPLETE; Korean root applicability is UNVERIFIED/BLOCKED, ENC/LGK processing is UNRESOLVED, and equivalence to overseas native loading is UNVERIFIED. Actual backup and recovery remain UNVERIFIED. M1 has partial progress but is unmet, vehicle ADB/root and M2 are NO_GO, M3 and STG07–12 are not started; STP00–07 are deferred. Approval of the completed scope of STG02–04 does not mean their overall research objectives were achieved. L0 offline autonomy remains approved, without repeating analysis absent new evidence or a new question. [Roadmap](ROADMAP.md).

## Key findings

- A preserved Korean SD image yielded 458 files; 357 `.ver` paths matched recorded sizes and five CRC32 samples matched, including signed 32-bit representations. The 442-file index omitted 16 Spotlight files. Full direct hash comparison against the earlier manifest remains incomplete. The SD image is not an internal-storage backup.
- US Stinger and European Tucson materials support comparisons, not Korean compatibility. Engineering/updater registration traces are distinct from the unavailable application binaries. A reported overseas root case used Middle East firmware on a Canadian vehicle; exact successful SW/model and its rationale remain unknown.
- STG03-13/FU identified a 24-byte PRNM record clue, a common ENC header and three RSA-2048 public keys. SIGN DigestInfo was recovered, but eight candidate digest comparisons did not match; the earlier claim of successful signature verification was corrected. OTP key storage was not established. LGK has high entropy but its format remains unknown.
- STG03-14 identified AES, file-based key loading, hardware cipher, OTP-related and RSA verification code in an overseas library. ARM/Thumb decoding errors affected earlier disassembly. Runtime calls and behavior were not tested.
- STG03-15 traced `NaviGLThread.loadNaviLibrary()` → `NaviLoading.loadNaviLibrary()` → `NaviFileUtil.libCheckUpdateNew()`: the overseas code restores ENC to an app-data SO, requires SIGN verification success and then calls `System.load()`. Actual cryptographic verification success was not demonstrated; no direct connection to updater or Engineering APK was found. Korean equivalence remains unknown.
- NUDL v1.3.0 manifest-only offline work is CLOSED_WITH_LIMITATIONS: build and mock checks passed, HTTP integration was partial, and real manufacturer server/TLS compatibility was not established.

Traceable evidence, sources and qualifications: [evidence index](docs/RESEARCH_EVIDENCE_INDEX.md); detailed reports: [13](docs/STG03_13_REPORT.md), [follow-up](docs/STG03_13_FOLLOWUP_REPORT.md), [14](docs/STG03_14_REPORT.md), [15](docs/STG03_15_REPORT.md).

## Research roadmap

The immediate priority is new evidence, especially the successful overseas vehicle/SW and reasons for Middle East firmware, Korean same-build Navi and native libraries, Engineering and updater components, and `amossu` policy. Internal partitions, recovery and independently verifiable recovery evidence are also needed. See the [handoff](docs/STINGER_NATIVE_RESEARCH_HANDOFF.md) for priorities and restart conditions. New evidence does not itself authorize vehicle access.

## Repository structure and reproducibility

`docs/` contains research records and safety policy; `src/` contains local analysis tools; `tests/` contains independent tests. `analysis/`, `upstream/`, `firmware/`, `manifest/`, `evidence/`, `private/` and `private-research/` are excluded local materials, not restored by cloning Git. Sensitive Engineering Mode evidence is kept outside Git where possible; `.gitignore` is not an access-control mechanism. See [reproducibility](docs/REPRODUCIBILITY.md) for the published tools, dependencies and known test limits. Inputs such as firmware, APK, SO and SD images must be lawfully obtained separately. Prior hashes identify recorded samples, not manufacturer authenticity.

## Known limitations

No matching Korean system image or validated recovery path is available. APK package `com.mnsoft.navi` has versionCode 1 and versionName 1505201417; its exact US SW version, sharedUserId, permission list, system-app status, UID/GID and SELinux domain are UNKNOWN. Static structure is not proof of runtime behavior. See the [handoff](docs/STINGER_NATIVE_RESEARCH_HANDOFF.md).

## Safety and recovery policy

No physical SD access, vehicle connection, ADB, root, Engineering Mode setting changes, firmware modification, creation, installation or cross-region flashing is authorized by this project page. The user's observed Engineering Mode entry is a private research fact, not an authorization for others to repeat it. Do not alter MICOM or ECUs or transmit arbitrary CAN messages. Actual recovery remains unverified. The source SD must never be written; preserved copies are untrusted inputs. See [safety policy](docs/SAFETY.md), [Engineering Mode safety](docs/ENGINEERING_MODE_SAFETY.md) and [AGENTS.md](AGENTS.md).

## Related projects

Gen5 research: [gen5fw](https://github.com/rgerganov/gen5fw), [Hyundai hack](https://xakcop.com/post/hyundai-hack-2/), [hyundai-igas-firmware-tools](https://github.com/atawi44/hyundai-igas-firmware-tools). Korean domestic dashboard comparisons: [Veloster N Dashboard](https://github.com/reikop/veloster-n-dashboard) (P0 comparison only) and [i30 PD Dashboard](https://github.com/sung9155/i30-pd-dashboard) (P1 port-structure comparison only). Gen5W comparison: [hmg_nemesis](https://github.com/xwtk/hmg_nemesis), [HKG_Gen5W_ReverseEngineer](https://github.com/cantcs/HKG_Gen5W_ReverseEngineer), [gen5w-kr](https://github.com/Chunwol/gen5w-kr), [gen5w-utils](https://github.com/Helloyunho/gen5w-utils). Acquisition research: [nudl](https://github.com/chenxiaolong/nudl). Lower-priority alternatives: [carjack](https://github.com/cfraz89/carjack), [AARE](https://github.com/prototux/AARE). [Issue #37](https://github.com/rgerganov/gen5fw/issues/37) was submitted by the user; the recorded status is WAITING_FOR_RESPONSE, not checked live here. The local gen5fw license is MIT and nudl is GPL-3.0; other licenses not established in the local review remain UNKNOWN.

## Open research questions

Which SW and AVN model supported the reported overseas root, and why was Middle East firmware used? Does the Korean build use the same loading and signature structure? Can its internal storage be backed up and recovered? These questions remain unanswered.

## Contributing

Review the [handoff](docs/STINGER_NATIVE_RESEARCH_HANDOFF.md), [roadmap](ROADMAP.md), [safety rules](AGENTS.md) and evidence limitations first. Contributions should distinguish direct static evidence, reports and hypotheses, preserve correction history, and avoid distributing proprietary or personal material. Do not perform vehicle or acquisition work on the basis of this README.

## License status

Project-owned code and documentation are available under the [MIT License](LICENSE), Copyright (c) 2026 qlazzarus. Manufacturer firmware, proprietary binaries, third-party projects and other third-party works are outside that grant and retain their own rights and licenses.

## Legal Notice

Stinger Native is an independent offline static analysis and interoperability research project. It is not affiliated with, endorsed by, or sponsored by Kia Corporation, Hyundai Motor Company, Hyundai Mobis, Hyundai AutoEver, or any other manufacturer. Third-party trademarks and intellectual property remain with their respective owners.

The repository is intended to publish original research documentation and independently developed analysis tools. It does not intentionally distribute proprietary manufacturer firmware, map data, executable binaries, secret keys, credentials, or other restricted materials. The MIT License applies only to project-owned code and documentation for which the owner has the necessary rights; third-party material remains subject to its own rights and licenses.

Inputs must be obtained lawfully and used consistently with applicable laws, licenses and contractual obligations. Findings are limited to offline static research: Korean Gen5 root, vehicle modification, signature verification bypass and successful security bypass have not been demonstrated. Nothing here authorizes circumvention of technical protection measures, unauthorized access or modification of safety-critical vehicle functions.

The materials are provided as-is without warranty. Users are responsible for evaluating the suitability, legality and safety of their activities. This notice is not legal advice and does not determine the legality of any activity. Intellectual property, privacy or security concerns can be raised with the repository maintainer for review; see [SECURITY.md](SECURITY.md) before sharing sensitive information.
