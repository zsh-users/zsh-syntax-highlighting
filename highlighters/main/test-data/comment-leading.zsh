# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

setopt interactive_comments

BUFFER='# echo foo'

expected_region_highlight=(
  "1 10 comment" # # echo foo
)
