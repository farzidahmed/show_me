// ignore_for_file: unused_element

import 'dart:io';

import 'package:claradonaldson_app/features/add_to_do_list/presentation/add_to_list_screen.dart';
import 'package:claradonaldson_app/features/auth/presentation/confirm/confirm_screen.dart';
import 'package:claradonaldson_app/features/auth/presentation/forget_password/forget_password.dart';
import 'package:claradonaldson_app/features/auth/presentation/login/login_screen.dart';
import 'package:claradonaldson_app/features/auth/presentation/otp_verify/otp_verify_screen.dart';
import 'package:claradonaldson_app/features/auth/presentation/reset_password/reset_password_screen.dart';
import 'package:claradonaldson_app/features/auth/presentation/signup/sign_up_screen.dart';
import 'package:claradonaldson_app/features/auth/presentation/user_verify/user_verfiy_screen.dart';
import 'package:claradonaldson_app/features/booking_details/presentation/booking_card_details_screen.dart';
import 'package:claradonaldson_app/features/change_password/presentation/change_password_screen.dart';
import 'package:claradonaldson_app/features/chatting/presentation/chatting_screen.dart';
import 'package:claradonaldson_app/features/edit_profile/presentation/edit_profile_screen.dart';
import 'package:claradonaldson_app/features/group_chat/presentation/group_chat_screen.dart';
import 'package:claradonaldson_app/features/help_center/presentation/help_and_support_screen.dart';
import 'package:claradonaldson_app/features/home/presentation/home_screen.dart';
import 'package:claradonaldson_app/features/map_view/presentation/map_view_screen.dart';
import 'package:claradonaldson_app/features/navigation/presentation/navigation_screen.dart';
import 'package:claradonaldson_app/features/notification_screen/presentation/notification_screen.dart';
import 'package:claradonaldson_app/features/privecy_policy/presentation/privecy_policy_screen.dart';
import 'package:claradonaldson_app/features/profile/presentation/profile_screen.dart';
import 'package:claradonaldson_app/features/reimburse_pay/presentation/reimburse_pay_screen.dart';
import 'package:claradonaldson_app/features/terms_and_condition/presentation/terms_and_condition_screen.dart';
import 'package:claradonaldson_app/features/expense_details/presentation/expense_details_screen.dart';
import 'package:claradonaldson_app/features/travel_expense_list/model/expense_response.dart';
import 'package:claradonaldson_app/features/travel_expense_list/presentation/travel_expense_list_screen.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/trip_details_screen.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/wallet_list_screen.dart';
import 'package:flutter/cupertino.dart';

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();
  static Routes get instance => _routes;

  static const String navigationScreen = '/navigation_screen';

  static const String loginScreen = '/login_screen';
  static const String signupScreen = '/signup_screen';
  static const String forgetPasswordScreen = '/forgetPasswordScreen';
  static const String otpVerifyScreen = '/otpVerifyScreen';
  static const String resetPasswordScreen = '/resetPasswordScreen';
  static const String confirmScreen = '/confirmScreen';
  static const String userVerifyScreen = '/userVerifyScreen';
  static const String homeScreen = '/homeScreen';
  static const String tripDetailsScreen = '/tripDetailsScreen';
  static const String bookingCardDetailsScreen = '/bookingCardDetailsScreen';
  static const String addToListScreen = '/addToListScreen';
  static const String travelExpenseListScreen = '/travelExpenseListScreen';
  static const String profileScreen = '/profileScreen';
  static const String editProfileScreen = '/editProfileScreen';
  static const String notificationScreen = '/notificationScreen';
  static const String helpAndSupportScreen = '/helpAndSupportScreen';
  static const String chattingScreen = '/chattingScreen';
  static const String privecyPolicyScreen = '/privecyPolicyScreen';
  static const String termdAndConditionScreen = '/termdAndConditionScreen';
  static const String changePassword = '/changePassword';
  static const String groupChatScreen = '/groupChatScreen';
  static const String mapScreen = '/mapScreen';
  static const String walletListScreen = '/walletListScreen';
  static const String reimbursePayScreen = '/reimbursePayScreen';
  static const String expenseDetailsScreen = '/expenseDetailsScreen';
}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.navigationScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: const NavigationScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => const NavigationScreen(),
            );

      case Routes.loginScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: const LoginScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => const LoginScreen());

      case Routes.signupScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: const SignUpScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => const SignUpScreen());
      case Routes.forgetPasswordScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: const ForgetPasswordScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => const ForgetPasswordScreen(),
            );
      case Routes.confirmScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: ConfirmScreen(nameText: args["nameText"]),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => ConfirmScreen(nameText: args["nameText"]),
            );
      case Routes.userVerifyScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: UserVerifyScreen(
                email: args['email'],
                name: args["name"],
              ),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => UserVerifyScreen(
                    email: args['email'],
                    name: args["name"],
                  ),
            );
      case Routes.otpVerifyScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: OtpVerifyScreen(email: args['email']),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => OtpVerifyScreen(email: args['email']),
            );
      case Routes.resetPasswordScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: ResetPasswordScreen(
                email: args['email'],
                otp: args['otp'],
              ),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => ResetPasswordScreen(
                    email: args['email'],
                    otp: args['otp'],
                  ),
            );
      case Routes.homeScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: HomeScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => HomeScreen());
      case Routes.tripDetailsScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: TripDetailsScreen(id: args['id'], title: args['title'],),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => TripDetailsScreen(id: args['id'], title: args['title'],),
            );

      case Routes.bookingCardDetailsScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: BookingCardDetailsScreen(
                titile: args['titile'],
                id: args['id'],
              ),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => BookingCardDetailsScreen(
                    titile: args['titile'],
                    id: args['id'],
                  ),
            );
      case Routes.addToListScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: AddToListScreen(id: args['id'], tile: args['tile']),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) =>
                      AddToListScreen(id: args['id'], tile: args['tile']),
            );
      case Routes.travelExpenseListScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: TravelExpenseListScreen(
                id: args['id'],
                appBarTitle: args['appBarTitle'],
              ),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => TravelExpenseListScreen(
                    id: args['id'],
                    appBarTitle: args['appBarTitle'],
                  ),
            );
      case Routes.profileScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: ProfileScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ProfileScreen());
      case Routes.editProfileScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: EditProfileScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => EditProfileScreen());
      case Routes.notificationScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: NotificationScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => NotificationScreen());
      case Routes.helpAndSupportScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: HelpAndSupportScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => HelpAndSupportScreen());
      case Routes.chattingScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: ChattingScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => ChattingScreen());
      case Routes.privecyPolicyScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: PrivecyPolicyScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => PrivecyPolicyScreen());
      case Routes.termdAndConditionScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: TermdAndConditionScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => TermdAndConditionScreen(),
            );
      case Routes.changePassword:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: ChangePassword(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => ChangePassword());
      case Routes.groupChatScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: GroupChatScreen(tripId: args['tripId']),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => GroupChatScreen(tripId: args['tripId']),
            );
      case Routes.walletListScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: WalletListScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => WalletListScreen());
      case Routes.mapScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: MapScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => MapScreen());
      case Routes.reimbursePayScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: ReimbursePayScreen(tripId: args['tripId']),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => ReimbursePayScreen(tripId: args['tripId']),
            );

      case Routes.expenseDetailsScreen:
        final args = settings.arguments;
        Expense? expense;
        String? title;
        String? amount;
        String? paidBy;
        String? date;
        String? splitBy;
        String? description;

        if (args is Expense) {
          expense = args;
        } else if (args is Map) {
          if (args['expense'] is Expense) {
            expense = args['expense'] as Expense;
          }
          title = args['title']?.toString();
          amount = args['amount']?.toString();
          paidBy = args['paidBy']?.toString();
          date = args['date']?.toString();
          splitBy = args['splitBy']?.toString();
          description = args['description']?.toString();
        }

        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: ExpenseDetailsScreen(
                expense: expense,
                title: title,
                amount: amount,
                paidBy: paidBy,
                date: date,
                splitBy: splitBy,
                description: description,
              ),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => ExpenseDetailsScreen(
                    expense: expense,
                    title: title,
                    amount: amount,
                    paidBy: paidBy,
                    date: date,
                    splitBy: splitBy,
                    description: description,
                  ),
            );

      default:
        return null;
    }
  }
}

class _FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;
  @override
  final RouteSettings settings;

  _FadedTransitionRoute({required this.widget, required this.settings})
    : super(
        settings: settings,
        reverseTransitionDuration: const Duration(milliseconds: 1),
        pageBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
        ) {
          return widget;
        },
        transitionDuration: const Duration(milliseconds: 1),
        transitionsBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
          Widget child,
        ) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.ease),
            child: child,
          );
        },
      );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: widget,
    );
  }
}
