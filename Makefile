# SPDX-License-Identifier: AGPL-3.0-or-later

#    ----------------------------------------------------------------------
#    Copyright © 2024, 2025, 2026  Pellegrino Prevete
#
#    All rights reserved
#    ----------------------------------------------------------------------
#
#    This program is free software: you can redistribute it and/or modify
#    it under the terms of the GNU Affero General Public License as
#    published by the Free Software Foundation, either version 3 of the
#    License, or (at your option) any later version.
#
#    This program is distributed in the hope that it will be useful,
#    but WITHOUT ANY WARRANTY; without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#    GNU Affero General Public License for more details.
#
#    You should have received a copy of the GNU Affero General Public
#    License along with this program.
#    If not, see <https://www.gnu.org/licenses/>.

_PROJECT=evmfs
_MAN_DOMAIN ?= man.evmfs.humaninstrumentalityproject.org
_GITHUB_NS ?= themartiancompany
PREFIX ?= /usr/local
DOC_DIR=$(DESTDIR)$(PREFIX)/share/doc/$(_PROJECT)
DATA_DIR=$(DESTDIR)$(PREFIX)/share/$(_PROJECT)
MAN_DIR?=$(DESTDIR)$(PREFIX)/share/man

MAN_FILES=\
  $(wildcard \
      *.1.rst)

DOCS_FILES=\
  $(wildcard \
      *.md)

_INSTALL_FILE=\
  install \
    -vDm644
_INSTALL_EXE=\
  install \
    -vDm755
_INSTALL_DIR=\
  install \
    -vdm755

all: build-man

install: install-doc install-man

build-man:

	mkdir \
	  -p \
	  "build"
	sed \
	  "s/insert.version.here/$(_VERSION)/g" \
	  "variables.rst" > \
	  "build/variables.rst"; \
        _DOMAIN="$(_PROJECT).man.$(_MAN_DOMAIN)"; \
	_GH_DOMAIN="GITHUB_NS.github.io/$(_PROJECT)-man"; \
	cp \
	  $(MAN_FILES) \
	  "index.1.rst" \
	  "build"; \
	if [[ "$(_GITHUB_NS)" != ""  ]]; then \
	  sed \
	    "s|insert.domain.here|$${_GH_DOMAIN}|g" \
	    -i \
	    "build/variables.rst"; \
	  rst2man \
	    "index.1.rst" \
	    "$${PWD}/build/index.1"; \
	fi
	cd \
	  build;
	for _file in $(MAN_FILES); do \
	  rst2man \
	    "$${_file}" \
	    "$${_file%.rst}"; \
	done; \
	rm \
	  $(MAN_FILES)

build-gh-pages:

	make \
	  "build-man"
	git \
	  init \
	    "build" \
	    --initial-branch \
	      "gh-pages" || \
	true
	git \
	  -C \
	    "build" \
	  remote \
	    add \
	      "origin" \
	      "github:$(_GITHUB_NS)/$(_PROJECT)-man" || \
	true
	git \
	  -C \
	    "build" \
	  pull \
	    "origin" \
	      "gh-pages" || \
	true
	cd \
	  "build"; \
	for _file in $(MAN_FILES) \
                     "index.1.rst"; do \
	  cat \
	    "$${PWD}/build/$${_file%.rst}" | \
	    groff \
	      -mandoc \
	      -T \
	        "html" > \
	    "$${PWD}/build/$${_file%.1.rst}.html"; \
	done
	cd \
	  "build"; \
	rm \
	  "${PWD}/"*.1; \
	git \
	  add \
	    *".html"
	git \
	  -C \
	    "build" \
 	  commit \
	    -a \
	    -S \
	    -m \
	    "Build manual pages."  

install-doc:

	# $(INSTALL_FILE) \
	#   $(DOC_FILES) \
	#   -t \
	#   $(DOC_DIR)
	$(INSTALL_FILE) \
	  "README.md" \
	  -t \
	  $(DOC_DIR)/README.man.md

install-man:

	$(_INSTALL_DIR) \
	  "$(MAN_DIR)/man1"
	if [[ ! -e "build" ]]; then \
	  make \
	    build-man; \
	fi
	for _file in $(MAN_FILES); do \
          $(_INSTALL_FILE) \
	    "$${PWD}/build/$${_file%.rst}" \
	    "$(MAN_DIR)/man1/$${_file%.rst}"; \
	done

publish-gh-pages:

	make \
	  "build-gh-pages"
	git \
	  -C \
	    "build" \
	  push \
	    "origin" \
	    "gh-pages"


.PHONY: build-man install install-doc install-man
