part of 'munifind_home.dart';

// Shared screen components keep layout and interaction patterns consistent.
extension _SharedPages on _MuniFindHomeState {
  Widget _page(Widget child) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth < 400
            ? 16.0
            : constraints.maxWidth >= 1000
            ? 32.0
            : 22.0;
        return SingleChildScrollView(
          key: PageStorageKey<String>('munifind-$_role-$_selectedTab'),
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            20,
            horizontalPadding,
            32,
          ),
          child: child,
        );
      },
    );
  }

  Widget _pageHeading(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.4),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: TextStyle(color: _mutedColor(context), height: 1.45),
        ),
      ],
    );
  }

  Widget _sectionHeader(String title, String action, VoidCallback onTap) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
          ),
        ),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 8),
          ),
          child: Row(
            children: [
              Text(
                action,
                style: TextStyle(
                  color: _brandColor(context),
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: 3),
              Icon(
                Icons.arrow_forward_rounded,
                color: _brandColor(context),
                size: 15,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _serviceCard(
    MunicipalService service, {
    bool staffMode = false,
    bool showAskButton = false,
    List<String> matchedTerms = const [],
  }) {
    return Material(
      color: _surfaceColor(context),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: staffMode ? null : () => _showServiceDetails(service),
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: _borderColor(context)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ServiceIcon(service: service),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          service.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          service.category,
                          style: TextStyle(
                            color: _brandColor(context),
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (staffMode)
                    IconButton(
                      tooltip: 'Edit service information',
                      onPressed: () => _editService(service),
                      icon: Icon(
                        Icons.edit_outlined,
                        color: _brandColor(context),
                        size: 20,
                      ),
                      visualDensity: VisualDensity.compact,
                    )
                  else
                    Icon(
                      Icons.chevron_right_rounded,
                      color: _mutedColor(context),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                service.description,
                style: TextStyle(
                  color: _mutedColor(context),
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 11),
              _InfoLine(icon: Icons.apartment_outlined, label: service.office),
              _InfoLine(
                icon: Icons.location_on_outlined,
                label: service.location,
              ),
              if (service.announcement != null) ...[
                const SizedBox(height: 10),
                _NoticeBanner(message: service.announcement!),
              ],
              if (matchedTerms.isNotEmpty) ...[
                const SizedBox(height: 10),
                const Text(
                  'Matched terms',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: matchedTerms
                      .map(
                        (term) =>
                            _Tag(label: term, color: _brandColor(context)),
                      )
                      .toList(),
                ),
              ],
              if (showAskButton) ...[
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _sendInquiry(service),
                    icon: const Icon(Icons.send_outlined, size: 17),
                    label: const Text('Send a question to this office'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _brandColor(context),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _inquiryCard(ResidentInquiry inquiry, {bool isResident = false}) {
    final statusColor = inquiry.status == 'Answered'
        ? _brandColor(context)
        : inquiry.status == 'In progress'
        ? const Color(0xFF5579BA)
        : const Color(0xFFC47B2B);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surfaceColor(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _borderColor(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  inquiry.subject,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
              _Tag(label: inquiry.status, color: statusColor),
            ],
          ),
          const SizedBox(height: 7),
          Text(
            isResident
                ? '${inquiry.service} · ${inquiry.date}'
                : '${inquiry.name} · ${inquiry.service} · ${inquiry.date}',
            style: TextStyle(color: _mutedColor(context), fontSize: 12),
          ),
          if (inquiry.office.isNotEmpty) ...[
            const SizedBox(height: 8),
            _InfoLine(icon: Icons.apartment_outlined, label: inquiry.office),
          ],
          const SizedBox(height: 11),
          Text(
            inquiry.message,
            style: const TextStyle(fontSize: 13, height: 1.45),
          ),
          if (inquiry.response != null) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Office response',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    inquiry.response!,
                    style: TextStyle(
                      color: _mutedColor(context),
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (!isResident) ...[
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonalIcon(
                onPressed: () => _replyToInquiry(inquiry),
                icon: Icon(
                  inquiry.status == 'Answered'
                      ? Icons.edit_outlined
                      : Icons.reply_rounded,
                  size: 17,
                ),
                label: Text(
                  inquiry.status == 'Answered'
                      ? 'Edit response'
                      : 'Review & respond',
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _announcementCard(MuniAnnouncement announcement) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _borderColor(context)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.campaign_outlined,
            color: Theme.of(context).colorScheme.secondary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  announcement.title,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 5),
                Text(
                  announcement.message,
                  style: TextStyle(
                    color: _mutedColor(context),
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  '${announcement.office} · ${announcement.postedAt}',
                  style: TextStyle(color: _mutedColor(context), fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _metricGrid(List<_MetricData> metrics) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth < 390
            ? 1
            : constraints.maxWidth >= 1000
            ? 4
            : 2;
        const spacing = 12.0;
        final width =
            (constraints.maxWidth - (spacing * (columns - 1))) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: metrics.map((metric) {
            return SizedBox(
              width: width,
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: _surfaceColor(context),
                  borderRadius: BorderRadius.circular(17),
                  border: Border.all(color: _borderColor(context)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: metric.color.withValues(alpha: 0.11),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            metric.icon,
                            color: metric.color,
                            size: 18,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.more_horiz,
                          color: _mutedColor(context),
                          size: 19,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      metric.value,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      metric.label,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      metric.detail,
                      style: TextStyle(
                        color: _mutedColor(context),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _healthCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surfaceColor(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _borderColor(context)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                color: _brandColor(context),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Sample dashboard indicators',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              const _Tag(label: 'Demo only', color: Color(0xFFC47B2B)),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              _healthItem('Data backup', 'Not connected'),
              _healthItem('Security monitoring', 'Not connected'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _healthItem(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(color: _mutedColor(context), fontSize: 11),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _userCard(UserAccount user) {
    final isResident = user.role == UserRole.resident.label;
    final roleOptions = UserRole.values.map((role) => role.label).toList();
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surfaceColor(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _borderColor(context)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: _brandColor(context).withValues(alpha: 0.13),
            foregroundColor: _brandColor(context),
            child: Icon(
              isResident ? Icons.person_outline : Icons.support_agent,
              size: 19,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${user.role} · ${user.office}',
                  style: TextStyle(color: _mutedColor(context), fontSize: 11),
                ),
              ],
            ),
          ),
          _Tag(
            label: user.isActive ? 'Active' : 'Suspended',
            color: user.isActive
                ? _brandColor(context)
                : const Color(0xFFC47B2B),
          ),
          PopupMenuButton<String>(
            tooltip: 'Account actions',
            onSelected: (action) {
              if (action == 'toggle-status') {
                _controller.toggleUserStatus(user);
              } else {
                _controller.setUserRole(user, action);
              }
            },
            itemBuilder: (context) => [
              ...roleOptions.map(
                (role) =>
                    PopupMenuItem(value: role, child: Text('Set role: $role')),
              ),
              PopupMenuItem(
                value: 'toggle-status',
                child: Text(
                  user.isActive ? 'Suspend account' : 'Activate account',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _officeCard(MunicipalOffice office, {VoidCallback? onEdit}) {
    final serviceCount = _services
        .where((service) => service.office == office.name)
        .length;
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: _surfaceColor(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _borderColor(context)),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: _brandColor(context).withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              Icons.account_balance_outlined,
              color: _brandColor(context),
              size: 21,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  office.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  office.location,
                  style: TextStyle(color: _mutedColor(context), fontSize: 11),
                ),
                const SizedBox(height: 3),
                Text(
                  '$serviceCount listed services · ${office.hours}',
                  style: TextStyle(color: _mutedColor(context), fontSize: 10),
                ),
              ],
            ),
          ),
          if (onEdit != null)
            IconButton(
              key: Key('edit-office-${office.id}'),
              tooltip: 'Edit office details',
              onPressed: onEdit,
              icon: const Icon(Icons.edit_outlined),
            )
          else
            Icon(Icons.chevron_right_rounded, color: _mutedColor(context)),
        ],
      ),
    );
  }

  Widget _activityTile(
    IconData icon,
    String title,
    String detail,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: _borderColor(context))),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 19),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  detail,
                  style: TextStyle(color: _mutedColor(context), fontSize: 11),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: _mutedColor(context),
            size: 19,
          ),
        ],
      ),
    );
  }

  Widget _notice(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: _brandColor(context).withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: _brandColor(context), size: 19),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: _inkColor(context),
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState(IconData icon, String title, String detail) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _surfaceColor(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _borderColor(context)),
      ),
      child: Column(
        children: [
          Icon(icon, color: _brandColor(context), size: 30),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 5),
          Text(
            detail,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _mutedColor(context),
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
