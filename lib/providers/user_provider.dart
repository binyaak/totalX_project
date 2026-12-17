
import 'package:flutter/material.dart';
import '../models/user_model.dart';

class UserProvider extends ChangeNotifier {

  final List<UserModel> allUsers = [
    UserModel(name: 'Martin Dokidis', age: '34', image: 'assets/user1.png'),
    UserModel(name: 'Marilyn Rosser', age: '40', image: 'assets/user2.png'),
    UserModel(name: 'Cristofer Lipshutz', age: '22', image: 'assets/user3.png'),
    UserModel(name: 'Wilson Botosh', age: '55', image: 'assets/user11.png'),
    UserModel(name: 'Anika Saris', age: '20', image: 'assets/user12.png'),
    UserModel(name: 'Phillip Gouse', age: '30', image: 'assets/user10.png'),
    UserModel(name: 'John Dokidis', age: '38', image: 'assets/user7.png'),
    UserModel(name: 'Anna Rosser', age: '44', image: 'assets/user8.png'),
    UserModel(name: 'Melvin Lipshutz', age: '34', image: 'assets/user3.png'),
    UserModel(name: 'Robort Botosh', age: '23', image: 'assets/user4.png'),
    UserModel(name: 'Ryan Saris', age: '24', image: 'assets/user5.png'),
    UserModel(name: 'Sam Gouse', age: '60', image: 'assets/user6.png'),
  ];

  List<UserModel> users = [];

  String selectedCategory = 'All';
  String searchQuery = '';

  bool isLoading = false;
  bool hasMore = true;

  int currentPage = 0;
  final int pageSize = 5;

  // Age Filter
 // Age Filter + Search Filter
List<UserModel> get filteredUsers {
  List<UserModel> result = allUsers;

  // Age Filter
  if (selectedCategory == 'Age: Below 25') {
    result = result
        .where((user) => int.parse(user.age) < 25)
        .toList();
  } else if (selectedCategory == 'Age: Above 25') {
    result = result
        .where((user) => int.parse(user.age) > 25)
        .toList();
  }

  // Search Filter
  if (searchQuery.isNotEmpty) {
    result = result
        .where((user) => user.name
            .toLowerCase()
            .contains(searchQuery.toLowerCase()))
        .toList();
  }

  return result;
}
  // Load Users
  Future<void> loadUsers() async {
    if (isLoading || !hasMore) return;

    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    int startIndex = currentPage * pageSize;

    int endIndex = (startIndex + pageSize)
        .clamp(0, filteredUsers.length)
        .toInt();

    users.addAll(filteredUsers.sublist(startIndex, endIndex));

    currentPage++;

    hasMore = endIndex < filteredUsers.length;

    isLoading = false;
    notifyListeners();
  }
  void searchUsers(String query) {
  searchQuery = query;

  users.clear();
  currentPage = 0;
  hasMore = true;

  notifyListeners();

  loadUsers();
}

void addUser(String name, String age, {String? imagePath}) {
  allUsers.insert(
    0,
    UserModel(
      name: name,
      age: age,
      image: imagePath ?? 'assets/user1.png',
    ),
  );

  users.clear();
  currentPage = 0;
  hasMore = true;

  notifyListeners();
  loadUsers();
}
 
  void changeCategory(String category) {
    selectedCategory = category;
  

    users.clear();
    currentPage = 0;
    hasMore = true;

    notifyListeners();

    loadUsers();
  }
}
