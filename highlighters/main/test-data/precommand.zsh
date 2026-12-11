# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=': command zzzzzz'

expected_region_highlight=(
  "1 1 builtin" # :
  "3 9 default" # not precommand
  "11 16 default" # not unknown-token (since 'zzzzzz' is not a command)
)
