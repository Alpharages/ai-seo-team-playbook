> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Reading GA4 numbers (v1, English)

**Status: v1, 24 December 2026 (date of activation). All five `ga4-` rules are active in `approved_rules` in the database (on Codex's verdict). The result of the agents' tests is a separate matter. For diagnosis only. No setting in GA4, Search Console or Google Ads may be changed without the owner's separate permission.**

**English translation of an internal file v1. File names below refer to that folder.**

The rules hold both sentences from Google's pages and the team's reading. Where "team" is written below, it is not a Google requirement; use that same name in the report.

## Team checklist

1. **Scope first, then the number.** With every source, medium or channel figure write the report and the prefix: "First user" (User acquisition, where the user came from the first time), "Session" (Traffic acquisition, both new and returning users), no prefix (event scope, credit for the key event). "No prefix" means that the full original name of the GA4 dimension has no prefix; if it is an incomplete export or someone's shortened word, that column's own scope is unknown. If the report is known but the column name is incomplete, state the usual scope of the report (User acquisition: user scope; Traffic acquisition: session scope) and write that the scope of that particular column is unknown. If neither name nor report is supplied, scope is unknown.
2. **For a question about paid traffic, source alone is not enough.** Write source, medium and the supplied channel label separately. If the medium is missing, ambiguous or custom, the paid part is unknown (the team's decision); ask for the session channel and the tagging record; still state the scope. Report the supplied channel label as it is, but do not derive from it that the tagging is correct or how many visitors are new.
3. **Landing page: dimension and metric apart.** The dimension is the page of the first pageview in the session. Write the name of the metric separately; if the name is not supplied, do not interpret the number. Do not assume any "default" metric.
4. **Three separate questions about parameters:** ordinary query parameters (the pages are silent), UTM being displayed, UTM being collected. If no UTM shows in the landing page value, that is not evidence of a fault in tagging, collection or a redirect. The general definition does not mean that every parameter survives; the UTM exception is only for the two dimensions in Google's note: "Landing page + query string" and "Page path + query string" (the note does not mention plain "Landing page"). If a UTM shows in a supplied Page location, that observation stands. Ask separately for Page location and for Session source, medium and campaign, and for each record write only what shows in it. The name of a Session campaign alone is evidence neither of raw UTM collection nor of which hop removed a parameter. What a redirect removed is unknown without a tested chain.
5. **Search Console link: two reports, four things apart.** This step is only for the Queries report and the Google organic search traffic report; the other reports of the link are outside it. The menu, the record of the link and the dates are separate fields: if the publication state is unknown, a supplied link date still stands; do not count a clear "not linked" as "not supplied". History (16 months at most), earliest date (the later of stream creation and site verification), delay (48 hours after Search Console collects), menu (the collection is unpublished by default and publication is managed in the Library). If a report is not in the menu, do not call the link failed. On backfill say neither yes nor no.
6. **Do not join queries and landing pages.** Do not assume on your own that a landing page's key events are organic or belong to a query. Assigning key events or conversions to a query is not supported by these reports (the team's limit). For clicks and sessions use `gsc-clicks-and-analytics-sessions-differ`. Do not apply Search Console's row limit or time zone here on your own. The Analytics dimensions that work with Search Console metrics ("Landing page + query string", "Country", "Device category") are only for the Google organic search traffic report; do not apply them to the Queries report.
7. **DebugView: an observation of that device only.** Write the device, the method of debug mode, the property and stream, consent and the time. 60 seconds and 30 minutes are display windows only. For an empty view, four checks: debug mode, DEBUG DEVICE, consent, stream (the stream check is the team's). No verdict of "broken", and no decision to roll back or change a filter.
8. **Key event and Ads conversion apart.** Name the product with every number. Four separate checks: account link, auto-tagging, whether the conversion was created from this same key event, whether it is used in bidding. This step is for Ads conversions created from a GA4 key event. Keep a supplied number or fact; only the missing field is unknown. A difference alone does not prove a tracking error; the reasons Google lists are only possible reasons, and even finding the settings is not in itself evidence of one particular cause. Do not apply the counting method of Analytics to Ads.

## Parts still on hold

See the HOLD list in `draft-notes.md`. The names of the dimensions are now confirmed from the supplement (`page-evidence-1-supplement.md`, GS1 to GS4). Still on hold in particular: the names of the metrics in the Queries report, the row limit, the time zone, backfill, and the method of using a conversion in bidding.

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).


Pages behind the rules named above:

- <https://ipullrank.com/why-google-search-console-google-analytics-data-never-matches>
