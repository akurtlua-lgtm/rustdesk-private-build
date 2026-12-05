# 1.5.18（构建86）发布与兼容记录

2026-12-05，桌面稳定版、Android正式版、iOS ARM64模拟器预览及原生OHOS未签名开发预览均已发布。所有标签固定在经测源码 `cd88e74fda865a169474d43d9ec65c887699ef82`，手机渠道不替换桌面latest。

本版只适配Telegram通知的令牌Debug/URL脱敏、严格证书且无无效证书降级请求，以及保留工作流的不持久化checkout凭据和hash锁定签名依赖。同步/FFI入口、运行环境、其它HTTP路径、生产依赖和子模块保持；其它待审上游范围及PR #3旧剪贴板风险未纳入。

| 渠道 | 下载与范围 |
| --- | --- |
| 桌面稳定版 | [v1.5.18](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.18)，release470005237：Windows x64 EXE/MSI、Mac ARM/Intel DMG、Linux x64 DEB及两种RPM，完整七包。M芯片选择aarch64.dmg。 |
| Android正式版 | [android-v1.5.18](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/android-v1.5.18)，release470058370：原有持久证书签名的ARM64 APK。兼容APK的旧版鸿蒙可尝试此包，不据此声称所有机型已验收。 |
| iOS开发预览 | [mobile-preview-v1.5.18](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/mobile-preview-v1.5.18)，release470050131：ARM64模拟器应用及广播扩展，不能安装到iPhone。该标签中的Android包与正式渠道载荷相同。 |
| 原生鸿蒙开发预览 | [ohos-preview-v1.5.18](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/ohos-preview-v1.5.18)，release470058745：API20 Beta1 SDK实际编译的未签名ARM64 HAP，需要开发者调试签名与真机条件。 |

## 来源、签名与验收

同源码候选为桌面[47462431808](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47462431808)、Android/iOS[47462436259](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47462436259)、iOS原生共享/加密[47462451715](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47462451715)及OHOS[47462440852](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47462440852)。原始归档的API大小/SHA256、实际载荷和23份完成日志均验证通过，候选发布入口跳过。独立源码及合并就绪审查通过后，同一提交经[PR #20](https://github.com/akurtlua-lgtm/rustdesk-private-build/pull/20)非强制快进main。

桌面[正式47471865688](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47471865688)九任务成功。四个正式原始ZIP完整下载，核对七包来源、大小、SHA256、CRC和包格式；正式资产API摘要、SHA256SUMS、独立Ed25519更新元数据及.sig一致，使用固定公开验证公钥独立验签。标签固定上述包源码，v1.5.18为stable/latest。

两轮四桌面平台均实际执行三个Telegram安全用例：Debug两个令牌字段、两条既有请求的选择范围，以及临时自签名TLS服务器的单次连接拒绝和错误脱敏。测试密钥仅在内存生成，不读取真实bot配置或访问Telegram。Linux根crate255项、真实PipeWire2项及base24项通过；Windows根crate274项、clipboard2项、base19项通过（原有3项忽略）；Mac ARM根crate275项、clipboard22项、base21项通过。Mac Intel执行1项新进程core/Flutter加密初始化及3项Telegram测试，未宣称执行其完整Rust套件。两种Mac均185项Dart通过、2项原有跳过。rdoss过滤、HTTPS预设、严格Key、更新签名/版本、Linux实际bundle加载、Mac签名/加载/快速重试及Windows ConPTY门禁保留。

上述桌面验证完成后，才启动手机[main47480080954](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47480080954)，六任务全部成功。APK/iOS原始归档与发布资产、来源提交、包身份/架构/版本和实际日志隐私通过。安卓持久证书SHA256为 `d2efe3cbfb21eacccfa88a6b4e8866fc5899f8278cc3930010cac956aaa8ffdc`；v1/v2/v3均有效，签名条目之外的全部ZIP载荷与同run未签名编译包一致。iOS发布ZIP与同run原始载荷逐字节一致。

真实签名APK在专用ARM64 Android17/API37的4KB、16KB模拟器从1.5.17+85覆盖升级至1.5.18+86，UID及首次安装时间保持、进程存活15秒。16KB模拟器经正常应用安全提示及系统Share screen授权启动，正常Stop service确认后MediaProjection为null，辅助功能控制未自动开启。API37活动dump在有效投影字段后仍有系统诊断异常，记录该边界，不称为无异常录屏、真实帧传输或真机/WAN验收。测试后两台专用模拟器正常退出，空的私有ADB5041已关闭；默认5037及用户真机未使用。

iOS使用SDK18.5实际模拟器应用、广播扩展、15秒启动存活和共享入口UI测试，并保留较新SDK接口编译。原生验证保留3项有界采集缓冲、7项协议/取消策略、2项合成媒体、4项真实加密主机回环及1项新进程初始化，覆盖设备密码/TOTP、仅查看、停止撤销、单运行环境和过期回调拒绝。它们不等于系统录屏、广播扩展真机启动或跨网远控实测。OHOS继续使用原同源候选HAP及其真实SDK/ABI/权限证明，不冒称main重建或商业系统验收。

两个手机发布器完成前main保持包源码。独立读回四个渠道的每个发布资产大小/摘要、清单和标签均匹配，Android正式为非预发布，iOS/OHOS仍为预览，桌面latest保持v1.5.18。

| 最终手机载荷 | SHA256 |
| --- | --- |
| Android签名APK | 5be32152992e3189220571470d155c0955bac42c7b477e925025fd4ef105b9d8 |
| iOS模拟器应用ZIP | 7d6264462ede71fef1e1cf5759173a732b619d586df748ee094cbb3c0fca2997 |
| OHOS未签名HAP | 50a75b7286a189787fbdcab7a4c4dbb8447a3d3cb8e7b267e3b59678858fb414 |

## 保留边界与回归面

开源hbbs/hbbr与独立HTTPS账号后台、管理员审核注册、账号/设备资料隔离和会话撤销保持。rdoss_v1_凭据在共用信令入口过滤；原生连接继续由严格licence_key、设备密码/二次验证或人工授权及端到端加密保护，账号资料清单不称为原生远控账号ACL。Mac空间切换、键盘/仅查看限制、修饰键释放、回前台真实权限刷新和签名加载保持。

新增iOS/OHOS共享保持仅查看、源码默认关闭，开发包显式启用仍须系统授权并可停止撤销；Android既有系统授权控制保持。专用Tokio运行环境仍仅在手机独立共享进程明确启动入口创建，不嵌套或藏入通用helper。本次Telegram适配不扩大该例外。

Windows/macOS继续用户确认下载、验证独立更新签名/包身份/版本/平台架构/大小/SHA256，再确认安装重启；活动会话或状态不明时拒绝安装。Linux与手机保持手动安装渠道，手机不请求或安排桌面更新。配置由Secrets注入，提交使用noreply，官方指纹上报保持关闭；安装包预设可提取是既有边界。

相对于发布前main f1ba484a，既有运行路径变化仅为 `src/auth_2fa.rs` 的Telegram Debug及严格请求函数，以及 `src/common.rs` 的三行同路径分流；它保护两条原有异步/同步调用并保持FFI签名，其它HTTP实现不重写。三项测试使用既有锁定rcgen/tokio-rustls的直接测试声明，不升级生产包。现有bridge/private-build流程改变checkout持久凭据、签名依赖安装和Intel测试执行；其余Cargo/portable、Flutter、RPM、OHOS及三个手机工作流只同步必要版本/构建号，UPSTREAM_SYNC.md记录范围。新签名requirements文件与上游blob一致，五个真实wheel摘要已核验。未混入托盘、文件管理/键栏交互、AppImage、图标、Italian、清理import或旧待审依赖范围。

此版处理上述安全与构建范围；实际采集和跨网性能按既有实现。没有新增手机真机或WAN验收；iOS仍需开发者签名及真机条件，OHOS公开Beta1 SDK结果不代表商业系统签名和录屏验收。Mac仍未公证，临时签名更新可能要求系统重新确认隐私权限。没有更改生产服务器、后台、密钥、防火墙、代理或用户本机应用/权限。

发布后只记录精确范围：9cbafa5兼容适配完成；711d026/f50d282仅私有保留流程已采用，缺失官方流程继续pending。原13条集成/部分记录保持，现16条记录、90项pending；连续d46不变，观察到57d3124，PR #16承接64项新增及26项旧范围，PR #3风险不合入。后续文档提交不是安装包源码，不移动标签、不重建同版。
