# 2026-11-29：ConPTY 依赖及 Android 接口枚举范围

master 从104ef2a新增两个提交，最新1210eb2，官方正式版仍1.5.3。净范围仅Cargo.lock与src/platform/android_ifaddrs.c；没有子模块更新，但包含一项git依赖pin更新，不能把它称为没有依赖变化。自main last_seen=669cb8a累计34个已观察新提交，不代表已集成。

[ConPTY锁定更新 f30effa](https://github.com/rustdesk/rustdesk/commit/f30effa2987c20fa24748c926a004ceb035d7f1b)：filedescriptor 0.8.2与portable-pty 0.8.1共同来自rustdesk-org/wezterm，版本号未变，git pin从80174f8009f41565f0fa8c66dab90d4f9211ae16改为a181db18cbd59fc797ad5f34a06569de3dfab927。精确依赖比较只有一个提交、pty/src/win/psuedocon.rs一个文件（53行增删）。没有其他依赖源码或子模块改动被带入。

该依赖把CreatePseudoConsole/ResizePseudoConsole/ClosePseudoConsole由shared_library宏隐含的extern C改为明确的unsafe extern system函数指针，以修复32位Windows调用约定；同时改成DynamicLibrary显式取符号，ConPtyFuncs持有library guard。不能只看32位修复标题就认为Windows x64不受回归影响：x64同样经过新的动态加载器、符号查找及打开/调整大小/关闭路径。目标connection里的Windows check_support，以及terminal_helper/terminal_service的native_pty_system/openpty仍使用此依赖，已有终端设备授权/系统登录校验不能改变。

当前正式矩阵为Windows x64，不扩大为x86包；没有在用户Mac上运行Intel组件或声称32位ABI已实测。采用前至少须Windows x64真实加载/不支持系统失败、终端创建/resize/退出/断开回归，保留Key、设备认证和终端授权；另外macOS/Linux锁定构建及既有原生门禁继续验证。上游本次diff没有新增原生回归，读过unsafe代码与可干运行应用不等于实际加载/权限验收。

[Android接口更新 1210eb2](https://github.com/rustdesk/rustdesk/commit/1210eb292c7b91b2435b7f53b5e4ae57a3805cca)：去掉RTM_GETLINK及link table，保留RTM_GETADDR；通过if_indextoname和SIOCGIFFLAGS取得名字/flags，flags读取失败保留0，名字缺失则跳过地址；IPv4/IPv6优先IFA_LOCAL，新增ioctl socket及对应退出路径关闭。该C文件当前目标已存在，但Android运行改动/安装包不属于定时桌面同步范围，因此不应用、不构建手机包、不修改独立手机候选。静态阅读119行增删不是Android 11+真实SELinux/IPv6/点对点接口或内存资源验收，也不宣称已修复设备实测问题。

## 本轮结果与回归面

仅在同一草稿PR #16新增本目录三份审查资料。portable-pty-stdcall-lock.patch保留原始Cargo.lock hunk，对main等价运行树的git apply --check通过；没有实际应用、更新依赖pin或运行原生测试。精确父提交、文件、范围与补丁SHA256见review.json。没有修改任何既有文件或运行路径，目标main仍5479b701e2b3ff3c1485a6a641373e8f7abfb3bd，正式版v1.5.14+82及连续已集成d46基线保持。d40e1da已完整集成，669cb8a运行路径已集成而Italian政策范围仍保留；main其余26项pending不变。

已重新读取本地约束与main文档/基线，并与该固定main的git对象逐字匹配（旧临时缓存已清理，不把缓存缺失误报为main内容变化）；核对无运行/排队构建、正式版、PR状态。PR #3仍为原head及更新时间，旧剪贴板接收风险未解决，不重复构建。此前PR #16的兼容待验证项也未解决，不合入整段；此前原始/适配文件时间补丁仅是资料，不声称已经回归。旧临时checkout已清理，本轮重新检出本仓库现有审查分支，不清理或重置用户工作区。

现有账号边界、严格Key/设备授权/E2E、Mac空间/输入/签名/权限、Secrets/关闭指纹及签名双确认升级保持。没有修改main/版本/工作流/发布、服务器/后台/密钥/防火墙/代理或本机应用权限。只有必要原生及行为回归、候选七包和同源码main正式门禁通过后才能发布并更新集成记录。
