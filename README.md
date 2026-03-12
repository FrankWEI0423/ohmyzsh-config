# Oh My Zsh 个人偏好配置

我的 Oh My Zsh 终端个人偏好配置，方便在新机器上快速部署。

## 配置概览

| 项目 | 配置 |
|------|------|
| 主题 | [Powerlevel10k](https://github.com/romkatv/powerlevel10k) |
| 插件 | git |
| 别名 | `cl` → `clear`, `rm` → `rm -i` |

## 包含文件

- `.zshrc` — Zsh 主配置文件
- `.p10k.zsh` — Powerlevel10k 主题配置
- `install.sh` — 一键安装脚本

## 快速安装

```bash
git clone https://github.com/FrankWEI0423/ohmyzsh-config.git
cd ohmyzsh-config
bash install.sh
```

## 注意事项

- 安装脚本会自动备份已有的 `.zshrc` 和 `.p10k.zsh`
- `.zshrc` 中的 conda 路径、cmake 路径等需要根据新机器环境手动调整
- 建议安装 [Nerd Font](https://www.nerdfonts.com/) 以正确显示 Powerlevel10k 图标
