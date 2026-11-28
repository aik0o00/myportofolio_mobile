import 'package:flutter/material.dart';

import '../models/skill.dart';
import '../services/api_client.dart';

class SkillProvider extends ChangeNotifier {
  final ApiClient _apiClient = ApiClient();

  List<Skill> _skills = [];
  bool _isLoading = false;
  String? _error;
  String? _token;

  List<Skill> get skills => _skills;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void setToken(String token) {
    _token = token;
  }

  Future<void> fetchSkills() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _skills = await _apiClient.getSkills();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addSkill(Skill skill) async {
    if (_token == null) {
      throw Exception('Kamu harus login terlebih dahulu.');
    }

    final newSkill = await _apiClient.createSkill(skill, token: _token!);

    _skills.add(newSkill);
    notifyListeners();
  }

  Future<List<Skill>> getSkills() {
    return _apiClient.getSkills();
  }
}
