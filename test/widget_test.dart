import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petnet_mobdev_project/data/dummy_animals.dart';
import 'package:petnet_mobdev_project/data/organization_data.dart';
import 'package:petnet_mobdev_project/screens/adopter_profile_screen.dart';
import 'package:petnet_mobdev_project/screens/animal_details_screen.dart';
import 'package:petnet_mobdev_project/screens/animals_in_need_screen.dart';
import 'package:petnet_mobdev_project/screens/chat_screen.dart';
import 'package:petnet_mobdev_project/screens/community_directory_screen.dart';
import 'package:petnet_mobdev_project/screens/dashboard_screen.dart';
import 'package:petnet_mobdev_project/screens/home_screen.dart';
import 'package:petnet_mobdev_project/screens/listing_published_screen.dart';
import 'package:petnet_mobdev_project/screens/messages_screen.dart';
import 'package:petnet_mobdev_project/screens/notifications_screen.dart';
import 'package:petnet_mobdev_project/screens/shelter_details_screen.dart';
import 'package:petnet_mobdev_project/screens/shelter_profile_screen.dart';
import 'package:petnet_mobdev_project/theme/app_theme.dart';

Widget _wrap(Widget home) {
  return MaterialApp(
    theme: AppTheme.light,
    home: home,
  );
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Home -> Animal details -> Send a request -> back to Home',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 740));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(_wrap(const HomeScreen()));
    await tester.pumpAndSettle();

    // Tap Rami in "Near you"
    await tester.scrollUntilVisible(find.text('Rami'), 200);
    await tester.tap(find.text('Rami'));
    await tester.pumpAndSettle();

    expect(find.byType(AnimalDetailsScreen), findsOneWidget);

    // Heart toggles on Animal details
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    // Send a request
    await tester.scrollUntilVisible(find.text('Send a request'), 200);
    await tester.tap(find.text('Send a request'));
    await tester.pumpAndSettle();

    expect(find.text('Your housing'), findsOneWidget);

    // Submit returns to Home with snackbar
    await tester.scrollUntilVisible(find.text('Send request'), 200);
    await tester.tap(find.text('Send request'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Request sent'), findsOneWidget);
  });

  testWidgets('Animal details -> Shelter details -> Chat -> Messages',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 740));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      _wrap(AnimalDetailsScreen(animal: findAnimal('rami'))),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Refuge El Rifq'), 200);
    await tester.tap(find.text('Refuge El Rifq'));
    await tester.pumpAndSettle();

    expect(find.byType(ShelterDetailsScreen), findsOneWidget);
    expect(find.text('09:00-17:00'), findsOneWidget);

    await tester.tap(find.text('Message shelter'));
    await tester.pumpAndSettle();

    expect(find.byType(ChatScreen), findsOneWidget);

    // Phone icon shows comingSoon('Call')
    await tester.tap(find.byIcon(Icons.phone_outlined));
    await tester.pump();
    expect(find.text('Call - coming soon'), findsOneWidget);

    // Back from Chat goes to Messages
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    expect(find.byType(MessagesScreen), findsOneWidget);

    // Row in Messages opens Chat -> Header card opens Animal details
    await tester.tap(find.text('Refuge El Rifq'));
    await tester.pumpAndSettle();
    expect(find.byType(ChatScreen), findsOneWidget);

    await tester.tap(find.text('Adoption request · Pending'));
    await tester.pumpAndSettle();
    expect(find.byType(AnimalDetailsScreen), findsOneWidget);
  });

  testWidgets('Home -> Notifications -> Incoming requests & Chat',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 740));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(_wrap(const HomeScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.notifications_none));
    await tester.pumpAndSettle();

    expect(find.byType(NotificationsScreen), findsOneWidget);

    await tester.tap(find.text('A new request for Rami'));
    await tester.pumpAndSettle();
    expect(find.text('Requests'), findsOneWidget);
  });

  testWidgets('Community directory chat & Animals in need Help now',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 740));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(_wrap(const CommunityDirectoryScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.chat_bubble_outline).first);
    await tester.pumpAndSettle();
    expect(find.byType(ChatScreen), findsOneWidget);

    await tester.pumpWidget(_wrap(const AnimalsInNeedScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Help now').first);
    await tester.pumpAndSettle();
    expect(find.text('Send a request'), findsOneWidget);
  });

  testWidgets('Teammate screens link to Animal details', (tester) async {
    await tester.binding.setSurfaceSize(const Size(412, 915));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    // Adopter profile saved animal card
    await tester.pumpWidget(_wrap(const AdopterProfileScreen()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Felfel'));
    await tester.pumpAndSettle();
    expect(find.byType(AnimalDetailsScreen), findsOneWidget);

    // Listing published View post
    await tester.pumpWidget(_wrap(const ListingPublishedScreen()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('View post'));
    await tester.pumpAndSettle();
    expect(find.byType(AnimalDetailsScreen), findsOneWidget);

    // Dashboard active listing
    await tester.pumpWidget(_wrap(const DashboardScreen()));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Rami'), 200);
    await tester.tap(find.text('Rami'));
    await tester.pumpAndSettle();
    expect(find.byType(AnimalDetailsScreen), findsOneWidget);

    // Shelter profile (Page 18) chevron
    await tester.pumpWidget(_wrap(const ShelterProfileScreen()));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byIcon(Icons.chevron_right).last,
      200,
    );
    await tester.tap(find.byIcon(Icons.chevron_right).last);
    await tester.pumpAndSettle();
    expect(find.byType(AnimalDetailsScreen), findsOneWidget);

    // Shelter details (Page 11) renders without overflow
    await tester.pumpWidget(
      _wrap(
        ShelterDetailsScreen(
          organization: organizationForShelterName('Refuge El Rifq'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Animals in our care'), findsOneWidget);
  });
}
