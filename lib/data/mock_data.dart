
import 'package:flutter/material.dart';

import '../models/municipal_service.dart';
import '../models/resident_inquiry.dart';
import '../models/user_role.dart';

// ============================================================
// MUNIFIND — SANTIAGO, AGUSAN DEL NORTE
// PROTOTYPE MOCK DATA
// ============================================================

// Sample location only. Verify the actual municipal office address.
const santiagoGovernmentCenter =
    'Municipal Government Center, Santiago, Agusan del Norte (sample location)';

const _sampleHours = 'Sample only: Monday–Friday, 8:00 AM–5:00 PM';
const _sampleFee = 'For assessment — sample fee not yet verified';
const _sampleProcessing =
    'Estimated processing time — confirm with the responsible office';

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
    location: location ?? santiagoGovernmentCenter,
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

/// Demonstration data for Santiago, Agusan del Norte.
/// Requirements, fees, office locations, and processing times
/// are prototype information and require LGU verification.

List<MunicipalService> createMockServices() => [

  // ==========================================================
  // 1. CIVIL REGISTRY — BIRTH CERTIFICATE
  // ==========================================================

  _service(
    id: 'lcr-birth-record',
    name: 'Birth certificate and registration',
    category: 'Civil registry',
    description: 'Guidance for birth registration and certified birth records.',
    office: 'Office of the Municipal Civil Registrar (MCR)',
    icon: Icons.child_friendly_outlined,
    color: const Color(0xFF3977C5),
    requirements: [
      'Accomplished Certificate of Live Birth form, for registration',
      'Valid government-issued ID of parent or authorized representative',
      'Marriage certificate of parents, if applicable',
      'Supporting documents from the hospital, midwife, or birth attendant, if applicable',
      'Authorization letter and valid ID, if requested by a representative',
    ],
    procedure: [
      'Visit the Municipal Civil Registrar and identify the type of birth record service needed.',
      'Obtain and accomplish the appropriate registration or record request form.',
      'Submit the form and supporting documents for evaluation.',
      'Pay the applicable assessed fee, if any.',
      'Wait for verification and processing of the record.',
      'Claim the requested document or follow the instructions for release.',
    ],
    keywords: [
      'birth certificate',
      'birth record',
      'birth registration',
      'certificate of live birth',
      'newborn',
      'municipal civil registrar',
      'mcr',
      'sertipiko sa pagkatawo',
      'papel sa pagkatawo',
      'rekord sa pagkatawo',
      'pagparehistro sa bata',
      'rehistro sa pagkatawo',
      'kuha birth certificate',
      'kuha og birth certificate',
      'akong birth certificate',
      'papel sa bata',
    ],
  ),

  // ==========================================================
  // 2. CIVIL REGISTRY — MARRIAGE CERTIFICATE
  // ==========================================================

  _service(
    id: 'lcr-marriage-record',
    name: 'Marriage certificate and registration',
    category: 'Civil registry',
    description: 'Guidance for marriage registration and certified records.',
    office: 'Office of the Municipal Civil Registrar (MCR)',
    icon: Icons.favorite_border_rounded,
    color: const Color(0xFFC35E69),
    requirements: [
      'Accomplished application or request form',
      'Valid government-issued IDs of the parties concerned',
      'Birth certificates of applicants, if applying for a marriage license',
      'Certificate of No Marriage Record (CENOMAR), if applicable',
      'Parental consent or advice, when legally required',
      'Other supporting documents depending on the applicants’ circumstances',
    ],
    procedure: [
      'Visit the Municipal Civil Registrar and specify whether the request is for a marriage license, registration, or certified record.',
      'Obtain and complete the appropriate application or request form.',
      'Prepare and submit the required supporting documents.',
      'Allow the office to review the submitted documents.',
      'Complete any applicable payment and additional requirements.',
      'Follow the office instructions for the release or registration of the document.',
    ],
    keywords: [
      'marriage certificate',
      'marriage record',
      'marriage registration',
      'marriage license',
      'kasal',
      'kaminyoon',
      'rehistro sa kasal',
      'sertipiko sa kasal',
      'papel sa kasal',
      'pagparehistro sa kaminyoon',
      'lisensya sa kasal',
      'record sa kasal',
      'kuha marriage certificate',
      'kuha og sertipiko sa kasal',
    ],
  ),

  // ==========================================================
  // 3. CIVIL REGISTRY — DEATH CERTIFICATE
  // ==========================================================

  _service(
    id: 'lcr-death-record',
    name: 'Death certificate and registration',
    category: 'Civil registry',
    description: 'Guidance for death registration and certified records.',
    office: 'Office of the Municipal Civil Registrar (MCR)',
    icon: Icons.article_outlined,
    color: const Color(0xFF5C7D8D),
    requirements: [
      'Accomplished death registration or record request form',
      'Medical Certificate of Cause of Death or applicable supporting record',
      'Valid government-issued ID of the requesting person',
      'Details of the deceased, including full name and date of death',
      'Authorization letter and representative ID, if applicable',
    ],
    procedure: [
      'Visit the Municipal Civil Registrar and explain the purpose of the request.',
      'Obtain the applicable death registration or certified-copy request form.',
      'Submit the required documents and record details.',
      'Allow the office to check and verify the record.',
      'Pay the applicable assessed fee, if any.',
      'Claim the certified document or follow the release instructions.',
    ],
    keywords: [
      'death certificate',
      'death record',
      'death registration',
      'certificate of death',
      'sertipiko sa kamatayon',
      'papel sa kamatayon',
      'rekord sa kamatayon',
      'pagparehistro sa kamatayon',
      'kuha death certificate',
      'kuha og death certificate',
      'papel sa namatay',
    ],
  ),

  // ==========================================================
  // 4. BUSINESS — NEW BUSINESS PERMIT
  // ==========================================================

  _service(
    id: 'bplo-new-permit',
    name: 'New business permit',
    category: 'Business',
    description: 'Guidance for individuals opening a new business in Santiago.',
    office: 'Municipal Business Permits and Licensing Office (BPLO)',
    icon: Icons.storefront_outlined,
    color: const Color(0xFF258B70),
    requirements: [
      'Accomplished business permit application form',
      'DTI, SEC, or CDA registration certificate, as applicable',
      'Valid government-issued ID of the owner or authorized representative',
      'Proof of business location, such as lease contract or property document',
      'Location plan or sketch of the business premises, if required',
      'Barangay clearance or other applicable local clearances',
      'Fire Safety Inspection Certificate or other applicable fire safety documents',
    ],
    procedure: [
      'Obtain the business permit application form from the BPLO.',
      'Complete the application form and prepare the supporting documents.',
      'Submit the application and documents for initial evaluation.',
      'Proceed with the required inspections and clearances, if applicable.',
      'Receive the assessment of applicable taxes and fees.',
      'Pay the assessed amount at the Municipal Treasurer’s Office.',
      'Present the official receipt and follow the instructions for permit release.',
    ],
    keywords: [
      'business permit',
      'new business',
      'business license',
      'bplo',
      'register business',
      'open a store',
      'business registration',
      'lisensya sa negosyo',
      'permiso sa negosyo',
      'pagkuha og business permit',
      'pagparehistro sa negosyo',
      'pagtukod og negosyo',
      'magbukas og tindahan',
      'bag-ong negosyo',
      'negosyo',
      'magnegosyo',
      'magbukas negosyo',
      'permit sa tindahan',
    ],
  ),

  // ==========================================================
  // 5. BUSINESS — BUSINESS PERMIT RENEWAL
  // ==========================================================

  _service(
    id: 'bplo-renewal',
    name: 'Business permit renewal',
    category: 'Business',
    description: 'Guidance for renewing an existing business permit.',
    office: 'Municipal Business Permits and Licensing Office (BPLO)',
    icon: Icons.autorenew_rounded,
    color: const Color(0xFF258B70),
    requirements: [
      'Accomplished business permit renewal application form',
      'Previous year’s business permit',
      'Updated business information and registration details',
      'Latest financial statement or applicable gross sales declaration',
      'Updated barangay clearance, if required',
      'Updated fire safety and other applicable clearances',
      'Valid government-issued ID of the owner or representative',
    ],
    procedure: [
      'Visit the BPLO and request the business permit renewal form.',
      'Complete the renewal form and update the business information.',
      'Prepare and submit the previous permit and supporting documents.',
      'Allow the office to review the renewal application.',
      'Obtain the assessment of applicable taxes and fees.',
      'Pay the assessed amount at the Municipal Treasurer’s Office.',
      'Present the official receipt and claim the renewed business permit.',
    ],
    keywords: [
      'business permit renewal',
      'renew permit',
      'renewal',
      'bplo',
      'business renewal',
      'pag renew sa business permit',
      'pag-renew sa business permit',
      'pagbag-o sa lisensya sa negosyo',
      'pag-renew sa permit',
      'renewal sa negosyo',
      'bag-o nga business permit',
      'pagpadayon sa negosyo',
    ],
  ),

  // ==========================================================
  // 6. TAXES — REAL PROPERTY TAX
  // ==========================================================

  _service(
    id: 'treasurer-rpt',
    name: 'Real property tax payment',
    category: 'Taxes & payments',
    description: 'Guidance for real property tax assessment and payment.',
    office: 'Office of the Municipal Treasurer',
    icon: Icons.receipt_long_outlined,
    color: const Color(0xFFB77C32),
    requirements: [
      'Latest real property tax declaration or property reference number',
      'Valid government-issued ID of the property owner',
      'Previous official receipt, if available',
      'Authorization letter and representative ID, if applicable',
      'Property details for account verification',
    ],
    procedure: [
      'Visit the Municipal Treasurer’s Office.',
      'Provide the property details or tax declaration reference.',
      'Request verification of outstanding real property tax obligations.',
      'Review the assessment and any applicable discounts or penalties.',
      'Pay the assessed amount through the authorized payment counter.',
      'Collect and keep the official receipt.',
    ],
    keywords: [
      'property tax',
      'real property tax',
      'rpt',
      'land tax',
      'tax payment',
      'house tax',
      'buwis sa yuta',
      'buwis sa balay',
      'buwis sa propiedad',
      'bayad sa yuta',
      'bayad sa buwis sa yuta',
      'buwis sa kabtangan',
      'bayad buwis',
      'tax sa yuta',
      'tax sa balay',
    ],
  ),

  // ==========================================================
  // 7. TAXES — BUSINESS TAX
  // ==========================================================

  _service(
    id: 'treasurer-business-tax',
    name: 'Business tax payment',
    category: 'Taxes & payments',
    description: 'Business tax assessment and payment guidance.',
    office: 'Office of the Municipal Treasurer',
    icon: Icons.payments_outlined,
    color: const Color(0xFFB77C32),
    requirements: [
      'Business permit or assessment reference',
      'Business name and registered business details',
      'Valid government-issued ID of the owner or representative',
      'Previous official receipt, if available',
      'Latest applicable business financial or sales information',
    ],
    procedure: [
      'Visit the Municipal Treasurer’s Office.',
      'Provide the business permit or assessment reference.',
      'Request an assessment of the applicable business taxes.',
      'Review the amount and payment instructions.',
      'Pay the assessed amount through the authorized payment counter.',
      'Keep the official receipt for your records.',
    ],
    keywords: [
      'business tax',
      'tax payment',
      'business assessment',
      'municipal treasurer',
      'buwis sa negosyo',
      'bayad sa buwis sa negosyo',
      'bayad sa negosyo',
      'buwis sa tindahan',
      'buwis sa tindahanan',
      'bayad tax',
      'tax sa negosyo',
      'bayad sa permit',
    ],
  ),

  // ==========================================================
  // 8. TAXES — CEDULA
  // ==========================================================

  _service(
    id: 'treasurer-cedula',
    name: 'Community Tax Certificate (Cedula)',
    category: 'Taxes & payments',
    description: 'Information about applying for a community tax certificate.',
    office: 'Office of the Municipal Treasurer',
    icon: Icons.badge_outlined,
    color: const Color(0xFFB77C32),
    requirements: [
      'Valid government-issued ID',
      'Complete personal information',
      'Current residential address',
      'Other information needed for tax assessment',
      'Authorization letter and representative ID, if applicable',
    ],
    procedure: [
      'Visit the Municipal Treasurer’s Office.',
      'Request a Community Tax Certificate application.',
      'Provide the required personal information.',
      'Allow the staff to assess the applicable community tax.',
      'Pay the assessed amount.',
      'Receive and check the details on your Community Tax Certificate.',
    ],
    keywords: [
      'cedula',
      'community tax certificate',
      'ctc',
      'residence certificate',
      'community tax',
      'sedula',
      'kuha og sedula',
      'pagkuha og cedula',
      'sertipiko sa komunidad',
      'papel sa komunidad',
      'bayad sa cedula',
      'kuha cedula',
      'community tax',
    ],
  ),

  // ==========================================================
  // 9. TAXES — LOCAL TAX CLEARANCE
  // ==========================================================

  _service(
    id: 'treasurer-clearance',
    name: 'Local tax clearance',
    category: 'Taxes & payments',
    description: 'Guidance for local tax clearance requests.',
    office: 'Office of the Municipal Treasurer',
    icon: Icons.verified_outlined,
    color: const Color(0xFFB77C32),
    requirements: [
      'Accomplished tax clearance request form, if applicable',
      'Valid government-issued ID',
      'Purpose of clearance',
      'Relevant business, property, or account details',
      'Previous official receipts, if applicable',
      'Authorization letter and representative ID, if applicable',
    ],
    procedure: [
      'Visit the Municipal Treasurer’s Office.',
      'Explain the purpose and type of tax clearance needed.',
      'Submit the required identification and account details.',
      'Allow the office to verify any outstanding obligations.',
      'Settle applicable taxes or charges, if required.',
      'Follow the instructions for clearance processing and release.',
    ],
    keywords: [
      'local clearance',
      'tax clearance',
      'clearance certificate',
      'tax clearance certificate',
      'sertipiko sa clearance',
      'clearance sa buwis',
      'papel sa clearance',
      'pagkuha og clearance',
      'tax clearance sa negosyo',
      'lokal nga clearance',
      'kuha clearance',
      'clearance sa negosyo',
    ],
  ),

  // ==========================================================
  // 10. PROPERTY — TAX DECLARATION
  // ==========================================================

  _service(
    id: 'assessor-tax-declaration',
    name: 'Tax declaration copy or update',
    category: 'Property',
    description: 'Property tax declaration inquiries and record guidance.',
    office: 'Office of the Municipal Assessor',
    icon: Icons.home_work_outlined,
    color: const Color(0xFF8A65B5),
    requirements: [
      'Property location and identification details',
      'Previous tax declaration, if available',
      'Valid government-issued ID of the property owner',
      'Proof of ownership or supporting property documents',
      'Authorization letter and representative ID, if applicable',
      'Supporting documents for the requested update, if applicable',
    ],
    procedure: [
      'Visit the Municipal Assessor’s Office.',
      'Provide the property location and available reference number.',
      'Explain whether you need a copy or an update of the tax declaration.',
      'Submit the requested documents for evaluation.',
      'Allow the Assessor’s Office to verify the property records.',
      'Follow the instructions for payment and document release, if applicable.',
    ],
    keywords: [
      'tax declaration',
      'property declaration',
      'assessor',
      'property record',
      'deklarasyon sa yuta',
      'papel sa yuta',
      'rekord sa propiedad',
      'deklarasyon sa propiedad',
      'kopya sa tax declaration',
      'pag update sa tax declaration',
      'pag-update sa tax declaration',
      'papel sa pagpanag-iya',
      'tax dec',
      'kuha tax declaration',
    ],
  ),

  // ==========================================================
  // 11. PROPERTY — PROPERTY ASSESSMENT
  // ==========================================================

  _service(
    id: 'assessor-assessment',
    name: 'Real property assessment inquiry',
    category: 'Property',
    description: 'Questions about property assessment and valuation records.',
    office: 'Office of the Municipal Assessor',
    icon: Icons.manage_search_outlined,
    color: const Color(0xFF8A65B5),
    requirements: [
      'Property location and description',
      'Tax declaration or property reference number, if available',
      'Valid government-issued ID of the property owner',
      'Supporting property documents, if available',
      'Authorization letter and representative ID, if applicable',
    ],
    procedure: [
      'Visit the Municipal Assessor’s Office.',
      'Share the property location and your assessment concern.',
      'Provide the available tax declaration or property reference.',
      'Ask the Assessor to explain the applicable property records and valuation.',
      'Submit any additional documents requested for review.',
      'Follow the instructions provided by the office.',
    ],
    keywords: [
      'property assessment',
      'real property assessment',
      'property value',
      'assessor',
      'pagsusi sa yuta',
      'pagtimbang sa presyo sa yuta',
      'bili sa yuta',
      'presyo sa propiedad',
      'pagsusi sa propiedad',
      'assessment sa yuta',
      'pila ang bili sa yuta',
      'value sa yuta',
    ],
  ),

  // ==========================================================
  // 12. HEALTH — SANITARY PERMIT
  // ==========================================================

  _service(
    id: 'cho-sanitary-permit',
    name: 'Sanitary permit guidance',
    category: 'Health',
    description: 'Guidance for sanitation requirements for local establishments.',
    office: 'Municipal Health Office (MHO)',
    icon: Icons.health_and_safety_outlined,
    color: const Color(0xFF258B70),
    requirements: [
      'Accomplished sanitary permit application form, if applicable',
      'Business name and establishment details',
      'Valid government-issued ID of the owner or representative',
      'Location or address of the establishment',
      'Health certificates of applicable employees or food handlers',
      'Other inspection documents required for the establishment type',
    ],
    procedure: [
      'Visit or contact the Municipal Health Office.',
      'Ask which sanitary permit category applies to your establishment.',
      'Obtain and complete the applicable application form.',
      'Prepare and submit the supporting documents.',
      'Allow the office to conduct or schedule the required sanitation inspection.',
      'Complete any corrective actions or additional requirements.',
      'Follow the instructions for payment and permit release.',
    ],
    keywords: [
      'sanitary permit',
      'sanitation',
      'food establishment',
      'municipal health office',
      'permiso sa sanitasyon',
      'permit sa kalimpyo',
      'sanitary permit sa negosyo',
      'permiso sa kan-anan',
      'kalimpyo sa tindahan',
      'pagsusi sa kalimpyo',
      'permit sa pagkaon',
      'permit sa karinderya',
      'sanitary sa negosyo',
    ],
  ),

  // ==========================================================
  // 13. HEALTH — HEALTH CERTIFICATE
  // ==========================================================

  _service(
    id: 'cho-health-certificate',
    name: 'Health certificate guidance',
    category: 'Health',
    description: 'Health certificate information for food and service handlers.',
    office: 'Municipal Health Office (MHO)',
    icon: Icons.medical_services_outlined,
    color: const Color(0xFF258B70),
    requirements: [
      'Accomplished health certificate application form, if applicable',
      'Valid government-issued ID',
      'Recent identification photo, if required',
      'Medical examination or screening results, if applicable',
      'Other health documents required by the Municipal Health Office',
    ],
    procedure: [
      'Visit the Municipal Health Office.',
      'Ask which health certificate applies to your work or purpose.',
      'Obtain and complete the application form.',
      'Complete the required medical screening or examination.',
      'Submit the required documents for evaluation.',
      'Pay the applicable assessed fee, if any.',
      'Follow the instructions for claiming the health certificate.',
    ],
    keywords: [
      'health certificate',
      'medical certificate',
      'food handler',
      'service handler',
      'sertipiko sa panglawas',
      'papel sa panglawas',
      'medical nga sertipiko',
      'health card',
      'health card sa trabahante',
      'eksaminasyon sa panglawas',
      'medical checkup',
      'health permit',
      'medical para trabaho',
    ],
  ),

  // ==========================================================
  // 14. SOCIAL SUPPORT — SOCIAL ASSISTANCE
  // ==========================================================

  _service(
    id: 'mswdo-social-assistance',
    name: 'Social assistance referral',
    category: 'Social support',
    description: 'Find the right municipal social welfare contact for assistance.',
    office: 'Municipal Social Welfare and Development Office (MSWDO)',
    icon: Icons.volunteer_activism_outlined,
    color: const Color(0xFF8A65B5),
    requirements: [
      'Valid government-issued ID of the applicant',
      'Brief description of the assistance needed',
      'Proof of residence, if required',
      'Supporting documents related to the concern',
      'Medical certificate or hospital documents for medical assistance, if applicable',
      'Authorization letter and representative ID, if applicable',
    ],
    procedure: [
      'Visit the Municipal Social Welfare and Development Office.',
      'Explain the type of assistance or referral being requested.',
      'Submit the available identification and supporting documents.',
      'Undergo the applicable assessment or interview.',
      'Wait for the staff to evaluate the request and eligibility.',
      'Follow the instructions for approval, referral, or assistance release.',
    ],
    keywords: [
      'social assistance',
      'financial assistance',
      'welfare',
      'mswdo',
      'referral',
      'tabang pinansyal',
      'pinansyal nga tabang',
      'tabang sa gobyerno',
      'mangayo og tabang',
      'tabang para sa pamilya',
      'tabang sa panginahanglan',
      'ayuda',
      'social welfare',
      'tabang sa pobre',
      'medical assistance',
      'tabang medikal',
      'tabang sa ospital',
      'tabang sa tambal',
      'financial aid',
    ],
  ),

  // ==========================================================
  // 15. SOCIAL SUPPORT — SENIOR CITIZEN AND PWD
  // ==========================================================

  _service(
    id: 'mswdo-senior-pwd',
    name: 'Senior citizen and PWD support information',
    category: 'Social support',
    description: 'Guidance and referrals for senior citizens and persons with disabilities.',
    office: 'Municipal Social Welfare and Development Office (MSWDO)',
    icon: Icons.accessible_forward_outlined,
    color: const Color(0xFF8A65B5),
    requirements: [
      'Accomplished registration or application form, if applicable',
      'Valid identification or supporting identity documents',
      'Proof of residence, if required',
      'Birth certificate or other age verification document for senior citizen applications, if required',
      'Medical certificate or disability assessment for PWD applications, if required',
      'Recent identification photos, if required',
    ],
    procedure: [
      'Visit the appropriate municipal office or designated senior citizen/PWD desk.',
      'Identify whether you need senior citizen or PWD registration or assistance.',
      'Obtain and complete the appropriate application form.',
      'Submit the required identification and supporting documents.',
      'Allow the office to verify the applicant’s information and eligibility.',
      'Follow the instructions for registration, ID release, or available assistance.',
    ],
    keywords: [
      'senior',
      'senior citizen',
      'elderly',
      'pwd',
      'disability',
      'person with disability',
      'tigulang',
      'mga tigulang',
      'tabang sa tigulang',
      'tabang para sa senior citizen',
      'tabang sa pwd',
      'benepisyo sa senior citizen',
      'benepisyo sa pwd',
      'senior citizen card',
      'pwd card',
      'id sa tigulang',
      'id sa pwd',
      'senior citizen id',
      'disability assistance',
    ],
  ),

  // ==========================================================
  // 16. PERMITS — BUILDING PERMIT
  // ==========================================================

  _service(
    id: 'engineering-building-permit',
    name: 'Building permit guidance',
    category: 'Permits',
    description: 'Starting-point guidance for building permit applications.',
    office: 'Municipal Engineering Office / Office of the Building Official',
    icon: Icons.construction_outlined,
    color: const Color(0xFF5579BA),
    requirements: [
      'Accomplished building permit application form',
      'Proof of ownership or authority to use the property',
      'Lot plan or site development plan, as applicable',
      'Architectural plans and specifications',
      'Structural plans and computations, if applicable',
      'Electrical, plumbing, and other technical plans, as applicable',
      'Valid identification of the owner or authorized representative',
      'Other clearances or technical documents required for the project',
    ],
    procedure: [
      'Visit the Office of the Building Official and explain the construction project.',
      'Obtain the current building permit application form and checklist.',
      'Prepare the required plans, property documents, and supporting clearances.',
      'Submit the application for initial evaluation.',
      'Allow the technical personnel to review the submitted plans and documents.',
      'Complete any corrections or additional requirements.',
      'Pay the assessed permit fees.',
      'Claim the building permit after approval.',
    ],
    keywords: [
      'building permit',
      'construction permit',
      'renovation',
      'building official',
      'permiso sa pagtukod',
      'permit sa pagtukod og balay',
      'pagtukod og balay',
      'magpatukod og balay',
      'pagpaayo sa balay',
      'pagrenovate sa balay',
      'permiso sa konstruksyon',
      'building clearance',
      'patukod balay',
      'magpatukod balay',
      'magpatukod og tindahan',
    ],
  ),

  // ==========================================================
  // 17. PERMITS — OCCUPANCY PERMIT
  // ==========================================================

  _service(
    id: 'engineering-occupancy',
    name: 'Occupancy permit guidance',
    category: 'Permits',
    description: 'Guidance for occupancy and building completion inquiries.',
    office: 'Municipal Engineering Office / Office of the Building Official',
    icon: Icons.apartment_outlined,
    color: const Color(0xFF5579BA),
    requirements: [
      'Accomplished Certificate of Occupancy application form',
      'Approved building permit reference',
      'Approved plans and specifications, as applicable',
      'Completion or construction documents, if required',
      'Inspection reports and applicable safety clearances',
      'Valid identification of the owner or authorized representative',
      'Other documents required by the Office of the Building Official',
    ],
    procedure: [
      'Visit the Office of the Building Official and request occupancy permit guidance.',
      'Obtain the application form and current document checklist.',
      'Prepare the approved building permit and supporting documents.',
      'Submit the application for evaluation.',
      'Schedule and complete the required building inspection.',
      'Address any deficiencies identified during inspection.',
      'Pay the applicable assessed fees.',
      'Claim the Certificate of Occupancy after approval.',
    ],
    keywords: [
      'occupancy permit',
      'occupancy clearance',
      'engineering clearance',
      'certificate of occupancy',
      'permiso sa paggamit sa balay',
      'permiso sa pagpuyo sa building',
      'permit sa paggamit sa building',
      'paggamit sa bag-ong balay',
      'paggamit sa natukod nga building',
      'occupancy certificate',
      'pwede na puy-an ang balay',
      'permit sa pagpuyo',
    ],
  ),

  // ==========================================================
  // 18. SAFETY — EMERGENCY AND HAZARD ADVISORIES
  // ==========================================================

  _service(
    id: 'mdrrmo-advisories',
    name: 'Emergency and hazard advisories',
    category: 'Safety',
    description: 'Preparedness guidance and local hazard advisory information.',
    office: 'Municipal Disaster Risk Reduction and Management Office (MDRRMO)',
    icon: Icons.warning_amber_rounded,
    color: const Color(0xFFC35E69),
    requirements: [
      'No documents required for general preparedness information',
      'Location or barangay details, if reporting a concern',
      'Description of the emergency or hazard, if submitting a non-emergency inquiry',
      'Contact details for follow-up, if necessary',
    ],
    procedure: [
      'Identify the type of hazard or emergency concern.',
      'Check official municipal and national channels for current advisories.',
      'For non-emergency inquiries, contact the appropriate municipal disaster office.',
      'Provide the location and relevant details when reporting a concern.',
      'Follow the instructions of authorized emergency responders.',
      'For immediate danger, contact local emergency responders directly.',
    ],
    keywords: [
      'flood',
      'flooding',
      'emergency',
      'hazard',
      'disaster',
      'evacuation',
      'mdrrmo',
      'baha',
      'pagbaha',
      'kusog nga ulan',
      'bagyo',
      'linog',
      'sunog',
      'kalamidad',
      'emerhensya',
      'tabang sa emerhensya',
      'evacuation center',
      'balay sa evacuation',
      'landslide',
      'pagdahili sa yuta',
      'naay baha',
      'nagbaha',
      'tabang baha',
      'asa ang evacuation center',
      'asa mangadto kung naay bagyo',
      'warning sa bagyo',
      'disaster response',
    ],
    announcement:
        'For active emergencies, contact local responders. This prototype is not an emergency alert service.',
  ),
];

// ============================================================
// RESIDENT INQUIRIES
// ============================================================

List<ResidentInquiry> createMockInquiries() => [
  ResidentInquiry(
    name: 'Jordan Lee',
    subject: 'Business permit checklist',
    service: 'New business permit',
    office: 'Municipal Business Permits and Licensing Office (BPLO)',
    message: 'I am opening a small shop. Which documents should I prepare?',
    date: 'Today, 9:42 AM',
  ),
  ResidentInquiry(
    name: 'Sam Rivera',
    subject: 'Cedula application',
    service: 'Community Tax Certificate (Cedula)',
    office: 'Office of the Municipal Treasurer',
    message: 'Can you confirm what identification is accepted?',
    date: 'Today, 8:15 AM',
    status: 'In progress',
  ),
  ResidentInquiry(
    name: 'Taylor Chen',
    subject: 'Building permit requirements',
    service: 'Building permit guidance',
    office: 'Municipal Engineering Office / Office of the Building Official',
    message: 'I am planning a small home renovation. What should I prepare?',
    date: 'Yesterday',
    status: 'Answered',
    response: 'Please contact the Office of the Building Official to confirm the current checklist.',
  ),
];

// ============================================================
// MUNICIPAL OFFICES
// ============================================================

List<MunicipalOffice> createMockOffices() => [
  MunicipalOffice(
    id: 'lcr',
    name: 'Office of the Municipal Civil Registrar (MCR)',
    location: santiagoGovernmentCenter,
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'bplo',
    name: 'Municipal Business Permits and Licensing Office (BPLO)',
    location: santiagoGovernmentCenter,
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'treasurer',
    name: 'Office of the Municipal Treasurer',
    location: santiagoGovernmentCenter,
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'assessor',
    name: 'Office of the Municipal Assessor',
    location: santiagoGovernmentCenter,
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'cho',
    name: 'Municipal Health Office (MHO)',
    location: santiagoGovernmentCenter,
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'mswdo',
    name: 'Municipal Social Welfare and Development Office (MSWDO)',
    location: santiagoGovernmentCenter,
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'engineering',
    name: 'Municipal Engineering Office / Office of the Building Official',
    location: santiagoGovernmentCenter,
    hours: _sampleHours,
  ),
  MunicipalOffice(
    id: 'mdrrmo',
    name: 'Municipal Disaster Risk Reduction and Management Office (MDRRMO)',
    location: santiagoGovernmentCenter,
    hours: 'Sample office hours only; emergency response is separate',
  ),
];

// ============================================================
// ANNOUNCEMENTS
// ============================================================

List<MuniAnnouncement> createMockAnnouncements() => [
  MuniAnnouncement(
    title: 'Verify requirements before visiting',
    message:
        'The service checklists, schedules, fees, and processing times shown in MuniFind are prototype information. Contact the appropriate municipal office for confirmation.',
    office: 'MuniFind prototype',
    postedAt: 'Prototype notice',
  ),
  MuniAnnouncement(
    title: 'Emergency information',
    message:
        'MuniFind is not an emergency alert channel. For urgent danger, contact local emergency responders and check official advisories.',
    office: 'MDRRMO',
    postedAt: 'Sample notice',
  ),
  MuniAnnouncement(
    title: 'Search using English or Bisaya',
    message:
        'Residents can search for services using common English and Bisaya/Cebuano words and phrases.',
    office: 'MuniFind prototype',
    postedAt: 'Prototype notice',
  ),
];

// ============================================================
// USER ACCOUNTS
// ============================================================

List<UserAccount> createMockUsers() => [
  UserAccount(
    name: 'Jamie Parker',
    role: UserRole.staff.label,
    office: 'Office of the Municipal Civil Registrar (MCR)',
  ),
  UserAccount(
    name: 'Morgan Patel',
    role: UserRole.staff.label,
    office: 'Municipal Business Permits and Licensing Office (BPLO)',
  ),
  UserAccount(
    name: 'Riley Thompson',
    role: UserRole.resident.label,
    office: 'Santiago, Agusan del Norte',
  ),
  UserAccount(
    name: 'Casey Nguyen',
    role: UserRole.staff.label,
    office: 'Municipal Engineering Office / Office of the Building Official',
    isActive: false,
  ),
];

// ============================================================
// AUDIT ACTIVITY
// ============================================================

List<AuditEntry> createMockActivity() => [
  AuditEntry(
    title: 'Prototype session started',
    detail: 'In-memory sample data loaded for Santiago, Agusan del Norte.',
    time: 'Just now',
  ),
  AuditEntry(
    title: 'Bilingual search keywords added',
    detail: 'English and Bisaya/Cebuano keywords added to service listings.',
    time: 'Just now',
  ),
];
