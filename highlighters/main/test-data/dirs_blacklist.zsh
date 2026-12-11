# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

mkdir foo
touch foo/bar
BUFFER=": foo/bar $PWD/foo foo/b"
ZSH_HIGHLIGHT_DIRS_BLACKLIST=($PWD/foo $PWD/bar)

expected_region_highlight=(
  '1 1 builtin' # :
  '3 9 default' # foo/bar
  "11 $(( 14 + $#PWD )) default" # $PWD/foo
  "$(( 16 + $#PWD )) $(( 20 + $#PWD )) default" # foo/b
)
