#!/bin/bash

echo
echo "🐧 Instalando bats_linux..."
echo "----------------------------------------"
echo

BATS_DIR="$HOME/.bats"

# ----------------------------------------
# 1. Garantir que ~/.bats é um diretório real
# ----------------------------------------
if [ -L "$BATS_DIR" ]; then
    echo "⚠️ Removendo link simbólico incorreto ~/.bats..."
    rm "$BATS_DIR"
fi

if [ ! -d "$BATS_DIR" ]; then
    echo "📁 Criando diretório ~/.bats..."
    mkdir -p "$BATS_DIR"
else
    echo "📁 Diretório ~/.bats já existe. Atualizando..."
fi

# ----------------------------------------
# 2. Copiar scripts do repositório de forma segura
# ----------------------------------------
echo
echo "📥 Copiando scripts para ~/.bats..."

if [ -d "./scripts" ]; then
    cp -u ./scripts/* "$BATS_DIR"
else
    echo "❌ ERRO: Pasta ./scripts não encontrada."
    echo "Coloque seus scripts dentro de /scripts no repositório."
    exit 1
fi

chmod +x "$BATS_DIR"/*

echo "✔ Scripts instalados."
echo

# ----------------------------------------
# 3. Detectar shell
# ----------------------------------------
if [[ "$SHELL" == *"zsh"* ]]; then
    RC_FILE="$HOME/.zshrc"
    SHELL_NAME="zsh"
else
    RC_FILE="$HOME/.bashrc"
    SHELL_NAME="bash"
fi

echo "🔍 Shell detectado: $SHELL_NAME"
echo "📄 Arquivo de configuração: $RC_FILE"
echo

# ----------------------------------------
# 4. Backup do arquivo de configuração
# ----------------------------------------
cp "$RC_FILE" "$RC_FILE.bak_$(date +%Y%m%d_%H%M%S)"
echo "🛡 Backup criado."
echo

# ----------------------------------------
# 5. Adicionar PATH e alias sem duplicação
# ----------------------------------------

if ! grep -q 'export PATH="$HOME/.bats:$PATH"' "$RC_FILE"; then
    echo 'export PATH="$HOME/.bats:$PATH"' >> "$RC_FILE"
    echo "✔ PATH configurado"
else
    echo "↪ PATH já existia"
fi

if ! grep -q 'alias venv="source ~/.bats/venv"' "$RC_FILE"; then
    echo 'alias venv="source ~/.bats/venv"' >> "$RC_FILE"
    echo "✔ alias venv configurado"
else
    echo "↪ alias venv já existia"
fi

echo

# ----------------------------------------
# 6. Recarregar shell
# ----------------------------------------
echo "🔄 Recarregando configuração..."
source "$RC_FILE"

echo
echo "🎉 Instalação concluída!"
echo "----------------------------------------"
echo "💡 Comandos disponíveis:"
echo "   venv    → ativa o ambiente Python atual"
echo "   setupy  → cria ambiente .venv e instala requirements"
echo
echo "👉 Para verificar ativação:"
echo "   echo \$VIRTUAL_ENV"
echo
echo "🐧 bats_linux pronto para uso!"
echo
