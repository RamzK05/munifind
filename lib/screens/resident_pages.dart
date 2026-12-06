part of 'munifind_home.dart';

// Resident screens cover discovery, service details, and question tracking.
extension _ResidentPages on _MuniFindHomeState {
  Widget _residentHome() {
    return _page(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 4,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 17,
                color: _brandColor(context),
              ),
              Text(
                'Cabadbaran City',
                style: TextStyle(fontSize: 13, color: _mutedColor(context)),
              ),
              Text(
                'Agusan del Norte',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: _inkColor(context),
                ),
              ),
              Icon(Icons.expand_more, size: 18, color: _mutedColor(context)),
            ],
          ),
          const SizedBox(height: 16),
          _residentHero(),
          const SizedBox(height: 26),
          _sectionHeader(
            'Explore by category',
            'See all',
            () => _refresh(() => _selectedTab = 1),
          ),
          const SizedBox(height: 14),
          _categoryGrid(),
          const SizedBox(height: 26),
          _sectionHeader(
            'Popular services',
            'View all',
            () => _refresh(() => _selectedTab = 1),
          ),
          const SizedBox(height: 14),
          ..._services
              .take(3)
              .map(
                (service) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _serviceCard(service),
                ),
              ),
          const SizedBox(height: 10),
          ..._controller.announcements.map(
            (announcement) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _announcementCard(announcement),
            ),
          ),
          const _PrototypeDisclaimer(),
        ],
      ),
    );
  }

  Widget _residentHero() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [_navy, Color(0xFF244966)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          Positioned(
            top: 6,
            right: -14,
            child: IgnorePointer(
              child: CustomPaint(
                size: const Size(170, 150),
                painter: _MunicipalBuildingPainter(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        color: Color(0xFF9DE0D5),
                        size: 15,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'YOUR CITY, MADE SIMPLE',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          letterSpacing: 1.1,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Find the right municipal service,\noffice, and requirements.',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    height: 1.08,
                    letterSpacing: -0.6,
                  ),
                ),
                const SizedBox(height: 9),
                const Text(
                  'Search for what you need, check the documents to bring,\nand follow the steps.',
                  style: TextStyle(color: Color(0xFFD2DEE7), height: 1.45),
                ),
                const SizedBox(height: 20),
                TextField(
                  key: const Key('service-search'),
                  controller: _searchController,
                  onChanged: (value) => _refresh(() => _search = value),
                  onSubmitted: (_) => _refresh(() => _selectedTab = 1),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search services, permits, and more',
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: _brandColor(context),
                    ),
                    suffixIcon: IconButton(
                      tooltip: 'Search services',
                      onPressed: () => _refresh(() => _selectedTab = 1),
                      icon: Icon(
                        Icons.arrow_forward_rounded,
                        color: _brandColor(context),
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                    filled: true,
                    fillColor: Theme.of(context).colorScheme.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                InkWell(
                  key: const Key('open-concern-matcher'),
                  onTap: () => _refresh(() => _selectedTab = 4),
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.auto_awesome,
                          color: Color(0xFF9DE0D5),
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Not sure where to start? Describe your concern',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white70,
                          size: 14,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryGrid() {
    final items = [
      (
        title: 'Civil registry',
        icon: Icons.article_outlined,
        color: const Color(0xFF3977C5),
        category: 'Civil registry',
      ),
      (
        title: 'Taxes & payments',
        icon: Icons.receipt_long_outlined,
        color: const Color(0xFFB77C32),
        category: 'Taxes & payments',
      ),
      (
        title: 'Business',
        icon: Icons.storefront_outlined,
        color: const Color(0xFF258B70),
        category: 'Business',
      ),
      (
        title: 'Health',
        icon: Icons.health_and_safety_outlined,
        color: const Color(0xFFC35E69),
        category: 'Health',
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900
            ? 4
            : constraints.maxWidth >= 620
            ? 3
            : 2;
        const spacing = 12.0;
        final width =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: items.map((item) {
            return SizedBox(
              width: width,
              child: InkWell(
                onTap: () {
                  _refresh(() {
                    _category = item.category;
                    _selectedTab = 1;
                  });
                },
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: _surfaceColor(context),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: _borderColor(context)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: item.color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(item.icon, color: item.color, size: 20),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        size: 18,
                        color: _mutedColor(context),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _residentServices() {
    return _page(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageHeading(
            'Municipal services',
            'Explore services, requirements, and procedures.',
          ),
          const SizedBox(height: 20),
          TextField(
            key: const Key('services-search'),
            controller: _searchController,
            onChanged: (value) => _refresh(() => _search = value),
            decoration: const InputDecoration(
              hintText: 'Search services',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categories.map((category) {
                final selected = _category == category;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: selected,
                    onSelected: (_) => _refresh(() => _category = category),
                    selectedColor: _brandColor(context).withValues(alpha: 0.14),
                    side: BorderSide(
                      color: selected
                          ? _brandColor(context).withValues(alpha: 0.4)
                          : _borderColor(context),
                    ),
                    labelStyle: TextStyle(
                      color: selected
                          ? _brandColor(context)
                          : _inkColor(context),
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                    showCheckmark: false,
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          if (_visibleServices.isEmpty)
            _emptyState(
              Icons.search_off_rounded,
              'No services found',
              'Try another search or choose a different category.',
            )
          else
            ..._visibleServices.map(
              (service) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _serviceCard(service),
              ),
            ),
        ],
      ),
    );
  }

  Widget _residentOffices() {
    final offices = _controller.visibleOffices;
    return _page(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageHeading(
            'Municipal offices',
            'Find office locations, hours, and available contact details.',
          ),
          const SizedBox(height: 16),
          const _NoticeBanner(
            message: 'Locations and hours are sample information. Administrator-entered contact details should be verified before use.',
          ),
          const SizedBox(height: 16),
          TextField(
            key: const Key('office-directory-search'),
            controller: _officeSearchController,
            onChanged: _controller.setOfficeSearchQuery,
            decoration: const InputDecoration(
              hintText: 'Search offices or contact details',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 16),
          if (offices.isEmpty)
            _emptyState(
              Icons.search_off_rounded,
              'No offices found',
              'Try another office name, location, or contact detail.',
            )
          else
            ...offices.map(
              (office) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _officeDirectoryCard(office),
              ),
            ),
          _PrototypeDisclaimer(),
        ],
      ),
    );
  }

  Widget _officeDirectoryCard(MunicipalOffice office) {
    final serviceCount = _services
        .where((service) => service.office == office.name)
        .length;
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
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  office.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              _Tag(
                label: '$serviceCount services',
                color: _brandColor(context),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _InfoLine(icon: Icons.location_on_outlined, label: office.location),
          const SizedBox(height: 7),
          _InfoLine(icon: Icons.schedule_outlined, label: office.hours),
          const SizedBox(height: 7),
          _InfoLine(
            icon: Icons.call_outlined,
            label: office.phone == null
                ? 'Phone contact not provided'
                : 'Phone: ${office.phone}',
          ),
          const SizedBox(height: 7),
          _InfoLine(
            icon: Icons.email_outlined,
            label: office.email == null
                ? 'Email contact not provided'
                : 'Email: ${office.email}',
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: OutlinedButton.icon(
              key: Key('office-directions-${office.id}'),
              onPressed: () {
                _controller.selectDirectionsOffice(office.id);
                _controller.selectTab(3);
              },
              icon: const Icon(Icons.directions_outlined, size: 17),
              label: const Text('View sample directions'),
            ),
          ),
        ],
      ),
    );
  }

  MunicipalOffice get _selectedDirectionsOffice {
    final selectedId = _controller.selectedDirectionsOfficeId;
    for (final office in _controller.offices) {
      if (office.id == selectedId) return office;
    }
    return _controller.offices.first;
  }

  Widget _residentDirections() {
    final office = _selectedDirectionsOffice;
    return _page(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageHeading(
            'How to Get Assistance',
            'Choose an office to see its sample location and how to get there.',
          ),
          const SizedBox(height: 16),
          const _NoticeBanner(
            message: 'This floor plan is illustrative only and is not a verified municipal floor plan. Office names and areas shown are sample assignments.',
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final plan = _directionsPlan(office);
              final details = _directionsDetails(office);
              if (constraints.maxWidth >= 760) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: plan),
                    const SizedBox(width: 16),
                    Expanded(child: details),
                  ],
                );
              }
              return Column(
                children: [plan, const SizedBox(height: 16), details],
              );
            },
          ),
          const _PrototypeDisclaimer(),
        ],
      ),
    );
  }

  Widget _directionsPlan(MunicipalOffice office) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surfaceColor(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _borderColor(context)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C17324D),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Ground floor',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                ),
              ),
              Text(
                '(example layout)',
                style: TextStyle(color: _mutedColor(context), fontSize: 12),
              ),
              const SizedBox(width: 8),
              const _Tag(label: 'Illustrative', color: Color(0xFFB77C32)),
            ],
          ),
          const SizedBox(height: 12),
          OfficeDirectionsMap(
            offices: _controller.offices,
            selectedOfficeId: office.id,
            onOfficeSelected: (selected) =>
                _controller.selectDirectionsOffice(selected.id),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 14,
            runSpacing: 8,
            children: const [
              _MapLegendItem(
                color: Color(0xFF142F54),
                label: 'Entrance',
                isDot: true,
              ),
              _MapLegendItem(
                color: Color(0xFF0878B9),
                label: 'Selected office',
                isDot: true,
              ),
              _MapLegendItem(
                color: Color(0xFF0878B9),
                label: 'Walking route (example only)',
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Tap an area on the map or choose an office from the list.',
                  style: TextStyle(color: _mutedColor(context), fontSize: 11),
                ),
              ),
              OutlinedButton.icon(
                key: const Key('reset-directions'),
                onPressed: _controller.resetDirections,
                icon: const Icon(Icons.refresh_rounded, size: 16),
                label: const Text('Reset route'),
                style: OutlinedButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _directionsDetails(MunicipalOffice office) {
    final officeServices = _services
        .where((service) => service.office == office.name)
        .toList();
    final sampleRoomNumber =
        _controller.offices.indexWhere((item) => item.id == office.id) + 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Office',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          key: const Key('directions-office-selector'),
          initialValue: office.id,
          isExpanded: true,
          decoration: const InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          items: _controller.offices
              .map(
                (item) => DropdownMenuItem(
                  value: item.id,
                  child: Text(item.name, overflow: TextOverflow.ellipsis),
                ),
              )
              .toList(),
          onChanged: (id) {
            if (id != null) _controller.selectDirectionsOffice(id);
          },
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: _surfaceColor(context),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: _borderColor(context)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0C17324D),
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: _navy,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _brandColor(context).withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.apartment_outlined,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            office.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Sample Room $sampleRoomNumber',
                            style: TextStyle(
                              color: Color(0xFFD3DFE8),
                              fontSize: 11,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      officeServices.isEmpty
                          ? 'Office information and service details can be confirmed at the front desk.'
                          : 'Services: ${officeServices.map((service) => service.name).join(', ')}',
                      style: TextStyle(
                        color: _mutedColor(context),
                        fontSize: 12,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'How to get there',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 10),
                    _directionStep(
                      1,
                      'Enter through the main entrance and walk into the lobby.',
                    ),
                    _directionStep(
                      2,
                      'Follow the blue sample route to the highlighted office area.',
                    ),
                    _directionStep(
                      3,
                      'Ask the information desk to confirm the actual counter.',
                    ),
                    const SizedBox(height: 12),
                    _InfoLine(
                      icon: Icons.location_on_outlined,
                      label: office.location,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _surfaceColor(context),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _borderColor(context)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Need more help?',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                  color: _inkColor(context),
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Ask at the front desk or information area when you arrive. Staff can point you to the right office.',
                style: TextStyle(
                  color: _mutedColor(context),
                  fontSize: 12,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _directionStep(int number, String instruction) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 11,
            backgroundColor: _brandColor(context),
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
            child: Text(
              '$number',
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              instruction,
              style: const TextStyle(fontSize: 12, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _residentAsk() {
    return _page(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageHeading(
            'How can we help?',
            'Tell us what’s going on. We’ll point you to the right city service.',
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: _brandColor(context).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFD7ECE8)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.auto_awesome, color: _brandColor(context)),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Concern matching gives you a helpful starting point. '
                    'You can review the suggested services before contacting an office.',
                    style: TextStyle(
                      color: _inkColor(context),
                      height: 1.45,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            key: const Key('concern-input'),
            controller: _concernController,
            minLines: 4,
            maxLines: 6,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              hintText: 'For example: “A water pipe is leaking near my home…”',
              alignLabelWithHint: true,
              contentPadding: EdgeInsets.all(16),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              key: const Key('find-matches'),
              onPressed: _findMatches,
              icon: const Icon(Icons.auto_awesome, size: 19),
              label: const Text('Find my service'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ),
          const SizedBox(height: 24),
          if (_matches.isNotEmpty) ...[
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Recommended for you',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                ),
                _Tag(
                  label: 'Based on your concern',
                  color: _brandColor(context),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Your description: “$_lastConcern”',
              style: TextStyle(color: _mutedColor(context), fontSize: 13),
            ),
            const SizedBox(height: 14),
            ..._controller.concernMatches.map(
              (match) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _serviceCard(
                  match.service,
                  showAskButton: true,
                  matchedTerms: match.matchedTerms,
                ),
              ),
            ),
          ] else
            _emptyState(
              Icons.lightbulb_outline_rounded,
              'Helpful matches start here',
              'Describe your concern above to see relevant services and next steps.',
            ),
          const SizedBox(height: 20),
          const _PrivacyNote(),
        ],
      ),
    );
  }

  Widget _residentUpdates() {
    final residentInquiries = _inquiries
        .where((item) => item.name == 'Alex Morgan')
        .toList();
    return _page(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageHeading(
            'Your updates',
            'Questions you have sent to municipal offices.',
          ),
          const SizedBox(height: 20),
          ..._controller.announcements.map(
            (announcement) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _announcementCard(announcement),
            ),
          ),
          const _PrototypeDisclaimer(),
          const SizedBox(height: 24),
          _sectionTitle(context, 'Your questions'),
          const SizedBox(height: 12),
          if (residentInquiries.isEmpty)
            _emptyState(
              Icons.mark_email_read_outlined,
              'No questions yet',
              'Questions you send to an office will appear here.',
            )
          else
            ...residentInquiries.map(
              (inquiry) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _inquiryCard(inquiry, isResident: true),
              ),
            ),
        ],
      ),
    );
  }
}

class _MunicipalBuildingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()
      ..color = Colors.white.withValues(alpha: 0.1)
      ..style = PaintingStyle.fill;
    final line = Paint()
      ..color = Colors.white.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final roof = Path()
      ..moveTo(size.width * 0.08, size.height * 0.39)
      ..lineTo(size.width * 0.5, size.height * 0.12)
      ..lineTo(size.width * 0.92, size.height * 0.39)
      ..close();
    canvas.drawPath(roof, fill);
    canvas.drawPath(roof, line);

    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.18,
        size.height * 0.41,
        size.width * 0.64,
        size.height * 0.38,
      ),
      const Radius.circular(4),
    );
    canvas.drawRRect(body, fill);
    canvas.drawRRect(body, line);

    for (var index = 0; index < 4; index++) {
      final x = size.width * (0.28 + index * 0.15);
      canvas.drawLine(
        Offset(x, size.height * 0.45),
        Offset(x, size.height * 0.75),
        line,
      );
    }

    canvas.drawLine(
      Offset(size.width * 0.13, size.height * 0.83),
      Offset(size.width * 0.87, size.height * 0.83),
      line,
    );
    canvas.drawLine(
      Offset(size.width * 0.2, size.height * 0.9),
      Offset(size.width * 0.8, size.height * 0.9),
      line,
    );
  }

  @override
  bool shouldRepaint(covariant _MunicipalBuildingPainter oldDelegate) => false;
}
