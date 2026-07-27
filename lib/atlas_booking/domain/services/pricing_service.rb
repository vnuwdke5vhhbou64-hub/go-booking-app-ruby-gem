# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Services
      class PricingService
        def initialize(tax_adapter:, coupons_repo:)
          @tax = tax_adapter
          @coupons = coupons_repo
        end

        def price_for_units(units:, currency:, coupon_code: nil, fees_cents: 0)
          subtotal = units.sum { |u| u.price_cents }
          discount = 0
          if coupon_code
            c = @coupons.find(coupon_code)
            if c && c.active
              discount = if c.kind == :amount
                           c.value.to_i
                         else
                           (subtotal * (c.value.to_f / 100)).round
                         end
            end
          end
          taxable = [subtotal + fees_cents - discount, 0].max
          tax = @tax.calculate(amount_cents: taxable)
          total = taxable + tax
          { subtotal_cents: subtotal, fees_cents: fees_cents, discount_cents: discount, tax_cents: tax, total_cents: total, currency: currency }
        end
      end
    end
  end
end
