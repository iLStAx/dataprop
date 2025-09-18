require 'rails_helper'

RSpec.describe UfsController, type: :controller do
  describe "GET #index" do
    let!(:uf) { Uf.create!(date: Date.today, amount: 39485.65) }

    it "assigns @uf and renders index" do
      get :index
      expect(assigns(:uf)).to eq(uf)
      expect(response).to render_template(:index)
    end
  end

  describe "POST #uf_by_date" do
    # para testear response.body con turbo
    render_views

    let!(:uf) { Uf.create!(date: Date.parse("2025-09-15"), amount: 39485.65) }

    it "assigns @uf and renders turbo stream partial" do
      post :uf_by_date, params: { year: "2025", month: "9" }, format: :turbo_stream

      # Comprobar que la variable de instancia está asignada
      expect(assigns(:filtered_ufs)).to eq([uf])

      # Comprobar que renderiza el partial correcto
      expect(response).to render_template(partial: "_uf")
      expect(response.body).to include("39485.65")
    end

    it "renders message if no UF found" do
      allow(Api).to receive(:date_uf) { {} }
      post :uf_by_date, params: { year: "2025", month: "1" }, format: :turbo_stream

      expect(assigns(:filtered_uf)).to be_nil.or eq(:no_data)
      expect(response.media_type).to eq Mime[:turbo_stream]
      expect(response.body).to include("No hay datos disponibles")
    end
  end
end

