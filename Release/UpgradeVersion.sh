#!/bin/bash

##  Copyright (c) MediaArea.net SARL. All Rights Reserved.
 #
 #  Use of this source code is governed by a BSD-style license that can
 #  be found in the License.txt file in the root of the source tree.
 ##

set -e # fail on any error

if [ "${#}" -ne 1 ]; then
    echo "Usage: ${0} version"
    exit 1
fi

if ! [[ "$1" =~ ^[0-9]+\.[0-9]+(\.[0-9]+)?(\.[0-9]+)?$ ]]; then
    echo "Error: version must be in the format Major.Minor[.Build[.Patch]]"
    exit 1
fi

#-----------------------------------------------------------------------
# Setup
release_directory="$(realpath -- "$(dirname -- "${BASH_SOURCE[0]}")")"
version_new="${1}"
version_new_major="$(echo "${version_new}" | cut -d. -f1)"
version_new_minor="$(echo "${version_new}" | cut -d. -f2)"
version_new_patch="$(echo "${version_new}" | cut -d. -f3)"
version_new_build="$(echo "${version_new}" | cut -d. -f4)"
version_old="$(<"${release_directory}/../Project/version.txt")"
version_old_major="$(echo "${version_old}" | cut -d. -f1)"
version_old_minor="$(echo "${version_old}" | cut -d. -f2)"
version_old_patch="$(echo "${version_old}" | cut -d. -f3)"
version_old_build="$(echo "${version_old}" | cut -d. -f4)"

#-----------------------------------------------------------------------
# Processing versions with dots
files_dot=(
    "${release_directory}/../Project/version.txt"
    "${release_directory}/../Project/OBS/libzen.spec"
    "${release_directory}/../Project/OBS/libzen.dsc"
    "${release_directory}/../Project/OBS/PKGBUILD"
    "${release_directory}/../Project/GNU/Library/configure.ac"
    "${release_directory}/../Project/Solaris/mkpkg"
)

for file in "${files_dot[@]}" ; do
   sed -i "s/${version_old//./\\.}/${version_new}/g" "${file}"
done

#-----------------------------------------------------------------------
# RPM spec version components
sed -i "s/%global libzen_version_major\(\s\+\)${version_old_major}/%global libzen_version_major\1${version_new_major}/" \
    "${release_directory}/../Project/OBS/libzen.spec"
sed -i "s/%global libzen_version_minor\(\s\+\)${version_old_minor}/%global libzen_version_minor\1${version_new_minor}/" \
    "${release_directory}/../Project/OBS/libzen.spec"
sed -i "s/%global libzen_version_release\(\s\+\)${version_old_patch:-0}/%global libzen_version_release\1${version_new_patch:-0}/" \
    "${release_directory}/../Project/OBS/libzen.spec"

#-----------------------------------------------------------------------
# CMake version components
cmake_lists="${release_directory}/../Project/CMake/CMakeLists.txt"
sed -i "s/set(ZenLib_MAJOR_VERSION ${version_old_major})/set(ZenLib_MAJOR_VERSION ${version_new_major})/" "${cmake_lists}"
sed -i "s/set(ZenLib_MINOR_VERSION ${version_old_minor})/set(ZenLib_MINOR_VERSION ${version_new_minor})/" "${cmake_lists}"
sed -i "s/set(ZenLib_PATCH_VERSION ${version_old_patch:-0})/set(ZenLib_PATCH_VERSION ${version_new_patch:-0})/" "${cmake_lists}"

#-----------------------------------------------------------------------
# Update changelogs
date_rfc2822="$(LC_ALL=C date -u -R)"
debian_changelog="${release_directory}/../debian/changelog"
cat - <<EOF > "${debian_changelog}.new"
libzen (${version_new}-1) stable; urgency=medium

  * Update to version ${version_new}
  * See History.txt for more info

 -- MediaArea CI <info@mediaarea.net>  ${date_rfc2822}

EOF

sed -i "1e cat ${debian_changelog}.new" "${debian_changelog}"
rm -f "${debian_changelog}.new"

date_rpm="$(LC_ALL=C date -u '+%a %b %e %Y' | sed 's/  / /g')"
rpm_changelog="${release_directory}/../Project/OBS/libzen.changes"
cat - <<EOF > "${rpm_changelog}.new"
* ${date_rpm} MediaArea CI <info@mediaarea.net> - ${version_new}
- Version ${version_new}
- See History.txt for more info

EOF

sed -i "1e cat ${rpm_changelog}.new" "${rpm_changelog}"
rm -f "${rpm_changelog}.new"
