# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Services
      class CatalogService
        def initialize(resources_repo:, offerings_repo:, schedules_repo:, inventory_repo:, logger: AtlasBooking.logger)
          @resources = resources_repo
          @offerings = offerings_repo
          @schedules = schedules_repo
          @inventory = inventory_repo
          @logger = logger
        end

        def create_resource(vertical:, name:, metadata: {})
          r = Entities::Resource.new(id: Utils::UUID.v4, vertical: vertical, name: name, metadata: metadata)
          @resources.upsert(r)
          r
        end

        def create_offering(resource_id:, title:, base_price_cents:, currency: 'USD', class_name: nil, metadata: {})
          o = Entities::Offering.new(id: Utils::UUID.v4, resource_id: resource_id, title: title, base_price_cents: base_price_cents, currency: currency, class_name: class_name, metadata: metadata)
          @offerings.upsert(o)
          o
        end

        def create_schedule(offering_id:, start_at:, end_at: nil, metadata: {})
          off = @offerings.find(offering_id) or raise AtlasBooking::NotFound, 'offering not found'
          s = Entities::Schedule.new(id: Utils::UUID.v4, offering_id: off.id, resource_id: off.resource_id, start_at: start_at, end_at: end_at, metadata: metadata)
          @schedules.create(s)
          s
        end

        def seed_seats(schedule_id:, seat_labels:, price_cents:, currency: 'USD', metadata: {})
          seat_labels.each do |label|
            u = Entities::InventoryUnit.new(id: Utils::UUID.v4, schedule_id: schedule_id, label: label, price_cents: price_cents, currency: currency, metadata: metadata)
            @inventory.create(u)
          end
        end

        def seed_slots(schedule_id:, slot_labels_with_prices:, currency: 'USD')
          slot_labels_with_prices.each do |label, price|
            u = Entities::InventoryUnit.new(id: Utils::UUID.v4, schedule_id: schedule_id, label: label, price_cents: price, currency: currency)
            @inventory.create(u)
          end
        end
      end
    end
  end
end
