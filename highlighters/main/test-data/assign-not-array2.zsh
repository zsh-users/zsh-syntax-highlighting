# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='a=foo\( :'

expected_region_highlight=(
  '1 7 assign' # a=foo\(
  '3 7 default' # foo\(
  '9 9 builtin' # :
)
