# Personal base image: zsh + Claude Code + VS Code preferences.
# Build with ./build.sh, then reference as "rpark/dev-base" from project devcontainers.
FROM mcr.microsoft.com/devcontainers/base:ubuntu

# zsh as login shell (oh-my-zsh is already in the devcontainers base image)
RUN chsh -s /usr/bin/zsh vscode

USER vscode

# Claude Code, native installer (lands in ~/.local/bin)
RUN curl -fsSL https://claude.ai/install.sh | bash

# Keep all Claude Code state in one dir so a single named volume persists it.
# Dir must exist in the image, owned by vscode, so the volume inherits the ownership.
ENV PATH="/home/vscode/.local/bin:${PATH}" \
    CLAUDE_CONFIG_DIR=/home/vscode/.claude
RUN mkdir -p /home/vscode/.claude

USER root

# Devcontainer settings baked into the image: any project using this image gets them
# without repeating them in its own devcontainer.json.
LABEL devcontainer.metadata='[{ \
  "remoteUser": "vscode", \
  "mounts": [ \
    { "source": "claude-code-config", "target": "/home/vscode/.claude", "type": "volume" } \
  ], \
  "customizations": { \
    "vscode": { \
      "extensions": ["mhutchie.git-graph"], \
      "settings": { "terminal.integrated.defaultProfile.linux": "zsh" } \
    } \
  } \
}]'