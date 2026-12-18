# syntax=docker/dockerfile:1
# Entorno de practicas de Git y Bash - 1o DAW
FROM debian:stable-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends git nano less ca-certificates bash-completion bc \
 && rm -rf /var/lib/apt/lists/*

# Configuracion de Git a nivel de sistema (vale para cualquier HOME)
RUN git config --system init.defaultBranch main \
 && git config --system core.editor nano \
 && git config --system --add safe.directory '*' \
 && git config --system credential.helper 'store --file /tmp/.git-credentials'

ENV HOME=/practica
ENV LANG=C.UTF-8
WORKDIR /practica

# Se anade a /etc/bash.bashrc para que lo cargue CUALQUIER bash interactivo
# (docker compose exec, docker run -it, docker compose run...)
RUN cat >> /etc/bash.bashrc <<'EOF2'

# ===== Entorno de practicas =====
# Autocompletado con Tab (comandos, ramas, etiquetas...)
if [ -f /usr/share/bash-completion/bash_completion ]; then
  . /usr/share/bash-completion/bash_completion
fi
bind 'set show-all-if-ambiguous on'
bind 'set completion-ignore-case on'
bind 'set colored-stats on'

# Prompt: carpeta actual y rama en verde
rama() { local b; b=$(git branch --show-current 2>/dev/null); [ -n "$b" ] && echo " ($b)"; }
PS1='\[\e[1;32m\]\W$(rama)\[\e[0m\] \$ '

# Historial
shopt -s histappend
export HISTSIZE=5000 HISTFILESIZE=5000
PROMPT_COMMAND="history -a"

# Atajos
alias ls='ls --color=auto'
alias ll='ls -la --color=auto'

echo 'Entorno de Git listo'
EOF2

CMD ["bash"]
