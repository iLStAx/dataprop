class UfsController < ApplicationController
  def index
    @uf = Uf.find_by(date: Time.zone.now)
    if @uf.nil?
      hash = Api.date_uf
      if hash.present?
        @uf = Uf.new(date: hash["Fecha"], amount: Uf.valor_to_f(hash["Valor"]))
      end
    end
  end

  def uf_by_date
    date = params[:date].to_date
    @filtered_uf = Rails.cache.fetch("uf_#{date}") do
      date = date.to_date
      uf = Uf.find_by(date: date)
      if uf.nil?
        hash = Api.date_uf
        if hash.present?
          uf = Uf.create(date: date, amount: Uf.valor_to_f(hash["Valor"]))
        end
      end
      uf
    end

    respond_to do |format|
      format.turbo_stream { render partial: "uf", locals: { uf: @filtered_uf } }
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
