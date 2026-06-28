# =============================================================================
# 问财 SkillHub 全量技能一键安装脚本 (Windows PowerShell)
# 数据来源: https://www.iwencai.com/skillhub
# =============================================================================

# --- 统计变量 ---
$Script:Success = 0
$Script:Fail = 0
$Script:FailedList = @()

# --- 技能列表 ---

# 官方出品（26 个）
$OfficialSkills = @(
    "news-search"
    "announcement-search"
    "report-search"
    "hithink-zhishu-query"
    "hithink-sector-selector"
    "hithink-management-query"
    "hithink-macro-query"
    "hithink-usstock-selector"
    "hithink-market-query"
    "hithink-insresearch-query"
    "hithink-industry-query"
    "hithink-hkstock-selector"
    "hithink-futures-selector"
    "hithink-futures-query"
    "hithink-fund-selector"
    "hithink-fundmanager-selector"
    "hithink-fundcompany-selector"
    "hithink-fund-query"
    "hithink-finance-query"
    "hithink-event-query"
    "hithink-business-query"
    "hithink-etf-selector"
    "hithink-cb-selector"
    "hithink-astock-selector"
    "hithink-basicinfo-query"
    "模拟炒股"
)

# 技能社区（134 个）
$CommunitySkills = @(
    "波动率策略"
    "基础技术指标信号引擎"
    "策略生成与优化"
    "社交媒体情报分析"
    "聪明钱概念信号引擎"
    "季节性与日历效应策略"
    "配对交易策略"
    "期权盈亏分析"
    "多因子选股策略"
    "机器学习策略"
    "分钟级数据分析"
    "一目均衡表信号引擎"
    "沪深港通资金流分析"
    "谐波形态信号引擎"
    "基本面因子筛选"
    "地缘政治风险分析"
    "K线形态识别"
    "信用与固收分析"
    "相关性与协整分析"
    "ADR／H股／A股比价分析"
    "估值模型方法论"
    "美国 ETF 资金流分析"
    "稳定币流向分析"
    "行业轮动分析"
    "市场情绪分析"
    "金融监管知识库"
    "风险分析与压力测试"
    "Pine Script 转换与生成"
    "量化统计方法"
    "永续资金费率与基差分析"
    "业绩归因分析"
    "期权策略框架"
    "高级期权策略"
    "链上数据分析"
    "市场微观结构分析"
    "宏观周期分析"
    "爆仓热力图分析"
    "对冲策略设计"
    "全球宏观分析框架"
    "财务报表深度解读"
    "基金分析与筛选"
    "执行模型"
    "因子研究框架"
    "ETF 分析"
    "事件驱动策略"
    "艾略特波浪信号引擎"
    "SEC 文件分析"
    "盈利预期修正分析"
    "盈利预测与一致预期分析"
    "DeFi 收益分析"
    "加密衍生品策略"
    "公司事件驱动分析"
    "可转债分析"
    "大宗商品分析"
    "缠论形态识别"
    "行为金融分析"
    "资产配置与组合优化"
    "流程函"
    "融资摘要"
    "外汇套息交易分析"
    "投行材料质检"
    "《股票大作手》交易哲学"
    "首次覆盖报告"
    "杠杆收购模型"
    "晨会纪要"
    "路演材料填充"
    "期权波动率分析"
    "量化因子选股"
    "市场情绪偏离分析"
    "公司单页"
    "捕捉公司事件机会"
    "现金流折现估值模型"
    "外汇"
    "桥水基金决策术"
    "催化剂日历"
    "富爸爸财商课"
    "指数投资鼻祖视野"
    "交易心理通关秘籍"
    "全球资管旗舰策略"
    "方舟颠覆性投资前瞻"
    "价值创造计划"
    "单元经济模型"
    "投资逻辑跟踪"
    "低估值好股搜寻"
    "匿名项目预告"
    "科技炒作与基本面"
    "税损收割"
    "掉期曲线策略"
    "公司画像页"
    "投资者风险评估"
    "小盘成长股挖掘"
    "行业轮动监控"
    "行业概览"
    "风险收益优化配置"
    "回报敏感性分析"
    "演示文稿模板技能创建"
    "股票研究"
    "财报前瞻报告测试版"
    "组合再平衡"
    "投后监控"
    "投资组合诊断"
    "模型更新"
    "并购模型"
    "宏观利率监控"
    "监管内幕交易追踪"
    "投资提案"
    "投委会备忘录"
    "投资想法生成"
    "高分红股挑选"
    "固定收益组合分析"
    "上市公司财报体检"
    "财务规划"
    "环境社会治理投资筛选"
    "财报前瞻"
    "演示文稿刷新"
    "项目跟踪"
    "项目拓源"
    "项目初筛"
    "尽调会议准备"
    "尽调清单"
    "投委会数据包构建"
    "可比公司分析"
    "竞争格局分析"
    "客户回顾会材料"
    "客户业绩报告"
    "债券期货基差分析"
    "电子表格数据清洗"
    "三表模型"
    "保密信息备忘录构建"
    "潜在买方清单"
    "债券相对价值分析"
    "电子表格审计"
    "人工智能就绪度评估"
    "产业链解读"
)

$AllSkills = $OfficialSkills + $CommunitySkills

# --- 用法说明 ---
function Show-Usage {
    Write-Host ""
    Write-Host "问财 SkillHub 全量技能安装脚本 (PowerShell)" -ForegroundColor White
    Write-Host ""
    Write-Host "用法: .\install_all.ps1 [选项]"
    Write-Host ""
    Write-Host "选项:"
    Write-Host "  -Official        仅安装官方出品的技能"
    Write-Host "  -Community       仅安装社区技能"
    Write-Host "  -List            仅列出所有技能（不安装）"
    Write-Host "  -Force           重新安装所有技能（不跳过已存在的）"
    Write-Host "  -DryRun          仅模拟运行，不实际执行安装"
    Write-Host "  -Help            显示帮助信息"
    Write-Host ""
    Write-Host "示例:"
    Write-Host "  .\install_all.ps1                  # 安装全部技能"
    Write-Host "  .\install_all.ps1 -Official        # 仅安装官方技能"
    Write-Host "  .\install_all.ps1 -Community       # 仅安装社区技能"
    Write-Host "  .\install_all.ps1 -List             # 列出所有技能"
    Write-Host "  .\install_all.ps1 -DryRun           # 模拟安装"
    exit 0
}

# --- 检查 CLI 是否安装 ---
function Test-CLI {
    $cliCmd = Get-Command "iwencai-skillhub-cli" -ErrorAction SilentlyContinue
    if (-not $cliCmd) {
        Write-Host "[错误] 未检测到 iwencai-skillhub-cli，请先安装 CLI。" -ForegroundColor Red
        Write-Host ""
        Write-Host "运行以下命令安装 CLI："
        Write-Host "  curl -fsSL https://www.iwencai.com/skillhub/static/0.0.4/download_and_install.sh | bash -s" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "然后配置环境变量："
        Write-Host "  curl -fsSL https://www.iwencai.com/skillhub/static/0.0.4/setup_iwencai_env.sh | bash -s -- --IWENCAI_API_KEY=你的密钥 --IWENCAI_BASE_URL=https://openapi.iwencai.com" -ForegroundColor Cyan
        exit 1
    }
}

# --- 列出技能 ---
function Show-SkillList {
    Write-Host ""
    Write-Host "=== 官方出品 ($($OfficialSkills.Count) 个) ===" -ForegroundColor White
    foreach ($skill in $OfficialSkills) {
        Write-Host "  iwencai-skillhub-cli install $skill"
    }
    Write-Host ""
    Write-Host "=== 技能社区 ($($CommunitySkills.Count) 个) ===" -ForegroundColor White
    foreach ($skill in $CommunitySkills) {
        Write-Host "  iwencai-skillhub-cli install $skill"
    }
    Write-Host ""
    Write-Host "总计: $($AllSkills.Count) 个技能" -ForegroundColor Green
}

# --- 安装单个技能 ---
function Install-Skill {
    param(
        [string]$Skill,
        [int]$Index,
        [int]$TotalCount,
        [bool]$DryRun
    )

    $prefix = "[$($Index + 1)/$TotalCount]"

    if ($DryRun) {
        Write-Host "$prefix [DRY] iwencai-skillhub-cli install $Skill" -ForegroundColor Cyan
        return
    }

    try {
        $proc = Start-Process -FilePath "iwencai-skillhub-cli" -ArgumentList "install", $Skill -NoNewWindow -Wait -PassThru -ErrorAction Stop
        if ($proc.ExitCode -eq 0) {
            Write-Host "$prefix [OK] $Skill" -ForegroundColor Green
            $Script:Success++
        } else {
            Write-Host "$prefix [FAIL] $Skill (exit code: $($proc.ExitCode))" -ForegroundColor Red
            $Script:Fail++
            $Script:FailedList += $Skill
        }
    } catch {
        Write-Host "$prefix [FAIL] $Skill ($_)" -ForegroundColor Red
        $Script:Fail++
        $Script:FailedList += $Skill
    }
}

# --- 参数解析 ---
$Mode = "all"
$ListOnly = $false
$Force = $false
$DryRun = $false

foreach ($arg in $args) {
    switch ($arg) {
        "-Official"    { $Mode = "official" }
        "-Community"   { $Mode = "community" }
        "-List"        { $ListOnly = $true }
        "-Force"       { $Force = $true }
        "-DryRun"      { $DryRun = $true }
        "-Help"        { Show-Usage }
        default {
            Write-Host "未知选项: $arg" -ForegroundColor Red
            Show-Usage
        }
    }
}

# --- 主流程 ---
if ($ListOnly) {
    Show-SkillList
    exit 0
}

Test-CLI

switch ($Mode) {
    "official" {
        $Selected = $OfficialSkills
        Write-Host "模式: 仅安装官方出品 ($($Selected.Count) 个)" -ForegroundColor White
    }
    "community" {
        $Selected = $CommunitySkills
        Write-Host "模式: 仅安装社区技能 ($($Selected.Count) 个)" -ForegroundColor White
    }
    default {
        $Selected = $AllSkills
        Write-Host "模式: 安装全部技能 ($($Selected.Count) 个)" -ForegroundColor White
    }
}

Write-Host ""
Write-Host "开始安装..." -ForegroundColor White
Write-Host ""

$TotalCount = $Selected.Count
$stopwatch = [System.Diagnostics.Stopwatch]::StartNew()

for ($i = 0; $i -lt $TotalCount; $i++) {
    Install-Skill -Skill $Selected[$i] -Index $i -TotalCount $TotalCount -DryRun $DryRun
}

$stopwatch.Stop()
$elapsed = $stopwatch.Elapsed.TotalSeconds

# --- 结果汇总 ---
Write-Host ""
Write-Host "========================================" -ForegroundColor White
Write-Host "安装完成" -ForegroundColor White
Write-Host ""
Write-Host "  总计: $TotalCount 个技能"
Write-Host "  成功: $Success 个" -ForegroundColor Green
Write-Host "  失败: $Fail 个" -ForegroundColor $(if ($Fail -gt 0) { [ConsoleColor]::Red } else { [ConsoleColor]::Green })

if ($FailedList.Count -gt 0) {
    Write-Host ""
    Write-Host "失败列表:" -ForegroundColor Yellow
    foreach ($s in $FailedList) {
        Write-Host "  - $s" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "  耗时: $([math]::Round($elapsed, 1)) 秒"
Write-Host ""
