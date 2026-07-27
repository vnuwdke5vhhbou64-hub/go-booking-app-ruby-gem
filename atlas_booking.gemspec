# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = 'atlas_booking'
  spec.version       = File.read(File.expand_path('lib/atlas_booking/version.rb', __dir__)).match(/VERSION\s*=\s*'([^']+)'/)[1]
  spec.authors       = ['Your Name']
  spec.email         = ['you@example.com']

  spec.summary       = 'Custom Ruby booking gem for multi-vertical scenarios.'
  spec.description   = 'Catalog, schedules, inventory, availability, pricing, taxes, coupons, checkout, payments, tickets, notifications, cancellations, refunds.'
  spec.license       = 'MIT'

  spec.files = Dir['lib/**/*', 'README.md', 'LICENSE']
  spec.require_paths = ['lib']
  spec.required_ruby_version = '>= 3.0'
  spec.add_development_dependency 'bundler', '>= 2.3'
end
