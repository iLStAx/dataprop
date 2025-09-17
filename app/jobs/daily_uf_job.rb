class DailyUfJob < ApplicationJob
  def self.perform
    uf = Api.date_uf
    if uf.present?
      daily_uf = Uf.find_by(date: uf['Fecha'])
      if daily_uf.nil?
        Uf.create(date: uf['Fecha'], amount: uf['Valor'])
      elsif daily_uf.amount != uf['Valor']
        daily_uf.update(amount: uf['Valor'])
      end
    end
  end
end
