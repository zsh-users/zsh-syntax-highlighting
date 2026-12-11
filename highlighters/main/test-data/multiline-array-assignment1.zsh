# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'foo=(\nbar) env'

expected_region_highlight=(
  '1 5 assign' # foo=(
  '5 5 reserved-word' # (
  '6 6 commandseparator' # \n
  '7 9 default' # bar
  '10 10 assign' # )
  '10 10 reserved-word' # )
  '12 14 precommand' # env
)
