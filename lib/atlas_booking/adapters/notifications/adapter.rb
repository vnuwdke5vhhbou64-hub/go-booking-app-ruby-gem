# frozen_string_literal: true

module AtlasBooking
  module Adapters
    module Notifications
      class Adapter
        def notify(to:, title:, body:, data: {})
          raise NotImplementedError
        end
      end
    end
  end
end
