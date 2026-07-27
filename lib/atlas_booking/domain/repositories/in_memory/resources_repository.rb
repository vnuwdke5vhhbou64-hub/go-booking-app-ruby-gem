# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Repositories
      module InMemory
        class ResourcesRepository
          def initialize; @by_id = {}; end
          def upsert(r); @by_id[r.id] = r; end
          def find(id); @by_id[id]; end
          def all; @by_id.values; end
          def where_vertical(v); @by_id.values.select { |x| x.vertical == v }; end
        end
      end
    end
  end
end
