# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Entities
      class Booking
        Item = Struct.new(:unit_id, :title, :unit_price_cents, keyword_init: true)
        attr_accessor :id, :customer_id, :schedule_id, :items, :state, :currency, :subtotal_cents, :fees_cents, :tax_cents, :discount_cents, :total_cents, :coupon_code, :payment_id, :pnr, :created_at
        def initialize(id:, customer_id:, schedule_id:, currency: 'USD')
          @id = id
          @customer_id = customer_id
          @schedule_id = schedule_id
          @items = []
          @state = :pending
          @currency = currency
          @subtotal_cents = 0
          @fees_cents = 0
          @tax_cents = 0
          @discount_cents = 0
          @total_cents = 0
          @coupon_code = nil
          @payment_id = nil
          @pnr = nil
          @created_at = Time.now
        end
      end
    end
  end
end
