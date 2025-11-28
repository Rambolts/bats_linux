#!/bin/bash

echo
echo "🐧 Instalando bats_linux..."
echo "----------------------------------------"
echo

BATS_DIR="$HOME/.bats"

# ----------------------------------------
# 1. Criar/zerar diretório ~/.bats
# ----------------------------------------
if [ -d "$BATS_DIR" ]; then
    echo "📁 Diretório ~/.bats já existe. Atualizando..."
else
    echo "📁 Criando diretório ~/.bats..."
    mkdir -p "$BATS_DIR"
fi

# ----------------------------------------
# 2. Copiar scripts do repo
# ----------------------------------------
echo
echo "📥 Copiando scripts para ~/.bats..."

if [ -d "./scripts" ]; then
    # Repositório organizado com pasta scripts/
    cp -r ./scripts/* "$BATS_DIR"
else
    # Repositório direto na raiz
    cp -r ./* "$BATS_DIR" 2>/dev/null
fi

# Remover arquivos indesejados
rm -f "$BATS_DIR"/README.md "$BATS_DIR"/install.sh "$BATS_DIR"/install "$BATS_DIR"/*.md 2>/dev/null

chmod +x "$BATS_DIR"/*

echo "✔ Scripts instalados."
echo

# ----------------------------------------
# 3. Detectar qual arquivo de shell usar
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
# 4. Fazer backup do arquivo de configuração
# ----------------------------------------
cp "$RC_FILE" "$RC_FILE.bak_$(date +%Y%m%d_%H%M%S)"
echo "🛡 Backup criado em: $RC_FILE.bak_*"
echo

# ----------------------------------------
# 5. Inserir PATH e alias de forma idempotente
# ----------------------------------------

# PATH
if ! grep -q 'export PATH="$HOME/.bats:$PATH"' "$RC_FILE"; then
    echo 'export PATH="$HOME/.bats:$PATH"' >> "$RC_FILE"
    echo "✔ PATH atualizado com ~/.bats"
else
    echo "↪ PATH já configurado anteriormente"
fi

# alias venv
if ! grep -q 'alias venv="source ~/.bats/venv"' "$RC_FILE"; then
    echo 'alias venv="source ~/.bats/venv"' >> "$RC_FILE"
    echo "✔ alias venv configurado"
else
    echo "↪ alias venv já existe"
fi

echo

# ----------------------------------------
# 6. Recarregar shell
# ----------------------------------------
echo "🔄 Recarregando $SHELL_NAME..."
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
echo "🐧 bats_linux está pronto para uso!"
echo
