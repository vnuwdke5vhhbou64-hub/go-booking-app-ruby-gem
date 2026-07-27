# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Services
      class ExportService
        def initialize(bookings_repo:, tickets_repo:, schedules_repo:, resources_repo:, offerings_repo:)
          @bookings = bookings_repo
          @tickets = tickets_repo
          @schedules = schedules_repo
          @resources = resources_repo
          @offerings = offerings_repo
        end
        def booking_json(booking_id:)
          b = @bookings.find(booking_id)
          raise AtlasBooking::NotFound, 'booking not found' unless b
          s = @schedules.find(b.schedule_id)
          off = @offerings.find(s.offering_id)
          res = @resources.find(s.resource_id)
          tix = @tickets.for_booking(b.id).map { |t| { id: t.id, code: t.code, unit_id: t.unit_id, issued_at: t.issued_at } }
          {
            booking_id: b.id,
            pnr: b.pnr,
            vertical: res.vertical,
            resource: { id: res.id, name: res.name },
            offering: { id: off.id, title: off.title, class_name: off.class_name },
            schedule: { id: s.id, start_at: s.start_at, end_at: s.end_at },
            items: b.items.map { |i| { unit_id: i.unit_id, title: i.title, price_cents: i.unit_price_cents } },
            totals: { subtotal: b.subtotal_cents, fees: b.fees_cents, tax: b.tax_cents, discount: b.discount_cents, total: b.total_cents, currency: b.currency },
            tickets: tix
          }
        end
      end
    end
  end
end
