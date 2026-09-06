# dotfiles

Meus arquivos de configuração gerenciados com [GNU Stow](https://www.gnu.org/software/stow/).

## Estrutura

Cada pacote é um subdiretório que espelha o layout a partir de `$HOME`:

```
dotfiles/
├── zsh/
│   └── .zshrc
├── git/
│   ├── .gitconfig
│   └── .gitignore_global
├── nvim/
│   └── .config/
│       └── nvim/
│           └── init.lua
└── helix/
    └── .config/
        └── helix/
            ├── config.toml
            └── languages.toml
```

## Pré-requisitos

### Obrigatório

| Ferramenta | Instalar | Função |
|---|---|---|
| [Homebrew](https://brew.sh) | ver site | package manager (macOS) |
| [GNU Stow](https://www.gnu.org/software/stow/) | `brew install stow` | gerenciador de symlinks |
| [Nerd Font](https://www.nerdfonts.com/) | ver site | ícones no terminal (p10k + eza) |

### Instaladas via brew

```bash
brew install \
  fzf \
  zoxide \
  eza \
  bat \
  fd \
  ripgrep \
  git-delta \
  direnv \
  golang \
  neovim \
  gnupg \
  yazi \
  navi \
  zellij \
  lazygit
```

### Instaladas por outros meios

| Ferramenta | Como instalar | Função |
|---|---|---|
| [zinit](https://github.com/zdharma-continuum/zinit) | automático na primeira execução do `.zshrc` | plugin manager do zsh |
| [Powerlevel10k](https://github.com/romkatv/powerlevel10k) | via zinit (automático) | tema do prompt |
| [SDKMAN](https://sdkman.io) | `curl -s "https://get.sdkman.io" \| bash` | gerenciador de versões Java/Kotlin |

### Arquivo `~/.ripgreprc`

O ripgrep espera um arquivo de configuração em `$HOME/.ripgreprc`. Crie com:

```
--smart-case
--hidden
--glob=!.git/*
--glob=!node_modules/*
--glob=!target/*
--glob=!build/*
```

### Arquivo `~/.p10k.zsh`

Gerado pelo comando `p10k configure`. Sem ele o prompt carrega sem personalização.

---

## Instalação

Clone o repositório em `$HOME`:

```bash
git clone https://github.com/danilosandrade/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

Aplique um pacote específico:

```bash
stow zsh
stow git
stow nvim
```

Aplique todos os pacotes de uma vez:

```bash
stow */
```

**Exceção:** os pacotes `navi` e `zellij` precisam de `stow --no-folding` (`stow --no-folding navi`,
`stow --no-folding zellij`) em vez do `stow */` acima — em ambos os casos o próprio app escreve em
runtime dentro do diretório que seria foldado. Pro `navi`, veja o motivo em
[navi/README.md](navi/README.md#por-que-precisa-de-no-folding). Pro `zellij`, é o plugin
`layout-manager` (`Ctrl g → o → l`) gravando layouts novos em `~/.config/zellij/layouts/` e o plugin
`configuration` (`Ctrl g → o → c`) reescrevendo `config.kdl` em runtime — com folding normal isso
cairia direto dentro do repo, e pior, o `configuration` poderia substituir o symlink do `config.kdl`
por um arquivo real, dessincronizando do repo sem aviso.

## Comandos úteis

| Comando | Descrição |
|---|---|
| `stow <pacote>` | Cria os symlinks do pacote |
| `stow -D <pacote>` | Remove os symlinks do pacote |
| `stow -R <pacote>` | Remove e recria os symlinks (restow) |
| `stow -n <pacote>` | Simula sem fazer nada (dry-run) |
| `stow -v <pacote>` | Verbose — mostra o que está sendo feito |
| `stow --target=$HOME <pacote>` | Especifica o diretório destino explicitamente |

## Adicionar novo pacote

1. Crie o subdiretório com o mesmo caminho relativo a `$HOME`:
   ```bash
   mkdir -p ~/dotfiles/tmux
   mv ~/.tmux.conf ~/dotfiles/tmux/.tmux.conf
   ```
2. Aplique com stow:
   ```bash
   cd ~/dotfiles && stow tmux
   ```

## Conteúdo atual

- **zsh** — configuração do shell (`.zshrc`). Inclui a função `hx()`: sem argumento, com `.` ou com um diretório, abre o [yazi](https://yazi-rs.github.io) como file picker visual antes de editar; com um arquivo, passa direto pro Helix
- **wezterm** — configuração do terminal (`.wezterm.lua`)
- **helix** — configuração do editor (`config.toml`, `languages.toml`). `C-e` no modo normal abre o yazi no diretório do buffer atual e abre o arquivo escolhido. Veja [helix/README.md](helix/README.md) (LSPs, formatters e debuggers) e [helix/CONFIG.md](helix/CONFIG.md) (customizações do `config.toml`)
- **karabiner** — configuração do [Karabiner-Elements](https://karabiner-elements.pqrs.org/), incluindo home row mods (`a s d f` / `j k l ;` viram cmd/option/ctrl/shift quando segurados) e Caps Lock como Esc (tap) / Hyper (hold), restritos ao teclado nativo e ao Keychron K3. Veja [karabiner/README.md](karabiner/README.md) para o mapeamento completo, o mecanismo de tap-hold usado e o profile "Nativo" (kill switch rápido)
- **skhd** — configuração do [skhd](https://github.com/asmvik/skhd) (`.skhdrc`). Binds de `hyper + letra` para abrir/focar apps (`c` Chrome, `t` WezTerm, `f` Finder, `n` Notion, `y` YouTube); window management via yabai ainda não decidido
- **aerospace** — configuração do [AeroSpace](https://nikitabobko.github.io/AeroSpace/) (`aerospace.toml`), window manager em tiles. Modificador é a Hyper key (Caps Lock segurado — ver [karabiner/README.md](karabiner/README.md)): `Hyper+H/J/K/L` foco, `Hyper+7/8/9/0/-/=` troca de workspace por contexto (`DEV`/`WEB`/`COMM`/`DOCS`/`PERSONAL`/`MONITORING`), `Hyper+Tab` volta ao workspace anterior, `Hyper+A` alterna tiles/accordion, `Hyper+Enter` alterna fullscreen da janela focada (fica dentro do workspace atual, não cria um Space do macOS; sai automaticamente ao focar outra janela tiled). Todo o esquema de binds do AeroSpace depende do Karabiner sintetizando a Hyper key — trocar pro profile Nativo do Karabiner (kill switch) desliga o AeroSpace inteiro junto, não só os home row mods. `Hyper+W` entra no modo `window` — dentro dele, sem precisar da Hyper de novo: `H/J/K/L` move a janela, `Shift+H/J/K/L` troca de lugar com a vizinha (`swap`), `1..6` manda a janela pro workspace, `Esc` sai do modo. `Hyper+R` entra no modo `resize` (`H`/`L` ajusta largura, `J`/`K` ajusta altura, repete até `Esc`/`Enter`); `Hyper+Space` entra no modo `service` (`R` reseta o layout, `F` alterna floating/tiling da janela focada, `Q` fecha as outras janelas do workspace, `H`/`J`/`K`/`L` agrupa com a vizinha via `join-with`, `Esc`/`Enter` sai do modo — cada ação do `service` já volta sozinha pro modo `main`). Nos modos `window`, `resize` e `service`, toque (não segure) `j`/`k`/`l` — e no `service` também `f` — segurar por mais de 200ms aciona os home row mods do Karabiner em vez da ação do AeroSpace. Regras automáticas por app (`on-window-detected`) mandam WezTerm/Sublime Text/GitKraken/Claude pra `DEV`, Chrome/YouTube pra `WEB`, Calendário pra `COMM`, Obsidian/Notion/Preview pra `DOCS`; Ajustes do Sistema e F-Secure abrem flutuando. As regras valem só pra janelas novas — janelas já abertas quando a config recarrega ficam onde estão (mova com `Hyper+W` + número). `PERSONAL` e `MONITORING` ficam vazios por enquanto. `start-at-login = true` — sobe automaticamente no login, e `after-startup-command` já inicia sketchybar e borders junto (dedup nativo em ambos, não duplica em restart do AeroSpace). **Atenção**: se existir um `~/.aerospace.toml` legado, remova-o antes (o AeroSpace lê ambos `~/.aerospace.toml` e `~/.config/aerospace/aerospace.toml` e rejeita config ambígua)
- **sketchybar** — barra de status ([SketchyBar](https://felixkratz.github.io/SketchyBar/), instalado via `brew tap FelixKratz/formulae`), `sketchybarrc` + `colors.sh` (paleta `coolnight`, mesma do Zellij) + `plugins/`. Mostra dois indicadores ligados ao AeroSpace: workspace focado (`DEV`/`WEB`/`COMM`/`DOCS`/`PERSONAL`/`MONITORING`, clicável pra trocar) e modo ativo (`MAIN`/`WINDOW`/`RESIZE`/`SERVICE`, cor muda por modo — resolve não saber se ficou "preso" num modo do AeroSpace). Atualiza via os callbacks `exec-on-workspace-change`/`on-mode-changed` do `aerospace.toml`. Sobe automaticamente junto com o AeroSpace via `after-startup-command` (ver bullet do aerospace acima) — não precisa mais iniciar manualmente. Depende também da fonte `font-sketchybar-app-font` (glifos de ícone por app, usados pelo drill-down de apps por workspace) — normalmente `brew install --cask font-sketchybar-app-font`; se o Homebrew estiver quebrado, baixe manualmente `https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v<versão>/sketchybar-app-font.ttf`, confira o sha256 contra o valor fixado no cask (`Casks/font/font-s/font-sketchybar-app-font.rb` em `Homebrew/homebrew-cask`) e copie pra `~/Library/Fonts/`. O subsistema de workspaces roda como um processo Lua companion separado (`lua/sketchybarrc.lua`), via [SbarLua](https://github.com/FelixKratz/SbarLua) (não é pacote brew: `git clone https://github.com/FelixKratz/SbarLua.git /tmp/SbarLua && cd /tmp/SbarLua && make install && rm -rf /tmp/SbarLua`), lançado pelo `sketchybarrc` em bash — sem restart supervisionado se crashar (mesmo nível de robustez do `borders`). O companion Lua também assumiu `front_app`, `volume`, `clock`, `wifi`, `battery` e `media` (subprojeto D, parte 2) — só `aerospace_mode` continua em bash. `lua/plugins/icon_map.lua` foi gerado a partir de `plugins/icon_map.sh` (removido do repo nesta migração) via `python3 ../../tools/gen_icon_map.py` (rode a partir de `sketchybar/.config/sketchybar/`, já que o gerador usa caminhos relativos ao CWD); pra regenerar no futuro, re-vendorize `icon_map.sh` temporariamente a partir do [kvndrsslr/sketchybar-app-font](https://github.com/kvndrsslr/sketchybar-app-font) (mesma fonte de antes, ver `ad3b02a`), rode o gerador contra ele a partir daquele diretório, e descarte o vendored de novo — o gerador não tem mais fonte própria no repo. **Passo manual pendente**: pra barra substituir de verdade a menu bar nativa, ative "Ocultar e mostrar automaticamente a barra de menus" (definida como "Sempre") em Ajustes do Sistema → Central de Controle — não é feito automaticamente por nenhum script deste pacote
- **borders** — [JankyBorders](https://github.com/FelixKratz/JankyBorders) (`brew install felixkratz/formulae/borders`), `bordersrc`. Desenha uma borda violeta com `glow()` (largura 8.0) ao redor da janela focada; janelas não-focadas ficam sem borda. Cor escolhida por contraste WCAG (~4.6:1 contra branco e preto) — o cyan accent do tema coolnight falhou (~2:1 contra fundos claros). Sem cor por modo do AeroSpace (decisão explícita — o indicador de modo já existe na sketchybar) e sem blacklist de apps. Sobe automaticamente junto com o AeroSpace via `after-startup-command` (ver bullet do aerospace acima) — não precisa mais iniciar manualmente
- **navi** — cheatsheets do [navi](https://github.com/denisidoro/navi) para consultar os atalhos e customizações deste repositório (`navi` ou `Ctrl+G` no shell). Veja [navi/README.md](navi/README.md) para a convenção dos `.cheat` e como mantê-los atualizados
- **zellij** — configuração do [Zellij](https://zellij.dev) (`config.kdl`, tema `coolnight`, layouts). `LEADER+e` no WezTerm entra na sessão do projeto atual (ou abre o session-manager pra criar uma nova); layouts de desenvolvimento prontos pra `rust`, `go`, `java` e `web` (editor Helix + lazygit + pane de agente de IA + shell). Barra de tabs/status via plugin [zjstatus](https://github.com/dj95/zjstatus) (baixado automaticamente pelo Zellij no primeiro uso, pinado em release)

## Ideias não implementadas

Coisas já investigadas e decididas, mas **não construídas**. Nada aqui está no `main` — a seção existe pra não re-investigar do zero nem repetir decisões já fechadas.

### aerospace — sticky floating window (apoio a compartilhamento de tela)

**Problema**: ao compartilhar uma janela numa reunião, o app de comunicação (Meet, Telegram) fica num workspace e a janela apresentada em outro — não dá pra ver o chat e dirigir a demo ao mesmo tempo.

**Decidido em 2026-09-06** (spike, nada implementado): a solução **não** é detectar o compartilhamento automaticamente nem criar um workspace efêmero em mosaico. É uma **sticky floating window** — uma janela flutuante que acompanha o usuário ao trocar de workspace, acionada por bind manual. Compartilhamento de tela é só o caso de uso que revelou a falta.

Auto-detecção foi descartada por dois motivos, nessa ordem: não existe API suportada no macOS pra saber que há um compartilhamento ativo ([Apple Developer Forums](https://developer.apple.com/forums/thread/667549)), e — mais decisivo — ela **só pode disparar depois** que o share começou, o que garante que a plateia veja a janela ser redimensionada. Um bind manual dispara antes do picker do app de reunião, e a plateia não vê transição nenhuma.

Não é nativo no AeroSpace: [issue #2](https://github.com/nikitabobko/AeroSpace/issues/2), aberta desde out/2023 (a issue aberta mais antiga do repo), ainda pendente na 0.21.3-Beta. Implementação seria em três peças que já existem no setup: o `exec-on-workspace-change` do `aerospace.toml` (hoje só chama a sketchybar) lendo um arquivo de estado com o `window-id` fixado, um bind de toggle que grava/limpa esse id, e `aerospace layout --window-id <id> floating` (o `layout` aceita `--window-id`, dá pra flutuar sem focar).

**Dois fatos verificados ao vivo** (Google Meet no Chrome), que sustentam o desenho:

1. Uma janela compartilhada **continua transmitindo** mesmo num workspace escondido do AeroSpace — ele não usa Spaces nativas, só move a janela pra fora da área visível, então a captura por `CGWindowID` não quebra. Mover é grátis.
2. Uma janela flutuando **por cima** não aparece no stream de um share de janela. Sobrepor o app de comunicação não vaza nada pra plateia.

> [!WARNING]
> **Revalidar os dois fatos acima antes de implementar.** Eles foram testados com Google Meet no Chrome, que usa ScreenCaptureKit. **Zoom e Teams nativos podem usar caminho de captura diferente** — e o fato 2 é o que sustenta o desenho inteiro. Teste (~30s, numa chamada real do app de destino): compartilhe uma janela, troque de workspace do AeroSpace (deve continuar transmitindo), e arraste outra janela por cima (não deve aparecer no auto-preview). Qualquer divergência muda o desenho, não é detalhe.

**Risco a validar em seguida**: [discussion #1875](https://github.com/nikitabobko/AeroSpace/discussions/1875) reporta janelas flutuantes sumindo ao trocar de workspace. Se atingir, é aí que mora o trabalho — não na lógica.

Com dois monitores nada disso é necessário: `move-node-to-monitor` resolve direto.
