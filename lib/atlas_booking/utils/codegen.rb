# frozen_string_literal: true

module AtlasBooking
  module Utils
    module Codegen
      def self.pnr(prefix: 'BK')
        base = (0...6).map { ('A'..'Z').to_a.sample }.join
        "#{prefix}-#{base}"
      end
      def self.ticket(prefix: 'TKT')
        num = rand(100000..999999)
        "#{prefix}-#{num}"
      end
    end
  end
end
