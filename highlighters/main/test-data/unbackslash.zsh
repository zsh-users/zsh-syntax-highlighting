# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='\sh'

expected_region_highlight=(
  "1 3 command" # \sh (runs 'sh', bypassing aliases)
)
