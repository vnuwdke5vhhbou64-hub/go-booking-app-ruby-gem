# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Repositories
      module InMemory
        class OfferingsRepository
          def initialize; @by_id = {}; @by_res = Hash.new { |h,k| h[k] = [] }; end
          def upsert(o); @by_id[o.id] = o; @by_res[o.resource_id] << o unless @by_res[o.resource_id].include?(o); end
          def find(id); @by_id[id]; end
          def for_resource(res_id); @by_res[res_id]; end
        end
      end
    end
  end
end
