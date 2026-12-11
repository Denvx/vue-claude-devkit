<div align="center">

# 🚀 vue-claude-devkit

**Kit de desenvolvimento front-end completo em Vue.js para o Claude Code: processo de dev sênior, UI/UX caprichada, segurança em camadas e menos tokens gastos.**

Um comando. 13 ferramentas configuradas. Tudo rodando sozinho.

![Vue 3](https://img.shields.io/badge/Vue-3-42b883?logo=vuedotjs&logoColor=white)
![Claude Code](https://img.shields.io/badge/Claude_Code-ready-d97757)
![License: MIT](https://img.shields.io/badge/License-MIT-blue)

</div>

---

## ⚡ Instalação

Na raiz do seu projeto Vue:

```bash
curl -fsSL https://raw.githubusercontent.com/Denvx/vue-claude-devkit/main/install.sh | bash
```

O script baixa o `SETUP-FRONTEND-CLAUDE-CODE.md` e abre o Claude Code, que instala e configura tudo.
Prefere ler antes de rodar? (Recomendado.) Veja o [`install.sh`](install.sh) e o [`SETUP-FRONTEND-CLAUDE-CODE.md`](SETUP-FRONTEND-CLAUDE-CODE.md).

<details>
<summary>Instalação manual</summary>

1. Baixe o [`SETUP-FRONTEND-CLAUDE-CODE.md`](SETUP-FRONTEND-CLAUDE-CODE.md) para a raiz do projeto.
2. Abra o Claude Code na pasta e digite:
   ```
   Read SETUP-FRONTEND-CLAUDE-CODE.md and execute all phases.
   ```
</details>

---

## 🤔 Por que usar

Sem ajuda, o Claude Code escreve código que funciona, mas:

- pula especificação, testes e revisão;
- gera UI com cara de "feito por IA";
- deixa passar `v-html` sem sanitizar, segredo em variável `VITE_`, dependência suspeita;
- gasta tokens relendo o que não precisa.

Este kit resolve os quatro.

---

## 🧰 O que vem no kit

| Área | Ferramenta | O que faz |
|---|---|---|
| 💸 Tokens | Método [Duncan Rogoff](https://youtu.be/peZyP4UC88U) | CLAUDE.md enxuto, cache preservado, hook que corta saída de testes |
| 💸 Tokens | [Ponytail](https://github.com/DietrichGebert/ponytail) | Menos código desnecessário |
| 🧠 Dev sênior | [agent-skills (Addy Osmani)](https://github.com/addyosmani/agent-skills) | spec → plan → build → test → review → ship |
| 🟢 Vue | [vuejs-ai/skills](https://github.com/vuejs-ai/skills) | Composition API, Router, Pinia, testes |
| 🎨 UI/UX | [Impeccable](https://github.com/pbakaus/impeccable) | Cria e audita interfaces (`audit`, `critique`, `polish`) |
| 🎨 UI/UX | [web-design-guidelines (Vercel)](https://github.com/vercel-labs/agent-skills) | Revisão de UI com arquivo:linha |
| 👀 Navegador | [Playwright MCP](https://github.com/microsoft/playwright-mcp) | Abre a página, tira prints, lê console e headers |
| 🔒 Segurança | [security-guidance (Anthropic)](https://code.claude.com/docs/en/security-guidance) | Revisa segurança enquanto o código é escrito |
| 🔒 Segurança | `/security-review` (nativo) | Revisão da branch antes do commit |
| 🔒 Segurança | [Trail of Bits static-analysis](https://github.com/trailofbits/skills) | Análise estática com Semgrep |
| 🔒 Segurança | [Socket MCP](https://github.com/SocketDev/socket-mcp) | Dependências, malware, typosquatting |
| 🔒 Segurança | [Gitleaks](https://github.com/gitleaks/gitleaks) | Bloqueia segredo no commit |
| 🔒 Segurança | `frontend-security-audit` (do kit) | Junta tudo + checklist de 10 blocos |

---

## 🔄 Como funciona no dia a dia

Você só descreve o que quer. O resto é automático:

```mermaid
flowchart LR
    A[Pedido] --> B[Spec + plano<br/>Addy]
    B --> C[Código Vue<br/>vuejs-ai + Ponytail]
    C --> D{Mexeu na UI?}
    D -- sim --> E[ui-review<br/>Impeccable + Vercel + Playwright]
    D -- não --> F[Testes]
    E --> F
    F --> G[Commit<br/>security-review + Gitleaks]
    G --> H[Publicar<br/>/ship + auditoria de segurança]
```

- **Feature nova:** descreva. O fluxo de sênior e as skills de Vue entram sozinhos.
- **Mexeu na UI:** sai um relatório único por gravidade. Correção só com seu OK.
- **Antes de publicar:** `/ship` + auditoria de segurança completa.
- **Pausou no meio:** a skill `handoff` salva onde parou.
- **Respostas:** em português, curtas, direto ao ponto.

---

## 🛡️ Segurança em camadas

| Quando | Camada |
|---|---|
| Enquanto escreve | security-guidance |
| A cada commit | Gitleaks + `/security-review` |
| Antes de instalar pacote | Socket |
| Antes de publicar | Semgrep + Playwright (headers, cookies, rotas, XSS) + checklist |

---

## 📋 Requisitos

- [Claude Code](https://code.claude.com)
- Node 18+ (22+ recomendado), Python 3, git, `jq`
- Projeto Vue 3 (TypeScript recomendado)
- Conta Socket (login grátis via navegador na primeira vez)

---

## ⚠️ Limites (leia)

- **Segurança do front não substitui a do backend.** Permissões, preços, sessão e validação final são do servidor.
- **Não substitui revisão humana nem pentest.** É uma rede de proteção, não uma garantia.
- **Auditorias só relatam.** Nada é corrigido sem sua aprovação.
- **Ferramentas de terceiros mudam.** Se um nome de plugin mudar, o setup avisa e mostra o comando alternativo.

---

## 🙏 Créditos

Este kit só configura e combina ferramentas criadas por outras pessoas. Todo o mérito é delas:
Duncan Rogoff · Paul Bakaus (Impeccable) · Vercel Labs · Microsoft (Playwright) · Anthropic · Trail of Bits · Socket · Gitleaks · Addy Osmani · comunidade vuejs-ai · Dietrich Gebert (Ponytail).

Nenhum código dessas ferramentas está neste repositório. Cada uma segue a própria licença.

---

## 📄 Licença

[MIT](LICENSE)
