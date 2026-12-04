# Tiago Sasaki

**Civil engineer and domain expert who builds software products for engineering and construction**

I am not a traditional software developer. I am a civil engineer (University of São Paulo, USP/EESC, with postgraduate studies in Data Science and AI) who knows the day-to-day problems of engineering firms, contractors and public works first-hand, and I turn them into working software: BIM and structural design tools, construction management, procurement intelligence and AI integrations.

📍 Florianópolis, Brazil (UTC−3) · **Open to remote roles and contract work with international teams**

[LinkedIn](https://www.linkedin.com/in/tiagosasaki/) · [confenge.com.br](https://confenge.com.br/)

---

## How I build

**I own the problem and the solution; AI agents write most of the code.**

1. **Identify the need.** Every product here starts from a problem I have seen in real engineering work: structural design, site management, public tenders, valuation reports.
2. **Specify it.** I translate the domain (codes and standards, calculations, workflows, edge cases) into scope, issues and acceptance criteria precise enough for an agent to implement.
3. **Build with agents in parallel.** I run several AI coding agents at once across projects, every day of the week. That is why the activity graph is so dense.
4. **Validate the solution, not the keystrokes.** Every change goes through PRs, tests and CI, and I check that the result is correct *as engineering*, which is the part an agent or a generalist developer cannot verify.

I built [**Devflow**](https://github.com/tjsasakifln/devflow) ([npm](https://www.npmjs.com/package/@tjsasakinpm/devflow)) to make this process auditable: pre-PR risk reports, evidence checks and guardrails for AI-generated changes.

What this means for a team: a single person who can go from "this is what engineers actually need" to a tested product, without a long hand-off chain between domain experts, product managers and developers.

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

- **Domain lead / product engineer for AEC and construction tech:** defining what to build and verifying it is right
- **Solutions engineering** for BIM, structural, construction-management and GovTech products
- **Technical product management** where engineering knowledge is the bottleneck
- **AI-native product building:** MCP servers, agent workflows and governance of AI-generated code
