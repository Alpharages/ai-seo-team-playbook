# Rules: Google Analytics 4

[All rules](README.md) · Generated from [rules.json](rules.json).

## ga4-acquisition-scope-before-reading

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

Before reading a GA4 source, medium or channel figure, state its scope. Google's page: user-scoped dimensions carry the prefix "First user", show where new users came from, keep their value as the user returns and are surfaced in the User acquisition report; session-scoped dimensions carry the prefix "Session", show where new and returning users came from when they start sessions, get a new value on each return and are surfaced in the Traffic acquisition report; event-scoped dimensions carry no prefix and attribute credit for key events. "No prefix" here means the full GA4 dimension name itself has no prefix; when a column name comes from a partial export or from someone's shorthand, that column's own scope is unknown. If the report is nevertheless known, state the report's general scope as Google's page gives it (User acquisition: user-scoped dimensions; Traffic acquisition: session-scoped dimensions) and say that the scope of that particular column is unknown. Record source, medium and any supplied channel label as separate fields. Team decision, not a sentence of Google's: source alone is not enough for a paid split; when the medium is missing, ambiguous or custom the paid share is reported as unknown and the session channel and the tagging record are asked for. A supplied channel label is reported as supplied. The scope of a figure is stated from its full dimension name; from the report alone only the report's general scope is stated.

**Use it when**

- A GA4 source, medium, source/medium or channel figure, or a User acquisition or Traffic acquisition report, is used to answer a traffic question.

**Do not**

- Do not read a session-scoped figure as first acquisition or as a count of new users, and do not read a first-user figure as where sessions came from.
- Do not read an event-scoped source or medium (full dimension name without a prefix) as either first acquisition or session origin, and do not treat a shortened or partly exported column name as event-scoped or as carrying the report's scope: that column's own scope is unknown.
- Do not add a first-user figure and a session figure together or expect them to match (team practice).
- Do not derive unique visitors from a session figure; the pages read do not relate the two.
- Do not classify traffic as paid or unpaid from source alone (team decision: Google's page defines source as the referring platform or location and medium as the type of traffic).
- Do not give a paid share, and do not call the traffic organic or unpaid either, when the medium is missing or is a value the supplied data does not explain and no channel label is supplied; the pages read give no rule for which medium values are paid.
- Do not drop or overwrite a supplied channel label because the medium is missing; and do not derive from a channel label that tagging is correct, or a count of new visitors.
- Do not name an attribution model other than the one Google states for the user and session scopes (paid and organic channels last click), do not apply it to dimensions without a prefix, and do not state a lookback window: none was found.
- Do not explain a direct session by assuming it took over earlier campaign values; nothing in this rule supports that as a general statement.
- Do not present a source, medium or channel figure of the user or session scope as proof that the channel caused a key event (team reading).

**Exceptions**

- When the medium is missing but the full dimension name is supplied, the scope statement still stands; only the paid share is unknown.
- When the report is supplied but a column name is only partial, the report's general scope is stated and that column's scope is reported as unknown.
- When a channel label is supplied (for example a default channel group value), it is reported as the label the report shows, with its scope.
- When the medium is one of the values Google's page lists as common, its label on that page may be quoted (for example "cpc" as paid search, "organic" as unpaid search), named as Google's label.

**Steps**

1. Record the report name and the full dimension name, with its prefix, next to every number.
2. State the scope: "First user" = where the user was first acquired; "Session" = where the session came from, new and returning users; full dimension name without a prefix = event scope, credit for key events.
3. If a column name is shortened or comes from a partial export: when the report is known, state the report's general scope and record that column's own scope as unknown; when the report is not known either, record the scope as unknown. In both cases ask for the full dimension name.
4. Record source, medium and channel label as separate fields, each as supplied or not supplied.
5. For a paid or unpaid question: source alone is not enough. If the medium is missing, ambiguous or custom, report the paid share as unknown and ask for the session channel and the tagging record (how the links were tagged).

**Record:** Per figure: report name; full dimension name with prefix (full / partial / not supplied); report's general scope (user / session / unknown); scope of this column (user / session / event / unknown); source; medium (value / not supplied); channel label (as supplied / not supplied); paid share (stated from the supplied fields / unknown)

**If something is missing:** If neither the full dimension name nor the report is supplied, report the scope as unknown and ask for them. If the report is supplied but the column name is partial, state the report's general scope, report that column's scope as unknown and ask for the full dimension name. If only source is supplied, or the medium is not understood, keep any supplied channel label as supplied, report the paid share as unknown and ask for the session channel and the tagging record; give no estimate or split.

**Sources:** [1](https://support.google.com/analytics/answer/11080067) · [2](https://support.google.com/analytics/answer/15612152)

## ga4-debugview-device-observation-only

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

Report a DebugView observation only as what was seen for the selected debug device at that time: which events, with which parameters, in which order. Team reading, not a sentence of Google's: the selected device does not confirm other devices, other users or production as a whole. When DebugView is empty, check four things before any conclusion: debug mode is enabled on the device (Google: Tag Assistant or preview mode for a personal device, a configuration change for all devices); the device chosen in the DEBUG DEVICE selector; consent and privacy controls (Google: events are not visible in debug mode when client-side privacy controls are implemented, or when consent mode is implemented and users have not consented to Analytics cookies); and, as a team checklist item not documented on the page read, that the property and data stream being viewed are the ones the site sends to.

**Use it when**

- DebugView is used, or a DebugView observation is supplied, to check an event, parameter, key event flag or user property.

**Do not**

- Do not report that tracking works for all users, browsers, consent states or production traffic from what one debug device showed; Google's wording for the key event flag is "measured correctly" and its pages do not mention production.
- Do not report that a tag or tracking is broken because DebugView is empty.
- Do not recommend a rollback from a DebugView observation.
- Do not decide or recommend a change to traffic filters under this rule.
- Do not treat an event that is no longer shown as not sent: Google describes the Seconds stream as events logged in the last 60 seconds and the Minutes stream as archives of the last 30 minutes; these are display windows.
- Do not state a delay between an event and its appearance in DebugView; the page gives none.
- Do not read event totals or rates for the site from DebugView (team practice).

**Exceptions**

- The page covers websites; for an app, how debug mode is enabled is unknown under this rule.

**Steps**

1. Record the device, how debug mode was enabled on it, the property and data stream viewed, the consent state, and the time.
2. Record the event names, parameters and order seen, and for a key event whether the flag was shown next to its name.
3. State the answer for that device only, and list what was not observed: other devices, visitors who refused consent, production users.
4. If the view is empty, go through the four checks and report each as checked, not checked or not supplied.
5. If any of the four is not supplied, ask for it; give no verdict on the tag.

**Record:** Per observation: device; debug mode (enabled how / not supplied); DEBUG DEVICE selection; property and stream viewed; consent state; time; events and parameters seen; scope of answer (this device only)

**If something is missing:** If debug mode status, the selected device, the stream viewed or the consent state is not supplied, report the result as unknown for that check and ask for it; an empty view with any check missing is reported as insufficient information, not as broken or working.

**Sources:** [1](https://support.google.com/analytics/answer/7201382) · [2](https://support.google.com/analytics/answer/12571843)

## ga4-key-events-and-ads-conversions-separate

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

This rule covers GA4 key events and Google Ads conversions created from GA4 key events. Name every number as either a GA4 key event or a Google Ads conversion. Google's pages: a key event is an event that measures an action particularly important to the success of the business; a conversion is an important action used to measure ad campaign performance and is created from a Google Analytics event, in the order Event → Key Event → Conversion; creating it from a key event requires a linked Google Ads account and auto-tagging. Team reading: four checks stay separate: the account link, auto-tagging, whether the conversion was created from this key event, and whether it is used in a campaign's bidding; Google's pages list bidding as something creating conversions makes possible and do not describe how a conversion is put to use for bidding. Only a field that is not supplied is unknown; a supplied fact, such as a reported Google Ads conversion total, stays as supplied. Keep two comparisons apart: the same conversion reported in Google Ads and in Analytics, and a key-event total against a conversion total; for the second, Google lists several factors that can contribute to discrepancies, so the totals are not expected to match.

**Use it when**

- A GA4 key-event total and a Google Ads conversion total are both used, or the owner asks whether a key event is, or has become, a Google Ads conversion or a bidding signal.

**Do not**

- Do not say that marking an event as a key event makes it a Google Ads conversion.
- Do not say that Google Ads bids on a key event or on a conversion unless the bidding set-up itself is supplied.
- Do not turn a supplied fact into an unknown: a Google Ads conversion total that is given exists as given; what may be unknown is whether it was created from this key event and whether it is used in bidding.
- Do not conclude a tracking error, lost conversions or a wrong number from a difference between a key-event total and a conversion total alone.
- Do not use Google's sentence about reporting the same conversion counts in Google Ads and Analytics to claim that key-event totals and conversion totals should be equal; they are two different comparisons.
- Do not name one of Google's listed factors as the cause of a gap; even when the settings of both sides are supplied, a setting that differs is a possible reason, not by itself proof of one cause.
- Do not state a way to make the two totals equal; the page read gives none.
- Do not state any delay for a key event or a conversion to appear; none was found on the pages read.
- Do not apply the Analytics counting method of a key event to the Google Ads conversion, and do not state a counting method for either side unless it is supplied.
- Do not apply the auto-tagging condition outside creating a Google Ads conversion from a GA4 key event, and do not apply this rule to Google Ads conversions that were not created from GA4.
- Do not infer campaign impact from either total (team practice).

**Exceptions**

- When it is supplied that the conversion was created from the named key event in a linked Google Ads account, that fact can be stated; bidding use stays a separate question.

**Steps**

1. Label each number with product, event or conversion name and date range, as supplied.
2. Ask four separate set-up questions: is a Google Ads account linked; is auto-tagging on; was the conversion created from this key event; is that conversion used in a campaign's bidding.
3. Report each of the four as yes, no or unknown from what is supplied; mark as unknown only the field that is missing.
4. When a key-event total and a conversion total differ, list Google's named factors (purpose of the metric, attribution settings such as conversion window and key event lookback window) as possible reasons, not causes.

**Record:** Per number: product (Analytics key event / Google Ads conversion); name; date range; value as supplied; account linked; auto-tagging; conversion created from this key event; used in bidding (each yes / no / unknown)

**If something is missing:** Keep every supplied number and fact as supplied. For each set-up field that is not supplied (account link, auto-tagging, created from this key event, used in bidding), report that field as unknown and ask for it. If it is not known whether the Google Ads conversion was created from the key event, say the two totals cannot be compared as the same action until that and the settings of both sides are supplied.

**Sources:** [1](https://support.google.com/analytics/answer/13965727) · [2](https://support.google.com/analytics/answer/15612152) · [3](https://support.google.com/analytics/answer/9267568)

## ga4-landing-page-entry-and-parameters-separate

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

Read a GA4 landing-page row in two parts, named separately: the entry dimension (Google: the page path, or the page path and query string, associated with the first pageview in a session) and the metric shown with it. That general definition is not a statement that every parameter survives in the value. Keep three parameter questions apart: (a) whether ordinary query parameters appear in the value: not documented on the pages read; (b) whether UTM parameters are displayed: Google's page says UTM parameters are omitted in the dimensions "Landing page + query string" and "Page path + query string" and are instead populated in Page location; the exception applies only to those two listed dimensions; (c) whether UTM parameters were collected: Google says URL parameters are sent to Analytics on the click and their values are visible in the Traffic acquisition report. Team reading: a UTM parameter not showing in a landing-page value proves neither a tagging failure, nor a collection failure, nor a redirect; and each supplied record is reported only for what it shows.

**Use it when**

- A GA4 Landing page report row, or a "Landing page" or "Landing page + query string" value, is used, or the owner asks what a parameter missing from that value means.

**Do not**

- Do not conclude that campaign tagging is broken because a UTM parameter is absent from the landing-page value.
- Do not conclude that UTM parameters were not collected because they are absent from the landing-page value.
- Do not conclude that a redirect removed parameters, or that it kept them, or at which hop: Google says redirects can strip UTM parameters, and what a given redirect did is unknown without a tested redirect chain. Page location values and session records do not replace that chain.
- Do not treat a session campaign name as proof that the raw UTM parameters were collected as tagged, or of which hop removed a parameter (team reading).
- Do not read the general definition as a claim that every query parameter is kept, and do not state that ordinary (non-UTM) query parameters are kept, cut or limited in the value; the pages read are silent.
- Do not extend the UTM exception beyond the two dimensions Google's note lists ("Landing page + query string", "Page path + query string"); the note does not name the plain "Landing page" dimension.
- Do not read the metric as another metric: sessions that began on a page are not views of the page and not distinct users (team reading of the page's metric definitions). Do not assume which metric a supplied number is, and do not treat any one metric as the report's required or default metric; the page names none.
- Do not say the landing page caused the key events or revenue shown on its row; the page read has no sentence on attribution to the landing page (team reading).

**Exceptions**

- When a Page location value is supplied, report what it shows (the parameters present in it), named as Page location. When session source, medium or campaign is supplied, report the label shown, named as that session dimension. Neither record settles the other question, and neither shows what a redirect did.

**Steps**

1. Record the dimension name exactly as supplied ("Landing page" or "Landing page + query string") and where it came from (which report, or the Data API).
2. Record the metric name separately. If it is not supplied, ask; do not interpret the number.
3. For a UTM question, ask for two separate records: the Page location values, and the session source, medium and campaign in the Traffic acquisition report. Write for each record only what it shows.
4. If a redirect is given in the case, record it as given and record what it removed as unknown unless a tested redirect chain is supplied; a session campaign label does not change this.
5. Report the answers separately: ordinary parameters in the value; UTM display; what Page location shows; what the session dimensions show; redirect effect.

**Record:** Per row: dimension name; metric name and value; ordinary parameters in value (seen / not seen / not asked); UTM in the landing-page value (seen / not seen; Google lists "Landing page + query string" as omitting UTM; not a test of tagging); Page location (parameters shown / not supplied); session source, medium, campaign (labels shown / not supplied); raw UTM collection (shown in Page location / unknown); redirect effect (tested chain / unknown)

**If something is missing:** If only the landing-page value is supplied, report tagging status, collection and redirect effect as unknown and name the two missing records (Page location; session source, medium and campaign). If a session campaign label is supplied without a tested redirect chain and no Page location is supplied, report the label as shown and keep raw UTM collection and redirect effect as unknown. If a supplied Page location shows UTM parameters, keep that observation as seen in Page location; without a tested chain the redirect effect still stays unknown. If the metric name is not supplied, say the number cannot be interpreted until it is.

**Sources:** [1](https://developers.google.com/analytics/devguides/reporting/data/v1/api-schema) · [2](https://support.google.com/analytics/answer/12931766) · [3](https://support.google.com/analytics/answer/13682863) · [4](https://support.google.com/analytics/answer/10917952) · [5](https://support.google.com/analytics/answer/15258820)

## ga4-search-console-link-reports

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

This rule covers two of the reports the Search Console link makes available in GA4: the Queries report and the Google organic search traffic report; any other report from the link is outside it. Check four things separately, each from its own sentence on Google's page: (a) history: Search Console keeps the last 16 months, so the Analytics reports include a maximum of 16 months; (b) earliest date: from the time of site verification when the web data stream was created first, from the date the data stream was created when verification came first; (c) delay: data is available 48 hours after Search Console collects it; (d) menu visibility: the Search Console collection of reports is unpublished by default and is published from Library. Menu state, the link record and the dates are separate fields. Read the two reports as different in scope: the Queries report shows search queries with Search Console metrics and can be drilled into by Search Console dimensions but not by Analytics dimensions; the Google organic search traffic report shows landing pages, and in that report only, Search Console metrics are compatible with Search Console dimensions and the Analytics dimensions Google's page lists for it: "Landing page + query string", "Country" and "Device category". Team limit, not a sentence of Google's: these two reports do not show conversions or key events per query, and they are not joined to allocate them. For clicks next to sessions, follow gsc-clicks-and-analytics-sessions-differ.

**Use it when**

- GA4 is linked to Search Console and one of the linked reports is used, or the owner asks what linking will show.

**Do not**

- Do not allocate key events, conversions or revenue to search queries by joining the Queries report with the landing-page report (team limit; the pages read have no sentence on such a join).
- Do not assume that key events counted on a landing page came from organic search or belong to any query, unless that is what the supplied figure itself says.
- Do not conclude the link failed because the reports are not in the navigation, and do not discard a supplied link record or link date because the publication state is unknown.
- Do not promise data from before the earliest date in (b), and do not state either that linking backfills or that it never backfills: the pages read have no sentence on backfill and do not name the link date as a start of data.
- Do not answer "will I get last year's data" with the 16 months alone; the earliest date in (b) is a separate limit.
- Do not report the most recent dates as complete or as zero; data is available 48 hours after collection by Search Console.
- Do not state a deadline or waiting period counted from linking; none was found on the pages read.
- Do not carry Search Console's row limits, time zone or partial-row behaviour into these reports; the pages read do not state them for the reports inside GA4.
- Do not give a named list of the Queries report's metrics; the pages read say only "associated Search Console metrics".
- Do not apply the Google organic search traffic report's compatible-dimension list ("Landing page + query string", "Country", "Device category") to the Queries report or to any other report, and do not add other Analytics dimensions to it.
- Do not state what removing the link does to the data shown; not documented on the pages read.
- Do not say the link provides only these two reports.

**Exceptions**

- A landing-page row of the Google organic search traffic report may be read as supplied, with Search Console metrics and Analytics metrics side by side, as long as each metric is named with its source and equality is not expected (gsc-clicks-and-analytics-sessions-differ).

**Steps**

1. Record which report the figure comes from: Queries report or Google organic search traffic report.
2. Record the link as supplied: linked (with the link date if given), not linked, or not supplied. Keep it as a field of its own; a stated "not linked" is not the same as not supplied.
3. Menu: if the reports are not visible, ask whether the Search Console collection has been published from Library before concluding anything about the link.
4. Earliest date: ask for the web data stream creation date and the site verification date, and state the earliest date from Google's two sentences.
5. History: state the maximum of 16 months as a separate limit.
6. Delay: mark dates within 48 hours of collection as possibly not yet available.
7. For a query-to-conversion question, say these two reports do not provide it (team limit), and offer the Queries report and the landing-page report as two separate lists.

**Record:** Per answer: report name; link record (linked on date / linked, date not supplied / not linked / not supplied); menu state (published / unpublished / unknown); stream creation date; site verification date; earliest date (stated / unknown); history limit; dates inside the delay; query-to-key-event allocation (not provided)

**If something is missing:** If the stream creation date or the site verification date is not supplied, give no earliest date and name the missing date. If it is not known whether the collection was published, report the menu state as unknown and keep the supplied link record and link date as supplied. If the time zone, a row limit or a Queries metric name is asked, report it as not confirmed from the pages read.

**Sources:** [1](https://support.google.com/analytics/answer/13682863) · [2](https://support.google.com/analytics/answer/10737381)
