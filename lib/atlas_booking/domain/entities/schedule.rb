# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Entities
      class Schedule
        # Dated departure/show/night/slot for an offering
        attr_accessor :id, :offering_id, :resource_id, :start_at, :end_at, :metadata
        def initialize(id:, offering_id:, resource_id:, start_at:, end_at: nil, metadata: {})
          @id = id
          @offering_id = offering_id
          @resource_id = resource_id
          @start_at = start_at
          @end_at = end_at
          @metadata = metadata
        end
      end
    end
  end
end
