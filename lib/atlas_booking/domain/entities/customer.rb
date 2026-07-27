# frozen_string_literal: true

module AtlasBooking
  module Domain
    module Entities
      class Customer
        attr_accessor :id, :email, :name
        def initialize(id:, email:, name: nil)
          @id = id
          @email = email
          @name = name
        end
      end
    end
  end
end
