# 2026-12-07 上游审查：四项新增，既有兼容阻断保持

本轮精确比较 `3996bcf11eaeb778d0648ebe50fa77bc497166eb..2be01200ef90041fa6ba7063af1117b10241ef1e`：连续四提交、22个净文件。目标main检查点为 `f9a7b5b9a7678834efecb3d801b750a5f6d9f98e`，是上次审查记录提交；桌面、Android正式、iOS模拟器和OHOS未签名预览仍保持1.5.18+86，安装包源码仍为 `cd88e74fda865a169474d43d9ec65c887699ef82`。

官方最新正式版仍1.5.3；1.5.4发布记录仍prerelease=true，不把它当作正式稳定版，不降低自建版本。

| 提交 | 精确范围与决定 |
| --- | --- |
| [7c980dfa24fedfc700df196adfe2d6db1912a7d8](https://github.com/rustdesk/rustdesk/commit/7c980dfa24fedfc700df196adfe2d6db1912a7d8) | 仅docs/CONTRIBUTING.md增加14行，说明上游贡献、设备验证及PR材料要求。文本干运行通过；它是上游贡献政策，不能自动替换拥有者既有授权和本仓库流程，本轮不引入。 |
| [3d68155489a4a4a37cf099480e305a1ca43f0741](https://github.com/rustdesk/rustdesk/commit/3d68155489a4a4a37cf099480e305a1ca43f0741) | 20个现有Kotlin/Dart/Rust文件，仅修正注释拼写，包括Android释放说明、Mac锁屏说明、剪贴板和uinput注释；没有运行代码或依赖改变。文本干运行通过，按最小改动规则不夹带清理，也不声称修复这些路径的运行问题。 |
| [0dd26f0aff5f558580dfe285d733de4268b2d381](https://github.com/rustdesk/rustdesk/commit/0dd26f0aff5f558580dfe285d733de4268b2d381) | 仅ko.rs重写四条上游既有非空译文。自建现有username-login-disabled-oidc-unavailable已有非空译文；其余DRM/Unicode及终端提示上下文尚未采用。原始补丁在ko.rs:825失败；不修改现有非空译文，不为套用补丁补齐其它待审范围。 |
| [2be01200ef90041fa6ba7063af1117b10241ef1e](https://github.com/rustdesk/rustdesk/commit/2be01200ef90041fa6ba7063af1117b10241ef1e) | 仅connection.rs，44增/25删。把旧等待条件改为显式Option<Duration>：KCP/WebRTC为1秒，TCP/WebSocket人工关闭时已授权10秒、待授权1秒，其它条件无等待；只有已发送最终消息才选择等待。新增一个TCP待授权人工关闭的1秒用例，并适配三个既有测试调用。原始补丁在connection.rs:228失败，暂缓。 |

最后一项继续修改上次未集成b9328be引入的wait_for_peer_close、sent_final_message与关闭等待返回路径；本仓库尚没有该等待实现。它不是可独立套用的四行修复，也不证明上次的定制连接、准入名额或手机停止撤销兼容缺口已解决。源代码仍保留设备密码/TOTP或人工授权等既有检查；这里没有新增匿名访问、实际利用或凭据绕过的结论。

后续适配须同时验证：TCP/WebSocket待授权拒绝的1秒上界与已授权人工关闭的10秒上界；KCP/WebRTC最终消息、准入guard持有及驱逐；等待前的会话清理、重连剪贴板和传输任务保存；iOS/OHOS共享停止撤销及编译条件。不能只移动等待函数或删除失败检查。本轮没有实际应用运行补丁或新增Native/Widget测试，两个文本通过项也不等于功能兼容批准。

两端.gitmodules内容及上游hbb_common指针 `4aa4ed26519b15ede45ca3fa5b955c687b4cd3ae` 相同，自建gitlink仍 `450cc1d7b729cfa8d19b5a7527c9cc2fe54cf5eb`。四提交没有Cargo/lock、包依赖或子模块变更，不引入旧待审rustls/cpal/rdev/tao范围。

四份原始逐文件patch均已准备并执行git apply --check：贡献文档和注释清理通过，韩语和关闭等待分别在上述上下文失败；这些是文本检查，没有将失败冒称为测试失败。原始API、提交链、patch和结果保存在本任务隔离记录中，表中链接可重取公开原始差异。

仅推进观察记录至2be0120，pending97+4=101；PR #16承接75项新增及26项旧范围，保持原源码head、open/draft及完整历史正文。原16条集成/部分记录和连续integrated_commit=d46完全保持；9cb与711/f50已采用范围不重复应用，缺失官方流程继续pending。PR #3旧剪贴板风险未合入，上一轮Linux root终端及关闭生命周期的兼容阻断未解除，不重复创建相同候选或构建。

本次记录提交回归面仅为 `.github/upstream-baseline.json` 的观察日期/提交及四条pending、`UPSTREAM_SYNC.md` 追加记录和本文；既有运行路径改动面为空。无版本、工作流、依赖、子模块或安装包变化，无新构建或发布。现有OSS/独立HTTPS账号、管理员审核/资料隔离/撤销、rdoss过滤、严格Key/设备端授权/E2E、Mac定制/权限刷新/签名加载、Secrets/noreply/关闭指纹及双确认签名更新保持。

Android持久签名与系统授权、iOS/OHOS新增共享默认关闭/系统授权/仅查看/停止撤销和手机专用运行环境入口边界保持；iOS仅ARM64模拟器、OHOS仅API20 Beta1未签名预览，手机手动安装，不新增真机、真实系统帧或WAN验收声明。未改生产服务、账号后台、密钥、防火墙、代理、本机应用或权限。
