# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

setopt autocd
alias x=/
BUFFER=$'x'

expected_region_highlight=(
  '1 1 alias' # x
)
