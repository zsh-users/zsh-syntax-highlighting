# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# «/usr» at this point would be highlighted as path_prefix; so should
# a parameter that expands to an equivalent string be highlighted.
#
# More complicated parameter substitutions aren't eval'd; issue #328.
BUFFER='$PWD; ${PWD}'

expected_region_highlight=(
  "1 4 unknown-token" # $PWD (without AUTO_CD)
  "5 5 commandseparator" # ;
  "7 12 path_prefix" # ${PWD}
)
