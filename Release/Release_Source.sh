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

temp_directory="$(mktemp -d)"
trap 'rm -rf -- "${temp_directory}"' EXIT

#-----------------------------------------------------------------------
# Source archives
pushd "${temp_directory}"
    mkdir ZenLib
    cp -r "${release_directory}/.." ZenLib

    # Remove what is not wanted
    rm -rf ZenLib/.git*

    # Make source archives
    GZIP=-9 tar -cz --owner=root --group=root -f "libzen_${version}.tar.gz" ZenLib
    BZIP=-9 tar -cj --owner=root --group=root -f "libzen_${version}.tar.bz2" ZenLib
    XZ_OPT=-9e tar -cJ --owner=root --group=root -f "libzen_${version}.tar.xz" ZenLib
    7za a -t7z -mx=9 -bd "libzen_${version}.7z" ZenLib
popd

#-----------------------------------------------------------------------
# Copy the source packages to the source directory
mkdir "${release_directory}/source"
cp "${temp_directory}/libzen_${version}.tar.gz" "${release_directory}/source"
cp "${temp_directory}/libzen_${version}.tar.bz2" "${release_directory}/source"
cp "${temp_directory}/libzen_${version}.tar.xz" "${release_directory}/source"
cp "${temp_directory}/libzen_${version}.7z" "${release_directory}/source"
