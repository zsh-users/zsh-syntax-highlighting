# Copyright © 2019 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

alias a='() { ls "$@" ; foo }'

BUFFER='a '

expected_region_highlight=(
  '1 1 unknown-token' # a
)
