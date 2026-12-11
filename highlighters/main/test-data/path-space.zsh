# Copyright © 2010-2011 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

mkdir A
touch "A/mu with spaces"
BUFFER='ls A/mu\ with\ spaces'

expected_region_highlight=(
  "1 2  command" # ls
  "4 21 path"    # A/mu\ with\ spaces
)
