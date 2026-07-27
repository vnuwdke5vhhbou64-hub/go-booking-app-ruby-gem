# frozen_string_literal: true

module AtlasBooking
  class Error < StandardError; end
  class NotFound < Error; end
  class ValidationError < Error; end
  class InsufficientInventory < Error; end
  class PaymentError < Error; end
end
