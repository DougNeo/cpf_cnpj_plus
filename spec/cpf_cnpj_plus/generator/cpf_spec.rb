# frozen_string_literal: true

RSpec.describe CpfCnpjPlus::Generator::Cpf do
  describe ".generate" do
    subject(:cpf) { described_class.generate }

    it "returns a string with 11 digits" do
      expect(cpf).to match(/^\d{11}$/)
    end

    it "returns a CPF that passes validation" do
      expect(CpfCnpjPlus::Validator::Cpf.valid?(cpf)).to be true
    end

    it "never generates a CPF with all digits the same" do
      generated = Array.new(20) { described_class.generate }
      generated.each do |c|
        expect(c).not_to match(/^(\d)\1{10}$/)
      end
    end

    it "generates different CPFs across calls" do
      samples = Array.new(10) { described_class.generate }
      expect(samples.uniq.length).to be > 1
    end

    it "discards a CPF with all digits the same and draws again" do
      allow(CpfCnpjPlus::Validator::Cpf).to receive(:cpf_not_valid?).and_return(true, false)
      expect(cpf).to match(/^\d{11}$/)
      expect(CpfCnpjPlus::Validator::Cpf).to have_received(:cpf_not_valid?).twice
    end
  end
end
