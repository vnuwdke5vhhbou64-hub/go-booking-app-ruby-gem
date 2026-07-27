# frozen_string_literal: true

module AtlasBooking
  module Types
    VERTICALS = %w[flight bus train cinema event house ground].freeze
    BOOKING_STATES = %i[pending confirmed cancelled refunded].freeze
    UNIT_STATES = %i[free held sold].freeze
  end
end
