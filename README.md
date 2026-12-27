# AI SEO Team Playbook

A tested knowledge base and operating method for a supervised team of AI agents that work on search engine optimization (SEO), answer engines (AEO) and generative search (GEO).

It answers one practical question: **how do you get AI agents to give SEO advice that can be checked, instead of advice that only sounds right?** Every rule names its source, its limits and what to do when information is missing. Every agent role was tested on unfamiliar cases before it was accepted for supervised work.

> **Status, December 2026:** the original project closed phases 1 to 4 and the first cycle of phase 5, **for supervised use**. A person reviews every recommendation. The project changed no live website and does not claim better rankings, traffic or revenue.
>
> The figures below are historical results of that project. This public copy was adapted from it and has not been through the same agent tests.

## What is inside

| Folder | Contents |
|---|---|
| [playbooks/](playbooks/README.md) | 30 checklists that cover 25 SEO topics |
| [rules/](rules/README.md) | 49 rules with conditions, limits and steps, and the 373 evidence points they refer to |
| [agents/](agents/README.md) | Instructions for 29 roles in two teams |
| [guides/](guides/speed-and-page-experience.md) | Guide to website speed and page experience decisions |
| [database/](database/README.md) | PostgreSQL schema, the rules as data, a read-only role for agents and an append-only learning record |
| [sources/](sources/README.md) | Catalogue of 2,590 source links, checked at collection, and an index of the pages behind the evidence codes |
| [docs/](docs/method.md) | Method, results, lessons learned, limits |

## The five phases

| Phase | Goal | Outcome |
|---|---|---|
| 1. Collect | Find sources worth reading | 2,590 links checked at collection, in 10 categories |
| 2. Check | Test the claims in them | 1,911 claims from 1,901 sources checked; 1,218 matched the source they cite |
| 3. Build | Turn evidence into rules and playbooks | 49 live rules, 25 topics, 338 test cases in the closing audit |
| 4. Qualify | Test each agent role on unseen cases | 29 of 29 roles qualified, 14 of them only after correction |
| 5. Learn | Correct mistakes and test each correction | First cycle: one lesson and one guide accepted, both with before and after tests |

Read [the method](docs/method.md), [the results, including failures](docs/results.md) and [what we learned](docs/lessons-learned.md).

## Quick start

**Read only.** Open [a playbook](playbooks/README.md), follow its steps and look up the rules it names.

**One agent, files only.** Give your assistant one file from [agents/](agents/README.md), the matching playbook, [rules.json](rules/rules.json) and [evidence.json](rules/evidence.json), your own data exports, and [this text for work without a database](agents/README.md#files-only). It gives a supervised draft and must say that no live lookup ran.

**Full setup.** Load [the database](database/README.md), connect your agents through a read-only PostgreSQL connector, and add the roles you need. Start with five: Owen (Search Console), Felix (technical), Iris (evidence review), Quinn (quality) and Miles (lead).

## Rules of the house

1. No agent approves its own work.
2. "Unknown" is a valid answer. A guess is not.
3. Agents read. People approve and carry out changes.
4. Every number travels with its source, date range and scope.
5. Failed tests stay on the record next to the later pass.

## Before you rely on it

The evidence was checked in December 2026. Search products and their documentation change, so open the linked page first. Read [the limits](docs/limitations.md). This is not an official publication of Google, OpenAI, Anthropic, Perplexity or any other company named here.

## Licence

SQL files in `database/` and the workflow in `.github/`: [MIT](LICENSE). Original text, rules, playbooks and data, including the CSV files: [CC BY 4.0](LICENSE-CONTENT). Quotations, titles of other works and linked pages belong to their publishers and are not licensed here. Details: [NOTICE](NOTICE.md).

[Contributing](CONTRIBUTING.md) · [Security and privacy](SECURITY.md)
