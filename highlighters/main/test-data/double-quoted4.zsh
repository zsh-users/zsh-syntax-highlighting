# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=': "${foo}bar"'

expected_region_highlight=(
  "1 1 builtin" # :
  "3 13 default" # "${foo}bar"
  "3 13 double-quoted-argument" # "${foo}bar"
  "4 9 dollar-double-quoted-argument" # ${foo}
)
