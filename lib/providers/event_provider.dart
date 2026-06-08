import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/event.dart';

class EventProvider extends ChangeNotifier {
  static const _key = 'calendar_events_v1';
  List<CalendarEvent> _events = [];

  List<CalendarEvent> get events => List.unmodifiable(_events);

  EventProvider() {
    _load();
  }

  List<CalendarEvent> forDay(DateTime day) => _events
      .where((e) =>
          e.date.year == day.year &&
          e.date.month == day.month &&
          e.date.day == day.day)
      .toList();

  List<CalendarEvent> upcoming({int limit = 10}) {
    final today = DateTime.now();
    final todayOnly = DateTime(today.year, today.month, today.day);
    return _events
        .where((e) {
          final d = DateTime(e.date.year, e.date.month, e.date.day);
          return !d.isBefore(todayOnly);
        })
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));
  }

  Future<void> add(CalendarEvent event) async {
    _events.add(event);
    notifyListeners();
    await _save();
  }

  Future<void> delete(String id) async {
    _events.removeWhere((e) => e.id == id);
    notifyListeners();
    await _save();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null) {
      final list = jsonDecode(raw) as List<dynamic>;
      _events = list.map((e) => CalendarEvent.fromJson(e as Map<String, dynamic>)).toList();
      notifyListeners();
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(_events.map((e) => e.toJson()).toList()));
  }
}
