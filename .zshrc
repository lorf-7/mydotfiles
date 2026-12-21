
### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit
### End of Zinit's installer chunk

# load hook
autoload -Uz add-zsh-hook

source ~/.zsh/.zinitrc
source ~/.zsh/.zshfn

# nvm_init
source /usr/share/nvm/init-nvm.sh

# zoxide
eval "$(zoxide init zsh)"

# 硬件加速渲染
export GALLIUM_DRIVER=d3d12
export LIBVA_DRIVER_NAME=d3d12

# 使用方向键控制的自动补全
zstyle ':completion:*' menu select

# 特权命令补全
zstyle ':completion::complete:*' gain-privileges 1

# 历史记录保存
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

# 历史记录选项
setopt EXTENDED_HISTORY      # 记录每条命令的执行时间
setopt SHARE_HISTORY         # 多个终端会话共享历史（隐含 INC_APPEND_HISTORY）
setopt HIST_IGNORE_DUPS      # 跳过连续重复条目
setopt HIST_IGNORE_ALL_DUPS  # 删除历史中的重复条目，只保留最近一次
setopt HIST_REDUCE_BLANKS    # 去除命令首尾多余空白
setopt HIST_VERIFY           # 历史展开时先显示再确认执行

# the area for alias


figlet Welcom Home ! | lolcat
fortune | cowsay -f "$(cowsay -l | tail -n+2 | tr ' ' '\n' | shuf -n 1)" | lolcat
