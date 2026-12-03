-- ===== SETUP =====
CREATE TABLE hotels (
    hotel_id INTEGER PRIMARY KEY,
    hotel_name TEXT NOT NULL UNIQUE
);

CREATE TABLE bookings (
    booking_id INTEGER PRIMARY KEY,
    hotel_id INTEGER,
    lead_time INTEGER,
    arrival_year INTEGER,
    arrival_month TEXT,
    weekend_nights INTEGER,
    week_nights INTEGER,
    customer_type TEXT,
    market_segment TEXT,
    adr REAL,
    is_canceled INTEGER,
    country TEXT,
    FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id)
);
PRAGMA table_info(hotels);
PRAGMA table_info(bookings);
INSERT INTO hotels VALUES (1, 'City Hotel');
INSERT INTO hotels VALUES (2, 'Resort Hotel');
