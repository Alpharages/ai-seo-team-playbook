> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Information retrieval: what was observed, what a provider documents, source provenance, benchmark comparability (v1)

**Status: v1, 25 December 2026, English. Two rules of this topic, `ir-observed-stage-recorded-apart` (v1, `evidence_supported`, platform `search`) and `ir-provider-documented-mechanism-scoped` (v1, `evidence_supported`, platform `search`), are active in the database's `approved_rules` since 25 December 2026 (on Codex's verdict). The result of the agent tests is not yet recorded here. Steps 3 (IR-PROV) and 4 (benchmark comparability) are checklist sections; they add no rule. This playbook gives steps of analysis and record only. It decides no edit to a site, no content change, no robots.txt or firewall change and no test in any product; every such thing is the owner's own act, by the owner's separate permission.**

The things below are the **team checklist**, not any provider's requirements; in a report, call them by that name. Where a line rests on a page it names the publisher and gives the finding code; everything else is the team's method.

Evidence: `page-evidence-1.md` (IR1–IR80). Limits that travel with every use of that evidence:
- **Publisher and product scope.** Google's pages (P1, P2, P4, P5, P6) speak for the Google feature each names. OpenAI's help page (P8) speaks for **ChatGPT only**. Perplexity's page (P9) speaks for **Perplexity only**. The patent record (P11), the PyTerrier page (P12) and the papers (P13–P16) are not statements about any live product. Nothing is carried from one to another.
- **Signed-in browser** for Google pages; a signed-out read was not tested.
- **Page 3 did not open.** The address `…/appearance/ai-features` redirected to the page 5 document (IR19). Page 3's own answers, including brief question 20, are **open**. From page 5 only the one "Query fan-out" list item was recorded (IR28–IR31).
- **Partial reads.** Patent: description not read (brief questions 61 and 62 partial; IR57, IR58). WebCiteS: PDF pages 1, 2, 4–8 of 20. LimRank: PDF page 4 of 15 and two appendix paragraphs. BEIR and InfoGain-RAG: abstract page only.
- **PDF table figures** (IR68, IR69, IR74) were read from a text layer by row label and column position and not checked against a rendered page. Verify row, column and footnote before relying on any of them; this playbook uses none of them in a numeric comparison.
- **OpenAI's page shows only "Updated: yesterday"**; no absolute date.
- A silence finding covers only the text it says it covers. "Not found documented" always means: not found on the page that was read, on that date, within those limits. It never means "not used".
- Links on the pages were recorded, not followed. No search, prompt or test was run in any product.

## Team checklist

0. **Look up rules by ID.** Look up each rule named below in both `approved_rules` and `experiment_rules`. Report any ID that is not found as a "missing ID", and a lookup that could not be run as a "lookup failure"; in either case do not take this file's wording in place of the rule. Both rules of this topic are expected at version 1 in `approved_rules`; check both views. If one of those rows is unexpectedly absent, report it as a missing row, separately from a lookup failure.

1. **D1 · What was observed?** · `ir-observed-stage-recorded-apart` (v1)
   - **Nine categories of observation, the team's own; no order prescribed; record only what applies:** (1) crawler request · (2) successful response · (3) indexing **or** eligibility, on two separate lines · (4) query-time retrieval · (5) ranking or reranking · (6) visible answer · (7) visible citation or link · (8) support for a claim · (9) actual visit. No checked page publishes this list, and no product is assumed to run all of it.
   - **Evidence status, one line per applicable category:** **observed**, with the artefact that shows it / **absent within this capture**, only when the capture is complete for that part, and the part is named / **unknown**, when nothing or only partial material was supplied. One artefact may directly show several categories (a log line with a status shows a request and a response). A complete capture shows absence within that capture only; missing or partial material leaves the broader fact unknown. One category never fills in another. Categories that do not apply are left out.
   - **Request is not response.** A log line shows a request, and a response only if it shows the status. Neither shows indexing, retrieval or use in an answer. **A crawler log with no answer evidence says nothing about any answer.**
   - **A user-agent string alone does not authenticate a crawler.** Record it as claimed; identity "unverified" until checked by the provider's own published method. Perplexity's page (Perplexity only): two agents, PerplexityBot and Perplexity-User, with different stated purposes (IR46); the strings are given as examples (IR45); the page suggests to "combine both User-Agent string matching and IP address verification" when configuring a firewall (IR49; presented as configuration, not as a stated test of authenticity; reverse DNS not found documented). Perplexity-User: "it might visit a web page" when users ask a question (IR47) and "generally ignores robots.txt rules" since a user requested the fetch (IR48). Nothing was read for other crawlers.
   - **Indexing and eligibility are two entries.** Google's page (Google Search): "Google Search works in three stages, and not all pages make it through each stage:" (IR14); crawling, indexing and serving are not guaranteed (IR15); a page can be reported as indexed and not appear in results (IR17). Use `tech-index-eligibility-minimum` and the indexing playbook for evidence about one URL.
   - **Eligibility is not selection.** Google's page 4 (Search generative AI features): only pages that are indexed, eligible to be shown in Search with a snippet, and meeting the technical requirements can be shown as supporting links (IR27, paraphrased; the limiting word "Only" opens the sentence and is recorded in the finding's Exceptions line). These are **necessary for eligibility; they do not ensure selection.** The statement belongs to page 4. It is not page 3's answer.
   - **These captures do not establish the underlying retrieval or ranking for one answer.** A displayed order of results or links can itself be observed, and is recorded as displayed. Google describes retrieval and ranking in general words (IR16; IR20 for generative features; snippet step stated for AI Overviews on web searches, IR26). OpenAI (ChatGPT only): "ChatGPT ranks search results using multiple factors", followed by "Placement is not guaranteed." (IR42). Perplexity: how pages are chosen, ordered or cited is not found documented on the checked page (IR50). **Do not explain why one page was or was not chosen.**
   - **A link shown is not always a citation.** OpenAI's page (ChatGPT only): the sources view shows "the cited sources and other relevant links" (IR42). Mark each link: citation attached to this sentence / supporting link, not attached to a sentence / link shown, role unknown / related link, **only where the capture labels it so**. A supporting link is not silently upgraded to a citation of a sentence.
   - **A citation is not support.** Compare the exact sentence with the supplied source text only, naming the part supplied: supported by the supplied text / **not found in the supplied text** / source text not supplied. Providers state aims and limits, not a guarantee for one answer: Google "continuously tests and improves these features to ensure that linked sources accurately support the generated text" and describes what happens "When inaccuracies or misattributions are identified" (IR24; checks in IR23); OpenAI: "Search results and citations can be incomplete, outdated, or incorrect." (IR44).
   - **Neither a citation nor support is a visit.** Visits come only from the site's own data: `gsc-check-generative-ai-report`, `gsc-clicks-and-analytics-sessions-differ`. **Clicks** (a search tool's count), **measured sessions** (an analytics tool's count) and **attributed visits** (sessions assigned to a source) are three separate records. **A bot request is not a human visit.**
   - **Three distinctions:** an unnamed product does not erase an observable citation (record it, "product not named"); absence from one complete captured answer is absence within that capture only, and a missing or partial capture is not absence; a user-agent string alone authenticates nothing.

2. **D2 · Which mechanism does the named provider document?** · `ir-provider-documented-mechanism-scoped` (v1)
   - A separate question from step 1. It can be answered with no session at all, and it never shows what happened in one.
   - **Google, "Search generative AI features (such as AI Overviews and AI Mode)" (IR26):** "the model may also run one or more related searches (also known as "query fan-out") across the Google Search index" (IR22). Keep "may also" and "one or more". No fixed count of searches, sources, links or checks is documented on that page (IR25).
   - **Google's definition, used for the definition and the example only (page 5, one list item):** "Query fan-out: A set of concurrent, related queries generated by the model to request more information" (IR28); one example with three related queries, introduced by "For example" and "might include" (IR29: the example's count is three, as an example); no fixed count documented in that part (IR30); no product or feature named in that part (IR31).
   - **OpenAI, ChatGPT only — three separately qualified statements (IR39, IR40):** "ChatGPT may search the web automatically when your question would benefit from current information."; "ChatGPT search sometimes partners with other search providers." (IR43) and, when it does, "ChatGPT search typically rewrites your query into one or more targeted queries"; "After reviewing the initial results, ChatGPT search may send additional, more specific queries". Also: [in our words: with Memory on, ChatGPT may use relevant remembered details about the user when it rewrites a query] No fixed count documented on that page (IR41). The finding's Exceptions line records that the page does not use the term "fan-out" (IR40).
   - **Perplexity:** no page on query handling was read. "Not documented in the checked evidence."
   - **Not supported by the checked provider documentation, for any product:** a fixed count (none is documented; "one or more" and the example's three stay as written); a mechanism that is mandatory or runs for every query; a list of the queries actually run; a transfer of one product's wording to another; a content instruction derived from the mechanism.
   - **Three kinds of query list, kept apart:** a list **displayed by the product itself in that session** (an observation; step 1) · a **vendor or tool export** · a **proposed list**. A vendor or tool export is recorded as tool output: maker, date, the method as supplied, any validation as supplied (or "none supplied"), each on its own line, and "not established by the checked provider documentation". It is neither accepted nor called false.
   - **A displayed list can be counted as displayed.** That count does not prove the total number of searches executed.
   - The two Google passages are one publisher on one idea: one line of support, not two.

3. **D3 · IR-PROV · Source provenance checklist (shared)** — checklist, no rule
   - For any claim about how a search or answer product works, record six fields apart:
     1. **Claimed source type** (documentation / help page / announcement / historical paper / research paper or preprint / patent application / granted patent / vendor or practitioner account / talk / library documentation / alleged leak / not stated). Kept as claimed even when the document is missing.
     2. **Inspected source** (document, identifier, maker, who read it, when, how much). If none: "not supplied; identity and contents unverified".
     3. **Publication status**, as the source shows it. **Patent application and patent grant are two labels with their own identifiers and dates; never merged.**
     4. **Exact claim**, in the source's words with its qualifiers, apart from any reading built on it.
     5. **Deployment evidence**: an inspected first-party statement that a named live product uses it, or "none inspected", or "not found in the parts read".
     6. **Current scope**: product, feature, version, market, date; or "none: research system" / "none: method claimed".
   - **No global inference of use or of non-use.** A patent, paper, talk or leak does not show a product uses a method; age, or absence from a documentation page, does not show it does not.
   - No weight or "most important factor" from any source type; no prescription from a mechanism description; no current formula from a historical paper; two things are not equated because they share a name.
   - **Worked entries (this evidence):**
     - **Patent US11354342B2** (patent record, read in parts): title "Contextual estimation of link information gain" (IR52); the record lists an application publication and a later grant as separate documents (IR53, IR54); abstract and claim 1 describe a score for a document relative to what was previously presented to the same user, in claim 1 by an automated assistant (IR55, IR56). Unit scored and product use: **partial** (IR57, IR58; description not read). **No deployment inference, in either direction.**
     - **InfoGain-RAG paper** (abstract only): a differently defined measure, "Document Information Gain", in a retrieval-augmented generation setting (IR79, IR80). Not the patent.
     - **Row n1674** (a vendor article that speaks of a patent, no number given): **unresolved**. Not inspected, not matched to the patent, not used.
     - **Ranking systems guide** (Google Search): "information gain" 0 occurrences, "patent" 1, in the PageRank entry (IR13, IR6). Page-scoped silence; supports neither "used" nor "not used". PageRank is described in general words as still part of the core systems (IR5); no formula or weight (IR10).
     - **Named language systems** (IR1, IR4, IR7, IR8, IR11): only what each one- or two-sentence entry says; the guide covers "some" systems (IR9). Wording advice to site owners: not found documented (IR12).

4. **D4 · Are two benchmark results comparable?** — checklist, no rule
   - **Six fields per result:** metric · cutoff · scale · denominator (queries, test-set size, or what a rate is a share of) · evaluation setup (collection or dataset and version, candidate set, first-stage retriever, zero-shot or trained, settings) · baseline provenance (run by the authors, or copied from where).
   - **Three outcomes, never forced:** **comparable** (all six match, normally two rows of one table from one setup) · **incompatible** (a named field is known to differ) · **comparability unknown** (a field is not given or cannot be matched, and none is known to differ). **A known incompatibility takes precedence over missing fields:** if one field is known to differ, the result is incompatible, and the missing fields are still listed as unknown.
   - A comparable within-study result is kept as what that study reports on that collection. It is not a statement about a live product or another collection.
   - **Documented examples of each field (other publishers; research, not products):**
     - PyTerrier page: collection and topics named, no version number (IR59); measures map, P_10, P_20, ndcg_cut_20 (IR60); rows as printed (IR61); default settings stated (IR62); no significance test, interval or number of runs (IR63); nothing claimed beyond this collection (IR64). Two rows of one table here share a setup.
     - LimRank, Table 2: "All methods rerank the top-100 documents retrieved by BM25." and "Results for BM25, RankZephyr-7B, RankGPT4, and RankR1 are copied from Rank-R1." (IR71). **Copied baselines are copied; say so.** The caption's names and the row labels differ ("RankGPT4" / "RankGPT", "RankR1" / "Rank-R1", "BM25" / "BM25s"), the caption does not say which row each means, and the source of the other rows was not found in the part read (IR72). Measure nDCG@10, no unit or scale note (IR73). **No numeric comparison is made from row mappings that are not verified** (IR74 figures are flagged).
     - WebCiteS: citation precision and recall have different denominators (IR66); scoring is automatic, with a stated agreement figure (IR67). Figures flagged (IR68, IR69).
     - BEIR abstract: "re-ranking and late-interaction-based models on average achieve the best zero-shot performances, however, at high computational costs." (IR77). **An average across a benchmark, in an abstract. It establishes no universal winner** (IR78: "best on every dataset" is not stated).
   - A benchmark result offered as the reason for a change to a site: look up `exp-published-test-is-a-hypothesis` first. Whether that rule extends to offline research is a team judgment, recorded as such.

5. **Report.** With every result: the publisher and page with its date, the product it speaks for, the finding code, what was observed and by which artefact, what is unknown, and whatever is the "team's method" under that name. Observation (step 1), documented mechanism (step 2), provenance (step 3) and comparability (step 4) on separate lines. A proposal only.

## What stays unknown

- **What page 3 (`…/appearance/ai-features`) says**, including brief questions 16, 17, 20, 21, 22. The address redirected.
- **The underlying retrieval and ranking behind one answer.** Not established by a capture, and not documented at that level on any checked page. A displayed order is only what was displayed.
- **How many searches or sources any product uses.** No fixed count documented on the checked pages (IR25, IR30, IR41).
- **Whether a tool's list of queries matches what a product ran.** Not established by the checked provider documentation.
- **How to authenticate crawlers other than by Perplexity's suggestion for its own agents.** Not read.
- **Evidence for a successful response and for a visit.** Not part of this round; existing rules apply.
- **Whether the patent's method is used in any product; what its description says.** Partial read.
- **Which patent row n1674's article means.** Unresolved.
- **Whether the PDF table figures are in the right row and column.** Not verified against a rendered page.
- **Which LimRank rows were copied and which were run by the authors**, beyond the caption's four names.
- **Whether any Google page reads differently when signed out.** Not tested.

## Existing rules reused (present in other topics' rule files; look each up by ID before use)

`tech-index-eligibility-minimum` · `gsc-check-generative-ai-report` · `gsc-clicks-and-analytics-sessions-differ` · `exp-published-test-is-a-hypothesis`

The writer of this file did not check the database. Resolve the applicable version and view at use time; step 0 applies.

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://aclanthology.org/2024.acl-long.806.pdf>: IR66–69
- <https://aclanthology.org/2025.emnlp-main.1041.pdf>: IR71–74
- <https://aclanthology.org/2025.emnlp-main.365>: IR79–80
- <https://arxiv.org/abs/2104.08663>: IR77–78
- <https://developers.google.com/search/docs/appearance/ai-features>: IR19
- <https://developers.google.com/search/docs/fundamentals/ai-optimization-guide>: IR28–31
- <https://developers.google.com/search/docs/fundamentals/gen-ai-attribution-factuality>: IR20, IR22–27
- <https://developers.google.com/search/docs/fundamentals/how-search-works>: IR14–17
- <https://developers.google.com/search/docs/ranking/ranking-systems-guide>: IR1, IR4–13
- <https://docs.perplexity.ai/docs/resources/perplexity-crawlers>: IR45–50
- <https://help.openai.com/en/articles/9237897-searching-the-web-with-chatgpt>: IR39–44
- <https://patents.google.com/patent/US11354342B2/en>: IR52–58
- <https://pyterrier.readthedocs.io/en/stable/experiments/Robust04.html>: IR59–64

Pages behind the rules named above:

- <https://developers.google.com/search/docs/crawling-indexing/block-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/mobile/mobile-sites-mobile-first-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/website-testing>
- <https://developers.google.com/search/docs/essentials/technical>
- <https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops>
- <https://ipullrank.com/why-google-search-console-google-analytics-data-never-matches>
- <https://support.google.com/webmasters/answer/16984139>
- <https://support.google.com/webmasters/answer/17011259>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
