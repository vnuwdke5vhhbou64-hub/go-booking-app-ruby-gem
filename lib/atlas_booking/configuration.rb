# frozen_string_literal: true

module AtlasBooking
  class Configuration
    attr_accessor :logger, :payment_adapter, :notifications_adapter, :tax_adapter
    attr_reader :repositories

    def initialize
      @logger = TaggedLogger.new($stdout)
      @payment_adapter = AtlasBooking::Adapters::Payments::TestAdapter.new
      @notifications_adapter = AtlasBooking::Adapters::Notifications::TestAdapter.new
      @tax_adapter = AtlasBooking::Adapters::Tax::FlatRateAdapter.new(rate: 0.08)

      @repositories = {
        customers: nil,
        resources: nil,
        offerings: nil,
        schedules: nil,
        inventory: nil,
        holds: nil,
        bookings: nil,
        payments: nil,
        tickets: nil,
        coupons: nil
      }
    end
  end
end
