import 'package:flutter_test/flutter_test.dart';
import 'package:munifind/models/user_role.dart';
import 'package:munifind/state/munifind_controller.dart';

void main() {
  test('matches and routes a resident inquiry to its office', () {
    final controller = MuniFindController();
    var notifications = 0;
    controller.addListener(() => notifications++);

    controller.findConcernMatches('I need a cedula');
    final match = controller.concernMatches.first;
    expect(match.service.name, 'Community Tax Certificate (Cedula)');
    expect(match.service.office, 'Office of the City Treasurer');
    expect(match.matchedTerms, contains('cedula'));

    controller.submitInquiry(match.service);
    final inquiry = controller.inquiries.first;
    expect(inquiry.office, match.service.office);
    expect(inquiry.message, 'I need a cedula');
    expect(controller.openInquiryCount, 3);

    expect(
      controller.answerInquiry(inquiry, 'Please visit the Treasurer.'),
      isTrue,
    );
    expect(inquiry.status, 'Answered');
    expect(controller.openInquiryCount, 2);
    expect(notifications, greaterThanOrEqualTo(3));
    expect(controller.activity.first.title, 'Inquiry answered');

    controller.dispose();
  });

  test(
    'staff and admins can update sample records and audit their actions',
    () {
      final controller = MuniFindController();
      final service = controller.services.first;

      expect(
        controller.updateService(
          service: service,
          description: 'Updated service summary',
          requirements: 'First document\nSecond document',
          procedure: 'Step one\nStep two',
          hours: 'Sample hours',
          fee: 'Verify with office',
          processingTime: 'Confirm with office',
          announcement: 'Office notice',
        ),
        isTrue,
      );
      expect(service.requirements, ['First document', 'Second document']);
      expect(service.procedure, ['Step one', 'Step two']);
      expect(service.announcement, 'Office notice');

      expect(
        controller.addOffice(
          name: 'Sample Office',
          location: 'Peoples Government Center, Brgy. 9',
          hours: 'Sample hours',
        ),
        isTrue,
      );
      expect(controller.addCategory('Sample category'), isTrue);
      expect(controller.categories, contains('Sample category'));

      expect(
        controller.addUser(
          name: 'Demo Staff',
          role: UserRole.staff.label,
          office: 'Sample Office',
        ),
        isTrue,
      );
      final user = controller.users.first;
      controller.toggleUserStatus(user);
      controller.setUserRole(user, UserRole.admin.label);
      expect(user.isActive, isFalse);
      expect(user.role, UserRole.admin.label);

      expect(
        controller.publishAnnouncement(
          title: 'Sample notice',
          message: 'A prototype announcement.',
          office: 'Sample Office',
        ),
        isTrue,
      );
      expect(controller.announcements.first.title, 'Sample notice');
      expect(controller.activity.first.title, 'Announcement published');

      controller.dispose();
    },
  );

  test('office contacts are optional, searchable, editable, and audited', () {
    final controller = MuniFindController();
    final office = controller.offices.first;

    expect(office.phone, isNull);
    expect(office.email, isNull);
    expect(
      controller.updateOffice(
        office: office,
        location: 'Updated sample location',
        hours: 'Sample hours',
        phone: '  ',
        email: '  info@example.test  ',
      ),
      isTrue,
    );
    expect(office.location, 'Updated sample location');
    expect(office.phone, isNull);
    expect(office.email, 'info@example.test');
    expect(controller.visibleOffices, contains(office));

    controller.setOfficeSearchQuery('info@example.test');
    expect(controller.visibleOffices, [office]);
    controller.setOfficeSearchQuery('no matching office');
    expect(controller.visibleOffices, isEmpty);
    expect(controller.activity.first.title, 'Municipal office updated');

    controller.dispose();
  });
}
