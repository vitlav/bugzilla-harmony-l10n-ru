# Russian localization for Bugzilla Harmony

This preview targets Bugzilla Harmony commit
[3da95cc44](https://github.com/bugzilla/harmony/commit/3da95cc44f0c0c3bcef6be1f3d6a57d1db6ee267).
This combined review package extends the published core translation at
`4ff603c` with 356 extension templates. It contains 281 core templates,
356 extension templates and all 105 installation messages. Template coverage
by extension and English fallback paths are listed in
[EXTENSION-COVERAGE.tsv](EXTENSION-COVERAGE.tsv). Each of the 75 extension paths that still use the shared English implementation has a file-specific explanation. The two other former fallbacks now translate the unnamed search list and the bulk-edit tracking flag label. Some text is machine-assisted and needs further linguistic review. The user manual is a separate project.

## Installation

Download the [combined review archive](https://github.com/vitlav/bugzilla-harmony-l10n-ru/archive/refs/heads/codex/russian-extensions-integration.tar.gz)
and extract it. Back up existing Russian locales. Copy `template/ru-RU` and
the `extensions/<name>/template/ru-RU` directories into the matching locations
in a checkout of the pinned Harmony source. Preserve existing configuration.

Installing localization for many stock extensions exceeds Template Toolkit’s
default limit of 64 directories. For the pinned baseline, apply the included
`patches/template-provider-static-include-path.patch` or the corresponding
[upstream fix](https://github.com/bugzilla/harmony/pull/217).
To enable localized JavaScript dialogs, apply `patches/core-js-ru.patch`
first and `patches/extensions-js-ru.patch` second. Run
`git apply --check /path/to/pack/patches/<patch>` before applying each patch
with `git apply /path/to/pack/patches/<patch>` in the Harmony checkout.
The English interface keeps its original JavaScript messages.

The validation review integrated from commit `04051fd` covers 179 source-list entries (168 distinct Russian messages). All 168 are present in the templates or extension JavaScript patch.

The core and stock-extension pack was checked against an isolated Harmony
installation with MariaDB and disabled outbound mail. Russian and English
Chromium sessions exercised sign-in, both search forms, attachment upload,
saving a comment and an administrative product edit. An empty BMO triage report
produced its localized validation dialog in each language.

Select Russian in your browser's language preferences. On the baseline
revision, browser language detection on native Mojolicious routes such as the
home page requires the change proposed in [Harmony PR #202](https://github.com/bugzilla/harmony/pull/202).

## Translation history

The historical tags preserve Russian localization releases for Bugzilla 4.x originally
published by the [SourceForge bugzilla-ru project](https://sourceforge.net/projects/bugzilla-ru/files/).
Each import commit records the original download location, publication date,
and archive checksum. Earlier releases are available from the SourceForge project.
Historical tags target the Bugzilla version named in each tag.

The Harmony preview builds on the work of earlier Russian localization
contributors, including Vitaly Fedrushkov, Alexander L. Slovesnik, Alexey
Gladkov, and Alexandr Hanadeev. The templates retain their original notices.
They derive from Bugzilla code initially provided by Netscape Communications
Corporation. See the notice in each file and the included Mozilla Public License texts.
