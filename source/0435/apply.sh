#!/usr/bin/env bash
# 在已同步、未修改的 Android 原始碼根目錄執行。
set -euo pipefail
dir=$(cd "$(dirname "$0")" && pwd)
case "$#" in
  0) mode=apply ;;
  1) [[ "$1" == --check ]] || exit 2; mode=check ;;
  *) exit 2 ;;
esac
run() {
    local project base patch
    while IFS=$'\t' read -r project base patch; do
        [[ "$project" != path ]] || continue
        if [[ "$(git -C "$project" rev-parse HEAD)" != "$base" ]]; then
            echo "上游版本不符：$project" >&2
            exit 1
        fi
        echo "$1: $project"
        if [[ "$1" == check ]]; then
            git -C "$project" apply --check "$dir/patches/$patch"
        else
            git -C "$project" apply "$dir/patches/$patch"
        fi
    done < "$dir/projects.tsv"
}
run check
if [[ "$mode" == apply ]]; then run apply; fi
