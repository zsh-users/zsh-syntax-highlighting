# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

setopt interactivecomments

BUFFER=$'case x # c\nin # c\na) echo ;;\n# c\nesac'

expected_region_highlight=(
  '1 4 reserved-word' # case
  '6 6 default' # x
  '8 10 comment' # # c
  '11 11 commandseparator' # \n
  '12 13 default' # in
  '15 17 comment' # # c
  '18 18 commandseparator' # \n
  '19 19 default' # a
  '20 20 reserved-word' # )
  '22 25 builtin' # echo
  '27 28 commandseparator' # ;;
  '29 29 commandseparator' # \n
  '30 32 comment' # # c
  '33 33 commandseparator' # \n
  '34 37 reserved-word' # esac
)
