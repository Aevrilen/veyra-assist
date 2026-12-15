# Veyra Assist

一款专为《英雄联盟》海克斯大乱斗打造的桌面辅助工具。覆盖选英雄、海克斯抉择至对局出装全流程，提供实时数据与智能推荐；同时集成英雄数据、对局分析、战绩查询与对局自动化功能。

**[前往 Releases 下载最新版本](https://github.com/Aevrilen/veyra-assist/releases/latest)** · `Windows x64` · 当前最新 `v3.0.4` · 官网 [veyra-assist.com](https://veyra-assist.com)

> 自 v3.0 起采用原生架构开发，显著缩减安装包体积；支持应用内增量更新，仅下载差异文件。

---

## 核心功能

### 选英雄界面

进入选英雄阶段后，自动在游戏界面上方叠加实时数据浮层：候选英雄卡片展示模式胜率、选取率、排名及档位，并标注推荐首选；同步呈现英雄在海克斯大乱斗中的专属平衡调整；队友栏展示各队友近期胜率与常用英雄胜率，预组队玩家以小队标识高亮区分；备战席头像下方显示对应胜率。点击候选英雄卡片即可直接锁定。

<img src="assets/previews/champ-select.png" alt="选英雄界面的候选英雄数据、队友近期战绩与组队标识" width="960" />

### 海克斯评分与推荐

在海克斯三选一（或赛季之星四选一）阶段，于每张卡片下方展示胜率、选取率、档位及当前轮次；结合当前英雄与轮次，将综合评分最高项标注为“推荐首选”，评分显著偏低项标注为“建议重随”。程序可自动识别本局已选海克斯（包含“质变”及“潘朵拉的盒子”的转换结果），当候选卡片与已选海克斯构成高胜率组合时，在卡片左上角展示联动组合及组合胜率。

<img src="assets/previews/augment.webp" alt="海克斯卡片下方的评分条、推荐首选与联动组合标识" width="960" />

### 海克斯出装推荐

打开游戏内商店时自动展示装备推荐面板，依据已选海克斯推荐高胜率出装，并提供出门装、热门装备、鞋子与核心组合四个页签（可在设置中自定义展示项与默认页签）。按住 `Ctrl` 键并拖拽左键即可调整面板位置，松开后自动保存。

<img src="assets/previews/equipment.webp" alt="商店旁的装备推荐面板，顶部为依据已选海克斯生成的推荐" width="960" />

### 英雄数据

提供全英雄在海克斯大乱斗模式下的胜率排行，点击任意英雄即可查阅对应的海克斯胜率表及高胜率组合。

<img src="assets/previews/heroes.webp" alt="海克斯大乱斗英雄数据页面" width="960" />

### 对局分析

进入对局后，展示双方十名玩家的段位、胜率、KDA 及近期战绩，预组队小队以不同颜色区分并标注。

<img src="assets/previews/ongoing-game.png" alt="对局页面，展示双方玩家的近期战绩与预组队小队" width="960" />

### 战绩查询

采用左列表、右详情的双栏布局，支持回溯历史对局的出装、海克斯选择与伤害数据，同时支持查询其他玩家的战绩。

<img src="assets/previews/match-history.webp" alt="战绩页面，左侧对局列表、右侧对局详情" width="960" />

### 其他功能

- **对局自动化**：支持自动接受对局与自动续局（对局结束后自动点赞并返回房间，可选开启返回房间后自动匹配）。
- **快速抢英雄**：开启后点击备战席头像即可快速换取；支持预设常用英雄池，当备战席出现更高优先级英雄时自动交换。
- **承伤与回血**：对局中实时统计并展示本局累计承伤与生命回复量。
- **全屏自动切换无边框**：检测到游戏处于全屏模式时，开局前自动切换为无边框窗口，确保浮层正常显示。
- **工具箱**：集成社交、房间管理与战利品领取功能，支持按物品逐项勾选领取。
- **主题与色调**：支持深色、浅色及跟随系统模式，提供多套预设色调方案。

---

## 安装与使用

1. 前往 [Releases](https://github.com/Aevrilen/veyra-assist/releases/latest) 下载 `Setup` 安装包并完成安装。
2. 启动 Veyra Assist 后打开游戏客户端，程序将自动建立连接。
3. 后续版本支持应用内在线更新，无需重新下载安装包。

> 当前仅支持 **Windows x64** 平台。

---

## LTSC 兼容副本

在 Windows 10 LTSC 2019（系统内部版本 17763）的 64 位 Windows PowerShell 5.1 中，从仓库根目录运行。需要自备已安装的 Veyra Assist 3.2.3 完整版，`-Source` 指向包含 `release-manifest.json` 的目录。以下为示例路径：

```powershell
$source = 'E:\game\hksdld\Veyra-Assist-3.2.3-Setup\install'
$dest = 'E:\game\hksdld\Veyra-3.2.3-LTSC'
$link = Join-Path ([Environment]::GetFolderPath('Desktop')) 'Veyra Assist（LTSC 兼容版）.lnk'

# 已有兼容副本时，只运行此命令检查文件，不会重建或启动程序。
.\scripts\New-VeyraLtscCopy.ps1 -VerifyOnly -Destination $dest

# 首次创建时改用此命令。目标目录和快捷方式必须尚不存在，可省略 -ShortcutPath。
.\scripts\New-VeyraLtscCopy.ps1 -Source $source -Destination $dest -ShortcutPath $link
```

脚本按实测安装包的 SHA-256 校验 3 个元数据文件及清单中的 59 个文件，不复制卸载器、个人配置或日志。它检查本机 `System32\icuuc.dll` 的微软签名，将其原样复制为副本目录下的 `icu.dll`，不改系统目录或原程序。仅在该版本验证过此替代方式；不同安装包或系统更新后校验不符时，先核对版本，不要强制覆盖。

通过快捷方式或副本中的 `VeyraNativeHost.exe` 直接启动。原启动器在测试机上仍返回退出码 12。游戏通过 WeGame 单独启动。回退时使用原安装目录，保留用户数据；脚本不会自动更新副本。

## 问题反馈

如在使用过程中遇到异常，请进入 **设置 → 帮助与反馈 → 导出反馈 ZIP** 保存诊断包，并通过私信提交给维护者。反馈包仅包含脱敏后的近期日志、识别异常图片与运行环境信息，不包含整屏截图、聊天记录及个人配置，程序亦不会自动上传任何数据。

提交公开 Issue 时，请附带当前版本号、问题现象、复现步骤以及屏幕分辨率与系统缩放比例。请勿在公开 Issue 中直接粘贴原始日志或未经脱敏的截图。

---

## 交流群

QQ 交流群：**1084465318**

<img src="assets/community-qq.jpg" alt="Veyra Assist 交流群二维码" width="320" />

---

## 源码说明

本仓库仅公开**早期版本源码**（截至 `1.5.2-beta.3` 及 `2026-10-24` 公开增量），不包含后续迭代代码；Releases 中发布的当前版本源码暂不公开。

- 公开代码范围详见 [开源边界](docs/SOURCE_BOUNDARY.md)
- 本地开发与构建指引详见 [开发说明](docs/DEVELOPMENT.md)

---

## 许可与致谢

本项目早期版本基于 [League Akari](https://github.com/LeagueAkari/LeagueAkari) 二次开发，完整保留 League Akari 的 [MIT LICENSE](LICENSE) 及原作者 Hanxven 的版权声明，同时保留适用的 ISC、OFL、Apache 等第三方开源许可与原始归属，详见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。

**免责声明**：本项目与 Riot Games、腾讯、League Akari 上游项目及第三方数据提供方均无官方合作或认可关系。文中涉及的游戏名称、商标及相关资源均归各自权利人所有。
