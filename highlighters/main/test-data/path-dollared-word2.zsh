# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

local lambda="''"
touch \$lambda
BUFFER=': \$lambda'

expected_region_highlight=(
  "1 1 builtin" # :
  "3 10 path" # \$lambda
)
