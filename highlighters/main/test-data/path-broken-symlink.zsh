# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

if [[ $OSTYPE == msys ]]; then
  skip_test='Cannot create symlinks in msys2'
else
  ln -s /nonexistent broken-symlink
  BUFFER=': broken-symlink'
  CURSOR=5 # to make path_prefix ineligible

  expected_region_highlight=(
    "1 1 builtin" # :
    "3 16 path" # broken-symlink
  )
fi
