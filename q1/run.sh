#!/usr/bin/env bash
set -euo pipefail

mkdir -p ~/mydir/subdir1 ~/mydir/subdir2
touch ~/mydir/subdir1/file1.txt ~/mydir/subdir2/file2.txt
tree -n ~/mydir

cd -- "$(dirname -- "$0")"
tar -cf mydir.tar -C ~ mydir
tar -tf mydir.tar
