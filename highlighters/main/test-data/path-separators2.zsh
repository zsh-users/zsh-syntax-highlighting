# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# ZSH_HIGHLIGHT_STYLES is empty in tests. The path-separator code however compares its values.
# For this test, make sure both these styles are set and identical:
ZSH_HIGHLIGHT_STYLES[path]=value
ZSH_HIGHLIGHT_STYLES[path_pathseparator]=value

BUFFER='ls /bin/'

expected_region_highlight=(
  "1 2 command" # ls
  "4 8 path"    # /bin/
)
