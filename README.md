# 蓝色星原 · 奇波蛋距离提示 | Azur Promilia — Kibo Egg HUD

> [!WARNING]
> **重要免责声明 / Important Disclaimer**
>
> **本项目仅用于学习、研究与技术交流，为非官方项目。使用风险由使用者自行承担。**
>
> 使用模组可能导致**账号受限或封禁、游戏卡顿或崩溃、存档或配置损坏**。游戏更新和其他模组也可能影响兼容性。作者无法保证模组持续可用，在法律允许的范围内对使用造成的损失免责。
>
> **使用前请自行了解并遵守适用法律、游戏用户协议及平台规则，备份重要数据。**
>
> Unofficial community mod. Use at your own risk. [完整免责声明 / Full disclaimer](DISCLAIMER.md)

**[直接下载模组 ZIP · v0.1.11](https://github.com/AhKiu69/azurpromilia-kibo-egg-hud/releases/download/v0.1.11/kibo.eggmaster-0.1.11.zip)**

在大世界跑图时，为范围内可读取的野外奇波蛋显示图标和距离。数据来自客户端已加载的蛋和当前地图已有坐标的蛋记录，普通蛋也会显示。屏幕边缘的箭头指向画面外的蛋，距离按角色到蛋的直线距离计算，包含高度差。

## 游戏内示例

![奇波蛋距离提示游戏内示例一](images/egg-example.png)

![奇波蛋距离提示游戏内示例二](images/egg-example2.png)

## 距离数字的颜色

数字的填充色来自游戏蛋模板的品质档位。

| 数字颜色 | 含义 |
| --- | --- |
| **灰色** | 拾取前无法确定品质。常见原因是缺少模板，或同一个野外生成记录对应多个不同品质的模板。 |
| 白色 | 品质 1 |
| 绿色 | 品质 2 |
| **浅蓝色** | 已从模板确认是品质 3。 |
| 淡紫色 | 品质 4 |
| 金橙色 | 品质 5 |
| 珊瑚红 | 品质 6 |

## 细紫色描边

距离数字外沿的细紫色描边表示蛋名带有模组识别的特殊前缀，例如「奇特」「稀有」「健康」「神秘」「星彩」或「闪光」。描边依据前缀，数字填充色依据品质，两者可以同时出现。例如，灰色数字带紫色描边表示前缀已识别，品质仍待确认。

普通前缀和只有奇波名称后缀的蛋使用常规描边。实际资质及星彩、闪光结果以拾取后游戏显示为准。

## 图标

- 蛋名后缀能唯一对应到奇波时，例如「奇波蛋－柔风鹰」，显示该奇波的头像。
- 「水」「火」「暗」等属性后缀跳过头像匹配。能确定蛋的属性时，使用游戏对应的属性蛋图标。
- 找不到对应图标时，显示通用蛋图标。

## 显示与设置

只在大世界主 HUD 显示。打开全屏地图或菜单、进入副本或家园、以及加载期间会隐藏。回到大世界主 HUD 后会重新扫描。

在 AzurLua 管理器中启用「奇波蛋距离提示」，然后打开配置。

| 配置 | 默认值 | 用途 |
| --- | --- | --- |
| 提示范围（米） `range_m` | 5000 | 可调范围为 50–50000 米。 |
| 记录调试日志 `debug_log` | `false` | 开启后记录读取和显示数量、品质确认数量、隐藏原因及错误。 |

排查图标时，可在模组日志中搜索 `egg_hud`。`displayed` 是当前显示数量，`quality_unknown` 是显示中品质未确认的数量，`highlighted` 是带紫色描边的数量。


## 安装

1. 从 [horizon8964 的 AzurLua Releases](https://github.com/horizon8964/AzurLua/releases) 安装加载器。
2. 下载 [kibo.eggmaster-0.1.11.zip](https://github.com/AhKiu69/azurpromilia-kibo-egg-hud/releases/download/v0.1.11/kibo.eggmaster-0.1.11.zip)。
3. 在 AzurLua 管理器选择「导入 Lua 模组」，导入 ZIP 后启用模组。

## 相关模组

- [特殊奇波距离提示](https://github.com/AhKiu69/azurpromilia-kibo-hud-range) 显示已知特殊奇波的方向和距离。
- [奇波图鉴捕获进度](https://github.com/AhKiu69/azurpromilia-kibo-capture-book) 标出捕获未满五次的物种。
- [宝箱距离提示](https://github.com/AhKiu69/azurpromilia-treasure-chest-hud) 显示尚未完成的宝箱。

## 项目来源

本模组由 AhKiu69 编写，源码采用 [PolyForm Noncommercial 1.0.0](LICENSE)。加载器由 [horizon8964](https://github.com/horizon8964/AzurLua) 开发。

## 许可

自 v0.1.11 起，本模组采用 [PolyForm Noncommercial 1.0.0](LICENSE)。个人娱乐、学习及其他符合许可的非商业用途可使用、修改和分享。分发时请保留许可条款或其链接，并附上 [版权声明](NOTICE.txt)。商业销售需另行取得授权。此前已按 MIT 发布的副本继续适用其原许可。
