import '../models/product.dart';

/// Static sample catalog used throughout the app.
///
/// In a real app this would come from an API or a database; for this
/// assignment it is hard-coded so the UI can be built and demoed without
/// a backend. Images are loaded from picsum.photos (a free placeholder
/// image service) using a fixed seed per product so the same product
/// always shows the same picture.
final List<Product> sampleProducts = [
  const Product(
    id: 'p1',
    name: 'Wireless Headphones',
    category: 'Electronics',
    price: 59.99,
    imageUrl: 'https://picsum.photos/seed/headphones/600/600',
    description:
        'Over-ear wireless headphones with active noise cancellation, '
        '30-hour battery life, and a padded headband for all-day comfort. '
        'Pairs instantly over Bluetooth 5.0 with any phone, tablet, or laptop.',
    rating: 4.5,
  ),
  const Product(
    id: 'p2',
    name: 'Smart Watch',
    category: 'Electronics',
    price: 129.99,
    imageUrl: 'https://picsum.photos/seed/smartwatch/600/600',
    description:
        'Track your steps, heart rate, and sleep with this lightweight '
        'smart watch. Water resistant up to 50m with a 7-day battery life '
        'and customizable watch faces.',
    rating: 4.2,
  ),
  const Product(
    id: 'p3',
    name: "Men's Denim Jacket",
    category: 'Clothing',
    price: 74.50,
    imageUrl: 'https://picsum.photos/seed/denimjacket/600/600',
    description:
        'Classic fit denim jacket made from durable cotton twill. Features '
        'button closures, chest pockets, and a timeless wash that goes with '
        'everything in your wardrobe.',
    rating: 4.0,
  ),
  const Product(
    id: 'p4',
    name: "Women's Summer Dress",
    category: 'Clothing',
    price: 45.00,
    imageUrl: 'https://picsum.photos/seed/summerdress/600/600',
    description:
        'Light and breathable floral dress perfect for warm weather. '
        'Features a flattering A-line cut, adjustable straps, and a soft '
        'breathable fabric blend.',
    rating: 4.6,
  ),
  const Product(
    id: 'p5',
    name: 'Running Shoes',
    category: 'Shoes',
    price: 89.99,
    imageUrl: 'https://picsum.photos/seed/runningshoes/600/600',
    description:
        'Lightweight running shoes with responsive cushioning and a '
        'breathable mesh upper. Designed to keep your feet cool and '
        'supported through every mile.',
    rating: 4.7,
  ),
  const Product(
    id: 'p6',
    name: 'Leather Boots',
    category: 'Shoes',
    price: 110.00,
    imageUrl: 'https://picsum.photos/seed/leatherboots/600/600',
    description:
        'Genuine leather boots with a rugged sole built for all-weather '
        'wear. Combines classic styling with everyday durability.',
    rating: 4.3,
  ),
  const Product(
    id: 'p7',
    name: 'Leather Wallet',
    category: 'Accessories',
    price: 29.99,
    imageUrl: 'https://picsum.photos/seed/leatherwallet/600/600',
    description:
        'Slim bifold wallet crafted from genuine leather with multiple '
        'card slots and a dedicated coin pocket. Fits comfortably in any '
        'pocket or bag.',
    rating: 4.1,
  ),
  const Product(
    id: 'p8',
    name: 'Aviator Sunglasses',
    category: 'Accessories',
    price: 39.99,
    imageUrl: 'https://picsum.photos/seed/sunglasses/600/600',
    description:
        'Classic aviator sunglasses with UV400 protection and polarized '
        'lenses. A lightweight metal frame keeps them comfortable for '
        'all-day wear.',
    rating: 4.4,
  ),
  const Product(
    id: 'p9',
    name: 'Bluetooth Speaker',
    category: 'Electronics',
    price: 49.99,
    imageUrl: 'https://picsum.photos/seed/speaker/600/600',
    description:
        'Portable Bluetooth speaker with rich bass and 12 hours of '
        'playback. Splash resistant design makes it perfect for outdoor '
        'use.',
    rating: 4.3,
  ),
  const Product(
    id: 'p10',
    name: 'Canvas Backpack',
    category: 'Accessories',
    price: 54.99,
    imageUrl: 'https://picsum.photos/seed/backpack/600/600',
    description:
        'Durable canvas backpack with a padded laptop sleeve, multiple '
        'compartments, and water-resistant fabric. Built for daily '
        'commuting and travel.',
    rating: 4.5,
  ),
];

/// The list of categories shown as filter chips on the Home screen.
final List<String> categories = [
  'All',
  'Electronics',
  'Clothing',
  'Shoes',
  'Accessories',
];
