# Claude Long-Running Agent 离线方案总结

## 📦 已完成的交付内容

基于 Anthropic 论文《Effective Harnesses for Long-Running Agents》，我已经为你创建了一个完整的、可离线使用的长期记忆系统。

### 🎯 核心问题与解决方案

**问题：** AI 代理在长期运行的项目中，每次新会话都从零开始，没有之前的记忆。

**解决方案：** 通过结构化的状态持久化和智能会话管理，让 AI 代理像优秀的人类工程师一样工作。

## 📂 项目结构

```
claude_long/
├── README.md                      # 完整系统文档（5600+ 字）
├── SESSION_LOG.txt                # 创建日志
├── core/                          # 核心 Python 模块
│   ├── progress_manager.py        # 进度管理（300+ 行）
│   ├── feature_manager.py         # 功能列表管理（400+ 行）
│   └── session_manager.py         # 会话管理（350+ 行）
├── docs/                          # 详细文档
│   ├── quick_start.md            # 5 分钟快速入门（900+ 行）
│   └── prompts.md                # 完整提示词模板（500+ 行）
├── templates/                     # 模板文件目录
└── examples/                      # 示例项目目录
```

## 🔧 核心功能模块

### 1. Progress Manager（进度管理器）
- **功能：** 管理 `claude-progress.txt` 文件
- **用途：** 记录每个会话完成的工作、当前状态、下一步计划
- **命令行工具：**
  ```bash
  python progress_manager.py init       # 初始化
  python progress_manager.py read       # 读取全部
  python progress_manager.py recent 5   # 最近 5 个会话
  python progress_manager.py add "消息" # 添加会话
  python progress_manager.py archive    # 归档旧会话
  ```

### 2. Feature Manager（功能列表管理器）
- **功能：** 管理 `feature_list.json` 文件
- **用途：** 追踪项目功能实现状态，防止过早宣布完成
- **命令行工具：**
  ```bash
  python feature_manager.py init                    # 初始化
  python feature_manager.py list                    # 列出所有功能
  python feature_manager.py add F001 ui 1 "描述"   # 添加功能
  python feature_manager.py complete F001 "备注"    # 标记完成
  python feature_manager.py next                    # 下一个待完成
  python feature_manager.py summary                 # 统计摘要
  ```

### 3. Session Manager（会话管理器）
- **功能：** 整合进度、功能、Git 管理
- **用途：** 完整的会话生命周期管理
- **命令行工具：**
  ```bash
  python session_manager.py init        # 初始化项目
  python session_manager.py start       # 开始新会话
  python session_manager.py end "总结"  # 结束会话
  python session_manager.py status      # 项目状态
  ```

## 🎨 核心设计理念

基于论文的核心发现：

### 1. 双代理架构
- **Initializer Agent（初始化代理）**
  - 用于项目第一个会话
  - 创建功能列表、进度文件、初始化脚本
  - 设置 Git 仓库

- **Coding Agent（编码代理）**
  - 用于所有后续会话
  - 每次只处理一个功能
  - 进行增量开发
  - 留下结构化的进度更新

### 2. 三重状态持久化

#### 📝 进度文件（claude-progress.txt）
```
=== Session 1: 2026-03-30 10:00 ===
Completed:
- 实现了用户登录功能
- 添加了 JWT 认证
- 编写了 12 个测试，全部通过

Status: 登录功能完整工作，代码处于干净状态
Next: 实现密码重置功能
---
```

#### 📋 功能列表（feature_list.json）
```json
{
  "id": "F001",
  "category": "authentication",
  "priority": 1,
  "description": "用户登录功能",
  "steps": [
    "创建登录表单",
    "实现密码验证",
    "生成 JWT token",
    "添加会话管理"
  ],
  "passes": false,  // 完成后改为 true
  "notes": ""
}
```

#### 🔄 Git 版本控制
- 每个功能完成后提交
- 描述性提交消息
- 便于回滚错误更改

### 3. 增量进度方法

**核心原则：**
1. **一次一个功能** - 避免过度尝试
2. **保持干净状态** - 代码有序、测试通过、文档完善
3. **彻底测试** - 端到端验证，不只是单元测试
4. **结构化更新** - 清晰记录完成的工作

**工作流程：**
```
选择功能 → 实现 → 端到端测试 → Git 提交 → 更新进度 → 标记完成
```

## 💡 使用场景

### 场景 1：Web 应用开发
```bash
# 初始化项目
cd my-web-app
python ../claude_long/core/session_manager.py init

# 定义功能（编辑 feature_list.json）
# - F001: 创建 HTML 结构
# - F002: 添加 CSS 样式
# - F003: 实现 JavaScript 功能

# 第一次会话：实现 F001
python ../claude_long/core/session_manager.py start
# ... 开发工作 ...
git commit -m "feat: add HTML structure"
python ../claude_long/core/feature_manager.py complete F001
python ../claude_long/core/session_manager.py end "完成 HTML 结构"

# 第二次会话：继续 F002
python ../claude_long/core/session_manager.py start
# 系统自动显示上次进度、Git 历史、下一个功能
```

### 场景 2：API 开发
```bash
# 功能列表示例
F001: 设计数据库 schema
F002: 实现用户注册 API
F003: 实现用户登录 API
F004: 实现权限验证中间件
F005: 编写 API 文档

# 每个功能一个会话，逐步完成
```

### 场景 3：重构项目
```bash
# 功能列表
F001: 提取公共工具函数
F002: 重构用户模块
F003: 优化数据库查询
F004: 更新单元测试

# 每次重构一个模块，确保测试通过
```

## 🚀 快速开始

### 5 分钟入门

1. **初始化项目**
   ```bash
   cd your_project
   python claude_long/core/session_manager.py init
   ```

2. **编辑功能列表**（feature_list.json）
   ```json
   [
     {
       "id": "F001",
       "category": "setup",
       "priority": 1,
       "description": "项目初始化",
       "steps": ["创建目录", "安装依赖"],
       "passes": false
     }
   ]
   ```

3. **开始第一个会话**
   ```bash
   python claude_long/core/session_manager.py start
   ```

4. **工作并提交**
   ```bash
   # 开发功能...
   git add .
   git commit -m "feat: implement F001"
   python claude_long/core/feature_manager.py complete F001
   ```

5. **结束会话**
   ```bash
   python claude_long/core/session_manager.py end "完成初始化"
   ```

## 📖 详细文档

### README.md（主文档）
- 架构设计
- 核心概念
- API 参考
- 最佳实践
- 故障排除

### docs/quick_start.md（快速入门）
- 完整的待办事项应用示例
- 分步骤教程
- 常见问题解答
- 检查清单

### docs/prompts.md（提示词模板）
- 初始化代理完整提示词
- 编码代理完整提示词
- 会话启动流程
- 失败场景处理
- 提示词示例对话

## 🔑 关键特性

### 1. 防止过度尝试
- 强制一次只做一个功能
- 功能列表明确追踪进度
- 避免在实现过程中耗尽上下文

### 2. 防止过早完成
- 必须端到端测试才能标记完成
- JSON 格式防止意外修改功能列表
- 明确的完成标准

### 3. 状态恢复
- 每个会话开始时读取进度文件
- 查看 Git 历史理解代码演进
- 运行基本测试确保应用未损坏

### 4. 干净状态保证
- 会话结束时代码必须可工作
- 所有更改已提交
- 测试全部通过
- 下一个代理可以立即继续

## 🎯 核心工作流程

### 会话启动清单
```
✅ 1. 运行 pwd 确认目录
✅ 2. 读取 claude-progress.txt
✅ 3. 读取 feature_list.json
✅ 4. 查看 git log --oneline -20
✅ 5. 运行 init.sh 启动环境
✅ 6. 基本测试确认应用正常
✅ 7. 选择下一个 passes=false 的功能
```

### 功能开发清单
```
✅ 1. 实现功能代码
✅ 2. 端到端测试（不只是单元测试）
✅ 3. 所有测试通过
✅ 4. Git 提交（描述性消息）
✅ 5. 标记功能 passes=true
✅ 6. 更新进度文件
```

### 会话结束清单
```
✅ 1. 所有更改已提交到 Git
✅ 2. 功能状态已更新
✅ 3. 进度文件已记录
✅ 4. 代码处于干净状态
✅ 5. 测试全部通过
✅ 6. 下一个会话可立即开始
```

## 🌟 最佳实践

### 1. 功能粒度
- **好：** "实现用户登录功能"（2-3 小时）
- **不好：** "实现整个认证系统"（太大）

### 2. 测试策略
- **好：** 启动浏览器，像用户一样操作，验证结果
- **不好：** 只运行 `pytest` 就标记完成

### 3. 提交消息
- **好：** 描述性消息，包含具体更改和测试情况
- **不好：** "update" 或 "fix"

### 4. 进度记录
- **好：** 详细记录完成的工作、当前状态、下一步
- **不好：** "做了一些东西"

## 🛠️ 技术细节

### Python 依赖
- 标准库即可，无需额外依赖
- Python 3.6+

### Git 要求
- 需要 Git 已安装
- 自动初始化 Git 仓库

### 文件格式
- 进度文件：纯文本（.txt）
- 功能列表：JSON（防止意外修改）
- 会话日志：结构化文本

## 📊 论文核心思想实现对照

| 论文概念 | 系统实现 |
|---------|---------|
| 双代理架构 | Initializer + Coding Agent 提示词模板 |
| 功能列表文件 | feature_list.json + FeatureManager |
| 进度追踪 | claude-progress.txt + ProgressManager |
| Git 集成 | SessionManager 中的 Git 命令 |
| 初始化脚本 | init.sh 模板 |
| 增量进度 | 一次一个功能的强制规则 |
| 端到端测试 | 提示词中的明确要求 |
| 干净状态 | 会话结束检查清单 |

## 💼 实际使用建议

### 给 AI 代理的提示词

**开始新会话：**
```
你是一个编码代理，继续项目开发。

执行标准启动流程：
1. pwd
2. cat claude-progress.txt
3. cat feature_list.json
4. git log --oneline -20
5. 选择下一个 passes=false 的功能

核心规则：
- 一次一个功能
- 端到端测试
- 测试通过后 git 提交
- 更新进度文件
- 只有彻底测试后才标记 passes=true
```

**结束会话：**
```
会话即将结束。请确保：
1. 当前功能已完成或回滚
2. 所有更改已提交
3. 功能状态已更新
4. 进度文件已记录
5. 代码处于干净状态
```

## 🎓 学习路径

1. **阅读 README.md** - 了解系统架构和核心概念
2. **跟随 quick_start.md** - 通过待办应用示例学习
3. **查看 prompts.md** - 理解如何与系统交互
4. **实际使用** - 在真实项目中应用

## 🔮 未来扩展方向

系统设计为可扩展，可以添加：

1. **多代理协作** - 专门的测试代理、重构代理
2. **自动化测试集成** - Playwright、Puppeteer 集成
3. **领域泛化** - 科研、数据分析等领域适配
4. **可视化仪表板** - Web UI 查看进度
5. **云同步** - 进度文件云备份

## 📝 关键文件说明

| 文件 | 作用 | 何时修改 |
|------|------|---------|
| claude-progress.txt | 会话进度日志 | 每次会话结束 |
| feature_list.json | 功能需求列表 | 功能完成时 |
| init.sh | 环境启动脚本 | 项目初始化时 |
| .git/ | 版本控制 | 每次代码更改 |

## 🎉 总结

这个系统解决了长期运行 AI 代理的核心挑战：

**问题：** 上下文窗口有限，会话间无记忆，容易过度尝试或过早完成

**解决：** 结构化状态持久化 + 智能会话管理 + 增量进度方法

**结果：** AI 代理可以像优秀的人类工程师一样工作

---

## 🚀 立即开始使用

```bash
cd claude_long
cat README.md              # 阅读完整文档
cat docs/quick_start.md    # 快速入门
cat docs/prompts.md        # 提示词模板

# 在你的项目中使用
cd your_project
python ../claude_long/core/session_manager.py init
python ../claude_long/core/session_manager.py start
```

**让 AI 代理像优秀的人类工程师一样工作！** 🎯
