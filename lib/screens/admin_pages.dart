part of 'munifind_home.dart';

// Admin screens summarize system health, accounts, offices, and activity.
extension _AdminPages on _MuniFindHomeState {
  Widget _adminOverview() {
    return _page(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageHeading(
            'System overview',
            'Sample data only — no live accounts, logs, or security monitoring.',
          ),
          const SizedBox(height: 20),
          _metricGrid([
            _MetricData(
              'Active residents',
              '${_controller.users.where((user) => user.isActive && user.role == UserRole.resident.label).length}',
              Icons.people_outline_rounded,
              _brandColor(context),
              'Sample account records',
            ),
            _MetricData(
              'Municipal staff',
              '${_controller.users.where((user) => user.isActive && user.role == UserRole.staff.label).length}',
              Icons.support_agent,
              const Color(0xFF5579BA),
              'Sample account records',
            ),
            _MetricData(
              'Published services',
              '${_services.length}',
              Icons.description_outlined,
              const Color(0xFF8A65B5),
              'All categories',
            ),
            _MetricData(
              'Open inquiries',
              '${_controller.openInquiryCount}',
              Icons.mark_email_unread_outlined,
              const Color(0xFFC47B2B),
              'Needs attention',
            ),
          ]),
          const SizedBox(height: 26),
          _sectionTitle(context, 'System health'),
          const SizedBox(height: 12),
          _healthCard(),
          const SizedBox(height: 26),
          _sectionHeader(
            'Recent activity',
            'View log',
            () => _refresh(() => _selectedTab = 3),
          ),
          const SizedBox(height: 12),
          ..._controller.activity
              .take(3)
              .map(
                (entry) => _activityTile(
                  Icons.history_rounded,
                  entry.title,
                  '${entry.detail} · ${entry.time}',
                  _brandColor(context),
                ),
              ),
        ],
      ),
    );
  }

  Widget _adminUsers() {
    return _page(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageHeading(
            'User accounts',
            'Activate or suspend sample accounts and change their roles.',
          ),
          const SizedBox(height: 20),
          _metricGrid([
            _MetricData(
              'Residents',
              '${_controller.users.where((user) => user.role == UserRole.resident.label).length}',
              Icons.people_outline,
              _brandColor(context),
              'Sample records',
            ),
            _MetricData(
              'Staff',
              '${_controller.users.where((user) => user.role == UserRole.staff.label).length}',
              Icons.support_agent,
              const Color(0xFF5579BA),
              'Sample records',
            ),
          ]),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _inviteStaff,
              icon: const Icon(Icons.person_add_alt_1),
              label: const Text('Add user account'),
            ),
          ),
          const SizedBox(height: 18),
          ..._controller.users.map(
            (user) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _userCard(user),
            ),
          ),
        ],
      ),
    );
  }

  Widget _adminOffices() {
    return _page(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageHeading(
            'Offices & categories',
            'Organize municipal services so residents can find the right team.',
          ),
          const SizedBox(height: 20),
          _sectionHeader('Municipal offices', 'Add office', _addOffice),
          const SizedBox(height: 12),
          ..._controller.offices.map(
            (office) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _officeCard(office, onEdit: () => _editOffice(office)),
            ),
          ),
          const SizedBox(height: 22),
          _sectionHeader('Service categories', 'Add category', _addCategory),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _categories
                .skip(1)
                .map(
                  (category) => Chip(
                    avatar: Icon(
                      Icons.folder_outlined,
                      size: 16,
                      color: _brandColor(context),
                    ),
                    label: Text(category),
                    backgroundColor: _surfaceColor(context),
                    side: BorderSide(color: _borderColor(context)),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _adminActivity() {
    return _page(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageHeading(
            'System activity',
            'In-memory audit trail for actions taken in this prototype session.',
          ),
          const SizedBox(height: 20),
          _notice(
            'New prototype actions appear at the top of this audit log.',
            Icons.info_outline_rounded,
          ),
          const SizedBox(height: 14),
          ..._controller.activity.map(
            (entry) => _activityTile(
              Icons.history_rounded,
              entry.title,
              '${entry.detail} · ${entry.time}',
              _brandColor(context),
            ),
          ),
        ],
      ),
    );
  }
}
