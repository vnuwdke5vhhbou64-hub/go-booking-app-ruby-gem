# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Repositories
      module InMemory
        class HoldsRepository
          def initialize; @by_id = {}; end
          def create(h); @by_id[h.id] = h; end
          def find(id); @by_id[id]; end
          def all; @by_id.values; end
          def delete(id); @by_id.delete(id); end
        end
      end
    end
  end
end
