# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

touch '$foo'
BUFFER=': $foo \$foo'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 6 default' # $foo - if we add a "unquoted parameter expansion" style then this expectation should change
  '8 12 path' # \$foo
)
