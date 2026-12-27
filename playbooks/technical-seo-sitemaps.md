> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Sitemap check (v1, English)

**Status: v1, 24 December 2026. The rule `tech-sitemap-limits-and-canonical-urls` v1 is active in the database (Codex Pilot status 43). For diagnosis only. No sitemap submission and no change to the site without the owner's separate permission.**

**English translation of an internal file v1.**

The rule holds Google's direct instructions. The items below are the **team's checklist**, not Google's requirements; use that same name in the report.

## Team checklist

1. **Size of the index file.** The page on index files did not repeat a separate figure for size; it only said that the requirements for sitemaps also apply to the index. Applying 50MB uncompressed to the index on that basis is the **team's reading**. Give a warning on an index larger than 50MB; do not call it "Google's limit". Do not give the whole file a PASS only because the `loc` count is right.
2. **A listed URL that seems not to belong in results.** An error, redirect, noindex or crawl block is a **reason to check**, not a decision. First two questions to the owner: is this the preferred URL, and is it wanted in results. If the purpose is unknown, write unknown. If the obstacle is unintended, hand it to its own rule (for example `tech-unwanted-noindex-removal-check`); do not propose removing the URL from the sitemap on the basis of the status alone.
3. **Three separate records on canonical:** declared canonical, the owner's preference, the canonical Google selected (`tech-canonical-is-a-signal`).
4. **Two separate location checks:** (a) the directory scope of the page URLs in the sitemap, whose exception is submission through Search Console; (b) the site and directory of the sitemaps listed in the index, checked separately. For cross-site submission, only the exemption from the same-site requirement is confirmed. On the same site the directory must be the same or lower. An exemption from the directory requirement on another site is not confirmed by S8. Do not apply the exception of one to the other.
5. **Removing a URL from the sitemap is not deindexing.** Purpose first: it stays public but not in Search (the noindex route), or it is private/removed for good (their own rules).

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).


Pages behind the rules named above:

- <https://developers.google.com/search/docs/crawling-indexing/301-redirects>
- <https://developers.google.com/search/docs/crawling-indexing/ask-google-to-recrawl>
- <https://developers.google.com/search/docs/crawling-indexing/block-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/canonicalization>
- <https://developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls>
- <https://developers.google.com/search/docs/crawling-indexing/robots-meta-tag>
- <https://developers.google.com/search/docs/crawling-indexing/sitemaps/build-sitemap>
- <https://developers.google.com/search/docs/crawling-indexing/sitemaps/large-sitemaps>
- <https://developers.google.com/search/docs/crawling-indexing/sitemaps/overview>
- <https://support.google.com/webmasters/answer/9012289>
