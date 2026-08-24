-- Supabase Schema for Apple E-Commerce App
-- Run this script in your Supabase SQL Editor (https://supabase.com/dashboard/project/_/sql)

-- 1. Create categories table
CREATE TABLE IF NOT EXISTS public.categories (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    sf_symbol TEXT,
    subtitle TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 2. Create products table
CREATE TABLE IF NOT EXISTS public.products (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    tag_line TEXT,
    category_id TEXT REFERENCES public.categories(id) ON DELETE CASCADE,
    price NUMERIC(10, 2) NOT NULL,
    rating NUMERIC(3, 2) DEFAULT 4.9,
    review_count INT DEFAULT 100,
    image_url TEXT NOT NULL,
    description TEXT NOT NULL,
    features JSONB DEFAULT '[]'::jsonb,
    colors JSONB DEFAULT '[]'::jsonb,
    storage_options JSONB DEFAULT '[]'::jsonb,
    is_featured BOOLEAN DEFAULT false,
    is_new_release BOOLEAN DEFAULT false,
    in_stock BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 3. Create cart_items table
CREATE TABLE IF NOT EXISTS public.cart_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id TEXT REFERENCES public.products(id) ON DELETE CASCADE,
    selected_color JSONB,
    selected_storage TEXT,
    quantity INT DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Enable Row Level Security (RLS) & Grant Public Read Access
ALTER TABLE public.categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.products ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cart_items ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if needed to avoid duplication errors when re-running
DROP POLICY IF EXISTS "Allow public read categories" ON public.categories;
DROP POLICY IF EXISTS "Allow public read products" ON public.products;
DROP POLICY IF EXISTS "Allow public all cart_items" ON public.cart_items;

CREATE POLICY "Allow public read categories" ON public.categories FOR SELECT USING (true);
CREATE POLICY "Allow public read products" ON public.products FOR SELECT USING (true);
CREATE POLICY "Allow public all cart_items" ON public.cart_items FOR ALL USING (true);

-- Insert Initial Categories Data
INSERT INTO public.categories (id, name, sf_symbol, subtitle) VALUES
('iphone', 'iPhone', 'iphone', 'Designed to be loved.'),
('mac', 'Mac', 'macbook', 'Mind-blowing. Head-turning.'),
('ipad', 'iPad', 'ipad', 'Touch, draw, and type on one magical device.'),
('watch', 'Watch', 'applewatch', 'To wear it is to love it.'),
('airpods', 'AirPods', 'airpods.max', 'Magic runs in the family.'),
('vision', 'Vision', 'visionpro', 'Welcome to the era of spatial computing.')
ON CONFLICT (id) DO UPDATE SET 
    name = EXCLUDED.name, 
    sf_symbol = EXCLUDED.sf_symbol, 
    subtitle = EXCLUDED.subtitle;

-- Insert Initial Products Data with Official Apple Web Product Image URLs
INSERT INTO public.products (id, name, tag_line, category_id, price, rating, review_count, image_url, description, features, colors, storage_options, is_featured, is_new_release, in_stock) VALUES
(
    'iphone-16-pro',
    'iPhone 16 Pro',
    'Desain inovatif untuk performa dan kekuatan baterai maksimal.',
    'iphone',
    999.00,
    4.9,
    342,
    'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/iphone-16-pro-finish-select-202409-6-9inch-deserttitanium?wid=1000&hei=1000&fmt=jpeg',
    'Grade 5 Titanium design with 48MP Fusion camera system, Camera Control, A18 Pro chip, and groundbreaking battery life.',
    '["A18 Pro chip with 6-core GPU", "Grade 5 Titanium design", "48MP Fusion camera", "Camera Control button"]'::jsonb,
    '[{"name": "Desert Titanium", "hex_code": "#C5B39B"}, {"name": "Natural Titanium", "hex_code": "#BA8B73"}, {"name": "Black Titanium", "hex_code": "#2F3133"}]'::jsonb,
    '["128GB", "256GB", "512GB", "1TB"]'::jsonb,
    true,
    true,
    true
),
(
    'macbook-pro-m3',
    'MacBook Pro 16"',
    'Layar Liquid Retina XDR spektakuler dengan performa M3 Max.',
    'mac',
    2499.00,
    5.0,
    512,
    'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/mbp16-spaceblack-select-202310?wid=1000&hei=1000&fmt=jpeg',
    'Powered by M3 Max chip with up to 16-core CPU and 40-core GPU. Liquid Retina XDR display.',
    '["M3 Max chip", "16.2-inch Liquid Retina XDR display", "Up to 128GB unified memory", "Space Black finish"]'::jsonb,
    '[{"name": "Space Black", "hex_code": "#242527"}, {"name": "Silver", "hex_code": "#E3E4E5"}]'::jsonb,
    '["512GB", "1TB", "2TB", "4TB"]'::jsonb,
    true,
    true,
    true
),
(
    'ipad-pro-m4',
    'iPad Pro 13" OLED',
    'Desain ultra tipis dengan layar Ultra Retina XDR Tandem OLED.',
    'ipad',
    1299.00,
    4.9,
    210,
    'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/ipad-pro-model-select-gallery-1-202405?wid=1000&hei=1000&fmt=jpeg',
    'The thinnest Apple product ever. Ultra Retina XDR display with tandem OLED technology and M4 chip.',
    '["Ultra Retina XDR Tandem OLED Display", "M4 chip", "Pencil Pro squeeze gesture support"]'::jsonb,
    '[{"name": "Space Black", "hex_code": "#27282A"}, {"name": "Silver", "hex_code": "#E2E3E5"}]'::jsonb,
    '["256GB", "512GB", "1TB", "2TB"]'::jsonb,
    true,
    true,
    true
),
(
    'apple-watch-ultra-2',
    'Apple Watch Ultra 2',
    'Casing titanium tangguh dengan layar Retina Always-On 3000 nits.',
    'watch',
    799.00,
    4.9,
    189,
    'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/watch-ultra2-digitalmat-gallery-1-202409?wid=1000&hei=1000&fmt=jpeg',
    'Rugged 49mm titanium case, 3000 nits display, precision dual-frequency GPS.',
    '["49mm aerospace-grade titanium case", "3000 nits display", "S9 SiP with Double Tap"]'::jsonb,
    '[{"name": "Black Titanium", "hex_code": "#2B2D2F"}, {"name": "Natural Titanium", "hex_code": "#D4CEB8"}]'::jsonb,
    '["Standard (64GB)"]'::jsonb,
    false,
    true,
    true
),
(
    'airpods-max',
    'AirPods Max USB-C',
    'Audio resolusi tinggi dengan peredam bising aktif level profesional.',
    'airpods',
    549.00,
    4.9,
    420,
    'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/airpods-max-select-202409-midnight?wid=1000&hei=1000&fmt=jpeg',
    'High-fidelity audio, Active Noise Cancellation with Transparency mode, Personalized Spatial Audio.',
    '["Pro-level Active Noise Cancellation", "Personalized Spatial Audio", "USB-C charging"]'::jsonb,
    '[{"name": "Midnight", "hex_code": "#1E2530"}, {"name": "Starlight", "hex_code": "#F0EAE1"}]'::jsonb,
    '["Standard"]'::jsonb,
    false,
    true,
    true
),
(
    'vision-pro',
    'Apple Vision Pro',
    'Era baru komputasi spasial yang menggabungkan dunia digital & nyata.',
    'vision',
    3499.00,
    5.0,
    95,
    'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/vision-pro-digitalmat-gallery-1-202401?wid=1000&hei=1000&fmt=jpeg',
    'Seamlessly blends digital content with your physical space. Controlled by eyes, hands, and voice.',
    '["23 million pixels across micro-OLED", "Dual M2 + R1 chips", "3D Spatial Audio"]'::jsonb,
    '[{"name": "Solo Knit Band", "hex_code": "#D0D3D6"}]'::jsonb,
    '["256GB", "512GB", "1TB"]'::jsonb,
    true,
    false,
    true
)
ON CONFLICT (id) DO UPDATE SET
    name = EXCLUDED.name,
    tag_line = EXCLUDED.tag_line,
    category_id = EXCLUDED.category_id,
    price = EXCLUDED.price,
    rating = EXCLUDED.rating,
    review_count = EXCLUDED.review_count,
    image_url = EXCLUDED.image_url,
    description = EXCLUDED.description,
    features = EXCLUDED.features,
    colors = EXCLUDED.colors,
    storage_options = EXCLUDED.storage_options,
    is_featured = EXCLUDED.is_featured,
    is_new_release = EXCLUDED.is_new_release,
    in_stock = EXCLUDED.in_stock;
