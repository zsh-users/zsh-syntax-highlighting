# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case a b in c) :;; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 6 default' # a
  '8 8 unknown-token' # b
  '10 11 default' # in
  '13 13 default' # c
  '14 14 reserved-word' # )
  '16 16 builtin' # :
  '17 18 commandseparator' # ;;
  '20 23 reserved-word' # esac
)
