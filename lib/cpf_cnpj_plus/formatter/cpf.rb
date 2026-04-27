# frozen_string_literal: true

module CpfCnpjPlus
  module Formatter
    # Responsável por formatar números de CPF para exibição.
    # Aplica a máscara padrão XXX.XXX.XXX-XX a partir de uma string numérica.
    class Cpf
      def self.format(cpf)
        cpf = cpf.to_s.gsub(/[^0-9]/, "")
        return nil unless cpf.length == 11

        "#{cpf[0..2]}.#{cpf[3..5]}.#{cpf[6..8]}-#{cpf[9..10]}"
      end
    end
  end
end
