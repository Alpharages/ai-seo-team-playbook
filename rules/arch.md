# Rules: Website architecture

[All rules](README.md) · Generated from [rules.json](rules.json).

## arch-important-page-needs-a-followable-link

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

For a page the owner says matters, check and report three things separately. (1) Does a link to it exist that can be followed: Google's link documentation says every page you care about should have a link from at least one other page on your site, that generally Google can only crawl a link that is an <a> element with an href attribute, that the URL in it should resolve into an actual web address Google's crawlers can send requests to, and that links inserted with JavaScript are also crawlable as long as they use that markup. Team's check, not a Google statement: look at the rendered HTML for an <a href> and at whether its address can be requested; the use of JavaScript is not by itself a failure. (2) Sitemap or feed, as a separate line: Google's ecommerce documentation names a sitemap or a Google Merchant Center feed as an additional route for finding products when it's not possible to link to all pages; it does not establish that an internal link exists. (3) Team wording, not a Google statement: record the extent of the crawl and whether rendered HTML was read, keep a followable link that was found as found whatever the coverage, keep an absence to the part that was examined, and do not conclude 'orphan' or any index status from an incomplete crawl.

**Use it when**

- Page source, rendered HTML, a list of internal links or a crawl export is supplied, and the question is whether Google can reach a page or a section through links.
- Or a tool report of 'orphan pages' or 'pages with no inlinks' is supplied and a conclusion is asked for.

**Do not**

- Do not judge the wording of a link here; that is onpage-link-text-names-destination. This rule is only about whether a link exists and can be followed.
- Do not restate sitemap rules and do not say a sitemap entry gets a page crawled or indexed; use tech-sitemap-limits-and-canonical-urls. Record the sitemap or feed as its own line: it is an additional route, and it neither replaces the link line nor shows that an internal link exists.
- Do not call a page an orphan, and do not say it has no internal links, when the crawl was partial, was not rendered, or its start URL and limits are unknown (team wording): say only that no link was found in the part examined, and name that part.
- Do not withdraw or weaken a followable link that was found because the crawl was partial: a real, requestable <a href> to the page from another page of the same site, seen in the supplied rendered HTML, stays found. Partial coverage decides nothing about counts or gaps in the rest of the site.
- Do not automatically propose adding more links when a correct followable link already exists.
- Do not report a link as absent from an empty tool count or from a raw JavaScript shell: the rendered link is then unknown.
- Do not decide that a page is or is not indexed from link data: the checked pages state no indexing outcome for a page with or without links. Index eligibility is tech-index-eligibility-minimum.
- Do not say a page without an internal link cannot be found, and do not say it will be found anyway: the link page says should and states no consequence, and the ecommerce page says only that Googlebot might not find such products by crawling alone.
- Do not say Google treats pages without internal links as low quality: no such sentence was found on the checked pages. That is a gap, not a ruling either way.
- Do not count a link from another site, or a sitemap entry, as the link Google's sentence describes: it names a link from at least one other page of the same site.
- Do not fail a link because JavaScript is involved: Google says links inserted with JavaScript are crawlable as long as they use the <a> with href markup. Judge the rendered HTML; with only the raw source, keep the line unknown.
- Do not count an element that works only through a script event (for example a span with onclick, or routerLink without href) as a followable link, and do not say Google never finds it: Google's label for these examples is 'Not recommended (but Google may still attempt to parse this)'.
- Do not count an href whose value is a javascript: address as a followable link, and do not say Google never follows it: for these examples Google's label is 'Not recommended (but Google may still attempt to resolve this)'. Keep the two labels apart; parse belongs to the first list and resolve to the second.
- Do not merge the ecommerce navigation guidance into the link page's sentences: 'use <a href> tags' and 'Don't use JavaScript events on other HTML DOM elements for navigation' are from Google's ecommerce site structure page and are quoted under that page's name, separately.
- Do not count a link that appears only after a button click or other user action as followable: Google's ecommerce pagination page says its crawlers don't click buttons and generally don't trigger JavaScript functions that require user actions.
- Do not apply the infinite-scroll and pagination sentences outside those cases: they are about content loaded in chunks and about the pages of a paginated collection.
- Do not derive an instruction to noindex page two and later, do not treat noindex on paginated pages as the same as nofollow, and do not say the opposite of either: the checked pages give no instruction on noindex or nofollow for page two and later.
- Do not forbid infinite scroll or 'load more': the checked pages describe how to make them reachable and forbid none.
- Do not state a click-depth limit, a maximum number of links, or any ranking or traffic effect of internal links: none was found on the checked pages. Depth and link-change questions go to the team playbook.
- Do not present the sentences from Google's ecommerce pages as stated for every kind of site: the pages do not say whether they apply beyond ecommerce. Name the page when quoting them.
- Do not edit the site: report and propose only.

**Exceptions**

- Google: links inserted into a page dynamically with JavaScript are also crawlable, as long as they use the <a> with href markup.
- From an Exceptions line of the evidence record, not a quoted passage: Google's Recommended list includes an <a> that has an href and also an onclick; an href with a script handler beside it still counts as a link with href.

**Steps**

1. Write down what was supplied: raw source or rendered HTML; for a crawl, its start URL, URL limit, whether JavaScript was rendered and what was excluded; whether a sitemap or feed list was supplied.
2. For the page in question, list the links to it from other pages of the same site found in that data, each with its markup and the page it sits on.
3. Per link, on the rendered HTML: is it an <a> with an href, and is the href an address that can be requested (not a javascript: value)? This look at the rendered HTML is the team's check. Mark: followable; script-event form (<a> without href, or another element with a script event; Google's list: not recommended, may still attempt to parse); javascript: address in the href (Google's list: not recommended, may still attempt to resolve); no link element.
4. If links are inserted by script and only raw source was supplied, keep the result unknown and ask for the rendered HTML. Do not mark it failed.
5. Only if the route to the page is infinite scroll, 'load more' or a paginated collection, check that route on its own: does each chunk or page have its own URL, is there an <a href> link from each page to the following one, and does any content load only after a click or scroll. Quote Google's lazy-loading or ecommerce pagination page by name for these lines.
6. Separately record whether the URL is in a sitemap or feed (listed / not listed / not supplied) and hand any sitemap question to tech-sitemap-limits-and-canonical-urls.
7. Record the extent of the crawl: complete from the stated start URL with rendering / partial / unknown.
8. Decide the link line in this order. (a) The supplied rendered HTML shows a real, requestable <a href> to the page from another page of the same site: found, whatever the coverage; propose no additional link for that reason alone. (b) The rendered sample shows only script-event forms or javascript: addresses: write exactly that. (c) No link in the part examined: 'no link found in <the part examined>', nothing about the rest of the site. (d) Only a tool count, or only a raw JavaScript shell: rendered link unknown; record the tool's figure as given, under the tool's name.
9. Report three lines per page: followable link, sitemap or feed (always its own line, with whatever state is known), extent of crawl; then what was not supplied. Propose a real <a href> link from a relevant page of the site only where none was found in a rendered look. No 'orphan' wording unless the crawl was complete and rendered, and then only as 'no followable internal link found in a complete rendered crawl from <start URL>'. No index verdict.

**Record:** Per page: followable internal link (found / only script-event forms or javascript: addresses found / none found in the part examined, with that part named / unknown); rendered HTML read (yes / no); route through pagination or infinite scroll checked (yes / no / not applicable); sitemap or feed (listed / not listed / not supplied); crawl extent (complete / partial / unknown, with start URL)

**If something is missing:** Missing data changes only the line it belongs to, in this order. First: if the supplied rendered HTML shows a real, requestable <a href> to the page from another page of the same site, the link line stays found even when the crawl is partial or its limits are unknown; partial coverage only leaves the rest of the site's counts and gaps undecided, and no extra link is proposed for that reason. Second: if the rendered sample shows only script-event forms or javascript: addresses, report exactly that; if no link was found in the part examined, keep the absence to that part. Third: if only a tool count such as '86 orphan pages' is supplied, or only raw source that is a JavaScript shell, the rendered link is unknown: record the tool's figure as the tool gave it, give no independent per-page finding, keep 'orphan' unknown, and ask for the rendered HTML, the inbound links or the crawl scope. The sitemap or feed line keeps whatever state is known (listed / not listed / not supplied) in every case. Never give an index status from this rule.

**Sources:** [1](https://developers.google.com/search/docs/crawling-indexing/links-crawlable) · [2](https://developers.google.com/search/docs/specialty/ecommerce/help-google-understand-your-ecommerce-site-structure) · [3](https://developers.google.com/search/docs/specialty/ecommerce/pagination-and-incremental-page-loading) · [4](https://developers.google.com/search/docs/crawling-indexing/javascript/lazy-loading)

## arch-no-content-change-by-fragment

**Version 1** · `official_rule` · approved list · valid from 2026-12-24

Do not use a URL fragment (the text after a # in a URL) to change the content of a page. Google's URL structure documentation says not to use fragments to change the content of a page, as Google Search generally doesn't support URL fragments, and to use the History API instead when JavaScript changes content. For the pages of a paginated collection only, Google's ecommerce pagination documentation says to give each page a unique URL, not to use URL fragment identifiers for page numbers, and that Google ignores fragment identifiers.

**Use it when**

- URLs containing a # are supplied together with a statement, or rendered pages, showing whether the content of the page changes with the fragment.
- Or a plan proposes to serve different content, or the pages of a paginated collection, under one URL distinguished only by a fragment.

**Do not**

- Do not call a # link to a part of the same page wrong: this rule is about changing content by fragment, and the check found no sentence about links that only jump within a page. That is a gap; do not call them harmful and do not call them approved by Google.
- Do not say content changed by a fragment is never crawled or never indexed: the wordings are generally doesn't support and ignores, and the checked pages state no indexing outcome.
- Do not decide from the shape of a URL alone that the content changes with the fragment; that needs a statement or the rendered pages.
- Do not apply the pagination sentences (unique URL per page, no fragment for page numbers) outside a paginated collection, and do not present them as stated for every kind of site: they are from Google's ecommerce documentation, which does not say whether it applies beyond ecommerce.
- Do not promise a ranking or traffic change from giving the content its own URLs: no such sentence was found.
- Do not explain how the History API must be implemented: the page Google links for it was not opened in this round.
- Do not use this rule for query parameters or for language and country parameters: it is about fragments only. Locale parameters are kept for international SEO.
- Do not handle the change of existing URLs here: the reason for the change and the plan for the old URLs go to the team playbook, and redirect mechanics are tech-redirect-type-and-chain.
- Do not edit the site: report and propose only.

**Steps**

1. List the supplied URLs that contain a # and what is known about each: does the content of the page change with the fragment, or does the fragment only move within the same content.
2. Where the content changes with the fragment, report 'content changed by fragment' and quote Google's URL structure page by name; where JavaScript makes the change, name the History API as Google's stated alternative.
3. Where the fragment carries the page number of a paginated collection, quote Google's ecommerce pagination page by name and propose a unique URL per page.
4. Where the fragment only jumps within one page, record 'outside this rule; no sentence found' and give no verdict.
5. Where it is not known whether the content changes, keep the result unknown and ask.
6. If the proposal changes URLs that already exist, hand it to the playbook's URL-change checklist and to tech-redirect-type-and-chain.

**Record:** Per URL pattern with a #: content changes with the fragment (yes / no / unknown); finding (content changed by fragment / page number by fragment in a paginated collection / jump within one page, outside the rule / unknown); proposal

**If something is missing:** If it is not supplied whether the content changes between fragments, report unknown and ask for a description or the rendered pages of two fragments of the same URL. Do not infer it from the URL.

**Sources:** [1](https://developers.google.com/search/docs/crawling-indexing/url-structure) · [2](https://developers.google.com/search/docs/specialty/ecommerce/pagination-and-incremental-page-loading)
