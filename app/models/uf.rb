class Uf < ApplicationRecord
  validates :date, presence: true
  validates :amount, presence: true, numericality: true

  def self.valor_to_f(valor)
    valor.gsub('.', '').gsub(',', '.').to_f
  end
end
