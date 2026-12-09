# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case x in a) :;; (a) true) :;; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 6 default' # x
  '8 9 default' # in
  '11 11 default' # a
  '12 12 reserved-word' # )
  '14 14 builtin' # :
  '15 16 commandseparator' # ;;
  '18 18 reserved-word' # (
  '19 19 default' # a
  '20 20 reserved-word' # )
  '22 25 builtin' # true
  '26 26 unknown-token' # )
  '28 28 default' # :
  '29 30 commandseparator' # ;;
  '32 35 reserved-word' # esac
)
