# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# Simulate sudo not being installed.
#
# The 'hash' step is because, if sudo _really_ isn't installed, 'unhash sudo'
# would error out and break the test.
hash sudo=/usr/bin/env && unhash sudo

local PATH

BUFFER=$'sudo ls'

expected_region_highlight=(
  '1 4 unknown-token' # sudo
  '6 7 default' # ls - not 'command', since sudo isn't installed
)
