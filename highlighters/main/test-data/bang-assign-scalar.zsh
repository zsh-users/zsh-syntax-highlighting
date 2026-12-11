# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'foo=bar \! ls'

expected_region_highlight=(
  '1 7 assign' # foo=bar
  '5 7 default' # bar
  '9 9 unknown-token' # \!
  '11 12 command' # ls
)
