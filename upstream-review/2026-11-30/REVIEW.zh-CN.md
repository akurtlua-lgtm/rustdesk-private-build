# 2026-11-30：构建供应链、DRM、IPC 与默认键盘范围

这是范围分诊、精确依赖清单及部分源码审查，不是完整安全/原生兼容通过。master 从1210eb2新增8提交，最新459b414；净范围84文件，正式版仍1.5.3。main仍5479b701e2b3ff3c1485a6a641373e8f7abfb3bd，正式v1.5.14+82及连续已集成d46不变。累计42个新增已观察提交不能标为已集成；main原26项pending继续按权威文件处理，d40e1da已采用、669cb8a运行路径已采用，不重复回移。

| 提交 | 变化与采用前约束 |
| --- | --- |
| da0ae88 | Arabic README/RTL及Pro插图。文档可独立评估，不为文档引入商业服务端或触发七包发版。 |
| 7fb5711 | Flutter lockfile强制及3.22/3.44差异补丁；需适配自建实际固定SDK/源码补丁和锁文件，不能运行codegen或悄悄更新其他依赖来通过。 |
| ef49275 | 上游构建外部下载固定/摘要检查；未在本轮独立下载并验证所有外部二进制，不宣称这些摘要已完整验收。 |
| aedb901 | 发布构建不恢复缓存的工作流调整；需映射本仓库main/候选门禁，不能拿官方UPLOAD_ARTIFACT条件替代本仓库发布权限。 |
| a98982d | 两个vcpkg缓存composite action、CI缓存布局及去rust-cache；非发布缓存的restore/save、ABI筛选、来源权限及正式构建禁缓存需对应自建流程验证。 |
| 130b841 | DRM packet、多plane与回退、版本/ABI gate及libdrmtap pin；依赖范围很大，详见下段，不能按单个小修复直接替换。 |
| 64fb67d | reg_recovery保留与IPC读写/Config2同步、Windows host profile、原生IPC测试及hbb_common pin；必须保留已有注册表目标验证和授权/会话撤销，不能直接套补丁。 |
| 459b414 | 显示默认keyboard_mode、能力判断、Flutter VM测试/语言键及Web共享模型分支；依赖新的hbb_common PeerConfig默认行为，需验证默认/已保存值、键盘权限/仅查看及Mac快捷键释放，不扩大Web或手机构建。 |

## 精确依赖边界

hbb_common从上次上游450cc1d到4aa4ed2共8提交，净改src/config.rs。目标真正pin仍fae47e0，因此直接采用需审查fae47e0..4aa4ed2全9提交、config.rs/tcp.rs/websocket.rs三个文件；此前450cc1d错误原因传播只是已审查，尚未集成。新config方法在同一CONFIG2写锁中保留指定键的已有值或缺失状态；同时PeerConfig的键盘默认值改成桌面继承显示配置、Android/iOS保持空/自动。该pin把两种行为耦合，不能把IPC改动称为独立且不影响输入配置。

IPC新代码从Options/SyncConfig读回资料移除reg_recovery；Windows服务或LocalSystem主机配置写回保留该状态，另有通用set_options/set_config2保留入口。它改变本地配置生命周期与缓存路径，不替代原有注册表目标校验；新增Windows IPC测试、trusted-device回归及hbb_common方法测试须真实执行，并确认持久化、缺失/空/旧/新值、主机/普通用户路径和认证变更撤销行为。静态阅读不能保证这一组共享写入接口已兼容。

libdrmtap从5936a7a（0.5.12）到1260021（0.6.1）完整范围为62提交、61文件，涉及GPU未变化帧hash、cursor读回、多plane组合、packet协议/边界、特权helper、头文件/导出符号、fuzz及测试和同步Rust绑定。清单完整保存在review.json；本轮没有逐项完成这62提交的安全审查或真实DRM测试，不能宣称依赖已验收。父仓库相应改动涉及reader/render/dlopen、root producer IPC及consumer回退，DrmStart新增带serde默认的no_packet；构建/运行ABI接受范围也改变。必须验证包/缓冲尺寸与fd所有权、异常packet拒绝、CPU/GPU及旧库回退、权限/关闭开关、旧glibc实际加载与生产者/消费者兼容，不借此开权限或改服务器。

构建四提交需单独适配。自建private-build.yml拥有Secrets注入、noreply、关闭官方指纹、独立更新签名及候选不发布/main七包验证门禁，不能用官方workflow整文件覆盖。新增锁文件补丁和固定下载还未在本仓库实际SDK及两轮完整构建验证；缓存/下载安全不能靠构建成功或上游提交标题证明。现有两种Mac/Windows/Linux原生门禁和七包不删、不放宽。

## 本次检查及回归面

只在同一草稿PR #16新增本目录两份审查数据，无源码/工作流/版本/子模块/依赖pin或已有运行路径变化，不准备可发布候选、不触发重复构建。已核对八个精确父提交/文件范围、两段hbb_common范围和libdrmtap完整提交/文件清单，读取相关config/IPC/键盘/缓存与锁文件脚本差异；没有把未完整审查的DRM/供应链范围称为通过。main文档与基线逐字匹配固定main对象；旧缓存缺失不当作内容变化。首次一项GitHub只读请求TLS失败后重试成功，所有必要资料均已取得。

PR #3仍原head及更新时间，旧剪贴板接收风险未解决，不合入、不重复构建；此前PR #16待原生验证项仍保持，也不合入手机草稿。账号资料隔离/会话撤销、rdoss过滤/严格Key/设备授权/E2E、Mac功能、Secrets和签名双确认升级保留，未改服务器/后台/密钥/防火墙/代理或本机应用权限。只有必要完整审查与原生回归、候选七包和同源码main正式门禁全部通过，才允许发布并更新已集成基线。
