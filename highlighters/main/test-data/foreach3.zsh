# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'foreach x (a) do echo; done'

expected_region_highlight=(
  '1 7 reserved-word' # foreach
  '9 9 default' # x
  '11 11 reserved-word' # (
  '12 12 default' # a
  '13 13 reserved-word' # )
  '15 16 reserved-word' # do
  '18 21 builtin' # echo
  '22 22 commandseparator' # ;
  '24 27 reserved-word' # done
)
