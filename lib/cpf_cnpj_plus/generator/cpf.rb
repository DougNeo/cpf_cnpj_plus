# frozen_string_literal: true

module CpfCnpjPlus
  module Generator
    # Responsável por gerar números de CPF válidos aleatoriamente.
    # Calcula os dígitos verificadores conforme o algoritmo oficial da Receita Federal.
    class Cpf
      def self.generate
        loop do
          base = Array.new(9) { rand(0..9) }
          cpf = build_cpf(base)
          return cpf unless Validator::Cpf.cpf_not_valid?(cpf)
        end
      end

      def self.build_cpf(base)
        d1 = calculate_digit(base, (2..10).to_a.reverse)
        d2 = calculate_digit(base + [d1], (2..11).to_a.reverse)
        (base + [d1, d2]).join
      end

      def self.calculate_digit(digits, weights)
        soma = digits.each_with_index.sum { |d, i| d * weights[i] }
        result = (soma * 10) % 11
        result == 10 ? 0 : result
      end
    end
  end
end
