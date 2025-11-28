# 🐧 Bats Linux — Automação de Comandos para o Shell

Este repositório contém uma coleção de comandos e utilitários criados para
automatizar tarefas comuns no Linux, inspirados no antigo diretório *Bats* do Windows.

Os scripts aqui permitem criar experiências semelhantes aos antigos `.bat`,
incluindo:

- Ativar ambientes virtuais Python automaticamente  
- Criar ambientes (`setupy`)
- Alternar entre venvs (`venv`)
- Atalhos para desenvolvimento
- Scripts utilitários para terminal

Todos os comandos são carregados globalmente no sistema,
funcionando em qualquer diretório.

---

## 📁 Estrutura Principal

~/.bats/
setupy
venv
act
actenv
... (seus outros comandos)

Todos os arquivos dentro de `~/.bats` são executáveis e ficam disponíveis como comandos do sistema.

---

## ⚙️ Instalação

Execute o script automático:

```bash
curl -s https://github.com/Rambolts/bats_linux/main/install.sh | bash
```

Ou clone manualmente:

```bash
git clone https://github.com/seuusuario/bats_linux.git
cd bats_linux
bash install.sh
```

---

## 🔧 O que a instalação faz?

O install.sh realiza os seguintes passos:

1. Cria o diretório ~/.bats (se não existir).

2. Copia seus scripts para lá.

3. Adiciona ~/.bats ao PATH no .bashrc ou .zshrc.

4. Cria o alias global:
    
    ```bash
    alias venv="source ~/.bats/venv"
    ```

5. Recarrega automaticamente o shell.

6. Ajusta permissões de execução dos scripts.

7. Exibe instruções finais.

---

## 🚀 Uso

### Ativar ambiente Python da pasta atual

    ```bash
    venv
    ```

* Se outro ambiente estiver ativo → ele é substituído
* Se .venv existir → é ativado
* Se .venv não existir → roda setupy automaticamente


### Criar ambiente Python + instalar requisitos

    ```bash
    setupy
    ```

* Cria .venv
* Instala pip atualizado
* Instala requirements.txt (se existir)


---

## 🧪 Verificação

Após instalar, execute:

```bash
which venv
which setupy
echo $PATH
```

E teste de ativação

```bash
venv
echo $VIRTUAL_ENV
```

---

## 🛠️ Reinstalar / Atualizar

```bash
bash install.sh
```

---

## 📜 Licença
MIT — fique à vontade para modificar os scripts conforme suas necessidades.

---

## 🤝 Contribuições
Pull requests são bem-vindos.
Sugestões de novos comandos automáticos também.