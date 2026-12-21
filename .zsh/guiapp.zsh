# ~/.zsh/guiapp.zsh
guiapp() {
  emulate -L zsh
  setopt local_options extended_glob

  local -a dirs xdg entries
  local -A seen
  local d f id rec typ name exec_line tryexec tty nodisp hid bin pick
  local US=$'\x1f'          # 单元分隔符：非空白，read 不会折叠空字段

  (( $+commands[fzf] )) && (( $+commands[gio] )) ||
    { print -u2 'guiapp: need fzf and gio in PATH'; return 127 }

  xdg=( ${(s.:.)${XDG_DATA_DIRS:-/usr/local/share:/usr/share}} )
  dirs=( ${XDG_DATA_HOME:-$HOME/.local/share}/applications )
  for d in $xdg; do dirs+=( ${d%%/}/applications ); done

  for d in $dirs; do
    for f in "$d"/**/*.desktop(N-.); do       # 递归；- 表示限定符作用于符号链接目标
      id=${f#$d/}; id=${id//\//-}             # 子目录按规范折成 "-"
      (( ${+seen[$id]} )) && continue         # 同 id 只留优先级高的（Hidden 也会遮蔽低优先级项）
      seen[$id]=1

      # 只解析 [Desktop Entry] 组，忽略 [Desktop Action ...] 里的 Name/Exec
      rec=$(awk -v US="$US" '
        { sub(/\r$/, "") }
        /^\[/ { in_entry = (tolower($0) == "[desktop entry]"); next }
        !in_entry { next }
        /^Type=/          { t  = $0; sub(/^[^=]*=/, "", t) }
        /^Name\[zh_CN\]=/ { zh = $0; sub(/^[^=]*=/, "", zh) }
        /^Name=/          { en = $0; sub(/^[^=]*=/, "", en) }
        /^Exec=/          { ex = $0; sub(/^[^=]*=/, "", ex) }
        /^TryExec=/       { te = $0; sub(/^[^=]*=/, "", te) }
        /^Terminal=/      { tr = $0; sub(/^[^=]*=/, "", tr) }
        /^NoDisplay=/     { nd = $0; sub(/^[^=]*=/, "", nd) }
        /^Hidden=/        { hd = $0; sub(/^[^=]*=/, "", hd) }
        END { printf "%s%s%s%s%s%s%s%s%s%s%s%s%s\n",
              (t==""?"Application":t), US,
              (zh!=""?zh:en), US,
              ex, US, te, US, tr, US, nd, US, hd }
      ' "$f")

      IFS=$US read -r typ name exec_line tryexec tty nodisp hid <<< "$rec"

      [[ $typ == Application ]] || continue
      [[ ${(L)tty} == true || ${(L)nodisp} == true || ${(L)hid} == true ]] && continue
      [[ -z $exec_line ]] && continue

      # TryExec 可以是 PATH 里的名字，也可以是绝对路径
      if [[ -n $tryexec ]]; then
        if [[ $tryexec == */* ]]; then
          [[ -f $tryexec && -x $tryexec ]] || continue
        else
          (( $+commands[$tryexec] )) || continue
        fi
      fi

      bin=${${(z)exec_line}[1]:t}
      [[ $bin =~ '^(vim|nvim|vi|nano|yazi|ranger|nnn|mc|htop|btop|ncdu|tig|lazygit|k9s)$' ]] && continue

      [[ -n $name ]] || name=${${id%.desktop}//-/ }
      entries+=( "$name"$'\t'"$f" )
    done
  done

  [[ ${#entries} -eq 0 ]] && { print -u2 'guiapp: no gui apps found'; return 1 }

  pick=$(print -rl -- ${(oi)entries} |
         fzf --with-nth=1 -d '\t' --reverse --height=60% \
             --preview 'grep -m5 -E "^(Name(\[[^]]*\])?|Comment(\[[^]]*\])?|Exec|Categories)=" {2}') || return
  [[ -n $pick ]] || return

  setsid gio launch "${pick#*$'\t'}" >/dev/null 2>&1 &!
}
