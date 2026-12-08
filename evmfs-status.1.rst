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


==================
evmfs-status
==================

----------------------------------------------------------------
Ethereum Virtual Machine File System operation status program
----------------------------------------------------------------
:Version: evmfs-status |version|
:Manual section: 1


Synopsis
========

evmfs-status *[options]* ( *[file-or-uri]* )


Description
===========

Program used to get information about the status
of operations on the
Ethereum Virtual Machine File System (EVMFS).


Arguments
==========

- *uri*
  
  It can be a local file system
  URI (a path) or an 'evmfs://' uri.


Networks
========

The list of supported networks can be
consulted using evm-chains-info


Options
========

-r retries-max          Maximum number of retries before
                        failing.
-T call-timeout         Maximum number of milliseconds before
                        declaring the call failed.
-l chunk-length         Length of the encoded chunk.
                        On EVM networks one can write up to
                        around 24.000 characters
                        but on some network it seems it
                        is not possible to spend the amount
                        of gas needed to write that much.
-P  tasks-parallel      Tasks to perform in parallel.


Contract options
=================

-A fs-address           Address of the EVM file system
                        on the network.
-B ll-address           Address of the Length Lock contract
                        on the network.
-C ccfs-address         Address of the CrossChainFileSystem
                        contract on the network.
-V fs-version           Version of the target EVM file
                        system.


LibEVM options
===============

-u                      Whether to retrieve file system
                        address from user directory or custom
                        deployment.
-d deployments-dir      Contracts deployments directory.
-n network              EVM network chain ID or full name.


Credentials options
====================

-N wallet-name          Wallet name.
-w wallet-path          Wallet path.
-p wallet-password      Wallet password.
-s wallet-seed          Wallet seed path.
-k api-key              Etherscan-like service key.


Application options
====================

-W  cache-dir           Work directory

-h                      Display help.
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

* evmfs-publish -h
* evmfs
* evmfs-get
* evm-wallet
* evm-chains-info

.. include:: variables.rst
