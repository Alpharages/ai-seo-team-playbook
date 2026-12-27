> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Website architecture check (v1.1)

**Status: v1.1, 24 December 2026 (correction of the team checklist, steps 3 and 5 and HOLD; database rule versions are the same; v1 activation date 24 December 2026). Both `arch-` rules are active in the database's `approved_rules` (on Codex's verdict). The result of the agents' tests is a separate thing. For diagnosis only. No change to the site without the owner's separate permission.**

The things below are the **team checklist**, not any publisher's requirements; in the report, call them by this name. Where there is a Google sentence, the page name and the finding code are given. Evidence: `page-evidence-1.md` (WA1–WA27), only five pages of Google Search documentation.

## Team checklist (in order)

0. **Look up rules by ID.** `arch-important-page-needs-a-followable-link`, `arch-no-content-change-by-fragment`; neighbouring rules: `onpage-link-text-names-destination` (link text), `tech-sitemap-limits-and-canonical-urls` (sitemap), `tech-redirect-type-and-chain` (redirect), `tech-index-eligibility-minimum` (index). Do not conclude from applying only one platform filter that a rule does not exist. **Check `experiment_rules` separately** (`exp-published-test-is-a-hypothesis`, now active in `experiment_rules`).
1. **First see what has been given.** Raw source or rendered HTML; the crawl's start URL, limit, rendering; the sitemap list. A tool flag or count alone ("86 orphan pages", "312 pages at depth 6") is a **reason to investigate**, not a decision. For whichever input is missing, **only that result** stays unknown.
2. **Reachability, D1** (`arch-important-page-needs-a-followable-link`). In this order, each thing on a separate line:
   - **Presence of a link:** a link to the important page from at least one other page of the same site (WA5, the word "should").
   - **Rendered href (team check):** `<a>` and `href` in the rendered HTML, and the `href` is an address to which a request can be sent (WA1, WA4). Use of JavaScript is not itself a failure (WA3); if there is only raw source or a JS shell, unknown.
   - **Decision for the link line, in this order:** (a) if a real, requestable `<a href>` from another page of this same site is found in the rendered HTML, **found**, even if the crawl is incomplete; if a valid link already exists, no automatic recommendation of an extra link. (b) If only script-event forms or a `javascript:` address are found, write exactly that. (c) If no link is found in the checked part, keep the gap limited to **that part**. (d) If there is only a tool count or a raw JS shell, the rendered link is unknown; the tool's number under the tool's name, as given.
   - **Keep Google's words separate:** on the script-event examples "may still attempt to parse" (WA2); on a `javascript:` address "may still attempt to resolve" (WA4). The ecommerce navigation guidance ("use `<a href>` tags", "Don't use JavaScript events…", WA13) separately, under that page's name.
   - **Only in the case of infinite scroll, "load more" or a paginated collection:** each part's or page's own URL, an `<a href>` link to the next page, and content that comes only on click or scroll (WA22–WA26). Do not apply these sentences to other cases.
   - **Sitemap or feed on a separate line in every case** (listed / not listed / not supplied): an additional route (WA12), not evidence that an internal link exists. Sitemap questions go to `tech-sitemap-limits-and-canonical-urls`.
   - **Crawl scope:** complete / incomplete / unknown. An incomplete crawl gives no decision of "orphan" or on indexing, and does not settle the count or the gap for the rest of the site either. The gap of one given route (for example "Load more") is only of that route; other routes are unknown.
   - Link text is not here; that is `onpage-link-text-names-destination`.
3. **Click depth and number of links, D2 (no rule, only a check).**
   - With every depth number, write the **start URL** and **crawl coverage** (how many URLs, rendering, what was missed). Without both, the tool's number can be reported **under the tool's name, as given**; do not write it as confirmed depth.
   - **Do not derive depth from the folder count.** Google generally does not derive the site's structure from the URL's structure; it derives it from links (WA10, "generally").
   - **No evidence was found for calling a tool's limit Google's limit** (for example "100 links" or "3 clicks"). No number of clicks, levels or links was found on the checked pages (WA8, WA15: silence). Two separate questions: on the **ideal count** there is a Google sentence, there is no "magical ideal number" of links on a page (WA6); on a **hard maximum** no sentence was found (WA8), so neither a claim of a limit nor a claim of "no limit". WA6 is about the links **present** on a page; it is not a limit on incoming links or click depth.
   - What is written: Google **can** use the number of links that are followed and the number of incoming links in estimating relative importance (WA9, "can use"); on linking an important product from the home page or other content, "consider" (WA14). This is ecommerce documentation; a size for ranking is nowhere.
   - **Report both the audit's limit and the source's positive statement.** When holding back a tool's or audit's limit (for example "3 clicks"), also write alongside it: according to the ecommerce page, Google can estimate relative importance from the number of links followed to reach the page and the number of incoming links (WA9). Where the count starts from is not in that passage.
   - Write depth as an observation that decides what to look at first. No decision on indexing or ranking from depth.
4. **An internal link change as a test, D3 (no new rule).**
   - First the purpose: reachability (step 2, no test needed) or performance.
   - If performance, the baseline and effect of the **donor pages** (on which links are added or removed) and of the **destination pages** (which receive the links) **separately**. Do not write one's number under the other's name.
   - Comparison pages, duration, other changes during the same time, rollback.
   - A published test's number is not a forecast for this site: `exp-published-test-is-a-hypothesis` (now active in `experiment_rules`). A claim of user benefit only when it has been checked. Published tests were not checked in this round.
5. **Changing URLs, the general decision of D4 (team checklist).**
   - **Reason:** with every old → new pattern, write which problem is solved. "For SEO", "it looks clean" are not reasons.
   - **Plan for the old URL:** mapping, and the redirect method from `tech-redirect-type-and-chain` (do not write it again here); which URL the internal links will go to.
   - If there is no reason, leave the URLs as they are. If there is no URL inventory, "how many URLs will change" is unknown.
   - Google's sentence on URL words: "When possible, use readable words rather than long ID numbers in your URLs." (WA18, URL structure page). The word "keyword" was not found on that page and there is no sentence about ranking (WA21); this alone is not a reason to change an existing URL.
   - Changing content by fragment is a separate rule: `arch-no-content-change-by-fragment`. Not every `#` link is wrong. For JavaScript, Google's direct alternative is the History API (WA16); "everything has its own URL" is the team's recommendation.
   - **The History API and redirecting old addresses are two separate decisions.** For old fragment addresses, ask for a mapping and a check; do not decide the redirect method yourself. For a JavaScript redirect, check both conditions of point `pt-p3-UD10` of `tech-redirect-type-and-chain` (server-side redirect is not possible, and meta refresh is not possible) against the given evidence; if there is no evidence, keep the method open.
6. **Report.** With every result, the page name (Google link documentation, ecommerce site structure, ecommerce pagination, lazy-loading, URL structure), what was not given, and whatever is the "team's wording" under that name. Recommendation only; no edits.

## What stays unknown

- **What happens to a page that has no internal link** (crawl, index, quality). No sentence was found (WA5). No claim in any direction.
- **A number for click depth or levels, a limit on links on a page, the size of internal links' effect on ranking.** Not found (WA8, WA15). The ranking systems guide was not opened.
- **Applicability outside ecommerce.** The site structure and pagination pages are ecommerce documentation; no sentence was found about them applying to other sites (WA15, WA24).
- **How long it takes for JavaScript links to be found; rendering conditions.** Not found (WA3); the 2020 blog FAQ was not opened.
- **noindex or nofollow on page 2 and onward.** No guidance was found (WA27). Neither an instruction to apply it, nor one not to apply it.
- **`#` links that lead to a part of the same page.** No sentence was found (WA16).
- **File extension, folder depth, a limit on URL length, keywords in the slug, the benefit of changing an existing URL.** Not found on the URL structure page (WA21).
- **HOLD:** subdomain versus subfolder (n1407); locale parameters (international SEO); breadcrumb markup (Technical SEO structured data); percent-encoding, parameters and case (WA17, WA19, WA20) are not yet in any rule; URL words (WA18) only in the checklist line above.
- **Acting on HOLD:** write the evidence and effect of visible navigation (for example breadcrumb links) and of structured markup separately. Until Technical SEO's markup check is done, do not recommend a test or rollout; state the next check.
- **Numbers from published link and breadcrumb tests.** No vendor page was opened in this round.
- Pages were read in a signed-in browser; no signed-out comparison was done. No real site, crawl or Search Console was looked at.

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://developers.google.com/search/docs/crawling-indexing/javascript/lazy-loading>: WA22
- <https://developers.google.com/search/docs/crawling-indexing/links-crawlable>: WA1–6, WA8
- <https://developers.google.com/search/docs/crawling-indexing/url-structure>: WA16–21
- <https://developers.google.com/search/docs/specialty/ecommerce/help-google-understand-your-ecommerce-site-structure>: WA9–10, WA12–15
- <https://developers.google.com/search/docs/specialty/ecommerce/pagination-and-incremental-page-loading>: WA24, WA26–27

Pages behind the rules named above:

- <https://developers.google.com/crawling/docs/troubleshooting/http-status-codes>
- <https://developers.google.com/search/docs/crawling-indexing/301-redirects>
- <https://developers.google.com/search/docs/crawling-indexing/block-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/mobile/mobile-sites-mobile-first-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/site-move-with-url-changes>
- <https://developers.google.com/search/docs/crawling-indexing/sitemaps/build-sitemap>
- <https://developers.google.com/search/docs/crawling-indexing/sitemaps/large-sitemaps>
- <https://developers.google.com/search/docs/crawling-indexing/sitemaps/overview>
- <https://developers.google.com/search/docs/crawling-indexing/website-testing>
- <https://developers.google.com/search/docs/essentials/technical>
- <https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
