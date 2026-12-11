# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'{\nls\n} always { pwd }'

expected_region_highlight=(
  '1 1 reserved-word' # {
  '2 2 commandseparator' # \n
  '3 4 command' # ls
  '5 5 commandseparator' # \n
  '6 6 reserved-word' # }
  '8 13 reserved-word' # always
  '15 15 reserved-word' # {
  '17 19 builtin' # pwd
  '21 21 reserved-word' # }
)
