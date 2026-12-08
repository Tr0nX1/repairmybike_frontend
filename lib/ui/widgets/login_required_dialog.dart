import 'package:flutter/material.dart';
import '../auth_page.dart';

Future<void> showLoginRequiredDialog(BuildContext context) async {
  final shouldLogin = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        title: const Text('Login Required'),
        content: const Text('To complete this action, please log in or create an account'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop(false);
            },
            child: const Text('Continue as Guest'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop(true);
            },
            child: const Text('Log In'),
          ),
        ],
      );
    },
  );

  if (shouldLogin != true || !context.mounted) return;

  var loggedIn = false;
  await Navigator.of(context).push(
    MaterialPageRoute(
      builder: (authCtx) => AuthPage(
        onFinished: () {
          loggedIn = true;
          if (Navigator.of(authCtx).canPop()) {
            Navigator.of(authCtx).pop();
          }
        },
      ),
    ),
  );

  if (loggedIn && context.mounted && context is Element) {
    context.markNeedsBuild();
  }
}
