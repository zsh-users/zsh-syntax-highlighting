# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='[[ -n foo; echo ]]'

expected_region_highlight=(
  '1 2 reserved-word' # [[
  '4 5 single-hyphen-option' # -n
  '7 9 default' # foo
  '10 10 unknown-token' # ;
  '12 15 builtin' # echo
  '17 18 default' # ]]
)
