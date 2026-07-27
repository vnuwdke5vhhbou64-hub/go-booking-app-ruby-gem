# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Entities
      class Payment
        attr_accessor :id, :amount_cents, :currency, :status, :provider, :provider_ref
        def initialize(id:, amount_cents:, currency:, status: 'authorized', provider: 'test', provider_ref: nil)
          @id = id
          @amount_cents = amount_cents
          @currency = currency
          @status = status
          @provider = provider
          @provider_ref = provider_ref
        end
      end
    end
  end
end
