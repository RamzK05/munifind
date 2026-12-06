import 'package:flutter/foundation.dart';

import '../data/mock_data.dart';
import '../models/municipal_service.dart';
import '../models/resident_inquiry.dart';
import '../models/user_role.dart';
import '../services/concern_matcher_service.dart';

/// In-memory app state shared by resident, staff, and administrator screens.
class MuniFindController extends ChangeNotifier {
  MuniFindController()
    : services = createMockServices(),
      inquiries = createMockInquiries(),
      offices = createMockOffices(),
      announcements = createMockAnnouncements(),
      users = createMockUsers(),
      activity = createMockActivity();

  final ConcernMatcherService _matcher = const ConcernMatcherService();
  final List<MunicipalService> services;
  final List<ResidentInquiry> inquiries;
  final List<MunicipalOffice> offices;
  final List<MuniAnnouncement> announcements;
  final List<UserAccount> users;
  final List<AuditEntry> activity;
  final Set<String> _customCategories = {};
  final Map<String, Set<String>> _checkedRequirements = {};

  UserRole role = UserRole.resident;
  int selectedTab = 0;
  String searchQuery = '';
  String officeSearchQuery = '';
  String selectedCategory = 'All';
  String? selectedDirectionsOfficeId;
  String currentConcern = '';
  List<ConcernMatch> concernMatches = [];

  List<String> get categories => {
    'All',
    ...services.map((service) => service.category),
    ..._customCategories,
  }.toList();

  List<MunicipalService> get visibleServices {
    final normalizedQuery = searchQuery.trim().toLowerCase();
    return services.where((service) {
      final matchesQuery =
          normalizedQuery.isEmpty ||
          service.name.toLowerCase().contains(normalizedQuery) ||
          service.description.toLowerCase().contains(normalizedQuery) ||
          service.category.toLowerCase().contains(normalizedQuery) ||
          service.requirements.any(
            (item) => item.toLowerCase().contains(normalizedQuery),
          ) ||
          service.procedure.any(
            (item) => item.toLowerCase().contains(normalizedQuery),
          );
      final matchesCategory =
          selectedCategory == 'All' || service.category == selectedCategory;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  List<MunicipalOffice> get visibleOffices {
    final normalizedQuery = officeSearchQuery.trim().toLowerCase();
    return offices.where((office) {
      return normalizedQuery.isEmpty ||
          office.name.toLowerCase().contains(normalizedQuery) ||
          office.location.toLowerCase().contains(normalizedQuery) ||
          (office.phone?.toLowerCase().contains(normalizedQuery) ?? false) ||
          (office.email?.toLowerCase().contains(normalizedQuery) ?? false);
    }).toList();
  }

  int get openInquiryCount =>
      inquiries.where((inquiry) => inquiry.status != 'Answered').length;

  void setRole(UserRole value) {
    role = value;
    selectedTab = 0;
    notifyListeners();
  }

  void selectTab(int value) {
    selectedTab = value;
    notifyListeners();
  }

  void setSearchQuery(String value) {
    searchQuery = value;
    notifyListeners();
  }

  void setOfficeSearchQuery(String value) {
    officeSearchQuery = value;
    notifyListeners();
  }

  void setCategory(String value) {
    selectedCategory = value;
    notifyListeners();
  }

  bool isRequirementChecked(String serviceId, String requirement) =>
      _checkedRequirements[serviceId]?.contains(requirement) ?? false;

  void toggleRequirement(String serviceId, String requirement) {
    final checkedItems = _checkedRequirements.putIfAbsent(serviceId, () => {});
    if (!checkedItems.add(requirement)) {
      checkedItems.remove(requirement);
    }
    if (checkedItems.isEmpty) _checkedRequirements.remove(serviceId);
    notifyListeners();
  }

  void selectDirectionsOffice(String officeId) {
    if (!offices.any((office) => office.id == officeId)) return;
    selectedDirectionsOfficeId = officeId;
    notifyListeners();
  }

  void resetDirections() {
    if (offices.isNotEmpty) {
      selectedDirectionsOfficeId = offices.first.id;
      notifyListeners();
    }
  }

  void findConcernMatches(String concern) {
    currentConcern = concern.trim();
    concernMatches = _matcher.match(currentConcern, services);
    notifyListeners();
  }

  void prepareServiceQuestion(MunicipalService service) {
    role = UserRole.resident;
    selectedTab = 3;
    currentConcern = 'I have a question about ${service.name.toLowerCase()}.';
    concernMatches = [
      ConcernMatch(service: service, score: 1, matchedTerms: const []),
    ];
    notifyListeners();
  }

  void submitInquiry(MunicipalService service) {
    final concern = currentConcern.isEmpty
        ? 'I would like information about this service.'
        : currentConcern;
    inquiries.insert(
      0,
      ResidentInquiry(
        name: 'Alex Morgan',
        subject: 'Question about ${service.name.toLowerCase()}',
        service: service.name,
        office: service.office,
        message: concern,
        date: 'Just now',
      ),
    );
    _recordActivity(
      'Resident inquiry submitted',
      '${service.name} · routed to ${service.office}',
    );
    notifyListeners();
  }

  bool answerInquiry(ResidentInquiry inquiry, String response) {
    final trimmedResponse = response.trim();
    if (trimmedResponse.isEmpty) return false;
    inquiry.response = trimmedResponse;
    inquiry.status = 'Answered';
    _recordActivity('Inquiry answered', '${inquiry.subject} · ${inquiry.name}');
    notifyListeners();
    return true;
  }

  bool updateService({
    required MunicipalService service,
    required String description,
    required String requirements,
    required String procedure,
    required String hours,
    required String fee,
    required String processingTime,
    required String announcement,
  }) {
    if (description.trim().isEmpty) return false;
    service
      ..description = description.trim()
      ..requirements = _splitLines(requirements)
      ..procedure = _splitLines(procedure)
      ..hours = hours.trim()
      ..fee = fee.trim()
      ..processingTime = processingTime.trim()
      ..announcement = announcement.trim().isEmpty ? null : announcement.trim();
    _recordActivity('Service information updated', service.name);
    notifyListeners();
    return true;
  }

  bool publishAnnouncement({
    required String title,
    required String message,
    required String office,
  }) {
    final trimmedTitle = title.trim();
    final trimmedMessage = message.trim();
    if (trimmedTitle.isEmpty || trimmedMessage.isEmpty) return false;
    announcements.insert(
      0,
      MuniAnnouncement(
        title: trimmedTitle,
        message: trimmedMessage,
        office: office,
        postedAt: 'Just now',
      ),
    );
    _recordActivity('Announcement published', '$trimmedTitle · $office');
    notifyListeners();
    return true;
  }

  void toggleUserStatus(UserAccount user) {
    user.isActive = !user.isActive;
    _recordActivity(
      user.isActive ? 'User account activated' : 'User account suspended',
      user.name,
    );
    notifyListeners();
  }

  void setUserRole(UserAccount user, String role) {
    user.role = role;
    _recordActivity('User role changed', '${user.name} · $role');
    notifyListeners();
  }

  bool addUser({
    required String name,
    required String role,
    required String office,
  }) {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) return false;
    users.insert(
      0,
      UserAccount(
        name: trimmedName,
        role: role,
        office: office.trim().isEmpty ? 'Cabadbaran City' : office.trim(),
      ),
    );
    _recordActivity('User account added', '$trimmedName · $role');
    notifyListeners();
    return true;
  }

  bool addOffice({
    required String name,
    required String location,
    required String hours,
    String? phone,
    String? email,
  }) {
    if (name.trim().isEmpty || location.trim().isEmpty) return false;
    offices.add(
      MunicipalOffice(
        id: 'office-${DateTime.now().microsecondsSinceEpoch}',
        name: name.trim(),
        location: location.trim(),
        hours: hours.trim().isEmpty ? 'Hours to be confirmed' : hours.trim(),
        phone: _optionalValue(phone),
        email: _optionalValue(email),
      ),
    );
    _recordActivity('Municipal office added', name.trim());
    notifyListeners();
    return true;
  }

  bool updateOffice({
    required MunicipalOffice office,
    required String location,
    required String hours,
    String? phone,
    String? email,
  }) {
    if (location.trim().isEmpty) return false;
    office
      ..location = location.trim()
      ..hours = hours.trim().isEmpty ? 'Hours to be confirmed' : hours.trim()
      ..phone = _optionalValue(phone)
      ..email = _optionalValue(email);
    _recordActivity('Municipal office updated', office.name);
    notifyListeners();
    return true;
  }

  bool addCategory(String value) {
    final category = value.trim();
    if (category.isEmpty || categories.contains(category)) return false;
    _customCategories.add(category);
    _recordActivity('Service category added', category);
    notifyListeners();
    return true;
  }

  void _recordActivity(String title, String detail) {
    activity.insert(
      0,
      AuditEntry(title: title, detail: detail, time: 'Just now'),
    );
  }

  String? _optionalValue(String? value) {
    final trimmed = value?.trim() ?? '';
    return trimmed.isEmpty ? null : trimmed;
  }

  List<String> _splitLines(String value) => value
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();
}
