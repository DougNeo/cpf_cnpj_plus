## [Unreleased]

## [0.5.0] - 2026-12-15

- Adicionado mascaramento de documentos para exibição segura (LGPD):
  `CpfCnpjPlus.mask_cpf` (`"***.456.789-**"`), `CpfCnpjPlus.mask_cnpj`
  (`"**.345.678/0001-**"`) e `CpfCnpjPlus.mask` (detecta o tipo). Aceitam
  `strict: true`, como os métodos de formatação.
- Validador ActiveModel: nova opção `specific_message: true`, que usa as
  chaves de erro `:invalid_cpf`, `:invalid_cnpj` ou `:invalid_cpf_cnpj`, com
  traduções em `pt-BR` e `en`. Sem a opção, o comportamento não muda
  (continua usando `:invalid`).
- CI passa a testar o validador também com Rails/ActiveModel 8
  (`gemfiles/activemodel_8.gemfile`), além da série 7.2.
- Corrigida a medição de cobertura dos testes: o SimpleCov era iniciado
  depois de a gem ser carregada e só media o validador ActiveModel. Agora
  mede toda a gem, incluindo branches (100% de linhas e de branches).

## [0.4.0] - 2026-08-01

- Adicionada API unificada que detecta CPF ou CNPJ pelo tamanho do
  documento: `CpfCnpjPlus.valid?`, `CpfCnpjPlus.format` e
  `CpfCnpjPlus.generate(:cpf | :cnpj, alphanumeric:)`.
- Adicionado `CpfCnpjPlus.alphanumeric_cnpj?`, que identifica se um CNPJ
  válido já usa o novo padrão alfanumérico (útil para auditar bases de
  dados antes da migração de julho de 2026).
- `format_cpf`/`format_cnpj` (e a nova `format`) agora aceitam a opção
  `strict: true`, que retorna `nil` quando os dígitos verificadores ou a
  estrutura do documento são inválidos, em vez de formatar um documento
  incorreto silenciosamente.
- Adicionado validador opcional para ActiveModel/Rails
  (`require "cpf_cnpj_plus/active_model_validator"`), permitindo
  `validates :campo, cpf_cnpj: true` (ou `type: :cpf`/`type: :cnpj`) em
  models. Não é carregado por padrão e não adiciona `activemodel` como
  dependência de runtime.
- Testes adicionados para todas as features acima (100% de cobertura de
  linhas).

## [0.3.1] - 2026-08-01

- Corrigido `exe/cnpj_plus --check`, que chamava um método inexistente
  (`CpfCnpjPlus.valid?`) e quebrava com `NoMethodError`; agora usa
  `valid_cnpj?`.
- Corrigida a rejeição de CNPJs alfanuméricos "conhecidamente inválidos":
  antes só bases numéricas com todos os dígitos iguais eram rejeitadas;
  agora qualquer base de 12 caracteres repetidos é rejeitada, incluindo
  letras (ex.: `"AAAAAAAAAAAA45"`).
- Removida dependência morta de `byebug` nos specs do validator, que
  quebrava `bundle exec rspec` em ambiente limpo (CI).
- Corrigido o workflow de CI, que disparava em push apenas na branch
  `master` e nunca era executado em `main`.
- Corrigida a documentação do README, que citava um método
  `CpfCnpjPlus.generate` inexistente (o correto é `generate_cpf`/`generate_cnpj`).
- Adicionados testes para os casos acima e para os executáveis
  `cnpj_plus`/`cpf_plus`.

## [0.1.0] - 2025-07-06

- Initial release
- Basic functionality for CPF and CNPJ validation.

## [0.2.0] - 2025-07-07

- Adjustment to be able to create the two new generation and formatting methods

## [0.3.0] - 2026-04-27

- Added the `generate_cpf` method to generate valid CPF numbers.
- Added the `generate_cnpj` method to generate valid CNPJ numbers.
- Added the `format_cpf` method to format CPF numbers in the standard format (XXX.XXX.XXX-XX).
- Added the `format_cnpj` method to format CNPJ numbers in the standard format (XX.XXX.XXX/XXXX-XX).
- Updated the README.md file to include examples of the new generation and formatting methods.


