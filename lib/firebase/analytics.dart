import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:logging/logging.dart';

class Analytics {
  final _firebaseAnalytics = FirebaseAnalytics.instance;

  static Analytics? _instance;

  Analytics._();

  static Analytics get instance => _instance ??= Analytics._();

  setAnalyticsCollectionEnabled() async {
    bool enabled = !kDebugMode;
    await _firebaseAnalytics.setAnalyticsCollectionEnabled(enabled);
    Logger.root.info("isAnalyticsCollectionEnabled: $enabled");
  }

  setUserProperty(Contact contact) async {
    await _firebaseAnalytics.setUserProperty(
      name: 'location',
      value: contact.officeLocation == '2' ? "Vadodara" : "Nashville",
    );
    await _firebaseAnalytics.setUserProperty(
      name: 'department',
      value: contact.department,
    );
    await _firebaseAnalytics.setUserProperty(
      name: 'designation',
      value: contact.userRole,
    );
  }

  logScreenView(String name, String route) async {
    await _firebaseAnalytics.logScreenView(
      screenName: name,
      screenClass: route,
    );
    Logger.root.info("Logged screen view: $name");
  }

  logEvent(String name) async {
    await _firebaseAnalytics.logEvent(
      name: name,
    );
    Logger.root.info("Logged event: $name");
  }
}

enum AnalyticsScreen {
  // Authentication
  login("Login", "LoginScreen"),

  // Dashboard & Notifications
  dashboard("Dashboard", "DashboardScreen"),
  notification("Notifications", "NotificationScreen"),
  calendar("Calendar", "CalendarScreen"),
  calendarFilter("Calendar Filter", "CalendarFilterScreen"),
  settings("Settings", "SettingScreen"),

  employeeOfTheMonth("Employee Of TheMonth", "EmployeeOfTheMonthScreen"),

  // TimeCard Management
  timeCard("TimeCard", "TimeCardScreen"),
  timeCardFilter("TimeCard Filter", "TimeCardFilterScreen"),
  addTimeCard("Add TimeCard", "TimeCardAddScreen"),

  // TimeOff Management
  timeOff("TimeOff", "TimeOffScreen"),
  timeOffFilter("TimeOff Filter", "TimeOffFilterScreen"),
  addTimeOff("Add TimeOff", "TimeOffAddScreen"),
  timeOffRequest("TimeOff Request", "TimeOffRequestScreen"),
  timeOffRequestDetail("TimeOff Request Detail", "TimeOffRequestDetailsScreen"),
  timeOffRequestFilter("TimeOff Request Filter", "TimeOffRequestFilterScreen"),

  // Articles
  articles("Articles", "ArticleScreen"),
  addArticle("Add Article", "ArticleAddScreen"),

  // Employee Management
  employee("Employee", "EmployeeScreen"),
  employeeSearch("Search", "EmployeeSearchScreen"),
  employeeProfile("Profile", "EmployeeProfileScreen"),
  employeeProfileImage("Profile Image", "EmployeeProfileImageScreen"),

  // Albums
  album("Albums", "AlbumScreen"),
  albumManage("Album Manage", "AlbumManageScreen"),

  // Profile Management
  manageProfile("Manage Profile", "ManageProfileScreen"),
  editProfile("Edit Profile", "ProfileEditScreen"),
  manageSkills("Manage Skills", "ManageSkillScreen"),
  changePassword("Change Password", "ChangePasswordScreen"),
  linkedDevices("Linked Devices", "LinkedDeviceScreen"),
  personalPreference("Personal Preference", "ProfilePreferenceScreen"),

  // Holidays
  holidays("Holidays", "HolidayScreen"),
  holidayFilter("Holiday Filter", "HolidayFilterScreen"),

  // Policies
  companyPolicies("Company Policies", "CompanyPolicyScreen"),
  kernelBookmarks("Kernel Bookmarks", "kernelBookmarkScreen"),

  // Time Tracker Report
  insights("Insights", "InsightsScreen"),
  reportMissingHours("Missing Hours Report", "MissingHoursReportScreen"),
  reportBillableHours("Billable Hours Report", "BillableHoursReportScreen"),
  reportDeepDiveHours("DeepDive Report", "DeepDiveReportScreen"),
  reportProjectHours("Project Report", "ProjectReportScreen"),
  reportMasterLeave("Master Leave Report", "LeaveReportScreen"),
  reportBurnedHours("Burned Hours Report", "BurnedHoursReportScreen"),
  reportClientHours("Client Report", "ClientReportScreen"),
  employeeofTheMonth("Employee Of The Month", "EmployeeOfTheMonthScreen");

  final String name;
  final String screen;

  const AnalyticsScreen(this.name, this.screen);

  /// Generates a dynamic route for sub-pages like "company-policies/{page-name}"
  String subPage(String subPageName) => "$screen/$subPageName";

  /// Logs a screen view
  Future<void> logScreenView() async {
    await FirebaseAnalytics.instance.logScreenView(
      screenName: name,
      screenClass: screen,
    );
  }
}

enum AnalyticsEvent {
  login("login"),
  logout("logout"),
  dashboard("dashboard"),
  contactShare("contact_share"),
  contactSave("contact_save"),
  contactCall("contact_call"),
  contactSendWishes("contact_send_wishes"),
  articleApprove("article_approve"),
  articleReject("article_reject"),
  articleDelete("article_delete");

  final String name;

  const AnalyticsEvent(this.name);

  Future<void> logEvent() async {
    await Analytics.instance.logEvent(name);
  }
}
