# frozen_string_literal: true

$LOAD_PATH.unshift(File.expand_path('../lib', __dir__))
require 'atlas_booking'
require 'stringio'

# --- Configure ---
AtlasBooking.configure do |c|
  c.payment_adapter       = AtlasBooking::Adapters::Payments::TestAdapter.new
  c.notifications_adapter = AtlasBooking::Adapters::Notifications::TestAdapter.new
  c.tax_adapter           = AtlasBooking::Adapters::Tax::FlatRateAdapter.new(rate: 0.08)

  c.repositories[:customers] = AtlasBooking::Domain::Repositories::InMemory::CustomersRepository.new
  c.repositories[:resources] = AtlasBooking::Domain::Repositories::InMemory::ResourcesRepository.new
  c.repositories[:offerings] = AtlasBooking::Domain::Repositories::InMemory::OfferingsRepository.new
  c.repositories[:schedules] = AtlasBooking::Domain::Repositories::InMemory::SchedulesRepository.new
  c.repositories[:inventory] = AtlasBooking::Domain::Repositories::InMemory::InventoryRepository.new
  c.repositories[:holds]     = AtlasBooking::Domain::Repositories::InMemory::HoldsRepository.new
  c.repositories[:bookings]  = AtlasBooking::Domain::Repositories::InMemory::BookingsRepository.new
  c.repositories[:payments]  = AtlasBooking::Domain::Repositories::InMemory::PaymentsRepository.new
  c.repositories[:tickets]   = AtlasBooking::Domain::Repositories::InMemory::TicketsRepository.new
  c.repositories[:coupons]   = AtlasBooking::Domain::Repositories::InMemory::CouponsRepository.new
end

cfg = AtlasBooking.configuration

# Shortcuts
res_repo = cfg.repositories[:resources]
off_repo = cfg.repositories[:offerings]
sch_repo = cfg.repositories[:schedules]
inv_repo = cfg.repositories[:inventory]
hld_repo = cfg.repositories[:holds]
bkg_repo = cfg.repositories[:bookings]
pay_repo = cfg.repositories[:payments]
tix_repo = cfg.repositories[:tickets]
cpn_repo = cfg.repositories[:coupons]

# Services
catalog = AtlasBooking::Domain::Services::CatalogService.new(resources_repo: res_repo, offerings_repo: off_repo, schedules_repo: sch_repo, inventory_repo: inv_repo)
avail   = AtlasBooking::Domain::Services::AvailabilityService.new(schedules_repo: sch_repo, inventory_repo: inv_repo)
pricing = AtlasBooking::Domain::Services::PricingService.new(tax_adapter: cfg.tax_adapter, coupons_repo: cpn_repo)
reserve = AtlasBooking::Domain::Services::ReservationService.new(inventory_repo: inv_repo, holds_repo: hld_repo)
notify  = AtlasBooking::Domain::Services::NotificationService.new(adapter: cfg.notifications_adapter)
pay_svc = AtlasBooking::Domain::Services::CheckoutService.new(inventory_repo: inv_repo, holds_repo: hld_repo, bookings_repo: bkg_repo, payments_repo: pay_repo, tickets_repo: tix_repo, pricing_service: pricing, payment_service: cfg.payment_adapter, notifications_service: notify)
cancel  = AtlasBooking::Domain::Services::CancellationService.new(bookings_repo: bkg_repo, inventory_repo: inv_repo, tickets_repo: tix_repo)
refunds = AtlasBooking::Domain::Services::RefundService.new(bookings_repo: bkg_repo, payments_repo: pay_repo, payment_service: cfg.payment_adapter)
export  = AtlasBooking::Domain::Services::ExportService.new(bookings_repo: bkg_repo, tickets_repo: tix_repo, schedules_repo: sch_repo, resources_repo: res_repo, offerings_repo: off_repo)

# Seed coupon
cpn_repo.upsert(AtlasBooking::Domain::Entities::Coupon.new(code: 'WELCOME10', kind: :percent, value: 10))

# --- Create resources across verticals ---
flight = catalog.create_resource(vertical: 'flight', name: 'AT 101 SEA → SFO', metadata: { route: ['SEA','SFO'], aircraft: 'A320' })
bus    = catalog.create_resource(vertical: 'bus',    name: 'Greyhound SEA → PDX', metadata: { route: ['SEA','PDX'] })
train  = catalog.create_resource(vertical: 'train',  name: 'Amtrak Cascades SEA → VAN', metadata: { route: ['SEA','VAN'] })
cinema = catalog.create_resource(vertical: 'cinema', name: 'Screen 5 Downtown', metadata: { address: 'Downtown' })
house  = catalog.create_resource(vertical: 'house',  name: 'Lake House #12', metadata: { address: 'Lake View' })
ground = catalog.create_resource(vertical: 'ground', name: 'Cricket Ground A', metadata: { address: 'Sports Complex' })

# Offerings
flt_off = catalog.create_offering(resource_id: flight.id, title: 'Economy', base_price_cents: 120_00, class_name: 'Economy')
bus_off = catalog.create_offering(resource_id: bus.id,    title: '2x2 Coach', base_price_cents: 40_00)
trn_off = catalog.create_offering(resource_id: train.id,  title: 'Standard Seat', base_price_cents: 55_00)
mov_off = catalog.create_offering(resource_id: cinema.id, title: 'Movie: Space Tales', base_price_cents: 12_00)
hse_off = catalog.create_offering(resource_id: house.id,  title: 'Nightly Stay', base_price_cents: 200_00)
grnd_off= catalog.create_offering(resource_id: ground.id, title: 'Hourly Slot', base_price_cents: 30_00)

# Schedules (today)
now = Time.now
flt_s = catalog.create_schedule(offering_id: flt_off.id, start_at: now + 3600, end_at: now + 3*3600)
bus_s = catalog.create_schedule(offering_id: bus_off.id, start_at: now + 7200, end_at: now + 5*3600)
trn_s = catalog.create_schedule(offering_id: trn_off.id, start_at: now + 10*3600, end_at: now + 14*3600)
mov_s = catalog.create_schedule(offering_id: mov_off.id, start_at: now + 4*3600, end_at: now + 6*3600)
hse_s = catalog.create_schedule(offering_id: hse_off.id, start_at: (now + 24*3600).to_date.to_time, end_at: (now + 48*3600).to_date.to_time)
grnd_s= catalog.create_schedule(offering_id: grnd_off.id, start_at: now + 2*3600, end_at: now + 8*3600)

# Inventory
# Flight seat map 3x4 (A-F rows 1..4)
seats = %w[A B C D E F].product((1..4).to_a).map { |c,r| "#{r}#{c}" }
catalog.seed_seats(schedule_id: flt_s.id, seat_labels: seats, price_cents: 120_00)
# Bus 2x2 rows 1..10
bus_seats = %w[A B C D].product((1..10).to_a).map { |c,r| "#{r}#{c}" }
catalog.seed_seats(schedule_id: bus_s.id, seat_labels: bus_seats, price_cents: 40_00)
# Train 2x3 rows 1..8
trn_seats = %w[A B C D E F].product((1..8).to_a).map { |c,r| "#{r}#{c}" }
catalog.seed_seats(schedule_id: trn_s.id, seat_labels: trn_seats, price_cents: 55_00)
# Cinema seats VIP (A1..A5) + STD (B1..B10)
mov_seats = (1..5).map { |i| "A#{i}" } + (1..10).map { |i| "B#{i}" }
catalog.seed_seats(schedule_id: mov_s.id, seat_labels: mov_seats, price_cents: 12_00)
# House nights -> treat as a single unit per schedule
catalog.seed_slots(schedule_id: hse_s.id, slot_labels_with_prices: { (hse_s.start_at.to_date.to_s) => 200_00 })
# Ground hourly slots 6 slots
ground_slots = (0..5).map { |i| ["#{(now + (2+i)*3600).strftime('%H:%M')}-#{(now + (3+i)*3600).strftime('%H:%M')}", 30_00] }.to_h
catalog.seed_slots(schedule_id: grnd_s.id, slot_labels_with_prices: ground_slots)

# --- Do bookings across verticals ---
# Flight: pick 2 seats, hold, apply coupon, checkout
f_free = avail.free_units(schedule_id: flt_s.id).first(2)
hold_f = reserve.hold_units(customer_id: 'cust_1', schedule_id: flt_s.id, unit_ids: f_free.map(&:id))
book_f = pay_svc.checkout_from_hold(hold_id: hold_f.id, customer_id: 'cust_1', coupon_code: 'WELCOME10', fees_cents: 500)
puts "Flight booking PNR: #{book_f.pnr}, total: $#{book_f.total_cents/100.0}"

# Cinema: pick 2 seats
m_free = avail.free_units(schedule_id: mov_s.id).first(2)
hold_m = reserve.hold_units(customer_id: 'cust_2', schedule_id: mov_s.id, unit_ids: m_free.map(&:id))
book_m = pay_svc.checkout_from_hold(hold_id: hold_m.id, customer_id: 'cust_2')
puts "Cinema booking PNR: #{book_m.pnr}, seats: #{book_m.items.map(&:title).join(', ')}"

# Ground: book one hourly slot
g_free = avail.free_units(schedule_id: grnd_s.id).first(1)
hold_g = reserve.hold_units(customer_id: 'team_9', schedule_id: grnd_s.id, unit_ids: g_free.map(&:id))
book_g = pay_svc.checkout_from_hold(hold_id: hold_g.id, customer_id: 'team_9')
puts "Ground booking: #{book_g.pnr} for slot #{book_g.items.first.title}"

# House: nightly booking
h_free = avail.free_units(schedule_id: hse_s.id).first(1)
hold_h = reserve.hold_units(customer_id: 'guest_7', schedule_id: hse_s.id, unit_ids: h_free.map(&:id))
book_h = pay_svc.checkout_from_hold(hold_id: hold_h.id, customer_id: 'guest_7')
puts "House booking total: $#{book_h.total_cents/100.0}"

# Cancel cinema and refund 50%
cancel.cancel(booking_id: book_m.id)
refunds.refund(booking_id: book_m.id, amount_cents: (book_m.total_cents * 0.5).round)
puts "Cinema booking cancelled and partially refunded."

# Export flight booking JSON
json = export.booking_json(booking_id: book_f.id)
File.open('flight_booking.json', 'w') { |f| f.write(JSON.pretty_generate(json)) }
puts 'Exported flight_booking.json'

puts "
Done."
