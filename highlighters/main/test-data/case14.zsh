# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case $x in a) :;; esac :'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 7 default' # $x
  '9 10 default' # in
  '12 12 default' # a
  '13 13 reserved-word' # )
  '15 15 builtin' # :
  '16 17 commandseparator' # ;;
  '19 22 reserved-word' # esac
  '24 24 unknown-token' # :
)
