<div align="center">

# vue-claude-devkit

Kit de desenvolvimento front-end completo em Vue.js para o Claude Code.
Processo de dev sênior, UI/UX, segurança em camadas, conformidade legal brasileira e economia de tokens, configurados com um único comando.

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
5. [Fluxo de trabalho](#5-fluxo-de-trabalho)
6. [Segurança em camadas](#6-segurança-em-camadas)
7. [Economia de tokens](#7-economia-de-tokens)
8. [Estrutura criada no projeto](#8-estrutura-criada-no-projeto)
9. [Limitações](#9-limitações)
10. [Créditos](#10-créditos)
11. [Licença](#11-licença)

---

## 1. Visão geral

Sem configuração, o Claude Code escreve código funcional, mas tende a:

| Problema | Como o kit resolve |
|---|---|
| Pular especificação, testes e revisão | Processo de engenharia sênior (spec, plano, testes, revisão, entrega) |
| Gerar interfaces genéricas | Skills de design e auditoria de UI/UX |
| Deixar passar falhas de segurança | Revisão contínua, análise estática, checagem de dependências e segredos |
| Gastar tokens relendo contexto | Regras de sessão, CLAUDE.md enxuto e filtro de saída de testes |
| Ignorar a legislação brasileira | Checagens de LGPD, cookies (ANPD), ECA Digital, CDC e acessibilidade |

O kit não contém código de terceiros. Ele instala e configura ferramentas existentes e adiciona três skills próprias.

---

## 2. Instalação

### 2.1 Comando único

Na raiz do projeto Vue:

```bash
curl -fsSL https://raw.githubusercontent.com/Denvx/vue-claude-devkit/main/install.sh | bash
```

O script:

1. Verifica se a pasta contém um `package.json`.
2. Baixa o arquivo `SETUP-FRONTEND-CLAUDE-CODE.md`.
3. Abre o Claude Code, que executa o setup em seis fases.

Recomenda-se ler o [`install.sh`](install.sh) e o [`SETUP-FRONTEND-CLAUDE-CODE.md`](SETUP-FRONTEND-CLAUDE-CODE.md) antes de executar.

### 2.2 Apenas baixar, sem abrir o Claude Code

```bash
curl -fsSL https://raw.githubusercontent.com/Denvx/vue-claude-devkit/main/install.sh | NO_LAUNCH=1 bash
```

### 2.3 Instalação manual

1. Copie o `SETUP-FRONTEND-CLAUDE-CODE.md` para a raiz do projeto.
2. Abra o Claude Code na pasta e envie:

```text
Read SETUP-FRONTEND-CLAUDE-CODE.md and execute all phases.
```

### 2.4 Após o setup

| Ação | Motivo |
|---|---|
| Reiniciar o Claude Code | Carregar plugins, MCPs e hooks |
| Executar `/mcp` e entrar no Socket | O Socket usa login via navegador |
| Responder às perguntas da Impeccable | Define o contexto de design do projeto |

---

## 3. Requisitos

| Requisito | Versão |
|---|---|
| Claude Code | Atual |
| Node.js | 18 ou superior (22 recomendado) |
| Python | 3 |
| git | Qualquer versão recente |
| jq | Qualquer versão recente |
| Projeto | Vue 3 (TypeScript recomendado) |

---

## 4. Ferramentas incluídas

### 4.1 Desenvolvimento

| Ferramenta | Função |
|---|---|
| [agent-skills (Addy Osmani)](https://github.com/addyosmani/agent-skills) | Processo de engenharia sênior: spec, plano, build, testes, revisão e entrega |
| [vuejs-ai/skills](https://github.com/vuejs-ai/skills) | Boas práticas de Vue 3, Vue Router, Pinia e testes |
| [Ponytail](https://github.com/DietrichGebert/ponytail) | Reduz código desnecessário |

### 4.2 UI/UX

| Ferramenta | Função |
|---|---|
| [Impeccable](https://github.com/pbakaus/impeccable) | Criação e auditoria de interfaces (`audit`, `critique`, `polish`) |
| [web-design-guidelines (Vercel)](https://github.com/vercel-labs/agent-skills) | Revisão de UI com apontamentos em arquivo:linha |
| [Playwright MCP](https://github.com/microsoft/playwright-mcp) | Abre a página real: capturas, console e headers |

### 4.3 Segurança

| Ferramenta | Função |
|---|---|
| [security-guidance (Anthropic)](https://code.claude.com/docs/en/security-guidance) | Revisa o código enquanto ele é escrito |
| `/security-review` | Revisão de segurança da branch antes do commit |
| [Trail of Bits static-analysis](https://github.com/trailofbits/skills) | Análise estática com Semgrep |
| [Socket MCP](https://github.com/SocketDev/socket-mcp) | Vulnerabilidades, malware e typosquatting em dependências |
| [Gitleaks](https://github.com/gitleaks/gitleaks) | Bloqueia segredos no commit |

### 4.4 Conformidade legal (Brasil)

| Ferramenta | Função |
|---|---|
| [lgpd-skills (goul4rt)](https://github.com/goul4rt/lgpd-skills) | LGPD, resoluções da ANPD e ECA Digital: mapeamento de dados, política de privacidade, consentimento e direitos do titular |
| [lgpd-check (lgpd-app)](https://github.com/lgpd-app/skills) | Audita o site publicado: política de privacidade, banner de cookies, scripts de terceiros e padrões enganosos |
| `brazil-legal-front` (do kit) | Aplica a legislação ao código Vue durante o desenvolvimento |

As três se complementam:

| Camada | Ferramenta |
|---|---|
| Código Vue, durante o desenvolvimento | `brazil-legal-front` |
| Site publicado, como o usuário vê | `lgpd-check` |
| Back-end, dados e documentação | `lgpd-skills` |

Leis cobertas pela `brazil-legal-front`:

| Lei | O que é verificado no front |
|---|---|
| LGPD (Lei 13.709/2018) e guia de cookies da ANPD | Banner com aceitar e rejeitar, consentimento por finalidade, scripts de terceiros só após consentimento, formulários com dados mínimos, canal de direitos do titular |
| ECA Digital (Lei 15.211/2025) | Verificação de idade confiável e restrições a publicidade, quando menores podem acessar |
| CDC e Decreto 7.962/2013 | CNPJ e endereço visíveis, preço total discriminado, resumo antes da compra, direito de arrependimento de 7 dias |
| LBI (Lei 13.146/2015, art. 63) | Acessibilidade, com WCAG e ABNT NBR 17225:2025 como referência |
| Marco Civil da Internet (Lei 12.965/2014) | Termos de uso e itens que dependem do back-end |

### 4.5 Skills próprias do kit

| Skill | Função |
|---|---|
| `ui-review` | Une Impeccable, Vercel e Playwright em um relatório único por gravidade |
| `frontend-security-audit` | Orquestra as ferramentas de segurança e aplica um checklist de 10 blocos |
| `brazil-legal-front` | Verifica a legislação brasileira no código Vue |
| `handoff` | Salva o estado da tarefa para continuar em uma sessão nova |

---

## 5. Fluxo de trabalho

O usuário descreve a tarefa. As etapas seguintes são acionadas automaticamente.

```mermaid
flowchart LR
    A[Pedido] --> B[Spec e plano]
    B --> C[Implementação Vue]
    C --> D{Alterou UI?}
    D -- Sim --> E[ui-review]
    D -- Não --> F[Testes]
    E --> F
    F --> G[security-review]
    G --> H[Resumo e comandos git para o usuário]
    H --> I[Usuário faz o commit: Gitleaks bloqueia segredos]
```

| Situação | O que acontece |
|---|---|
| Nova funcionalidade | Fluxo de engenharia sênior com as skills de Vue |
| Alteração de interface | Relatório de UI/UX por gravidade |
| Nova dependência | Verificação no Socket antes da instalação |
| Formulário, cookies, scripts de terceiros, cadastro ou checkout | Checagem legal com `brazil-legal-front` |
| Fim da tarefa | Revisão de segurança, resumo do que foi feito e comandos `git add` e `git commit` prontos para colar |
| Commit do usuário | Gitleaks bloqueia segredos |
| Antes da entrega | `/ship`, auditoria de segurança, checagem legal e `lgpd-check` no ambiente de homologação |
| Tarefa interrompida | `handoff` salva o estado |

Regras gerais:

- Auditorias apenas relatam. Correções só acontecem após aprovação do usuário.
- O Claude nunca executa `git add`, `git commit` ou `git push`. Ele entrega os comandos e o usuário executa. A regra é garantida por bloqueio em `.claude/settings.json`.
- As respostas ao usuário são em português, curtas e diretas.
- Código, comentários e mensagens de commit permanecem em inglês.

---

## 6. Segurança em camadas

| Momento | Camada | Cobertura |
|---|---|---|
| Durante a escrita | security-guidance | XSS, injeção, APIs de DOM inseguras |
| Fim da tarefa | `/security-review` | Falhas na branch |
| No commit (feito pelo usuário) | Gitleaks | Segredos |
| Ao adicionar pacote | Socket | Malware, typosquatting, vulnerabilidades |
| Antes da entrega | Semgrep, Playwright e checklist | Análise estática, headers, cookies, rotas privadas, XSS em execução |

O checklist da skill `frontend-security-audit` cobre:

1. Preparação do projeto
2. Implementação em Vue
3. Autenticação
4. Autorização
5. Formulários e entradas
6. Comunicação com APIs
7. Armazenamento
8. Dependências
9. Deploy
10. Pós-produção

---

## 7. Economia de tokens

Baseado no método de [Duncan Rogoff](https://youtu.be/peZyP4UC88U):

| Prática | Efeito |
|---|---|
| Uma tarefa por sessão, com `/clear` ao final | Evita reler contexto antigo |
| Mesmo modelo durante toda a tarefa | Preserva o cache |
| `handoff` no lugar de `/compact` | Evita a leitura extra da compactação |
| CLAUDE.md com menos de 200 linhas | Reduz o custo fixo de cada mensagem |
| Hook que corta a saída dos testes | Mantém no contexto apenas as falhas |
| Skills carregadas sob demanda | Instruções entram só quando necessárias |

Para medir: execute `/usage` antes de adotar o kit e novamente após uma semana.

---

## 8. Estrutura criada no projeto

```text
.
├── CLAUDE.md
├── .pre-commit-config.yaml
└── .claude/
    ├── settings.json
    ├── claude-security-guidance.md
    ├── hooks/
    │   └── filter-test-output.sh
    └── skills/
        ├── ui-review/
        │   └── SKILL.md
        ├── frontend-security-audit/
        │   ├── SKILL.md
        │   └── references/
        │       └── checklist.md
        ├── brazil-legal-front/
        │   └── SKILL.md
        └── handoff/
            └── SKILL.md
```

---

## 9. Limitações

- A segurança do front-end não substitui a do back-end. Permissões, preços, sessões e validação final são responsabilidade do servidor.
- O kit não substitui revisão humana nem testes de invasão.
- As checagens legais não são aconselhamento jurídico e não garantem ausência de processos. Itens sinalizados devem ser validados por advogado e pelo encarregado de dados (DPO).
- As ferramentas de terceiros podem mudar nomes e comandos. O setup indica alternativas quando um comando falha.
- O comando `curl | bash` executa um script remoto. Leia o conteúdo antes de rodar.

---

## 10. Créditos

O kit apenas combina e configura ferramentas criadas por terceiros:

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

## 11. Licença

Distribuído sob a licença [MIT](LICENSE).
