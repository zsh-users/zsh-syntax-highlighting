# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='[ -n foo ]'

expected_region_highlight=(
  '1 1 builtin' # [
  '3 4 single-hyphen-option' # -n
  '6 8 default' # foo
  '10 10 builtin' # ]
)
