#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Clear any inherited prompt hooks
PROMPT_COMMAND=()

# Colorize ls output
ls() { command ls --color=auto "$@"; }

# Colorize grep and diff output
grep() { command grep --color=auto "$@"; }
diff() { command diff --color=auto "$@"; }

# Prompt:
# - \033]0;...\007 sets the terminal title to "host:directory"
# - \033[0;1;36m is bold cyan for the "host:directory" text
# - $(($??31:32)) picks red (31) on non-zero exit status, green (32) otherwise
# - \$ shows "#" for root and "$" for regular users
PS1='\[\033]0;\h:$PWD\007\033[0;1;36m\]\h:$PWD \[\033[0;1;$(($??31:32))m\]\$ \[\033[0m\]'

# Source machine-local overrides if present
[ -f ~/.bashrc.local ] && . ~/.bashrc.local

# Drop any aliases inherited from the parent environment
unalias -a
