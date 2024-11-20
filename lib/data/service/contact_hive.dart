import 'package:hive_flutter/hive_flutter.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';

class ContactHive {
  ContactHive._internal();

  static const String boxName = "contacts";
  static final ContactHive instance = ContactHive._internal();

  Box? box;

  open() async {
    box = await Hive.openBox(boxName);
  }

  Box getBox() => Hive.box(boxName);

  List<Contact> getAll() {
    final result = getBox().values.map((element) => Contact.fromHiveJson(element)).toList();
    return result;
  }

  Contact? find(String id) {
    return getAll().where((contact) => contact.id == id || contact.id == id).firstOrNull;
  }

  save(List<Contact> contacts) async {
    for (var contact in contacts) {
      await getBox().put(contact.id, contact.toJson());
    }
  }

  clear() async {
    await getBox().clear();
  }

  void update(Contact contact) async {
    await getBox().put(contact.id, contact.toJson());
  }
}
