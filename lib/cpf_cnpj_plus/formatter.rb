# frozen_string_literal: true

module CpfCnpjPlus
  # Módulo responsável por agrupar formatadores de CPF e CNPJ.
  # Fornece métodos e classes auxiliares para formatação de documentos brasileiros,
  # incluindo suporte a formatos tradicionais e CNPJ alfanumérico.
  module Formatter
    require_relative "formatter/cnpj"
    require_relative "formatter/cpf"
  end
end
