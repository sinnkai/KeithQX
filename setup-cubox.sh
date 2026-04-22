#!/bin/bash
# Cubox CLI 安装与配置脚本
# https://github.com/OLCUBO/cubox-cli

set -e

# 安装 cubox-cli
npm install -g cubox-cli

# 安装 Claude Code Skill
npx skills add OLCUBO/cubox-cli -g -y

# 配置认证（cubox.cc 国内服务器）
mkdir -p ~/.config/cubox-cli
cat > ~/.config/cubox-cli/config.json << 'EOF'
{
  "server": "cubox.cc",
  "token": "aqKYBTC5czh"
}
EOF

echo "安装完成，验证连接..."
cubox-cli auth status
