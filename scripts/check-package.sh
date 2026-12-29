#!/usr/bin/env bash
# Checks that the EPUBCheck package holds the converted assemblies and their licenses, and asks nobody to convert them again.
set -euo pipefail

package="$(ls "$1"/SwiboStyle.Ssg.Extensions.EpubCheck.*.nupkg)"
files="$(unzip -Z1 "$package")"

for expected in \
  lib/net10.0/SwiboStyle.Ssg.Extensions.EpubCheck.dll \
  lib/net10.0/org.w3c.epubcheck.dll \
  lib/net10.0/Saxon.HE.dll \
  lib/net10.0/com.ibm.icu.dll \
  THIRD-PARTY-NOTICES.md \
  licenses/epubcheck-5.4.0/LICENSE.txt \
  licenses/epubcheck-5.4.0/licenses/MPL-2.0.txt; do
  if ! grep -qxF "$expected" <<< "$files"; then
    echo "The package does not hold $expected." >&2
    exit 1
  fi
done

assemblies="$(grep -c '^lib/net10.0/.*\.dll$' <<< "$files")"
if [ "$assemblies" -ne 42 ]; then
  echo "The package holds $assemblies assemblies, not 42: its own and the 41 that THIRD-PARTY-NOTICES.md lists. Bring the notices and this number in line with what is converted." >&2
  exit 1
fi

if unzip -p "$package" '*.nuspec' | grep -q 'IKVM.Maven.Sdk'; then
  echo "The package depends on IKVM.Maven.Sdk, which would make every project that references it convert EPUBCheck again." >&2
  exit 1
fi

if grep -q '^maven/' <<< "$files"; then
  echo "The package holds a Maven project model, which would make a project that uses IKVM.Maven.Sdk convert EPUBCheck again." >&2
  exit 1
fi

echo "$package holds $assemblies assemblies and their licenses."
