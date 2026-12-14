# Russian core interface for Bugzilla Harmony

This package targets [Bugzilla Harmony 3da95cc44](https://github.com/bugzilla/harmony/commit/3da95cc44f0c0c3bcef6be1f3d6a57d1db6ee267).
It builds on the historic [Russian Bugzilla 4.4.4 package](https://sourceforge.net/projects/bugzilla-ru/files/bugzilla-4.4-ru/4.4.4/)
and the earlier Harmony port.

## Coverage

The package includes 278 Russian core templates and one core setup catalog.
The [file inventory](TEMPLATE-COVERAGE.tsv) lists all 325 files under
`template/en/default`. The 46 paths served from upstream consist of routing
wrappers, code, and machine-readable formats with no ready user-interface
text identified in the scan. Russian setup catalogs for Push and Example
are retained from the preceding package.

This revision covers additional core forms, messages, reports, labels,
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

Template Toolkit parsed the 278 Russian templates. The seven changed
JavaScript source files passed Node syntax checks. The patch applies to the
pinned Harmony revision. Chromium passed 29 checks on a Harmony test installation.
The run covered both Russian request tags, English fallback, registration and
sign-in, search and its JavaScript dialog, bug and report pages, and account
settings. Email delivery and rare administrative workflows were outside this run.

## Stock extension and residual text audit

The combined overlay contains 278 core and 356 stock extension templates.
All 431 stock extension paths appear in [the inventory](EXTENSION-COVERAGE.tsv).
We inspected the 77 former extension fallbacks. Two displayed English labels
and now have Russian overrides. The other 75 retain the upstream implementation.
Per-file reasons include external redirects, stylesheet and script inclusion,
routing and access conditions, machine formats, canonical submitted identifiers,
and administrator- or user-supplied values. Search names and custom field
choices remain as their owners entered them. Upstream product names, command
examples, code identifiers and protocol headers are preserved where applicable.

The pass also examined existing Russian templates for text and accessibility
attributes containing English phrases, alongside source inspection of errors,
rare forms and application scripts. Corrections include all seven Review error
branches, group and saved-search settings, release notes, finance and merchandise
forms, and dynamic BugModal attachment, clipboard and component-search messages.
The string scan does not measure linguistic quality or prove every conditional
message has been exercised. External identity providers, Mozilla-specific
services, real mail delivery, all legacy browser/role combinations and each
administrator-configured value were outside the isolated runtime checks.

On a stock installation at the pinned revision, Template Toolkit compiled
634 Russian and 753 English templates. Direct rendering passed 26 assertions
across both languages for search summaries, the bulk-edit sentinel, empty
queue CSV, Review errors, and escaped reviewer identities. Chromium exercised
both languages for authentication, search, attachments, comments, an
administrative product change, MDN and BMO validation, and the localized
BugModal component-search statuses. The installation used the published
provider fix and the package JavaScript patches with no site-specific changes.
