import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/municipal_service.dart';
import '../models/resident_inquiry.dart';
import '../models/user_role.dart';
import '../state/munifind_controller.dart';
import '../theme/munifind_theme.dart';
import '../widgets/office_directions_map.dart';

part 'resident_pages.dart';
part 'staff_pages.dart';
part 'admin_pages.dart';
part 'shared_pages.dart';
part 'shared_widgets.dart';

const _navy = MuniPalette.navy;

Color _brandColor(BuildContext context) =>
    Theme.of(context).colorScheme.primary;
Color _inkColor(BuildContext context) =>
    Theme.of(context).colorScheme.onSurface;
Color _mutedColor(BuildContext context) =>
    Theme.of(context).colorScheme.onSurfaceVariant;
Color _surfaceColor(BuildContext context) =>
    Theme.of(context).colorScheme.surface;
Color _borderColor(BuildContext context) =>
    Theme.of(context).colorScheme.outlineVariant;

class MuniFindHome extends StatefulWidget {
  const MuniFindHome({
    required this.isDarkMode,
    required this.onThemeToggle,
    super.key,
  });

  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  @override
  State<MuniFindHome> createState() => _MuniFindHomeState();
}

class _MuniFindHomeState extends State<MuniFindHome> {
  late final MuniFindController _controller;
  final _searchController = TextEditingController();
  final _officeSearchController = TextEditingController();

  UserRole get _role => _controller.role;
  int get _selectedTab => _controller.selectedTab;
  set _selectedTab(int value) => _controller.selectTab(value);
  set _search(String value) => _controller.setSearchQuery(value);
  String get _category => _controller.selectedCategory;
  set _category(String value) => _controller.setCategory(value);
  List<MunicipalService> get _services => _controller.services;
  List<ResidentInquiry> get _inquiries => _controller.inquiries;
  List<String> get _categories => _controller.categories;
  List<MunicipalService> get _visibleServices => _controller.visibleServices;

  @override
  void initState() {
    super.initState();
    _controller = MuniFindController();
  }

  @override
  void dispose() {
    _controller.dispose();
    _searchController.dispose();
    _officeSearchController.dispose();
    super.dispose();
  }

  List<NavigationDestination> get _destinations {
    return switch (_role) {
      UserRole.resident => const [
        NavigationDestination(
          key: Key('nav-home'),
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        NavigationDestination(
          key: Key('nav-services'),
          icon: Icon(Icons.grid_view_outlined),
          selectedIcon: Icon(Icons.grid_view_rounded),
          label: 'Services',
        ),
        NavigationDestination(
          key: Key('nav-offices'),
          icon: Icon(Icons.account_balance_outlined),
          selectedIcon: Icon(Icons.account_balance_rounded),
          label: 'Offices',
        ),
        NavigationDestination(
          key: Key('nav-directions'),
          icon: Icon(Icons.directions_outlined),
          selectedIcon: Icon(Icons.directions_rounded),
          label: 'Directions',
        ),
        NavigationDestination(
          key: Key('nav-updates'),
          icon: Icon(Icons.notifications_none_rounded),
          selectedIcon: Icon(Icons.notifications_rounded),
          label: 'Updates',
        ),
      ],
      UserRole.staff => const [
        NavigationDestination(
          icon: Icon(Icons.space_dashboard_outlined),
          selectedIcon: Icon(Icons.space_dashboard_rounded),
          label: 'Overview',
        ),
        NavigationDestination(
          icon: Icon(Icons.mark_email_unread_outlined),
          selectedIcon: Icon(Icons.mark_email_unread_rounded),
          label: 'Inquiries',
        ),
        NavigationDestination(
          icon: Icon(Icons.edit_note_rounded),
          selectedIcon: Icon(Icons.edit_note_rounded),
          label: 'Services',
        ),
      ],
      UserRole.admin => const [
        NavigationDestination(
          icon: Icon(Icons.space_dashboard_outlined),
          selectedIcon: Icon(Icons.space_dashboard_rounded),
          label: 'Overview',
        ),
        NavigationDestination(
          icon: Icon(Icons.people_outline_rounded),
          selectedIcon: Icon(Icons.people_rounded),
          label: 'Users',
        ),
        NavigationDestination(
          key: Key('admin-nav-offices'),
          icon: Icon(Icons.account_balance_outlined),
          selectedIcon: Icon(Icons.account_balance_rounded),
          label: 'Offices',
        ),
        NavigationDestination(
          icon: Icon(Icons.history_rounded),
          selectedIcon: Icon(Icons.history_rounded),
          label: 'Activity',
        ),
      ],
    };
  }

  void _selectRole(UserRole role) {
    _controller.setRole(role);
  }

  void _refresh(VoidCallback update) => update();

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  void _showServiceDetails(MunicipalService service) {
    final office = _responsibleOffice(service);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ServiceDetailsSheet(
        service: service,
        controller: _controller,
        onViewOfficeDirectory: office == null
            ? null
            : () {
                _officeSearchController.text = office.name;
                _controller.setOfficeSearchQuery(office.name);
                _controller.selectTab(2);
              },
        onShowDirections: office == null
            ? null
            : () {
                _controller.selectDirectionsOffice(office.id);
                _controller.selectTab(3);
              },
      ),
    );
  }

  MunicipalOffice? _responsibleOffice(MunicipalService service) {
    for (final office in _controller.offices) {
      if (office.name == service.office) return office;
    }
    return null;
  }

  void _replyToInquiry(ResidentInquiry inquiry) {
    final controller = TextEditingController(text: inquiry.response ?? '');
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reply to resident'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              inquiry.subject,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              inquiry.message,
              style: TextStyle(color: _mutedColor(dialogContext)),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Write a helpful response',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isEmpty) return;
              _controller.answerInquiry(inquiry, controller.text);
              Navigator.pop(dialogContext);
              _showSnack('Reply sent to ${inquiry.name}.');
            },
            child: const Text('Send reply'),
          ),
        ],
      ),
    ).then((_) => controller.dispose());
  }

  void _editService(MunicipalService service) {
    final description = TextEditingController(text: service.description);
    final requirements = TextEditingController(
      text: service.requirements.join('\n'),
    );
    final procedure = TextEditingController(text: service.procedure.join('\n'));
    final hours = TextEditingController(text: service.hours);
    final fee = TextEditingController(text: service.fee);
    final processingTime = TextEditingController(text: service.processingTime);
    final announcement = TextEditingController(
      text: service.announcement ?? '',
    );
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Update ${service.name}'),
        content: SizedBox(
          width: 460,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: description,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Summary'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: requirements,
                  minLines: 3,
                  maxLines: 5,
                  decoration: const InputDecoration(
                    labelText: 'Requirements (one per line)',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: procedure,
                  minLines: 3,
                  maxLines: 5,
                  decoration: const InputDecoration(
                    labelText: 'Procedure (one step per line)',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: hours,
                  decoration: const InputDecoration(labelText: 'Office hours'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: fee,
                  decoration: const InputDecoration(labelText: 'Fee note'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: processingTime,
                  decoration: const InputDecoration(
                    labelText: 'Processing-time note',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: announcement,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Service announcement (optional)',
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final saved = _controller.updateService(
                service: service,
                description: description.text,
                requirements: requirements.text,
                procedure: procedure.text,
                hours: hours.text,
                fee: fee.text,
                processingTime: processingTime.text,
                announcement: announcement.text,
              );
              if (!saved) return;
              Navigator.pop(dialogContext);
              _showSnack('Service information updated.');
            },
            child: const Text('Save changes'),
          ),
        ],
      ),
    ).then((_) {
      description.dispose();
      requirements.dispose();
      procedure.dispose();
      hours.dispose();
      fee.dispose();
      processingTime.dispose();
      announcement.dispose();
    });
  }

  void _addAnnouncement() {
    final title = TextEditingController();
    final message = TextEditingController();
    final office = TextEditingController(text: 'City Hall');
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Post an announcement'),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: title,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: message,
                  minLines: 3,
                  maxLines: 5,
                  decoration: const InputDecoration(labelText: 'Message'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: office,
                  decoration: const InputDecoration(labelText: 'Office'),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final saved = _controller.publishAnnouncement(
                title: title.text,
                message: message.text,
                office: office.text,
              );
              if (!saved) return;
              Navigator.pop(dialogContext);
              _showSnack('Announcement published.');
            },
            child: const Text('Publish'),
          ),
        ],
      ),
    ).then((_) {
      title.dispose();
      message.dispose();
      office.dispose();
    });
  }

  void _showAdminAction(String title, String detail) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(
          Icons.admin_panel_settings_outlined,
          color: _brandColor(context),
          size: 32,
        ),
        title: Text(title),
        content: Text(detail),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  void _addOffice() {
    showDialog<void>(
      context: context,
      builder: (_) => _OfficeEditorDialog(
        initialLocation: santiagoGovernmentCenter,
        initialHours: 'Sample only: weekdays, 8:00 AM–5:00 PM',
        onSave:
            ({
              required name,
              required location,
              required hours,
              required phone,
              required email,
            }) {
              final added = _controller.addOffice(
                name: name,
                location: location,
                hours: hours,
                phone: phone,
                email: email,
              );
              if (!added) {
                _showSnack('Enter an office name and location.');
                return false;
              }
              _showSnack('Office added to the prototype.');
              return true;
            },
      ),
    );
  }

  void _editOffice(MunicipalOffice office) {
    showDialog<void>(
      context: context,
      builder: (_) => _OfficeEditorDialog(
        office: office,
        initialLocation: office.location,
        initialHours: office.hours,
        onSave:
            ({
              required name,
              required location,
              required hours,
              required phone,
              required email,
            }) {
              final saved = _controller.updateOffice(
                office: office,
                location: location,
                hours: hours,
                phone: phone,
                email: email,
              );
              if (!saved) {
                _showSnack('Office location is required.');
                return false;
              }
              _showSnack('Office details updated.');
              return true;
            },
      ),
    );
  }

  void _addCategory() {
    final category = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add service category'),
        content: TextField(
          controller: category,
          decoration: const InputDecoration(labelText: 'Category name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (!_controller.addCategory(category.text)) return;
              Navigator.pop(dialogContext);
              _showSnack('Category added.');
            },
            child: const Text('Add category'),
          ),
        ],
      ),
    ).then((_) => category.dispose());
  }

  void _inviteStaff() {
    final name = TextEditingController();
    final office = TextEditingController(text: santiagoGovernmentCenter);
    var role = UserRole.staff.label;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add a user account'),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: role,
                decoration: const InputDecoration(labelText: 'Role'),
                items: UserRole.values
                    .map(
                      (userRole) => DropdownMenuItem(
                        value: userRole.label,
                        child: Text(userRole.label),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) role = value;
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: office,
                decoration: const InputDecoration(
                  labelText: 'Office or community',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (!_controller.addUser(
                name: name.text,
                role: role,
                office: office.text,
              )) {
                return;
              }
              Navigator.pop(dialogContext);
              _showSnack('User account added to the prototype.');
            },
            child: const Text('Add account'),
          ),
        ],
      ),
    ).then((_) {
      name.dispose();
      office.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) => LayoutBuilder(
        builder: (context, constraints) => _buildScaffold(constraints.maxWidth),
      ),
    );
  }

  Widget _buildScaffold(double screenWidth) {
    final useNavigationRail = screenWidth >= 840;
    final compactHeader = screenWidth < 600;
    final railDestinations = _destinations
        .map(
          (destination) => NavigationRailDestination(
            icon: destination.icon,
            selectedIcon: destination.selectedIcon,
            label: Text(destination.label),
          ),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        titleSpacing: compactHeader ? 12 : 20,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                'assets/brand/munifind_logo.png',
                width: compactHeader ? 30 : 42,
                height: compactHeader ? 30 : 42,
                fit: BoxFit.cover,
                semanticLabel: 'MuniFind logo',
              ),
            ),
            SizedBox(width: compactHeader ? 6 : 10),
            Flexible(
              child: Text(
                'MuniFind: Municipal Service Finder',
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: compactHeader ? 14 : 17,
                  letterSpacing: -0.3,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            key: const Key('theme-mode-toggle'),
            tooltip: widget.isDarkMode
                ? 'Switch to light mode'
                : 'Switch to dark mode',
            onPressed: widget.onThemeToggle,
            icon: Icon(
              widget.isDarkMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
          PopupMenuButton<UserRole>(
            tooltip: 'Switch user role',
            onSelected: _selectRole,
            itemBuilder: (context) => UserRole.values
                .map(
                  (role) => PopupMenuItem<UserRole>(
                    value: role,
                    child: Row(
                      children: [
                        Icon(role.icon, size: 19, color: _brandColor(context)),
                        const SizedBox(width: 10),
                        Text(role.label),
                        if (_role == role) ...[
                          const Spacer(),
                          Icon(
                            Icons.check,
                            size: 18,
                            color: _brandColor(context),
                          ),
                        ],
                      ],
                    ),
                  ),
                )
                .toList(),
            child: Container(
              margin: EdgeInsets.only(right: compactHeader ? 8 : 16),
              padding: EdgeInsets.symmetric(
                horizontal: compactHeader ? 8 : 12,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(_role.icon, size: 17, color: _brandColor(context)),
                  if (!compactHeader) ...[
                    const SizedBox(width: 7),
                    Text(
                      _role == UserRole.resident
                          ? 'Resident'
                          : _role == UserRole.staff
                          ? 'Staff'
                          : 'Admin',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                  const SizedBox(width: 3),
                  Icon(
                    Icons.expand_more,
                    size: 17,
                    color: _mutedColor(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: useNavigationRail
            ? Row(
                children: [
                  SizedBox(
                    width: 88,
                    child: NavigationRail(
                      selectedIndex: _selectedTab,
                      onDestinationSelected: _controller.selectTab,
                      extended: false,
                      labelType: NavigationRailLabelType.all,
                      minWidth: 80,
                      groupAlignment: -0.85,
                      backgroundColor: Theme.of(context).colorScheme.surface,
                      destinations: railDestinations,
                    ),
                  ),
                  const VerticalDivider(width: 1),
                  Expanded(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: screenWidth >= 1200 ? 1440 : 1120,
                        ),
                        child: _buildCurrentPage(),
                      ),
                    ),
                  ),
                ],
              )
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1120),
                  child: _buildCurrentPage(),
                ),
              ),
      ),
      bottomNavigationBar: useNavigationRail
          ? null
          : NavigationBar(
              selectedIndex: _selectedTab,
              onDestinationSelected: _controller.selectTab,
              destinations: _destinations,
            ),
    );
  }

  Widget _buildCurrentPage() {
    return switch (_role) {
      UserRole.resident => switch (_selectedTab) {
        0 => _residentHome(),
        1 => _residentServices(),
        2 => _residentOffices(),
        3 => _residentDirections(),
        _ => _residentUpdates(),
      },
      UserRole.staff => switch (_selectedTab) {
        0 => _staffOverview(),
        1 => _staffInquiries(),
        _ => _staffServices(),
      },
      UserRole.admin => switch (_selectedTab) {
        0 => _adminOverview(),
        1 => _adminUsers(),
        2 => _adminOffices(),
        _ => _adminActivity(),
      },
    };
  }
}

class _OfficeEditorDialog extends StatefulWidget {
  const _OfficeEditorDialog({
    this.office,
    required this.initialLocation,
    required this.initialHours,
    required this.onSave,
  });

  final MunicipalOffice? office;
  final String initialLocation;
  final String initialHours;
  final bool Function({
    required String name,
    required String location,
    required String hours,
    required String phone,
    required String email,
  })
  onSave;

  @override
  State<_OfficeEditorDialog> createState() => _OfficeEditorDialogState();
}

class _OfficeEditorDialogState extends State<_OfficeEditorDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _locationController;
  late final TextEditingController _hoursController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.office?.name ?? '');
    _locationController = TextEditingController(text: widget.initialLocation);
    _hoursController = TextEditingController(text: widget.initialHours);
    _phoneController = TextEditingController(text: widget.office?.phone ?? '');
    _emailController = TextEditingController(text: widget.office?.email ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _hoursController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.office != null;
    return AlertDialog(
      title: Text(editing ? 'Edit municipal office' : 'Add municipal office'),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (editing) ...[
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    widget.office!.name,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 10),
              ] else ...[
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Office name'),
                ),
                const SizedBox(height: 10),
              ],
              TextField(
                controller: _locationController,
                decoration: const InputDecoration(labelText: 'Location'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _hoursController,
                decoration: const InputDecoration(labelText: 'Sample hours'),
              ),
              const SizedBox(height: 10),
              TextField(
                key: const Key('office-phone-input'),
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone (optional)',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                key: const Key('office-email-input'),
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email (optional)',
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final saved = widget.onSave(
              name: _nameController.text,
              location: _locationController.text,
              hours: _hoursController.text,
              phone: _phoneController.text,
              email: _emailController.text,
            );
            if (saved) Navigator.pop(context);
          },
          child: Text(editing ? 'Save changes' : 'Add office'),
        ),
      ],
    );
  }
}

class _ServiceDetailsSheet extends StatelessWidget {
  const _ServiceDetailsSheet({
    required this.service,
    required this.controller,
    required this.onViewOfficeDirectory,
    required this.onShowDirections,
  });

  final MunicipalService service;
  final MuniFindController controller;
  final VoidCallback? onViewOfficeDirectory;
  final VoidCallback? onShowDirections;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final checkedCount = service.requirements
            .where((item) => controller.isRequirementChecked(service.id, item))
            .length;
        return DraggableScrollableSheet(
          initialChildSize: 0.92,
          minChildSize: 0.6,
          maxChildSize: 0.96,
          expand: false,
          builder: (context, scrollController) => Material(
            color: _surfaceColor(context),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
            clipBehavior: Clip.antiAlias,
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
              children: [
                Center(
                  child: Container(
                    width: 42,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCE3E9),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _Tag(label: service.category, color: _brandColor(context)),
                    const Spacer(),
                    IconButton(
                      tooltip: 'Close service details',
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                Text(
                  service.name,
                  style: Theme.of(context).textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Text(
                  service.description,
                  style: TextStyle(color: _mutedColor(context), height: 1.5),
                ),
                const SizedBox(height: 16),
                const _NoticeBanner(
                  message: 'Reminder: these requirements and steps are illustrative. Confirm current information with the responsible office before your visit.',
                ),
                const SizedBox(height: 18),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final requirementsCard = _requirementsCard(
                      context,
                      checkedCount,
                    );
                    final stepsCard = _stepsCard(context);
                    final officeCard = _responsibleOfficeCard(context);
                    final mainColumn = Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        requirementsCard,
                        const SizedBox(height: 16),
                        stepsCard,
                      ],
                    );
                    if (constraints.maxWidth >= 840) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 2, child: mainColumn),
                          const SizedBox(width: 20),
                          Expanded(child: officeCard),
                        ],
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        requirementsCard,
                        const SizedBox(height: 16),
                        stepsCard,
                        const SizedBox(height: 16),
                        officeCard,
                      ],
                    );
                  },
                ),
                if (service.announcement != null) ...[
                  const SizedBox(height: 16),
                  _NoticeBanner(message: service.announcement!),
                ],
                const SizedBox(height: 10),
                const _PrototypeDisclaimer(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _requirementsCard(BuildContext context, int checkedCount) {
    return _detailCard(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Requirements',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              Text(
                '${service.requirements.length} items · $checkedCount checked',
                key: Key('requirements-progress-${service.id}'),
                style: TextStyle(color: _mutedColor(context), fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 13),
          ...service.requirements.asMap().entries.map((entry) {
            final checked = controller.isRequirementChecked(
              service.id,
              entry.value,
            );
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Material(
                color: _brandColor(context)
                    .withValues(alpha: checked ? 0.13 : 0.07),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: _brandColor(context).withValues(alpha: 0.12),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 12,
                        backgroundColor: _brandColor(context)
                            .withValues(alpha: 0.12),
                        child: Text(
                          '${entry.key + 1}',
                          style: TextStyle(
                            color: _brandColor(context),
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          entry.value,
                          style: TextStyle(
                            color: checked
                                ? _mutedColor(context)
                                : _inkColor(context),
                            fontSize: 13,
                            decoration: checked
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                      ),
                      Checkbox(
                        key: Key(
                          'requirement-check-${service.id}-${entry.key}',
                        ),
                        value: checked,
                        onChanged: (_) => controller.toggleRequirement(
                          service.id,
                          entry.value,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _stepsCard(BuildContext context) {
    return _detailCard(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Steps',
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          ...service.procedure.asMap().entries.map(
            (entry) => _numberedStep(context, entry.key + 1, entry.value),
          ),
        ],
      ),
    );
  }

  Widget _responsibleOfficeCard(BuildContext context) {
    return _detailCard(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Responsible office',
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.apartment_outlined,
                color: _brandColor(context),
                size: 19,
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  service.office,
                  style: const TextStyle(fontSize: 14, height: 1.45),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const _InfoLine(
            icon: Icons.location_on_outlined,
            label: 'Location not yet verified',
          ),
          const SizedBox(height: 8),
          _InfoLine(
            icon: Icons.schedule_outlined,
            label: 'Processing time: ${service.processingTime}',
          ),
          const SizedBox(height: 14),
          OutlinedButton(
            key: Key('service-office-directory-${service.id}'),
            onPressed: onViewOfficeDirectory == null
                ? null
                : () {
                    Navigator.pop(context);
                    onViewOfficeDirectory!();
                  },
            child: const SizedBox(
              width: double.infinity,
              child: Center(child: Text('View office in directory')),
            ),
          ),
          const SizedBox(height: 8),
          FilledButton(
            key: Key('service-office-directions-${service.id}'),
            onPressed: onShowDirections == null
                ? null
                : () {
                    Navigator.pop(context);
                    onShowDirections!();
                  },
            child: const SizedBox(
              width: double.infinity,
              child: Center(child: Text('Show directions')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailCard(BuildContext context, Widget child) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surfaceColor(context),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: _borderColor(context)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }
}
