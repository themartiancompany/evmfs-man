..
   SPDX-License-Identifier: AGPL-3.0-or-later

   -------------------------------------------------------
   Copyright © 2024, 2025, 2026
               Pellegrino Prevete

   All rights reserved
   -------------------------------------------------------

   This program is free software: you can redistribute it
   and/or modify it under the terms of the
   GNU Affero General Public License as published by
   the Free Software Foundation, either version 3 of the
   License, or (at your option) any later version.

   This program is distributed in the hope that it will
   be useful, but WITHOUT ANY WARRANTY; without even the
   implied warranty of MERCHANTABILITY or FITNESS FOR A
   PARTICULAR PURPOSE.
   See the GNU Affero General Public License
   for more details.

   You should have received a copy of the
   GNU Affero General Public License
   along with this program.
   If not, see <https://www.gnu.org/licenses/>.


===============
evmfs.js
===============

-----------------------------------------
Ethereum Virtual Machine File System
-----------------------------------------
:Version: evmfs.js |version|
:Manual section: 1


Synopsis
========

evmfs.js *[options]* *command* *[files]*


Description
===========

evmfs.js is the reference Javascript implementation
of the Ethereum Virtual Machine File System (EVMFS),
a distributed, undeletable, uncensorable,
network-indipendent file system running
on Ethereum Virtual Machine (EVM) compatible
blockchain networks.

The Javascript implementation supersedes to the GNU Bash
implementation while retaining retro-compatibility.
The reasons are:

  * The GNU Bash implementation uses
    the *evmfs.js.\** commands under the hood.
  
  * The Javascript implementation works both
    in a computer terminal and in a
    browser console.
  
  * The Javascript implementation parses
    word options (i.e. *--option* *value*).
  
  * The implementations are written same way
    and they use the same programs or their
    correspondent Javascript implementation
    seamlessly.
  
  * The full Javascript implementation is currently
    faster than 

faster because with the Bash reference implementation
is the Javascript

Commands
=========

* *get* *[uri]*

  Downloads the resource at the input 'evmfs://...' URI.
  The *-o* (*--output-file*) must be provided with
  a file path as argument in order to save the file on
  the computer and do not print it on standard output.


* *publish* *[path]*

  Publishes the input files on the Ethereum Virtual
  Machine File System.


* *status* ( *[path-or-uri]* )

  Without arguments it returns information about
  data managed by the client,
  with arguments it returns information about
  the file managed by the client.


Options
========

-m call-method,
--call-method method

  Can be standalone or 'bulk'.


-r retries-max, --retries-max retries-max

  Maximum number of retries before
  considering the call failed.


-T call-timeout, --call-timeout timeout

  Maximum number of milliseconds before
  declaring the call failed.


-P tasks-parallel, --tasks-parallel number

  Tasks to perform in parallel.


Get options
=================

-o output-file, --output-file path

  Name of the file in which to save the downloaded resource.


Publish options
====================

-L answer, --lock-only answer

  Skip check and publish and only lock the file.
  Answer can be 'y' or 'n'.


Contract options
=================

-A fs-address, --fs-address address

  Address of the EVM file system
  on the network.

-B ll-address           Address of the Length Lock contract
                        on the network.
-V fs-version           Version of the target EVM file
                        system.


LibEVM options
===============

-u                      Whether to retrieve file system
                        address from user directory or custom
                        deployment.
-d deployments-dir      Contracts deployments directory.
-n network              EVM network name (${_networks[*]}).


Credentials options
====================

-N wallet-name          Wallet name.
-w wallet-path          Wallet path.
-p wallet-password      Wallet password.
-s wallet-seed          Wallet seed path.
-k api-key              Etherscan-like service key.


Application options
====================

-W cache-dir            Location where to temporary store
                        the downloaded resource chunks.

-h                      This message.
-c                      Enable color output
-v                      Enable verbose output


Bugs
====

https://github.com/themartiancompany/evmfs/-/issues

Copyright
=========

Copyright Pellegrino Prevete. AGPL-3.0.

See also
========

* evmfs -h
* evmfs-get
* evmfs-publish

.. include:: variables.rst
