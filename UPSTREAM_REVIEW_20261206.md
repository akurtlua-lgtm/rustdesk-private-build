# 2026-12-06 上游兼容审查：七项新增，暂缓运行同步

本轮比较 `57d312404eb3ce367be918230d3f6de96cfd9009..3996bcf11eaeb778d0648ebe50fa77bc497166eb`，是连续七个提交、80个净文件。目标main在检查时为 `453504a41552b72512773224b2ffffdbcaf5e1cc`；这只是1.5.18发布后的四文件记录提交，四个安装包渠道仍固定经测源码 `cd88e74fda865a169474d43d9ec65c887699ef82`。

官方最新正式版仍为1.5.3。新[1.5.4](https://github.com/rustdesk/rustdesk/releases/tag/1.5.4)于2026-12-05T04:25:33Z发布，但GitHub实际标记为prerelease=true；不能将其当作新的正式稳定版，更不能用它覆盖自建1.5.18+86。

## 精确增量与决定

| 提交 | 实际范围与本轮决定 |
| --- | --- |
| [b9328be6826f54aa076cbcb033f45bdb18357e0c](https://github.com/rustdesk/rustdesk/commit/b9328be6826f54aa076cbcb033f45bdb18357e0c) | 六文件，涉及控制端关闭、KCP、连接准入、主机会话、受信设备错误发送。加入最终消息交付等待，并同时保留未授权名额的撤销、会话资源释放、重连剪贴板和传输任务保存顺序。原始补丁在server.rs和connection.rs上下文失败；需适配现有手机共享、通知、撤销及连接上限路径，暂缓。 |
| [7d95497268e9e49cc881fd9df277c560130c1952](https://github.com/rustdesk/rustdesk/commit/7d95497268e9e49cc881fd9df277c560130c1952) | 57文件：53个语言文件与四个Linux终端/服务文件。把root终端令牌限制到选定的活跃本地图形会话，拒绝greeter、退出中会话及不匹配X11套接字身份；需保留非root行为、UID0别名、服务重启和OHOS编译隔离。原始补丁在Linux服务和连接上下文失败，语言上下文也不同；不以补丁方式修改维护者的Italian译文，暂缓。 |
| [237884480579138f8bc51ff204096326a3889cb4](https://github.com/rustdesk/rustdesk/commit/237884480579138f8bc51ff204096326a3889cb4) | 仅linux.rs增加42行，在决定及实际启动--server前查询logind PreparingForSleep；使用已有DBus与节流日志，不是提交说明历史中的监控器、抑制器或缓存方案。文本可干运行应用；尚未验证睡眠进入/唤醒及原有非logind回退，不把文本成功视为原生兼容通过，暂缓。 |
| [2a0056a863a000394fa34a72e0ff04962d81da93](https://github.com/rustdesk/rustdesk/commit/2a0056a863a000394fa34a72e0ff04962d81da93) | 三文件：Flutter3.44补丁脚本、Web脚本中的说明和一个远程ID光标Widget用例。上游脚本的锁文件/对话框完整状态与本仓库不同，原样应用失败；必须只适配已有Mac ARM构建，保留Secrets预设、账号入口与旧Flutter目标，Web不扩入构建，暂缓。 |
| [244a2dc3e66453747902824b618f5a73dfd17d80](https://github.com/rustdesk/rustdesk/commit/244a2dc3e66453747902824b618f5a73dfd17d80) | 十三文件，只同步官方1.5.4/Flutter构建72版本及增加flutter/*.sh忽略规则。Cargo.lock仅两个本项目包版本变化，无第三方依赖源码或锁定版本增量。官方已移除工作流不恢复、自建1.5.18+86不降级，未应用。 |
| [79131554c315d57f822f9a48bfcfc3bf0465617a](https://github.com/rustdesk/rustdesk/commit/79131554c315d57f822f9a48bfcfc3bf0465617a) | 仅官方flutter-build工作流的RISC-V Ubuntu多架构软件包来源/版本配对。本仓库未保留该工作流，RISC-V不在授权矩阵，不恢复工作流或新增架构，未应用。 |
| [3996bcf11eaeb778d0648ebe50fa77bc497166eb](https://github.com/rustdesk/rustdesk/commit/3996bcf11eaeb778d0648ebe50fa77bc497166eb) | 快捷键录制对话框增加9行，让无修饰键Tab离开录制区，并新增一个52行Widget用例以保留Ctrl+Tab绑定。文本可干运行应用；修改键、AltGr、Mac与现有快捷键/仅查看限制尚未完成本轮Widget及全平台验证，暂缓。 |

两个上游端点的.gitmodules内容及hbb_common子模块指针 `4aa4ed26519b15ede45ca3fa5b955c687b4cd3ae` 完全相同；自建gitlink仍 `450cc1d7b729cfa8d19b5a7527c9cc2fe54cf5eb`。本轮没有新的第三方依赖或子模块提交范围，不把旧待审rustls/cpal/rdev/tao等范围顺带引入。

## 需要保留的安全语义与验证缺口

Linux现有 `fill_terminal_user_token` 对已进入终端授权流程的Linux调用选择SelfUser，没有本次新增的logind活跃图形会话检查。因此当Linux客户端的--server以root身份运行时，需要审查终端是否仍绑定正确的本地root桌面。设备授权和终端功能条件仍先行；这不等于公网匿名获得root，也不代表已经发生利用，hbbs/hbbr中继服务不是该客户端终端路径。应在最小适配后验证greeter/State=closing拒绝、普通用户不受影响、UID0别名、会话切换和X11套接字身份，再评估发布。

关闭消息范围同时修改控制端、被控端及未授权连接准入guard。当前控制端Data::Close在发送原因后退出；新增等待必须确认不会在旧轮次等待时清掉新轮次文件剪贴板或覆盖已保存传输任务，也不能让未授权连接在等待期间逃出名额上限。还需保留手机共享停止撤销、密码/TOTP、HTTPS账号凭据过滤和设备端授权。原始补丁存在上下文冲突，未验证它在本仓库的实际重连/撤销结果，不能声称已修复或已观察到实际凭据绕过。

本轮对七份按GitHub原始逐文件patch构造的差异，只执行 `git apply --check`：睡眠和Tab两项通过，其余五项因上述上下文、缺失工作流或自建版本不同而失败。没有实际应用补丁，没有新增Native/Widget测试或触发构建；干运行失败不是测试失败，干运行成功也不是兼容批准。精确原始patch和API/链顺序/干运行证据保存在本任务隔离记录中，公开提交链接可重取原始差异。

## 保留版本与记录范围

桌面v1.5.18仍为stable/latest，Android正式android-v1.5.18、iOS ARM64模拟器mobile-preview-v1.5.18及原生OHOS未签名ohos-preview-v1.5.18保持；不重建同版、不移动四标签。检查时没有in_progress、queued或waiting构建，PR #3仍是未解决旧剪贴板风险的原草稿，PR #16保持草稿及原源码head。

本轮仅更新观察记录：pending从90增加到97，PR #16承接71项新增及26项旧范围。原16条集成/部分记录逐项保持，连续integrated_commit仍d46；9cb已在1.5.18完成，711/f50私有流程已采用范围不能重复应用，也不能将其余官方缺失工作流标为完成。新观察到3996bcf不等于整段已集成。

本次记录提交回归面仅为 `.github/upstream-baseline.json` 的观察日期/提交和七个pending项、`UPSTREAM_SYNC.md` 的追加记录，以及本审查文档；既有运行路径、版本、依赖、工作流和子模块均未修改。现有OSS与独立HTTPS账号、管理员审核/资料隔离/撤销、rdoss过滤、严格Key/设备授权/E2E、Mac定制/真实权限刷新/签名加载、Secrets/noreply/关闭指纹和双确认签名升级保持。

Android持久签名与现有授权、iOS/OHOS新增共享默认关闭/系统授权/仅查看/停止撤销及专用运行环境入口边界保持；iOS仍仅模拟器，OHOS仍为API20 Beta1未签名开发预览，不新增真机、系统帧或WAN验收声明。本轮未改生产服务、账号后台、密钥、防火墙、代理、本机应用或权限。
