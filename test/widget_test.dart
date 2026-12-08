import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petnet_mobdev_project/features/animals/data/dummy_animals.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/animal_details_screen.dart';
import 'package:petnet_mobdev_project/features/auth/presentation/screens/login_screen.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/search_screen.dart';
import 'package:petnet_mobdev_project/features/auth/presentation/screens/signup_screen.dart';
import 'package:petnet_mobdev_project/features/auth/presentation/screens/splash_screen.dart';
import 'package:petnet_mobdev_project/features/auth/data/app_session.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';

Widget _wrap(Widget home) {
  return MaterialApp(
    key: UniqueKey(),
    theme: AppTheme.light,
    home: home,
  );
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    appSession.clear();
  });

  testWidgets('Splash screen renders without decorative paw overlap on 360x640',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(_wrap(const SplashScreen()));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.auto_awesome), findsOneWidget);
    // Only the small paw next to "Tap anywhere to continue" remains.
    expect(find.byIcon(Icons.pets), findsOneWidget);
    expect(find.text('Tap anywhere to continue'), findsOneWidget);
  });

  testWidgets('Sign in validates after submit, clears on typing, uses fallback',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(412, 915));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    appSession.updateSignup(fullName: 'Amina Benali', wilaya: 'Oran');

    await tester.pumpWidget(_wrap(const LoginScreen()));
    await tester.pumpAndSettle();

    // No errors before first submit
    expect(find.text('Enter your email'), findsNothing);
    expect(find.text('Enter your password'), findsNothing);

    await tester.tap(find.text('Sign in'));
    await tester.pump();

    expect(find.text('Enter your email'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);

    // Invalid email shows format error, then valid input clears it
    await tester.enterText(find.byType(TextFormField).first, 'bad-email');
    await tester.pump();
    expect(find.text('Enter a valid email'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).first,
      'amina@petnet.dz',
    );
    await tester.enterText(find.byType(TextFormField).last, '123');
    await tester.pump();

    expect(find.text('Enter a valid email'), findsNothing);
    expect(find.text('Enter your password'), findsNothing);

    // Submitting valid form clears signup session -> fallback greeting & Alger
    expect(appSession.greeting, 'Welcome, Amina');
    await tester.tap(find.text('Sign in'));
    await tester.pump();
    expect(appSession.greeting, 'Welcome to PetNet');
    expect(appSession.displayWilaya, 'Alger');
  });

  testWidgets('Create account validates and sets Home greeting and wilaya',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(412, 915));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(_wrap(const SignupScreen()));
    await tester.pumpAndSettle();

    final mainScrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Create account').last,
      200,
      scrollable: mainScrollable,
    );
    await tester.tap(find.text('Create account').last);
    await tester.pump();

    expect(find.text('Enter your full name'), findsOneWidget);
    expect(find.text('Enter your email'), findsOneWidget);
    expect(find.text('Enter a password'), findsOneWidget);
    expect(find.text('Choose your wilaya'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Yasmine K.');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'yasmine@petnet.dz',
    );
    await tester.enterText(find.byType(TextFormField).at(2), '1234567');
    await tester.pump();
    expect(find.text('Use at least 8 characters'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(2), '12345678');
    await tester.pump();
    expect(find.text('Use at least 8 characters'), findsNothing);

    // Pick wilaya via bottom sheet
    await tester.tap(find.byType(TextFormField).at(3));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Oran'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Oran'));
    await tester.pumpAndSettle();
    expect(find.text('Choose your wilaya'), findsNothing);

    await tester.scrollUntilVisible(
      find.text('Create account').last,
      200,
      scrollable: mainScrollable,
    );
    await tester.tap(find.text('Create account').last);
    await tester.pump();

    expect(appSession.greeting, 'Welcome, Yasmine');
    expect(appSession.displayWilaya, 'Oran');
  });

  testWidgets('Search supports breed matching, sort popup, and bottom nav bar',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(412, 915));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      _wrap(
        Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SearchScreen()),
                ),
                child: const Text('Root'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Root'));
    await tester.pumpAndSettle();

    expect(find.byType(PetNetBottomNavBar), findsOneWidget);
    expect(find.text('Nearest'), findsOneWidget);

    // Tapping Search tab when already on Search does not push another route
    await tester.tap(find.text('Search').last);
    await tester.pumpAndSettle();
    expect(find.byType(SearchScreen), findsOneWidget);

    // Sort by Farthest -> Nougat (12 km) appears before Rami (3.2 km)
    await tester.tap(find.text('Nearest'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Farthest'));
    await tester.pumpAndSettle();
    expect(find.text('Farthest'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Nougat')).dy <
          tester.getTopLeft(find.text('Rami')).dy,
      isTrue,
    );

    // Sort by Name (A-Z) -> Felfel before Rami
    await tester.tap(find.text('Farthest'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Name (A-Z)'));
    await tester.pumpAndSettle();
    expect(find.text('Name (A-Z)'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Felfel')).dy <
          tester.getTopLeft(find.text('Rami')).dy,
      isTrue,
    );

    // Breed search matches "Tabby" -> Mina and Louna
    await tester.enterText(find.byType(TextFormField), 'Tabby');
    await tester.pumpAndSettle();
    expect(find.text('2 animals found'), findsOneWidget);
    expect(find.text('Mina'), findsOneWidget);
    expect(find.text('Louna'), findsOneWidget);

    // Tapping Home tab pops back to root without piling routes
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Root'), findsOneWidget);
  });

  testWidgets('Animal details displays breed line on small phone without overflow',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final rami = findAnimal('rami');
    await tester.pumpWidget(_wrap(AnimalDetailsScreen(animal: rami)));
    await tester.pumpAndSettle();

    expect(find.text('Rami'), findsOneWidget);
    expect(find.text('Mixed Terrier'), findsOneWidget);
  });
}
