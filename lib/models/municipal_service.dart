import 'package:flutter/material.dart';

class MunicipalService {
  MunicipalService({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.office,
    required this.location,
    required this.hours,
    required this.fee,
    required this.processingTime,
    required this.icon,
    required this.color,
    required List<String> requirements,
    required List<String> procedure,
    required List<String> keywords,
    this.announcement,
  }) : requirements = List.of(requirements),
       procedure = List.of(procedure),
       keywords = List.of(keywords);

  final String id;
  final String name;
  final String category;
  String description;
  final String office;
  final String location;
  String hours;
  String fee;
  String processingTime;
  final IconData icon;
  final Color color;
  List<String> requirements;
  List<String> procedure;
  final List<String> keywords;
  String? announcement;
}

class MunicipalOffice {
  MunicipalOffice({
    required this.id,
    required this.name,
    required this.location,
    required this.hours,
    this.phone,
    this.email,
  });

  final String id;
  final String name;
  String location;
  String hours;
  String? phone;
  String? email;
}

class MuniAnnouncement {
  MuniAnnouncement({
    required this.title,
    required this.message,
    required this.office,
    required this.postedAt,
  });

  final String title;
  final String message;
  final String office;
  final String postedAt;
}

class UserAccount {
  UserAccount({
    required this.name,
    required this.role,
    required this.office,
    this.isActive = true,
  });

  final String name;
  String role;
  String office;
  bool isActive;
}

class AuditEntry {
  AuditEntry({required this.title, required this.detail, required this.time});

  final String title;
  final String detail;
  final String time;
}
