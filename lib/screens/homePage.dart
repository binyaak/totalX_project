
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, String>> allUsers = [
    {'name': 'Martin Dokidis', 'age': '34', 'image': 'assets/user1.png'},
    {'name': 'Marilyn Rosser', 'age': '40', 'image': 'assets/user2.png'},
    {'name': 'Cristofer Lipshutz', 'age': '22', 'image': 'assets/user3.png'},
    {'name': 'Wilson Botosh', 'age': '55', 'image': 'assets/user4.png'},
    {'name': 'Anika Saris', 'age': '20', 'image': 'assets/user5.png'},
    {'name': 'Phillip Gouse', 'age': '30', 'image': 'assets/user6.png'},
    {'name': 'John Dokidis', 'age': '38', 'image': 'assets/user7.png'},
    {'name': 'Anna Rosser', 'age': '44', 'image': 'assets/user8.png'},
    {'name': 'Melvin Lipshutz', 'age': '34', 'image': 'assets/user3.png'},
    {'name': 'Robort Botosh', 'age': '23', 'image': 'assets/user4.png'},
    {'name': 'Ryan Saris', 'age': '24', 'image': 'assets/user5.png'},
    {'name': 'Sam Gouse', 'age': '60', 'image': 'assets/user6.png'},
  ];

  List<Map<String, String>> users = [];

  int currentPage = 0;
  final int pageSize = 5;

  bool isLoading = false;
  bool hasMore = true;

  String selectedCategory = 'All';

  List<Map<String, String>> get filteredUsers {
    if (selectedCategory == 'Age: Below 25') {
      return allUsers.where((user) {
        return int.parse(user['age']!) < 25;
      }).toList();
    }

    if (selectedCategory == 'Age: Above 25') {
      return allUsers.where((user) {
        return int.parse(user['age']!) > 25;
      }).toList();
    }

    return allUsers;
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
    loadUsers();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 100) {
      loadUsers();
    }
  }

  Future<void> loadUsers() async {
    if (isLoading || !hasMore) return;

    setState(() {
      isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    int startIndex = currentPage * pageSize;

    int endIndex = (startIndex + pageSize)
        .clamp(0, filteredUsers.length)
        .toInt();

    List<Map<String, String>> newUsers =
        filteredUsers.sublist(startIndex, endIndex);

    setState(() {
      users.addAll(newUsers);
      currentPage++;
      hasMore = endIndex < filteredUsers.length;
      isLoading = false;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted &&
          _scrollController.hasClients &&
          _scrollController.position.maxScrollExtent <= 0 &&
          hasMore &&
          !isLoading) {
        loadUsers();
      }
    });
  }

  void changeCategory(String category) {
    setState(() {
      selectedCategory = category;
      users.clear();
      currentPage = 0;
      hasMore = true;
    });

    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }

    loadUsers();
  }

  void showSortDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          elevation: 0,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
            side: BorderSide(
              color: Color(0xFF2196F3),
              width: 2,
            ),
          ),
          child: SizedBox(
            width: 220,
            height: 148,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Sort',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 5),

                  _sortOption('All'),
                  _sortOption('Age: Below 25'),
                  _sortOption('Age: Above 25'),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _sortOption(String category) {
    return SizedBox(
      height: 27,
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
          changeCategory(category);
        },
        child: Row(
          children: [
            SizedBox(
              width: 25,
              child: Radio<String>(
                value: category,
                groupValue: selectedCategory,
                activeColor: const Color(0xFF2878E5),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: const VisualDensity(
                  horizontal: -4,
                  vertical: -4,
                ),
                onChanged: (value) {
                  if (value != null) {
                    Navigator.pop(context);
                    changeCategory(value);
                  }
                },
              ),
            ),
            const SizedBox(width: 3),
            Text(
              category,
              style: const TextStyle(
                fontSize: 10,
                color: Color(0xFF333333),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF100E09),
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 12,
        title: Row(
          children: [
            const Icon(
              Icons.location_on,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(width: 5),
            const Text(
              'Kozhikode, Kerala',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w500,
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 44,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: const Color(0xFFB0B0B0),
                      ),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.search,
                          color: Color(0xFF555555),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'search by name',
                              border: InputBorder.none,
                              hintStyle: TextStyle(
                                color: Color(0xFFAAAAAA),
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: showSortDialog,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFF100E09),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.filter_list,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              selectedCategory == 'All'
                  ? 'Users Lists'
                  : '$selectedCategory Users',
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: users.isEmpty && !isLoading
                  ? const Center(
                      child: Text('No users found'),
                    )
                  : ListView.builder(
                      controller: _scrollController,
                      itemCount: users.length + (hasMore ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == users.length) {
                          return const Padding(
                            padding: EdgeInsets.all(16),
                            child: Center(
                              child: CircularProgressIndicator(
                                color: Color(0xFF100E09),
                              ),
                            ),
                          );
                        }

                        final user = users[index];

                        return Container(
                          height: 58,
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFFD9D9D9),
                            ),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundImage: AssetImage(
                                  user['image']!,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  Text(
                                    user['name']!,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Age: ${user['age']}',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
