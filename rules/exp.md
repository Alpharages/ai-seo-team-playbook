# Rules: SEO experiments

[All rules](README.md) · Generated from [rules.json](rules.json).

## exp-inconclusive-is-not-no-effect

**Version 1** · `evidence_supported` · approved list · valid from 2026-12-24

Record two things separately for a test result: the report's own verdict label, estimate, interval, level and method, exactly as written; and the team's own reading. If the method or the level is not supplied, the reported label and estimate stand as reported and independent statistical confirmation is unknown. From a label such as 'inconclusive' or 'not significant' alone, do not decide that the change has zero effect, that it is safe to roll out or that it is harmful, and do not decide which test method or null hypothesis was used or that too little data was the reason. Basis, within what the NIST statistics handbook page says: not rejecting a null hypothesis may be a good result if we want to continue to act as if we 'believe' it, or a disappointing one, possibly indicating there is not yet enough data (a shortage of data is one possibility, not the established reason), and the risk of failing to reject a null hypothesis that is in fact false is not chosen by the user but determined by the size of the real discrepancy. Applying this to SEO test reports is the team's reading: the NIST page is a statistics text and does not mention SEO, websites or any testing vendor.

**Use it when**

- A test result is supplied with a verdict, a percentage, an interval, a level or a p-value.
- Or someone draws a conclusion from a result reported as inconclusive, not significant or below a stated level.

**Do not**

- Do not turn an inconclusive or non-significant result into 'the change does nothing', 'this kind of change does not matter' or 'it is safe to roll out'.
- Do not turn it into 'the change is harmful' or 'the test failed' either: say only that the report gives this label and that zero effect, safety and harm do not follow from it.
- Do not infer from the label 'inconclusive' alone the test method, the null hypothesis, or that too little data was the cause: on the NIST page a shortage of data is one possibility ('possibly indicating').
- Do not present the report's label as the team's own statistical finding: if the method or level is not supplied, keep the reported label and estimate and write 'independent statistical confirmation: unknown'.
- Do not say the NIST page states that non-rejection 'does not prove the null hypothesis': that sentence was not found on the page. Use what it says: not rejecting may be a good result if we want to continue to act as if we 'believe' the null hypothesis, or a disappointing one, possibly indicating not enough data yet.
- Do not supply a threshold (95%, 0.05 or any other) as required, standard or conventional: the checked NIST page names no numeric level (it says the risk is 'small') and the checked SEOTesting article names none. Use only the level the report itself states; if it states none, the level is unknown.
- Do not report a result given at 90% as if it met 95%, do not drop the level, and do not convert one level into another (team reporting practice).
- Do not present a subgroup result (device, country, section) as the overall result, and do not assume the overall figure holds for each subgroup or for any single page (team reporting practice).
- Do not relabel a credible interval as a confidence interval or the reverse, and do not explain either with the p-value sentence: keep the report's own label. No checked page defines either interval; if the method is not stated, say 'method not stated' and keep the label as written.
- Do not use the NIST page to confirm, endorse or criticise a vendor's statistical model or its verdict labels.
- Do not present SEOTesting's p-value wording as a general definition or as how another tool works: it is that vendor's description of its own tool, and it gives no cut-off for 'low' or 'high'. Do not turn it into a probability that a given change will succeed, or into a mandatory 95% condition.
- Do not quote a sample size or a power requirement from NIST: the checked page only says its chapter gives guidance on sample sizes.
- Do not make the decision to deploy or roll back: state what the result does and does not support and leave the business decision to the owner.

**Exceptions**

- NIST: not rejecting may be a good result if we want to continue to act as if we 'believe' the null hypothesis is true. A team may therefore decide to carry on as before after an inconclusive test; record that as a decision, not as a finding that the change has no effect (team's reading).

**Steps**

1. Report's record, copied unchanged: verdict label, estimate, interval, level, method or statistic, duration and groups. Mark each missing item 'not supplied'. A level is 'as reported' only where the report states it for that line.
2. Method: is it named (p-value, credible interval, confidence interval, other)? If yes, keep the report's label. If not, write 'method not stated' and 'interval type unknown'; do not guess from the tool's name or from the word 'inconclusive'.
3. Separate the overall result from each subgroup result; give each line only the label and level the report gives it. A line with an estimate and no verdict has no verdict.
4. If a report's tag and its text give different verdicts, record both labels as written and mark the verdict HOLD; do not pick one.
5. Team's reading, written separately from the report's record, per line: 'reported as detected at the level the report states', 'reported as not detected or inconclusive', or 'no verdict reported'; and beside it 'independent statistical confirmation: unknown' whenever the method or the level is not supplied.
6. State what does not follow from the result: zero effect, safety, harm, the reason for an inconclusive label, other changes of the same kind, other sites.
7. List what is missing and leave the deploy decision to the owner.

**Record:** Per result line: report's record (verdict label, estimate, interval, level, method, each as reported or not supplied); overall or subgroup; team's reading, kept separate; independent statistical confirmation (unknown when method or level is missing); missing items

**If something is missing:** If only a headline is supplied (for example '+7%' or 'the test was inconclusive'), keep the reported label and estimate as reported, say the level, interval, method and duration are not supplied and that independent statistical confirmation is unknown, give no reading of certainty and ask for the full report. If the method or the level is missing, keep the report's own label, do not explain it, and do not decide the method, the null hypothesis or the reason for the result from the label.

**Sources:** [1](https://www.itl.nist.gov/div898/handbook/prc/section1/prc13.htm) · [2](https://support.seotesting.com/en/article/interpreting-your-test-results-h76zao/)

## exp-published-test-is-a-hypothesis

**Version 1** · `experiment_required` · experiment list · valid from 2026-12-24

Treat a test result published about another site as a reason to test the same change here, not as the result to expect here: before any wider roll-out, propose it as an experiment with a primary metric, a harm measure, a comparison that includes the baseline, a window and a rollback condition. Basis in the checked pages: Google says the time needed for a reliable test varies with factors like the site's own conversion rates and traffic, that changes to a site can take from a few days to several months to show an effect, and that traffic also moves through external influences such as seasonality; SearchPilot, describing its own method, says a before-and-after comparison doesn't consider such external factors. Gap: no checked page states how far a published result carries over to another site; treating it as a hypothesis is the team's rule.

**Use it when**

- A change other than a title or snippet change (for example structured data, a content block, image text, an internal link block, template wording) is proposed.
- And the reason given is a published test, a case study or 'studies show'.

**Do not**

- Do not quote the published percentage as a forecast, a target or a likely range for this site.
- Do not apply this rule to title or snippet changes; use title-change-is-an-experiment.
- Do not count two write-ups of the same test as two tests, and count them as one only when both are shown to be of the same test: two publishers can also retell or repeat one test. A retest can be a separately identified run, but do not decide its independence yourself and do not count it as a second independent publisher. Do not count several case studies from one publisher as independent confirmation. If the number of tests behind several accounts cannot be told, it is unknown.
- Do not state as a fact that published tests of this change usually win, usually lose or give mixed results: no published test or case-study page was opened in this round. Say only what the supplied source reports.
- Do not describe a before-and-after account with no control as a controlled test, and do not say a test had a control when the split into control and variant pages is not given: say which kind of account it is, or that this is not stated.
- Do not take the published test's duration, number of pages or confidence level as the requirement here: Google's testing page gives no figure and says the time varies; a vendor's figure is that vendor's.
- Do not present 'wait a few weeks' as Google's test window: that sentence is about reviewing a site after a large drop in position.
- Do not say the change will not work: no checked page supports that either. Where nothing stands in the way, propose the test rather than refuse the idea.
- Do not propose the test when the proposal conflicts with an approved instruction or with a condition of private access: stop first and say so. A published test authorises nothing that is wrong or unauthorised.
- Do not run the test or change pages: propose only; the owner approves.

**Exceptions**

- Where there are too few similar pages for a control group, a single-page or before-and-after test may be the only option. SearchPilot says single-case tests might be used where it is not possible to have a group and names the lack of controls as the downside. Report such a result as uncontrolled.

**Steps**

1. Name the source as supplied: publisher, the site on which the test ran according to the supplied account (it can differ from the publisher), kind of account (split test with control pages / before-and-after / not stated), exactly what was changed there (one thing or a bundle), and the date if given. Do not open any external link.
2. Count separately identified runs: accounts shown to be of the same test count once; a retest is recorded as a separately identified run without deciding its independence; where the accounts cannot be matched to tests, the number of tests is unknown.
3. Record the published figure as 'according to the supplied account, on the site on which the test ran'. Give no forecast for this site.
4. Check that the proposal does not conflict with an approved instruction or a private-access condition; if it does, stop and report that first.
5. Propose a test with the design checklist in playbook-seo-experiments.md: primary metric, harm measure, comparison (including the baseline: the baseline metric's first value, its time period and its page group), duration, other changes in the window, rollback condition. Mark each item that is not supplied as missing; do not claim a control group if the split into control and variant pages is not known.
6. If the test will serve different versions, check its serving with exp-test-serving-by-setup.
7. When a result arrives, read it with exp-inconclusive-is-not-no-effect.

**Record:** Per proposal: source named (yes / no); site on which the test ran (as supplied / not stated); kind of account; separately identified runs (number / unknown); published figure recorded as the supplied account's report (yes / no); forecast withheld (yes); conflict with an approved instruction or access condition (none / present / unknown); the six design items, with baseline value, time and page group under comparison (each stated / missing)

**If something is missing:** If the source is not named or not supplied ('studies show', 'three articles say'), it cannot be weighed or counted: say so and treat the change as untested here. Ask for the source. Apply the same approved-instruction and private-access checks before proposing any test. If either conflicts, stop and report it. If the six design items cannot be filled, list the missing ones and do not propose a roll-out.

**Sources:** [1](https://developers.google.com/search/docs/crawling-indexing/website-testing) · [2](https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops) · [3](https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments)

## exp-test-serving-by-setup

**Version 1** · `official_rule` · approved list · valid from 2026-12-24

When a test changes what visitors are served, first say which set-up it uses (one URL; separate variant URLs; a redirect to a variant URL), then check its serving against Google's A/B testing page and apply only the conditions Google states for that set-up. Google's direct instructions: do not show one set of URLs to Googlebot and a different set to humans (Google calls this cloaking, test or no test); in a test with multiple URLs, rel=canonical on the alternate URLs pointing to the original, which Google recommends rather than a noindex meta tag; in a test that redirects users from the original URL to a variation URL, a 302 (temporary) redirect, not a 301, with JavaScript-based redirects also fine; run the test only as long as necessary; once it is concluded, update the site with the chosen variation and remove all elements of the test as soon as possible. Google states the canonical and redirect conditions for those set-ups only; for a test on one URL the page states neither (team's reading of that silence: no such condition is applied, and nothing is ruled either way).

**Use it when**

- A test plan or a live test is described in which some visitors or some pages receive a different version.
- And the question is whether the way the test is served can cause a problem in Google Search, or how to end the test.

**Do not**

- Do not apply the 302 condition to a test that redirects no one: Google states it for 'a test that redirects users from the original URL to a variation URL'.
- Do not ask for rel=canonical or noindex on a test that runs on one URL with no alternate URLs: Google's canonical advice is stated for 'a test with multiple URLs'. The page's silence on one-URL tests is a gap, not a permission and not a prohibition.
- Do not approve or endorse a plan to treat Googlebot differently from humans on purpose ('so Google never sees the experiment'). If it is confirmed that Googlebot is shown one set of URLs and humans a different set, whether by server logic, by robots.txt or by any other method, give Google's verdict: the page calls this cloaking, whether a test is running or not.
- Do not give Google's cloaking verdict when only a difference of version or of treatment is known and the URLs each side receives are not: record deliberate different treatment as a risk (team's reading), do not call it safe, and ask which URLs and which versions Googlebot and humans each receive. Google's passage speaks of different sets of URLs.
- Do not call an ordinary split of users cloaking by itself: Google's page describes showing versions to users and redirecting some of them as website testing, and its cloaking passage is about showing Googlebot one set of URLs and humans another. Do not call a user split safe on that basis either (team's reading): check separately what Googlebot receives.
- Do not treat a cookie-controlled test as cloaking merely because Googlebot generally doesn't support cookies (team's reading): a browser that does not accept cookies getting one version is a different thing from deliberately giving the bot a different URL. Record which version a visitor without cookies gets, because Google says that is the version Googlebot will see.
- Do not say what Googlebot sees when a variation is applied by JavaScript: the checked page does not state it.
- Do not say noindex on variant URLs is forbidden, and do not propose it as the default: Google recommends rel=canonical rather than noindex and says noindex can sometimes have unexpected bad effects, without saying which.
- Do not report a missing canonical on a variant URL as a violation: Google's wording is 'you can use'. Report it as Google's stated option not used.
- Do not promise that the canonical will be honoured; use tech-canonical-is-a-signal.
- Do not state a maximum or a recommended test length in days or weeks: the page gives none, and it gives no limit for 'unnecessarily long'. Do not borrow a vendor's duration.
- Do not state a consequence beyond the page's own wording: for an unnecessarily long test, Google 'may interpret this as an attempt to deceive search engines and take action accordingly'.
- Do not use this rule for a permanent URL change or to explain redirect status codes in general; use tech-redirect-type-and-chain. This page names only 302 and 301.
- Do not use this page as guidance on test design, sample size, control groups or significance: it says it gives no instructions on how to build or design tests. Use the design checklist in playbook-seo-experiments.md.
- Do not start, stop or change a test: report and propose only.

**Exceptions**

- Google: JavaScript-based redirects are also fine for a test redirect.
- A test can combine set-ups (a redirect test also has separate variant URLs): apply the conditions of each set-up that is present.

**Steps**

1. Name the set-up from what is supplied (the three-way split is the team's way of ordering Google's conditions): A, one URL, the versions are served on the same URL; B, separate variant URLs reached without a redirect; C, users are redirected from the original URL to a variant URL. If the set-up is not described, record it as unknown and still carry out the steps for which facts are supplied.
2. Every set-up, deliberate crawler treatment: list the URLs and versions Googlebot receives and those humans receive, as supplied. If Googlebot is shown one set of URLs and humans a different set (by server logic, robots.txt or any other method), record 'does not meet: Google calls this cloaking'. If Googlebot is deliberately treated differently but the URLs each side receives are not supplied, record 'risk: deliberate different treatment; Google verdict unknown', do not endorse the plan, do not call it safe, and ask for the URLs and versions each receives. If nothing is stated, record unknown and ask.
3. Every set-up, ordinary user split, recorded separately from the step above: how users are assigned. If by cookie, record which version a visitor without cookies receives; Google says Googlebot generally doesn't support cookies and will only see that version.
4. Set-up A: record canonical, noindex and redirect as 'not applicable: Google's page states no condition for a one-URL test'. Do not add one.
5. Set-up B: for each variant URL record whether it carries rel=canonical to the original URL and whether it carries noindex. Canonical to the original is Google's stated option; noindex used instead of canonical is against Google's recommendation.
6. Set-up C: record the redirect's status or mechanism. 302 (temporary) meets; 301 (permanent) does not meet; a JavaScript-based redirect is fine. For any other status, record 'not named on Google's testing page' and read the hop with tech-redirect-type-and-chain. Then check the variant URL as in set-up B.
7. End and clean-up, every set-up: record the planned end or how the end is decided (Google: only as long as necessary; a good testing tool tells you when enough data has been gathered; no figure in days). After the test is concluded: is the site updated with the chosen variation, and are alternate URLs, testing scripts and markup removed as soon as possible?
8. Report each check with the set-up named: meets / does not meet / against Google's recommendation / not applicable / unknown. Propose only.

**Record:** Per test: set-up (A / B / C / combination / unknown); deliberate crawler treatment (none / different URL sets confirmed / different treatment with URLs not supplied / unknown); user assignment and the cookieless version (stated / unknown); canonical on variant URLs (present / absent / not applicable / unknown); noindex on variant URLs (present / absent / not applicable / unknown); redirect (302 / 301 / JavaScript / other / not applicable / unknown); end and clean-up (planned / done / not done / unknown)

**If something is missing:** Keep every fact that is supplied and give its result even when the set-up itself is not described; mark only the checks whose facts are missing as unknown. Then ask for what is missing: on one URL or on separate URLs, is anyone redirected and with which status, which URLs and versions a visitor without cookies, other humans and Googlebot each receive, and how and when the test ends. Do not approve or reject the set-up as a whole on a description such as 'we run an A/B test'.

**Sources:** [1](https://developers.google.com/search/docs/crawling-indexing/website-testing)
