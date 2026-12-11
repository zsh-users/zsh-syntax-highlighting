# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

touch 2

BUFFER=$'echo foo>&2'

expected_region_highlight=(
  '1 4 builtin' # echo
  '6 8 default' # foo
  '9 10 redirection' # >&
  '11 11 numeric-fd' # 2 (not path)
)
