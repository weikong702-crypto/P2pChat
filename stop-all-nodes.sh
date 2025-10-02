#!/bin/bash
# =========================================
# P2P Chat 关闭所有节点脚本 (Linux/Mac版)
# 该脚本用于停止所有正在运行的P2P聊天节点
# =========================================

# 设置控制台编码以确保正确处理中文字符
export LC_ALL=C.UTF-8

function show_menu() {
    clear
    echo "========================================="
    echo "P2P Chat 关闭工具"
    echo "========================================="
    echo "1. 停止所有P2P聊天节点（安全模式）"
    echo "2. 强制停止所有Java进程（强制模式）"
    echo "3. 退出"
    echo "========================================="
}

function safe_stop() {
    clear
    echo "========================================="
    echo "正在安全停止所有P2P聊天节点..."
    echo "========================================="

    # 查找并终止所有包含"P2P Chat"标题的Java进程
    # 在Linux/Mac上，我们通过进程命令行参数来识别
    pids=$(pgrep -f "P2P Chat" | grep -v $$)
    
    if [ -n "$pids" ]; then
        echo "找到以下P2P聊天进程ID：$pids"
        echo "正在终止这些进程..."
        kill $pids
        
        # 等待进程终止
        sleep 2
        
        # 检查是否还有进程在运行
        remaining_pids=$(pgrep -f "P2P Chat" | grep -v $$)
        if [ -n "$remaining_pids" ]; then
            echo "警告：部分进程未能正常终止，尝试强制终止..."
            kill -9 $remaining_pids
        fi
        
        echo "已成功关闭所有P2P聊天进程。"
    else
        echo "未找到P2P聊天进程，可能已经关闭。"
    fi
    
    echo
    echo "========================================="
    echo "操作完成！"
    echo "========================================="
    read -p "按Enter键返回菜单..."
}

function force_stop() {
    clear
    echo "========================================="
    echo "正在强制停止所有Java进程..."
    echo "警告：这将关闭所有正在运行的Java应用程序！"
    echo "========================================="
    
    read -p "确定要继续吗？(y/n): " confirm
    if [[ $confirm != [Yy]* ]]; then
        return
    fi
    
    # 强制终止所有Java进程
    echo "正在终止所有Java进程..."
    pkill -f java
    
    # 等待进程终止
    sleep 2
    
    # 检查是否还有进程在运行，并尝试强制终止
    remaining_pids=$(pgrep -f java)
    if [ -n "$remaining_pids" ]; then
        echo "警告：部分Java进程未能正常终止，尝试强制终止..."
        pkill -9 -f java
    fi
    
    echo "已尝试终止所有Java进程。"
    echo
    echo "========================================="
    echo "操作完成！"
    echo "注意：所有Java应用程序都已被关闭。"
    echo "========================================="
    read -p "按Enter键返回菜单..."
}

while true
do
    show_menu
    read -p "请输入选择 [1-3]: " choice
    
    case $choice in
        1)
            safe_stop
            ;;
        2)
            force_stop
            ;;
        3)
            echo "感谢使用P2P聊天关闭工具！"
            exit 0
            ;;
        *)
            echo "无效的选择，请重试。"
            read -p "按Enter键继续..."
            ;;
    esac
done