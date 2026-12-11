# Copyright © 2017 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

touch '*'
BUFFER=': * \*'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 3 default' # *
  '3 3 globbing' # *
  '5 6 path' # \*
)
