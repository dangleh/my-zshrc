# ===== Powerlevel10k instant prompt =====
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ===== Oh My Zsh =====
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

# Plugins for Dev
plugins=(
  git
  docker
  node
  python
  pip
  zsh-autosuggestions
  zsh-syntax-highlighting
  fzf
)

source $ZSH/oh-my-zsh.sh

# ===== PATH =====
export PATH="$HOME/.local/bin:$PATH"          # Python user bin
export PATH="$HOME/.npm-global/bin:$PATH"     # Node global packages
export PATH="$HOME/go/bin:$PATH"              # Go bin

# ===== Git Aliases =====
alias gs="git status"
alias ga="git add"
alias gc="git commit -m"
alias gp="git push"
alias gl="git log --oneline --graph --decorate"

# ===== Docker Aliases =====
alias dps="docker ps"
alias dcu="docker compose up"
alias dcd="docker compose down"

# ===== Python Aliases =====
alias py="python3"
alias pipi="pip install"
alias pipu="pip install --upgrade"
alias pipr="pip install -r requirements.txt"

# ===== AI/ML Shortcuts =====
alias mkvenv="python3 -m venv .venv && source .venv/bin/activate"
alias actvenv="source .venv/bin/activate"
alias deactvenv="deactivate"

alias nb="jupyter notebook"
alias nblab="jupyter lab"
alias ipy="ipython"

alias test="pytest -v"
alias cov="pytest --cov=."

alias install-torch="pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu"
alias install-transformers="pip install transformers datasets accelerate"
alias install-ml="pip install numpy pandas matplotlib seaborn scikit-learn"

# ===== Conda Aliases (if installed) =====
if command -v conda >/dev/null; then
  alias condaenv="conda create --name"
  alias condact="conda activate"
  alias conddel="conda remove --name"
fi

# ===== Utils =====
alias ll="ls -lah --color=auto"
alias grep="grep --color=auto"
alias cat="bat --style=plain --paging=never"  # nếu cài bat
alias gpu="nvidia-smi"

# ===== FZF Config =====
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# ===== Language settings =====
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# Preferred editor
export EDITOR="nano"  # hoặc vim/code

# ===== Node.js nvm =====
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# ===== pyenv =====
if command -v pyenv >/dev/null; then
  export PATH="$HOME/.pyenv/bin:$PATH"
  eval "$(pyenv init -)"
  eval "$(pyenv virtualenv-init -)"
fi

# ===== Auto activate Python venv =====
function auto_activate_venv() {
  if [[ -n "$VIRTUAL_ENV" && ! -d "$PWD" ]]; then
    deactivate
  fi
  if [[ -d ".venv" ]]; then
    source .venv/bin/activate
  elif [[ -d "venv" ]]; then
    source venv/bin/activate
  fi
}

autoload -U add-zsh-hook
add-zsh-hook chpwd auto_activate_venv
auto_activate_venv

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
