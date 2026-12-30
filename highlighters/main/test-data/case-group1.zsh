# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'case x in a|(b|c)d) :;; darwin*|(free|net)bsd*) :;; esac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 6 default' # x
  '8 9 default' # in
  '11 11 default' # a
  '12 12 reserved-word' # |
  '13 13 default' # (
  '14 14 default' # b
  '15 15 default' # |
  '16 16 default' # c
  '17 17 default' # )
  '18 18 default' # d
  '19 19 reserved-word' # )
  '21 21 builtin' # :
  '22 23 commandseparator' # ;;
  '25 31 default' # darwin*
  '31 31 globbing' # *
  '32 32 reserved-word' # |
  '33 33 default' # (
  '34 37 default' # free
  '38 38 default' # |
  '39 41 default' # net
  '42 42 default' # )
  '43 46 default' # bsd*
  '46 46 globbing' # *
  '47 47 reserved-word' # )
  '49 49 builtin' # :
  '50 51 commandseparator' # ;;
  '53 56 reserved-word' # esac
)
