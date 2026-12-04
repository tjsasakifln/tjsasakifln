# Tiago Sasaki

**Engineering software developer · Rust · Python · TypeScript · BIM, structural & construction tech**

Civil engineer (University of São Paulo, USP/EESC) with postgraduate studies in Data Science and AI. I build software for engineering and construction: BIM modeling, structural design tooling, construction management, procurement intelligence and the AI tooling around them.

📍 Florianópolis, Brazil (UTC−3) · **Open to remote roles and contract work with international teams**

[LinkedIn](https://www.linkedin.com/in/tiagosasaki/) · [confenge.com.br](https://confenge.com.br/)

---

## How I work: one engineer, many agents, human review

I run several AI coding agents in parallel across my projects, every day. I set the scope, specs and acceptance criteria, then review and validate what comes back before it is merged. The activity graph is high because of that throughput. Every change still goes through issues, PRs, tests and CI, and a person (me) decides what ships.

I built [**Devflow**](https://github.com/tjsasakifln/devflow) ([npm](https://www.npmjs.com/package/@tjsasakinpm/devflow)) to make that process auditable: pre-PR risk reports, evidence checks and guardrails for AI-generated changes.

What this means for a team: I can take a domain-heavy problem (engineering standards, public data, BIM), turn it into specs an agent can implement, and keep quality under control while delivering much faster than a single developer would.

## Selected work

| Project | Stack | What it is |
| --- | --- | --- |
| [**Prumo**](https://github.com/tjsasakifln/prumo) | Rust · BIM/IFC · MCP | Desktop BIM application for structural and building-systems design. Parametric columns, beams, slabs, stairs, plan/section/3D views, audited undo/redo, a transactional project file, and an MCP server so agents edit the same model as the UI. *In active development.* |
| [**Canteiro 360**](https://github.com/tjsasakifln/canteiro-360) | Rust · PostgreSQL | Construction project management (budgets, progress measurement, approvals, documents) with multi-tenant isolation, verified sign-up, 2FA and CI against real PostgreSQL. *In active development.* |
| [**Devflow**](https://github.com/tjsasakifln/devflow) | TypeScript · Node CLI | Local-first governance for AI-assisted coding: audits, PR risk reports, adversarial review, GitHub Actions integration. Published on npm. |
| [**Modela Pro**](https://github.com/tjsasakifln/modelapro) | Python · FastAPI · Streamlit | Real estate valuation software (statistical models, Brazilian NBR 14653 context) with PDF reports and a [public web edition](https://confenge.com.br/avaliacao-imoveis-urbanos/inferencia/). |
| [**AEC-Tenders**](https://github.com/tjsasakifln/AEC-Tenders) | TypeScript · n8n | n8n community node for Brazil's national public procurement API (PNCP). |
| [**mcp-sgpe**](https://github.com/tjsasakifln/mcp-sgpe) | Python · MCP | Read-only MCP server that lets an AI assistant read public administrative case files from Santa Catarina's SGPe system. |
| [**engenharia-kit**](https://github.com/tjsasakifln/engenharia-kit) | Node.js · SQLite | CLI that sets up engineering deliverable workspaces with scope, inputs, decision logs, review gates and agent skills for Claude Code / Codex. |

Also in production: a procurement-intelligence pipeline (Python, PostgreSQL 17, self-hosted VPS) that tracks about 4.4M public contract records across 1,093 government entities, and [confenge.com.br](https://confenge.com.br/), a static site with SEO-driven engineering tools.

## Where I fit

- **Construction tech / AEC software:** BIM, IFC, structural and MEP workflows, interoperability
- **Engineering-domain software:** turning codes, standards and calculations into testable software
- **AI engineering:** MCP servers, agent workflows, governance and evaluation of AI-generated code
- **Solutions / product engineering** for AEC and GovTech products
