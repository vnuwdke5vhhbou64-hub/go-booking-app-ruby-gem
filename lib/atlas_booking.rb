# frozen_string_literal: true

require 'logger'
require 'time'
require 'json'

require_relative 'atlas_booking/version'
require_relative 'atlas_booking/errors'
require_relative 'atlas_booking/logger'
require_relative 'atlas_booking/configuration'
require_relative 'atlas_booking/types'

# Utils
require_relative 'atlas_booking/utils/uuid'
require_relative 'atlas_booking/utils/codegen'
require_relative 'atlas_booking/utils/clock'

# Value Objects
require_relative 'atlas_booking/domain/value_objects/money'

# Entities
require_relative 'atlas_booking/domain/entities/customer'
require_relative 'atlas_booking/domain/entities/resource'
require_relative 'atlas_booking/domain/entities/offering'
require_relative 'atlas_booking/domain/entities/schedule'
require_relative 'atlas_booking/domain/entities/inventory_unit'
require_relative 'atlas_booking/domain/entities/hold'
require_relative 'atlas_booking/domain/entities/booking'
require_relative 'atlas_booking/domain/entities/payment'
require_relative 'atlas_booking/domain/entities/ticket'
require_relative 'atlas_booking/domain/entities/coupon'

# Repositories (in-memory)
require_relative 'atlas_booking/domain/repositories/in_memory/customers_repository'
require_relative 'atlas_booking/domain/repositories/in_memory/resources_repository'
require_relative 'atlas_booking/domain/repositories/in_memory/offerings_repository'
require_relative 'atlas_booking/domain/repositories/in_memory/schedules_repository'
require_relative 'atlas_booking/domain/repositories/in_memory/inventory_repository'
require_relative 'atlas_booking/domain/repositories/in_memory/holds_repository'
require_relative 'atlas_booking/domain/repositories/in_memory/bookings_repository'
require_relative 'atlas_booking/domain/repositories/in_memory/payments_repository'
require_relative 'atlas_booking/domain/repositories/in_memory/tickets_repository'
require_relative 'atlas_booking/domain/repositories/in_memory/coupons_repository'

# Adapters
require_relative 'atlas_booking/adapters/payments/adapter'
require_relative 'atlas_booking/adapters/payments/test_adapter'
require_relative 'atlas_booking/adapters/notifications/adapter'
require_relative 'atlas_booking/adapters/notifications/test_adapter'
require_relative 'atlas_booking/adapters/tax/adapter'
require_relative 'atlas_booking/adapters/tax/flat_rate_adapter'

# Services
require_relative 'atlas_booking/domain/services/catalog_service'
require_relative 'atlas_booking/domain/services/availability_service'
require_relative 'atlas_booking/domain/services/pricing_service'
require_relative 'atlas_booking/domain/services/reservation_service'
require_relative 'atlas_booking/domain/services/checkout_service'
require_relative 'atlas_booking/domain/services/cancellation_service'
require_relative 'atlas_booking/domain/services/refund_service'
require_relative 'atlas_booking/domain/services/notification_service'
require_relative 'atlas_booking/domain/services/export_service'

module AtlasBooking
  class << self
    def configure
      yield configuration
    end

    def configuration
      @configuration ||= Configuration.new
    end

    def logger
      configuration.logger
    end
  end
end
