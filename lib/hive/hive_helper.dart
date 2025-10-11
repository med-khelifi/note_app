import 'package:hive/hive.dart';

class HiveHelper<T> {
  final String boxName;

  HiveHelper({required this.boxName});

  Future<Box<T>> _openBox() async => await Hive.openBox<T>(boxName);
  

  Future<(bool isAdded,int id)> add({required T value}) async {
    var box = await _openBox();
    int key = await box.add(value);
    await box.close();
    return (key != 0,key);
  }

  Future<bool> update({required dynamic key, required T value}) async {
    var box = await _openBox();
    late bool isFounded = false;
    if (box.containsKey(key)) {
      await box.put(key, value);
      isFounded = true;
    }
    await box.close();
    return isFounded;
  }

  Future<T?> getByKey(dynamic key) async {
    var box = await _openBox();
    return box.get(key);
  }

  Future<List<T?>> getAll() async {
    var box = await _openBox();
    List<T?> vals = box.values.toList();
    box.close();
    return vals;
  }

  Future<bool> delete({required dynamic key}) async {
    var box = await _openBox();
    late bool isDeleted = false;
    if (box.containsKey(key)) {
      await box.delete(key);
      isDeleted = true;
    }
    box.close();
    return isDeleted;
  }
}



/*

var hiveHelper = HiveHelper<Person>(boxName: 'persons');

// Add
await hiveHelper.add(value: Person(name: 'Mahmoud', age: 12));

// Update
await hiveHelper.update(key: 0, value: Person(name: 'Mahmoud', age: 13));

// Get all
List<Person> allPersons = await hiveHelper.getAll();

// Delete
await hiveHelper.delete(key: 0);

*/
