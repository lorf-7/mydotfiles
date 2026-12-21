# Arch Linux 重装包清单（通用，不含本机绑定包）

> 来源：本机 `pacman -Qe` 显式安装包（55 个）。重装时只需显式安装这些包，依赖会自动拉取。
> 已排除与当前笔记本硬件绑定的包（Intel CPU 微码、GeForce 930MX 专用旧版 NVIDIA 驱动等）。

## 1. Arch 系统与常用工具（官方仓库）

```bash
sudo pacman -S --needed \
  base base-devel linux linux-firmware \
  grub efibootmgr \
  btrfs-progs \
  networkmanager openssh \
  sudo man-db man-pages \
  vim git zsh \
  kitty tmux \
  bat eza fzf yazi zoxide htop fastfetch lazygit ex-vi-compat \
  usbmuxd
```

说明：

- `grub` + `efibootmgr`：UEFI + GRUB 启动组合；若新系统改用 systemd-boot 则不需要。
- `btrfs-progs`：当前根分区为 btrfs；新系统不用 btrfs 可去掉。
- `usbmuxd`：iPhone/iPad USB 连接服务，不属于笔记本绑定包。
- `linux-firmware` 为通用固件包，内含各厂商固件子包，无需手动挑选。

## 2. KDE Plasma 桌面

```bash
sudo pacman -S --needed \
  plasma-meta \
  dolphin \
  fcitx5 fcitx5-chinese-addons fcitx5-configtool fcitx5-gtk fcitx5-qt \
  noto-fonts-cjk
```

说明：

- `plasma-meta` 为 KDE 桌面元包，会带入 `plasma-desktop`、`plasma-workspace`、`kwin`、`breeze`、`discover`、`plasma-nm`、`plasma-pa`、`plasma-login-manager`、`powerdevil`、`xdg-desktop-portal-kde`、`spectacle`、`systemsettings`、`print-manager` 等。
- `dolphin`：文件管理器（显式安装）。
- 中文输入法 + 中文字体为当前使用配置。
- 安装后启用登录管理器：

```bash
sudo systemctl enable plasmalogin.service
```

## 3. 其他应用（可选，按需安装）

### 官方仓库 / archlinuxcn

```bash
sudo pacman -S --needed \
  archlinuxcn-keyring archlinuxcn-mirrorlist-git \
  firefox docker docker-compose clash-verge-rev \
  openai-codex opencode
```

### AUR / 第三方（使用 yay 安装）

```bash
yay -S --needed \
  yay-bin magpie-cli-bin vacuumtube \
  wechat wemeet-bin \
  wps-office-cn wps-office-mui-zh-cn
```

说明：

- `yay-bin` 属于 AUR，首次需通过 `git clone` + `makepkg` 或 archlinuxcn 源引导安装。
- `yay-bin-debug` 为调试包，重装时可省略。

## 4. 明确排除的笔记本绑定包

| 包 | 原因 |
|---|---|
| `intel-ucode` | 仅适用于本机 Intel CPU；新机器为 Intel 再装，AMD 改用 `amd-ucode` |
| `nvidia-580xx-dkms`、`nvidia-580xx-utils` | 针对本机 GeForce 930MX 的 NVIDIA 580 旧驱动；按新机器实际 GPU 选 `nvidia-open` / `nvidia` / 仅 `mesa` |
| `dkms`、`linux-headers` | 原本仅为 NVIDIA DKMS 服务；不用 DKMS 驱动时可省掉 |

## 5. 配置层面的本机绑定项（重装时勿照搬）

- `/etc/default/grub` 中的 `i915.enable_psr=0` 针对本机 Intel 核显。
- 当前 GRUB 配置使用 `intel-ucode.img`，换平台需相应调整。

## 6. 重装后的启动相关命令参考

```bash
# 安装 GRUB 到 UEFI（/boot 为 EFI 分区）
grub-install --target=x86_64-efi --efi-directory=/boot --bootloader-id=GRUB

# 生成 GRUB 配置
grub-mkconfig -o /boot/grub/grub.cfg

# 重新生成 initramfs
mkinitcpio -P
```
