# Russian localization for Bugzilla Harmony

This preview targets Bugzilla Harmony commit
[3da95cc44](https://github.com/bugzilla/harmony/commit/3da95cc44f0c0c3bcef6be1f3d6a57d1db6ee267).
The current package includes 280 Russian templates for the core interface and
its Russian setup catalog. It covers the main pages, advanced search controls,
administration, account and security settings, notifications, and the core
JavaScript messages listed in the [translation status](TRANSLATION-STATUS.md).
Most texts were proofread in daily use on a production installation.
The agreed terms are listed in the [glossary](GLOSSARY-RU.tsv).

## Installation

Download and extract the [current archive](https://github.com/vitlav/bugzilla-harmony-l10n-ru/archive/refs/heads/main.tar.gz).
Copy `template/ru-RU` into the `template` directory of your Harmony installation,
alongside `template/en`. Back up any existing Russian locale directory first.
The package also contains the existing setup catalogs for Push and Example.

To localize messages stored directly in core JavaScript, apply
`patches/core-js-ru.patch` from the exact clean Harmony revision. Run
`git apply --check /path/to/pack/patches/core-js-ru.patch` first, then
`git apply /path/to/pack/patches/core-js-ru.patch` in the Harmony checkout.
The patched JavaScript uses Russian only when the page language is Russian.
Russian JavaScript messages take the word for a bug from
`global/variables.none.tmpl`, so update the templates along with the patches.

For the optional MyDashboard, ComponentWatching and InlineHistory extensions, apply
`patches/extensions-js-ru.patch` after the core patch. It uses the same
`bugzillaUiText` helper. Check it with `git apply --check` before applying it.
The patch adds one field to `extensions/MyDashboard/lib/Queries.pm`, so restart
the server afterwards. My Dashboard needs it to show relative dates in Russian.
InlineHistory reads the duplicate ID from the Russian comment template, so update
that template along with the patch.
Copy `extensions/ComponentWatching/template/ru-RU` into the extension's
`template` directory for the initial button labels.

The Etersoft fork also provides a local etiquette page. Only installations
with that page should copy `sites/etersoft/template/ru/default/pages/etiquette.html.tmpl`
into the active Russian locale's `default/pages/` directory.
Etersoft uses `ru` for its Russian templates, including extension templates.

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
