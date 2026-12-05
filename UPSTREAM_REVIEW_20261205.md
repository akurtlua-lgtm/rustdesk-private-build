# 2026-12-05 上游范围与独立安全候选

本次从40e3672到57d3124新增九提交、十九净文件。官方正式版仍1.5.3。当前仅准备1.5.18+86安全候选，未发布；连续d46与已有十三条集成记录、pending82基线在候选阶段保持。

| 提交 | 范围与决定 |
| --- | --- |
| [711d026151b8668f509884a585a9f0fe3e8ea2f4](https://github.com/rustdesk/rustdesk/commit/711d026151b8668f509884a585a9f0fe3e8ea2f4) | 仅向保留工作流适配不持久化checkout凭据，官方已删除流程不恢复；待候选/正式门禁后再按适用范围记录。 |
| [f50d282872a9b786fa28e2127388e9676541a9ca](https://github.com/rustdesk/rustdesk/commit/f50d282872a9b786fa28e2127388e9676541a9ca) | 采用同blob的hash锁定签名依赖文件并适配私有签名步骤；不恢复官方flutter-build流程。 |
| [b67c5279f9a1eab143da2aeccb0c8d5eeb9511de](https://github.com/rustdesk/rustdesk/commit/b67c5279f9a1eab143da2aeccb0c8d5eeb9511de) | tao/tao-macros从288c219到74684bd8，精确一提交、两个净文件（含变更说明），Linux事件循环改动+18/-1；本轮不移动pin，待原生托盘/WaitUntil回归。 |
| [26f17dff053f64ca9ec178bb44cea6c4f3626154](https://github.com/rustdesk/rustdesk/commit/26f17dff053f64ca9ec178bb44cea6c4f3626154) | 手机文件管理底栏SafeArea、真实View inset和布局变化及两个Widget用例；待既有文件权限/窄屏/导航栏兼容，不混入安全候选。 |
| [ae717917e2116b1d8a921ca0cdc68e0c32eaa408](https://github.com/rustdesk/rustdesk/commit/ae717917e2116b1d8a921ca0cdc68e0c32eaa408) | AppImage apt来源/签名keyring和XDG/LD_LIBRARY_PATH空路径硬化；本仓库七包不含AppImage，不新增架构或替换DEB/RPM构建。 |
| [ecf60f961ec89c1d293bda71f388bf8e4ca4a5fb](https://github.com/rustdesk/rustdesk/commit/ecf60f961ec89c1d293bda71f388bf8e4ca4a5fb) | 两个Windows二进制ICO资源更新；本轮未采用或声称完成二进制图标逐帧验收。 |
| [0f65927e914926571774a5773acc1f61029a8745](https://github.com/rustdesk/rustdesk/commit/0f65927e914926571774a5773acc1f61029a8745) | 手机键栏移出画布手势区域，同时保持鼠标模式双指拖动区域；须覆盖触摸/鼠标、长按、修饰键、仅查看与拖动释放，不直接覆盖定制界面。 |
| [5499dafec8978dd0afa8a50b4eb17de905372a3d](https://github.com/rustdesk/rustdesk/commit/5499dafec8978dd0afa8a50b4eb17de905372a3d) | 两个Wayland文件仅删除未使用import；按最小改动规则不夹带清理，未声称运行修复。 |
| [57d312404eb3ce367be918230d3f6de96cfd9009](https://github.com/rustdesk/rustdesk/commit/57d312404eb3ce367be918230d3f6de96cfd9009) | 三条Italian键盘/Unicode译文；按维护规则不填充或修改it.rs，保留待审。 |

两个端点.gitmodules和hbb_common指针不变（上游4aa4ed2，自建450cc1d保持）。Cargo.lock新增范围仅tao来源指针，未升级rustls/cpal或其它共享协议子模块。候选只改自身版本及两个已锁定测试依赖的直接声明，不更新这些生产依赖。

旧9cbafa5安全范围此次采用符合项目运行时约束的最小适配：两个既有Telegram请求经共用HTTP薄入口分流，不更改FFI和同步调用签名、不引入运行时。原生用例将实际拒绝临时自签名证书，秘钥仅测试内存，不接触真实Telegram或用户token。其他HTTP路径、TOTP/设备授权/严格Key/E2E、Mac定制、账号隔离、签名双确认更新与手机系统授权边界保持。

上述仅候选说明。未通过两轮同源桌面七包及手机构建、必要原生回归、日志隐私、实际摘要与签名元数据之前不进入正式发布，也不记录任何上述范围已集成。CI适配只针对保留私有流程，官方缺失工作流的未采用范围须明确保留，不把部分同步标整段已集成。
