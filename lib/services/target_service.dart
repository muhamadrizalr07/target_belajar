
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/target.dart';

class TargetService {
  static const String _keyTargets = 'targets';

  Future<List<Target>> getTargets() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_keyTargets);

    if (data == null) {
      return [];
    }

    final List<dynamic> jsonList = jsonDecode(data);

    return jsonList
        .map((item) => Target.fromJson(item))
        .toList();
  }

  Future<void> saveTargets(List<Target> targets) async {
    final prefs = await SharedPreferences.getInstance();

    final data = jsonEncode(
      targets.map((target) => target.toJson()).toList(),
    );

    await prefs.setString(_keyTargets, data);
  }

  Future<void> addTarget(Target target) async {
    final targets = await getTargets();
    targets.add(target);
    await saveTargets(targets);
  }

  Future<void> updateTarget(Target updatedTarget) async {
    final targets = await getTargets();

    final index = targets.indexWhere(
      (target) => target.id == updatedTarget.id,
    );

    if (index != -1) {
      targets[index] = updatedTarget;
      await saveTargets(targets);
    }
  }

  Future<void> deleteTarget(String id) async {
    final targets = await getTargets();

    targets.removeWhere((target) => target.id == id);

    await saveTargets(targets);
  }
}
