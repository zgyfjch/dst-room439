# 饥荒联机版 · 房间 439

Windows 双人独立服，含地面、洞穴、两位管理员和 3 个模组的配置。初始交接点为 2026-12-29 12:09（北京时间），两张地图的世界快照均为 98。快照编号不等于游戏天数。

**同一时间只开一台主机。GitHub 保存交接时的副本，游戏进度不会自动上传。** 每次换人先确认交接时间，旧主机停服后再启动新主机。

## 舍友第一次接手

1. 仓库所有者在 Settings → Collaborators → Add people 邀请舍友。接受邀请后点绿色 Code → Download ZIP，完整解压到一个固定目录。也可以只私发压缩包，无需 GitHub 账号。保留脚本与 World 的相对位置。
2. 用自己的 Steam 账号安装《饥荒联机版》，启动一次再退出。订阅 [攻击范围](https://steamcommunity.com/sharedfiles/filedetails/?id=2078243581)、[血量显示](https://steamcommunity.com/sharedfiles/filedetails/?id=375859599)、[全球定位](https://steamcommunity.com/sharedfiles/filedetails/?id=378160973)，等待 Steam 下载完成。游戏和模组本体由 Steam 提供。
3. 用自己的 Steam 账号登录 [Klei 联机版服务器管理](https://accounts.klei.com/account/game/servers?game=DontStarveTogether)，添加服务器，名称可填 439，复制令牌。如果显示游戏不支持服务器，从 Games 重新选择 Don't Starve Together → Game Servers。
4. 确认旧主机已停服。双击 Start.cmd，首次设置房间密码（脚本限定 6–20 位英文字母或数字，可沿用符合要求的旧密码），然后粘贴自己的 Klei 令牌。两次输入均隐藏，按回车确认。密码私下通知队友，令牌仅保存在开服电脑。
5. 保持启动窗口打开。游戏中选「浏览游戏」，搜索 439，必要时切换互联网或局域网列表。用原来的 Steam 账号进服，检查人物、背包、基地、天数，并下洞穴验证。若出现全新世界，先退出并停服，别重建世界。

## 日常操作

| 目的 | 操作 |
| --- | --- |
| 再次开服 | 双击 Start.cmd，自动使用本机已有进度 |
| 离开游戏 | 可关闭游戏客户端。开服电脑须保持联网、不休眠，启动窗口保持打开。无人时自动暂停 |
| 保存并关服 | 让玩家先退出，双击同一目录的 Stop.cmd，等待启动窗口显示进程已退出，再关机或复制文件 |
| 管理权限 | 双方 Klei ID 已写入 World/adminlist.txt。管理员能回档、踢人、封禁和执行远程命令，勿随意添加他人 |
| 回档 | 先与队友确认，重要进度先停服备份。开服后进入地面，按 ~ 打开控制台，切换到远程模式，输入 `c_rollback(1)` 回退一个保存点。之后的进度会丢失，等待重连后核对两张地图 |

## 存档位置与迁回原电脑

在资源管理器地址栏输入 `shell:Personal`，进入 Klei → DoNotStarveTogether。下文路径都从这里开始。

- 本项目脚本使用 **Room439Transfer**。首次启动复制 World 并在本机生成分片密钥。之后下载新版 ZIP 或 git pull 都不会覆盖运行目录。
- 原电脑旧脚本使用 **Room439**。游戏内的 Cluster_7 是更早的副本，不要从那里续玩。
- 仅在停服后操作。两台电脑都先把各自的整个运行目录复制到仓库以外、带时间的本地备份目录。备份含令牌，不要分享。

### 舍友交还进度或再次换主机

1. 交出方正常停服，从实际运行目录同时取出 Master/save 和 Caves/save，保留 Master、Caves 两层名称，压缩后私发。若修改过模组或世界配置，同时带上对应分片的 modoverrides.lua 和 leveldataoverride.lua。不要发送整个运行目录。
2. 接收方在已备份、停服的目标目录中，将两边原 save 分别改名为 save.old-日期，再放入收到的两份 save。检查目录为 Master/save/session 和 Caves/save/session，避免套成 save/save。保留接收方的 cluster.ini、cluster_token.txt 和 adminlist.txt。
3. 迁回原电脑沿用原启动器时，目标是 Room439。用本项目启动器时，目标是 Room439Transfer。若新电脑从未初始化，可先用下面的方法更新仓库 World，再下载最新版本首次启动。
4. 只在接收方开服并核对进度。出现异常先停服，把两份新 save 移出，再同时恢复备份的两份 save。确认成功后再清理旧备份。

### 把最新进度更新到 GitHub（可选）

用 Git 克隆仓库，在没有本地修改时先运行 git pull --ff-only。停服后将仓库 World 下两个旧 save 移到仓库外，按上面步骤放入最新的两份 save。不要复制运行目录的 cluster.ini、日志或令牌。更新 README 首段的交接时间和编号，在仓库根目录执行：

~~~powershell
git add -A -- World/Master/save World/Caves/save README.md
git diff --cached --stat
git commit -m "同步停服后的地面和洞穴"
git push
~~~

提交前核对变更仅含预期文件。遇到冲突不要强推或合并二进制存档，先确认哪台主机拥有最新进度。仓库含玩家标识和世界数据，请保持私有。

## 排错

- **提示已有服务器**：检查是否正在游戏内开房或运行另一套脚本。先正常退房或用对应的 Stop.cmd 停服。
- **模组缺失**：打开报错中的创意工坊链接，检查 Steam 下载队列。脚本按游戏所在 Steam 库查找模组。
- **认证失败**：停服后将运行目录中的 cluster_token.txt 移到仓库外，再启动并输入有效令牌。更换密码请在停服后编辑本机 cluster.ini 的 cluster_password。
- **启动后搜不到或洞穴进不去**：查看运行目录中 Master/server_log.txt 和 Caves/server_log.txt 的末尾，检查版本、认证、模组、端口占用和 Windows 防火墙。不要公开完整日志。若 Stop.cmd 未找到运行标志，先核对是否用了正确的启动器，不要直接断电。
