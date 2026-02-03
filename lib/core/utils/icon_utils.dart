import 'package:flutter/material.dart';

IconData iconFromName(String name) {
  switch (name) {
    case 'cleaning_services':
      return Icons.cleaning_services;
    case 'plumbing':
      return Icons.plumbing;
    case 'electrical_services':
      return Icons.electrical_services;
    case 'home_repair_service':
      return Icons.home_repair_service;
    case 'spa':
      return Icons.spa;
    case 'format_paint':
      return Icons.format_paint;
    case 'carpenter':
      return Icons.carpenter;
    case 'bug_report':
      return Icons.bug_report;
    case 'ac_unit':
      return Icons.ac_unit;
    case 'sanitizer':
      return Icons.sanitizer;
    default:
      return Icons.home_repair_service;
  }
}
