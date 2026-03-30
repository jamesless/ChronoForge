# Claude Long 双实现使用指南

## 🎯 概述

这个系统同时提供了 **Go** 和 **Python** 两种完整实现，功能完全一致，通过配置文件灵活切换。

## 📂 目录结构

```
claude_long/
├── config.yaml                # 配置文件（选择语言）
├── claude-long.bat           # Windows 统一入口
├── claude-long.sh            # Linux/Mac 统一入口
│
├── core/
│   ├── go/                   # Go 实现
│   │   ├── main.go           # 主程序
│   │   ├── progress_manager.go
│   │   ├── feature_manager.go
│   │   └── session_manager.go
│   │
│   └── python/               # Python 实现
│       ├── progress_manager.py
│       ├── feature_manager.py
│       └── session_manager.py
```

## ⚙️ 配置切换

编辑 `config.yaml` 文件：

```yaml
# 使用 Go 实现（默认）
language: go

# 或使用 Python 实现
# language: python
```

## 🔄 切换步骤

### 切换到 Go

1. 编辑 `config.yaml`：
   ```yaml
   language: go
   ```

2. 首次使用会自动编译（或手动编译）：
   ```bash
   cd core/go
   go build -o ../../claude-long.exe .  # Windows
   go build -o ../../claude-long .      # Linux/Mac
   ```

3. 使用（命令不变）：
   ```bash
   claude-long.bat session init    # Windows
   ./claude-long.sh session init   # Linux/Mac
   ```

### 切换到 Python

1. 编辑 `config.yaml`：
   ```yaml
   language: python
   ```

2. 确保 Python 已安装：
   ```bash
   python3 --version
   ```

3. 直接使用（无需编译）：
   ```bash
   claude-long.bat session init    # Windows
   ./claude-long.sh session init   # Linux/Mac
   ```

## 💻 命令使用

### 完全相同的命令

无论选择 Go 还是 Python，命令完全一致：

#### Windows
```cmd
REM 会话管理
claude-long.bat session init
claude-long.bat session start
claude-long.bat session end "完成了某功能"

REM 功能管理
claude-long.bat feature list
claude-long.bat feature next
claude-long.bat feature complete F001
claude-long.bat feature summary

REM 进度管理
claude-long.bat progress read
claude-long.bat progress recent 5
claude-long.bat progress add "完成了某事"
```

#### Linux/Mac
```bash
# 会话管理
./claude-long.sh session init
./claude-long.sh session start
./claude-long.sh session end "完成了某功能"

# 功能管理
./claude-long.sh feature list
./claude-long.sh feature next
./claude-long.sh feature complete F001
./claude-long.sh feature summary

# 进度管理
./claude-long.sh progress read
./claude-long.sh progress recent 5
./claude-long.sh progress add "完成了某事"
```

## 📊 性能对比

| 指标 | Go 实现 | Python 实现 |
|------|---------|-------------|
| 启动时间 | <10ms | ~100ms |
| 内存占用 | ~5MB | ~30MB |
| 文件大小 | 单文件 2MB | 多文件 50KB |
| 编译需求 | 是 | 否 |
| 运行时依赖 | 无 | Python 3.6+ |
| 跨平台 | 需重编译 | 直接运行 |
| 代码可读性 | 中等 | 较高 |
| 修改难度 | 需重编译 | 即改即用 |

## 🎨 使用场景建议

### Go 实现适合

- ✅ **生产环境部署**
  - 性能要求高
  - 需要快速响应
  - 服务器资源有限

- ✅ **单文件分发**
  - 分发给其他人使用
  - CI/CD 集成
  - Docker 容器化

- ✅ **无 Python 环境**
  - Windows 服务器
  - 嵌入式系统
  - 受限环境

### Python 实现适合

- ✅ **开发和学习**
  - 理解系统设计
  - 学习代码逻辑
  - 快速原型

- ✅ **定制和扩展**
  - 修改功能逻辑
  - 添加新特性
  - 集成其他工具

- ✅ **已有 Python 环境**
  - Python 开发者
  - 数据科学项目
  - Web 应用集成

## 🔧 编译 Go 版本

### Windows

```cmd
cd core\go
go build -o ..\..\claude-long.exe .
cd ..\..
```

### Linux/Mac

```bash
cd core/go
go build -o ../../claude-long .
cd ../..
```

### 交叉编译

```bash
# Linux 编译 Windows 版本
GOOS=windows GOARCH=amd64 go build -o ../../claude-long.exe .

# Windows 编译 Linux 版本
set GOOS=linux
set GOARCH=amd64
go build -o ../../claude-long .

# 编译 Mac 版本
GOOS=darwin GOARCH=amd64 go build -o ../../claude-long .
```

## 🐛 故障排除

### Go 编译错误

**问题：** `go: command not found`

**解决：**
```bash
# 安装 Go 1.21+
# Windows: 从 https://golang.org/dl/ 下载
# Linux: sudo apt install golang-go
# Mac: brew install go
```

**问题：** 编译失败

**解决：**
```bash
# 清理并重新编译
cd core/go
go clean
go mod tidy
go build -o ../../claude-long .
```

### Python 找不到

**问题：** `python: command not found`

**解决：**
```bash
# 确保安装 Python 3
python3 --version

# 或在 config.yaml 指定路径
python_binary: "/usr/bin/python3"
```

### 脚本权限错误

**问题：** `Permission denied` (Linux/Mac)

**解决：**
```bash
chmod +x claude-long.sh
```

### 配置不生效

**问题：** 修改 config.yaml 但仍使用旧实现

**解决：**
```yaml
# 检查格式，确保没有缩进错误
language: go  # 正确
  language: go  # 错误（有缩进）
```

## 🎯 推荐工作流程

### 日常开发流程

1. **开发阶段**：使用 Python
   ```yaml
   language: python
   ```
   - 快速修改测试
   - 理解代码逻辑
   - 添加新功能

2. **测试阶段**：切换到 Go
   ```yaml
   language: go
   ```
   - 验证性能
   - 测试编译
   - 确保兼容

3. **部署阶段**：使用 Go
   ```yaml
   language: go
   ```
   - 编译二进制
   - 部署到服务器
   - 生产运行

### 团队协作流程

- **后端开发**：Go 实现
- **前端开发**：Python 实现（易理解）
- **DevOps**：Go 实现（CI/CD）
- **数据分析**：Python 实现（集成工具）

## 📦 分发建议

### 分发 Go 版本

```bash
# 编译所有平台
./build-all.sh  # 如果有构建脚本

# 或手动编译
GOOS=windows GOARCH=amd64 go build -o claude-long-windows.exe .
GOOS=linux GOARCH=amd64 go build -o claude-long-linux .
GOOS=darwin GOARCH=amd64 go build -o claude-long-mac .

# 打包
tar -czf claude-long-release.tar.gz claude-long-* config.yaml docs/
```

### 分发 Python 版本

```bash
# 打包源代码
tar -czf claude-long-python.tar.gz \
    core/python/ \
    config.yaml \
    claude-long.sh \
    claude-long.bat \
    docs/

# 或创建 Python 包
cd core/python
python3 setup.py sdist
```

## 🔄 迁移数据

**好消息：** Go 和 Python 实现完全兼容！

- `claude-progress.txt` - 纯文本，完全兼容
- `feature_list.json` - 标准 JSON，完全兼容
- `.git/` - Git 仓库，完全兼容

切换语言时无需迁移数据，直接切换即可！

## 📝 配置文件完整说明

```yaml
# 语言选择
language: go  # go 或 python

# Go 二进制路径（可选，留空使用默认）
go_binary: ""

# Python 解释器路径（可选，留空使用系统默认）
python_binary: ""

# 项目设置
project:
  default_directory: "."
  progress_file: "claude-progress.txt"
  feature_file: "feature_list.json"
  auto_git_commit: false

# 显示设置
display:
  use_colors: true
  use_emoji: true
  recent_sessions_count: 3

# 调试设置
debug:
  enabled: false
  verbose: false
```

## 🎓 学习路径

1. **理解概念** - 阅读 `SUMMARY.md`
2. **查看 Python** - 代码更易读
3. **对比 Go** - 理解性能优化
4. **选择合适的** - 根据场景使用

## 💡 高级用法

### 混合使用

开发时用 Python，部署时用 Go：

```bash
# 开发
echo "language: python" > config.yaml
./claude-long.sh session start

# 部署前切换
echo "language: go" > config.yaml
./claude-long.sh session start
```

### 性能测试

```bash
# 测试 Go 性能
time ./claude-long session start

# 测试 Python 性能
# 修改 config.yaml language: python
time ./claude-long session start
```

## 🎉 总结

- ✅ 双实现，功能完全一致
- ✅ 配置文件一键切换
- ✅ 数据格式完全兼容
- ✅ 根据需求灵活选择
- ✅ Go 性能，Python 易用

**选择最适合你的实现，开始使用吧！** 🚀
