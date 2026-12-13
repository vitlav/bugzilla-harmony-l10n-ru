# Russian localization for Bugzilla Harmony

This preview targets Bugzilla Harmony commit
[3da95cc44](https://github.com/bugzilla/harmony/commit/3da95cc44f0c0c3bcef6be1f3d6a57d1db6ee267).
It includes 11 Russian templates covering the home page, sign-in, simple and
advanced search, bug viewing and creation, and common field labels.
Other templates fall back to English.

## Installation

Download the archive for the `harmony-ru-preview-3da95cc44` tag and extract it.
Copy `template/ru-RU` into the `template` directory of your Harmony installation,
alongside `template/en`. If you installed the earlier preview under `template/ru`,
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
Corporation and are distributed under the Mozilla Public License 1.1.
