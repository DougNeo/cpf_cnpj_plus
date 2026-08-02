# frozen_string_literal: true

require_relative "lib/cpf_cnpj_plus/version"

Gem::Specification.new do |spec|
  spec.name          = "cpf_cnpj_plus"
  spec.version       = CpfCnpjPlus::VERSION
  spec.authors       = ["DougNeo"]
  spec.email         = ["doug.neo@gmail.com"]

  spec.summary       = "Validação, geração e formatação de números de CPF e CNPJ para o Brasil."
  spec.description   = "Fornece métodos práticos para validar, gerar e formatar números de CPF e CNPJ " \
                        "(incluindo o novo CNPJ alfanumérico), com API para Ruby puro, validador opcional " \
                        "para Rails/ActiveModel e ferramentas de linha de comando."

  spec.homepage      = "https://github.com/DougNeo/cpf_cnpj_plus"

  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.1.0"

  spec.metadata["allowed_push_host"] = "https://rubygems.org"
  spec.metadata["rubygems_mfa_required"] = "true"

  spec.metadata["source_code_uri"]   = "https://github.com/DougNeo/cpf_cnpj_plus"
  spec.metadata["changelog_uri"]     = "https://github.com/DougNeo/cpf_cnpj_plus/blob/main/CHANGELOG.md"

  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ test/ spec/ features/ .git .github appveyor Gemfile])
    end
  end
  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]
  # Rails 8 (activemodel >= 8) exige Ruby >= 3.2 via connection_pool, o que
  # quebraria o CI na versão mínima suportada pela gem (Ruby 3.1). Trava na
  # série 7.x, que ainda cobre Ruby 3.1-4.0.
  spec.add_development_dependency "activemodel", "~> 7.2"
  spec.add_development_dependency "simplecov"
end
