import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/album_repository.dart';
import 'package:kernel_camp/data/repository/article_repository.dart';
import 'package:kernel_camp/data/repository/auth_repository.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/data/repository/employee_of_the_month_repository.dart';
import 'package:kernel_camp/data/repository/notification_repository.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/data/repository/timecard_repository.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/data/service/album_service.dart';
import 'package:kernel_camp/data/service/article_services.dart';
import 'package:kernel_camp/data/service/auth_service.dart';
import 'package:kernel_camp/data/service/contact_service.dart';
import 'package:kernel_camp/data/service/dashboard_service.dart';
import 'package:kernel_camp/data/service/employee_of_the_month_services.dart';
import 'package:kernel_camp/data/service/notification_services.dart';
import 'package:kernel_camp/data/service/profile_service.dart';
import 'package:kernel_camp/data/service/timecard_service.dart';
import 'package:kernel_camp/data/service/timeoff_service.dart';

import '../data/service/report_service.dart';

class AppBlocProvider extends StatelessWidget {
  final Widget child;

  const AppBlocProvider({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<SessionPref>(
          create: (context) => GetIt.instance.get<SessionPref>(),
        ),
        RepositoryProvider<AuthRepository>(
          create: (context) => AuthRepositoryImpl(
            authService: AuthService(),
            sessionPref: context.read<SessionPref>(),
          ),
        ),
        RepositoryProvider<ContactRepository>(
          create: (context) => ContactRepositoryImpl(
            contactService: ContactService(),
            sessionPref: context.read<SessionPref>(),
          ),
        ),
        RepositoryProvider<DashboardRepository>(
          create: (context) => DashboardRepositoryImpl(
            dashboardService: DashboardService(),
          ),
        ),
        RepositoryProvider<NotificationRepository>(
          create: (context) => NotificationRepositoryImpl(
            notificationServices: NotificationServices(),
            sessionPref: context.read<SessionPref>(),
          ),
        ),
        RepositoryProvider<TimeCardRepository>(
          create: (context) => TimeCardRepositoryImpl(
            timeCardService: TimeCardService(),
          ),
        ),
        RepositoryProvider<TimeOffRepository>(
          create: (context) => TimeOffRepositoryImpl(
            timeOffService: TimeOffService(),
            sessionPref: context.read<SessionPref>(),
          ),
        ),
        RepositoryProvider<ProfileRepository>(
          create: (context) => ProfileRepositoryImpl(
            profileService: ProfileService(),
            sessionPref: context.read<SessionPref>(),
            contactRepository: context.read<ContactRepository>(),
          ),
        ),
        RepositoryProvider<AlbumRepository>(
          create: (context) => AlbumRepositoryImpl(
            albumServices: AlbumServices(),
          ),
        ),
        RepositoryProvider<ArticleRepository>(
          create: (context) => ArticleRepositoryImpl(
            articleServices: ArticleServices(),
            sessionPref: context.read<SessionPref>(),
          ),
        ),
        RepositoryProvider<ReportRepository>(
          create: (context) => ReportRepositoryImpl(
            reportService: ReportService(),
            sessionPref: context.read<SessionPref>(),
          ),
        ),
        RepositoryProvider<EmployeeOfTheMonthRepository>(
          create: (context) => EmployeeOfTheMonthRepositoryImpl(
            employeeOfTheMonthServices: EmployeeOfTheMonthServices(),
          ),
        ),
      ],
      child: child,
    );
  }
}
