# Copyright © 2024 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$': <foo 9<foo <>foo 9<>foo >foo 9>foo >|foo >\!foo >>foo >>|foo >>\!foo <<<foo <&9 >&9 <&- >&- <&p >&p >&foo &>foo >&|foo >&\!foo &>|foo &>\!foo >>&foo &>>foo >>&|foo >>&\!foo &>>|foo &>>\!foo'

expected_region_highlight=(
  '1 1 builtin' # :
  '3 3 redirection' # <
  '4 6 unknown-token' # foo
  '8 9 redirection' # 9<
  '10 12 unknown-token' # foo
  '14 15 redirection' # <>
  '16 18 default' # foo
  '20 22 redirection' # 9<>
  '23 25 default' # foo
  '27 27 redirection' # >
  '28 30 default' # foo
  '32 33 redirection' # 9>
  '34 36 default' # foo
  '38 39 redirection' # >|
  '40 42 default' # foo
  '44 45 redirection' # >\!
  '46 48 default' # foo
  '50 51 redirection' # >>
  '52 54 default' # foo
  '56 58 redirection' # >>|
  '59 61 default' # foo
  '63 65 redirection' # >>\!
  '66 68 default' # foo
  '70 72 redirection' # <<<
  '73 75 default' # foo
  '77 78 redirection' # <&
  '79 79 numeric-fd' # 9
  '81 82 redirection' # >&
  '83 83 numeric-fd' # 9
  '85 86 redirection' # <&
  '87 87 redirection' # -
  '89 90 redirection' # >&
  '91 91 redirection' # -
  '93 94 redirection' # <&
  '95 95 redirection' # p
  '97 98 redirection' # >&
  '99 99 redirection' # p
  '101 102 redirection' # >&
  '103 105 default' # foo
  '107 108 redirection' # &>
  '109 111 default' # foo
  '113 115 redirection' # >&|
  '116 118 default' # foo
  '120 122 redirection' # >&\!
  '123 125 default' # foo
  '127 129 redirection' # &>|
  '130 132 default' # foo
  '134 136 redirection' # &>\!
  '137 139 default' # foo
  '141 143 redirection' # >>&
  '144 146 default' # foo
  '148 150 redirection' # &>>
  '151 153 default' # foo
  '155 158 redirection' # >>&|
  '159 161 default' # foo
  '163 166 redirection' # >>&\!
  '167 169 default' # foo
  '171 174 redirection' # &>>|
  '175 177 default' # foo
  '179 182 redirection' # &>>\!
  '183 185 default' # foo
)
