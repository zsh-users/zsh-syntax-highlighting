# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# This used to be an infinite loop.

BUFFER=$'l+=( $1'

expected_region_highlight=(
  '1 4 assign' # l+=(
  '4 4 reserved-word' # (
  '6 7 default' # $1
)
