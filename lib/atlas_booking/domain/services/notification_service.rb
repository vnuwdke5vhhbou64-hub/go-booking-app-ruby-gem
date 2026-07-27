# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Services
      class NotificationService
        def initialize(adapter: AtlasBooking.configuration.notifications_adapter)
          @adapter = adapter
        end
        def notify(customer_id:, title:, body:)
          @adapter.notify(to: customer_id, title: title, body: body)
        end
      end
    end
  end
end
