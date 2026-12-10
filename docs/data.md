# 数据来源与隐私 · Data and privacy

[中文图文教程](guide.zh-CN.md) · [English guide](guide.en.md) · [Source adapters](../public_feeds.py)

## 免费助手获取哪些数据

- **证券行情**　助手支持在腾讯行情与东方财富之间选择优先顺序。部分沪深京证券、ETF、美股和指数能从这些来源获得报价。证券名录广于行情覆盖范围，识别出名称不代表一定有报价。
- **日度汇率**　使用欧洲央行或加拿大央行公布的数据，支持 12 组交叉汇率。涨跌比较使用同一来源的相邻可用观测日。公开助手不提供离岸人民币、商品或艾泽拉斯势力定价。
- **美国国债**　美国财政部提供 11 个期限的日度收益率，变动以基点显示。日度数据的日期对应观测日。
- **使用限制**　下载包没有行情快照。示例代码仅说明操作，不构成投资建议。行情源可能缺失、延时、限流或停止服务。访问和转发需遵守相应数据提供方、交易所及游戏的适用条件。未确认转发权限时请保持自动私聊关闭。

## 信息留在哪里

- 游戏把自选、显示偏好、停用记录和模拟盘保存在本机的 `WoWStockVoiceSettings`。停用记录会使用角色标识和带服务器的角色名。模拟盘按角色独立保存。请勿公开上传 `WTF`。
- 助手通过 HTTPS 向相应数据提供方请求所选证券或数据集。提供方会看到请求内容及常规网络连接信息。助手不读取聊天记录、账号文件、游戏内自选或模拟持仓。无需启用聊天日志。
- Windows 版 GUI 将目录、界面语言、同步范围和来源选项保存在 `%LOCALAPPDATA%\SATLOOT\Free\settings.json`。助手更新 `QuoteCache.lua` 和 96 个 `Market.lua`，并使用本地锁文件避免同时写入。同步的品种可能从缓存文件中识别，请勿公开个人安装目录。
- 私聊内容经游戏内聊天系统发送。收到客户端回显不代表对方已读。新装默认关闭自动回复，玩家可以密语 `STOP` 或 `关闭` 停止对本角色的自动响应。

## License and scope

The [MIT license](../LICENSE) covers the original SATLOOT software and documentation in this repository. You may modify, distribute and use that work commercially if you retain the copyright and permission notice as specified in the license. The software is provided without warranty.

Third-party packages and data are subject to their own terms. The Windows companion ZIP contains separate notices for bundled components. The MIT license does not grant rights to redistribute market feeds, third-party databases or trademarks. World of Warcraft and related names belong to their respective owners. This community project is independent of Blizzard Entertainment.

The add-on stores preferences, opt-out identifiers and per-character simulation ledgers in local SavedVariables. The companion sends selected instrument requests to the providers above, which receive ordinary connection information. It does not read player files, chat logs, positions or the in-game watchlist. The public build requires no SATLOOT account or private service. No live quote snapshot is bundled.

Use market data only as permitted. Leave automatic replies off unless sharing is authorized and players consent. Prices may be missing, stale or delayed. This add-on provides no investment advice or brokerage connection.
