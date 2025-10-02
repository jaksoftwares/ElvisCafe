/*
  # Elvis Cafe Database Schema

  ## Overview
  This migration creates the complete database schema for Elvis Cafe cyber cafe management system.

  ## New Tables

  ### 1. services
  Stores information about cafe services (gaming, internet browsing, printing, etc.)
  - `id` (uuid, primary key) - Unique identifier
  - `name` (text) - Service name
  - `description` (text) - Service description
  - `icon` (text) - Icon identifier for UI
  - `created_at` (timestamptz) - Creation timestamp

  ### 2. pricing_plans
  Stores pricing information for different time-based plans
  - `id` (uuid, primary key) - Unique identifier
  - `name` (text) - Plan name (e.g., "Hourly", "Daily")
  - `price` (numeric) - Price amount
  - `duration` (text) - Duration description
  - `features` (text[]) - Array of features included
  - `popular` (boolean) - Flag for featured plan
  - `created_at` (timestamptz) - Creation timestamp

  ### 3. bookings
  Stores customer booking information
  - `id` (uuid, primary key) - Unique identifier
  - `customer_name` (text) - Customer's name
  - `customer_email` (text) - Customer's email
  - `customer_phone` (text) - Customer's phone
  - `service_id` (uuid, foreign key) - Reference to services table
  - `booking_date` (timestamptz) - Scheduled booking date and time
  - `duration` (integer) - Duration in minutes
  - `status` (text) - Booking status (pending, confirmed, completed, cancelled)
  - `created_at` (timestamptz) - Creation timestamp

  ### 4. contact_messages
  Stores contact form submissions
  - `id` (uuid, primary key) - Unique identifier
  - `name` (text) - Sender's name
  - `email` (text) - Sender's email
  - `message` (text) - Message content
  - `created_at` (timestamptz) - Creation timestamp

  ## Security

  All tables have Row Level Security (RLS) enabled with policies allowing:
  - Public read access for services and pricing_plans (display on website)
  - Public insert access for bookings and contact_messages (form submissions)
  - No public update/delete access (admin-only operations)

  ## Sample Data

  Includes initial sample data for services and pricing plans to populate the website.
*/

CREATE TABLE IF NOT EXISTS services (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  description text NOT NULL,
  icon text NOT NULL,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE services ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view services"
  ON services
  FOR SELECT
  USING (true);

CREATE TABLE IF NOT EXISTS pricing_plans (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  price numeric NOT NULL,
  duration text NOT NULL,
  features text[] NOT NULL DEFAULT '{}',
  popular boolean DEFAULT false,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE pricing_plans ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view pricing plans"
  ON pricing_plans
  FOR SELECT
  USING (true);

CREATE TABLE IF NOT EXISTS bookings (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  customer_name text NOT NULL,
  customer_email text NOT NULL,
  customer_phone text NOT NULL,
  service_id uuid REFERENCES services(id),
  booking_date timestamptz NOT NULL,
  duration integer NOT NULL,
  status text DEFAULT 'pending',
  created_at timestamptz DEFAULT now()
);

ALTER TABLE bookings ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can create bookings"
  ON bookings
  FOR INSERT
  WITH CHECK (true);

CREATE TABLE IF NOT EXISTS contact_messages (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  email text NOT NULL,
  message text NOT NULL,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE contact_messages ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can submit contact messages"
  ON contact_messages
  FOR INSERT
  WITH CHECK (true);

INSERT INTO services (name, description, icon) VALUES
  ('Gaming Stations', 'High-performance gaming PCs with latest titles and peripherals', 'gamepad-2'),
  ('Internet Browsing', 'Fast and secure internet access for browsing and work', 'wifi'),
  ('Printing Services', 'High-quality printing, scanning, and photocopying', 'printer'),
  ('Private Rooms', 'Soundproof gaming rooms for groups and tournaments', 'door-closed'),
  ('Food & Beverages', 'Snacks, drinks, and meals delivered to your station', 'coffee'),
  ('VR Gaming', 'Immersive virtual reality gaming experience', 'glasses')
ON CONFLICT DO NOTHING;

INSERT INTO pricing_plans (name, price, duration, features, popular) VALUES
  ('Hourly Rate', 5, '1 Hour', ARRAY['High-speed Internet', 'Gaming Access', 'Comfortable Seating', 'AC Environment'], false),
  ('Half Day', 20, '6 Hours', ARRAY['All Hourly Features', 'Free Drinks', 'Priority Support', 'Game Downloads'], true),
  ('Full Day', 35, '12 Hours', ARRAY['All Half Day Features', 'Free Meal', 'Private Locker', 'VIP Gaming Area'], false),
  ('Weekly Pass', 120, '7 Days', ARRAY['Unlimited Access', 'All Premium Features', 'Guest Passes (2)', 'Tournament Entry'], false)
ON CONFLICT DO NOTHING;
