# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='a=foo( bar ) :'

expected_region_highlight=(
  '1 12 assign' # a=foo( bar )
  '3 12 default' # foo( bar )
  '14 14 builtin' # :
)
