<p align="center"><img src="docs/images/icon.png" width="82" height="82" alt="SATLOOT 金边红色行情徽章"></p>

# SATLOOT Markets · 魔兽世界行情与自选

在等船、坐飞行点或等队友时，打开悬浮小窗看看自选。聊天里出现 `300750`、`英伟达` 或 `QQQ` 时，点〔行情〕就能看本机报价。你可以只自己用，也可以让公会朋友私聊查价。

**[中文图文教程](docs/guide.zh-CN.md) · [English setup guide](docs/guide.en.md) · [全部下载](https://github.com/q3579338/SATLOOT-WoW/releases/tag/v1.10.2) · [从源码运行](docs/build.md) · [MIT](LICENSE)**

## 第一次安装

1. **选一个客户端插件包。** 国服无限服直接下载 [Forever 1.10.2](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-1.10.2-Forever.zip)。退出游戏，将包内 97 个文件夹一起解压到该版本的 `Interface\AddOns` 下。
2. **想看价格，再下载 [SATLOOT Free 1.10.1 · Windows x64](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-Free-1.10.1-Windows-x64.zip)。** 助手与插件 1.10.2 配套。解压到游戏目录外，选好 AddOns，填 `300750 510300 NVDA QQQ`，先点「同步一次」。程序未签名，请核对 [SHA-256](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SHA256SUMS.txt)。
3. **进游戏输入 `/wst`。** 按代码搜索，点「加入自选」。用 `/wst status` 检查数据。仅安装插件也能搜索、管理自选、标记聊天和查看势力名录，初始报价为空。

![在真实股票中查找 300750，核对代码，加入自选](docs/images/watchlist.svg)

### 其他客户端

按实际客户端选择一个文件。版本号表示打包时的接口目标，六个包已做离线检查，尚未逐服实机验证。

- [经典旧世 Classic Era · 1.15.9](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-1.10.2-ClassicEra.zip)　[周年服 Anniversary · 2.5.6](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-1.10.2-Anniversary.zip)
- [泰坦重铸 Titan · 3.80.2](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-1.10.2-Titan.zip)　[熊猫人之谜怀旧服 MoP Classic · 5.5.4](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-1.10.2-MoPClassic.zip)
- [正式服 Retail · 12.1.7](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-1.10.2-Retail.zip)

GitHub 自动生成的 `Source code` 供开发者使用。玩家安装请选择上面带客户端名的 ZIP，其中已经生成 96 个按需加载模块。

## 游戏中能做什么

- **放在屏幕一角。** 真实市场与艾泽拉斯自选分区显示。`/wst pin on` 固定小窗，Shift 加左键拖动，`/wst reset` 找回浮球。
- **聊天查价。** `/wst chat` 分别设置本机标记和私聊回复。新装默认关闭所有自动回复。启用后只密语提问者，自己的发言不会触发自回。对方可私聊 `帮助`、`关闭`、`开启`，也可用 `HELP`、`STOP`、`START`。
- **切换语言。** `/wst lang` 可选择简体中文、繁体中文、英语、德语、法语、西班牙语、葡萄牙语、意大利语、俄语和韩语。`/wst lang auto` 跟随客户端。
- **浏览艾泽拉斯交易所。** `/wst az` 查看十个虚构势力。公开助手不提供势力每日定价，缺少有效定价时模拟交易锁定。插件没有真实下单、充值或游戏金币转账功能。

## 数据和隐私

助手从可用的公开行情源获取选定品种，在本机写入报价。游戏按需读取，每次界面会话最多 96 次。证券在常规交易时段附近约每 3 分钟检查一次，汇率和美债为日度数据。**数据可能缺失或延迟**，请查看单条报价时间。品种名录的覆盖范围大于实际可用报价的范围。

助手不会读取聊天日志、角色存档或游戏内自选。行情源会收到查询代码和正常的网络连接信息。使用或分享数据前请核实来源授权，报价仅供参考。[数据、许可与隐私说明](docs/data.md)

## 参与项目

欢迎通过 [Issues](https://github.com/q3579338/SATLOOT-WoW/issues) 反馈。请写明客户端、插件版本、界面语言、复现步骤和 `/wst status` 的相关提示。分享截图前请遮住角色名、聊天内容和本机路径。

[构建与测试](docs/build.md) · [MIT 协议](LICENSE) · [已发布版本](https://github.com/q3579338/SATLOOT-WoW/releases)

SATLOOT is an independent World of Warcraft add-on. It is not affiliated with or endorsed by Blizzard Entertainment.
