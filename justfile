serve PORT="8000":
    python3 -m http.server {{PORT}} --directory build/

bump-version POST:
    #!/usr/bin/env bash
    set -euo pipefail
    post="{{POST}}"
    [[ -f "$post" && "$post" == *.md ]] || { echo "no such post: $post" >&2; exit 1; }
    archive_dir="${post%.md}"
    current=$(sed -n 's:.*<post-version>[[:space:]]*\([0-9][0-9]*\)[[:space:]]*</post-version>.*:\1:p' "$post" | head -n1)
    if [[ -z "$current" ]]; then
        current=1
        sed -i 's:</post-metadata>:  <post-version>1</post-version>\n</post-metadata>:' "$post"
    fi
    archived="$archive_dir/v$current.md"
    [[ ! -e "$archived" ]] || { echo "$archived already exists" >&2; exit 1; }
    mkdir -p "$archive_dir"
    cp "$post" "$archived"
    next=$((current + 1))
    today=$(date +%F)
    sed -i -e "s:<post-version>[^<]*</post-version>:<post-version>$next</post-version>:" \
        -e '/<post-version-date>/d' -e '/<post-version-note>/d' \
        -e "s:\(.*\)<post-version>:\1<post-version-date>$today</post-version-date>\n\1<post-version>:" "$post"
    echo "archived v$current as $archived; $post is now v$next ($today)"
    echo "optionally describe the change with <post-version-note>...</post-version-note>"
