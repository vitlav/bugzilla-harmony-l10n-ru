# Russian translation port for Bugzilla Harmony

The source translation is the [Bugzilla 4.4.4 Russian release on SourceForge](https://sourceforge.net/projects/bugzilla-ru/files/bugzilla-4.4-ru/4.4.4/).
The target is [Bugzilla Harmony 3da95cc44](https://github.com/bugzilla/harmony/commit/3da95cc44f0c0c3bcef6be1f3d6a57d1db6ee267).
The original preview supplied 11 templates for common workflows.

## What was reused

- The Russian 4.4.4 archive and the English 4.4.4 and Harmony trees share 236 paths.
  The port uses the Russian text corresponding to compatible text and labels
  from the English baseline. Forms, field names, filters, routes, and template
  control flow come from Harmony.
- 189 current templates received text and labels from the old package.
  A further 29 templates received manual adaptation, including some with
  reusable text. That brings `template/ru-RU` to 229 templates.
- Examples of reusable text include user errors and notices, preference labels,
  search guidance, attachments, reports, and administrative pages.
- Manual adaptations include signup and email verification, password reset,
  the new API key notification, session management, two-factor authentication,
  and confirmation messages after saving changes.

Eight old paths are absent from the current tree. The following entries each
need a replacement in the current flow if the old text remains relevant.

- `admin/params/core.html.tmpl`
- `email/flagmail.txt.tmpl`
- `global/calendar.js.tmpl`
- `global/common-links.html.tmpl`
- `global/useful-links.html.tmpl`
- `list/server-push.html.tmpl`
- `pages/fields.html.tmpl`
- `search/boolean-charts.html.tmpl`

## Remaining translation work

There are 96 current files without a Russian override. This includes 42
templates with visible English candidates, 25 wrappers or files requiring
inspection, and 29 files with formats that need separate review. Russian
overrides can also contain untranslated text. The counts measure files.

- Review the rest of the account security UI, especially the API key and OAuth
  management pages, the two-factor preferences page, and permissions for
  delegated sign-in.
- Review bug mail, request notifications, and the automated reports. Check
  headers, links, variables, and wording in rendered messages.
- Review new user errors, administration settings, bug field help, and reports.
  Check existing translations against current behavior and use consistent
  terminology for tasks, account settings, and status values.
- Review JavaScript strings, install messages in `setup/strings.txt.pl`, and the
  Mojolicious layout separately. Inspect generated machine formats for
  user-facing strings before localizing them.

[TEMPLATE-COVERAGE.tsv](TEMPLATE-COVERAGE.tsv) lists all 325 current template
files. [TRANSLATION-GAPS.tsv](TRANSLATION-GAPS.tsv) lists text candidates with
line numbers in the localized template or the upstream English file, as
specified by the `source` column. The scan can include technical terms,
labels supplied elsewhere, or brand names. Text in scripts and special formats
requires its own review.

## Verification

Template Toolkit parsed the 229 templates. For the 218 additions, a structural
comparison checked the current HTML structure and Template Toolkit control
directives. Mail routing headers and link lines were checked separately.
Rendering with test data covered registration, TOTP verification, the password
reset email, and the post-update notification. A Chromium run on a Harmony test
installation checked both `ru` and `ru-RU`, the English language cookie,
registration and email field focus, sign-in, both search forms, issue display
and creation, reports, component browsing, and account preferences. The run
did not send or verify email delivery.
