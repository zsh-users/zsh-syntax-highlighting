# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

if zmodload zsh/pcre 2>/dev/null; then
  setopt RE_MATCH_PCRE

  ZSH_HIGHLIGHT_REGEXP+=('\bsudo\b' 'fg=white,bold,bg=red')

  BUFFER='sudo ls'

  expected_region_highlight=(
    "1 4 fg=white,bold,bg=red"
  )
else
  skip_test='Test requires zsh/pcre'
fi
