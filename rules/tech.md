# Rules: Technical SEO

[All rules](README.md) · Generated from [rules.json](rules.json).

## tech-canonical-is-a-signal

**Version 2** · `official_rule` · approved list · valid from 2026-12-27

For pages with the same or very similar primary content, a declared canonical is a hint: Google chooses the canonical URL. Permanent redirects and rel=canonical are strong signals, sitemap inclusion a weak one, and none guarantees the choice.

**Use it when**

- Two or more URLs in the same language serve the same or very similar primary content.

**Do not**

- Do not state that Google will use the declared canonical.
- Do not rely on sitemap inclusion alone.
- Do not use noindex to steer canonical selection within one site.
- Do not count a temporary redirect as a canonical signal.

**Exceptions**

- Team exception, not publisher wording: when similar pages in the same language must each stay findable in their own market, recommend no canonical target. Record the wish, the pages and the declared and selected canonicals, and refer the choice to the person responsible for the site. The step that proposes rel=canonical applies only to ordinary duplicates.

**Steps**

1. List the duplicate URLs and the preferred one.
2. If the duplicate is being retired, propose a permanent redirect; if both URLs stay available and the regional exception does not apply, propose rel=canonical (Google's preferred solution).
3. Look up rule gsc-confirm-canonical-before-page-analysis in approved_rules and use it to read the Google-selected canonical; if that rule is not found, report the missing rule ID.
4. Record declared and selected canonical separately.

**Publication note:** Adapted for this repository. The original project used version 1 without the team exception. Version 2 was not part of the original agent tests.

**Record:** Google-selected canonical versus user-declared canonical per URL

**If something is missing:** If Google selects a different URL, report the mismatch. If the selected canonical cannot be read, the choice is unknown.

**Sources:** [1](https://developers.google.com/search/docs/crawling-indexing/canonicalization) · [2](https://developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls) · [3](https://developers.google.com/search/docs/crawling-indexing/301-redirects)

## tech-index-eligibility-minimum

**Version 1** · `official_rule` · approved list · valid from 2026-12-23

Check Google's three minimum requirements separately before any other indexing diagnosis: Googlebot is not blocked, Google receives HTTP 200, and the page has indexable content. Meeting all three does not guarantee indexing.

**Use it when**

- A page that should be indexed is not indexed.

**Do not**

- Do not treat eligibility as a guarantee of indexing.
- Do not count the third requirement as met only because text reaches the crawler; Google defines it by supported file type and spam policies.
- Do not report all three requirements as passed from URL Inspection alone.
- Team precaution: do not judge the indexed copy from a live fetch.

**Steps**

1. Check Googlebot is not blocked and the page is publicly accessible.
2. Check for a mechanism that blocks indexing, including noindex in the meta tag or the X-Robots-Tag response header.
3. Check the HTTP status Google received.
4. Check the content is in a file type Google Search supports; record this on its own.
5. Record separately whether the content has been reviewed against the spam policies; if no such review was done, record it as unknown.
6. Separate diagnostic, not a requirement: where mobile and desktop are served differently, check the content on the mobile version, since Google indexes the mobile version crawled with the smartphone agent.

**Record:** Per URL, each recorded separately: crawl allowed, indexing allowed, HTTP status, supported file type, spam-policy review (done or unknown)

**If something is missing:** Any check that cannot be made is reported as unknown. If all checks pass and the page is still not indexed, report the cause as unknown.

**Sources:** [1](https://developers.google.com/search/docs/essentials/technical) · [2](https://developers.google.com/search/docs/crawling-indexing/mobile/mobile-sites-mobile-first-indexing) · [3](https://developers.google.com/search/docs/crawling-indexing/block-indexing)

## tech-noindex-is-not-a-crawl-saving-measure

**Version 1** · `official_rule` · approved list · valid from 2026-12-24

Do not rely on noindex to stop Google from crawling a URL or to save crawl budget: Google has to fetch the URL to read the directive, and Google says it will still request a noindexed page and then drop it. Google states this in its crawl-budget guide, which is written for very large and frequently updated sites. The record of the stated purpose, the handling of missing data and the limits on diagnosis in this rule are this team's checklist, not Google's statements.

**Use it when**

- A noindex, on one URL or on many, is proposed or justified by saying it will stop or reduce Google's crawling of those URLs or save crawl budget.
- Or: a noindex meant to keep URLs out of Google Search is questioned or rejected because of crawling or crawl budget.

**Do not**

- Do not state or estimate how much crawling or crawl budget is saved, wasted or passed to other pages.
- Do not say that noindex never reduces crawling. How often a URL is crawled after its directive has been read, the size of any reduction, and whether other pages receive that crawling are not decided by the passages used.
- Do not use the months example behind pt-p3-TN9 for ongoing crawl frequency or for the time a URL takes to return after a noindex is removed; it is about the recrawl of a page after the directive was added.
- Do not read this rule as a ban on noindex for keeping a public URL out of Google Search; that use follows tech-noindex-needs-crawl-access.
- Do not propose a robots.txt disallow as the automatic alternative; what a disallow does and does not do follows tech-robots-disallow-does-not-remove.
- Do not use the guide's page counts as thresholds: Google calls them a rough estimate, not exact thresholds. Do not set a percentage for a large portion of URLs.
- Team checklist: do not answer yes or no about the guide's audience from a count, and do not conclude that the site has or does not have a crawl-budget problem. The same-day crawl observation, the guide's three examples and an actual crawl-budget problem on the site are three separate things.
- Do not withhold or weaken the answer of step 2 because the guide's scope is unknown for the site.
- Team checklist: do not record a purpose or a crawl-saving claim that was not supplied as no.
- Do not propose noindexing, deleting or merging any URL under this rule.

**Steps**

1. Team checklist: record each purpose given for the noindex, in the proposer's own terms: keep the URLs out of Search; stop or reduce crawling; save crawl budget. If no reason is given, ask, and until answered record the purpose as not supplied.
2. If a purpose is to stop crawling or to save crawl budget: report that Google has to fetch the URL to read the directive and still requests a noindexed page, so noindex is not to be relied on to stop crawling or save crawl budget. State that the later crawl frequency, the size of any reduction and whether other pages get that crawling are not decided by this.
3. If a purpose is to keep the URLs out of Search, or noindex is being rejected for crawl reasons: this rule does not speak against noindex for that purpose; continue with tech-noindex-needs-crawl-access.
4. If both purposes are given, give the two answers separately.
5. Team checklist, the guide's scope, each as its own record and from supplied data only: (a) whether new pages seem to be crawled the same day they are published, only for the pages this was observed on; (b) which of the guide's three examples is described: large sites (1 million+ unique pages) changing moderately often (once a week); medium or larger sites (10,000+ unique pages) changing very rapidly (daily); a large portion of the site's total URLs classified by Search Console as Discovered - currently not indexed, for which no percentage is set; (c) whether an actual crawl-budget problem on the site has been shown, which this rule does not establish. A missing field makes only its own record unknown.
6. The answer of step 2 stands whatever step 5 shows, including unknown.
7. Give no saving figure and propose no change to the site.

**Record:** Per proposal: each purpose (out of Search; stop or reduce crawling; save crawl budget) as stated / not stated / not supplied; crawl-saving claim (present / absent / not supplied); same-day crawl observation (supplied, and for which pages / unknown); guide example described (which of the three / none as supplied / unknown); crawl-budget problem on the site (not established by this rule)

**If something is missing:** Team checklist: if the reason for the noindex is not stated, ask. If the page count, the change frequency, the same-day crawl observation or the Search Console share of Discovered - currently not indexed URLs is not supplied, only that record is unknown; the answer of step 2 still stands.

**Sources:** [1](https://developers.google.com/crawling/docs/crawl-budget) · [2](https://developers.google.com/search/docs/crawling-indexing/block-indexing)

## tech-noindex-needs-crawl-access

**Version 1** · `official_rule` · approved list · valid from 2026-12-23

For a public URL that should not appear in Google Search, noindex works only if Googlebot can crawl the URL and read the rule: a robots meta tag or X-Robots-Tag header on HTML pages, the X-Robots-Tag header on non-HTML files.

**Use it when**

- A publicly reachable URL should be excluded from Google Search results.
- The owner has decided the URL should stay public.

**Do not**

- Do not put noindex in robots.txt; Google does not support it there.
- Do not rely on noindex while robots.txt disallows the same URL.
- Do not open access to a private page so that noindex can be read; private content follows tech-robots-disallow-does-not-remove.
- Do not promise a date: the rule takes effect only after a recrawl, which Google says may take months.

**Steps**

1. Check robots.txt does not block the URL and that the crawler can otherwise reach it.
2. Check whether a noindex rule is already present in the meta tag or response header.
3. Propose the method that fits the file type; the change itself needs the owner's approval.
4. After a recrawl: for a meta tag, check the HTML Googlebot received in URL Inspection; for an X-Robots-Tag header, check the response headers of that same fetch where they are available. Check the noindex result in the Page Indexing report separately. If the headers of that fetch cannot be obtained, what Googlebot received is unknown; today's header is not evidence of it (team check, not stated by Google).

**Record:** Per URL: crawl allowed, noindex present in crawled HTML or header, index state, last crawl date

**If something is missing:** If the URL cannot be crawled or the crawled response is unavailable, report that noindex cannot be confirmed and name the blocker.

**Sources:** [1](https://developers.google.com/search/docs/crawling-indexing/block-indexing)

## tech-redirect-type-and-chain

**Version 1** · `official_rule` · approved list · valid from 2026-12-24

Read a redirect hop by hop: for each hop record the HTTP status and, separately, the mechanism (server-side, meta refresh, JavaScript). 301 and 308 are permanent, 302, 303 and 307 temporary; server-side redirects are interpreted most reliably. When a URL repeats, report a loop and stop.

**Use it when**

- A URL is verified to redirect (an HTTP 3xx response, a meta refresh or a JavaScript redirect), or a URL change or site move is being planned or audited.

**Do not**

- Do not infer a redirect or its type from where the browser ends up or from the first HTTP status alone; a meta refresh or JavaScript redirect can sit behind a 200 response.
- Do not apply the 10-hop figure outside general web crawling by Googlebot: it is a default, Google Inspection Tools does not follow redirects, and other products' limits are not documented.
- Do not treat 10 hops as a target. Google's advice to redirect directly, or to keep a chain to ideally no more than 3 and fewer than 5, is given for site moves.
- Do not apply the 1-year figure outside a site move; it is site-move guidance and says generally.
- Do not apply this rule to the fetch of /robots.txt itself; its redirect handling is in tech-robots-txt-file-rules.
- Do not restate the canonical effect here; use tech-canonical-is-a-signal.
- Do not state when a temporary redirect starts to be treated as permanent; Google does not document it.

**Exceptions**

- An instant meta refresh (0 seconds) is interpreted as permanent and a delayed one as temporary.
- A JavaScript redirect may never be seen if rendering fails.

**Steps**

1. Record the original URL and its HTTP status code.
2. For every hop, in order, record two things separately: the HTTP status code, and the mechanism (server-side, meta refresh, JavaScript) with its target.
3. If a URL appears a second time in the chain, record a loop, stop, and report the final status as unknown.
4. Otherwise record the final URL and its own HTTP status code separately.
5. Compare the type with the intent: permanent only when the move will not be reverted.
6. Only for a site move: note how long the redirects have been in place against Google's guidance of generally at least 1 year.

**Record:** Per URL: number of hops, HTTP status and mechanism of each hop, loop yes/no, final URL and its status

**If something is missing:** If a hop cannot be fetched or its mechanism cannot be established, report the chain as incomplete from that hop and the final status as unknown.

**Sources:** [1](https://developers.google.com/search/docs/crawling-indexing/301-redirects) · [2](https://developers.google.com/crawling/docs/troubleshooting/http-status-codes) · [3](https://developers.google.com/search/docs/crawling-indexing/site-move-with-url-changes)

## tech-removed-page-404-or-equivalent

**Version 1** · `official_rule` · approved list · valid from 2026-12-24

Before proposing anything for a URL that returns 404 or 410, confirm that the page was removed on purpose. Only for a confirmed removal: redirect to an equivalent replacement if one exists, otherwise keep 404 or 410.

**Use it when**

- A URL returns 404 or 410, or a page is planned for removal.

**Do not**

- Do not propose 404, 410 or a redirect while it is unknown whether the page was meant to be removed; hold the decision.
- If the page was meant to stay, do not apply the removal steps; report the observed code (404 or 410) as an access or routing fault to investigate.
- Do not make the home page the default replacement and do not redirect to an unrelated page; Google's pages say such redirects are, or might be, treated as soft 404s.
- Do not block removed URLs in robots.txt; Google must crawl them to see the 404 or 410.
- Do not claim more than Google states: 404 or 410 for a removed page is expected, does not trigger a manual action and does not lower crawl capacity.
- Do not promise a removal date; Google gives none.

**Exceptions**

- For indexing Google treats 404 and 410 the same; 410 generally leads to less frequent crawling.
- Content consolidated from several pages into one new page may be redirected to that page.

**Steps**

1. Record the URL and what it currently returns.
2. Ask the owner or site contact whether this page was removed on purpose.
3. Meant to stay: stop here and report an unintended 404 or 410, naming the code actually observed; the next check is access and routing for that URL. Propose no removal and no redirect.
4. Intent unknown: report the status and hold the decision.
5. Removal confirmed: check whether a page with equivalent content exists.
6. Equivalent exists: propose a permanent redirect to it (see tech-redirect-type-and-chain). No equivalent: propose keeping 404 or 410.
7. Any change needs the owner's approval.

**Record:** Per URL: current status code, removal intent (confirmed, meant to stay, unknown), equivalent page (yes, no, undecided), proposed response

**If something is missing:** If it cannot be decided whether a replacement is equivalent, report it as undecided and do not propose a redirect.

**Sources:** [1](https://developers.google.com/crawling/docs/troubleshooting/http-status-codes) · [2](https://developers.google.com/search/docs/crawling-indexing/troubleshoot-crawling-errors) · [3](https://developers.google.com/search/docs/crawling-indexing/site-move-with-url-changes)

## tech-robots-disallow-does-not-remove

**Version 1** · `official_rule` · approved list · valid from 2026-12-23

Treat a robots.txt disallow on a web page as a crawl restriction only: Google can still index the URL from links, and it does not keep information secure.

**Use it when**

- A web page URL is unwanted in Google Search, or holds content that should not be public.

**Do not**

- Do not use robots.txt to hide web pages or to protect private content.
- Do not treat a disallow as proof the URL is absent from the index.
- Do not treat an index check as proof that content is private.

**Exceptions**

- For image, video and audio files Google describes robots.txt as a way to keep them out of Search results.

**Steps**

1. Ask which goal applies: limit crawling, keep a public URL out of Search, or keep content private.
2. Private content: propose restricting it to authorized users (password protection is Google's example), then check without logging in whether the protected content is returned or only a login screen.
3. Public URL that stays public but should be kept out of Search: use tech-noindex-needs-crawl-access. Propose removing the page only if the owner wants to retire the URL.
4. Report the index state of the blocked URL where it can be inspected (team practice, not stated on the robots.txt pages).

**Record:** Index state of each blocked URL; for private content, whether the protected content itself is returned without login (a response alone is not exposure)

**If something is missing:** If the index state cannot be inspected, report it as unknown.

**Sources:** [1](https://developers.google.com/search/docs/crawling-indexing/robots/intro) · [2](https://developers.google.com/search/docs/crawling-indexing/control-what-you-share)

## tech-robots-txt-file-rules

**Version 1** · `official_rule` · approved list · valid from 2026-12-24

Check the robots.txt file itself before reading its rules: it must be at the root of the exact host, protocol and port, and the result of its own fetch (status code, redirect or network error) changes how Google crawls the site. Then select the one applicable user-agent group and the most specific matching rule. Keep what a given file says separate from which copy Google is currently applying.

**Use it when**

- A crawl or indexing diagnosis depends on what robots.txt allows.

**Do not**

- Do not confuse the status of the robots.txt fetch with the status of a page.
- Do not assume a robots.txt on one host, subdomain, protocol or port applies to another.
- Do not rely on crawl-delay for Google; it is not supported.
- Do not expect an edited file to apply at once; Google generally caches it for up to 24 hours.
- Do not call a file over 500 KiB invalid; content after the limit is ignored.
- After a 5xx or 429 on robots.txt that has lasted more than 12 hours, do not assume Google is using an older copy unless a cached version is known to exist; if that is not known, report which copy Google is applying as unknown.
- Do not treat DNS or network errors like 5xx; Google generally does not fall back to a cached copy for them.
- Do not combine a specific user-agent group with the * group.
- Do not state that the first line or the first group wins, and do not state as an absolute that order never matters.
- Do not apply the general 10-hop redirect figure to the robots.txt fetch.
- Do not let an unknown cache state stop the reading of a file that was served or supplied; report that file's result and label it as that file's result.
- Do not treat a robots.txt redirect that ends in a served file as a 404; the 404 treatment is only for a redirect chain abandoned at the limit.

**Exceptions**

- Cache lifetime can change with max-age Cache-Control headers.

**Steps**

1. Fetch /robots.txt on the exact host, protocol and port of the URL in question; record the status code, any redirect hops, or the network error.
2. 2xx: read the file as served.
3. Redirect: follow it and, if a file is reached, read the final response. Only when the chain is abandoned at the limit (Google follows at least five hops) is it treated as a 404.
4. 4xx other than 429, or a redirect abandoned at the limit: Google assumes no crawl restrictions, so no restriction can be derived from that fetch.
5. 5xx or 429, first 12 hours: Google stops crawling the site, whether or not a cached copy exists.
6. 5xx or 429, after 12 hours and up to 30 days: Google uses the last good version if a cached version exists and stops crawling if none exists. If it is not known whether one exists, report which copy Google is applying as unknown.
7. 5xx or 429 for about 30 days: if the site is generally available Google behaves as if there is no robots.txt; if the site has general availability problems Google stops crawling.
8. DNS or network error: Google generally stops crawling the site until it is resolved, without falling back to a cached copy.
9. Check the file size against 500 KiB; anything after the limit is ignored.
10. For a file that was served or supplied, select the group: take the most specific user-agent that matches the crawler, and combine all groups that name that same user-agent into one.
11. Within that group take the rule with the longest matching path; for conflicting rules of equal specificity take the least restrictive.
12. Report two things separately: what that file says for the URL, and which copy Google is currently applying (served, cached, none or unknown).
13. Record the page's own HTTP status separately.

**Record:** robots.txt fetch result (status, redirect hops and final response, or network error), how long an error has lasted, cached version known (yes, no, unknown), size, applicable group and matching rule per the file read, copy Google is applying; page status recorded separately

**If something is missing:** If the robots.txt fetch result cannot be established, report which copy Google is applying as unknown. A file that was served or supplied is still evaluated on its own terms and labelled as that file's result.

**Sources:** [1](https://developers.google.com/crawling/docs/robots-txt/robots-txt-spec)

## tech-server-errors-single-versus-persistent

**Version 1** · `official_rule` · approved list · valid from 2026-12-24

Separate a single 5xx or 429 response from a persistent one, per URL and by date: server errors slow Google's crawling, and URLs that persistently return them are eventually removed from the index. Without dated URL-level records, persistence is unknown.

**Use it when**

- A URL or host returns 5xx or 429 to crawlers, or crawling has dropped.

**Do not**

- Do not treat one error response as proof of a persistent failure or of an indexing problem.
- Do not take a host-level error count as proof that one particular URL kept failing.
- Do not use 2 days as a general deindexing deadline; Google states more than 2 days only for 503 and 429, in its emergency overcrawling guidance. For server errors in general it says eventually and persistently, with no number.
- This rule is diagnostic: do not use it to propose returning error codes to reduce crawling.

**Exceptions**

- 429 is counted as a server error; other 4xx codes have no effect on crawl rate.

**Steps**

1. Record each observed error with its date, URL and status code.
2. From logs or Crawl Stats, establish per URL whether errors were returned on several dates, with the first and last date.
3. Record host-level counts separately; they describe the host, not a single URL.
4. One observation, or no dated URL-level record: report persistence as unknown and name the record that is needed.
5. Errors on several dates for the same URL: report a server availability issue with the first and last date seen.

**Record:** Per URL: dated error observations, first and last date. Per host, kept separate: count of URLs returning 5xx or 429 per day

**If something is missing:** If dated URL-level records cannot be obtained, report persistence as unknown; do not estimate it from host totals.

**Sources:** [1](https://developers.google.com/crawling/docs/troubleshooting/http-status-codes) · [2](https://developers.google.com/search/docs/crawling-indexing/troubleshoot-crawling-errors)

## tech-site-operator-is-a-hint

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

Treat a supplied site: query result as a hint only. A URL that is returned was observed as indexed and serving at the time of that query; a URL that is not returned, a short list or an empty list does not settle that URL's index status. Keep the query observation and the URL Inspection indexed record as two separate fields.

**Use it when**

- A site: query result is supplied as evidence about whether URLs of a site, host or path are indexed.

**Do not**

- Do not report URLs, a path or a whole host as not indexed because a site: query returned nothing or few results; this is the team's reading of Google's stated limits, not a sentence of Google's.
- Do not guess why a list is empty or short.
- Do not take a count, an exact total or an estimate of indexed URLs from a site: result.
- Do not treat the results of differently written queries as counts of the same scope: a different host or prefix can return different results.
- Do not extend the result for the URLs actually returned or checked to a whole host (team practice).
- Do not treat a site: result as evidence that content is private; privacy follows tech-robots-disallow-does-not-remove.
- Do not treat a live test as the indexed record, and do not read can be indexed as is indexed.
- Do not run a site: query yourself in an audit and do not request indexing: read only the supplied query result.

**Exceptions**

- A URL returned by the query keeps that observation even when no URL Inspection record is available for it.

**Steps**

1. Record the exact query text, its date, and the host and prefix form used.
2. Field 1, query observation: for each exact URL returned, record that it was observed as indexed and serving at the time of the query. For a URL not returned, record not observed; this does not decide its index status.
3. Field 2, indexed record: for each URL of interest record the URL Inspection indexed result and its date. If it is not supplied, this field is unknown; field 1 stays as recorded.
4. If the two fields disagree, compare the exact URL (host, protocol, path) and the two times before drawing any conclusion.
5. State the scope of the finding: only the exact URLs returned or inspected, not the path or host.

**Record:** Per query: exact text, date, exact URLs returned. Per URL of interest: query observation (observed / not observed) with time; indexed record (indexed / not indexed / unknown) with date; agreement between the two (agree / differ / not comparable)

**If something is missing:** If the URL Inspection record for a URL is not supplied, report that field as unknown and keep the query observation as recorded; a URL that was not returned stays undecided.

**Sources:** [1](https://developers.google.com/search/docs/monitor-debug/search-operators/all-search-site) · [2](https://developers.google.com/search/docs/monitor-debug/search-operators) · [3](https://support.google.com/webmasters/answer/9012289)

## tech-sitemap-limits-and-canonical-urls

**Version 1** · `official_rule` · approved list · valid from 2026-12-24

Check a sitemap in separate records: one sitemap is limited to 50,000 URLs or 50MB uncompressed; an index file lists up to 50,000 sitemaps and no other index; listed URLs are the absolute, preferred (canonical) URLs the owner wants in results; lastmod is the last significant change. Submitting a sitemap is a hint and guarantees neither download, crawling nor indexing.

**Use it when**

- A site's sitemap or sitemap index file is being audited or planned, and its URL count, sizes or contents are supplied.

**Do not**

- Do not judge the 50MB limit from a compressed file size; it applies to the uncompressed file. If only the compressed size is supplied, the size check is unknown.
- Do not treat a count or size exactly at a limit as over it; after a split each file must be within the limits.
- Do not mix the two counts: a sitemap counts URLs, an index counts loc entries for sitemaps.
- Do not pass an index file on its loc count alone. The index page read says the sitemap requirements also apply to index files and does not repeat a separate size figure; state the size reading as unconfirmed rather than as passed or failed.
- Do not say an index file is required: after a split, the sitemaps can be submitted separately or through an index.
- Do not apply the 500 index files figure outside submission for a site in a Search Console account.
- Do not call a listed URL unwanted, or propose removing it from the sitemap, because of its status alone. An error, a redirect, a noindex or a crawl block is a reason to check, and may be unintended.
- Do not say a sitemap sets the canonical; it can influence it. Keep the declared canonical, the owner's preference and Google's selected canonical separate (tech-canonical-is-a-signal).
- Do not say a sitemap gets URLs downloaded, crawled or indexed, or that removing a URL from a sitemap removes it from the index.
- Do not apply the Search Console exception for page URLs outside a sitemap's directory to the separate check of where an index's listed sitemaps sit.
- Do not advise priority or changefreq as a way to affect Google; Google ignores both.
- Do not state on what basis to split, how soon Google reads a sitemap, or what Google does with a nested index or a relative URL: not stated on the pages read.
- Do not submit a sitemap or change the site: an agent only reports and proposes.

**Exceptions**

- The same-site requirement for sitemaps listed in an index is waived when cross-site submission is set up.
- A sitemap submitted through Search Console is not restricted to descendants of its parent directory.

**Steps**

1. For each sitemap file record the URL count and the uncompressed size separately. Over 50,000 URLs or over 50MB uncompressed means it must be split so that each new sitemap is within the limits.
2. If a file is compressed and its uncompressed size is not supplied, report the size check as unknown and ask for it.
3. For an index file record the number of loc entries (limit 50,000) and whether any entry is itself an index (not supported). Record its uncompressed size separately.
4. Check each listed sitemap's site and directory separately. Cross-site submission waives the same-site requirement. For same-site entries check that the directory is the same as the index's or lower. For cross-site entries the references read do not establish whether the directory requirement is waived.
5. For a sitemap's page URLs, record the directory scope: unless the sitemap is submitted through Search Console, it affects only descendants of its parent directory.
6. For a site in Search Console record the number of submitted index files against the limit of 500.
7. For a split, state the options: separate sitemaps, or an index that itself meets the loc and location requirements; otherwise several index files or separate submission. Never a nested index. Do not pick the basis of the split without the owner's input.
8. Check that listed URLs are absolute. For each set of duplicates ask two things: is this the owner's preferred URL, and is it wanted in results. If the owner's intent is not known, report it as unknown.
9. Check lastmod: W3C Datetime; a date alone is valid; a time needs a time zone offset. In a sitemap the value is the page's last significant change; in an index it is the change time of that sitemap file. Google uses a page lastmod only if it is consistently and verifiably accurate.
10. Keep the results separate in the report: submission is a hint that helps discovery and can express a canonical preference; download, crawling and indexing are not guaranteed.

**Record:** Per sitemap: URL count, uncompressed size (or unknown), over a limit yes/no; per index: loc count, nested index yes/no, location of listed sitemaps; share of listed URLs that are absolute and canonical; lastmod valid and accurate yes/no/unknown

**If something is missing:** If the URL count, the uncompressed size, the canonical of a listed URL or the real change date of a page is not supplied, report that check as unknown and name the missing record.

**Sources:** [1](https://developers.google.com/search/docs/crawling-indexing/sitemaps/build-sitemap) · [2](https://developers.google.com/search/docs/crawling-indexing/sitemaps/large-sitemaps) · [3](https://developers.google.com/search/docs/crawling-indexing/sitemaps/overview)

## tech-soft-404-is-judged-from-content

**Version 1** · `official_rule` · approved list · valid from 2026-12-24

Treat a soft 404 as Google's judgement from the page content, not from the status code: a page can return 200 and still be classed as an error page, including a valid page that did not load properly for Googlebot.

**Use it when**

- Search Console reports Soft 404 for a URL, or a 200 page shows an error message, empty content or placeholder content.

**Do not**

- Do not limit the soft 404 check to URLs that return a non-200 status.
- Do not assume a page flagged as soft 404 has really been removed; check whether it exists and what Googlebot rendered.
- Do not fix a real not-found page by adding content to it; the removed-page rule applies.

**Steps**

1. Decide first: does the page and its content still exist?
2. Still exists: check the rendered page Google received for blank content, missing resources or an error message.
3. No longer exists: apply tech-removed-page-404-or-equivalent.
4. Record the status code and the rendered content as two separate observations.

**Record:** Per URL: status code, whether main content is present in the rendered page, Search Console state

**If something is missing:** If the rendered page Google received is unavailable, report the cause as unknown.

**Sources:** [1](https://developers.google.com/search/docs/crawling-indexing/troubleshoot-crawling-errors)

## tech-unwanted-noindex-removal-check

**Version 2** · `evidence_supported` · approved list · valid from 2026-12-24

For an HTML page that should be in Google Search but carried an unwanted noindex, keep four results separate: the live noindex (meta tags and header, as they apply to Google's crawler), crawl access, Google's indexed record, and whether the URL is indexed. The agent only proposes; a recrawl request for a managed URL is made by an owner or full user of the property.

**Use it when**

- The owner has confirmed that this exact HTML URL is meant to be indexed, and a noindex was found on it or is reported as removed.

**Do not**

- Do not start while the intent is unknown: a noindex may be deliberate. Report it and ask.
- Do not judge from a response that is not the page itself: clean HTML on a redirect, an error or a login screen confirms nothing about the page.
- Do not call the live noindex gone from one place alone. A meta tag (named robots or googlebot, in head or body) and an X-Robots-Tag header are separate, and the more restrictive applicable rule applies.
- Do not count a header that names a different crawler as a noindex for Google; record it separately.
- Do not merge the results: a clear live response with crawling blocked is not the same as a noindex still present, and a confirmed removal is not the same as the URL being indexed.
- Do not treat a live test or a live fetch as proof that the page is indexed or will be.
- Do not state the size of the request quota, what the tool checks before accepting a request, the meaning of the tool's crawl-allowed and indexing-allowed fields, or which field names the detected source: these were not confirmed in the references read.
- Do not state how long after a recrawl the indexed record changes: not confirmed in the references read.
- Do not present the checks of both places, the crawl date after the fix, or the single request as Google's requirements; they are this team's procedure.
- Do not press Request indexing and do not change the site.
- Do not apply this rule to non-HTML files.
- Do not treat a record that merely omits noindex as proof that Googlebot received clean HTML and headers.
- Do not propose a request while a conflict between the live response and Google's record is open.
- Do not apply a time stated for adding a noindex (how long a page can stay in results after a noindex is added, or how long Googlebot may take to revisit) to a request made after a noindex is removed, even when another rule's evidence shows that time.

**Exceptions**

- The rule none counts as noindex.
- A header without a user agent applies to all crawlers.

**Steps**

1. Record the owner's confirmation that the exact URL is meant to be indexed. Without it, report the noindex and ask.
2. Confirm the dated live response is for that exact URL and is the page itself with HTTP 200. On a redirect, an error or a login screen, report that and stop.
3. HTML record: any meta tag named robots or googlebot with noindex or none, in head or body. Result: present, not found, or unknown when the HTML is not supplied.
4. Header record: any X-Robots-Tag with noindex or none. It applies to Google when it has no user agent or names Google's crawler; one naming another crawler is recorded separately. Result: present, not found, or unknown when the headers are not supplied.
5. Crawl access record: robots.txt read with tech-robots-txt-file-rules, its effect with tech-robots-disallow-does-not-remove, and the minimum with tech-index-eligibility-minimum. Result: allowed, blocked, or unknown.
6. State the live result in exactly these terms: live noindex present (say where); live response clear and crawl blocked; live response clear and crawl allowed; or unknown, naming the missing record. Only clear and allowed can lead to a request.
7. Record Google's indexed record separately with its last crawl time. If the fix time or the crawl time is missing, or their order is not established, Google's confirmation is unknown.
8. Read the record before any request. A record crawled before the fix is only older than the fix. In a record crawled after the fix: if the live response has a noindex and the record reports noindex, the two agree; if the live response is clear and the record still reports noindex, report a conflict to investigate and propose no request, whether or not one was made; if the live evidence is incomplete, do not assume a conflict.
9. A record crawled after the fix that merely does not mention noindex, shows another exclusion, has no reason or a failed fetch does not confirm the removal: report Google's confirmation as unknown.
10. The team counts the removal as confirmed only from clear evidence of a successful Googlebot fetch of the same URL after the fix, for example that fetch's HTML and response headers both available and neither carrying an applicable noindex or none. Today's headers are not evidence of an earlier fetch, and the tool is not guaranteed to supply headers.
11. Then check the request history. If a request was already made for this fix, or a later fetch already confirms the change, propose no request. If the history is unknown, ask and stop.
12. Only when the URL is eligible and managed, the live response is clear, crawling is allowed, no conflict is open and no request has been made for this fix, propose one optional recrawl request, to be made by an owner or full user of the property. State no quota number, no deadline and no guarantee. After a request, crawling can take a few days to a few weeks. This is an estimate, not a deadline or an upper limit. Give no other time estimate for this case. When the indexed record changes after the crawl is unknown, and when the URL returns to Search is separately unknown.
13. Report whether the URL is indexed in that record as a separate result; a confirmed removal does not mean the URL is indexed.

**Record:** Per URL: live meta noindex (present/not found/unknown), live header noindex for Google (same), crawl access (allowed/blocked/unknown), fix time against last crawl time, record against live (agree/conflict/older than fix/unknown), request history, removal confirmed by a post-fix Googlebot fetch (yes/no/unknown), URL indexed in that record (yes/no/unknown)

**If something is missing:** If the HTML, the headers, robots.txt, the fix time, the request history or the indexed record is not supplied, name the missing record and report that result as unknown.

**Sources:** [1](https://developers.google.com/search/docs/crawling-indexing/block-indexing) · [2](https://support.google.com/webmasters/answer/9012289) · [3](https://developers.google.com/search/docs/crawling-indexing/ask-google-to-recrawl) · [4](https://developers.google.com/search/docs/crawling-indexing/robots-meta-tag)
