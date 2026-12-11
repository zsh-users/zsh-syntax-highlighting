# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# Assumes that '/bin/sh' exists and '/bin/s' does not exist.
# Related to path_prefix.zsh

PREBUFFER=$'ls \\\n'
BUFFER='/bin/s'

expected_region_highlight=(
  '1 6 path_prefix' # /bin/s
)
