import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'Smart Notes';

  // Categories
  static const List<String> categories = [
    'General',
    'Work',
    'Personal',
    'Shopping',
    'Ideas',
  ];

  // Priority
  static const Map<int, String> priorityLabels = {
    1: 'Low',
    2: 'Medium',
    3: 'High',
  };

  static const Map<int, Color> priorityColors = {
    1: Colors.green,
    2: Colors.orange,
    3: Colors.red,
  };

  // Status Filters
  static const String filterAll = 'All';
  static const String filterDone = 'Done';
  static const String filterNotDone = 'Not Done';

  // Sort Options
  static const String sortByDateDesc = 'Newest First';
  static const String sortByDateAsc = 'Oldest First';
  static const String sortByTitle = 'Title A-Z';
  static const String sortByPriority = 'Priority High-Low';

  static const List<String> sortOptions = [
    sortByDateDesc,
    sortByDateAsc,
    sortByTitle,
    sortByPriority,
  ];

  // SharedPreferences Keys
  static const String keyDarkMode = 'dark_mode';
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyUsername = 'username';
}
