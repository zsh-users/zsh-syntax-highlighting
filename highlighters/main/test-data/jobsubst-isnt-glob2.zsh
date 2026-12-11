# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': foo%?bar'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 10 default' # foo%?bar
  '7 7 globbing' # ?
)
