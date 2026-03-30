#!/bin/bash
# Claude Long-Running Agent - 统一入口脚本
# 根据配置文件选择使用 Go 或 Python 实现

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_FILE="$SCRIPT_DIR/config.yaml"

# 读取配置
if [ -f "$CONFIG_FILE" ]; then
    LANGUAGE=$(grep "^language:" "$CONFIG_FILE" | awk '{print $2}')
else
    LANGUAGE="go"  # 默认使用 Go
fi

# 根据语言选择执行
if [ "$LANGUAGE" = "go" ]; then
    # 使用 Go 实现
    GO_BINARY="$SCRIPT_DIR/claude-long"

    # 如果二进制不存在，先编译
    if [ ! -f "$GO_BINARY" ]; then
        echo "Compiling Go binary..."
        cd "$SCRIPT_DIR/core/go"
        go build -o "$GO_BINARY" .
        cd "$SCRIPT_DIR"
    fi

    # 执行 Go 程序
    "$GO_BINARY" "$@"

elif [ "$LANGUAGE" = "python" ]; then
    # 使用 Python 实现
    PYTHON_BIN=$(which python3 2>/dev/null || which python 2>/dev/null)

    if [ -z "$PYTHON_BIN" ]; then
        echo "Error: Python not found"
        exit 1
    fi

    # 解析命令
    if [ $# -lt 2 ]; then
        echo "Usage: claude-long <command> <subcommand> [args]"
        exit 1
    fi

    COMMAND=$1
    SUBCOMMAND=$2
    shift 2

    # 路由到对应的 Python 模块
    case "$COMMAND" in
        progress)
            "$PYTHON_BIN" "$SCRIPT_DIR/core/python/progress_manager.py" "$SUBCOMMAND" "$@"
            ;;
        feature)
            "$PYTHON_BIN" "$SCRIPT_DIR/core/python/feature_manager.py" "$SUBCOMMAND" "$@"
            ;;
        session)
            "$PYTHON_BIN" "$SCRIPT_DIR/core/python/session_manager.py" "$SUBCOMMAND" "$@"
            ;;
        *)
            echo "Unknown command: $COMMAND"
            exit 1
            ;;
    esac
else
    echo "Error: Unknown language '$LANGUAGE' in config.yaml"
    echo "Please set language to 'go' or 'python'"
    exit 1
fi
