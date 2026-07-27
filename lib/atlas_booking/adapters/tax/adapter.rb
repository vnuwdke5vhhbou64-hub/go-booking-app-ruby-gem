# frozen_string_literal: true

module AtlasBooking
  module Adapters
    module Tax
      class Adapter
        def calculate(amount_cents:, schedule: nil, metadata: {})
          raise NotImplementedError
        end
      end
    end
  end
end
