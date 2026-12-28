zsh-syntax-highlighting / tests
===============================

Utility scripts for testing zsh-syntax-highlighting highlighters.

The tests harness expects the highlighter directory to contain a `test-data`
directory with test data files.
See the [main highlighter](../highlighters/main/test-data) for examples.

Tests should set the following variables:

1.
Each test should define the string `$BUFFER` that is to be highlighted and the
array parameter `$expected_region_highlight`.
Each string in the array gives the first character, last character and
expected style of one highlight.  Count from 1 and include both endpoints.
For example, a `main` test with `BUFFER='echo hello'` can set
`expected_region_highlight=('1 4 builtin' '6 10 default')`.
The first entry covers `echo` and the second covers `hello`.
The style is normally a key of `$ZSH_HIGHLIGHT_STYLES`.  See
[HACKING.md](../HACKING.md) for the `pattern` and `regexp` highlighters.
An optional fourth field marks that test point as TODO and explains why
it is expected to fail.  A failure at that point is allowed, but an
unexpected pass fails the test.  For example, the
[alias test](../highlighters/main/test-data/alias-precommand-option-argument2.zsh)
uses `'18 21 command "issue #540"'`.  The inner quotes keep the explanation
together as one field.

2. 
If a test sets `$skip_test` to a non-empty string, the test will be skipped
with the provided string as the reason.

3. 
If a test sets `$fail_test` to a non-empty string, the harness reports a
setup failure with that string as the reason.  This takes precedence over
`$skip_test`.

4.
If a test sets `unsorted=1` the order of highlights in `$expected_region_highlight`
need not match the order in `$region_highlight`.

5.
Normally, tests fail if `$expected_region_highlight` and `$region_highlight`
have different numbers of elements.  Set `$expected_mismatch` to a non-empty
explanation to mark this check as TODO, for example when the highlighter
produces an extra highlight.  If any entry has a fourth field, the harness
skips the count check unless `$expected_mismatch` is set to a non-empty string.

**Note**: The start and end positions in `$region_highlight` use zero-based
offsets and exclude the end.  For example, `echo` above spans offsets
`0 4` in `$region_highlight` and positions `1 4` in `$expected_region_highlight`.

**Note**: Tests are run with `setopt NOUNSET WARN_CREATE_GLOBAL`, so any
variables the test creates must be declared local.

**Isolation**: Each test is run in a separate subshell, so any variables,
aliases, functions, etc., it defines will be visible to the tested code (that
computes `$region_highlight`), but will not affect subsequent tests.  The
current working directory of tests is set to a newly-created empty directory,
which is automatically cleaned up after the test exits. For example:

```zsh
setopt PATH_DIRS
mkdir -p foo/bar
touch foo/bar/testing-issue-228
chmod  +x foo/bar/testing-issue-228
path+=( "$PWD"/foo )

BUFFER='bar/testing-issue-228'

expected_region_highlight=(
  "1 21 command" # bar/testing-issue-228
)
```


Writing new tests
-----------------

An experimental tool is available to generate test files:

```zsh
zsh -f tests/generate.zsh 'ls -x' acme newfile
```

This generates a `highlighters/acme/test-data/newfile.zsh` test file based on
the current highlighting of the given `$BUFFER` (in this case, `ls -x`).

_This tool is experimental._  Its interface may change.  In particular it may
grow ways to set `$PREBUFFER` to inject free-form code into the generated file.


Highlighting test
-----------------

[`test-highlighting.zsh`](test-highlighting.zsh) tests the correctness of
the highlighting. Usage:

```zsh
zsh test-highlighting.zsh <HIGHLIGHTER NAME>
```

All tests may be run with

```zsh
make test
```

which will run all highlighting tests and report results in [TAP format][TAP].
By default, the results of all tests will be printed; to show only "interesting"
results (tests that failed but were expected to succeed, or vice-versa), run
`make quiet-test` (or `make test QUIET=y`).

[TAP]: https://testanything.org/


Performance test
----------------

[`test-perfs.zsh`](test-perfs.zsh) measures the time spent doing the
highlighting. Usage:

```zsh
zsh test-perfs.zsh <HIGHLIGHTER NAME>
```

All tests may be run with

```zsh
make perf
```
