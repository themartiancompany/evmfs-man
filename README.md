[comment]: <> (SPDX-License-Identifier: AGPL-3.0)

[comment]: <> (----------------------------------------------------)
[comment]: <> (Copyright © 2024, 2025, 2026)
[comment]: <> (            Pellegrino Prevete)
[comment]: <> (All rights reserved)
[comment]: <> (----------------------------------------------------)

[comment]: <> (This program is free software: you can redistribute)
[comment]: <> (it and/or modify it under the terms of the)
[comment]: <> (GNU Affero General Public License as published)
[comment]: <> (by the Free Software Foundation, either version)
[comment]: <> (3 of the License.)

[comment]: <> (This program is distributed in the hope that it)
[comment]: <> (will be useful, but WITHOUT ANY WARRANTY;)
[comment]: <> (without even the implied warranty of)
[comment]: <> (MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.)
[comment]: <> (See the GNU Affero General Public License)
[comment]: <> (for more details.)

[comment]: <> (You should have received a copy of the)
[comment]: <> (GNU Affero General Public License)
[comment]: <> (with this program.)
[comment]: <> (If not, see <https://www.gnu.org/licenses/>.)

# Ethereum Virtual Machine File System (EVMFS) manuals

<div
   align="center">
  <a
     href="https://evmfs.humaninstrumentalityproject.org">
    <img
       src="https://evmfs.data.humaninstrumentalityproject.org/evmfs-landscape.png"
       width="500"
    />
  </a>
</div>


The [Ethereum Virtual Machine File System](
  https://evmfs.humaninstrumentalityproject.org)
(EVMFS) manuals.

Includes manuals for the Bash and the Javascript
[`evmfs.js`](
  https://github.com/themartiancompany/evmfs.js)
client.

The manuals in HTML format are published on
[`evmfs.man.humaninstrumentalityproject.org`](
  https://evmfs.man.humaninstrumentalityproject.org).

A mirror is on The Martian Company's
Github on
[`themartiancompany/evmfs-man`](
  https://github.com/themartiancompany/evmfs-man).

A mirror of the manuals in HTML format is on
the repository's
[Github pages](
  https://themartiancompany.github.io/evmfs-man).


## Installation

The manuals in this source repo
can be installed from source using GNU Make.

```bash
make \
  install
```

The tools have been published officially on the
the uncensorable
[Ur](
  https://ur.humaninstrumentalityproject.org)
user repository and application store as
`evmfs`.
The source code is published on the
[Ethereum Virtual Machine File System](
  https://evmfs.humaninstrumentalityproject.org)
so it can't possibly be taken down.

To install it from there just type

```bash
ur \
  evmfs
```

A censorable HTTP Github mirror of the Ur
[universal recipe](
  https:/ur.docs.humaninstrumentalityproject.org/UniversalRecipes.html),
containing a full list of the software dependencies needed to run the
tools is hosted on
[evmfs-ur](
  https://github.com/themartiancompany/evmfs-ur).
Be aware the mirror could go offline any time as Github and more
in general all HTTP resources are inherently unstable and censorable.

A package has also been released on NPM as `evmfs` and
can be installed with

```bash
npm \
  install \
    evmfs
```

## License

These manuals are released by Pellegrino Prevete under the terms of the
[GNU Affero General Public License version 3](
  COPYING).
