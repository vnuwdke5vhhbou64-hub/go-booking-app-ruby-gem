# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Services
      class RefundService
        def initialize(bookings_repo:, payments_repo:, payment_service:, logger: AtlasBooking.logger)
          @bookings = bookings_repo
          @payments = payments_repo
          @payment = payment_service
          @logger = logger
        end

        def refund(booking_id:, amount_cents: nil)
          b = @bookings.find(booking_id) or raise AtlasBooking::NotFound, 'booking not found'
          pay_id = b.payment_id
          raise AtlasBooking::ValidationError, 'no payment' unless pay_id
          @payment.refund(payment_id: pay_id, amount_cents: amount_cents)
          b.state = :refunded
          @bookings.update(b)
          b
        end
      end
    end
  end
end
