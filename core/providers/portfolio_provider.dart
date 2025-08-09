import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PortfolioProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  String _currentLanguage = 'ar';
  bool _isLoading = false;

  // Getters
  bool get isDarkMode => _isDarkMode;
  String get currentLanguage => _currentLanguage;
  bool get isLoading => _isLoading;

  PortfolioProvider() {
    _loadSettings();
  }

  // تحميل الإعدادات المحفوظة
  Future<void> _loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isDarkMode = prefs.getBool('isDarkMode') ?? false;
      _currentLanguage = prefs.getString('language') ?? 'ar';
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading settings: $e');
    }
  }

  // حفظ الإعدادات
  Future<void> _saveSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isDarkMode', _isDarkMode);
      await prefs.setString('language', _currentLanguage);
    } catch (e) {
      debugPrint('Error saving settings: $e');
    }
  }

  // تبديل الوضع المظلم
  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    await _saveSettings();
    notifyListeners();
  }

  // تغيير اللغة
  Future<void> changeLanguage(String language) async {
    _currentLanguage = language;
    await _saveSettings();
    notifyListeners();
  }

  // تعيين حالة التحميل
  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // إعادة تعيين الإعدادات
  Future<void> resetSettings() async {
    _isDarkMode = false;
    _currentLanguage = 'ar';
    await _saveSettings();
    notifyListeners();
  }
}
