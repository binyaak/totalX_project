
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import 'dart:io';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController nameController = TextEditingController();
final TextEditingController ageController = TextEditingController();

  

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
   
  }

 void _scrollListener() {
  if (!_scrollController.hasClients) return;

  if (_scrollController.position.pixels >=
      _scrollController.position.maxScrollExtent - 100) {
    context.read<UserProvider>().loadUsers();
  }
}
  
 void changeCategory(String category) {
  context.read<UserProvider>().changeCategory(category);

  if (_scrollController.hasClients) {
    _scrollController.jumpTo(0);
  }
}

void showAddUserDialog() {
  nameController.clear();
  ageController.clear();

  File? selectedImage;
  final ImagePicker picker = ImagePicker();

  showDialog(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Add A New User',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),

                  Center(
                    child: GestureDetector(
                      onTap: () async {
                        final XFile? image =
                            await picker.pickImage(
                          source: ImageSource.gallery,
                        );

                        if (image != null) {
                          setDialogState(() {
                            selectedImage = File(image.path);
                          });
                        }
                      },
                   child: Stack(
  clipBehavior: Clip.none,
  children: [
   ClipOval(
  child: SizedBox(
  width: 85,
  height: 80,
  child: Stack(
    clipBehavior: Clip.none,
    alignment: Alignment.topCenter,
    children: [
      // Blue Circle
      Container(
        width: 85,
        height: 80,
        decoration: const BoxDecoration(
          color: Color(0xFF168FE5),
          shape: BoxShape.circle,
        ),
        child: selectedImage != null
            ? ClipOval(
                child: Image.file(
                  selectedImage!,
                  width: 85,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              )
            : const Icon(
                Icons.person,
                color: Colors.white,
                size: 45,
              ),
      ),

      // Overlapping Blue Layer
      Positioned(
        top: 56,
        left: 0,
        child: Container(
          width: 85,
          height: 24,
          color: const Color.fromARGB(179, 23, 62, 133),
          child: const Icon(
            Icons.camera_alt_outlined,
            color: Colors.white,
            size: 16,
          ),
        ),
      ),
    ],
  ),
),
),

  
  ],

  
  
),
                    ),
                  ),

                  const SizedBox(height: 15),
                  const Text('Name'),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      hintText: 'Enter name',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),
                  const Text('Age'),
                  TextField(
                    controller: ageController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: 'Enter age',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(dialogContext),
                        child: const Text('Cancel'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          String name =
                              nameController.text.trim();
                          String age =
                              ageController.text.trim();

                          if (name.isEmpty || age.isEmpty) {
                            return;
                          }

                          this.context
                              .read<UserProvider>()
                              .addUser(
                                name,
                                age,
                                imagePath: selectedImage?.path,
                              );

                          Navigator.pop(dialogContext);
                        },
                        child: const Text('Save'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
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
                groupValue: context.read<UserProvider>().selectedCategory,
              //  groupValue: context.watch<UserProvider>().selectedCategory,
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
  nameController.dispose();
  ageController.dispose();
  super.dispose();
}

  @override
  Widget build(BuildContext context) {

      final provider = context.watch<UserProvider>();
      WidgetsBinding.instance.addPostFrameCallback((_) {
  if (!mounted) return;

  if (_scrollController.hasClients &&
      _scrollController.position.maxScrollExtent <= 0 &&
      provider.users.isNotEmpty &&
      provider.hasMore &&
      !provider.isLoading) {
    context.read<UserProvider>().loadUsers();
  }
});

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      floatingActionButton: FloatingActionButton(
 onPressed: showAddUserDialog,
  backgroundColor: Colors.black,
  shape: const CircleBorder(),
  child: const Icon(
    Icons.add,
    color: Colors.white,
    size: 28,
  ),
),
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
                    child:  Row(
                      children: [
                        Icon(
                          Icons.search,
                          color: Color(0xFF555555),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: TextField(
 onChanged: (value) {
  context.read<UserProvider>().searchUsers(value);

  if (_scrollController.hasClients) {
    _scrollController.jumpTo(0);
  }
},
  decoration: const InputDecoration(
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
  provider.selectedCategory == 'All'
      ? 'Users Lists'
      : '${provider.selectedCategory} Users',
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
             child: provider.users.isEmpty && !provider.isLoading
                  ? const Center(
                      child: Text('No users found'),
                    )
                  : ListView.builder(
                      controller: _scrollController,
                    itemCount: provider.users.length + 
    (provider.hasMore ? 1 : 0),
                      itemBuilder: (context, index) {
                       if (index == provider.users.length) {
                          return const Padding(
                            padding: EdgeInsets.all(16),
                            child: Center(
                              child: CircularProgressIndicator(
                                color: Color(0xFF100E09),
                              ),
                            ),
                          );
                        }

                       final user = provider.users[index];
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
                               backgroundImage: user.image.startsWith('assets/')
    ? AssetImage(user.image)
    : FileImage(File(user.image)) as ImageProvider,
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  Text(
                                  user.name,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Age: ${user.age}'    ,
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
