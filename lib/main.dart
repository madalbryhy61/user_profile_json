import 'package:flutter/material.dart';

import 'user.dart';
import 'storage_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),

      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {

  final nameController =
  TextEditingController();

  final ageController =
  TextEditingController();

  final storage =
  StorageService();

  List<User> users = [];
  List<User> filteredUsers = [];
  int? editingIndex;
  bool isDark = false;

  @override
  void initState() {
    super.initState();

    loadUsers();
  }

  Future<void> loadUsers() async {

    final loadedUsers =
    await storage.loadUsers();

    setState(() {

      users = loadedUsers;

      filteredUsers = loadedUsers;
    });
  }

  Future<void> saveUser() async {

    final name =
    nameController.text.trim();

    final ageText =
    ageController.text.trim();

    if (name.isEmpty ||
        ageText.isEmpty) {

      showMessage(
        'Please fill all fields',
        Colors.red,
      );

      return;
    }

    final age =
    int.tryParse(ageText);

    if (age == null) {

      showMessage(
        'Age must be a number',
        Colors.orange,
      );

      return;
    }

    final user = User(
      name: name,
      age: age,
    );

    if (editingIndex == null) {

      await storage.saveUser(user);

      showMessage(
        'User Saved',
        Colors.green,
      );

    } else {

      await storage.updateUser(
        editingIndex!,
        user,
      );

      showMessage(
        'User Updated',
        Colors.blue,
      );

      editingIndex = null;
    }

    await loadUsers();

    nameController.clear();
    ageController.clear();
  }

  void showMessage(
      String text,
      Color color,
      ) {

    ScaffoldMessenger.of(context)
        .showSnackBar(

      SnackBar(
        content: Text(text),

        backgroundColor: color,

        behavior:
        SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:

      isDark
          ? Colors.black
          : Colors.grey.shade100,

      appBar: AppBar(

        title:
        const Text('Users Storage'),

        centerTitle: true,

        actions: [

          IconButton(

            onPressed: () {

              setState(() {

                isDark = !isDark;
              });
            },

            icon: Icon(

              isDark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
          ),
        ],
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(20),

        child: Column(

          children: [

            Card(
              color:
              isDark
                  ? Colors.grey.shade900
                  : Colors.white,

              elevation: 8,

              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(20),
              ),

              child: Padding(
                padding:
                const EdgeInsets.all(20),

                child: Column(

                  children: [

                    const Icon(
                      Icons.person,
                      size: 80,
                      color: Colors.indigo,
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    TextField(
                      style: TextStyle(

                        color:
                        isDark
                            ? Colors.white
                            : Colors.black,
                      ),
                      controller:
                      nameController,

                      decoration:
                      InputDecoration(
                        filled: true,

                        fillColor:
                        isDark
                            ? Colors.grey.shade800
                            : Colors.white,

                        labelText:
                        'Name',
                        labelStyle: TextStyle(

                          color:
                          isDark
                              ? Colors.white70
                              : Colors.black,
                        ),

                        prefixIconColor:
                        isDark
                            ? Colors.white70
                            : Colors.black,

                        prefixIcon:
                        const Icon(
                          Icons.person,
                        ),

                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                            15,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    TextField(
                      style: TextStyle(

                        color:
                        isDark
                            ? Colors.white
                            : Colors.black,
                      ),
                      controller:
                      ageController,

                      keyboardType:
                      TextInputType.number,

                      decoration:
                      InputDecoration(
                        filled: true,

                        fillColor:
                        isDark
                            ? Colors.grey.shade800
                            : Colors.white,

                        labelText:
                        'Age',
                        labelStyle: TextStyle(

                          color:
                          isDark
                              ? Colors.white70
                              : Colors.black,
                        ),

                        prefixIconColor:
                        isDark
                            ? Colors.white70
                            : Colors.black,

                        prefixIcon:
                        const Icon(
                          Icons.numbers,
                        ),

                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                            15,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    SizedBox(

                      width:
                      double.infinity,

                      height: 50,

                      child:
                      ElevatedButton(

                        onPressed:
                        saveUser,

                        child: Text(

                          editingIndex == null
                              ? 'Save User'
                              : 'Update User',

                          style: const TextStyle(
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            TextField(

              style: TextStyle(

                color:
                isDark
                    ? Colors.white
                    : Colors.black,
              ),

              cursorColor:
              isDark
                  ? Colors.white
                  : Colors.black,

              decoration: InputDecoration(

                hintText: 'Search User',

                hintStyle: TextStyle(

                  color:
                  isDark
                      ? Colors.white70
                      : Colors.black54,
                ),

                filled: true,

                fillColor:
                isDark
                    ? Colors.grey.shade800
                    : Colors.white,

                prefixIcon: Icon(

                  Icons.search,

                  color:
                  isDark
                      ? Colors.white
                      : Colors.black,
                ),

                border: OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(15),
                ),
              ),

              onChanged: (value) {

                setState(() {

                  filteredUsers = users.where((user) {

                    return user.name
                        .toLowerCase()
                        .contains(
                      value.toLowerCase(),
                    );

                  }).toList();
                });
              },
            ),

            const SizedBox(height: 20),

            Expanded(

              child: filteredUsers.isEmpty

                  ? const Center(
                child: Text(
                  'No Users Yet',
                ),
              )

                  : ListView.builder(

                itemCount:
                filteredUsers.length,

                itemBuilder:
                    (context, index) {

                      final user =
                      filteredUsers[index];

                  return Card(
                    color:
                    isDark
                        ? Colors.grey.shade900
                        : Colors.white,

                    child: ListTile(

                      onTap: () {

                        nameController.text =
                            user.name;

                        ageController.text =
                            user.age.toString();

                        editingIndex = index;

                        showMessage(
                          'Editing User',
                          Colors.blue,
                        );
                      },

                      leading: CircleAvatar(

                        radius: 25,

                        child: Text(

                          user.name[0]
                              .toUpperCase(),

                          style: const TextStyle(

                            fontSize: 22,

                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),

                      title: Text(

                        user.name,

                        style: TextStyle(

                          color:
                          isDark
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),

                      subtitle: Text(

                        'Age: ${user.age}',

                        style: TextStyle(

                          color:
                          isDark
                              ? Colors.white70
                              : Colors.black54,
                        ),
                      ),
                      trailing: IconButton(

                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),

                        onPressed: () async {

                          final confirm =
                          await showDialog(

                            context: context,

                            builder: (context) {

                              return AlertDialog(

                                title:
                                const Text('Delete User'),

                                content:
                                const Text(
                                  'Are you sure?',
                                ),

                                actions: [

                                  TextButton(

                                    onPressed: () {

                                      Navigator.pop(
                                        context,
                                        false,
                                      );
                                    },

                                    child:
                                    const Text('Cancel'),
                                  ),

                                  ElevatedButton(

                                    onPressed: () {

                                      Navigator.pop(
                                        context,
                                        true,
                                      );
                                    },

                                    child:
                                    const Text('Delete'),
                                  ),
                                ],
                              );
                            },
                          );

                          if (confirm == true) {

                            await storage.deleteUser(
                              index,
                            );

                            await loadUsers();

                            showMessage(
                              'User Deleted',
                              Colors.red,
                            );
                          }
                        },
                      ),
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