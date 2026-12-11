# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

PREBUFFER=$'echo \\\n'
BUFFER='noglob'

expected_region_highlight=(
  "1 6 default" # 'noglob' highlighted as a string, not as a precomand
)
