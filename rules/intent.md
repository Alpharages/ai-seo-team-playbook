# Rules: Search intent

[All rules](README.md) · Generated from [rules.json](rules.json).

## intent-page-task-fit-apart-from-volume

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

When a given page is planned for, or judged against, a named query, write three things separately: the user's task, where on the page that task is answered, and what is missing. Then report three figures or findings separately without converting one into another: search volume (a tool's estimate), Search Console impressions (how often the site was shown), and task fit (whether this page lets the reader achieve the goal). Basis from Google's helpful-content page: its self-assessment questions ask whether a reader leaves having learned enough to help achieve their goal, with a satisfying experience, and without needing to search again for better information; it says content made primarily to attract search engine visits is not aligned with what its systems seek to reward. Applying those questions to one named query, and the caution that volume alone does not decide fit, are the team's reading: the page speaks of a topic and a reader's goal and does not mention search volume, keywords or queries.

**Use it when**

- A page (its content, not only its title or URL) and a query or a clearly stated task are supplied, and the question is whether the page should target or does serve that query or task.
- Or a target is being chosen or defended on search volume or Search Console impressions.

**Do not**

- Do not promise or forecast a ranking, traffic or conversion result from a good fit, in any size: Google's wording is designed to prioritize, seek to reward and probably on the right track, and no sentence promising a result was found.
- Do not say Google states that task fit outranks volume, or that Google tells site owners to ignore search volume: the checked page does not mention volume or keywords at all. The separation is the team's.
- Do not treat search volume or Search Console impressions as evidence that the page serves the query, and do not treat a good fit as evidence of demand. For impressions see gsc-impressions-are-not-demand.
- Do not judge fit from the title, URL or slug alone; if the page content is not supplied, fit is unknown.
- Do not present Google's questions as something Google measures or as ranking signals: they are self-assessment questions for the creator, and how Google assesses them was not found. The 'search again' question is for reviewing content: do not turn it into a measured activity of an individual visitor, an analytics metric or a ranking signal.
- Do not call a page poor because it does not serve one query; record which task it does serve (team's reading: fit is judged per task).
- Do not conclude that a page with a commercial call to action cannot serve an informational task, or the reverse: no checked passage says so. Record what the visitor can actually do on the page.
- Do not say that adding the query's words to the title or text makes the page fit: fit is about what the reader can complete (team's reading).
- Do not use the rater guidelines' terms or examples (for example a needs-met rating against a page-quality rating) as a source: the documents were not opened (HOLD). Do not present Google's own sentence about what those guidelines emphasize as the guidelines' text.
- Do not decide here whether two pages compete for the same query, and do not propose a merge, split or redirect: that belongs to the Cannibalization topic.
- Do not edit the page: report and propose only.

**Steps**

1. Settle which task fit is checked against, in this order. (a) If the user has stated the task clearly, check the supplied content against that task, even when no query is given. (b) Otherwise take the query and its intent record from intent-record-query-purposes-as-inference. If the record is 'mixed', check fit separately for each supplied possible purpose and report one fit result per purpose. (c) If the record is 'unknown', or a purpose has no basis at all (for example only a tool's label, with no query and no stated task), keep fit unknown for it and ask for the actual query or task; do not pick a purpose to check against.
2. Write the user's task in one line (what the person is trying to get done), marked 'stated by the user' or 'team's reading of the query'.
3. From the supplied page content, record where the page answers that task (which section or element), and separately what is missing for the task.
4. Ask Google's self-assessment questions for that purpose, labelled as the team applying them: would the reader leave having learned enough to help achieve their goal; would they need to search again for better information.
5. State fit as one of: completes the task (where), partly (what is missing), a different task (which task the page does serve), unknown (what was not supplied).
6. Report search volume and Search Console impressions in their own lines, with their source and date, as context only. Do not merge them into the fit result.
7. If a change is proposed, state it as a proposal with no promised result.

**Record:** Per page and per task or purpose checked: the user's task and its basis (stated by the user / team's reading of the query / no basis); where the page answers it; what is missing; fit (completes / partly / different task / unknown); search volume as reported by the tool (separate line); Search Console impressions (separate line); what was not supplied

**If something is missing:** If the page content is not supplied (only a title, URL, volume figure or impressions), report fit as unknown and ask for the page content; still report the volume and impressions that were supplied, in their own lines. Mixed and unknown are handled differently. If the purposes are mixed, check fit separately for each supplied possible purpose and give one result per purpose, without picking one. If the purpose is unknown, or a purpose has no basis at all (only a tool's label, query and task both missing), keep fit unknown and ask for the actual query or task. If the user has stated the task clearly, check the supplied content against that task even when no query is given.

**Sources:** [1](https://developers.google.com/search/docs/fundamentals/creating-helpful-content)

## intent-record-query-purposes-as-inference

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

When a query is given an intent label, or a label is asked for, write an intent record instead of a bare label: the query as written, the market, the language, the date, the possible purposes of the searcher, and what each purpose was inferred from. 'Mixed' and 'unknown' are acceptable answers. Basis from Google's public explainer: Google describes intent as something its own systems try to decipher from the words of the query, with hedged wording (may best match; many queries have a local intent), and says the weight of factors varies with the nature of the query, with freshness mattering more for current news topics. The passages support only that Google tries to understand the purpose of a query. The record fields (market, language, date, list of purposes), the handling of a tool's label, and the outcomes 'mixed' and 'unknown' are the team's reading and checklist, not a Google requirement.

**Use it when**

- A keyword or query list arrives with intent labels from a tool, a colleague or a client.
- Or the agent is asked to say what the intent of a query is, or to label queries.

**Do not**

- Do not present a tool's four categories (or any fixed list of intent types) as Google's classification or as a system Google requires: the checked Google page names no such types, only 'local intent'. That is a gap on one page, not a statement that Google has no classification elsewhere; the ranking systems guide and the rater guidelines were not opened.
- Do not say the opposite either: do not state that Google does not classify queries by type. The checked page is silent, and silence is not a ruling.
- Do not force a single label on a query that has several plausible purposes; write 'mixed' and list them. Do not invent a purpose when nothing supports one; write 'unknown'.
- Do not treat a tool's label as checked or as what Google has inferred: the checked page says nothing about keyword tools, and it does not say how anyone outside Google can read the intent its systems infer.
- Do not state the intent as a fact about the searcher. Google's own wording is that its systems try to decipher it; a label made by the team from the wording is at most that (team's reading).
- Do not derive a conversion rate, a difficulty, an authority requirement or a ranking forecast from a label. No checked passage supports any of these.
- Do not drop the date, market or language from the record. Team's reading of the passages: what fits a query can depend on place (many queries have a local intent) and on timing (current news topics, stories of the moment). The checked page does not say that a query's intent changes over time, so do not state that either.
- Do not apply the freshness passages to every query: Google's examples are current news topics, sports scores, company earnings and stories of the moment, set against dictionary definitions. For other queries, record the date and say that the role of timing is not known.
- Do not name the system behind Google's 'over 30% of searches' sentence or attach that figure to any named system, to BERT, or to the accuracy of any intent label: the page leaves the system unnamed.
- Do not cite the rater guidelines' examples or terminology for queries with several meanings: the documents were not opened (HOLD).
- Do not decide here whether query variants need one page or several, and do not propose a merge, split or redirect: that belongs to the Cannibalization topic.

**Steps**

1. Write the query exactly as given, with the market (country or region), the language and the date of the record; mark each of these 'not supplied' if it was not given.
2. List the plausible purposes of someone typing it. More than one is normal. Mark each purpose with its basis: wording only, result page supplied (with its date and location), or the site's own data supplied.
3. If a tool label came with the query, record it as 'tool label' with the tool's name, next to the team's record, not in place of it. Do not call it right or wrong without a basis.
4. State the outcome as one of: one likely purpose (with basis), mixed (list), unknown.
5. State what would change the record: a result page for that market and date, the site's own query data, or a different market, language or date.

**Record:** Per query: query text; market; language; date; purposes listed with basis (wording only / result page supplied / own data supplied); tool label if any, marked as tool label; outcome (one likely purpose / mixed / unknown)

**If something is missing:** If only the keyword or a tool label is supplied, with no result page, market, language or date, write the purposes as 'from wording only', mark the missing fields 'not supplied', and give 'mixed' or 'unknown' where the wording does not settle it. Ask for the market, the language and what the results for the query show; do not confirm the tool's label and do not build a page decision on it.

**Sources:** [1](https://www.google.com/search/howsearchworks/how-search-works/ranking-results/)
