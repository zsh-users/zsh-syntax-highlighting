# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'esac; : ;; :'

expected_region_highlight=(
  '1 4 unknown-token' # esac
  '5 5 commandseparator' # ;
  '7 7 builtin' # :
  '9 10 unknown-token' # ;;
  '12 12 default' # :
)
