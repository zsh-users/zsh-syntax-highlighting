# Copyright © 2021 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# Have to use cat here as it must be a command that exists.
# Otherwise, the test would fail with the first token being recognized
# as an "unknown-token".
alias ]=cat

BUFFER='] /'

expected_region_highlight=(
  '1 1 alias' # ]
  '3 3 path' # /
)
