# frozen_string_literal: true

require "open3"

RSpec.describe "exe/cpf_plus" do
  let(:exe_path) { File.expand_path("../../exe/cpf_plus", __dir__) }

  def run_cli(*args)
    Open3.capture3("ruby", exe_path, *args)
  end

  describe "--check" do
    it "reports a valid CPF as valid" do
      stdout, _stderr, status = run_cli("--check", "103.212.557-80")
      expect(stdout).to include("✅ CPF válido")
      expect(status).to be_success
    end

    it "reports an invalid CPF as invalid" do
      stdout, _stderr, status = run_cli("--check", "103.212.557-85")
      expect(stdout).to include("❌ CPF inválido")
      expect(status).to be_success
    end
  end

  describe "--format" do
    it "formats a raw CPF string" do
      stdout, _stderr, status = run_cli("--format", "10321255780")
      expect(stdout.strip).to eq("103.212.557-80")
      expect(status).to be_success
    end
  end

  describe "--generate" do
    it "generates a valid CPF" do
      stdout, _stderr, status = run_cli("--generate")
      expect(status).to be_success
      expect(CpfCnpjPlus.valid_cpf?(stdout.strip)).to be true
    end
  end
end
