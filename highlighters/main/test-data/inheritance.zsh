# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

_zsh_highlight_add_highlight()
{
  region_highlight+=("$1 $2 ${(j.,.)argv[3,-1]}")
}

BUFFER='type'

expected_region_highlight=(
  '1 4 builtin,arg0' # type
)
