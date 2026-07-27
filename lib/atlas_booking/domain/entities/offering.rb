# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Entities
      class Offering
        # Template for pricing/classes/terms per resource
        attr_accessor :id, :resource_id, :title, :base_price_cents, :currency, :class_name, :metadata
        def initialize(id:, resource_id:, title:, base_price_cents:, currency: 'USD', class_name: nil, metadata: {})
          @id = id
          @resource_id = resource_id
          @title = title
          @base_price_cents = base_price_cents
          @currency = currency
          @class_name = class_name # e.g., Economy, Sleeper, VIP
          @metadata = metadata
        end
      end
    end
  end
end
