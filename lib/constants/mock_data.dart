import 'package:flutter/material.dart';
import 'package:yummy_assignment/constants/app_constants.dart';

enum Dietary { vegetarian, vegan, halal, pescatarian, keto, glutenFree, allergies }

class MenuItemModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final List<Dietary> tags;
  final String imageUrl;

  MenuItemModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.tags,
    required this.imageUrl,
  });
}

class RestaurantModel {
  final String id;
  final String name;
  final double rating;
  final int reviews;
  final String cuisine;
  final String imageUrl;
  final double distanceMi;
  final List<String> tags;
  final List<MenuItemModel> menu;

  RestaurantModel({
    required this.id,
    required this.name,
    required this.rating,
    required this.reviews,
    required this.cuisine,
    required this.imageUrl,
    required this.distanceMi,
    required this.tags,
    required this.menu,
  });
}

final sampleRestaurants = <RestaurantModel>[
  RestaurantModel(
    id: 'r1',
    name: 'Guacado Mexican Grill',
    rating: 4.8,
    reviews: 1200,
    cuisine: 'Mexican',
    imageUrl: 'https://picsum.photos/seed/pic1/800/400',
    distanceMi: 2.3,
    tags: ['Chill', 'Halal', 'Mexican'],
    menu: [
      MenuItemModel(
        id: 'm1',
        name: 'Veggie Fajita Bowl',
        description: 'Rice, beans, veggies, and guacamole.',
        price: 10.49,
        tags: [Dietary.vegetarian, Dietary.glutenFree],
        imageUrl: 'https://picsum.photos/seed/food1/200/200',
      ),
    ],
  ),
  RestaurantModel(
    id: 'r2',
    name: 'Bella Italia',
    rating: 4.6,
    reviews: 870,
    cuisine: 'Italian',
    imageUrl: 'https://picsum.photos/seed/pic2/800/400',
    distanceMi: 3.1,
    tags: ['Romantic', 'Vegetarian', 'Italian'],
    menu: [
      MenuItemModel(
        id: 'm2',
        name: 'Margherita Pizza',
        description: 'Classic pizza with tomato, mozzarella, and basil.',
        price: 12.99,
        tags: [Dietary.vegetarian],
        imageUrl: 'https://picsum.photos/seed/food2/200/200',
      ),
    ],
  ),
  RestaurantModel(
    id: 'r3',
    name: 'Bombay Spice',
    rating: 4.7,
    reviews: 950,
    cuisine: 'Indian',
    imageUrl: 'https://picsum.photos/seed/pic3/800/400',
    distanceMi: 4.2,
    tags: ['Fine Dining', 'Halal', 'Indian'],
    menu: [
      MenuItemModel(
        id: 'm3',
        name: 'Butter Chicken',
        description: 'Creamy curry with naan and basmati rice.',
        price: 13.50,
        tags: [Dietary.halal],
        imageUrl: 'https://picsum.photos/seed/food3/200/200',
      ),
    ],
  ),
  RestaurantModel(
    id: 'r4',
    name: 'Sushi Zen',
    rating: 4.9,
    reviews: 1040,
    cuisine: 'Japanese',
    imageUrl: 'https://picsum.photos/seed/pic4/800/400',
    distanceMi: 2.9,
    tags: ['Trendy', 'Pescatarian', 'Japanese'],
    menu: [
      MenuItemModel(
        id: 'm4',
        name: 'Salmon Nigiri Set',
        description: 'Fresh sushi with miso soup and salad.',
        price: 16.25,
        tags: [Dietary.pescatarian],
        imageUrl: 'https://picsum.photos/seed/food4/200/200',
      ),
    ],
  ),
  RestaurantModel(
    id: 'r5',
    name: 'The Keto Kitchen',
    rating: 4.5,
    reviews: 640,
    cuisine: 'American',
    imageUrl: 'https://picsum.photos/seed/pic5/800/400',
    distanceMi: 1.7,
    tags: ['Business', 'Keto', 'American'],
    menu: [
      MenuItemModel(
        id: 'm5',
        name: 'Grilled Chicken Salad',
        description: 'Low-carb greens, avocado, and olive dressing.',
        price: 11.99,
        tags: [Dietary.keto, Dietary.glutenFree],
        imageUrl: 'https://picsum.photos/seed/food5/200/200',
      ),
    ],
  ),
  RestaurantModel(
    id: 'r6',
    name: 'Veggie Garden',
    rating: 4.6,
    reviews: 720,
    cuisine: 'Indian',
    imageUrl: 'https://picsum.photos/seed/pic6/800/400',
    distanceMi: 3.6,
    tags: ['Fine Dining', 'Vegetarian', 'Indian'],
    menu: [
      MenuItemModel(
        id: 'm6',
        name: 'Palak Paneer',
        description: 'Spinach curry with cottage cheese.',
        price: 12.00,
        tags: [Dietary.vegetarian, Dietary.glutenFree],
        imageUrl: 'https://picsum.photos/seed/food6/200/200',
      ),
    ],
  ),
  RestaurantModel(
    id: 'r7',
    name: 'Tokyo Bowl',
    rating: 4.4,
    reviews: 580,
    cuisine: 'Japanese',
    imageUrl: 'https://picsum.photos/seed/pic7/800/400',
    distanceMi: 5.2,
    tags: ['Trendy', 'Vegan', 'Japanese'],
    menu: [
      MenuItemModel(
        id: 'm7',
        name: 'Vegan Ramen',
        description: 'Tofu, seaweed, and miso broth.',
        price: 10.75,
        tags: [Dietary.vegan],
        imageUrl: 'https://picsum.photos/seed/food7/200/200',
      ),
    ],
  ),
  RestaurantModel(
    id: 'r8',
    name: 'Taco Loco',
    rating: 4.3,
    reviews: 610,
    cuisine: 'Mexican',
    imageUrl: 'https://picsum.photos/seed/pic8/800/400',
    distanceMi: 4.8,
    tags: ['Chill', 'Halal', 'Mexican'],
    menu: [
      MenuItemModel(
        id: 'm8',
        name: 'Tofu Tacos',
        description: 'Soft tacos with grilled tofu and salsa.',
        price: 9.25,
        tags: [Dietary.vegan],
        imageUrl: 'https://picsum.photos/seed/food8/200/200',
      ),
    ],
  ),
  RestaurantModel(
    id: 'r9',
    name: 'Le Bistro',
    rating: 4.8,
    reviews: 1120,
    cuisine: 'Italian',
    imageUrl: 'https://picsum.photos/seed/pic9/800/400',
    distanceMi: 2.4,
    tags: ['Romantic', 'Vegetarian', 'Italian'],
    menu: [
      MenuItemModel(
        id: 'm9',
        name: 'Pesto Gnocchi',
        description: 'Basil pesto with handmade gnocchi.',
        price: 14.50,
        tags: [Dietary.vegetarian],
        imageUrl: 'https://picsum.photos/seed/food9/200/200',
      ),
    ],
  ),
  RestaurantModel(
    id: 'r10',
    name: 'Fit Feast',
    rating: 4.7,
    reviews: 970,
    cuisine: 'American',
    imageUrl: 'https://picsum.photos/seed/pic10/800/400',
    distanceMi: 3.3,
    tags: ['Business', 'Keto', 'Pescatarian', 'American'],
    menu: [
      MenuItemModel(
        id: 'm10',
        name: 'Grilled Salmon Power Bowl',
        description: 'Salmon, greens, avocado, and quinoa.',
        price: 14.99,
        tags: [Dietary.keto, Dietary.pescatarian],
        imageUrl: 'https://picsum.photos/seed/food10/200/200',
      ),
    ],
  ),
];