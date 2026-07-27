# frozen_string_literal: true

module AtlasBooking
  module Adapters
    module Notifications
      class TestAdapter < Adapter
        attr_reader :sent
        def initialize; @sent = []; end
        def notify(to:, title:, body:, data: {})
          @sent << { to: to, title: title, body: body, data: data, at: Time.now }
          AtlasBooking.logger.info("notify[test] -> #{to} title="#{title}"")
          true
        end
      end
    end
  end
end
