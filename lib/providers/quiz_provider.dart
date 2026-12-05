import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuizProvider extends ChangeNotifier {
  final List<String> _difficultyModes = ["Easy", "Medium", "Hard"];
  String _difficulty = "Easy";
  String _category = "General";
  int _questionCounts = 5;

  String get difficulty => _difficulty;
  String get category => _category;
  int get questionCounts => _questionCounts;
  List<String> get difficultyModes => _difficultyModes;

  void setDifficulty(String newDifficulty) {
    _difficulty = newDifficulty;
    notifyListeners();
  }

  void setQuestionCounts(int newCount) {
    _questionCounts = newCount;
    notifyListeners();
  }

  void setCategory(String newCategory) {
    _category = newCategory;
    notifyListeners();
  }

  void saveQuizInfoToSharedPreff() async {
    final prefs = SharedPreferencesAsync();
    List<String> newList = [_category, _difficulty, _questionCounts.toString()];
    if (await prefs.getStringList(_category) == null) {
      await prefs.setStringList(_category, newList);
    } else {
      await prefs.remove(_category);
      await prefs.setStringList(_category, newList);
    }
  }

  void getQuizInfoSharedPref(String category) async {
    final prefs = SharedPreferencesAsync();
    List<String>? quizInfo = await prefs.getStringList(category);
    if (quizInfo != null) {
      setCategory(quizInfo[0]);
      setDifficulty(quizInfo[1]);
      setQuestionCounts(int.parse(quizInfo[2]));
    } else {
      setCategory(category);
      setDifficulty("Easy");
      setQuestionCounts(5);
    }
  }

  void clearSharedPref() async {
    final prefs = SharedPreferencesAsync();
    await prefs.clear();
  }
}
