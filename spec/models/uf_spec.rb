require 'rails_helper'

RSpec.describe Uf, type: :model do
  describe 'validations' do
    it 'not be valid without fields' do
      uf = Uf.new
      expect(uf).not_to be_valid
    end

    it 'not be valid only with date' do
      uf = Uf.new(date: Time.zone.now)
      expect(uf).not_to be_valid
      expect(uf.errors[:amount]).to include("can't be blank")
    end

    it 'not be valid only with amount' do
      uf = Uf.new(amount: 12345)
      expect(uf).not_to be_valid
      expect(uf.errors[:date]).to include("can't be blank")
    end

    it 'be valid' do
      uf = Uf.new(amount: 12345, date: Time.zone.now)
      expect(uf).to be_valid
    end
  end

  describe ".valor_to_f" do
    it "converts '39.485,65' to 39485.65" do
      expect(Uf.valor_to_f("39.485,65")).to eq(39485.65)
    end

    it "converts '1.234,56' to 1234.56" do
      expect(Uf.valor_to_f("1.234,56")).to eq(1234.56)
    end
  end
end
