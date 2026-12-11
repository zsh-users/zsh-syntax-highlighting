# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

setopt interactive_comments

BUFFER='echo "foo #bar" #baz # quux'

expected_region_highlight=(
  "1 4 builtin" # echo
  "6 15 default" # "foo #bar"
  "6 15 double-quoted-argument" # "foo #bar"
  "17 27 comment" # #baz # quux
)
