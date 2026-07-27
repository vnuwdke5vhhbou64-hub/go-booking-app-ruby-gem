# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Repositories
      module InMemory
        class InventoryRepository
          def initialize; @by_id = {}; @by_schedule = Hash.new { |h,k| h[k] = [] }; end
          def create(u); @by_id[u.id] = u; @by_schedule[u.schedule_id] << u; end
          def update(u); @by_id[u.id] = u; end
          def find(id); @by_id[id]; end
          def for_schedule(schedule_id); @by_schedule[schedule_id] || []; end
          def free_units(schedule_id); for_schedule(schedule_id).select { |x| x.state == :free }; end
        end
      end
    end
  end
end
