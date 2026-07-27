# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Repositories
      module InMemory
        class PaymentsRepository
          def initialize; @by_id = {}; end
          def upsert(p); @by_id[p.id] = p; end
          def find(id); @by_id[id]; end
        end
      end
    end
  end
end
