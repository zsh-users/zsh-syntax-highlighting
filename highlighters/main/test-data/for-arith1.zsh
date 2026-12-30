# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'for ((i=0;i<3;i++)) echo $i'

expected_region_highlight=(
  '1 3 reserved-word' # for
  '5 6 reserved-word' # ((
  '18 19 reserved-word' # ))
  '21 24 builtin' # echo
  '26 27 default' # $i
)
