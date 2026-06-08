import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum EventType { birthday, meeting, event, reunion, call, death }

extension EventTypeX on EventType {
  String get label {
    switch (this) {
      case EventType.birthday: return 'დაბადების დღე';
      case EventType.meeting:  return 'შეხვედრა';
      case EventType.event:    return 'ივენტი';
      case EventType.reunion:  return 'კლასის შეკრება';
      case EventType.call:     return 'დასარეკი';
      case EventType.death:    return 'გარდაცვალება';
    }
  }

  String get emoji {
    switch (this) {
      case EventType.birthday: return '🎂';
      case EventType.meeting:  return '🤝';
      case EventType.event:    return '📌';
      case EventType.reunion:  return '👥';
      case EventType.call:     return '📞';
      case EventType.death:    return '🕊️';
    }
  }

  Color get color {
    switch (this) {
      case EventType.birthday: return cBirthday;
      case EventType.meeting:  return cMeeting;
      case EventType.event:    return cEvent;
      case EventType.reunion:  return cReunion;
      case EventType.call:     return cCall;
      case EventType.death:    return cDeath;
    }
  }
}

class CalendarEvent {
  final String id;
  final String name;
  final DateTime date;
  final EventType type;
  final String note;

  const CalendarEvent({
    required this.id,
    required this.name,
    required this.date,
    required this.type,
    this.note = '',
  });

  Map<String, dynamic> toJson() => {
    'id':   id,
    'name': name,
    'date': date.toIso8601String(),
    'type': type.name,
    'note': note,
  };

  factory CalendarEvent.fromJson(Map<String, dynamic> j) => CalendarEvent(
    id:   j['id']   as String,
    name: j['name'] as String,
    date: DateTime.parse(j['date'] as String),
    type: EventType.values.firstWhere((e) => e.name == j['type']),
    note: (j['note'] as String?) ?? '',
  );
}
