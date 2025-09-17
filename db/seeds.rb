# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

not_loaded = Uf.where('extract(year from date) = ?', 2025).empty?

if not_loaded
  ufs = Api.date_uf(year: 2025)
  if ufs.present?
    data = ufs.map do |uf|
      { date: uf['Fecha'], amount: Uf.valor_to_f(uf['Valor']) }
    end
    Uf.insert_all(data)
  end
end
