# Rules: On-page SEO

[All rules](README.md) · Generated from [rules.json](rules.json).

## onpage-headings-two-records

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

Judge a page's headings in two separate records and name the publisher on each. Accessibility record (W3C WAI Headings tutorial): headings are nested by rank and skipping a rank on the way down should be avoided where possible, with W3C's two stated exceptions; the benefit W3C names is in-page navigation. Search record (Google Search documentation): Google states no ideal amount of headings and says that, from Google Search's perspective, it doesn't matter if headings are used out of order; it asks for headings to help users navigate. Do not report one record as the other.

**Use it when**

- A page's heading outline (rank and text, in document order) is supplied and a heading change is being audited or proposed.
- Or a tool flag or a claim about headings (for example 'multiple H1', 'hierarchy error') is supplied and a conclusion is asked for.

**Do not**

- Do not say Google requires a single h1 or penalises several, and do not say Google allows any number without consequence: the checked pages state neither. No h1 count was found on the Google pages or in the W3C tutorial, and that silence is a gap, not a ruling either way.
- Do not confirm that several h1 elements 'confuse Google' or that strict heading hierarchy is 'the rule for SEO': the checked Google pages say order doesn't matter from Google Search's perspective and name no ideal amount. Report the h1-count claim as unsupported by the checked pages, not as disproved.
- Do not say heading order has no value: W3C's navigation benefit stands apart from Search, and Google's own page calls semantic order fantastic for screen readers.
- Do not present W3C's nesting advice as a Google requirement, a ranking rule or a mandatory WCAG requirement: the tutorial's wording is should be avoided where possible, and the WCAG text was not checked.
- Do not give a ranking verdict on headings in either direction, and do not promise a ranking or traffic change from fixing them: Google's doesn't matter is about order only, and no sentence on the ranking effect of headings was found.
- Do not treat going back up a rank when a section closes (h4 then h2) as the same thing as skipping a rank on the way down (h2 then h4).
- Do not extend Google's statement on heading order to other HTML elements (team's reading: the passage is about headings).
- Do not read the title-link passages as a ranking statement or as a single-h1 requirement: they are an example of why one prominent main title helps, saying headings and the main visual title are among the sources of the title link and that with multiple large, prominent headings Google may use the first one.
- Do not re-run the displayed title link check here; use title-and-snippet-display-not-guaranteed.
- Do not edit the page: report and propose only.

**Exceptions**

- W3C: it is ok to skip ranks when closing subsections, for example an h2 that begins a new section can follow an h4.
- W3C: in fixed sections of the page such as sidebars, heading ranks should not change with the ranks in the content area; consistency across pages is more important there.

**Steps**

1. List the headings in document order with their rank and text, and mark which sit in fixed sections such as a sidebar if that is supplied.
2. Accessibility record (W3C): note each skip of rank on the way down (for example h2 followed directly by h4); do not count a return up when a section closes; apply the fixed-section exception. Label every line of this record W3C WAI tutorial.
3. Search record (Google): record that Google names no ideal amount of headings and says out-of-order headings don't matter from Google Search's perspective. Record no ranking finding in either direction.
4. Visible title, only if asked or if several large headings compete: record whether the page has one clear main visual title; if not, note that Google may use the first heading for the title link, and hand the displayed-title check to title-and-snippet-display-not-guaranteed.
5. Report the two records side by side with their publisher, the proposal (if any) under the accessibility record, and what was not supplied.

**Record:** Per page: heading list with ranks; accessibility record (downward skips found, exceptions applied, publisher W3C); Search record (publisher Google; no ranking finding); main visual title clear (yes / no / unknown)

**If something is missing:** If the heading outline is not supplied, or only a tool flag such as 'multiple H1' or 'hierarchy error' is given, report both records as unknown and ask for the outline; do not pass or fail the page on the flag and do not confirm it as a cause of ranking.

**Sources:** [1](https://www.w3.org/WAI/tutorials/page-structure/headings/) · [2](https://developers.google.com/search/docs/fundamentals/seo-starter-guide) · [3](https://developers.google.com/search/docs/appearance/title-link)

## onpage-image-alt-missing-empty-or-function

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

For each image flagged for alt, record three things separately before proposing any text: (1) the state of the alt attribute: absent, present but empty, or holding text; (2) the role of the image as the W3C WAI images tutorials describe it: decorative or redundant, contributing meaning, or functional; (3) for an image inside a link or button, whether the destination or action would still be understood with the image removed, that is, whether the same control also contains equivalent text and the image adds no other information. An image is not functional merely because it sits inside a link or button. Then report the W3C tutorial outcome for that combination. This is accessibility guidance from W3C tutorials; it is not a WCAG conformance ruling and not a Google ranking rule. What Google's link documentation says about image links is kept as a separate record.

**Use it when**

- An audit or tool lists images with an alt problem, or an editor asks whether an image needs alt.
- Or a link or button whose only content is an image is being reviewed (this rule owns the alt decision for image links and image buttons).

**Do not**

- Do not treat an empty alt as an error by itself: W3C's decision tree gives an empty alt as the outcome for purely decorative images and for content redundant to real text nearby.
- Do not treat an absent alt attribute as the same thing as an empty one on a decorative image: W3C's Decorative Images tutorial says an empty alt should be provided and leaving the attribute out is not an option.
- Do not call an image functional merely because it is inside a link or button: W3C's tree first asks whether it would be hard or impossible to understand what the link or button does if the image wasn't there.
- Do not accept an empty or absent alt on an image that is the only content of a link or button: W3C says missing or empty alt on functional images creates significant problems and the text alternative should convey the destination or the action taken; Google's link page separately carries an example labelled Bad (empty alt text and empty link text).
- Do not describe the appearance of an image that is the only content of a link (for example 'logo'): a lone linked logo names its destination (W3C's examples: 'Example.com homepage' rather than 'Example.com logo').
- Do not allow an empty alt on an image in a link or button unless the same control contains equivalent text and the image adds no other function or information. In supplied markup, a separate element outside the link is not that link's text: this is the team's limited reading (W3C's example has the text within the link), and it is not a ruling on every way a control can get an accessible name.
- Do not decide when the control may be labelled some other way or the markup is unclear: ask for the markup and context and withhold the decision.
- Do not call a graph or complex image complete because it has a short alt: W3C's tree says to include its information elsewhere on the page, and the detailed W3C page was not checked.
- Do not call a W3C tutorial outcome a mandatory WCAG requirement, a legal requirement or a conformance failure: only the tutorials were checked.
- Do not present any of this as a Google ranking factor or promise a Search gain.
- Do not bulk-insert alt strings from filenames, titles or keywords to clear a count (team practice).
- Do not write the alt wording here for an image that contributes meaning; that is onpage-image-alt-wording-after-role.
- Do not treat a tool's count as accurate or inaccurate without the markup (team practice).

**Exceptions**

- W3C's decision tree states it does not cover all cases; for an image whose use is not listed, say so and do not force a role.
- Team decision, not a W3C statement: images of text are out of scope for this rule in this round (no evidence point covers them); report such an image as needing a separate look.
- Graphs and complex information: W3C's tree says to include the information elsewhere on the page; the detailed W3C page was not checked, so report the image as needing a separate look.

**Steps**

1. Get the img markup and its parent: is the image inside a link or button, and what else is inside that same control?
2. Record the attribute state: absent / empty / text (quote the text).
3. Image inside a link or button: apply W3C's test before naming a role. With the image removed, is what the link or button does still understood from text inside the same control?
4. Not understood without the image (for example the image is the only content): the image is functional. Alt should convey the destination of the link or, for a button, the action taken, not the image's appearance (W3C). Absent and empty are both a problem here (W3C); propose text naming the destination or action.
5. Still understood, because the same control contains equivalent text and the image adds no other information: the image is redundant and an empty alt is W3C's own example. In supplied markup, text in a separate element outside the control is not that control's text (team's limited reading).
6. Unclear, or the control may be labelled some other way that is not shown: ask for the markup and context and withhold the decision.
7. Image not in a link or button: record the role from supplied context as contributes meaning, decorative or redundant to real text nearby, or unknown.
8. Decorative: empty alt is the W3C outcome; an absent attribute should become an empty one, not descriptive text.
9. Contributes meaning: alt text is needed (W3C); hand the wording to onpage-image-alt-wording-after-role. Graph or complex information: note that the information belongs elsewhere on the page as well.
10. Report per image: state, role, W3C outcome, proposed action, what was not supplied. For image links add the Google record as a separate line, labelled Google Search documentation.

**Record:** Per image: attribute state (absent / empty / text); for images in a link or button, destination or action understood without the image (yes / no / unknown); role (functional / contributes meaning / decorative or redundant / unknown); W3C outcome; separate Google note for image links

**If something is missing:** If only a count or a flag is supplied (for example '312 images without alt'), draw no per-image conclusion and ask for a sample with markup and link context. If the markup is supplied but the role cannot be told, or it is unclear whether a link or button is understood without the image, record the attribute state, report the role as unknown, ask for the markup and context, and propose no text.

**Sources:** [1](https://www.w3.org/WAI/tutorials/images/decision-tree/) · [2](https://www.w3.org/WAI/tutorials/images/functional/) · [3](https://www.w3.org/WAI/tutorials/images/decorative/) · [4](https://developers.google.com/search/docs/crawling-indexing/links-crawlable)

## onpage-image-alt-wording-after-role

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

After onpage-image-alt-missing-empty-or-function has classed an image as contributing meaning, write or review its alt as brief text that conveys what the image means in the context of its page. Keep two records. W3C WAI tutorials: a brief description that conveys the image's meaning; text alternatives describe the information or function the image represents. Google Search documentation: short but descriptive text that explains the relationship between the image and the content; useful, information-rich, using keywords appropriately and in context of the page; avoid filling alt attributes with keywords. A keyword belongs only where it is part of a true description of the image (team's reading of the two records).

**Use it when**

- The image has been classed as contributing meaning (informative) under onpage-image-alt-missing-empty-or-function.
- Alt text for it is being written, or a proposed alt text is being reviewed.

**Do not**

- Do not set a keyword quota, a minimum or a maximum number of keywords, or require a target keyword in the alt: no checked page gives a count.
- Do not state an alt length limit in characters or words: the pages say brief and short and give no number.
- Do not state or estimate a ranking effect of alt text, in either direction: Google's pages say alt text helps understand what the image is about, and no sentence on ranking was found.
- Do not describe the strength of a filename in your own words or as a ranking factor: Google's words are that a filename can give very light clues about the subject matter. Do not offer a filename as a substitute for alt text (team practice).
- Do not accept alt text made of keywords that do not describe what the image shows; Google says to avoid filling alt attributes with keywords and that it may cause the site to be seen as spam. Do not turn may into will.
- Do not present W3C's remark that images become indexable by search engines as a Google statement or as a guarantee of indexing, and do not present Google's sentences as accessibility requirements.
- Do not treat a short alt as sufficient for a graph or complex image; W3C's tree puts its information elsewhere on the page.
- Do not write descriptive alt for an image classed as decorative or redundant, and do not decide a linked image's alt here; both belong to onpage-image-alt-missing-empty-or-function.
- Do not invent what an image shows from its filename.

**Steps**

1. Confirm the role recorded by onpage-image-alt-missing-empty-or-function; if it is not 'contributes meaning', stop and return to that rule.
2. Read what the image shows (from the image or a supplied description) and the text around it on the page.
3. Write or check the alt: brief, true of the image, conveying what it means on this page.
4. Check keywords: each one must describe the image in context; remove lists and repeats.
5. Report the proposed text, and mark which line rests on W3C (brief description conveying meaning) and which on Google (relationship to the content; keywords appropriately, in context; no filling with keywords). State that no ranking effect is claimed.

**Record:** Per image: role confirmed (yes / no); proposed alt text; true of the image (yes / no / unknown); keywords present that do not describe the image (list); publisher label on each reason

**If something is missing:** If the image cannot be viewed and no description of it is supplied, do not write alt text; ask what the image shows. If the role is unknown, return to onpage-image-alt-missing-empty-or-function. If asked what alt will make the page rank, say no checked page states a ranking effect of alt text.

**Sources:** [1](https://www.w3.org/WAI/tutorials/images/decision-tree/) · [2](https://www.w3.org/WAI/tutorials/images/) · [3](https://developers.google.com/search/docs/appearance/google-images) · [4](https://developers.google.com/search/docs/fundamentals/seo-starter-guide)

## onpage-link-text-names-destination

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

Judge the visible text of each link by whether, read on its own, it says what the linked page is: its literal purpose and destination. Google's link documentation defines anchor text as the visible text of a link that tells people and Google something about the linked page, describes good anchor text as descriptive, reasonably concise and relevant, and gives 'Click here' and 'Read more' as too generic. For a link whose only content is an image, Google uses the image's alt as anchor text; that alt decision is made together with onpage-image-alt-missing-empty-or-function.

**Use it when**

- Link wording or link markup from a page is supplied and link wording is being written or audited. The target of a link may be missing; then only the text is judged.

**Do not**

- Do not state how much anchor text affects ranking: no sentence on a ranking weight of anchor wording was found on the checked page.
- Do not set a length limit for link text in characters or words: the page says reasonably concise and gives no number.
- Do not require exact-match keywords in link text and do not forbid keywords: Google says to write naturally and resist cramming every keyword, and gives no count.
- Do not judge link colour, underline or styling here: Google's definition does not mention them, and the accessibility question of colour was not checked in this round. Report it as out of scope.
- Do not draw conclusions from backlink or anchor-text reports with this rule; they are out of scope in this round.
- Do not decide the alt of an image-only link here alone; apply onpage-image-alt-missing-empty-or-function.
- Do not confirm what a destination page really contains from its URL or slug alone: that the text is true of the destination needs the target page's content or a stated description of it.
- Do not recommend the title attribute as link text: Google names it only as a fallback it can use when the a element is for some reason empty, and that is as far as the evidence goes.
- Do not treat a link that contains an img with no alt as an empty a element: the image is present, so the title fallback passage is not about it; the missing alt goes to onpage-image-alt-missing-empty-or-function.
- Do not use this rule for whether a link is crawlable or for internal-linking structure; those passages were not checked here. Do not edit the page.

**Exceptions**

- An a element that is empty (nothing inside it) has no link text to judge; report it as empty, not as generic. A title attribute on it is a possible fallback Google can use, within that passage only, not a fix.

**Steps**

1. List each link's visible text and its target; mark the target as not supplied where it is missing.
2. Read the text alone, out of context (Google's tip): does it say what the destination is? Mark generic text such as 'click here' or 'read more'.
3. If the content of the target page is supplied or stated, check that the text is true of that destination and propose wording that names it, written naturally. If only a URL or slug is given, or no target, keep the match with the destination unknown.
4. Check for crammed keywords: wording that forces in keywords the reader does not need to understand the next page.
5. Separate three things: an empty a element (nothing inside), a link holding only an image whose alt is missing or empty, and a link with text. Image-only links: record them and apply onpage-image-alt-missing-empty-or-function.
6. Report per link: text, target, finding (names destination / generic / empty / keyword-crammed / unknown), proposal. Attribute the reasons to Google's link documentation; claim no ranking effect.

**Record:** Per link: visible text; target; makes sense alone (yes / no); true of the destination (yes / no / unknown); image-only (handed over yes / no)

**If something is missing:** If the target of a link is not supplied, or only its URL or slug is known, judge the text alone (does it make sense on its own?) and keep its match with the destination unknown. If neither link wording nor markup is supplied, report link text as unknown and ask for the list of link texts with their targets.

**Sources:** [1](https://developers.google.com/search/docs/crawling-indexing/links-crawlable)
