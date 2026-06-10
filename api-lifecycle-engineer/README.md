# API全生命周期工程代理 (TraeSolo Skill)

> 一个覆盖 API **选型评估 → 集成开发 → 测试部署 → 监控运维 → 安全审计 → 下线迁移** 全流程的 TraeSolo AI 助手 Skill。

<p align="center">
  <img alt="Version" src="https://img.shields.io/badge/version-1.0.0-blue" />
  <img alt="License" src="https://img.shields.io/badge/license-MIT-green" />
  <img alt="Protocols" src="https://img.shields.io/badge/protocols-REST%20%7C%20GraphQL%20%7C%20gRPC%20%7C%20SOAP%20%7C%20Webhook-orange" />
  <img alt="Languages" src="https://img.shields.io/badge/sdk-TS%20%7C%20Py%20%7C%20Java%20%7C%20Go-purple" />
</p>

## 目录

- [为什么需要这个 Skill？](#为什么需要这个-skill)
- [前置要求](#前置要求)
- [功能全景：九大模块](#功能全景九大模块)
- [快速安装](#快速安装)
- [安装验证](#安装验证)
- [如何使用](#如何使用)
  - [场景一：集成一个新 API](#场景一集成一个新-api)
  - [场景二：优化现有 API 性能](#场景二优化现有-api-性能)
  - [场景三：API 版本升级迁移](#场景三api-版本升级迁移)
  - [场景四：API 安全审计](#场景四api-安全审计)
  - [场景五：API 对比选型](#场景五api-对比选型)
  - [场景六：从零开始全流程](#场景六从零开始全流程)
- [触发关键词大全](#触发关键词大全)
- [渐进式交互流程](#渐进式交互流程)
- [演示案例：微信支付 V2→V3 迁移](#演示案例微信支付-v2v3-迁移)
- [模板目录参考](#模板目录参考)
- [技术架构与设计原则](#技术架构与设计原则)
- [常见问题 FAQ](#常见问题-faq)
- [自定义与扩展](#自定义与扩展)
- [贡献指南](#贡献指南)
- [版本历史](#版本历史)
- [许可](#许可)

---

## 为什么需要这个 Skill？

在现代软件开发中，API 集成是最常见也最繁琐的工作之一。开发者经常面临：

| 痛点 | 传统做法 | 本 Skill 的解法 |
|------|---------|----------------|
| **选型困难** | 手动搜索 + 试错，耗时数天 | 自动搜索服务商、生成多维度对比报告 |
| **重复代码** | 每个 API 都得写一次 HTTP 客户端 | 自动生成类型安全的 SDK（4种语言） |
| **测试不全面** | 只写单元测试，遗漏契约和性能 | 一键生成单元/集成/契约/性能测试 |
| **运维缺失** | 上线后再加监控 | 代码内置 Prometheus 指标 + 日志 + 追踪 |
| **安全隐患** | 密钥硬编码、忘记检查 | 27项安全检查 + GDPR/PIPL 合规报告 |
| **升级痛苦** | 手动对比文档差异，容易遗漏 Breaking Change | 自动差异分析 + 迁移计划 + 兼容层 |
| **文档零散** | API 文档、测试报告、部署配置分散各处 | 统一输出 README/Postman/ADR |

**一句话：减少 80% 的 API 集成重复劳动，确保安全与可观测性。**

---

## 前置要求

| 要求 | 说明 |
|------|------|
| TraeSolo IDE | 需要 TraeSolo 最新版本（支持自定义 Skill 加载） |
| 网络连接 | 部分功能（如选型对比）需要 WebSearch 能力 |
| 项目目录 | 建议在已有项目根目录安装（支持自动嗅探技术栈） |
| 可选工具 | `git`、`curl`（用于一键安装脚本） |

---

## 功能全景：九大模块

每个模块都是独立激活的——Skill 会先问你 "你想做什么？"，只激活相关的 1-3 个模块，不会一次性抛出所有功能。

| # | 模块 | 输入 | 输出 | 适用时机 |
|---|------|------|------|---------|
| 1 | **API选型与对比顾问** | 功能需求（如"发短信"） | 多服务商对比表 + 推荐 + POC代码 | 项目启动选型阶段 |
| 2 | **全协议智能解析与代码生成** | OpenAPI/GraphQL Schema/.proto/WSDL | TypeScript/Python/Java/Go SDK + 前端 Hooks | 确定服务商后 |
| 3 | **端到端自动化测试工厂** | API 文档 / SDK 代码 | 单元测试 / 集成测试 / 契约测试 / 性能压测 | 开发过程中 |
| 4 | **运维与可观测性集成** | 项目配置文件 | Prometheus 指标 + OpenTelemetry 追踪 + 告警规则 | 上线前准备 |
| 5 | **安全合规审计师** | 项目代码 | 27 项安全检查结果 + GDPR/PIPL 合规报告 | 任何阶段 |
| 6 | **自动化部署与CI/CD** | 项目配置 | Dockerfile + K8s 清单 + GitHub Actions/GitLab CI | 上线部署 |
| 7 | **智能迁移与版本升级** | 新旧版 API 文档 | 差异报告 + 迁移计划 + 兼容层代码 + CHANGELOG | API 升级时 |
| 8 | **协作与文档中心** | API 定义 | README + Postman Collection + 错误码速查表 | 交付阶段 |
| 9 | **成本与碳足迹优化** | 实际调用数据 | 字段精简建议 + 缓存策略 + 批量优化方案 | 运行优化 |

---

## 快速安装

### 方式一：一键安装（推荐）

在项目根目录执行：

```bash
curl -fsSL https://raw.githubusercontent.com/你的用户名/api-lifecycle-engineer-skill/main/install.sh | bash
```

脚本会自动：
1. 检测项目类型（Node.js / Python / Java / Go）
2. 在 `.trae/skills/` 目录下创建 Skill 文件
3. 提示重启 TraeSolo

### 方式二：手动安装

```bash
# Step 1: 进入项目目录
cd /path/to/your-project

# Step 2: 创建 skill 目录
mkdir -p .trae/skills

# Step 3: 下载核心定义文件
curl -fsSL https://raw.githubusercontent.com/你的用户名/api-lifecycle-engineer-skill/main/SKILL.md \
  -o .trae/skills/SKILL.md

# Step 4: 下载模板文件
# 方式 A: 通过 Release 下载（推荐）
curl -fsSL https://github.com/你的用户名/api-lifecycle-engineer-skill/releases/latest/download/templates.tar.gz \
  | tar -xzf - -C .trae/skills/

# 方式 B: 如果已经 clone 了仓库
cp -r path/to/api-lifecycle-engineer-skill/SKILL.md .trae/skills/
cp -r path/to/api-lifecycle-engineer-skill/templates .trae/skills/

# Step 5: 重启 TraeSolo IDE
```

### 方式三：Git Submodule（团队共享）

适用于多人协作的项目，统一 Skill 版本：

```bash
# Step 1: 添加 submodule
cd /path/to/your-project
git submodule add https://github.com/你的用户名/api-lifecycle-engineer-skill.git .trae/skills/api-lifecycle-engineer

# Step 2: 创建软链接
ln -s .trae/skills/api-lifecycle-engineer/SKILL.md .trae/skills/SKILL.md
ln -s .trae/skills/api-lifecycle-engineer/templates .trae/skills/templates

# Step 3: 提交到仓库
git commit -m "chore: add API lifecycle engineer skill as submodule"

# 其他团队成员 clone 后执行：
git submodule update --init --recursive
```

### 方式四：Docker 开发环境

```dockerfile
# Dockerfile
FROM node:20-alpine

# 安装 Skill
RUN mkdir -p /workspace/.trae/skills \
  && curl -fsSL https://raw.githubusercontent.com/你的用户名/api-lifecycle-engineer-skill/main/SKILL.md \
     -o /workspace/.trae/skills/SKILL.md \
  && curl -fsSL https://github.com/你的用户名/api-lifecycle-engineer-skill/releases/latest/download/templates.tar.gz \
     | tar -xzf - -C /workspace/.trae/skills/

WORKDIR /workspace
```

---

## 安装验证

安装完成后，在 TraeSolo 对话中输入以下内容验证是否激活成功：

> **"我想集成支付宝支付"**

如果 Skill 正常工作，你会看到类似以下响应（而不是通用回答）：

```
检测到API集成需求，我将激活模块 1(选型) + 模块 2(代码生成) + 模块 3(测试) + 模块 6(部署)。

我注意到你的项目使用 [检测到的技术栈]。
在开始之前，请确认：
1. 你的项目使用什么语言/框架？→ [自动检测结果]
2. 你需要重点关注哪些方面？（性能/安全/快速上线）
3. 有没有特定的服务商偏好？
```

如果只收到普通回复，请检查：
1. `.trae/skills/` 目录下的 `SKILL.md` 文件是否存在
2. TraeSolo 是否已重启
3. 触发关键词是否匹配（参见下方列表）

---

## 如何使用

### 场景一：集成一个新 API

适合场景：需要接入支付宝/微信支付/阿里云短信/Twilio 等第三方服务。

**一句话触发**：
> "集成微信支付到我的项目中"

**Skill 执行流程**：
```
Step 1: 技术栈嗅探 → 识别项目是 Python/FastAPI + React
Step 2: 解析微信支付 OpenAPI 文档 → 生成类型定义
Step 3: 生成 Python SDK 客户端（含签名、重试、日志）
Step 4: 生成前端调起支付的 React Query Hooks
Step 5: 生成单元测试 + 集成测试
Step 6: 生成 Dockerfile + docker-compose.yml
Step 7: 生成安全扫描清单
```

**预期产出**：
- 📄 `clients/wechat_pay/client.py` — 带 Prometheus 指标的 SDK
- 📄 `hooks/useWechatPay.ts` — React Query Hooks
- 📄 `tests/test_wechat_pay.py` — 单元测试
- 📄 `Dockerfile` — 部署配置
- 📄 `README.md` — API 集成指南

### 场景二：优化现有 API 性能

适合场景：API 响应慢、调用成本高。

**一句话触发**：
> "优化项目中的短信 API 调用性能"

**Skill 执行流程**：
```
Step 1: 分析当前 API 调用代码 → 识别 N+1 问题
Step 2: 检查响应体 → 标记从未使用的字段（建议过滤）
Step 3: 检测可缓存 GET 请求 → 建议缓存策略
Step 4: 生成性能测试脚本（k6）→ 给出基准数据
Step 5: 输出优化建议清单
```

**预期产出**：
- 📄 字段精简建议（哪些字段从未使用）
- 📄 缓存策略（ETag/Redis/CDN 三级方案）
- 📄 批量接口建议（如果能合并请求）
- 📄 `tests/performance/k6_script.js` — 压测脚本

### 场景三：API 版本升级迁移

适合场景：服务商升级 API（V2→V3）、SDK 大版本变更。

**一句话触发**：
> "从微信支付 V2 迁移到 V3"

**Skill 执行流程**：
```
Step 1: 搜索新老 API 文档 → 生成差异分析报告
Step 2: 标注 Breaking Changes（签名算法/数据格式/端点路径）
Step 3: 生成 4 阶段迁移计划（准备/兼容层/灰度/全量）
Step 4: 生成 Adapter 兼容层代码（含灰度路由）
Step 5: 生成回滚预案
Step 6: 生成 CHANGELOG.md
```

**预期产出**（演示案例有完整示例）：
- 📄 `migration/diff_report.md` — 差异分析
- 📄 `migration/migration_plan.md` — 迁移计划
- 📄 `clients/wechat_pay_adapter.py` — 兼容层
- 📄 `CHANGELOG.md` — 变更日志

### 场景四：API 安全审计

适合场景：上线前安全审查、定期安全巡检。

**一句话触发**：
> "对项目中的 API 调用做安全审计"

**Skill 执行流程**：
```
Step 1: 扫描所有 API 客户端代码
Step 2: 检查硬编码密钥、非 HTTPS、证书验证禁用
Step 3: 检查 SQL 注入、SSRF、XSS 风险
Step 4: 检查日志中是否包含敏感字段
Step 5: 检查数据合规（GDPR/PIPL）
Step 6: 生成安全修复清单（按严重级别排序）
```

**预期产出**：
- 📄 `security/scan_report.md` — 27 项安全检查结果
- 📄 `security/privacy_report.md` — 数据隐私合规差距分析
- 📄 密钥最小权限策略建议

### 场景五：API 对比选型

适合场景：项目启动时选择短信/支付/地图等服务商。

**一句话触发**：
> "对比 Twilio、阿里云短信和腾讯云短信，我要发国际短信"

**Skill 执行流程**：
```
Step 1: 搜索三家服务商最新定价（实时 WebSearch）
Step 2: 生成对比矩阵（价格/SLA/SDK/文档/地域覆盖）
Step 3: 给出推荐（首选 + 备选）
Step 4: 生成 POC 代码片段
```

**预期产出**：
- 📄 服务商对比表（markdown 表格+星级评分）
- 📄 推荐结论（含理由和切换成本预估）
- 📄 每家服务商的 Hello World 代码

### 场景六：从零开始全流程

适合场景：构建一个全新的 API 集成。

**一句话触发**：
> "我要在项目中接入高德地图 API，从选型到部署全流程"

**Skill 执行流程**：
```
Step 1: 对比高德/百度/腾讯地图 API → 推荐
Step 2: 解析高德 OpenAPI 文档
Step 3: 生成 SDK 客户端（后端）+ Hooks（前端）
Step 4: 生成测试（单元/集成/契约）
Step 5: 生成部署配置（Docker/K8s）
Step 6: 生成监控指标（Prometheus）
Step 7: 生成安全检查清单
Step 8: 汇总文档 README
```

---

## 触发关键词大全

| 分类 | 触发短语 | 激活模块 |
|------|---------|---------|
| **集成类** | "集成微信支付"、"接入支付宝"、"调用高德地图API"、"对接短信接口"、"集成XX推送" | 1→2→3→6 |
| **选型类** | "对比Twilio和阿里云短信"、"哪个支付服务商好"、"API选型推荐"、"推荐地图服务" | 1 |
| **测试类** | "生成Mock API"、"写接口测试"、"契约测试"、"性能压测"、"API测试" | 3 |
| **优化类** | "API性能优化"、"响应太慢"、"减少API调用"、"优化请求" | 4→9 |
| **安全类** | "API安全审计"、"密钥扫描"、"安全审查"、"合规检查" | 5 |
| **升级类** | "从V2迁移到V3"、"API版本升级"、"Breaking Change"、"迁移" | 7 |
| **部署类** | "配置API网关"、"API限流"、"生成Dockerfile"、"K8s部署" | 6 |
| **监控类** | "API监控"、"链路追踪"、"日志配置"、"告警规则" | 4 |
| **文档类** | "生成API文档"、"Postman Collection"、"API README" | 8 |
| **成本类** | "优化API成本"、"减少出站流量"、"缓存优化" | 9 |
| **全流程** | "从零开始集成XX"、"全流程接入XX"、"新项目接入XX" | 1→2→3→4→5→6→8 |

---

## 渐进式交互流程

Skill 不会一次性输出所有内容。以下是典型交互模式：

```
你: "集成微信支付"
                    ┌─────────────────────────┐
                    │ 意图识别: API集成类       │
                    │ 激活模块: 1→2→3→6       │
                    └──────────┬──────────────┘
                               ▼
              ┌──────────────────────────────┐
              │ 确认技术栈 + 偏好 + 限制       │
              │ 1️⃣ 检测到: Python/FastAPI    │
              │ 2️⃣ 你有什么特殊要求？         │
              └──────────┬──────────────────┘
                               ▼
你: "用Python，需要性能优先"
                               │
              ┌──────────────────────────────┐
              │ 生成产物列表                   │
              │ ✅ SDK客户端 (Python)         │
              │ ✅ 前端Hooks (React Query)    │
              │ ✅ 测试文件 (pytest + k6)     │
              │ ✅ 部署配置 (Docker + K8s)    │
              │ 是否开始生成？                 │
              └──────────┬──────────────────┘
                               ▼
你: "开始生成"
                               │
              ┌──────────────────────────────┐
              │ 输出所有文件                   │
              │ Step 1/6: 解析API文档 → ✓    │
              │ Step 2/6: 生成客户端 → ✓     │
              │ Step 3/6: 生成测试 → ✓       │
              │ Step 4/6: 生成部署 → ✓       │
              │ Step 5/6: 安全扫描 → ✓       │
              │ Step 6/6: 汇总文档 → ✓       │
              └──────────┬──────────────────┘
                               ▼
              ┌──────────────────────────────┐
              │ 交付总结 + 下一步建议          │
              │ 需要我帮你:                    │
              │ 1. 部署到Kubernetes?          │
              │ 2. 做性能压测?                 │
              │ 3. 重新选型?                  │
              └──────────────────────────────┘
```

---

## 演示案例：微信支付 V2→V3 迁移

以下是一个完整的演示，展示 Skill 如何帮助开发者完成 API 版本升级迁移。

### 1. 用户输入

```
"我需要把微信支付从V2迁移到V3"
```

### 2. Skill 响应摘要

> 检测到 **API版本迁移** 需求，激活模块 **7（智能迁移）+ 5（安全审计）**。
>
> 技术栈检测：Python/FastAPI + React/TypeScript
>
> 请确认：
> 1. 现有V2代码在哪个目录？
> 2. 是否需要灰度切换？
> 3. 截止日期？

### 3. 生成内容清单

| 产出物 | 内容 | 文件类型 |
|--------|------|---------|
| 差异分析报告 | 7个变更点（3个BREAKING + 3个MODIFIED + 1个NEW） | Markdown |
| 迁移计划 | 4个阶段，每阶段详细任务清单 | Markdown |
| Python兼容层 | Adapter模式 + 灰度路由 + Prometheus指标 + 签名日志 | Python |
| 前端Hooks | React Query + 调起支付JSAPI | TypeScript |
| 部署配置 | Docker Compose + 密钥管理 | YAML |
| 监控告警 | 5条 Prometheus 告警规则 | YAML |
| 安全审计 | 密钥管理/传输安全/数据隐私检查 | Markdown |

### 4. 兼容层代码片段（示意）

```python
class WechatPayAdapter:
    """V2/V3 统一适配器，支持灰度切换"""

    def _resolve_version(self, out_trade_no: str):
        """按订单号哈希决定走V2还是V3"""
        gray_ratio = int(os.environ.get("WECHAT_V3_GRAY_RATIO", "0"))
        hash_val = int(hashlib.md5(out_trade_no.encode()).hexdigest()[:8], 16)
        return PayVersion.V3 if hash_val % 100 < gray_ratio else PayVersion.V2
```

完整代码详见 [SKILL.md](SKILL.md) 中的演示案例章节。

---

## 模板目录参考

本 Skill 附带 **37 个模板文件**，覆盖 4 种编程语言的 SDK、4 种测试框架、3 种监控系统、2 种 CI/CD 平台等。

```
templates/
│
├── sdk/                          # SDK 代码模板（4种语言 × 多框架）
│   ├── typescript/               # TypeScript (axios + React Query + SWR + VueUse)
│   │   ├── client.ts.tmpl        #   核心 HTTP 客户端（含重试、日志、指标）
│   │   ├── types.ts.tmpl         #   类型定义（枚举、接口、请求/响应模型）
│   │   ├── react-query.ts.tmpl   #   React Query Hooks（缓存 + 自动刷新）
│   │   ├── swr.ts.tmpl           #   SWR Hooks
│   │   └── vueuse.ts.tmpl        #   VueUse Composables
│   ├── python/                   # Python (httpx + Pydantic v2)
│   │   ├── client.py.tmpl        #   同步客户端（带签名、重试、指标）
│   │   ├── async_client.py.tmpl  #   异步客户端（支持 FastAPI）
│   │   └── models.py.tmpl        #   Pydantic v2 数据模型
│   ├── java/                     # Java (OkHttp + Spring RestClient)
│   │   ├── ApiClient.java.tmpl   #   OkHttp 封装（Micrometer 指标）
│   │   ├── model.java.tmpl       #   Lombok + Jackson 模型
│   │   └── spring-client.java.tmpl # Spring RestClient 封装
│   └── go/                       # Go (net/http + Prometheus)
│       ├── client.go.tmpl        #   HTTP 客户端（zap 日志 + 重试）
│       └── types.go.tmpl         #   struct + JSON 类型定义
│
├── testing/                      # 测试模板
│   ├── unit/                     # 单元测试
│   │   ├── jest.test.ts.tmpl     #   MSW + Jest（TypeScript 项目）
│   │   ├── pytest_test.py.tmpl   #   pytest + responses（Python 项目）
│   │   └── junit_test.java.tmpl  #   JUnit 5 + WireMock（Java 项目）
│   ├── integration/              # 集成测试
│   │   ├── docker-compose.test.yml.tmpl  #  Testcontainers 编排
│   │   └── integration_test.py.tmpl      #  真实 HTTP 集成测试
│   ├── contract/                 # 契约测试
│   │   └── pact_test.ts.tmpl     #   Pact v3 消费者驱动契约
│   └── performance/              # 性能测试
│       ├── k6_script.js.tmpl     #   k6（阶梯加压 + 阈值 + 报告）
│       └── jmeter_plan.jmx.tmpl  #   JMeter（100并发 + 5分钟）
│
├── monitoring/                   # 监控与可观测性
│   ├── prometheus/
│   │   ├── metrics.py.tmpl       #   Python Prometheus 指标采集
│   │   └── metrics.ts.tmpl       #   TypeScript Prometheus 指标采集
│   ├── opentelemetry/
│   │   └── tracing.ts.tmpl       #   OpenTelemetry 链路追踪（Span + 中间件）
│   └── alerting/
│       └── rules.yml.tmpl        #   AlertManager/Grafana 告警规则（8条）
│
├── deployment/                   # 部署与 CI/CD
│   ├── docker/
│   │   ├── Dockerfile.tmpl       #   多阶段构建（build + run 分离）
│   │   └── docker-compose.yml.tmpl # 编排（含 Redis/Prometheus/Grafana）
│   ├── kubernetes/
│   │   ├── deployment.yaml.tmpl  #   Deployment + Service + ConfigMap + PDB
│   │   └── hpa.yaml.tmpl         #   HPA（CPU/内存/自定义指标）
│   └── ci-cd/
│       ├── github-actions.yml.tmpl    #   GitHub Actions（8阶段流水线）
│       └── gitlab-ci.yml.tmpl         #   GitLab CI（9阶段流水线）
│
├── security/                     # 安全与合规
│   ├── security_scan_checklist.md.tmpl  #  27项安全检查清单
│   └── privacy_report.md.tmpl           #  GDPR/PIPL 数据隐私合规报告
│
├── gateway/                      # API 网关配置
│   ├── kong.yml.tmpl             #   Kong 网关（限流/CORS/JWT/健康检查）
│   └── nginx.conf.tmpl           #   Nginx（TLS/限流/上游/日志）
│
└── migration/                    # API 迁移
    ├── diff_report.md.tmpl             #   差异分析报告（Breaking/Modified/Added/Removed）
    ├── migration_plan.md.tmpl           #   4阶段迁移计划（准备/灰度/全量/清理）
    └── compatibility_adapter.py.tmpl    #   Adapter 兼容层 + 灰度路由
```

### 模板使用说明

模板中的 `{{ variable_name }}` 占位符会在实际生成时代入具体的 API 信息（如 `{{ api_name }}`、`{{ base_url }}`、`{{ auth_type }}` 等）。每个模板都包含完整的注释说明为什么这样设计，特别在签名算法、重试策略等易错点有详细注释。

---

## 技术架构与设计原则

### 核心设计理念

```
┌─────────────────────────────────────────────────────────────┐
│                  渐进式交互                                  │
│  只激活相关模块，不一次性抛出所有功能                             │
├─────────────────────────────────────────────────────────────┤
│                  代码即文档                                   │
│  签名算法/重试策略/安全考量 → 详细注释                            │
├─────────────────────────────────────────────────────────────┤
│                  零信任安全                                   │
│  ① 代码中绝无明文密钥                                        │
│  ② 密钥仅从环境变量/Secret Manager读取                        │
│  ③ 最小权限原则（权限配置自动分析）                              │
├─────────────────────────────────────────────────────────────┤
│                  可观测性植入                                  │
│  所有客户端代码默认包含：                                     │
│  ① 结构化日志（request_id + duration_ms）                    │
│  ② Prometheus 指标（请求量/延迟/错误率/重试次数）               │
│  ③ 超时 + 重试（指数退避，仅对5xx重试）                        │
├─────────────────────────────────────────────────────────────┤
│                  技术栈自适应                                  │
│  自动检测 package.json / pyproject.toml / pom.xml / go.mod   │
│  → 匹配项目已用的 HTTP 库（不引入额外依赖）                      │
└─────────────────────────────────────────────────────────────┘
```

### 模块依赖关系

```
    ┌──────────┐
    │  选型(1)  │ ← 独立模块，任何时候都可以用
    └────┬─────┘
         ▼
    ┌──────────┐     ┌──────────┐
    │ 代码生成(2) │ ←───│ 文档(8)  │
    └────┬─────┘     └──────────┘
         ▼
    ┌──────────┐     ┌──────────┐
    │  测试(3)  │ ←───│ 迁移(7)  │
    └────┬─────┘     └──────────┘
         ▼
    ┌──────────┐     ┌──────────┐
    │ 部署(6)   │ ←───│ 监控(4)  │
    └────┬─────┘     └────┬─────┘
         │                │
         ▼                ▼
    ┌──────────┐     ┌──────────┐
    │ 安全(5)   │     │ 成本(9)  │
    └──────────┘     └──────────┘
```

---

## 常见问题 FAQ

### Q: Skill 无法激活怎么办？

检查以下三点：
1. 确认 `.trae/skills/SKILL.md` 文件存在且内容完整
2. 重启 TraeSolo IDE（必要步骤）
3. 确认触发关键词在 "触发关键词大全" 列表中

### Q: 生成的代码与项目现有代码风格不一致？

Skill 会自动检测项目的：
- 缩进风格（2空格/4空格/Tab）
- 引号风格（单引号/双引号）
- 包管理器（npm/yarn/pnpm/pip/poetry/maven/gradle）
- 已安装的 HTTP 库（不会引入额外依赖）

如果仍有风格问题，请在第一次交互时告知。

### Q: 如何只使用部分模块？

Skill 的渐进式交互会先问你想做什么，只激活相关模块。你也可以直接说明：
- "只帮我生成测试代码" → 只激活模块 3
- "只做安全审计" → 只激活模块 5

### Q: 模板里的占位符怎么用？

模板使用 `{{ variable_name }}` 语法，是 Handlebars/Mustache 风格的模板引擎。在实际对话中，Skill 会自动识别上下文代入实际值（如 API 名称、基础 URL、认证方式等），你无需手动处理。

### Q: 支持 GraphQL 和 gRPC 吗？

支持。模块 2 支持：
- REST：OpenAPI 3.x / Swagger 2.0 (JSON/YAML)
- GraphQL：Schema Definition Language / Introspection JSON
- gRPC：.proto 文件
- SOAP：WSDL XML
- Webhook：手动描述 / 示例 Payload

### Q: 生成的密钥配置安全吗？

安全。所有生成的配置遵循：
1. 密钥通过环境变量注入（`process.env.XXX` / `os.environ["XXX"]`）
2. `.env.example` 文件只有占位符，不包含真实值
3. 私钥文件权限建议设为 `0400`
4. 支持 Docker Secrets / K8s Secrets

### Q: 如何更新 Skill 到最新版本？

```bash
# 一键安装方式
curl -fsSL https://raw.githubusercontent.com/你的用户名/api-lifecycle-engineer-skill/main/install.sh | bash

# Git Submodule 方式
cd /path/to/your-project
git submodule update --remote .trae/skills/api-lifecycle-engineer
```

### Q: 运行时出现 Prometheus 指标冲突？

如果你在同一个进程中运行多个 API 客户端，可能会出现指标名称冲突。可以为每个客户端设置不同的指标前缀，或者在生成时告知 Skill。

---

## 自定义与扩展

### 添加新的 SDK 语言支持

在 `templates/sdk/` 下创建新目录（如 `templates/sdk/rust/`），参考现有模板创建以下文件：
- `client.rs.tmpl` — HTTP 客户端
- `types.rs.tmpl` — 类型定义

然后在 [SKILL.md](SKILL.md) 的"代码生成矩阵"表中添加该语言的支持信息。

### 自定义模板变量

模板模板支持的变量列表：

| 变量名 | 说明 | 示例值 |
|--------|------|--------|
| `{{ api_name }}` | API 名称 | 微信支付 |
| `{{ api_name_snake }}` | snake_case 名称 | wechat_pay |
| `{{ api_name_pascal }}` | PascalCase 名称 | WechatPay |
| `{{ api_name_upper }}` | 全大写名称 | WECHAT_PAY |
| `{{ auth_type }}` | 认证方式 | bearer_token / hmac / rsa_signature |
| `{{ protocol }}` | 协议类型 | REST / GraphQL / gRPC |
| `{{ package_name }}` | 包名 (Java/Go) | com.example.wechatpay |
| `{{ endpoints }}` | 端点列表（数组） | — |
| `{{ base_url }}` | API 基础 URL | https://api.example.com |

### 集成到现有 Monorepo

Monorepo 项目中，Skill 文件应在仓库根目录的 `.trae/skills/` 下，这样所有子项目都可以使用。

---

## 贡献指南

欢迎贡献！请遵循以下流程：

1. **提交 Issue**: 描述你想要的功能或发现的 Bug
2. **Fork 仓库**: 创建你的分支
3. **修改 SKILL.md**: 如果添加新功能模块
4. **添加模板**: 在 `templates/` 下添加对应的模板文件
5. **提交 PR**: 描述变更内容和影响范围

### 开发规范

- 模板文件命名：`template_name.{语言}.tmpl`（如 `client.py.tmpl`）
- 模板变量使用双花括号：`{{ variable_name }}`
- 所有新增代码必须附带：日志 + 指标 + 安全检查
- README 同步更新

### Roadmap

- [ ] 更多 SDK 语言支持（Rust、Ruby、Kotlin、Swift）
- [ ] 异步客户端模板深度优化
- [ ] 基于实际调用数据分析的成本优化
- [ ] API 变更监控（定时对比文档差异）
- [ ] GraphQL Federation 支持
- [ ] WebSocket/SSE 协议支持

---

## 版本历史

| 版本 | 日期 | 变更内容 |
|------|------|---------|
| 1.0.0 | 2026-05-15 | 初始发布。九大模块完整覆盖，4种语言SDK，37个模板 |

---

## 许可

[MIT License](LICENSE)

Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

---

*Made with ❤️ by API Lifecycle Engineer Team*