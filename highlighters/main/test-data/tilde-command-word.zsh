# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

hash -d D=/usr/bin

BUFFER='~D/env foo'

expected_region_highlight=(
  "1 6  command" # ~D/env [= /usr/bin/env
  "8 10 default" # foo
)
