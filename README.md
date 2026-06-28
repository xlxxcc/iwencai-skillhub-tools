# 问财 SkillHub 全量技能安装

本项目提供从 [同花顺问财 SkillHub](https://www.iwencai.com/skillhub) 一键批量安装所有公开 AI 技能的脚本。

## 前置条件

1. 安装问财 SkillHub CLI：

```bash
curl -fsSL https://www.iwencai.com/skillhub/static/0.0.4/download_and_install.sh | bash -s
```

2. 配置环境变量（需要有效的问财 API Key）：

```bash
curl -fsSL https://www.iwencai.com/skillhub/static/0.0.4/setup_iwencai_env.sh | bash -s -- --IWENCAI_API_KEY=你的API密钥 --IWENCAI_BASE_URL=https://openapi.iwencai.com
```

> 将 `你的API密钥` 替换为你实际获得的问财 API Key。

## 技能列表

共 **160** 个技能，分为两大类：

### 官方出品（26 个）

由同花顺官方团队开发，CLI 安装 ID 为英文标识符：

| 技能名称 | 安装命令 |
|---------|---------|
| 新闻搜索 | `iwencai-skillhub-cli install news-search` |
| 公告搜索 | `iwencai-skillhub-cli install announcement-search` |
| 研报搜索 | `iwencai-skillhub-cli install report-search` |
| 指数数据查询 | `iwencai-skillhub-cli install hithink-zhishu-query` |
| 问财选板块 | `iwencai-skillhub-cli install hithink-sector-selector` |
| 公司股东股本查询 | `iwencai-skillhub-cli install hithink-management-query` |
| 宏观数据查询 | `iwencai-skillhub-cli install hithink-macro-query` |
| 问财选美股 | `iwencai-skillhub-cli install hithink-usstock-selector` |
| 行情数据查询 | `iwencai-skillhub-cli install hithink-market-query` |
| 机构研究与评级查询 | `iwencai-skillhub-cli install hithink-insresearch-query` |
| 行业数据查询 | `iwencai-skillhub-cli install hithink-industry-query` |
| 问财选港股 | `iwencai-skillhub-cli install hithink-hkstock-selector` |
| 问财选期货期权 | `iwencai-skillhub-cli install hithink-futures-selector` |
| 期货期权数据查询 | `iwencai-skillhub-cli install hithink-futures-query` |
| 问财选基金 | `iwencai-skillhub-cli install hithink-fund-selector` |
| 问财选基金经理 | `iwencai-skillhub-cli install hithink-fundmanager-selector` |
| 问财选基金公司 | `iwencai-skillhub-cli install hithink-fundcompany-selector` |
| 基金理财查询 | `iwencai-skillhub-cli install hithink-fund-query` |
| 财务数据查询 | `iwencai-skillhub-cli install hithink-finance-query` |
| 事件数据查询 | `iwencai-skillhub-cli install hithink-event-query` |
| 公司经营数据查询 | `iwencai-skillhub-cli install hithink-business-query` |
| 问财选ETF | `iwencai-skillhub-cli install hithink-etf-selector` |
| 问财选可转债 | `iwencai-skillhub-cli install hithink-cb-selector` |
| 问财选A股 | `iwencai-skillhub-cli install hithink-astock-selector` |
| 基本资料查询 | `iwencai-skillhub-cli install hithink-basicinfo-query` |
| 模拟炒股 | `iwencai-skillhub-cli install 模拟炒股` |

### 技能社区（134 个）

来自社区创作者（@ClawHub 等）的金融 AI 技能，CLI 安装 ID 为中文技能名称：

| 技能名称 | 安装命令 |
|---------|---------|
| 波动率策略 | `iwencai-skillhub-cli install 波动率策略` |
| 基础技术指标信号引擎 | `iwencai-skillhub-cli install 基础技术指标信号引擎` |
| 策略生成与优化 | `iwencai-skillhub-cli install 策略生成与优化` |
| 社交媒体情报分析 | `iwencai-skillhub-cli install 社交媒体情报分析` |
| 聪明钱概念信号引擎 | `iwencai-skillhub-cli install 聪明钱概念信号引擎` |
| 季节性与日历效应策略 | `iwencai-skillhub-cli install 季节性与日历效应策略` |
| 配对交易策略 | `iwencai-skillhub-cli install 配对交易策略` |
| 期权盈亏分析 | `iwencai-skillhub-cli install 期权盈亏分析` |
| 多因子选股策略 | `iwencai-skillhub-cli install 多因子选股策略` |
| 机器学习策略 | `iwencai-skillhub-cli install 机器学习策略` |
| 分钟级数据分析 | `iwencai-skillhub-cli install 分钟级数据分析` |
| 一目均衡表信号引擎 | `iwencai-skillhub-cli install 一目均衡表信号引擎` |
| 沪深港通资金流分析 | `iwencai-skillhub-cli install 沪深港通资金流分析` |
| 谐波形态信号引擎 | `iwencai-skillhub-cli install 谐波形态信号引擎` |
| 基本面因子筛选 | `iwencai-skillhub-cli install 基本面因子筛选` |
| 地缘政治风险分析 | `iwencai-skillhub-cli install 地缘政治风险分析` |
| K线形态识别 | `iwencai-skillhub-cli install K线形态识别` |
| 信用与固收分析 | `iwencai-skillhub-cli install 信用与固收分析` |
| 相关性与协整分析 | `iwencai-skillhub-cli install 相关性与协整分析` |
| ADR/H股/A股比价分析 | `iwencai-skillhub-cli install ADR／H股／A股比价分析` |
| 估值模型方法论 | `iwencai-skillhub-cli install 估值模型方法论` |
| 美国 ETF 资金流分析 | `iwencai-skillhub-cli install 美国 ETF 资金流分析` |
| 稳定币流向分析 | `iwencai-skillhub-cli install 稳定币流向分析` |
| 行业轮动分析 | `iwencai-skillhub-cli install 行业轮动分析` |
| 市场情绪分析 | `iwencai-skillhub-cli install 市场情绪分析` |
| 金融监管知识库 | `iwencai-skillhub-cli install 金融监管知识库` |
| 风险分析与压力测试 | `iwencai-skillhub-cli install 风险分析与压力测试` |
| Pine Script 转换与生成 | `iwencai-skillhub-cli install Pine Script 转换与生成` |
| 量化统计方法 | `iwencai-skillhub-cli install 量化统计方法` |
| 永续资金费率与基差分析 | `iwencai-skillhub-cli install 永续资金费率与基差分析` |
| 业绩归因分析 | `iwencai-skillhub-cli install 业绩归因分析` |
| 期权策略框架 | `iwencai-skillhub-cli install 期权策略框架` |
| 高级期权策略 | `iwencai-skillhub-cli install 高级期权策略` |
| 链上数据分析 | `iwencai-skillhub-cli install 链上数据分析` |
| 市场微观结构分析 | `iwencai-skillhub-cli install 市场微观结构分析` |
| 宏观周期分析 | `iwencai-skillhub-cli install 宏观周期分析` |
| 爆仓热力图分析 | `iwencai-skillhub-cli install 爆仓热力图分析` |
| 对冲策略设计 | `iwencai-skillhub-cli install 对冲策略设计` |
| 全球宏观分析框架 | `iwencai-skillhub-cli install 全球宏观分析框架` |
| 财务报表深度解读 | `iwencai-skillhub-cli install 财务报表深度解读` |
| 基金分析与筛选 | `iwencai-skillhub-cli install 基金分析与筛选` |
| 执行模型 | `iwencai-skillhub-cli install 执行模型` |
| 因子研究框架 | `iwencai-skillhub-cli install 因子研究框架` |
| ETF 分析 | `iwencai-skillhub-cli install ETF 分析` |
| 事件驱动策略 | `iwencai-skillhub-cli install 事件驱动策略` |
| 艾略特波浪信号引擎 | `iwencai-skillhub-cli install 艾略特波浪信号引擎` |
| SEC 文件分析 | `iwencai-skillhub-cli install SEC 文件分析` |
| 盈利预期修正分析 | `iwencai-skillhub-cli install 盈利预期修正分析` |
| 盈利预测与一致预期分析 | `iwencai-skillhub-cli install 盈利预测与一致预期分析` |
| DeFi 收益分析 | `iwencai-skillhub-cli install DeFi 收益分析` |
| 加密衍生品策略 | `iwencai-skillhub-cli install 加密衍生品策略` |
| 公司事件驱动分析 | `iwencai-skillhub-cli install 公司事件驱动分析` |
| 可转债分析 | `iwencai-skillhub-cli install 可转债分析` |
| 大宗商品分析 | `iwencai-skillhub-cli install 大宗商品分析` |
| 缠论形态识别 | `iwencai-skillhub-cli install 缠论形态识别` |
| 行为金融分析 | `iwencai-skillhub-cli install 行为金融分析` |
| 资产配置与组合优化 | `iwencai-skillhub-cli install 资产配置与组合优化` |
| 流程函 | `iwencai-skillhub-cli install 流程函` |
| 融资摘要 | `iwencai-skillhub-cli install 融资摘要` |
| 外汇套息交易分析 | `iwencai-skillhub-cli install 外汇套息交易分析` |
| 投行材料质检 | `iwencai-skillhub-cli install 投行材料质检` |
| 《股票大作手》交易哲学 | `iwencai-skillhub-cli install 《股票大作手》交易哲学` |
| 首次覆盖报告 | `iwencai-skillhub-cli install 首次覆盖报告` |
| 杠杆收购模型 | `iwencai-skillhub-cli install 杠杆收购模型` |
| 晨会纪要 | `iwencai-skillhub-cli install 晨会纪要` |
| 路演材料填充 | `iwencai-skillhub-cli install 路演材料填充` |
| 期权波动率分析 | `iwencai-skillhub-cli install 期权波动率分析` |
| 量化因子选股 | `iwencai-skillhub-cli install 量化因子选股` |
| 市场情绪偏离分析 | `iwencai-skillhub-cli install 市场情绪偏离分析` |
| 公司单页 | `iwencai-skillhub-cli install 公司单页` |
| 捕捉公司事件机会 | `iwencai-skillhub-cli install 捕捉公司事件机会` |
| 现金流折现估值模型 | `iwencai-skillhub-cli install 现金流折现估值模型` |
| 外汇 | `iwencai-skillhub-cli install 外汇` |
| 桥水基金决策术 | `iwencai-skillhub-cli install 桥水基金决策术` |
| 催化剂日历 | `iwencai-skillhub-cli install 催化剂日历` |
| 富爸爸财商课 | `iwencai-skillhub-cli install 富爸爸财商课` |
| 指数投资鼻祖视野 | `iwencai-skillhub-cli install 指数投资鼻祖视野` |
| 交易心理通关秘籍 | `iwencai-skillhub-cli install 交易心理通关秘籍` |
| 全球资管旗舰策略 | `iwencai-skillhub-cli install 全球资管旗舰策略` |
| 方舟颠覆性投资前瞻 | `iwencai-skillhub-cli install 方舟颠覆性投资前瞻` |
| 价值创造计划 | `iwencai-skillhub-cli install 价值创造计划` |
| 单元经济模型 | `iwencai-skillhub-cli install 单元经济模型` |
| 投资逻辑跟踪 | `iwencai-skillhub-cli install 投资逻辑跟踪` |
| 低估值好股搜寻 | `iwencai-skillhub-cli install 低估值好股搜寻` |
| 匿名项目预告 | `iwencai-skillhub-cli install 匿名项目预告` |
| 科技炒作与基本面 | `iwencai-skillhub-cli install 科技炒作与基本面` |
| 税损收割 | `iwencai-skillhub-cli install 税损收割` |
| 掉期曲线策略 | `iwencai-skillhub-cli install 掉期曲线策略` |
| 公司画像页 | `iwencai-skillhub-cli install 公司画像页` |
| 投资者风险评估 | `iwencai-skillhub-cli install 投资者风险评估` |
| 小盘成长股挖掘 | `iwencai-skillhub-cli install 小盘成长股挖掘` |
| 行业轮动监控 | `iwencai-skillhub-cli install 行业轮动监控` |
| 行业概览 | `iwencai-skillhub-cli install 行业概览` |
| 风险收益优化配置 | `iwencai-skillhub-cli install 风险收益优化配置` |
| 回报敏感性分析 | `iwencai-skillhub-cli install 回报敏感性分析` |
| 演示文稿模板技能创建 | `iwencai-skillhub-cli install 演示文稿模板技能创建` |
| 股票研究 | `iwencai-skillhub-cli install 股票研究` |
| 财报前瞻报告测试版 | `iwencai-skillhub-cli install 财报前瞻报告测试版` |
| 组合再平衡 | `iwencai-skillhub-cli install 组合再平衡` |
| 投后监控 | `iwencai-skillhub-cli install 投后监控` |
| 投资组合诊断 | `iwencai-skillhub-cli install 投资组合诊断` |
| 模型更新 | `iwencai-skillhub-cli install 模型更新` |
| 并购模型 | `iwencai-skillhub-cli install 并购模型` |
| 宏观利率监控 | `iwencai-skillhub-cli install 宏观利率监控` |
| 监管内幕交易追踪 | `iwencai-skillhub-cli install 监管内幕交易追踪` |
| 投资提案 | `iwencai-skillhub-cli install 投资提案` |
| 投委会备忘录 | `iwencai-skillhub-cli install 投委会备忘录` |
| 投资想法生成 | `iwencai-skillhub-cli install 投资想法生成` |
| 高分红股挑选 | `iwencai-skillhub-cli install 高分红股挑选` |
| 固定收益组合分析 | `iwencai-skillhub-cli install 固定收益组合分析` |
| 上市公司财报体检 | `iwencai-skillhub-cli install 上市公司财报体检` |
| 财务规划 | `iwencai-skillhub-cli install 财务规划` |
| 环境社会治理投资筛选 | `iwencai-skillhub-cli install 环境社会治理投资筛选` |
| 财报前瞻 | `iwencai-skillhub-cli install 财报前瞻` |
| 演示文稿刷新 | `iwencai-skillhub-cli install 演示文稿刷新` |
| 项目跟踪 | `iwencai-skillhub-cli install 项目跟踪` |
| 项目拓源 | `iwencai-skillhub-cli install 项目拓源` |
| 项目初筛 | `iwencai-skillhub-cli install 项目初筛` |
| 尽调会议准备 | `iwencai-skillhub-cli install 尽调会议准备` |
| 尽调清单 | `iwencai-skillhub-cli install 尽调清单` |
| 投委会数据包构建 | `iwencai-skillhub-cli install 投委会数据包构建` |
| 可比公司分析 | `iwencai-skillhub-cli install 可比公司分析` |
| 竞争格局分析 | `iwencai-skillhub-cli install 竞争格局分析` |
| 客户回顾会材料 | `iwencai-skillhub-cli install 客户回顾会材料` |
| 客户业绩报告 | `iwencai-skillhub-cli install 客户业绩报告` |
| 债券期货基差分析 | `iwencai-skillhub-cli install 债券期货基差分析` |
| 电子表格数据清洗 | `iwencai-skillhub-cli install 电子表格数据清洗` |
| 三表模型 | `iwencai-skillhub-cli install 三表模型` |
| 保密信息备忘录构建 | `iwencai-skillhub-cli install 保密信息备忘录构建` |
| 潜在买方清单 | `iwencai-skillhub-cli install 潜在买方清单` |
| 债券相对价值分析 | `iwencai-skillhub-cli install 债券相对价值分析` |
| 电子表格审计 | `iwencai-skillhub-cli install 电子表格审计` |
| 人工智能就绪度评估 | `iwencai-skillhub-cli install 人工智能就绪度评估` |
| 产业链解读 | `iwencai-skillhub-cli install 产业链解读` |

## 使用方法

### 一键安装全部技能（Linux / macOS）

```bash
chmod +x install_all.sh
./install_all.sh
```

### 一键安装全部技能（Windows PowerShell）

```powershell
.\install_all.ps1
```

### 选项说明

```bash
# 安装全部技能
./install_all.sh

# 仅安装官方出品的技能
./install_all.sh --official

# 仅安装社区技能
./install_all.sh --community

# 显示技能列表（不安装）
./install_all.sh --list

# 跳过已安装的技能（默认行为）
./install_all.sh --skip-existing
```

## 注意事项

- 需要登录 [问财 SkillHub](https://www.iwencai.com/skillhub) 获取安装权限
- 需要有效的 `IWENCAI_API_KEY` 才能正常使用已安装的技能
- 技能数据来源于问财 SkillHub 页面，如需获取最新列表请参考源站
- 适用于兼容 OpenClaw 等主流平台的 AI 助手环境

## 许可证

MIT License

## 数据来源

[同花顺问财 SkillHub](https://www.iwencai.com/skillhub)
