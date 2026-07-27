# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Services
      class AvailabilityService
        def initialize(schedules_repo:, inventory_repo:)
          @schedules = schedules_repo
          @inventory = inventory_repo
        end
        def free_units(schedule_id:)
          @inventory.free_units(schedule_id)
        end
        def find_schedule(offering_id:, at: nil)
          list = @schedules.for_offering(offering_id)
          return list if at.nil?
          list.select { |s| s.start_at.to_time.to_i == at.to_time.to_i }
        end
      end
    end
  end
end
