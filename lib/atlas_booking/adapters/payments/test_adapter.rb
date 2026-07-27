# frozen_string_literal: true

module AtlasBooking
  module Adapters
    module Payments
      class TestAdapter < Adapter
        def initialize
          @store = {}
        end
        def authorize(amount_cents:, currency:, metadata: {})
          id = AtlasBooking::Utils::UUID.v4
          p = AtlasBooking::Domain::Entities::Payment.new(id: id, amount_cents: amount_cents, currency: currency, status: 'authorized', provider: 'test', provider_ref: 'TEST-AUTH')
          @store[id] = p
          p
        end
        def capture(payment_id:)
          p = @store[payment_id]
          raise AtlasBooking::PaymentError, 'payment not found' unless p
          p.status = 'captured'
          p
        end
        def refund(payment_id:, amount_cents: nil)
          p = @store[payment_id]
          raise AtlasBooking::PaymentError, 'payment not found' unless p
          p.status = 'refunded'
          p
        end
      end
    end
  end
end
