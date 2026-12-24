#!/bin/sh

# Copyright 2026 Alexandre Mahdhaoui
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

set -eu

ROOT="${1:-..}"

bad=0

for repo in "$ROOT"/*/; do
    [ -d "$repo/.git" ] || continue

    listed=$(git -C "$repo" ls-files --cached --ignored --exclude-standard)
    [ -z "$listed" ] && continue

    bad=1
    name=$(basename "$repo")
    echo "$name tracks files its .gitignore also ignores:" >&2
    echo "$listed" | sed "s/^/  $name\//" >&2
done

if [ "$bad" -ne 0 ]; then
    echo "a tracked file is never ignored: every regeneration dirties the tree," >&2
    echo "the revision goes -dirty, and the release refuses forever." >&2
    echo "untrack the file or drop the .gitignore line." >&2
    exit 1
fi

echo "no repo tracks a file it also ignores"
