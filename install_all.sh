#!/usr/bin/env bash
# =============================================================================
# 问财 SkillHub 全量技能一键安装脚本
# 数据来源: https://www.iwencai.com/skillhub
# =============================================================================

set -euo pipefail

# --- 颜色定义 ---
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m' # No Color

# --- 统计变量 ---
TOTAL=0
SUCCESS=0
SKIP=0
FAIL=0
FAILED_LIST=()

# --- 技能列表 ---

# 官方出品（26 个）
OFFICIAL_SKILLS=(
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
COMMUNITY_SKILLS=(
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

ALL_SKILLS=("${OFFICIAL_SKILLS[@]}" "${COMMUNITY_SKILLS[@]}")

# --- 用法说明 ---
usage() {
  echo -e "${BOLD}问财 SkillHub 全量技能安装脚本${NC}"
  echo ""
  echo "用法: $0 [选项]"
  echo ""
  echo "选项:"
  echo "  --official        仅安装官方出品的技能"
  echo "  --community       仅安装社区技能"
  echo "  --list            仅列出所有技能（不安装）"
  echo "  --skip-existing   跳过已安装的技能（默认行为）"
  echo "  --force           重新安装所有技能（不跳过已存在的）"
  echo "  --dry-run         仅模拟运行，不实际执行安装"
  echo "  -h, --help        显示帮助信息"
  echo ""
  echo "示例:"
  echo "  $0                    # 安装全部技能"
  echo "  $0 --official          # 仅安装官方技能"
  echo "  $0 --community         # 仅安装社区技能"
  echo "  $0 --list              # 列出所有技能"
  echo "  $0 --dry-run           # 模拟安装"
  exit 0
}

# --- 检查 CLI 是否安装 ---
check_cli() {
  if ! command -v iwencai-skillhub-cli &> /dev/null; then
    echo -e "${RED}[错误] 未检测到 iwencai-skillhub-cli，请先安装 CLI。${NC}"
    echo ""
    echo "运行以下命令安装 CLI："
    echo -e "  ${CYAN}curl -fsSL https://www.iwencai.com/skillhub/static/0.0.4/download_and_install.sh | bash -s${NC}"
    echo ""
    echo "然后配置环境变量："
    echo -e "  ${CYAN}curl -fsSL https://www.iwencai.com/skillhub/static/0.0.4/setup_iwencai_env.sh | bash -s -- --IWENCAI_API_KEY=你的密钥 --IWENCAI_BASE_URL=https://openapi.iwencai.com${NC}"
    exit 1
  fi
}

# --- 列出技能 ---
list_skills() {
  echo -e "${BOLD}=== 官方出品（${#OFFICIAL_SKILLS[@]} 个）===${NC}"
  for skill in "${OFFICIAL_SKILLS[@]}"; do
    echo "  iwencai-skillhub-cli install ${skill}"
  done
  echo ""
  echo -e "${BOLD}=== 技能社区（${#COMMUNITY_SKILLS[@]} 个）===${NC}"
  for skill in "${COMMUNITY_SKILLS[@]}"; do
    echo "  iwencai-skillhub-cli install ${skill}"
  done
  echo ""
  echo -e "${GREEN}总计: $((${#OFFICIAL_SKILLS[@]} + ${#COMMUNITY_SKILLS[@]})) 个技能${NC}"
}

# --- 安装单个技能 ---
install_skill() {
  local skill="$1"
  local index="$2"
  local total_count="$3"
  local force="$4"
  local dry_run="$5"

  local prefix=$(printf "[%d/%d]" "$((index + 1))" "$total_count")

  if [[ "$dry_run" == "true" ]]; then
    echo -e "${CYAN}${prefix} [DRY] iwencai-skillhub-cli install ${skill}${NC}"
    return 0
  fi

  # 执行安装
  if iwencai-skillhub-cli install "$skill" &>/dev/null; then
    echo -e "${GREEN}${prefix} ✓ ${skill}${NC}"
    ((SUCCESS++))
  else
    local exit_code=$?
    echo -e "${RED}${prefix} ✗ ${skill} (exit code: ${exit_code})${NC}"
    ((FAIL++))
    FAILED_LIST+=("$skill")
  fi
}

# --- 参数解析 ---
MODE="all"
LIST_ONLY=false
SKIP_EXISTING=true
FORCE=false
DRY_RUN=false

for arg in "$@"; do
  case "$arg" in
    --official)      MODE="official" ;;
    --community)      MODE="community" ;;
    --list)           LIST_ONLY=true ;;
    --skip-existing)  SKIP_EXISTING=true ;;
    --force)          FORCE=true; SKIP_EXISTING=false ;;
    --dry-run)        DRY_RUN=true ;;
    -h|--help)        usage ;;
    *)
      echo -e "${RED}未知选项: ${arg}${NC}"
      usage
      ;;
  esac
done

# --- 主流程 ---
if [[ "$LIST_ONLY" == "true" ]]; then
  list_skills
  exit 0
fi

check_cli

# 根据模式选择技能列表
case "$MODE" in
  official)
    SELECTED=("${OFFICIAL_SKILLS[@]}")
    echo -e "${BOLD}模式: 仅安装官方出品（${#SELECTED[@]} 个）${NC}"
    ;;
  community)
    SELECTED=("${COMMUNITY_SKILLS[@]}")
    echo -e "${BOLD}模式: 仅安装社区技能（${#SELECTED[@]} 个）${NC}"
    ;;
  *)
    SELECTED=("${ALL_SKILLS[@]}")
    echo -e "${BOLD}模式: 安装全部技能（${#SELECTED[@]} 个）${NC}"
    ;;
esac

echo -e "${BOLD}开始安装...${NC}"
echo ""

TOTAL=${#SELECTED[@]}
start_time=$(date +%s)

for i in "${!SELECTED[@]}"; do
  install_skill "${SELECTED[$i]}" "$i" "$TOTAL" "$FORCE" "$DRY_RUN"
done

end_time=$(date +%s)
elapsed=$((end_time - start_time))

# --- 结果汇总 ---
echo ""
echo -e "${BOLD}══════════════════════════════════════${NC}"
echo -e "${BOLD}安装完成${NC}"
echo ""
echo -e "  总计: ${BOLD}${TOTAL}${NC} 个技能"
echo -e "  成功: ${GREEN}${SUCCESS}${NC} 个"
echo -e "  失败: ${RED}${FAIL}${NC} 个"
if [[ ${#FAILED_LIST[@]} -gt 0 ]]; then
  echo ""
  echo -e "${YELLOW}失败列表:${NC}"
  for s in "${FAILED_LIST[@]}"; do
    echo -e "  ${RED}- ${s}${NC}"
  done
fi
echo ""
echo -e "  耗时: ${BOLD}${elapsed}${NC} 秒"
echo ""
