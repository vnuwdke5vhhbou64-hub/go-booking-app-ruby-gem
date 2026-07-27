# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Repositories
      module InMemory
        class CouponsRepository
          def initialize; @by_code = {}; end
          def upsert(c); @by_code[c.code] = c; end
          def find(code); @by_code[code]; end
        end
      end
    end
  end
end
