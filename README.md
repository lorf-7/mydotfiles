# dotfiles

lorf 的个人 dotfiles，保留目前实际在用的配置：zsh、tmux、vim。

## 布局

```
dotfiles/
├── .zshrc              # zsh 主配置：zinit、nvm、zoxide、历史记录、补全等
├── .zsh/
│   └── .zinitrc        # zinit 插件与主题（pure、autosuggestions、syntax-highlighting 等）
├── tmux/
│   └── .tmux.conf      # 前缀键 C-a，鼠标、分屏、vim 风格按键，catppuccin 状态栏
└── vim/
    └── .vimrc          # 基础设置 + vim-plug（surround、commentary、rust.vim）
```

安装到 `$HOME` 后对应关系：

```
~/.zshrc      -> ~/dotfiles/.zshrc
~/.zsh/       -> ~/dotfiles/.zsh/
~/.tmux.conf  -> ~/dotfiles/tmux/.tmux.conf
~/.vimrc      -> ~/dotfiles/vim/.vimrc
```

## 安装

```bash
git clone <仓库地址> ~/dotfiles
//安装zsh插件管理器zinit 
bash -c "$(curl --fail --show-error --silent --location https://raw.githubusercontent.com/zdharma-continuum/zinit/HEAD/scripts/install.sh)"
//安装tmux插件管理器tpm 
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
//安装vim插件管理器
sh -c 'curl -fLo "${XDG_DATA_HOME:-$HOME/.local/share}"/nvim/site/autoload/plug.vim --create-dirs \
       https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'

ln -s ~/dotfiles/.zshrc ~/.zshrc
ln -s ~/dotfiles/.zsh ~/.zsh
ln -s ~/dotfiles/tmux/.tmux.conf ~/.tmux.conf
ln -s ~/dotfiles/vim/.vimrc ~/.vimrc
exec zsh
```

如果 `$HOME` 下已有同名文件，先备份或删除再建链接。

## 依赖

- zsh：zinit（首次启动自动安装）、`nvm`（`/usr/share/nvm/init-nvm.sh`）、`zoxide`
- 启动欢迎信息：`figlet`、`lolcat`、`fortune`、`cowsay`
- tmux：TPM（`~/.tmux/plugins/tpm`）、`catppuccin/tmux`、`tmux-plugins/tmux-cpu`
- vim：vim-plug（`~/.vim/plugged`）

缺少非核心组件时对应功能不生效，不影响基本使用。

## 日常用法

- 修改配置后提交：`cd ~/dotfiles && git add -A && git commit -m "..."`。
- 新增配置时把文件放进仓库对应位置，再在 `$HOME` 下建立符号链接。

## 没有纳入的东西

- `~/.config/nvim`：独立的 [nvimfiles](https://github.com/lorf-7/nvimfiles) 仓库（基于 LazyVim starter），单独管理，避免嵌套仓库。
- 隐私与机器相关文件：`.ssh/`、`.gnupg/`、`.zsh_history`、`.viminfo`、`.local/`、各类 token/device 文件、应用缓存。
- `~/.zsh/guiapp.zsh` 等本机私有脚本：不跟踪，避免把机器相关内容提交进仓库。
- 生成型配置与备份文件：暂不跟踪，避免噪声提交。
