# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Repositories
      module InMemory
        class TicketsRepository
          def initialize; @by_id = {}; @by_booking = Hash.new { |h,k| h[k] = [] }; end
          def create(t); @by_id[t.id] = t; @by_booking[t.booking_id] << t; end
          def for_booking(booking_id); @by_booking[booking_id] || []; end
        end
      end
    end
  end
end
