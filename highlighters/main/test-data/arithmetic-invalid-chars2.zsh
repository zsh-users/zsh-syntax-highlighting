# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'print $(( @ + {1} ))'

expected_region_highlight=(
  '1 5 builtin' # print
  '7 20 default' # $(( @ + {1} ))
  '7 20 arithmetic-expansion' # $(( @ + {1} ))
  '11 11 unknown-token' # @
  '15 15 unknown-token' # {
  '17 17 unknown-token' # }
)
