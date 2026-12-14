# 2026-12-14 upstream review: seven pending items, keep 1.5.19

Published desktop/Android1.5.19+87 and iOS simulator/OHOS unsigned previews remain fixed at package source `abccbfb53d2998a2abc95ee6fc8976b6efabca57`. Desktoprelease480297527 remains stable/latest; Android480365794 is formal; iOS480352573 and OHOS480366449 are previews. Prior release records are commit5ef19a3, not package source. No builds were active at the initial readback; no new candidate, native/Widget/SDK/device test, build or publication was started in this review.

## Exact observation and accounting

The increment is [573e6a6..db75331](https://github.com/rustdesk/rustdesk/compare/573e6a600fc52825eacef7e1e83d78af4635b713...db75331268219adedc271704aab150f109ed751c): **7 ordered commits,7 net files**. Latest official stable remains1.5.5, published2026-12-08T11:40:02Z; our independent version is not lowered.

Both endpoint .gitmodules blobs are d80e69aa84a4c7f764eea191622a386878cf852d and hbb_common gitlinks are4aa4ed26519b15ede45ca3fa5b955c687b4cd3ae. Own hbb_common remains450cc1d7b729cfa8d19b5a7527c9cc2fe54cf5eb. No gitlink was changed by this increment. The net Cargo.lock change is only the openssl-src entry; no dependency or submodule was changed in our tree.

This is observation, not integration: continuous `integrated_commit` remains `d46c7c52521a311d3ada8eeacd4f13b94e321258`; all19 prior integration/partial records are unchanged, including their raw text. Pending131+7=138, tracked by unchanged draftPR #16 as112 newer+26 older items. The completed634e41c scope and partial5a22fc2/f73f58c scopes are not reapplied; PR #3's old clipboard compatibility risk remains excluded.

## Seven dispositions

| Commit | Observed change | Disposition |
| --- | --- | --- |
| [565ae2e](https://github.com/rustdesk/rustdesk/commit/565ae2e4edf6ade3f4b5f2795ea6ffc2f525b4f2) | PowerShell Expand-Archive for usbmmidd in the official32-bit Windows job | Official workflow is absent; our supported x64 job already uses Expand-Archive for this archive. Do not restore the workflow or add i686 builds. |
| [863c672](https://github.com/rustdesk/rustdesk/commit/863c672fc513bde41979b01eda0713de3a420095) | Comment explaining openssl0.10.78 and claimed advisory exclusions | Our wrapper is0.10.68, not0.10.78. Do not copy an upstream reachability assertion as a local security guarantee. See the advisory qualification below. |
| [5827918](https://github.com/rustdesk/rustdesk/commit/582791860e8ffa5581d44047d7946793813472f6) | openssl-src300.5.3+3.5.4→300.5.5+3.5.5 in Cargo.lock | Exact registry bytes/source range inspected; raw patch passes a text-only check. Native Linux/Android vendored-TLS and packaging compatibility are not yet confirmed. |
| [b769e2a](https://github.com/rustdesk/rustdesk/commit/b769e2a9b56d3a7d17e60a1a40d39efc252b2e27) | libdrmtap0.6.1→0.6.3 for HDR/GAMMA_LUT/HLG and related capture changes | Own pin is0.5.12 and own ABI gate accepts0.5.x. Raw pin/comment patch fails; requires the full earlier pending DRM scope, not just this pin change. |
| [c3fe5ef](https://github.com/rustdesk/rustdesk/commit/c3fe5efcd1b28487d2332a9a0ac70382b7236dae) | Announce Windows privacy-mode2 display when capture starts | Raw patch is text-applicable, not native-approved. The helper uses a fully qualified constant; retained privacy activation timing differs and first-frame/restart/restore behavior needs Windows-native validation. |
| [db5427d](https://github.com/rustdesk/rustdesk/commit/db5427d8a385a34f9e7b912b97f57a4eb4c063a4) | Official signing URL suffix and build-number bump script | Whole raw patch fails because the official workflow is absent. Do not replace the private signing sentinel or mistake Flutter-only bump handling for all custom version gates. |
| [db75331](https://github.com/rustdesk/rustdesk/commit/db75331268219adedc271704aab150f109ed751c) | libdrmtap0.6.3→0.6.4 Intel mapped-capture EGL probe ordering | Same pending ABI/integration boundary; raw pin/comment patch fails. Do not relax the existing ABI rejection or claim hardware capture from upstream tests. |

## OpenSSL: actual bytes, scope and unresolved validation

Current lock: openssl0.10.68, openssl-sys0.9.104, native-tls0.2.12, cc1.2.13 and openssl-src300.5.3+3.5.4. These are not the upstream comment's0.10.78/0.9.114 wrapper versions. The focused lock patch is available for review but remains unapplied.

Both complete registry archives were independently SHA256-checked against the exact lock digests:

| Package | Bytes | SHA256 |
| --- | --- | --- |
| openssl-src300.5.3+3.5.4 | 10565856 | dc6bad8cd0233b63971e232cc9c5e83039375b8586d2312f31fda85db8f888c2 |
| openssl-src300.5.5+3.5.5 | 7041984 | 3f1787d533e03597a7934fd0a765f0d28e94ecc5fb7789f8053b1e699a56f709 |

The crate source range [f08cb16..8236062](https://github.com/alexcrichton/openssl-src-rs/compare/f08cb164396d1a380340049719531fe57c904326...82360627527a85feefe41e2c1f2b2911c16c3109) contains7 commits/6 net repository files, including its OpenSSL gitlink. Actual archive manifests contain3761→2386 files with3186 added/removed/modified paths (3162 inside openssl/). Counts include packaging exclusions and formatting; they are not3186 distinct functional/security changes. The package removes many docs/tests/CI files, changes exclude rules and adds wrapper target branches for MIPS/SPARC and cross-MinGW no-quic. The Rust wrapper is therefore not byte-identical. Both packages keep the cc requirement1.0.79 and declare no rust-version; this does not prove compatibility with our locked Rust toolchains.

The actual vendored OpenSSL gitlink is c1eeb9406b6142148f267594197d853403d10208→67b5686b4419b4cb8caa502711c41815f5279751 (3.5.4→3.5.5),211 historical commits. GitHub's compare file list stops at300 entries; it is not a complete net-file count. Complete archive manifests, rather than that capped list, were used for byte-scope accounting.

[OpenSSL's release notes](https://openssl-library.org/news/openssl-3.5-notes/index.html) classify3.5.5 as a security patch; they also list the later3.5.10 security release dated2026-12-01. Thus upstream's3.5.5 bump must not be described as the latest or comprehensive security update. This review establishes neither exploitability in RustDesk nor an unaffected guarantee.

The Rust binding advisories are separate from the vendored C library: [RUSTSEC-2026-0474](https://rustsec.org/advisories/RUSTSEC-2026-0474.html) concerns ocsp_responders; [0476](https://rustsec.org/advisories/RUSTSEC-2026-0476.html) concerns padded AES key-wrap update; [0477](https://rustsec.org/advisories/RUSTSEC-2026-0477.html) concerns cipher_update_inplace and is fixed in0.10.80, not0.10.79. Their affected-function conditions cannot be dismissed solely by a comment or package name. No real credentials, private certificate or production logs were inspected.

Before selecting this dependency change, verify actual vendored compilation/linkage under locked Linux and Android toolchains, accepted valid certificates and rejection of invalid/hostname-mismatched certificates on the actual native-TLS path, account/API and transport compatibility, and real package ABI/16KB rules. The retained Telegram strict-certificate tests exercise Rustls, so their prior success is not new native-OpenSSL compatibility evidence. Do not add invalid-certificate fallback, change the approved runtime/FFI entries or mix in older openssl/zstd/rustls dependency scopes to force a pass. A future adopted change still needs the full same-source desktop/mobile release gates.

## DRM and Windows capture boundaries

Upstream's [0.6.1→0.6.3 dependency range](https://github.com/rustdesk-org/libdrmtap/compare/12600215d37ae66417a8dcef1e56c01ccf2933ac...d31b23421681002b4877a2f62bffbe2f915de099) is24 commits/50 net files. Its [0.6.3→0.6.4 range](https://github.com/rustdesk-org/libdrmtap/compare/d31b23421681002b4877a2f62bffbe2f915de099...bea9bafe4a87a2aa6b9b80c3e0eceb5e8ae5da3b) is8 commits/20 net files. From our actual5936a7a pin to bea9baf the full range is94 commits/76 net files, including the earlier pending62 commits. It changes packet/HDR conversion, cached connector state, Intel mapping/EGL and helper/wire paths; it is not a two-line compatible upgrade.

Our drmtap_dl gate requires major0/minor5; directly repointing to0.6.x would be rejected by that guard. Upstream's level3 ABI statement does not replace our mirrored-struct/version/packet/privileged-helper/session-revocation validation. Keep the existing gate, fallback and real native tests; do not remove rejection to make the pin load. Upstream real-device tests can skip hardware-specific branches and do not constitute this fork's HDR/i915/physical capture acceptance.

The Windows display-start patch adds a call and helper using crate::privacy_mode::PRIVACY_MODE_IMPL_WIN_VIRTUAL_DISPLAY, which is already publicly defined in our tree. It describes activation changes associated with#17090, whereas our retained ensure_virtual_display still plugs the display and can wait1s. A text check does not establish successful compilation, ownership/permission behavior, first-frame display notification, duplicate decoder resets, multiple subscribers or display restoration. No native failure or reproduction of#17567 in our fork is claimed. This Windows-host privacy path is not a Mac performance fix.

The official32-bit workflow remains absent. Own x64 already extracts usbmmidd with PowerShell; the earlier private Flutter SDK unzip prerequisite remains. Private SIGN_BASE_URL sentinel and independent Ed25519 update metadata have different roles and stay unchanged. The generic bump script was not executed; its official change does not cover every maintained OHOS/desktop/mobile version location by itself.

## Preserved state and regression surface

No upstream patch was applied. Raw text checks pass only for the comment, openssl-src lock entry and Windows video-service patch; official-workflow and both DRM pin patches fail at existing contexts. No new native/Widget/SDK/device regression, candidate or formal build, package or release was produced. Existing1.5.19 proofs remain valid for their original scope only; no same-version rebuild or tag move occurs.

This record change touches only .github/upstream-baseline.json observation fields/pending list, UPSTREAM_SYNC.md current metadata and this review document. Runtime regression surface is empty; all19 prior integration records and continuousd46 remain unchanged. DraftPR #16 retains source heade6027e1, and PR #3 remains unmerged.

Keep OSS hbbs/hbbr and independent approved accounts, admin review/data isolation/session revocation, rdoss credential filtering, strict Key/device consent/TOTP/E2E, Mac Spaces/input/view-only/modifier release/permission refresh/signature loading, Secrets/noreply/no official reporting, and signed two-confirmation desktop updates. Keep Android's persistent certificate/system authorization, iOS ARM64 simulator-only and OHOS API20 Beta1 unsigned preview boundaries, sharing off by default, system consent and stop/revocation, new iOS/OHOS view-only behavior and the explicit phone-sharing-entry-only runtime exception. No production service, backend, key, firewall, proxy, user application or permission was changed.
