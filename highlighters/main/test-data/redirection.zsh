# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# Redirection before and after the command word are implemented differently; test both.
BUFFER='<<<foo echo >>&!bar'

expected_region_highlight=(
  "1 3 redirection" # <<<
  "4 6 default" # foo
  "8 11 builtin" # echo
  "13 16 redirection" # >>&!
  "17 19 default" # bar
)
