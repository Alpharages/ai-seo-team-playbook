# Source catalogue

[sources.csv](sources.csv) lists 2,590 links: 1,000 videos, 500 articles, 300 official documents, 200 research studies, 200 case studies, 100 academic papers, 100 conference presentations, 100 audit recordings, 50 community discussions and 40 books.

| Column | Meaning |
|---|---|
| `id` | Project ID |
| `title`, `publisher`, `published` | As shown by the source; empty if unknown |
| `category`, `topics` | Assigned by the project |
| `url` | Address that opened during the check |
| `link_checked` | Date of the check |

Two addresses were shortened for this repository by removing tracking or error parameters. They were not opened again.

**A listing is not a recommendation.** The check covered link, identity and topic, not whether the content is right. Only [the rule evidence](../rules/evidence.json) was read closely enough to support a rule. The catalogue contains no copies of the sources.

## Evidence index

[evidence-index.csv](evidence-index.csv) links the codes in the playbooks and the speed guide to publisher, page, section and check date. The column `gap` names what is not listed. Codes of the form `P5` are listed for On-page SEO only; in other playbooks such a label can mean a page or a step. Codes written `TS C2` mean the evidence point `pt-p3-TC2`. Codes starting with `pt-` are in [evidence.json](../rules/evidence.json). Codes such as `D1` or `CL1` are steps inside a playbook, not evidence.
