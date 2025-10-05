import 'package:flutter/material.dart';
import 'details_screen.dart';

// Home screen: shows recipe list 
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // 10 recipes 
  final List<Map<String, String>> recipes = const [
    {
      "emoji": "🍔",
      "name": "Classic Burger",
      "time": "25 mins",
      "difficulty": "Easy",
      "ingredients": "Beef patty, cheese, lettuce, tomato, bun, ketchup, mustard",
      "instructions": "Season and sear patty, melt cheese, toast bun, layer toppings and sauces."
    },
    {
      "emoji": "🍕",
      "name": "Pepperoni Pizza",
      "time": "40 mins",
      "difficulty": "Medium",
      "ingredients": "Pizza dough, tomato sauce, mozzarella, pepperoni, oregano",
      "instructions": "Stretch dough, add sauce+cheese+pepperoni, bake hot until bubbly and browned."
    },
    {
      "emoji": "🍝",
      "name": "Creamy Pasta",
      "time": "30 mins",
      "difficulty": "Medium",
      "ingredients": "Pasta, heavy cream, parmesan, garlic, butter, salt, pepper",
      "instructions": "Boil pasta; in pan melt butter, add garlic and cream; whisk in parmesan; toss pasta."
    },
    {
      "emoji": "🥗",
      "name": "Garden Salad",
      "time": "15 mins",
      "difficulty": "Easy",
      "ingredients": "Lettuce, cucumber, tomato, red onion, olive oil, lemon, salt, pepper",
      "instructions": "Chop veggies, whisk dressing, toss and serve."
    },
    {
      "emoji": "🌭",
      "name": "Hot Dog Deluxe",
      "time": "10 mins",
      "difficulty": "Easy",
      "ingredients": "Beef hot dog, bun, mustard, ketchup, onions, relish",
      "instructions": "Grill dog and bun, assemble with condiments and toppings."
    },
    {
      "emoji": "🍗",
      "name": "Fried Chicken Wings",
      "time": "35 mins",
      "difficulty": "Medium",
      "ingredients": "Chicken wings, flour, eggs, spices, oil",
      "instructions": "Season wings, dredge, fry until golden and cooked through; drain and season."
    },
    {
      "emoji": "🥞",
      "name": "Fluffy Pancakes",
      "time": "20 mins",
      "difficulty": "Easy",
      "ingredients": "Flour, milk, egg, sugar, baking powder, butter, syrup",
      "instructions": "Mix dry+wet separately, combine gently, cook on greased pan, serve with syrup."
    },
    {
      "emoji": "🌮",
      "name": "Beef Tacos",
      "time": "25 mins",
      "difficulty": "Easy",
      "ingredients": "Tortillas, ground beef, taco seasoning, lettuce, tomato, cheese",
      "instructions": "Cook beef with seasoning, warm tortillas, assemble with toppings."
    },
    {
      "emoji": "🍣",
      "name": "Simple Sushi Rolls",
      "time": "45 mins",
      "difficulty": "Hard",
      "ingredients": "Sushi rice, nori, cucumber, avocado, crab sticks, soy sauce",
      "instructions": "Spread rice on nori, add fillings, roll tightly, slice and serve with soy."
    },
    {
      "emoji": "🍤",
      "name": "Garlic Shrimp",
      "time": "20 mins",
      "difficulty": "Easy",
      "ingredients": "Shrimp, garlic, butter, lemon, parsley, salt, pepper",
      "instructions": "Sauté garlic in butter, add shrimp, cook until pink; finish with lemon and parsley."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🍴 Recipe Book App 🍴 By Melkamu Gebre (Undergrad)"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                radius: 22,
                backgroundColor: Colors.orange.shade100,
                child: Text(
                  recipe["emoji"]!,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
              title: Text(
                recipe["name"]!,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text(
                "⏱️ ${recipe["time"]} • ⭐ ${recipe["difficulty"]}",
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.orange),
              onTap: () {
                // Navigate to details with selected recipe map
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailsScreen(recipe: recipe),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}