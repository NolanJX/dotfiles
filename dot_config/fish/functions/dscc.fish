function dscc
  set -x CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC '1'
  set -x ANTHROPIC_BASE_URL 'https://api.deepseek.com/anthropic'
  set -x CLAUDE_CODE_SIMPLE_SYSTEM_PROMPT '0'
  set -x CLAUDE_CODE_AUTO_COMPACT_WINDOW '786432'
  set -x CLAUDE_CODE_EFFORT_LEVEL 'max'

  if string match -q "$HOME/projects/personal/*" $PWD
    set -x ANTHROPIC_AUTH_TOKEN ''

    set -x ANTHROPIC_DEFAULT_FABLE_MODEL 'deepseek-flash[1m]'
    set -x ANTHROPIC_DEFAULT_OPUS_MODEL 'deepseek-flash[1m]'
    set -x ANTHROPIC_DEFAULT_SONNET_MODEL 'deepseek-flash[1m]'
    set -x ANTHROPIC_DEFAULT_HAIKU_MODEL 'deepseek-flash[1m]'

    set -x ANTHROPIC_MODEL 'deepseek-flash[1m]'
    set -x CLAUDE_CODE_SUBAGENT_MODEL 'deepseek-flash[1m]'

    claude $argv
  end
end
