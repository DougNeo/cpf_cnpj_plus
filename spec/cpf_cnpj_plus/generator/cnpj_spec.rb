# frozen_string_literal: true

RSpec.describe CpfCnpjPlus::Generator::Cnpj do
  describe ".generate" do
    context "without options (numeric)" do
      subject(:cnpj) { described_class.generate }

      it "returns a string with 14 characters" do
        expect(cnpj.length).to eq(14)
      end

      it "contains only digits" do
        expect(cnpj).to match(/^\d{14}$/)
      end

      it "returns a CNPJ that passes validation" do
        expect(CpfCnpjPlus::Validator::Cnpj.valid?(cnpj)).to be true
      end

      it "generates different CNPJs across calls" do
        samples = Array.new(10) { described_class.generate }
        expect(samples.uniq.length).to be > 1
      end

      it "discards a CNPJ with all characters the same and draws again" do
        allow(CpfCnpjPlus::Validator::Cnpj).to receive(:cnpj_not_valid?).and_return(true, false)
        expect(cnpj).to match(/^\d{14}$/)
        expect(CpfCnpjPlus::Validator::Cnpj).to have_received(:cnpj_not_valid?).twice
      end
    end

    context "with alphanumeric: true" do
      subject(:cnpj) { described_class.generate(alphanumeric: true) }

      it "returns a string with 14 characters" do
        expect(cnpj.length).to eq(14)
      end

      it "contains only uppercase letters and digits" do
        expect(cnpj).to match(/^[A-Z0-9]{14}$/)
      end

      it "contains at least one letter in the base (first 12 chars)" do
        expect(cnpj[0..11]).to match(/[A-Z]/)
      end

      it "always has numeric check digits (last 2 chars)" do
        expect(cnpj[12..13]).to match(/^\d{2}$/)
      end

      it "returns a CNPJ that passes validation" do
        expect(CpfCnpjPlus::Validator::Cnpj.valid?(cnpj)).to be true
      end

      it "generates different CNPJs across calls" do
        samples = Array.new(10) { described_class.generate(alphanumeric: true) }
        expect(samples.uniq.length).to be > 1
      end
    end
  end
end
