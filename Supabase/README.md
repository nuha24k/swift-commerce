# Supabase Backend Configuration Guide

Panduan mudah menghubungkan aplikasi Apple E-Commerce Swift ini dengan **Supabase Database & REST API**.

## 1. Buat Proyek Supabase
1. Buka [Supabase Dashboard](https://supabase.com/dashboard)
2. Klik **New Project**, masukan nama proyek (misal `apple-ecommerce`), password database, dan pilih region terdekat.

## 2. Setup Database Tables (1-Click SQL Script)
1. Di Dashboard Supabase Anda, buka menu **SQL Editor** pada sidebar kiri.
2. Buka file `Supabase/schema.sql` di proyek ini, copy seluruh kodenya.
3. Paste di SQL Editor Supabase dan klik **Run**.
4. Semua tabel (`categories`, `products`, `cart_items`) beserta data awal produk Apple akan dibuat otomatis.

## 3. Hubungkan ke App iOS
1. Buka Supabase Dashboard -> **Project Settings** -> **API**.
2. Salin **Project URL** (contoh: `https://xyzpdq.supabase.co`) dan **anon public API Key**.
3. Jalankan aplikasi e-commerce di Xcode / Simulator.
4. Buka tab **Settings** di dalam aplikasi, lalu tempelkan **Project URL** dan **Anon Key**.
5. Klik **Test Supabase Connection**. Jika berhasil, aplikasi akan langsung menyinkronkan produk real-time dari database Supabase Anda!
