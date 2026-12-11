# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

touch \*

BUFFER='noglob echo *'

expected_region_highlight=(
  "1 6 precommand" # noglob
  "8 11 builtin" # echo
  "13 13 path" # *
)
