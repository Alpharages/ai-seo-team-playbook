> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · On-page check (v1, English)

**Status: v1, 24 December 2026. All four `onpage-` rules are active in the database (on Codex's verdict). For diagnosis only. No change to a page without the owner's separate permission.**

**English translation of an internal file v1. File names below refer to that folder.**

In the rules, what W3C (accessibility tutorials) says and what Google (Search documentation) says are separate records. The items below are the **team's checklist**, not requirements of any publisher; use that same name in the report. Evidence: `page-evidence-1.md` (P1–P42).

## Team checklist (in order)

0. **Look the rules up by ID, on both platforms.** The platform of `onpage-headings-two-records`, `onpage-image-alt-wording-after-role` and `onpage-link-text-names-destination` is `search`; that of `onpage-image-alt-missing-empty-or-function` is `web`. Do not filter on one platform only and conclude that a rule does not exist. Look at `experiment_rules` separately (for example `title-change-is-an-experiment`).
1. **First see what was supplied.** If it is only a tool's flag or count ("2 H1", "312 images without alt", "title over 60 characters"), it is a **reason to check**, not a decision. Ask for the markup, the heading outline or the list of links. Give no pass or fail on a flag. If a relevant input is missing, **only that one result** stays unknown; give the other results that follow from the supplied data.
2. **Headings** (`onpage-headings-two-records`). Two records: accessibility (W3C) and Search (Google). Skipping a rank on the way down (H4 after H2) and going back up when a section closes (H2 after H4) are different; the second is W3C's exception. Remember the exception for a fixed sidebar. No decision on the number of H1s.
3. **Presence of image alt, D2** (`onpage-image-alt-missing-empty-or-function`). **This always comes before the wording.** For every image: attribute missing / empty / text; role; and if it is in a link or button, first this question: is the destination or action still clear with the image removed? Being inside a link or button does not by itself make an image functional. In the supplied markup, text outside the link is not that link's text (the team's limited reading; not a decision on every possible accessible name). If it is unclear, ask for markup and context and hold the decision. Images of text are out of scope in this round (the team's decision).
4. **Wording of the alt, D3** (`onpage-image-alt-wording-after-role`). Only when D2 has found that the image "carries meaning". Write no description for a decorative image. If the image cannot be seen and no description is supplied, do not invent an alt.
5. **Link text, D4** (`onpage-link-text-names-destination`). Read the text on its own: does it name the destination or not. If the target is missing or is only a URL/slug, keep the match with the destination unknown. An empty `<a>` and a link that contains an `img` whose alt is missing are two different things. A link with only an image goes back to step 3. Colour, underline and backlink reports are out of scope in this round.
6. **Flag on the length of title and description, D5 (no new rule).**
   - A crawler's length flag is a **reason to look**, not an order for a bulk edit.
   - This crawler's flags at 60 and 160 are the tool's limits. The Google pages that were checked state no limit on the length of `<title>` or meta description; the title link and snippet are truncated as needed, "typically to fit the device width" (P34, P36). The snippet comes mostly from the content of the page; the meta description is used sometimes (P38). `max-snippet` (P37) is something else: it is the site owner's control over the snippet, not a limit on the length of the meta description.
   - The next step is the existing rule `title-and-snippet-display-not-guaranteed`: look at the title link and snippet shown on important queries. Its when_not already rules out a guarantee from a fixed character limit.
   - Any change is a test under `title-change-is-an-experiment`, not a bulk change.
   - Do not take the rewrite rate in a study as the probability for one page; the study was not checked in this round.
   - If the title link or snippet shown was not supplied, the flag stays "not checked".
7. **Report.** With every result, the name of the publisher (W3C tutorial or Google Search documentation), what was not supplied, and what is the "team's reading", under that same name. Proposals only; no edits.

## What stays unknown

- **Number of H1s.** No sentence on it was found on the pages checked (P19, P20, P33). Neither "exactly one is required" nor "any number is fine". Silence is not a decision.
- **Effect of headings, alt text, filename and anchor text on ranking.** No direct sentence was found on any page checked (P5, P23, P31). Make no claim in either direction.
- **A number for the length of alt, link text, title and description.** No numerical limit was found on the pages checked (P5, P31, P35, P39). The words are only "brief", "short", "reasonably concise".
- **WCAG requirement.** Only W3C's tutorials were looked at, not the text of WCAG itself. Do not call a result from a tutorial a conformance failure.
- **What Google does when a link holds both an image and text.** Not stated on Google's page (P28).
- **Graphs, complex images and images of text.** The tree mentions them, but the detailed W3C pages were not opened.
- **Link colour.** The page on it was not opened in this round.
- **Title rewrite study.** Not opened; its figures are neither confirmed nor refuted.

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://developers.google.com/search/docs/appearance/google-images>: P1, P5
- <https://developers.google.com/search/docs/appearance/snippet>: P36–39
- <https://developers.google.com/search/docs/appearance/title-link>: P33–35
- <https://developers.google.com/search/docs/crawling-indexing/links-crawlable>: P28, P31
- <https://developers.google.com/search/docs/essentials/spam-policies>: P42
- <https://developers.google.com/search/docs/fundamentals/seo-starter-guide>: P20, P23
- <https://www.w3.org/WAI/tutorials/page-structure/headings>: P19

Pages behind the rules named above:

- <https://developers.google.com/search/blog/2021/09/more-info-about-titles>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
- <https://www.searchpilot.com/resources/case-studies/seo-split-test-lessons-removing-numbers-from-article-titles>
- <https://www.searchpilot.com/resources/case-studies/the-best-title-tag-experiment>
- <https://www.w3.org/WAI/tutorials/images/>
- <https://www.w3.org/WAI/tutorials/images/decision-tree/>
- <https://www.w3.org/WAI/tutorials/images/decorative/>
- <https://www.w3.org/WAI/tutorials/images/functional/>
- <https://www.w3.org/WAI/tutorials/page-structure/headings/>
