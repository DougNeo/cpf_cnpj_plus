# frozen_string_literal: true

source "https://rubygems.org"
gemspec
gem "rake", "~> 13.0"
gem "rspec", "~> 3.0"
gem "rubocop", "~> 1.21"
gem "rubocop-rspec", "~> 3.6"

# Rails 8 (activemodel >= 8) exige Ruby >= 3.2, então o Gemfile padrão trava
# na série 7.x para rodar também no Ruby 3.1, a versão mínima da gem. O Rails 8
# é testado no CI via gemfiles/activemodel_8.gemfile.
gem "activemodel", "~> 7.2"

# connection_pool >= 3.0 exige Ruby >= 3.2 (dependência transitiva de
# activemodel/activesupport); trava abaixo disso para não quebrar o Ruby 3.1,
# a versão mínima suportada pela gem.
gem "connection_pool", "< 3.0"
