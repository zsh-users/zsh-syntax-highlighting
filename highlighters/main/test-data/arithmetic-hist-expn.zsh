# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': $(( \!\! ))'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 11 default' # $(( !! ))
  '3 11 arithmetic-expansion' # $(( !! ))
  '7 8 history-expansion "issue #713"' # !!
)
