# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias a=: b='a < <(a)'

BUFFER='b < <(b)'

expected_region_highlight=(
  '1 1 alias' # b
  '3 3 redirection' # <
  '5 8 default' # <(b)
  '5 8 process-substitution' # <(b)
  '5 6 process-substitution-delimiter' # <(
  '7 7 alias' # b
  '8 8 process-substitution-delimiter' # )
)
