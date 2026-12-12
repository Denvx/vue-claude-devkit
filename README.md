<div align="center">

# vue-claude-devkit

Base completa para desenvolver front-end em Vue.js com o Claude Code, do zero ou em projeto existente.
Processo de dev sênior, UI/UX, segurança em camadas, conformidade legal brasileira, memória de projeto e economia de tokens, configurados com um único comando.

![Vue 3](https://img.shields.io/badge/Vue-3-42b883?logo=vuedotjs&logoColor=white)
![Claude Code](https://img.shields.io/badge/Claude_Code-ready-d97757)
![License: MIT](https://img.shields.io/badge/License-MIT-blue)

</div>

---

## Sumário

1. [Visão geral](#1-visão-geral)
2. [Instalação](#2-instalação)
3. [Requisitos](#3-requisitos)
4. [Ferramentas incluídas](#4-ferramentas-incluídas)
5. [Cérebro do projeto](#5-cérebro-do-projeto)
6. [Idioma e economia de tokens](#6-idioma-e-economia-de-tokens)
7. [Docker](#7-docker)
8. [Fluxo de trabalho](#8-fluxo-de-trabalho)
9. [Segurança em camadas](#9-segurança-em-camadas)
10. [Conformidade legal](#10-conformidade-legal)
11. [Estrutura criada no projeto](#11-estrutura-criada-no-projeto)
12. [Limitações](#12-limitações)
13. [Créditos](#13-créditos)
14. [Licença](#14-licença)

---

## 1. Visão geral

Sem configuração, o Claude Code escreve código funcional, mas tende a:

| Problema | Como o kit resolve |
|---|---|
| Pular especificação, testes e revisão | Processo de engenharia sênior (spec, plano, testes, revisão, entrega) |
| Gerar interfaces genéricas | Skills de design e auditoria de UI/UX |
| Deixar passar falhas de segurança | Revisão contínua, análise estática, checagem de dependências e segredos |
| Ignorar a legislação brasileira | Checagens de LGPD, cookies (ANPD), ECA Digital, CDC e acessibilidade |
| Esquecer decisões e bugs entre sessões | Cérebro do projeto em `brain/`, lido sob demanda |
| Gastar tokens à toa | CLAUDE.md curto em inglês, sessões curtas, saída de testes filtrada |

O kit não contém código de terceiros. Ele instala e configura ferramentas existentes e adiciona skills e arquivos próprios.

---

## 2. Instalação

### 2.1 Comando único

Na raiz do repositório: pasta vazia (projeto novo) ou repositório existente (com `frontend/` ou com o projeto na raiz):

```bash
curl -fsSL https://raw.githubusercontent.com/Denvx/vue-claude-devkit/main/install.sh | bash
```

O que acontece:

1. O script baixa o `SETUP-FRONTEND-CLAUDE-CODE.md` e abre o Claude Code.
2. O Claude faz 7 perguntas rápidas em português (nome, público, vendas online, API, login, biblioteca de UI, gerenciador de pacotes).
3. Projeto novo: cria o projeto Vue em `frontend/` com TypeScript, Router, Pinia, Vitest, Playwright, ESLint e Prettier, sem apagar nenhum arquivo da pasta. Projeto existente na raiz: pergunta antes de mover para `frontend/`.
4. Instala as ferramentas e cria o CLAUDE.md, as skills e o cérebro do projeto.
5. Entrega um relatório e os comandos `git add` e `git commit` para você executar.

Recomenda-se ler o [`install.sh`](install.sh) e o [`SETUP-FRONTEND-CLAUDE-CODE.md`](SETUP-FRONTEND-CLAUDE-CODE.md) antes de executar.

### 2.2 Windows

Use o Git Bash para rodar o comando da seção 2.1. O setup também cobre:

| Situação | O que o setup faz |
|---|---|
| `claude` não encontrado (Claude Code pela extensão do VS Code) | Instala a CLI ou entrega os comandos `/plugin` equivalentes para colar |
| `pip` e `semgrep` fora do PATH | Usa `py -m pip` e indica a pasta a adicionar ao PATH |
| Playwright MCP | Usa `cmd /c` com `MSYS_NO_PATHCONV=1` |

Após mudanças no PATH, reinicie o VS Code.

### 2.3 Apenas baixar, sem abrir o Claude Code

```bash
curl -fsSL https://raw.githubusercontent.com/Denvx/vue-claude-devkit/main/install.sh | NO_LAUNCH=1 bash
```

### 2.4 Instalação manual

Com o Claude Code aberto na pasta:

```text
Read SETUP-FRONTEND-CLAUDE-CODE.md and execute all phases.
```

### 2.5 Após o setup

| Ação | Motivo |
|---|---|
| Reiniciar o Claude Code | Carregar plugins, MCPs e hooks |
| Executar `/mcp` e entrar no Socket | O Socket usa login via navegador |
| Executar `/ponytail` | Liga o Ponytail (a barra mostra "off" até isso) |
| Responder às perguntas da Impeccable | Define o contexto de design do projeto |
| Executar o bloco `git add` e `git commit` entregue | O Claude nunca faz commit sozinho |
| Abrir o Claude Code dentro de `frontend/` | É onde ficam o CLAUDE.md, as skills e o cérebro |

---

## 3. Requisitos

| Requisito | Versão |
|---|---|
| Claude Code | Atual |
| Node.js | LTS (mínimo indicado pelo create-vue/Vite) |
| Python | 3 |
| git | Versão recente |
| Gitleaks | Instalado pelo setup (Homebrew, winget ou binário) |
| Docker | Docker Desktop (Windows/macOS) ou Docker Engine (Linux) |

---

## 4. Ferramentas incluídas

### 4.1 Desenvolvimento

| Ferramenta | Função |
|---|---|
| [agent-skills (Addy Osmani)](https://github.com/addyosmani/agent-skills) | Spec, plano, build, testes, revisão e entrega |
| [vuejs-ai/skills](https://github.com/vuejs-ai/skills) | Boas práticas de Vue 3, Vue Router, Pinia e testes |
| [Ponytail](https://github.com/DietrichGebert/ponytail) | Reduz código desnecessário |

### 4.2 UI/UX

| Ferramenta | Função |
|---|---|
| [Impeccable](https://github.com/pbakaus/impeccable) | Criação e auditoria de interfaces |
| [web-design-guidelines (Vercel)](https://github.com/vercel-labs/agent-skills) | Revisão de UI com apontamentos em arquivo:linha |
| [Playwright MCP](https://github.com/microsoft/playwright-mcp) | Abre a página real: capturas, console e headers |

### 4.3 Segurança

| Ferramenta | Função |
|---|---|
| [security-guidance (Anthropic)](https://code.claude.com/docs/en/security-guidance) | Revisa o código enquanto ele é escrito |
| `/security-review` | Revisão de segurança da branch |
| [Trail of Bits static-analysis](https://github.com/trailofbits/skills) | Análise estática com Semgrep |
| [Socket MCP](https://github.com/SocketDev/socket-mcp) | Vulnerabilidades, malware e typosquatting em dependências |
| [Gitleaks](https://github.com/gitleaks/gitleaks) | Bloqueia segredos no commit |

### 4.4 Conformidade legal

| Ferramenta | Função |
|---|---|
| [lgpd-skills (goul4rt)](https://github.com/goul4rt/lgpd-skills) | LGPD, resoluções da ANPD e ECA Digital |
| [lgpd-check (lgpd-app)](https://github.com/lgpd-app/skills) | Audita o site publicado |

### 4.5 Do próprio kit

| Item | Função |
|---|---|
| `brain/` | Memória persistente do projeto |
| `ui-review` | Impeccable, Vercel e Playwright em um relatório único |
| `frontend-security-audit` | Orquestra a segurança com checklist de 10 blocos |
| `brazil-legal-front` | Legislação brasileira aplicada ao código Vue |
| `handoff` | Salva a tarefa em andamento para continuar depois |

---

## 5. Cérebro do projeto

Pasta `brain/` com a memória do projeto, para o Claude não esquecer decisões, bugs e fluxos entre sessões.

| Arquivo | Conteúdo |
|---|---|
| `INDEX.md` | Roteador: indica qual arquivo abrir |
| `project.md` | O que é, stack, scripts, pastas |
| `architecture.md` | Rotas, stores, fluxo de dados, autenticação |
| `ui.md` | Design system e componentes |
| `security.md` | Escolhas de segurança |
| `legal.md` | Escopo legal (LGPD, menores, e-commerce) |
| `integrations.md` | Serviços externos |
| `glossary.md` | Termos do domínio |
| `decisions.md` | Por que algo foi feito |
| `problems.md` | Bugs já vistos |
| `changelog.md` | Linha do tempo |
| `infra.md` | Docker, portas, variáveis e deploy |

Como economiza tokens:

- Só o `INDEX.md` é lido primeiro; ele aponta um único arquivo.
- Entradas curtas (1 a 5 linhas), em inglês, sem código e sem segredos.
- Arquivos de log com mais de cerca de 150 linhas têm as entradas antigas movidas para `brain/archive/`.
- O Claude atualiza o cérebro na mesma tarefa sempre que muda um fluxo, toma uma decisão ou corrige um bug relevante.

---

## 6. Idioma e economia de tokens

| Conteúdo | Idioma |
|---|---|
| Perguntas do Claude para você | Português |
| Respostas, relatórios, arquivos, cérebro e commits | Inglês, curto e direto |

O inglês costuma usar menos tokens que o português para o mesmo conteúdo.

Práticas baseadas no método de [Duncan Rogoff](https://youtu.be/peZyP4UC88U):

| Prática | Efeito |
|---|---|
| Uma tarefa por sessão, com `/clear` ao final | Evita reler contexto antigo |
| Mesmo modelo durante toda a tarefa | Preserva o cache |
| `handoff` no lugar de `/compact` | Evita a leitura extra da compactação |
| CLAUDE.md com menos de 80 linhas | Reduz o custo fixo de cada mensagem |
| Hook que corta a saída dos testes | Mantém no contexto apenas as falhas |
| Skills e cérebro sob demanda | Instruções e memória entram só quando necessárias |

Para medir: execute `/usage` antes de adotar o kit e novamente após uma semana.

---

## 7. Docker

O projeto fica em `frontend/`, e o `docker-compose.yml` na raiz roda essa pasta. A raiz já fica pronta para receber um `backend/` no futuro.

| Modo | Comando (na raiz) | Endereço | Uso |
|---|---|---|---|
| Desenvolvimento | `docker compose up frontend` | http://localhost:5173 | Vite com recarga automática |
| Produção local | `docker compose --profile prod up --build frontend-prod` | http://localhost:8080 | Build estático no nginx com headers de segurança |

O container de produção já entrega:

| Item | Detalhe |
|---|---|
| Content-Security-Policy | `frame-ancestors 'none'`, `object-src 'none'`, `connect-src` configurável por `API_ORIGIN` |
| Outros headers | `X-Content-Type-Options`, `Referrer-Policy`, `Permissions-Policy`, `Cross-Origin-Opener-Policy` |
| Source maps | Bloqueados (404) |
| SPA | Todas as rotas caem no `index.html` |
| Saúde | `/healthz` responde `ok` |
| Usuário | nginx sem privilégios de root |

HSTS vem comentado: ative quando o site estiver em HTTPS.

---

## 8. Fluxo de trabalho

```mermaid
flowchart LR
    A[Pedido] --> B[Spec e plano]
    B --> C[Implementação Vue]
    C --> D{Alterou UI?}
    D -- Sim --> E[ui-review]
    D -- Não --> F[Testes]
    E --> F
    F --> G[security-review]
    G --> H[Atualiza brain/]
    H --> I[Resumo e comandos git]
    I --> J[Usuário faz o commit]
```

| Situação | O que acontece |
|---|---|
| Nova funcionalidade | Fluxo de engenharia sênior com as skills de Vue |
| Alteração de interface | Relatório de UI/UX por gravidade |
| Nova dependência | Verificação no Socket antes da instalação |
| Formulário, cookies, scripts de terceiros, cadastro ou checkout | Checagem legal com `brazil-legal-front` |
| Fim da tarefa | Revisão de segurança, cérebro atualizado, resumo e comandos git |
| Antes da entrega | `/ship`, auditoria de segurança, checagem legal e `lgpd-check` na homologação |
| Tarefa interrompida | `handoff` salva o estado |

Regras gerais:

- Auditorias apenas relatam. Correções só após aprovação do usuário.
- O Claude nunca executa `git add`, `git commit` ou `git push`. A regra é garantida por bloqueio em `.claude/settings.json`.

---

## 9. Segurança em camadas

| Momento | Camada | Cobertura |
|---|---|---|
| Durante a escrita | security-guidance | XSS, injeção, APIs de DOM inseguras |
| Fim da tarefa | `/security-review` | Falhas na branch |
| Ao adicionar pacote | Socket | Malware, typosquatting, vulnerabilidades |
| No commit (feito pelo usuário) | Gitleaks | Segredos |
| Antes da entrega | Semgrep, Playwright no container de produção e checklist | Análise estática, headers, cookies, rotas privadas, XSS em execução |

---

## 10. Conformidade legal

| Camada | Ferramenta |
|---|---|
| Código Vue, durante o desenvolvimento | `brazil-legal-front` |
| Site publicado | `lgpd-check` |
| Back-end, dados e documentação | `lgpd-skills` |

| Lei | O que é verificado no front |
|---|---|
| LGPD (Lei 13.709/2018) e guia de cookies da ANPD | Banner com aceitar e rejeitar, consentimento por finalidade, scripts de terceiros só após consentimento, dados mínimos, canal de direitos do titular |
| ECA Digital (Lei 15.211/2025) | Verificação de idade confiável e restrições a publicidade, quando menores podem acessar |
| CDC e Decreto 7.962/2013 | CNPJ e endereço visíveis, preço total, resumo antes da compra, arrependimento em 7 dias |
| LBI (Lei 13.146/2015, art. 63) | Acessibilidade, com WCAG e ABNT NBR 17225:2025 como referência |
| Marco Civil da Internet (Lei 12.965/2014) | Termos de uso e itens dependentes do back-end |

---

## 11. Estrutura criada no projeto

```text
.
├── docker-compose.yml
├── .pre-commit-config.yaml
├── .gitignore
├── README.md
└── frontend/
    ├── CLAUDE.md
    ├── Dockerfile
    ├── .dockerignore
    ├── nginx/default.conf.template
    ├── .env.example
    ├── src/services/http.ts
    ├── brain/
    │   ├── INDEX.md
    │   ├── project.md
    │   ├── architecture.md
    │   ├── ui.md
    │   ├── security.md
    │   ├── legal.md
    │   ├── infra.md
    │   ├── integrations.md
    │   ├── glossary.md
    │   ├── decisions.md
    │   ├── problems.md
    │   └── changelog.md
    └── .claude/
        ├── settings.json
        ├── claude-security-guidance.md
        ├── hooks/filter-test-output.mjs
        └── skills/
            ├── ui-review/SKILL.md
            ├── frontend-security-audit/
            │   ├── SKILL.md
            │   └── references/checklist.md
            ├── brazil-legal-front/SKILL.md
            └── handoff/SKILL.md
```

---

## 12. Limitações

- A segurança do front-end não substitui a do back-end. Permissões, preços, sessões e validação final são do servidor.
- O kit não substitui revisão humana nem testes de invasão.
- As checagens legais não são aconselhamento jurídico e não garantem ausência de processos. Itens sinalizados devem ser validados por advogado e pelo encarregado de dados (DPO).
- Ferramentas de terceiros podem mudar nomes e comandos. O setup indica alternativas quando um comando falha.
- O comando `curl | bash` executa um script remoto. Leia o conteúdo antes de rodar.

---

## 13. Créditos

| Autor | Contribuição |
|---|---|
| Duncan Rogoff | Método de economia de tokens |
| Paul Bakaus | Impeccable |
| Vercel Labs | web-design-guidelines |
| Microsoft | Playwright MCP |
| Anthropic | Claude Code, security-guidance, `/security-review` |
| Trail of Bits | static-analysis |
| Socket | Socket MCP |
| Gitleaks | Gitleaks |
| Addy Osmani | agent-skills |
| Comunidade vuejs-ai | vuejs-ai/skills |
| Dietrich Gebert | Ponytail |
| goul4rt | lgpd-skills |
| lgpd-app | lgpd-check |

Cada ferramenta segue a própria licença.

---

## 14. Licença

Distribuído sob a licença [MIT](LICENSE).
