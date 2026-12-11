# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='a+=(lorem ipsum)'

expected_region_highlight=(
  "1 4 assign" # a+=(
  "4 4 reserved-word" # (
  "5 9 default" # lorem
  "11 15 default" # ipsum
  "16 16 assign" # )
  "16 16 reserved-word" # )
)
