class UfsController < ApplicationController
  def index
    @uf = Uf.find_by(date: Time.zone.now)
    if @uf.nil?
      response = Api.date_uf
      if response.present?
        @uf = Uf.new(date: response.first["Fecha"], amount: Uf.valor_to_f(response.first["Valor"]))
      end
    end
  end

  def uf_by_date
    year = params[:year].to_i
    month = params[:month].to_i
    @filtered_ufs = Rails.cache.fetch("uf_#{year}_#{month}") do
      uf = Uf.where(date: Date.new(year, month, 1).all_month)
      if uf.empty?
        response = Api.date_uf(year: year, month: month)
        data = response.map do |uf_data|
          { date: uf_data['Fecha'], amount: Uf.valor_to_f(uf_data['Valor'])}
        end
        result = Uf.insert_all(data, returning: [:id])
        ids = result.rows.map(&:first)
        Uf.where(id: ids)
      end
      uf
    end

    respond_to do |format|
      format.turbo_stream { render partial: "uf", locals: { ufs: @filtered_ufs } }
    end
  end

  private
  # Use callbacks to share common setup or constraints between actions.
  def set_uf
    @uf = Uf.find(params.expect(:id))
  end

  # Only allow a list of trusted parameters through.
  def uf_params
    params.expect(uf: [ :amount, :date ])
  end
end
