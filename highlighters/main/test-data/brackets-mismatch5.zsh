# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='echo { }'

expected_region_highlight=(
  '1 4 builtin' # echo
  '6 6 default' # {
  '8 8 unknown-token' # }
)
