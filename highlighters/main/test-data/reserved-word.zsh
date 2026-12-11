# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='repeat "1" do done'

expected_region_highlight=(
  "1 6 reserved-word" # repeat
  "8 10 default" # "1"
  "8 10 double-quoted-argument" # "1"
  "12 13 reserved-word" # do
  "15 18 reserved-word" # done
)
