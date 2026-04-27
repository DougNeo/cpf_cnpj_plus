# frozen_string_literal: true

module CpfCnpjPlus
  # Módulo responsável por agrupar geradores de CPF e CNPJ.
  # Fornece métodos e classes auxiliares para geração de documentos brasileiros,
  # incluindo suporte a formatos tradicionais e CNPJ alfanumérico.
  module Generator
    require_relative "generator/cnpj"
    require_relative "generator/cpf"
  end
end
