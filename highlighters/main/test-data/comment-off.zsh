# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

unsetopt interactive_comments

BUFFER='# echo foo'

expected_region_highlight=(
  "1 1 unknown-token" # #
  "3 6 default" # " echo foo"
  "8 10 default" # " echo foo"
)
