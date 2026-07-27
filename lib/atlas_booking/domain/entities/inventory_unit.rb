# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Entities
      class InventoryUnit
        # A seat/slot/night instance under a Schedule
        attr_accessor :id, :schedule_id, :label, :state, :price_cents, :currency, :metadata, :hold_id, :booking_id
        def initialize(id:, schedule_id:, label:, state: :free, price_cents:, currency: 'USD', metadata: {})
          @id = id
          @schedule_id = schedule_id
          @label = label # e.g., seat number or slot label or date
          @state = state
          @price_cents = price_cents
          @currency = currency
          @metadata = metadata
          @hold_id = nil
          @booking_id = nil
        end
      end
    end
  end
end
