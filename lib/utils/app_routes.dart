import 'package:flutter/material.dart';

import '../views/activity_view.dart';
import '../views/analytics_view.dart';
import '../views/auth/login_view.dart';
import '../views/auth/register_view.dart';
import '../views/dashboard_view.dart';
import '../views/food_view.dart';
import '../views/habit_view.dart';
import '../views/profile_view.dart';
import '../views/settings_view.dart';
import '../views/sleep_view.dart';
import '../views/sos_view.dart';

class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String dashboard = '/dashboard';
  static const String activity = '/activity';
  static const String food = '/food';
  static const String sleep = '/sleep';
  static const String habits = '/habits';
  static const String analytics = '/analytics';
  static const String sos = '/sos';
  static const String settings = '/settings';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> get routes => {
        login: (_) => const LoginView(),
        register: (_) => const RegisterView(),
        dashboard: (_) => const DashboardView(),
        activity: (_) => const ActivityView(),
        food: (_) => const FoodView(),
        sleep: (_) => const SleepView(),
        habits: (_) => const HabitView(),
        analytics: (_) => const AnalyticsView(),
        sos: (_) => const SosView(),
        settings: (_) => const SettingsView(),
        profile: (_) => const ProfileView(),
      };
}
