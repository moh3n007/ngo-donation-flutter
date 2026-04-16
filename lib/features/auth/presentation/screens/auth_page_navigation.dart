import 'package:flutter/material.dart';

import '../../../../app/router.dart';

void replaceWithRegisterScreen(BuildContext context) {
  Navigator.of(context).pushReplacementNamed(AppRoutes.authRegister);
}

void replaceWithLoginScreen(BuildContext context) {
  Navigator.of(context).pushReplacementNamed(AppRoutes.authLogin);
}
