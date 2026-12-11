# Copyright © 2018.9958 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': %? %?foo'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 4 default' # %?
  '6 10 default' # %?foo
)
