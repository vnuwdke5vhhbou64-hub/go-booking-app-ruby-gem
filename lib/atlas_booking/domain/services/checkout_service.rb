# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Services
      class CheckoutService
        def initialize(inventory_repo:, holds_repo:, bookings_repo:, payments_repo:, tickets_repo:, pricing_service:, payment_service:, notifications_service:, logger: AtlasBooking.logger)
          @inventory = inventory_repo
          @holds = holds_repo
          @bookings = bookings_repo
          @payments = payments_repo
          @pricing = pricing_service
          @payment = payment_service
          @tickets = tickets_repo
          @notify = notifications_service
          @logger = logger
        end

        def checkout_from_hold(hold_id:, customer_id:, coupon_code: nil, fees_cents: 0, auto_capture: true)
          hold = @holds.find(hold_id) or raise AtlasBooking::NotFound, 'hold not found'
          raise AtlasBooking::ValidationError, 'hold expired' if hold.expired?
          units = hold.unit_ids.map { |id| @inventory.find(id) }
          currency = units.first.currency
          price = @pricing.price_for_units(units: units, currency: currency, coupon_code: coupon_code, fees_cents: fees_cents)
          booking = Entities::Booking.new(id: Utils::UUID.v4, customer_id: customer_id, schedule_id: hold.schedule_id, currency: currency)
          units.each do |u|
            booking.items << Entities::Booking::Item.new(unit_id: u.id, title: u.label, unit_price_cents: u.price_cents)
          end
          booking.subtotal_cents = price[:subtotal_cents]
          booking.fees_cents = price[:fees_cents]
          booking.discount_cents = price[:discount_cents]
          booking.tax_cents = price[:tax_cents]
          booking.total_cents = price[:total_cents]
          booking.coupon_code = coupon_code

          pay = @payment.authorize(amount_cents: booking.total_cents, currency: booking.currency, metadata: { booking_id: booking.id })
          @payment.capture(payment_id: pay.id) if auto_capture
          booking.payment_id = pay.id
          booking.pnr = AtlasBooking::Utils::Codegen.pnr(prefix: 'PNR')
          booking.state = :confirmed
          @bookings.create(booking)

          # Commit inventory & issue tickets
          hold.unit_ids.each do |uid|
            u = @inventory.find(uid)
            u.state = :sold
            u.booking_id = booking.id
            u.hold_id = nil
            @inventory.update(u)
            t = Entities::Ticket.new(id: Utils::UUID.v4, booking_id: booking.id, unit_id: uid, code: AtlasBooking::Utils::Codegen.ticket)
            @tickets.create(t)
          end
          @holds.delete(hold.id)

          @notify.notify(customer_id: customer_id, title: 'Booking Confirmed', body: "Your booking #{booking.pnr} is confirmed.")
          booking
        end
      end
    end
  end
end
