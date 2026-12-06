import 'package:flutter/material.dart';

enum UserRole { resident, staff, admin }

extension UserRoleLabel on UserRole {
  String get label => switch (this) {
    UserRole.resident => 'Resident',
    UserRole.staff => 'Municipal staff',
    UserRole.admin => 'System admin',
  };

  IconData get icon => switch (this) {
    UserRole.resident => Icons.person_outline,
    UserRole.staff => Icons.support_agent,
    UserRole.admin => Icons.admin_panel_settings_outlined,
  };
}
