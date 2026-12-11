# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': $(( ((42)) ))'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 15 default' # $(( ((42)) ))
  '3 15 arithmetic-expansion' # $(( ((42)) ))
)
