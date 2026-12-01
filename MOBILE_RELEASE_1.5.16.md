# 移动端 1.5.16（构建84）兼容合并与发布记录

2026-12-01，PR #17 已将同一验证源码 `dca64c21c907c55062fab0ac910438c09a6b0c4f` 合入 main。Android 正式版、iOS ARM64模拟器开发预览和原生OHOS未签名开发预览已分别发布。桌面稳定最新版继续为 v1.5.15；手机发布不替换桌面 latest，不重建或移动既有标签。

| 平台与下载 | 当前验收与分发边界 |
| --- | --- |
| [Android ARM64 正式 APK](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/download/android-v1.5.16/rustdesk-1.5.16-android-arm64.apk) | 沿用持久证书，可覆盖升级同签名版本。已在Android17 ARM64 4KB/16KB虚拟机从1.5.14+82覆盖到1.5.16+84，保留安装身份并存活15秒；16KB虚拟机完成正常系统录屏许可、启动和停止撤销。 |
| [iOS ARM64 模拟器开发包](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/download/mobile-preview-v1.5.16/rustdesk-1.5.16-ios-simulator-arm64.app.zip) | 完整应用及广播扩展编译、身份/符号/架构检查、模拟器安装启动及共享入口测试通过。不能安装到iPhone，不是App Store/TestFlight包。 |
| [原生OHOS ARM64未签名HAP](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/download/ohos-preview-v1.5.16/rustdesk-1.5.16-ohos-arm64-unsigned.hap) | 固定公开API20 SDK 6.0.0.47/Beta1实际构建，原生ABI/依赖及必要权限通过。需要开发者调试签名和商业鸿蒙设备条件，不能当作普通用户可直接安装的正式包。 |

旧版可运行APK的鸿蒙可使用Android包；不据此宣称全部机型验收。新增iOS/OHOS共享为仅查看；Android原有系统授权后的控制能力保留。

## 已通过的来源、兼容和发布门禁

候选四项工作流全部来自上述同一提交：[桌面七包及原生回归46377416974](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/46377416974)、[Android/iOS开发构建46377892333](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/46377892333)、[iOS采集/主机核心46377281063](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/46377281063)、[OHOS SDK/HAP46377280711](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/46377280711)。候选发布入口均按门禁跳过；完整七个桌面实际产物的来源、格式、CRC、大小和SHA256及必要账号/Key、加密、Mac、Linux与ConPTY回归已独立核验，再将同一源码合入main。

[主分支移动签名46551574162](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/46551574162)六个任务全部成功，Android长期签名密钥仅进入main最终任务，未在本机读取。两份实际构建归档完整下载后与Actions API摘要一致；六份实际日志隐私、平台/版本/架构与回归记录通过。公开四项手机预览资产全部核验API大小/摘要和源提交，实际签名APK通过v1/v2/v3和固定证书检查，与同次main的unsigned APK非签名内容逐文件一致；iOS公开ZIP与同次main已测载荷逐字节一致。没有把其他run或候选缓存当作主分支产物。

Android证书SHA256：`d2efe3cbfb21eacccfa88a6b4e8866fc5899f8278cc3930010cac956aaa8ffdc`。实际APK SHA256：`ee7b930f85f8536c51ed6a02639fba1158197961ffa3d1235a3d86d2255d9ea7`。iOS公开ZIP SHA256：`ca867d30022d9695bca88234094d38b0d3bcaba575eef3b6c2602d675d5a338a`。OHOS HAP SHA256：`93d0a6dffb53ead734b67ea4cdcc1ff7f26adf1cdff70e75ad423caf513a4e7e`。各发布页提供SHA256SUMS；Android正式页和OHOS预览页的完整API摘要、元数据及标签已独立回读，与实际载荷一致。

iOS回归包括三项帧缓冲、七项手机权限/停止策略、两项SDK媒体测试、四项真实加密主机回环、单独新进程加密/TOTP回归，以及实际模拟器15秒启动和一个共享入口UI测试。真实运行/媒体记录来自SDK18.5；Swift兼容矩阵另包含固定Xcode27镜像，27.1 SDK归属根据该运行镜像的默认SDK说明推定，不冒称日志逐字段直接查询或iOS27真机录屏实测。OHOS为同一已合入main源码的候选构建，保留46377280711原始来源，不冒称main重建。

注册仍须管理员审核；账号/设备资料隔离、会话撤销与HTTPS API沿用原后台。严格licence_key、设备密码/TOTP/人工授权、端到端加密和中央rdoss_v1_信令过滤保持，账号及设备清单不作为原生远控ACL。Mac Spaces/输入限制/修饰键释放/权限刷新/签名加载、Secrets注入/noreply/关闭官方指纹、桌面双确认Ed25519升级和Linux手动更新保持。手机共享源码默认关闭，开发包显式启用，不把不可用能力伪装为已授权。

## 保留的验收限制

本次没有新增真机、实际手机跨网络会话、远控帧传输、受保护内容和后台系统录屏验收。Android17预览系统的dumpsys在有效projection字段之后存在诊断异常；已保留该异常，并核验正确包名/类型/启动字段和停止后的null状态，此证据只证明模拟器正常系统授权及启停，不等于输出画面已验收。该测试虚拟机的辅助功能保持未启用，没有使用ADB授予录屏/输入权限替代系统对话框。

iOS共享Keychain/App Group仍需开发者签名及真机条件；旧系统广播启动前取消且缺少停止回执时继续失败关闭，不伪造停止。原生OHOS公开Beta1 SDK构建不代表商业系统签名、设备授权或分发验收。额外严格Clippy在未改动hbb_common450的36项既有告警上未通过，不宣称全量lint通过，也未顺带更改该依赖。Mac仍未公证，旧桌面系统/物理uinput/真实portal环境未逐一实测。

本次未改生产服务器、账号后台、密钥、防火墙、代理、本机应用或权限，也未在本机执行Intel组件。测试仅使用本任务专用ARM64虚拟机，停止共享后已关闭并保留验证证据。

## 最终改动最小化与既有回归面

对相对于已发布1.5.15后main的最终差异逐文件复核，未添加顺带清理或无关修复；共享结构和现有签名未为新路径塞入占位参数。新逻辑位于手机/平台模块，未支持或未启用共享时保留既有路径。

| 既有文件 | 必要变化与原因 |
| --- | --- |
| Cargo.toml、Cargo.lock；libs/base/Cargo.toml、libs/enigo/Cargo.toml、libs/scrap/Cargo.toml | OHOS的目标依赖与可选iOS/OHOS共享特性隔离；兼容副本的非OHOS原生源码与原锁定来源逐文件核对。全局依赖路径是实际回归面，必须经过完整桌面及Android构建。 |
| libs/portable/Cargo.toml、flutter/pubspec.yaml、res/rpm-flutter.spec、res/rpm-flutter-suse.spec；两项private构建工作流 | 同步1.5.16/84版本、构建号和标签；iOS模拟器开发工作流显式选择共享变体，普通源码仍默认关闭。现有主分支发布门禁保留。 |
| .github/scripts/build_private_ios_simulator.sh、verify_mobile_artifacts.py、test_mobile_artifacts.py | 完整编译应用和广播扩展，校验真实架构/SDK/符号/包身份，安装并验证模拟器共享入口，严格区分模拟器与真机。 |
| flutter/ios/Runner/AppDelegate.swift、Runner-Bridging-Header.h；flutter/lib/mobile/pages/connection_page.dart | 新增iOS平台共享引导及能力受限入口；新逻辑落在独立平台实现，未启用/不支持时保留旧连接路径。 |
| libs/base/src/lib.rs、libs/base/src/platform/mod.rs | 注册独立的手机只读/停止策略模块；OHOS从桌面Linux实现中隔离，不改变现有平台实现。 |
| libs/scrap/build.rs、libs/scrap/src/common/codec.rs、libs/scrap/src/common/convert.rs、libs/scrap/src/common/mod.rs；res/vcpkg/libvpx/portfile.cmake | 加入手机帧/像素及OHOS目标采集、转换和工具链适配；原桌面硬件编码路径保持，并以实际桌面构建回归验证。 |
| src/auth_2fa.rs、client/file_trait.rs、client/io_loop.rs、client/screenshot.rs、common.rs、ipc.rs、keyboard.rs、keyboard/shortcuts.rs、lan.rs、lang.rs、privacy_mode.rs、ui_cm_interface.rs、ui_interface.rs、ui_session_interface.rs | 这些缩写路径均位于src。将OHOS从按target_os=linux误选的桌面IPC、输入、剪贴板、显示与UI能力中隔离；已有平台条件和既有授权路径保留。 |
| src/client.rs、src/lib.rs、src/platform/mod.rs、src/platform/private_mobile.rs | 仅手机/OHOS启用独立入口、音频及会话生命周期桥接，避免借用桌面后台进程；专用运行环境只在明确共享进程启动入口创建，不嵌套或隐藏到通用helper。 |
| src/hbbs_http/sync.rs、src/rendezvous_mediator.rs | 冲突解决同时保留main的敏感字段省略、空闲心跳、Mac三秒重试，以及手机的目标隔离/共享模块。不能以旧分支覆盖main修复。 |
| src/server.rs、src/server/connection.rs、src/server/display_service.rs、src/server/video_service.rs | 手机目标隔离、显式共享采集及新iOS/OHOS仅查看/停止撤销挂钩；输入、文件/隧道等拒绝检查保留。Android既有系统授权控制及桌面权限/采集路径保持；Windows ConPTY既有测试入口保留。 |
| MOBILE_DEVELOPMENT.md、UPSTREAM_SYNC.md | 区分当前验收状态与历史描述、独立移动发布和桌面latest，观察上游不等于集成。 |

新增iOS/OHOS共享仅查看；Android原有系统授权后的控制能力保留。未把账号/设备清单当作原生远控ACL，未扩大生产部署或改动本机应用、权限、代理。
