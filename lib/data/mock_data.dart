import 'package:flutter/material.dart';

import '../models/municipal_service.dart';
import '../models/resident_inquiry.dart';
import '../models/user_role.dart';

const cabadbaranGovernmentCenter =
    'Peoples Government Center, Brgy. 9, Cabadbaran City, Agusan del Norte';
const _sampleHours = 'Sample only: weekdays, 8:00 AM–5:00 PM';
const _sampleFee = 'Placeholder — verify with the official Citizen’s Charter';
const _sampleProcessing =
    'Placeholder estimate — confirm with the responsible office';

MunicipalService _service({
  required String id,
  required String name,
  required String category,
  required String description,
  required String office,
  required IconData icon,
  required Color color,
  required List<String> requirements,
  required List<String> procedure,
  required List<String> keywords,
  String? location,
  String? fee,
  String? processingTime,
  String? announcement,
}) {
  return MunicipalService(
    id: id,
    name: name,
    category: category,
    description: description,
    office: office,
    location: location ?? cabadbaranGovernmentCenter,
    hours: _sampleHours,
    fee: fee ?? _sampleFee,
    processingTime: processingTime ?? _sampleProcessing,
    icon: icon,
    color: color,
    requirements: requirements,
    procedure: procedure,
    keywords: keywords,
    announcement: announcement,
  );
}

/// All local listings are demonstration records, not official requirements.
List<MunicipalService> createMockServices() => [
  _service(
    id: 'lcr-birth-record',
    name: 'Birth certificate and registration',
    category: 'Civil registry',
    description: 'Guidance for birth registration and certified birth records.',
    office: 'Office of the Local Civil Registrar (LCR)',
    icon: Icons.child_friendly_outlined,
    color: const Color(0xFF3977C5),
    requirements: [
      'Sample checklist: valid identification',
      'Record details such as full name and date of birth',
      'Supporting documents may be required',
    ],
    procedure: [
      'Confirm whether you need a registration or certified copy.',
      'Prepare the relevant record details and supporting documents.',
      'Visit or contact the LCR to verify current requirements.',
    ],
    keywords: [
      'birth certificate',
      'birth record',
      'birth registration',
      'certificate of live birth',
      'newborn',
      'local civil registrar',
      'lcr',
    ],
  ),
  _service(
    id: 'lcr-marriage-record',
    name: 'Marriage certificate and registration',
    category: 'Civil registry',
    description: 'Guidance for marriage registration and certified records.',
    office: 'Office of the Local Civil Registrar (LCR)',
    icon: Icons.favorite_border_rounded,
    color: const Color(0xFFC35E69),
    requirements: [
      'Sample checklist: valid identification',
      'Marriage record details',
    ],
    procedure: [
      'Confirm if you need marriage registration or a certified copy.',
      'Provide the names and date shown on the record.',
      'Ask the LCR to confirm current forms and supporting documents.',
    ],
    keywords: [
      'marriage certificate',
      'marriage record',
      'marriage registration',
    ],
  ),
  _service(
    id: 'lcr-death-record',
    name: 'Death certificate and registration',
    category: 'Civil registry',
    description: 'Guidance for death registration and certified records.',
    office: 'Office of the Local Civil Registrar (LCR)',
    icon: Icons.article_outlined,
    color: const Color(0xFF5C7D8D),
    requirements: [
      'Sample checklist: valid identification',
      'Death record details',
    ],
    procedure: [
      'Contact the LCR to identify the correct record request.',
      'Provide the name and date shown on the record.',
      'Verify the current requirements before visiting.',
    ],
    keywords: ['death certificate', 'death record', 'death registration'],
  ),
  _service(
    id: 'bplo-new-permit',
    name: 'New business permit',
    category: 'Business',
    description: 'Starting-point guidance for a new city business permit.',
    office: 'Business Permits & Licensing Office (BPLO)',
    icon: Icons.storefront_outlined,
    color: const Color(0xFF258B70),
    requirements: [
      'Sample checklist: business name and location',
      'Valid identification',
      'Supporting clearances may apply',
    ],
    procedure: [
      'Confirm the business type and application route with BPLO.',
      'Gather the current application forms and supporting documents.',
      'Submit the application and verify assessment and payment steps.',
    ],
    keywords: ['business permit', 'new business', 'business license', 'bplo'],
  ),
  _service(
    id: 'bplo-renewal',
    name: 'Business permit renewal',
    category: 'Business',
    description: 'Renewal guidance for an existing business permit.',
    office: 'Business Permits & Licensing Office (BPLO)',
    icon: Icons.autorenew_rounded,
    color: const Color(0xFF258B70),
    requirements: [
      'Sample checklist: previous permit',
      'Business details',
      'Current supporting clearances',
    ],
    procedure: [
      'Check the applicable renewal period with BPLO.',
      'Confirm current renewal forms and required clearances.',
      'Complete assessment and payment steps at the assigned offices.',
    ],
    keywords: ['business permit renewal', 'renew permit', 'renewal', 'bplo'],
  ),
  _service(
    id: 'treasurer-rpt',
    name: 'Real property tax payment',
    category: 'Taxes & payments',
    description: 'Guidance for real property tax (RPT) assessment and payment.',
    office: 'Office of the City Treasurer',
    icon: Icons.receipt_long_outlined,
    color: const Color(0xFFB77C32),
    requirements: [
      'Sample checklist: tax declaration or property reference',
      'Owner identification',
    ],
    procedure: [
      'Confirm the property reference and amount due with the Treasurer.',
      'Ask about applicable discounts, penalties, and payment channels.',
      'Keep the official receipt after payment.',
    ],
    keywords: [
      'property tax',
      'real property tax',
      'rpt',
      'land tax',
      'tax payment',
    ],
  ),
  _service(
    id: 'treasurer-business-tax',
    name: 'Business tax payment',
    category: 'Taxes & payments',
    description: 'Business tax assessment and payment guidance.',
    office: 'Office of the City Treasurer',
    icon: Icons.payments_outlined,
    color: const Color(0xFFB77C32),
    requirements: [
      'Sample checklist: business permit or assessment reference',
      'Business details',
    ],
    procedure: [
      'Request an assessment from the responsible city office.',
      'Confirm payment methods and due dates with the Treasurer.',
      'Retain the official receipt for your records.',
    ],
    keywords: [
      'business tax',
      'tax payment',
      'business assessment',
      'city treasurer',
    ],
  ),
  _service(
    id: 'treasurer-cedula',
    name: 'Community Tax Certificate (Cedula)',
    category: 'Taxes & payments',
    description: 'Information about applying for a community tax certificate.',
    office: 'Office of the City Treasurer',
    icon: Icons.badge_outlined,
    color: const Color(0xFFB77C32),
    requirements: [
      'Sample checklist: valid identification',
      'Personal details for assessment',
    ],
    procedure: [
      'Ask the Treasurer what identification and details are needed.',
      'Complete the application and assessment at the office.',
      'Pay the assessed amount and keep your certificate.',
    ],
    keywords: [
      'cedula',
      'community tax certificate',
      'ctc',
      'residence certificate',
      'community tax',
    ],
  ),
  _service(
    id: 'treasurer-clearance',
    name: 'Local tax clearance',
    category: 'Taxes & payments',
    description: 'Starting-point guidance for local tax clearance requests.',
    office: 'Office of the City Treasurer',
    icon: Icons.verified_outlined,
    color: const Color(0xFFB77C32),
    requirements: [
      'Sample checklist: valid identification',
      'Purpose of clearance',
      'Relevant account or property details',
    ],
    procedure: [
      'Confirm the type of clearance required for your purpose.',
      'Settle or verify any applicable local account obligations.',
      'Ask the Treasurer about release and pickup instructions.',
    ],
    keywords: ['local clearance', 'tax clearance', 'clearance certificate'],
  ),
  _service(
    id: 'assessor-tax-declaration',
    name: 'Tax declaration copy or update',
    category: 'Property',
    description: 'Property tax declaration inquiries and record guidance.',
    office: 'Office of the City Assessor',
    icon: Icons.home_work_outlined,
    color: const Color(0xFF8A65B5),
    requirements: [
      'Sample checklist: property location or identification',
      'Owner or authorized representative details',
    ],
    procedure: [
      'Provide the property location and any available reference number.',
      'Ask which documents are needed for a copy or update.',
      'Verify assessment and release timelines with the Assessor.',
    ],
    keywords: [
      'tax declaration',
      'property declaration',
      'assessor',
      'property record',
    ],
  ),
  _service(
    id: 'assessor-assessment',
    name: 'Real property assessment inquiry',
    category: 'Property',
    description: 'Questions about property assessment and valuation records.',
    office: 'Office of the City Assessor',
    icon: Icons.manage_search_outlined,
    color: const Color(0xFF8A65B5),
    requirements: [
      'Sample checklist: property location',
      'Assessment or tax declaration reference if available',
    ],
    procedure: [
      'Share the property location and your assessment question.',
      'Ask the Assessor to explain the applicable records and review process.',
      'Confirm any filing requirements before submitting a request.',
    ],
    keywords: [
      'property assessment',
      'real property assessment',
      'property value',
      'assessor',
    ],
  ),
  _service(
    id: 'cho-sanitary-permit',
    name: 'Sanitary permit guidance',
    category: 'Health',
    description:
        'Guidance for sanitation requirements for local establishments.',
    office: 'City Health Office (CHO)',
    location:
        'City Health Office area, Cabadbaran City (confirm exact counter)',
    icon: Icons.health_and_safety_outlined,
    color: const Color(0xFF258B70),
    requirements: [
      'Sample checklist: establishment details',
      'Inspection or health documents may apply',
    ],
    procedure: [
      'Contact CHO to confirm the applicable permit category.',
      'Ask about inspection and document requirements for your establishment.',
      'Follow the instructions provided by the City Health Office.',
    ],
    keywords: [
      'sanitary permit',
      'sanitation',
      'food establishment',
      'health office',
    ],
  ),
  _service(
    id: 'cho-health-certificate',
    name: 'Health certificate guidance',
    category: 'Health',
    description:
        'Health certificate information for food and service handlers.',
    office: 'City Health Office (CHO)',
    location:
        'City Health Office area, Cabadbaran City (confirm exact counter)',
    icon: Icons.medical_services_outlined,
    color: const Color(0xFF258B70),
    requirements: [
      'Sample checklist: valid identification',
      'Medical screening documents may apply',
    ],
    procedure: [
      'Ask CHO which certificate applies to your work.',
      'Confirm screening, forms, and any fees before visiting.',
      'Follow the current City Health Office application steps.',
    ],
    keywords: [
      'health certificate',
      'medical certificate',
      'food handler',
      'service handler',
    ],
  ),
  _service(
    id: 'cswdo-social-assistance',
    name: 'Social assistance referral',
    category: 'Social support',
    description:
        'Find the right CSWDO contact for social assistance inquiries.',
    office: 'City Social Welfare & Development Office (CSWDO)',
    icon: Icons.volunteer_activism_outlined,
    color: const Color(0xFF8A65B5),
    requirements: [
      'Sample checklist: brief description of assistance needed',
      'Contact details for follow-up',
    ],
    procedure: [
      'Describe the type of assistance or referral you are seeking.',
      'CSWDO staff can explain screening and supporting documents.',
      'For urgent danger or medical emergencies, contact emergency services.',
    ],
    keywords: [
      'social assistance',
      'financial assistance',
      'welfare',
      'cswdo',
      'referral',
    ],
  ),
  _service(
    id: 'cswdo-senior-pwd',
    name: 'Senior citizen and PWD support information',
    category: 'Social support',
    description: 'Guidance and referrals for senior citizens and persons with disabilities.',
    office: 'City Social Welfare & Development Office (CSWDO)',
    icon: Icons.accessible_forward_outlined,
    color: const Color(0xFF8A65B5),
    requirements: [
      'Sample checklist: type of support requested',
      'Relevant identification may be requested',
    ],
    procedure: [
      'Choose the senior citizen or PWD support information you need.',
      'Contact CSWDO to confirm eligibility, documents, and referral options.',
      'Verify current programs and schedules directly with the office.',
    ],
    keywords: [
      'senior',
      'senior citizen',
      'elderly',
      'pwd',
      'disability',
      'person with disability',
    ],
  ),
  _service(
    id: 'engineering-building-permit',
    name: 'Building permit guidance',
    category: 'Permits',
    description: 'Starting-point guidance for building permit applications.',
    office: 'City Engineering Office / Building Official',
    icon: Icons.construction_outlined,
    color: const Color(0xFF5579BA),
    requirements: [
      'Sample checklist: project description',
      'Plans and property documents may be required',
    ],
    procedure: [
      'Ask the Building Official which permit applies to your project.',
      'Request the current plan and document checklist.',
      'Submit the application for technical review and assessment.',
    ],
    keywords: [
      'building permit',
      'construction permit',
      'renovation',
      'building official',
    ],
  ),
  _service(
    id: 'engineering-occupancy',
    name: 'Occupancy permit guidance',
    category: 'Permits',
    description: 'Guidance for occupancy and engineering clearance inquiries.',
    office: 'City Engineering Office / Building Official',
    icon: Icons.apartment_outlined,
    color: const Color(0xFF5579BA),
    requirements: [
      'Sample checklist: building permit reference',
      'Inspection documents may be required',
    ],
    procedure: [
      'Contact the Building Official to confirm occupancy requirements.',
      'Prepare the applicable inspection and completion documents.',
      'Follow the review and release process provided by the office.',
    ],
    keywords: [
      'occupancy permit',
      'occupancy clearance',
      'engineering clearance',
    ],
  ),
  _service(
    id: 'cdrrmo-advisories',
    name: 'Emergency and hazard advisories',
    category: 'Safety',
    description: 'Preparedness guidance and local hazard advisory information.',
    office: 'City Disaster Risk Reduction & Management Office (CDRRMO)',
    icon: Icons.warning_amber_rounded,
    color: const Color(0xFFC35E69),
    requirements: ['No documents needed for general preparedness guidance'],
    procedure: [
      'Check official city and national channels for current emergency alerts.',
      'For immediate danger, contact local emergency responders directly.',
      'Use MuniFind for general preparedness and office contact guidance only.',
    ],
    keywords: [
      'flood',
      'flooding',
      'emergency',
      'hazard',
      'disaster',
      'evacuation',
      'cdrrmo',
    ],
    announcement: 'For active emergencies, contact local responders; this prototype is not an alert service.',
  ),
];

List<ResidentInquiry> createMockInquiries() => [
  ResidentInquiry(
    name: 'Jordan Lee',
    subject: 'Business permit checklist',
    service: 'New business permit',
    office: 'Business Permits & Licensing Office (BPLO)',
    message: 'I am opening a small shop. Which documents should I prepare?',
    date: 'Today, 9:42 AM',
  ),
  ResidentInquiry(
    name: 'Sam Rivera',
    subject: 'Cedula application',
    service: 'Community Tax Certificate (Cedula)',
    office: 'Office of the City Treasurer',
    message: 'Can you confirm what identification is accepted?',
    date: 'Today, 8:15 AM',
    status: 'In progress',
  ),
  ResidentInquiry(
    name: 'Taylor Chen',
    subject: 'Building permit requirements',
    service: 'Building permit guidance',
    office: 'City Engineering Office / Building Official',
    message: 'I am planning a small home renovation. What should I prepare?',
    date: 'Yesterday',
    status: 'Answered',
    response: 'Please contact the Building Official to confirm the current checklist.',
  ),
];

List<MunicipalOffice> createMockOffices() => [
  MunicipalOffice(
    id: 'lcr',
    name: 'Office of the Local Civil Registrar (LCR)',
    location: cabadbaranGovernmentCenter,
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'bplo',
    name: 'Business Permits & Licensing Office (BPLO)',
    location: cabadbaranGovernmentCenter,
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'treasurer',
    name: 'Office of the City Treasurer',
    location: cabadbaranGovernmentCenter,
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'assessor',
    name: 'Office of the City Assessor',
    location: cabadbaranGovernmentCenter,
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'cho',
    name: 'City Health Office (CHO)',
    location:
        'City Health Office area, Cabadbaran City (confirm exact counter)',
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'cswdo',
    name: 'City Social Welfare & Development Office (CSWDO)',
    location: cabadbaranGovernmentCenter,
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'engineering',
    name: 'City Engineering Office / Building Official',
    location: cabadbaranGovernmentCenter,
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'cdrrmo',
    name: 'City Disaster Risk Reduction & Management Office (CDRRMO)',
    location: cabadbaranGovernmentCenter,
    hours: 'Sample office hours only; emergency response is separate',
  ),
];

List<MuniAnnouncement> createMockAnnouncements() => [
  MuniAnnouncement(
    title: 'Verify requirements before visiting',
    message: 'Service checklists, schedules, fees, and processing times shown here are placeholders. Confirm them with the relevant office and the official City Citizen’s Charter.',
    office: 'MuniFind prototype',
    postedAt: 'Prototype note',
  ),
  MuniAnnouncement(
    title: 'Emergency information',
    message: 'MuniFind is not an emergency alert channel. For urgent danger, contact local emergency responders and check official advisories.',
    office: 'CDRRMO',
    postedAt: 'Sample notice',
  ),
];

List<UserAccount> createMockUsers() => [
  UserAccount(
    name: 'Jamie Parker',
    role: UserRole.staff.label,
    office: 'Office of the Local Civil Registrar (LCR)',
  ),
  UserAccount(
    name: 'Morgan Patel',
    role: UserRole.staff.label,
    office: 'Business Permits & Licensing Office (BPLO)',
  ),
  UserAccount(
    name: 'Riley Thompson',
    role: UserRole.resident.label,
    office: 'Cabadbaran City',
  ),
  UserAccount(
    name: 'Casey Nguyen',
    role: UserRole.staff.label,
    office: 'City Engineering Office / Building Official',
    isActive: false,
  ),
];

List<AuditEntry> createMockActivity() => [
  AuditEntry(
    title: 'Prototype session started',
    detail: 'In-memory sample data loaded for Cabadbaran City.',
    time: 'Just now',
  ),
];
