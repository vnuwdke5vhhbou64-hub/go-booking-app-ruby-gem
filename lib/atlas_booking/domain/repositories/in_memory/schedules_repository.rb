# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Repositories
      module InMemory
        class SchedulesRepository
          def initialize; @by_id = {}; @by_offering = Hash.new { |h,k| h[k] = [] }; end
          def create(s); @by_id[s.id] = s; @by_offering[s.offering_id] << s; end
          def find(id); @by_id[id]; end
          def for_offering(offering_id); @by_offering[offering_id]; end
          def all; @by_id.values; end
        end
      end
    end
  end
end
