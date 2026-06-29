
import 'package:clinic_booking_system/logics/appointment/data/datasources/payment_remote_data_source.dart';
import 'package:clinic_booking_system/logics/appointment/data/repositories/payment_repo_impl.dart';
import 'package:clinic_booking_system/logics/appointment/providers/payment_provider.dart';

import 'package:clinic_booking_system/logics/appointment/data/datasources/schedule_remote_data_source.dart';
import 'package:clinic_booking_system/logics/appointment/data/repositories/schedule_repo_impl.dart';
import 'package:clinic_booking_system/logics/appointment/providers/schedule_provider.dart';

import 'package:clinic_booking_system/logics/doctor/data/datasources/review_remote_data_source.dart';
import 'package:clinic_booking_system/logics/doctor/data/repositories/review_repo_impl.dart';
import 'package:clinic_booking_system/logics/doctor/providers/review_provider.dart';

import 'package:clinic_booking_system/logics/user/data/datasources/medical_record_remote_data_source.dart';
import 'package:clinic_booking_system/logics/user/data/repositories/medical_record_repo_impl.dart';
import 'package:clinic_booking_system/logics/user/providers/medical_record_provider.dart';

import 'package:clinic_booking_system/logics/auth/data/datasources/social_remote_data_source.dart';
import 'package:clinic_booking_system/logics/auth/data/repositories/social_repo_impl.dart';
import 'package:clinic_booking_system/logics/auth/providers/social_provider.dart';

import 'package:clinic_booking_system/logics/doctor/data/datasources/hospital_remote_data_source.dart';
import 'package:clinic_booking_system/logics/doctor/data/repositories/hospital_repo_impl.dart';
import 'package:clinic_booking_system/logics/doctor/providers/hospital_provider.dart';
import 'package:clinic_booking_system/firebase_options.dart';
import 'package:clinic_booking_system/core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:clinic_booking_system/logics/auth/data/datasources/auth_remote_data_source.dart';
import 'package:clinic_booking_system/logics/auth/data/repositories/auth_repo_impl.dart';
import 'package:clinic_booking_system/logics/auth/domain/usecases/auth_usecases.dart';
import 'package:clinic_booking_system/logics/auth/domain/usecases/login_usecase.dart';
import 'package:clinic_booking_system/logics/auth/domain/usecases/register_usecase.dart';
import 'package:clinic_booking_system/logics/auth/providers/auth_provider.dart';
import 'package:clinic_booking_system/logics/core_data/data/datasources/city_remote_data_source.dart';
import 'package:clinic_booking_system/logics/core_data/data/repositories/city_repo_impl.dart';
import 'package:clinic_booking_system/logics/core_data/domain/usecases/get_cities_usecase.dart';
import 'package:clinic_booking_system/logics/core_data/providers/city_provider.dart';
import 'package:clinic_booking_system/core/tokens/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:clinic_booking_system/core/network/dio_client.dart';
// User DI imports
import 'package:clinic_booking_system/logics/user/data/datasources/user_remote_data_source.dart';
import 'package:clinic_booking_system/logics/user/data/repositories/user_repo_impl.dart';
import 'package:clinic_booking_system/logics/user/domain/usecases/getUserData_usecase.dart';
import 'package:clinic_booking_system/logics/user/domain/usecases/updateUserData_usecase.dart';
import 'package:clinic_booking_system/logics/user/providers/user_provider.dart';
// Appointment DI imports
import 'package:clinic_booking_system/logics/appointment/data/datasources/appointment_remote_data_source.dart';
import 'package:clinic_booking_system/logics/appointment/data/repositories/appointment_repo_impl.dart';
import 'package:clinic_booking_system/logics/appointment/domain/usecases/getOrCreateUserId_usecase.dart';
import 'package:clinic_booking_system/logics/appointment/domain/usecases/updateAppointmentStatus_usecase.dart';
import 'package:clinic_booking_system/logics/appointment/domain/usecases/requestRefund_usecase.dart';
import 'package:clinic_booking_system/logics/appointment/domain/usecases/rescheduleAppointment_usecase.dart';
import 'package:clinic_booking_system/logics/appointment/domain/usecases/fetchUserAppointments_usecase.dart';
import 'package:clinic_booking_system/logics/appointment/providers/appointment_provider.dart';

// Home Page DI Imports
import 'package:clinic_booking_system/logics/content/data/datasources/news_remote_data_source.dart';
import 'package:clinic_booking_system/logics/content/data/repositories/news_repo_impl.dart';
import 'package:clinic_booking_system/logics/content/providers/news_provider.dart';
import 'package:clinic_booking_system/logics/content/data/datasources/banner_remote_data_source.dart';
import 'package:clinic_booking_system/logics/content/data/repositories/banner_repo_impl.dart';
import 'package:clinic_booking_system/logics/content/providers/banner_provider.dart';
import 'package:clinic_booking_system/logics/doctor/data/datasources/category_remote_data_source.dart';
import 'package:clinic_booking_system/logics/doctor/data/repositories/category_repo_impl.dart';
import 'package:clinic_booking_system/logics/doctor/providers/category_provider.dart';
import 'package:clinic_booking_system/logics/doctor/data/datasources/doctor_remote_data_source.dart';
import 'package:clinic_booking_system/logics/doctor/data/repositories/doctor_repo_impl.dart';
import 'package:clinic_booking_system/logics/doctor/providers/doctor_provider.dart';
import 'package:clinic_booking_system/logics/doctor/domain/usecases/applyForDoctor_usecase.dart';
import 'package:clinic_booking_system/logics/doctor/domain/usecases/registerGuestDoctor_usecase.dart';
import 'package:clinic_booking_system/logics/core_data/data/datasources/service_package_remote_data_source.dart';
import 'package:clinic_booking_system/logics/core_data/data/repositories/service_package_repo_impl.dart';
import 'package:clinic_booking_system/logics/core_data/providers/service_package_provider.dart';
import 'package:clinic_booking_system/logics/auth/data/datasources/email_remote_data_source.dart';
import 'package:clinic_booking_system/logics/auth/data/repositories/email_repo_impl.dart';
import 'package:clinic_booking_system/logics/auth/providers/email_provider.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("Handling a background message: ${message.messageId}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('vi', null);
  
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  } catch (e) {
    print('⚠️ Firebase Core Init warning: $e');
  }

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  // Dependency Injection for Auth
  final authRemoteDataSource = AuthRemoteDataSource();
  final authRepo = AuthRepoImpl(authRemoteDataSource);
  
  // Dependency Injection for Core Data
  final dio = DioClient().dio;
  final cityRemoteDataSource = CityRemoteDataSourceImpl(dio);
  final cityRepo = CityRepoImpl(cityRemoteDataSource);

  // Dependency Injection for User Profile
  final userRemoteDataSource = UserRemoteDataSourceImpl(dio);
  final userRepo = UserRepoImpl(userRemoteDataSource);

  // Dependency Injection for Appointments
  final appointmentRemoteDataSource = AppointmentRemoteDataSourceImpl(dio);
  final appointmentRepo = AppointmentRepoImpl(appointmentRemoteDataSource);

  // Dependency Injection for Home Page Domains
  final newsRemoteDataSource = NewsRemoteDataSourceImpl(dio);
  final newsRepo = NewsRepoImpl(newsRemoteDataSource);

  final bannerRemoteDataSource = BannerRemoteDataSourceImpl(dio);
  final bannerRepo = BannerRepoImpl(bannerRemoteDataSource);

  final categoryRemoteDataSource = CategoryRemoteDataSourceImpl(dio);
  final categoryRepo = CategoryRepoImpl(categoryRemoteDataSource);

  final doctorRemoteDataSource = DoctorRemoteDataSourceImpl(dio);
  final doctorRepo = DoctorRepoImpl(doctorRemoteDataSource);

  final servicePackageRemoteDataSource = ServicePackageRemoteDataSourceImpl(dio);
  final servicePackageRepo = ServicePackageRepoImpl(servicePackageRemoteDataSource);

  
  final paymentRemoteDataSource = PaymentRemoteDataSourceImpl(dio);
  final paymentRepo = PaymentRepoImpl(paymentRemoteDataSource);

  final scheduleRemoteDataSource = ScheduleRemoteDataSourceImpl(dio);
  final scheduleRepo = ScheduleRepoImpl(scheduleRemoteDataSource);

  final reviewRemoteDataSource = ReviewRemoteDataSourceImpl(dio);
  final reviewRepo = ReviewRepoImpl(reviewRemoteDataSource);

  final medicalRecordRemoteDataSource = MedicalRecordRemoteDataSourceImpl(dio);
  final medicalRecordRepo = MedicalRecordRepoImpl(medicalRecordRemoteDataSource);

  final socialRemoteDataSource = SocialRemoteDataSourceImpl(dio);
  final socialRepo = SocialRepoImpl(socialRemoteDataSource);

  final hospitalRemoteDataSource = HospitalRemoteDataSourceImpl(dio);
  final hospitalRepo = HospitalRepoImpl(hospitalRemoteDataSource);

  final emailRemoteDataSource = EmailRemoteDataSourceImpl(dio);
  final emailRepo = EmailRepoImpl(emailRemoteDataSource);

  runApp(
    MultiProvider(
      providers: [
                ChangeNotifierProvider(create: (_) => AuthProvider(
          loginUseCase: LoginUseCase(authRepo),
          registerUseCase: RegisterUseCase(authRepo),
          logoutUseCase: LogoutUseCase(authRepo),
          getCurrentUserUseCase: GetCurrentUserUseCase(authRepo),
        )),
        ChangeNotifierProvider(create: (_) => CityProvider(
          getCitiesUseCase: GetCitiesUseCase(cityRepo),
        )),
        ChangeNotifierProvider(create: (_) => UserProvider(
          getUserDataUseCase: GetUserDataUseCase(userRepo),
          updateUserDataUseCase: UpdateUserDataUseCase(userRepo),
        )),
        ChangeNotifierProvider(create: (_) => AppointmentProvider(repository: appointmentRepo)),
        ChangeNotifierProvider(create: (_) => PaymentProvider(repository: paymentRepo)),
        ChangeNotifierProvider(create: (_) => ScheduleProvider(repository: scheduleRepo)),
        ChangeNotifierProvider(create: (_) => ReviewProvider(repository: reviewRepo)),
        ChangeNotifierProvider(create: (_) => MedicalRecordProvider(repository: medicalRecordRepo)),
        ChangeNotifierProvider(create: (_) => SocialProvider(repository: socialRepo)),
        ChangeNotifierProvider(create: (_) => HospitalProvider(repository: hospitalRepo)),
        ChangeNotifierProvider(create: (_) => NewsProvider(repository: newsRepo)),
        ChangeNotifierProvider(create: (_) => BannerProvider(repository: bannerRepo)),
        ChangeNotifierProvider(create: (_) => CategoryProvider(repository: categoryRepo)),
        ChangeNotifierProvider(create: (_) => DoctorProvider(repository: doctorRepo)),
        ChangeNotifierProvider(create: (_) => ServicePackageProvider(repository: servicePackageRepo)),
        ChangeNotifierProvider(create: (_) => EmailProvider(repository: emailRepo)),
        ChangeNotifierProvider(create: (_) => PaymentProvider(repository: paymentRepo)),
        ChangeNotifierProvider(create: (_) => ScheduleProvider(repository: scheduleRepo)),
        ChangeNotifierProvider(create: (_) => ReviewProvider(repository: reviewRepo)),
        ChangeNotifierProvider(create: (_) => MedicalRecordProvider(repository: medicalRecordRepo)),
        ChangeNotifierProvider(create: (_) => SocialProvider(repository: socialRepo)),
        ChangeNotifierProvider(create: (_) => HospitalProvider(repository: hospitalRepo)),

      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    _setupFCM();
  }

  Future<void> _setupFCM() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationClick(initialMessage);
    }
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleNotificationClick(message);
    });
  }

  void _handleNotificationClick(RemoteMessage message) {
    print('FCM Clicked: ${message.data}');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'STL Clinic Booking',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      navigatorKey: navigatorKey,
      initialRoute: AppRoutes.welcome,
      routes: AppRoutes.routes,
    );
  }
}