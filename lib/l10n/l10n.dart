import 'package:flutter/material.dart';

class L10n {
  static const all = [
    Locale('en', 'US'), // English
    Locale('sw', 'KE'), // Kiswahili (Kenya/Tanzania)
    Locale('lg', 'UG'), // Luganda (Uganda)
    Locale('nyn', 'UG'), // Runyankole (Uganda)
    Locale('rw', 'UG'), // Runyoro (Uganda)
  ];

  static String getFlag(String code) {
    switch (code) {
      case 'en':
        return '🇺🇸';
      case 'sw':
        return '🇰🇪';
      case 'lg':
      case 'nyn':
      case 'rw':
        return '🇺🇬';
      default:
        return '🇺🇸';
    }
  }

  static String getName(String code) {
    switch (code) {
      case 'en':
        return 'English';
      case 'sw':
        return 'Kiswahili';
      case 'lg':
        return 'Luganda';
      case 'nyn':
        return 'Runyankole';
      case 'rw':
        return 'Runyoro';
      default:
        return 'English';
    }
  }
}