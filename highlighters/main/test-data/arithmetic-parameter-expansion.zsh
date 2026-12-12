# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'print $(( ${#a[@]} + $a[@] + ${x:-1} ))'

expected_region_highlight=(
  '1 5 builtin' # print
  '7 39 default' # $(( ${#a[@]} + $a[@] + ${x:-1} ))
  '7 39 arithmetic-expansion' # $(( ${#a[@]} + $a[@] + ${x:-1} ))
)
