class Api
  class << self
    # default value it's daily uf
    def date_uf(year: nil, month: nil, day: nil)
      query_params = ""
      query_params += "/#{year}" if year.present?
      query_params += "/#{month}" if year.present? && month.present?
      query_params += "/dias/#{day}" if year.present? && month.present? && day.present?
      url = "https://api.sbif.cl/api-sbifv3/recursos_api/uf#{query_params}?apikey=#{ENV['API_KEY']}&formato=json"
      response = RestClient.get(url)
      response = JSON.parse(response.body)["UFs"]
      (year.nil? || day.present?) ? response.first : response
    rescue RestClient::Exception => e
      Rails.logger.error "La respuesta de la API falló: #{e.message}"
      (year.nil? || day.present?) ? nil : []
    end
  end
end
