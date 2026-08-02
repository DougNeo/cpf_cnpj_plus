# frozen_string_literal: true

require "open3"

RSpec.describe "exe/cnpj_plus" do
  let(:exe_path) { File.expand_path("../../exe/cnpj_plus", __dir__) }

  def run_cli(*args)
    Open3.capture3("ruby", exe_path, *args)
  end

  describe "--check" do
    it "reports a valid numeric CNPJ as valid" do
      stdout, _stderr, status = run_cli("--check", "12.345.678/0001-95")
      expect(stdout).to include("✅ CNPJ válido")
      expect(status).to be_success
    end

    it "reports a valid alphanumeric CNPJ as valid" do
      stdout, _stderr, status = run_cli("--check", "12ABC34501DE35")
      expect(stdout).to include("✅ CNPJ válido")
      expect(status).to be_success
    end

    it "reports an invalid CNPJ as invalid" do
      stdout, _stderr, status = run_cli("--check", "12.345.678/0001-96")
      expect(stdout).to include("❌ CNPJ inválido")
      expect(status).to be_success
    end
  end

  describe "--format" do
    it "formats a raw numeric CNPJ" do
      stdout, _stderr, status = run_cli("--format", "12345678000195")
      expect(stdout.strip).to eq("12.345.678/0001-95")
      expect(status).to be_success
    end
  end

  describe "--generate" do
    it "generates a valid numeric CNPJ by default" do
      stdout, _stderr, status = run_cli("--generate")
      expect(status).to be_success
      expect(CpfCnpjPlus.valid_cnpj?(stdout.strip)).to be true
    end

    it "generates a valid alphanumeric CNPJ with --alphanumeric" do
      stdout, _stderr, status = run_cli("--generate", "--alphanumeric")
      expect(status).to be_success
      generated = stdout.strip
      expect(CpfCnpjPlus.valid_cnpj?(generated)).to be true
      expect(generated).to match(/[A-Z]/)
    end
  end
end
