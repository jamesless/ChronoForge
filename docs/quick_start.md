# 快速入门指南

这是一个 5 分钟快速入门教程，帮助你立即使用 Claude Long-Running Agent Memory System。

## 场景：构建一个待办事项应用

让我们用这个系统来构建一个简单的待办事项 Web 应用。

### 步骤 1：初始化项目

```bash
# 创建项目目录
mkdir todo-app
cd todo-app

# 初始化长期记忆系统
python ../claude_long/core/session_manager.py init
```

这会创建：
- `claude-progress.txt` - 进度追踪文件
- `feature_list.json` - 功能列表
- `init.sh` - 启动脚本
- `.git/` - Git 仓库

### 步骤 2：定义功能需求

手动编辑 `feature_list.json` 或使用命令添加：

```bash
cd ../claude_long/core

# 添加功能
python feature_manager.py add F001 ui 1 "Create basic HTML structure"
python feature_manager.py add F002 ui 2 "Add CSS styling"
python feature_manager.py add F003 functionality 1 "Implement add todo functionality"
python feature_manager.py add F004 functionality 2 "Implement delete todo functionality"
python feature_manager.py add F005 functionality 3 "Implement mark as complete functionality"
```

或直接编辑 JSON 文件：

```json
[
  {
    "id": "F001",
    "category": "ui",
    "priority": 1,
    "description": "Create basic HTML structure with todo list container",
    "steps": [
      "Create index.html",
      "Add input field for new todos",
      "Add list container for todos",
      "Add basic form elements"
    ],
    "passes": false,
    "notes": ""
  },
  {
    "id": "F002",
    "category": "functionality",
    "priority": 2,
    "description": "Implement add todo functionality",
    "steps": [
      "Create JavaScript file",
      "Add event listener for form submission",
      "Create function to add todo item to list",
      "Update DOM with new todo",
      "Clear input field after adding"
    ],
    "passes": false,
    "notes": ""
  }
]
```

### 步骤 3：配置初始化脚本

编辑 `init.sh`：

```bash
#!/bin/bash

# Install dependencies (if any)
# npm install

# Start development server
echo "Starting development server..."
python -m http.server 8000
```

### 步骤 4：开始第一个编码会话

```bash
cd ../claude_long/core
python session_manager.py start
```

你会看到：
```
🔄 Starting new coding session...
📁 Working directory: /path/to/todo-app

📖 Reading progress file...
=== Session 1: 2026-03-30 ===
- Initialized project structure
...

📋 Loading feature list...
Total features: 5
Completed: 0
Pending: 5
Progress: 0.0%

📚 Recent Git commits:
abcd123 Initial commit: Project setup

🎯 Next feature to work on:
ID: F001
Priority: 1
Description: Create basic HTML structure with todo list container

Implementation steps:
  1. Create index.html
  2. Add input field for new todos
  3. Add list container for todos
  4. Add basic form elements
```

### 步骤 5：实现第一个功能

现在你（作为 AI 代理）开始工作：

1. **创建 HTML 文件**
```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Todo App</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <h1>My Todo List</h1>
        <form id="todo-form">
            <input type="text" id="todo-input" placeholder="Add a new task..." required>
            <button type="submit">Add</button>
        </form>
        <ul id="todo-list"></ul>
    </div>
    <script src="app.js"></script>
</body>
</html>
```

2. **测试功能**
```bash
# 启动服务器
bash init.sh

# 在浏览器中测试：http://localhost:8000
# 确认 HTML 结构正确显示
```

3. **提交到 Git**
```bash
git add index.html
git commit -m "feat: add basic HTML structure for todo app

- Created index.html with form and list container
- Added input field for new todos
- Added submit button
- Prepared structure for JavaScript integration

Closes: F001"
```

4. **标记功能完成**
```bash
cd ../claude_long/core
python feature_manager.py complete F001 "HTML structure created and tested"
```

### 步骤 6：结束会话

```bash
python session_manager.py end "Completed basic HTML structure (F001)"
```

输出：
```
🏁 Ending session...

📊 Session Summary:
Completed: Completed basic HTML structure (F001)
Features completed: F001

✅ Session ended successfully!
```

### 步骤 7：开始第二个会话

模拟关闭电脑，第二天继续工作：

```bash
python session_manager.py start
```

系统会自动：
- 读取上次的进度
- 显示 Git 历史
- 告诉你下一个要做的功能（F002）
- 恢复工作上下文

## 完整工作流程示例

### 会话 2：添加 CSS 样式

```bash
# 1. 开始会话
python session_manager.py start

# 2. 查看下一个功能
python feature_manager.py next
# 输出：F002 - Add CSS styling

# 3. 实现功能
# 创建 style.css...

# 4. 测试
bash init.sh
# 在浏览器中验证样式

# 5. 提交
git add style.css
git commit -m "feat: add CSS styling for todo app"

# 6. 标记完成
python feature_manager.py complete F002 "CSS styling applied and tested"

# 7. 结束会话
python session_manager.py end "Added CSS styling (F002)"
```

### 会话 3：实现添加功能

```bash
# 1. 开始会话
python session_manager.py start

# 2. 实现 JavaScript 功能
# 创建 app.js
# - 添加事件监听
# - 实现添加 todo 逻辑

# 3. 端到端测试
# - 启动服务器
# - 在浏览器中测试添加功能
# - 确认 todo 被正确添加到列表

# 4. 提交
git add app.js
git commit -m "feat: implement add todo functionality

- Added event listener for form submission
- Created addTodo function
- DOM manipulation to display todos
- Input field clearing after submission

Tested end-to-end in browser.
Closes: F003"

# 5. 标记完成
python feature_manager.py complete F003 "Add functionality working correctly"

# 6. 结束会话
python session_manager.py end "Implemented add todo feature (F003)"
```

## 关键提示

### 给 AI 代理的提示词

**会话开始时：**
```
你是一个编码代理，继续 todo-app 项目的开发。

请执行标准启动流程：
1. 运行 pwd 确认目录
2. 读取 claude-progress.txt
3. 读取 feature_list.json
4. 查看 git log --oneline -20
5. 选择下一个 passes=false 的功能开始工作

核心规则：
- 一次只做一个功能
- 在浏览器中端到端测试
- 测试通过后提交到 git
- 更新 claude-progress.txt
- 只有彻底测试后才标记 passes=true

开始工作。
```

**会话结束时：**
```
会话即将结束。请：
1. 确保当前功能已完成或回滚到干净状态
2. 提交所有更改到 git
3. 更新 claude-progress.txt
4. 标记已完成的功能为 passes=true
5. 确认代码处于干净状态（无错误、测试通过）
```

## 常见问题

### Q: 功能太大，一个会话完不成怎么办？

**A:** 把功能拆分成更小的子功能：

```json
{
  "id": "F003",
  "description": "Implement add todo functionality",
  "steps": [
    "Step 1: Create event listener",
    "Step 2: Create addTodo function",
    "Step 3: Update DOM",
    "Step 4: Clear input"
  ]
}
```

在进度文件中记录：
```
=== Session 3 ===
Completed:
- F003 Step 1: Added event listener
- F003 Step 2: Created addTodo function

Status: F003 partially complete, Steps 1-2 done
Next: Complete Steps 3-4 for F003
```

### Q: 发现之前的代码有 bug 怎么办？

**A:** 创建新的 bugfix 功能：

```bash
python feature_manager.py add F006 bugfix 1 "Fix: todos not persisting on page reload"
```

然后按正常流程修复并测试。

### Q: 需要重构代码怎么办？

**A:** 把重构当作一个功能：

```json
{
  "id": "F007",
  "category": "refactor",
  "priority": 3,
  "description": "Refactor todo management into separate module",
  "steps": [
    "Extract todo logic into todoManager.js",
    "Update app.js to use new module",
    "Ensure all tests still pass"
  ],
  "passes": false
}
```

## 检查清单

每次会话开始：
- [ ] 读取 claude-progress.txt
- [ ] 查看 feature_list.json
- [ ] 检查 git log
- [ ] 运行 init.sh
- [ ] 基本测试确认应用未损坏

每次会话结束：
- [ ] 所有更改已提交到 git
- [ ] 进度文件已更新
- [ ] 完成的功能已标记
- [ ] 代码处于干净状态
- [ ] 下一个会话可以立即开始工作

## 下一步

- 阅读 `docs/best_practices.md` 了解详细最佳实践
- 查看 `examples/` 目录获取更多示例
- 阅读主 `README.md` 了解完整 API

**记住：让 AI 代理像优秀的人类工程师一样工作！**
