# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Services
      class ReservationService
        def initialize(inventory_repo:, holds_repo:, logger: AtlasBooking.logger)
          @inventory = inventory_repo
          @holds = holds_repo
          @logger = logger
        end

        def hold_units(customer_id:, schedule_id:, unit_ids:, ttl_sec: 600)
          units = unit_ids.map { |id| @inventory.find(id) }
          raise AtlasBooking::NotFound, 'unit not found' if units.any?(&:nil?)
          if units.any? { |u| u.state != :free }
            raise AtlasBooking::InsufficientInventory, 'some units are not free'
          end
          hold = Entities::Hold.new(id: Utils::UUID.v4, customer_id: customer_id, schedule_id: schedule_id, unit_ids: unit_ids, expires_at: Time.now + ttl_sec)
          unit_ids.each do |uid|
            u = @inventory.find(uid)
            u.state = :held
            u.hold_id = hold.id
            @inventory.update(u)
          end
          @holds.create(hold)
          hold
        end

        def release_expired!
          @holds.all.each do |h|
            next unless h.expired?
            h.unit_ids.each do |uid|
              u = @inventory.find(uid)
              next unless u && u.state == :held && u.hold_id == h.id
              u.state = :free
              u.hold_id = nil
              @inventory.update(u)
            end
            @holds.delete(h.id)
          end
        end
      end
    end
  end
end
