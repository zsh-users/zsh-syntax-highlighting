# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

cdpath=( $PWD )
mkdir foo foo/bar

BUFFER="/foo"

expected_region_highlight=(
  '1 4 unknown-token' # x (/)
)
