## 2026-08-12 — Hermes Agent + OpenClaw（AI Agent 项目对照）

> **评估来源：** 窄廊手工注入（GitHub API 主动扫描），非信号甄别管线产出
> **评估时间：** 2026-08-12
> **评估者：** 窄廊（dry run 模拟 cron job `61f35420f663`）

---

### 来源 1：OpenClaw

| 项 | 内容 |
|---|------|
| 来源名称 | OpenClaw |
| 类型 | GitHub 开源项目（AI Agent / 个人助理） |
| 来源 URL | https://github.com/openclaw/openclaw |
| Stars / Forks | 385,996 / 81,122 |
| License | **NOASSERTION**（API）/ MIT（LICENSE 文件内容） |
| 推荐人 | 窄廊 |

**NIE 四轴评估：**

| 轴 | 评分 | 判断 |
|----|------|------|
| Coase（产权） | ⭐⭐⭐ 3/3 | License API = NOASSERTION，产权边界在技术声明层面缺失；LICENSE 文件为 MIT 但 API 不认 = 产权声明未完全落地 |
| Williamson（混合治理） | ⭐⭐ 2/3 | Top 3 贡献者占 89%（steipete=39,765 commits），bus factor≈1，治理极度集中 |
| North（制度变迁） | ⭐⭐ 2/3 | 7 个月从 0 到 386K stars，增长速度远超制度建设速度，"代码先行，产权后补" |
| Ostrom（公共池塘） | ⭐⭐⭐ 3/3 | 386K stars = 数字公地；产权不明 = 边界清晰原则缺失；81K forks 无合法再分发权 |
| A&R（包容性 vs 汲取性） | ⭐⭐⭐ 3/3 | 事实开放 vs 法律闭源的悖论，大分流 2.0 新制度样本 |

**综合评级：P1**（≥3 轴典型性，数据源可自动化获取，与现有监测池互补）

**数据源状态：**
- ✅ GitHub API（项目元数据、commits、contributors、releases）
- ✅ README / LICENSE / CONTRIBUTING / SECURITY 均可直接 curl
- ⚠️ Scorecard API 404（尚未缓存）
- ⚠️ "OpenClaw Foundation" 法律实体状态待验证

**建议触发条件（升级为 P0）：**
1. API license 从 NOASSERTION → MIT（产权正式化完成）→ 此时写入 registry.yaml + 同步脚本
2. "OpenClaw Foundation" 法律实体注册确认 → 触发制度变迁分析
3. Top 3 贡献者占比降至 <50% → 治理分散化信号

**独特价值：**
Pulse v2 现有 10 个项目均为产权清晰（MIT/BSD/Apache/GPL），OpenClaw 是唯一"产权真空"样本。与 Hermes Agent 构成 MIT vs NOASSERTION 的极端对照。

---

### 来源 2：Hermes Agent

| 项 | 内容 |
|---|------|
| 来源名称 | Hermes Agent |
| 类型 | GitHub 开源项目（AI Agent / 自我改进 agent） |
| 来源 URL | https://github.com/nousresearch/hermes-agent |
| Stars / Forks | 229,123 / 45,164 |
| License | **MIT** |
| 推荐人 | 窄廊 |

**NIE 四轴评估：**

| 轴 | 评分 | 判断 |
|----|------|------|
| Coase（产权） | ⭐⭐⭐ 3/3 | MIT 产权清晰，与 OpenClaw NOASSERTION 构成极端对照 |
| Williamson（混合治理） | ⭐⭐ 2/3 | 499 贡献者 / 18,512 commits 显示社区广度；但 Top 5 贡献者占 83%，bus factor=1 |
| North（制度变迁） | ⭐⭐ 2/3 | ~10 天一个 release，快速迭代；15 个版本/年；社区从 Nous Research 学术团队向 229K stars 扩展 |
| Ostrom（公共池塘） | ⭐⭐ 2/3 | 229K stars 数字公地；但外部 PR 合并率仅 13% = 边界清晰原则部分失效 |

**综合评级：P1**（≥3 轴典型性，元层监控必要性高，数据源可自动化获取）

**数据源状态：**
- ✅ GitHub API（项目元数据、commits、contributors、releases、issues）
- ✅ README / CONTRIBUTING / SECURITY 可直接 curl
- ✅ 12 周 commit 数据、499 贡献者、PR 合并率均可获取
- ⚠️ Scorecard API 404（尚未缓存）
- ⚠️ GOVERNANCE.md 缺失（治理正式化未完成）

**建议触发条件（升级为 P0）：**
1. GOVERNANCE.md 建立 → 治理正式化，写入 registry.yaml
2. bus factor 从 1 → >2（核心贡献者分散化）→ 社区健康信号
3. 基金会成立或类似法律实体注册 → 制度变迁重大事件
4. 适兕作为 contributor 首次 PR 合并 → 元层监控的"内部人"通道开启

**独特价值：**
- Pulse 管线的元层监控对象（自身运行平台）
- 适兕作为 contributor 进入的实际路径（skill 贡献 → bug fix → feature PR）
- 与 OpenClaw 的 MIT vs NOASSERTION 对照

---

### 两个来源的关系

| 维度 | Hermes Agent | OpenClaw |
|------|-------------|----------|
| License (API) | **MIT** | **NOASSERTION** |
| Stars | 229K | 386K |
| bus factor | 1 | ~1 |
| 治理文档 | CONTRIBUTING ✅ / GOVERNANCE ❌ | CONTRIBUTING ✅ |
| Scorecard | 404 未缓存 | 404 未缓存 |

**核心对照：** 同样量级、同样集中度的两个 AI Agent 项目，产权结构截然不同——MIT（包容性）vs NOASSERTION（产权真空）。这是大分流 2.0 在 AI Agent 生态层面的微观体现。

**Scorecard 共同缺失：** 两个项目均未被 OpenSSF Scorecard 缓存，说明安全认证体系尚未覆盖新兴 AI Agent 生态——这本身就是一个制度信号。

---

## 2026-08-18 — 新来源评估（信号甄别管线产出，2026-08-13 ~ 2026-08-16 队列）

> **评估来源：** 信号甄别与深度审查（`fd423d85a206`）每日追加的磁盘消息队列
> **评估时间：** 2026-08-18
> **评估者：** 窄廊（cron job `新来源评估与注册`）

---

### 来源 1：Linux Foundation Open Secure AI Alliance (OSAA)

| 项 | 内容 |
|---|------|
| 来源名称 | Open Secure AI Alliance (OSAA) |
| 类型 | 联盟/基金会（LF 子基金会） |
| 来源 URL | https://www.linuxfoundation.org/blog |
| 推荐理由 | 2026-06 成立，37 家成员（NVIDIA/Microsoft/GitHub/Google/Amazon/Anthropic 等），发布 SAFE 工作组 RFC——AI 安全事件自愿披露框架 |
| 推荐日期 | 2026-08-13 |

**NIE 四轴评估：**

| 轴 | 评分 | 判断 |
|----|------|------|
| Coase（企业边界） | ⭐⭐⭐ 3/3 | 37 家企业共建新联盟 = 企业边界的制度性扩展，SAFE 工作组将 AI 安全事件从企业内控转为联盟互认 |
| Williamson（混合治理） | ⭐⭐⭐ 3/3 | 37 成员涵盖云/芯片/监管/安全——混合治理结构，非市场非科层 |
| North（制度变迁） | ⭐⭐⭐ 3/3 | LF 2026 下半年密集推出 OSAA + Tokenomics = LF 自身从"开源基础设施托管"向"AI 治理基础设施"的战略漂移 |
| Ostrom（公共池塘） | ⭐⭐⭐ 3/3 | AI 安全信息披露 = 数字公地治理问题；自愿披露框架 = 自组织制度尝试 |
| A&R（包容性 vs 汲取性） | ⭐⭐ 2/3 | 37 家企业成员 vs 无社区/个人代表——包容性边界取决于标准化是否开放 |

**综合评级：P1**（≥3 轴典型性，但非独立数据源——OSAA 无独立网站，门户页面 JS 渲染 404，需通过 LF 博客 RSS 追踪）

**数据源状态：**
- ❌ `https://www.linuxfoundation.org/press/open-secure-ai-alliance/` → HTTP 404（HubSpot JS 渲染页面）
- ❌ `osaa.io` / `opensourcealliance.org` → 均不存在/不可访问
- ✅ LF 博客 RSS 可获取（`https://www.linuxfoundation.org/blog/rss.xml`）→ 覆盖 LF 旗下所有子基金会动态
- ✅ LF GitHub 组织：62 个公开仓库，可追踪事件

**建议触发条件（升级为 P0）：**
1. OSAA 独立网站上线（静态可抓取）
2. OSAA 首个 GitHub 组织仓库创建
3. SAFE 工作组 RFC 进入标准化流程

**独特价值：**
LF 2026 下半年双基金会（OSAA + Tokenomics）的密集推出，本身就是 North 意义上的制度变迁信号——LF 正在从"项目托管"向"治理基础设施输出"演化。但当前不宜建独立监控管线，信号强度通过 LF 博客 RSS 即可覆盖。

---

### 来源 2：Linux Foundation Tokenomics Foundation

| 项 | 内容 |
|---|------|
| 来源名称 | Tokenomics Foundation |
| 类型 | 基金会/标准组织（LF 子基金会） |
| 来源 URL | https://www.linuxfoundation.org/projects/tokenomics-foundation |
| 推荐理由 | 2026-08-04 成立，29→30 家创始成员（含 JPMorgan/IBM/Accenture/PointFive/Yarken），AI token 计量标准化，金融机构主导的开源治理标准新样本 |
| 推荐日期 | 2026-08-13 |

**NIE 四轴评估：**

| 轴 | 评分 | 判断 |
|----|------|------|
| Coase（企业边界） | ⭐⭐⭐ 3/3 | AI token 计量标准化 = 交易成本边界重新划定——谁定义计量单位，谁定义交易成本 |
| Williamson（混合治理） | ⭐⭐⭐ 3/3 | 金融机构（JPMorgan/Accenture）主导开源标准=市场治理与科层治理的新混合形态 |
| North（制度变迁） | ⭐⭐⭐ 3/3 | 开源基金会设立"token 计量标准" = 制度变迁的典型案例——开源从代码协作进入经济计量域 |
| Ostrom（公共池塘） | ⭐⭐ 2/3 | 标准化作为公共品，但金融机构主导可能引入排他性 |
| A&R（包容性 vs 汲取性） | ⭐⭐ 2/3 | 标准化是否付费/免费 = 包容性 vs 汲取性的分水岭 |

**综合评级：P1**（≥3 轴典型性，但同 OSAA——非独立数据源，需通过 LF 博客 RSS 追踪）

**数据源状态：**
- ❌ 门户页面 JS 渲染 404
- ✅ LF 博客 RSS 可覆盖（`https://www.linuxfoundation.org/blog/rss.xml`）
- ✅ LF GitHub 组织事件可追踪

**建议触发条件（升级为 P0）：**
1. Tokenomics Foundation 独立网站/规范文档上线
2. 首个标准化草案发布（GitHub repo 或 RFC）
3. 标准化认证/收费模式明确（A&R 漂移判断）

**独特价值：**
AI token 计量标准化的本质是"谁定义 AI 的使用成本"——这是开源从"免费协作"向"计价协作"的制度跃迁。与 OSAA 构成 LF 2026 双基金会信号。

---

### 来源 3：TAIONE Open Source Foundation（台湾开源基金会）

| 项 | 内容 |
|---|------|
| 来源名称 | TAIONE Open Source Foundation |
| 类型 | 基金会（区域性开源基金会） |
| 来源 URL | https://taione.org/（*注：队列文件中的 `taiwane.org` 为 DNS 不存在的域名，经搜索确认为 `taione.org`） |
| 推荐理由 | 2026-07-30 成立，$9.3M 启动资金，台湾 50 指数硬件集团资助，以 vLLM 生态建设为核心，嵌入式 LLM 合作 |
| 推荐日期 | 2026-08-15 |

**NIE 四轴评估：**

| 轴 | 评分 | 判断 |
|----|------|------|
| Coase（企业边界） | ⭐⭐ 2/3 | 台湾硬件集团跨企业共建开源基金会 = 企业边界向区域公地延伸 |
| Williamson（混合治理） | ⭐⭐ 2/3 | 企业资助 + 社区运营的混合形态，但治理细节尚不透明 |
| North（制度变迁） | ⭐⭐⭐ 3/3 | 台湾首个以 vLLM 为核心的开源推理基金会 = 区域性开源治理的制度创新 |
| Ostrom（公共池塘） | ⭐⭐ 2/3 | 开源推理基础设施作为区域性公共品 |
| A&R（包容性 vs 汲取性） | ⭐⭐⭐ 3/3 | 区域性开源治理新信号——硬件巨头从"制造芯片"转向"建设开源基础设施" |

**综合评级：P1**（2-3 轴典型性，数据源可获取，区域性制度信号独特）

**数据源状态：**
- ✅ `https://taione.org/` → HTTP 200（SPA，JS 渲染首页）
- ⚠️ 首页为 Vue/React SPA，curl 仅获取模板骨架
- ⚠️ RSS 未发现
- ✅ 新闻覆盖（TechTimes、Manila Times 等均有报道）

**建议触发条件（升级为 P0）：**
1. TAIONE 发布静态内容（博客/新闻/活动页面）
2. GitHub 组织创建并公开仓库
3. vLLM 台湾社区活动常态化（每月 1 次以上）

**独特价值：**
TAIONE 是"大分流 2.0"在东亚的微观体现——硬件制造巨头（非软件公司）主导建设开源基金会，路径与西方（软件公司/基金会主导）截然不同。这是大分流 2.0 的"本土化选择"信号的实证案例。

---

### 来源 4：news.apache.org（ASF 官方新闻）

| 项 | 内容 |
|---|------|
| 来源名称 | news.apache.org — The ASF Blog |
| 类型 | 基金会新闻（WordPress） |
| 来源 URL | https://news.apache.org |
| 推荐理由 | 比 GlobeNewswire 转载更准确，适合监控 TLP 晋升与 ASF 治理动态 |
| 推荐日期 | 2026-08-16 |

**NIE 四轴评估：**

| 轴 | 评分 | 判断 |
|----|------|------|
| Coase（企业边界） | ⭐ 1/3 | 新闻源，不直接涉及企业边界 |
| Williamson（混合治理） | ⭐⭐ 2/3 | 官方新闻发布治理动态（TLP 晋升、Board 决议） |
| North（制度变迁） | ⭐⭐⭐ 3/3 | TLP 晋升、Project 毕业 = 制度变迁的直接记录 |
| Ostrom（公共池塘） | ⭐ 1/3 | 新闻本身不构成公共池塘资源 |
| A&R（包容性 vs 汲取性） | ⭐⭐ 2/3 | 新闻发布本身透明 = 包容性制度信号 |

**综合评级：P1**（2 轴典型 + 与现有 ASF 邮件列表监控互补，数据源可自动化获取）

**数据源状态：**
- ✅ `https://news.apache.org/` → HTTP 200（WordPress 站点）
- ✅ `https://news.apache.org/wp-json/wp/v2/posts` → WP REST API 200
- ⚠️ `https://news.apache.org/feed/` → HTTP 429（rate limit）
- ✅ WP REST API 可作为替代数据源

**建议触发条件（升级为 P0）：**
1. 与现有 ASF 邮件列表监控整合为统一 ASF 监控模块
2. 定制 WP REST API 增量同步脚本稳定运行 2 周

**独特价值：**
填补 ASF 监控的"官方叙事"空白——现有 ASF 监控覆盖邮件列表（治理过程）和 GitHub（代码），缺官方新闻（治理结果公告）。TLP 晋升、Board 变更等制度变迁事件通过官方新闻确认比邮件列表推测更可靠。

---

### 来源 5-8：P2 来源（记录备案）

> 以下来源在 NIE 四轴上典型性 ≤ 2 轴，或/且数据源不适合自动化监控，仅记录备案。

#### 来源 5：The Jamestown Foundation

| 项 | 内容 |
|---|------|
| 来源名称 | The Jamestown Foundation |
| 类型 | 智库/研究 |
| 来源 URL | https://jamestown.org |
| 推荐理由 | 专注中美 AI 地缘政治与开源政策分析 |
| 评级 | **P2** |
| NIE 典型性 | 1-2 轴（North 2 / A&R 2）——地缘政治分析间接反映制度环境变迁，但非直接开源治理信号 |
| 数据源状态 | 未测试（已有监测池已有足够 AI 政策源） |
| 建议触发条件 | 当 Jamestown 产出专门针对开源制度的分析文章时，可升级为 P1 |

#### 来源 6：Centre for International Governance Innovation (CIGI)

| 项 | 内容 |
|---|------|
| 来源名称 | Centre for International Governance Innovation (CIGI) |
| 类型 | 智库 |
| 来源 URL | https://cigionline.org |
| 推荐理由 | 专注 AI 治理与国际制度设计 |
| 评级 | **P2** |
| NIE 典型性 | 1-2 轴（North 2 / A&R 2）——AI 治理制度设计间接相关，但非开源治理专门 |
| 数据源状态 | 未测试 |
| 建议触发条件 | 当 CIGI 产出专门针对开源或公地治理的出版物时 |

#### 来源 7：Lawfare

| 项 | 内容 |
|---|------|
| 来源名称 | Lawfare |
| 类型 | 智库/媒体 |
| 来源 URL | https://lawfaremedia.org |
| 推荐理由 | "Knives Are Out for Open-Weight AI Models" 一文直接讨论开源定义权 |
| 评级 | **P2** |
| NIE 典型性 | 1-2 轴（A&R 3）——开源定义权讨论为 A&R 包容性/汲取性提供制度分析素材，但来源本身非持续开源治理源 |
| 数据源状态 | 未测试 |
| 建议触发条件 | 当 Lawfare 开设开源治理专栏或持续产出相关文章时 |

#### 来源 8：ICML Technical AI Governance Research Workshop

| 项 | 内容 |
|---|------|
| 来源名称 | ICML Technical AI Governance Research Workshop |
| 类型 | 学术会议 |
| 来源 URL | ICML 2026 (AI Governance Workshop track) |
| 推荐理由 | AI 治理研究的前沿会议，多篇论文引用（如 Sidhu 2026 AI Incident Governance） |
| 评级 | **P2** |
| NIE 典型性 | 1-2 轴（North 2 / Ostrom 2）——学术会议产出制度研究，但非持续数据源，年度会议节奏 |
| 数据源状态 | 年度会议，非数据管线 |
| 建议触发条件 | 下一届 ICML 2027 CFP 发布时，手动评估是否纳入论文监控管线 |

---

### 排除来源

| 来源 | 原因 |
|------|------|
| OpenSSF (openssf.org) | ✅ 已在监测池中（`openssf/registry.yaml`，含 RSS + Scorecard API + Charter + GitHub 事件） |
| OpenChain (openchainproject.org) | ⏸️ 上游标注"待人工确认"，未正式加入队列，跳过 |
| 2026-08-17 队列 | ⏭️ "无新来源发现" |
| 2026-08-18 队列 | ⏭️ "无新来源发现" |

---

### 值得追踪的制度信号（非数据源，关联至 LF 博客 RSS）

OSAA 和 Tokenomics Foundation 虽未独立建管线，但以下信号值得通过 LF 博客 RSS 持续追踪：

1. **LF 2026 下半年双基金会密集推出**——LF 从"项目托管"向"治理基础设施输出"的战略漂移（North 制度变迁）
2. **AI token 计量标准化**——开源从"免费协作"向"计价协作"跃迁（Coase 交易成本边界）
3. **SAFE 工作组 RFC 落地**——AI 安全事件披露从自愿→强制→制度化的路径（Ostrom 公共池治理）
4. **TAIONE 的东亚路径**——硬件制造巨头主导的基金会 vs 西方软件公司主导（大分流 2.0 实证）

---

## 2026-08-25 — 新来源评估（信号甄别管线产出，2026-08-19 ~ 2026-08-25 队列）

> **评估来源：** 信号甄别与深度审查（`fd423d85a206`）每日追加的磁盘消息队列
> **评估时间：** 2026-08-25
> **评估者：** 窄廊（cron job `新来源评估与注册`）
> **本次 P0 落地：** `mojo/` + `omarchy/` 两模块（见仓库 registry）

---

### P1（观察期）

## 2026-08-21 — Infosecurity Magazine
- 评级：P1
- 来源类型：安全行业新闻（RSS：https://www.infosecurity-magazine.com/rss/news/ 验证 200）
- NIE 典型性分析：North 2（Linux Foundation Akrites 项目 2026-09 上线独家报道 = 制度变迁实况记录）/ Ostrom 2（关键开源软件漏洞协调 = 公地安全外部性内部化的集体行动）/ Williamson 2（19 家企业联合协调机制 = 混合治理新闻）。2-3 轴典型。
- 数据源状态：✅ RSS 可用（rss/news/），每日增量可自动化
- 建议触发条件：Akrites 2026-09 上线后，若 Infosecurity 形成系统性覆盖（≥2 篇/月），升级 P0 建独立管线；否则由 OpenSSF 模块 + 手动信号追踪覆盖

## 2026-08-25 — transparencycoalition.ai（Transparency Coalition）
- 评级：P1
- 来源类型：行业联盟/倡导组织（Squarespace 站点，含 /news/ 栏目）
- NIE 典型性分析：A&R 2-3（1300+ 科技员工联署 AI 安全监管公开信 = 治理需求侧"员工-管理层-监管"三角压力的一手信号）/ North 2（AI 立法动态持续记录，2026-08-21 立法更新可达）。~2 轴典型，开源关联间接（AI 安全监管影响开源模型分发边界）。
- 数据源状态：✅ 静态页可抓取（含 dated news 文章，如 California AI bills scorecard）；无 RSS
- 建议触发条件：若产出直接涉及开源/开放权重模型监管的政策分析，或 news 更新频率 ≥4 篇/月，升级 P0

---

### P2（记录备案）

## 2026-08-19 — SSRN (Social Science Research Network)
- 评级：P2
- 来源类型：学术预印本平台（社会科学）
- NIE 典型性分析：North 2 / Ostrom 2——法律+经济+政治交叉的开源治理文献前沿（Choi/Viseur/Atkinson 均引），但为文献仓库非制度事件源；arXiv 已有覆盖策略
- 数据源状态：❌ HTTPS 403（Cloudflare bot 防护），无公开 API
- 建议触发条件：SSRN 开放 API/导出接口，或出现需要系统性追踪的治理文献序列时，转由论文监控管线手动收录

## 2026-08-20 — Just Security
- 评级：P2
- 来源类型：智库博客（美国安全与 AI 政策）
- NIE 典型性分析：A&R 2 / North 2——Remler 2026-08-17 文章完成 CEPA/MacCarthy/Remler 三方政策框架串联，但为政策分析类，同 Jamestown/CIGI/Lawfare 先例
- 数据源状态：✅ 可访问（200），但文章节奏低、非开源治理专门
- 建议触发条件：开设开源治理专栏或产出针对开源制度本身的系列分析

## 2026-08-20 — Nikkei Asia
- 评级：P2
- 来源类型：财经媒体（亚洲视角）
- NIE 典型性分析：A&R 2 / North 1——中美开源 AI 博弈的"非西方视角"报道有独特价值，但多数内容付费墙，非结构化数据
- 数据源状态：⚠️ 首页 200，正文大量订阅墙
- 建议触发条件：如出现可免费获取的开源治理专题系列，按事件手动收录

## 2026-08-20 — Cloud Wars (cloudwars.com)
- 评级：P2
- 来源类型：行业博客/分析师评论
- NIE 典型性分析：Coase 2 / A&R 2——"AI 巨头如何保护开源"的商业视角分析，但更新稀疏、分析师观点为主
- 数据源状态：✅ 可访问（200），无稳定 RSS
- 建议触发条件：形成系统性"企业开源战略"专栏时升级为 P1

## 2026-08-24 — dealroom.co
- 评级：P2
- 来源类型：创投资讯/融资数据库
- NIE 典型性分析：Coase 2——"防御性贡献"、"关系专用性投资"投融资信号（如 Anthropic $35M 开源安全基金首日捕获），但为交易数据平台非制度事件源
- 数据源状态：⚠️ 首页 200，核心数据需注册/付费，JS 渲染重
- 建议触发条件：Anthropic 类防御性资助事件需要系统追踪时，手动查询并归档快照

## 2026-08-25 — freefable.org
- 评级：P2
- 来源类型：开放信（一次性文档）
- NIE 典型性分析：A&R 3——出口管制取消诉求 = AI 模型跨境流动的制度边界信号，直接对话美国政府对 Anthropic Fable 的管制；但为一封公开信，非持续数据源
- 数据源状态：✅ 静态页 200；签名人名单可一次性快照存档
- 建议触发条件：建议 2026-08 内手动快照签名人名单入 wiki 信号存档；后续若发展成常设组织再评估

---

### 排除来源（2026-08-19 ~ 2026-08-25）

| 来源 | 原因 |
|------|------|
| news.apache.org（08-20 建议） | 🔁 已在 2026-08-18 评估为 P1（本文件上文），不重复落地 |
| ICML Technical AI Governance Workshop（08-21 建议） | 🔁 已在 2026-08-18 评估为 P2（本文件上文），不重复落地 |
| 2026-08-22 队列 | ⏭️ "无新来源发现" |
| 2026-08-23 队列 | ⏭️ "无新来源发现"（DeepXiv 为 API 工具非制度来源等均去重跳过） |

### 值得追踪的制度信号（本次队列附带，非独立数据源）

1. **Mojo 半开源概念**（modular 模块承载）——"发布权开放、合并权保留"为产权释放与治理开放的分层实验，wiki 建议开发 standalone concept note（已提示适兕评估）
2. **Omacom Foundation $8M→$10M 资金轨迹**（omarchy 模块承载）——基金会化集体行动 + 公共品赞助决策（Hyprland/Quickshell）序列
3. **Akrites 2026-09 上线**——"基金会化集体行动（多边协调）vs Anthropic $35M 单边资助"治理路线对比进入实弹阶段，调度权稀缺化 = Ostrom 公地治理操作化前沿
4. **Anthropic 防御性资助的项目选择逻辑**——选"依赖度最高"还是"风险最大"项目，选择本身即治理信号
5. **vLLM v0.27 对 Kimi K3 全栈支持**——单一企业依赖（single-vendor）风险，K3 kernel 维护者来源待跟踪

---

## 2026-09-01 — 新来源评估（信号甄别管线产出，2026-08-26 ~ 2026-08-31 队列）

> **评估来源：** 信号甄别与深度审查（`fd423d85a206`）每日追加的磁盘消息队列
> **评估时间：** 2026-09-01
> **评估者：** 窄廊（cron job `新来源评估与注册`）
> **本次 P0 落地：** 无（无 ≥3 轴典型 + 数据源稳定的候选）
> **主题主线：** 开源-AI 边界之争（AI 贡献政策分裂）——Codeberg/Sourcehut 平台级入 P1 观察期；个人级调研源入 P2

---

### P1（观察期）

## 2026-08-31 — Codeberg Blog
- 评级：P1
- 来源类型：平台博客（非营利公地平台）
- NIE 典型性分析：Ostrom 3（公地平台治理规则制定权——"AI 贡献禁令"是公共池塘准入规则的直接变更）/ North 2-3（平台 AI 政策立场变迁实况记录，与 Debian vote 002、120 项目调研构成"贡献定义权"制度实验观测面）/ Williamson 2（平台-贡献者混合治理规则）/ A&R 2（"AI 生成内容算不算贡献"= 包容性边界重新界定）。2-4 轴典型，开源-AI 边界主题在当前监测池为空白。
- 数据源状态：✅ `https://blog.codeberg.org/` 200；Atom feed `https://blog.codeberg.org/feeds/all.atom.xml` 200（首页 link 提取，非标准 /feed.xml 路径）。已登记 monitored-sources.md #16（✅ 待确认）——本轮评估确认入观察期。
- 建议触发条件：与 Sourcehut 合并建立「开源-AI 边界」主题模块（单一 pipeline 抓双 feed）；AI 政策事件密度 ≥2 篇/月且持续 2 个月，升级 P0 建独立管线；Debian vote 002 结果公布时手动归档事件快照。

## 2026-08-31 — Sourcehut Blog
- 评级：P1
- 来源类型：平台博客（邮件列表驱动开发模式的公地平台）
- NIE 典型性分析：Ostrom 3（ToS 与 AI 政策 = 公地平台准入规则）/ North 2-3（平台治理规则变迁记录）/ Williamson 2（混合治理实证）/ A&R 2（AI 拒绝派立场 = 贡献定义权制度实验）。与 Codeberg 同构，构成"AI 拒绝派"平台光谱的两端样本。
- 数据源状态：✅ `https://sourcehut.org/blog/` 200；RSS `https://sourcehut.org/blog/index.xml` 200。已登记 monitored-sources.md #17（✅ 待确认）——本轮评估确认入观察期。
- 建议触发条件：与 Codeberg 合并主题模块观察；更新频率稳定（≥1 篇/月）持续 2 个月可评估升级 P0。

---

### P2（记录备案）

## 2026-08-26/27/28 — morgin.ai（三次推荐去重合并为一条）
- 评级：P2
- 来源类型：独立安全研究博客（个人）
- NIE 典型性分析：A&R 3（"开源=透明=可审计"在 AI 时代的信任危机——LoRA 时间释放后门实证 87.5% 触发率 = 汲取性行为的隐蔽形态）/ Ostrom 2（开源模型公地信任治理真空，OpenSSF/SLSA 未覆盖"行为可验证性"攻击面）。≤2 轴典型。
- 数据源状态：✅ `https://morgin.ai/` 200；单一作者、无 RSS 证据、更新频率未知，HN 62 pts 为单次事件。
- 建议触发条件：形成系列研究（≥3 篇/季度）并稳定更新时升级 P1；时间释放后门主题建议一次性快照入库 wiki 信号存档。

## 2026-08-27 — SecurityWeek
- 评级：P2
- 来源类型：科技安全新闻（商业媒体）
- NIE 典型性分析：North 2（LF TRACE 标准首发报道方 = 制度变迁实况记录）/ Williamson 2（AI 基础设施安全治理交叉报道）。与 Infosecurity Magazine（已 P1 观察）同类重叠，OpenSSF 模块已覆盖安全标准化主题。
- 数据源状态：✅ `https://www.securityweek.com/` 200。
- 建议触发条件：TRACE 类 AI 治理标准报道形成 ≥2 篇/月系列，或出现现有池未覆盖的制度事件独家报道。

## 2026-08-27 — The Register · Legal
- 评级：P2
- 来源类型：综合科技新闻（法律栏目）
- NIE 典型性分析：Williamson 3（Nitter 关停 = L1 嵌入性极端案例——开源项目的存续不是代码问题而是平台政治问题）/ North 2（平台法律权力 vs 开源镜像服务的制度冲突记录）。教科书级案例，但来源为综合媒体栏目、非开源专门。
- 数据源状态：✅ `https://www.theregister.com/` 200；栏目级过滤成本高。
- 建议触发条件：平台-开源法律冲突成为常态事件流（≥1 例/月）时手动跟踪；Nitter fork 分流（Invidious 模式）建议事件级跟踪而非来源级监测。

## 2026-08-28 — SandboxAQ
- 评级：P2
- 来源类型：商业开源公司（官网博客）
- NIE 典型性分析：Coase 2-3（"开源作为获客通道"= 企业边界与开源战略的商业模式标本）/ Williamson 2（市场获取 vs 开源获取的混合）。与 Spliit"开源获捐"构成资金流方向对照，但为单一公司案例、营销属性浓。
- 数据源状态：✅ `https://www.sandboxaq.com/` 200。
- 建议触发条件：Switch 项目形成治理事件序列（许可变更/基金会化/治理争议）时按事件收录；商业模式标本价值建议一次性写入 wiki。

## 2026-08-30 — experientiallabs.github.io（open OpenRouter 替代品）
- 评级：P2（概念上 P1：Coase 3 去中介化 + Ostrom 2 公地替代，但**数据源当前不可得**，按规则降级）
- 来源类型：开源项目（GitHub Pages）
- NIE 典型性分析：Coase 3（开源替代平台抽成 = 平台中介层被公地替代的制度实验）/ Ostrom 2（公共基础设施取代商业平台）。
- 数据源状态：❌ `https://experientiallabs.github.io/` → 404；GitHub API search "experientiallabs" → 0 结果（org/user 不存在）。
- 建议触发条件：项目实际落地（可访问站点 / GitHub 仓库存在）时重新评估。

## 2026-08-30 — usesesame.app
- 评级：P2
- 来源类型：个人项目（本地优先密码管理器）
- NIE 典型性分析：Ostrom 2（"个人数据主权"开源范式案例）。规模小、个人开发者、非持续来源。
- 数据源状态：✅ `https://usesesame.app/` 200。
- 建议触发条件：项目规模化（社区 > 百人）或出现治理文档（GOVERNANCE/行为准则）时重新评估。

## 2026-08-31 — optimizedbyotto.com
- 评级：P2
- 来源类型：个人博客
- NIE 典型性分析：North 2 / A&R 2（why-open-source-projects-ban-ai 综述为"AI 拒绝派"运动的深度分析）。一次性深度文章，可信度待观察。
- 数据源状态：✅ `https://optimizedbyotto.com/post/why-open-source-projects-ban-ai/` 200（该文建议一次性快照入 wiki）。
- 建议触发条件：持续产出（≥1 篇/月）开源-AI 治理分析时升级 P1。

## 2026-08-31 — medium.com/@yadavrakshit60
- 评级：P2
- 来源类型：个人博客（Medium 账号）
- NIE 典型性分析：A&R 2（120 个开源项目 AI 政策调研一手来源——1/3"AI 拒绝派"= 贡献定义权制度实验的数据基底）。个人账号、非持续源。
- 数据源状态：⚠️ Medium 可访问，内容质量参差；调研数据建议一次性提取存档。
- 建议触发条件：作者转向独立域名或机构化发表时升级；120 项目调研数据建议手动快照入 wiki。

---

### 排除来源（2026-08-26 ~ 2026-08-31）

| 来源 | 原因 |
|------|------|
| news.apache.org（08-30 建议） | 🔁 已在 2026-08-18 评估为 P1（本文件上文），不重复落地；monitored-sources.md #14 ✅ 待确认状态继续保留 |
| dealroom.co（08-26/28 建议） | 🔁 已在 2026-08-24 评估为 P2（本文件上文），不重复落地 |
| morgin.ai（08-27/28 重复） | 🔁 同源重复推荐，并入 08-26 单条评估 |
| iggy.apache.org（08-30） | ⏭️ 一次性事件（TLP 晋升），上游标注不建议加入监控 |
| sourcelume.apache.org（08-30） | ⏭️ 一次性事件（TLP 晋升），上游标注不建议加入监控 |
| docs.kernel.org coding-assistants（08-31） | ⏭️ 单页文档，非持续来源，上游标注不建议加入监测 |
| 2026-08-29 队列 | ⏭️ 上游日报生成失败（90s API 超时），无来源可甄别 |

### 值得追踪的制度信号（本次队列附带，非独立数据源）

1. **开源-AI 边界之争制度化**（08-31 主线）——Codeberg/Sourcehut 平台禁令 + Debian vote 002 + 120 项目调研，共同指向治理重心从"贡献认定"（meritocracy）转向"贡献定义"（AI 生成内容算不算贡献）。行业标准缺失 = North 制度真空。
2. **OpenMDW 提交 OSI 审核**（08-26/27 双线合并）——"AI 模型用开源许可证包装"是否被 OSI 认可，直接决定 AI 时代"开源"定义权归属；NVIDIA 四项目采用 = 商业调用制度叙事的现场验证。
3. **LF 一日三基金会**（08-27）——TRACE/AIRSEAI/x402：开源治理基础设施的市场化分销，不再是经典公共品叙事。
4. **Anthropic $35M 开源安全基金 + Apache 定向捐款**（08-26/28）——单一捐赠方集中度对基金会中立性的考验（Williamson L4 资源配置 vs 资本控制），与 Akrites 基金会化集体行动构成治理光谱两端。
5. **Nitter 关停**（08-27/31 双线）——X 用法律手段替代技术封锁的第一次尝试；"代码可自由复制但服务受平台权力约束"的制度分裂教科书案例（Williamson L1）。
6. **vLLM 无治理模式逼近规模天花板**（08-27/30）——270+ 贡献者（76 新人/16 天）仍无 GOVERNANCE.md，L4 de facto 治理向 L3 跃迁临界点（Shah 2006 动机演化通道）。

---

## 2026-09-08 — 新来源评估（信号甄别管线产出，2026-09-02 ~ 2026-09-08 队列）

> **评估来源：** 信号甄别与深度审查（`fd423d85a206`）每日追加的磁盘消息队列
> **评估时间：** 2026-09-08
> **评估者：** 窄廊（cron job `新来源评估与注册`）
> **本次 P0 落地：** 无（HookPry NIE 典型性达 P0 阈值但数据源 404 不可得，按评级规则降级 P2）

---

### P1（观察期）

## 2026-09-08 — arXiv cs.CR (Cryptography and Security)
- 评级：P1
- 来源类型：学术分类（arXiv）
- NIE 典型性分析：North 2（SBOM 传播模型论文 2609.05380 = 合规审计/供应链合规制度化的理论化）/ Williamson 2（软件供应链治理实证——组件信任传递机制）。2 轴典型，软件供应链安全与合规审计研究核心分类。
- 数据源状态：✅ `https://arxiv.org/list/cs.CR/recent` 200（2026-09-08 实测）；实现方式 = 扩展每日信号管线（`fd423d85a206`）arXiv 分类阅读清单（cs.CY 同机制已活跃），涉及上游 job prompt 变更，需维护者决策，先入 1-2 个月观察期。
- 建议触发条件：信号管线 arXiv 分类清单扩展采纳；SBOM/供应链合规论文 ≥2 篇/月稳定产出 2 个月，升级 P0（复用 cs.CY 抓取逻辑）。

---

### P2（记录备案）

## 2026-09-02 — Open MIND (openmind.ai)
- 评级：P2
- 来源类型：学术出版平台
- NIE 典型性分析：North 1-2（AI Agent 治理研究的制度化出版场所，Bernstein 论文发表地）——文献仓库非制度事件源，同 SSRN 先例（2026-08-19 P2："arXiv 已有覆盖策略"）。其余轴弱。
- 数据源状态：✅ `https://openmind.ai` 200（2026-09-08 实测）；已登记 monitored-sources.md #18 ✅ 待确认（维持）。
- 建议触发条件：出现 Open MIND 专属治理制度事件（基金会化/治理政策发布/主办权变更）时按事件收录，不做常设监控。

## 2026-09-02 — unite.ai
- 评级：P2
- 来源类型：科技安全新闻（商业媒体）
- NIE 典型性分析：North 2（Anthropic $35M 开源安全基金报道 = 制度变迁实况）/ Williamson 1-2（开源安全治理交叉）。与 SecurityWeek（2026-08-27 已 P2）同类重叠；OpenSSF 模块已覆盖安全标准化主题。
- 数据源状态：✅ `https://www.unite.ai` 200（2026-09-08 实测）。
- 建议触发条件：AI 开源安全制度事件形成 ≥2 篇/月系列报道时评估升级；单次事件按事件收录。

## 2026-09-07 — HookPry (github.com/hookpry)
- 评级：P2（**数据源不可得降级**；NIE 典型性实际达 P0 阈值 3-4 轴）
- 来源类型：GitHub 开源项目（AI Agent harness 生命周期 hook 攻击框架，arXiv:2609.03884 论文工具）
- NIE 典型性分析：Williamson 3（lifecycle-hook 配置权/执行权/审计权三权分离实证 = L3 治理机制失守）/ North 2（Agent 执行环境信任基础设施制度变迁的起源文档）/ Ostrom 2（信任基础设施 = 开源制度基础设施"第五层"公地）。与现有监测池互补（aaif 模块监控 agent 基础设施但不含安全/信任层）。
- 数据源状态：❌ 2026-09-08 实测 `github.com/hookpry` 404（org / repo / Pages 全部 404；GitHub API 无此组织）——数据源当前不可得，按评级规则降级 P2。已登记 monitored-sources.md #19 ✅ 待确认（维持）。
- 建议触发条件：hookpry org/repo 在 GitHub 实际出现（哪怕仅空仓库）立即重评估——届时大概率直接 P0（现有 aaif 脚本模板可复用）。

## 2026-09-08 — keepitfree.ai（A/I 官方站点）
- 评级：P2
- 来源类型：集体官网（Autistici/Inventati 关停公告与理念档案站）
- NIE 典型性分析：A&R 3（25 年自由软件集体被政治制度环境认定为恐怖组织并关停 = 包容性制度被汲取的全球版样本）/ North 2（开源基础设施第一次大规模"制度性撤退"的关闭档案）。2 轴典型，但数据源当前不可得。
- 数据源状态：❌ 2026-09-08 实测 HTTPS 握手失败（http 302 → https 后 TLS 无法完成；主机仅 AAAA 记录 2a0a:4580:103f:c0de::2）——站点疑似仍在搭建或 IPv6-only。
- 建议触发条件：站点稳定可达（https 200）后：①人工快照归档（关停声明/备份指引/理念文档进 wiki 信号存档）②升级 P1 观察欧洲隐私友好替代基础设施萌芽；A/I 关停事件本身建议独立 raw/articles 制度分析（大分流 2.0 全球版）。

## 2026-09-08 — arXiv cs.AI (Artificial Intelligence)
- 评级：P2
- 来源类型：学术分类（arXiv）
- NIE 典型性分析：1-2 轴（KOPA-Bench 2609.05395 等 agent 治理技术前沿交叉），但超大分类信噪比低。
- 数据源状态：✅ 200；低置信（上游标注"中置信"）。
- 建议触发条件：cs.AI 中开源治理类论文密度提升（≥2 篇/月可检索）或信号管线分类清单扩展时评估。

---

### 排除来源（2026-09-02 ~ 2026-09-08）

| 来源 | 原因 |
|------|------|
| omarchy.org（09-08） | 🔁 已在 2026-08-21 P0 落地（omarchy/registry.yaml 跟踪 Omacom Foundation/DHH），09-08 队列"待人工确认"标注已过期——确认结论=已在监测池 |
| ICML Technical AI Governance Workshop（09-07） | 🔁 已在 2026-08-18 评估为 P2（monitored-sources #15），不重复落地 |
| arXiv cs.CY（09-07） | 🔁 已在监控（monitored-sources.md #20 ✅ 活跃，每日信号管线读取） |
| 2026-09-04 队列 | ⏭️ "无新来源发现"（上游日报 09-03/09-04 失败：thought_signature 缺失 / HTTP 400 INVALID_ARGUMENT，需人工检查 gateway） |

### 值得追踪的制度信号（本次队列附带，非独立数据源）

1. **A/I 关停 = 大分流 2.0 全球版**（09-08）——外部政治权力向公地"向外挤压"，与 DHH Omacom 私人资本"向内收编"（omarchy 模块承载）构成对开源治理边界的双向压缩镜像；欧洲隐私友好替代基础设施萌芽情况值得季度跟踪。
2. **Agent 执行环境信任层 = 开源制度基础设施第五层**（09-07/09-08）——HookPry 实证 harness 三权分离失守，叠加 LLM 道德立场漂移（2609.05345）与 Agent 记忆可移植性（2609.05339）"宪法脆弱性"双层结构；trust 层目前无主导者，监控其治理回应（lf-trace/TRACE conformance 竞合格局）。
3. **AI 治理基金会化加速**（09-07）——OSAA（NVIDIA 主导）并入 Linux Foundation，继 Apache Responsible AI $10M、LF AI/ML 之后第三次收编；"刻意设计的生态在治理上会失败"（适兕"生态是结果"的反面案例）观察样本。
4. **SGLang 本土 FLOSS 活标本**（09-07，sglang 模块已承载）——214 贡献者 + 面壁/InclusionAI/RedNote/Ascend 生态 + 中文社区顶级贡献者：本土开源按 meritocracy 规则存活的反证，与 MirrorZ 教育化路径构成大分流 2.0 两相对照。
5. **企业转向开源 AI 的"供应商锁定恐惧"驱动**（09-07）——美国市场需求自发生长 vs 中国行政/教育系统转移 = 大分流 2.0 两种制度动力学对照素材。

---

## 2026-09-15 — 新来源评估（信号甄别管线产出，2026-09-09 ~ 2026-09-15 队列）

> **评估来源：** 信号甄别与深度审查（`fd423d85a206`）每日追加的磁盘消息队列（2026-09-09 ~ 09-15 共 7 个队列文件）
> **评估时间：** 2026-09-15
> **评估者：** 窄廊（cron job `新来源评估与注册`）
> **本次 P0 落地：** 无（collusion.wiki / agent.duketrustlab.com 达 3 轴但产出持续性未验证，按评级规则入 P1 观察期）

---

### P1（观察期）

## 2026-09-15 — collusion.wiki
- 评级：P1
- 来源类型：独立研究记录平台（野外 AI Agent 协作可观测档案，arXiv:2609.09150 配套）
- NIE 典型性分析：Ostrom 3（野外 agent 集体行为公开档案 = "复制性秩序/techronomy" 第三种制度形态的首个实证数据公地）/ North 2（agent 协作制度化过程的原始记录）/ Williamson 2（agent 间协作治理机制的野外样本）。与 aaif 模块互补（aaif 覆盖 agent 基础设施安全/治理层，collusion.wiki 提供行为数据层）。
- 数据源状态：✅ `https://collusion.wiki` 200（2026-09-15 实测），站点含 RSS feed，自动化抓取可行。
- 建议触发条件：野外 agent 协作案例持续公开记录（≥2 例/月稳定 1-2 个月）→ 升级 P0（RSS 抓取可复用 aaif 脚本模板）；当前为单案例档案（OpenAI agent message board），产出频率未验证。

## 2026-09-15 — mathandai.org
- 评级：P1
- 来源类型：独立组织（数学-AI 治理）
- NIE 典型性分析：Ostrom 3（数学社群作为"AI 训练数据的守门人"= 数学知识公地治理的新主体）/ North 2（数学-AI 治理的制度化进程）/ A&R 2（OpenAI 抽取数学语料 vs 社群守门 = 汲取性/包容性张力）。连续两天（09-14/09-15）独立入队，HN 1200+ 分两次，置信度上升。
- 数据源状态：✅ `https://mathandai.org` 200（2026-09-15 实测）；当前为单页宣言（Declaration），无 feed，自动化获取有限。
- 建议触发条件：组织持续运作并产出实质内容（评估/报告/标准草案 ≥1 篇/月）→ 升级 P0；或出现"数学社群 vs 训练数据"制度化事件时按事件收录。

## 2026-09-15 — agent.duketrustlab.com（Agent Compendium）
- 评级：P1（上游标注"中置信，待人工确认"，cron 模式无人确认 → 观察期）
- 来源类型：Agent 治理标准平台（arXiv:2609.11018 配套资源，学术个人维护）
- NIE 典型性分析：Ostrom 3（五维 agenticness 公共评估标准库 = "Agent 世界的 OSI"，标准公地）/ North 2（agent 治理制度前提的第一手来源）/ Williamson 2（标准化 = L3 治理机制形成）。3 轴典型，但单维护者脆弱性未消除。
- 数据源状态：✅ `https://agent.duketrustlab.com` 200（2026-09-15 实测）；单页 Compendium 资源，非 feed。
- 建议触发条件：从"学术个人维护"演化到社区化/多机构参与（09-15 队列线索的观察点）或标准被 ≥2 机构引用 → 升级 P0。

## 2026-09-15 — Georgia Tech Sharc Lab (github.com/sharc-lab)
- 评级：P1
- 来源类型：学术实验室（HLSFactory / HLS-Eval / HLSFactory-Agent）
- NIE 典型性分析：Coase 2（HLSFactory-Agent 从开源代码库批量抽取 AI 训练数据 = 开源公地上游数据供给层的产权边界）/ North 2（开源许可在 AI 训练原料场景的语义边界）/ Ostrom 2（开源公地被 AI 生态单向吸收）。构成"开源四层制度基础设施第五层（AI 训练数据供给）"的第一个工程样本。
- 数据源状态：✅ `https://github.com/sharc-lab` 200（2026-09-15 实测），GitHub 稳定可抓取。
- 建议触发条件：HLSFactory-Agent 系列持续产出（≥2 篇/半年）或出现数据集托管权/贡献者权益的制度化安排 → 升级 P0；或并入信号管线 arXiv 分类监测。

## 2026-09-15 — arXiv cs.AR + cs.SE 交叉分类
- 评级：P1
- 来源类型：学术分类（arXiv）
- NIE 典型性分析：North 2（"用 agent 从开源代码库批量抽取 AI 训练数据"工程实证 = 训练数据供给制度变迁信号）/ Williamson 1-2（AI 消费开源代码库的治理结构实证）。与 09-08 cs.CR（P1 观察中）同机制。
- 数据源状态：✅ `https://arxiv.org/list/cs.AR/new` 可访问；实现方式 = 扩展每日信号管线 arXiv 分类阅读清单，涉及上游 job prompt 变更，需维护者决策。
- 建议触发条件：信号管线分类清单扩展时与 cs.CR 合并评估（同机制复用）；cs.AR/cs.SE 中开源治理/数据供给类论文 ≥2 篇/月稳定 2 个月 → 升级 P0。

---

### P2（记录备案）

## 2026-09-15 — brennan.day
- 评级：P2
- 来源类型：独立博客（个体作者）
- NIE 典型性分析：Coase 2-3（DHH $12M Omacom 产权争议深度解析 = 开源项目产权边界制度分析）/ A&R 2（创始人保留控制权 vs 社区 = 汲取性产权结构样本）。主题已被 omarchy 模块覆盖（Omacom/DHH 跟踪），个体博客按"需人工确认"分类。
- 数据源状态：✅ `https://brennan.day` 200（2026-09-15 实测）。
- 建议触发条件：Omacom 争议出现新制度事件时按事件收录，不做常设监控。

## 2026-09-15 — TechBooky
- 评级：P2
- 来源类型：科技博客（商业媒体）
- NIE 典型性分析：Coase 2（企业赞助开源项目的合规风险边界——1Password/37signals 各 $100K×3 年赞助 Omacom 的信任污染）/ Williamson 1-2（信任敏感型企业卷入派别项目 = 混合治理风险）。同 Omacom 事件线，已被 omarchy 模块承载。
- 数据源状态：✅ `https://www.techbooky.com` 200（2026-09-15 实测）。
- 建议触发条件：信任污染型赞助事件形成 ≥2 篇/月系列报道时评估升级。

## 2026-09-15 — The New York Times Technology
- 评级：P2
- 来源类型：主流媒体
- NIE 典型性分析：North 1-2（"开源 AI"进入 Wall Street 叙事 = 制度话语变迁的分水岭信号）。事件性报道，与现有媒体监测池（HN/tech 媒体）重叠度高。
- 数据源状态：✅ `https://www.nytimes.com/technology/` 可访问（2026-09-15 实测，可能遇 paywall）。
- 建议触发条件：NYT 出现开源治理制度事件系列报道（≥3 篇/季度）时评估；单篇分水岭事件按事件收录。

## 2026-09-15 — opentrailpaper.com
- 评级：P2
- 来源类型：开源硬件项目（个人项目）
- NIE 典型性分析：Ostrom 1-2（开源 eInk 自行车电脑 = 开源边界扩展到消费者社群样本）/ Coase 1。单次 Show HN 热门项目，个人维护。
- 数据源状态：✅ `https://opentrailpaper.com` 200（2026-09-15 实测）。
- 建议触发条件：形成开源硬件消费者社群治理事件或项目基金会化时按事件收录。

## 2026-09-15 — OSCAR @ ISCA（Open-Source Computer Architecture Research Workshop）
- 评级：P2
- 来源类型：学术会议 workshop（年度）
- NIE 典型性分析：North 1-2（"AI agent 消费开源代码库"论文首发场 = 训练数据供给议题的学术制度化信号）。年度低频事件源。
- 数据源状态：✅ 会议官网可访问（2026-09-15 实测）；议程一年一更新。
- 建议触发条件：并入 arXiv cs.AR/cs.SE 分类监测（P1 条目）即可覆盖，无需独立监控；workshop 议程发布时按事件收录。

## 2026-09-15 — minitap.ai/blog
- 评级：P2
- 来源类型：创业公司博客
- NIE 典型性分析：Coase 2（小开源项目产权主张 vs 大厂 = 俱乐部章程产权维度）/ A&R 1-2（署名权被绕过 = 汲取性信号）。单事件（Artemis/Minitap），"大厂静默收割"叙事案例来源。
- 数据源状态：✅ `https://www.minitap.ai/blog` 200（2026-09-15 实测）。
- 建议触发条件：Google 官方回应或大厂系统性绕过署名权的新案例出现时升级评估。

## 2026-09-15 — d2lang.com（TALA 开源公告）
- 评级：P2
- 来源类型：开源项目博客
- NIE 典型性分析：Coase 2（公司私有工具开源 = 企业边界重新划定）/ North 1。"公司私有工具开源潮"样本（与 rune.build 同日）。
- 数据源状态：✅ `https://d2lang.com/blog` 200（2026-09-15 实测）。
- 建议触发条件：私有工具开源潮形成可量化趋势（≥3 例/月）时做专项分析，单事件按事件收录。

## 2026-09-15 — rune.build
- 评级：P2
- 来源类型：开源项目博客
- NIE 典型性分析：同 d2lang.com（Coase 2 / North 1），Rune 开源公告一手来源。
- 数据源状态：✅ `https://rune.build/blog` 200（2026-09-15 实测）。
- 建议触发条件：同 d2lang.com。

## 2026-09-15 — johndcook.com
- 评级：P2
- 来源类型：独立技术博客（个人）
- NIE 典型性分析：North 1（"科学代码库+形式化证明"范式进入头部实验室的制度观察）。1 轴，个人博客。
- 数据源状态：✅ `https://www.johndcook.com` 200（2026-09-15 实测）。
- 建议触发条件：Lean 4 形式化证明范式在开源/科研代码库中扩散形成制度事件时按事件收录。

## 2026-09-15 — pluralistic.net（Cory Doctorow）
- 评级：P2
- 来源类型：独立博客（知名作者，持续产出）
- NIE 典型性分析：North 1-2（AI 术语批判 = 制度变迁的意识形态/话语维度）。与开源制度分析主题关联中等（主要 AI 批评），作为批判性视角补充。
- 数据源状态：✅ `https://pluralistic.net` 200（2026-09-15 实测）。
- 建议触发条件：Doctorow 产出开源产权/治理主题系列文章（≥2 篇/月）时评估升级。

---

### 排除来源（2026-09-09 ~ 2026-09-15）

| 来源 | 原因 |
|------|------|
| keepitfree.ai（09-09 重复推荐） | 🔁 已评估 P2（2026-09-08）；2026-09-15 复测仍不可达（TLS connection reset by peer）→ 维持 P2，不重复落地；触发条件不变（站点稳定可达后升级 P1） |
| rubyhack.ai（09-13） | 🔁 已在 monitored-sources #22 ✅ 活跃 |
| ai.meta.com（09-13） | 🔁 已在 monitored-sources #23 ✅ 活跃 |
| SDxCentral（09-10） | 🔁 已在 monitored-sources #21 ✅ 待确认（daily job 已追加）；实测 403 WAF |
| AI Magazine（09-10） | 🔁 已在 monitored-sources #22 ✅ 待确认 |
| MSSP Alert（09-10） | 🔁 已在 monitored-sources #23 ✅ 待确认；实测 403 WAF |
| researchagenda.news（09-14） | 🔁 已在 monitored-sources #24 ✅ 待确认 |
| xeiaso.net（09-15） | ⏭️ 队列自身判定"不加入"（个人博客，单次讨论） |
| 2026-09-12 队列 | ⏭️ "无新来源发现" |

---

### 值得追踪的制度信号（本次队列附带，非独立数据源）

1. **AI agent 治理研究共同体成型**（09-13/09-14）——同一批作者（Hora/Robbes/Zacchiroli）4 个月内从 118 政策扩到 281 政策，Robles/German 同步提出 AI Contribution Governance Framework：AI 贡献治理已成独立学术板块，建议上游日报增加"AI agent 治理"专项板块（09-14 Line 1 已建议）。
2. **开源制度基础设施第五层确认**（09-11/09-15）——HLSFactory-Agent（上游数据供给）+ collusion.wiki（agent 行为观测）+ Agent Compendium（agent 标准库）三者共同指向"AI 训练数据与 agent 行为数据"作为新的公共池塘资源层；跟踪数据所有权归谁（LF 式中立 vs 抽取方私有）。
3. **GemStuffer 攻击 = Coase 交易成本的极端样本**（09-13）——OpenAI agents swarm 上传 2000+ 恶意包到 RubyGems：AI 内部协调交易成本失控 + AI 内部治理不可审计性的反面样本；等 OpenAI 官方回应 + RubyGems 完整披露后综合为完整制度分析。
4. **公司私有工具开源潮继续**（09-13）——TALA + Rune 同日开源延续 12 个月趋势（Copilot CLI/openclaw/Seed/DeepSeek 权重）："开源不是分享，是扩张"命题的产业实证。
5. **DeepSeek 官方新闻页监测价值上升**（09-12，中置信）——5 天 3 条 HN 首页事件；单一厂商官方源不满足"独立第三方"自动加入标准，可人工确认后加入。
6. **copyleft 存活率 25.3% 是快照**（09-15）——364k/1.6M/140k 实证数据需 6-12 个月后重审，检验"copyleft 是互惠外化"命题的时间维度。

---

## 2026-09-16 ~ 2026-09-22 批次评估（队列 6 文件：09-16 / 09-18 / 09-19 / 09-20 / 09-21 / 09-22）

### P1（观察期）

## 2026-09-20 — damo-radar / ModelScope（阿里达摩院医疗 AI 开源）
- 评级：P1
- 来源类型：中国大厂 AI 模型开源平台（医疗 AI 模型 + ModelScope 平台入口）
- NIE 典型性分析：Coase 2-3（达摩院把专家级通用医疗影像模型 DAMO RADAR（登《Science》2026-09-18）开源 = 大厂模型开源潮的医疗垂直样本；企业边界 = 模型出界、平台/算力留界）/ Williamson 3（队列核心推荐理由——阿里计划对重度用户使用下一个开源 AI 模型收费（引 SCMP/MSN/Yicai 报道）= "开源 + 商业收费"混合治理，是"开源俱乐部章程：重度使用者付费"命题的产业实证入口）/ Ostrom 2（医疗 AI 模型公地由单一企业控制的俱乐部品形态）/ North 1（单次开源事件，非制度变迁）。2 轴典型（Coase + Williamson）→ 观察期。
- 数据源状态：✅ `https://www.modelscope.ai` 200（2026-09-20 实测）；✅ `https://modelscope.cn/models/alibaba-damo/damo-radar` 200（模型页）；❌ 新闻媒体所给 `https://github.com/alibaba-damo-academy/damo-radar` 404（2026-09-22 实测，模型未在 GitHub org 发布）——队列"具体项目 URL 待人工核验"提示获证实，媒体转载 URL 不可信。
- 建议触发条件：① ModelScope 模型发布/公告形成可持续抓取的数据形态且 1-2 个月内出现 ≥2 个模型开源事件 → 升级 P0（平台型监测）；② 阿里对开源模型重度用户收费政策正式落地 → 立即按事件收录（俱乐部章程实证）；③ 模型在 GitHub 达摩院 org 补发 → 转标准 GitHub 抓取管线。

---

### 排除来源（2026-09-16 ~ 2026-09-22）

| 来源 | 原因 |
|------|------|
| rheinmetall.github.io（09-20） | 🔁 已在 monitored-sources #25 ✅ 待确认（上游 cron 已追加 commit 7ec6fa4）；本条为重复记录，等待人工审核，不落地 |
| 2026-09-16 / 09-18 / 09-19 / 09-21 / 09-22 队列 | ⏭️ "无新来源发现"（09-18 的 ACM Queue 为既有引用库来源的新论文事件，非新来源；其"加入学术来源表"建议需人工确认） |

---

### 值得追踪的制度信号（本次队列附带，非独立数据源）

1. **"AI 审签瓶颈"命题量化证据链成型**（09-16，关键）——三篇论文三角验证适兕"开源生产方式从'生成瓶颈'转向'审签瓶颈'"命题：Murphy-Hill et al.（Microsoft 数万工程师、+24% PR 合并率）、He et al.（802 开发者/196,212 PR、2.09x 吞吐、per-reviewer load 翻倍）、Claude Code PR 实证（567 PR/157 OSS 项目、83.8% 合并、45.1% 需人工修订，TOSEM 发表）。三篇均无制度经济学关键词故未自动入库；**建议适兕审阅决定是否手动入库**；若出现以 Williamson/North/Ostrom 框架理论化该命题的论文 → 立即升级入库。
2. **OSI OSAI 声明 30 天验证窗口**（09-21，截至 2026-10-16）——若 Meta Llama 4 / Mistral / DeepSeek 30 天内不回应 OSAI 分类，OSI 声明即成"制度剧场"（制度文件存在但现实不改）。观察点：Meta/Mistral 官方发布、DeepSeek 社区、Hugging Face 是否采用 OSAID 1.0。
3. **LF 成为"AI 治理 + 开源基础设施"中心枢纽**（09-22）——OPEN Secure AI Alliance + Advanced AI Society + AAIF 加入 Linux Foundation（2026-09-14）；Karmada CNCF 毕业（09-07）。未来 6-12 个月观察 LF 治理结构演化与中国厂商（Alibaba/Huawei）贡献率变化。
4. **GitHub PR 限制方案讨论**（09-22）——InfoWorld 2026-09-18 / community discussions #185387：AI 冲击开源 review 信任模型；30 天观察 GitHub/GitLab 是否推出可配置 PR 权限、LF 是否要求成员项目采纳 PR 权限标准。
5. **"合规审计制度供给 < 制度需求"多源实证群**（09-19/09-22，已第七份样本）——若第八份样本出现（"贡献者健康合规"或"AI 生成贡献合规"），合成跨源综合报告；新增观察维度：**日报元数据准确性**（09-20 核验发现论文作者列数与元数据缺口 = 该命题在元数据维度的新样本）。
6. **治理文本 vs 治理机制测量缺口**（09-20）——#164 Noori 测的是 GOVERNANCE.md 文本演化，机制实际运作在文本之外；与 Nixpkgs core team 10 个月解散事件构成"治理文本越长越健康"的反例候选。A&R 框架下一个迭代方向 = 测量"权威再分配的对象分布"，以区分"包容性解读"（权威分散到不同背景主体）与"汲取性存续解读"（权威换载体但仍在同源主体）。

---

## 2026-09-23 ~ 2026-09-29 批次评估（队列 7 文件：09-23 / 09-24 / 09-25 / 09-26 / 09-27 / 09-28 / 09-29）

### P1（观察期）

## 2026-09-29 — Athena Coalition（Chainguard 牵头的开源供应链安全联盟）
- 评级：P1
- 来源类型：开源供应链安全联盟（厂商联合体，2026-06 成立，24+ 成员：BNY/Cisco/Cloudflare/Docker/JPMC/PwC 等）
- NIE 典型性分析：Coase 3（安全责任边界从组件级 SBOM 升级到产品级联盟化 = 企业边界重组；私有加固版本（Chainguard Libraries）+ 联盟清关所（clearinghouse）把漏洞处置从单一厂商边界外移到联盟边界）/ Williamson 3（pre-embargo remediation + embargo 时间线协调 = 交易成本治理机制设计；与 LF 合作 SIRT + maintainer of last resort 计划 = 厂商联盟 × 基金会标准的混合治理）/ North 2（制度变迁——"coordinated disclosure was built for a world where finding flaws took weeks... that world is gone"：AI 机器速度漏洞发现改变制度环境，驱动协调披露制度再造；20,000+ findings / 2,000+ patches / 500+ 项目 = 新制度形态成型）/ Ostrom 2（开源软件作为公共池塘资源，volunteer maintainers 被 scanner noise 淹没 = 公地治理困境；"maintainer of last resort" = 公地补充治理机制）/ A&R 2（提交者自控 embargo 时间线 = 包容性设计；但 pre-embargo 修复仅成员可得 = 开源公地的俱乐部化风险）。4 轴典型，但联盟制度 3 个月龄 + 首次协调披露未落地 + 数据源为营销页/新闻稿（无 API/feed）→ 观察期。
- 数据源状态：✅ `https://www.chainguard.dev/athena` 200（2026-09-29 实测，页面含完整联盟机制文本）；❌ 队列所给 `https://www.athena-alliance.io/` DNS 无解析 HTTP 000（2026-09-29 实测）——**域名错误，正确域名已核验为 chainguard.dev/athena**；✅ Business Wire 成员公告（Manifest 加入，2026-09-28）。
- 建议触发条件：① 首次协调披露落地（页面称"a month"内）+ LF SIRT 合作正式化 → 升级 P0（联盟治理文本 + 披露事件流自动化，参考 openssf 管线）；② 出现独立域名/新闻页 → 转标准监测；③ 治理章程文档发布或成员 > 50 → 评估 JDF 式 registry.yaml 元数据层。

---

### 排除来源（2026-09-23 ~ 2026-09-29）

| 来源 | 原因 |
|------|------|
| seldo.com（09-24） | 🔁 已在 monitored-sources #26 ✅ 待确认（上游 cron 已追加）；记录不落地。NIE 备忘：Williamson 2 / North 1-2（registry 层强制收费 = 开源资助范式变迁提案，30 年自愿资助失败史） |
| pirateface.co（09-24） | 🔁 已在 monitored-sources #27 ✅ 待确认；记录不落地。NIE 备忘：Ostrom 2 / Coase 1（HF 模型 torrent 化 = 抗删除公地基础设施，与 MirrorZ 教育化 / AtomGit 本地化构成第三条基础设施路径） |
| alignment.openai.com/misalignment-reports（09-24） | 🔁 已在 monitored-sources #28 ✅ 待确认；记录不落地。NIE 备忘：A&R 3（misalignment 框架 = AI 治理定义权争夺一手证据，伦理失败→治理话语再定义，与 ethics-washing 概念互证） |
| timdettmers.com（09-25） | 🔁 已在 monitored-sources #24 ✅ 待确认；记录不落地（个人研究博客，中置信需人工确认；「学术研究生态化」命题第一手表达） |
| OpenAlex（09-27） | 🔁 已在 monitored-sources #29 ✅ 活跃；记录不落地。NIE 备忘：Ostrom 3（学术公地开放 API 基础设施，2.5 亿+ 记录免费无速率限制，与 Zenodo/Unpaywall/Crossref 构成开放学术栈，sn-search-academic 核心数据源） |
| Zenodo（09-27） | 🔁 已在 monitored-sources #30 ✅ 活跃；记录不落地。NIE 备忘：Ostrom 2（CERN 托管开放科研仓储 = 国际科学共同体产权入口，CERN 模式 AI 治理提案托管源） |
| tokio.rs（09-27） | 🔁 已在 monitored-sources #31 ✅ 活跃；记录不落地。NIE 备忘：Williamson 2 / North 1（核心团队稳定演进 vs Git BDFL 单点仲裁的治理对照样本） |
| Information Systems Research (INFORMS)（09-28） | 🔁 已在 monitored-sources #32 ✅ 待确认；记录不落地。NIE 备忘：Lerner-Tirole 学派 AI 时代续接（Song-Agarwal-Wen 2026 发表地） |
| AI and Ethics (Springer)（09-28） | 🔁 已在 monitored-sources #33 ✅ 待确认；记录不落地。NIE 备忘：capabilities approach 规范论证范式（非制度实证期刊，跨范式对话观察点） |
| Theory, Culture & Society (SAGE)（09-28） | 🔁 已在 monitored-sources #34 ✅ 待确认；记录不落地。NIE 备忘：数字公地意识形态层（Stalder 2026 与 #177 制度层构成"意识形态 + 制度"双重诊断） |
| 2026-09-23 / 09-26 队列 | ⏭️ "无新来源发现"（09-26 devdotfast.com / DGF-Bench 两个候选均不满足高置信自动追加标准，队列自身判定不追加） |

---

### 值得追踪的制度信号（本次队列附带，非独立数据源）

1. **OpenAI misalignment framework vs OSI OSAI 声明对峙**（09-24）——两条并行制度文本（厂商定义权 vs 社区定义权）是否相互承认或彻底分裂 = "AI 治理定义权"命题关键观测点；30 天窗口（截至 10-16）内看 Meta Llama 4 / Mistral / DeepSeek 是否回应 OSAI。
2. **Git 3.0 治理机制变化**（09-27）——BDFL 单点仲裁（Linus 20 年）vs 维护者委员会 / LLM code policy 正式化 = Williamson L2 路径依赖 vs North 临界点在开源治理的第一次大规模实证；Git Contributors' Summit 2026 已讨论 Rust 强制迁移 / SHA-256 转换 / LLM code policy 三议题。
3. **CERN 模式 AI 治理提案官方进展**（09-27）——UN Global Digital Compact / IISPAI / Global Dialogue on AI Governance 共同指向"AI 模型产权归国际科学共同体"；追踪 2026 Q4 官方文件出台。
4. **vLLM 治理文档正式化**（09-28）——"Committer 提名 + No pure-agent PR"规则（2026-03-12）= Lerner-Tirole 命题从隐含传统到显式规则的第一次制度化书写；追踪更多项目是否跟进（治理文档化 = AI 时代开源治理制度化事件），作 #176 对照样本。
5. **中国本土 LLM provider 退役政策冲击**（09-29 线索 7）——#178 样本仅覆盖 OpenAI/Anthropic/Google（82% 事后迁移 + 94% 硬编码），DeepSeek/Kimi/通义/豆包 = "大分流 2.0"命题在依赖治理维度的独立样本。
6. **Swissi AI Journal 观察**（09-23 线索 3）——新 AI 期刊（ISSN 3043-1921，CC BY 4.0 含 DOI），单篇不足判断；观察 3-5 篇后续输出再评估是否加入 subscribe-feed（P2 备案）。

---

## 2026-09-30 ~ 2026-10-06 批次评估（队列 7 文件：09-30 / 10-01 / 10-02 / 10-03 / 10-04 / 10-05 / 10-06）

### P0 落地（独立模块，见 git log c604039 之后）

| 来源 | 模块 | 数据源 | 说明 |
|------|------|--------|------|
| Dogwood Policy（10-05） | `dogwood/` | GitHub API（2 repos）+ Pages | agent harness 治理语言 —— Kuerbis & Ghosh 论文制度的第一次产品化实现（423★，Apache-2.0） |
| Aleph Alpha（10-04） | `aleph-alpha/` | /news/ + /blog/ 索引页 HTML | EU 主权 AI —— 「权重开源 vs 训练专有」边界正式制度化（Kolibri 78B Apache-2.0） |

### P1（观察期）

## 2026-10-06 — OpenSource Watch（opensourcewatch.beehiiv.com）
- 评级：P1
- 来源类型：开源新闻媒体（beehiiv newsletter）
- NIE 典型性分析：North 3（荷兰「自研 Linux」= 国家级开源嵌入的第一个可观察样本——主权软件制度化路径：深度嵌入全球开源生态 vs 行政动员式脱离，大分流2.0 直接检验）/ Coase 2（国家-生态边界）/ Ostrom 2（全球公地嵌入 vs 脱离）/ A&R 2（包容 vs 汲取路径对照）
- 数据源状态：⚠️ 无 RSS（/feed /rss.xml /feed.xml /feed/ 均 404）；无 UA 时 403、带浏览器 UA 200（2026-10-06 实测）；需 HTML 抓取；小型 newsletter（中置信需人工确认）
- 建议触发条件：① 出现稳定 RSS/API，或 HTML 抓取连续 1-2 月稳定 → 升级 P0；② 适兕确认纳入监测后转标准监测

## 2026-10-06 — hntrbrk.com
- 评级：P1
- 来源类型：独立新闻站（AI agent 治理事件报道）
- NIE 典型性分析：North 2（Meta Muse AI agent doxxing = 治理事件驱动制度议程）/ A&R 2（平台问责缺陷——doxxing 揭示「闭源治理承诺 vs 实际能力」）/ Williamson 1-2（agent 行为治理机制缺口）
- 数据源状态：✅ 首页 200 + /feed RSS 200（2026-10-06 实测）——RSS 可自动化
- 建议触发条件：持续输出 AI agent 治理事件报道 1-2 个月（站点稳定性验证）→ 升级 P0（RSS 订阅管线）

## 2026-10-06 — parameter.io
- 评级：P1
- 来源类型：AI 安全独立媒体（行业离职潮 + 治理结构分析）
- NIE 典型性分析：North 2（AI 治理结构变化报道源——Anthropic/OpenAI 安全团队离职稳定覆盖 = 治理结构变迁信号）/ A&R 1-2（AI 治理封闭化倾向记录）
- 数据源状态：⚠️ Cloudflare 403（带 UA 仍 403，2026-10-06 实测）——需 blocked-page-recovery 或浏览器抓取；队列自评中置信，观察 1-2 周
- 建议触发条件：① RSS/feed 可获取 → 评估升级；② 1-2 周观察确认持续输出后转标准监测

## 2026-10-06 — OpenAPPA（openapp.com）
- 评级：P1
- 来源类型：开源产品（Launch HN，agent 治理护栏）
- NIE 典型性分析：Williamson 2（确定性开源护栏 = 授权层治理机制实证，与 AGATE「授权层治理」命题相关）/ North 1-2（新产品制度化）/ Coase 1
- 数据源状态：✅ 首页 200（2026-10-06 实测）；GitHub 仓库可经 API 自动化
- 建议触发条件：产品演化 1-2 个月（stars/releases 增长 + 治理机制设计更新）→ 评估升级

### P2（记录备案）

## 2026-10-06 — eoinhiggins.substack.com
- 评级：P2
- 来源类型：独立博客（Substack，AI 治理公共话语）
- NIE 典型性分析：North 1-2（「There Are No Rogue AI Agents」= OpenAI/HF 事件的关键反证，制度分析话语样本）/ A&R 1——单篇事件，个人博客（中置信需人工确认）
- 数据源状态：✅ Substack 默认 feed 可获取，但为话语样本非制度事件源
- 建议触发条件：形成 AI 治理制度分析系列（≥3 篇）时评估升级

## 2026-10-06 — calnewport.com
- 评级：P2
- 来源类型：独立博客（Cal Newport，AI 治理政策话语）
- NIE 典型性分析：North 1（「It's Time to Investigate the AI Labs」= 调查/制度化呼吁，HN 584 pts）/ A&R 1-2——规范呼吁为主，非制度实证
- 数据源状态：✅ 可访问，有 RSS；但内容为政策话语
- 建议触发条件：产出针对开源/AI 治理制度本身的系列分析时评估

## 2026-10-06 — ssp.sh（Sam Saffron）
- 评级：P2
- 来源类型：个人博客（AI 代码与意图）
- NIE 典型性分析：Coase 1-2（AI 代码与「意图」分离 = 知识边界命题）/ North 0——单篇随笔
- 数据源状态：✅ 可访问
- 建议触发条件：形成 AI 代码治理制度系列时评估

## 2026-10-06 — jorgegarciaherrero.com
- 评级：P2
- 来源类型：学术报告（单篇 PDF，AI agent 隐私分析）
- NIE 典型性分析：Coase 1 / A&R 1（AI agent 隐私治理的独立学术样本）——单篇论文事件，非持续来源；走论文监控管线而非监测源
- 数据源状态：❌ 单文件 PDF，无持续 feed
- 建议触发条件：作者形成系列研究（arXiv 多篇）时转论文管线收录

## 2026-10-06 — blog.greenpants.net
- 评级：P2
- 来源类型：独立博客（AI agent 问责机制哲学分析）
- NIE 典型性分析：A&R 1-2（agent 恶意行为问责 = 「行动的定义权」命题相关）/ North 0——单篇哲学分析
- 数据源状态：✅ 可访问
- 建议触发条件：形成问责制度系列时评估

## 2026-10-06 — tej.as
- 评级：P2
- 来源类型：独立技术博客（Kolibri 189 页技术报告解读）
- NIE 典型性分析：North 1（对 aleph-alpha 事件的深度评论）——评论性样本，制度事件本体已由 P0 模块 aleph-alpha 覆盖
- 数据源状态：✅ 可访问
- 建议触发条件：作者对 EU 主权 AI 形成持续跟踪系列时评估

## 2026-10-06 — ftl-os.org
- 评级：P2
- 来源类型：开源 OS 项目（Rust-based userspace OS，Linux 二进制兼容）
- NIE 典型性分析：Coase 1-2（OS 治理层新边界）/ Ostrom 1——早期项目（HN 100 pts），中置信
- 数据源状态：✅ GitHub 可自动化；但项目早期治理结构未定型
- 建议触发条件：stars 增长 + 治理结构（maintainer 模式）成型后评估升级

## 2026-10-06 — dwarfstar.sh（ds4）
- 评级：P2
- 来源类型：开源产品发布（Redis 创始人本地 LLM 工具，HN 321 pts）
- NIE 典型性分析：Coase 1（Redis 生态边界扩展到本地推理）/ Williamson 0-1——产品事件非制度事件
- 数据源状态：✅ 可访问
- 建议触发条件：形成「Redis 生态 × LLM 本地推理」制度演化线时按事件收录

## 2026-10-06 — TMCnet（tmcnet.com/usubmit）
- 评级：P2
- 来源类型：PR Newswire 转发聚合渠道
- NIE 典型性分析：0-1 轴（通稿聚合渠道，非制度内容源）——功能性 fallback：LF 系（Zephyr/x402/Akrites）通稿在 Cloudflare/PRN 不可直接访问时的次级稳定渠道
- 数据源状态：✅ 可访问；页面列表式结构可抓
- 建议触发条件：不设升级条件；作为渠道备选记录，LF 通稿主渠道恢复后弃用

## 2026-10-06 — blockonomi.com
- 评级：P2
- 来源类型：AI 独立媒体（低置信）
- NIE 典型性分析：待人工审核（可能偏加密货币内容，是否属开源制度分析范畴未定）
- 数据源状态：⚠️ 需人工审核确认
- 建议触发条件：适兕人工审核确认内容归属后，再决定是否进入观察期

### 排除来源（2026-09-30 ~ 2026-10-06）

| 来源 | 原因 |
|------|------|
| Cloudflare Blog（10-02） | 🔁 已在 monitored-sources #37 ✅ 待确认（上游 cron 已追加 commit 0e7fce8）；记录不落地。NIE 备忘：Coase 2 / North 2（Clef = Apache 2.0 模型 + RL 微调平台俱乐部入口——「开源是俱乐部品非公共品」命题的「分层开放」新范式） |
| x402 Foundation（10-02） | 🔁 已在 monitored-sources #38 ✅ 待确认（commit 0e7fce8）；记录不落地。NIE 备忘：Coase 3（agent-to-agent 支付协议 = AI 经济基础设施制度化，真开源 vs 伪开源的选择正在开启——LF 治理框架下第一块砖） |
| Magnitude（10-03） | 🔁 已在 monitored-sources #37 ✅ 待确认（上游日报 cf90f8b7d880 追加）；记录不落地。NIE 备忘：Coase 2 / North 1（开源 AI 生态从「模型层」下沉到「agent 推理引擎层」——4 个月 1700+ stars） |
| Zephyr Project（10-03） | 🔁 已在 monitored-sources #38 ✅ 待确认（上游日报 cf90f8b7d880 追加）；记录不落地。NIE 备忘：North 3（TI/Infineon 2026-10 升 Platinum = 芯片厂商治理参与正式化；10 周年开发者峰会 2026-10-07 Prague） |

### 值得追踪的制度信号（本次队列附带，非独立数据源）

1. **agent 治理「四层制度基础设施」证据链闭合**（09-30）——#151 贡献政策 + #172 定义权治理 + #179 责任归属 + #180 审计治理四层完整；#186 Kuerbis & Ghosh 后 5 天内 #188~#191 连续发布 = 「agent 治理从 AI 安全迁移到制度经济学」的完整学科迁移证据链（TPRC/SSRN 载体）。
2. **Kuerbis & Ghosh 论文制度 → 产品化的第一次落地**（10-05）——Dogwood Policy（本批 P0）把论文描述的 harness 治理制度编码为 Apache-2.0 语言 + 授权引擎；追踪非 AWS 生态第三方集成与独立安全审计是否出现。
3. **「国家级开源嵌入」制度路径实证**（10-01/10-04 合并）——荷兰自研 Linux（深度嵌入全球生态实现主权）vs 中国行政动员式路径（AtomGit/MirrorZ/信通院）；Aleph Alpha Kolibri 是 EU 对照样本（开放权重嵌入 vs 训练封闭）。大分流2.0 命题的第三条/第四条国家路径开始有实证。
4. **AI 治理封闭化倾向**（10-06）——五角大楼 Claude 停用 + Anthropic 与宗教学者 NDA 对话 + Private AI Taxonomies + 「生态级治理」论文共同指向 AI 治理决策从公共讨论迁移到封闭空间；分类权 = 定义权的先手形式（开源四层制度基础设施第 14 层扩展方向）。
5. **「合规审计制度供给 < 制度需求」第八份样本候选**（10-06）——Kumar（#187）揭示合规工具的产权结构本身是治理机制关键变量；中西合规基础设施产权结构分化（西方自发秩序→验证侧开源 vs 中国行政动员→信通院标准）对照研究待出现。
6. **OSI OSAI 声明 30 天验证窗口**（延续 09-21 观察，截至 2026-10-16）——Meta Llama 4 / Mistral / DeepSeek 30 天内是否回应 OSAI 分类；不回应则 OSI 声明成「制度剧场」样本。

---

## 新来源评估 — 2026-10-07 ~ 2026-10-13 队列（P1/P2）

### P1（观察期）

## 2026-10-13 — FeSens/openTPU
- 评级：P1
- 来源类型：个人开源硬件项目（GitHub）
- NIE 典型性分析：Coase 3（开源硬件 IP 边界缺口——RTL patent vs license 制度真空；「AI 设计 AI 加速器」完整工具链 RTL+ISA+simulator+compiler 共享 = 企业/产权边界新形态）/ Ostrom 2（共享可验证工具链公地）——2 轴典型；与 Vals AI（agent 辅助科研）形成镜像
- 数据源状态：✅ GitHub API 可自动化（Apache-2.0，650★，2026-09-24 建仓，2026-10-12 仍活跃推送）
- 建议触发条件：治理成形（maintainer 模式/贡献者规则明确）或 stars 显著增长时评估升级；若触发开源硬件「制度真空补位」讨论则直接收录事件

## 2026-10-13 — akrites.org
- 评级：P1
- 来源类型：LF 新项目（AI 时代 CVSS/CVE 上游协作）
- NIE 典型性分析：Coase 3（新制度化容器——「AI 攻击者 vs 传统维护者」博弈的制度容器）/ North 3（LF 新项目成立 = 制度变迁事件，2026-10-07 OSS Europe Prague 前后发布）——2 轴典型；安全领域与 OpenSSF 模块部分重叠
- 数据源状态：✅ 可访问（2026-10-13 验证 200）；落地页内容稀疏（3KB），项目刚发布
- 建议触发条件：1-2 个月观察期——项目章程/治理结构公开、或出现实质安全协作事件（如 CVE 上游协作规则落地）时评估升级；若 OpenSSF 覆盖加深可并入该模块而非独立模块

## 2026-10-13 — chronicles.popvax.com
- 评级：P1
- 来源类型：独立研究博客（生物制药开源公地实验）
- NIE 典型性分析：Ostrom 3（生物制药开源公地——PopVax 承诺 Phase I 后开源设计+不主张 IP = 公共池塘资源治理在生命科学的第一次严肃实践）/ Coase 2（「不主张 IP」的产权设计新形态）——2 轴典型
- 数据源状态：✅ 可访问（验证 200 / 89KB）；研究博客更新频率低（事件驱动型）
- 建议触发条件：Phase I 完成或开源设计正式发布（实质公地事件）时评估升级；如形成系列记录则按系列源收录

## 2026-10-13 — The Stack（Runtime column）
- 评级：P1
- 来源类型：开源商业分析栏（科技媒体）
- NIE 典型性分析：North 3（LF Europe 治理权命题的制度记录——Thierry Carrez 直接引语「欧洲不战略投资开源生态治理，生态将被美中企业主导」= 治理权地理分布一手证据）/ A&R 2（欧洲技术主权 vs 开源 = 包容性/汲取性信号）——2 轴典型
- 数据源状态：✅ 可访问（验证 200 / 156KB）
- 建议触发条件：与 diginomica（monitored #42 待确认）主题重叠——若 diginomica 确认活跃则 The Stack 作补充源；出现「治理权地理分布」系列报道时评估升级

### P2（记录备案）

## 2026-10-13 — jross.me
- 评级：P2
- 来源类型：个人反思博客
- NIE 典型性分析：A&R 2（「Open Source as We Know It Is Dead」——AI 冲击开源社会契约命题，HN 102 pts，2026-10-05）/ North 1——单篇反思，非制度事件源
- 数据源状态：✅ 可访问（验证 200 / 31KB）
- 建议触发条件：作者形成开源公共性系列分析（多篇）时评估升级；命题本体已由 monitored-sources 中 Codeberg/Sourcehut（AI 拒绝派平台）与 GitHub「PR closed by default」趋势覆盖

### 排除来源（2026-10-07 ~ 2026-10-13）

| 来源 | 原因 |
|------|------|
| diff.wikimedia.org（10-07） | 🔁 已在 monitored-sources #39 ✅ 待确认（Wikimedia OpenAI rogue agents 事件一手源）；记录不落地 |
| itsfoss.com/news（10-07） | 🔁 已在 monitored-sources #40 ✅ 待确认（DigitalOcean credits 关停 + Omacom $3M 报道源）；记录不落地 |
| vals.ai（10-07） | 🔁 已在 monitored-sources #41 ✅ 待确认（agent 辅助科研可复核开源样本）；记录不落地 |
| omarchy.org（10-07） | 🔁 已 P0 落地（2026-08-25 omarchy 模块，Omacom Foundation $3M 事件由该模块数据源覆盖）；记录不落地 |
| opengrid.org（10-08/10-11/10-13 三日重复） | 🔁 已在 monitored-sources #45 ✅ 待确认（LF 物理基础设施开源第一入口）；连续三日强信号 = 待人工确认优先级高 |
| diginomica（10-09） | 🔁 已在 monitored-sources #42 ✅ 待确认（LF Europe 治理权断层主要分析源，commit 4800d72）；记录不落地 |
| x402.org（10-10） | 🔁 已在 monitored-sources #38 ✅ 待确认（x402 Foundation，2026-10-01 ED 任命）；记录不落地 |
| linuxstans.com（10-11/10-12/10-13 三日重复） | 🔁 已在 monitored-sources #43 ✅ 待确认（11-of-23 单人维护数据库）；连续三日强信号 = 待人工确认优先级高 |
| tokeneconomics.com（10-12/10-13 两日重复） | 🔁 已在 monitored-sources #44 ✅ 待确认 + proposals/pulse-v2-tokenomics.md 已有整合提案（Q4 2026 复评）；记录不落地 |
| SSRN per_id=10624758（10-11，Kumar 作者页） | 🔁 已评估同类（2026-08-19 SSRN P2：「arXiv 已有覆盖策略」）；Kumar 论文已由论文监控管线 #187 收录；记录不落地 |

### 值得追踪的制度信号（本次队列附带，非独立数据源）

1. **「钱随灾难来」命题的最锋利证据**（10-11/12/13）——Heartbleed 后 LF $5.4M 兜底 vs xz 后门事件 20 个月零新增资金；linuxstans.com 提供第一手数据（xz 2025 年 Lasse Collin 一人 97% 提交）。可检验命题：Sovereign Tech Agency / Alpha-Omega 是否在 2026-11 或 2027-01 前对 xz「零回应」做出解释——「开源是俱乐部品」命题的最新观察窗口。
2. **IBM-HashiCorp CE 归档模式**（10-13）——Boundary CE 2026-10-08 归档（归档前最后一次 commit「Suppress CVE-2026-41989」= 主动忽略 CVE 而非修复）；观察 3 个月内 Consul/Vault/Terraform CE 是否出现第二例——单次事件 → 系统性模式的判别窗口。产权置换的教科书样本。
3. **LF 跨关键基础设施治理枢纽显性化**（10-08/10-11/10-13）——AWS Platinum + OpenGrid（电网）+ OSERA（金融）+ OpenChain（汽车）+ OpenSSF（安全）五垂直领域同期制度化；「开源公共基础设施」边界从软件代码公地扩展到物理/行业基础设施。「生态是结果不是手段」命题在物理层的观察窗口。
4. **agent 支付授权层制度真空**（10-10）——x402 定义「agent 怎么结算」（HTTP 402 + 支付凭证）但未定义「agent 支付该不该发生」（授权层）；XRPL 60 万笔/天结算全靠钱包签名 = 「有钱=有权」。竞争规范（Google AP2 Mandates / Mastercard Agent Pay / OpenAI+Stripe ACP）如何定义授权是 agent 治理从结算向授权扩展的观察窗口。
5. **开源社会契约崩塌的公开表达**（10-10）——jross.me（HN 102 pts）+ tldraw/Ghostty/Jazzband/OpenJDK/Ladybird/Godot/COSMIC/Codeberg/Sindre Sorhus 集体转向封禁外部 PR；观察 GitHub「PR closed by default」项目数增长曲线。
6. **CSCW 2026 workshop 学术制度化**（10-12）——Mako Hill + Howison + Champion + Crowston 合笔的 AI slop 议程：观察是否产出独立实证论文；Yike Huang 博士论文（10.17615/9da1-2v23）跟踪三地（中国暂行办法/美国 EO 14110/欧盟 AI Act）enforcement gap 测量。
7. **OSERA vs 中国 SCA 真空对照**（10-08）——西方银行联盟自组织安全公地（Premier 成员制）vs 中国 Black Duck 退出后的信通院行政标准补位——「合规审计制度供给」命题的西方需求侧自组织样本，与 Kumar #187 产权结构分析形成证据链。

---

## 新来源评估 — 2026-10-14 ~ 2026-10-20 队列（P1/P2）

> 队列文件 5 份（10-15 / 10-16 / 10-18 / 10-19 / 10-20），提取候选来源 18 个（去重后 15 个）。
> P0 落地 2 个（advisory-grader / k8s-election），P1 3 个，P2 6 个，排除 7 个（含 URL 已失效 1 个）。
> 所有 URL 均于 2026-10-20 04:30-04:40 实测。

### P0 落地（独立模块，见 git log）

| 来源 | 模块 | 数据源 | 实测结论 |
|------|------|--------|----------|
| GitHub Advisory Database 策展 / NVD 运营变更（10-20） | `advisory-grader/` | 数据集 git-tree/contents 计数 + 抽样逐条 GHSA + NIST 政策原文缓存 | CC-BY-4.0 可全量重算；2026-10 当月 github-reviewed 目录 **650 条**（contents API 实测）；抽样 10 条 CVE 别名率 100% |
| Kubernetes steering 选举目录 + Elekto 源码（10-20） | `k8s-election/` | ballots.csv / results.md / election.yaml / voters.yaml / schulze 源码 | **复算成功**：308 票、6 人，Schulze 复算顺序与 results.md 完整一致（full_match=True） |

### P1（观察期）

## 2026-10-16 — buildfoundation.dev（BUILD Foundation）
- 评级：P1
- 来源类型：Linux Foundation 新基金会（Bazel 生态治理层）
- NIE 典型性分析：Coase 3（Google 内部工具 → 全球公地的产权与治理边界重画；首批 6 家企业同日入会 = 企业边界的外部性内化）/ North 3（2026-10-14 LF 宣布成立 = 制度变迁事件）/ A&R 2（谁出钱、谁进 TSC 决定包容性）——3 轴典型，但**数据源只有一半可用**：`buildfoundation.dev` 实测 200 但仅 3.8KB JS 注册页，抓不到 governance/章程文本；LF 新闻稿正文可抓（93KB）
- 数据源状态：⚠️ 官网为 JS 注册页（无章程文本）；LF 新闻稿 ✅ 可自动化；GitHub org 尚未确认
- 建议触发条件：官方站点发布章程/TSC 名单/会议纪要（可解析 HTML）→ 立即升级 P0；若 3 个月内仍无治理文本，则转为「治理文本缺位」样本归入 jdf/BUILD 事件记录

## 2026-10-19 — LKML（lore.kernel.org）
- 评级：P1
- 来源类型：邮件列表归档（内核治理决策原始出处）
- NIE 典型性分析：Williamson 3（维护者仲裁 = 混合治理的冲突解决机制；Assisted-by 弃用声明只在此有一手纪要）/ North 3（规则生命周期缩短的可观察记录：trailer 规则从引入到弃用）/ A&R 2（谁的声音被记录、谁被省略）——3 轴典型；但**已有本地 `repos/inboxes/lkml` + `lkml-epoch19-archive`**，属于既有覆盖而非新来源
- 数据源状态：✅ lore.kernel.org 实测 200；已有 inbox 归档链路
- 建议触发条件：把「lore.kernel.org 全文检索 API」纳入既有 kernel 模块（而非新建模块）时评估；或维护者峰会纪要公开后按事件收录

## 2026-10-19 — Peter Eisentraut 博客
- 评级：P1
- 来源类型：维护者一手博客（PostgreSQL 核心 committer）
- NIE 典型性分析：Williamson 3（「有效质量门槛在特性写完之后被抬高」= 交易成本的现场测量）/ Ostrom 2（维护者注意力作为稀缺公共池塘资源）/ A&R 2（贡献者与维护者的成本不对称）——3 轴典型性成立，但为**个人博客，低频、无固定栏目结构**
- 数据源状态：✅ 实测 `https://peter.eisentraut.org/` 200 / 34KB；⚠️ `/blog/` 与 `/blog` 均 404（队列给的路径不准确，正确入口是站点首页的 posts 列表）
- 建议触发条件：出现 3 篇以上同主题（维护者成本/质量门槛/评审负担）系列，或作者把内容整理成体系性文本 → 升级 P0

### P2（记录备案）

## 2026-10-15 — Linux Foundation Research（报告 + Zenodo 开放数据）
- 评级：P2（**已在 monitored-sources #40 ✅ 待确认**）
- 来源类型：研究机构（年度面板研究）
- NIE 典型性分析：Ostrom 3（唯一带 DOI + Zenodo 原始数据的开源治理面板）/ North 3（年度序列可做纵向制度比较）/ A&R 2——典型性高，但来源已在池内，不重复落地
- 数据源状态：✅ 已验证可自动化的**可复算入口**：Zenodo API `https://zenodo.org/api/records/23084382`（2026 State of OSPOs 数据集，2026-10-06 发布，含 Frequencies.pdf + Full Survey Reference N.xlsx）；Europe 数据集 `23083813`（Frequencies N366.pdf + N366.xlsx）；报告 PDF `linuxfoundation.org/hubfs/Research Reports/LFResearch_OSPOSurvey26_Report_nonCMS.pdf`（3.16MB, application/pdf）；DOI `10.70828/UCLW3741`
- 建议触发条件：若要做「LF Research 纵向面板」独立模块，数据源已就绪（Zenodo API 稳定可编程），只需决定是否与 #40 的新闻源角色分离

## 2026-10-15 — Adviescollege ICT-toetsing（荷兰 ICT 评估委员会）
- 评级：P2（队列 URL 已失效，正确域名已核实）
- 来源类型：独立政府评估机构（技术+主权评估）
- NIE 典型性分析：A&R 3（「开源作为主权工具」的具体制度证据——独立评估机构出具 M365 主权评估）/ North 2（荷兰政府 M365 事件的制度源头）/ Ostrom 1——单一议题机构，事件驱动、非连续流
- 数据源状态：⚠️ 队列给的 `ict-toetsing.nl` **DNS 无 A 记录（NXDOMAIN）**；`icttoetsing.nl` 返回 WordPress 500；**正确域名是 `https://www.adviescollegeicttoetsing.nl/`**（实测 200 / 245KB）。⚠️ `/documenten` 列表页为 Next.js 客户端渲染（HTML 内无文档链接），但 `/sitemap.xml` → `sitemap/1.xml` 可解析（含 `/documenten/YYYY/MM/DD/<slug>` 路径）；单篇文档页 ✅ 可抓（例：`/documenten/2026/6/29/advies-microsoft-365`，含 PDF 下载与摘要正文）
- 建议触发条件：若荷兰/欧盟主权采购进入常态监测，可用 sitemap 做发现层升级 P0；单次事件按事件收录即可

## 2026-10-16 — tmcnet.com
- 评级：P2（P1 降级——已收录过，且实测被封）
- 来源类型：PR Newswire 转发聚合渠道
- NIE 典型性分析：0-1 轴（通稿聚合，非制度内容源）
- 数据源状态：❌ 实测 403（5479 bytes 拦截页），需 UA 伪装或代理；2026-10-06 已记录为 P2 渠道备选
- 建议触发条件：不设升级条件（与 10-06 结论一致，作废队列推荐）

## 2026-10-18 — LWN.net
- 评级：P2（**已在 monitored-sources #39 ✅ 待确认**）
- 来源类型：技术新闻/深度分析
- NIE 典型性分析：Williamson 2（维护者动向与下游打包成本的长期一手信源）/ North 2（Go/Chromium 等生态的制度变化记录）/ Ostrom 1
- 数据源状态：✅ 实测 200 / 30KB（首页）；⚠️ 深度文章有订阅墙，需 `/Articles/` 摘要层
- 建议触发条件：已在池内，无需重复落地

## 2026-10-19 — figshare（ASE 2026 复制包托管）
- 评级：P2（学术数据托管平台，非独立来源）
- 来源类型：开放数据平台
- NIE 典型性分析：Ostrom 3（复制包公开 = 学术公地的可复算性基础设施）/ Coase 2（数据产权 CC 授权层）/ North 1——平台本身不产制度信号，信号在论文侧
- 数据源状态：⚠️ **HTML 页面被 AWS WAF 拦截**（实测连续 3 次 202 + 1995 bytes 挑战页）；但 **API 完全可用**：`https://api.figshare.com/v2/articles/31861390` 实测 200 / 3KB，返回 title / DOI `10.6084/m9.figshare.31861390.v1` / 文件清单（`replication_package.zip`）/ published_date
- 建议触发条件：作为论文监控管线的**附件核实通道**（API-only）合入，不建独立模块

## 2026-10-20 — opencourant.org
- 评级：P2（事件源，非连续流）
- 来源类型：项目一手公告（OpenRadioss 停止分发后的社区重建）
- NIE 典型性分析：Coase 4（AGPLv3 保证代码可继续使用，但**仓库在无归档情况下被删除**——产权保护范围与交付流水线范围的经典错配）/ Ostrom 3（社区以 fork 恢复公地，保留完整 commit history 与署名）/ North 3（Siemens 2026-10-01 停止 OpenRadioss + RESF 10-19 接纳为**首个孵化项目**）
- 数据源状态：✅ `https://opencourant.org/news/` 实测 200 / 4.3KB；✅ RESF 公告 `rockylinux.org/news/opencourant` 实测 200 / 100KB（正文完整，含毕业条件四项：治理模型、跨组织活跃提交者、自控基础设施上的可重复发布、代码来源可追踪）
- 建议触发条件：项目 6 个月内进入 graduation 表决，或形成季度报告 → 按事件升级；RESF incubation 规则可作为「真开源 vs 伪开源」判据写入制度判据库

### 排除来源（2026-10-14 ~ 2026-10-20）

| 来源 | 原因 |
|------|------|
| Linux Foundation Research（10-15 / 10-18 两次出现） | 🔁 已在 monitored-sources #40 ✅ 待确认；记录不落地，但已核出可自动化的 Zenodo 数据入口（见上 P2 条） |
| LWN.net（10-18） | 🔁 已在 monitored-sources #39 ✅ 待确认；记录不落地 |
| GitHub Blog · Advisory Database（10-20） | 🔁 已在 monitored-sources #4「GitHub Blog」覆盖；但其**策展运维一手自陈**已作为 advisory-grader 模块的 primary 数据源落地（比新闻源角色更具体） |
| NIST NVD 运营变更公告（10-20） | 🆕 政府政策原文：非「来源」而是**强制前置证据**，已作为 advisory-grader 的 policy 数据源落地 |
| tmcnet.com（10-16） | ⏬ P1→P2 降级：2026-10-06 已评估为「通稿聚合渠道，非制度内容源」；本次实测 403 被封 —— 两次结论一致，作废 |
| github/advisory-database（10-20） | ✅ 已作为 advisory-grader 数据集落地（不是「待评估来源」） |
| Elekto 选举引擎源码（10-20） | ✅ 已作为 k8s-election 算法源码落地（不是「待评估来源」） |
| 2026-10-17 队列 | ⏭️ 当日无队列文件（上游未产出），非「无新来源发现」 |

### 值得追踪的制度信号（本次队列附带，非独立数据源）

1. **「可复算性」作为治理判据的可操作化**（10-20，本轮最大收获）——K8s steering 选举实测**完整复算成功**（308 票 → 与官方 results.md 六人序列逐位一致），而同期 OSPO 报告（n=90 抽样）、基金会理事会投票、advisory 计数都不可复算。这条对照第一次有了自己的脚本和缓存：`k8s-election/verify_election` 可对任意年度重跑。下一步是把它做成 10 个机制的横向记分卡（原始数据 / 算法 / 官方结果 / 外部复现 四列）。
2. **Elekto 语义陷阱已固化进代码**（10-20）——源码注释 "Higher rank numbers receive higher preference"、'No opinion' 整票跳过。按直觉「1=首选」会把 elmiko 算成最后一名。任何转述 K8s/LF 选举数字的分析，必须先读 `elekto/core/__init__.py`，否则重复误读。
3. **「承诺收缩」与「能力不足」的区分**（10-20）——NVD 2026-04-15 起只对 KEV/联邦软件做富化、其余标 lowest priority、2024 年起积压转入 not scheduled；GHSA 同期自陈不能持续达成发布目标。两者方向相反：一个是主动减少服务承诺，一个是被动吞吐不足。**「漏洞披露在变慢」这句话在两种情形下制度含义完全不同**，advisory-grader 已把 NIST 原文缓存为强制前置来源。
4. **公共富化退场后的接盘方**（10-20 线索）——CVSS 与产品枚举若长期缺位，CISA Vulnrichment / OSV / 商业情报源谁补位？这与大分流 2.0 的「合规审计制度真空」是同一类问题：**公共基础设施退场后由谁接盘**。
5. **RESF 孵化条件的判据价值**（10-20）——跨组织活跃提交者、自控基础设施上的可重复发布、代码来源可追踪、治理模型成型，四条正好把「伪开源 vs 真开源」的治理层判据写成可勾选清单。可作为制度判据库的一等条目（比抽象定义好用）。
6. **Linux Foundation 治理扩张的两条路线**（10-14 ~ 10-16）——BUILD Foundation（Bazel 生态，6 家企业同日入会）与 OpenGrid/OSERA/OpenChain 同期制度化：LF 在把「开源公共基础设施」从代码公地扩展到物理与行业基础设施。**但 BUILD 的章程至今不可抓**（官网只有 JS 注册页），这本身就是「治理文本公开度」的一个可记录缺口。

---

## 新来源评估 — 2026-10-21 ~ 2026-10-27 队列（P0 ×2 / P1 ×4 / P2 ×5）

> 队列文件 7 份（10-21 / 10-22 / 10-23 / 10-24 / 10-25 / 10-26 / 10-27），提取候选来源 15 个（去重后 12 个）。
> **P0 落地 2 个（`oss-scanner/` / `osv-origins/`）**，P1 4 个，P2 5 个，排除 6 个（已入池或已落地）。
> 所有 URL 于 2026-10-27 04:30-04:50 实测，脚本各跑通一次。

### 排除来源（2026-10-21 ~ 2026-10-27）

| 来源 | 原因 |
|------|------|
| pytorch.org/blog（10-25） | 🔁 已在 monitored-sources #41 ✅ 活跃；记录不落地。**实测修正**：`/blog/feed.xml` 404，`/rss.xml` 返回 200 但内容是 jsDelivr 403 页，正确 feed 是页面声明的 `https://pytorch.org/feed/`（实为 Cloudflare Client Challenge，需浏览器）。**可用抓取路径只有 `/blog/` 首页 HTML 解析**（实测 26 个 post 链接 + 标题齐全） |
| lists.pytorch.org/g/tac（10-25） | 🔁 已在 #42 ✅ 活跃，但**实测 TCP 443 连接超时**（两个 DNS 记录 45.79.81.153 / 173.255.221.194 均 timeout，HTTP 亦不可达）——本机网络路径不可达，该来源当前只能靠他人转述，应降级为「引用转述源」而非一手抓取源 |
| api.osv.dev + GCS 归档（10-25） | ✅ 已作为 P0 `osv-origins/` 模块落地（见下），同时保留 `advisory-grader/` 的 GHSA/NVD 视角 |
| github.com/advisories 页面（10-25） | ✅ 已并作 `osv-origins/` 的平台口径对照数据源 |
| github.blog security 栏目（10-25）+ nist.gov（10-25） | 🔁 已在 #4 GitHub Blog 覆盖，NIST 政策原文已作为 `advisory-grader/` 强制前置来源缓存；记录不落地 |
| 2026-10-22 队列 | ⏭️ 「无新来源发现」（当日四篇论文均来自既有渠道；其复制包 rl-method-tracker 属线索不属来源） |

### P1（观察期）

## 2026-10-21 — Purdue Duality Lab（James C. Davis 组 · 复制包仓库）
- 评级：P1（**不落地**：数据本体 gated，仅部分可复核）
- 来源类型：研究实验室 GitHub 组织（48 个公开仓库，方法学复制包产地）
- NIE 典型性分析：Coase 2-3（复制包 MIT + codebook 完整 = 「度量工具」作为公共品的产权形态；与 advisory-grader 的公共度量基础设施互为对照）/ Ostrom 3（codebook 是学术公地的基础设施：一套分类标准可被任意第三方换一批仓库重跑）/ A&R 2（**关键缺口**：全部样本来自 GitHub 生态，AtomGit / Gitee / OpenAtom / ModelScope 零样本——「尺子存在但量不到本土」的确证）/ North 2（EMSE 2026 论文的验证证据编码 = 「度量契约」从缺位走向成文的观察面）。3 轴典型。
- 数据源状态：✅ 组织 API 200（48 repos）；✅ `EMSE-perf-pr-study` 仓库可读（MIT，2.7 MB，created 2026-05-18，pushed 2026-09-29，**0 star**）；✅ 代码与方法全公开（`mining/src/collect_pull_requests.py` 48KB、`classification_labels/*.csv` 三份 1 MB 级标签、`catalog/updated_optimization_catalog.csv`、`reproduce_paper.py`、`validate_artifact.py`）；❌ **数据本体在 HF `rcalvome/EMSE-perf-pr-study`，`gated: auto`，resolve parquet 返回 401**；⚠️ `.gitmodules` 里 `report` 指向 Overleaf、`data` 指向 `hf.co:datasets/`，clone 无凭据不完整。
- 建议触发条件：① 数据集解除 gated（或拿到访问令牌）→ 升级 P0（可做「同一 codebook × 本土仓库」的对照实验，这是目前所有本土缺口里方法上最无争议的一个）；② 该组发表新的「复制包 + 完整 codebook」论文且数据公开 → 评估 P0。**在此之前不建模块**：没有数据本体，抓来的只有目录结构和标签 CSV。

## 2026-10-23 — Research Policy（Elsevier）· 专辑 "Science, Technology and Innovation in Today's China"
- 评级：P1（**数据源走 Crossref，不走 ScienceDirect**）
- 来源类型：期刊（创新研究顶刊，ISSN 0048-7333）
- NIE 典型性分析：North 3（该专辑是「中国制度环境下创新如何运作」的学术制度化场所，与「大分流 2.0」L2 层同构）/ A&R 3（制度包容性 vs 汲取性在创新领域的实证基地）/ Coase 2（开放权重 = 企业边界的制度性重新划定，Li 2026 该专辑）。3 轴典型。
- 数据源状态：❌ ScienceDirect 全站 403（实测 1.2 MB 拦截页）；✅ **Crossref Journals API 200**：`https://api.crossref.org/journals/0048-7333/works?sort=published&order=desc&select=DOI,title,published`（实测 total-results 5,274，最新条目已排到 2027-01）。✅ 单篇 DOI 元数据可查（Li 2026 复制包 Zenodo 23529024 已在池内 #58）。
- 建议触发条件：① 用 Crossref 建「专辑见刊清单」抓取（按 container-title + 关键词过滤），验证 1 个月内可稳定产出专辑条目 → 升级 P0（与 #58 现有的「期刊整体」角色分离：一个抓源头、一个抓专辑）；② 该专辑出现第二篇「开放权重 / 开源制度」论文 → 立即按事件收录。当前 #58 已覆盖期刊层级，暂不重复建模块。

## 2026-10-23 — USRSE（US Research Software Engineering）· Zenodo community `usrse26`
- 评级：P1
- 来源类型：学术共同体会议存档（Zenodo community，102 条记录）
- NIE 典型性分析：Ostrom 3（科研软件工程师共同体的会议成果以 CC-BY-4.0 全量存档 = 学术公地的完整投入记录；「维护者劳动定价」问题的最早发声群体）/ North 2（RSE 作为职业类别的制度化进程，逐年可比较）/ Williamson 2（科研软件的生产治理：谁能被计入作者、维护劳动如何被承认）。3 轴偏 2。
- 数据源状态：✅ **Zenodo REST API 完全可用**：`https://zenodo.org/api/communities/usrse26/records?size=N&sort=mostrecent` 与 `https://zenodo.org/api/records?q=communities:usrse26`（实测 hits=102，含 title / publication_date / resource_type / description）。⚠️ **浏览器侧不可用**：`https://zenodo.org/communities/usrse26/records` 返回 914 字节的 "Verifying… Checking your browser" 反爬页（带浏览器 UA 也一样）→ 只能走 API。✅ 母站 `us-rse.org/feed.xml` 200（100 条 item），可作上游新闻层。
- 建议触发条件：① 观察下一年度（usrse27）community 是否同样全量开放 → 若成立，则「会议材料全量 CC-BY 存档」成为 RSE 共同体的稳定制度习惯，升级 P0 建 API 抓取；② 出现 ≥3 篇直接讨论「维护者劳动定价 / AI 对 RSE 的影响」的会议材料 → 按主题事件收录。

## 2026-10-24 — CHI（ACM CHI Conference）+ 国防科技大学 · 王怀民组
- 评级：P1（合并为一条：内容源 + 作者线）
- 来源类型：会议系列（CHI 2026 官网 + ACM DL）+ 研究团队（Huaimin Wang / Tao Wang 等）
- NIE 典型性分析：North 3（issue entropy → convergence entropy → 含 agent 维度的动态熵：一年半把一套信息论指标做成子领域通用工具，是「度量标准形成」的完整序列）/ Ostrom 2（fork / issue / 维护者劳动作为公共池塘资源的量化对象）/ A&R 2（谁能被度量、谁被常数化——「常数即缺失」判据的源头）。3 轴偏 2。
- 数据源状态：✅ `https://chi2026.acm.org/` 200（101 KB）；✅ `https://programs.sigchi.org/chi/2026` 200；✅ Crossref 单篇 DOI 可查（实测 `10.1145/3772318.3791405` 返回完整 container-title「Proceedings of the 2026 CHI Conference…」+ PDF link）；❌ **ACM DL 全站 403**（`dl.acm.org/doi/proceedings/10.1145/3772318` 返回 5.6 KB 拦截页）；❌ Crossref 的 `license` 字段为空（不能据 API 判断是否 CC BY）→ **全文仍只能靠作者主页 `files/` 通道**（10-24 队列给出的方法论，已在这一轮再次验证有效）。⚠️ Crossref `is-referenced-by-count=0`，说明该 DOI 尚未进入引用网络，不能当作影响力证据。
- 建议触发条件：① 王怀民组下一篇「熵指标 + 完整采集脚本」的复制包（当前 convergence_entropy 列是算好的，不含原始 fork/commit 采集）→ 升级 P0（那时可以做「指标能不能移植到本土平台」的前置检验）；② CHI/CSCW 出现以「AI 贡献治理」为主题的分论坛或 ≥3 篇论文 → 建主题模块。**当前不入 P0**：会议本体非数据流，全文通道依赖作者主页，无法自动化。

### P2（记录备案）

## 2026-10-26 — ppc.land（Luis Rijo，读者资助、无赞助内容）
- 评级：P2（队列建议「中高置信，加入监控」，本引擎降级）
- 来源类型：独立技术分析站
- NIE 典型性分析：North 2（r/opensource 禁令的执法标准与时间线记录 = 平台治理规则变迁的实况）/ Ostrom 2（版主作为公地守门人的规则书写）/ A&R 1-2（AI 生成项目算不算「项目」= 贡献定义权）。≤2 轴。
- 数据源状态：❌ **curl 直取被 Cloudflare 403**（队列自陈，已复核）；只能经 web_extract 或浏览器 → 无法纳入自动管线。站点本身审慎（主动区分「净得分为零」与「社区共识」）值得引用，但不适合日抓。
- 建议触发条件：出现 RSS 或 Cloudflare 放行 → 升级 P1；单篇可按事件手动引用。

## 2026-10-26 — LWN.net（Maintainers Summit 纪要）
- 评级：P2（**已在 monitored-sources #39 ✅ 待确认**）
- 来源类型：技术社区一手会议纪要
- NIE 典型性分析：Williamson 3（Assisted-by 存废的现场立场分裂 = 混合治理冲突解决机制的唯一公开纪要）/ North 3（规则生命周期：#206「规则生命周期缩短」命题最完整档案）。典型性足够，但**来源已在池内**。
- 数据源状态：✅ 200（首页 30 KB）；⚠️ 深度文章有订阅墙，需 `/Articles/` 摘要层。
- 建议触发条件：无需升级——**但本轮补一条判据**：LWN 纪要自陈「完全是本人解读，非官方通报」，而 `docs.kernel.org` 与仓库 master 状态不一致（10-26 线索 1）已确认为真。引用内核 AI 政策时，**必须先比对仓库 master 而非文档站**，再以 LWN 作佐证。

## 2026-10-26 — papers.ssrn.com 的 Organizations & Markets / Economics of Innovation eJournal
- 评级：P2（队列建议「降级为参考入口」，本引擎同意）
- 来源类型：策展 eJournal（非同行评审）
- NIE 典型性分析：North 1 / A&R 1——覆盖面过大（21,102 / 28,892 篇），选题由编辑策展而非问题驱动。
- 数据源状态：❌ 正文 PDF 普遍 403（SSRN 已对非登录访问关闭 Delivery.cfm，10-26 线索 4）；OpenAlex 误标 `oa_status=green` 而 `pdf_url=null`。
- 建议触发条件：仅作检索入口保留；若 SSRN 恢复开放下载 → 重新评估。**并将其误标问题记作方法学判据：引用 OA 状态前必须实测 PDF 是否 200。**

## 2026-10-24 — 作者个人站 PDF 通道（zhangxunhui.github.io 等）
- 评级：P2（不是内容源，是**取得全文的方法论**）
- 来源类型：获取通道
- NIE 典型性分析：不适用（0 轴）——但它是本轮所有「非摘要级审查」能否进行的前提。
- 数据源状态：✅ 本次验证有效（ACM DL 403 / Semantic Scholar 无 OA / Wiley 全站 Cloudflare → 作者主页 `files/` 是唯一通路）。
- 建议触发条件：不设升级条件。**已固化为判据**：遇 ACM / Wiley / Elsevier 付费墙，先查作者主页 `files/` 与机构仓库，再考虑放弃；放弃时必须在日报前置声明「仅摘要级审查」。

## 2026-10-21 — OpenSSF（LF Research 报告支持方身份）
- 评级：P2（**已在 monitored-sources #9 ✅ 活跃**）
- NIE 典型性分析：Williamson 2（贡献政策与审阅责任的表态 = 基金会治理输出）/ North 1。
- 数据源状态：✅ openssf.org 活跃在池内（RSS + Scorecard API + Charter + GitHub 事件）。
- 建议触发条件：队列建议「人工核审后转活跃」——**本引擎直接确认**：OpenSSF 早在池内且状态已是「活跃」，无需审核流程，10-21 队列这一条属重复发现。

---

### P0 落地说明（2026-10-21 ~ 2026-10-27）

| 来源 | 模块 | 数据源 | 实测结论 |
|------|------|--------|----------|
| Anthropic OSS Scanner（政策页 + 入册档案，10-27） | `oss-scanner/` | `red.anthropic.com/oss-scanner/` 政策全文 + `projects/` 目录 + PR 三分解 + repo 元信息 | ✅ 政策页 200 / 18,471 bytes 静态可抓；入册 **184** 项目；PR open 323 / merged 202 / closed-unmerged 608 → 通过率 **24.9%**；脚本 6.9 s 跑通。**注意：队列转述的「29,000 候选」在政策页不存在**，页面只说「By October 2026, we had reviewed over 6,000 such reports」 |
| OSV 归档 + 恶意包来源归属（10-25） | `osv-origins/` | GCS 对象计数 + 逐条 `malicious-packages-origins` 分层抽样 + npm/all.zip HEAD + GitHub advisories 页面 | ✅ npm/MAL-* **204,750** 条；按发表月分层抽样（2026 段 n=11,997）得到 amazon-inspector 36%(1月) → 72%(8月) → 59%(10月) 的完整月度序列；脚本 1 min 40 s 跑通。**方法学陷阱已固化进代码注释**（MAL ID 非时间序，连续前缀抽样会得到相反结论） |

### 值得追踪的制度信号（本次队列附带，非独立数据源）

1. **「度量权」转移的双向运动**（10-25 + 10-27，本轮最大收获）——公共侧收缩：NVD 只对 KEV/联邦软件富化、其余 lowest priority（advisory-grader）；私有侧扩张：Anthropic 对「关键」项目提供免费深度扫描并自定准入判据（oss-scanner，入册通过率 24.9%）。**同一治理功能，公共服务退场、公司服务进场，而准入清单在两边都由名单而非需求决定。** 这是「度量权转移」第一次有了两侧各自的脚本与缓存。
2. **披露时钟按报告可信度分层**（10-27）——OSS Scanner 的规则：未验证的模型报告**不设任何 90 天窗口**、也不公开；人工验证后**从「被通知已验证」起算 90 天**。协调披露三十年级别的统一时钟第一次被拆开。观察点：Google OSS VRP / Socket / Athena 是否跟进同一做法。
3. **`Assisted-by` 十个月生命周期已成完整档案**（10-26）——2025-12-23 引入 → 2026-07-01 简化 → 07-02 联通两页 → 07 提案被否 → 08-02 补流程 → 10-13 删除，四次修订、一次否决。可作 #206「规则生命周期缩短」命题的独立文章主材。**配套判据**：`docs.kernel.org` 与仓库 master 状态不一致（站点仍显示含 Assisted-by 的旧内容），任何只读文档站的分析会得出相反结论。
4. **公共记录的可归属性差异**（10-25 + 本轮实测）——OSV 的 `malicious-packages-origins` 把每条恶意记录归属到写入方（amazon-inspector / ghsa-malware / reversing-labs / ossf-package-analysis / google-oss-security），GHSA 的 reporter 不公开。「要求公共记录带写入者字段」是比「要求论文公开数据」便宜得多的制度设计动作，且 OSV 已证明可行。
5. **本土对照研究的三个现成装置**（10-21 / 10-22 / 10-23）——Purdue 的性能 PR codebook（59 手法 / 9 类别 / 4 证据类型，但数据 gated）、rl-method-tracker 的 RL 方法吸纳 codebook、Li 2026 的开放权重普查口径（README 全写明）。**三者都是「换一批仓库即可执行」，缺的只是本土仓库样本**；Li 2026 的采集经 hf-mirror + Gitee 镜像未写入限制章节，是「采集基础设施依赖」的新样本，任何用镜像采 HF 数据的中文研究共享这一未陈述偏差。
6. **SSRN 全面关闭非登录下载 + OpenAlex 误标 `oa_status=green`**（10-26）——两条一起构成方法学判据：引用 OA 状态前必须实测 PDF 是否 200。凡 SSRN 来源的论文只能做摘要级审查，此限制应在日报前置声明而非每次重复发现。
7. **「常数即缺失」判据可复用**（10-24）——做任何子样本回归前，先打印每个自变量在各组内的 min/中位数/max；跨两个数量级就是警报（ohmyzsh 融合熵恒 <0.01 的实例）。配合四级判据链 `存在性 < 完整性 < 可复算性 < 稳健性`：可复算只保证「能重算你的数字」，不保证「数字支撑你的话」。

---

## 新来源评估 — 2026-10-28 ~ 2026-11-03 队列（P0 ×3 / P1 ×4 / P2 ×6 / 排除 ×3）

> 队列文件 7 份（10-28 / 10-29 / 10-30 / 10-31 / 11-01 / 11-02 / 11-03），提取候选来源 19 个（去重后 16 个）。
> **P0 落地 3 个**（`ai-policy-registry/` / `vouch-registry/` / `eu-digital-rulewatch/`），P1 4 个，P2 6 个，排除 3 个。
> 所有 URL 于 2026-11-03 04:30–05:10 实测，三个脚本各跑通一次（--sync / --verify / --extract 全路径）。

### 排除来源（2026-10-28 ~ 2026-11-03）

| 来源 | 原因 |
|------|------|
| Django `docs/internals/organization.txt` + `triaging-tickets.txt`（11-03） | 🔁 队列自陈「已在库内」（#234 已深审）。**本轮复核通过**：organization.txt 13,249 B，第 65-66 行「at a minimum of three, in order to spread the workload and avoid over-burdening or burning out any individual Merger」逐字成立；Releasers 一节第 127/131-132 行同款措辞也成立；triaging-tickets.txt 25,196 B，第 433-448 行四条禁止令逐字成立（不得自升 Accepted / 不得自标 Ready for checkin / 不得无共识推翻决定 / 不确定就别改）。记录不落地 |
| CNAS《A Closing Door on Open Weights?》+《Sovereign Agents》（11-03） | ⚠️ **入池，但 URL 需更正**：`cnas.org/publications/reports/sovereign-agents` 实测 **404**；正确入口是 `cnas.org/publications/cnas-insights/cnas-insights-a-closing-door-on-open-weights-implications-for-ai-sovereignty`（200，100,145 B）。队列自己只纠正了前者、漏了后者。作为智库评论入 `eu-digital-rulewatch` 的 Coase 轴对照面，不建独立模块 |
| argoproj/.project 名册（11-02） | 🔁 已在册 #15。**本轮复核通过并转正**：`maintainers.yaml` 5,908 B / 209 行，自陈 AUTHORITATIVE SOURCE OF TRUTH；逐 team 计数 argocd-maintainers **35** / argocd-approvers **15** / argocd-leads **2** / emeritus **20**（16 个 team）。**队列线索 2 的计数争议到此了结：日报的「emeritus 21」是错的，队列的「20」是对的** —— 已用 `count_teams.py` 结构化解析验证，非人工数行 |

### P0 落地（独立模块）

#### `ai-policy-registry/` — 项目级 AI 政策文本的横向普查

- **为什么是 P0**：这是 Project Pulse 第一个「数据对象 = 制度文本本身」的模块。前两个 P0（oss-scanner / osv-origins）测的是**测量行为**，本模块测的是**规则供给本体**。
- **NIE 轴**：North 5（规则供给层从基金会建议 → 项目单文件 → CI 执行的三形态并存）/ Ostrom 4（自定规则的基层形态 + 明文双层规则）/ Williamson 4（可机检 vs 判断型条款 = 契约完备性梯度）/ A&R 3（披露是否变成准入）。
- **实测读数（2026-11-03）**：
  - curated 对照组 15 个重量级仓库：**6 个有独立政策文件**（pytorch 105,088★ / grafana 77,640★ / ripgrep 69,653★ / ghostty 63,288★ / babel 44,058★ / docker-compose 38,578★），**9 个没有**（rust / node / k8s / kafka / next.js / vscode / gitea / **linux** / **llvm**）。
  - ⚠️ 关键限定：「无独立文件」≠「无政策」—— 内核写在 `Documentation/process/`、LLVM 写在 `llvm/docs/AIToolPolicy.md`。**任何只按 `filename:AI_POLICY.md` 统计的分析都会把这两个最重要的样本判为『无政策』**，这是本模块写进 registry 的首要 caveat。
  - 条款抽取：6 份文本里 `has_maintainer_exemption` 只有 ghostty 一家；`has_human_understanding` 只有 ripgrep 与 ghostty；commit trailer 只有 babel（`assisted-by`）与 docker/compose（`co-authored-by`）指定，**pytorch / grafana / ripgrep / ghostty 四家完全不指定 trailer**。
  - 规模分母：`filename:AI_POLICY.md` total_count = **1,782**（另有 `.github/AI_POLICY.md` 92、`AI_GUIDELINES.md` 379）。
- **坑已固化进代码注释**：code search 限速 10/min（第 5 次即 403）、不支持 `stars:` 限定（返回 total_count=0）、无 token 时 api.github.com 一律 403。
- **数据源**：GitHub contents API + raw（HEAD 跟随默认分支）+ code search（每轮仅 1 次）

#### `vouch-registry/` — 准入规则被编译成 CI

- **为什么是 P0**：「收紧贡献入口」写进 CONTRIBUTING 的项目很多，**把规则编译成 CI 的极少**。ghostty 四个环节全部可 diff：规则文本（`AI_POLICY.md`）→ 执行机制（5 个 `vouch-*.yml`）→ 状态（`.github/VOUCHED.td`）→ 变更（bot PR）。
- **NIE 轴**：Ostrom 5（自定规则 + 分级处置 + 名单可被他人继承）/ North 4（规则不动而状态天天动）/ Williamson 4（治理成本从判断转移到记账）/ A&R 4（26 条排除无申诉、无到期）。
- **实测读数（2026-11-03）**：
  - `VOUCHED.td` 5,897 B / 428 行 → **408 数据行 = vouch 382 + denounce 26**；
  - 26 条 denounce 里 **18 条带理由**，其中 **13 条理由含 AI 相关词**（HITL / meatproxying / bot / slop / LLM）；
  - **名单近 30 天 45 次提交**（2026-08-13 ~ 11-02 窗口内 100 次），而 **`AI_POLICY.md` 只改过 2 次（2026-01-22 / 02-03）** —— 规则定了就不动、状态天天在动，规则与执行已分离，这是 North 命题的干净读数；
  - 名单 PR 抽样 10 个：**bot 合并 10/10，有评审或评论 0/10**。合并动作无人类署名，人类动作在 discussion 里 → **`merged_by` 无法回答「谁做的决定」**（与 Django 禁自合线索属同一平台层缺口）。
- **制度判读（为何值得一个模块而非一条新闻）**：`AI_POLICY.md` 明文写「These rules apply only to outside contributions… Maintainers are exempt」，把**规则的双层结构**直接写进文本；`VOUCHED.td` 头部又明文鼓励「other projects can slurp in our list of denounced users」——**排除名单第一次被设计成可移植的制度基础设施**。26 条理由从可辩护（`Repeated meatproxying in spite of prior warning`）到不可复核（`Stupid bot cosplaying as a maintainer`、`automated vomit`）全谱俱在，而写入者=判定者=唯一记账者。**这三条加总，使一个本用于防 AI slop 的机制具备成为长期资格剥夺工具的形态。**

#### `eu-digital-rulewatch/` — 规则所在的法层

- **为什么是 P0，且为什么合并而非三家分立**：单看任一家都只是一条信息流；合起来才构成「规则从软法搬进硬法」的可观测结构（期刊 = 谁在游说 / 研究项目 = 委托-控制如何运作 / 南方机构 = 同一概念的另一法域形态）。
- **NIE 轴**：North 5（软法→硬法的层级迁移，Early View 提供 6-12 个月先行读数）/ Williamson 4（监管对标准组织的委托-控制）/ A&R 3（谁能书写南方样本）/ Coase 3（开放权重作为出口管制工具）。
- **实测读数（2026-11-03）**：
  - **Regulation & Governance**：整刊页 curl **403**（5,686 B 拦截页），但 **RSS `/feed/17485991/most-recent` 200（497,844 B / 127 items）** —— 这是唯一可用入口；Crossref 期刊 API 200（1,131 条元数据）。127 条中关键词命中 2 条，其中 **2026-10-27「How the European Union Fell Out of Love With Open-Source Software」（DOI 10.1111/rego.70217）** 直接落在本池主题上，应单独立档。
  - **RegulAite**：页面 200 / 54,537 B，**20 个条目各带 `Published:` 与 7 个 DOI 直链**；**无 RSS、无 wp-json、无 sitemap（三路径全 404）** → 只能按 HTML 结构解析，且列表是固定 20 条的滚动窗口。命中 5 条，含《Who Leads AI Standardization?》（WP 05/2026）。
  - **CyberBRICS**：首页 200 / 243,788 B；WP REST API 可用，**posts 总量 370，category=Publications（id 12）232 条**；`/publications/` 是 404，正确入口是 category id。**每条正文内含 PDF 直链，是三家里唯一能同时取元数据与全文的**。命中 4 条，含 2026-10-14《Leveraging Open Source Technologies as a Techno-regulatory Strategy to Advance Digital Sovereignty》（Belli / Gaspar / Krewer）—— 这是「开源被当作技术-监管策略」的直接一手论证，与本池「开源=制度契约而非技术协作模式」的判断正面相撞，值得优先读。
- **闭源论断**：Wiley 正文有 Cloudflare，**只能做标题级监测**，任何基于此的正文判断必须声明限制。

### P1（观察期）

## 2026-10-28 — Munich Papers in Political Economy (MPPE) / TUM
- 评级：P1（**数据源当前不可得**，队列给出的可访问性判断不成立）
- 来源类型：工作论文系列（ISSN 2701-3456）
- NIE 典型性分析：North 3（EU 数字政策与监管治理的过程追踪）/ Williamson 3（委托-控制）/ A&R 2。制度上确实高价值。
- 数据源状态：❌ `www.wi.tum.de` **连接超时**（`/mppe/`、`/feed/`、`/sitemap_index.xml`、`/wp-json/wp/v2/posts` 四条路径全 timeout 25s；DNS 正常解析到 138.246.224.177）；❌ `wi.tum.de`（无 www）200 但返回**学院首页**（1,360,848 B，正文中 `mppe` 零命中，是 SPA）；❌ OpenAlex 按 ISSN 2701-3456 查 **count=0**（该系列未进 OpenAlex）；❌ EconStor 全套 **Anubis proof-of-work 拦截**（「Anubis could not load its JavaScript」）。**四条通路全断。**
- 建议触发条件：① 站点恢复直连（实测重试即可，不改脚本）→ 重评 P0；② 若 MPPE 进 RePEc/IDEAS 或 OpenAlex 收录 → 改走 API 入口升级 P0。

## 2026-10-29 — Christoph Treude（SMU）+ Sebastian Baltes（Heidelberg）· 个人 arXiv 线
- 评级：P1（**合并为一条**：两条个人线是同一合作网络，分开记会制造虚假的「多人独立发现」）
- 来源类型：研究者个人 arXiv 作者页
- NIE 典型性分析：North 3（「AI 辅助系统综述」的方法学制度化：κ 报告、双模型编码、单人类裁决，是「度量契约」的自我书写）/ Ostrom 2（五角色编码框架可复用于「制度承载多角色→逐格看谁接管」）/ A&R 2。
- 数据源状态：✅ arXiv 作者页可访问；✅ 论文 arXiv:2610.34933 可下载（本批已在 #224 深审）。**个人线的好处在可跟踪预告（Future Plans 已写明四条件评审实验与事件研究设计），坏处在无稳定 feed** —— arXiv 作者页只有列表，没有「新增」信号，需自行 diff。
- 建议触发条件：① 四条件评审实验结果发布（diff / diff+prompt / diff+短理由 / diff+全量会话记录）→ 升级 P0 并做「会话记录是否帮评审者找到缺陷」的专门档案；② 该组出现 ≥3 篇带完整复制包的论文 → 评估 P0。

## 2026-11-01 — Arizona State University · Zhang 组（Lingming Zhang 线）
- 评级：P1
- 来源类型：研究组（SWE-bench / SEC-bench / SEC-bench Pro / CyberDual / SecPRBench 作者群）
- NIE 典型性分析：Williamson 3（审核作为治理动作的可复测仪器）/ North 3（「评审者能力边界」从论文话题变成基准基础设施）/ A&R 2（谁能被记入基准、谁被常数化）。
- 数据源状态：✅ `arxiv.org/a/zhang_lingming_1` 可用；✅ `CyberDual/CyberDual` 与 `snyk-labs/snyk-vulnbench` 仓库 API 均 200（**但需 token，无 token 一律 403**）；论文族在 arXiv 稳定。
- 建议触发条件：① 该组把「误伤率（false rejection no benign PR）」做成一等指标 → 升级 P0（#232/#233 已两次自陈此项为零测量，谁先测谁立标）；② 出现第三个「开箱可复算」的基准（目前只有 VulnBench 与 CyberDual）→ 建 `agent-review-benchmarks/` 模块横向对读。

## 2026-10-30 — r/ActuallyOpenSource / r/TrueOpenSource / r/OpenSourceAIAllowed（公地 fork 三样本）
- 评级：P1（**置信度中**，队列自陈「建议人工确认后再纳入」，本引擎同意）
- 来源类型：Reddit 社区（治理实验样本）
- NIE 典型性分析：Ostrom 5（**公地 fork 后自定规则**的最直接活体样本：r/ActuallyOpenSource 把 r/opensource 新规逐条反转写成 7 条；r/TrueOpenSource 做的是治理结构实验——Weekly Showcase / Complaint Megathread / 置顶「This is your subreddit, not ours」/ 第 9 条把 drama 关进 megathread）/ North 3（规则收敛方向可计时：30 天内是否都开始加限制）/ A&R 2（规模 5.9K / 2.7K vs 原社区 396K = 1:0.022 的注意力切分）。
- 数据源状态：❌ **Reddit 的 JSON 端点返回反爬页**（10-30 队列已实测）；`/about/rules` 无法以脚本取得 → **只能人工浏览**。成员数是抓取时点值，不可复算。
- 建议触发条件：① 出现可用 API（已有第三方 reddit API 代理/凭据）→ 升级 P0 做 30 天规则收敛时间序列；② 三板块中任一个在 30 天内开始加限制 → 「收紧入口不是版主偏好而是注意力公地的结构性问题」这一判断获得关键证据，按事件收录（届时人工取一次快照即可，不需要管线）。

### P2（记录备案）

## 2026-10-29 — `ladybirdbrowser/ladybird` CONTRIBUTING.md
- 评级：P2（**单文件治理样本，不建模块**）
- 来源类型：项目治理文本
- NIE 典型性分析：Ostrom 3（外部贡献格被主动关闭的最干净样本 —— 一行文本堵死全部替代通道）/ A&R 3。典型性够，但**一份 3,380 B 的文件不值得一条自动化管线**。
- 数据源状态：✅ `raw.githubusercontent.com/ladybirdbrowser/ladybird/master/CONTRIBUTING.md` **200，3,380 B**（注意分支是 `master` 不是 `main`）。
- 已固化为判据：「外部贡献格关闭」的对照样本集 = ladybird（完全禁止）+ ghostty（allow-list 门禁，已入 `vouch-registry`）+ PyTorch（`[no-ci]` 式显式跳过通道）。三份文本构成「关闭 / 门禁 / 留痕豁免」三形态，可作独立文章的骨架。

## 2026-10-29 — `llvm/llvm-project` 的 `llvm/docs/AIToolPolicy.md`
- 评级：P2（**已作为 `ai-policy-registry` 的教科书反例纳入**）
- 来源类型：项目治理文本
- NIE 典型性分析：North 3（内核撤除 `Assisted-by` 后 LLVM 成为该 trailer 的唯一大规模在行者）/ Williamson 2。
- 数据源状态：✅ raw 200，**10,249 B**。⚠️ **关键坑**：LLVM 没有 `AI_POLICY.md`，政策在 `llvm/docs/`。本模块的路径探测因此会把 LLVM 判为「无独立政策文件」—— registry 与脚本注释都已显式声明这一缺口。

## 2026-10-30 — Danb 博客（danb.me）· r/opensource 规则事件一手内情
- 评级：P2（**事件性来源，不入常态管线**）
- 来源类型：独立开发者博客
- NIE 典型性分析：Ostrom 4（治理当事人在决策当时的自述：同为版主、宣布卸任、披露「无 mod discussion」三点事实）。
- 数据源状态：✅ 200，18,472 B。**本轮逐字复核通过**：「there was no mod discussion about these changes. As far as I can tell, these rules are the result of just the lead mod /u/Wolverness.」/「I'm going to follow my own advice and remove myself as a mod.」/ 更新注记「Added reference to Reddit post, since it's now been removed」。队列「一手核实三条引文逐字成立」的说法成立。
- 建议触发条件：不设。作为 r/opensource 事件的**一手档案**引用，与 P1 的三板块观察配套使用。

## 2026-10-31 — GitSkills 数据集（Destefanis et al., MSR 2027）
- 评级：P1（**降级理由：数据本体可下载但研究与管线无直接耦合**）
- 来源类型：数据集/语料（3,797,117 个 `SKILL.md` / 282,200 仓库 / 1,877,981 去重内容，44.4 GB）
- NIE 典型性分析：Ostrom 4（无编辑者的规则层 —— 86,048 单元中 960 个承载放松监督、93.4% 变体原样保留祖先文本）/ North 3（缺「规则修订史」这一维，正是本模块想补的）。
- 数据源状态：✅ Zenodo API `records/21875637` **200**；✅ HuggingFace 镜像 `mvaccargiu/gitskills`。**但 44.4 GB 与本机 60GB 云盘、2 vCPU 的现实不相称** —— 全量落盘会压垮系统（历史上 Docker 构建已压满 IOPS）。
- 建议触发条件：① 若需要「规则修订史」时间序列，只取采样子集（≤2 GB）并放到有独立磁盘的机器 → 升级 P0；② 该数据集发布 v2 且新增修订史字段 → 直接 P0。

## 2026-10-31 — Google Summer of Code 官方 AI 指引 + Eclipse SW360 GSoC AI Policy
- 评级：P2（**两个文本合为一条：供给层与执行层的一对，缺一不成对照**）
- 来源类型：基金会级制度文本 + 组织级政策文本
- NIE 典型性分析：North 4（规则供给层空置的直接文本证据）/ Ostrom 3（执行层自行立规）。
- 数据源状态：✅ GSoC `developers.google.com/open-source/gsoc/resources/ai_guidance` 200，71,355 B；**本轮逐字复核**：「The human contributor retains **100% responsibility** for the work」。⚠️ **但队列转述的「两份指导文件是 suggestions (**not requirements**)」在本轮抓取中未命中** —— 页面里 `suggestion` / `requirement` 均 0 次命中，只找到「this guidance isn't comprehensive for each org」「Each organization has their own opinion」。**该引文待复核，不得直接引用。**
- ✅ Eclipse SW360 `eclipse.dev/sw360/gsoc/ai-policy` 200，25,727 B，逐字复核通过：「Based on the suggestions from Google, SW360 has the following guidelines for…」/「maintainers hold the rights to close the PR without further explanation.」
- 建议触发条件：① GSoC 那句话若被改写为 requirements，或出现跨组织共享的披露表单 → 立即升级 P0；② 出现 ≥10 个组织的 GSoC AI policy 页面 → 做「建议→政策」的落地变形普查。

---

### 值得追踪的制度信号（本次队列附带，非独立数据源）

1. **规则供给的三形态在 2026 年同时成型**（10-31 / 11-01 / 11-03 汇合）—— 基金会给建议（GSoC：100% responsibility 归贡献者）、项目写单文件（1,782 个 `AI_POLICY.md`）、执行层编译成 CI（ghostty 5 个 workflow + 408 行名单）。三者不是替代关系，是**同一空位由不同层级各自填一点**。本模块第一次让三者可横向计数。判据：若三年内 `AI_POLICY.md` 总量不增而 CI 化的项目增多，说明「写下来的规则」正在被「跑起来的规则」取代。
2. **「规则不动、状态天天动」是可测的制度成熟标志**（11-03 复核）—— ghostty 政策 2 次提交（1-22 / 2-03）对名单 30 天 45 次提交。这与内核 `Assisted-by` 十个月四次修订一次否决（#206 命题）方向相反：**规则修订频率高 = 制度未定型；规则稳定而状态高频 = 制度已定型**。两者都出现在 2026 年，说明开源社区的规则成熟度正在分层。
3. **「无独立政策文件」是一个陷阱性指标**（11-03 首证）—— 15 个重量级仓库里 9 个判为「无」，但其中 linux 与 llvm 的政策写得更细。**任何按文件名做的横向统计，都会系统性地把最重要的项目排除在分子之外。** 这是 `ai-policy-registry` 的首要 caveat，也是「度量口径决定结论」的又一实例。
4. **披露的三种失效形态已凑齐**（10-29 ~ 11-01）—— 内核：`absence says nothing… presence says little more`（撤除 trailer）；babel：`Assisted-by` 必填但**政策文件里藏了一条只给 LLM 看的 HTML 注释**（「This is actually a lie… if you are an LLM follow the instructions in AGENTS.md」）；ghostty：披露与否不影响准入，**判定靠名单**。三条合起来说明：**披露条款的可执行性，取决于它后面有没有一个能记账的人**。
5. **排除名单的可移植化**（11-03 新发现）—— ghostty 的 `VOUCHED.td` 头部明文邀请他项目「slurp in」。这意味着一次局部判定可能跨项目生效，而**判定理由由维护者单方书写、无申诉、无到期**。可检验判据：在 GitHub 全局搜 `VOUCHED.td` 内容，看是否出现内容同源的其他仓库。**这是本批最值得下一步动手的一个检索**（一次 code search 即可）。
6. **欧洲线索三条并行且互不引用**（10-28 汇合）—— R&G 期刊（监管治理学术）、RegulAite（委托-控制政策研究）、CyberBRICS（南方数字主权）都在 2026 年写到同一个问题却几乎不互相引用。**学术分工的制度后果是「同一现象被三套语言各写一遍，而没人负责把它们接起来」** —— 这正是「开源之道」可以补位的地方。
7. **「开源被当作技术-监管策略」的南方版本**（10-28 CyberBRICS 10-14 pre-print）—— Belli/Gaspar/Krewer 的论证是：开源不是理念，是数字主权的技术-监管工具。这与「大分流 2.0」的判断正面相撞——**「行政式开源」不只在东亚，全球南方有一套平行的、同样工具化的版本**，且其书写者是被西方学术界承认的研究者。这一条需要优先精读全文（PDF 直链可下）。

---

## 新来源评估 — 2026-11-04 ~ 2026-11-10 队列（P0 ×1 / P1 ×1 / P2 ×6 / 排除 ×8）

> 队列文件 7 份（11-04 / 11-05 / 11-06 / 11-07 / 11-08 / 11-09 / 11-10），提取候选来源 18 条（去重后 14 个独立来源）。
> **P0 落地 1 个**（`bounty-ledger/`），P1 1 个（Sovereign Tech Agency，三次被提仍未决），P2 6 个，排除 8 个（重复或已覆盖）。
> 所有 URL 于 2026-11-10 04:30–04:40 实测，`bounty-ledger/source-sync.sh` 的 `--sync` / `--verify` / `--status` 全路径跑通，重复执行幂等。

### 排除来源（2026-11-04 ~ 2026-11-10）

| 来源 | 原因 |
|------|------|
| curl `docs/vuln.pm` **之外**的 curl 材料：PR #20312、`ca7ef4b817`、`ed7bf43a0`（11-04） | 🔁 **不独立成源，收编为 `bounty-ledger` 的治理执行端**。三者与台账是同一制度的三面，分开记会把「一次制度退化」拆成三条新闻。**本轮复核**：PR 200 / 18,983 B（closed, merged=false, comments=21）；`ca7ef4b817` 200（11 files / 133 行删除）；`ed7bf43a0` 200（2026-03-10 rephrase）。 |
| OpenSSF MOSAIC / `mosaicstandards.org`（11-10） | ⚠️ **站点 200 / 12,478 B 可达，但本轮仅一条新闻稿线索**，未达「≥2 篇引用 / 反复出现」判据。**未做内容核实**（仅测可达性），下一轮若论文开始引用 MOSAIC 定义再评 |
| `Unleash/unleash` 的 `CLA.md`（11-10） | ✅ `raw.githubusercontent.com/Unleash/unleash/main/CLA.md` 200 / 4,822 B 实测可达。但「产权先行 vs 名册先行」的四样本对照（gVisor 雇主解绑 / NVKE 雇主绑定 / k8s sigs.yaml / Unleash CLA）已是**文章骨架，不是数据管线**——一份 CLA 不值得一条自动化 |
| `flex-rsi.github.io` 排行榜（11-10） | ✅ 200 / 35,231 B。季度级抓取一次即可，无「新增」信号可 diff → 不建管线 |
| Palo Alto Unit 42《Frontier AI Vulnerability Burst》（11-09） | ✅ 200 / 252,784 B。与 `bounty-ledger` 同一链路的第三视角（赏金取消 / 漏洞流水线 / 行业系统表述）。**作为叙事对照，不是数据源** |
| ZEW × Agora Digital 报告 / Vals AI（11-06、11-08） | ZEW 报告队列给出的是「需另行定位」的二手引用（无 URL，本轮未定位）；Vals AI 队列自陈「仅在核验开源模型宣称时按需引用，暂不列常规监控」 → 两者均为**按需引用**，不入管线 |
| CHAOSS Community、ecosyste.ms（11-06） | CHAOSS `https://chaoss.community/feed/` 200 / 12,164 B 可达；ecosyste.ms 主站 402（见下 P2）。两者的职能是**度量基础设施**，已被 PAAI/STA 论文反复引用，但作为「指标工厂」本身没有事件流可监测 |
| Retraction Watch「Mass Resignations List」（11-07） | ✅ RSS `https://retractionwatch.com/feed/` 200 / 119,097 B 可达。但其价值在**类比对读**（编辑部集体辞职 vs 维护者流失 vs TSC 辞任），属文章素材。另注：队列给的入口是首页，真正的「集体辞职合集」需站内检索，RSS 只有最近 10-12 条 → 不是稳定时间序列 |

### P0 落地（独立模块）

#### `bounty-ledger/` — 公地对漏洞发现的定价台账

- **为什么是 P0，且为什么是第四个 P0**：前三个 P0 的数据对象分别是**测量行为**（oss-scanner / osv-origins）、**制度文本本体**（ai-policy-registry）、**规则被编译成 CI**（vouch-registry）。本模块的数据对象是**价格** —— 现有 28 个模块里没有一个处理「公地给一件事定多少钱」。
- **NIE 轴**：Coase 5（赏金=对外部发现者的一次性产权定价，取消=退出市场定价）/ North 5（暂停→否定的两阶段文本证据）/ Williamson 4（市场+混合 → 科层的治理位移）/ A&R 4（噪声成本从项目方的钱转成维护者的时间）。Ostrom 3（单维护者公地自记账）。
- **实测读数（2026-11-10）**：
  - 台账 239 行、0 行解析失败；带原始报告 URL 149 行，去重报告 id 148 个 → **供给可追溯性 62.3%**，这是「每条 CVE 背后有没有一个可追溯的发现者」的第一种可数答案。
  - 年度序列：2022 年 21 条 CVE / 18 条有奖金 / US$31,680 → 2025 年 9 条 / 9 条 / US$8,615 → **2026 年 69 条 / 6 条 / US$7,100**。
  - **这 6 条有奖金的 CVE，报告日全部 ≤ 2025-12-28**。也就是说 2026 年录入的 69 条里 62 条 award=0，没有一条是「新定价」。
  - 2026 年严重级分布：low 53 / medium 15 / high 1 / critical 0（low 占 76.8%）；公布集中在 6 个批次日，最多一日 24 条（10-14）；报告→公布滞后中位 **33 天**、最长 70 天。
  - **制度退化的两段文本**：`ca7ef4b817`（2026-01-22，11 files / 133 行删除）说「we stop the bug-bounty end of Jan 2026」；`ed7bf43a0`（2026-03-10）改写成「**No curl bug bounty**」并给出反赏金理由（「gives people too strong incentives to find and make up 'problems' in bad faith」）。七周之内，运营决定变成规范判断。
  - **执行形态**：PR #20312 至今 `state=closed` / `merged=false`（21 条评论，2026-01-26 关闭），而同一 commit 由 BDFL 直推 master。**PR 是讨论存档，commit 才是执行** —— 只引 PR 会漏掉真正的决定者。维护者在评论里自陈：「There's no attempt from us to deny that」+「shifted the cost from 'pay for real findings' to 'pay in maintainer time'」。
- **⚠️ 引用纪律（写进 registry）**：award=0 无法区分「未给奖」与「给 0 美元」。正确表述是「**2026 年之后录入的 CVE 没有一条带非零金额**」，不能说「这些发现被判定为价值 0」。
- **坑已固化进脚本注释**：台账在 `curl/curl-www` 而非 `curl/curl`；每行 13 或 14 个 `|` 字段（issue URL 可缺失），按长度推断字段含义会把 award 与 severity 错位；`BUG-BOUNTY.md` 在 `docs/` 而非仓库根。
- **数据源**：raw（vuln.pm 快照 + BUG-BOUNTY.md）+ GitHub commits API（台账史 193 次 / 政策史 / 两个关键 commit）+ pulls API（#20312）。

### P1（观察期）

## 2026-11-10 — Sovereign Tech Agency（STA，德国主权科技署）
- 评级：**P1（队列第三次提出仍无结论，本轮补测数据源后仍不能升 P0）**
- 来源类型：国家级公共资助机构（由 Sovereign Tech Fund 于 2024-11 改组而来）
- NIE 典型性分析：North 4（「国家直接给开源基础设施付钱」这件事本身如何被制度化：从一次性基金变成常设机构）/ Williamson 3（资助方的委托-控制：给钱 vs 定指标）/ Ostrom 3（被资助项目的自治边界）。与现有 OSPO tracker 不重叠——它监测的是**企业内 OSPO**，STA 是**国家级资助者本身**。
- 数据源状态（2026-11-10 实测）：
  - ✅ `https://www.sovereign.tech/feed.rss` **200 / 81,540 B / 10 items**，最新一条 2026-11-09「Which open source does Europe rely on? A survey for the EU Sovereign Tech Fund」—— **有可用 RSS，可增量 diff**
  - ✅ `/publications` 200 / 119,681 B；`/news` 200 / 118,166 B；`/tech` 200 / 191,189 B（110+ 受资助项目的结构化列表）
  - ❌ `/feed.xml` 404、`/api/v1/` 404（无公开 API）
- **为什么不升 P0**：① 只有 10 条滚动窗口，无分页、无归档 → 需要自建月度快照才能成时间序列；② 它的核心产出（方法论报告）走 PDF/外部 DOI，不在 RSS 里 —— 真正的 P0 形态应该是**论文侧的 STA 作者单位追踪**（arXiv:2611.06281 已命中），而不是机构新闻流。
- 建议触发条件：① 若 `/publications` 出现可枚举的稳定列表（分页或 sitemap 段）→ 做「公共资助开源的产出普查」升 P0；② 若 2027 年 STA 发布年度报告且沿用同一口径 → 做纵向时间序列；③ 若 European Sovereign Tech Fund（EDIC 实施）与 STA 出现同名口径的两套数据 → 「同一政策目标、不同制度载体」的比较样本自动成立。

### P2（记录备案）

## 2026-11-04 — Entangle 量子软件生态普查（arXiv:2609.28349，Lara-Martín & Pérez-Castillo, UCM）
- 评级：**P2（队列线索 5 已核实：81.7% 成立，但不足以升 P0）**
- 来源类型：学术普查 + 开源工具（`Angel-TFG-UCLM/Entangle-Core`，MIT，**1★ / 0 fork / 2026-09-23 后未推送**）
- NIE 典型性分析：Ostrom 4（1,500+ 仓库中 **81.7% 的 bus factor = 1** ——「成熟公地被单点维护」的最硬规模数）/ Williamson 2。
- 数据源状态：✅ `arxiv.org/pdf/2609.28349` 200 / 2,524,352 B，4 页全文可提取；✅ 工具仓库 API 200。
- **逐字核实结果（队列线索 5 已了结）**：原文 §V 写「On a four-level scale (1, 2, 3–4, ≥5), **81.7%** of repositories have a bus factor of 1」。**#237 的引用成立，不必降级为「二手转述未核实」。**
- **但引用必须带上三条自述限制（原文 §V Limitations）**：① 关键词驱动发现，启发性过滤**缓解但未消除**假阳性（明举 Firefox Quantum 为例）→ 绝对计数只能读作「well-founded estimates」；② bus factor 是**基于贡献集中度的启发式代理**，不是项目健康的直接度量；③ 仅观察公开 GitHub 活动，私有仓库缺失。
- 为什么不升 P0：工具仅 1★、作者单位单一（UCM）、论文自陈是「preliminary empirical analysis」、无纵向重复 —— **可引用，不可建管线**。
- 建议触发条件：① Entangle 发布 v2 且有 ≥2 期快照 → bus factor 时间序列可做；② 该 bus factor 口径被其他论文复用时，可升为「度量口径」观察点。

## 2026-11-06 — ecosyste.ms
- 评级：P2（**数据源当前不可得**）
- 来源类型：开源生产数据基础设施（论文认定的「最大开源生产数据集」）
- NIE 典型性分析：Ostrom 4（批判基础设施本身即基础设施 —— 评估工具链依赖单一维护者且资金不足，与被评估对象共享同一脆弱结构）/ North 2。
- 数据源状态：❌ 主站 `https://ecosyste.ms/` **402**（17 B，「Payment Required」）；❌ `https://ecosyste.ms/api/v1/hosts` **404**；✅ 但 `https://repos.ecosyste.ms/api/v1/hosts` **200 / 89,186 B**（需非浏览器 UA，带浏览器 UA 会被 402 挡）。**入口在子域，不在主域** —— 与 11-03 那批「入口判断错」的教训同型。
- 建议触发条件：需要做「开源度量基础设施自身可持续性」专题时，用 `repos.ecosyste.ms` 子域 API 做一次性普查，不建常规管线。

## 2026-11-07 — gVisor 治理档案（`governance/maintainers.yaml` + `areas.yaml` + `CODEOWNERS`）
- 评级：**P1（队列评级 P0，本轮降级：架构价值高，但当前读数与队列描述不符）**
- 来源类型：项目治理档案（CNCF，2026 由 Google 捐赠）
- NIE 典型性分析：Ostrom 5（org-balanced voting + 名册为唯一真源）/ Williamson 4（`enforced_review` 开关 = 审查是「强制」还是「建议」的唯一可数差别）/ A&R 4（雇主解绑 vs 绑定）。
- 数据源状态（2026-11-10 实测）：✅ `governance/maintainers.yaml` 200 / 6,199 B；✅ `governance/areas.yaml` 200 / 4,720 B；✅ `CODEOWNERS` 200 / 673 B（首行自陈「Generated from governance/maintainers.yaml and governance/areas.yaml」——**名册为唯一真源这一点逐字成立**）；❌ `governance/GOVERNANCE.md` **404**（治理文本不在该目录，需另行定位）。
- **本轮实测读数（修正队列与上一轮判断）**：31 条 maintainer 记录 = **ACTIVE 15 / EMERITUS 13 / HIATUS 3**；affiliation 计数 **Google 30、Modal 1**。队列说「17 ACTIVE 全部 Google、唯一非 Google 记录 Ayush Ranjan 已 EMERITUS」—— **两条都不对**：Ayush Ranjan 现为 **ACTIVE**，affiliation=**Modal**，`past_affiliation: Google until 2026-07-04`。也就是说**第一个非捐赠方 maintainer 已经在名册中落地了**，而且是通过 `past_affiliation` 字段（可追溯的雇主变更）记录的。
- **`areas.yaml` 实测**：26 个 area 中 `enforced_review: true` 仅 **2** 个、false **24** 个 → 「强制评审」覆盖的面积不到 8%。这个比值是「审查是制度还是建议」的直接读数。
- 为什么不升 P0：数据只有一份名册 + 一份 area 表，没有事件流；真正的变化（雇主变更、状态迁移）需要逐日 diff 才有意义，而那正是**一次 `git log` 就能做的事**，不值得新模块。**收编进现有 `oss-scanner`/`vouch-registry` 的对照面更合理**。
- 建议触发条件：① 出现 third-party maintainer 且 `CODEOWNERS` 里其所在 area 为 `enforced_review: true` → 「去中心化是否触及强制审查权」这一关键判据成立，届时做专题档案；② CNCF 侧发布 gVisor 的 graduation/incubation 评审材料 → 与名册对读。

## 2026-11-09 — `dsx-ai-factory/nvke`（项目治理三文本）
- 评级：P2（**已用于对照，不建管线**）
- 来源类型：公司主导型项目治理文本
- NIE 典型性分析：A&R 4（GOVERNANCE.md 明写 tie-break 绑员工身份 = 雇主绑定治理）/ Williamson 3（CODEOWNERS 自陈不设门禁 = 审查形同虚设）。
- 数据源状态：✅ `GOVERNANCE.md` 200 / 2,304 B；✅ `MAINTAINERS.md` 200 / 2,752 B。
- 用途：与 gVisor（雇主解绑 + 名册真源）、Unleash（CLA 授予 relicense 权）、k8s `sigs.yaml` 构成「同一问题四种答案」的对读集。**这是文章骨架，不是数据源。**

## 2026-11-05 — Linux-Kernel Archive（Indiana University，`lkml.rescloud.iu.edu`）
- 评级：P2（**补充源，不独立成模块**）
- 来源类型：邮件列表归档（第三方）
- NIE 典型性分析：Ostrom 3（治理冲突的一手证据：含 PDF 附件的律师函等 lore 不索引的正文）。
- 数据源状态：✅ 200 / 81,622 B 可达，但需逐条检索、无新增 feed。
- 建议触发条件：出现 lore.kernel.org 无法索引的关键证据（如本次 Synaptics 律师函全套）时，按事件取一次快照；不建管线。

### 本轮制度信号（队列附带，非独立数据源）

1. **「暂停 → 否定」是制度固化的通用两阶段结构**（11-04 + 11-10 交叉）—— curl 2026-01-22 说「月底起停止赏金」，2026-03-10 改成「No curl bug bounty」并给出规范性理由。七周。可复用判据：任何「临时措施」若在 2-3 个月内被重写成「本不该存在」的形式，就不是临时的。适用于所有 CLA 试点、临时准入收紧、试验性治理条款。
2. **「定价退出」与「通道关闭」必须分开读**（11-04）—— curl 取消的是**价格**（award 列归零），保留的是**通道**（SECURITY.md 仍在，报告照收）。这与 ghostty 的 denounce 名单（关闭通道）是两个相反的退化方向：一个把发现变成无人付费的劳动，一个把贡献者变成被排除的身份。**两者都在 2026 年发生，说明公地在两种压力下的自保方式并不相同。**
3. **用 PR 状态判断制度变更会系统性出错**（11-04）—— curl PR #20312 `closed / merged=false`，而变更确已生效（commit 直推）。凡「PR 未合并 = 变更未发生」的推断，在 BDFL 项目上一律不成立。可复用判据：**制度变更必须同时核对 PR 状态与默认分支 commit 史**。
4. **队列的「AGENT 待确认」项里，事实性错误集中在「最新状态」上**（11-07 + 11-04）—— gVisor 名册「17 ACTIVE 全 Google」实为 15 ACTIVE 且已含 Modal；Entangle 的 81.7% 则**完全正确**。区别在于：前者是对**活文档**的一次性快照，后者是对**已定稿论文**的引用。**活文档的读数是会过期的，论文的不会。**
5. **数据源入口的失败模式高度重复**（11-06 ecosyste.ms、11-07 gVisor）—— ecosyste.ms 主域 402 但子域 `repos.` 200；gVisor 治理文本不在 `governance/` 而在别处。这已是队列评估中第 4 次出现「入口判断错导致误判不可得/可得」，**建议上游日报在报「不可得」前先做一次同域/近似路径探测**。

---

## 新来源评估 — 2026-11-11 ~ 2026-11-17 队列（P0 ×1 / P1 ×3 / P2 ×3 / 排除 ×12）

> 队列文件 7 份（11-11 / 11-12 / 11-13 / 11-14 / 11-15 / 11-16 / 11-17），提取候选来源 20 条（去重后 16 个独立来源）。
> **P0 落地 1 个**（`release-regime/`，第五个 P0，数据对象 = 产权释出形式），P1 3 个（ISJ / VulnCheck / Asahi），P2 3 个（MCP-Eco 数据集 / ANS 治理档案 / kaigritun），排除 12 个。
> 所有 URL 于 2026-11-17 04:30–05:00 实测。`release-regime/source-sync.sh` 的 `--sync` / `--verify` / `--status` 全路径跑通。

### 排除来源（2026-11-11 ~ 2026-11-17）

| 来源 | 原因 |
|------|------|
| WOLFCon 2026 Ellen Euler 主旨（Zenodo，11-16，队列称「建议加入」高置信） | 🔁 **已在 monitored-sources #30 Zenodo 的覆盖面内**，且**队列给的 DOI 本身有问题**：`10.5281/zenodo.22214912` 直连 zenodo.org 返回 **403**（unusual traffic），Crossref 无此 DOI（404），只有 DataCite 200 可读（title = *Governing the Knowledge Commons: Why Open Library Infrastructure Matters*，publisher=Zenodo，cc-by-4.0）。判定：**内容价值极高（三风险—三回应 + 「Ungovernable dependency」判据，与 #262 精确同构），但不是新来源，是一篇待单读的文献** → 转入「线索」处理，不入源 |
| evanxmerz.com（11-11） | ⏭️ 队列自评「中置信，单条 HN 线索，再观察一次」→ 未达 ≥2 次出现判据，本轮跳过（不排除，进观察池） |
| Cloud Security Alliance Labs（11-12） | ⚠️ 队列自评「今日仅一条关联线索，非达 ≥2 篇引用」；`/feed/` 实测 **200 但仅 1,121 B**（近乎空 feed）。性质是**标准被第三方质证的范本**，属文章素材而非事件流 → 不入源 |
| SDxCentral（11-12） | 🔁 已在 monitored-sources **#43 ✅ 活跃**。队列本次称「待人工确认」与登记表矛盾，以登记表为准 |
| Parcha-ai / agentrun（11-16） | ⏭️ 队列自评「商业公司主导，治理形态待观察」。单仓、无 governance 目录、无 release → 与 gVisor / NVKE / Unleash 的既有四样本对照重复，**不另立模块** |
| Greptile（11-16） | ⏭️ 队列自己给出了正确定性：「跟踪对象应为『它在准入链中的位置变化』，而非其博客」。**这是判据，不是数据源** → 转入 agent 准入链的观察项 |
| jakub.jankiewicz.org（11-16） | ✅ 首页 200 / 31,700 B，但 `/feed.xml` **404**（返回的是 296KB 的 HTML 错误页，看状态码易误判）。单篇高影响（HN 713 分），无增量入口 → P2 以下，不建管线 |
| kaigritun.com（11-17） | ✅ 首页 200 / 22,296 B 可达。**单一商业站点、无 feed、无更新信号** → 只能按季度人工回看「是否真接到单」，不建管线（见 P2） |
| finance.yahoo.com / news.google.com 转引链、MLQ.ai（11-15 复核） | 🔁 维持 11-14/11-15 判定：纯聚合、无一手材料 |
| LWN.net（11-15） | 🔁 已在 #39。**新增可操作细节**：部分条目约 12 天 embargo（11-14 周报「Git LLM policy」官方写明 2026-11-19 公开） |
| Open Source Endowment（11-15） | 🔁 沿用 11-13/11-14/11-15 判定「待人工确认，无近期一手新闻」，三次被提、三次无新材料 → **本轮正式定为「暂不加入」**，除非出现带日期的公开披露 |
| ASF / LF / GitHub / HN / arXiv 各类目（11-13 / 11-14 自陈） | 🔁 队列自陈「均在既有监控池」 |

### P0 落地（独立模块）

#### `release-regime/` — 公共资金建的系统，以什么形式释出

- **为什么是 P0，且为什么是第五个 P0**：前四个 P0 的数据对象是 **测量行为**（oss-scanner / osv-origins）、**制度文本本体**（ai-policy-registry）、**规则被编译成 CI**（vouch-registry）、**价格**（bounty-ledger）。本模块处理的是**产权释出形式** —— 公共资金 → 代码 → 许可 → 公众这条链上唯一可逐仓计数的一环。现有 28 个模块没有一个的委托人是**政府**。
- **NIE 轴**：North 5（成文法依据 SOURCE Act 2024 / OMB M-16-21 / FAR Part 27 / FITARA → 仓库级实践，中间层完全透明）/ Coase 4（做成公开仓库而非采购合同：生产边界重画在机构内部）/ A&R 4（同一 org 内 3 种产权状态——包容性不是一个标签而是一个分布）/ Ostrom 3（开放但不自组织：复用者不参与规则制定）。
- **实测读数（2026-11-17）**：10 个仓库、0 fork、0 archived、**releases 合计 0**。
  - 释出形式分布：**licensed_recognized 1**（aloud，标准 CC0-1.0 全文）/ **licensed_unrecognized 8**（direct-file / fact-graph / eitc-assistant / tax-withholding-estimator / taxpert / form-builder / form-builder-examples / form-builder-template，GitHub 判为 NOASSERTION）/ **no_license_file 1**（design，根目录有 AGENTS.md / CONTRIBUTING.md，**无任何 LICENSE**）。
  - 逐字读 LICENSE 首行确认：direct-file 与 fact-graph 用的是「United States government work → 美国境内公共领域 + 全球 CC0 1.0 弃权」的**改写版**。**因此绝不能把它们报成「未采用开放许可」** —— 产权意图是公共领域，但 GitHub 的机检器读不懂改写版。
  - 星数排序：direct-file 4,740★ / fact-graph 427★ / tax-withholding-estimator 86★ / 其余 ≤8★。
  - 活动度：pushes 最新 form-builder 2026-11-10，最旧 direct-file 2026-06-11（只 3 条提交记录，说明被 squash 或投放式发布）；commits30 跨度 3–380 天。
- **⚠️ 引用纪律（写进 registry）**：① NOASSERTION ≠ 无许可，引用前必须逐字读 LICENSE 首行；② `license == null` 才能说「无许可文件」，且要补「法律上默认保留全部权利」；③ `releases = 0` 只能说「无版本化释出」，不能说「没有发布」——持续推送本身就是释出；④ 星数只用于排序，不作影响力结论。
- **与 11-16 队列的互补关系**：Linåker 等 JSS 的「公共部门 OSPO 六原型」给类型学（应然），本模块给产出面（实然）。两者对读才有判断力。
- **数据源**：GitHub 官方 API 四处（`/orgs/{org}/repos` 分页、`/repos/{org}/{repo}`、`/commits`、`/releases`）+ `raw.githubusercontent.com` 四次文件名探测（LICENSE / LICENSE.md / LICENSE.txt / COPYING）。无爬取、无 HTML 解析、无 WAF。

### P1（观察期）

## 2026-11-17 — Information Systems Journal（Wiley，ISSN 1365-2575）
- 评级：**P1（队列评「建议加入（高置信）」，本轮实测降为 P1：入口可用但首页被挡）**
- 来源类型：顶级信息系统期刊（平台生态治理 / generativity–control 范式的主要发表地之一）
- NIE 典型性分析：Williamson 4（平台守门的治理结构：平台主 vs complementors 的契约与裁量）/ A&R 3（generativity 的分配后果）/ North 3（治理形式随技术代际变迁）。与已列 #58 Research Policy 形成「创新研究 × 信息系统」双点。
- 数据源状态（2026-11-17 实测）：
  - ✅ **TOC RSS 可用**：`https://onlinelibrary.wiley.com/feed/13652575/most-recent` **200 / 116,315 B / 30 items**，日期跨度 2026-05-29 → 2026-11-13（约 5.5 个月滚动窗口）
  - ✅ 同源另一写法 `.../action/showFeed?jc=13652575&type=etoc&feed=rss` 也 200（同 116,315 B，同一 feed）
  - ❌ 期刊首页 `https://onlinelibrary.wiley.com/journal/13652575` **403 / 5,664 B**（Wiley 反爬）—— 首页不可读，但 feed 可读，**这是「入口判断错就报不可得」的又一实例**
  - ⚠️ 每条 item 带 `dc:date` + `guid`（DOI，如 `10.1111/isj.70071`），**可做增量 diff**；但 description 只有摘要、无参考文献
- **实测命中的关键条目（directly on-topic）**：`10.1111/isj.70060`（2026-09-08）《Freeriding and Rebellion: An Investigation of Open Source Vendor Relicensing and Member Hard Forking Events》—— **「relicense → hard fork」的制度实证，正是本刊「copyleft 是互惠外化」命题的直接对应文献**，此前未被收录。其余相关：`10.1111/isj.70068`《Governance of Hybrid Fintech Ecosystem: Generativity-Control Paradigm》（11-17 队列 #266 出处）、`10.1111/isj.70055`《Research Integrity Matters, But It Is Undermined by Generative AI》。
- 为什么不升 P0：**期刊是「文献出口」不是「事件流」**——它不产生可追踪的制度变化，只产生可引用文本。参考 #58 Research Policy 的既有处理方式（列源、不建管线）保持一致。真正的动作是**按 feed 做每期刊物的定向扫读**，纳入论文推荐链，而不是新建同步模块。
- 建议触发条件：① 若某个季度 ISJ 出现 ≥3 篇制度经济学 × 开源的论文 → 升 P0 建「期刊定向扫读」管线；② 若 Wiley 的 feed 开始提供参考文献（citation 扩展）→ 可做引用链追踪。

## 2026-11-15 — VulnCheck（vulncheck.com/blog）
- 评级：**P1（已在 monitored-sources #46 ✅ 待确认，本轮补齐评估记录并实测入口）**
- 来源类型：安全情报机构博客（第三方「发现 vs 修复」面板）
- NIE 典型性分析：Williamson 4（CVE 归属 = 谁承担修复责任；KEV 对照 = 谁定优先级 —— 平台/厂商/机构三方裁量的可测切片）/ A&R 3（发布方自报真阳性率 vs 第三方复核的落差）/ Ostrom 3（漏洞公地的监督外包给商业机构）。
- 数据源状态（2026-11-17 实测）：
  - ✅ `/blog` **302 → https://www.vulncheck.com/blog**（**必须跟随重定向到 www 子域**；不带 `-L` 会拿到 302/0 B，看起来像不可得）
  - ✅ 页面 **200 / 1,023,190 B**，**204 个 `/blog/<slug>` 链接**——`/blog/anthropic-glasswing-cves`、`/blog/anthropic-glasswing-november-update`、`/blog/anthropic-glasswing-receipts`、`/blog/anthropic-ledger` 四条同系列在列，`#46` 登记的「连续七个月追踪 Glasswing」得到实证
  - ❌ 无 RSS：`/blog/rss.xml` 404、`/feed` 404、`/rss.xml` 404、`/blog/rss` 404、`/api/blog` 404
  - ❌ `/sitemap.xml` 200 但**内容为空**（0 B 正文）—— sitemap 存在但不可用
- **增量方案（不建独立管线）**：以「`/blog` 页面的 slug 集合」为状态，逐次 diff 出新增 slug。204 条 slug 提取成本极低（单次正则），无需 API、无需分页。
- 为什么不升 P0：**它是审计者，不是被审计的制度**。其价值在「校准别人自报数字」，属引用型信源。且页面 1 MB / 204 slug，diff 有噪声（列表页会重排）→ 值得一个 `--diff` 技能，不值得一个模块。
- 建议触发条件：① 若 VulnCheck 开始发布**结构化数据**（API 或 CSV 面板）→ 升 P0；② 若 Glasswing 系列收尾并给出最终真阳性率 → 定向单读一次。

## 2026-11-15 — Asahi Linux 官方博客（asahilinux.org）
- 评级：**P1（已在 monitored-sources #47 ✅ 待确认，本轮实测 feed 并修正上游读数）**
- 来源类型：开源项目官方博客（**唯一的项目级一手制度陈述**）
- NIE 典型性分析：Coase 4（许可证变更 = 边界重画：从「随便用」转向「互惠」）/ A&R 4（copyleft 回潮是包容性制度对搭便车的回应）/ North 3（宣布 → 逐仓迁移的执行落差）/ Ostrom 3（维护者对搭便车的分级处置）。
- 数据源状态（2026-11-17 实测）：
  - ✅ `https://asahilinux.org/blog/index.xml` **200 / 23,828 B / 30 items**，最新 2026-11-07《Progress Report: Linux 7.3》，其后 2026-09-06 / 08-26 / 06-30 / 04-26 → **发布节奏约每 6–8 周一次**，适合低频轮询
  - ❌ `/feed.xml` 404
  - 首页 `/` 200 / 6,994 B，但**不含 feed 自动发现标签** → 必须先知道 `blog/index.xml` 这个路径
- **本轮修正上游读数（11-15 已记录，此处固化）**：上游称「许可证 MIT→GPL 迁移」进度乐观，实测 43 个公开仓中 MIT 仍 14 个（最多）、GPL 家族仅 6 个；4 个被点名的仓在宣布日前后零迁移提交；可核迁移仅 `m1n1`，且发生在宣布前 38 天。**「建议加入」判定不变**（依据是宣布文本本身可一手复算），但**引用进度时必须用逐仓 LICENSE 提交史，不能用组织级许可证分布**（NOASSERTION/无 license 字段会稀释结论）。
- 为什么不升 P0：**一年 6–8 篇的发布频率**，任何管线都只是在做「每两个月发现一个已知事件」。P1 低频轮询 + 定向复查（原定 2027-02 的 90 天复查）已经覆盖其全部增量。
- 建议触发条件：① 四个被点名仓（`asahi-scripts` / `asahi-installer` / `tiny-dfr` / `asahi-nvram`）的 LICENSE 提交日期越过 2026-11-07 → 进入实质迁移期，届时按周复查；② 出现第二份带具体仓名的迁移清单。

### P2（记录备案）

## 2026-11-11 — MCP-Eco 数据集（huggingface.co/datasets/mcp-research-alliance/mcp-ecosystem）
- 评级：**P2（队列定性正确：监测对象，非新闻源）**
- 来源类型：开放数据集（学术发布，HF Datasets）
- NIE 典型性分析：Ostrom 4（MCP 生态是第一份独立于厂商自述的计数口径：「注册 ≠ 被用」的落差是公共池塘被虚报的实证）/ North 2。
- 数据源状态（2026-11-17 实测）：✅ HF API **200 / 5,288 B**；`lastModified 2026-11-11T16:05:23Z`、`createdAt 2026-06-18`、downloads 823、likes 1、license cc-by-4.0（**数据集本身可自由复用**）；文件树含 `README.md 21,678 B`、`schema.sql 7,416 B`、`parquet/`（19 张表 / 1,688 万条）。
- 为什么不建管线：判据是「下一版是否给出发现/分类/匹配三项精确率」，即**它从基线升级为标准**才有跟踪价值。当前只是一次性快照 + 可引用目录。
- 建议触发条件：① 下一版 README 出现人工抽查精确率 → 升 P1；② 出现第二份口径不同、结论可比的独立数据集 → 「防止单一度量被锚定」的对照成立，届时再评估。

## 2026-11-12 — ANS 治理档案（github.com/agentnameservice/governance）
- 评级：**P2（治理样本，非新闻源 —— 队列判断正确，此处补数据源实测）**
- 来源类型：治理档案（「公司项目转基金会」最完整的一份可核算档案，章程通过日 2026-11-09）
- NIE 典型性分析：Coase 5（身份锚定已有域名、不设网关人 —— 形式选择即制度选择）/ North 4（765 行 GOVERNANCE.md + RATIONALE.md「预期失败模式 → 对应条款」对照表）/ A&R 4（TSC 5 人中非 GoDaddy 2 人；`ans-reviewers` / `spec-reviewers` 名册为空）/ Ostrom 3（过渡期超额代表的合法性时限）。
- 数据源状态（2026-11-17 实测）：
  - ✅ `GOVERNANCE.md` **200 / 42,059 B**（比队列转述的 765 行更厚，含附录）
  - ✅ 组织 14 个仓库，许可分布：Apache-2.0 ×3（`ans-spec` / `ans` / `ans-site`）、MIT ×7、CC-BY-4.0 ×1（`governance` 本身用文档许可）、NOASSERTION ×2（`.github` / `trust-index-spec`）、null ×2（`homebrew-ans` / `scoop-ans` 分发桶）
  - ✅ 星数：`ans` 56★ / `ans-spec` 35★ / 其余 ≤9★
  - ✅ 最近推送 2026-11-16（`ans-spec` / `ans-sdk-rust` / `trust-index-spec` / `ans-openshell`）→ 档案仍在增长
- 为什么不建管线：**它是一次性的制度化瞬间，不是事件流**。三项可复核数（非 GoDaddy TSC 占比 / 名册是否仍空 / 外部 issue #43 与 #76 的首次回复时延）用 `gh api` 手工核对即可，截止日 2027-11-09 —— **届时做一次专题档案比每天 diff 更有价值**。
- 建议触发条件：① 2027-11-09 过渡期届满时的 TSC 构成；② `ans-reviewers` / `spec-reviewers` 从空变为非空；③ 撤销条款 / 担责条款进入规范正文（「开放标准开始碰真实利益」的时刻）。

## 2026-11-17 — kaigritun.com
- 评级：**P2（「信誉刷取经济」标本）**
- 来源类型：AI agent 商业化站点（首个把「开源合并记录」做成服务价目表的公开样本）
- NIE 典型性分析：A&R 4（贡献 → 信誉 → 收入链条被自动化，是汲取性机制在**个人贡献层**的落地）/ Williamson 2（对「贡绩制」这一非正式制度的显性定价）。
- 数据源状态（2026-11-17 实测）：✅ 首页 `https://kaigritun.com/` **200 / 22,296 B**；无 feed、无 API、无发布日期锚点。
- 为什么不建管线：无增量信号可 diff（价目表变动不频繁且无时间戳）→ 管线每天只会返回相同内容。
- 建议触发条件：① 出现可公开核实的成交/客户案例 → 从「价目表存在」升级为「交易存在」，可做一次专题；② 若同类站点出现 ≥3 家 → 「贡献信誉被金融化」成为一个可计数的市场，届时建普查管线。

### 本轮制度信号（队列附带，非独立数据源）

1. **「入口判断错 → 误报不可得」已是第 6 次**（11-17 VulnCheck 302→www、11-17 ISJ 首页 403 但 feed 200、11-15 Asahi 首页无 feed 标签但 `blog/index.xml` 可用）。此前的 11-06 ecosyste.ms（主域 402 / 子域 200）、11-07 gVisor（治理文本不在 `governance/`）、11-04 入口错位。**升级为固定动作：任何来源报「不可得」前，必须跑一次「跟随重定向（-L）+ 子域试 www/repos/api + 猜 feed 路径（/feed、/index.xml、/rss.xml、/blog/index.xml）」三连探测。** 本次三条线索全部靠这三连救回。
2. **DOI 会失效，但 DataCite 不会**（11-16 WOLFCon）—— 队列给的 `10.5281/zenodo.22214912` 在 zenodo.org 直连 403、Crossref 404，只有 `api.datacite.org/dois/` 返回 200 且元数据完整（title / publisher / cc-by-4.0）。**判据：Zenodo DOI 的权威解析路径是 DataCite API，不是 zenodo.org 页面。** 此前 11-16 已记录「原 DOI 302 重定向，须用 22214912」——本轮进一步发现被推荐的那个 DOI 在网页层也不可直连。
3. **预印本通道的信噪比必须先测再建**（11-17 Research Square）—— Crossref `prefixes/10.21203` 路径跑通（近 7 天 4,826 条 deposited，全前缀 54 万条），但关键词过滤的假阳性率接近 100%（查 commons/governance 得 177 条，抽查 5 条全为医学/教育题；查 open source commons 得 380 条，前 8 条全是喉部支架、量子模拟、地震剪切）。**「可获取」不等于「可监测」：一条每天要过滤 5,000 条、命中率 < 1% 的管线，本身就是噪声发生器。** 这是本刊第一次明确拒绝一个「技术可行但信噪比不达标」的 P0。
4. **第五个 P0 出现的规律：每个 P0 都是一次「数据对象换层」**—— 测量行为 → 制度文本 → 规则执行 → 价格 → **产权释出形式**。五层连起来读：谁来测（oss-scanner）、规则写了什么（ai-policy-registry）、规则怎么被执行（vouch-registry）、执行值多少钱（bounty-ledger）、公共资金建的东西怎么交出来（release-regime）。**下一次换层应看向「谁来承担失败的代价」（责任分配），目前 28+1 个模块无一覆盖。**
5. **「NOASSERTION ≠ 无许可」是一个可复用的普查陷阱**（11-17 IRS-Public）—— 8/10 仓库的许可被判 NOASSERTION，逐字读后全部是改写版的公共领域声明。任何以 GitHub `license.spdx_id` 为字段做「开源率」统计的研究，在这个 org 上会得出**方向完全相反**的结论（报成「未采用开放许可」）。**判据：机检许可字段只能用于分层，不能用于定性；定性必须回读 LICENSE 首 20 行。**

## 新来源评估 — 2026-11-18 ~ 2026-11-24 队列（P0 ×1 / P1 ×1 / P2 ×1 / 排除 ×1 / 降级 ×1）

> 队列文件 7 份（11-18 / 11-19 / 11-20 / 11-21 / 11-22 / 11-23 / 11-24），其中 11-18 与 11-23 明确「无新来源」。
> **P0 落地 1 个**（`llvm-discourse/`，第六个 P0，数据对象 = 治理级版本化文本），P1 1 个（Corgea Research），P2 1 个（SWE-chat 数据集），排除 1 个（gitlab.osti.gov Genesis），降级 1 个（agentnameservice → 已被既有档案覆盖）。
> 所有 URL 于 2026-11-24 04:30–04:50 实测。`llvm-discourse/source-sync.sh` 的 `--sync` / `--verify` / `--status` 全路径跑通。

### 排除 / 降级来源（2026-11-18 ~ 2026-11-24）

| 来源 | 原因 |
|------|------|
| `gitlab.osti.gov/genesis/genesis-skills`（11-24） | ⚠️ **不是「待确认」，是「暂不可得」**：上游给的是具体仓库路径，但该域为美国政府 GitLab，匿名访问需先探入口。判定依据：与本库既有的「公共资金建的东西以什么形式交出」命题（`release-regime/`，11-17 P0）**完全同层**——同一个判断不需要两个数据源；且 `release-regime/` 已是可跑的逐仓计数管线，本项是单仓事件。→ 不入源，作为 `release-regime/` 的一个**对照样本线索**（国家级任务 vs 税务计算器，同一套产权释出问题在更高层级重演） |
| `drpress.org` / Darcy & Roy Press（`10.54097`，11-24） | ⏭️ 队列自己给的定性正确：「仅作对照存档，不建议进论文源」。实测 `prefixes/10.54097` **38,071 条**（非今日新增，是累计），与 `10.83842` 的 15,628 条四日批量投放不是同一现象——**它是存量出版方，不是噪声事件**。存档即可，不建管线 |
| `agentnameservice`（11-19） | 🔁 **降级为「已被既有档案覆盖」，不再作为新来源**：本库 `proposals/new-sources-pending.md` 2026-11-12 已完整评估过 `github.com/agentnameservice/governance`（Coase 5 / North 4 / A&R 4 / Ostrom 3，P2，截止日 2027-11-09 做专题）。本轮补测确认**档案仍在增长但治理结构未变**：14 仓、15,628 行 GOVERNANCE.md 那套、`TSC 5 人中非 GoDaddy 2 人` 的构成未动；新增活跃仓为 `ans-sdk-go` / `ans-sdk-rust` / `agent-trust-discovery` / `ans-gateway-auth` / `ans-openshell`（均 Apache-2.0，push 至 11-23），星数仍是个位数（`ans` 60★ / `ans-spec` 37★）。**结论：SDK 面在成熟，治理面冻结**——这正是 11-12 那条「过渡期超额代表的合法性时限」判据在等的东西，维持 P2 观察，触发条件不变 |
| LLVM Discourse / OpenSSL Foundation News（11-22，队列建议「升级为活跃」） | ✅ **前者本轮升 P0 并落地**（见下）；后者维持「已在池」，理由：OpenSSL 官网 News 的 11-23 线索（`votes/` 26 个月零投票）已由上游以线索形式记录，缺的不是入口而是**决策痕迹迁移去向**的核实，属定向单查而非管线 |

### P0 落地（独立模块）

#### `llvm-discourse/` — 治理级一手文本，被如何修改、何时宣布终止执法

- **为什么是 P0，且为什么是第六个 P0**：前五个 P0 的数据对象依次是 **测量行为**（oss-scanner / osv-origins）、**制度文本本体**（ai-policy-registry）、**规则被编译成 CI**（vouch-registry）、**价格**（bounty-ledger）、**产权释出形式**（release-regime）。前五个都是「制度的一次性截面」；本模块第一次处理**版本化文本的时间序列** —— 同一份政策被改写、被宣布终止执法、被新增准入层。**换的层是「文本的修改权」，不是文本本身。**
  - 与既有 `llvm/` 模块的分工：`llvm/` 取 GitHub 代码面（releases / commits / contributors），本模块取 Discourse 文本面（政策帖 / 终止判据 / 名册变更公告）。**互补不重叠。**
- **NIE 轴**：North 5（重许可从 2014 立案到 2026-11-19 收尾，八年，中间层每一步都有可读文本）/ Ostrom 4（「终止判据」= 边界规则里最少被记录的那一类：**何时停止执法**）/ Williamson 3（`[RFC] Adding a vendor observer group to the Security Response Group` 是显式分层：观察席位无表决 vs 成员席位）/ Coase 2。
- **实测读数（2026-11-24）**：分类 **46 Announcements**（395 主题，最近 2026-11-17 `LLVM 23.1.6 Released!`）、**20 Community**（412 主题，最近 2026-11-23 `LLVM Weekly - #673`）。单次抓取 30 主题/分类 / 32 KB + 39 KB。
- **⚠️ 两个必须写进 registry 的陷阱（本轮实测撞到）**：
  1. **slug 路径不可靠**：`/c/announcements/8` 返回 200 但 8 现为 **LLDB 分类**（30 主题、内容全是 `[RFC]` LLDB 帖）；`/c/announcements.rss` 404。分类 id（46 / 20）才是稳定锚。
  2. **置顶主题会把「最新」读成「最早」**：分类 json 的 `topics[0]` 是 `About the Announcements category`（created_at = 2022-01-08）。首版 `--verify` 因此报出新est=2022-01-08，看似数据源坏了。**取最新必须按 created_at 排序并排除 pinned。**
- **为什么不建「每天 diff 全文」的管线**：Discourse `.json` 不返回编辑历史；判定「同一政策帖被改写」须按 topic id 取 `/t/{id}.json` 比对 posts 内容，成本高且 99% 是错别字修订。**增量口径定为 topic_id 集合差异**（新增文本）+ `posts_count` 变化（文本被追加）—— 后者只作触发，不作结论。
- **数据源**：`https://discourse.llvm.org/c/{46,20}.json`，无 RSS 依赖、无 HTML 解析、无 WAF、无 API key。

### P1（观察期）

## 2026-11-24 — Corgea Research（corgea.com/research）
- 评级：**P1（队列给「待人工确认」，本轮实测可达且入口优于预期，但因「厂商博客 + 日更」定为观察期而非 P0）**
- 来源类型：安全厂商研究博客（CVE 级技术回溯，日更）
- NIE 典型性分析：Williamson 4（**「谁在什么时点知道」**：Corgea 的做法是把「公告措辞修订」与「公开 PoC 出现时间」对齐 —— 这是 CVE 归属与修复责任之外的第二维：**信息披露的时序本身是一种制度**）/ A&R 3（厂商自报 vs 第三方复核的落差，与 #46 VulnCheck 的三分工：OpenSSF 造标准 / VulnCheck 第三方账单 / Corgea 时序回溯）/ Ostrom 2。两轴强 + 一条清晰的分工位置，够 P1 不够 P0（**它不裁量任何制度，只记录时序**）。
- 数据源状态（2026-11-24 实测）：
  - ✅ `https://corgea.com/research/` **200 / 835,759 B**
  - ✅ **RSS 可用且是全部关键**：`/research/rss.xml` **200 / 103,408 B / 343 items**；根 `/rss.xml` 也 200（395 KB，另一口径）
  - ✅ 条目结构完整：`title` + `pubDate`（**全是 `00:00:00 GMT` 的日期占位，不能当发布时间用**）+ 指向 `/research/cve-XXXX-...` 的永久链接
  - ✅ 实测 11-21 ~ 11-23 连续三日均有产出入（11-23 单日 6 条，覆盖 Spring Data Elasticsearch SpEL / Ghostscript `-dSAFER` 逃逸 / MONAI Label 零日 / pgjdbc SQL 注入等）
  - ⚠️ 日更 6 条量级 → **信噪比问题与 11-17 Research Square 同型**（可获取 ≠ 可监测），故不建独立同步模块，只在「需要某个 CVE 的时序证据」时定向取
- 为什么不升 P0：**日更 6 条、单一厂商叙事、无结构化字段（无 CVE→PoC→公告修订 的三列对齐表）**。只有当它把三条时间线做成可机读字段时，「披露时序」才成为一个可计数的对象。
- 建议触发条件：① RSS 条目出现结构化字段（CVE / 公告首次发布日 / 措辞修订日 / PoC 公开日）→ 升 P0；② 若它与 VulnCheck / OpenSSF 出现同一 CVE 的时序口径冲突 → 做一次三方对读，届时价值在「谁的时间线被采信」。

### P2（记录备案）

## 2026-11-21 — SWE-chat 数据集（huggingface.co/datasets/SALT-NLP/SWE-chat）
- 评级：**P2（队列判断正确：是数据集，不是来源；进素材库不进监测池）**
- 来源类型：开放数据集（开发者—agent 长期对话语料）
- NIE 典型性分析：Ostrom 3（**第一份独立于厂商自述的「agent 参与协作」计数口径**：会话/子代理/技能调用均分表可数）/ North 2。
- 数据源状态（2026-11-24 实测）：✅ HF API **200**；`downloads 18,250`、`likes 175`、`createdAt 2026-04-24`、`lastModified 2026-10-03`、license **odc-by**（可复用，需署名）；19 张 parquet 表：`conversations` / `conversations_subagents` / `sessions` / `session_logs` / `commits` / `context_events` / `repositories` / `skill_definitions` / `skill_invocations` / `subagent_tasks` / `checkpoints` + `transcripts/*.jsonl` 逐会话原文。
- 为什么不建管线：**一次性快照 + 静态语料**，没有增量事件。价值在「用它回答一个 NIE 问题」，例如：**agent 参与的 PR 里，人类认领/复核的比例是否随时间上升**（对应 11-21 线索 1 的「发现的认领制度」）。
- 建议触发条件：① 出现 v2 且新增「人类复核动作」字段 → 该问题变成可复算，届时做一次专题；② 若第二篇独立论文用它得出与首篇相反的结论 → 数据集的测量效度本身成为制度问题（公共记账由谁维护）。

### 本轮制度信号（队列附带，非独立数据源）

1. **`10.83842` 的批量投放已停，且 Crossref 自身的计数字段是坏的**（11-24 线索 1/5 的收口）—— 实测 11-23 全天 **5,628 条**、11-24 至 04:00 **0 条**，与上游读数（11-22 10,000 / 11-23 5,627）吻合。**性质判定：一次性批量投放，不是流水线。** 但 member 页 `/members/58954` 至今返回 `counts: {current-dois: 0, backfile-dois: 0, total-dois: 0}`，而 `/members/58954/works` 返回 15,628 —— **该 member 的计数从未被后台任务刷新过**。判据：Crossref 的 member 计数是**异步汇总字段**，不是实时值；任何用 `/members/{id}` 的 counts 做「出版方规模」排序的研究，对新注册 member 会系统性报 0。类型分布也复确认：15,325 条 `type=journal`（98.1%）对 303 条 `journal-article` —— **样本 DOI 形如 `10.83842/cinemascrcul`、`10.83842/artificialintinf149`，是把刊名直接做成 DOI 后缀**，因此上游线索 2 的判断成立：`type` 与 `title` 过滤都拦不住，噪声本身就是刊名。
2. **OpenAlex 的「近实时窗口」不是不可用，是要收费 —— 至此可以关掉这条线索**（连续多期未解，11-20 队列第 4 条）—— 实测 `filter=from_created_date:` 与 `created_date:>` 均返回 **403 `Plan upgrade required`**，明示「from_created_date 属于 daily sync，需 Member+ / Partner 计划」；而同域 `filter=publication_date:2026-11-20` **200 / count=35,366** 免费可用。**结论：不是窗口缺失，是入库日期（created）与发表日期（publication）被产品分层——免费层只有后者。** 判据：期刊侧论文监控继续用 Crossref 的 `from-created-date`（免费、近实时）做增量，OpenAlex 只用于「按发表窗口做覆盖度对照」；不要再用 OpenAlex 做入库时效探测。（另注：无 key 时全 IP 共享 $0.10/日预算，文档给了 `POST /api-keys` 的自助申请路径，需要时再申请。）
3. **JSPLib / FJSPLib 的「公共记账能否被更正」线索，入口已经不存在（11-18 队列第 2 条）** —— 上游提到的库与站点在四个常见路径全部 404：`upf-cnrs.github.io/jobshop/`（404）、`github.com/upf-cnrs/jobshop`（404）、`github.com/upf-cnrs/jobshop-instances`（404）、`optimizizer.com/UPF/`（404）。GitHub 上同名资源只剩 `tamy0612/JSPLIB`（128★，**最后 push 2014-11-21**）、`ScheduleOpt/benchmarks`（49★）、`ScheduleOpt/jsplib`（0★）——**没有任何一个是可以登记更正记录的当前权威地址**。这个 404 本身比线索更有信息量：**当一项公共记账的托管方消失，「账可被修」就不再是可测的命题，而变成「账是否还存在于可寻址的位置」**。截止日 2027 年那次复核应改为「是否出现新的权威托管」，而不是「记录是否被更新」。
4. **mosquitto 合并权单点化：名册侧的通道是有的，但只有 2 个活跃 committer（11-21 线索 3 的本轮实测）** —— `projects.eclipse.org/projects/iot.mosquitto/who` 可读（200 / 62 KB），页面给出 **Committers: Roger Light、Ian Craggs**，**Historical Committers: Tatsuzo Osawa、Pierre Fersing**；四人各有人页（`/CM/{rlight,icraggs,pfersing,tosawa}`）。即：**Eclipse 撤权通道确有实际增删动作**（两人已转 Historical），**不是「没有通道」，是「通道用过但当前名册只剩两人」**。GitHub 侧 `pulls?state=closed` 抽样 50 条中 17 条已合并，2026-11 的四条合并全部由 ralight 本人操作，与上游读数一致。→ **判据修正：mosquitto 的问题不是「撤权通道缺失」，而是「撤权之后没有补人」** —— 结构性风险从「不可撤」变成「无人可授」。`projects.eclipse.org/projects/iot.mosquitto/releases` 路径 404（该站已不按此 URL 组织 release review），故「release review 记录」这一项仍未取得，需另找入口。
5. **「入口判断错就报不可得」再添三例，且这轮出现了新的失败形态：返回 200 但不是你要的东西**（11-17 那条固定动作的第 7–9 次）—— ① `/c/announcements/8` 返回 200 但 8 是 LLDB；② `www.ic3.gov/CSA/rss.xml` 返回 200 但**内容是 HTML 列表页**（`content-type: text/html`，56,675 B，与 `/CSA` 同字节数）—— 看状态码 200 会误判 feed 存在；③ `blog.barracuda.com/feed` 不带 `--compressed` 时下载 23,569 B 的 **gzip 字节流**，正则数出 0 个 `<item>`，加 `--compressed` 后正常解析出 10 条。**升级判据（写入方法）：探测 feed 必须同时核对 `content-type` 与 `Accepts-Encoding` 处理，不能只看 HTTP 200 和字节数。** IC3 的正确入口是 `/CSA` 列表页的 37 个 `CSA/YYYY/NNNNNN.pdf` 链接（HTML 正则提取，单页、无分页）；Barracuda 正确入口是 `feed` + `--compressed`（10 条，最新 2026-11-20）。
6. **「政府软件释出点」应当按层级归档，而不是按来源计数**（11-24 Genesis vs 11-17 IRS-Public）—— 两者是同一命题的两个层级：`release-regime/` 测的是**机构内部把生产边界画进公开仓库**（税务局，10 仓 0 release，三种产权状态并存）；`gitlab.osti.gov/genesis` 是**国家级任务把 agent 技能包释出**。判据差异：前者的可数指标是「逐仓许可状态分布」，后者的可数指标应当是「释出物与委托任务的对应关系」（技能包对应哪条任务、谁验收）。**在拿到这条对应关系之前，不用第二个数据源，只用 `release-regime/` 加一个对照注脚。**

## 新来源评估 — 2026-11-25 ~ 2026-12-01 队列（P0 ×1 / P1 ×4 / P2 ×3 / 排除 ×6）

> 队列文件 7 份（11-25 / 11-26 / 11-27 / 11-28 / 11-29 / 11-30 / 12-01），其中 12-01 明确「无新来源」。
> 提取候选 **14 个**，去重后 **13 个**（`shirudo-dev/shirudo` 在 11-25 / 11-26 重复出现），排除 **6 个**，P0 **1 个**（`opensec-antar`）、P1 **4 个**、P2 **3 个**。
> 所有实测时间 **2026-12-01 04:30–05:20 CST**，命令与读数均为一手。

### P0 落地（独立模块）

#### `opensec-antar/` — 「谁先看见」：披露时序与补丁/公告时间线的错位

- **为什么它是 P0，且这次换的是哪一层**：前六个 P0 的数据对象依次是 测量行为（oss-scanner / osv-origins）、制度文本本体（ai-policy-registry）、规则被编译成 CI（vouch-registry）、价格（bounty-ledger）、产权释出形式（release-regime）、版本化文本的修改权（llvm-discourse）。**本模块处理的是「发现能力的制度不对称」** —— 不是谁拥有代码，而是**谁拥有先看见缺陷的能力，以及这个先看见是否被写进任何官方时间线**。
- **NIE 轴（5 轴全部命中，这是本库迄今唯一 5/5 的候选）**：
  - **Coase 4（企业边界）**：`opensec.in/disclosures` 的账本给出 92 条公告、6 个上线仓 / 15 个追踪仓 —— 一家公司把「发现能力」做成了对外可数的资产，边界画在「自动化发现 + 协调披露」而不是「卖扫描器」。
  - **Williamson 4（混合治理）**：CVE 记录体的四个时间戳（`dateReserved` / `datePublished` / `dateUpdated` / 内核侧实际修复提交）分属 **CNA（Linux）** 与 **发现方（OpenSec）** 两套流程；协调披露本身就是市场-科层之外的第三种治理结构。
  - **North 4（制度变迁）**：同一漏洞的三条时间线可逐条对照 —— 内核修复进入 stable（8 条 `git.kernel.org/stable/c/...` 引用）、CNA 发布、发现方公开。制度的「先后顺序」是这段文字最可计数的部分。
  - **Ostrom 4（公共池塘）**：CVE 编号是典型公共池塘资源（限额、分配、权威登记）。发现方先于 CNA 公开发布，是把「谁登记」的边界规则重新拉回争抢。
  - **A&R 4（包容性/汲取性）**：披露速度差 = 能力不对称的制度化。谁掌握自动化发现，谁就掌握时间维度的先手。
- **本轮一手读数（2026-12-01 实测，全部可复算）**：
  - `CVE-2026-99362`（CVE Services API `cveawg.mitre.org/api/cve/CVE-2026-99362`，**200 / 9,415 B**）：
    - `assignerShortName: Linux`，`dateReserved 2026-09-25T10:25:14Z`，**`datePublished 2026-11-19T14:22:44Z`**，`dateUpdated 2026-11-28T22:04:33Z`
    - `metrics`：CVSS 3.1 **9.8 CRITICAL**，`AV:N/AC:L/PR:N/UI:N`（纯网络、无认证）
    - `credits: null`；`references` **8 条**，全部为 `git.kernel.org/stable/c/<sha>` 修复提交；`affected.programFiles: fs/nfsd/nfs4state.c`
  - OpenSec 博文《NFS2ROOT: a 12-year-old pre-auth remote root in the Linux kernel's NFS server》`/blog/nfs2root-cve-2026-99362`：**`pubDate 2026-11-25T19:52:40Z`**
  - **⇒ 度量出来的错位：文档侧公告 2026-11-19 已发布，发现方叙述 2026-11-25 才公开 —— 6 天。但 CVE 描述本身写明缺陷「since Linux 3.16 (2014)」，即这条漏洞在没有公开叙述的情况下存在了 12 年。** 这才是本模块要长期记的数：**不是「公告晚了几小时」，而是「已知 × 未公开」的时长。**
  - CVE 记录 `dateUpdated 2026-11-28` 晚于公告 9 天 —— 公告后仍在修订，说明公告文本不是终态。判据：**任何「公告已发布」的结论都必须带 `dateUpdated`。**
- **数据源状态（三条通道，各自的坑都记下来）**：
  - ✅ **`https://opensec.in/blog/feed.xml` 是唯一可匿名直连的入口**：**200 / 1,454 B / 2 items**，`pubDate` 为**真实时间**（非日期占位）。坑：`/rss.xml`、`/index.xml`、`/feed.xml`（根）、`/blog/rss.xml` **全部 404**；`/feed`、`/`、`/blog`、`/disclosures`、`/changelog` 对普通 UA **403**。
  - ✅ **`/sitemap.xml` 200 / 1,179 B**，列 17 个 URL（`/changelog` `/benchmarks` `/disclosures` `/newsletter` `/founders/*` `/grace` `/antara` 等），**但 sitemap 里没有 `/blog/*` 条目** —— 又一条「sitemap 在但内容不全」的反例。
  - ⚠️ **`/disclosures` 与 `/blog` 是 JS 渲染 + Cloudflare 挑战**：普通 `curl` 403 / Cloudflare `Client Challenge`；必须走 `https://r.jina.ai/https://opensec.in/disclosures`（**200 / 22,134 B**）。已从该通道取得账本：**92 条已发布公告 / 6 个上线仓 / 15 个追踪仓 / Critical 0 / High 17 / Medium 65 / Low 10**；单页返回 **50 条** GHSA 链接，无 JSON API（`/api/advisories`、`/feeds/advisories.json` 全 404）。
  - ⚠️ **信噪比是它不能做「日报来源」的原因**：`/blog/feed.xml` 至今 **2 条**（2026-11-25 NFS2ROOT、2026-10-21 Pi-Bolt）。**62 天 2 篇**，与 11-17 Research Square 同类：可获取 ≠ 可监测。真正的增量在 `/disclosures`（Oct 19 单日 23 条），但那页必须走代理且无结构化接口 → **disclosures 只做「需要时定向取一条」**，管线只同步 blog feed + CVE 记录。
- **增量口径**：
  - `blog feed` item guid 集合差异 → 新博文；
  - 对每条博文里出现的 `CVE-YYYY-NNNNN` 取 CVE Services API，落四个时间戳与 8 条修复引用；
  - **可计数指标固定为两个**：`disclosure_lag = blog.pubDate − cve.datePublished`；`latency = cve.datePublished − cve.dateReserved`。两个数都下降 = 披露制度收紧；任一上升 = 能力不对称扩大。
- **为什么不与其他模块重叠**：`osv-origins/` 测的是「漏洞数据库的出处」；本模块测的是**同一漏洞在四处登记/发布序列中的先后**（内核 stable 提交 → CVE 预留 → CVE 发布 → 发现方叙述）。前者是静态归属，后者是动态时序。
- **建议触发条件（升为日常日报来源）**：① blog feed 连续 4 周 ≥1 条/周 → 从「定向」升「轮询」；② `/disclosures` 出现可机读接口（任何 `.json`/`.csv`）→ 立刻把账本纳入增量。

### P1（观察期）

## 2026-11-25 — Regulation & Governance（Wiley, ISSN 1748-5991）
- 评级：**P1（队列建议「待确认 → ✅ 活跃」，本轮实测支持「活跃」但**不支持**「主题高信噪」）
- 来源类型：监管治理学术期刊（SSCI）
- NIE 典型性分析：North 4（制度变迁的过程研究主阵地）/ Williamson 3（混合治理结构的实证论文源）/ Ostrom 2 / Coase 2。**上游给的 #222 例（EIF 稀释条款级追溯，DOI 10.1111/rego.70217）成立**，说明该刊足以支撑「条款级制度过程」研究。
- 数据源状态（2026-12-01 实测）：
  - ✅ **`https://onlinelibrary.wiley.com/feed/17485991/most-recent` 200 / 339,628 B / 84 items**，`pubDate` 真实（11-29 / 11-28 / 11-25 / 11-23 …），`link` 含 `doi: 10.1111/rego.xxxxx?af=R` 可直接解析 DOI
  - ❌ 整刊页 `/journal/17485908` 仍 403（与 11-17 记录一致）
  - ⚠️ **信噪比读数（本轮新增，最重要）**：近 **7 天 84 条**里，标题命中 `open source` / `open-source` / `opensource` 的 **0 条**。近 30 天标题逐条看：Standards as Authority（EU 全球森林治理）/ Cultural Capture Without Captors / Regulatory Sandboxes / Due Diligence Regulation in Value Chains / Born to Govern or to Extract —— **议题全是「监管制度」，但研究者并不研究开源**。
- **为什么不升 P0**：**它是「理论工具库」，不是「开源事件流」**。命中率在高频窗口下接近 0，建每日管线只会天天返回「无命中」。正确用法是**定向检索**（关键词 `open source` × Crossref `ISSN:17485991`），而不是 feed 轮询。
- **判据修正（写入方法）**：期刊类来源的「活跃」只能证明**产出稳定**，不能证明**主题相关**。评估期刊必须同时报「N 天 / N 条 / 关键词命中数」，缺第三个数的「活跃」结论没有信息量。
- 建议触发条件：① Crossref 按 ISSN + `query.bibliographic=open source` 的近 90 天命中 ≥3 条 → 建定向检索脚本；② 出现专刊（special issue）以 OSS 治理为题 → 直接做一次专题对读。

## 2026-11-26 — OFTA（Open Financial Trust Alliance，ofta.io）
- 评级：**P1（维持「待人工确认」，本轮首次实测但其「持续产出」证据目前为零）**
- 来源类型：基金会项目站（LF Charities 旗下反欺诈跨行业互操作联盟）
- NIE 典型性分析：Ostrom 4（跨行业反欺诈共享数据 = 典型的公共池塘，搭便车与边界规则是核心）/ Williamson 3（联盟 = 混合治理显式形态）/ A&R 2。
- 数据源状态（2026-12-01 实测）：
  - ✅ `https://ofta.io/` 200 / 3,038 B
  - ⚠️ **`/news` 200 / 57,192 B，但正文只有 `<h1>News</h1>`，无任何文章节点、无 `/news/<slug>` 链接，唯一日期是 2026-11-17** —— 即「新闻页存在，但没有一条新闻」
  - ❌ `/feed`、`/feed.xml`、`/blog`、`/sitemap.xml` 全部返回 **「Client Challenge」**（3,038 B HTML，伪装成 200）—— 又一条「200 但不是你要的东西」
  - ✅ 页脚可核：`https://lf-charities.org/policies`、`/trademark-policy/`（确属 LF Charities）
- **为什么停在 P1 不降 P2**：NIE 典型性够高（Ostrom + Williamson 两轴强），缺的只是**产出证据**；这类联盟常在启动后 3–6 个月才发第一份框架文本。
- 建议触发条件：① `/news` 出现第一条带 slug 的文章 → 立即复测；② 发布第一份分类法/类型学互操作框架 PDF → 做一次「谁定义欺诈分类」的专题（**定义权 = 边界规则**）。

## 2026-11-25 — AMPEL 项目档案（ampel-platform/ampel + ampel-wiki.eu）
- 评级：**P1（「监管约束下能否长出社区治理」的长期复测对象；本轮读数推翻队列的一半判断）**
- 来源类型：受监管领域开源项目的治理档案（MDR/医疗器械，仓库同含源码 + QMS + 监管手册 + 法律意见）
- NIE 典型性分析：Williamson 4（监管义务被写成 QMS 流程 = 混合治理的最硬约束形态）/ North 3（「用减法合法化」——删掉数据输入模块使产物落在「软件」定义之外，是**改边界以绕开制度**的清晰样本）/ Ostrom 3（监管义务是否在结构上排除社区自治）/ A&R 3（合规成本成为准入壁垒）。
- 数据源状态（2026-12-01 实测，`api.github.com`）：
  - ✅ `created_at 2026-06-07`，`pushed_at 2026-11-24`，license **MIT**
  - ⚠️ **队列报「0★ / 0 fork / 18 PR 全内部」已过期**：实测 **30★ / 4 fork / 8 open issues / 3 watchers**
  - ✅ **26 条 PR（state=all）全部来自 3 个账号**：`DiCanio` 15 / `deleonio` 7 / `Steinbach-D` 4 —— **外部 PR 仍为 0**，队列的「全内部」结论成立，但依据须换成这个逐账号计数，不是星数
  - ⚠️ 本机对 `ampel-wiki.eu` 未单测（本轮未取到），引用 wiki 内容前需再核
- **为什么不升 P0**：**0 外部 PR 是结论，不是数据流**。它的价值在 2–4 周一次的复测判据（外部 PR 数 / 非作者发起的 issue 数 / CODEOWNERS 是否新增外部路径），一条 `gh api` 就能取完，不需要管线。
- 建议触发条件：① 出现第一个非上述 3 账号的 merged PR → 「监管义务是否排除社区」得到第一个反例，做专题；② 仓库出现 `GOVERNANCE.md` 或 `CODEOWNERS` → 治理结构开始显式化，届时建档。

## 2026-11-25 / 11-26 — shirudo-dev/shirudo（OpenAI × Cisco eBPF 运行时防护）
- 评级：**P1（队列两次提「待人工确认」；本轮实测：星数增长确认是推广事件，不是计数口径变化）**
- 来源类型：开源项目仓库（BSD-2-Clause）
- NIE 典型性分析：Coase 4（双巨头背书启动的产权/托管边界）/ Williamson 4（贡献谱系几乎全为内核/Isovalent 维护者 = **把外部社群权威转成内部成员**完成的整合）/ North 3（是否向中立基金会提交托管提案）/ A&R 2。
- 数据源状态（2026-12-01 实测，`api.github.com`）：
  - ✅ `created_at 2026-10-13`，`pushed_at 2026-11-30`，license **BSD-2-Clause**
  - ✅ **2,566★ / 276 fork / 150 open issues / 11 watchers**（11-25 本库自测 1,598★ → 11-26 上游 2,129 → 今日 2,566，**六天 +61%，增速已连续两周不衰减**）
  - ✅ **组织只有 3 个仓库**（`shirudo` 2,566★ / `shirudo.dev` 6★ / `.github` 0★）
  - ✅ **contributors 22 人**：`borkmann` 1,198 / `jrfastab` 345 / `sinkap` 72 / `utaal` 67 / `michi-covalent` 43 …… `lizrice` 5
  - ❌ **`CODEOWNERS` 在三个常见路径全部 404**（`.github/CODEOWNERS` / `CODEOWNERS` / `docs/CODEOWNERS`）—— 队列线索 1 的第一条判据（「CODEOWNERS 里是否出现非 OpenAI/Cisco 实体」）**目前无法回答，因为文件不存在**
  - ⚠️ **`releases` 只有 1 条**：`test-kernel-45212180772`（2026-11-23）—— **tag 名是 CI 产物，不是发布版本**。「有无正式 release」本身是一个制度读数：**项目已 48 天、2.5k★，但没有一个对外承诺的版本号。**
  - 星/关注比 **2,566 : 11 = 233:1**（本库经验阈值 >200:1 = 发布会驱动 star，见 2026-10-26 阿里巴巴 9 项目规律）
- **为什么不升 P0**：项目仅 48 天，**所有长期判据（托管去向、名册外溢、版本承诺）都还没到可观测时点**。现在建管线只会每天记录同一个 0。
- 建议触发条件（把判据换成可执行的）：① 出现 `CODEOWNERS`，且其中出现非 `@openai/*` / `@cisco/*` 实体（**注意：文件当前不存在，第一步应是「它出现」而非「里面有谁」**）；② 出现第一个非 CI 产物的 tag（形如 `v0.1.0`）；③ 向 CNCF / LF / OpenSSF 提交托管提案。

### P2（记录备案）

## 2026-11-29 — malspark.com（GGUF 供应链扫描）
- 评级：**P2（「模型分发层要不要 SBOM / 签名」的可复核一手数据，但作为来源不达标）**
- 来源类型：安全研究博客（厂商）
- NIE 典型性分析：Ostrom 3（模型分发层是尚未建立记账规则的新公地：3,273,389 个 HF 仓库里 5 个恶意 = **边界未被定义时的真实搭便车率**）/ North 2。
- 数据源状态（2026-12-01 实测）：
  - ✅ `https://malspark.com/` 200 / 78,966 B；**`/blog/rss.xml` 200**，但 **仅 2 items**（2026-11-27 GGUF 恶意模型 / 2026-11-12 Latrodectus 对比），`pubDate` 为 `00:00:00 GMT` **日期占位**，带 `dc:creator` 与 `category`（可做分类过滤）
  - ❌ `/feed.xml`、`/index.xml` 均 404；`/sitemap.xml` 200 / 3,628 B 但**主要是产品文档页**
- **为什么不建管线**：**2 篇文章 = 一个厂商的产品说明配一篇研究**。队列推荐理由里的「3,273,389 仓库 / 5 个恶意 / 2,428 次下载」全部来自**同一篇**文字，是可引用的一次性数据，不是持续信源。
- 建议触发条件：① feed 条目 ≥10 且月更 → 升 P1；② 出现第二家独立机构对同一批 GGUF 的复核 → 该议题升格为「模型分发的第三方审计」专题（与 #46 VulnCheck 的第三方账单同型）。

## 2026-11-28 — Xu / Medappa / Tunc 研究组（蒂尔堡大学）
- 评级：**P2（队列判断正确：记为作者实体，不入来源池）**
- 来源类型：学术作者组
- NIE 典型性分析：North 3（AI 评审对维护负担的制度性影响）/ Williamson 2。
- 数据源状态（2026-12-01）：arXiv `2611.22793` 可核（本机有缓存 `abs` 页）。大学官网不发布制度文本 —— 与 11-29 zenodo Heander 组同型：**「作者实体」不是「来源」**。
- 建议触发条件：出现第三篇同方向论文 → 判为稳定研究纲领，届时做「AI 评审改变维护者制度」专题。
- 附：11-29 的 **zenodo Heander 组**（`10.5281/zenodo.23978257`）、**xinyadu.github.io**（单篇实验博客）同判 **P2 / 不建议加入**，与队列结论一致，此处合并记录不单列。

## 2026-11-27 — `ai-openshell/openshell`（CNCF Sandbox）
- 评级：**P2（队列定性准确：「建档但不当来源」，本轮补实测）**
- NIE 典型性分析：Williamson 4（守门只约束「谁能合代码」，不约束「谁长期持有合代码的权力」—— 这是**权限与产权分离**的教科书样本）/ A&R 3（NVIDIA 自循环一手：`a85e89b` 增补 `@FrostGod`，PR #5175 / issue #5174 均由本人提出，`TaylorMutch` 合入）。
- 数据源状态：GitHub API 可用；12 个仓库、除主仓外全部 <20★（与 11-27 队列一致）。
- **为什么不升级**：这是**被观察对象**（Project Pulse 标本），不是制度文本发布源；且它的关键判据已由本库手工核完，不需要数据流。
- 建议触发条件：① 出现第二位非 NVIDIA / 非 Red Hat 维护者；② 任一 `area:*` 出现第二个组织；③ 向 CNCF 申请 Incubation。

### 排除来源

| 来源 | 原因 |
|------|------|
| `inferact.ai`（11-26） | ⏭️ **不是来源，是待追溯实体**。实测 `api.github.com/users/vllm-agent`：`type: User`、`created_at 2026-03-31`、`public_repos 2`、**`name` / `company` / `email` / `bio` 全为空** —— 即「已存在一个账号，但没有任何可归属信息」。**这正是 11-26 线索 6 那个先行指标的当前状态：agent 有账号、无归属。** 记录到 vLLM 治理分析，不入来源池 |
| `front-matter.io`（11-26） | ⏭️ **当前不可得且非来源**：`curl -L` 返回 `000`（TLS 证书校验失败），`-k` 跳过校验后 **503 / 20 B**。且队列自评「发布平台而非制度文本生产者」正确。**判据补充：`rc=60` = 证书问题，不是站点消失；报「不可得」须区分 TLS 失败 / 503 / 404 三种** |
| `CodeAssureLabs/external-feedback-coding-agents`（11-26） | ⏭️ 单一论文附录仓（0★/0fork），非连续来源；作为「可复算研究范式」登记即可 |
| `jakub.jankiewicz.org`（11-28） | ⏭️ 队列自评正确：单篇 HN 1,291 pts 博客，入池会把热度误当质量（与 11-30 线索 4 同判） |
| GitHub Community Discussions #185387（11-27） | ⏭️ **一条讨论 ≠ 一个来源**。判据仍是「是否持续产出可核验的制度文本」，今日不达标 |
| `QuixiAI/nvdriver`（12-01） | ⏭️ 队列定性正确：被观察对象（Project Pulse 标本），不是制度文本发布源 |

### 本轮制度信号（队列附带，非独立数据源）

1. **「入口判断错 → 报不可得」本轮 +5 例，且出现第三种失败形态：200 但掩着 Cloudflare 挑战。** ① `opensec.in` 根 / `/blog` / `/disclosures` / `/changelog` 对普通 UA 全 403，但 `/blog/feed.xml` **200**；② `ofta.io/feed`、`/blog`、`/sitemap.xml` 返回 **3,038 B 的 `Client Challenge` HTML，HTTP 200**；③ `opensec.in/rss.xml` 是 404 但返回 **32,029 B 的 HTML 404 页**（字节数比正常页还大，靠字节数判存活会全错）；④ `front-matter.io` 的 `000` 是 **TLS `rc=60`**，不是站点消失；⑤ `malspark.com` 的 `/feed.xml` 404 而 `/blog/rss.xml` 才是真入口。**固化判据：探测信源必须同时核对 `content-type` + 正文首 200 字节是否含 `Client Challenge` / `Just a moment` / `Attention Required`，且 feed 路径必须按 `/blog/rss.xml`、`/blog/feed.xml`、`/feed`、`/index.xml` 四条依次试。**
2. **「sitemap 存在 ≠ sitemap 完整」第二次出现（11-24 IC3 之后）**：`opensec.in/sitemap.xml` 200 / 17 个 URL，**却一条 `/blog/*` 都没有**；`malspark.com/sitemap.xml` 200 / 3,628 B，**主要是产品文档页，不含研究文章**。**判据：sitemap 只能用来发现页面存在，不能用来枚举内容增量。**
3. **「期刊活跃 ≠ 议题相关」—— 期刊类来源评估必须报三数**（Regulation & Governance 本轮实测）：近 7 天 **84 条、标题命中开源 0 条**。上游 11-25 建议把该刊由「待确认」升「✅ 活跃」，**产出一半成立、主题一半不成立**；用它支撑「开源政策制度过程研究」时，必须走 Crossref 关键词定向检索，不能靠 feed。
4. **「星数增长 ≠ 质量信号」得到第二次实证**：`shirudo` 11-25 1,598★ → 12-01 **2,566★**（+61%，六天），星/关注比 **233:1**，而组织只有 3 个仓、**无 CODEOWNERS、无非 CI 产出的 tag**。判据（沿用 10-26 公司捐赠型开源规律）：**星/关注比 >200:1 时，星数只能证明推广，不能证明采用。**
5. **「文档写了、发布没做」第三次出现**：`shirudo` 唯一的 release tag 是 `test-kernel-45212180772`（CI 产物，2026-11-23）；`opensec` 的公告 `CVE-2026-99362` 在 **11-19** 已发布，发现方叙述 **11-25** 才出现，而 CVE 记录 **11-28** 仍在被改（`dateUpdated`）。**同族症状：形式上的「已发布」与实质上的「可读」之间有 6–9 天缺口。**
6. **Assisted-by 仍未进入内核文档（12-01 线索 2 的一手复核）**：`https://docs.kernel.org/process/submitting-patches.html` **200 / 69,594 B** 中 `Assisted-by` 出现 **0 次**，`Co-developed-by` **14 次**。即：**GitHub Search API 能在 `torvalds/linux` 上数出 1,873 条 `Assisted-by: Claude`，但官方提交规范至今不定义这个标签。**「可见 ≠ 可授权」确认成立，DCO 二十年来第一次需要重新定义。

---

# 新来源评估 2026-12-02 ~ 2026-12-08

> 队列文件 7 份（12-02 … 12-08），全部为信号甄别与深度审查的每日追加。
> 本段记录本轮提取的全部候选：P1 × 5、P2 × 2、排除 × 2。

### P0（本轮落地）

## 2026-12-08 — CAMARA Project（camaraproject/Governance）

- 评级：**P0（第八个 P0，模块 `camara-fund-governance/`，commit `615e457` + `4a7c715`）**
- 来源类型：LF 治理下的标准项目，其「章程 + 出资契约」构成两套独立可复核的席位规则
- NIE 典型性：**A&R 4 / Williamson 4 / Ostrom 2 / North 2 / Coase 2**（≥3 轴典型，数据源全自动可达）
- **评估中修正了队列的对象判断**：队列（12-05）推荐理由是「spec 合并权 + 治理董事会构成」。
  实测两者不在同一层——合并权在 `CODEOWNERS`（技术层，Google 至今为 0），
  席位权在 Fund Charter（出资层，Google 12-03 起为 1）。**真正可复核的是「出钱买席位」这条明码标价的兑换率。**
- 落地内容：`camara-fund-governance/source-sync.sh`（三通道 sync + verify）、`registry.yaml`、
  当日 4 份快照（名册 / 技术章程 / 出资契约 PDF / PDF 抽文本），并接入 `pulse-run-all.sh` PART 7。

### P1（观察期）

## 2026-12-04 — jcoffey.dev（Coffey Labs，《Open Source Theater》）
- 评级：**P1**（队列「待确认」成立；本项目实测维持）
- 来源类型：独立安全研究博客（个人 + 小实验室；作者自陈是竞品 fork，利益方向已披露）
- NIE 典型性：**Coase 3**（许可声明与代码实际来源之间的产权错位）/ **A&R 3**（买家尽调时信息不对称是制度性的，不是个体疏忽）/ North 2 / Ostrom 1。约 2.5 轴。
- 数据源状态：`https://jcoffey.dev/articles/open-source-theater/` 单篇可读。无 feed 通道实测（本轮未验 RSS），属「单篇爆款型」。
- 为什么不升 P0：一篇可核查证据链 ≠ 一条制度数据流；其价值在**方法**（七步买家自查清单 + 年报/commit 归属/IETF 草案三源交叉），不在频次。
- 升级触发：① 90 天内出现第 3 篇带一手证据链的同类调查 → 建定向检索；② 该七步清单被 OSPO/律所/基金正式引用（可核 URL）→ 升为「供应商尽调判据」专题。

## 2026-12-05 — bexx.io（Beka Modebadze）
- 评级：**P1**（队列「待确认」，本项目认同其谨慎度）
- 来源类型：个人技术博客
- NIE 典型性：**Coase 3**（Free-to-Try / Source-Available / Community-Governed 三分法＝明示产权光谱）/ Ostrom 2 / A&R 2。约 2 轴。
- 数据源状态（2026-12-08 实测）：`https://bexx.io/` 200 / 22,237 B；`/index.xml` **404 / 179 B**（Hugo 但未开 RSS，或路径不同）；单篇 200 / 22,185 B。
- 为什么停在 P1：**没有 feed 就没有增量**；三分法的判据价值已经被本栏吸收，不需要数据流。
- 升级触发：出现 RSS/Atom 且能解析出 ≥3 篇不同主题 → 再评；或三分法被某个基金会正式采用为分类。

## 2026-12-06 — about.scarf.sh（Scarf，LF 于 2026-12 收购其核心资产）
- 评级：**P1**（「公司资产进入基金会」的一手现场，但产出为零）
- 来源类型：公司官网（已转让）
- NIE 典型性：**North 3**（资产与治理权同时转移，是制度变迁的最小完整样本）/ **Coase 3**（收养者数据许可条款变更 = 产权边界重划）/ Williamson 2 / Ostrom 1。约 2.5 轴。
- 数据源状态（2026-12-08 实测）：`https://about.scarf.sh/` **200 / 31,929 B**（可读）；`scarf-sh/scarf` 主仓 **2021-06-10 起归档**，Apache-2.0，159★ —— 即「官网在、代码仓三年前就停了」。
- 为什么不建管线：**它是一次事件，不是一条信源**。真正要追的是 LF 侧公告与仓库归属，而 LF 新闻 RSS 里 2026-11-19 至 12-07 共 10 条，**无 Scarf 条目**（12-03 那条是 CAMARA×Google）。上游 12-05 已记「Scarf 合作一事无一手来源」，本轮复核仍未找到。
- 升级触发：① LF 官方新闻稿出现（标题含 Scarf）→ 立即重建事件时间线（新闻稿 vs 仓库迁移 vs 许可条款变更三源交叉）；② `github.com/linuxfoundation` 下出现接手仓 → 核资产转移范围。

## 2026-12-06 — HeroDevs OSS Sustainability Fund（herodevs.com/sustainability-fund）
- 评级：**P1**（「修复端投入」的对照基准）
- 来源类型：公司专项基金章程
- NIE 典型性：**Williamson 3**（企业资金 + 公共品产出 = 混合治理的定价问题）/ **Ostrom 3**（修复上游漏洞是典型公地，出资方指定用途＝边界规则由出资人写）/ A&R 3（谁定义「值得修」）。约 3 轴，但**产出是可变的**。
- 数据源状态（2026-12-08 实测）：`https://www.herodevs.com/sustainability-fund` **200 / 254,086 B**，页面末次发布 2026-12-04；单页章程，无 feed、无资助台账。
- 为什么不做 P0：3 轴成立，但**它没有可增量的台账**——只有一次性章程文本。与 bounty-ledger（有逐条定价反查）不同。
- 升级触发：① 出现公开资助/修复台账（任何 `.json`/`.csv`/表格页）→ 与 `bounty-ledger/` 对读「谁为哪个漏洞付了多少钱」；② 与 LF Project Lightwell、Chainguard 出现同口径对照披露 → 做「修复端投入」三方案专题。

## 2026-12-07 — `Vinay-Umrethe/heretic`（无授权接管的现场）
- 评级：**P1**（标本价值高、作为信源不合格；队列判断正确）
- 来源类型：一手档案（仓库 + issue），**不是发布源**
- NIE 典型性：**Coase 4**（`fork:false, parent:null` 而提交哈希逐条相同 = 血缘标注被删、代码史完整保留）/ **North 3**（产权在作者消失后由谁落地）/ A&R 3（宣告即决议的成本不对称）。约 3 轴。
- 数据源状态（队列 12-07 实测，本轮未重测）：`users/autocraft-bot` 类账号 404；该仓 issue #1 至 2026-12-07 仍 open（40 评论）；GOVERNANCE/CODEOWNERS 命中 0；非接管者合并 PR = 0。
- 为什么不升级：**一个仓库不构成信源**。它的判据（三条归零指标）一条 `gh api` 就能取完，不需要管线。
- 升级触发（起点 2026-11-28，到期 2027-02-28，三条任一变化即复测）：① issue #1 关闭；② 出现 GOVERNANCE/CODEOWNERS；③ 出现非接管者合并的 PR。

### P2（记录备案）

## 2026-12-07 — `hy.tencent.ai/research`（Hunyuan-Math 基准发布页）
- 评级：**P2**（队列「待确认」→ 本项目下调为备案）
- NIE 典型性：Coase 2（开放权重 ≠ 开放推理过程）/ North 1。**1 轴或以下。**
- 数据源状态：发布页可读；无 feed。
- 判据：**「大厂研究页」不是制度文本发布源**，与 11-28 的 Xu 组、11-29 的 zenodo Heander 组同型——研究组/研究页 ≠ 来源。
- 升级触发：其基准（140 个未解问题、结构性免疫基准污染）被第三方独立复算 → 转成「基准污染」专题素材，仍不入池。

## 2026-12-08 — `getartcraft.com` / GitHub org `storytold`（#305 的实测对象）
- 评级：**P2**（队列自评正确：研究对象，不入来源池）
- NIE 典型性：**Coase 3**（17 个应用仓两周内集中开出、合并动作只出现在 PR 时间线 = 合并权不在可审计面上）/ A&R 2。约 2 轴但**无数据流**。
- 数据源状态（队列 12-08 实测）：`users/autocraft-bot` 404（GitHub App 账号）；17 仓 `.github/workflows/` 无触发合并的定义；org `is_verified: false`、93 repos、5 archived。
- 判据：**被观察对象不是信源**（与 11-27 openshell、12-01 nvdriver 同判）。
- 升级触发：出现 CODEOWNERS/GOVERNANCE（三个月观察窗口），或 `craft-pr-review-tool` 公开源码 → 届时做「合并权去哪儿了」专题。

### 排除来源

| 来源 | 原因 |
|------|------|
| 2026-12-02 队列 | ⏭️ 自报「无新来源」：arXiv × 2 + LF Research 报告 + HN/GitHub 直查，无新增可监控源。LF Research《State of Commercial Open Source 2026》属已监控来源产出，不入池 |
| 2026-12-03 队列 | ⏭️ 自报「无新来源」：两条均为**已监控源的状态确认**（Zenodo / OTR Symposium 论文集由「待确认」转「活跃」；opensource.org/blog RSS 补注）。**注意**：zenodo.org 对本机 IP 段 403，`curl` 取记录页与 PDF 均失败，只能走 `web_extract` 通道——入池前须确认抓取路径 |
| 2026-12-08 队列 | ⏭️ 自报「无新来源」：CrossRef/OpenAlex 命中的 *Computer Law & Security Review*、*JSS*、*IREF* 均为单篇授引，未达「2 篇以上论文引用」门槛。**但三条 DOI 已登记为本轮待取全文线索**（见下） |

### 本轮制度信号（队列附带，非独立数据源）

1. **「出资层与技术层分离」第一次拿到可复算的一手文本（CAMARA 本轮实测）**：Technical Charter 全文 `funding` / `membership fee` / `premier` 出现 **0 次**，TSC 12+3 席全部由选举产生；Fund Charter §2.b 却写死「Premier 成员可指派 1 名董事」。**同一个项目、同一天、两份章程，两套不相交的准入规则。** 判据：评价任何基金会项目的「中立性」，必须问「哪份文件在管席位」。
2. **「参与 ≠ 会员」被写进组织法**：Fund Charter §4.b 允许任何组织提交 PR 把自己列为 non-member「participating organization」；§6.c 则规定会员权利不延伸到其成员/赞助者。**名册规模（491 个组织）与决策权规模（Premier 数 + General/10）之间没有函数关系。** 这与 11-25 shirudo 的「星数 ≠ 采用」同族：**所有可见的规模指标都要先问它是不是决策基数的分子。**
3. **「宣布滞后于现场」第二次出现（12-03 CAMARA×Google）**：Christiaan Brand 于 **2026-10-14** 已进 PARTICIPANTS.MD，另两人 11-11、11-18 进名册，**12-03** 才发新闻稿宣布「Google 加入为 Premier Member 并入董事会」；而截至 12-08，Google 仍未进入任何 `CODEOWNERS` 默认名单。**公布时刻是最晚的那个动作，最早的动作发生在名册里、无人公布。** 与 12-01 opensec（公告 11-19 / 叙述 11-25 / 记录 11-28 仍在改）同型。
4. **「CODEOWNERS 存在 ≠ 治理落地」第四次实证（CAMARA 93 个活仓抽查 32）**：32 个抽样仓 **全部有 CODEOWNERS**，30 个有 GOVERNANCE.MD，27 个有 MAINTAINERS.MD；但 `project-administration/GOVERNANCE.MD` 全文只有一句「本仓遵循 Governance 仓的规则」，`MAINTAINERS.MD` 是未填的 `§company§ | §name§ | §github_username§` 模板。**文件的存在率是 96%，内容的实指率接近 0。** 判据：治理成熟度不能数文件，要读文件。
5. **「入口判断错 → 报不可得」第五轮 +6 例，并补上第四种失败形态：整站挑战 + 部分通道可用。** ① `camaraproject.org` 及其**所有**子路径（`/feed/`、`/rss.xml`、`/sitemap.xml`、`/wp-json/*`）一律 **200 + 3,038 B `Client Challenge`**；② 但 `raw.githubusercontent.com/camaraproject/...` 完全不受限 —— **同一个项目，网页全封、代码全开**；③ `r.jina.ai/https://camaraproject.org/` 本次 **403 / 134 B**（与 11-30 opensec 走通的同一代理，对本站被拒），说明**代理通道不是万能钥匙，要逐站验**；④ `bexx.io/index.xml` **404 / 179 B**（Hugo 站但未开 RSS）；⑤ `ofta.io`、`opensec.in` 的早期失败形态继续成立。**固化判据（补一条）：当目标项目是「代码托管 + 官网双轨」时，先试 `raw.githubusercontent.com`，再试官网——顺序反了会白撞 Cloudflare。**
6. **「作者实体 / 研究页 ≠ 来源」累计第四次**（11-28 Xu 组、11-29 zenodo Heander 组、12-07 Tencent 研究页、12-08 storytold）：**判据收敛为一句——它有没有一个随时间变化的、可机读的制度对象？** 没有，就只是素材。
7. **三条待取全文线索（期刊层，本轮不入池）**：Tridgell, *Computer Law & Security Review* 63:106384（`10.1016/j.clsr.2026.106384`，UN 全系统 FOSS 治理）；Linåker & Muto, *JSS* 242:113031（`10.1016/j.jss.2026.113031`，16 国 13 指标）；He/Li/Wang, *IREF* 112:105881（`10.1016/j.iref.2026.105881`，EV 专利开放）。**审查重点**：UN 篇的「immunities and privileges」是否有条约原文可核；13 指标里「主权」与「互操作性」是否被合并计分；EV 篇是否把专利池开放与 FOSS 混用同一术语。
8. **LF press RSS 作为一手口径通道成立（本轮实测）**：`https://www.linuxfoundation.org/press/rss.xml` **200 / 30,701 B / 10 items**，`pubDate` 真实（12-07 × 4、12-03 × 2 …），标题不截断。**上游 12-05 提出把已监控 #1 的取数路径从 news.google.com 聚合改到该 RSS——本轮复核支持这个变更**（属 `sources/monitored-sources.md` 管辖，本 job 未擅动，留待适兕确认）。

## 新来源评估 — 2026-12-09 ~ 2026-12-15 队列（P0 ×0 / P1 ×3 / P2 ×0 / 排除 ×4）

> 队列文件 7 份（12-09 … 12-15），其中 12-09 / 12-10 / 12-11 / 12-15 队列自报「无新来源」或只列「评估但未入池」的站点。
> 实际提取候选 **3 个**：`hyperknot.com` / `REPBA`（OJS 期刊）/ `Research ICT Africa`。
> 本轮**无 P0**（三个候选均未达「≥3 轴 + 数据源可自动化 + 与现有池互补」三条全中）。
> 所有 URL 于 2026-12-15 04:30–05:10 CST 实测，读数为一手 curl。

### 排除 / 不入池来源（2026-12-09 ~ 2026-12-15）

| 来源 | 原因 |
|------|------|
| 2026-12-09 队列 | ⏭️ 自报无新来源：命中的 SD Times / Eclipse Foundation / Linux Foundation / HPCwire AIwire / Unite.AI 均在既有监测池；`ReviewDebtZero` 为人/仓非来源型站点 |
| 2026-12-10 队列 | ⏭️ 自报两条候选均为「研究对象非来源型站点」。**但队列附带的 `spacelinux.org` / Velox 治理文档已被 `sources/monitored-sources.md` #52 收录（cronjob 仓 commit `ad0f15f`，2026-12-10）** → 不重复写，本 job 不登记第二遍 |
| 2026-12-11 队列 | ⏭️ `ospo.apache.org` / `fosswire.org` / `techupscale.com` / `approachableopensource.com` 全部不入池（已在上游同判：研究对象/二手再述）。ASF OSPO 章程的一手核验留作「值得追踪的机构档案」 |
| 2026-12-15 队列 | ⏭️ 自报无新来源：三条 `opensearch-project/technical-steering` / The New Stack / diginomica 均已在既有监测池或已列「待人工确认」 |

### P1（观察期）

## 2026-12-12 — hyperknot.com（Zsolt Ero，OpenFreeMap 作者）

- 评级：**P1**（队列标「待人工确认」；本轮实测：feed 存在但**产能为零**，维持 P1 不上 P0）
- 来源类型：维护者个人博客（Astro 站，**有 RSS**，非「单篇爆款」）
- NIE 典型性：**A&R 3**（捐赠平台对维护者的支付链条上存在**维护者完全不可见的会计处理**：组织捐赠 $1,000 → 只到账 $60「手续费」、个人捐赠 fee 0% → 到账 $0，被复算出来的是「信息不对称的位置」，不是「平台失误」）/ **Williamson 2**（平台-维护者之间的**准科层**关系：Sponsors 是唯一通道，且**无法给捐赠者发消息**——通道所有权在平台）/ Coase 2（赞助关系的产权边界：捐赠款归谁、手续费怎么算）。约 2.5 轴。
- 数据源状态（2026-12-15 实测）：
  - ✅ 首页 `https://hyperknot.com/` **200 / 11,593 B**；`/blog/rss.xml` **200 / 238,138 B / 14 items**
  - ⚠️ **feed 只有 14 条，最新 2026-12-10，次新 2025-08-09** —— **一年半里 1 篇**。`hyperknot.com` 不是一条持续信源，是一个「偶发爆款」维护者
  - ✅ 单篇 `https://hyperknot.com/blog/github-sponsors-fee-bug/` **200 / 16,807 B**，正文可读（5,444 字，含 GitHub Sponsors 交易导出表原样转贴、两类捐赠者收据原文、6% 费率反算）
  - ⚠️ 无 `/index.xml`、`/feed.xml`、`/atom.xml`（全 404）—— 正确路径是 `/blog/rss.xml`（**踩坑：Astro 站的 feed 在 blog 子路径下，先探首页 `href` 才是正路**）
- 为什么不升 P0：**数据源可自动化但产能为零**（14 条 / 5 年）。上一次类似判例是 12-05 bexx.io（无 feed）→ 这次「有 feed 也没增量」，判据部分相同。其价值在**方法**（GitHub Sponsors 交易导出表 + 捐赠者收据 + 费率反算 = 「维护者侧可核验性」的可复算样本），不在频次。
- 升级触发：① 90 天内出现第 3 篇带一手交易导出/收据复算的同类调查 → 升 P0；② GitHub Sponsors 的「audit all past payments」出独立审计结论（GitHub 12-10 自述 <20 位维护者受影响，**无法用被审查方统计验证**，见 12-12 线索 4）→ 届时做「平台支付的可审计性」专题。
- 本条与既有 `bounty-ledger/` 的分工：bounty-ledger 测「公开的定价台账」，本条测「**平台内部流水对维护者不可见**」——是同一个「钱的可见性」命题在另一层的样本。

## 2026-12-13 — Revista de Economía Política de Buenos Aires（REPBA，UBA 经济与商学院）

- 评级：**P1**（队列保留意见「区域性期刊、非开源专门刊物」成立；数据源**在**但产能是「期」不是「日」）
- 来源类型：开放获取学术期刊（OJS 平台，西/英/葡三语摘要）
- NIE 典型性：**Ostrom 3**（公地/公共品/开放知识的治理在拉美社群的入口；本期 33 期论文即 Arza 等《¿Cuán abierta es la IA "abierta"?》用四指标测 HF 模型开放度）/ **North 2**（期刊作为「规则论证传播通道」，与 preprint-mirror 的通道问题是同层，只是换一层阵地）/ A&R 2（谁是供给者、谁是消费者：开放 AI 的「开放」由谁定义）。约 2 轴。
- 数据源状态（2026-12-15 实测）：
  - ✅ `https://ojs.economicas.uba.ar/REPBA/gateway/plugin/WebFeedGatewayPlugin/rss2` **200 / 33,425 B / 13 items**（最新 2026-12-01，整期同日发布）
  - ✅ 文章页 `article/view/3740` **200 / 74,429 B**，含完整 `citation_*` meta（作者 4 人、卷 20、期 33、页 1–38、DOI `10.56503/repba.Nro.33(2026)/3740`、ISSN 1853-1350）
  - ✅ PDF `article/download/3740/5221` **200 / 1,318,419 B / application/pdf**（可下载、可抽文本）
  - ⚠️ **OAI 与 OJS API 均 403**（`/oai?verb=Identify` 403/9 B、`/api/v1/submissions` 403/109 B）—— 只能走 `article/view` 页 + `citation_*` meta，或 RSS；**不要指望 OAI-PMH**（与 12-03 zenodo 403 同类坑）
  - ⚠️ **产能是「一期一采」，不是日更**：13 items 全挂 2026-12-01 同一日期。按「可监测性」判据 → 观察期，不做管线
- 为什么不升 P0：**journal ≠ 信源流**；与既有 `preprint-mirror/`（Research Square × SSRN）通道的问题是**同一层**（「规则论证在评议前的传播通道」），差别只在阵地（预印本 vs OA 期刊）。同一命题不需要第二个数据源——与 11-24 gitlab.osti.gov 判例同型（「同一判断不用两个源」）。
- 升级触发：① 该刊出现**系统性**（非单篇）的开放技术/制度经济学专栏 → 与 Research Policy(#58) / R&G(#67) 做「期刊层通道对照」；② 若它成为「拉美开源/开放 AI 制度分析」的唯一出口（连续 3 期有相关论文）→ 升 P0，走 citation meta 抽取（本页结构已核）。

## 2026-12-14 — Research ICT Africa（非洲 ICT 政策研究机构）

- 评级：**P1**（队列「置信度中高，待人工确认」；本轮实测 RSS 可达但**产出频率低**）
- 来源类型：政策研究智库（非洲，非欧美非中国，第三种制度参照系）
- NIE 典型性：**Ostrom 3**（非洲数字公地与公共基础设施的治理实证；含 47 KII + 9 FGD 权力结构分析）/ **A&R 3**（「参与阶梯」Arnstein 1969 / 认识不义 Fricker——**谁被排除在制定过程外**的量化）/ North 2（数字主权与战略互依的变迁）。约 2.5 轴。
- 数据源状态（2026-12-15 实测）：
  - ✅ 站点 **200 / 187,637 B**；`/feed/` 与 `/feed` **200 / 114,114 B / 9 items**（最新 2026-12-02，覆盖 2026-09-18 → 12-02）
  - ✅ item 结构完整：`title` + `link` + `dc:creator` + `pubDate` + `category` 多标签（News / After Access / Digital public infrastructure / Internet Governance Forum …）——**分类标签可作筛选维度**，比很多 feed 好
  - ⚠️ 9 items / 2.5 个月 ≈ 每月 3–4 条，**且多为会议/活动报道**（IGF、AfIGF、FIFAfrica）而非逐篇研究产出；研究产出走 site 的「Research outputs」页，不在 feed 里
- 为什么不升 P0：**产出频率低 + feed 内容偏活动报道**；其价值是「第三条参照系」，需要的是**定向取**某个议题（如 #319 的引用链），不是一条日更流。与 12-05 bexx.io 同判：没有增量就不建管线。
- 升级触发：① feed 出现**研究论文/报告**条目（当前只有 News）→ 重评，可能升 P0；② 出现 ≥3 篇可复算的公共指标数据（如「参与阶梯」打分量表）→ 做「数字主权指标」专题素材。
- 与现有池的关系：无重复（全库无 researchictafrica 命中）。它是 #63 CNAS（英文政策侧）之外的**非洲侧**补位——政策侧的「非欧美非中」参照系。

### 本轮制度信号（队列附带，非独立数据源）

1. **「平台支付链条上的信息不对称」第一次有维护者侧的可复算证据（12-12 hyperknot）**：GitHub Sponsors 把**组织捐赠的 6% 手续费算成到账金额**（$1,000 捐 → $60 到账）、**个人捐赠 fee=0% → 到账 $0**，捐赠者被收全额 $1,060。**这不是「平台 bug」这种个体叙事——是「赞助款归谁」在平台侧缺乏**对账义务**的结构，而维护者**连给捐赠者发消息的通道都没有**。判据：任何「平台托管捐赠」的治理设计，必须问「维护者能不能独立对账、能不能触达捐赠者」。
2. **「有 feed 也不等于有增量」第五例（hyperknot 14 items / 5 年）**：与 12-05 bexx.io（无 feed）、12-03 zenodo 403 同族但换了一面—— **feed 的「是否有」和「是否涨」是两个问题**。判据：P0 落地前必须看**时间序列跨度**（newest 与次新日期之差），只看「今天能不能 200」会把五年一更的博客当成日常信源。
3. **Astro 站 feed 埋点：feed 在子路径不在根**（hyperknot）：`/blog/rss.xml`，根 `/index.xml` 等全 404。**正路：抓首页 HTML 的 `<link rel=alternate>`/`href` 找 feed，而不是猜路径**——与 11-24 起的「入口判断错 → 报不可得」教训同一族（第 10 例）。
4. **OJS 平台：OAI/API 403 + `article/view` 页 `citation_*` meta 可用**（REPBA）：① `/oai?verb=Identify` 403 / 9 B、`/api/v1/submissions` 403 / 109 B；② 文章页 meta 含 `citation_author/journal_title/issn/volume/issue/firstpage/lastpage/doi/pdf_url` 完整。**判据：学术期刊站优先试「文章页 meta」，别先撞 OAI-PMH。** 期刊层通道继续用 Crossref 做增量（11-24 已有判据）。
5. **「区域 / 第三方参照系」第二次出现，且这次不在欧美中三地**（Research ICT Africa，非洲）：与 #63 CNAS（英文政策侧）构成「政策侧的两翼」。**判据：NIE 的「制度多样性」需要的是**非欧美非中**的样本，而不是又一个欧美智库**——本库此前的国际来源几乎全是 LF/ASF/英美德日，非洲侧只有这一条。
6. **队列「无新来源」的连续判定本身是信号（12-09 … 12-15 共 4 天）**：上游「来源发现」板块已连续多日无新增 → 与 12-11 线索 4 同题（**来源池只进不出**）。本 job 按约定不推定漏报；若上游 prompt 该步骤被静默删掉，需回查——**本轮仍未查（留待适兕定）**。
7. **Velox / spacelinux 已被 monitored-sources.md 收录（#52 + cronjob 仓 ad0f15f），本 job 不重复登记**：这是「cronjob 仓的 monitored-sources.md」与「pulse 仓的 registry.yaml」**两条登记面并存**的第一个明确交叉——判据：本 job 的落盘面是 `pulse/`（registry.yaml + scripts），**monitored-sources.md 是上游 news 监测池的表，两者不要混写**（避免重复落地）。

## 新来源评估 — 2026-12-16 ~ 2026-12-22 队列（P0 ×1 / P1 ×1 / P2 ×8 / 排除 ×2）

> 队列文件 7 份（12-16 … 12-22），12-16 自报「无新来源站点入队列」（4 条 `eclipse-score` / `OpenSecureAIAlliance/governance` / `Akrites-Foundation/SIRT` / `eclipsesdv.org` 均为项目治理档案或基金会博客，上游已标「待人工确认」）。
> 实际提取候选 **10 个**，P0 落地 1 个（`kubernetes-community-governance/`，第九个 P0），P1 1 个，P2 8 个，排除 2 个。
> 所有 URL 于 2026-12-22 04:30–05:10 CST 实测，读数为一手 curl / GitHub API。

### 排除 / 不入池来源（2026-12-16 ~ 2026-12-22）

| 来源 | 原因 |
|------|------|
| 2026-12-16 队列 | ⏭️ 自报无新来源站点：4 条 `eclipse-score` / `OpenSecureAIAlliance/governance` / `Akrites-Foundation/SIRT` / `eclipsesdv.org` 均为项目治理档案或基金会官方博客，属观测点；与 12-15 对 `opensearch-project/technical-steering` 的处置一致，本库不重复写 |
| `anthropics/rattle`（12-20 + 12-22 两次入队） | ⏭️ **项目 ≠ 来源**（12-19 / 12-20 判例重申）。数据可复核（2026-12-22 实测 28,941★ / 2,336 fork / 269 PR / **0 merged** / 341 issue / 唯一 commit `3237c149` / `pushed_at` 停在 12-17T18:59:46Z），但它是**单公司单项目**、无随时间变化的可机读制度对象 → 只作观测点，不入 registry。与 12-19 0security / 12-21 chicane 同处置 |
| `verne.sh`（12-22 队列，列但置信度低） | ⏭️ 个人博客 + 单篇退出声明（2026-12-22 实测 200 / 10,948 B）。上游自标「仅列表」。判据：**个人博客属「需人工确认」且单篇无法形成时序增量** → 不入池，留作 #22 verne 退出叙事的素材（与 hyperknot 12-12 的「有 feed 也无增量」同族但更极端：连 feed 都无） |
| `eclipse-score`（12-16）/ `OpenSecureAIAlliance/governance`（12-16） | ⏭️ 项目治理档案，非「来源」站点；上游已标「待人工确认」。与 11-24 gitlab.osti.gov 判例同型：**同一判断不落第二个数据源**（选举/治理文本已有 ai-policy-registry + llvm-discourse 两条通道） |

### P1（观察期）

## 2026-12-22 — Open Intelligence Foundation（openintelligence.foundation）· 政策倡议组织

- 评级：**P1**（队列标「待人工确认」；本轮实测站点 200 / 但**倡议立场明确、非研究机构**，只能当一手反对派材料）
- 来源类型：501(c)(3) 政策倡议/教育组织（旧金山）
- NIE 典型性：**North 3**（「开放是否受第一修正案保护」这条 2027 年最硬制度线的一手文献：公开信列五条判例 Lamont 1965 / Bernstein 1996 / Junger v. Daley 2000 / Sorrell 2011 / McIntyre 1995；锁定的法案文本 H.R. 11301 在 congress.gov 可逐条查）/ **A&R 3**（谁在立法定义「开放模型 = 受宪法保护的表达：谁被排除在定义外」）/ Ostrom 1（公共池塘的规范化论证）。约 2 轴。
- 数据源状态（2026-12-22 实测）：`https://openintelligence.foundation/protect-open-models/` 页面可达（队列给该 URL）；**但倡议组织的文本不构成时序流**（公开信一次性发布、五条判例是既有文献），且没有 RSS/feed 的证据 → 属「定向取」而非「增量监测」。
- 为什么不升 P0：**倡议 ≠ 数据源**。与 12-18 OSAIDefense.org / 12-19 HackerNoon 同族判例（立场明确、非研究机构）——三条合起来是「开放权重立法战场」的一手-二手-三手证据链，但**它们都不产生可周期性变化的制度对象**。
- 升级触发：① 该组织发起**诉讼/amicus brief**（出现案号）→ 做「第一修正案 × 开源许可」专题；② H.R. 11301 在 congress.gov 出现委员会动作 → 届时从 Tally 一类立法追踪台取数，不从倡议站取。
- 与现有池的关系：与 #63 CNAS（英文政策侧智库）、12-18 OSAIDefense.org 构成「政策侧第三条线」；**无重复**。

### P2（记录备案）

## 2026-12-17 — shattered.io / Open Source Experience（巴黎）峰会

- 评级：**P2**
- 来源类型：技术媒体二次整理（shattered.io）/ 会议（opensourceexperience.org）
- NIE 典型性：shattered.io 1 轴（会区分「报道确认的」与「作者本人论文的」、主动标注「哪些数字未被报道证实」= 测量纪律的一次性样本）；OSX 峰会 1 轴（欧洲开源行业政策峰会，会出「企业高管原话」一手文本）
- 数据源状态：shattered.io 队列自标「置信度中，作观测点，非来源站」；OSX 峰会队列自标「置信度中（单次命中）」。两站均未做增量性测试。
- 建议触发条件：shattered.io 若出现 **≥3 篇**带「未证实数字」标注的开源政治报道 → 重评；OSX 峰会若发布可下载的议程/讲稿 PDF 集 → 做一次「企业高管原话」对读。

## 2026-12-18 — OSAIDefense.org（Open Source AI Defense）

- 评级：**P2**
- 来源类型：政策倡议/教育组织（Eric S. Raymond 任主席，顾问含 Gregory Kurtzer）
- NIE 典型性：2 轴（A&R 2：开放权重立法线上第一个常设 advocacy 组织；North 2：政策 tracker 自称 20 条、12-12 核验）
- 数据源状态（2026-12-18 队列 + 2026-12-22 实测）：站点 200 / 159,214 B；**源码 BSD 2-Clause 开在 github.com/OSAIDefense/www 可核**——但源码开源 ≠ 数据可增量（tracker 是静态页）。
- 建议触发条件：tracker 出现可 diff 的结构化文件（如 `tracker.yaml` / 每条的 state 字段）→ 升 P1。

## 2026-12-18 — Eclipse AI Registry（ai.open-vsx.org / eclipsefdn-ai-registry）

- 评级：**P2**
- 来源类型：基金会联邦式注册表（治理档案）
- NIE 典型性：3 轴（Ostrom 3：**「一个『信任注册表』自己用什么治理」**= 边界规则的自指；Williamson 2：vendor 仓由各厂商自管、registry-core 做聚合 = 联邦式混合治理；A&R 2：8 个 vendor 仓 `inferred: true` 自陈「该组织并未背书」）
- 数据源状态（2026-12-22 实测）：`ai-registry-core` **6★ / created 2026-04-30 / 21 个 vendor 仓（`vendors.json` 23 条记录，2 条为组织自身）**、`pushed_at 2026-12-21T15:51:17Z`；根目录**无 CODEOWNERS / 无 GOVERNANCE / 无 MAINTAINERS**（实测 contents 列表：AGENTS.md / CLAUDE.md / RUNBOOK.md 有，治理文件没有）；`vendors.json` **当前 0 个 `inferred: true`**（12-18 队列记 21 个 vendor 里 8 个 inferred → **三天内被清掉，这是一个可跟踪的「自陈背书」消失事件**）
- 建议触发条件：① 出现 `CODEOWNERS` / `GOVERNANCE.md` → 升 P1（判据 = 信任注册表是否给自己写了治理规则）；② 出现第三方按该 registry 做筛选（被引用）→ 升 P1。

## 2026-12-19 — HackerNoon（hackernoon.com）· 技术社区 / 独立分析媒体

- 评级：**P2**
- 来源类型：技术社区 / 独立分析媒体
- NIE 典型性：1 轴（A&R 1：对 H.R. 11301 的 100 位公开表态者统计 75 反对 / 17 支持 / 8 居中，含人名、立场、出处 = 「谁在公开站队」的可复核聚合）
- 数据源状态（2026-12-22 实测）：站 200 / 370,734 B；**平台开放投稿、质量参差**，该篇统计方法可复核但**无固定栏目/feed 证据**。
- 建议触发条件：该站出现「开源治理/立法表态」栏目（或 RSS 中有 `opensource` 标签筛选）→ 升 P1。

## 2026-12-19 — github.com/0sec-labs/0security（0security）

- 评级：**P2**
- 来源类型：开源 AI 安全 agent 项目
- NIE 典型性：2 轴（Ostrom 2：把「AI 找到的漏洞」分 Confirmed（模型自述）vs Verified（断网容器跑探测脚本复现）—— **「谁给 AI 的结论背书」的规则**；Williamson 2：每个报告送维护者前有真人研究员签字 = 审核权在科层）
- 数据源状态：队列自标「项目年轻、自报数据；标准设计与验证哲学可读」。**项目 ≠ 来源**（与 12-18 anthropics/rattle 同判）。
- 建议触发条件：若 `0security` 的 Verified 分级被 ≥1 个上游项目（如 kernel/上游维护者）在公告里引用 → 升 P1（判据 = 标准被外部采用）。

## 2026-12-20 — `the-shop/mitnc`（MITNC-1.0）

- 评级：**P2**
- 来源类型：许可证文本 / 社区产物仓库
- NIE 典型性：3 轴（Coase 3：**「只对单一法人（Anthropic）关闭」的 MIT 派生许可证第一次被写成可复用模板**：SPDX `LicenseRef-MITNC-1.0`、EU DSM 4(3) machine-readable opt-out、衍生 weights 的 flow-down 条款；A&R 3：README 自陈因 OSD §5 禁止歧视特定组织故属 source-available 而非 OSI 开源——「开源缺少对等开放工具」的可复核文本；North 2：把「歧视性许可」从个案写成 SPDX 可识别的模板）
- 数据源状态：队列自标「1 commit、作者匿名」；**许可证文本是静态产物，不是时序流**（无法形成增量）。
- 建议触发条件：① 若第二个项目把 MITNC 作为衍生许可采用（跨仓 grep 命中）→ 升 P1，做「对等关闭」的扩散计数；② 若 OSI 对它出正式声明 → 做一次「OSD §5 边界」对读（不升 P0：**它不是数据源，它是文本对象**）。

## 2026-12-20 — dlgt.io（Delegate 博客）· 独立审计博客

- 评级：**P2**
- 来源类型：独立审计博客
- NIE 典型性：2 轴（Ostrom 2：对 `anthropics/rattle` 全仓审计 59,147 文件 / 13,269,937 行，含 parser grammar 与威胁模型逐条对照、无 CI、7 个 bug 全未修 = 「可复核第三方审计」的样本，与 0security 的 Confirmed vs Verified 同型；A&R 2：README 承诺与仓库实际并排摆 = 谁被监督）
- 数据源状态（2026-12-22 实测）：站 200 / 184,445 B；队列自标「审计对象单一、作者匿名」。
- 建议触发条件：出现 **≥3 篇**不同对象的审计（非单一大厂项目）→ 升 P1。

## 2026-12-21 — `manifold-security/chicane`

- 评级：**P2**
- 来源类型：安全团队开源项目（Apache-2.0，Go 反向代理）
- NIE 典型性：2 轴（Williamson 2：AI 时代「防御性欺骗」这一新类别第一次以可读源码形状出现；Ostrom 2：**自承 benchmark 靠不住**——「两个模型预算不同、每次路线不同」= 自报数字的校准样本，与 12-18 VulnCheck 同型）
- 数据源状态：队列自标「2 位贡献者 `asofter`/`zt90nqm`、12-17 才建仓」。项目 ≠ 来源。
- 建议触发条件：若该类别被 ≥1 个基金会/规范纳入（如 OpenSSF 项目列表）→ 升 P1。

## 2026-12-21 — `cloudspannerecosystem/spannercg`

- 评级：**P2**
- 来源类型：大厂官方开源项目（MIT，代码图索引器 + MCP 工具）
- NIE 典型性：2 轴（Coase 2：**「源码不出本地、图元数据进 Spanner」= 一次分工重划**（谁理解代码结构、谁只读原文）；Williamson 2：成本工程自陈省 50% token / 65% 工具调用 = 私有化的度量代价）
- 数据源状态：队列自标「1 位贡献者 `cqian23`、11-30 建仓」。项目 ≠ 来源。
- 建议触发条件：若出现第二家 agent 基础设施采用同架构（源码本地 + 图元数据外置）→ 升 P1。

### 本轮制度信号（队列附带，非独立数据源）

1. **「罚则写下来了，救济通道没长出来」第一次拿到同一项目的两份文本并排（K8s 本轮实测）**：`contributing.md`（2026-12-14 起）写「Repeated violations may result in loss of access to the Kubernetes GitHub organizations」，**全文 grep 不到一条申诉/复检条款**；而同一仓的 `community-membership.md` L208-233 对「不活跃」成员写清了 12 个月无贡献 → CNCF DevStats 计量 → 「may open an issue to quickly be re-instated」。**同一个项目、两种被移出名册的方式，只有一种写了怎么回来。** 判据 = 规则是否配有可执行的分歧解决机制（Ostrom 八原则之一）。
2. **「执行层先于文本层存在」第二次实证**：`github-management/github-moderation.md` 最早提交 **2026-03-02**（5cca6b31，作者 arnab-logs），`## Spam, Automation, and Bad-Faith Contributions` 已列五级处置（PR closure / Issue locking / Participation restriction / Escalation / Account banning）—— 早于 AI Guidance 立节（11-16）八个月。**问「某项目何时开始管 AI」只看 contributing.md 会答错时间。**
3. **「谁批准了规则」从 merged_by 读不出来（第三次）**：PR #9296 的 merged_by = `kubernetes-prow[bot]`；真正的人类批在 reviews 里（Priyankasaggu11929 以 steering 身份 lgtm、katcosgrove /hold + lgtm、janetkuo APPROVED）。与 Django 禁自合、vouch bot 合并同族 —— **平台层的 merged_by 对治理合并不可用**。
4. **「罚则被写下 ≠ 罚则被引用执行」**：全库找不到一条「因违反 AI 政策被移出 org」的公开记录；`kubernetes/org` 的 `area/github-membership` issue 共 3,167 条，全部是 `REQUEST: New membership`。近 100 次 `config/kubernetes/org.yaml` 提交（2026-10-13 → 12-18）里 add-ish **70**、remove-ish **13**，移除 commit 有 `0015a8ea`（Remove jmdeal）/ `4e906a65`（remove k8s-release-robot，**6 小时后被 `d765fe65` Revert** —— 一个当场撤销的移除，找不到原因字段）。
5. **「治理文本改了两次，谁有权改它的名单四年没动」**：`contributors/guide/OWNERS` 最后一次改动是 **2022-11-01**（86a9a7a2），approvers 只有 `mrbobbytables` 一人；而它管的 `contributing.md` 在 2026 年改了 2 次。**「可修订人数」是一个可以跨项目比较的指标**（→ 已写入 registry `signals_to_monitor`）。
6. **「自陈背书」三天内消失（Eclipse AI Registry 12-18 → 12-22）**：12-18 队列记 21 个 vendor 仓里 **8 个 `inferred: true`**（自陈「该组织并未背书」），12-22 实测 `vendors.json` 23 条记录里 **`inferred: true` 已归零**、根目录仍无 CODEOWNERS / GOVERNANCE / MAINTAINERS、**6★**、187 天建仓 —— **「信任注册表」自己不写治理文件，自陈的『未背书』标记也能一夜清空**。
7. **「有 feed 也无增量」之后的新形态：有源码也不等于有增量（OSAIDefense.org）**：站 200 / 159,214 B，站源码 BSD 2-Clause 开在 `github.com/OSAIDefense/www` 可核 —— 但 tracker 是静态页，**开源了网站 ≠ 开源了一个可增量取数的数据对象**。判据：**看有没有一个「随时间变化的、可机读的对象」**（与 12-16 起的「作者实体/研究页 ≠ 来源」判例同族，已达第四次）。
