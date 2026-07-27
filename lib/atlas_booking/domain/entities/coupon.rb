# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Entities
      class Coupon
        attr_accessor :code, :kind, :value, :metadata, :active
        # kind: :amount or :percent
        def initialize(code:, kind:, value:, metadata: {}, active: true)
          @code = code
          @kind = kind
          @value = value
          @metadata = metadata
          @active = active
        end
      end
    end
  end
end
