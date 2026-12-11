# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

touch foo
BUFFER=$': `ls fo'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 8 default' # `ls fo
  '3 8 back-quoted-argument-unclosed' # `ls fo
  '3 3 back-quoted-argument-delimiter' # `
  '4 5 command' # ls
  '7 8 path_prefix' # fo
)
