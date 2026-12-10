#!/bin/bash

##  Copyright (c) MediaArea.net SARL. All Rights Reserved.
 #
 #  Use of this source code is governed by a BSD-style license that can
 #  be found in the License.txt file in the root of the source tree.
 ##

set -e # fail on any error

#-----------------------------------------------------------------------
# Setup
release_directory="$(realpath -- "$(dirname -- "${BASH_SOURCE[0]}")")"
version="$(<"${release_directory}/../Project/version.txt")"

#-----------------------------------------------------------------------
# Create obs repository
mkdir "${release_directory}/obs"

cp "${release_directory}/../Project/OBS/libzen.spec" "${release_directory}/obs/"
cp "${release_directory}/../Project/OBS/libzen.changes" "${release_directory}/obs/"
cp "${release_directory}/../Project/OBS/libzen.dsc" "${release_directory}/obs/"
cp "${release_directory}/../Project/OBS/PKGBUILD" "${release_directory}/obs/"

cp "${release_directory}/../debian/libzen0v5.docs" "${release_directory}/obs/debian.libzen0v5.docs"
cp "${release_directory}/../debian/libzen0v5.install" "${release_directory}/obs/debian.libzen0v5.install"
cp "${release_directory}/../debian/libzen0v5.symbols" "${release_directory}/obs/debian.libzen0v5.symbols"
cp "${release_directory}/../debian/libzen-dev.install" "${release_directory}/obs/debian.libzen-dev.install"
cp "${release_directory}/../debian/libzen-dev.links" "${release_directory}/obs/debian.libzen-dev.links"
cp "${release_directory}/../debian/libzen-doc.docs" "${release_directory}/obs/debian.libzen-doc.docs"
cp "${release_directory}/../debian/autoreconf" "${release_directory}/obs/debian.autoreconf"
cp "${release_directory}/../debian/changelog" "${release_directory}/obs/debian.changelog"
cp "${release_directory}/../debian/compat" "${release_directory}/obs/debian.compat"
cp "${release_directory}/../debian/control" "${release_directory}/obs/debian.control"
cp "${release_directory}/../debian/copyright" "${release_directory}/obs/debian.copyright"
cp "${release_directory}/../debian/rules" "${release_directory}/obs/debian.rules"
cp "${release_directory}/../debian/watch" "${release_directory}/obs/debian.watch"

cp "${release_directory}/source/libzen_${version}.tar.xz" "${release_directory}/obs/"
