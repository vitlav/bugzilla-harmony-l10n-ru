# Russian core interface for Bugzilla Harmony

This package targets [Bugzilla Harmony 3da95cc44](https://github.com/bugzilla/harmony/commit/3da95cc44f0c0c3bcef6be1f3d6a57d1db6ee267).
It builds on the historic [Russian Bugzilla 4.4.4 package](https://sourceforge.net/projects/bugzilla-ru/files/bugzilla-4.4-ru/4.4.4/)
and the earlier Harmony port.

## Coverage

The package includes 280 Russian core templates and one core setup catalog.
The count includes the additional field reference page (`pages/fields.html.tmpl`).
The [file inventory](TEMPLATE-COVERAGE.tsv) lists all 325 files under
`template/en/default`. The 46 paths served from upstream consist of routing
wrappers, code, and machine-readable formats with no ready user-interface
text identified in the scan, and the release notes for older versions, which
are shown in English. Russian setup catalogs for Push and Example
are retained from the preceding package.

The core texts follow the wording proofread on a production Harmony
installation, adapted to the upstream templates. Milestones, custom fields,
flags, states and watching use the terms from the [glossary](GLOSSARY-RU.tsv).

Earlier revisions covered additional core forms, messages, reports, labels,
notifications, and account settings. The follow-up review addressed controls
with embedded JavaScript, custom-search operators, saved search sorting,
comment controls, attachment controls, mail preferences, administrative
confirmation text, and whine schedules.

Apply [the core JavaScript patch](patches/core-js-ru.patch) for messages defined
in the base application scripts. The patch covers the identified first-party
alerts, validation and request errors, account controls, attachment messages,
instant search and relative dates. It keeps protocol values and English UI
messages for pages using the English locale.

The translation uses historical material, manual editing, and machine-assisted
translation. Automated extraction and representative browser tests cannot
establish that every rare screen or conditional message has been reviewed.
Product names and configured field values, third-party widgets, independent
extensions, and the user manual are outside this core interface package.
Identifiers, examples of command syntax and names of products and protocols
can legitimately appear in Latin characters.

## Verification

The package was checked on a clean copy of the pinned Harmony revision.
`tests/ru-grammar.pl` compiled all 282 Russian templates and passed 669 phrase
checks. The Harmony tests 004, 005, 008 and 009 passed. Test 012 reports user
errors that upstream extensions define: their templates are not part of this
package. Both patches apply to the pinned revision and to upstream commit
24cfd1aec, and the changed JavaScript files passed Node syntax checks.

Chromium opened 28 pages in Russian and in English on that copy, including the
home page, bug form, search, lists, preferences, reports, administration pages
and My Dashboard. Bug pages and parts of My Dashboard stay in English, because
their templates belong to extensions. Email delivery and rare administrative
workflows were outside this run.
