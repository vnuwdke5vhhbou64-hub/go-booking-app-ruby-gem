# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Entities
      class Ticket
        attr_accessor :id, :booking_id, :unit_id, :code, :issued_at, :metadata
        def initialize(id:, booking_id:, unit_id:, code:, metadata: {})
          @id = id
          @booking_id = booking_id
          @unit_id = unit_id
          @code = code
          @issued_at = Time.now
          @metadata = metadata
        end
      end
    end
  end
end
