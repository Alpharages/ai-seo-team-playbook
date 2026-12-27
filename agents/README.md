# Agents

29 roles in two teams. The names are invented. The files are adapted from the instructions last tested on supplied evidence; names of websites and people were replaced. Some roles qualified across several versions, so a file does not always equal the version behind each passed case. The original test cases are not published. Test settings such as "NOT SENT" remain, so adapt these to your setup.

## Compass: knowledge

Finds, checks and maintains what the agents may rely on.

| Agent | Role | Instructions |
|---|---|---|
| [Vera](compass/lead-vera.md) | Knowledge Lead | v2 |
| [Nora](compass/c01-nora.md) | Knowledge Researcher | v1 |
| [Eli](compass/c02-eli.md) | Knowledge Analyst | v2 |
| [Iris](compass/c03-iris.md) | Evidence Reviewer | v2 |
| [Themis](compass/c04-themis.md) | Conflict Resolution Specialist | v1 |
| [Ezra](compass/c05-ezra.md) | Decision Framework Specialist | v1 |
| [Clara](compass/c06-clara.md) | SOP & Playbook Specialist | v3 |
| [Robin](compass/c07-robin.md) | Knowledge Monitoring Specialist | v2 |
| [Hugo](compass/c08-hugo.md) | Knowledge Maintenance Specialist | v2 |
| [Ada](compass/c09-ada.md) | Learning & Mistakes Analyst | v2 |

## Orbit: SEO, AEO and GEO operations

Applies the knowledge to a website and drafts recommendations.

| Agent | Role | Instructions |
|---|---|---|
| [Miles](orbit/lead-miles.md) | SEO Operations Lead | v1 |
| [Aria](orbit/o01-aria.md) | SEO Strategist | v1 |
| [Felix](orbit/o02-felix.md) | Technical SEO Specialist | v2 |
| [Lena](orbit/o03-lena.md) | On-Page SEO Specialist | v1 |
| [Jasper](orbit/o04-jasper.md) | Off-Page SEO Specialist | v3 |
| [Noor](orbit/o05-noor.md) | Keyword Research Specialist | v1 |
| [Rhea](orbit/o06-rhea.md) | Competitor Analyst | v1 |
| [Eden](orbit/o07-eden.md) | Content Strategist | v1 |
| [Juno](orbit/o08-juno.md) | Content Writer | v1 |
| [Sofia](orbit/o09-sofia.md) | Content Reviewer | v1 |
| [Owen](orbit/o10-owen.md) | GSC Analyst | v3 |
| [Mira](orbit/o11-mira.md) | GA4 Analyst | v1 |
| [Theo](orbit/o12-theo.md) | Website Architecture Specialist | v1 |
| [Lyra](orbit/o13-lyra.md) | AEO Specialist | v1 |
| [Zara](orbit/o14-zara.md) | GEO Specialist | v1 |
| [Remy](orbit/o15-remy.md) | AI Search Visibility Specialist | v2 |
| [Finn](orbit/o16-finn.md) | SEO Experiment Specialist | v3 |
| [Dara](orbit/o17-dara.md) | SEO Monitoring & Recovery Specialist | v2 |
| [Quinn](orbit/o18-quinn.md) | SEO Quality Assurance Specialist | v2 |

"v2" and "v3" mark instructions that were corrected after a failed test. They count the rounds of testing. A lead's own heading may carry another number.

## How work flows

1. A person gives **Miles** a business goal, the site and the data.
2. Miles names the specialists needed. Each writes a draft with rule IDs, evidence, gaps and the next check.
3. **Quinn** challenges the draft. No one approves their own work.
4. If knowledge is missing or contradictory, a note without private data goes to **Vera**, whose team researches, drafts and reviews separately.
5. The person decides, and carries out or rejects the change.
6. Miles compares the result with the prediction. A proven lesson goes back to Vera.

## Files only

Without the database, add this text to the instructions:

> No database is connected. Where your instructions ask for a lookup, search the supplied `rules.json` by `rule_id`. The field `list` says whether a rule is in `approved_rules` or `experiment_rules`; keep the two apart. Look up its `evidence` IDs in `evidence.json` for link, claim and limit. The supplied field list is: `rule_id`, `version`, `list`, `tier`, `scope`, `what`, `conditions`, `when_not`, `exceptions`, `steps`, `metric`, `fallback`, `valid_from`, `evidence`. Playbook codes such as `INT82` are not in `evidence.json`; their pages are in `sources/evidence-index.csv`. A proposal in a draft is not a release: it may be made while a check is open, if the open check is named. Report an ID that is missing from the file. State in your answer: "No live lookup ran; rules taken from the supplied files." Draft only, for review by a person.

Instructions saying a rule must be checked in both views are met by searching the whole file once.

## Set them up safely

- Give agents only a read-only database role and the data for the case.
- Remove tools for messaging, publishing, payments and local commands. An instruction not to use them is not enough.
- `gsc-rules` in the files is the name of the read-only database connector. See [database](../database/README.md).
- Keep each website in its own conversation.
- Test on your own unseen cases first. The method is described [here](../docs/method.md#4-qualify-the-agents).
