part of 'munifind_home.dart';

// Staff tools focus on handling resident questions and service content.
extension _StaffPages on _MuniFindHomeState {
  Widget _staffOverview() {
    final open = _controller.openInquiryCount;
    return _page(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageHeading(
            'Good morning, Jamie',
            'Sample dashboard with in-memory service and inquiry records.',
          ),
          const SizedBox(height: 20),
          _metricGrid([
            _MetricData(
              'Open inquiries',
              '$open',
              Icons.mark_email_unread_outlined,
              const Color(0xFFC47B2B),
              'Needs attention',
            ),
            _MetricData(
              'Services managed',
              '${_services.length}',
              Icons.description_outlined,
              _brandColor(context),
              'Sample service records',
            ),
            _MetricData(
              'Avg. response time',
              '—',
              Icons.schedule_outlined,
              const Color(0xFF5579BA),
              'No live timing data',
            ),
            _MetricData(
              'Resident rating',
              '—',
              Icons.star_outline_rounded,
              const Color(0xFFB77C32),
              'No feedback data',
            ),
          ]),
          const SizedBox(height: 26),
          _sectionHeader(
            'Priority inquiries',
            'View all',
            () => _refresh(() => _selectedTab = 1),
          ),
          const SizedBox(height: 12),
          ..._inquiries
              .take(2)
              .map(
                (inquiry) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _inquiryCard(inquiry),
                ),
              ),
          const SizedBox(height: 12),
          _sectionHeader(
            'Your service information',
            'Manage',
            () => _refresh(() => _selectedTab = 2),
          ),
          const SizedBox(height: 12),
          _serviceCard(_services[0], staffMode: true),
        ],
      ),
    );
  }

  Widget _staffInquiries() {
    return _page(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageHeading(
            'Resident inquiries',
            'Review concerns and respond with clear next steps.',
          ),
          const SizedBox(height: 20),
          _metricGrid([
            _MetricData(
              'All inquiries',
              '${_inquiries.length}',
              Icons.inbox_outlined,
              _brandColor(context),
              'Recent requests',
            ),
            _MetricData(
              'Need a reply',
              '${_controller.openInquiryCount}',
              Icons.mark_email_unread_outlined,
              const Color(0xFFC47B2B),
              'Open',
            ),
          ]),
          const SizedBox(height: 22),
          ..._inquiries.map(
            (inquiry) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _inquiryCard(inquiry),
            ),
          ),
        ],
      ),
    );
  }

  Widget _staffServices() {
    return _page(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageHeading(
            'Manage service information',
            'Keep procedures and requirements clear and up to date.',
          ),
          const SizedBox(height: 18),
          _notice(
            'Service edits and announcements stay in this in-memory prototype session.',
            Icons.info_outline_rounded,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _addAnnouncement,
              icon: const Icon(Icons.campaign_outlined),
              label: const Text('Post an announcement'),
            ),
          ),
          const SizedBox(height: 16),
          ..._services.map(
            (service) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _serviceCard(service, staffMode: true),
            ),
          ),
          OutlinedButton.icon(
            onPressed: () => _showAdminAction(
              'New service request',
              'In a live system, staff can propose new services for administrator review.',
            ),
            icon: const Icon(Icons.add),
            label: const Text('Request a new service'),
          ),
        ],
      ),
    );
  }
}
