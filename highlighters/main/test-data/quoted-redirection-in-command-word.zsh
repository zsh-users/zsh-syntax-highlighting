# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'">" foo ls'

expected_region_highlight=(
  '1 3 unknown-token' # ">" - not "redirection"
  '5 7 default' # foo
  '9 10 default' # ls - not "command"
)
