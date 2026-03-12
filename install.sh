#!/bin/bash
# Oh My Zsh 个人偏好一键安装脚本
# Usage: git clone <repo> && cd <repo> && bash install.sh

set -e

echo "=== Oh My Zsh 个人偏好配置安装 ==="

# 1. 安装 Oh My Zsh（如果未安装）
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "[1/3] 安装 Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
    echo "[1/3] Oh My Zsh 已安装，跳过"
fi

# 2. 安装 Powerlevel10k 主题
P10K_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
if [ ! -d "$P10K_DIR" ]; then
    echo "[2/3] 安装 Powerlevel10k 主题..."
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$P10K_DIR"
else
    echo "[2/3] Powerlevel10k 已安装，跳过"
fi

# 3. 部署配置文件
echo "[3/3] 部署配置文件..."

# 备份已有配置
if [ -f "$HOME/.zshrc" ]; then
    cp "$HOME/.zshrc" "$HOME/.zshrc.backup.$(date +%Y%m%d%H%M%S)"
    echo "  已备份原 .zshrc"
fi
if [ -f "$HOME/.p10k.zsh" ]; then
    cp "$HOME/.p10k.zsh" "$HOME/.p10k.zsh.backup.$(date +%Y%m%d%H%M%S)"
    echo "  已备份原 .p10k.zsh"
fi

cp .zshrc "$HOME/.zshrc"
cp .p10k.zsh "$HOME/.p10k.zsh"

echo ""
echo "=== 安装完成！==="
echo "请运行 'source ~/.zshrc' 或重新打开终端以生效。"
echo "注意：.zshrc 中的 conda 和 PATH 配置可能需要根据新机器的环境手动调整。"
