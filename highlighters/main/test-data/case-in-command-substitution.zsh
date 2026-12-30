# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

local -a words
words=( ${(z)${:-': $(case x in a) (:);; esac)'}} )
if (( $#words != 2 )); then
  # zsh 4.3 does this.
  skip_test="\${(z)} ends the command substitution at the ')' of the 'case' pattern"
fi

BUFFER=$': $(case x in a) (:);; esac)'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 28 default' # $(case x in a) (:);; esac)
  '3 28 command-substitution-unquoted' # $(case x in a) (:);; esac)
  '3 4 command-substitution-delimiter-unquoted' # $(
  '5 8 reserved-word' # case
  '10 10 default' # x
  '12 13 default' # in
  '15 15 default' # a
  '16 16 reserved-word' # )
  '18 18 reserved-word' # (
  '19 19 builtin' # :
  '20 20 reserved-word' # )
  '21 22 commandseparator' # ;;
  '24 27 reserved-word' # esac
  '28 28 command-substitution-delimiter-unquoted' # )
)
