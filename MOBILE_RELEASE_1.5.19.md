# 1.5.19（构建87）发布与兼容记录

2026-12-13，桌面稳定版、Android正式版、iOS ARM64模拟器预览和原生OHOS未签名开发预览均已发布。四个标签固定同一经测源码 `abccbfb53d2998a2abc95ee6fc8976b6efabca57`，手机渠道不替换桌面latest。后续记录提交不是安装包源码。

本版只修复不可关闭的CM会话下拉行构造空响应式观察器的问题，采用上游634e41c的一个条件及唯一可见行为回归。另仅适配保留私有工作流的Windows unzip前置依赖和Intel Mac避免Homebrew LLVM源码编译。其它未审范围没有夹带，Rust/FFI/协议、第三方依赖及子模块不变。

| 渠道 | 下载与适用范围 |
| --- | --- |
| 桌面稳定版 | [v1.5.19](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.19)，release480297527：Windows x64 EXE/MSI、Mac ARM/Intel DMG、Linux x64 DEB及两种RPM，完整七包。M芯片选择aarch64.dmg。 |
| Android正式版 | [android-v1.5.19](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/android-v1.5.19)，release480365794：原持久证书签名的ARM64 APK，可覆盖同签名旧版。兼容APK的旧鸿蒙可尝试，不据此声称所有机型已验收。 |
| iOS开发预览 | [mobile-preview-v1.5.19](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/mobile-preview-v1.5.19)，release480352573：ARM64模拟器应用及广播扩展，不能安装iPhone；该标签中的Android包与正式渠道相同。 |
| 原生鸿蒙开发预览 | [ohos-preview-v1.5.19](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/ohos-preview-v1.5.19)，release480366449：API20 Beta1 SDK实际编译的未签名ARM64 HAP，需要开发者调试签名及真机条件。 |

## 来源与完成的验证

最终同源码候选：桌面[49077856600](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/49077856600)、Android/iOS[49077859697](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/49077859697)、iOS原生共享/加密[49077905438](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/49077905438)、OHOS[49077862663](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/49077862663)。九个原始ZIP的API大小/SHA256、CRC、实际载荷与23份完成日志均已验证，候选发布入口按分支门禁跳过。独立源码及合并就绪双审查后，[PR #21](https://github.com/akurtlua-lgtm/rustdesk-private-build/pull/21)以同一提交非强制快进main。早期158ccde/09d827a试构建不能代替最终abccbfb验收。

桌面main[49092552123](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/49092552123)九任务全部成功。四个正式原始ZIP及完整七包逐项核对来源、大小、SHA256、CRC和格式，正式资产API摘要/SHA256SUMS与独立Ed25519更新元数据/.sig绑定一致，并独立验签。

两轮四桌面平台保留实际新进程core/Flutter加密初始化及三个Telegram安全用例。正式Linux根crate255项、真实PipeWire2项、base24项；Windows根crate274项、clipboard2项、base19项（3项原有忽略）；Mac ARM根crate275项、clipboard22项、base21项通过。Mac Intel只执行新进程加密1项和Telegram3项，不冒称其完整Rust套件。两种Mac各186项Dart通过、2项原有跳过，包含新增CM行为回归。rdoss过滤/HTTPS预设/严格Key、更新版本及签名、Linux实际bundle加载、Mac加载/快速重试、Windows ConPTY等既有门禁保持。正式ARM DMG静态检查22个Mach-O组件均含arm64，版本19/87；未在用户本机执行Intel组件，Mac仍未公证。

桌面正式验证完成后才运行手机main[49101283969](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/49101283969)，六任务全部成功。实际签名APK的持久证书SHA256为 `d2efe3cbfb21eacccfa88a6b4e8866fc5899f8278cc3930010cac956aaa8ffdc`；v1/v2/v3有效，除签名条目外所有ZIP载荷与同run未签名编译包一致。iOS发布ZIP与同run原始载荷逐字节一致，包身份/平台/架构/版本与实际日志隐私均通过。

任务专用API37/Android17 ARM64的4KB、16KB模拟器实际安装签名1.5.18+86后覆盖升级至1.5.19+87，UID/首次安装时间保持，同PID存活15秒。16KB经正常应用安全提示、日志目录及系统Share screen授权启动共享，再经Stop service确认后MediaProjection=null；文件共享目录选Skip，辅助功能控制未自动开启。API37活动dump在有效投影字段后有系统诊断异常，保留此事实，不称为无异常录屏、真实帧传输、真机或WAN验收。测试后两台专用模拟器正常退出，空的私有ADB5041关闭；默认5037和用户真机未使用。

iOS保留SDK18.5模拟器应用/广播扩展、15秒启动及共享入口UI测试，以及较新SDK接口编译。原生共享/取消、合成采集、真实加密主机回环、新进程初始化覆盖设备密码/TOTP、仅查看、停止撤销、单运行环境和过期回调拒绝。这些不等于系统录屏或广播扩展真机启动。OHOS使用原同源候选49077862663的HAP及真实SDK/ABI/权限证据，不冒称main重建或商业鸿蒙真机验收。

两个手机发布器完成前main冻结包源码。四渠道全部20项资产的API大小/摘要、SHA256SUMS和固定标签已独立读回；Android正式非预发布，iOS/OHOS仍为预览，桌面latest保持v1.5.19。

| 最终手机载荷 | SHA256 |
| --- | --- |
| Android签名APK | 019813114a8f67e3d9e6ff11f154afac720b0c00fce169f1de20141331e8937f |
| iOS模拟器ZIP | 74786b69fb80f23e328af831ead2d4b8d8d6d4973ab22c2fd8870bb14f5808e3 |
| OHOS未签名HAP | a01ee3f7a3372528e11249e7cbd4fc11cf764a0a702e4e3d1c9f0dbf7f65ec0c |

## 保留边界与最小回归面

开源hbbs/hbbr与独立HTTPS后台、注册管理员审核、账号/设备资料隔离和会话撤销保持。rdoss_v1_凭据共用入口过滤，原生连接继续严格Key、设备密码/二次验证或人工授权与端到端加密；账号设备清单不称为原生远控账号ACL。Mac Spaces切换、键盘/仅查看、修饰键释放、真实权限刷新和签名加载保持。Secrets注入、noreply、关闭官方指纹上报保持，二进制预设可提取是既有边界。

Windows/macOS仍由用户确认下载，验证独立更新签名/身份/版本/平台架构/大小/SHA256后再次确认安装重启，有活动会话或状态不明拒绝安装，不静默或倒计时自动确认。Linux及手机保持手动渠道，手机不请求桌面更新。手机共享默认关闭、系统授权及停止撤销保留；新增iOS/OHOS共享仅查看，Android既有系统授权控制保持。专用Tokio例外仅限手机独立共享进程明确启动入口。

相对发布前main c98ed9e，唯一既有运行文件变化为 `flutter/lib/desktop/widgets/tabbar_widget.dart` 的不可关闭CM菜单行保护，既有观察器体、关闭/选择/hover不改；新测试为上游原样唯一行为回归。`private-build.yml` 仅Windows解压前检查/安装unzip，以及Intel前置依赖只装create-dmg，ARM仍装llvm/create-dmg，均为达到原有构建/测试/打包的必要改动；不关闭hwcodec、伪造FFI或跳过门禁。其它既有文件仅一致版本/构建号或文档，未改Rust/FFI/协议、依赖及子模块。不改生产服务、后台、密钥、防火墙、代理或用户本机应用/权限。

发布后只将634e41c范围记完整，5a22fc2/f73f58c仅适用私有工作流记部分，缺失官方流程及ARM剩余继续pending；原16记录逐字保留，共19记录、131待审（105新增+26旧），连续integrated_commit仍d46，观察点573。PR #3旧剪贴板风险和其余IPC/输入/剪贴板/Wayland/依赖等范围未顺带合入，不把观察点当整段已集成，不移动标签或重建同版。
