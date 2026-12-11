# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# see alias-comment1.zsh
setopt interactivecomments
BUFFER=$'# foo\ntrue'

expected_region_highlight=(
  '1 5 comment' # # foo
  '6 6 commandseparator' # \n
  '7 10 builtin' # true
)
