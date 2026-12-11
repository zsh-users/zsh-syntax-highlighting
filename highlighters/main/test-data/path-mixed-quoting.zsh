# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

touch foo

BUFFER=$': \'f\'oo'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 7 path' # \'f\'oo
  '3 5 single-quoted-argument' # \'f\'
)
