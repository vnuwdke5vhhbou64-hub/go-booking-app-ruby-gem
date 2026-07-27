# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Entities
      class Hold
        attr_accessor :id, :customer_id, :schedule_id, :unit_ids, :expires_at, :created_at
        def initialize(id:, customer_id:, schedule_id:, unit_ids:, expires_at: Time.now + 600)
          @id = id
          @customer_id = customer_id
          @schedule_id = schedule_id
          @unit_ids = unit_ids
          @expires_at = expires_at
          @created_at = Time.now
        end
        def expired?
          Time.now > @expires_at
        end
      end
    end
  end
end
