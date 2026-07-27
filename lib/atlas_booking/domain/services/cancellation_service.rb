# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Services
      class CancellationService
        def initialize(bookings_repo:, inventory_repo:, tickets_repo:, logger: AtlasBooking.logger)
          @bookings = bookings_repo
          @inventory = inventory_repo
          @tickets = tickets_repo
          @logger = logger
        end

        def cancel(booking_id:)
          b = @bookings.find(booking_id) or raise AtlasBooking::NotFound, 'booking not found'
          return b if [:cancelled, :refunded].include?(b.state)
          b.state = :cancelled
          @bookings.update(b)
          # Free inventory (strict systems would avoid freeing past events)
          b.items.each do |it|
            u = @inventory.find(it.unit_id)
            next unless u
            u.state = :free
            u.booking_id = nil
            @inventory.update(u)
          end
          b
        end
      end
    end
  end
end
