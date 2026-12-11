# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='f g h () pwd'

expected_region_highlight=(
  '1 1 TBD "issue #223"' # f
  '3 3 TBD "issue #223"' # g
  '5 5 TBD "issue #223"' # h
  '7 8 reserved-word' # ()
  '10 12 builtin' # pwd
)
