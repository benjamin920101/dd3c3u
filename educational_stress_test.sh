#!/bin/bash

# ============================================
# 网络压力测试工具 - 仅供教育和授权测试使用
# ============================================
# 
# 警告：未经授权对网站进行压力测试是违法的
# 本脚本仅用于：
# 1. 测试自己拥有的服务器
# 2. 获得明确授权的渗透测试
# 3. 教育和学习目的
#
# 使用本脚本进行未授权攻击可能导致：
# - 刑事责任
# - 民事诉讼
# - 巨额罚款
# ============================================

echo "============================================"
echo "网络压力测试工具"
echo "============================================"
echo ""
echo "⚠️  重要提示 ⚠️"
echo ""
echo "1. 本工具仅供教育目的和授权测试"
echo "2. 未经授权的 DDoS 攻击是严重的违法行为"
echo "3. 使用本工具需要目标服务器所有者的明确授权"
echo "4. 违法使用将承担法律责任"
echo ""
echo "============================================"
echo ""

# 用户确认
read -p "您是否已获得目标服务器所有者的书面授权？(yes/no): " CONFIRM

if [ "$CONFIRM" != "yes" ]; then
    echo ""
    echo "未获得授权确认，退出程序。"
    echo ""
    echo "请记住："
    echo "- DDoS 攻击在大多数国家/地区都是违法的"
    echo "- 即使是'正义黑客'行为也可能触犯法律"
    echo "- 请始终遵守法律和道德规范"
    echo ""
    exit 1
fi

echo ""
echo "============================================"
echo "教育信息：什么是 DDoS 攻击？"
echo "============================================"
echo ""
echo "DDoS (分布式拒绝服务) 攻击通过大量请求淹没目标服务器，"
echo "使其无法正常服务合法用户。"
echo ""
echo "常见的 DDoS 类型："
echo "1. SYN Flood - 利用 TCP 三次握手"
echo "2. HTTP Flood - 发送大量 HTTP 请求"
echo "3. UDP Flood - 发送大量 UDP 数据包"
echo "4. Slowloris - 保持连接但缓慢发送数据"
echo ""
echo "防御措施："
echo "- 使用 CDN 和 DDoS 防护服务"
echo "- 配置防火墙规则"
echo "- 限流和速率限制"
echo "- 负载均衡"
echo ""
echo "============================================"
echo ""

read -p "按 Enter 继续了解压力测试工具..."

echo ""
echo "常用的网络压力测试工具："
echo ""
echo "1. Apache Bench (ab)"
echo "   - HTTP 服务器基准测试工具"
echo "   - 用法: ab -n 1000 -c 100 http://target.com/"
echo ""
echo "2. hping3"
echo "   - 网络工具，可发送自定义 TCP/IP 数据包"
echo "   - 用法: hping3 -S -p 80 --flood target.com"
echo ""
echo "3. Slowhttptest"
echo "   - 模拟慢速 HTTP 攻击"
echo "   - 用法: slowhttptest -c 1000 -H -g -o output -i 10 -r 200 -t GET -u http://target.com"
echo ""
echo "4. LOIC (Low Orbit Ion Cannon)"
echo "   - Windows 图形界面 DDoS 工具"
echo ""
echo "5. Siege"
echo "   - HTTP 负载测试和基准测试工具"
echo "   - 用法: siege -c 100 -t 60s http://target.com"
echo ""
echo "============================================"
echo ""

read -p "是否要安装合法的压力测试工具？(yes/no): " INSTALL

if [ "$INSTALL" = "yes" ]; then
    echo ""
    echo "正在安装合法的压力测试工具..."
    
    # 检查是否为 root
    if [ "$EUID" -ne 0 ]; then
        SUDO="sudo"
    else
        SUDO=""
    fi
    
    # 安装工具
    echo "安装 Apache Bench..."
    $SUDO apt-get update -qq
    $SUDO apt-get install -y apache2-utils
    
    echo "安装 hping3..."
    $SUDO apt-get install -y hping3
    
    echo "安装 siege..."
    $SUDO apt-get install -y siege
    
    echo ""
    echo "✓ 工具安装完成"
    echo ""
    echo "使用示例："
    echo ""
    echo "1. Apache Bench 测试（合理并发）："
    echo "   ab -n 100 -c 10 http://your-authorized-server.com/"
    echo ""
    echo "2. Siege 压力测试："
    echo "   siege -c 20 -t 30s http://your-authorized-server.com/"
    echo ""
    echo "3. hping3 连接测试："
    echo "   sudo hping3 -S -p 80 -c 100 your-authorized-server.com"
    echo ""
fi

echo ""
echo "============================================"
echo "法律和道德提醒"
echo "============================================"
echo ""
echo "请记住："
echo ""
echo "✓ 只测试您拥有或已获得明确授权的系统"
echo "✓ 在非生产时间进行测试"
echo "✓ 提前通知相关人员"
echo "✓ 准备应急预案"
echo "✓ 记录所有测试活动"
echo ""
echo "✗ 不要攻击他人的服务器"
echo "✗ 不要参与 DDoS 攻击"
echo "✗ 不要使用僵尸网络"
echo "✗ 不要进行报复性攻击"
echo ""
echo "如果您想学习网络安全："
echo "- 参加合法的 CTF 竞赛"
echo "- 使用专门的练习平台（如 HackTheBox, TryHackMe）"
echo "- 获得安全认证（如 CEH, OSCP）"
echo "- 在虚拟环境中搭建测试环境"
echo ""
echo "============================================"
echo ""
echo "程序结束。请合法、道德地使用您的技能。"
echo ""
