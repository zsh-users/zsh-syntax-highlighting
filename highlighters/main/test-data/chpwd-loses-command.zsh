# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

if [[ $OSTYPE == msys ]]; then
  skip_test='Cannot chmod +x in msys2'
else
  mkdir -p sub
  touch tool
  chmod +x tool

  BUFFER='./tool'
  CURSOR=$#BUFFER
  PENDING=0
  WIDGET=z-sy-h-test-harness-test-widget

  _zsh_highlight
  [[ $region_highlight[1] == '0 6 command' ]] || fail_test='expected a command before changing directory'

  region_highlight=()
  builtin cd -q -- sub
  expected_region_highlight=('1 6 unknown-token')
fi
