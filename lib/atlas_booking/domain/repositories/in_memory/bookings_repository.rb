# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Repositories
      module InMemory
        class BookingsRepository
          def initialize; @by_id = {}; end
          def create(b); @by_id[b.id] = b; end
          def update(b); @by_id[b.id] = b; end
          def find(id); @by_id[id]; end
          def all; @by_id.values; end
        end
      end
    end
  end
end
