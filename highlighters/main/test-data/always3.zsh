# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

setopt ignorebraces
BUFFER='echo { foo } always { bar }'

expected_region_highlight=(
  '1 4 builtin' # echo
  '6 6 default' # {
  '8 10 default' # foo
  '12 12 default' # }
  '14 19 default' # always
  '21 21 default' # {
  '23 25 default' # bar
  '27 27 default' # }
)
