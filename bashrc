#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='\n\[\033[01;32m\]board\[\033[01;00m\](\[\033[35m\]"\u"\[\033[00m\], \[\033[35m\]"\W"\[\033[01;00m\]);\n\[\033[00m\]your turn > '
alias apk='pacman '
alias clear="printf '\033[2J\033[3J\033[H'"
alias cls="clear && fastfetch"
alias res="source ~/.bashrc"
alias dinitctl='systemctl '
alias dinit-list="systemctl list-units --type=service"
alias doas='doas '
sudo() {
  echo 'error: "sudo" is blocked on this operating system. please use "doas" instead.'
  return 1
}
