# 2026-12-13 upstream review and published 1.5.19

Published package source is `abccbfb53d2998a2abc95ee6fc8976b6efabca57` (1.5.19+87), merged exactly through PR #21. All four channels have completed publication and independent asset/tag readback. See [MOBILE_RELEASE_1.5.19.md](MOBILE_RELEASE_1.5.19.md) for actual runs, hashes, limits and regression surface. The candidate chronology below describes superseded attempts; their evidence is not final-source acceptance.
Candidate parent is `c98ed9e264433c26bba7858abd917cf6d6a9d362`.
The unpublished December 8 temporary checkout and test evidence are no longer present.
This checkout recovers the same single functional adaptation and runs fresh checks; the old diff hash and prior local test summary are not current acceptance evidence.

## Exact observed range

`2be01200ef90041fa6ba7063af1117b10241ef1e..573e6a600fc52825eacef7e1e83d78af4635b713`: 31 ordered commits, 55 net files.
No gitlink or .gitmodules changes occur in this exact range. Own hbb_common remains `450cc1d7b729cfa8d19b5a7527c9cc2fe54cf5eb`.
The latest official stable release is now 1.5.5, published_at 2026-12-08T11:40:02Z; it does not lower our independent version.
Release observation is separate from source integration.

## Selected candidate scope

`634e41c450d33aee1cac6ce7013d685f89b33263`: do not construct a reactive close-button observer for a nonclosable connection-manager dropdown row.
The one added collection-if in `flutter/lib/desktop/widgets/tabbar_widget.dart` keeps the existing observer body, callbacks, selection and closable-row behavior unchanged. It avoids a GetX observer with no observable read on nonclosable rows.
The exact upstream 35-line visible-behavior regression is added at `flutter/test/cm_tab_dropdown_test.dart`.
No new state, lifecycle, Rust/Flutter application dependency, FFI, Tokio runtime, protocol, device authorization or native remote-control ACL is introduced.
All maintained desktop/mobile version locations advance together to 1.5.19+87.

Also adapt `5a22fc24c1a6ad0112ada72a3c8d899a8bca211c` only to the maintained private Windows workflow: ensure unzip is available before installing Flutter. Initial Windows job150949852297 proves unzip was missing, SDK extraction failed, and the next step could not find flutter; native tests did not run. The upstream eight-line prerequisite block is added before the unchanged Flutter action, with no runtime/dependency/feature or publication-gate changes.
The deleted official workflow is not restored. This is partial adoption of the applicable private equivalent; keep the upstream item pending for its absent official-file scope.

Also adapt `f73f58cc0a51b979a4b544f5a3dcb577add5651d` only for the existing Intel Mac private job. The superseded revised Intel job150953863178 was still in `brew install llvm create-dmg` from05:55:57Z before cancellation. Upstream issue17569 documents this identical command compiling LLVM and dependencies until the six-hour limit, before RustDesk starts. Our locked clang-sys1.8.1 searches existing llvm-config/Xcode libclang before default directories and reverses candidates before equal-version selection; No private macOS step sets LIBCLANG_PATH/LLVM_CONFIG_PATH or explicitly selects the newly installed Homebrew libclang.
Select only create-dmg on x86_64; preserve the prior `brew install llvm create-dmg` command on aarch64. No LLVM version or Rust/Flutter dependency is upgraded, no LIBCLANG_PATH override/fake binding is introduced, and native cargo builds/tests remain the acceptance proof. The upstream change removed Homebrew LLVM for both Mac paths; our ARM and missing-official-workflow remainder stay pending.
Source09d827a results, including the independently verified OHOS archive, are retained as intermediate-source evidence only. They do not certify the final revised source.

Initial source158ccde13da358f02ed05d038056068e1c68f4c0 results are retained separately and cannot certify the revised source. After review, stop superseded candidate runs and execute one complete same-source matrix.

## Observed items and final disposition (only the three selected scopes were adopted)

- `e37f7bd237b941fdede02b33d4b0e5e780c987d8`: feat: optionally close other connections with the remote desktop window (#17447)
- `634e41c450d33aee1cac6ce7013d685f89b33263`: fix(flutter): show hidden sessions in the CM tab dropdown (#17444) — selected scope completed and formally published as1.5.19.
- `bab3574a5ab2721d0e77449baa5f02e3aabca3f6`: Update it.rs (#17459)
- `1eb550422e720d18b0ecef1921d78aa42f48a678`: fix(clipboard): take ARBOARD_MTX before the macOS file-url ownership check (#17435)
- `23eb7e7c40ef8aefa306619a6260499c94156288`: revert(clipboard): drop the macOS file-url ownership check (#17328, #17435) (#17476)
- `d9081d5b532659b08d74620d6289dd3bdf7c1d88`: fix(clipboard): honor file-only mode on Windows (#17463)
- `aa6cdc2712c93473b1a2376505ce20ff584a6421`: feat(client): add options to hide camera, terminal, and TCP tunneling menu entries on the controller (#17442)
- `6b2b07e7444b9aed57de781059f7389738d9ec8f`: docs(agents): run end-to-end tests on GitHub-hosted runners
- `e221ce369c203ee73aca3541fcca336b07d32845`: docs(agents): push-triggered e2e workflows, Windows runner test accounts
- `95d37867e4bafd5ddb9b0d39919ad054f794d398`: fix(windows): authenticate the portable service IPC server before sending its token (#17455)
- `c79b29fb2ab8524575ddae580520744a95a7e1e1`: fix(linux): revoke uinput connections on logind session changes (#17483)
- `c8fcee54fa301850cbe22190e0c2dc38ba4f67bf`: 1.5.5
- `c9ff2ed29dfec963e6130db13dbf5f6e57fc6c3a`: docs: add Bengali README translation (#17499)
- `3f009d166548db8110cd890c8582ee4dc919b9b4`: docs(agents): trim the runner e2e rules, add PR screenshots via secret gist
- `9dd97669d5bc734c69d77c940359f727726e0bfc`: fix(windows): print g_lastMsg as data, not as the format (#17527)
- `aeb98a2b8c731cd0dca526701307ea3d734a3bfa`: fix(windows): use named mappings for portable service (#17516)
- `471555e847983bdafbc11438f2a19eb373c32cdb`: fix(windows): deny Low-integrity reads of the portable-service mapping (#17534)
- `16509d16a2f7c971c04293d6b27d62432e744387`: fix(flutter): save the peer window size instead of its offset (#17533)
- `689a3d0e9d2298ba9640ad24c74bcb642ee941fe`: fix(wayland): place a portal stream at the output its mapping_id names (#17540)
- `305f716da1ec1e4449176858a50d2f0363ea9cc9`: fix(clipboard): offer a copied image once on Linux (#17539)
- `cd3d85bcc57c4ce596a21786a7c6706e9e327a9c`: fix(keyboard): keep Caps Lock on a macOS peer across non-letter keys (#17552)
- `31eebef34c190c902d29ebefe48e15be4f1015b8`: perf(linux): cache the display server behind get_error (#17547)
- `8a9417231c921530d75dc7426c44077c27629ced`: fix(macos): restore the main window on a display above the primary one (#17554)
- `64031c98c18d72e9cd6f1be7cfa22dae2ebd2234`: ci: name the universal Android APK artifact explicitly (#17561)
- `5a22fc24c1a6ad0112ada72a3c8d899a8bca211c`: ci: make unzip available before installing Flutter on Windows (#17560) — private prerequisite selected above; absent official-file scope remains pending.
- `4029d3d220b72f4c635b5061a8aae55323f7197b`: fix(mobile): keep the virtual mouse wheel and buttons inside the safe area (#17537)
- `f73f58cc0a51b979a4b544f5a3dcb577add5651d`: ci: stop installing Homebrew LLVM for macOS builds — private Intel prerequisite selected above; ARM/official-file remainder stays pending.
- `af2fb02c42dbdee2fb350e50a6cde035063d7386`: ci: remove the unused playground workflow
- `f8c0e7424c33d368f6ebae2a379c55099064316f`: fix(windows): match the privacy mode 2 display to a 100% primary display (#17564)
- `6096f1d94a887644c7e831b8194c9b991b520857`: perf(linux): best-effort return of a finished decoder's heap to the system (#17573)
- `573e6a600fc52825eacef7e1e83d78af4635b713`: deps: bump openssl to 0.10.78, zstd-safe to 7.4.2 and zstd-sys to 2.2.0

The macOS ownership-check add/lock/revert sequence does not fix PR #3's Windows old-receiver empty-file issue. Our current path lacks that ownership feature; no removal is needed in this candidate.
Windows portable IPC authentication and named-mapping/Low-integrity restrictions require the exact retained IPC/startup/token boundaries and native launch regressions, including the older pending authentication changes. Source inspection alone does not prove compatibility or exploitation.
Linux logind/uinput revocation requires seat/session/greeter/closing behavior and existing service/input/mobile-stop regressions. Heap trimming and display-server caching introduce lifetime/state changes and are not copied into this focused fix.
Wayland mapping, Linux image clipboard, Mac Caps Lock/window restoration, peer geometry, mobile safe-area layout and optional hidden menus remain separate behavioral scopes. Their new tests are not claimed to pass here.
The Windows format-string patch affects the virtual-display controller C source; this candidate does not rebuild or claim to harden that separate DLL.
The dependency commit changes four exact registry packages (openssl 0.10.68→0.10.78, openssl-sys 0.9.104→0.9.114, zstd-safe 7.1.0→7.4.2, zstd-sys 2.0.11+zstd.1.5.6→2.2.0+zstd.1.6.0). These upgrades require dependency/native/ABI compatibility review; no vulnerability exploitation is asserted.
Upstream policy, translations, official version, deleted/foreign workflows, Web/RISC-V or extra architectures are not adopted. The only CI adaptations are the required Windows unzip prerequisite and Intel-only Homebrew LLVM avoidance in the existing private workflow; ARM retains its prior prerequisite command.

## Gates, preserved boundaries and regression surface

All four same-source candidates passed before the main release sequence. Desktop publication and independent formal verification completed before the main-mobile run and the two final phone-channel promotions. The baseline stayed byte-identical until all four channels were published and independently read back.
The postpublication baseline records only634e41c as complete and5a22fc2/f73f58c as applicable private-workflow partial adoption; continuous d46 and all16 prior records remain exactly. Observed573 is not the continuously integrated boundary:131 items remain pending, with19 complete/partial records; PR #16 tracks105 new and26 old items.
PR #3 and unrelated PR #16 scopes are excluded.
Two independent source and two independent merge-readiness reviews passed. Final candidates were49077856600/49077859697/49077905438/49077862663; main desktop49092552123 and main mobile49101283969 completed successfully. Seven actual desktop packages, independent Ed25519 metadata/.sig, mobile persistent signing/same-run payload checks, owned ARM4K/16K1.5.18→1.5.19 upgrades and normal16Ksystem-consent/start/stop all passed.
Main stayed at the package source until both phone publishers finished. Later record commits are not package source, and no published tag is moved or same version rebuilt. API37 projection dumping still has a diagnostic exception after valid active-projection fields; actual frame transfer, physical devices and WAN sessions are not claimed.

Only existing runtime file changed is `flutter/lib/desktop/widgets/tabbar_widget.dart`, specifically nonclosable rows in the existing dropdown. The private Windows workflow also installs the missing SDK extraction prerequisite when needed. The private Intel Mac prerequisite avoids the known unused Homebrew LLVM source build, retaining existing libclang discovery and the ARM prerequisite command. Both build changes are necessary to reach their existing native tests and packaging. Other existing modified files contain consistent version metadata or documentation.
OSS hbbs/hbbr and independent approved HTTPS accounts, registration approval/data isolation/revocation, rdoss_v1_ filtering, strict licence_key, device password/TOTP/manual consent and E2E remain.
Mac Spaces/input/view-only/modifier release/permission refresh/signature loading, Secrets/noreply/no official reporting and independently signed two-confirmation desktop updates remain.
Mobile sharing defaults off, retains system consent and stop/revocation; newly added iOS/OHOS sharing remains view-only. Android keeps existing system-consent input. Runtime exception remains only the explicit independent phone-sharing entry.
Android uses the persistent certificate; iOS remains ARM64 simulator-only; OHOS remains unsigned API20 Beta1 preview. No physical capture/frame transfer/WAN claim follows from simulator/synthetic checks.
No production server, account backend, keys, firewall, proxy, user application or permission changes.
