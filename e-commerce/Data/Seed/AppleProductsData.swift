//
//  AppleProductsData.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public struct AppleProductsData {
    public static let categories: [Category] = [
        Category(id: "iphone", name: "iPhone", sfSymbol: "iphone", subtitle: "Designed to be loved."),
        Category(id: "mac", name: "Mac", sfSymbol: "macbook", subtitle: "Mind-blowing. Head-turning."),
        Category(id: "ipad", name: "iPad", sfSymbol: "ipad", subtitle: "Touch, draw, and type on one magical device."),
        Category(id: "watch", name: "Watch", sfSymbol: "applewatch", subtitle: "To wear it is to love it."),
        Category(id: "airpods", name: "AirPods", sfSymbol: "airpods.max", subtitle: "Magic runs in the family."),
        Category(id: "vision", name: "Vision", sfSymbol: "visionpro", subtitle: "Welcome to the era of spatial computing.")
    ]

    public static let products: [Product] = [
        Product(
            id: "iphone-16-pro",
            name: "iPhone 16 Pro",
            tagLine: "Desain inovatif untuk performa dan kekuatan baterai maksimal.",
            categoryId: "iphone",
            price: 999.0,
            rating: 4.9,
            reviewCount: 342,
            imageURL: "https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/iphone-16-pro-finish-select-202409-6-9inch-deserttitanium?wid=1000&hei=1000&fmt=jpeg",
            description: "Grade 5 Titanium design with 48MP Fusion camera system, Camera Control, A18 Pro chip, and groundbreaking battery life.",
            features: [
                "A18 Pro chip with 6-core GPU",
                "Grade 5 Titanium design with textured matte glass back",
                "48MP Fusion camera with 5x Telephoto",
                "Action button & Camera Control button",
                "Up to 27 hours video playback"
            ],
            colors: [
                ProductColor(name: "Desert Titanium", hexCode: "#C5B39B"),
                ProductColor(name: "Natural Titanium", hexCode: "#BA8B73"),
                ProductColor(name: "White Titanium", hexCode: "#F2F2F2"),
                ProductColor(name: "Black Titanium", hexCode: "#2F3133")
            ],
            storageOptions: ["128GB", "256GB", "512GB", "1TB"],
            isFeatured: true,
            isNewRelease: true,
            inStock: true
        ),
        Product(
            id: "macbook-pro-m3",
            name: "MacBook Pro 16\"",
            tagLine: "Layar Liquid Retina XDR spektakuler dengan performa M3 Max.",
            categoryId: "mac",
            price: 2499.0,
            rating: 5.0,
            reviewCount: 512,
            imageURL: "https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/mbp16-spaceblack-select-202310?wid=1000&hei=1000&fmt=jpeg",
            description: "Powered by M3 Max chip with up to 16-core CPU and 40-core GPU. Liquid Retina XDR display with up to 22 hours of battery life.",
            features: [
                "M3 Max chip with hardware-accelerated ray tracing",
                "16.2-inch Liquid Retina XDR display (1600 nits peak)",
                "Up to 128GB unified memory",
                "Space Black finish with anti-fingerprint seal",
                "Six-speaker sound system with Spatial Audio"
            ],
            colors: [
                ProductColor(name: "Space Black", hexCode: "#242527"),
                ProductColor(name: "Silver", hexCode: "#E3E4E5")
            ],
            storageOptions: ["512GB", "1TB", "2TB", "4TB"],
            isFeatured: true,
            isNewRelease: true,
            inStock: true
        ),
        Product(
            id: "ipad-pro-m4",
            name: "iPad Pro 13\" OLED",
            tagLine: "Desain ultra tipis dengan layar Ultra Retina XDR Tandem OLED.",
            categoryId: "ipad",
            price: 1299.0,
            rating: 4.9,
            reviewCount: 210,
            imageURL: "https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/ipad-pro-model-select-gallery-1-202405?wid=1000&hei=1000&fmt=jpeg",
            description: "The thinnest Apple product ever. Ultra Retina XDR display with tandem OLED technology and extreme performance with M4 chip.",
            features: [
                "Ultra Retina XDR Tandem OLED Display",
                "M4 chip with next-gen 16-core Neural Engine",
                "Pencil Pro squeeze gesture & haptic engine support",
                "5.1mm ultra-thin aluminum enclosure",
                "Thunderbolt / USB 4 port with 40Gbps transfer"
            ],
            colors: [
                ProductColor(name: "Space Black", hexCode: "#27282A"),
                ProductColor(name: "Silver", hexCode: "#E2E3E5")
            ],
            storageOptions: ["256GB", "512GB", "1TB", "2TB"],
            isFeatured: true,
            isNewRelease: true,
            inStock: true
        ),
        Product(
            id: "apple-watch-ultra-2",
            name: "Apple Watch Ultra 2",
            tagLine: "Casing titanium tangguh dengan layar Retina Always-On 3000 nits.",
            categoryId: "watch",
            price: 799.0,
            rating: 4.9,
            reviewCount: 189,
            imageURL: "https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/watch-ultra2-digitalmat-gallery-1-202409?wid=1000&hei=1000&fmt=jpeg",
            description: "Rugged 49mm titanium case, 3000 nits display, precision dual-frequency GPS, up to 72 hours battery life in low power mode.",
            features: [
                "49mm aerospace-grade titanium case",
                "3000 nits Always-On Retina display",
                "S9 SiP with Double Tap gesture",
                "100m water resistance & EN13319 certified",
                "Precision dual-frequency GPS"
            ],
            colors: [
                ProductColor(name: "Black Titanium", hexCode: "#2B2D2F"),
                ProductColor(name: "Natural Titanium", hexCode: "#D4CEB8")
            ],
            storageOptions: ["Standard (64GB)"],
            isFeatured: false,
            isNewRelease: true,
            inStock: true
        ),
        Product(
            id: "airpods-max",
            name: "AirPods Max USB-C",
            tagLine: "Audio resolusi tinggi dengan peredam bising aktif level profesional.",
            categoryId: "airpods",
            price: 549.0,
            rating: 4.9,
            reviewCount: 420,
            imageURL: "https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/airpods-max-select-202409-midnight?wid=1000&hei=1000&fmt=jpeg",
            description: "High-fidelity audio, Active Noise Cancellation with Transparency mode, Personalized Spatial Audio, and USB-C charging.",
            features: [
                "Apple-designed dynamic driver",
                "Pro-level Active Noise Cancellation",
                "Personalized Spatial Audio with dynamic head tracking",
                "Knit mesh canopy and memory foam ear cushions",
                "USB-C lossless audio playback support"
            ],
            colors: [
                ProductColor(name: "Midnight", hexCode: "#1E2530"),
                ProductColor(name: "Starlight", hexCode: "#F0EAE1"),
                ProductColor(name: "Blue", hexCode: "#3C526B"),
                ProductColor(name: "Purple", hexCode: "#6C5F79"),
                ProductColor(name: "Orange", hexCode: "#B8664D")
            ],
            storageOptions: ["Standard"],
            isFeatured: false,
            isNewRelease: true,
            inStock: true
        ),
        Product(
            id: "vision-pro",
            name: "Apple Vision Pro",
            tagLine: "Era baru komputasi spasial yang menggabungkan dunia digital & nyata.",
            categoryId: "vision",
            price: 3499.0,
            rating: 5.0,
            reviewCount: 95,
            imageURL: "https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/vision-pro-digitalmat-gallery-1-202401?wid=1000&hei=1000&fmt=jpeg",
            description: "Seamlessly blends digital content with your physical space. Controlled by your eyes, hands, and voice.",
            features: [
                "23 million pixels across two micro-OLED displays",
                "Dual-chip design: M2 + R1 for real-time sensor processing",
                "3D camera captures spatial photos & videos",
                "Spatial Audio system integrated into audio pods",
                "visionOS with infinite canvas"
            ],
            colors: [
                ProductColor(name: "Solo Knit Band", hexCode: "#D0D3D6")
            ],
            storageOptions: ["256GB", "512GB", "1TB"],
            isFeatured: true,
            isNewRelease: false,
            inStock: true
        )
    ]
}
