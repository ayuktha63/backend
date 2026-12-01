import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../state/locale_controller.dart';
import '../screens/account/profile_screen.dart';
import '../screens/account/support_screen.dart';
import '../screens/auth/auth_screen.dart';
import '../screens/auth/onboarding_screen.dart';
import '../screens/auth/otp_screen.dart';
import '../screens/booking/details_screen.dart';
import '../screens/booking/pick_doctor_screen.dart';
import '../screens/booking/pick_time_screen.dart';
import '../screens/booking/summary_screen.dart';
import '../screens/bookings/booking_detail_screen.dart';
import '../screens/bookings/booking_status_screen.dart';
import '../screens/bookings/bookings_screen.dart';
import '../screens/discovery/doctor_profile_screen.dart';
import '../screens/discovery/hospital_detail_screen.dart';
import '../screens/discovery/hospitals_screen.dart';
import '../screens/discovery/treatments_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/home/notifications_screen.dart';
import '../screens/home/search_screen.dart';
import '../data/catalog.dart';
import '../state/app_controllers.dart';
import '../state/booking_draft.dart';
import '../state/bookings_controller.dart';
import '../state/notifications_controller.dart';
import '../state/session_controller.dart';
import 'nav.dart';
import 'routes.dart';

class DoctripApp extends StatelessWidget {
  const DoctripApp({super.key, required this.prefs, this.now});

  final SharedPreferences prefs;

  /// Injectable clock for tests.
  final DateTime Function()? now;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SessionController(prefs)),
        ChangeNotifierProvider(create: (_) => LocaleController(prefs)),
        // Eager: discovery screens need the real catalogue as soon as the app opens.
        ChangeNotifierProvider(lazy: false, create: (_) => Catalog()..load()),
        ChangeNotifierProvider(create: (_) => NotificationsController()),
        ChangeNotifierProvider(create: (c) => BookingDraft(catalog: c.read<Catalog>(), now: now)),
        ChangeNotifierProvider(create: (c) => BookingsController(session: c.read<SessionController>())),
        ChangeNotifierProvider(create: (_) => SupportController(now: now)),
        ChangeNotifierProvider(create: (_) => SavedController(prefs)),
        ChangeNotifierProvider(create: (_) => RecentSearches()),
      ],
      child: Builder(
        builder: (context) {
          final session = context.read<SessionController>();
          final localeController = context.watch<LocaleController>();
          return MaterialApp(
            title: 'Doctrip',
            debugShowCheckedModeBanner: false,
            theme: DtTheme.build(),
            navigatorKey: navigatorKey,
            navigatorObservers: [routeTracker],
            locale: localeController.locale,
            supportedLocales: supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            onGenerateInitialRoutes: (_) => [_route(RouteSettings(name: session.hasSession ? Routes.home : Routes.onboarding))],
            onGenerateRoute: _route,
            builder: (context, child) => _PhoneFrame(child: child!),
          );
        },
      ),
    );
  }

  static Route<dynamic> _route(RouteSettings settings) {
    final args = settings.arguments;
    final Widget page = switch (settings.name) {
      Routes.onboarding => const OnboardingScreen(),
      Routes.auth => AuthScreen(signUp: args == true),
      Routes.otp => const OtpScreen(),
      Routes.search => const SearchScreen(),
      Routes.notifications => const NotificationsScreen(),
      Routes.treatments => const TreatmentsScreen(),
      Routes.hospitals => HospitalsScreen(args: args is HospitalsArgs ? args : const HospitalsArgs()),
      Routes.hospital => HospitalDetailScreen(args: args is HospitalArgs ? args : const HospitalArgs('')),
      Routes.doctor => DoctorProfileScreen(doctorId: args is String ? args : ''),
      Routes.pickDoctor => const PickDoctorScreen(),
      Routes.pickTime => const PickTimeScreen(),
      Routes.details => const DetailsScreen(),
      Routes.summary => const SummaryScreen(),
      Routes.bookingStatus => BookingStatusScreen(bookingId: args as String?),
      Routes.bookings => const BookingsScreen(),
      Routes.bookingDetail => BookingDetailScreen(bookingId: args as String?),
      Routes.support => const SupportScreen(),
      Routes.profile => const ProfileScreen(),
      _ => const HomeScreen(),
    };
    return MaterialPageRoute(
      settings: RouteSettings(name: settings.name ?? Routes.home, arguments: args),
      builder: (_) => page,
    );
  }
}

/// On tablets, desktop and the web the app is designed for a phone-width
/// column, so it sits centred in a device-sized frame on the brand navy.
class _PhoneFrame extends StatelessWidget {
  const _PhoneFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final scaled = mq.copyWith(textScaler: mq.textScaler.clamp(maxScaleFactor: 1.3));
    if (mq.size.width < 600) return MediaQuery(data: scaled, child: child);

    const width = 402.0;
    final height = (mq.size.height - 48).clamp(560.0, 874.0);
    return ColoredBox(
      color: DtColors.navy,
      child: Center(
        child: Container(
          width: width,
          height: height,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(44),
            border: Border.all(color: const Color(0xFF1C2B3D), width: 6),
            boxShadow: const [BoxShadow(color: Color(0x66000000), blurRadius: 60, offset: Offset(0, 30))],
          ),
          child: MediaQuery(
            data: scaled.copyWith(
              size: Size(width - 12, height - 12),
              padding: const EdgeInsets.only(top: 20, bottom: 12),
              viewPadding: const EdgeInsets.only(top: 20, bottom: 12),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
