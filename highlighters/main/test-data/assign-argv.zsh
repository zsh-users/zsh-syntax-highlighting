# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

touch foo
BUFFER='42=foo 43+=bar'

expected_region_highlight=(
  "1 6 assign" # 42=foo
  "4 6 path" # foo
  "8 14 assign" # 43+=bar
  "12 14 default" # bar
)
