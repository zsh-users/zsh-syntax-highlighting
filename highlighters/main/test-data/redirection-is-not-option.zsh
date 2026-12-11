# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': > -x >> --yy'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 3 redirection' # >
  '5 6 default' # -x
  '8 9 redirection' # >>
  '11 14 default' # --yy
)
