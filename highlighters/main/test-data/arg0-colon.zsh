# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=''\''x: /'

expected_region_highlight=(
  '1 5 unknown-token' # \'x: /
)
