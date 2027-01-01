# SwipeKillLSP 1.5.4 ColorOS17 优化审查

发布文件：SwipeKillLSP-v1.5.4-ColorOS17.apk
包名：dev.whalekit.swipekill，versionCode=8。
SHA256：a93245a52c0776af587a973ecb99852140827743be40941aaadb3d90944c065a。
沿用1.5.3签名，允许覆盖升级并保留配置；与上传的原版签名不同。

## 已确认并修改

1. 配置重复读取：原实现每个保护回调都new XSharedPreferences、reload、getAll。直接提取当前已安装LSPosed framework.dex确认构造函数同步initialize；新建后reload只是重复stat。删除该reload。增加仅在当前线程嵌套回调生命周期内存在的配置快照，外层与内层removeTask及cleanUpRemovedTask共用。最外层退出（包括异常返回）移除快照；下次划卡重新构造，不跨划卡缓存。独立延迟清理重新读配置，不使用长期旧值。测试中的三段嵌套调用构造次数由3减到1，不代表真机毫秒或耗电改善测量。
2. 保护范围过宽：原实现未检查removeFromRecents；现仅在该参数为true时干预kill标志和Athena。使用同步WeakHashMap记录已保护的Task，延迟清理只处理对应任务；弱引用不阻止系统Task回收。非最近任务结束保留系统行为。
3. 原始ATMS回调after只排除false，Throwable时也会安排500ms后清理。增加hasThrowable保护。
4. 原始anyTaskForId(taskID,3)在本机代码中会落入restoreRecentTaskLocked路径，修改为模式1：仅查询活动/最近任务，不恢复。验证通过读取实际DEX的调用指令及ART替身参数观测。
5. 配置读取失败日志使用AtomicBoolean，避免多个线程竞争重复输出。
6. 复查发现非最近任务清理此前仍无谓读取配置。现在先看removeFromRecents；该参数为false时不构造XSharedPreferences、不打开文件，且不设最近任务/配置标记。对应回归在前一版失败、本版通过。

## 验证

最终发布APK的实际DEX，在本机Android17 ART app_process上配合Xposed/Task/配置替身：
- 基础回归16项全部通过。
- 嵌套调用/配置读取/保护范围回归13项全部通过（新增非最近任务零配置 I/O 断言）。
- 移除失败与只读任务查询回归2项全部通过。
共31项通过。旧1.5.3在新增优化回归首轮7通过5失败；复查追加的非最近任务零配置I/O用例在旧1.5.4上失败、当前候选通过；原after回调对移除异常也进入Handler调度路径，测试观测到该路径（测试进程无主Looper故NPE），修正后提前返回。
基础测试已补齐before/after对称调用，消除旧测试只调用before、手动清ThreadLocal掩盖生命周期的问题。

APK v2/v3签名验证、与1.5.3签名逐字节比较、版本/LSPosed元数据、无测试类混入、resources.arsc存储和四字节对齐、实际DEX异常检查/查询模式审计均通过。资源表与1.5.3一致。

独立模型代码复核作为参考，最终建议均经本地代码和测试核实；未采纳无法从本机同步调用链证明的跨线程Athena推测。保留既有按包/按进程白名单语义。

## 验证边界与使用

本轮未安装模块、未改LSPosed数据库/daemon、未重启手机。本机仍查询不到该包安装。未完成system_server真实Hook注入和手势划卡验收，替身测试不能证明运行中的系统白名单已生效。

已安装1.5.3时覆盖安装本版后重启即可；首次安装按1.5.3说明启用模块、作用域系统框架、重启、打开模块设置白名单。内存压力、应用自行退出和其他软件的清理不在划卡白名单保护范围内。
