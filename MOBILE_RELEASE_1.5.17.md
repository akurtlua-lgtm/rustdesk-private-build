# 1.5.17（构建85）发布与兼容记录

2026-12-03，桌面稳定版和Android正式版1.5.17已发布；iOS ARM64模拟器开发预览、OHOS未签名开发预览同源发布。所有渠道标签固定在经测源码，手机渠道不替换桌面latest。

固定源码为 `a2ea1f889fa7de78e61d24a254b14e09ab58380f`。基于已经合入 main 的移动1.5.16源码，只采用上游805b5a5的重复等待画面提示清理及其一个行为回归；继承此前桌面安全修复和手机共享实现，不合入PR #3或PR #16的待验证范围。

| 渠道 | 下载与范围 |
| --- | --- |
| 桌面稳定版 | [v1.5.17](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.17)：Windows x64 EXE/MSI、Mac ARM/Intel DMG、Linux x64 DEB及两种RPM，完整七包。M芯片选择aarch64.dmg。 |
| Android正式版 | [android-v1.5.17](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/android-v1.5.17)：原有持久证书签名的ARM64 APK。兼容APK的旧版鸿蒙可尝试此包，不据此声称所有机型已验收。 |
| iOS开发预览 | [mobile-preview-v1.5.17](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/mobile-preview-v1.5.17)：ARM64模拟器应用和广播扩展，不能安装到iPhone；同标签的Android包不是最终正式渠道。 |
| 原生鸿蒙开发预览 | [ohos-preview-v1.5.17](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/ohos-preview-v1.5.17)：API20 Beta1 SDK实际编译的未签名ARM64 HAP，需要开发者调试签名与真机条件。 |

## 来源、回归与签名

候选桌面[47012887941](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47012887941)、Android/iOS[47014313090](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47014313090)、iOS原生[47014331954](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47014331954)和OHOS[47014319474](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47014319474)均固定同一源码。候选发布入口按门禁跳过，实际载荷和必要回归通过后，同一提交经PR #19非强制快进main。

桌面[正式47029553281](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47029553281)九任务成功，实际完整七包独立下载，核对来源、大小、SHA256、归档CRC和包格式。SHA256SUMS、API摘要、更新元数据及.sig一一匹配，使用固定独立Ed25519公钥验证签名，标签仍指向上述源码。仅在此验证完成后才启动手机[主分支47042070422](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47042070422)。

桌面两轮原生回归保留并通过：Linux252项根crate、2项PipeWire及24项base；Windows271项根crate、2项clipboard及19项base（原有3项忽略）；Mac ARM272项根crate、22项clipboard及21项base；Mac Intel1项新进程core/Flutter加密初始化。两种Mac均185项Dart通过、2项原有跳过，实际执行新增等待提示用例及既有账号界面回归。账号信令过滤、HTTPS预设、严格Key、私有更新版本/签名、Linux实际bundle加载、Mac签名加载和Windows ConPTY回归均保留。

iOS使用实际SDK18.5 ARM64模拟器应用、广播扩展、15秒启动存活及共享入口UI测试，并保留较新SDK接口编译检查。原生验证包含2项合成媒体测试、4项真实加密主机回环和1项新进程初始化，覆盖设备密码/TOTP、仅查看、停止撤销、单运行环境及过期回调拒绝；它们不等于系统录屏、广播扩展真机启动或跨网络远控已实测。

手机main六任务全部成功，真实归档原始API摘要、编译载荷、包身份/架构/版本和实际日志隐私验证通过。发布APK的持久证书SHA256为`d2efe3cbfb21eacccfa88a6b4e8866fc5899f8278cc3930010cac956aaa8ffdc`，v1/v2/v3签名均通过，除签名条目外与同run未签名APK的全部ZIP载荷一致；iOS发布ZIP与同run原始载荷完全一致。实际签名APK在隔离ARM64 Android17/API37的4KB、16KB模拟器从1.5.16+84覆盖升级至1.5.17+85，安装身份保持并存活15秒。16KB模拟器经正常应用提示和系统Share screen授权启动，正常Stop service确认后MediaProjection为null，辅助功能控制保持未启用；API37活动状态dump在有效字段后仍有系统诊断异常，未将其称为无异常录屏或帧传输验收。独立读回Android正式及OHOS预览的每个发布资产摘要/大小、清单和来源标签均匹配，桌面latest仍为v1.5.17。

| 最终手机载荷 | SHA256 |
| --- | --- |
| Android签名APK | 45e1ed4b64e785ed98689354d77eaa45b1a2365589c75a074747d655f0b0b805 |
| iOS模拟器应用ZIP | 3e83e872dab299d053f9edd733aabbc354b6bbf5768c0d524f91097c71eb911e |
| OHOS未签名HAP | 76808d5208787b5199671a5c8c121a4cba190322974ebbdebb45f11eaf07d7fc |

## 权限、限制与改动面

开源hbbs/hbbr和独立HTTPS账号后台、管理员审核注册、账号/设备资料隔离与会话撤销保持。`rdoss_v1_`凭据仍在共用信令入口过滤，设备密码/人工授权、严格licence_key和端到端加密保留；账号和设备清单不作为原生远控账号ACL。Mac空间切换、键盘/仅查看限制、修饰键释放、权限刷新和签名加载保持。

新增iOS/OHOS共享仍仅查看，源码默认关闭，开发包显式启用后仍需系统授权并执行停止撤销；Android既有系统授权控制保持。专用Tokio运行环境仅在手机独立共享进程的明确启动入口创建，不嵌套或藏入通用helper。Windows/macOS继续用户确认下载、独立签名/包身份/版本/架构/大小/SHA256校验，再确认安装与重启；活动会话或状态不明时拒绝安装。Linux和手机保留各自手动安装渠道，手机不请求或安排桌面更新。

相对于发布前main的e239ad5，唯一既有运行路径变化为`flutter/lib/models/model.dart::showConnectedWaitingForImage`中重显提示前调用既有清理函数，防止同tag旧overlay失去关闭入口；不增加状态，不关闭连接，不清理其他会话或权限提示。首次显示及其回调保持原路径。一个新增Flutter VM行为用例覆盖重复显示后关闭不残留。原实现本地明确失败，修复后通过；测试profile和忽略的桥接生成文件未进入源码提交，也未在本地运行桥接生成器。

其他既有文件仅同步一致版本：Cargo.toml、Cargo.lock、libs/portable/Cargo.toml；flutter/pubspec.yaml；两RPM spec；private-build、private-mobile-build、private-ios-hostcore、private-ohos-build四工作流；harmonyos/AppScope/app.json5；UPSTREAM_SYNC.md记录范围。没有修改依赖来源或子模块。原生OHOS不运行Flutter界面，本轮HAP是同源版本更新和兼容重编译，不声称该Dart提示修复改变了鸿蒙原生界面。

此修复处理重连提示残留，不表示采集器创建失败、实际传输中断、帧率或网络延迟问题同时被修复。没有新增手机真机或跨网络实测；iOS仍需开发者签名、App Group/Keychain及真机验证，OHOS公开Beta1 SDK结果不代表商业系统签名和录屏验收。Mac仍未公证，旧系统物理设备、真实portal/uinput及安装重启未逐机验收；严格Clippy的共享库既有告警不宣称通过。没有改变生产服务器、后台、密钥、防火墙、代理、本机应用或权限。

后续上游订阅按拥有者最新要求覆盖现有手机平台，继续区分Android正式、iOS模拟器和OHOS未签名开发渠道。其余新上游范围见UPSTREAM_REVIEW_20261203.md；只有805单提交在完整发布验收后记录已集成，连续d46及原有部分记录保持，其余78项继续待审。发布后文档提交不移动标签或重建同版。
