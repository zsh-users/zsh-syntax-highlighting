# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# We aren't testing how this is highlighted; we're testing that it's not
# evaluated.  If it gets evaluated, the test suite will die.
BUFFER=$': /(e*exit 42*)'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 15 default' # /(e*exit 42*)
  '6 6 globbing' # *
  '14 14 globbing' # *
)
