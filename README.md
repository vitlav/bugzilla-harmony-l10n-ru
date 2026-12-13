# Russian localization for Bugzilla Harmony

This preview targets Bugzilla Harmony commit
[3da95cc44](https://github.com/bugzilla/harmony/commit/3da95cc44f0c0c3bcef6be1f3d6a57d1db6ee267).
This review build contains 229 Russian locale templates: 11 from the original
preview and 218 ports or adaptations for the current Harmony revision. Some
templates contain English text where coverage is still incomplete.

This revision also translates all 105 installation messages across core, Push and
Example. Its four account-registration, password and address-change messages
were rendered in Russian and English on a clean Harmony installation; recipient,
subject, administrative headers and action links were checked.

See [translation status](TRANSLATION-STATUS.md) for what was reused, checks
performed, and the remaining work.

## Experimental full-tree review branch

The branch `codex/full-russian-review` is a working translation draft. The
downloadable, reviewed subset is tagged `harmony-ru-setup-mail-3da95cc44`.
The historical coverage files below describe that subset. For this branch
see [the inventory](FULL-TREE-INVENTORY.tsv).

The pinned English tree has 322 core and 431 extension template files. This
draft includes 275 core and 341 extension overlays. Many phrases in this
branch were generated using the Argos Translate English-to-Russian 1.9 model
and still require editorial review in context. The three setup catalogs were
reviewed separately. File existence and compilation do not demonstrate that
every visible string has been translated. Some JavaScript dialogs are still
hard-coded in English. A first pass found [29 literal dialogs in 13 JavaScript
files](HARDCODED-DIALOGS.tsv).

For an isolated test of this branch, copy all of its `template/ru-RU` and
`extensions/*/template/ru-RU` directories into the matching locations in
Harmony. With many localized extensions enabled, the unmodified core may
return a template error claiming that INCLUDE_PATH exceeds 64 directories.
See [Harmony pull request 217](https://github.com/bugzilla/harmony/pull/217).
With this change, all 616 Russian template overlays and 753 English templates
compiled. Chromium checks exercised both languages, sign-in, both search
forms, creating bugs, posting comments, uploading attachments, account
preferences and editing product settings. Four account emails were rendered
and checked in each language without delivering mail outside the test system.

## Installation

Download and extract the archive for the `harmony-ru-setup-mail-3da95cc44` tag.
Copy `template/ru-RU` into the `template` directory of your Harmony installation,
alongside `template/en`. Copy the supplied `extensions/Push/template/ru-RU` and
`extensions/Example/template/ru-RU` directories into the matching extensions
to install their messages. If you installed the earlier preview under `template/ru`,
back up and remove that copy before installing. The preview uses the same
directory name as the historical 4.x packages and matches browser preferences
for both `ru` and `ru-RU`.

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
