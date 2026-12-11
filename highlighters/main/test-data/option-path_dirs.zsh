# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

if [[ $OSTYPE == msys ]]; then
  skip_test='Cannot chmod +x in msys2'
else
  setopt PATH_DIRS
  mkdir -p foo/bar
  touch foo/bar/testing-issue-228
  chmod  +x foo/bar/testing-issue-228
  path+=( "$PWD"/foo )

  BUFFER='bar/testing-issue-228'

  expected_region_highlight=(
    "1 21 command" # bar/testing-issue-228
  )
fi
