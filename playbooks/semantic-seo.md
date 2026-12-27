> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Semantic SEO: wording differences, entity and relationship claims, tool or patent claims (v1)

**Status: v1 team checklist, 25 December 2026, English. Reuse-only: it adds no rule of its own and relies on rules that belong to other topics, each looked up by ID (step 0). The playbook gives steps of analysis and record only. It decides no edit, rewrite, merge, redirect, markup change or submission; every such thing is the owner's own act, by the owner's separate permission. No agent edits a site.**

The steps below are the **team checklist**, not Google's requirements; in a report, call them by that name. Three kinds of statement are kept apart everywhere:
- **publisher statement** — a passage in an evidence file, cited by its locator and limited to its own wording;
- **team check** — this team's procedure; no publisher prescribes it;
- **unresolved** — not read, not found, or not decided.

**SEM and IR codes are file locators.** Codes such as SEM7 or IR32 are locations in the team's evidence files (`semantic-seo/page-evidence-1.md` and `information-retrieval/page-evidence-1.md`). This round creates no SEM points. The Information retrieval topic has loaded 74 points into the database, and some of them group several findings; so **a finding code alone neither identifies a database row nor guarantees that a reader can access one.** Cite the codes as file locators, with the publisher, page and date. Do not report a code as looked up. Database reading stays restricted to the two reader views, `approved_rules` and `experiment_rules`, and rule ids are looked up there (step 0).

Evidence and its limits, which travel with every use:
- **SEM1–SEM28: Google, present documentation** — "Introduction to structured data markup in Google Search", last updated 2025-12-10, read 2026-12-25 (2026-12-24 UTC). Read in a browser that already held a Google session; a signed-out read was not tested.
- **SEM29–SEM54: Google, historical publication** — the blog post "Introducing the Knowledge Graph: things, not strings", dated May 16, 2012, no update note shown. It records what Google wrote on that date. It is not present guidance.
- **SEM55–SEM65: schema.org, vocabulary publisher (not Google)** — home page only. It covers the vocabulary only.
- **Shared read (Information retrieval):** IR4, IR6, IR12, IR13 (Google's guide to Search ranking systems; the page shows "last updated 2026-12-01") and IR32, IR33, IR34, IR37 (Google's How Search Works page on ranking results; no update date shown on the page). **Both were read on 2026-12-25 (2026-12-24 UTC)**, in a browser that held a Google session. The read date is the date of the check; it is not a page's publication or update date, and the two are never swapped. IR33 holds part of the "Keywords" box sentence and summarises its opening.
- **Omitted media:** no video was played and no text inside an image was read on any page. No link was followed; linked guideline pages, feature lists and guides were not opened.
- **How far the text was verified:** one researcher read the three Semantic SEO pages, then **reloaded all three and matched each of the 93 quoted Passage lines** against the live text. **Word counts and isolated words quoted in the researcher's notes do not have that assurance.** The reviewer matched the records without reopening the pages.
- **Counts and silences are local.** A word count or "not found documented" describes only the text of that page as read on that day. It supports no statement about what Google does or does not do.
- No vendor, agency or practitioner page was opened. No patent text was read in this topic.

## Team checklist

0. **Look up rules by ID.** Each rule named below belongs to another topic. Look it up by its ID in both `approved_rules` and `experiment_rules` before using it, and use the version found there. Keep two outcomes separate: an ID that the lookup ran for and did not find is a **"missing ID"**; a lookup that could not be run or returned an error is a **"lookup failure"**. Report whichever occurred, by name. **A failed lookup deletes no rule and no step:** the step stays in the answer, marked as resting on a rule that could not be confirmed. Do not take this file's wording in place of a rule.

1. **D1 · A wording difference (reuse; no new rule)**
   - **Record first (team check):** the query words as written; the page's words; where the query words came from (Search Console rows, a tool, a person); market, language, date.
   - **Intent record:** `intent-record-query-purposes-as-inference`. For a word that can name several things the record is **mixed or unknown, with the reason for either**; neither is the default, and competing interpretations stay open until something supplied decides between them.
   - **Task fit from the page's actual text:** `intent-page-task-fit-apart-from-volume`. Where several tasks are plausible, check the supplied text against each one separately. A clear fit for the supplied task is stated as a fit. No text supplied → fit not decided.
   - **Outcome, exactly one of four** (`content-gap-check-task-then-existing-pages`): **complete** (the supplied text completes the task); **partial** (it answers a stated part of the task: name the answered part and the missing part); **no answer found in the examined text** (the text was read and does not answer the task; say what was examined); **content not supplied** (no page text: nothing is said about coverage). Relevance to a task and full coverage of it are different: a text can clearly bear on the task and still be partial.
   - **Publisher statements, used together (IR32, IR33, IR34; Google's How Search Works page):** content that contains the same keywords as the query is called the most basic signal of relevance (IR34); a synonym system can find relevant documents that do not contain the exact words used (IR32); the page's own example is "change laptop brightness" against "adjust laptop brightness" (IR32), and **it stays an example**. Read together: **matching words can be relevant, and a synonym match is possible.** From this follows **neither a mandatory rewrite nor that two terms always serve the same task.**
   - **Publisher statements (Google's guide to Search ranking systems):** neural matching is described in one sentence as understanding representations of concepts in queries and pages (IR4). Advice to site owners on how to word content: not found documented on that page (IR12). "synonym", "stemming", "LSI", "latent", "embedding" each 0 times there (IR13). **These establish no compulsory vocabulary and no LSI quota**, and, being silences and counts, no exclusion either.
   - **Ambiguity.** On the How Search Works page a statement about a word with more than one meaning was not found (IR37); its "football" example concerns the **searcher's location** and is a different matter. The 2012 post's "Taj Mahal" passages (SEM49–SEM51) are **a historical example of ambiguity only**; they say nothing about what a page should do.
   - **Then, if at all:** an editorial proposal with its reason, offered as a judgement. Not a requirement; no promised result.
   - Related records: `gsc-query-rows-are-incomplete`, `gsc-impressions-are-not-demand` (where the query words came from); `onpage-link-text-names-destination` (link wording); `cannib-overlap-record-apart-from-combined-clicks` records an overlap between two URLs and authorizes no merge.

2. **D2 · An entity or relationship claim (checklist; no rule)**
   - **Five concepts, never merged:** a **real-world entity** (the thing itself); a **markup vocabulary** (schema.org terms a page can carry); the **Knowledge Graph**; a **rich result**; a **knowledge panel**. Say which one a claim is about, and do not attribute to a proposal a claim it does not make. Evidence about one is not evidence about another. **Ranking is a separate outcome**, not one of the five; treat a ranking claim on its own.
   - **A tool's list of "entities" or terms is a set of suggestions that need evidence.** Judge the page against the reader's task first; do not take a listed term's meaning or correct value from the list.
   - **Three pages from two publishers (Google: one present documentation page and one 2012 post; schema.org: one page), never merged:**
     - *Google, present documentation (SEM1–SEM28).* Possibilities and prerequisites, in the page's own qualifiers: adding structured data "can enable" rich results (SEM7); required properties are needed "to be eligible" (SEM9); more recommended properties "can make it more likely" (SEM10), though fewer complete and accurate ones matter more (SEM11); not following the guidelines "might be ineligible" (SEM12); feature guides explain how to become "eligible" (SEM13). Google's documentation is "definitive for Google Search behavior, rather than the schema.org documentation", and schema.org holds more than Google Search requires (SEM16, SEM17). Google "can make general use of the sameAs property" (SEM8): **a possible use; it establishes no identity.** Do not add structured data about information not visible to the user, "even if the information is accurate" (SEM23).
     - *Google, 2012 publication (SEM29–SEM54).* Describes the Knowledge Graph as a model of entities and their relationships (SEM30), with figures that carry "currently" in a 2012 post (SEM32). It speaks to the searcher; it has nothing addressed to site owners (SEM52), nothing on ranking or visits to websites (SEM53), and no "panel" or "box" by name (SEM54). Cite it only as what Google wrote in 2012.
     - *schema.org (SEM55–SEM65).* The vocabularies "cover entities, relationships between entities and actions" (SEM57). Vocabulary only: how a search engine treats pages using it is not found documented there (SEM63).
   - **Page-scoped silences, not rulings:** on Google's structured data page, "guarantee" 0 times (SEM14); ranking not stated (SEM15); knowledge panel, Knowledge Graph and "entity" not mentioned (SEM27, SEM28). **No promised display, no ranking change and no exclusion follows** from any of this.
   - **Structured data eligibility: "eligibility not assessed".** It is in the Technical SEO backlog and has not been reviewed there; nothing has been handed off. The passages above may be quoted with their qualifiers; they are not an assessment of any page.
   - **Naming (team check).** A shared name alone verifies no organization, no founder and no relationship. Keep the records separate for review. Whether they identify the same organization remains unknown.
   - **Two separate checks for each stated fact or relationship (team check):** (a) **factual support** — who says so, keeping an assertion apart from corroboration: a person's statement is an assertion; a supplied document corroborates a claim only if it independently supports that claim about the same subject; otherwise "source not supplied"; (b) **visibility** — is the information visible to the user on the page (SEM23). One does not answer the other: accurate information can be invisible, and visible information can be unsupported.

3. **D3 · A tool output or a patent offered as a writing requirement (reuse; no new rule)**
   - **Keep six questions apart; answer each on its own:** (1) editorial usefulness of the suggestion for the reader's task; (2) identity of any patent or paper cited; (3) deployment — whether a named live product uses it; (4) cluster-to-task fit; (5) any proposed merge; (6) any claimed uplift.
   - **Tool output.** Preserve the tool's numbers exactly as reported (score, term count, quota, competitor claim) with the tool's name and metric as supplied. **Scoring method: unknown unless supplied. Significance: unknown.** Do not guess a method, do not call the score a Google metric, and do not call a quota a spam violation from these facts. Suggested terms are candidates for step 1's check against the reader's task (`content-gap-check-task-then-existing-pages`; figures recorded per `content-priority-inputs-kept-apart`); give each a reasoned editorial judgement. A page's text does not by itself establish that a substance or method it could mention is suitable for a particular product or appliance; say so where it matters.
   - **Patent or paper: the shared source-provenance checklist IR-PROV** (team checklist; section "D3 · IR-PROV · Source provenance checklist (shared)" of `information-retrieval/playbook-information-retrieval-en.md`). Six fields, each recorded apart: claimed source type (kept as claimed even when the document is missing); inspected source, or "not supplied; identity and contents unverified"; publication status as the source shows it (a patent application and a patent grant are two labels); exact claim in the source's words; deployment evidence, or "none inspected"; current scope. **No inference of use, and none of non-use.** Never invent or supply a patent identifier that the supplied material does not contain.
   - **Clusters.** A cluster is one tool's grouping. Cluster-to-task fit needs a human check of the pages against the reader's tasks. **No page count follows from a cluster count, and no merge follows from a cluster.** `cannib-overlap-record-apart-from-combined-clicks` records overlap and comparisons for a named pair; it authorizes no merge.
   - **A result offered as justification** (a case study, a published uplift): keep the figure exactly as claimed and say whose claim it is; record the study's site, design, controls, baseline and attribution as supplied or as unknown. Look up `exp-published-test-is-a-hypothesis` by ID and apply it. A reported outcome alone does not establish a controlled comparison.
   - **Publisher statement on the ranking systems guide:** "information gain" 0 times; "patent" once, in the PageRank entry (IR13 with IR6). A page-scoped count; it supports neither "used" nor "not used".

4. **Editorial quality check (separate from steps 1–3).** The creator's own questions about originality and value to the reader, where the owner asks for them. This is an editorial check. It carries no score, no mechanism and no patent.

5. **Report.** For each statement give its kind (publisher statement with publisher, page, date and locator; team check; unresolved). Say what was supplied and what was not. Give editorial proposals as judgements with reasons. Promise no result.

## What stays unknown (explicit gaps)

- When a wording difference is a reason to edit: no publisher statement; team judgement on task fit only.
- How Google handles a word with several meanings today: not found on the pages read (IR37); the only passage is a 2012 example (SEM49–SEM51).
- What Google's present documentation says about the Knowledge Graph, entities or knowledge panels: no such page was read. The structured data page does not mention them (SEM27, SEM28).
- What the structured data guidelines, the feature list and the feature guides say: not opened (SEM12, SEM24, SEM26). Eligibility of any page: not assessed.
- What "general use" of sameAs is: not found documented (SEM8).
- Whether structured data affects ranking: not stated on the page read (SEM15); no ruling either way.
- Which patent the "information gain" vendor article (Phase 2 row n1674) means: **identity unresolved**. The patent behind row n1673: not read; the record gives a title only.
- Whether any tool's term list, score or cluster reflects anything a search product uses: no evidence in the files.
- The effect of any of these practices on any site: no test or measured case in the files.

## Later scope (not part of this round)

- Structured data eligibility: when a Technical SEO rule on it is active, step 2 will cross-reference it, and only for that rule's scope. Until then eligibility stays "not assessed".
- A present official page on the Knowledge Graph or knowledge panels will be read only when a specific claim requires it.

## Existing rules named (other topics' rule files; look each up by ID before use)

`intent-record-query-purposes-as-inference` · `intent-page-task-fit-apart-from-volume` · `content-gap-check-task-then-existing-pages` · `content-priority-inputs-kept-apart` · `cannib-overlap-record-apart-from-combined-clicks` · `exp-published-test-is-a-hypothesis` · `onpage-link-text-names-destination` · `gsc-query-rows-are-incomplete` · `gsc-impressions-are-not-demand`

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://blog.google/products-and-platforms/products/search/introducing-knowledge-graph-things-not>: SEM29–30, SEM32, SEM49, SEM51–54
- <https://developers.google.com/search/docs/appearance/structured-data/intro-structured-data>: SEM1, SEM7–17, SEM23–24, SEM26–28
- <https://developers.google.com/search/docs/ranking/ranking-systems-guide>: IR4, IR6, IR12–13
- <https://schema.org>: SEM55, SEM57, SEM63, SEM65
- <https://www.google.com/search/howsearchworks/how-search-works/ranking-results>: IR32–34, IR37

Pages behind the rules named above:

- <https://ahrefs.com/seo/glossary/short-tail-keywords>
- <https://developers.google.com/search/docs/crawling-indexing/links-crawlable>
- <https://developers.google.com/search/docs/crawling-indexing/website-testing>
- <https://developers.google.com/search/docs/essentials/spam-policies>
- <https://developers.google.com/search/docs/fundamentals/creating-helpful-content>
- <https://developers.google.com/search/docs/fundamentals/seo-starter-guide>
- <https://developers.google.com/search/docs/fundamentals/using-gen-ai-content>
- <https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops>
- <https://developers.google.com/search/docs/monitor-debug/trends-start>
- <https://support.google.com/google-ads/answer/7337243>
- <https://support.google.com/trends/answer/4365533>
- <https://support.google.com/webmasters/answer/17010575>
- <https://support.google.com/webmasters/answer/17011259>
- <https://support.google.com/webmasters/answer/17011364>
- <https://www.google.com/search/howsearchworks/how-search-works/ranking-results/>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
