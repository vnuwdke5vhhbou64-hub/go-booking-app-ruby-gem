# frozen_string_literal: true

module AtlasBooking
  module Adapters
    module Tax
      class FlatRateAdapter < Adapter
        def initialize(rate: 0.0)
          @rate = rate
        end
        def calculate(amount_cents:, schedule: nil, metadata: {})
          (amount_cents * @rate).round
        end
      end
    end
  end
end
