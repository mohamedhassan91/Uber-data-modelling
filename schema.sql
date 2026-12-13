CREATE TABLE "RIDERS" (
	"Rider_id" INTEGER NOT NULL UNIQUE,
	"email" VARCHAR(255),
	"phone" VARCHAR(255),
	"name" VARCHAR(255),
	"age" VARCHAR(255),
	"profile_image_url" VARCHAR(255),
	"is_active" BOOLEAN,
	"created_at" TIMESTAMP,
	PRIMARY KEY("Rider_id")
);

CREATE TABLE "Rides" (
	"ride_id" INTEGER UNIQUE,
	"rider_id" INTEGER,
	"driver_id" INTEGER,
	"vehicle_id " INTEGER,
	"pickup_latitude " DECIMAL,
	"pickup_longtitute" DECIMAL,
	"pickup_adress" VARCHAR(255),
	"destination_lattitude" DECIMAL,
	"destination_longitude" DECIMAL,
	"destination_address" VARCHAR(255),
	"requested_vehicletype" VARCHAR(255),
	"status" VARCHAR(255),
	"estimated_fare" DECIMAL,
	"final_fare" DECIMAL,
	"distance_km" DECIMAL,
	"duration_minutes" VARCHAR(255),
	"requested_at" TIMESTAMP,
	"matched_at" TIMESTAMP,
	"pickup_at" TIMESTAMP,
	"completed_at" TIMESTAMP,
	"cancelled_at" VARCHAR(255),
	PRIMARY KEY("ride_id")
);

CREATE TABLE "Drivers" (
	"driver_id" INTEGER UNIQUE,
	"email" VARCHAR(255),
	"phone" VARCHAR(255),
	"name" VARCHAR(255),
	"liscence_number" VARCHAR(255),
	"profile_image_url" VARCHAR(255),
	"rating" DECIMAL,
	"total_rides" INTEGER,
	"is_active" BOOLEAN,
	"is_online" BOOLEAN,
	"created_at" TIMESTAMP,
	PRIMARY KEY("driver_id")
);

CREATE TABLE "vehicales" (
	"vehicle_id" INTEGER UNIQUE,
	"driver_id" INTEGER,
	"license_plate" VARCHAR(255),
	"company" VARCHAR(255),
	"model" VARCHAR(255),
	"year" VARCHAR(255),
	"color" VARCHAR(255),
	"vehicle_type" VARCHAR(255),
	PRIMARY KEY("vehicle_id")
);

CREATE TABLE "Driver_location" (
	"location_id" INTEGER UNIQUE,
	"driver_id" INTEGER UNIQUE,
	"latitude" DECIMAL,
	"longtiude" VARCHAR(255) UNIQUE,
	"heading" INTEGER,
	"speedkm" DECIMAL,
	"accuracemeters" INTEGER,
	"updated_at" TIMESTAMP,
	PRIMARY KEY("location_id")
);

CREATE TABLE "pricing_zone" (
	"zone_id" VARCHAR(255) UNIQUE,
	"zone_name" VARCHAR(255),
	"boundary_polygon" INTEGER,
	"base_rate_per_km" DECIMAL,
	"base_rate_per_minutes" DECIMAL,
	"minimum_fare" DECIMAL,
	"is_active" BOOLEAN,
	PRIMARY KEY("zone_id")
);

CREATE TABLE "Surge_pricing" (
	"surge_id" INTEGER UNIQUE,
	"zone_id" INTEGER,
	"multipler" DECIMAL,
	"start_time" TIMESTAMP,
	"end_time" TIMESTAMP,
	PRIMARY KEY("surge_id")
);

CREATE TABLE "Payment " (
	"paymnet_id" INTEGER UNIQUE,
	"ride_id" INTEGER,
	"amount" DECIMAL NOT NULL,
	"payment_method" VARCHAR(255),
	"status" VARCHAR(255),
	"gateway_transaction_id" VARCHAR(255) NOT NULL UNIQUE,
	"failure_reason " VARCHAR(255),
	"processed_at" TIMESTAMP,
	"created_at" TIMESTAMP NOT NULL,
	PRIMARY KEY("paymnet_id")
);

CREATE TABLE "rating" (
	"rating_id" INTEGER NOT NULL UNIQUE,
	"rider_id" INTEGER NOT NULL,
	"rater_type" VARCHAR(255) NOT NULL,
	"rater_id" INTEGER NOT NULL,
	"ratee_type" VARCHAR(255),
	"rate_id" INTEGER,
	"stars" INTEGER NOT NULL,
	"comment" VARCHAR(255),
	"created_at" TIMESTAMP,
	PRIMARY KEY("rating_id")
);

ALTER TABLE "Rides"
ADD FOREIGN KEY("rider_id") REFERENCES "RIDERS"("Rider_id")
ON UPDATE NO ACTION ON DELETE SET NULL;

ALTER TABLE "Rides"
ADD FOREIGN KEY("driver_id") REFERENCES "Drivers"("driver_id")
ON UPDATE NO ACTION ON DELETE SET NULL;

ALTER TABLE "Rides"
ADD FOREIGN KEY("vehicle_id ") REFERENCES "vehicales"("vehicle_id")
ON UPDATE NO ACTION ON DELETE SET NULL;

ALTER TABLE "vehicales"
ADD FOREIGN KEY("driver_id") REFERENCES "Drivers"("driver_id")
ON UPDATE NO ACTION ON DELETE SET NULL;

ALTER TABLE "Driver_location"
ADD FOREIGN KEY("driver_id") REFERENCES "Drivers"("driver_id")
ON UPDATE NO ACTION ON DELETE SET NULL;

ALTER TABLE "Surge_pricing"
ADD FOREIGN KEY("zone_id") REFERENCES "pricing_zone"("zone_id")
ON UPDATE NO ACTION ON DELETE SET NULL;

ALTER TABLE "Payment "
ADD FOREIGN KEY("ride_id") REFERENCES "Rides"("rider_id")
ON UPDATE NO ACTION ON DELETE SET NULL;

ALTER TABLE "rating"
ADD FOREIGN KEY("rider_id") REFERENCES "Rides"("ride_id")
ON UPDATE NO ACTION ON DELETE CASCADE;

-- Indexes on foreign key columns
CREATE INDEX "idx_rides_rider_id" ON "Rides"("rider_id");
CREATE INDEX "idx_rides_driver_id" ON "Rides"("driver_id");
CREATE INDEX "idx_rides_vehicle_id " ON "Rides"("vehicle_id ");
CREATE INDEX "idx_vehicales_driver_id" ON "vehicales"("driver_id");
CREATE INDEX "idx_surge_pricing_zone_id" ON "Surge_pricing"("zone_id");
CREATE INDEX "idx_payment _ride_id" ON "Payment "("ride_id");
CREATE INDEX "idx_rating_rider_id" ON "rating"("rider_id");

-- Relationships as drawn
-- RIDERS.Rider_id -> Rides.rider_id (one-to-many)
-- RIDERS.Rider_id -> Rides.rider_id (one-to-many)
-- Rides.driver_id -> Drivers.driver_id (many-to-many)
-- vehicales.vehicle_id -> Rides.vehicle_id  (many-to-many)
-- Rides.rider_id -> Payment .ride_id (many-to-many)
-- Drivers.driver_id -> vehicales.driver_id (one-to-many)
-- Drivers.driver_id -> Driver_location.driver_id (one-to-many)
-- Surge_pricing.zone_id -> pricing_zone.zone_id (one-to-many)
-- rating.rider_id -> Rides.ride_id (one-to-many)