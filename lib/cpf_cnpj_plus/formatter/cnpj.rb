# frozen_string_literal: true

module CpfCnpjPlus
  module Formatter
    # Responsável por formatar números de CNPJ para exibição.
    # Suporta o formato numérico tradicional e o novo formato alfanumérico,
    # aplicando a máscara padrão XX.XXX.XXX/XXXX-XX.
    class Cnpj
      def self.format(cnpj)
        cnpj = cnpj.to_s.upcase.gsub(/[^A-Z0-9]/, "")
        return nil unless cnpj.length == 14

        "#{cnpj[0..1]}.#{cnpj[2..4]}.#{cnpj[5..7]}/#{cnpj[8..11]}-#{cnpj[12..13]}"
      end
    end
  end
end
