# 2026-12-03 上游增量审查

比较此前已观察的 e78e6ab0eeff817f3d429bb238ca72c8975c8210 到 805b5a5a23b6a38fdd176ce0d1cd242c8053321b，共九个提交、十八个文件。官方正式版仍为 1.5.3；自建版本按自身序列完成 1.5.17+85，不降低版本。

| 上游提交 | 范围与处理 |
| --- | --- |
| a6b2dd99129b6fd6eab687e9a57f2cbe1ca7850f | 十七处既有非空西语译文修正。现行翻译维护规则只允许填补空值，本轮不改写这些已有译文，继续待审。 |
| 621cace69651f9b4ad4651bc053ab484d2d96ed2 | 新增 Linux RISC-V64 构建，涉及 Flutter、引擎及原生依赖供应链；超出现有七包目标，不引入新架构。 |
| fbebada5bfd00fe688b2333b68c164aef808610e | 可拖动地址簿、可访问设备侧栏，新增持久化宽度和 RTL 布局状态。需要独立界面、窄窗口及账号设备边界回归，不混入本轮。 |
| 4174b4cc6f899574b57ef565d47d1d73a9d14b73 | desktop_multi_window 中间升级，按后续撤销及最终净差异审查，不单独声明完成集成。 |
| 8daa0ed0eebba61c3bcaca733e1098129d5f7fe6 | 撤销上一提交，不能把中间变化视作最终依赖状态。 |
| 8c6f1e2a1ad985c1a5aaac2d8ddab41a8ea7e456 | Flutter 新版本下的 Linux 透明窗口，含桌面窗口插件升级；需独立 Linux 原生和旧引擎兼容验证，继续待审。 |
| 8dd5ab43785d50d2c22fdb2d23140ae7b449640f | Linux ARM64 AppImage 主机库查找路径；当前 Linux 包仍为 x64，不扩大构建范围。 |
| 21c7bb71ceae4df18fdcf27e1c8b3f4939e45150 | 避免触发 Mac 惰性文件 URL 剪贴板提供者，改变剪贴板所有者标记及读取路径；须独立原生提供者、复制/取消和隐私回归。本轮不操作用户剪贴板，也不合入旧 PR #3 的风险范围。 |
| 805b5a5a23b6a38fdd176ce0d1cd242c8053321b | 已同源发布：重复显示等待画面提示前，清理同会话旧提示，防止旧 overlay 无法关闭；保留上游单一行为回归。桌面七包及手机各渠道发布验收完成后，才逐项记录本提交已集成。 |

## 精确依赖范围

此九提交区间的 Cargo.lock 和 .gitmodules 内容未变，也没有子模块指针变化。上游两端 libs/hbb_common 均为 4aa4ed26519b15ede45ca3fa5b955c687b4cd3ae；这不是要求自建采用该提交，自建仍保留已验证的 450cc1d 来源。

Linux 透明窗口提交最终将 desktop_multi_window 从 cddc2e64f8fefce4f80db87b20bcda2dd019bed6 改至 27d0a46fcff13153b46e0777fe92ff03a5834286。精确依赖范围为两个提交：c1f7fb81fd265af7cfa02912bb43e65a6a6cb9d2 和其合并提交 27d0a46fcff13153b46e0777fe92ff03a5834286，净变化仅 linux/flutter_window.cc 增加十四行。自建本轮不升级此插件，也不直接覆盖上游目录。

## 本次授权与回归面

拥有者明确追加“移动端也需要进行”，因此本次同一候选同时验证 Android、iOS 和原生鸿蒙，不将订阅原有的桌面默认范围解释为禁止这次明确授权。Web、RISC-V、Linux ARM 不在本次范围。Android 保留持久证书签名及原有系统授权控制；iOS 仍是 ARM64 模拟器开发包，原生鸿蒙仍是 API20 Beta1 未签名开发包。新 iOS/OHOS 共享仅查看、显式系统授权及停止撤销边界保留，不能宣称真机录屏或分发已经验收。

唯一既有运行路径变化为 flutter/lib/models/model.dart::showConnectedWaitingForImage 中重显提示前的清理调用；首次提示及鉴权、连接、计时器和其他会话提示保持原路径。新增 flutter/test/waiting_for_image_dialog_test.dart 只覆盖重复显示后关闭不残留的可见行为。其余既有文件仅同步 Cargo/lock/portable、Flutter、两 RPM、四个私有工作流与 OHOS 的版本和构建号。

此修复处理等待提示残留，不表示采集器创建失败、实际画面传输故障、网络延迟或帧率问题同时被修复。严格 Key、设备密码或人工授权、端到端加密、账号凭据过滤、独立 HTTPS 账号后台、Mac 空间/键鼠/权限限制及签名确认升级保持。账号和设备清单不作为原生远控账号 ACL。未修改生产服务器、后台、密钥、防火墙、代理或用户应用和权限。

原 PR #3 与 PR #16 继续保留草稿，不顺带合入。连续 integrated_commit 仍为 d46c7c52521a311d3ada8eeacd4f13b94e321258；旧七十项及本次其他八项继续待审。观察到新提交、候选测试成功或部分同步都不等于整个上游区间已集成。

发布、来源、实际载荷摘要、回归与真机限制见[MOBILE_RELEASE_1.5.17.md](MOBILE_RELEASE_1.5.17.md)。本次其余八项未采用，不升级desktop_multi_window、上游hbb_common或引入新增架构。
