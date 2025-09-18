class DailyUfJob < ApplicationJob
  def self.perform
    uf = Api.date_uf.first
    if uf.present?
      fecha = uf['Fecha'].to_date
      daily_uf = Uf.find_by(date: fecha)
      if daily_uf.nil?
        Uf.create(date: fecha, amount: uf['Valor'])
      elsif daily_uf.amount != uf['Valor']
        if Rails.cache.exist?("uf_#{fecha.year}_#{fecha.month}_#{fecha.day}")
          Rails.cache.delete("uf_#{fecha.year}_#{fecha.month}_#{fecha.day}")
        end
        daily_uf.update(amount: uf['Valor'])
      end
    end
  end
end
