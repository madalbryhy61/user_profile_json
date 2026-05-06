import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'user.dart';

class StorageService {

  Future<String> getLocalPath() async {

    final directory =
    await getApplicationDocumentsDirectory();

    return directory.path;
  }

  Future<File> getLocalFile() async {

    final path = await getLocalPath();

    return File('$path/users.json');
  }

  Future<List<User>> loadUsers() async {

    try {

      final file = await getLocalFile();

      final content =
      await file.readAsString();

      final List data =
      jsonDecode(content);

      return data
          .map((e) => User.fromJson(e))
          .toList();

    } catch (e) {

      return [];
    }
  }

  Future<void> saveUser(User user) async {
    final file =
    await getLocalFile();

    List<User> users =
    await loadUsers();

    users.add(user);

    final jsonData = users
        .map((u) => u.toJson())
        .toList();

    await file.writeAsString(
      jsonEncode(jsonData),
    );
  }
    Future<void> deleteUser(
        int index,
        ) async {
      List<User> users =
      await loadUsers();

      users.removeAt(index);

      final file =
      await getLocalFile();

      final jsonData = users
          .map((u) => u.toJson())
          .toList();

      await file.writeAsString(
        jsonEncode(jsonData),
      );
    }
      Future<void> updateUser(
          int index,
          User updatedUser,
          ) async {

        List<User> users =
        await loadUsers();

        users[index] = updatedUser;

        final file =
        await getLocalFile();

        final jsonData = users
            .map((u) => u.toJson())
            .toList();

        await file.writeAsString(
          jsonEncode(jsonData),
        );


  }
}