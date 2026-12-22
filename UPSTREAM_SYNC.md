# RustDesk 上游同步约束

上游：https://github.com/rustdesk/rustdesk ，跟踪 master 的新提交和正式发布。
目标：https://github.com/akurtlua-lgtm/rustdesk-private-build 。

源码基线及上次已观察版本记录在 `.github/upstream-baseline.json`。连续已集成 master 基线为 d46c7c52521a311d3ada8eeacd4f13b94e321258。2026-12-22 核对上游正式版为 1.5.5，发布于 2026-12-08。本仓库桌面稳定版、Android 正式版、iOS 模拟器与原生鸿蒙开发预览均已发布 1.5.23（构建 91），包源码固定 319586244993c5d8eed4392d5956fc8a63141c9c。自建版本独立递增，初始订阅基线为 95cca3f661f635b3cc85c04935fe8d96d8f432ef。

## 必须保留的行为

1. 保留自建开源 hbbs/hbbr 和独立账号后台，不引入必须购买 Pro 才能正常远控的路径。注册须管理员审核；后台普通用户只能访问所属设备记录，权限/角色修改撤销会话；这些账号及设备清单状态不替代被控设备的密码、二次验证或人工授权，也不宣称实现原生远控账号 ACL。
2. 所有桌面端共用连接入口必须过滤 rdoss_v1_ 账号凭据，避免再次误触商业服务端握手；API Bearer 仍用于 HTTPS 后台。保留严格 licence_key 校验与 RequestRelay 字段，保留设备端授权和端到端加密，不能用跳过验证、清空 Key 或降低加密要求解决兼容问题。
3. 保留 Mac 桌面/全屏空间左右按钮、仅 Mac 桌面会话显示、键盘权限/仅查看限制、Ctrl/Command 互换补偿及修饰键释放。保留 Mac 包的签名/加载修复；不通过关闭系统安全功能解决安装问题。
4. 保留域名、公钥由 Actions Secrets 注入和 noreply 提交身份；不要把初始化文件、账号数据库、服务器私钥、SSH/云凭据、本地后台源码或含真实配置的部署文档复制到公开仓库。安装包内的预设地址与公钥可提取是既有边界，不把 Secrets 说成隐藏二进制配置。
5. 不恢复官方设备指纹/版本上报或新增未经说明的数据上传。更新仅检查本仓库正式稳定新版。Windows/macOS 已安装客户端按拥有者最新授权，用户点击后在应用内下载，验证独立 Ed25519 元数据签名、版本、架构、大小与 SHA256，再由用户确认安装和重启；不得倒计时自动确认或后台静默安装，活动会话/服务状态不明时拒绝安装。Linux 保留手动安装，旧客户端首次须手动安装支持新入口的版本。
6. Windows x64、Mac ARM/Intel、Linux x64 的现有七包均须保留。主程序和 Windows 自解压打包模块的版本、构建号、两 RPM 内部版本、Cargo.lock 条目及工作流必须一致，版本高于此前所有发布，标签指向本次提交；全部平台成功并核验完整七包及 SHA256SUMS 后才能正式发布。

## 同步流程

本机为 Apple Silicon，仅运行 arm64/aarch64 客户端验证；不要通过 Rosetta 在用户电脑执行 Intel/x86_64 安装包或组件，即使仅执行 --version 也会触发 macOS 的 Intel 支持终止提示。Intel 包保留构建及静态完整性检查，运行验证由对应的 GitHub Actions 构建环境完成。不得为校验 Intel 包替换本机的 ARM 客户端。

每次先读取基线、目标仓库和现有构建状态。主分支发布结束前保持默认分支的 .github/workflows 不变；需要修改时先保留候选差异，待当前发布结束再提交，避免旧目标提交与默认工作流不同触发 GitHub 发布权限检查。无新上游提交或正式版时，不改源码。存在尚未结束的发布构建时，等其完成后再开始新的发布，避免重复发版。

在隔离的 codex/upstream-sync-* 分支或独立 checkout 工作，不清理、重置或提交用户工作区中的其他文件。上游与自建仓库历史可能不是同一条分支，按已记录上游基线比较精确增量，禁止用上游 tree 覆盖自建 tree。子模块更新必须检查精确提交范围，不能顺带拉入未评估改动。

逐项审查账号/权限、客户端与开源服务器兼容性、加密、网络访问、平台打包和定制功能。在候选分支应用兼容改动，预先递增自建版本和构建号并更新各处一致版本。跑账号后台既有集成测试（涉及账号边界时）、共用信令凭据过滤、私有更新版本选择、Mac 快捷键等已有回归测试，再在候选分支触发 private-build.yml 完成全平台构建和测试。候选分支不上传 Release 或转为正式版。

全部测试通过且约束可确认保留后，才合入目标 main，再触发主分支的正式构建与发布。跟进到完整正式发布，验证七包、源码提交、日志隐私和 SHA256SUMS；正式发布成功后才更新“已集成基线”。

遇到冲突、无法确认权限/隐私/协议兼容或测试失败时，保留当前正式版；在隔离分支中准备可审查的差异或草稿 PR，记录原因，需要用户处理时再提出。不得为完成自动同步绕过测试、签名、权限或版本门槛。不能把“已检查”当成“已集成”；只同步部分提交时需逐条记录，不能把整段上游范围标为已集成。

本订阅仅监控和更新客户端仓库，不自动更换生产服务器、账号后台、密钥、防火墙、代理或本机应用/权限。按拥有者2026-12-03最新要求，现有Android、iOS模拟器和原生OHOS纳入兼容同步及各自渠道发布；Web、RISC-V和额外桌面架构不在范围内。Android使用持久证书正式APK；iOS仅ARM64模拟器开发包，OHOS仅API20 Beta1未签名开发HAP，不宣称真机分发或录屏验收。手机保留手动安装，不请求桌面更新；新增iOS/OHOS共享仍默认关闭、仅查看，开发包显式启用也须系统授权并可停止撤销，Android既有系统授权控制保持。

## 最近一次已完成同步

2026-11-12 完整集成 2fe026917dbdc0f715a8ce299da5eaf4e016587e..d46c7c52521a311d3ada8eeacd4f13b94e321258 四个提交的净增量：Mac Intel/ARM 构建机改用 macOS26。三次 SIGN_BASE_URL 中间改动最终相互抵消，自建签名配置保持原样；无原生源码、依赖源码或子模块变化。Mac 架构、最低部署目标、固定工具链与签名/加载辅助保持原样。

[候选构建 43171025340](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/43171025340) 八个任务全部成功，最终及四个原生 Release 上传步骤按分支门禁跳过后，同一源码 97809311d652f94212e94f4ba1c21e8478f1022c 才通过 [PR #2](https://github.com/akurtlua-lgtm/rustdesk-private-build/pull/2) 快进到 main。[正式构建 43180141016](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/43180141016) 九个任务全部成功，在完整七包和 SHA256SUMS 校验后发布 [v1.5.8](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.8)。已核验两种 Mac 的实际 macOS26 构建镜像、版本/签名/加载、账号过滤/更新/Mac 界面回归，以及两轮实际日志隐私。发布成功后才推进已集成基线，标签仍指向经验证源码。

严格 Key、设备端授权与加密、独立账号边界、Mac 空间切换和键盘限制、配置隐私、关闭官方上报及手动更新代码保持原样。没有部署生产服务器或账号后台。未逐端实测真实远控、旧 macOS 物理设备、LAN/WOL 或 GUI 安装；最低部署配置保持不变不等于逐机实测兼容，Mac 包仍未经 Apple 公证。

## 已完成自建功能发布：1.5.10（构建78）

本版从已发布 1.5.8 的主分支 f2d603b7073d6db4fbd8c7c085cbcc7845104afd 开始，只处理首页 Mac 权限恢复前台时刷新和已确认的 Windows/macOS 应用内升级需求。没有合入有空文件兼容风险的上游草稿 PR #3；已集成上游仍为 d46，1.5.9 不是正式版。Linux 七包集合中的三个包继续保留，更新安装方式仍为手动。

独立更新签名公钥可公开并固定嵌入，签名种子不进入仓库，仅由构建 Secrets 传给最终发布任务，并须另行安全备份；它不等同于需隐藏的服务器公钥，更不会使用服务器私钥。候选分支只能验证，main 的最终任务在七包完整、来源提交及摘要核验后才生成并验证自己的签名元数据，最后提升正式版。官方更新信任与离线验证、原生安装器的受保护副本/重复摘要校验保持原样。

Mac 首页回前台重新读取真实的录屏/辅助功能/输入监控状态，未获授权仍提示，不把“画面恢复”当成辅助功能已授权。临时签名更新可能使系统要求重新确认隐私权限；锁屏控制还依赖实际辅助功能授权及后台服务，不能靠隐藏卡片代替。

候选源码 19f3e3905dabddb84e1a2f5ee2fb536096ecc094 的 [43355059051](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/43355059051) 八个任务全部成功，最终与四个原生发布入口按候选门禁跳过。实际四平台安装器归档、八份日志隐私及必要回归通过后，同一提交经 [PR #4](https://github.com/akurtlua-lgtm/rustdesk-private-build/pull/4) 快进到 main；[正式43363076982](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/43363076982) 九个任务全部成功后发布 [v1.5.10](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.10)。

已观察上游 d46..3ccb4c4 五个提交，尚未集成。草稿 [PR #3](https://github.com/akurtlua-lgtm/rustdesk-private-build/pull/3) 因新增 FD_FILESIZE 会使官方 Windows1.3.7 接收端把非空文件粘贴为空文件而暂缓，其候选构建已取消；当前功能版不包含这五个提交。

正式 CI 重新下载并核对全部七包真实大小及 SHA256，再签名并验证更新元数据后提升最新版。独立读回确认标签仍指向上述已验证源码，七个摘要与 SHA256SUMS、签名元数据及 API 一致，Ed25519 签名通过嵌入公钥验证，实际 Rust 元数据模块可选择全部七包。候选八份及正式九份日志隐私检查通过；Windows/Mac ARM 的账号过滤、更新选择和私有签名回归各两项通过，两种 Mac 的 Dart 测试、签名与加载通过。未实测真实跨版本安装/重启，Mac 临时签名仍可能要求重新授权且未公证。此为自建功能版，不推进已集成 d46 基线。

## 已完成独立安全发布：1.5.11（构建79）

仅回移上游3e953e886a874956d8351d6c25e340ea82dd2343（Windows注册表恢复目标验证，ZDI-CAN-34805）及其两项回归测试。恢复HKLM前只允许既有GraphicsDrivers\Connectivity直属子项的Recent值，force两种路径均验证；合法恢复记录类型、长度和force既有行为保持。

候选从已发布1.5.10的main6b0ef178e开始，未合入PR #3的FD_FILESIZE改动、此前未验证的剪贴板授权修复、根证书更新、终端外观或Android源码。已集成连续基线仍为d46c7c5，当前观察上游为3e953e8；只有本次正式发布成功后才把该单提交记录为部分集成，不能把中间二十三提交宣称已集成。

候选必须通过现有Windows/macOS/Linux七包构建、实际Windows原生注册表回归、共用账号凭据/Key/更新/Mac功能与日志隐私检查，分支门禁禁止发布；再由同一已验证源码进入main正式构建，核验完整七包、SHA256SUMS和独立签名更新元数据后才能发布。

回归面：src/platform/windows.rs中的reg_display_settings恢复入口，在访问注册表之前增加目标校验；已有调用者及恢复生命周期不变。其他修改仅限一致版本号与本文档。未修改生产服务器、账号后台、Key、防火墙或本机权限。

2026-11-17 发布验证完成：固定源码 f3c8347a8258144113b78c3eb525ecb5db79329c 的[候选43993676574](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/43993676574)八个任务成功，publisher及四个原生上传Release入口按候选门禁跳过；初次Mac Intel仅产物上传DNS故障，单次同源码重试后成功。完整七包归档CRC、来源、大小、SHA256及八份实际日志隐私检查通过，同一源码经[PR #5](https://github.com/akurtlua-lgtm/rustdesk-private-build/pull/5)非强制快进到main。

[正式44011533732](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/44011533732)九个任务全部成功，[v1.5.11](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.11)已成为正式最新版，标签仍指向上述经测源码。最终任务实际重新下载七包并核对SHA256/大小后签名验证并发布；独立读回三个sidecar及七包API摘要/大小，SHA256SUMS、Ed25519元数据签名、仓库身份、版本及七种平台/架构/格式绑定一致。正式九份日志隐私、Windows两项原生registry_recovery测试、Windows/Mac ARM账号过滤及私有签名/更新选择回归、两种Mac Dart及签名加载检查通过。Windows主程序261项/剪贴板2项，Mac ARM主程序261项/剪贴板22项通过。未在本机运行Intel组件，也未实测真实跨版本安装/重启；Mac仍未公证。

只把3e953e8单独记录为部分集成，连续integrated_commit仍为d46c7c52521a311d3ada8eeacd4f13b94e321258。此前二十三个提交和后来观察到的a98450a Linux X11光标修复共二十四个仍待评估，未纳入本版；PR #3空文件风险与剪贴板授权修补仍未发布。后续比较须扣除明确已部分集成的3e953e8，不能重复回移，也不能把整个区间标为已集成。此验证记录另作元数据提交，不重建同一版本、不移动发布标签。

## 已完成原生兼容同步：1.5.12（构建80）

按拥有者明确要求补齐2026-11-18观察的上游原生验证：d1d497f Linux uinput相对移动对称取整、b633360在核心/Flutter/已有Android服务入口提前初始化libsodium、54416dc在实际PipeWire排序中保留不匹配显示原点的流。没有更新子模块或依赖版本，没有纳入PR #3旧剪贴板文件兼容风险或此前剪贴板授权补丁。9854296文档改动仅对已有28份README替换hbb_common链接，FR/RU按实际行适配；不存在的KA文件不引入，文档提交只能记为部分集成。

必要验证新增在实际模块：Linux使用真实PipeWire/DBus/显示类型测试工作区流保留与已匹配显示顺序，uinput的两个原生测试随根crate执行；Linux私有构建启用同一发布特性的根crate和scrap原生测试，并核对确切测试名防止过滤器零匹配。加密回归分别在全新进程走core与Flutter实际入口，中途执行已有签名更新校验，验证Poly1305认证结果不变；Windows/Mac ARM完整原生测试与Mac Intel定向测试执行。libsodium-sys仅作为测试直接依赖，复用现有锁定0.2.7包，无新版本或生产依赖。

回归面：src/server/uinput.rs仅Linux相对移动取整；libs/scrap/src/wayland/pipewire.rs仅未匹配流保留；src/common.rs的global_init与src/flutter_ffi.rs的既有入口只增加上游初始化薄调用。其他改动仅测试、执行测试的私有CI步骤、一致版本、链接及本文档。现有rdoss_v1_过滤、HTTPS账号边界、严格licence_key、设备授权/E2E、MacSpaces及输入限制/权限刷新/签名加载、Secrets注入/关闭指纹、独立签名且下载和安装分别确认的升级机制保持原样；不部署服务器或后台，不更改生产配置和本机权限。

候选测试、完整七包与真实日志隐私通过前不进入main；同一源码的main正式构建九任务与七包/SHA256SUMS/独立签名元数据验证通过前不发布或更新已集成基线。原生单元/集成测试不等于真实KDE桌面、物理uinput或跨版本安装已验收，保留这些实机限制。

入口核对另发现Mac独立service辅助程序不经过global_init、可能先验证custom.txt；本候选仅在src/service.rs的Mac main首行增加相同init_sodium薄调用，不改参数、服务生命周期或授权。实际辅助程序仍由对应Mac构建编译/签名；未在拥有者电脑安装或重启服务。

Linux验证环境补充：首次候选中的Rust测试源码已编译，但旧Ubuntu18打包容器链接测试可执行文件时，现有Ubuntu22主机生成的FFmpeg静态库要求fcntl64而失败。正式候选改为在同一Ubuntu22主机、同一锁定工具链/依赖/发布特性下先运行根crate和scrap原生测试，CARGO_TARGET_DIR仅限该步骤的RUNNER_TEMP目录；不移除hwcodec、不伪造FFI符号、不修改Ubuntu18打包目标或生产源码。随后原容器生成七包集合的Linux包，并在Ubuntu22对实际Flutter应用bundle执行--version加载检查。该验证不宣称Ubuntu18运行时ABI已验收，不借此改变旧发行环境支持声明。


2026-11-18 正式发布验证完成：版本1.5.12+80，固定源码140a0a3c0b9465bd35d4d4ed77c8c1c1709bb54b。[候选44266524846](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/44266524846)八任务成功，四个原生Release入口及最终publisher按分支门禁跳过；完整七包归档CRC、来源、大小/SHA256和八份真实日志隐私通过后，同一源码经[PR #6](https://github.com/akurtlua-lgtm/rustdesk-private-build/pull/6)非强制快进main。[正式44279096916](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/44279096916)九任务全部成功，[v1.5.12](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.12)已为稳定最新版。

两轮原生证据均通过：Linux244项根crate和2项真实PipeWire测试（含uinput/新进程加密）及实际应用bundle加载；Windows262项根crate/2项剪贴板；Mac ARM262项根crate/22项剪贴板；Mac Intel1项新进程core/Flutter认证兼容测试。账号凭据过滤、更新版本选择和私有签名防篡改回归通过，两种Mac的Dart和签名加载检查通过。正式七包归档完整下载并独立核对来源、大小、SHA256、CRC及包格式；读回三个校验文件，独立验证Ed25519签名、包身份/版本/平台/架构及七包API摘要、SHA256SUMS与签名元数据绑定一致；九份实际日志隐私通过。标签仍固定上述经测源码，不重建同一版本、不移动标签。

仅把d1d497f、b633360、54416dc三个单提交记录为区间外已完成集成；9854296仅已有28份README完成，缺失docs/README-KA.md仍依赖未集成a7468d0，fully_integrated=false并保留pending。原有3e953e8记录及连续integrated_commit=d46c7c52521a311d3ada8eeacd4f13b94e321258保持，剩余25项待验证；不得把整个区间或该文档整提交标为完成。PR #3旧剪贴板空文件风险和待验证授权补丁均未纳入本版。

回归面仍限于src/server/uinput.rs的相对移动、libs/scrap/src/wayland/pipewire.rs的未匹配流保留，以及src/common.rs、src/flutter_ffi.rs和Mac src/service.rs入口的提前初始化薄调用；libs/scrap/src/common/mod.rs仅测试类型重导出。其余既有文件只改一致版本、README链接、测试门禁和本记录。权限、严格Key、设备授权/E2E、账号边界、Mac定制、Secrets/关闭指纹及确认式签名升级保持。未在本机执行Intel组件，未改服务器、后台、密钥、防火墙、代理或本机应用/权限。真实KDE/物理uinput、实际daemon安装启动和跨版本安装重启未实测，Ubuntu22原生验证不宣称Ubuntu18运行时ABI已验收，Mac仍未公证。


## 已完成可选账号 UI 同步：1.5.13（构建81）

仅适配2026-11-19观察到的上游669cb8ac62aa20d3626395877d7dd0357aec7ed2：新增可选内置hide-account-password-login开关。自建客户端保持未配置，不启用Y，既有账号密码登录、注册审核、设备记录隔离及rdoss_v1_信令过滤保持。该开关只隐藏客户端UI，不宣称禁用后台密码认证或实现原生远控账号ACL；OIDC-only加载/空provider提示只在显式Y时出现，设备端授权/严格Key/E2E不变。

回归面仅flutter/lib/common/widgets/login.dart的条件显示、焦点和提交入口；flutter/lib/consts.dart与libs/base/src/config/keys.rs仅新增对应内置键。54份语言文件只追加新键以解决旧尾部上下文冲突，不修改旧翻译；it.rs按维护者规则留空，意大利语译文范围不称为已采用。未引入其他待集成翻译、README、剪贴板或移动端改动；d40e1da715fa1694ff4712f394b81a6df6bcd612移动端鼠标补丁仍在范围外。子模块、生产依赖和现有私有原生/七包/主分支签名发布门禁不变，工作流仅同步版本。

保留上游4项并补充2项无OIDC的OSS实际账号密码提交回归（未配置时点击Login、N时按Enter），核对/api/login请求及后台审核中错误提示；不宣称实际后台注册审核已实测。上游控件测试覆盖未配置/N/Y登录字段和回车提交入口、OIDC按钮，以及隐藏模式首帧加载和空provider状态。本机使用现有Flutter3.44.9与仓库既有临时ARM兼容补丁、正式构建生成桥接执行通过；临时主题/依赖改动已恢复，不提交、不运行codegen。未应用既有兼容补丁时的本地SDK编译失败不能称为feature回归通过；完整候选仍须验证工作流固定SDK及四平台原生、七包和实际日志。候选通过前不进main，正式九任务/七包/独立签名核验后才更新集成记录。

保留开源服务端和独立账号后台、现有权限及Mac功能、Secrets/noreply、关闭指纹和下载/安装分别确认的签名升级。没有修改服务器、账号后台、密钥、防火墙、代理、本机应用/权限或新增Android/iOS/Web构建。


2026-11-19 正式验证完成：固定源码4a7b5b01c2499f8e3a7a398ad34b5aff7fbf19fb的[候选44437351836](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/44437351836)八任务成功，四个原生Release入口及最终publisher按候选门禁跳过。完整七包归档来源/CRC/大小/SHA256及八份实际日志隐私通过后，同一源码经[PR #7](https://github.com/akurtlua-lgtm/rustdesk-private-build/pull/7)非强制快进main。[正式44449121745](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/44449121745)九任务成功，[v1.5.13](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.13)已为稳定最新版。

正式七个安装包独立完整下载、包格式/大小/SHA256核验通过；三个校验文件的API摘要及独立Ed25519签名、仓库身份/版本/平台/架构、七包API/SHA256SUMS/签名元数据绑定一致，九份日志隐私通过。两种Mac实际Dart报告均183项通过、1项跳过，六个账号UI/密码提交与审核中提示用例逐项通过。Linux244项根crate及2项真实PipeWire测试、Windows262项根crate/2项剪贴板、Mac ARM262项根crate/22项剪贴板、Mac Intel1项新进程core/Flutter加密兼容回归继续通过；账号信令过滤、严格Key及私有签名/更新选择门禁保留。未在本机执行Intel组件，不宣称真实远控或跨版本安装重启已验收，Mac仍未公证。

仅记录669cb8a的上述功能范围已采用；意大利语值按维护者政策留空，所以fully_integrated=false且该剩余范围继续pending。d40e1da移动端鼠标修复尚未进入本次桌面正式版。连续integrated_commit仍为d46c7c52521a311d3ada8eeacd4f13b94e321258；25项旧待评估加两个新范围，共27项pending，不能重复应用669的已完成运行路径。其余部分集成记录保持。此为发布后的文档/基线元数据提交，不重建同一版本或移动发布标签。

拥有者后来明确提出Android/iOS及原生/兼容版鸿蒙开发，相关源码和构建在独立移动候选分支进行，不能将它们的开发产物视为本次桌面正式版或借此扩大定时桌面同步的发布范围。账号后台、生产服务器、密钥、防火墙、代理及本机权限未改。


## 已完成移动基础适配：1.5.14（构建82）

2026-11-19，固定源码 `5d8a17ba9c85f279b857ccface5843292c882de3` 的候选 [44480941607](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/44480941607) 八任务成功、发布跳过；同源码经 PR #9 快进 main，[正式 44499127062](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/44499127062) 九任务全部成功。[v1.5.14](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.14) 七个实际完整安装包、来源、大小、SHA256、实际日志隐私、更新元数据及 Ed25519 签名已独立核验，稳定 latest 指向该版本。原有账号过滤、严格 Key、原生回归和更新签名门禁均保留。

本次完整采用 d40e1da 移动虚拟鼠标坐标修复，含对应 VM 回归；连续 integrated_commit 仍为 d46c7c52521a311d3ada8eeacd4f13b94e321258，其余 26 项 pending 不变。此前 1.5.13 段落描述的是该历史版本的范围，不代表当前状态。移动基础适配的现有路径变化和平台验收边界见 MOBILE_DEVELOPMENT.md。iOS 共享引擎、原生鸿蒙仍在独立草稿，不属于桌面正式版。后续移动签名脚本及本文档提交不是桌面 v1.5.14 的源码提交，不移动其标签、不重复构建同版本桌面包。


## 已完成独立兼容同步：1.5.15（构建83）

基于已发布1.5.14的main 5479b701e2b3ff3c1485a6a641373e8f7abfb3bd，仅回移以下独立范围：c50ae975省略sysinfo预设地址簿密码上传；104ef2a文件覆盖提示mtime按协议整秒比较（新增原生测试按目标测试模块位置适配）；5c680b4可配置空闲API心跳，默认仍15秒且范围15–300，切换API及时重发；f30effa锁定portable-pty/filedescriptor依赖到a181db18cbd59fc797ad5f34a06569de3dfab927（精确一提交，仅Windows ConPTY动态加载/调用约定）；be181a9的Mac EHOSTUNREACH错误链与快速重试，hbb_common仅从fae47e0到450cc1d（精确一提交，仅tcp/websocket错误原因保留）。没有引入新keyboard默认值或reg_recovery共享生命周期修改。

新增Windows真实ConPTY加载、创建、resize、子进程退出/关闭回归；在private-build的Windows、Mac ARM和Ubuntu22原生步骤显式执行base包，保留现有root/clipboard/scrap/Intel新进程加密及七包发布门禁。自建账号HTTPS认证、rdoss_v1_信令过滤、严格Key、设备密码/人工授权/E2E、Mac空间/键鼠限制/签名加载/权限刷新与双确认签名升级保持。空闲API心跳不会作为原生远控账号ACL；设备端授权不依赖该API轮询。

回归面：src/hbbs_http/sync.rs只改变敏感项省略及空闲心跳计时；libs/base/src/config/keys.rs只加对应键；libs/base/src/fs.rs只改变普通文件mtime等价提示，不改变resume元数据或文件协议；src/platform/macos.rs和src/rendezvous_mediator.rs只识别保留类型的EHOSTUNREACH并对Mac快速重试；src/server.rs只新增Windows test模块hook（发布运行路径不变）；依赖gitlink和锁定pin范围如上。其余修改只是一致版本号、必要测试执行行与文档。

PR #3旧Windows剪贴板兼容风险不合入；PR #16其余草稿（特权DRM及62依赖提交、摄像头、共享IPC/默认键盘、Flutter构建供应链、其他平台交互）仍待各自验证，不把草稿清单整段视为已集成。手机开发分支/包、生产服务器/后台/密钥/防火墙/代理及本机应用权限不改。连续integrated_commit保持d46；本候选五个单提交只有正式七包、日志隐私、SHA256SUMS及独立Ed25519更新元数据全部核验后，才能另记部分/完整集成，不提前推进基线。

构建与验收边界：候选必须先通过全部平台，publisher及原生Release上传按分支门禁跳过；同一经验证源码才能进入main，再执行完整正式构建。Windows x86未新增构建，不把x64 ConPTY回归称为32位实机验收；Mac仍未经Apple公证。真实跨版本安装、真实远控各类网络及物理DRM/摄像头不在单元测试结果声明中。


2026-11-30 正式验证完成：固定源码 `b4fed2b41b1183604d01b5e0fc7d5cdcf9d70372` 的[候选46349449557](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/46349449557)八任务成功，四个原生Release入口及最终publisher按分支门禁跳过。完整七包归档来源、CRC、格式、大小/SHA256和八份实际日志隐私通过后，同一源码经[PR #18](https://github.com/akurtlua-lgtm/rustdesk-private-build/pull/18)非强制快进main。[正式46359511033](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/46359511033)九任务全部成功，[v1.5.15](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.15)已为稳定最新版。未将其他草稿改动合入。

两轮均逐项核对实际新增用例：文件覆盖mtime整秒比较、空闲心跳配置范围/API切换、Mac直接及嵌套EHOSTUNREACH错误链、Windows真实ConPTY加载/创建/resize/子进程退出。Linux249项根crate、2项PipeWire、24项base；Windows268项根crate、2项clipboard、19项base通过（3项base原有忽略）；Mac ARM269项根crate、22项clipboard、21项base；Mac Intel1项新进程core/Flutter加密初始化通过。两种Mac的Dart均184项通过、2项跳过。既有rdoss_v1_过滤、账号/HTTPS默认值、私有更新签名/版本选择、Linux uinput/PipeWire和Mac签名加载检查保留且通过。

正式七包完整下载，独立核验归档来源、CRC、包格式、大小和SHA256；读回SHA256SUMS、更新元数据及.sig，使用固定独立Ed25519公钥验证签名，核对仓库/版本/平台/架构/格式到文件名的一一绑定，实际包摘要、API摘要、清单及签名元数据全部一致。正式九份实际日志隐私通过；标签仍指向上述测试源码。发布后仅提交本文档和基线元数据，不重建同版本、不移动标签。

只把本版五个精确上游提交分别记录为已完成集成。连续integrated_commit仍为d46c7c52521a311d3ada8eeacd4f13b94e321258；已观察点推进至459b4141ee9173583f91029ef039783416db411c，旧26项加本次其余37项，共63项仍待验证。原有部分集成记录和意大利语/Georgian剩余范围保持。PR #3旧剪贴板风险、PR #16其余草稿和手机开发分支仍未进入本版。

回归面仍限于上段列明的配置上报/空闲心跳、普通文件时间比较、Mac网络错误重试，以及Windows ConPTY和hbb_common的精确依赖修复；src/server.rs仅测试模块hook。未改变现有账号边界、严格Key、设备密码/人工授权/E2E、Mac空间切换与键盘/仅查看限制、权限刷新、Secrets注入/关闭指纹和双确认签名升级。未在本机运行Intel组件，未改生产服务器、账号后台、密钥、防火墙、代理、本机应用或权限。真实跨版本安装重启、各类实际远控网络和旧系统物理设备未逐一实测；Windows x86不在现有包集合内，Mac仍未公证。


## 2026-12-01 移动发布与上游观察

拥有者另行授权的PR #17已按同一源码dca64c21c907c55062fab0ac910438c09a6b0c4f合入main，移动1.5.16+84发布和全部必要兼容门禁完成。Android正式版、iOS模拟器开发预览及OHOS未签名开发预览分别发布，实际载荷、main签名、日志隐私、4KB/16KB覆盖升级与正常系统授权启停及发布API摘要已核验；详细证据与限制见MOBILE_RELEASE_1.5.16.md。桌面latest仍v1.5.15，未重建同版或移动标签，生产服务和本机应用/权限/代理未变。此后提交仅为文档和观察基线元数据。

上游459b4141ee9173583f91029ef039783416db411c到e78e6ab0eeff817f3d429bb238ca72c8975c8210新增七项，官方正式版仍1.5.3。精确范围、Unix IPC/输入/工具栏兼容关注点及rdev15提交历史/三文件净差异见UPSTREAM_REVIEW_20261201.md。无子模块指针变化；该七项没有集成或触发重复构建，现有草稿PR #16承接审查，PR #3旧剪贴板风险保持。last_seen仅推进观察点，pending由63增加到70；连续integrated_commit仍为d46c7c52521a311d3ada8eeacd4f13b94e321258，已完成和部分集成记录原样保留。


## 2026-12-03 独立等待画面弹窗修复：候选准备记录

以下保留最初仅桌面候选阶段的范围；随后按拥有者“移动端也需要进行”的追加授权完成同源手机兼容与发布。当前结果以末尾完成记录和MOBILE_RELEASE_1.5.17.md为准。

仅准备上游805b5a5a23b6a38fdd176ce0d1cd242c8053321b的最小修复：重复显示同一会话等待画面提示前，按既有tag清理旧提示，避免旧overlay从管理表丢失后不能关闭。唯一运行改动位于flutter/lib/models/model.dart::showConnectedWaitingForImage；复用既有clearWaitingForImage，不增加状态、计时器、缓存或新的权限/连接入口。首次提示仍走原构建和回调路径，其他会话/账号/安全提示不被清理。

唯一新增行为回归覆盖重复提示后dismissAll不残留文字。本机仅执行ARM Flutter3.44.9，在独立测试checkout使用现有3.44构建适配和同FFI定义的已核验main桥接产物；原实现出现一个残留文字而失败，修复后通过。没有在本地运行Rust桥接代码生成器；测试profile改动不进入候选。仍需源码独立审查与private-build全平台候选通过后，才允许同源码进入main正式构建；此前既有正式版、标签、签名信任与已集成基线保持。

从此前观察e78e6ab到805b5a5共九个新提交。其余八项不混入：17条西语修改均改写现有非空译文，受维护规则限制；RISC-V及Linux ARM AppImage超出现有七包目标；侧栏重构涉及地址簿/设备列表与布局持久状态；Linux透明窗口伴随desktop_multi_window精确两提交/一文件变化，需另行原生兼容检查；Mac惰性剪贴板修复须独立真实provider/复制与隐私回归；中间一次依赖bump/revert按最终净差异审查，不标为整段已集成。原PR #3风险和PR #16待审范围保留。本候选不更新任何移动安装包，不部署服务器/后台，不改密钥、防火墙、代理或本机应用/权限。

除上述一个Dart调用及其单一VM回归外，既有文件只同步Cargo/lock/portable、Flutter、两RPM、四个私有工作流及OHOS内部版本至1.5.17/85，保持各构建入口一致；不触发手机工作流，不引入RISC-V或Linux ARM新包。所有原生Key/账号、加密初始化、Mac/输入/权限、Linux uinput/PipeWire、签名加载、双确认升级及最终完整七包/Ed25519校验门禁原样保留。连续integrated_commit及部分集成记录只有正式发布成功后才作逐项记录，不提前把本候选算作已发布。


## 2026-12-03 同源桌面与移动发布完成：1.5.17（构建85）

固定源码 `a2ea1f889fa7de78e61d24a254b14e09ab58380f` 经PR #19非强制快进main。桌面候选47012887941、Android/iOS候选47014313090、iOS原生47014331954及OHOS候选47014319474均完成实际产物、必要回归和日志隐私验证，候选发布入口按门禁跳过。桌面正式47029553281九任务成功，完整七包、SHA256SUMS、独立Ed25519更新元数据及.sig独立核验后发布[v1.5.17](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.17)。随后手机main47042070422六任务成功；持久APK证书与三代签名、同run未签名编译载荷和iOS实际ZIP、ARM64 4KB/16KB从1.5.16覆盖升级身份/启动、16KB模拟器内正常系统录屏授权与停止撤销全部通过。Android正式、iOS模拟器和OHOS未签名预览已分别发布；OHOS保留原同源候选构建来源，不冒称main重建。桌面latest保持v1.5.17，所有标签仍指向经测源码。下载、摘要、既有路径改动面和真机/录屏/签名限制见[MOBILE_RELEASE_1.5.17.md](MOBILE_RELEASE_1.5.17.md)。

只有上游805b5a5的提示清理及其行为回归在发布完成后记为已集成；从e78e6ab观察到805的其余八项继续待审，pending从70增至78，连续integrated_commit保持d46，既有部分集成记录不变。精确提交与依赖范围见[UPSTREAM_REVIEW_20261203.md](UPSTREAM_REVIEW_20261203.md)，PR #3旧剪贴板风险及PR #16其余范围保持草稿，不重复构建相同阻断候选。此次后续提交仅记录已完成发布和观察基线，不重建同一版本、不移动标签；生产服务、后台、密钥、防火墙、代理和本机应用/权限未改。


## 2026-12-04 上游观察：四项暂缓应用

已观察805b5a5到40e3672的四提交/四净文件：Windows隐私显示崩溃恢复、rustls0.23.46、Telegram可选2FA令牌脱敏/禁TLS降级、Mac ScreenCaptureKit音频Drop停止。Windows两个文件的原始补丁干运行失败；Telegram原补丁在普通helper显式创建运行时，不符合现有项目约束，手机共享启动入口例外不扩大。rustls精确223历史提交/125净文件与cpal三历史提交/一净文件已记录，但未进行新依赖原生兼容验证，不能直接移动lock或覆盖源码。详见[UPSTREAM_REVIEW_20261204.md](UPSTREAM_REVIEW_20261204.md)。

四项均未应用、未构建或发布；桌面与手机渠道继续1.5.17+85，之前同源发布及805集成记录保留。仅更新观察点40e3672和pending82，连续d46及原13条集成/部分集成记录不变。PR #16承接56项新增及26项旧范围的草稿审查，PR #3旧剪贴板兼容风险不合入。现有权限/加密、确认式签名升级、手机系统授权和开发分发限制保持；不改服务器、后台、密钥、防火墙、代理、本机应用/权限，不重复构建已知待审候选。


## 2026-12-05 独立安全候选：1.5.18（构建86）

当前正式渠道仍1.5.17+85。基于main f1ba484a5e14ad9fea96be3d14938b4e83af036e，仅准备三项安全范围：上游9cbafa5的Telegram令牌Debug脱敏/严格TLS请求、711d026的checkout凭据不持久化、f50d282的签名步骤hash锁定依赖。候选和正式同源全平台门禁完成前，不标为已发布或更新已集成基线。

Telegram适配保留get_chatid_telegram、verify_bot和FFI的既有签名、同步包装器/线程与原运行环境；只在共用post_request增加固定Telegram两端点、空header的薄入口，送入auth_2fa模块中的严格Rustls单次请求并对错误去URL。其他HTTP/TCP回退调用者继续原路径，不新建或嵌套运行时。设备密码/人工授权、TOTP、严格Key、rdoss_v1_过滤、账号隔离及端到端加密不变。三项原生回归覆盖Debug两token字段、请求范围，以及真实临时自签名证书拒绝/URL脱敏/单次连接；测试密钥仅内存生成，不写入源码或日志。rcgen0.13.2和tokio-rustls0.26.0仅作为已有锁定包的直接测试依赖，不增加生产依赖或升级包版本。

所有保留工作流的checkout关闭persist-credentials；不恢复已删除的官方ci/flutter-build/playground流程，不改变发布权限与仅main可发布的门禁。res/job.py原有签名步骤改为安装上游同blob的五个hash锁定wheel，独立Ed25519更新签名seed仍只进入main最终发布任务。Mac Intel额外执行新Telegram原生测试并核对三个确切测试名，现有Linux/Windows/Mac ARM完整根测试及所有旧门禁保持。五个真实wheel已下载校验摘要；本地4项发布门禁和13项手机配置测试通过，YAML解析和每个保留checkout的凭据策略验证通过；这不等于原生或平台构建通过。

回归面仅src/auth_2fa.rs的Debug输出与Telegram传输、src/common.rs::post_request的特定两端点薄分流；配置存储、FFI/协议签名及其他调用者不变。其他文件仅现有CI安全输入/必要测试命令、一致版本/构建号和本文档。桌面七包及Android/iOS模拟器/OHOS既有渠道全部须同源验证，手机仍手动安装，新增iOS/OHOS共享保持默认关闭/仅查看/系统授权与停止撤销。其余新上游九项范围见UPSTREAM_REVIEW_20261205.md；旧Windows隐私、rustls、cpal和剪贴板/IPC/默认键盘范围不混入，本机Intel组件不执行，生产服务/后台/密钥/防火墙/代理/本机应用权限不改。


## 已完成桌面与手机安全同步：1.5.18（构建86）

2026-12-05，固定源码 `cd88e74fda865a169474d43d9ec65c887699ef82` 的四项候选、完整七包和实际日志均通过，两项独立源码审查及两项独立合并就绪审查PASS，同一提交经[PR #20](https://github.com/akurtlua-lgtm/rustdesk-private-build/pull/20)非强制快进main。只采用9cbafa5的Telegram令牌Debug/URL脱敏与严格证书、无降级请求兼容适配，以及711d026/f50d282在保留私有工作流的凭据/签名依赖硬化；不引入新的运行环境或改变同步/FFI入口，不移动生产依赖或子模块。

[正式47471865688](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47471865688)九任务成功，桌面[v1.5.18](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.18)为stable/latest，release470005237。七个实际载荷、四个原始ZIP的API摘要/大小、CRC/包格式、完整原生回归和日志隐私通过，SHA256SUMS/API/独立Ed25519更新元数据及.sig逐项匹配。随后[手机main47480080954](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/47480080954)六任务成功。安卓持久证书与v1/v2/v3、同run签名外载荷、iOS实际ZIP及来源绑定通过；真实签名17+85在专用ARM API37的4KB/16KB模拟器覆盖升级至18+86保持UID/首次安装时间并存活15秒，16KB正常系统授权后启动并停止投影，辅助功能未自动启用。API37活动dump的诊断异常保留说明，不称为帧传输或真机/WAN验收。

[Android正式](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/android-v1.5.18)release470058370、[iOS模拟器预览](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/mobile-preview-v1.5.18)470050131、[OHOS未签名预览](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/ohos-preview-v1.5.18)470058745均独立读回所有资产摘要/大小和固定源码标签，桌面latest保持。OHOS沿用同源候选47462440852原始HAP，不冒称main重建。两个手机发布器完成前main保持包源码；两台自有模拟器及空的私有ADB5041已关闭，未使用真机或默认5037。详见MOBILE_RELEASE_1.5.18.md。

回归面仅`src/auth_2fa.rs`的Telegram Debug/请求和`src/common.rs`的三行同路径分流；其它HTTP路径保持既有实现。工作流只改适用凭据、签名依赖、Intel三个测试的明确执行及版本元数据；Cargo仅将两个已锁定包声明为直接测试依赖。其余既有文件只同步版本或记录候选范围。账号/设备资料隔离及撤销、rdoss过滤、严格Key/设备端授权/E2E、Mac定制、权限刷新、签名加载、双确认签名更新和手机系统授权/仅查看边界保持。

只有完整发布验收后才更新基线：9cbafa5记为兼容适配完成，711/f50只记保留私有流程已采用，已删除官方流程不恢复，fully_integrated=false并继续pending。此前13条记录逐字保留，现16条集成/部分记录；pending90=此前82减9cb一项加新观察九项，PR #16承接64项新增及26项旧范围，PR #3旧剪贴板风险继续排除。连续integrated_commit仍d46，观察点到57d3124，不称整段master已集成。此后仅文档/基线记录，不移动上述源码标签或重建同版。


## 2026-12-06 七项新增兼容审查，保持1.5.18

上游57d3124至3996bcf新增七提交、80个净文件。官方1.5.4已发布但仍标记预发布，最新正式版保持1.5.3；自建桌面/Android正式及iOS模拟器/OHOS未签名渠道均保持1.5.18+86，不用较低的官方版本覆盖或降级。精确逐项范围、条件风险、干运行结果与验证缺口见[UPSTREAM_REVIEW_20261206.md](UPSTREAM_REVIEW_20261206.md)。

Linux root终端的活跃桌面授权及关闭原因/会话资源/未授权名额/重连生命周期改动，与现有服务、移动共享和连接上下文存在冲突，尚未通过本仓库原生兼容验证；不是声称已发生匿名越权或实际利用。睡眠启动检查及Tab录制修复仅文本干运行通过，不能当作Widget或原生验收。Flutter3.44光标脚本需适配已有构建；RISC-V和Web不扩入范围，官方版本提交不降级自建版。七项均未实际应用，不启动重复候选或发布。

两个上游端点的.gitmodules及hbb_common4aa4ed2完全相同，自建450cc1d保持，Cargo.lock新增范围仅两个官方本项目包的版本，不含第三方依赖变化。本轮pending90+7=97，PR #16承接71新增+26旧范围；原16条集成/部分记录与连续d46完全保留，9cb及711/f50已采用范围不重复应用，不把新观察3996bcf当作整段集成。PR #3旧剪贴板风险继续排除。

检查时无运行中/排队/等待构建，四个1.5.18发布渠道及包源码cd88e74保持，既有权限、安全与手机分发边界保持。本次仅观察/基线/审查文档变化，既有运行路径回归面为空；无新Native/Widget测试、构建或安装验收，无生产服务、后台、密钥、防火墙、代理、本机应用/权限修改。


## 2026-12-07 四项新增观察，沿用既有兼容暂缓

上游3996bcf至2be0120新增四提交/22净文件：上游贡献要求、20文件的纯注释拼写、四条既有非空韩语译文，以及基于旧b9328be关闭框架的待授权人工拒绝等待补充。后者原始补丁在connection.rs:228失败，尚不能脱离未集成关闭框架应用；韩语在ko.rs:825失败，且不按翻译规则改已有非空值。贡献文档与注释清理仅文本检查通过，本轮不引入上游政策或无关清理。精确范围与必要回归见[UPSTREAM_REVIEW_20261207.md](UPSTREAM_REVIEW_20261207.md)。

四项均未实际应用，未新增Native/Widget测试、构建或发布。两端.gitmodules/hbb_common4aa4ed2不变，自建450cc1d保持，无Cargo/lock或第三方依赖变更。仅观察点推进2be0120、pending97+4=101；原16条集成/部分记录与连续d46完全不变，PR #16承接75新增+26旧范围，旧b932/7d95497兼容阻断和PR #3剪贴板风险未解除，不重复构建相同范围。

官方正式版保持1.5.3，1.5.4仍标记预发布；自建桌面/Android正式及iOS模拟器/OHOS未签名渠道均保持1.5.18+86和原包源码cd88e74，不移动标签或降低版本。现有权限、安全和手机分发边界保持。本次仅同步审查记录，既有运行路径回归面为空；生产服务、后台、密钥、防火墙、代理、本机应用/权限未改。


## 2026-12-13 1.5.19+87 桌面与手机渠道发布完成

固定包源码abccbfb53d2998a2abc95ee6fc8976b6efabca57，经PR #21非强制快进main。桌面v1.5.19（release480297527，stable/latest）、Android正式android-v1.5.19（480365794）、iOS ARM64模拟器mobile-preview-v1.5.19（480352573）、原生OHOS未签名ohos-preview-v1.5.19（480366449）均已发布并独立读回全部20项资产及四个固定标签。完整记录和下载见[MOBILE_RELEASE_1.5.19.md](MOBILE_RELEASE_1.5.19.md)。

四项最终同源码候选49077856600/49077859697/49077905438/49077862663完成后，主分支桌面49092552123九任务与手机49101283969六任务全部成功。完整七包、真实原生日志与账号/Key/加密/平台/Dart回归、SHA256SUMS及独立Ed25519更新元数据/.sig均通过。Android实际APK持久证书/v1v2v3/同run未签名载荷和iOS ZIP一致性通过；专用ARM4KB/16KB模拟器从实际签名1.5.18+86升级至19+87保持UID/首次安装时间并存活15秒，16KB正常系统授权共享启动、停止到MediaProjection=null，辅助功能未自动启用。API37活动dump诊断异常保留；不声称真实帧、真机或WAN验收。两台任务模拟器和空的私有ADB5041已关闭，默认5037与用户真机未使用。

iOS仅模拟器预览，不能安装iPhone；OHOS使用原同源候选HAP，API20 Beta1未签名开发预览，不冒称main重建或商业鸿蒙真机验收。手机渠道不替换桌面latest。两个手机发布器结束前main冻结在包源码；此后的文档/基线提交不是安装包源码，不移动标签或重建同版本。

只将634e41c的不可关闭CM菜单行保护及唯一行为回归记为完整集成；5a22fc2仅私有Windows unzip前置依赖、f73f58c仅私有Intel去除Homebrew LLVM记为部分采用，ARM原命令及缺失官方流程剩余范围继续pending。连续integrated_commit仍d46，原16条记录逐字保持，现19条完整/部分记录；新观察31项减634一项，pending101+31-1=131，PR #16承接105新增+26旧项。观察点573e6a6、官方stable1.5.5不等于整段已集成，旧PR #3风险继续排除。

最终最小回归面：唯一既有运行文件flutter/lib/desktop/widgets/tabbar_widget.dart在不可关闭下拉行构造Obx前增加条件，旧观察器体、关闭/选择/hover路径不改；private-build.yml仅Windows SDK解压前提供unzip、Intel前置依赖只装create-dmg，ARM命令保持，均为达到既有原生测试与打包的必要改动。其它既有文件仅统一1.5.19+87版本或记录。无Rust/FFI/协议、依赖或子模块变化；账号审核/资料隔离/会话撤销、rdoss过滤、严格Key/设备授权/E2E、Mac定制/权限/签名和双确认签名升级及手机系统授权/停止撤销保持。未改生产服务、后台、密钥、防火墙、代理或用户本机应用/权限。

## 2026-12-13 候选恢复经过（历史状态）

以下为最终abccbfb发布前的试构建经过，不代表当前发布或基线状态；以本日完成记录为准。

上游2be0120到573e6a6新增31提交/55净文件，官方最新正式版为1.5.5；自建版本独立递增。此前未发布的临时1.5.19工作树已不在，现从相同c98父提交恢复单独634e41c会话下拉菜单修复，并重新获取验证证据，不沿用已丢失的测试日志或diff哈希。

回归面仅flutter/lib/desktop/widgets/tabbar_widget.dart现有下拉菜单的不可关闭会话行：构造Obx前增加一个条件，既有观察器体、关闭/选择和hover路径原样保留。新增上游唯一可见行为测试，其余已有修改文件只统一版本或文档，无依赖/子模块/FFI/运行环境/权限变化。精确31项及暂缓原因见UPSTREAM_REVIEW_20261213.md。

本候选尚未完成双独立审查、全矩阵/移动共享加密、同源main正式七包/Ed25519、手机持久签名覆盖升级与系统授权停止及分渠道发布，不能称为已发布或已集成。基线文件原样保留；正式桌面/Android1.5.18+86和iOS模拟器/OHOS未签名预览以及旧PR #3/其余PR #16边界保持。


本轮初始Windows候选在SDK解压时发现GitHub构建机缺少unzip，尚未执行原生测试。现额外仅适配5a22fc2的八行前置依赖检查到已有private-build.yml，在Flutter安装前提供unzip，保留Flutter版本、应用运行逻辑及所有测试/发布门禁。原官方已删除工作流不恢复，5a22只记适用私有范围的部分采用并继续pending；634完整集成仍须正式发布后确认。初始158ccde运行结果不能代替修订源码的全矩阵，保留原证据后停止过时运行，再验证同一新提交。


Intel Mac候选又确认与上游issue17569相同的Homebrew LLVM源码编译阻断：当前工作流未开始RustDesk构建，原生测试未运行。仅适配f73f58c到已有私有Intel路径，改为安装create-dmg；ARM仍执行原先llvm/create-dmg命令，现有clang-sys1.8.1的libclang发现与全部hwcodec/原生/加密/签名门禁保留。该上游提交只记Intel私有范围部分采用，ARM及缺失官方workflow保持pending。09d中间源码的证据单独保留，不能代替最终修订源码全矩阵。


## 2026-12-14 新增七项待审，保持四渠道1.5.19+87

上游573e6a6到db75331新增7提交/7净文件，官方正式仍1.5.5。未改源码、依赖、子模块或版本，未执行新Native/Widget/SDK/设备回归，未启动候选/正式构建或发布。桌面stable/latest、Android正式及iOS模拟器/OHOS未签名预览均保持1.5.19+87和固定包源码abccbfb；旧标签不移动。精确范围和限制见[UPSTREAM_REVIEW_20261214.md](UPSTREAM_REVIEW_20261214.md)。

openssl-src锁条目3.5.4→3.5.5原样文本检查通过，两完整registry归档摘要核验、实际包装源码和文件清单已审查；不是仅改版本字符串，Linux/Android实际vendored编译/原生TLS/包兼容门禁尚未完成。上游OpenSSL注释基于不同wrapper版本，RUSTSEC-2026-0477实际修复门槛为0.10.80；OpenSSL官方还列有更晚的3.5.10安全版本，不能据这条注释或3.5.5更新宣称漏洞均不适用或已经全部修复。既有Telegram测试走Rustls，不替代新native-OpenSSL兼容证据，不降低证书校验或扩大运行环境例外。

两次libdrmtap新范围分别24提交/50文件及8提交/20文件，从本仓库真实0.5.12 pin到0.6.4合计94提交/76净文件；现有ABI门禁要求0.5.x，不能直接挪pin或放宽门禁。Windows隐私模式2首帧通知补丁仅文本可应用，仍需在保留激活时序下验证原生首帧、重启、恢复和权限行为；不称为已复现或修复Mac卡顿。官方32位Expand-Archive流程不恢复，私有x64既有解压和签名哨兵保持；官方bump脚本不能代替所有自建版本/构建号门禁。

仅推进观察点db75331和日期，pending131+7=138，PR #16承接112新增+26旧项；连续d46及全部19条已集成/部分集成记录原文不变，不重复采用634完整或5a22/f73已采用私有部分。PR #3风险与PR #16其余兼容范围继续排除，现有权限和功能、手机渠道边界保持。此次记录回归面为空；生产服务、后台、密钥、防火墙、代理或用户本机应用/权限未改。


## 2026-12-15 新增四项待审，四渠道保持1.5.19+87

上游db75331到8405eae新增4提交/12净文件，官方正式仍1.5.5，无子模块变化，自建hbb_common450cc1d保持。没有应用新源码、依赖或版本，没有执行新Native/Widget/SDK/设备回归或启动候选/正式构建与发版；桌面stable/latest、Android正式、iOS模拟器及OHOS未签名预览均保持1.5.19+87和原包源码abccbfb。详见[UPSTREAM_REVIEW_20261215.md](UPSTREAM_REVIEW_20261215.md)。

arboard精确3提交/1文件只将X11选择请求错误改为trace后继续，原锁补丁文本可应用，但失败粘贴后的恢复及剪贴板生命周期尚未原生验证，不等于修复PR #3的Windows旧接收端空文件风险。WebRTC精确1提交/3个ICE文件在ConnectionReset/ConnectionRefused后继续接收；自建保留libs/ohos-webrtc-util，原清单/lock补丁不能直接套用。新增两个接收错误循环debug还需遵守逐事件日志的trace/限速要求，不能直接视为全部兼容或已观察到日志泄漏。

高精度滚轮补丁新增状态、Win32/GDK查询及4个纯helper用例；最终实现半刻度取整，1刻度与超过10刻度走旧路径，不能照搬首条提交说明。仅查看/摄像头保护在新hook之前，但完整InputModel、DPI、窗口和原生输入交互未验。Mac root归属异常时新增configd主控制台用户回退并影响IPC active UID；3个helper测试不替代真实会话/daemon/权限及自建多用户、签名升级状态门禁，未改本机console归属或权限。三项文本通过均不是原生兼容批准。

仅推进观察点8405eae和日期，pending138+4=142，PR #16承接116新增+26旧项；连续d46及全部19条既有完整/部分集成记录原文保持，不重复采用已完成范围，不合入旧PR #3或其它未验证范围。当前记录回归面为空；既有权限和功能、手机分发限制保持，生产服务、后台、密钥、防火墙、代理和用户本机应用/权限未改。


## 2026-12-16 新增九项待审，四渠道保持1.5.19+87

上游8405eae到115f0e8新增9提交/21净文件，官方正式仍1.5.5，没有Cargo/lock、子模块或锁定第三方依赖变更。自建hbb_common450cc1d保持。没有应用新源码、依赖或版本，没有执行新Native/Widget/SDK/设备/网络回归或启动构建与发版；桌面stable/latest、Android正式、iOS模拟器和OHOS未签名预览均保持1.5.19+87及原包源码abccbfb。详见[UPSTREAM_REVIEW_20261216.md](UPSTREAM_REVIEW_20261216.md)。

115f0e8在两个发送入口按旧接收端版本清除FD_FILESIZE，是针对PR #3空文件原因的候选缓解。新读取并固定官方1.2.3/1.3.7/1.3.8完整接收端源码，确认旧分支未读尺寸、1.3.8开始从描述符读尺寸；源码核对和上游双文件fixture未代替真实Windows双向粘贴/哈希/授权与审计验证。当前自建发送端仍未设置该标志，PR #3仍草稿未合入，不称为现有1.5.19故障或已修复完成。

Linux uinput失败清理、Linux active-seat0 OS-login和剪贴板补丁仅文本通过。特别是上游Linux>=1.5.6判定会把自建旧1.5.19误认成支持OsLogin，而其Linux接收分支尚不存在；保留私有版本和权限门禁，需另验协议能力兼容。Windows/Android滚轮、Switch Sides配置读取、CM信用流水线与两项官方文档/检查器补丁原样文本失败；缺失滚轮上下文/官方流程不直接恢复，不执行上游模板里的环境或公开证据操作。未验证真实uinput失败、登录/锁屏/会话、平台滚轮、API配置或CM混合版本行为。

仅推进观察点115f0e8及日期，pending142+9=151，PR #16承接125新增+26旧项；连续d46和原19条完整/部分记录逐字保留，已有完成范围不重复采用。旧OpenSSL/DRM/WebRTC/剪贴板等限制继续保持。本次记录回归面为空；既有账号/授权/加密、Mac定制、签名双确认升级及手机分发/系统授权/停止撤销边界保持，生产服务、后台、密钥、防火墙、代理和本机应用/权限未改。

## 2026-12-19 1.5.20（构建 88）发布记录

四个标签都指向 f5edbb4ec036c20523b8cde6669e7d4771186879。桌面稳定版包含 Windows x64 EXE／MSI、Mac Apple Silicon／Intel DMG 和 Linux x64 DEB／两种 RPM。M 芯片选择 aarch64.dmg。Android ARM64 APK 沿用持久签名证书，兼容 APK 的旧版鸿蒙可使用该渠道。iOS 提供 ARM64 模拟器预览。原生鸿蒙提供 API20 Beta1 SDK 构建的未签名 HAP 开发预览。[v1.5.20](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.20) · [android-v1.5.20](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/android-v1.5.20) · [mobile-preview-v1.5.20](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/mobile-preview-v1.5.20) · [ohos-preview-v1.5.20](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/ohos-preview-v1.5.20)

候选四组工作流在同一提交通过，发布步骤按候选门禁跳过。桌面正式构建核对四种平台、完整七包、日志隐私、SHA256SUMS 和独立 Ed25519 更新元数据与签名。移动 main 构建核对 APK 的 v1／v2／v3 签名及持久证书、同一次构建的未签名条目载荷和 iOS ZIP。四个标签及其 20 项资产均已独立读回。[49952720217](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/49952720217) · [49952789126](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/49952789126) · [49952561559](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/49952561559) · [49952795757](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/49952795757) · [50427176143](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50427176143) · [50440571411](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50440571411)

两台专用 API 37 ARM64 模拟器验证了真实签名 1.5.19+87 到 1.5.20+88 的覆盖升级，分别使用 4 KB 和 16 KB 页面。安装 UID 与首次安装时间保留，启动后同一进程存活 15 秒。16 KB 模拟器通过 Android 正常录屏授权启动共享，停止后 MediaProjection 清空，辅助功能保持关闭。iOS 与原生鸿蒙为开发预览，物理设备、屏幕帧传输及跨网验收仍待完成；macOS DMG 仍未经 Apple 公证。

本版运行差异只在 `flutter/lib/common/widgets/remote_input.dart`。Android 和 iOS 控制端在鼠标模式下取消双击拖拽时，通过既有权限检查释放已发送的左键，正常结束也使用同一释放逻辑。对应一项可见行为回归，其余该提交文件为一致版本和构建号。既有严格 Key、账号与设备授权、端到端加密、确认式更新和手机共享权限继续由原来的入口执行。

只登记上游 ef2179ea044f90a36126b4b73949512cb20ff801 的原生 Android／iOS 控制端范围已发布，Web 范围继续待审，连续已集成基线仍为 d46c7c52521a311d3ada8eeacd4f13b94e321258。观察点推进至 e52d5a3c74c51fd0bd2862835576f529fb366940，共 170 项待审记录。新增观察包括 Wayland、Windows 输入／MSI、Mac 的多用户与输入、xterm 源更换和文档链接。这些观察及旧剪贴板草稿没有进入本版。本记录提交在四渠道发布后生成，安装包标签仍固定在经测源码。

Android API 37 的活动投影状态转储保留系统诊断异常。启动字段、应用身份及停止后清空的字段分别核对通过。

Windows 正式任务首次拉取锁定的剪贴板依赖时网络超时。确认依赖可达后，在同一工作流只重试 Windows 与下游正式发布器。其余三个桌面平台复用原产物并核对一致。

## 2026-12-20 1.5.21（构建 89）发布记录

四个发布标签都指向 471121e1e27262fa800122b79fd582cf125356b5。桌面稳定版包含 Windows x64 EXE／MSI、macOS Apple Silicon／Intel DMG 和 Linux x64 DEB／两种 RPM。M 芯片选择 aarch64.dmg。Android ARM64 正式 APK 沿用持久证书，兼容 APK 的旧版鸿蒙走同一渠道。iOS 提供 ARM64 模拟器预览，原生鸿蒙提供 API20 Beta1 SDK 编译的未签名开发 HAP。[v1.5.21](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.21) · [android-v1.5.21](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/android-v1.5.21) · [mobile-preview-v1.5.21](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/mobile-preview-v1.5.21) · [ohos-preview-v1.5.21](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/ohos-preview-v1.5.21)

四组同源码候选通过并按分支门禁跳过发布。桌面 main 正式构建验证四种平台、完整七包、实际日志隐私、SHA256SUMS、Ed25519 更新元数据与 .sig。移动 main 核对 Android v1／v2／v3 签名、持久证书、同次未签名 APK 载荷及 iOS ZIP。原生鸿蒙保留同源码候选 HAP 的实际构建来源。Apple Silicon DMG 已静态核对签名、版本与全部 22 个 Mach-O 组件的 arm64 架构。四个标签及全部 20 项资产完成独立读回。[50609488611](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50609488611) · [50609504099](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50609504099) · [50609478290](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50609478290) · [50609523244](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50609523244) · [50619065648](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50619065648) · [50627468436](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50627468436)

API 37 ARM64 专用 4 KB／16 KB 模拟器从真实签名 1.5.20+88 覆盖安装 1.5.21+89，保留 UID 与首次安装时间，同一进程启动后存活 15 秒。16 KB 环境经 Android 系统录屏授权启动共享，停止后 MediaProjection 清空，辅助功能保持关闭。物理设备、实际屏幕帧传输及跨网验收待做。iOS 与原生鸿蒙仍为开发预览，macOS DMG 仍未经 Apple 公证。

运行差异限于 flutter/lib/models/input_model.dart 和 flutter/lib/models/input_modifier_utils.dart。第一个文件在原生 Flutter 的逻辑键重放入口分别记住左、右 Alt，再经原有权限检查释放。第二个文件为 iOS 控制端连接已识别 Windows 时计算 Num Lock 掩码，沿用主机端小键盘处理和锁定状态恢复。新测试覆盖上述两条行为，其余变更限于版本元数据及对应移动工作流测试命令。

仅登记 895e5bfb2204e03ba07519e3fc2fc733b9bebc48 的原生 Alt 释放和 085b7a10a404a6b87d99735b7399f474f4e1bf93 的 iOS 至 Windows 小键盘范围。Web 和其余 Linux 路径继续待审。连续已集成基线仍为 d46c7c52521a311d3ada8eeacd4f13b94e321258，观察点为 085b7a10a404a6b87d99735b7399f474f4e1bf93，共有 180 项待审记录。Linux 隐私模式、锁屏失败处理、Super／Win 键、macOS 快速退出重启、DRM 辅助库及窗口状态等范围未进入本版。安装包标签固定在经测源码，发布记录在四渠道完成后提交。

Android API 37 活动投影状态转储保留系统诊断异常。共享启动、应用身份、停止后清空均通过独立字段检查。

## 2026-12-21 1.5.22（构建 90）发布记录

四个发布标签都指向 d08a52b5d905586a2e82d902292195d38ae32d3d。桌面稳定版提供 Windows x64 EXE／MSI、macOS Apple Silicon／Intel DMG 和 Linux x64 DEB／两种 RPM。Android ARM64 正式包继续使用持久签名证书，兼容 APK 的旧版鸿蒙走同一渠道。iOS 提供 ARM64 模拟器预览，原生鸿蒙提供 API20 Beta1 SDK 的未签名 HAP。[v1.5.22](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.22) · [android-v1.5.22](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/android-v1.5.22) · [mobile-preview-v1.5.22](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/mobile-preview-v1.5.22) · [ohos-preview-v1.5.22](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/ohos-preview-v1.5.22)

同源码四组候选通过并按分支门禁跳过发布。桌面 main 验证四种平台、七包、实际日志隐私、SHA256SUMS、Ed25519 更新元数据与 .sig。Apple Silicon DMG 静态验证版本、签名及 22 个 arm64 Mach-O 组件。移动 main 核对 Android v1／v2／v3 签名、同次未签名条目与 iOS ZIP 的来源和摘要。原生鸿蒙保留同源候选 HAP 的实际构建来源。四个标签及 20 项资产已独立读回。[50715972270](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50715972270) · [50715991032](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50715991032) · [50715960188](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50715960188) · [50716015375](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50716015375) · [50727048133](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50727048133) · [50739121579](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50739121579)

专用离线 API 37 ARM64 模拟器完成 4 KB 和 16 KB 两种页面环境的真实签名 1.5.21+89 至 1.5.22+90 覆盖升级。两组保留 UID、首次安装时间和同一进程存活 15 秒。16 KB 模拟器正常录屏授权、启动共享并停止到 MediaProjection 清空，辅助功能保持关闭。iOS 和原生鸿蒙仍为开发预览，物理设备、实际画面传输和跨网验收待做，macOS DMG 仍未经 Apple 公证。

运行差异限于 src/common.rs 的原始 TCP API 代理和 OIDC 诊断、src/hbbs_http/account.rs 的浏览器授权 URL 与 OIDC 诊断、Flutter 的 common.dart、main.dart 和六个桌面窗口处理器的日志，以及 Android InputService.kt 和 KeyboardKeyEventMapper.kt 的日志。代理在复用现有验签和密钥交换后发送请求。登录和输入诊断保留事件与结果，省略私密参数。src/ui/install.tis 既有手动隐私链接改用 HTTPS。其余配套差异为 enigo 模板链接、原生及 Flutter 回归、Windows x64 便携包的 Brotli 1.2.1 wheel 哈希及一致版本。三个原生 Rust 回归、Flutter 新 URI 行为和原有授权测试均在对应 CI 入口核验。

完整登记 915acc442 和 70e85d261 的两个 HTTPS 链接，局部登记 df2602df 的 TCP API 加密门槛和 0d0ed8b3 的诊断、OIDC 浏览器协议及 Windows x64 打包器哈希。连续基线为 d46c7c52521a311d3ada8eeacd4f13b94e321258，观察点为 0d0ed8b3ebaffb79f996c24dd583f84fc1c8ce37，还有 185 项待审。Windows 剪贴板、终端粘贴、音频和截图权限、滚轮、Android 隧道提示、Windows 临时脚本及其它平台或工作流范围继续待验。四个发布标签固定经测源码，发布资料在四渠道验收后另行提交。

首轮 Windows 候选的保存密码回归失败。修订统一两项持久化测试的配置命名空间，并在并行套件的 API 测试中使用确定的公钥样本。原有断言继续执行，最终同源候选与正式构建均通过。

Android API 37 活动投影转储保留诊断异常，应用身份、活动字段及停止后清空均经独立检查。

## 2026-12-22 1.5.23（构建 91）发布记录

四个发布标签都指向 319586244993c5d8eed4392d5956fc8a63141c9c。桌面稳定版提供 Windows x64 EXE／MSI、macOS Apple Silicon／Intel DMG 和 Linux x64 DEB／两种 RPM。Android ARM64 正式包继续使用持久签名证书，兼容 APK 的旧版鸿蒙走同一渠道。iOS 提供 ARM64 模拟器预览，原生鸿蒙提供 API20 Beta1 SDK 的未签名 HAP。[v1.5.23](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/v1.5.23) · [android-v1.5.23](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/android-v1.5.23) · [mobile-preview-v1.5.23](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/mobile-preview-v1.5.23) · [ohos-preview-v1.5.23](https://github.com/akurtlua-lgtm/rustdesk-private-build/releases/tag/ohos-preview-v1.5.23)

同源码四组候选通过并按分支门禁跳过发布。桌面 main 验证四种平台、七包、实际日志隐私、SHA256SUMS、Ed25519 更新元数据与 .sig。Apple Silicon DMG 静态验证版本、签名及 22 个 arm64 Mach-O 组件。移动 main 核对 Android v1／v2／v3 签名、同次未签名条目与 iOS ZIP 的来源和摘要。原生鸿蒙保留同源候选 HAP 的实际构建来源。四个标签及 20 项资产已独立读回。[50943345673](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50943345673) · [50943372656](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50943372656) · [50943327784](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50943327784) · [50943406628](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50943406628) · [50962506483](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50962506483) · [50992780382](https://github.com/akurtlua-lgtm/rustdesk-private-build/actions/runs/50992780382)

专用离线 API 37 ARM64 模拟器完成 4 KB 和 16 KB 两种页面环境的真实签名 1.5.22+90 至 1.5.23+91 覆盖升级。两组保留 UID、首次安装时间和同一进程存活 15 秒。16 KB 模拟器正常录屏授权、启动共享并停止到 MediaProjection 清空，辅助功能保持关闭。iOS 和原生鸿蒙仍为开发预览，物理设备、实际画面传输和跨网验收待做，macOS DMG 仍未经 Apple 公证。

`src/server/connection.rs` 在 Windows 已授权远控会话中，于调用驱动前检查键盘许可与仅查看状态。`flutter/lib/common/widgets/toolbar.dart` 隐藏原生客户端缺少键盘许可或处于仅查看时的虚拟显示器菜单和快捷键操作。`src/flutter_ffi.rs` 阻止仅查看时发送和保存手动请求，`src/client/io_loop.rs` 阻止仅查看时恢复已保存的虚拟显示器。Flutter 新回归覆盖许可、仅查看、撤销及恢复。

局部登记 51e32937 的虚拟显示器权限范围。重连复用的通用键盘状态保持原状，旧桌面被控端可省略初始正向授权。Windows 实际虚拟显示驱动和混合版本重连待验，Rust 发送端根据被控端键盘许可阻止发送的逻辑留待兼容验证。剪贴板锁定依赖的自建增量为 29 个提交，含 Windows、macOS 与 Linux X11 范围，留待原生兼容测试。瑞典语现有译文和自建仓库未采用的上游测试夹具保持原样。连续集成基线为 d46c7c52521a311d3ada8eeacd4f13b94e321258，观察点为 bfd51e9259dd838eb6e5e90d7b31de825c477581，共 189 项待审。四个发布标签固定经测源码，发布资料在四渠道验收后另行提交。

iOS 原生候选的 macOS 验证在分配 GitHub 托管运行器前取消。同一次候选构建重试 2 次受影响的任务，原成功任务的真实日志和产物来源经复核。

移动候选的 iOS 模拟器任务也在分配运行器前取消。同一次候选构建重试该任务，Android 与桥接任务继续采用原先通过的同源构建和真实日志。

Android API 37 活动投影转储保留诊断异常，应用身份、活动字段及停止后清空均经独立检查。

正式桌面的 Apple Silicon 任务因托管运行器未分配而取消，同一次构建重试该任务和下游发布器。Windows、Intel macOS 和 Linux 复用了原运行的测试、日志和安装包，来源与摘要均经独立核对。
