# Sanitization Checklist — 脱敏清单

How this template was made from a real, running operations layer without leaking anything — and how to do the same with yours. Run every item, in order, before you publish. A single missed hit can expose a real person; "mostly clean" is not clean.

本清单是把一套真实运营层变成可公开模板时逐项过的检查表。顺序执行，一项都不许跳——漏一项，就可能把一个真人暴露出去。

## 1. Replace, don't just delete （替换，而不是只删除）

- [ ] Every person is fictional: names, roles, relationships. (Not "real name with one letter changed" — a different person entirely.)
- [ ] Every business is fictional: company names, clients, products, rates, revenue figures.
- [ ] Every number is invented for the example — plausible, but not your real counts, balances, or dates of real events.
- [ ] Places are generic or fictional: no real home/work addresses, no real venue names tied to real people.

## 2. Strip the identifiers （清掉标识符）

- [ ] No real email addresses, phone numbers, or messaging handles.
- [ ] No account IDs, chat/conversation IDs, or UUIDs copied from a real system.
- [ ] No internal hostnames, private network names, tunnel domains, or IP addresses from your real setup.
- [ ] No absolute file paths from your real machine (e.g. `/home/<you>/...`) — use relative or generic paths.
- [ ] No repository names that reveal private projects, clients, or employers.

## 3. Kill the secrets （清掉秘密）

- [ ] No API keys, tokens, passwords, or *fragments* of them — not even "the first 4 characters for reference".
- [ ] No paths to credential files, key stores, or vaults from your real setup.
- [ ] No screenshots of real dashboards, inboxes, or admin panels — rebuild visuals with example data, or skip them.

## 4. Watch the structural leaks （防结构性泄漏）

Some things leak even with every name changed:

- [ ] Sensitive *categories* stay out entirely: don't publish a template of a family, finance, health, or legal file with the names swapped — the structure itself says what exists in your life. Describe the *method* ("keep one file per topic") without the example.
- [ ] Standing rules are rewritten generically: keep the principle, drop the incident that created it if the incident identifies people or organizations.
- [ ] Dates of real events (incidents, disputes, deadlines) are moved or removed.
- [ ] Your public byline is fine — it's already public. Your employer's name, your clients' names, and your family members' names are not.

## 5. Scan before you ship （发布前扫描）

- [ ] Grep the whole repo for: every real surname in your life, your company names, your domains, your email patterns, your usernames, your machine's home path, and the word `token`/`secret`/`password` in any real-looking context.
- [ ] Read the scan output yourself. Zero hits is the only passing grade; every hit gets fixed and the scan re-run.
- [ ] Write the scan list and its result into your (private) verification notes, so "we checked" is a record, not a memory.
- [ ] Have a second reader — a person or an independent model — review for anything the checklist missed. Fresh eyes catch what familiarity hides.

## 6. After publishing （发布之后）

- [ ] Re-read the public repo as a stranger: if someone who knows you read this, what could they connect?
- [ ] If anything slipped through: fix it, force-update, and treat the git history as exposed (history rewriting doesn't un-see a thing — rotate any credential that ever touched the repo).

---

*This checklist is the one used to produce `agent-ops-starter` itself; its scan record is kept with the project's private verification notes.*
