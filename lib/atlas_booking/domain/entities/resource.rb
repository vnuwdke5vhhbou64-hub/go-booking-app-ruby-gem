# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Entities
      class Resource
        # Generic resource: flight, bus, train, cinema screen, event venue, house, ground
        attr_accessor :id, :vertical, :name, :metadata
        def initialize(id:, vertical:, name:, metadata: {})
          @id = id
          @vertical = vertical # e.g., 'flight'
          @name = name
          @metadata = metadata # arbitrary hash: routes, seat_map, address, etc.
        end
      end
    end
  end
end
