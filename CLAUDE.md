# CLAUDE.md — danilosandrade/dotfiles

## Fluxo de execução

Repositório gerenciado com GNU Stow — a maioria dos arquivos de config
(`aerospace.toml`, `sketchybarrc`, `bordersrc`, etc.) fica live-symlinked em
`$HOME`. Por causa disso:

- **Planos de implementação (`superpowers:subagent-driven-development` /
  `writing-plans`) executam direto na branch `main`, sem worktree** — decisão
  já tomada e repetida em toda fase do AeroSpace/SketchyBar/borders até aqui.
  Um worktree isolado não valida nada real: o sistema (AeroSpace, SketchyBar,
  launchd) sempre lê o arquivo live em `$HOME`, nunca uma cópia. Não perguntar
  de novo "worktree ou main?" — a resposta é main, a menos que o usuário peça
  o contrário para uma tarefa específica.
- **Não há fluxo de PR.** Repositório pessoal, sem colaboradores nem CI de
  review. Ao final de uma feature/plano (`superpowers:finishing-a-development-
  branch`), como não existe branch separada pra mesclar, o menu do skill não
  se aplica — pule direto pra pergunta real: `git push origin main` agora ou
  deixar só local. Sempre perguntar antes de dar push, nunca fazer sozinho.
- **Sem suíte de testes automatizada.** Verificação é sempre ao vivo:
  `sketchybar --query <item>`, `aerospace list-workspaces`, `luac -p` pra
  sintaxe Lua, cliques reais em vez de triggers sintéticos (ver gotcha
  abaixo).

## SketchyBar — testar itens clicáveis ao vivo

- `sketchybar --trigger mouse.clicked NAME=X ...` **transmite pra todo item
  inscrito em `mouse.clicked`, não só pro item X** — não usar como substituto
  de clique real quando mais de um item reage a esse evento (verdade a partir
  do momento em que mais de um handler existe).
- A barra reflui a cada mudança de estado (foco, expand/collapse, drill-down)
  — uma coordenada de tela calculada antes de um clique já pode estar errada
  no clique seguinte. Use `sketchybar/tools/click_item.sh <item>` pra clicar
  de verdade: ele busca a `bounding_rects` fresca e clica na hora, eliminando
  essa classe de bug (mordeu 3 vezes de forma independente antes de virar
  script — ver ledger da migração Lua de 2026-08-22 se precisar do histórico
  completo).
