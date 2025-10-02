import { createClient } from '@supabase/supabase-js';

const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL || 'https://xlxleqbsnbjlajbkrddt.supabase.co';
const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY || 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InhseGxlcWJzbmJqbGFqYmtyZGR0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTkzNjc0MjIsImV4cCI6MjA3NDk0MzQyMn0.FmJQSHIVOTnaO86YY2tbjC4stQ9sNFBHBDdmihUhL6E';

export const supabase = createClient(supabaseUrl, supabaseAnonKey);

export type Database = {
  public: {
    Tables: {
      services: {
        Row: {
          id: string;
          name: string;
          description: string;
          icon: string;
          created_at: string;
        };
        Insert: {
          id?: string;
          name: string;
          description: string;
          icon: string;
          created_at?: string;
        };
        Update: {
          id?: string;
          name?: string;
          description?: string;
          icon?: string;
          created_at?: string;
        };
      };
      pricing_plans: {
        Row: {
          id: string;
          name: string;
          price: number;
          duration: string;
          features: string[];
          popular: boolean;
          created_at: string;
        };
        Insert: {
          id?: string;
          name: string;
          price: number;
          duration: string;
          features: string[];
          popular?: boolean;
          created_at?: string;
        };
        Update: {
          id?: string;
          name?: string;
          price?: number;
          duration?: string;
          features?: string[];
          popular?: boolean;
          created_at?: string;
        };
      };
      bookings: {
        Row: {
          id: string;
          customer_name: string;
          customer_email: string;
          customer_phone: string;
          service_id: string;
          booking_date: string;
          duration: number;
          status: string;
          created_at: string;
        };
        Insert: {
          id?: string;
          customer_name: string;
          customer_email: string;
          customer_phone: string;
          service_id: string;
          booking_date: string;
          duration: number;
          status?: string;
          created_at?: string;
        };
        Update: {
          id?: string;
          customer_name?: string;
          customer_email?: string;
          customer_phone?: string;
          service_id?: string;
          booking_date?: string;
          duration?: number;
          status?: string;
          created_at?: string;
        };
      };
      contact_messages: {
        Row: {
          id: string;
          name: string;
          email: string;
          message: string;
          created_at: string;
        };
        Insert: {
          id?: string;
          name: string;
          email: string;
          message: string;
          created_at?: string;
        };
        Update: {
          id?: string;
          name?: string;
          email?: string;
          message?: string;
          created_at?: string;
        };
      };
    };
  };
};
