import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

// --- Models ---

class Person {
  final String id;
  final String name;
  final Color color;

  Person({required this.id, required this.name, required this.color});
}

class CartItem {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final int quantity;
  final String volume;
  final List<String> sharedBy; // List of Person IDs

  CartItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    this.quantity = 1,
    required this.volume,
    this.sharedBy =
        const [], // Empty means "Everyone" by default in logic, or unassigned
  });

  CartItem copyWith({
    String? name,
    String? imageUrl,
    double? price,
    int? quantity,
    String? volume,
    List<String>? sharedBy,
  }) {
    return CartItem(
      id: id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      volume: volume ?? this.volume,
      sharedBy: sharedBy ?? this.sharedBy,
    );
  }
}

class CartState {
  final List<Person> people;
  final List<CartItem> items;

  CartState({required this.people, required this.items});

  CartState copyWith({List<Person>? people, List<CartItem>? items}) {
    return CartState(people: people ?? this.people, items: items ?? this.items);
  }

  // Calculate total bill for each person
  Map<String, double> get BillBreakdown {
    Map<String, double> totals = {for (var p in people) p.id: 0.0};

    for (var item in items) {
      // Explicit list only. Empty means no one.
      final beneficiaries = item.sharedBy;

      if (beneficiaries.isEmpty) continue;

      double totalCost = item.price * item.quantity;
      double costPerPerson = totalCost / beneficiaries.length;

      for (var personId in beneficiaries) {
        if (totals.containsKey(personId)) {
          totals[personId] = (totals[personId] ?? 0) + costPerPerson;
        }
      }
    }
    return totals;
  }

  double get totalCartValue =>
      items.fold(0, (sum, item) => sum + (item.price * item.quantity));
}

// --- Provider ---

class CartNotifier extends StateNotifier<CartState> {
  CartNotifier()
    : super(
        CartState(
          people: [
            Person(id: 'me', name: 'You', color: Colors.blue), // Default user
          ],
          items: [],
        ),
      );

  void addPerson(String name) {
    final colors = [
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.pink,
    ];
    final color = colors[state.people.length % colors.length];

    final newPerson = Person(id: const Uuid().v4(), name: name, color: color);

    // Add new person to all existing items
    final newItems = state.items.map((item) {
      return item.copyWith(sharedBy: [...item.sharedBy, newPerson.id]);
    }).toList();

    state = state.copyWith(
      people: [...state.people, newPerson],
      items: newItems,
    );
  }

  void removePerson(String id) {
    if (id == 'me') return; // Cannot remove self

    // Remove person from people list
    final newPeople = state.people.where((p) => p.id != id).toList();

    // Remove person from all items' sharedBy lists
    final newItems = state.items.map((item) {
      final newSharedBy = item.sharedBy.where((pid) => pid != id).toList();
      return item.copyWith(sharedBy: newSharedBy);
    }).toList();

    state = state.copyWith(people: newPeople, items: newItems);
  }

  void addItem(CartItem item) {
    // If sharedBy is empty on add, default to EVERYONE in the current session
    List<String> initialSharedBy = item.sharedBy;
    if (initialSharedBy.isEmpty) {
      initialSharedBy = state.people.map((p) => p.id).toList();
    }

    final newItem = item.copyWith(sharedBy: initialSharedBy);
    state = state.copyWith(items: [...state.items, newItem]);
  }

  void updateItemQuantity(String itemId, int quantity) {
    if (quantity < 1) return;
    state = state.copyWith(
      items: state.items.map((item) {
        if (item.id == itemId) {
          return item.copyWith(quantity: quantity);
        }
        return item;
      }).toList(),
    );
  }

  void removeItem(String itemId) {
    state = state.copyWith(
      items: state.items.where((i) => i.id != itemId).toList(),
    );
  }

  void updateItemSplit(String itemId, List<String> personIds) {
    state = state.copyWith(
      items: state.items.map((item) {
        if (item.id == itemId) {
          return item.copyWith(sharedBy: personIds);
        }
        return item;
      }).toList(),
    );
  }

  void clearCart() {
    state = state.copyWith(items: []);
  }

  void resetPeople() {
    // Keep only 'me'
    final me = state.people.firstWhere(
      (p) => p.id == 'me',
      orElse: () => Person(id: 'me', name: 'You', color: Colors.blue),
    );
    state = state.copyWith(people: [me]);
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier();
});
