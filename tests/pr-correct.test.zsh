#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-correct

assert_match '%R' "$pr_correct" 'value contains the %R (typo) escape'
assert_match '%r' "$pr_correct" 'value contains the %r (correction) escape'

assert_match 'Change .* to .*\? \(Yes, No, Abort, Edit\) > $' "$(plain "$pr_correct")" 'question text'

harness_finish
