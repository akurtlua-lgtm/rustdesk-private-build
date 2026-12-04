# 2026-12-04 上游增量审查：暂缓应用

上游从已观察的 `805b5a5a23b6a38fdd176ce0d1cd242c8053321b` 到 `40e3672a9d4d33d6db1b55bdb251a392c9085cfa` 新增四个提交，净变化四文件：Cargo.lock、src/auth_2fa.rs、src/privacy_mode/win_virtual_display.rs、src/virtual_display_manager.rs。官方正式版仍1.5.3；自建桌面及手机渠道保持1.5.17+85，没有新构建或版本发布。

| 上游提交 | 精确范围与本次决定 |
| --- | --- |
| [f705ebeb8d258a5e4ea7a79ba91586ee512e44a3](https://github.com/rustdesk/rustdesk/commit/f705ebeb8d258a5e4ea7a79ba91586ee512e44a3) | Windows隐私显示强退后恢复，新增added_display记录、Amyuni显示选择/拔除和两种恢复数据兼容。两个原生文件的原始净补丁在当前main均不能干运行应用，不能覆盖自建文件或顺带引入待审的恢复生命周期变化。 |
| [8522f17a7a624a203896bbbfda1cea5f05dde341](https://github.com/rustdesk/rustdesk/commit/8522f17a7a624a203896bbbfda1cea5f05dde341) | lock中rustls从0.23.28升级到0.23.46。须独立验证既有锁定工具链、TLS provider/证书错误、HTTPS账号和签名下载的兼容；本轮未移动版本。 |
| [9cbafa5f0ed325aa15559db5c63b1edbae32de4e](https://github.com/rustdesk/rustdesk/commit/9cbafa5f0ed325aa15559db5c63b1edbae32de4e) | 可选Telegram两步验证发送/配置路径的安全修复：Debug隐藏两个token字段；专用请求校验证书、移除带token的URL错误，避免通用请求的日志和不安全TLS重试。原样补丁另在get_chatid_telegram内部新建Tokio运行时，超出项目唯一手机共享进程启动入口例外，暂不原样合入。 |
| [40e3672a9d4d33d6db1b55bdb251a392c9085cfa](https://github.com/rustdesk/rustdesk/commit/40e3672a9d4d33d6db1b55bdb251a392c9085cfa) | cpal ScreenCaptureKit音频流最后所有者Drop时异步stop，原生对象保持到完成回调。需要Mac停止/失败回调及重复开关、最低SDK/签名加载原生回归；不是单纯版本元数据。 |

## Telegram安全范围与运行时约束

当前客户端在配置Telegram bot并验证bot或发送2FA通知时，URL路径包含bot token；旧路径使用通用post_request/post_request_sync，错误日志可带该URL，TLS错误还可能进入接受无效证书的重试。这是由当前源码和上游补丁确认的条件风险，不表示已发生泄露，也不表示独立账号后台或设备密码/人工授权被绕过。未查询真实bot配置、token或用户日志。

上游新get_chatid_telegram线程中的Builder::new_current_thread().build()?.block_on(...)不是嵌套在同一Tokio线程的运行时，但仍在普通helper显式创建运行环境。拥有者提供的规则要求复用已有Tokio运行环境，不在helper或库内创建；已授权的手机共享进程启动入口例外不扩大至Telegram。原始src/auth_2fa.rs补丁可以文本干运行应用，不能据此称为符合规则或通过兼容验证。

后续应单独准备符合既有运行时/FFI边界的最小适配，覆盖两个token字段的Debug脱敏、发送与配置两条错误路径的URL脱敏、无效证书拒绝及单次请求。不得通过接受无效证书、关闭2FA、清空Key、扩大手机运行时例外或改写通用HTTP调用者来强行合入。没有用真实Telegram端点或真实token进行测试。

## 依赖与子模块

- rustls官方标签的精确源范围：[12fe0c123fa7dd0d2ed46cc815d3629d9f07c335..f04804fa13341a9b1dc02b5d1dd8a746f2c4b7fb](https://github.com/rustls/rustls/compare/v/0.23.28...v/0.23.46)，223个历史提交、125个净变化文件。这是源仓库范围，不表示125文件均进入发布crate，也不表示完成所有TLS审计。上游lock声明新crate checksum为48e13bd8c0e9365c43cfa5c9e8f9ad49d3c8444926c9aac819e0e4dc503c8fdf；本轮未下载验证注册表包或运行新版本TLS测试。
- cpal的精确范围：[96d4da121b7d949677ac5b6887413a9185fd7f39..3361bd6aa877e110f6df6cd98dc7c7f6427cb79b](https://github.com/rustdesk-org/cpal/compare/96d4da121b7d949677ac5b6887413a9185fd7f39...3361bd6aa877e110f6df6cd98dc7c7f6427cb79b)，三个历史提交0a61afe585a59cab69fe0511c0a41456cb7e15e6、c923b4e8dc260a7009960fd32b583dc78ed4fb49及合并3361bd6；净变化仅src/host/screencapturekit/mod.rs增加21行、删除6行。中间stderr写入最终被删除，不把其视为最终日志行为。本轮保持原96d4da1锁定。
- .gitmodules两端blob均为d80e69aa84a4c7f764eea191622a386878cf852d；唯一上游子模块libs/hbb_common两端均为4aa4ed26519b15ede45ca3fa5b955c687b4cd3ae。没有子模块更新，自建已验证450cc1d保持，不复制上游目录。

## 实际检查与保持范围

目标main为8a658e7e228359463ffeeafbfb2e680ef19398fd；桌面latest仍v1.5.17，未发现正在运行的构建。已读取上次完整发布证明和当前基线，PR #3与PR #16均保持草稿、源码head未变；不重建1.5.17或移动现有四个渠道标签。

独立checkout中对GitHub原始完整净补丁执行git apply --check：Cargo.lock与src/auth_2fa.rs各自通过；src/privacy_mode/win_virtual_display.rs和src/virtual_display_manager.rs分别在原始上下文32与954失败，整段补丁因此失败。所有检查均为干运行，未应用生产补丁。文本可应用性不是运行测试结果；本轮没有执行新原生回归、SDK采集或手机真机测试，没有启动CI构建。

Windows后续验证须保留现有严格注册表恢复目标检查，并覆盖旧记录/新增显示记录、唯一与模糊Amyuni显示、失败与启动恢复。cpal后续须检查原生对象保持及停止完成/失败后的释放，保留Mac权限与仅查看限制；rustls升级需同源桌面七包及现有手机目标的兼容门禁。未补齐前四项全部pending。

观察点推进至40e3672，pending从78增加至82；本草稿新增范围56项加原有26项。连续integrated_commit仍为d46c7c52521a311d3ada8eeacd4f13b94e321258，之前13条已完成或部分集成记录原样保留，805不会重复采用。PR #3旧接收端剪贴板风险与PR #16此前未完成范围不合入。

本次既有文件改动面仅.github/upstream-baseline.json的观察日期/观察点/pending和UPSTREAM_SYNC.md的审查记录；另新增本文。没有改变任何现有运行路径、版本、工作流、依赖pin、子模块、权限、严格Key、设备授权/E2E、rdoss_v1_过滤、账号隔离、Mac功能、更新签名或手机共享边界。Android仍是持久签名正式渠道，iOS仅ARM64模拟器、OHOS仅未签名开发预览；生产服务、后台、密钥、防火墙、代理和本机应用/权限均不变。
